/// 检查顶栏、批注分页和浮动操作的样式、点击范围与独立回调。
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/api/generated/api.dart' show AnnotationResult;
import 'package:knowtrace_app/features/annotations/panel.dart';
import 'package:knowtrace_app/features/editor/editor_toolbar.dart';
import 'package:knowtrace_app/ui/ios/ios_reading.dart';

import 'ios_preview.dart';

/// 第一页填满，第二页只留一条，用同一页面验证翻页后的布局。
class _Pages extends PreviewNotes {
  _Pages(super.service);
  @override
  Future<AnnotationResult> page(int page) async {
    final item = (await list('0')).first;
    return AnnotationResult(
      items: List.filled(page == 1 ? 20 : 1, item),
      total: 21,
    );
  }
}

/// 在内存中记录保存请求，避免验收按钮时向服务器写入批注。
class _ComposerNotes extends PreviewNotes {
  _ComposerNotes(super.service);
  final saved = <String>[];

  @override
  Future<String> create(
    String doc,
    String revision,
    String content,
    String? quote,
    int? start,
  ) async {
    saved.add(content);
    return 'sample';
  }
}

/// 模拟支持 UIKit 按钮的引擎，用例结束后恢复 Cupertino 兼容路径。
void _enableNativeButtons(WidgetTester tester) {
  final messenger = tester.binding.defaultBinaryMessenger;
  const tabs = MethodChannel('knowtrace/tabs');
  addTearDown(() {
    messenger.setMockMethodCallHandler(tabs, null);
    messenger.setMockMethodCallHandler(SystemChannels.platform_views, null);
  });
  messenger.setMockMethodCallHandler(tabs, (call) async => true);
  messenger.setMockMethodCallHandler(
    SystemChannels.platform_views,
    (call) async => null,
  );
}

/// 核对交给 UIKit 的实际视图尺寸和图标字号，避免用底板尺寸替代点击区域。
Map<Object?, Object?> _iconParams(WidgetTester tester, Finder button) {
  final view = find.descendant(of: button, matching: find.byType(UiKitView));
  expect(tester.getSize(view), const Size.square(44));
  final params =
      tester.widget<UiKitView>(view).creationParams as Map<Object?, Object?>;
  expect(params['symbolSize'], 16);
  return params;
}

void main() {
  testWidgets('原生顶栏返回、预览和提交均无背景，只有提交使用主题主色', (tester) async {
    _enableNativeButtons(tester);
    final theme = ThemeData(platform: TargetPlatform.iOS);
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Builder(
          builder: (context) => Scaffold(
            appBar: editorBar(
              context,
              preview: false,
              onBack: () {},
              onPreview: () {},
              onSubmit: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    for (final key in ['ios-back', 'editor-preview', 'editor-submit']) {
      final params = _iconParams(tester, find.byKey(Key(key)));
      expect(params['plain'], isTrue);
      expect(params.containsKey('diameter'), isFalse);
      final colors = theme.colorScheme;
      final color = key == 'editor-submit' ? colors.primary : colors.onSurface;
      expect(params['color'], color.toARGB32());
    }
  });

  testWidgets('深色批注页同步图标无背景，翻页仍保留玻璃底板', (tester) async {
    _enableNativeButtons(tester);
    final service = previewService();
    final notes = PreviewNotes(service);
    addTearDown(service.client.close);
    addTearDown(notes.dispose);
    final theme = ThemeData(
      platform: TargetPlatform.iOS,
      brightness: Brightness.dark,
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: NotePanel(notes: notes),
      ),
    );
    await tester.pumpAndSettle();
    final sync = _iconParams(tester, find.byTooltip('同步'));
    expect(sync['plain'], isTrue);
    expect(sync.containsKey('diameter'), isFalse);
    expect(sync['color'], theme.colorScheme.onSurface.toARGB32());
    for (final label in ['上一页', '下一页']) {
      final pager = _iconParams(tester, find.byTooltip(label));
      expect(pager['plain'], isNot(true));
      expect(pager['diameter'], 32);
    }
  });

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform 长列表滚动与短列表翻页后，分页器都贴在底栏上方', (tester) async {
      final service = previewService();
      final notes = _Pages(service);
      addTearDown(service.client.close);
      addTearDown(notes.dispose);
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: platform),
          home: Scaffold(
            body: NotePanel(notes: notes),
            bottomNavigationBar: const SizedBox(height: 88),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final pager = find.byKey(const Key('notes-pager'));
      final bottom = tester.getBottomLeft(pager).dy;
      expect(bottom, platform == TargetPlatform.iOS ? 508 : 512);
      if (platform == TargetPlatform.iOS) {
        for (final label in ['上一页', '下一页']) {
          expect(tester.getSize(find.byTooltip(label)), const Size.square(44));
        }
      }
      await tester.drag(find.byType(ListView), const Offset(0, -350));
      await tester.pumpAndSettle();
      expect(tester.getBottomLeft(pager).dy, bottom);
      final next = find.byTooltip('下一页');
      await tester.tapAt(tester.getCenter(next) + const Offset(19, 0));
      await tester.pumpAndSettle();
      expect(find.text('第 2 页 · 共 21 条'), findsOneWidget);
      expect(tester.getBottomLeft(pager).dy, bottom);
      await tester.tap(next);
      await tester.pumpAndSettle();
      expect(find.text('第 2 页 · 共 21 条'), findsOneWidget);
      await tester.tap(find.byTooltip('上一页'));
      await tester.pumpAndSettle();
      expect(find.text('第 1 页 · 共 21 条'), findsOneWidget);
    });
  }
  testWidgets('原生按钮各自回传批注列表和全文输入操作', (tester) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      const MethodChannel('knowtrace/tabs'),
      (call) async => true,
    );
    final ids = <int>[];
    messenger.setMockMethodCallHandler(SystemChannels.platform_views, (
      call,
    ) async {
      if (call.method == 'create') ids.add(call.arguments['id'] as int);
      return null;
    });
    final events = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: IosReadingTools(
            openNotes: () => events.add('open'),
            addNote: () => events.add('add'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(ids, hasLength(2));
    for (final id in ids) {
      await messenger.handlePlatformMessage(
        'knowtrace/reading-tools/$id',
        const StandardMethodCodec().encodeMethodCall(const MethodCall('press')),
        (_) {},
      );
    }
    expect(events, ['open', 'add']);
  });
  testWidgets('原生批注按钮分别处理空白校验、取消及有效保存', (tester) async {
    final service = previewService();
    final notes = _ComposerNotes(service);
    addTearDown(service.client.close);
    addTearDown(notes.dispose);
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      const MethodChannel('knowtrace/tabs'),
      (call) async => true,
    );
    final buttons = <String, int>{};
    messenger.setMockMethodCallHandler(SystemChannels.platform_views, (
      call,
    ) async {
      if (call.method == 'create') {
        final args = const StandardMessageCodec().decodeMessage(
          ByteData.sublistView(call.arguments['params'] as Uint8List),
        ) as Map;
        buttons[args['identifier'] as String] = call.arguments['id'] as int;
        expect(args.containsKey('diameter'), isFalse);
        expect(args.containsKey('symbolSize'), isFalse);
        expect(args['primary'], args['identifier'] == 'note-save');
      }
      return null;
    });
    // 模拟 UIKit 触发的点击，仅通过真实的通道进入编辑逻辑。
    Future<void> press(String name) async {
      await messenger.handlePlatformMessage(
        'knowtrace/reading-tools/${buttons[name]}',
        const StandardMethodCodec().encodeMethodCall(const MethodCall('press')),
        (_) {},
      );
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.iOS),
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
    expect(buttons.keys, containsAll(['note-cancel', 'note-save']));
    await press('note-save');
    expect(find.text('请输入 1 至 10000 个字符'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('note-input')), '测试文字');
    await press('note-cancel');
    expect(find.byKey(const Key('note-input')), findsNothing);
    expect(notes.saved, isEmpty);
    await tester.tap(find.text('打开'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('note-input')), '有效批注');
    await press('note-save');
    expect(notes.saved, ['有效批注']);
    expect(find.byKey(const Key('note-input')), findsNothing);
  });
}
