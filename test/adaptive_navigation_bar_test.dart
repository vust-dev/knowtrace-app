/// 验证两个平台对同一个页面状态的响应及底部安全区。
library;

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoTabBar;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/ui/adaptive/adaptive_navigation_bar.dart';
import 'package:knowtrace_app/ui/shared/app_tab.dart';

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform 的主导航由宿主控制，支持外部跳转和底部安全区', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 640);
      tester.view.viewPadding = const FakeViewPadding(bottom: 34);
      tester.view.padding = const FakeViewPadding(bottom: 34);
      addTearDown(tester.view.reset);
      final selected = ValueNotifier(AppTab.library);
      addTearDown(selected.dispose);
      final taps = <AppTab>[];
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: platform, brightness: Brightness.dark),
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          supportedLocales: const [Locale('zh', 'CN')],
          home: Scaffold(
            bottomNavigationBar: ValueListenableBuilder(
              valueListenable: selected,
              builder: (_, tab, _) =>
                  AdaptiveNavigationBar(selected: tab, onSelected: taps.add),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final ios = platform == TargetPlatform.iOS;
      expect(find.byType(CupertinoTabBar), ios ? findsOneWidget : findsNothing);
      expect(find.byType(NavigationBar), ios ? findsNothing : findsOneWidget);
      int currentIndex() => ios
          ? tester
                .widget<CupertinoTabBar>(find.byType(CupertinoTabBar))
                .currentIndex
          : tester
                .widget<NavigationBar>(find.byType(NavigationBar))
                .selectedIndex;
      expect(AppTab.values.map((tab) => tab.label), [
        '知识库',
        '阅读历史',
        '我的批注',
        '我的',
      ]);
      for (final tab in AppTab.values) {
        final label = find.text(tab.label);
        expect(tester.getBottomLeft(label).dy, lessThanOrEqualTo(606));
        await tester.tap(find.byKey(tab.navigationKey));
        await tester.pumpAndSettle();
        expect(currentIndex(), 0);
      }
      expect(taps, AppTab.values);
      for (final tab in [AppTab.profile, AppTab.annotations, AppTab.library]) {
        selected.value = tab;
        await tester.pumpAndSettle();
        expect(currentIndex(), tab.index);
        expect(find.byKey(tab.navigationKey), findsOneWidget);
      }
      expect(taps, AppTab.values);
    });
  }
}
