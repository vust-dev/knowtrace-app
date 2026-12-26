/// 在回环服务上核对真实会话、条件头、并发和取消行为。
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/api/generated/api.dart'
    show ApiException, ArticleDetail, RevisionDetail;
import 'package:knowtrace_app/core/connection.dart';
import 'package:knowtrace_app/data/article_images.dart';

const id = '11111111-1111-1111-1111-111111111111';

/// 两种修订共用相同的图片尺寸编码。
void main() {
  test('当前与历史响应都能解析可选的嵌套尺寸', () {
    final fields = <String, dynamic>{
      'id': 'r',
      'author': 'u',
      'avatar': null,
      'title': '图',
      'content': '',
      'document_id': 'd',
      'created_at': '',
      'created_by': 'u',
      'updated_at': '',
      'deleted_at': null,
      'effective_at': null,
      'folder_id': null,
      'project_id': 'p',
      'change_summary': '',
      'current_revision_id': 'r',
      'status': 'active',
      'tags': [],
      'links': [],
      'product_version': '',
      'revision_number': 1,
      'restored_from_revision_id': null,
    };
    expect(ArticleDetail.fromJson(fields)!.imageSizes, isEmpty);
    expect(RevisionDetail.fromJson(fields)!.imageSizes, isEmpty);
    fields['image_sizes'] = {
      id: [1536, 1024],
    };
    final data = jsonDecode(jsonEncode(fields));
    expect(ArticleDetail.fromJson(data)!.imageSizes[id], [1536, 1024]);
    expect(RevisionDetail.fromJson(data)!.imageSizes[id], [1536, 1024]);
  });

  late HttpServer server;
  late SessionClient client;
  late ArticleImages images;
  setUp(() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    client = SessionClient(
      serviceUri('http://127.0.0.1:${server.port}/prefix'),
      cookie: Cookie('session', 'fixture')..path = '/prefix',
    );
    images = ArticleImages(client, 'alice');
  });
  tearDown(() async {
    client.close();
    await server.close(force: true);
  });

  test('同档合并、条件复验、原图不缓存、撤权清理两档', () async {
    final seen = <String>[];
    var status = 200;
    server.listen((r) async {
      expect(r.uri.path, '/prefix/api/v1/attachments/$id/content');
      expect(r.cookies.single.value, 'fixture');
      final tag = r.headers.value('if-none-match');
      final width = r.uri.queryParameters['preview'];
      seen.add('$width:$tag');
      final res = r.response;
      res.headers.set('etag', 'W/"$width"');
      res.headers.set('cache-control', 'private, no-cache, must-revalidate');
      res.headers.set('content-type', 'image/webp');
      res.statusCode = status != 200
          ? status
          : tag == null
          ? 200
          : 304;
      if (res.statusCode == 200) res.add([1, 2, 3]);
      await res.close();
    });
    final first = images.load(id, width: 640);
    final copy = images.load(id, width: 640);
    first.release();
    final bytes = await copy.bytes;
    expect(bytes, [1, 2, 3]);
    expect(await images.load(id, width: 640).bytes, same(bytes));
    await images.load(id, width: 1080).bytes;
    await images.load(id).bytes;
    await images.load(id).bytes;
    status = 403;
    final revoked = images.invalidated.first;
    await expectLater(
      images.load(id, width: 640).bytes,
      throwsA(isA<ApiException>()),
    );
    expect(await revoked, id);
    status = 200;
    await images.load(id, width: 1080).bytes;
    await images.load(id, width: 640).bytes;
    expect(seen, [
      '640:null',
      '640:W/"640"',
      '1080:null',
      'null:null',
      'null:null',
      '640:W/"640"',
      '1080:null',
      '640:null',
    ]);
    client.expire();
    expect(() => images.load(id), throwsStateError);
  });

  test('切换账号不会携带上一会话的验证器，401 使所有任务失效', () async {
    final other = SessionClient(
      client.base,
      cookie: Cookie('session', 'second')..path = '/prefix',
    );
    final second = ArticleImages(other, 'bob');
    addTearDown(other.close);
    final seen = <String>[];
    server.listen((r) async {
      final user = r.cookies.single.value;
      seen.add('$user:${r.headers.value('if-none-match')}');
      final res = r.response;
      res.headers.set('cache-control', 'private, no-cache');
      res.headers.set('etag', '"$user"');
      res.headers.set('content-type', 'image/png');
      if (seen.length == 3) {
        res.statusCode = 401;
      } else {
        res.add([seen.length]);
      }
      await res.close();
    });
    expect(await images.load(id, width: 640).bytes, [1]);
    client.close();
    expect(await second.load(id, width: 640).bytes, [2]);
    expect(await second.load(id, width: 640).bytes, isNull);
    expect(other.blocked, isTrue);
    expect(seen, ['fixture:null', 'second:null', 'second:"second"']);
    expect(() => second.load(id, width: 640), throwsStateError);
  });

  test('禁止重定向和外部地址，无缓存许可的图片不复用', () async {
    expect(() => images.load('https://example.org'), throwsArgumentError);
    expect(() => images.load(id, width: 999), throwsArgumentError);
    var redirect = true;
    server.listen((r) async {
      expect(r.headers.value('if-none-match'), isNull);
      final res = r.response;
      if (redirect) {
        res.statusCode = 302;
        res.headers.set('location', '/elsewhere');
      } else {
        res.headers.set('cache-control', 'private, no-store');
        res.headers.set('content-type', 'image/png');
        res.headers.set('etag', '"test"');
        res.add([1]);
      }
      await res.close();
    });
    await expectLater(images.load(id).bytes, throwsFormatException);
    redirect = false;
    for (var i = 0; i < 2; i++) {
      expect(await images.load(id, width: 640).bytes, [1]);
    }
  });

  test('三个并发名额，优先可见，取消排队及传输不触发断网', () async {
    final started = Completer<void>();
    final hold = Completer<void>();
    final seen = <String>[];
    server.listen((r) async {
      seen.add(r.uri.pathSegments[4][0]);
      final res = r.response;
      res.headers.set('content-type', 'image/png');
      res.add([1]);
      await res.flush();
      if (seen.length == 3 && !started.isCompleted) started.complete();
      if (seen.length <= 3) await hold.future;
      await res.close();
    });
    final jobs = [
      for (var i = 0; i < 6; i++)
        images.load('$i${id.substring(1)}', width: 640, visible: i >= 3),
    ];
    await started.future.timeout(const Duration(seconds: 3));
    expect(seen, unorderedEquals(['3', '4', '5']));
    for (final job in jobs) {
      job.release();
    }
    expect(await Future.wait(jobs.map((j) => j.bytes)), everyElement(isNull));
    // 在旧响应仍挂起时，新请求必须能拿到已被取消的传输名额。
    try {
      expect(
        await images
            .load(id, width: 640)
            .bytes
            .timeout(const Duration(seconds: 3)),
        [1],
      );
    } finally {
      hold.complete();
    }
    expect(seen, hasLength(4));
    expect(client.link.available, isTrue);
  });
}
