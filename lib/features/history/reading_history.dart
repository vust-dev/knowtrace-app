/// 跨项目阅读历史。列表只用本次授权目录中的标题，不缓存文章内容。
library;

import 'package:material_ui/material_ui.dart';

import '../../api/generated/api.dart' show ApiException;
import '../../core/connection.dart';
import '../../core/server_link.dart';
import '../../data/library_repository.dart';
import '../../data/reading_visit.dart';
import '../../sync/notes.dart';
import '../../ui/android/android_theme.dart';
import '../../ui/content_icon.dart';
import '../../ui/ios/ios_actions.dart';
import '../../ui/ios/ios_reading.dart';
import '../../ui/shared/delayed_progress.dart';
import '../connection/confirm.dart';
import '../reader/reader.dart';

typedef _Row = ({
  ReadingVisit visit,
  String title,
  String project,
  bool editable,
});

/// 从当前账号可见的空间解析项目，按项目获取目录，避免逐篇下载正文。
Future<List<_Row>> _resolve(
  LibraryRepository repo,
  List<ReadingVisit> visits,
) async {
  // 旧版全局列表和项目列表分别落盘，若写入中断，只对缺失项目的旧记录补查。
  final resolved = <ReadingVisit>[];
  for (final visit in visits) {
    if (visit.project != null) {
      resolved.add(visit);
      continue;
    }
    try {
      final article = await repo.article(visit.id);
      if (article.deletedAt == null) {
        resolved.add(ReadingVisit(visit.id, article.projectId, visit.time));
      }
    } on ApiException catch (e) {
      if (e.code != 403 && e.code != 404) rethrow;
    }
  }
  final needed = resolved.map((v) => v.project).whereType<String>().toSet();
  final rows = <String, _Row>{};
  for (final space in await repo.spaces()) {
    if (needed.isEmpty) break;
    final editable = ['owner', 'editor'].contains(space.role);
    for (final project in await repo.projects(space.id)) {
      if (!needed.remove(project.id)) continue;
      try {
        final entries = {
          for (final e in await repo.entries(project.id, '')) e.id: e.title,
        };
        for (final visit in resolved.where((v) => v.project == project.id)) {
          final title = entries[visit.id];
          if (title != null) {
            rows[visit.id] = (
              visit: visit,
              title: title,
              project: project.name,
              editable: editable,
            );
          }
        }
      } on ApiException catch (e) {
        if (e.code != 403 && e.code != 404) rethrow;
      }
    }
  }
  return [for (final visit in visits) ?rows[visit.id]];
}

/// 本机没有记录和记录暂不可访问需要显示不同的提示。
enum HistoryEmpty {
  noVisits('还没有阅读记录'),
  unavailable('暂无可访问的文章');

  const HistoryEmpty(this.label);
  final String label;
}

/// 仅在历史标签可见时解析历史，避免首页产生额外请求。
class ReadingHistory extends StatefulWidget {
  const ReadingHistory({
    super.key,
    required this.notes,
    required this.repo,
    this.initialEmpty,
    this.onEmptyChanged,
  });
  final Notes notes;
  final LibraryRepository repo;
  final HistoryEmpty? initialEmpty;
  final ValueChanged<HistoryEmpty?>? onEmptyChanged;
  @override
  State<ReadingHistory> createState() => _ReadingHistoryState();
}

class _ReadingHistoryState extends State<ReadingHistory> {
  late final link = widget.notes.service.client.link;
  late HistoryEmpty? empty = widget.initialEmpty;
  List<_Row> rows = [];
  bool busy = false, hasHistory = false;
  String? error;
  int generation = 0;

  @override
  void initState() {
    super.initState();
    link.addListener(_reconnect);
    _load();
  }

  @override
  void dispose() {
    link.removeListener(_reconnect);
    super.dispose();
  }

  /// 重连完成账号核验后才重新请求标题。
  void _reconnect() {
    if (link.value == LinkState.restored) _load();
  }

  /// 只有完成查询或成功清空后才能确认空状态，失败时丢弃上次提示。
  void _finish() {
    setState(() {
      busy = false;
      empty = error != null || rows.isNotEmpty
          ? null
          : hasHistory
          ? HistoryEmpty.unavailable
          : HistoryEmpty.noVisits;
    });
    widget.onEmptyChanged?.call(empty);
  }

  /// 仅最新一轮授权结果可以更新页面，防止清空后旧请求回填。
  Future<void> _load() async {
    final token = ++generation;
    setState(() {
      busy = true;
      error = null;
      rows = [];
    });
    try {
      final visits = await widget.notes.readingHistory();
      if (!mounted || token != generation) return;
      hasHistory = visits.isNotEmpty;
      if (!hasHistory) return;
      if (empty == HistoryEmpty.noVisits) {
        setState(() => empty = null);
        widget.onEmptyChanged?.call(null);
      }
      if (!link.available) {
        error = '连接恢复后可查看阅读历史';
        return;
      }
      final result = await _resolve(widget.repo, visits);
      if (mounted && token == generation) rows = result;
    } catch (e) {
      if (mounted && token == generation) error = describeError(e);
    } finally {
      if (mounted && token == generation) _finish();
    }
  }

  /// 只清空当前账号本机的访问记录，取消、返回均不执行写入。
  Future<void> _clear() async {
    if (!await confirm(
          context,
          '清空阅读历史？',
          '仅清空本机当前账号的阅读列表，保留文章阅读位置、批注和草稿。',
          '清空',
          destructive: true,
        ) ||
        !mounted) {
      return;
    }
    final token = ++generation;
    setState(() {
      busy = true;
      empty = null;
    });
    try {
      await widget.notes.clearReadingHistory();
      if (!mounted || token != generation) return;
      rows = [];
      hasHistory = false;
      error = null;
    } catch (_) {
      if (mounted && token == generation) error = '清空失败，请重试';
    } finally {
      if (mounted && token == generation) _finish();
    }
  }

  /// 从历史打开文章保持当前知识库项目不变，返回时刷新访问顺序。
  Future<void> _open(_Row row) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Reader(
          id: row.visit.id,
          notes: widget.notes,
          repo: widget.repo,
          editable: row.editable,
        ),
      ),
    );
    if (mounted) await _load();
  }

  /// 最近一条单独作为续读入口，日期组不重复展示。
  Widget _item(_Row row, {bool first = false}) {
    final theme = Theme.of(context);
    return ListTile(
      key: ValueKey('history-${row.visit.id}'),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      tileColor: first ? theme.colorScheme.primaryContainer : null,
      leading: ContentIcon(first ? ContentKind.reading : ContentKind.article),
      title: Text(
        row.title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: first
            ? theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)
            : null,
      ),
      subtitle: Text(row.project, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Icon(
        first ? Icons.arrow_forward_rounded : Icons.chevron_right_rounded,
      ),
      onTap: () => _open(row),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final background = usesAndroid(context)
        ? theme.colorScheme.surfaceContainerLow
        : null;
    final now = DateTime.now();
    final groups = <String, List<_Row>>{};
    for (final row in rows.skip(1)) {
      (groups[row.visit.group(now)] ??= []).add(row);
    }
    Widget heading(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(12, 18, 12, 8),
      child: Text(
        text,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );
    final actions = [
      platformIcon(
        context,
        IconButton(
          key: const Key('history-clear'),
          tooltip: '清空阅读历史',
          onPressed: hasHistory && !busy ? _clear : null,
          icon: const Icon(Icons.delete_outline),
        ),
        symbol: 'trash',
        destructive: true,
      ),
    ];
    return Scaffold(
      backgroundColor: background,
      appBar: theme.platform == TargetPlatform.iOS
          ? iosContentBar(context, '阅读历史', actions: actions, allowBack: false)
          : AppBar(
              backgroundColor: background,
              title: const Text('阅读历史'),
              actions: actions,
            ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                children: [
                  if (busy && empty == null)
                    const DelayedProgress(key: Key('history-progress'))
                  else if (error != null)
                    TextButton(onPressed: _load, child: Text('$error · 重试'))
                  else if (empty != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 72),
                      child: Center(child: Text(empty!.label)),
                    )
                  else ...[
                    heading('继续阅读'),
                    _item(rows.first, first: true),
                    for (final group in groups.entries) ...[
                      heading(group.key),
                      for (final row in group.value) _item(row),
                    ],
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
