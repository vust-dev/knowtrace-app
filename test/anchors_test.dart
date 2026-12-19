/// 跨端可见文本、锚点和配色回归样例。
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/api/generated/api.dart';
import 'package:knowtrace_app/features/reader/anchors.dart';

/// 构造当前可见的服务端批注。
PersonalAnnotation fixture() => PersonalAnnotation.fromJson({
  for (final k in PersonalAnnotation.requiredKeys) k: null,
  'id': 'x',
  'owner_id': 'u',
  'content': '想法',
  'version': 1,
  'created_at': '',
  'updated_at': '',
  'status': 'pending',
  'source': 'visible',
  'revision_id': 'r1',
  'anchor_format': 1,
  'quote': '乙丙',
  'start_offset': 2,
  'end_offset': 4,
})!;

/// 跨修订定位失败时不猜测。
void main() {
  test('Markdown 只统计可见字和代码', () {
    final d = ReadingText(
      '甲😀 [乙](https://hidden) **丙**\n\n![图片](url)\n\n`代码`\n\n~~~mermaid\nA-->B\n~~~',
    );
    expect(compact(d.text), '甲😀乙丙代码');
    final a = d.selection(
      TextSelection(
        baseOffset: d.text.indexOf('乙'),
        extentOffset: d.text.indexOf('丙') + 1,
      ),
    );
    expect(a, (quote: '乙 丙', start: 2));
    expect(d.locate(fixture(), 'r1')!.textInside(d.text), '乙 丙');
    expect(d.render([fixture()], 'r1', false).toPlainText(), d.text);
  });
  test('不可切断表情，组合字符不合并', () {
    final d = ReadingText('😀e\u0301 乙');
    expect(
      d.selection(const TextSelection(baseOffset: 1, extentOffset: 3)),
      isNull,
    );
    expect(
      d.selection(const TextSelection(baseOffset: 5, extentOffset: 6))!.start,
      3,
    );
  });
  test('配色遵守 Unicode 空白和无符号取模', () {
    expect(shade('😀'), 4);
    expect(shade('甲\u3000😀\t乙'), 5);
    expect(quoteColor('甲😀乙', true), const Color(0xff633e26));
    expect(compact('a\u0085\u00a0b'), 'ab');
  });
  test('原位置不符拒绝，新修订必须唯一或双侧上下文匹配', () {
    final n = fixture();
    final d = ReadingText('乙丙甲乙丙丁');
    expect(d.locate(n, 'r1'), isNull);
    expect(d.locate(n, 'r2'), isNull);
    n.prefix = '甲';
    n.suffix = '丁';
    expect(d.locate(n, 'r2')!.start, 3);
    n.source_ = PersonalAnnotationSource_Enum.hidden;
    expect(d.locate(n, 'r2'), isNull);
  });
}
