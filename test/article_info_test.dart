/// 用生成客户端覆盖用户卡片契约及可见性，不向外部服务发请求。
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/api/generated/api.dart'
    show ApiClient, DefaultApi, ArticleDetail;

import 'package:knowtrace_app/core/server_link.dart';
import 'package:knowtrace_app/data/library_repository.dart';
import 'package:knowtrace_app/features/reader/article_info.dart';

const _summary = {
  'id': 'u',
  'username': 'reader',
  'avatar': null,
  'created_at': '2026-12-01T08:00:00Z',
  'stats': {'created': 2, 'revisions': 3, 'cited': 1},
};

/// 模拟接口允许单独关闭勋章，保持与真实 HTTP 相同的反序列化路径。
void main() {
  late LibraryRepository repo;
  late ServerLink link;
  late List<String> calls;
  late Map<String, dynamic> info, summary;
  late int status;

  setUp(() {
    calls = [];
    link = ServerLink();
    info = {'profiles_enabled': true, 'badges_enabled': true};
    summary = {
      ..._summary,
      'badges': [
        {'badge': 'first', 'featured': null},
        {'badge': 'future', 'featured': 2},
      ],
    };
    status = 200;
    final api = DefaultApi(ApiClient(basePath: 'https://example.org'));
    api.apiClient.client = MockClient((request) async {
      final path = request.url.path;
      calls.add(path);
      if (path == '/api/v1/system/info') {
        return http.Response(jsonEncode(info), 200);
      }
      expect(path, '/api/v1/profiles/u/summary');
      return http.Response(
        jsonEncode(
          status == 200 ? summary : {'message': 'private', 'code': 'NOT_FOUND'},
        ),
        status,
      );
    });
    repo = LibraryRepository(api);
  });

  test('摘要支持省略勋章、空数组和可空字段', () async {
    summary.remove('badges');
    expect((await repo.summary('u')).badges, isEmpty);
    summary['badges'] = [];
    final user = await repo.summary('u');
    expect(user.badges, isEmpty);
    expect(user.avatar, isNull);
    expect(user.stats.cited, 1);
  });

  /// 用长署名、双倍字号和窄屏检查换行边界。
  Future<void> mount(WidgetTester tester, TargetPlatform platform) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 800);
    addTearDown(tester.view.reset);
    final article = ArticleDetail.fromJson({
      'id': 'd',
      'project_id': 'p',
      'created_by': 'u',
      'author': 'reader' * 12,
      'avatar': 'fox',
      'title': 'demo',
      'created_at': '',
      'updated_at': '2026-12-01T08:00:00Z',
      'deleted_at': null,
      'current_revision_id': 'r',
      'revision_number': 3,
      'status': 'active',
      'effective_at': '2026-12-02T08:00:00Z',
      'folder_id': null,
      'product_version': 'App v0.1.0',
      'change_summary': '',
      'content': '',
      'tags': ['hidden'],
      'links': [],
    })!;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: platform, brightness: Brightness.dark),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(2)),
          child: child!,
        ),
        home: Scaffold(
          body: SingleChildScrollView(
            child: ArticleInfoBar(
              info: ArticleInfo.current(article),
              repo: repo,
              link: link,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('有效'), findsOneWidget);
    expect(find.text('R3'), findsOneWidget);
    expect(find.text('hidden'), findsNothing);
    expect(find.textContaining('生效于'), findsOneWidget);
    expect(calls, ['/api/v1/system/info']);
  }

  final author = find.byKey(const Key('article-author'));
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform 点按才加载贡献，跳过未知勋章', (tester) async {
      await mount(tester, platform);
      await tester.tap(author);
      await tester.pumpAndSettle();
      expect(find.text('初次落笔'), findsOneWidget);
      expect(find.text('future'), findsNothing);
      expect(find.text('提交修订'), findsOneWidget);
      expect(calls.length, 2);
      expect(tester.takeException(), isNull);
    });
  }
  testWidgets('开关缺失时不请求摘要', (tester) async {
    info.clear();
    await mount(tester, TargetPlatform.android);
    await tester.tap(author);
    await tester.pumpAndSettle();
    expect(calls.length, 1);
  });
  testWidgets('勋章关闭时仍然展示三项贡献', (tester) async {
    info['badges_enabled'] = false;
    await mount(tester, TargetPlatform.android);
    await tester.tap(author);
    await tester.pumpAndSettle();
    expect(find.text('初次落笔'), findsNothing);
    expect(find.text('被引用'), findsOneWidget);
  });
  testWidgets('不可见用户统一提示，不泄露错误详情', (tester) async {
    status = 404;
    await mount(tester, TargetPlatform.android);
    await tester.tap(author);
    await tester.pumpAndSettle();
    expect(find.text('用户信息暂不可用'), findsOneWidget);
    expect(find.textContaining('private'), findsNothing);
  });
}
