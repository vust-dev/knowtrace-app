/// 覆盖实际阅读、批注面板和离线编辑退出，所有响应均来自内存样本。
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/core/server_link.dart';
import 'package:knowtrace_app/data/library_repository.dart';
import 'package:knowtrace_app/features/reader/reader.dart';
import 'package:knowtrace_app/features/reader/blocks.dart';
import 'package:knowtrace_app/features/editor/editor.dart';

import 'package:knowtrace_app/ui/ios/ios_reading.dart';

import 'ios_preview.dart';

/// 复用模拟器入口的文章数据，按手机宽度模拟键盘和辅助字号。
Future<PreviewNotes> openReader(WidgetTester tester, {double scale = 1}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(320, 700);
  addTearDown(tester.view.reset);
  final service = previewService();
  final notes = PreviewNotes(service);
  addTearDown(service.client.close);
  addTearDown(notes.dispose);
  await tester.pumpWidget(
    MaterialApp(
      theme: ThemeData(
        platform: TargetPlatform.iOS,
        brightness: scale > 1 ? Brightness.dark : Brightness.light,
      ),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('zh', 'CN')],
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: Reader(
        id: '0',
        notes: notes,
        repo: LibraryRepository(service.api),
        editable: true,
      ),
    ),
  );
  await tester.pumpAndSettle();
  expect(find.byType(ReadingBlocks), findsOneWidget);
  return notes;
}

void main() {
  testWidgets('单次合并移动从按下点计距，短滑与正文横滑不触发退出', (tester) async {
    var exits = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: IosEditorEdge(leave: () => exits++, child: const Scaffold()),
      ),
    );
    for (final (start, end) in [(6.0, 45.0), (40.0, 260.0), (6.0, 260.0)]) {
      final gesture = await tester.startGesture(Offset(start, 200));
      await gesture.moveTo(Offset(end, 200));
      await gesture.up();
      await tester.pump();
      expect(exits, start == 6 && end == 260 ? 1 : 0);
    }
  });

  testWidgets('窄屏菜单和宽屏直接入口都能查看历史，切换布局保留正文', (tester) async {
    await openReader(tester);
    await tester.tap(find.byKey(const Key('reader-more')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('历史修订'));
    await tester.pumpAndSettle();
    expect(find.text('查看最新版'), findsOneWidget);
    expect(find.textContaining('更新阅读建议'), findsOneWidget);
    await tester.tap(find.text('查看最新版'));
    await tester.pumpAndSettle();
    tester.view.physicalSize = const Size(1024, 768);
    await tester.pumpAndSettle();
    expect(find.byTooltip('编辑文章'), findsOneWidget);
    expect(find.byTooltip('历史修订'), findsOneWidget);
    expect(find.byType(ReadingBlocks), findsOneWidget);
    await tester.tap(find.byTooltip('历史修订'));
    await tester.pumpAndSettle();
    expect(find.text('查看最新版'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('选区避让、批注列表、全文输入及键盘取消后保留阅读位置', (tester) async {
    await openReader(tester);
    const add = Key('note-new');
    final scroll = tester
        .widget<SingleChildScrollView>(find.byKey(const ValueKey('r')))
        .controller!;
    scroll.jumpTo(80);
    await tester.pumpAndSettle();
    final selectable = tester.widget<SelectableText>(
      find.byType(SelectableText).first,
    );
    selectable.onSelectionChanged!(
      const TextSelection(baseOffset: 0, extentOffset: 2),
      SelectionChangedCause.longPress,
    );
    await tester.pumpAndSettle();
    expect(find.byKey(add).hitTestable(), findsNothing);
    selectable.onSelectionChanged!(
      const TextSelection.collapsed(offset: 1),
      SelectionChangedCause.tap,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('reader-notes')));
    await tester.pumpAndSettle();
    expect(find.text('查看原文 R1'), findsOneWidget);
    await tester.tap(find.byTooltip('关闭'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(add));
    await tester.pumpAndSettle();
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.enterText(find.byKey(const Key('note-input')), '私人输入');
    await tester.pumpAndSettle();
    expect(
      tester.getBottomLeft(find.byKey(const Key('note-save'))).dy,
      lessThanOrEqualTo(400),
    );
    await tester.tap(find.text('取消'));
    tester.view.resetViewInsets();
    await tester.pumpAndSettle();
    expect(scroll.offset, closeTo(80, 1));
    expect(tester.takeException(), isNull);
  });
  for (final scale in [1.0, 2.0]) {
    testWidgets('iOS 编辑器 $scale 倍字号，左缘返回及按钮都核对未同步输入', (tester) async {
      final notes = await openReader(tester, scale: scale);
      await tester.tap(find.byKey(const Key('reader-more')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('编辑文章'));
      await tester.pumpAndSettle();
      expect(find.byType(ArticleEditor), findsOneWidget);
      await tester.tap(find.byTooltip('预览'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('编辑'));
      await tester.pumpAndSettle();
      notes.service.client.link.value = LinkState.offline;
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      await tester.enterText(find.byKey(const ValueKey('标题')), '本机未同步输入');
      await tester.pumpAndSettle();
      expect(find.text('已保存到本机，尚未同步'), findsOneWidget);
      expect(tester.takeException(), isNull);
      tester.view.resetViewInsets();
      await tester.pumpAndSettle();
      await tester.dragFrom(const Offset(5, 310), const Offset(180, 0));
      await tester.pumpAndSettle();
      expect(find.text('保留本机输入？'), findsOneWidget);
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(find.text('本机未同步输入'), findsOneWidget);
      await tester.tap(find.byKey(const Key('ios-back')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('保留并返回'));
      await tester.pumpAndSettle();
      expect(find.byType(ArticleEditor), findsNothing);
      expect((await notes.history('edit:0')).first, '本机未同步输入');
      expect(tester.takeException(), isNull);
    });
  }
}
