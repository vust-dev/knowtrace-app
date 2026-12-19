/// 校验 iOS 连接与登录切换、密码保护和风险提示。
library;

import 'package:cupertino_ui/cupertino_ui.dart' as cu;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/features/auth/auth_gate.dart';
import 'package:material_ui/material_ui.dart';

import 'ios_auth_preview.dart' show PreviewAuthService;

/// 仅使用内存记录，取消 HTTP 警告时不应进行服务探测。
void main() {
  for (final dark in [false, true]) {
    testWidgets('iOS 登录切换及明文取消，深色模式 $dark', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 568);
      addTearDown(tester.view.reset);
      FlutterSecureStorage.setMockInitialValues({
        'knowtrace.session.v1':
            '{"base":"https://example.invalid","user":"demo"}',
      });
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            platform: TargetPlatform.iOS,
            brightness: dark ? Brightness.dark : Brightness.light,
          ),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(dark ? 2 : 1)),
            child: child!,
          ),
          home: const AuthGate(createService: PreviewAuthService.new),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('demo'), findsOneWidget);
      expect(
        tester
            .widget<cu.CupertinoTextField>(find.byKey(const Key('password')))
            .obscureText,
        isTrue,
      );
      final submit = find.byKey(const Key('auth-submit'));
      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await tester.pumpAndSettle();
      expect(find.text('请输入用户名和密码'), findsOneWidget);
      final change = find.byKey(const Key('auth-change-server'));
      await tester.ensureVisible(change);
      await tester.pumpAndSettle();
      await tester.tap(change);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('server-url')),
        'http://example.invalid',
      );
      await tester.ensureVisible(submit);
      await tester.pumpAndSettle();
      await tester.tap(submit);
      await tester.pumpAndSettle();
      expect(find.byType(cu.CupertinoAlertDialog), findsOneWidget);
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(find.text('http://example.invalid'), findsOneWidget);
      expect(find.byKey(const Key('password')), findsNothing);
    });
  }
}
