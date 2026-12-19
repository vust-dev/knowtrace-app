/// 使用虚拟时钟模拟长时间后台、退避、切网和迟到响应，避免依赖测试实例。
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/api/generated/api.dart' show ApiException;
import 'package:knowtrace_app/core/server_link.dart';
import 'package:knowtrace_app/ui/connection_frame.dart';

void main() {
  test('区分网络、证书、服务异常和正常业务错误', () {
    expect(
      ServerLink.failure(const SocketException('no route')),
      LinkState.unreachable,
    );
    expect(
      ServerLink.failure(TimeoutException('timeout')),
      LinkState.unreachable,
    );
    expect(
      ServerLink.failure(const HandshakeException()),
      LinkState.certificate,
    );
    expect(ServerLink.failure(ApiException(503, '')), LinkState.unavailable);
    for (final code in [401, 403, 404, 409, 429]) {
      expect(ServerLink.failure(ApiException(code, '')), isNull);
    }
  });
  testWidgets('正常业务推迟空闲探测，服务不可达时退避，后台停止，前台恢复校验', (tester) async {
    final link = ServerLink();
    final checks = <bool>[];
    bool down = true;
    link.start(
      network: const Stream.empty(),
      retryAfter: () => null,
      probe: (recovering) async {
        checks.add(recovering);
        if (down) throw const SocketException('refused');
      },
    );
    await tester.pump(const Duration(seconds: 20));
    link.report(link.epoch);
    await tester.pump(const Duration(seconds: 29));
    expect(checks, isEmpty);
    await tester.pump(const Duration(seconds: 1));
    expect(link.value, LinkState.unreachable);
    expect(checks, [false]);
    for (final delay in [5, 10, 20, 30, 60, 60]) {
      final before = checks.length;
      await tester.pump(Duration(seconds: delay - 1));
      expect(checks.length, before);
      await tester.pump(const Duration(seconds: 1));
      expect(checks.length, before + 1);
      expect(checks.last, isTrue);
    }
    link.pause();
    await tester.pump(const Duration(minutes: 5));
    expect(checks, hasLength(7));
    down = false;
    await link.resume();
    expect(link.value, LinkState.restored);
    await tester.pump(const Duration(seconds: 3));
    expect(link.value, LinkState.online);
    link.stop();
  });
  testWidgets('断网提示跨路由，重试合并，切网后迟到的成功不能消除断网提示', (tester) async {
    final link = ServerLink();
    final network = StreamController<bool>.broadcast(sync: true);
    final gate = Completer<void>();
    var probes = 0;
    link.start(
      network: network.stream,
      retryAfter: () => null,
      probe: (_) async {
        probes++;
        await gate.future;
      },
    );
    await tester.pumpWidget(
      MaterialApp(
        builder: (_, child) => ConnectionFrame(child: child!),
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () {
                ConnectionFrame.attach(context, link);
                Navigator.push<void>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const Scaffold(body: Text('正在阅读')),
                  ),
                );
              },
              child: const Text('进入'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('进入'));
    await tester.pumpAndSettle();
    network.add(false);
    await tester.pump(const Duration(minutes: 3));
    expect(find.text('网络已断开'), findsOneWidget);
    expect(find.text('正在阅读'), findsOneWidget);
    expect(probes, 0);
    await tester.tap(find.byKey(const Key('connection-retry')));
    await tester.pump();
    expect(find.text('正在重新连接…'), findsOneWidget);
    await link.check();
    expect(probes, 1);
    network.add(false);
    gate.complete();
    await tester.pump();
    expect(link.value, LinkState.offline);
    network.add(true);
    await tester.pumpAndSettle();
    expect(find.text('已恢复连接'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    expect(find.byKey(const Key('connection-banner')), findsNothing);
    expect(find.text('正在阅读'), findsOneWidget);
    link.stop();
    await network.close();
  });
}
