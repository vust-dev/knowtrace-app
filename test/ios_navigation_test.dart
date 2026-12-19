/// 用内存平台通道覆盖 UIKit 标签事件与宿主状态的双向同步。
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/ui/ios/ios_navigation_bar.dart';
import 'package:knowtrace_app/ui/ios/ios_sheets.dart';
import 'package:knowtrace_app/ui/shared/app_tab.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('原生标签栏只回传有效点击，宿主快捷入口同步选中态', (tester) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    const capability = MethodChannel('knowtrace/tabs');
    messenger.setMockMethodCallHandler(
      capability,
      (call) async => call.method == 'available',
    );
    late MethodChannel view;
    final updates = <int>[];
    messenger.setMockMethodCallHandler(SystemChannels.platform_views, (
      call,
    ) async {
      if (call.method == 'create') {
        final args = call.arguments as Map;
        expect(args['viewType'], 'knowtrace/tabs');
        view = MethodChannel('knowtrace/tabs/${args["id"]}');
        messenger.setMockMethodCallHandler(view, (message) async {
          updates.add((message.arguments as Map)['index'] as int);
          return null;
        });
      }
      return null;
    });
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
    expect(view.name, originalView);
    expect(updates.last, 3);
    await messenger.handlePlatformMessage(
      originalView,
      view.codec.encodeMethodCall(const MethodCall('select', 0)),
      (_) {},
    );
    expect(taps.last, AppTab.library);
  });
}
