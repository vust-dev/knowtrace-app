/// 身份、阅读偏好与跨项目的个人内容。
library;

import '../../ui/content_icon.dart';
import '../../ui/ios/ios_profile.dart';
import '../../ui/android/android_panels.dart';
import '../../ui/android/android_theme.dart';

import 'package:material_ui/material_ui.dart';

import '../../ui/ios/ios_actions.dart';

import '../../ui/platform_controls.dart';

import '../../api/adapters/service.dart';
import '../../api/generated/api.dart';
import '../../app/knowtrace.dart';
import '../../core/connection.dart';
import '../../core/server_link.dart';
import '../../data/library_repository.dart';
import '../../sync/notes.dart';
import '../editor/editor.dart';
import '../connection/confirm.dart';
import '../about/about.dart';

/// 仅用本地头像，禁止向第三方泄露账号。
class UserBadge extends StatelessWidget {
  const UserBadge(this.user, {super.key, this.large = false});
  final Account user;
  final bool large;
  @override
  Widget build(BuildContext context) => CircleAvatar(
    radius: large ? 23 : 17,
    backgroundColor: large && Theme.of(context).platform != TargetPlatform.iOS
        ? Theme.of(context).colorScheme.surface
        : null,
    child: Text(
      const {
            'fox': '🦊',
            'cat': '🐱',
            'dog': '🐶',
            'panda': '🐼',
            'rabbit': '🐰',
          }[user.avatar] ??
          user.username.characters.firstOrNull ??
          '知',
      style: large ? const TextStyle(fontSize: 22) : null,
    ),
  );
}

/// 地址只占一行，长按或使用读屏可获得完整地址与连接状态。
class ProfileServerAddress extends StatelessWidget {
  const ProfileServerAddress(this.address, this.state, {super.key});

  final Uri address;
  final LinkState state;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final dark = colors.brightness == Brightness.dark;
    final color = switch (state) {
      LinkState.online ||
      LinkState.restored => Color(dark ? 0xff75d6ba : 0xff087963),
      LinkState.checking => Color(dark ? 0xffffb65c : 0xffa74c00),
      LinkState.offline => Color(dark ? 0xffbdbdbd : 0xff616161),
      LinkState.unreachable ||
      LinkState.unavailable ||
      LinkState.certificate => colors.error,
    };
    return Tooltip(
      message: '${state.label}\n$address',
      excludeFromSemantics: true,
      child: Row(
        children: [
          DecoratedBox(
            key: const Key('profile-server-status'),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: const SizedBox.square(dimension: 8),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              address.toString(),
              semanticsLabel: '服务器，$address，${state.label}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

/// 账户级入口与项目选择相互独立。
class Profile extends StatefulWidget {
  const Profile({
    super.key,
    required this.notes,
    required this.repo,
    required this.logout,
    required this.onNotes,
  });
  final Notes notes;
  final LibraryRepository repo;
  final Future<void> Function() logout;
  final VoidCallback onNotes;
  @override
  State<Profile> createState() => _ProfileState();
}

/// 所有偏好都来自本实例本账号。
class _ProfileState extends State<Profile> {
  Notes get notes => widget.notes;
  late final service = notes.service;
  double size = 16;
  @override
  void initState() {
    super.initState();
    notes.position('font').then((v) {
      if (mounted && v >= 14) setState(() => size = v);
    });
  }

  bool get ios => Theme.of(context).platform == TargetPlatform.iOS;

  /// 两端共用相同的账户偏好，取消选择不会覆盖旧值。
  void changeTheme(ThemeMode? mode) {
    if (mode == null) return;
    notes.store('theme', [mode.name]);
    appTheme.value = mode;
    setState(() {});
  }

  /// 分组标题沿用平台的层级与色彩。
  Widget heading(String text) => Padding(
    padding: EdgeInsets.fromLTRB(16, usesAndroid(context) ? 16 : 22, 16, 6),
    child: Text(
      text,
      style: TextStyle(
        color: ios
            ? Theme.of(context).colorScheme.onSurfaceVariant
            : Theme.of(context).colorScheme.primary,
        fontSize: ios ? 14 : null,
        fontWeight: ios ? FontWeight.w500 : FontWeight.bold,
      ),
    ),
  );

  /// 设置内容只构建一次，平台样式不参与同步、权限及清理操作。
  List<Widget> group(List<Widget> items) => usesAndroid(context)
      ? [AndroidSettingsGroup(children: items)]
      : ios
      ? [IosSettingsGroup(children: items)]
      : items;

  @override
  Widget build(BuildContext context) {
    final android = usesAndroid(context);
    final background = android
        ? Theme.of(context).colorScheme.surfaceContainerLow
        : null;
    final account = ListTile(
      leading: UserBadge(service.account, large: android || ios),
      title: Text(
        service.account.username,
        maxLines: ios ? 1 : null,
        overflow: ios ? TextOverflow.ellipsis : null,
        style: ios
            ? const TextStyle(fontSize: 21, fontWeight: FontWeight.w600)
            : android
            ? Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700)
            : null,
      ),
      subtitle: ValueListenableBuilder(
        valueListenable: service.client.link,
        builder: (_, state, _) =>
            ProfileServerAddress(service.client.base, state),
      ),
    );
    final children = <Widget>[
      if (ios)
        IosSettingsGroup(
          key: const Key('profile-account'),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: account,
            ),
          ],
        )
      else if (android)
        FoldedPanel(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: account,
          ),
        )
      else
        Card.filled(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: account,
          ),
        ),
      heading('个人内容'),
      ...group([
        ListTile(
          leading: const ContentIcon(ContentKind.notes),
          trailing: android || ios ? const Icon(Icons.chevron_right) : null,
          title: const Text('我的批注'),
          onTap: widget.onNotes,
        ),
        ListTile(
          leading: const ContentIcon(ContentKind.draft),
          trailing:
              (android || ios) && service.capabilities.personalDrafts == true
              ? const Icon(Icons.chevron_right)
              : null,
          title: const Text('我的草稿'),
          subtitle: service.capabilities.personalDrafts == true
              ? null
              : const Text('服务器尚未支持跨端草稿'),
          onTap: service.capabilities.personalDrafts == true
              ? () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Drafts(notes)),
                )
              : null,
        ),
      ]),
      heading('同步与存储'),
      ...group([
        Column(
          children: [
            FutureBuilder(
              future: notes.localEdits(),
              builder: (_, s) => Column(
                children: [
                  for (final id in s.data ?? <String>[])
                    ListTile(
                      leading: const ContentIcon(ContentKind.draft),
                      title: const Text('本机文章输入 · 待核对'),
                      subtitle: Text(id),
                      onTap: () async {
                        try {
                          final article = await widget.repo.article(id);
                          final spaces = await widget.repo.spaces();
                          for (final space in spaces.where(
                            (w) => ['owner', 'editor'].contains(w.role),
                          )) {
                            final projects = await widget.repo.projects(
                              space.id,
                            );

                            if (projects.any(
                                  (p) => p.id == article.projectId,
                                ) &&
                                context.mounted) {
                              await editArticle(context, notes, id);
                              if (mounted) setState(() {});
                              return;
                            }
                          }
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('当前账号已无编辑权限')),
                            );
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(describeError(e))),
                            );
                          }
                        }
                      },
                    ),
                ],
              ),
            ),

            StreamBuilder<void>(
              stream: notes.changes,
              builder: (_, _) => FutureBuilder(
                future: notes.pending(),
                builder: (_, s) => ListTile(
                  leading: const ContentIcon(ContentKind.sync),
                  title: Text(
                    s.hasError ? '无法读取待办' : '待同步批注 · ${s.data?.length ?? "…"}',
                  ),
                  subtitle: Text(
                    s.data?.firstOrNull?['state']?.toString() ?? '查看同步状态',
                  ),
                  onTap: widget.onNotes,
                  trailing: platformText(
                    context,
                    TextButton(
                      onPressed: () async {
                        if (!service.client.link.available) {
                          await service.client.link.check();
                          return;
                        }
                        try {
                          await notes.sync();
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(describeError(e))),
                            );
                          }
                        }
                        if (mounted) setState(() {});
                      },
                      child: const Text('重试'),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        ListTile(
          leading: const ContentIcon(ContentKind.cleanup),
          title: const Text('清理批注缓存'),
          subtitle: const Text('保留待同步操作与个人草稿'),
          onTap: () async {
            if (!await confirm(
              context,
              '清理本机缓存？',
              '下次同步时重新获取批注。',
              '清理',
              destructive: true,
            )) {
              return;
            }
            await (await notes.database).transaction((tx) async {
              await tx.delete('remote');
              await tx.delete('meta', where: 'id=?', whereArgs: ['cursor']);
            });
          },
        ),
      ]),
      heading('阅读与关于'),
      ...group([
        if (ios) ...[
          IosThemePicker(value: appTheme.value, onChanged: changeTheme),
          IosFontSlider(
            size: size,
            onChanged: (v) => setState(() => size = v),
            onChangeEnd: (v) => notes.remember('font', v),
          ),
        ] else ...[
          ListTile(
            leading: const ContentIcon(ContentKind.theme),
            title: const Text('主题'),
            trailing: DropdownButton(
              underline: android ? const SizedBox.shrink() : null,
              value: appTheme.value,
              items: [
                for (final mode in ThemeMode.values)
                  DropdownMenuItem(
                    value: mode,
                    child: Text(['跟随系统', '浅色', '深色'][mode.index]),
                  ),
              ],
              onChanged: changeTheme,
            ),
          ),
          ListTile(
            leading: android
                ? Icon(
                    Icons.format_size_rounded,
                    color: Theme.of(context).colorScheme.primary,
                  )
                : null,
            title: Text(
              '正文字号 · ${size.round()}',
              style: TextStyle(fontSize: size),
            ),
            subtitle: Slider(
              min: 14,
              max: 24,
              divisions: 5,
              value: size,
              onChanged: (v) => setState(() => size = v),
              onChangeEnd: (v) => notes.remember('font', v),
            ),
          ),
        ],
        ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              'assets/brand.png',
              width: android || ios ? 30 : 38,
            ),
          ),
          key: const Key('profile-about'),
          title: const Text('关于知迹'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => openAbout(
            context,
            serverVersion: service.capabilities.serverVersion,
          ),
        ),
      ]),
      if (ios) ...[
        const SizedBox(height: 24),
        IosSettingsGroup(
          children: [
            platformText(
              context,
              TextButton(
                key: const Key('profile-logout'),
                style: TextButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
                onPressed: widget.logout,
                child: const Text('退出登录', style: TextStyle(fontSize: 17)),
              ),
              destructive: true,
            ),
          ],
        ),
      ] else ...[
        if (android) const SizedBox(height: 14) else const Divider(),
        TextButton(
          onPressed: widget.logout,
          child: Text(
            '退出登录',
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ),
      ],
    ];
    if (ios) return IosProfile(children: children);
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(backgroundColor: background, title: const Text('我的')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

/// 草稿列表跨授权项目，可继续或主动放弃。
class Drafts extends StatefulWidget {
  const Drafts(this.notes, {super.key});
  final Notes notes;
  @override
  State<Drafts> createState() => _DraftsState();
}

/// 放弃操作携带列表中的草稿代次及版本。
class _DraftsState extends State<Drafts> {
  late var list = widget.notes.api.myDrafts().requiredData;

  /// 避免向 setState 返回 Future，确保列表在草稿被消费后刷新。
  void reload() {
    final next = widget.notes.api.myDrafts().requiredData;
    setState(() {
      list = next;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: detailBar(
      context,
      '我的草稿',
      actions: [
        platformIcon(
          context,
          IconButton(
            onPressed: reload,
            tooltip: '刷新',
            icon: const Icon(Icons.refresh),
          ),
          symbol: 'arrow.clockwise',
        ),
      ],
    ),
    body: FutureBuilder(
      future: list,
      builder: (_, s) {
        if (s.hasError) return Center(child: Text(describeError(s.error!)));
        if (!s.hasData) {
          return const Center(child: CircularProgressIndicator.adaptive());
        }
        return ListView(
          children: [
            if (s.data!.isEmpty) const ListTile(title: Text('没有未提交的草稿')),
            for (final d in s.data!)
              ListTile(
                title: Text(d.title),
                subtitle: Text(
                  '${d.workspaceName} / ${d.projectName} · ${d.needsReview ? "需核对版本" : "可继续编辑"}',
                ),
                onTap: () async {
                  await editArticle(context, widget.notes, d.documentId);
                  if (mounted) reload();
                },
                trailing: platformIcon(
                  context,
                  IconButton(
                    tooltip: '放弃草稿',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () async {
                      if (!await confirm(
                        context,
                        '放弃草稿？',
                        '所有设备都会失去这份个人草稿，正式文章不受影响。',
                        '放弃',
                        destructive: true,
                      )) {
                        return;
                      }
                      try {
                        await widget.notes.api
                            .discardPersonalDraft(
                              d.documentId,
                              '1',
                              d.id,
                              d.version,
                            )
                            .requiredData;
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(describeError(e))),
                          );
                        }
                      }
                      if (mounted) reload();
                    },
                  ),
                  destructive: true,
                ),
              ),
          ],
        );
      },
    ),
  );
}
