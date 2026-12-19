/// 跨端验收样例和轻量草稿契约。
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/features/reader/blocks.dart';
import 'package:knowtrace_app/features/reader/anchors.dart';
import 'package:knowtrace_app/features/editor/editor.dart';

/// 同一份样例在手机和平板上不应造成整页水平溢出。
void main() {
  final d = ReadingText(
    File('test/fixtures/cross-platform.md').readAsStringSync(),
  );
  test('两张表格、四幅图和锚点定义', () {
    final tables = d.blocks.where((b) => b.rows != null).toList();
    expect(tables.map((b) => b.rows!.first.length), [2, 7]);
    final row = tables.last.rows![1];
    expect(row[1].align, TextAlign.center);
    expect(row[2].align, TextAlign.right);
    expect(row[3].start, row[3].end);
    expect(d.text.substring(row[4].start, row[4].end), 'A|B');
    expect(d.blocks.where((b) => b.chart != null), hasLength(4));
    expect(d.text, contains('Alice -> Bob'));
    expect(d.text, contains('digraph G'));
    expect(d.text, isNot(contains('swimlane-beta TB')));
    expect(d.text, isNot(contains('缺少右括号')));
    final start = d.text.lastIndexOf('甲😀乙丙');
    expect(
      d
          .selection(
            TextSelection(baseOffset: start + 3, extentOffset: start + 5),
          )!
          .start,
      compact(d.text.substring(0, start)).runes.length + 2,
    );
  });
  for (final width in [360.0, 1080.0]) {
    testWidgets('深色大字号表格和图表入口 $width', (tester) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          home: Scaffold(
            body: SingleChildScrollView(
              child: ReadingBlocks(
                doc: d,
                notes: const [],
                revision: 'r',
                font: 22,
                web: Uri.parse('https://example.org/#/doc/d?revision=r'),
              ),
            ),
          ),
        ),
      );
      expect(find.byType(Table), findsNWidgets(2));
      expect(find.text('Mermaid 图表'), findsNWidgets(4));
      expect(find.text('查看图表'), findsNWidgets(4));
      expect(find.text('在服务器查看此修订'), findsNothing);
      expect(find.text('点按查看离线图表'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform 展开源码不打开图表或浏览器', (tester) async {
      tester.view.physicalSize = const Size(320, 740);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      const chart = 'graph TD; A-->B';
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: platform),
          home: Scaffold(
            body: MediaQuery(
              data: const MediaQueryData(textScaler: TextScaler.linear(2)),
              child: SingleChildScrollView(
                child: ReadingBlocks(
                  doc: ReadingText('~~~mermaid\n$chart\n~~~'),
                  notes: const [],
                  revision: 'r',
                  font: 20,
                  web: Uri.parse('https://example.org/'),
                ),
              ),
            ),
          ),
        ),
      );
      final button = find.byKey(const Key('mermaid-open'));
      final source = find.byKey(const Key('mermaid-source'));
      expect(
        tester.getRect(button).bottom,
        lessThan(tester.getRect(source).top),
      );
      expect(find.text(chart), findsNothing);
      await tester.tap(find.text('查看源码'));
      await tester.pumpAndSettle();
      expect(find.text(chart), findsOneWidget);
      expect(find.byType(Diagram), findsNothing);
      await tester.tap(find.text('查看源码'));
      await tester.pumpAndSettle();
      expect(find.text(chart), findsNothing);
    });
  }
  test('手写适配器只发送轻量正文', () {
    final change = TextChange(
      title: '文',
      content: '新',
      changeSummary: '',
      baseRevisionId: 'old',
    );
    expect(jsonDecode(jsonEncode(change)), {
      'title': '文',
      'content': '新',
      'base_revision_id': 'old',
      'change_summary': '',
    });
  });
}
