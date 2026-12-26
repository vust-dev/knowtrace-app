/// 验证登录框之间的输入法交接信号，系统安全键盘的可见性另在小米真机验证。
library;

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/features/auth/auth_gate.dart';
import 'package:material_ui/material_ui.dart';

import 'ios_auth_preview.dart' show PreviewAuthService;

/// 使用离线登录表单，捕获发往 Android 的调用且不持久化输入。
Future<List<String>> openLogin(WidgetTester tester) async {
  const channel = MethodChannel('knowtrace/login-ime');
  final calls = <String>[];
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(channel, (call) async {
    expectSync(call.arguments, isNull);
    calls.add(call.method);
    return null;
  });
  addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  FlutterSecureStorage.setMockInitialValues({
    'knowtrace.session.v1': '{"base":"https://example.invalid","user":"demo"}',
  });
  await tester.pumpWidget(
    MaterialApp(
      theme: ThemeData(platform: TargetPlatform.android),
      home: const AuthGate(createService: PreviewAuthService.new),
    ),
  );
  await tester.pumpAndSettle();
  return calls;
}

/// 只有两个输入框直接交接才允许恢复键盘，退出或失焦时必须撤销。
void main() {
  final username = find.byKey(const Key('username'));
  final password = find.byKey(const Key('password'));

  testWidgets('用户名和密码单击互换，每次交接只通知一次，重复点按不重启', (tester) async {
    final calls = await openLogin(tester);
    await tester.enterText(username, 'sample');
    await tester.pumpAndSettle();
    expect(calls, isEmpty);
    await tester.tap(password);
    await tester.pumpAndSettle();
    final field = tester.widget<TextField>(password);
    expect(field.focusNode!.hasPrimaryFocus, isTrue);
    expect(field.obscureText, isTrue);
    expect(field.enableSuggestions, isFalse);
    expect(field.controller!.text, isEmpty);
    expect(tester.widget<TextField>(username).controller!.text, 'sample');
    expect(calls, ['switch']);

    await tester.tap(password);
    await tester.pumpAndSettle();
    expect(calls, ['switch']);
    await tester.tap(username);
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextField>(username).focusNode!.hasPrimaryFocus,
      isTrue,
    );
    expect(calls, ['switch', 'switch']);
    FocusManager.instance.primaryFocus!.unfocus();
    await tester.pumpAndSettle();
    expect(calls, ['switch', 'switch', 'cancel']);
    await tester.tap(password);
    await tester.pumpAndSettle();
    expect(calls, ['switch', 'switch', 'cancel']);
  });

  testWidgets('下一项切换到密码框，离开登录表单时撤销输入法交接', (tester) async {
    final calls = await openLogin(tester);
    await tester.tap(username);
    await tester.pumpAndSettle();
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextField>(password).focusNode!.hasPrimaryFocus,
      isTrue,
    );
    expect(calls, ['switch']);
    await tester.tap(find.text('更换服务器并清除信任设置'));
    await tester.pumpAndSettle();
    expect(password, findsNothing);
    expect(find.byKey(const Key('server-url')), findsOneWidget);
    expect(calls, ['switch', 'cancel']);
  });
}
