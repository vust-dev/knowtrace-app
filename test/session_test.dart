/// 本机临时服务验证生成客户端、代理路径与凭据边界。
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/api/adapters/service.dart';
import 'package:knowtrace_app/core/connection.dart';
import 'package:knowtrace_app/api/generated/api.dart' show ApiException;
import 'package:knowtrace_app/data/library_repository.dart';

/// 所有会话样例均为本机临时数据。
void main() {
  test('保留前缀，拒绝 URL 凭据与查询', () {
    expect(
      serviceUri('example.org/root/').toString(),
      'https://example.org/root',
    );
    for (final raw in [
      'https://u:p@example.org',
      'https://a/?k=v',
      'file:///tmp',
    ]) {
      expect(() => serviceUri(raw), throwsFormatException);
    }
  });
  test('同源会话、写入头、重定向和过期阻断', () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final base = serviceUri('http://127.0.0.1:${server.port}/proxy');
    final service = Service(SessionClient(base));
    addTearDown(() async {
      service.client.close();
      await server.close(force: true);
    });
    final account = {
      'created_at': '',
      'deleted_at': null,
      'id': 'u',
      'is_active': true,
      'is_admin': false,
      'username': 'demo',
    };
    final seen = <String>[];
    server.listen((r) async {
      seen.add(r.uri.path);
      final res = r.response;
      res.headers.contentType = ContentType.json;
      switch (r.uri.path) {
        case '/proxy/api/v1/capabilities':
          res.write(
            jsonEncode({
              'anchor_format': 1,
              'annotation_sync': true,
              'annotation_tokens': true,
              'annotations': true,
              'api_version': 'v1',
              'server_version': '0.1.0',
              'voice_annotations': false,
            }),
          );
        case '/proxy/api/v1/auth/login':
          expect(r.headers.value('x-knowtrace'), '1');
          expect(
            jsonDecode(await utf8.decoder.bind(r).join())['username'],
            'demo',
          );
          res.cookies.add(Cookie('session', 'local')..path = '/proxy');
          res.write(jsonEncode(account));
        case '/proxy/api/v1/auth/me':
          expect(r.cookies.single.value, 'local');
          res.write(jsonEncode(account));
        case '/proxy/api/v1/jump':
          res.statusCode = 302;
          res.headers.set('location', '/elsewhere');
        default:
          res.statusCode = 401;
      }
      await res.close();
    });
    await service.probe();
    await service.login('demo', 'sample');
    expect(service.account.id, 'u');
    final client = service.client;
    expect(client.accepts(Cookie('test', 'x')..secure = true, base), isFalse);
    await expectLater(
      client.get(Uri.parse('$base/api/v1/jump')),
      throwsFormatException,
    );
    await expectLater(client.get(base.resolve('/elsewhere')), throwsStateError);
    expect(seen, hasLength(4));
    await expectLater(
      LibraryRepository(service.api).summary('u'),
      throwsA(isA<ApiException>().having((e) => e.code, 'HTTP', 401)),
    );
    expect(seen.last, '/proxy/api/v1/profiles/u/summary');
    expect(client.blocked, isTrue);
    expect(client.cookie, isNull);
  });
}
