/// 阅读页的版本与作者信息独立于正文，不参与批注定位。
library;

import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../../api/generated/api.dart';
import '../../core/connection.dart';
import '../../core/server_link.dart';
import '../../data/library_repository.dart';
import '../../ui/ios/ios_actions.dart';
import '../../ui/ios/ios_sheets.dart';

/// 历史快照没有文章状态，不能沿用当前状态或作者。
class ArticleInfo {
  ArticleInfo.current(ArticleDetail d)
    : status = d.status,
      number = d.revisionNumber,
      time = d.updatedAt,
      version = d.productVersion,
      effective = d.effectiveAt,
      user = d.createdBy,
      name = d.author,
      avatar = d.avatar,
      snapshot = null;

  ArticleInfo.snapshot(RevisionDetail r, RevisionEntry? entry)
    : status = null,
      number = r.revisionNumber,
      time = r.createdAt,
      version = r.productVersion,
      effective = r.effectiveAt,
      user = r.createdBy,
      name = entry?.createdBy == r.createdBy ? entry?.author : null,
      avatar = entry?.createdBy == r.createdBy ? entry?.avatar : null,
      snapshot = r;

  final String? status, effective, name, avatar;
  final int number;
  final String time, version, user;
  final RevisionDetail? snapshot;
}

/// 按设备时区显示，无法识别的旧时间格式原样保留。
String _time(String value, {bool dayOnly = false}) {
  final date = DateTime.tryParse(value)?.toLocal();
  if (date == null) return value;
  return date.toString().split('.').first.substring(0, dayOnly ? 10 : 19);
}

/// 只有可见的作者才能点击，网络恢复后重新读取开关。
class ArticleInfoBar extends StatefulWidget {
  const ArticleInfoBar({
    super.key,
    required this.info,
    required this.repo,
    required this.link,
  });
  final ArticleInfo info;
  final LibraryRepository repo;
  final ServerLink link;

  @override
  State<ArticleInfoBar> createState() => _ArticleInfoBarState();
}

class _ArticleInfoBarState extends State<ArticleInfoBar> {
  late var name = widget.info.name;
  late var avatar = widget.info.avatar;
  bool profiles = false, badges = false;
  int generation = 0;

  @override
  void initState() {
    super.initState();
    widget.link.addListener(_connection);
    _load();
  }

  @override
  void dispose() {
    widget.link.removeListener(_connection);
    super.dispose();
  }

  void _connection() {
    if (!widget.link.available) {
      generation++;
      setState(() => profiles = false);
    } else if (widget.link.value == LinkState.restored) {
      _load();
    }
  }

  /// 从批注直接打开历史版本时，按修订与作者双重匹配，失败不阻塞正文。
  Future<void> _load() async {
    if (!widget.link.available) return;
    final id = ++generation;
    final info = widget.info;
    if (info.snapshot case final r? when name == null) {
      try {
        final history = await widget.repo.history(r.documentId);
        if (!mounted || generation != id) return;
        final entry = history
            .where((e) => e.id == r.id && e.createdBy == info.user)
            .firstOrNull;
        if (entry != null) {
          setState(() {
            name = entry.author;
            avatar = entry.avatar;
          });
        }
      } catch (_) {
        // 历史列表不可用时不推测作者。
        return;
      }
    }
    if (info.user.isEmpty || name == null || name!.endsWith('（已删除）')) return;
    try {
      final flags = await widget.repo.profileFeatures();
      if (mounted && generation == id) {
        setState(() {
          profiles = flags.profiles;
          badges = flags.badges;
        });
      }
    } catch (_) {
      // 开关未知时保留署名，隐藏交互入口。
    }
  }

  /// 仅点按后请求摘要，关闭面板即释放数据。
  void _show() {
    showSelectionSheet<void>(
      context: context,
      title: '用户信息',
      useSafeArea: true,
      showDragHandle: true,
      builder: (_, controller) => _ProfileSheet(
        repo: widget.repo,
        user: widget.info.user,
        badges: badges,
        controller: controller,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final info = widget.info;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final status = switch (info.status) {
      'active' => '有效',
      'draft' => '草稿',
      'deprecated' => '已废弃',
      'archived' => '已归档',
      null => '历史修订',
      _ => '状态未知',
    };
    final active = info.status == 'active';
    return DefaultTextStyle(
      style: theme.textTheme.bodySmall!.copyWith(
        color: colors.onSurfaceVariant,
      ),
      child: Wrap(
        spacing: 10,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: active
                  ? colors.primaryContainer
                  : colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Text(
                status,
                style: TextStyle(
                  color: active
                      ? colors.onPrimaryContainer
                      : colors.onSurfaceVariant,
                ),
              ),
            ),
          ),
          Text('R${info.number}', semanticsLabel: '修订 R${info.number}'),
          if (name case final author?)
            Semantics(
              button: profiles,
              label: profiles ? '查看用户信息' : '作者',
              child: InkWell(
                key: const Key('article-author'),
                onTap: profiles ? _show : null,
                borderRadius: BorderRadius.circular(22),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 44),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _Avatar(
                        repo: widget.repo,
                        name: author,
                        avatar: avatar,
                        size: 26,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          author,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: profiles ? colors.primary : colors.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          if (info.version.trim().isNotEmpty) Text(info.version),
          if (info.time.isNotEmpty) Text(_time(info.time)),
          if (info.effective case final date? when date.isNotEmpty)
            Text('生效于 ${_time(date)}'),
        ],
      ),
    );
  }
}

/// 预设动物在本地展示，自定义头像加载失败时使用用户名首字符。
class _Avatar extends StatefulWidget {
  const _Avatar({
    required this.repo,
    required this.name,
    required this.avatar,
    required this.size,
  });
  final LibraryRepository repo;
  final String name;
  final String? avatar;
  final double size;
  @override
  State<_Avatar> createState() => _AvatarState();
}

class _AvatarState extends State<_Avatar> {
  static const animals = {
    'fox': '🦊',
    'panda': '🐼',
    'cat': '🐱',
    'koala': '🐨',
    'owl': '🦉',
    'penguin': '🐧',
    'tiger': '🐯',
    'rabbit': '🐰',
    'dog': '🐶',
  };
  late final image = _image();

  Future<Uint8List>? _image() {
    final id = widget.avatar;
    if (id == null ||
        animals.containsKey(id) ||
        !RegExp(r'^[a-zA-Z0-9_-]+$').hasMatch(id)) {
      return null;
    }
    return widget.repo.avatar(id);
  }

  @override
  Widget build(BuildContext context) {
    final fallback = CircleAvatar(
      radius: widget.size / 2,
      child: Text(
        animals[widget.avatar] ??
            widget.name.characters.firstOrNull?.toUpperCase() ??
            '知',
        textScaler: TextScaler.noScaling,
        style: TextStyle(fontSize: widget.size * .52),
      ),
    );
    return ExcludeSemantics(
      child: FutureBuilder<Uint8List>(
        future: image,
        builder: (_, snap) => snap.hasData
            ? ClipOval(
                child: Image.memory(
                  snap.data!,
                  width: widget.size,
                  height: widget.size,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => fallback,
                ),
              )
            : fallback,
      ),
    );
  }
}

/// 徽章名称与 Web 一致，跳过新服务端未识别的标识。
const _medals = {
  'first': '初次落笔',
  'writer': '知识积累',
  'builder': '知识建造者',
  'library': '知识宝库',
  'maintainer': '精益求精',
  'evergreen': '常青知识',
  'partner': '协作伙伴',
  'connector': '触类旁通',
  'hub': '知识枢纽',
  'appreciated': '深受认可',
  'reader': '热心读者',
  'organizer': '善于总结',
  'regular': '持之以恒',
  'dedicated': '持续耕耘',
  'anniversary': '一路同行',
};

/// 不区分用户不存在和不可见，临时网络错误允许在面板内重试。
class _ProfileSheet extends StatefulWidget {
  const _ProfileSheet({
    required this.repo,
    required this.user,
    required this.badges,
    required this.controller,
  });
  final LibraryRepository repo;
  final String user;
  final bool badges;
  final ScrollController? controller;

  @override
  State<_ProfileSheet> createState() => _ProfileSheetState();
}

class _ProfileSheetState extends State<_ProfileSheet> {
  late Future<ProfileSummary> request = widget.repo.summary(widget.user);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        controller: widget.controller,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        child: FutureBuilder<ProfileSummary>(
          future: request,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator.adaptive());
            }
            if (snapshot.error case final error?) {
              if (error is ApiException &&
                  [401, 403, 404].contains(error.code)) {
                return const Center(child: Text('用户信息暂不可用'));
              }
              return Center(
                child: platformText(
                  context,
                  TextButton(
                    onPressed: () => setState(
                      () => request = widget.repo.summary(widget.user),
                    ),
                    child: Text('${describeError(error)} · 重试'),
                  ),
                ),
              );
            }
            final p = snapshot.requireData;
            final medals = widget.badges
                ? p.badges.where((b) => _medals.containsKey(b.badge)).toList()
                : <ProfileSummaryBadge>[];
            final stats = p.stats;
            return Column(
              key: const Key('profile-summary'),
              children: [
                _Avatar(
                  repo: widget.repo,
                  name: p.username,
                  avatar: p.avatar,
                  size: 56,
                ),
                const SizedBox(height: 8),
                Text(
                  p.username,
                  style: theme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  '${_time(p.createdAt.toIso8601String(), dayOnly: true)} 加入',
                  style: theme.textTheme.bodySmall,
                ),
                if (medals.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final medal in medals)
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: colors.secondaryContainer,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.workspace_premium_rounded,
                                  size: 18,
                                  color: colors.onSecondaryContainer,
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    _medals[medal.badge]!,
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(
                                          color: colors.onSecondaryContainer,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 20),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.surfaceContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final (label, value) in [
                          ('创建文章', stats.created),
                          ('提交修订', stats.revisions),
                          ('被引用', stats.cited),
                        ])
                          Expanded(
                            child: Column(
                              children: [
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    '$value',
                                    style: theme.textTheme.titleLarge?.copyWith(
                                      color: colors.primary,
                                    ),
                                  ),
                                ),
                                Text(
                                  label,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
