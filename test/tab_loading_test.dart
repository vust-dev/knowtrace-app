/// 从主导航切入真实列表页，逐帧检查空提示、进度条和离开后的迟到响应。
library;

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/api/generated/api.dart'
    show AnnotationResult, ApiException;
import 'package:knowtrace_app/app/knowtrace.dart';
import 'package:knowtrace_app/data/reading_visit.dart';
import 'package:knowtrace_app/features/library/library_page.dart';
import 'package:knowtrace_app/ui/shared/app_tab.dart';

import 'ios_preview.dart';

/// 让查询停在本机记录或批注分页，精确控制完成时间。
class _TabNotes extends PreviewNotes {
  _TabNotes() : super(previewService());

  Completer<void>? wait;
  bool populated = false, denied = false;
  int historyLoads = 0, annotationLoads = 0;
  final jobs = <Map<String, Object?>>[];

  @override
  Future<List<Map<String, Object?>>> pending() async => jobs;

  @override
  Future<List<ReadingVisit>> readingHistory() async {
    historyLoads++;
    await wait?.future;
    if (populated) return [const ReadingVisit('0', 'p', null)];
    return visits;
  }

  @override
  Future<AnnotationResult> page(int page) async {
    annotationLoads++;
    await wait?.future;
    if (denied) throw ApiException(403, '');
    if (populated) return super.page(page);
    return AnnotationResult(items: [], total: 0);
  }
}

/// 复用登录后的知识库宿主，确保切换时走实际的页面创建和销毁流程。
Future<_TabNotes> _open(WidgetTester tester) async {
  final notes = _TabNotes();
  addTearDown(notes.service.client.close);
  await tester.pumpWidget(
    MaterialApp(
      theme: const KnowTrace().theme(Brightness.light),
      home: LibraryPage(
        service: notes.service,
        storage: notes,
        onLogout: () async {},
      ),
    ),
  );
  await tester.pumpAndSettle();
  return notes;
}

/// 只绘制切换后的第一帧，避免跳过短暂的加载提示。
Future<void> _select(WidgetTester tester, AppTab tab) async {
  await tester.tap(find.byKey(tab.navigationKey));
  await tester.pump();
}

void main() {
  final progress = find.byType(LinearProgressIndicator);
  for (final (tab, empty, loaded) in [
    (AppTab.history, '还没有阅读记录', '继续阅读'),
    (AppTab.annotations, '暂无批注', '待处理 · 移动端阅读体验设计指南'),
  ]) {
    testWidgets('${tab.label}快速加载不闪动，切回保留空提示并更新新数据', (tester) async {
      final notes = await _open(tester);
      expect((notes.historyLoads, notes.annotationLoads), (0, 0));
      notes.wait = Completer();
      await _select(tester, tab);
      expect(find.text(empty), findsNothing);
      expect(progress, findsNothing);
      await tester.pump(const Duration(milliseconds: 199));
      expect(progress, findsNothing);
      notes.wait!.complete();
      await tester.pumpAndSettle();
      expect(find.text(empty), findsOneWidget);
      final position = tester.getTopLeft(find.text(empty));
      await _select(tester, AppTab.library);
      notes.wait = Completer();
      await _select(tester, tab);
      expect(tester.getTopLeft(find.text(empty)), position);
      await tester.pump(const Duration(milliseconds: 500));
      expect(progress, findsNothing);
      expect(tester.getTopLeft(find.text(empty)), position);
      notes.populated = true;
      notes.wait!.complete();
      await tester.pumpAndSettle();
      expect(find.text(empty), findsNothing);
      expect(find.text(loaded), findsOneWidget);
      expect(notes.historyLoads + notes.annotationLoads, 2);
    });

    testWidgets('${tab.label}慢加载满 200 毫秒才提示，离开后忽略迟到结果', (tester) async {
      final notes = await _open(tester);
      notes.wait = Completer();
      await _select(tester, tab);
      await tester.pump(const Duration(milliseconds: 199));
      expect(progress, findsNothing);
      await tester.pump(const Duration(milliseconds: 1));
      expect(progress, findsOneWidget);
      await _select(tester, AppTab.library);
      notes.wait!.complete();
      await tester.pumpAndSettle();
      notes.wait = Completer();
      await _select(tester, tab);
      expect(find.text(empty), findsNothing);
      await tester.pump(const Duration(milliseconds: 200));
      expect(progress, findsOneWidget);
      notes.populated = true;
      notes.wait!.complete();
      await tester.pumpAndSettle();
      expect(progress, findsNothing);
      expect(find.text(loaded), findsOneWidget);
      await _select(tester, AppTab.library);
      notes.wait = Completer();
      await _select(tester, tab);
      expect(find.text(loaded), findsNothing);
      await _select(tester, AppTab.library);
      notes.wait!.complete();
      await tester.pumpAndSettle();
      expect(progress, findsNothing);
    });
  }

  testWidgets('新出现的本机待同步批注立即替换空提示，不必等待远端分页', (tester) async {
    final notes = await _open(tester);
    await _select(tester, AppTab.annotations);
    await tester.pumpAndSettle();
    expect(find.text('暂无批注'), findsOneWidget);
    await _select(tester, AppTab.library);
    notes.jobs.add({
      'kind': '新增',
      'state': '待同步',
      'body': '{"content":"本机输入"}',
    });
    notes.wait = Completer();
    await _select(tester, AppTab.annotations);
    await tester.pump();
    expect(find.text('本机输入'), findsOneWidget);
    expect(find.text('暂无批注'), findsNothing);
    notes.wait!.complete();
    await tester.pumpAndSettle();
    expect(find.text('本机输入'), findsOneWidget);
  });

  testWidgets('安卓两页底色一致，历史无权访问与批注同步失败均保留准确提示', (tester) async {
    final notes = await _open(tester);
    notes.visits = [const ReadingVisit('0', 'removed', null)];
    await _select(tester, AppTab.history);
    await tester.pumpAndSettle();
    expect(find.text('暂无可访问的文章'), findsOneWidget);
    final background = tester
        .widget<AppBar>(find.byType(AppBar))
        .backgroundColor;
    expect(background, isNotNull);
    await _select(tester, AppTab.annotations);
    await tester.pumpAndSettle();
    expect(
      tester.widget<AppBar>(find.byType(AppBar)).backgroundColor,
      background,
    );
    expect(find.text('暂无批注'), findsOneWidget);
    await _select(tester, AppTab.history);
    expect(find.text('暂无可访问的文章'), findsOneWidget);
    await tester.pumpAndSettle();
    await _select(tester, AppTab.annotations);
    await tester.pumpAndSettle();
    notes.denied = true;
    notes.wait = Completer();
    await tester.tap(find.byTooltip('同步'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(progress, findsOneWidget);
    notes.wait!.complete();
    await tester.pumpAndSettle();
    expect(find.text('没有访问权限，请检查账号权限'), findsOneWidget);
    expect(find.text('暂无批注'), findsNothing);
    await _select(tester, AppTab.library);
    await _select(tester, AppTab.annotations);
    expect(find.text('暂无批注'), findsNothing);
    await tester.pumpAndSettle();
  });
}
