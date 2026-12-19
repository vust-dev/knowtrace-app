/// Android 输入面板、阅读按钮与批注分页使用内存样例，不提交真实批注。
library;

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/api/generated/api.dart' show AnnotationResult;
import 'package:knowtrace_app/features/annotations/panel.dart';
import 'package:knowtrace_app/ui/android/android_actions.dart';

import 'ios_preview.dart';

/// 可控制保存结果及空列表的本地替身。
class _TestNotes extends PreviewNotes {
  _TestNotes(super.service);
  final result = Completer<String>();
  int attempts = 0;
  @override
  Future<String> create(
    String doc,
    String revision,
    String content,
    String? quote,
    int? start,
  ) {
    attempts++;
    return result.future;
  }

  @override
  Future<AnnotationResult> page(int page) async =>
      AnnotationResult(items: [], total: 0);
}

void main() {
  testWidgets('键盘上方保留操作，保存中防重复，失败后保留输入且可取消', (tester) async {
    final notes = _TestNotes(previewService());
    addTearDown(notes.dispose);
    addTearDown(notes.service.client.close);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 640);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => compose(context, notes, doc: '0', revision: 'r'),
              child: const Text('打开'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('打开'));
    await tester.pumpAndSettle();
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();
    final save = find.byKey(const Key('note-save'));
    final cancel = find.byKey(const Key('note-cancel'));
    final input = find.byKey(const Key('note-input'));
    expect(tester.getBottomLeft(save).dy, lessThanOrEqualTo(340));
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(notes.attempts, 0);
    await tester.enterText(input, '保留这句话');
    await tester.tap(save);
    await tester.tap(save);
    await tester.pump();
    expect(notes.attempts, 1);
    expect(tester.widget<FilledButton>(cancel).onPressed, isNull);
    notes.result.completeError(StateError('存储失败'));
    await tester.pumpAndSettle();
    expect(find.textContaining('未保存'), findsOneWidget);
    expect(find.text('保留这句话'), findsOneWidget);
    await tester.tap(cancel);
    await tester.pumpAndSettle();
    expect(input, findsNothing);
    expect(notes.attempts, 1);
  });
  testWidgets('空列表禁止翻页，单篇文章不显示分页', (tester) async {
    final notes = _TestNotes(previewService());
    addTearDown(notes.dispose);
    addTearDown(notes.service.client.close);
    await tester.pumpWidget(MaterialApp(home: NotePanel(notes: notes)));
    await tester.pumpAndSettle();
    expect(find.text('暂无批注'), findsOneWidget);
    for (final label in ['上一页', '下一页']) {
      expect(
        tester
            .widget<IconButton>(
              find.widgetWithIcon(
                IconButton,
                label == '上一页' ? Icons.chevron_left : Icons.chevron_right,
              ),
            )
            .onPressed,
        isNull,
      );
    }
    await tester.pumpWidget(
      MaterialApp(
        home: NotePanel(key: const Key('article'), notes: notes, doc: '0'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('notes-pager')), findsNothing);
  });
  testWidgets('窄屏和横屏大字号的阅读主次按钮分别触发', (tester) async {
    final events = <String>[];
    for (final size in [
      const Size(320, 640),
      const Size(720, 320),
      const Size(1024, 760),
    ]) {
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(
              size: size,
              textScaler: const TextScaler.linear(2),
            ),
            child: Center(
              child: SizedBox(
                width: size.width,
                child: AndroidReadingTools(
                  openNotes: () => events.add('notes'),
                  addNote: () => events.add('new'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.byKey(const Key('reader-notes')));
      await tester.tap(find.byKey(const Key('note-new')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
    expect(events, ['notes', 'new', 'notes', 'new', 'notes', 'new']);
  });
}
