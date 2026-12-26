/// 同一阅读面展示当前文章和历史快照。
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../ui/ios/ios_actions.dart';
import '../../ui/ios/duo_navigation.dart';
import '../../ui/ios/ios_sheets.dart';

import '../../api/generated/api.dart';
import '../../data/library_repository.dart';
import '../../core/connection.dart';
import '../../core/server_link.dart';
import '../../sync/notes.dart';
import '../../ui/android/android_actions.dart';
import '../../ui/ios/ios_reading.dart';
import '../annotations/panel.dart';
import 'anchors.dart';
import 'article_info.dart';
import 'blocks.dart';
import '../editor/editor.dart';

/// 手机和平板共用阅读状态。
class Reader extends StatefulWidget {
  const Reader({
    super.key,
    required this.id,
    required this.notes,
    required this.repo,
    this.revision,
    this.editable = false,
    this.onChanged,
    this.duo,
    this.closeDetail,
  });
  final DuoNavigation? duo;
  final VoidCallback? closeDetail;
  final bool editable;
  final VoidCallback? onChanged;
  final String id;
  final Notes notes;
  final LibraryRepository repo;
  final String? revision;
  @override
  State<Reader> createState() => _ReaderState();
}

/// 批注刷新独立于正文，切换修订时清除旧选区。
class _ReaderState extends State<Reader> {
  double font = 16;
  bool current = false, hasDraft = false;
  ReadingText? body;
  List<PersonalAnnotation> notes = [];
  String title = '', rev = '', positionKey = '';
  String? error, warning;
  late ArticleInfo info;
  late final StreamSubscription<void> changes;
  int refreshId = 0;
  bool imagesAllowed = false;
  int offset = -1;
  final selecting = ValueNotifier(false);
  ScrollController? scroll;
  Timer? timer;
  bool get enabled => widget.notes.service.capabilities.annotations;
  late final link = widget.notes.service.client.link;
  @override
  void initState() {
    super.initState();
    link.addListener(connectionChanged);
    changes = widget.notes.changes.listen((_) {
      if (mounted && body != null) refresh();
    });
    load(widget.revision);
  }

  @override
  void dispose() {
    link.removeListener(connectionChanged);
    changes.cancel();
    selecting.dispose();
    savePosition();
    scroll?.dispose();
    super.dispose();
  }

  /// 恢复后复核当前文章权限；不替换正在阅读的修订和滚动控制器。
  Future<void> connectionChanged() async {
    if (!mounted) return;
    setState(() {
      if (!link.available) imagesAllowed = false;
    });
    if (link.value != LinkState.restored) return;
    if (body == null) {
      if (error != null) await load(current ? null : widget.revision);
      return;
    }
    final before = rev;
    try {
      final article = await widget.repo.article(widget.id);
      if (!mounted || before != rev || !link.available) return;
      if (article.deletedAt != null) throw ApiException(404, '');
      setState(() {
        if (current) hasDraft = article.draftMeta != null;
        imagesAllowed = true;
        warning = null;
      });
    } catch (e) {
      if (!mounted || before != rev) return;
      if (e is ApiException && (e.code == 403 || e.code == 404)) {
        setState(() {
          refreshId++;
          revokeBody();
          notes = [];
          error = describeError(e);
        });
      }
    }
  }

  /// 丢失文章权限时，已打开的原图和所有预览也立即失效。
  void revokeBody() {
    final pictures = body?.pictures;
    if (pictures != null && pictures.isNotEmpty) {
      widget.notes.service.images.revoke(
        pictures.map((p) => p.id).whereType<String>(),
      );
    }
    imagesAllowed = false;
    body = null;
  }

  /// 只在滚动停止后持久化位置。
  void savePosition() {
    timer?.cancel();
    if (scroll?.hasClients == true) {
      widget.notes
          .remember(positionKey, scroll!.offset)
          .catchError((Object _) {});
    }
  }

  /// 从目标修订重建可见文本与阅读位置。
  Future<void> load(String? revision, {RevisionEntry? entry}) async {
    if (body != null && !link.available) return;
    savePosition();
    setState(() {
      body = null;
      notes = [];
      refreshId++;
      offset = -1;
      selecting.value = false;
      error = warning = null;
    });
    try {
      final String content;
      final Map<String, List<int>> imageSizes;
      current = revision == null;
      hasDraft = false;
      final size = await widget.notes.position('font');
      if (size >= 14) font = size;
      if (revision == null) {
        final d = await widget.repo.article(widget.id);
        hasDraft = d.draftMeta != null;
        await widget.notes.visited(d.projectId, d.id);
        title = d.title;
        rev = d.currentRevisionId;
        info = ArticleInfo.current(d);
        content = d.content;
        imageSizes = d.imageSizes;
      } else {
        final r = await widget.repo.revision(widget.id, revision);
        title = r.title;
        rev = r.id;
        info = ArticleInfo.snapshot(r, entry);
        content = r.content;
        imageSizes = r.imageSizes;
      }
      positionKey = 'read:${widget.id}:$rev';
      final position = await widget.notes.position(positionKey);
      if (!mounted) return;
      scroll?.dispose();
      scroll = ScrollController(initialScrollOffset: position)
        ..addListener(() {
          timer?.cancel();
          timer = Timer(const Duration(milliseconds: 450), savePosition);
        });
      setState(() {
        imagesAllowed = link.available;
        body = ReadingText(content, imageSizes: imageSizes);
      });
      await refresh();
    } catch (e) {
      if (mounted) setState(() => error = describeError(e));
    }
  }

  /// 失去来源权限后清空正文，不能继续展示原摘录。
  Future<void> refresh() async {
    if (!enabled || !link.available) return;
    final request = ++refreshId;
    try {
      final result = await widget.notes.list(widget.id);
      if (request != refreshId) return;
      if (mounted) {
        setState(() {
          notes = result;
          warning = null;
        });
      }
    } catch (e) {
      if (request != refreshId) return;
      if (mounted) {
        setState(() {
          notes = [];
          warning = describeError(e);
          if (e is ApiException && (e.code == 403 || e.code == 404)) {
            revokeBody();
            error = warning;
          }
        });
      }
    }
  }

  /// 只允许从正式最新版编辑，提交后重新读取正文。
  Future<void> edit() async {
    final changed = await editArticle(context, widget.notes, widget.id);
    if (mounted && link.available) {
      await load(null);
      if (changed && mounted) widget.onChanged?.call();
    }
  }

  /// 当前修订和历史快照均允许全文记录。
  Future<void> add(Anchor? anchor) async {
    if (await compose(
          context,
          widget.notes,
          doc: widget.id,
          revision: rev,
          anchor: anchor,
        ) &&
        mounted) {
      await refresh();
    }
  }

  /// 当前选区涉及的所有批注排到前面。
  Future<void> panel() async {
    final hits = <String>{};
    for (final n in notes) {
      final r = body!.locate(n, rev);
      if (r != null && r.start <= offset && offset < r.end) hits.add(n.id);
    }
    final n = Theme.of(context).platform == TargetPlatform.iOS
        ? await showContentSheet<PersonalAnnotation>(
            context,
            (_, controller) => NotePanel(
              notes: widget.notes,
              doc: widget.id,
              preferred: hits,
              sheetController: controller,
            ),
            showDragHandle: false,
          )
        : await Navigator.push<PersonalAnnotation>(
            context,
            MaterialPageRoute(
              builder: (_) => NotePanel(
                notes: widget.notes,
                doc: widget.id,
                preferred: hits,
              ),
            ),
          );
    if (!mounted) return;
    if (n != null) {
      await load(n.revisionId);
    } else {
      await refresh();
    }
  }

  /// 历史入口始终允许回到当前版本。
  Future<void> history() async {
    try {
      final list = await widget.repo.history(widget.id);
      if (!mounted) return;
      final target = await showSelectionSheet<String>(
        context: context,
        title: '历史修订',
        useSafeArea: true,
        builder: (ctx, controller) => ListView(
          controller: controller,
          children: [
            ListTile(
              title: const Text('查看最新版'),
              onTap: () => Navigator.pop(ctx, ''),
            ),
            for (final r in list)
              ListTile(
                selected: r.id == rev,
                title: Text('R${r.revisionNumber} · ${r.title}'),
                subtitle: Text(formatChangeSummary(r.changeSummary)),
                onTap: () => Navigator.pop(ctx, r.id),
              ),
          ],
        ),
      );
      if (target != null && mounted) {
        await load(
          target.isEmpty ? null : target,
          entry: list.where((r) => r.id == target).firstOrNull,
        );
      }
    } catch (e) {
      if (mounted) setState(() => warning = describeError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final doc = body;
    final canEdit =
        current &&
        widget.editable &&
        widget.notes.service.capabilities.personalDrafts == true;
    final canSelect =
        enabled && widget.notes.service.capabilities.anchorFormat == 1;
    final ios = theme.platform == TargetPlatform.iOS;
    final vertical = widget.duo?.vertical == true;
    final topTools =
        widget.duo != null &&
        !vertical &&
        MediaQuery.sizeOf(context).width >= 600;
    final floating = ios && !vertical && !topTools && enabled && doc != null;
    if (vertical) {
      widget.duo!.tools({
        if (widget.closeDetail != null) '返回': widget.closeDetail!,
        if (doc != null && enabled) '个人批注': panel,
        if (doc != null && enabled) '全文想法': () => add(null),
        if (doc != null && canEdit && link.available) '编辑文章': edit,
        if (doc != null && link.available) '历史修订': history,
      });
    }
    final compact =
        ios && canEdit && enabled && MediaQuery.sizeOf(context).width < 440;
    final actions = <Widget>[
      if (!compact && canEdit && doc != null)
        platformIcon(
          context,
          IconButton(
            tooltip: '编辑文章',
            onPressed: link.available ? edit : null,
            icon: const Icon(Icons.edit_outlined),
          ),
          symbol: 'square.and.pencil',
        ),
      if (compact)
        platformIcon(
          context,
          IconButton(
            tooltip: '更多操作',
            key: const Key('reader-more'),
            icon: const Icon(Icons.more_horiz),
            onPressed: doc == null || !link.available
                ? null
                : () async {
                    final choice = await iosActionMenu(context, [
                      '编辑文章',
                      '历史修订',
                    ]);
                    if (!mounted || !link.available || body == null) return;
                    if (choice == '编辑文章') await edit();
                    if (choice == '历史修订') await history();
                  },
          ),
          symbol: 'ellipsis',
        )
      else
        platformIcon(
          context,
          IconButton(
            tooltip: '历史修订',
            onPressed: doc == null || !link.available ? null : history,
            icon: const Icon(Icons.history),
          ),
          symbol: 'clock.arrow.circlepath',
        ),
      if (topTools && enabled)
        platformIcon(
          context,
          IconButton(
            key: const Key('note-new'),
            tooltip: '全文想法',
            onPressed: doc == null ? null : () => add(null),
            icon: const Icon(Icons.add_comment_outlined),
          ),
          symbol: 'plus.bubble',
        ),
      if (enabled)
        platformIcon(
          context,
          IconButton(
            tooltip: '个人批注',
            onPressed: doc == null ? null : panel,
            icon: Badge(
              label: MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.2,
                child: Text(notes.length > 99 ? '99+' : '${notes.length}'),
              ),
              isLabelVisible: notes.isNotEmpty,
              child: const Icon(Icons.forum_outlined),
            ),
          ),
          symbol: 'text.bubble',
          count: notes.length,
        ),
    ];
    return Scaffold(
      extendBody: floating,
      appBar: vertical
          ? null
          : ios
          ? iosContentBar(
              context,
              title,
              actions: actions,
              onBack: widget.closeDetail,
            )
          : AppBar(
              title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
              actions: [...actions, const SizedBox(width: 10)],
            ),
      body: SafeArea(
        bottom: !floating,
        child: doc == null
            ? Center(
                child: error == null
                    ? const CircularProgressIndicator()
                    : platformText(
                        context,
                        TextButton(
                          onPressed: () =>
                              load(rev.isEmpty ? widget.revision : rev),
                          child: Text('$error · 重试'),
                        ),
                      ),
              )
            : Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Builder(
                    builder: (inner) => SingleChildScrollView(
                      key: ValueKey(rev),
                      controller: scroll,
                      padding: ios
                          ? EdgeInsets.fromLTRB(
                              16,
                              12,
                              16,
                              24 +
                                  (floating
                                      ? MediaQuery.paddingOf(inner).bottom
                                      : 0),
                            )
                          : const EdgeInsets.fromLTRB(22, 12, 22, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (vertical)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Text(
                                title,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ArticleInfoBar(
                            key: ValueKey('article-info-$rev'),
                            info: info,
                            repo: widget.repo,
                            link: link,
                          ),
                          if (canEdit && hasDraft)
                            platformText(
                              context,
                              TextButton.icon(
                                onPressed: link.available ? edit : null,
                                icon: const Icon(Icons.drafts_outlined),
                                label: const Text('有个人草稿 · 继续编辑'),
                              ),
                            ),
                          if (warning != null) Text(warning!),
                          const SizedBox(height: 16),
                          ReadingBlocks(
                            doc: doc,
                            images: doc.pictures.isEmpty
                                ? null
                                : widget.notes.service.images,
                            imagesAllowed: imagesAllowed,
                            notes: notes,
                            revision: rev,
                            font: font,
                            web: Uri.parse(
                              '${widget.notes.service.client.base}/#/doc/${widget.id}?revision=$rev',
                            ),
                            onOffset: (i) => offset = i,
                            onQuote: canSelect ? add : null,
                            onSelecting: enabled
                                ? (value) => selecting.value = value
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
      ),
      bottomNavigationBar: vertical || topTools || !enabled || doc == null
          ? null
          : ValueListenableBuilder(
              valueListenable: selecting,
              builder: (_, active, child) => Visibility(
                visible:
                    !active &&
                    MediaQuery.viewInsetsOf(context).bottom == 0 &&
                    (ModalRoute.isCurrentOf(context) ?? true),
                maintainState: true,
                maintainAnimation: true,
                maintainSize: ios,
                child: child!,
              ),
              child: ios
                  ? IosReadingTools(openNotes: panel, addNote: () => add(null))
                  : AndroidReadingTools(
                      openNotes: panel,
                      addNote: () => add(null),
                    ),
            ),
    );
  }
}
