/// 个人批注编辑、来源回溯和本机待办。
library;

import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../../ui/ios/ios_actions.dart';
import '../../ui/ios/ios_sheets.dart';

import '../../ui/platform_controls.dart';

import '../../api/generated/api.dart';
import '../../core/connection.dart';
import '../../core/server_link.dart';
import '../../sync/notes.dart';
import '../../ui/android/android_theme.dart';
import '../../ui/android/android_actions.dart';
import '../../ui/ios/ios_reading.dart';
import '../../ui/shared/delayed_progress.dart';
import '../connection/confirm.dart';
import '../reader/anchors.dart';

/// 摘录不显示被屏蔽的来源。
Widget excerpt(BuildContext context, String quote, {bool done = false}) =>
    Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: quoteColor(
          quote,
          Theme.of(context).brightness == Brightness.dark,
          resolved: done,
        ),
        borderRadius: BorderRadius.circular(usesAndroid(context) ? 14 : 8),
      ),
      padding: const EdgeInsets.all(12),
      child: Text(quote, maxLines: 5, overflow: TextOverflow.ellipsis),
    );

/// 事务成功后才关闭编辑面板。返回或误触背景不丢弃输入。
Future<bool> compose(
  BuildContext context,
  Notes notes, {
  PersonalAnnotation? note,
  String? doc,
  String? revision,
  Anchor? anchor,
}) async {
  final input = TextEditingController(text: note?.content);
  final quote = anchor?.quote ?? note?.quote;
  bool busy = false;
  String? error;
  final ios = Theme.of(context).platform == TargetPlatform.iOS;
  final saved = await showNoteComposer(
    context,
    (ctx) => StatefulBuilder(
      builder: (ctx, update) => PopScope(
        canPop: false,
        child: Padding(
          padding: EdgeInsets.only(
            bottom:
                MediaQuery.viewInsetsOf(ctx).bottom +
                MediaQuery.paddingOf(ctx).bottom,
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          note != null
                              ? '编辑批注'
                              : quote == null
                              ? '全文想法'
                              : '划词批注',
                          style: Theme.of(ctx).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 12),
                        if (quote != null) excerpt(ctx, quote),
                        const SizedBox(height: 12),
                        TextField(
                          key: const Key('note-input'),
                          controller: input,
                          autofocus: true,
                          enabled: !busy,
                          minLines: 3,
                          maxLines: 7,
                          decoration: ios
                              ? iosInputDecoration(ctx, hint: '记录你的想法，仅自己可见')
                              : const InputDecoration(hintText: '记录你的想法，仅自己可见'),
                        ),
                        if (error != null)
                          Semantics(
                            liveRegion: true,
                            child: Text(
                              error!,
                              style: TextStyle(
                                color: Theme.of(ctx).colorScheme.error,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                Builder(
                  builder: (ctx) {
                    final save = busy
                        ? null
                        : () async {
                            if (busy) return;
                            final value = input.text.trim();
                            if (value.isEmpty || value.runes.length > 10000) {
                              update(() => error = '请输入 1 至 10000 个字符');
                              return;
                            }
                            if ((quote?.runes.length ?? 0) > 2000) {
                              update(() => error = '摘录不能超过 2000 个字符');
                              return;
                            }
                            update(() => busy = true);
                            try {
                              if (note == null) {
                                await notes.create(
                                  doc!,
                                  revision!,
                                  value,
                                  quote,
                                  anchor?.start,
                                );
                              } else {
                                await notes.edit(note, content: value);
                              }
                              if (ctx.mounted) Navigator.pop(ctx, true);
                            } catch (e) {
                              if (ctx.mounted) {
                                update(() {
                                  busy = false;
                                  error = '未保存，请检查存储空间或同一批注的待同步操作';
                                });
                              }
                            }
                          };

                    /// 保存发起到界面刷新之间也禁止取消，避免丢失事务结果。
                    void cancel() {
                      if (!busy) Navigator.pop(ctx, false);
                    }

                    if (ios) {
                      return Row(
                        children: [
                          Expanded(
                            child: IosGlassAction(
                              key: const Key('note-cancel'),
                              label: '取消',
                              onPressed: busy ? null : cancel,
                              height: 48,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: IosGlassAction(
                              key: const Key('note-save'),
                              label: '保存',
                              primary: true,
                              onPressed: save,
                              height: 48,
                            ),
                          ),
                        ],
                      );
                    }
                    return AndroidActionPair(
                      secondaryKey: const Key('note-cancel'),
                      secondary: '取消',
                      onSecondary: busy ? null : cancel,
                      primaryKey: const Key('note-save'),
                      primary: busy ? '保存中…' : '保存',
                      onPrimary: save,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  if (!context.mounted || saved != true) return false;
  await commit(context, notes);
  return true;
}

/// 服务端确认与仅保存到本机使用不同的反馈。
Future<void> commit(BuildContext context, Notes notes) async {
  var message = '已保存到本机，尚未同步';
  try {
    if (notes.service.client.link.available) {
      await notes.sync();
      final jobs = await notes.pending();
      message = jobs.isEmpty
          ? '已同步'
          : '已保存到本机 · ${jobs.first["state"]}，请查看我的批注';
    }
  } catch (e) {
    message = '已保存到本机 · ${describeError(e)}';
  }
  if (context.mounted) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}

/// 传入文章时展示该文所有修订，否则展示当前用户汇总。
class NotePanel extends StatefulWidget {
  const NotePanel({
    super.key,
    required this.notes,
    this.onSource,
    this.doc,
    this.preferred = const {},
    this.sheetController,
    this.initiallyEmpty = false,
    this.onEmptyChanged,
  });
  final Notes notes;
  final ValueChanged<PersonalAnnotation>? onSource;
  final String? doc;
  final Set<String> preferred;

  /// 只有底部导航的汇总页在再次打开时沿用已确认的空提示。
  final bool initiallyEmpty;
  final ValueChanged<bool>? onEmptyChanged;

  /// 阅读页的可调整面板与列表共用控制器，向上滚动时先展开面板。
  final ScrollController? sheetController;
  @override
  State<NotePanel> createState() => _NotePanelState();
}

/// 列表只刷新批注，不触发共享正文重新加载。
class _NotePanelState extends State<NotePanel> {
  late final StreamSubscription<void> changes;
  late final link = repo.service.client.link;
  @override
  void dispose() {
    link.removeListener(connectionChanged);
    changes.cancel();
    super.dispose();
  }

  Notes get repo => widget.notes;
  List<PersonalAnnotation> items = [];
  List<Map<String, Object?>> jobs = [];
  int page = 1, total = 0;
  bool busy = false;
  late bool confirmedEmpty = widget.initiallyEmpty;
  String? error;
  @override
  void initState() {
    super.initState();
    link.addListener(connectionChanged);
    changes = repo.changes.listen((_) {
      if (mounted && !busy) refresh();
    });
    refresh();
  }

  /// 断网后禁用翻页；恢复身份校验后刷新当前页，不依赖恰好有批注变动。
  void connectionChanged() {
    if (link.value == LinkState.restored && !busy) {
      refresh();
    } else {
      setState(() {});
    }
  }

  /// 离线时仍然允许查看原账号尚未提交的文字。
  Future<void> refresh({bool sync = false}) async {
    if (busy) return;
    setState(() {
      busy = true;
      error = null;
      if (sync) confirmedEmpty = false;
    });
    try {
      jobs = await repo.pending();
      if (sync && !link.available) await link.check();
      if (!mounted) return;
      if (!link.available) {
        error = '离线时仅显示本机待同步记录';
        items = [];
        return;
      }
      if (sync) {
        await repo.sync();
        jobs = await repo.pending();
        if (!mounted) return;
      }
      if (widget.doc == null) {
        // 本机已有待同步输入时，不再沿用上次的空提示。
        if (confirmedEmpty && jobs.isNotEmpty) {
          setState(() => confirmedEmpty = false);
          widget.onEmptyChanged?.call(false);
        }
        var result = await repo.page(page);
        if (!mounted) return;
        // 删除末页最后一条后回到仍有内容的页。
        if (result.items.isEmpty && page > 1 && result.total != null) {
          final last = ((result.total! + 19) ~/ 20).clamp(1, page);
          if (last < page) {
            page = last;
            result = await repo.page(page);
          }
        }
        items = result.items;
        total = result.total ?? items.length;
      } else {
        items = List.of(await repo.list(widget.doc!));
        items.sort(
          (a, b) => (widget.preferred.contains(b.id) ? 1 : 0).compareTo(
            widget.preferred.contains(a.id) ? 1 : 0,
          ),
        );
      }
    } catch (e) {
      items = [];
      error = describeError(e);
    } finally {
      if (mounted) {
        setState(() {
          busy = false;
          // 只有首页总数为零时，才能把空提示带到下一次打开的首页。
          confirmedEmpty =
              widget.doc == null &&
              page == 1 &&
              total == 0 &&
              items.isEmpty &&
              jobs.isEmpty &&
              error == null;
        });
        widget.onEmptyChanged?.call(confirmedEmpty);
      }
    }
  }

  /// 删除需单独确认，状态变更复用乐观并发字段。
  Future<void> act(PersonalAnnotation n, String action) async {
    if (busy) return;
    try {
      if (action == '编辑') {
        if (!await compose(context, repo, note: n)) return;
      } else {
        if (action == '删除' &&
            !await confirm(
              context,
              '删除个人批注？',
              '这不会改变共享文章。',
              '删除',
              destructive: true,
            )) {
          return;
        }
        if (!mounted) return;
        setState(() => busy = true);
        if (action == '删除') {
          await repo.remove(n);
        } else {
          await repo.edit(
            n,
            status: action == '已处理'
                ? EditAnnotationStatusEnum.resolved
                : EditAnnotationStatusEnum.pending,
          );
        }
        if (mounted) await commit(context, repo);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(describeError(e))));
      }
    }
    if (mounted) {
      busy = false;
      await refresh();
    }
  }

  /// 用户核对冲突后手动合并，不能默默替换版本。
  Future<void> review(Map<String, Object?> job) async {
    final local = jsonDecode(job['body'] as String)['content'] as String?;
    PersonalAnnotation? latest;
    if (job['state'] == '版本冲突') {
      try {
        latest = await repo.api.annotation(job['id'] as String);
      } catch (e) {
        if (mounted) setState(() => error = describeError(e));
        return;
      }
    }
    if (!mounted) return;
    final remote = latest;
    final text = TextEditingController(text: local);
    final choice = await showAdaptiveDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (c) => platformAlert(
        c,
        title: Text(job['state'] as String),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (local != null) SelectableText('本机输入\n$local'),
              if (remote != null) ...[
                SelectableText('服务端 v${remote.version}\n${remote.content}'),
                if (local != null)
                  TextField(
                    controller: text,
                    maxLines: 5,
                    decoration: const InputDecoration(labelText: '合并后的文字'),
                  ),
              ],
              const Text('放弃只会移除本机待办，不能撤销服务端可能已完成的操作。'),
            ],
          ),
        ),
        actions: [
          DialogChoice(
            onPressed: () => Navigator.pop(c),
            child: const Text('保留'),
          ),
          DialogChoice(
            destructive: true,
            onPressed: () => Navigator.pop(c, 'drop'),
            child: const Text('放弃本机操作'),
          ),
          if (remote != null && local != null)
            DialogChoice(
              primary: true,
              onPressed: () => Navigator.pop(c, 'merge'),
              child: const Text('合并并提交'),
            ),
        ],
      ),
    );
    if (choice == null || !mounted) return;
    try {
      if (choice == 'merge') {
        await repo.merge(job['op'] as String, remote!, text.text);
        if (mounted) await commit(context, repo);
      } else {
        await repo.discard(job['op'] as String);
      }
      if (mounted) await refresh();
    } catch (e) {
      if (mounted) setState(() => error = describeError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ios = theme.platform == TargetPlatform.iOS;
    final sheet = widget.sheetController != null;
    final visibleJobs = jobs.where(
      (j) => widget.doc == null || widget.doc == j['doc'],
    );
    final title = widget.doc == null ? '我的批注' : '个人批注';
    final actions = <Widget>[
      platformIcon(
        context,
        IconButton(
          tooltip: '同步',
          onPressed: busy ? null : () => refresh(sync: true),
          icon: const Icon(Icons.sync),
        ),
        symbol: 'arrow.triangle.2.circlepath',
      ),
    ];
    final background = usesAndroid(context)
        ? theme.colorScheme.surfaceContainerLow
        : null;
    final canPage = !busy && link.available;
    final pager = Row(
      key: const Key('notes-pager'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        platformIcon(
          context,
          IconButton(
            tooltip: '上一页',
            onPressed: !canPage || page == 1
                ? null
                : () {
                    page--;
                    refresh();
                  },
            icon: const Icon(Icons.chevron_left),
          ),
          symbol: 'chevron.left',
          glassBackground: true,
        ),
        Flexible(
          child: Text('第 $page 页 · 共 $total 条', textAlign: TextAlign.center),
        ),
        platformIcon(
          context,
          IconButton(
            tooltip: '下一页',
            onPressed: !canPage || page * 20 >= total
                ? null
                : () {
                    page++;
                    refresh();
                  },
            icon: const Icon(Icons.chevron_right),
          ),
          symbol: 'chevron.right',
          glassBackground: true,
        ),
      ],
    );
    return Scaffold(
      // 仅汇总页分页。阅读页的可拖动面板展示当前文章的全部批注。
      bottomNavigationBar: widget.doc == null
          ? SafeArea(
              top: false,
              child: ios
                  ? Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: pager,
                    )
                  : pager,
            )
          : null,
      backgroundColor: background,
      appBar: sheet
          ? null
          : ios
          ? iosContentBar(context, title, actions: actions, allowBack: false)
          : AppBar(
              backgroundColor: background,
              title: Text(title),
              actions: actions,
            ),
      body: SafeArea(
        top: !sheet,
        child: ListView(
          key: ValueKey('notes-page-$page'),
          controller: widget.sheetController,
          padding: const EdgeInsets.all(16),
          children: [
            if (sheet) ...[
              Center(
                child: Container(
                  width: 36,
                  height: 5,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ...actions,
                  SizedBox(width: ios ? IosIconMetrics.spacing : 6),
                  platformIcon(
                    context,
                    IconButton(
                      tooltip: '关闭',
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                    symbol: 'xmark',
                  ),
                ],
              ),
            ],
            if (busy && widget.doc != null)
              const LinearProgressIndicator()
            else if (busy && !confirmedEmpty)
              const DelayedProgress(key: Key('annotations-progress')),
            if (error != null) Text(error!),
            for (final job in visibleJobs)
              ListTile(
                leading: const Icon(Icons.cloud_off),
                title: Text('本机 · ${job["kind"]} · ${job["state"]}'),
                subtitle: Text(
                  jsonDecode(job['body'] as String)['content'] ?? '请核对提交结果',
                ),
                onTap: busy ? null : () => review(job),
              ),
            if ((!busy || confirmedEmpty) &&
                items.isEmpty &&
                visibleJobs.isEmpty &&
                error == null)
              const Center(child: Text('暂无批注')),
            for (final n in items) tile(n),
          ],
        ),
      ),
    );
  }

  /// 来源不可见时仅保留本人文字和状态。
  Widget tile(PersonalAnnotation n) {
    final done = n.status == PersonalAnnotationStatusEnum.resolved;
    final visible = n.source_ == PersonalAnnotationSource_Enum.visible;
    final android = usesAndroid(context);
    final theme = Theme.of(context);
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (android) ...[
              Icon(
                done
                    ? Icons.check_circle_outline_rounded
                    : Icons.edit_note_rounded,
                size: 20,
                color: done
                    ? theme.colorScheme.onSurfaceVariant
                    : theme.colorScheme.primary,
              ),
              const SizedBox(width: 6),
            ],
            Expanded(
              child: Text(
                '${done ? "已处理" : "待处理"} · ${visible ? n.title ?? "全文" : "来源不可见"}',
                style: android
                    ? theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      )
                    : theme.textTheme.labelLarge,
              ),
            ),
            if (theme.platform == TargetPlatform.iOS)
              platformIcon(
                context,
                IconButton(
                  tooltip: '更多',
                  icon: const Icon(Icons.more_horiz),
                  onPressed: busy
                      ? null
                      : () async {
                          final choice = await iosActionMenu(context, [
                            '编辑',
                            done ? '重新打开' : '已处理',
                            '删除',
                          ], destructive: '删除');
                          if (mounted && choice != null) await act(n, choice);
                        },
                ),
              )
            else
              PopupMenuButton<String>(
                tooltip: '更多',
                enabled: !busy,
                onSelected: (v) => act(n, v),
                itemBuilder: (_) => [
                  for (final action in ['编辑', done ? '重新打开' : '已处理', '删除'])
                    PopupMenuItem(
                      value: action,
                      child: Text(
                        action,
                        style: action == '删除'
                            ? TextStyle(color: theme.colorScheme.error)
                            : null,
                      ),
                    ),
                ],
              ),
          ],
        ),
        if (visible && n.quote != null) excerpt(context, n.quote!, done: done),
        const SizedBox(height: 8),
        SelectableText(n.content),
        if (visible && n.revisionId != null && n.documentId != null)
          Align(
            alignment: Alignment.centerLeft,
            child: platformText(
              context,
              TextButton(
                onPressed: () => widget.onSource == null
                    ? Navigator.pop(context, n)
                    : widget.onSource!(n),
                child: Text('查看原文 R${n.revisionNumber}'),
              ),
            ),
          ),
        if (!android) const Divider(height: 28),
      ],
    );
    if (!android) return content;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: theme.colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 12, 10),
          child: content,
        ),
      ),
    );
  }
}
