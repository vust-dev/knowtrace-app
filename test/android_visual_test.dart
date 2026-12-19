/// 核对 Android 的色彩分层、窄屏项目切换、分组触控与减少动画设置。
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/app/knowtrace.dart';
import 'package:knowtrace_app/ui/android/android_panels.dart';
import 'package:knowtrace_app/ui/android/android_navigation_bar.dart';
import 'package:knowtrace_app/ui/shared/app_tab.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('Android $brightness 长名称、双倍字号和关闭动效', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 700);
      addTearDown(tester.view.reset);
      var taps = 0;
      final name = '测试项目和工作空间的完整名称' * 6;
      final theme = const KnowTrace().theme(brightness);
      expect(theme.appBarTheme.titleTextStyle?.fontSize, 22);
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(320, 700),
              textScaler: TextScaler.linear(2),
              disableAnimations: true,
            ),
            child: Scaffold(
              body: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  AndroidProjectSwitch(
                    workspace: name,
                    project: name,
                    onTap: () => taps++,
                  ),
                  AndroidSettingsGroup(
                    children: [
                      ListTile(
                        key: const Key('test-history'),
                        title: const Text('阅读历史'),
                        onTap: () => taps++,
                      ),
                      const ListTile(title: Text('我的草稿')),
                    ],
                  ),
                ],
              ),
              bottomNavigationBar: AndroidNavigationBar(
                selected: AppTab.library,
                onSelected: (_) => taps++,
              ),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      final project = find.byKey(const Key('project-switch'));
      expect(tester.getSize(project).height, greaterThanOrEqualTo(48));
      expect(
        tester.widget<Text>(find.text(name)).overflow,
        TextOverflow.ellipsis,
      );
      final history = find.byKey(const Key('test-history'));
      expect(tester.getSize(history).height, greaterThanOrEqualTo(48));
      expect(
        tester
            .widget<NavigationBar>(find.byType(NavigationBar))
            .animationDuration,
        Duration.zero,
      );
      await tester.tap(project);
      await tester.tap(history);
      await tester.tap(find.byKey(AppTab.profile.navigationKey));
      await tester.pumpAndSettle();
      expect(taps, 3);
      expect(tester.takeException(), isNull);
    });
  }
}
