/// 不接触用户文章，使用真实生成客户端与内存响应模拟跨端竞争。
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/api/adapters/service.dart';
import 'package:knowtrace_app/core/connection.dart';
import 'package:knowtrace_app/features/editor/editor.dart';
import 'package:knowtrace_app/features/profile/profile.dart';
import 'package:knowtrace_app/features/library/library_page.dart';
import 'package:knowtrace_app/api/generated/api.dart'
    show ServerCapabilities, Account;
import 'package:knowtrace_app/sync/notes.dart';

/// 仅读写本测试的暂存输入。
class MemoryNotes extends Notes {
  MemoryNotes(super.service);
  List<String> local = [];
  @override
  Future<void> store(String key, List<String> ids) async {
    local = ids;
  }

  @override
  Future<List<String>> history(String key) async => local;
}

/// 标题正文与原修订摘要刻意不相同。
Map<String, dynamic> article() => {
  'id': 'article',
  'title': 'Title',
  'content': 'Body',
  'current_revision_id': 'r2',
  'revision_number': 2,
  'project_id': 'p',
  'created_by': 'u',
  'created_at': '',
  'updated_at': '',
  'author': 'A',
  'avatar': null,
  'folder_id': null,
  'effective_at': null,
  'deleted_at': null,
  'status': 'active',
  'tags': ['tag'],
  'links': [],
  'product_version': '0.1',
  'change_summary': 'history',
};

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform 常规屏与窄屏显示等大双图标，切换预览不打断自动保存', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(412, 840);
      addTearDown(tester.view.reset);
      final service = Service(SessionClient(serviceUri('https://example.org')));
      addTearDown(service.client.close);
      final notes = MemoryNotes(service);
      final writes = <String>[];
      service.api.apiClient.client = MockClient((request) async {
        writes.add(request.method);
        return http.Response('{"id":"d","version":1,"updated_at":""}', 200);
      });
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: platform),
          home: ArticleEditor(notes, EditSnapshot(article())),
        ),
      );
      await tester.pumpAndSettle();
      final preview = find.byKey(const Key('editor-preview'));
      final submit = find.byKey(const Key('editor-submit'));
      final title = find.byKey(const ValueKey('标题'));
      for (final width in [412.0, 320.0]) {
        if (width == 320) {
          await tester.enterText(title, '保留输入');
          tester.view.physicalSize = Size(width, 700);
          await tester.pump();
        }
        expect(find.byTooltip('保存草稿'), findsNothing);
        expect(find.text('保存草稿'), findsNothing);
        expect(find.byTooltip('更多操作'), findsNothing);
        expect(find.text('提交修订'), findsNothing);
        expect(find.byTooltip('提交修订'), findsOneWidget);
        final eye = find.byIcon(Icons.visibility_outlined);
        final check = find.byIcon(Icons.check_circle_outline_rounded);
        final eyeStyle = IconTheme.of(tester.element(eye));
        final checkStyle = IconTheme.of(tester.element(check));
        final colors = Theme.of(tester.element(submit)).colorScheme;
        expect(checkStyle.color, colors.primary);
        expect(eyeStyle.color, isNot(colors.primary));
        expect(checkStyle.size, eyeStyle.size);
        if (platform == TargetPlatform.iOS) {
          final back = find.byIcon(Icons.arrow_back_ios_new_rounded);
          expect(IconTheme.of(tester.element(back)).color, colors.onSurface);
          expect(eyeStyle.color, colors.onSurface);
          expect(tester.getSize(back), const Size.square(16));
          expect(tester.getSize(eye), const Size.square(16));
          expect(tester.getSize(check), const Size.square(16));
          expect(
            tester.getRect(submit).left - tester.getRect(preview).right,
            4,
          );
        }
        expect(tester.getSize(preview), tester.getSize(submit));
        final target = platform == TargetPlatform.android ? 48.0 : 44.0;
        expect(tester.getSize(submit), Size.square(target));
        expect(
          tester.getCenter(preview).dy,
          closeTo(tester.getCenter(submit).dy, 1),
        );
        expect(
          tester.getCenter(preview).dx,
          lessThan(tester.getCenter(submit).dx),
        );
        await tester.tap(find.byTooltip('预览'));
        await tester.pumpAndSettle();
        expect(title, findsNothing);
        expect(find.byTooltip('提交修订'), findsOneWidget);
        expect(check, findsOneWidget);
        expect(writes, isEmpty);
        if (width == 320) {
          await tester.pump(const Duration(seconds: 1));
          await tester.pumpAndSettle();
          expect(writes, ['PUT']);
          expect(find.text('草稿已同步 · v1'), findsOneWidget);
          expect(find.byIcon(Icons.check_rounded), findsOneWidget);
        }
        await tester.tap(find.byTooltip('编辑'));
        await tester.pumpAndSettle();
        expect(title, findsOneWidget);
      }
      expect(find.text('保留输入'), findsOneWidget);
      expect(writes, ['PUT']);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('大字号冲突时可直接核对版本，键盘上方保留状态和禁用的提交图标', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 700);
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(tester.view.reset);
    final service = Service(SessionClient(serviceUri('https://example.org')));
    addTearDown(service.client.close);
    final snapshot = EditSnapshot({
      ...article(),
      'draft': {'title': '待核对', 'base_revision_id': 'r1'},
      'draft_meta': {'id': 'd', 'version': 7, 'updated_at': ''},
    });
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(2)),
          child: child!,
        ),
        home: ArticleEditor(MemoryNotes(service), snapshot),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byTooltip('更多操作'), findsNothing);
    expect(find.byTooltip('预览'), findsOneWidget);
    expect(find.byTooltip('提交修订'), findsOneWidget);
    final submit = find.byKey(const Key('editor-submit'));
    expect(tester.widget<IconButton>(submit).onPressed, isNull);
    final check = tester.element(
      find.byIcon(Icons.check_circle_outline_rounded),
    );
    expect(
      IconTheme.of(check).color,
      isNot(Theme.of(check).colorScheme.primary),
    );
    expect(find.text('需核对本机输入与服务器版本'), findsOneWidget);
    expect(tester.getBottomRight(find.text('核对版本')).dy, lessThan(400));
    expect(tester.takeException(), isNull);
  });

  for (final width in [360.0, 1080.0]) {
    testWidgets('首页长名称、只读空间和空项目 $width', (tester) async {
      tester.view.physicalSize = Size(width, 860);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final service = Service(SessionClient(serviceUri('https://example.org')))
        ..account = Account(
          id: 'u',
          username: 'A',
          createdAt: '',
          deletedAt: null,
          isActive: true,
          isAdmin: false,
        )
        ..capabilities = ServerCapabilities(
          anchorFormat: 1,
          annotationSync: false,
          annotations: false,
          annotationTokens: false,
          voiceAnnotations: false,
          apiVersion: 'v1',
          serverVersion: '0.1.0',
        );
      addTearDown(service.client.close);
      final notes = MemoryNotes(service);
      service.api.apiClient.client = MockClient(
        (r) async => http.Response.bytes(
          utf8.encode(
            jsonEncode(
              r.url.path.endsWith('/workspaces')
                  ? [
                      {
                        'id': 'w',
                        'role': 'viewer',
                        'name': '很长的工作空间名称用于验证自动换行很长的工作空间名称用于验证自动换行',
                        'created_at': '',
                        'sharing_enabled': false,
                      },
                    ]
                  : [],
            ),
          ),
          200,
        ),
      );
      await tester.pumpWidget(
        MaterialApp(
          builder: (ctx, child) => MediaQuery(
            data: MediaQuery.of(ctx)
                .copyWith(textScaler: TextScaler.linear(1.45)),
            child: child!,
          ),
          home: LibraryPage(
            service: service,
            storage: notes,
            onLogout: () async {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('选择项目'), findsOneWidget);
      await tester.tap(find.byKey(const Key('project-switch')));
      await tester.pumpAndSettle();
      expect(find.text('暂无项目'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('草稿被其他端消费后刷新不残留旧记录', (tester) async {
    final service = Service(SessionClient(serviceUri('https://example.org')));
    addTearDown(service.client.close);
    final notes = MemoryNotes(service);
    var calls = 0;
    service.api.apiClient.client = MockClient(
      (r) async => http.Response(
        jsonEncode(
          calls++ == 0
              ? [
                  {
                    'id': 'd',
                    'title': 'Draft',
                    'version': 1,
                    'current_revision_id': 'r',
                    'base_revision_id': 'r',
                    'base_revision_number': 1,
                    'document_id': 'a',
                    'needs_review': false,
                    'project_id': 'p',
                    'project_name': 'P',
                    'revision_number': 1,
                    'updated_at': '',
                    'workspace_id': 'w',
                    'workspace_name': 'W',
                  },
                ]
              : [],
        ),
        200,
      ),
    );
    await tester.pumpWidget(MaterialApp(home: Drafts(notes)));
    await tester.pumpAndSettle();
    expect(find.text('Draft'), findsOneWidget);
    await tester.tap(find.byTooltip('刷新'));
    await tester.pumpAndSettle();
    expect(find.text('没有未提交的草稿'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  test('旧草稿原始基准和跨端元数据保留', () {
    final snap = EditSnapshot({
      ...article(),
      'draft': {
        'title': 'Edited',
        'base_revision_id': 'r1',
        'tags': ['changed'],
      },
      'draft_meta': {'id': 'd', 'version': 7, 'updated_at': ''},
    });
    expect(snap.title, 'Edited');
    expect(snap.content, 'Body');
    expect(snap.base, 'r1');
    expect(snap.summary, '');
    expect(snap.extra, contains('changed'));
  });
  for (final draft in [false, true]) {
    testWidgets(draft ? '接续跨端摘要，提交后重新编辑留空' : '无草稿时提示选填，正文可不填摘要提交', (
      tester,
    ) async {
      final service = Service(SessionClient(serviceUri('https://example.org')));
      addTearDown(service.client.close);
      final notes = MemoryNotes(service);
      var current = {
        ...article(),
        if (draft) ...{
          'draft': {
            'title': 'Title',
            'base_revision_id': 'r2',
            'change_summary': 'Web 摘要',
          },
          'draft_meta': {'id': 'd', 'version': 7, 'updated_at': ''},
        },
      };
      final saved = <String>[];
      service.api.apiClient.client = MockClient((r) async {
        if (r.method != 'GET') {
          final data = jsonDecode(utf8.decode(r.bodyBytes));
          saved.add(data['change_summary']);
          if (r.method == 'PUT') {
            return http.Response('{"id":"d","version":8,"updated_at":""}', 200);
          }
          current = {
            ...article(),
            'revision_number': 3,
            'current_revision_id': 'r3',
            'content': data['content'],
            'change_summary': data['change_summary'],
          };
        }
        return http.Response.bytes(
          utf8.encode(jsonEncode(current)),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      });
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => Navigator.push<bool>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ArticleEditor(notes, EditSnapshot(current)),
                  ),
                ),
                child: const Text('打开'),
              ),
            ),
          ),
        ),
      );
      final field = find.byKey(const ValueKey('变更摘要'));
      await tester.tap(find.text('打开'));
      await tester.pumpAndSettle();
      expect(
        tester.widget<TextField>(field).controller!.text,
        draft ? 'Web 摘要' : '',
      );
      if (!draft) expect(find.text('本次变更摘要（选填）'), findsOneWidget);
      await tester.enterText(find.byKey(const ValueKey('Markdown 正文')), '正文更新');
      await tester.tap(find.byTooltip('提交修订'));
      await tester.pumpAndSettle();
      expect(find.text('提交共享文章修订？'), findsOneWidget);
      expect(saved, [draft ? 'Web 摘要' : '']);
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('提交修订'),
        ),
      );
      await tester.pumpAndSettle();
      expect(saved, List.filled(2, draft ? 'Web 摘要' : ''));
      expect(notes.local, isEmpty);
      await tester.tap(find.text('打开'));
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(field).controller!.text, isEmpty);
      expect(find.text('本次变更摘要（选填）'), findsOneWidget);
    });
  }
  for (final advanced in [false, true]) {
    testWidgets(advanced ? '离线续写遇到他端草稿先核对' : '离线续写只存本机，重连核对后只保存一次草稿', (
      tester,
    ) async {
      final service = Service(SessionClient(serviceUri('https://example.org')));
      final notes = MemoryNotes(service);
      final network = StreamController<bool>.broadcast(sync: true);
      final calls = <String>[];
      service.client.link.start(
        network: network.stream,
        retryAfter: () => null,
        probe: (_) async {},
      );
      service.api.apiClient.client = MockClient((r) async {
        calls.add(r.method);
        return http.Response(
          jsonEncode(
            r.method == 'GET'
                ? {
                    ...article(),
                    if (advanced) ...{
                      'draft': {'base_revision_id': 'r2', 'title': 'remote'},
                      'draft_meta': {
                        'id': 'remote',
                        'version': 1,
                        'updated_at': '',
                      },
                    },
                  }
                : {'id': 'd', 'version': 1, 'updated_at': ''},
          ),
          200,
          headers: {'content-type': 'application/json'},
        );
      });
      await tester.pumpWidget(
        MaterialApp(home: ArticleEditor(notes, EditSnapshot(article()))),
      );
      await tester.pumpAndSettle();
      network.add(false);
      await tester.pump();
      await tester.enterText(find.byKey(const ValueKey('Markdown 正文')), '本机续写');
      await tester.pump(const Duration(seconds: 2));
      await tester.pump();
      expect(calls, isEmpty);
      expect(notes.local[1], '本机续写');
      expect(find.text('已保存到本机，尚未同步'), findsOneWidget);
      expect(
        tester
            .widget<IconButton>(find.byKey(const Key('editor-submit')))
            .onPressed,
        isNull,
      );
      network.add(true);
      await tester.pumpAndSettle();
      expect(calls, advanced ? ['GET'] : ['GET', 'PUT']);
      expect(find.text('本机续写'), findsOneWidget);
      if (advanced) {
        expect(notes.local[1], '本机续写');
        expect(find.text('核对版本'), findsOneWidget);
      } else {
        expect(notes.local, isEmpty);
      }
      service.client.close();
      await network.close();
    });
  }
  for (final conflict in [false, true]) {
    testWidgets(conflict ? '版本冲突暂停且保留输入' : '连续输入按草稿代次串行保存', (tester) async {
      final service = Service(SessionClient(serviceUri('https://example.org')));
      addTearDown(service.client.close);
      final notes = MemoryNotes(service);
      final requests = <http.Request>[];
      final gate = Completer<void>();
      service.api.apiClient.client = MockClient((r) async {
        requests.add(r);
        if (requests.length == 1) await gate.future;
        if (conflict) return http.Response('{"code":"DRAFT_CONFLICT"}', 409);
        return http.Response(
          jsonEncode({'id': 'd', 'version': requests.length, 'updated_at': ''}),
          200,
        );
      });
      await tester.pumpWidget(
        MaterialApp(home: ArticleEditor(notes, EditSnapshot(article()))),
      );
      await tester.pumpAndSettle();
      final input = find.byKey(const ValueKey('标题'));
      await tester.enterText(input, 'One');
      await tester.pump(const Duration(seconds: 1));
      await tester.enterText(input, 'Two');
      await tester.pump(const Duration(seconds: 1));
      expect(requests, hasLength(1));
      gate.complete();
      await tester.pumpAndSettle();
      expect(requests.first.url.queryParameters['text_only'], 'true');
      expect(
        jsonDecode(requests.first.body).keys,
        unorderedEquals([
          'base_revision_id',
          'content',
          'title',
          'change_summary',
        ]),
      );
      if (conflict) {
        expect(requests, hasLength(1));
        expect(notes.local.first, 'Two');
        expect(find.text('核对版本'), findsOneWidget);
      } else {
        expect(requests, hasLength(2));
        expect(requests.last.url.queryParameters['draft_id'], 'd');
        expect(requests.last.url.queryParameters['draft_version'], '1');
        expect(jsonDecode(requests.last.body)['title'], 'Two');
      }
    });
  }
}
