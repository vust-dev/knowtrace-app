/// 目录并发响应与账号隔离。
library;

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/api/adapters/service.dart';
import 'package:knowtrace_app/api/generated/api.dart';
import 'package:knowtrace_app/core/connection.dart';
import 'package:knowtrace_app/data/library_repository.dart';
import 'package:knowtrace_app/features/library/library_page.dart';
import 'package:knowtrace_app/sync/notes.dart';

/// 第一条查询故意延后到第二条之后。
class DelayedRepository extends LibraryRepository {
  DelayedRepository() : super(DefaultApi());
  final slow = Completer<List<Entry>>();
  @override
  Future<List<Entry>> entries(
    String project,
    String query, {
    int offset = 0,
  }) async {
    if (query == 'slow') return slow.future;
    return [(id: project, title: query, folder: null)];
  }
}

/// 构造互相独立的客户端，测试结束关闭连接池。
Notes account(String base, String id) {
  final client = SessionClient(serviceUri(base));
  addTearDown(client.close);
  return Notes(
    Service(client)
      ..account = Account(
        createdAt: '',
        deletedAt: null,
        id: id,
        isActive: true,
        isAdmin: false,
        username: 'same',
      ),
  );
}

/// 模拟同一会话中服务端新增、移除空间和变更项目权限。
class MutableLibrary extends DelayedRepository {
  Map<String, List<String>> visible = {
    'w': ['p'],
  };
  final denied = <String>{};
  String? failedGroup;
  bool offline = false;
  Completer<List<WorkspaceEntry>>? delayed;
  int reads = 0;

  @override
  Future<List<WorkspaceEntry>> spaces() async {
    if (offline) throw ApiException(503, '');
    if (delayed != null) return delayed!.future;
    return [
      for (final w in visible.keys)
        WorkspaceEntry(
          id: w,
          name: w,
          createdAt: '',
          role: 'owner',
          sharingEnabled: false,
        ),
    ];
  }

  @override
  Future<List<ProjectEntry>> projects(String id) async {
    if (failedGroup == id) throw ApiException(503, '');
    return [
      for (final p in visible[id]!)
        ProjectEntry(
          id: p,
          name: p,
          workspaceId: id,
          createdAt: '',
          deletedAt: null,
        ),
    ];
  }

  @override
  Future<List<FolderEntry>> folders(String id) async {
    reads++;
    if (denied.contains(id)) throw ApiException(403, '');
    return [];
  }
}

void main() {
  late MutableLibrary repo;
  late LibraryModel model;
  setUp(() {
    repo = MutableLibrary();
    model = LibraryModel(repo);
    addTearDown(model.dispose);
  });

  test('切换面板和下拉刷新发现新增空间和项目，保留选择与阅读位置', () async {
    await model.refresh();
    model.selected = 'p';
    repo.visible = {
      'new': ['a'],
      'w': ['b', 'p'],
    };
    await model.refresh(catalogOnly: true);
    expect(model.groups['new']!.single.id, 'a');
    expect(model.projects.first.id, 'b');
    expect(repo.reads, 1);
    repo.visible['new']!.add('c');
    await model.refresh();
    expect(model.groups['new']!.last.id, 'c');
    expect(model.selected, 'p');
    expect(model.project, 'p');
    expect(repo.reads, 2);
    await model.refresh(choice: model.groups['new']!.last);
    expect(model.rows.single.id, 'c');
    expect(model.selected, isNull);
  });

  test('撤权时先选择同空间项目，再跳过空空间，全部移除后清空目录', () async {
    await model.refresh();
    repo.visible = {
      'empty': [],
      'other': ['q'],
      'w': ['p', 'b'],
    };
    repo.denied.add('p');
    await model.refresh();
    expect(model.rows.single.id, 'b');
    repo.visible.remove('w');
    await model.refresh(catalogOnly: true);
    expect(model.project, 'q');
    repo.visible.clear();
    await model.refresh();
    expect(model.project, isNull);
    expect(model.rows, isEmpty);
    expect(model.spaces, isEmpty);
  });

  test('断网和分组请求失败不切换项目，恢复后更新目录', () async {
    await model.refresh();
    repo.offline = true;
    await model.refresh();
    expect(model.catalogError, isNotNull);
    expect(model.rows.single.id, 'p');
    repo.offline = false;
    repo.visible = {
      'new': ['q'],
      'w': ['b'],
    };
    repo.failedGroup = 'w';
    await model.refresh();
    expect(model.project, 'p');
    expect(model.groups['new']!.single.id, 'q');
    expect(model.error, isNotNull);
    repo.failedGroup = null;
    await model.refresh();
    expect(model.rows.single.id, 'b');
    expect(model.error, isNull);
  });

  test('旧的空间响应不能覆盖用户刚切换的项目', () async {
    repo.visible['w']!.add('b');
    await model.refresh();
    final delayed = repo.delayed = Completer<List<WorkspaceEntry>>();
    final pending = model.refresh();
    await model.refresh(choice: model.projects.last);
    delayed.complete([]);
    await pending;
    expect(model.project, 'b');
    expect(model.rows.single.id, 'b');
  });

  test('旧搜索不能覆盖已切换的项目', () async {
    final repo = DelayedRepository();
    final model = LibraryModel(repo);
    final first = model.load(projectId: 'p', filter: 'slow');
    await model.load(projectId: 'q', filter: 'new');
    repo.slow.complete([(id: 'p', title: 'old', folder: null)]);
    await first;
    expect(model.rows.single.id, 'q');
    expect(model.loading, isFalse);
    model.dispose();
  });
  test('同名账号、反代路径和协议分别隔离缓存与队列', () {
    final scopes = {
      for (final base in [
        'http://localhost/a',
        'https://localhost/a',
        'https://localhost/b',
      ])
        for (final id in ['1', '2']) account(base, id).scope,
    };
    expect(scopes, hasLength(6));
    expect(
      account('https://localhost/b/', '2').scope,
      account('https://localhost/b', '2').scope,
    );
  });
  test('限流时间支持秒数和 HTTP 日期', () {
    final c = SessionClient(serviceUri('https://localhost'));
    addTearDown(c.close);
    c.defer('90');
    expect(c.retryAfter!.difference(DateTime.now()).inSeconds, greaterThan(87));
    c.defer('Sun, 06 Nov 1994 08:49:37 GMT');
    expect(c.retryAfter, DateTime.utc(1994, 11, 6, 8, 49, 37));
  });
}
