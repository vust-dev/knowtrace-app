/// 手机以路由进入正文，平板在右侧阅读。
library;

import '../../ui/adaptive/adaptive_navigation_bar.dart';
import '../../ui/android/android_panels.dart';
import '../../ui/android/android_theme.dart';
import '../../ui/content_icon.dart';
import '../../ui/ios/ios_library.dart';
import '../../ui/ios/duo_navigation.dart';
import '../../ui/ios/ios_reading.dart';
import '../../ui/shared/app_tab.dart';
import '../../ui/shared/library_title.dart';
import '../../ui/connection_frame.dart';

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoSearchTextField;

import 'package:material_ui/material_ui.dart';

import '../../ui/ios/ios_actions.dart';
import '../../ui/ios/ios_sheets.dart';

import '../../ui/platform_controls.dart';

import '../../api/adapters/service.dart';
import '../../api/generated/api.dart';
import '../../core/connection.dart';
import '../../core/server_link.dart';
import '../../data/library_repository.dart';
import '../reader/reader.dart';
import '../history/reading_history.dart';
import '../profile/profile.dart';
import '../../app/knowtrace.dart';
import '../../sync/notes.dart';
import '../annotations/panel.dart';
import '../connection/confirm.dart';

part 'project_search.dart';

/// 序列号防止慢响应覆盖用户刚切换的项目或查询。
class LibraryModel extends ChangeNotifier {
  LibraryModel(this.repo, [this.storage]);
  final Notes? storage;
  bool get editable => [
    'owner',
    'editor',
  ].contains(spaces.where((e) => e.id == space).firstOrNull?.role);
  final LibraryRepository repo;
  List<WorkspaceEntry> spaces = [];
  Map<String, List<ProjectEntry>> groups = {};
  Map<String, String> failures = {};
  List<ProjectEntry> get projects => groups[space] ?? const [];
  String? catalogError;
  bool _directoryReady = false;
  List<FolderEntry> folders = [];
  List<Entry> rows = [];
  String? space, project, error, selected;
  String query = '';
  bool loading = false, more = false;
  int ticket = 0;
  @override
  void dispose() {
    ticket++;
    super.dispose();
  }

  /// 清空时作废仍在返回的搜索结果，不触发无关键词的全目录读取。
  void clearSearch() {
    ticket++;
    query = '';
    rows = [];
    loading = more = false;
    error = null;
    notifyListeners();
  }

  /// 网络故障保留上次结果，明确撤权或删除时移除旧内容。
  bool _removed(Object e) =>
      e is ApiException && (e.code == 403 || e.code == 404);

  /// 保留原项目，其次选同空间项目，最后跳过空空间。
  ProjectEntry? _preferred(String? workspace, String? id) {
    final all = spaces.expand((w) => groups[w.id]!);
    return all.where((p) => p.id == id).firstOrNull ??
        groups[workspace]?.firstOrNull ??
        all.firstOrNull;
  }

  /// 更新选择时立即隔离旧目录，避免请求失败后显示其他项目的文章。
  void _select(ProjectEntry? p) {
    _directoryReady = false;
    project = p?.id;
    space = p?.workspaceId ?? spaces.firstOrNull?.id;
    folders = [];
    rows = [];
    selected = null;
  }

  /// 刷新授权范围。分组请求独立处理错误，单个空间失败不影响其余结果。
  Future<void> refresh({bool catalogOnly = false, ProjectEntry? choice}) async {
    final t = ++ticket;
    final retry = error != null;
    loading = true;
    error = null;
    notifyListeners();
    var readingCatalog = choice == null;
    try {
      if (choice == null) {
        final remembered = project == null
            ? await storage?.history('selection')
            : null;
        if (t != ticket) return;
        final latest = await repo.spaces();
        if (t != ticket) return;
        final next = <String, List<ProjectEntry>>{};
        final errors = <String, String>{};
        await Future.wait(
          latest.map((w) async {
            try {
              next[w.id] = await repo.projects(w.id);
            } catch (e) {
              errors[w.id] = describeError(e);
              next[w.id] = _removed(e) ? [] : groups[w.id] ?? [];
            }
          }),
        );
        if (t != ticket) return;
        spaces = latest;
        groups = next;
        failures = errors;
        catalogError = null;
        readingCatalog = false;
        choice = _preferred(
          space ?? remembered?.firstOrNull,
          project ?? remembered?.lastOrNull,
        );
      }
      while (choice != null) {
        final changed = choice.id != project || choice.workspaceId != space;
        if (changed) _select(choice);
        if (failures[space] case final message?) {
          error = message;
          return;
        }
        if (_directoryReady && catalogOnly && !retry) return;
        notifyListeners();
        final id = choice.id;
        if (changed) {
          await storage?.store('selection', [choice.workspaceId, id]);
        }
        if (t != ticket) return;
        try {
          final tree = await repo.folders(id);
          if (t != ticket) return;
          final docs = await repo.entries(id, '');
          if (t != ticket) return;
          _directoryReady = true;
          folders = tree;
          rows = docs;
          if (!docs.any((d) => d.id == selected)) selected = null;
          return;
        } catch (e) {
          if (t != ticket) return;
          if (!_removed(e)) rethrow;
          // 列出项目后权限仍可能变化，每个失效项目只尝试一次。
          groups[choice.workspaceId] = projects
              .where((p) => p.id != id)
              .toList();
          choice = _preferred(space, null);
          if (choice == null) error = describeError(e);
        }
      }
      _select(null);
      error ??= failures.values.firstOrNull;
    } catch (e) {
      if (t != ticket) return;
      error = describeError(e);
      if (readingCatalog) {
        catalogError = error;
        if (_removed(e)) {
          spaces = [];
          groups = {};
          failures = {};
          _select(null);
        }
      }
    } finally {
      if (t == ticket) {
        loading = false;
        notifyListeners();
      }
    }
  }

  /// 搜索与翻页不重新获取空间列表。
  Future<void> load({
    required String projectId,
    required String filter,
    bool append = false,
  }) async {
    final t = ++ticket;
    loading = true;
    error = null;
    if (!append) {
      rows = [];
      more = false;
    }
    query = filter.trim();
    notifyListeners();
    try {
      final result = await repo.entries(projectId, query, offset: rows.length);
      if (t != ticket) return;
      rows = [...rows, ...result];
      more = query.isNotEmpty && result.isNotEmpty;
    } catch (e) {
      if (t == ticket) error = describeError(e);
    } finally {
      if (t == ticket) {
        loading = false;
        notifyListeners();
      }
    }
  }
}

/// 已登录账号的知识目录。
class LibraryPage extends StatefulWidget {
  const LibraryPage({
    super.key,
    required this.service,
    required this.onLogout,
    this.storage,
  });
  final Notes? storage;
  final Service service;
  final Future<void> Function() onLogout;
  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

/// 同一页面内维护项目、查询和阅读入口。
class _LibraryPageState extends State<LibraryPage> {
  late final model = LibraryModel(LibraryRepository(widget.service.api), notes)
    ..refresh();
  late final notes = widget.storage ?? Notes(widget.service);
  late final AppLifecycleListener lifecycle;
  late final link = widget.service.client.link;
  @override
  void initState() {
    super.initState();
    preferences();
    link.addListener(connectionChanged);
    lifecycle = AppLifecycleListener(onHide: link.pause, onShow: resume);
    sync();
  }

  /// 重新联网时复核待同步内容，重新读取空间授权与当前目录。
  void connectionChanged() {
    if (link.value != LinkState.restored) return;
    sync();
    model.refresh();
  }

  /// 恢复前台时先探测，离线恢复由连接监听统一触发同步。
  Future<void> resume() async {
    final wasOnline = link.available;
    await link.resume();
    if (mounted && wasOnline && link.available) await sync();
  }

  /// 返回前台时核对账号与增量变化。
  Future<void> sync() async {
    if (!widget.service.capabilities.annotations) return;
    try {
      await notes.sync();
    } catch (e) {
      if (mounted && link.available) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('批注同步暂停 · ${describeError(e)}')));
      }
    }
  }

  /// 登出前明确提醒待同步项。
  Future<void> logout() async {
    final pending = await notes.pending();
    final local = await notes.localEdits();
    if (!mounted) return;
    if (pending.isNotEmpty || local.isNotEmpty) {
      final choice = await showAdaptiveDialog<String>(
        context: context,
        builder: (ctx) => platformAlert(
          ctx,
          title: const Text('有未同步的内容'),
          content: Text(
            '待同步批注 ${pending.length} 条，本机文章输入 ${local.length} 篇。仅当前账号可以恢复，退出不会删除服务器草稿。',
          ),
          actions: [
            DialogChoice(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('取消'),
            ),
            if (pending.isNotEmpty)
              DialogChoice(
                onPressed: () => Navigator.pop(ctx, 'sync'),
                child: const Text('先同步批注'),
              ),
            DialogChoice(
              destructive: true,
              onPressed: () => Navigator.pop(ctx, 'discard'),
              child: const Text('放弃本机内容'),
            ),
            DialogChoice(
              primary: true,
              onPressed: () => Navigator.pop(ctx, 'keep'),
              child: const Text('保留并退出'),
            ),
          ],
        ),
      );
      if (!mounted || choice == null) return;
      if (choice == 'sync') {
        await sync();
        return;
      }
      if (choice == 'discard') {
        if (!await confirm(
          context,
          '确认放弃本机内容？',
          '未提交的本机输入将无法恢复，已发送的操作不会被撤销。',
          '放弃并退出',
          destructive: true,
        )) {
          return;
        }
        for (final item in pending) {
          await notes.discard(item['op'] as String);
        }
        for (final id in local) {
          await notes.store('edit:$id', []);
        }
      }
    }
    if (mounted) await widget.onLogout();
  }

  AppTab tab = AppTab.library;
  // 仅在当前登录会话保留空提示。切回时仍需重新核对标题权限和批注来源。
  HistoryEmpty? historyEmpty;
  bool annotationsEmpty = false;
  late final duo = DuoNavigation(selectTab);
  bool attached = false;

  /// Duo 的返回只关闭详情，目录位置由同一个滚动视图保留。
  void closeDetail() => setState(() => model.selected = null);

  /// 根路由被阅读、搜索或弹窗覆盖时，将提示交还全局状态条。
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!attached && Theme.of(context).platform == TargetPlatform.iOS) {
      attached = true;
      duo.attach();
    }
    final current = ModalRoute.isCurrentOf(context) ?? true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ConnectionFrame.showInHeader(
          context,
          link,
          current && tab == AppTab.library,
        );
      }
    });
  }

  /// 导航切换同步决定连接状态的显示位置。
  void selectTab(AppTab next) {
    if (tab == next) return;
    ConnectionFrame.showInHeader(context, link, next == AppTab.library);
    setState(() => tab = next);
  }

  /// 恢复当前身份的显示设置。
  Future<void> preferences() async {
    final config = await notes.history('theme');
    if (mounted) {
      appTheme.value = ThemeMode.values.firstWhere(
        (e) => e.name == config.firstOrNull,
        orElse: () => ThemeMode.system,
      );
    }
  }

  @override
  void dispose() {
    if (attached) duo.dispose();
    lifecycle.dispose();
    link.removeListener(connectionChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      appTheme.value = ThemeMode.system;
    });
    notes.dispose();
    model.dispose();
    super.dispose();
  }

  /// 目录按服务端返回顺序递归展开。
  List<Widget> tree(String? parent, bool wide, [int depth = 0]) => [
    for (final f in model.folders.where((f) => f.parentId == parent))
      ExpansionTile(
        key: PageStorageKey(f.id),
        leading: const FolderIcon(),
        title: Text(f.name),
        childrenPadding: const EdgeInsets.only(left: 10),
        children: tree(f.id, wide, depth + 1),
      ),
    for (final row in model.rows.where((r) => r.folder == parent))
      ListTile(
        key: ValueKey(row.id),
        leading: const ContentIcon(ContentKind.article),
        title: Text(row.title),
        selected: row.id == model.selected,
        onTap: () => open(row.id, wide),
      ),
  ];

  /// 切换文章时重新建立对应修订的阅读状态。
  Widget reader(String id) => Reader(
    key: ValueKey(id),
    duo: duo.supported ? duo : null,
    closeDetail: duo.supported ? closeDetail : null,
    notes: notes,
    repo: model.repo,
    id: id,
    editable: model.editable,
    onChanged: model.refresh,
  );

  /// 在窄屏打开独立阅读页。
  void open(String id, bool wide) {
    setState(() => model.selected = id);
    if (!wide && !duo.supported) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => reader(id)));
    }
  }

  /// 按空间分组获取有权访问的项目。
  Future<void> switchProject() async {
    model.refresh(catalogOnly: true);
    final choice = await showSelectionSheet<ProjectEntry>(
      title: '选择工作空间和项目',
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      builder: (ctx, controller) => ListenableBuilder(
        listenable: model,
        builder: (_, _) => ListView(
          controller: controller,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            if (controller == null)
              Text('选择工作空间和项目', style: Theme.of(ctx).textTheme.titleLarge),
            if (model.loading) const LinearProgressIndicator(),
            if (model.catalogError != null || model.failures.isNotEmpty)
              platformText(
                ctx,
                TextButton(
                  onPressed: model.loading
                      ? null
                      : () => model.refresh(catalogOnly: true),
                  child: Text('${model.catalogError ?? "部分项目加载失败"} · 重试'),
                ),
              )
            else if (!model.loading && model.spaces.isEmpty)
              const ListTile(title: Text('暂无工作空间')),
            for (final w in model.spaces) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 22, 8, 6),
                child: Text(
                  '工作空间 · ${w.name}',
                  style: Theme.of(ctx).textTheme.labelLarge,
                ),
              ),
              if (model.failures[w.id] case final message?)
                Text(message)
              else if (model.groups[w.id]!.isEmpty)
                const ListTile(title: Text('暂无项目')),
              for (final p in model.groups[w.id]!)
                ListTile(
                  enabled:
                      !model.loading &&
                      model.catalogError == null &&
                      !model.failures.containsKey(w.id),
                  selected: p.id == model.project,
                  selectedTileColor: Theme.of(ctx).colorScheme.primaryContainer,
                  leading: const ContentIcon(ContentKind.openFolder),
                  title: Text(p.name),
                  trailing: p.id == model.project
                      ? const Icon(Icons.check)
                      : null,
                  onTap: () => Navigator.pop(ctx, p),
                ),
            ],
          ],
        ),
      ),
    );
    if (choice != null && mounted) await model.refresh(choice: choice);
  }

  /// 最近更新仅对当前项目已授权文档排序。
  void recent(bool wide) {
    final rows = List.of(model.rows)
      ..sort(
        (a, b) => (model.repo.updates[b.id] ?? '').compareTo(
          model.repo.updates[a.id] ?? '',
        ),
      );
    showSelectionSheet<void>(
      title: '最近更新',
      context: context,
      showDragHandle: true,
      builder: (ctx, controller) => ListView(
        controller: controller,
        children: [
          if (controller == null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
              child: Text('最近更新', style: Theme.of(ctx).textTheme.titleLarge),
            ),
          for (final e in rows.take(20))
            ListTile(
              selected: e.id == model.selected,
              trailing: e.id == model.selected ? const Icon(Icons.check) : null,
              title: Text(e.title),
              subtitle: Text(model.repo.updates[e.id] ?? ''),
              onTap: () {
                Navigator.pop(ctx);
                open(e.id, wide);
              },
            ),
        ],
      ),
    );
  }

  /// 搜索独立于目录请求，取消和返回不会重建目录或清空选中的文章。
  Future<void> searchProject(String projectId, String name) async {
    final id = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => _ProjectSearch(
          repo: model.repo,
          projectId: projectId,
          projectName: name,
          link: link,
        ),
      ),
    );
    if (id != null && mounted && model.project == projectId) {
      open(id, MediaQuery.sizeOf(context).width >= 840);
    }
  }

  /// 顶部固定项目范围，目录可下拉刷新。
  Widget directory(bool wide) {
    final theme = Theme.of(context), colors = theme.colorScheme;
    final android = usesAndroid(context);
    final w = model.spaces.where((v) => v.id == model.space).firstOrNull;
    final p = model.projects.where((v) => v.id == model.project).firstOrNull;
    final entries = <Widget>[
      Padding(
        padding: EdgeInsets.fromLTRB(6, android ? 4 : 16, 0, 4),
        child: Row(
          children: [
            Expanded(
              child: Text(
                '知识目录',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (model.rows.isNotEmpty)
              platformText(
                context,
                TextButton(
                  onPressed: () => recent(wide),
                  child: const Text('最近更新'),
                ),
              ),
          ],
        ),
      ),
      if (model.error != null)
        platformText(
          context,
          TextButton(
            onPressed: model.refresh,
            child: Text('${model.error} · 重试'),
          ),
        )
      else if (!model.loading && model.rows.isEmpty && model.folders.isEmpty)
        const ListTile(title: Text('暂无可见内容')),
      ...tree(null, wide),
    ];
    final searchAction = platformIcon(
      context,
      IconButton(
        key: const Key('library-open-search'),
        tooltip: '搜索当前项目',
        onPressed: p == null ? null : () => searchProject(p.id, p.name),
        icon: const Icon(Icons.search_rounded),
      ),
      symbol: 'magnifyingglass',
    );
    if (theme.platform == TargetPlatform.iOS) {
      return IosLibrary(
        searchAction: searchAction,
        link: link,
        workspace: w?.name,
        project: p?.name,
        switchProject: switchProject,
        refresh: model.refresh,
        children: [
          if (model.loading) const LinearProgressIndicator(),
          ...entries,
        ],
      );
    }
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: LibraryTitle(link: link),
        actions: [searchAction, const SizedBox(width: 8)],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: model.refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            children: [
              if (android)
                AndroidProjectSwitch(
                  workspace: w?.name,
                  project: p?.name,
                  onTap: switchProject,
                )
              else
                Material(
                  color: colors.primaryContainer.withValues(alpha: .46),
                  borderRadius: BorderRadius.circular(16),
                  child: ListTile(
                    key: const Key('project-switch'),
                    onTap: switchProject,
                    title: Text(
                      '工作空间  /  ${w?.name ?? "请选择"}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colors.primary,
                      ),
                    ),
                    subtitle: Text(
                      p == null ? '选择项目' : '项目  /  ${p.name}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: const Icon(Icons.unfold_more),
                  ),
                ),
              const SizedBox(height: 6),
              if (model.loading) const LinearProgressIndicator(),
              ...entries,
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([model, duo]),
    builder: (context, _) {
      final wide = MediaQuery.sizeOf(context).width >= 840;
      final ios = Theme.of(context).platform == TargetPlatform.iOS;
      final vertical = duo.vertical;
      if (duo.supported) {
        duo.update(
          tab,
          visible:
              (ModalRoute.isCurrentOf(context) ?? true) &&
              MediaQuery.viewInsetsOf(context).bottom == 0,
          reading: model.selected != null,
          dark: Theme.of(context).brightness == Brightness.dark,
        );
      }
      return Scaffold(
        // 双栏时右侧阅读器仍有自己的工具栏，不能被悬浮标签遮住。
        extendBody:
            ios && (tab == AppTab.profile || (!wide && tab == AppTab.library)),
        body: IndexedStack(
          index: tab.index,
          children: [
            if (duo.supported)
              DuoLibraryLayout(
                division: duo.division,
                directory: directory(wide),
                reader: model.selected == null
                    ? null
                    : IosEditorEdge(
                        leave: closeDetail,
                        child: reader(model.selected!),
                      ),
              )
            else
              Row(
                children: [
                  if (wide) ...[
                    SizedBox(width: 350, child: directory(true)),
                    const VerticalDivider(width: 1),
                    Expanded(
                      child: model.selected == null
                          ? const Center(child: Text('选择一篇文章开始阅读'))
                          : reader(model.selected!),
                    ),
                  ] else
                    Expanded(child: directory(false)),
                ],
              ),
            if (tab == AppTab.history)
              ReadingHistory(
                notes: notes,
                repo: model.repo,
                initialEmpty: historyEmpty,
                onEmptyChanged: (value) => historyEmpty = value,
              )
            else
              const SizedBox.shrink(),
            if (tab == AppTab.annotations &&
                widget.service.capabilities.annotations)
              NotePanel(
                notes: notes,
                initiallyEmpty: annotationsEmpty,
                onEmptyChanged: (value) => annotationsEmpty = value,
                onSource: (n) => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Reader(
                      id: n.documentId!,
                      revision: n.revisionId,
                      notes: notes,
                      repo: model.repo,
                    ),
                  ),
                ),
              )
            else
              const Center(child: Text('当前服务器未启用批注')),
            if (tab == AppTab.profile)
              Profile(
                notes: notes,
                repo: model.repo,
                logout: logout,
                onNotes: () => selectTab(AppTab.annotations),
              )
            else
              const SizedBox.shrink(),
          ],
        ),
        bottomNavigationBar:
            vertical || ios && MediaQuery.viewInsetsOf(context).bottom > 0
            ? null
            : AdaptiveNavigationBar(selected: tab, onSelected: selectTab),
      );
    },
  );
}
