/// 结构化阅读组件。选择区域只在能够还原全局位置时提交。
library;

import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import 'package:cupertino_ui/cupertino_ui.dart' as cu;

import '../../ui/platform_controls.dart';

import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../api/generated/api.dart';
import '../../data/article_images.dart';
import 'anchors.dart';
import 'article_image.dart';
import 'image_viewer.dart';

/// 表格按行读取，水平滚动仅影响宽表。
class ReadingBlocks extends StatelessWidget {
  const ReadingBlocks({
    super.key,
    required this.doc,
    required this.notes,
    required this.revision,
    required this.font,
    required this.web,
    this.onQuote,
    this.onOffset,
    this.onSelecting,
    this.images,
    this.imagesAllowed = true,
  });
  final ReadingText doc;
  final ArticleImages? images;
  final bool imagesAllowed;
  final List<PersonalAnnotation> notes;
  final String revision;
  final Uri? web;
  final double font;
  final ValueChanged<Anchor>? onQuote;
  final ValueChanged<int>? onOffset;
  final ValueChanged<bool>? onSelecting;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final dark = colors.brightness == Brightness.dark;
    Widget part(int start, int end, [TextAlign align = TextAlign.left]) {
      if (start == end) return const SizedBox(height: 24);
      return SelectableText.rich(
        doc.render(notes, revision, dark, from: start, until: end),
        textAlign: align,
        style: TextStyle(fontSize: font, height: 1.8),
        onSelectionChanged: (s, _) {
          onOffset?.call(start + s.start);
          onSelecting?.call(s.isValid && !s.isCollapsed);
        },
        contextMenuBuilder: (ctx, state) {
          final selection = state.textEditingValue.selection;
          final anchor = !selection.isValid
              ? null
              : doc.selection(
                  TextSelection(
                    baseOffset: start + selection.start,
                    extentOffset: start + selection.end,
                  ),
                );
          final target = doc.links.entries
              .where(
                (e) =>
                    selection.isValid &&
                    start + selection.start >= e.key.start &&
                    start + selection.end <= e.key.end,
              )
              .firstOrNull;
          final parsed = target == null ? null : Uri.tryParse(target.value);
          final link = parsed == null
              ? null
              : (web ?? Uri()).resolveUri(parsed);
          return AdaptiveTextSelectionToolbar.buttonItems(
            anchors: state.contextMenuAnchors,
            buttonItems: [
              if (link != null &&
                  ['https', 'http'].contains(link.scheme) &&
                  link.host.isNotEmpty &&
                  link.userInfo.isEmpty)
                ContextMenuButtonItem(
                  label: '打开链接',
                  onPressed: () async {
                    state.hideToolbar();
                    try {
                      if (await launchUrl(
                        link,
                        mode: LaunchMode.externalApplication,
                      )) {
                        return;
                      }
                    } catch (_) {
                      /* 交给页面提示 */
                    }
                    if (context.mounted) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(const SnackBar(content: Text('无法打开链接')));
                    }
                  },
                ),
              if (onQuote != null && anchor != null)
                ContextMenuButtonItem(
                  label: '添加批注',
                  onPressed: () {
                    state.hideToolbar();
                    onQuote!(anchor);
                  },
                ),
              ...state.contextMenuButtonItems,
            ],
          );
        },
      );
    }

    /// 在原有文字坐标处分段，图片提示和替代文字不进入选区。
    Widget content(
      int start,
      int end,
      List<ReadingImage> figures, [
      TextAlign align = TextAlign.left,
    ]) {
      final source = images;
      if (source == null || figures.isEmpty) return part(start, end, align);
      final children = <Widget>[];
      var cursor = start;
      void textUntil(int stop) {
        if (doc.text.substring(cursor, stop).trim().isNotEmpty) {
          children.add(part(cursor, stop, align));
        }
        cursor = stop;
      }

      for (final figure in figures) {
        textUntil(figure.offset);
        children.add(
          figure.id == null
              ? Text(
                  figure.alt.isEmpty ? '外部图片' : '外部图片 · ${figure.alt}',
                  style: Theme.of(context).textTheme.bodySmall,
                )
              : ArticleImage(
                  key: ValueKey('article-image-$revision-${figure.index}'),
                  source: source,
                  figure: figure,
                  allowed: imagesAllowed,
                  onOpen: (preview) => Navigator.push<void>(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ImageViewer(
                        source: source,
                        id: figure.id!,
                        preview: preview,
                        alt: figure.alt.isEmpty ? '文章配图' : figure.alt,
                      ),
                    ),
                  ),
                ),
        );
      }
      textUntil(end);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      );
    }

    Widget table(List<List<Cell>> rows) => LayoutBuilder(
      builder: (_, box) {
        final count = rows.first.length;
        final width = (box.maxWidth / count).clamp(font * 7.5, double.infinity);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Table(
                defaultColumnWidth: FixedColumnWidth(width.toDouble()),
                border: TableBorder.all(color: colors.outlineVariant),
                children: [
                  for (final row in rows)
                    TableRow(
                      decoration: BoxDecoration(
                        color: row == rows.first
                            ? colors.surfaceContainerHighest
                            : colors.surface,
                      ),
                      children: [
                        for (final c in row)
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: content(c.start, c.end, c.images, c.align),
                          ),
                      ],
                    ),
                ],
              ),
            ),
            if (onQuote != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  '跨单元格记录请使用全文想法',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
          ],
        );
      },
    );
    return Column(
      key: const Key('article-content'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, b) in doc.blocks.indexed)
          if (b.chart != null)
            _DiagramCard(
              key: ValueKey('mermaid-$revision-$index'),
              source: b.chart!,
            )
          else if (b.rows != null && b.rows!.isNotEmpty)
            table(b.rows!)
          else
            content(b.start, b.end, b.images),
      ],
    );
  }
}

/// 将全屏查看和就地展开源码分成两个独立操作，打开图表时才创建渲染器。
class _DiagramCard extends StatelessWidget {
  const _DiagramCard({super.key, required this.source});
  final String source;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final ios = theme.platform == TargetPlatform.iOS;
    final foreground = colors.onPrimaryContainer;
    void open() => Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => Diagram(source)),
    );
    final label = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.open_in_full_rounded, size: 19, color: foreground),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            '查看图表',
            style: theme.textTheme.titleSmall?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
    return Card.outlined(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.account_tree_outlined, color: colors.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('Mermaid 图表', style: theme.textTheme.titleMedium),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: ios
                ? cu.CupertinoButton(
                    key: const Key('mermaid-open'),
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(32),
                    padding: const EdgeInsets.all(13),
                    onPressed: open,
                    child: label,
                  )
                : FilledButton(
                    key: const Key('mermaid-open'),
                    style: FilledButton.styleFrom(
                      backgroundColor: colors.primaryContainer,
                      minimumSize: const Size(0, 48),
                      padding: const EdgeInsets.all(12),
                    ),
                    onPressed: open,
                    child: label,
                  ),
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          ExpansionTile(
            key: const Key('mermaid-source'),
            shape: const Border(),
            leading: const Icon(Icons.code_rounded),
            title: Text('查看源码', style: theme.textTheme.bodyMedium),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: SelectableText(
                  source,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontFamily: 'monospace',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 整页只运行一个本地渲染器，不注入原站地址或会话。
class Diagram extends StatefulWidget {
  const Diagram(this.source, {super.key});
  final String source;
  @override
  State<Diagram> createState() => _DiagramState();
}

/// 使用应用内静态资源，拒绝外部导航。失败时仍可复制源码。
class _DiagramState extends State<Diagram> {
  WebViewController? view;
  Timer? deadline;
  String? error;
  bool done = false;
  @override
  void initState() {
    super.initState();
    start();
  }

  @override
  void dispose() {
    deadline?.cancel();
    super.dispose();
  }

  /// 错误内容不包含私有正文。
  void fail(String message) {
    if (mounted && !done) setState(() => error = message);
  }

  Future<void> start() async {
    if (widget.source.isEmpty || widget.source.length > 50000) {
      fail('图表为空或超过 50,000 个字符');
      return;
    }
    deadline = Timer(const Duration(seconds: 30), () => fail('图表加载超时'));
    try {
      final controller = WebViewController();
      await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
      await controller.enableZoom(true);
      await controller.setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            final uri = Uri.tryParse(request.url);
            return uri?.scheme == 'file' &&
                    uri!.path.endsWith('/assets/mermaid/index.html')
                ? NavigationDecision.navigate
                : NavigationDecision.prevent;
          },
          onPageFinished: (_) async {
            try {
              await controller.runJavaScript(
                'draw(${jsonEncode(widget.source)})',
              );
              while (mounted && error == null) {
                await Future<void>.delayed(const Duration(milliseconds: 200));
                if (!mounted) return;
                final result = await controller.runJavaScriptReturningResult(
                  'window.renderState',
                );
                if (result == 1) {
                  deadline?.cancel();
                  if (mounted) setState(() => done = true);
                  break;
                }
                if (result == -1) {
                  fail('图表语法错误或不支持此图表');
                  break;
                }
              }
            } catch (_) {
              fail('图表渲染失败');
            }
          },
        ),
      );
      if (!mounted) return;
      setState(() => view = controller);
      await controller.loadFlutterAsset('assets/mermaid/index.html');
    } catch (_) {
      fail('无法载入本地图表组件');
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: detailBar(context, 'Mermaid 图表'),
    body: SafeArea(
      child: error != null
          ? ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(error!),
                const Divider(),
                SelectableText(widget.source),
              ],
            )
          : Stack(
              children: [
                if (view != null) WebViewWidget(controller: view!),
                if (!done)
                  const Center(child: CircularProgressIndicator.adaptive()),
              ],
            ),
    ),
  );
}
