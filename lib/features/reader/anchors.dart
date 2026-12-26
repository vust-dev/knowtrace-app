/// 从同一可见文本生成选区、定位及高亮，所有持久化偏移均为 Unicode 码点。
library;

import 'package:markdown/markdown.dart' as md;
import 'package:material_ui/material_ui.dart';

import '../../api/generated/api.dart';
import '../../data/article_images.dart';

/// Unicode White_Space 不包含 BOM，避免直接使用 trim。
final _space = RegExp(r'\p{White_Space}', unicode: true);

/// 与服务端共用的规范化表示。
String compact(String text) => text.replaceAll(_space, '');

/// 摘录色与编辑内容、设备和位置无关。
int shade(String quote) {
  var h = 0;
  for (final c in compact(quote).runes) {
    h = (31 * h + c) & 0xffffffff;
  }
  return h % 6;
}

/// 已处理项与中性背景按 sRGB 等比混合。
Color quoteColor(String quote, bool dark, {bool resolved = false}) {
  const day = [
    0xfffff0b8,
    0xffd3f2df,
    0xffdcebff,
    0xffe9defa,
    0xfffce0e5,
    0xffffe4cc,
  ];
  const night = [
    0xff58471d,
    0xff194d3c,
    0xff244669,
    0xff49375f,
    0xff633649,
    0xff633e26,
  ];
  final color = Color((dark ? night : day)[shade(quote)]);
  return resolved
      ? Color.lerp(color, Color(dark ? 0xff202825 : 0xffffffff), .5)!
      : color;
}

/// 传输时保留摘录内部的原始空白。
typedef Anchor = ({String quote, int start});
typedef _Run = ({int start, int end, TextStyle style});
typedef _Mark = ({int start, int end, PersonalAnnotation note, int rank});

/// 图片只记录插入点和出现顺序，尺寸来自同一修订的元数据。
typedef ReadingImage = ({
  int index,
  int offset,
  String? id,
  String alt,
  double? ratio,
});

/// 表格与图形均使用可见文本的全局区间，图形长度为零。
typedef Cell = ({
  int start,
  int end,
  TextAlign align,
  List<ReadingImage> images,
});
typedef Block = ({
  int start,
  int end,
  String? chart,
  List<List<Cell>>? rows,
  List<ReadingImage> images,
});

/// 单个连续选区跨越 Markdown 样式节点，不将 URL、图片和图表写入定位文本。
class ReadingText {
  ReadingText(String source, {this.imageSizes = const {}}) {
    final doc = md.Document(
      extensionSet: md.ExtensionSet.gitHubFlavored,
      encodeHtml: false,
    );
    for (final node in doc.parseLines(
      source
          .replaceAll(RegExp(r'^<!--.*?-->\s*', dotAll: true), '')
          .replaceAll('\r\n', '\n')
          .replaceAll('\r', '\n')
          .split('\n'),
    )) {
      _walk(node, const TextStyle());
    }
    _paragraph();
    text = _buffer.toString();
    var pos = 0;
    for (final rune in text.runes) {
      final s = String.fromCharCode(rune);
      if (!_space.hasMatch(s)) {
        offsets.add(pos);
        points.add(rune);
      }
      pos += s.length;
    }
  }
  final blocks = <Block>[];
  final Map<String, List<int>> imageSizes;
  final pictures = <ReadingImage>[];
  int _firstImage = 0;

  /// 即使连续图片的文字偏移相同，也要保留它们各自所属的段落或单元格。
  List<ReadingImage> _takeImages() {
    final result = pictures.sublist(_firstImage);
    _firstImage = pictures.length;
    return result;
  }

  /// 图片仅允许站内规范路径，外部地址只保留可读的替代说明。
  void _image(md.Element node) {
    final src = node.attributes['src'] ?? '';
    final match = RegExp(r'^/api/v1/attachments/([^/]+)/content$')
        .firstMatch(src);
    final candidate = match?.group(1);
    final id = candidate != null && attachmentId.hasMatch(candidate)
        ? candidate
        : null;
    final size = imageSizes[id];
    pictures.add((
      index: pictures.length,
      offset: _buffer.length,
      id: id,
      alt: node.attributes['alt'] ?? '',
      ratio: size != null && size.length == 2 && size[0] > 0 && size[1] > 0
          ? size[0] / size[1]
          : null,
    ));
  }

  final links = <TextRange, String>{};
  int _cursor = 0;

  /// 表格之间的连续段落保留跨段选择。
  void _paragraph() {
    if (_cursor < _buffer.length || _firstImage < pictures.length) {
      blocks.add((
        images: _takeImages(),
        start: _cursor,
        end: _buffer.length,
        chart: null,
        rows: null,
      ));
    }
    _cursor = _buffer.length;
  }

  /// 单元格保留对齐与空位置，索引只统计可见文本。
  void _table(md.Element table, TextStyle style) {
    _paragraph();
    final rows = <List<Cell>>[];
    void visit(md.Element e) {
      if (e.tag == 'tr') {
        final cells = <Cell>[];
        for (final c in e.children!.whereType<md.Element>()) {
          final start = _buffer.length;
          for (final child in c.children ?? <md.Node>[]) {
            _walk(
              child,
              c.tag == 'th'
                  ? style.copyWith(fontWeight: FontWeight.bold)
                  : style,
            );
          }
          final a = c.attributes['align'] ?? c.attributes['style'] ?? '';
          cells.add((
            images: _takeImages(),
            start: start,
            end: _buffer.length,
            align: a.contains('right')
                ? TextAlign.right
                : a.contains('center')
                ? TextAlign.center
                : TextAlign.left,
          ));
          _append('\t', style);
        }
        rows.add(cells);
        _append('\n', style);
      } else {
        for (final c in e.children?.whereType<md.Element>() ?? <md.Element>[]) {
          visit(c);
        }
      }
    }

    visit(table);
    blocks.add((
      start: _cursor,
      end: _buffer.length,
      chart: null,
      rows: rows,
      images: const [],
    ));
    _cursor = _buffer.length;
  }

  final _buffer = StringBuffer();
  final _runs = <_Run>[];
  late final String text;
  final offsets = <int>[], points = <int>[];

  /// 使用空白分隔段落、表格单元格与代码块。
  void _append(String s, TextStyle style) {
    if (s.isEmpty) return;
    final start = _buffer.length;
    _buffer.write(s);
    _runs.add((start: start, end: _buffer.length, style: style));
  }

  /// 只为可见节点创建文本样式。
  void _walk(md.Node node, TextStyle style) {
    if (node is! md.Element) {
      _append(node.textContent, style);
      return;
    }
    final tag = node.tag;
    if (tag == 'img') {
      _image(node);
      return;
    }
    if (tag == 'input') return;
    if (tag == 'table') {
      _table(node, style);
      return;
    }
    if (tag == 'code' &&
        (node.attributes['class'] ?? '').toLowerCase() == 'language-mermaid') {
      _paragraph();
      blocks.add((
        start: _cursor,
        end: _cursor,
        chart: node.textContent.trimRight(),
        images: const [],
        rows: null,
      ));
      return;
    }
    final linkStart = _buffer.length;
    final next = switch (tag) {
      'h1' || 'h2' || 'h3' || 'h4' || 'h5' || 'h6' => style.copyWith(
        fontWeight: FontWeight.bold,
        fontSize: tag == 'h1'
            ? 25
            : tag == 'h2'
            ? 22
            : 19,
      ),
      'strong' || 'th' => style.copyWith(fontWeight: FontWeight.bold),
      'em' || 'blockquote' => style.copyWith(fontStyle: FontStyle.italic),
      'code' => style.copyWith(
        fontFamily: 'monospace',
        backgroundColor: const Color(0x17087963),
      ),
      'a' => style.copyWith(decoration: TextDecoration.underline),
      'del' => style.copyWith(decoration: TextDecoration.lineThrough),
      _ => style,
    };
    for (final child in node.children ?? <md.Node>[]) {
      _walk(child, next);
    }
    if (tag == 'a' && node.attributes['href'] != null) {
      links[TextRange(start: linkStart, end: _buffer.length)] =
          node.attributes['href']!;
    }
    if ([
      'p',
      'pre',
      'blockquote',
      'h1',
      'h2',
      'h3',
      'h4',
      'h5',
      'h6',
      'table',
    ].contains(tag)) {
      _append('\n\n', style);
    } else if (['br', 'li', 'tr', 'hr'].contains(tag)) {
      _append('\n', style);
    } else if (['th', 'td'].contains(tag)) {
      _append('\t', style);
    }
  }

  /// 排除截断代理对、纯空白或越界选区。
  Anchor? selection(TextSelection range) {
    if (!range.isValid || range.isCollapsed || range.end > text.length) {
      return null;
    }
    final i = offsets.indexWhere((p) => p >= range.start);
    final j = offsets.lastIndexWhere((p) => p < range.end);
    if (i < 0 || j < i) return null;
    final end = offsets[j] + (points[j] > 65535 ? 2 : 1);
    if (end > range.end ||
        range.start > 0 && text.codeUnitAt(range.start) & 0xfc00 == 0xdc00) {
      return null;
    }
    return (quote: text.substring(offsets[i], end), start: i);
  }

  /// 同修订严格使用原区间。新修订重复命中时双向核对上下文。
  TextRange? locate(PersonalAnnotation n, String revision) {
    if (n.anchorFormat != 1 ||
        n.source_ != PersonalAnnotationSource_Enum.visible ||
        n.quote == null) {
      return null;
    }
    final q = compact(n.quote!).runes.toList();
    if (q.isEmpty) return null;
    bool matches(int i) =>
        i >= 0 &&
        i + q.length <= points.length &&
        Iterable<int>.generate(q.length).every((k) => points[i + k] == q[k]);
    int start;
    if (n.revisionId == revision) {
      start = n.startOffset ?? -1;
      if (!matches(start) || n.endOffset != start + q.length) return null;
    } else {
      final hits = [
        for (var i = 0; i < points.length; i++)
          if (points[i] == q.first && matches(i)) i,
      ];
      if (hits.length > 1) {
        final before = compact(n.prefix ?? ''), after = compact(n.suffix ?? '');
        hits.removeWhere(
          (i) =>
              !String.fromCharCodes(points, 0, i).endsWith(before) ||
              !String.fromCharCodes(points, i + q.length).startsWith(after),
        );
      }
      if (hits.length != 1) return null;
      start = hits.single;
    }
    final last = start + q.length - 1;
    return TextRange(
      start: offsets[start],
      end: offsets[last] + (points[last] > 65535 ? 2 : 1),
    );
  }

  /// 在样式和批注的边界拆分文本，待处理优先，同状态取较大色号。
  TextSpan render(
    List<PersonalAnnotation> notes,
    String revision,
    bool dark, {
    int from = 0,
    int? until,
  }) {
    final marks = <_Mark>[];
    for (final n in notes) {
      final r = locate(n, revision);
      if (r == null) continue;
      marks.add((
        start: r.start,
        end: r.end,
        note: n,
        rank:
            shade(n.quote!) +
            (n.status == PersonalAnnotationStatusEnum.pending ? 6 : 0),
      ));
    }
    marks.sort((a, b) => b.rank.compareTo(a.rank));
    final spans = <TextSpan>[];
    for (final run in _runs) {
      if (run.end <= from || run.start >= (until ?? text.length)) continue;
      final overlaps = marks
          .where((m) => m.start < run.end && m.end > run.start)
          .toList();
      final cuts = <int>{
        run.start,
        run.end,
        for (final m in overlaps) ...[
          if (m.start > run.start) m.start,
          if (m.end < run.end) m.end,
        ],
      }.toList()..sort();
      for (var i = 1; i < cuts.length; i++) {
        final a = cuts[i - 1];
        final mark = overlaps
            .where((m) => m.start <= a && m.end > a)
            .firstOrNull;
        spans.add(
          TextSpan(
            text: text.substring(a, cuts[i]),
            style: mark == null
                ? run.style
                : run.style.copyWith(
                    backgroundColor: quoteColor(
                      mark.note.quote!,
                      dark,
                      resolved: mark.rank < 6,
                    ),
                  ),
          ),
        );
      }
    }
    return TextSpan(children: spans);
  }
}
