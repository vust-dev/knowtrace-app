/// 验证个人中心在窄屏大字号下仍可读取完整服务器信息。
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/core/server_link.dart';
import 'package:knowtrace_app/features/profile/profile.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('连接状态切换不增加行高，长按可读完整地址和状态', (tester) async {
    final address = Uri.parse('https://example.org:9999/long/proxy/path');
    for (final theme in [ThemeData.light(), ThemeData.dark()]) {
      final colors = <LinkState, Color>{};
      for (final state in LinkState.values) {
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            themeAnimationDuration: Duration.zero,
            home: Scaffold(
              body: Center(
                child: MediaQuery(
                  data: const MediaQueryData(textScaler: TextScaler.linear(2)),
                  child: SizedBox(
                    width: 160,
                    child: ProfileServerAddress(address, state),
                  ),
                ),
              ),
            ),
          ),
        );
        final dot = tester.widget<DecoratedBox>(
          find.byKey(const Key('profile-server-status')),
        );
        colors[state] = (dot.decoration as BoxDecoration).color!;
        final text = tester.widget<Text>(find.text(address.toString()));
        expect(text.maxLines, 1);
        expect(text.semanticsLabel, contains(state.label));
        expect(find.text(state.label), findsNothing);
        expect(tester.takeException(), isNull);
      }
      expect(colors.values.toSet(), hasLength(4));
      expect(colors[LinkState.online], colors[LinkState.restored]);
      expect(colors[LinkState.certificate], colors[LinkState.unavailable]);
    }
    await tester.longPress(find.byKey(const Key('profile-server-status')));
    await tester.pumpAndSettle();
    expect(find.text('已恢复连接\n$address'), findsOneWidget);
  });
}
