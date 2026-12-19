/// 按实例、基础路径与不可变账号隔离批注缓存、游标和待提交操作。
library;

import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';

import '../api/adapters/service.dart';
import '../api/generated/api.dart';
import '../core/connection.dart';
import '../data/reading_visit.dart';

/// 本地记录不依赖服务端缓存，游标重建时保留本人输入。
class Notes {
  Notes(this.service);
  final Service service;
  DefaultApi get api => service.api;
  String get user => service.account.id;
  late final String scope = sha256
      .convert(utf8.encode(jsonEncode([service.client.base.toString(), user])))
      .toString();
  late final Future<Database> database = _open();
  Future<void>? _running;
  Timer? _retry;
  bool _closed = false;
  int _attempt = 0;
  final _changes = StreamController<void>.broadcast();
  Stream<void> get changes => _changes.stream;

  /// 销毁页面后不保留旧会话的定时任务。
  void dispose() {
    _closed = true;
    _retry?.cancel();
    _changes.close();
  }

  /// 每个账号独立数据库，单条 outbox 记录同时保存用户输入和操作参数。
  Future<Database> _open() async => openDatabase(
    '${await getDatabasesPath()}/notes_$scope.db',
    version: 1,
    onCreate: (db, _) async {
      await db.execute('CREATE TABLE meta (id TEXT PRIMARY KEY,value TEXT)');
      await db.execute(
        'CREATE TABLE remote (id TEXT PRIMARY KEY,data TEXT NOT NULL)',
      );
      await db.execute(
        'CREATE TABLE outbox (op TEXT PRIMARY KEY,id TEXT UNIQUE,doc TEXT,kind TEXT,body TEXT,created INTEGER,state TEXT)',
      );
    },
  );

  /// 仅存稳定 ID。标题在展示时按当前授权获取。
  Future<List<String>> history(String key) async =>
      List<String>.from(jsonDecode(await _value('list:$key') ?? '[]'));

  /// 账号隔离的最近阅读和偏好。
  Future<void> store(String key, List<String> ids) async {
    await (await database).insert('meta', {
      'id': 'list:$key',
      'value': jsonEncode(ids),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// 查找还没有得到服务端确认的本机编辑输入。
  Future<List<String>> localEdits() async {
    final rows = await (await database).query(
      'meta',
      columns: ['id'],
      where: "id LIKE 'list:edit:%' AND value <> '[]'",
    );
    return [
      for (final row in rows)
        (row['id'] as String).substring('list:edit:'.length),
    ];
  }

  /// 旧版分别保存全局顺序与项目范围，首次写入时在同一事务内迁移。
  Future<List<ReadingVisit>> _visits(DatabaseExecutor db) async {
    final rows = await db.query(
      'meta',
      where:
          "id = 'reading:v2' OR id = 'list:history' OR id LIKE 'list:recent:%'",
    );
    final data = {
      for (final row in rows) row['id'] as String: row['value'] as String,
    };
    final current = data['reading:v2'];
    if (current != null) {
      return [
        for (final entry in jsonDecode(current) as List)
          ReadingVisit.fromJson(entry as Map<String, dynamic>),
      ];
    }
    final projects = <String, String>{};
    for (final entry in data.entries.where(
      (e) => e.key.startsWith('list:recent:'),
    )) {
      for (final id in jsonDecode(entry.value) as List) {
        projects[id as String] = entry.key.substring('list:recent:'.length);
      }
    }
    return [
      for (final id in List<String>.from(
        jsonDecode(data['list:history'] ?? '[]'),
      ).take(30))
        ReadingVisit(id, projects[id], null),
    ];
  }

  /// 限定在当前服务和账号的数据库内。
  Future<List<ReadingVisit>> readingHistory() async => _visits(await database);

  /// 清理阅读列表时保留同修订阅读位置、字号、批注和本地草稿。
  Future<void> clearReadingHistory() async {
    await (await database).delete(
      'meta',
      where:
          "id = 'reading:v2' OR id = 'list:history' OR id LIKE 'list:recent:%'",
    );
  }

  /// 并发打开文章也不能互相覆盖最近记录。
  Future<void> visited(String project, String doc) async {
    final visit = ReadingVisit(doc, project, DateTime.now());
    await (await database).transaction((tx) async {
      final entries = visit.prependTo(await _visits(tx));
      await tx.insert('meta', {
        'id': 'reading:v2',
        'value': jsonEncode(entries),
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      await tx.delete(
        'meta',
        where: "id = 'list:history' OR id LIKE 'list:recent:%'",
      );
    });
  }

  /// 上次阅读位置仅对应同一篇文章的同一修订。
  Future<double> position(String id) async =>
      double.tryParse(await _value(id) ?? '') ?? 0;
  Future<String?> _value(String id) async =>
      (await (await database).query(
            'meta',
            where: 'id=?',
            whereArgs: [id],
          )).firstOrNull?['value']
          as String?;

  /// 位置不包含原文或摘录。
  Future<void> remember(String id, double value) async {
    await (await database).insert('meta', {
      'id': id,
      'value': '$value',
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// 只读取当前文章的在线授权投影。
  Future<List<PersonalAnnotation>> list(String doc) =>
      api.documentAnnotations(doc).requiredData;

  /// 汇总列表按服务端分页，保留来源屏蔽状态。
  Future<AnnotationResult> page(int page) =>
      api.annotations(page: page, sort: 'created').requiredData;

  /// 原子保存一条完整操作，同一批注存在待处理项时拒绝覆盖。
  Future<String> save({
    required String id,
    required String? doc,
    required String kind,
    required Map<String, dynamic> body,
  }) async {
    final op = const Uuid().v4();
    await (await database).insert('outbox', {
      'op': op,
      'id': id,
      'doc': doc,
      'kind': kind,
      'body': jsonEncode({...body, 'operation_id': op}),
      'created': DateTime.now().millisecondsSinceEpoch,
      'state': '等待同步',
    });
    return op;
  }

  /// 每次创建使用独立资源标识，网络重试沿用原标识。
  Future<String> create(
    String doc,
    String revision,
    String content,
    String? quote,
    int? start,
  ) {
    final id = const Uuid().v4();
    return save(
      id: id,
      doc: doc,
      kind: '新增',
      body: CreateAnnotation(
        id: id,
        revisionId: revision,
        content: content,
        quote: quote,
        startOffset: start,
        anchorFormat: quote == null
            ? null
            : CreateAnnotationAnchorFormatEnum.number1,
      ).toJson(),
    );
  }

  /// 编辑和状态操作始终带上读取时的并发版本。
  Future<String> edit(
    PersonalAnnotation n, {
    String? content,
    EditAnnotationStatusEnum? status,
  }) => save(
    id: n.id,
    doc: n.documentId,
    kind: '修改',
    body: EditAnnotation(
      version: n.version,
      content: content,
      status: status,
    ).toJson(),
  );

  /// 删除不会在冲突后自动更换版本。
  Future<String> remove(PersonalAnnotation n) => save(
    id: n.id,
    doc: n.documentId,
    kind: '删除',
    body: DeleteAnnotation(version: n.version).toJson(),
  );

  /// 已进入不确定状态的请求也必须出现在待处理列表。
  Future<List<Map<String, Object?>>> pending() async =>
      (await database).query('outbox', orderBy: 'created');

  /// 同时更新事件和游标，包括空页及版本号不变的权限投影。
  Future<void> _pull(Database db) async {
    if (!service.capabilities.annotationSync) return;
    var cursor = await _value('cursor');
    while (true) {
      late AnnotationChanges page;
      try {
        page = await api.annotationChanges(cursor: cursor).requiredData;
      } on ApiException catch (e) {
        if (e.code != 410 ||
            cursor == null ||
            !(e.message ?? '').contains('SYNC_RESET')) {
          rethrow;
        }
        await db.transaction((tx) async {
          await tx.delete('remote');
          await tx.delete('meta', where: 'id=?', whereArgs: ['cursor']);
        });
        cursor = null;
        continue;
      }
      await db.transaction((tx) async {
        for (final event in page.events) {
          if (event.kind == AnnotationChangeKindEnum.delete) {
            await tx.delete('remote', where: 'id=?', whereArgs: [event.id]);
          } else {
            final n = event.annotation!;
            if (n.ownerId != user || n.id != event.id) {
              throw const FormatException();
            }
            await tx.insert('remote', {
              'id': event.id,
              'data': jsonEncode(n),
            }, conflictAlgorithm: ConflictAlgorithm.replace);
          }
        }
        await tx.insert('meta', {
          'id': 'cursor',
          'value': page.nextCursor,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      });
      if (!page.hasMore) return;
      if (cursor == page.nextCursor) throw const FormatException();
      cursor = page.nextCursor;
    }
  }

  /// 串行推进同一账号的任务，重入时等候当前批次。
  Future<void> sync() async {
    if (!service.client.link.available || !service.client.link.foreground) {
      return;
    }
    final running = _running;
    if (running != null) {
      await running;
      if ((await pending()).isEmpty) return;
      return sync();
    }
    if (_closed || service.client.blocked) return;
    _retry?.cancel();
    _running = _runWithRetry();
    try {
      await _running;
    } finally {
      _running = null;
    }
  }

  /// 前台断网采用有上限的退避，已有冲突和已撤权的操作留给用户处理。
  Future<void> _runWithRetry() async {
    try {
      if (service.client.retryAfter?.isAfter(DateTime.now()) == true) {
        throw ApiException(429, '');
      }
      await _sync();
      if (!_closed) _changes.add(null);
    } finally {
      final jobs = await pending();
      final retry = jobs.any(
        (job) => !['版本冲突', '来源不可用', '需要人工核对'].contains(job['state']),
      );
      if (!retry) _attempt = 0;
      if (retry &&
          !_closed &&
          !service.client.blocked &&
          service.client.link.available &&
          service.client.link.foreground) {
        final delay = Duration(seconds: 5 << _attempt);
        if (_attempt < 5) _attempt++;
        final wait =
            service.client.retryAfter?.difference(DateTime.now()) ??
            Duration.zero;
        _retry = Timer(wait > delay ? wait : delay, () async {
          try {
            await sync();
          } catch (_) {
            // 下次执行已安排，原始操作仍在本机等待核对。
          }
        });
      }
    }
  }

  /// 恢复连接后先确认账号、删除和来源权限，再发送原参数。
  Future<void> _sync() async {
    final db = await database;
    if ((await api.profileApiV1AuthMeGet().requiredData).id != user) {
      service.client.expire();
      throw ApiException(401, '');
    }
    await _pull(db);
    final jobs = await pending();
    for (final job in jobs) {
      if (_closed ||
          service.client.blocked ||
          !service.client.link.available ||
          !service.client.link.foreground) {
        return;
      }
      final op = job['op'] as String;
      final id = job['id'] as String;
      final doc = job['doc'] as String?;
      final body = jsonDecode(job['body'] as String);
      final kind = job['kind'];
      if (['版本冲突', '来源不可用', '需要人工核对'].contains(job['state'])) continue;
      try {
        if (DateTime.now()
                .difference(
                  DateTime.fromMillisecondsSinceEpoch(job['created'] as int),
                )
                .inDays >=
            90) {
          await _state(op, '需要人工核对');
          continue;
        }
        if (doc != null) {
          final article = await api.detailApiV1DocumentsIdGet(doc).requiredData;
          if (article.deletedAt != null) throw ApiException(403, '');
        }
        if (kind != '新增') {
          final latest = await api.annotation(id).requiredData;
          if (latest.ownerId != user || latest.documentId != doc) {
            throw ApiException(403, '');
          }
          if (latest.version != body['version'] && job['state'] == '等待同步') {
            throw ApiException(409, '');
          }
        }
        await _state(op, '待核对');
        if (kind == '新增') {
          final result = await api
              .createAnnotation(doc!, '1', CreateAnnotation.fromJson(body)!)
              .requiredData;
          if (result.id != id || result.ownerId != user) {
            throw const FormatException();
          }
        } else if (kind == '修改') {
          final result = await api
              .editAnnotation(id, '1', EditAnnotation.fromJson(body)!)
              .requiredData;
          if (result.id != id || result.ownerId != user) {
            throw const FormatException();
          }
        } else {
          final result = await api
              .deleteAnnotation(id, '1', DeleteAnnotation.fromJson(body)!)
              .requiredData;
          if (!result.ok) throw const FormatException();
        }
        await discard(op);
      } on ApiException catch (e) {
        if (e.code == 401) rethrow;
        if (e.code == 403 || e.code == 404) {
          await db.delete('remote', where: 'id=?', whereArgs: [id]);
          body.remove('quote');
          body.remove('start_offset');
          body.remove('anchor_format');
          await db.update(
            'outbox',
            {'body': jsonEncode(body), 'state': '来源不可用'},
            where: 'op=?',
            whereArgs: [op],
          );
        } else {
          await _state(
            op,
            e.code == 409
                ? '版本冲突'
                : e.innerException == null &&
                      e.code >= 400 &&
                      e.code < 500 &&
                      e.code != 429
                ? '需要人工核对'
                : describeError(e),
          );
          if (e.code == 429 || !service.client.link.available) rethrow;
        }
      }
    }
    if (jobs.isNotEmpty) await _pull(db);
  }

  /// 未获成功响应前保留原始操作。
  Future<void> _state(String op, String state) async {
    await (await database).update(
      'outbox',
      {'state': state},
      where: 'op=?',
      whereArgs: [op],
    );
  }

  /// 仅服务端确认或用户明确放弃时清理。
  Future<void> discard(String op) async {
    await (await database).delete('outbox', where: 'op=?', whereArgs: [op]);
  }

  /// 用已确认的远端版本原子替换冲突项。
  Future<void> merge(String op, PersonalAnnotation remote, String text) async {
    if (text.trim().isEmpty ||
        text.runes.length > 10000 ||
        remote.ownerId != user) {
      throw const FormatException();
    }
    final next = const Uuid().v4();
    final changed = await (await database).update(
      'outbox',
      {
        'op': next,
        'state': '等待同步',
        'created': DateTime.now().millisecondsSinceEpoch,
        'body': jsonEncode(
          EditAnnotation(
            content: text,
            version: remote.version,
            operationId: next,
          ),
        ),
      },
      where: "op=? AND id=? AND state='版本冲突' AND kind='修改'",
      whereArgs: [op, remote.id],
    );
    if (changed != 1) throw StateError('待办已变化');
  }
}
