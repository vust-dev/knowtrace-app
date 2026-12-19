/// 使用回环服务模拟自托管实例停机，不切换测试账号或停用共享实例。
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/api/adapters/service.dart';
import 'package:knowtrace_app/api/generated/api.dart';
import 'package:knowtrace_app/core/connection.dart';
import 'package:knowtrace_app/core/server_link.dart';

void main() {
  test('项目记忆权限可由生成客户端往返解析', () {
    final scope = TokenScope.fromJson('context:manage');
    expect(scope, TokenScope.contextColonManage);
    expect(scope?.toJson(), 'context:manage');
  });

  test('服务故障、停止监听和恢复后重新校验', () async {
    final address = InternetAddress.loopbackIPv4;
    var server = await HttpServer.bind(address, 0);
    final port = server.port;
    addTearDown(() async {
      await server.close(force: true);
    });
    final service = Service(SessionClient(Uri.parse('http://127.0.0.1:$port')));
    final client = service.client;
    addTearDown(client.close);
    final link = client.link;
    link.start(
      network: const Stream.empty(),
      retryAfter: () => null,
      probe: (_) async {
        client.renewTransport();
        await service.probe();
      },
    );
    server.listen((request) {
      request.response.statusCode = 503;
      request.response.close();
    });
    await expectLater(service.probe(), throwsA(anything));
    expect(link.value, LinkState.unavailable);
    await server.close(force: true);
    await link.check();
    expect(link.value, LinkState.unreachable);
    server = await HttpServer.bind(address, port);
    var supportsContext = false;
    server.listen((request) {
      request.response.headers.contentType = ContentType.json;
      request.response.write(
        '{"anchor_format":1,"annotation_sync":true,"annotation_tokens":true,'
        '"annotations":true,"api_version":"v1","personal_drafts":true,'
        '${supportsContext ? '"project_context":true,' : ''}'
        '"server_version":"0.1.0","voice_annotations":false}',
      );
      request.response.close();
    });
    await link.check();
    expect(link.value, LinkState.restored);
    expect(service.capabilities.projectContext, isNull);
    supportsContext = true;
    await service.probe();
    expect(service.capabilities.projectContext, isTrue);
  });
}
