/// 用受控响应复现冷启动期间的慢连接、凭据过期及探测失败。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/api/adapters/service.dart';
import 'package:knowtrace_app/api/generated/api.dart';
import 'package:knowtrace_app/features/auth/auth_gate.dart';
import 'package:material_ui/material_ui.dart';

/// 分开阻塞两次请求，防止探测完成后提前露出表单。
class DelayedService extends Service {
  DelayedService(super.client);
  final probeGate = Completer<void>();
  final userGate = Completer<void>();
  @override
  Future<void> probe() async {
    await probeGate.future;
    capabilities = ServerCapabilities(
      anchorFormat: 1,
      annotationSync: true,
      annotations: true,
      annotationTokens: true,
      voiceAnnotations: false,
      apiVersion: 'v1',
      serverVersion: '9.9.9',
    );
  }

  @override
  Future<void> restore(String id) => userGate.future;
}

/// 按两段校验分别断言启动页及表单的可见性。
void main() {
  for (final offline in [false, true]) {
    testWidgets(offline ? '探测失败仍在启动页，可主动选择更换服务器' : '慢探测与慢会话校验都不露出地址框，过期才登录', (
      tester,
    ) async {
      FlutterSecureStorage.setMockInitialValues({
        'knowtrace.session.v1': jsonEncode({
          'base': 'https://example.org/prefix',
          'user': 'sample',
          'cookie': 'session=local; Path=/',
          'id': 'id',
        }),
      });
      late DelayedService service;
      await tester.pumpWidget(
        MaterialApp(
          home: AuthGate(createService: (c) => service = DelayedService(c)),
        ),
      );
      await tester.pump(const Duration(seconds: 2));
      final address = find.byKey(const Key('server-url')),
          password = find.byKey(const Key('password'));
      void expectChecking() {
        expect(find.byKey(const Key('launch')), findsOneWidget);
        expect(address, findsNothing);
        expect(password, findsNothing);
      }

      expectChecking();
      if (offline) {
        service.probeGate.completeError(const SocketException('offline'));
        await tester.pumpAndSettle();
        expectChecking();
        expect(find.text('重新连接'), findsOneWidget);
        expect(find.byKey(const Key('restore-about')), findsOneWidget);
        await tester.tap(find.text('更换服务器'));
        await tester.pumpAndSettle();
        expect(address, findsOneWidget);
      } else {
        service.probeGate.complete();
        await tester.pump();
        await tester.pump(const Duration(seconds: 2));
        expectChecking();
        service.userGate.completeError(ApiException(401, ''));
        await tester.pumpAndSettle();
        expect(password, findsOneWidget);
        expect(find.byKey(const Key('auth-about')), findsOneWidget);
        expect(address, findsNothing);
        expect(find.textContaining('example.org'), findsNothing);
        expect(find.textContaining('9.9.9'), findsNothing);
        expect(find.text('登录知识库'), findsNothing);
      }
    });
  }
}
