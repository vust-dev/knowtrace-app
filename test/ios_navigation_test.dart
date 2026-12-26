/// 用内存平台通道覆盖 UIKit 标签事件与宿主状态的双向同步。
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/ui/ios/ios_navigation_bar.dart';
import 'package:knowtrace_app/ui/ios/ios_sheets.dart';
import 'package:knowtrace_app/ui/shared/app_tab.dart';
import 'package:material_ui/material_ui.dart';

/// 记录底栏创建的视图和宿主同步的选中项，便于验证窗口变化后仍复用原视图。
List<MethodChannel> _mockTabs(WidgetTester tester, List<int> updates) {
  final messenger = tester.binding.defaultBinaryMessenger;
  const capability = MethodChannel('knowtrace/tabs');
  messenger.setMockMethodCallHandler(
    capability,
    (call) async => call.method == 'available',
  );
  final views = <MethodChannel>[];
  messenger.setMockMethodCallHandler(SystemChannels.platform_views, (
    call,
  ) async {
    if (call.method == 'create') {
      final args = call.arguments as Map;
      expect(args['viewType'], 'knowtrace/tabs');
      final view = MethodChannel('knowtrace/tabs/${args["id"]}');
      views.add(view);
      messenger.setMockMethodCallHandler(view, (message) async {
        updates.add((message.arguments as Map)['index'] as int);
        return null;
      });
    }
    return null;
  });
  addTearDown(() {
    messenger.setMockMethodCallHandler(capability, null);
    messenger.setMockMethodCallHandler(SystemChannels.platform_views, null);
    for (final view in views) {
      messenger.setMockMethodCallHandler(view, null);
    }
  });
  return views;
}

void main() {
  testWidgets('原生底栏随 iPad 窗口宽度调整，旋转和分屏保持居中与选中态', (tester) async {
    final selections = <int>[];
    final views = _mockTabs(tester, selections);
    addTearDown(tester.view.reset);
    addTearDown(tester.view.display.reset);
    tester.view.devicePixelRatio = 2;
    tester.view.viewPadding = const FakeViewPadding(bottom: 40);
    tester.view.display.size = const Size(1512, 2316);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: IosNavigationBar(
            selected: AppTab.annotations,
            onSelected: (_) => fail('调整尺寸不应触发标签切换'),
          ),
        ),
      ),
    );

    /// 窗口变矮不会改变横排布局，窄窗和横屏手机保留原来的紧凑宽度。
    Future<void> check(Size window, double width) async {
      tester.view.physicalSize = window * 2;
      await tester.pumpAndSettle();
      final rect = tester.getRect(find.byType(UiKitView));
      expect(rect.size, Size(width, 84));
      expect(rect.center.dx, window.width / 2);
      expect(rect.bottom, window.height);
    }

    await check(const Size(756, 1158), 560);
    await check(const Size(1158, 756), 560);
    await check(const Size(740, 500), 560);
    await check(const Size(375, 1035), 320);
    await check(const Size(300, 700), 300);
    tester.view.display.size = const Size(804, 1748);
    await check(const Size(402, 874), 320);
    await check(const Size(874, 402), 320);
    expect(views, hasLength(1));
    expect(selections, isNotEmpty);
    expect(selections, everyElement(AppTab.annotations.index));
  });

  testWidgets('原生标签栏只回传有效点击，宿主快捷入口同步选中态', (tester) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    final updates = <int>[];
    final views = _mockTabs(tester, updates);
    final taps = <AppTab>[];
    final selected = ValueNotifier(AppTab.library);
    addTearDown(selected.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: ValueListenableBuilder(
            valueListenable: selected,
            builder: (_, tab, _) =>
                IosNavigationBar(selected: tab, onSelected: taps.add),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final view = views.single;
    final native = tester.widget<UiKitView>(find.byType(UiKitView));
    expect((native.creationParams as Map)['labels'], [
      '知识库',
      '阅读历史',
      '我的批注',
      '我的',
    ]);
    expect(updates.last, 0);
    for (final index in [-1, 1, 2, 4]) {
      await messenger.handlePlatformMessage(
        view.name,
        view.codec.encodeMethodCall(MethodCall('select', index)),
        (_) {},
      );
    }
    expect(taps, [AppTab.history, AppTab.annotations]);
    selected.value = AppTab.profile;
    await tester.pumpAndSettle();
    expect(updates.last, 3);
    expect(taps, hasLength(2));

    // 模拟项目选择面板覆盖首页，确认底层标签栏停止绘制且不响应迟到的点击。
    final bar = find.byType(IosNavigationBar);
    final size = tester.getSize(bar);
    final context = tester.element(bar);
    final originalView = view.name;
    final sheet = showContentSheet<void>(
      context,
      (_, controller) => ListView(
        controller: controller,
        children: const [Text('工作空间 · 设计团队')],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('工作空间 · 设计团队'), findsOneWidget);
    expect(find.byType(UiKitView), findsNothing);
    expect(tester.getSize(bar), size);
    await messenger.handlePlatformMessage(
      originalView,
      view.codec.encodeMethodCall(const MethodCall('select', 0)),
      (_) {},
    );
    expect(taps, hasLength(2));
    Navigator.of(context).pop();
    await tester.pumpAndSettle();
    await sheet;
    expect(find.byType(UiKitView), findsOneWidget);
    expect(views.single.name, originalView);
    expect(updates.last, 3);
    await messenger.handlePlatformMessage(
      originalView,
      view.codec.encodeMethodCall(const MethodCall('select', 0)),
      (_) {},
    );
    expect(taps.last, AppTab.library);
  });
}
