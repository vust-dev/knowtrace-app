/// 跨项目访问记录不保存标题，未授权目录和时间未知的旧记录分别处理。
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/data/reading_visit.dart';
import 'package:knowtrace_app/data/library_repository.dart';
import 'package:knowtrace_app/features/history/reading_history.dart';

import 'ios_preview.dart';

void main() {
  test('访问顺序去重、最多三十条，日期按本地自然日分组', () {
    final now = DateTime(2026, 1, 1, 0, 2);
    final old = List.generate(30, (i) => ReadingVisit('$i', 'p', null));
    final latest = ReadingVisit('2', 'other', now);
    final list = latest.prependTo(old);
    expect(list.first.project, 'other');
    expect(list.where((v) => v.id == '2'), hasLength(1));
    expect(ReadingVisit('new', 'p', now).prependTo(list).last.id, '28');
    final saved = ReadingVisit.fromJson(jsonDecode(jsonEncode(latest)));
    expect(saved.time, now);
    expect(saved.group(now), '今天');
    expect(old.first.group(now), '更早');
    expect(
      ReadingVisit('a', 'p', DateTime(2025, 12, 31, 23, 55)).group(now),
      '昨天',
    );
  });
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform 续读去重、过滤撤权及已删记录，取消和清空互不混淆', (tester) async {
      final service = previewService();
      final notes = PreviewNotes(service);
      addTearDown(notes.dispose);
      addTearDown(service.client.close);
      final now = DateTime.now();
      notes.visits = [
        ReadingVisit('0', 'removed', now),
        ReadingVisit('99', 'p', now),
        ReadingVisit('1', 'p', now),
        ReadingVisit('2', 'p', now),
        ReadingVisit('3', 'p', DateTime(now.year, now.month, now.day - 1)),
        const ReadingVisit('4', 'p', null),
      ];
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: platform),
          home: ReadingHistory(
            notes: notes,
            repo: LibraryRepository(service.api),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('history-0')), findsNothing);
      expect(find.byKey(const Key('history-99')), findsNothing);
      expect(find.byKey(const Key('history-1')), findsOneWidget);
      for (final label in ['继续阅读', '今天', '昨天', '更早']) {
        expect(find.text(label), findsOneWidget);
      }
      expect(find.text('KnowTrace'), findsNWidgets(4));
      await tester.tap(find.byKey(const Key('history-clear')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(notes.visits, hasLength(6));
      await tester.tap(find.byKey(const Key('history-clear')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('清空'));
      await tester.pumpAndSettle();
      expect(notes.visits, isEmpty);
      expect(find.text('还没有阅读记录'), findsOneWidget);
    });
  }
}
