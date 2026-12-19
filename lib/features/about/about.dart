/// 关于页与第三方许可均可在无会话、无网络时打开。
library;

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:cupertino_ui/cupertino_ui.dart' as cu;
import 'package:material_ui/material_ui.dart';

import '../../ui/ios/ios_actions.dart';

import '../../ui/platform_controls.dart';

import 'package:url_launcher/url_launcher.dart';

import 'catalog.dart';

/// 由连接、登录、恢复失败和个人中心共用同一路由。
void openAbout(BuildContext context, {String? serverVersion}) {
  Navigator.push<void>(
    context,
    MaterialPageRoute(
      builder: (_) => AboutKnowTrace(serverVersion: serverVersion),
    ),
  );
}

/// 只有用户点击才检查外链的可达性，不附加用户会话。
Future<void> _external(BuildContext context, String address) async {
  try {
    final uri = Uri.parse(address);
    if (uri.scheme == 'https' && uri.host.isNotEmpty && uri.userInfo.isEmpty) {
      final socket = await Socket.connect(
        uri.host,
        uri.port,
        timeout: const Duration(seconds: 4),
      );
      socket.destroy();
      if (!context.mounted ||
          await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        return;
      }
    }
  } on Exception {
    // 离线、平台无浏览器或系统拒绝跳转都留在当前页。
  }
  if (context.mounted) {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('链接暂不可用，请检查网络后重试')));
  }
}

/// 限制平板正文宽度，窄分屏保留单栏阅读顺序。
class _Page extends StatelessWidget {
  const _Page(this.title, this.body);
  final String title;
  final Widget body;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: detailBar(context, title),
    body: SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: body,
        ),
      ),
    ),
  );
}

/// 版本与本地资源独立加载，清单异常时仍能读到项目自身许可。
class AboutKnowTrace extends StatefulWidget {
  const AboutKnowTrace({super.key, this.serverVersion});
  final String? serverVersion;
  @override
  State<AboutKnowTrace> createState() => _AboutState();
}

/// 只在打开页面时加载一次构建信息。
class _AboutState extends State<AboutKnowTrace> {
  final catalog = Catalog.load();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _Page(
      '关于知迹',
      FutureBuilder<Catalog>(
        future: catalog,
        builder: (context, snapshot) {
          final data = snapshot.data;
          return ListView(
            key: const Key('about-page'),
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      theme.colorScheme.primaryContainer.withValues(alpha: .55),
                      theme.colorScheme.surface,
                    ],
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 24,
                  horizontal: 12,
                ),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(19),
                      child: Image.asset(
                        'assets/brand.png',
                        width: 78,
                        height: 78,
                        excludeFromSemantics: true,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      '知迹 KnowTrace',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    if (data != null)
                      Text(
                        'App ${data.version} · 构建号 ${data.number}',
                        textAlign: TextAlign.center,
                      )
                    else if (snapshot.hasError)
                      const Text('无法读取当前构建信息')
                    else
                      const LinearProgressIndicator(),
                    if (widget.serverVersion != null)
                      Text(
                        '服务器 ${widget.serverVersion}',
                        style: theme.textTheme.bodySmall,
                      ),
                    const SizedBox(height: 14),
                    Text(
                      '让每一次思考都有迹可循。',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        letterSpacing: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              for (final link in [
                (
                  '项目主页',
                  Image.asset(
                    theme.brightness == Brightness.dark
                        ? 'assets/github_white.png'
                        : 'assets/github_black.png',
                    key: const Key('about-github'),
                    width: 24,
                    height: 24,
                    semanticLabel: 'GitHub',
                  ),
                  projectUrl,
                ),
                ('版本日志', const Icon(Icons.history), '$projectUrl/releases'),
                ('获取源代码', const Icon(Icons.code), data?.source ?? projectUrl),
              ])
                ListTile(
                  leading: link.$2,
                  title: Text(link.$1),
                  trailing: const Icon(
                    Icons.open_in_new,
                    size: 18,
                    semanticLabel: '外部链接',
                  ),
                  onTap: () => _external(context, link.$3),
                ),
              const Divider(),
              ListTile(
                key: const Key('about-license'),
                leading: const Icon(Icons.description_outlined),
                title: const Text('开源许可证'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  final text = await rootBundle.loadString('LICENSE');
                  if (context.mounted) {
                    _detail(
                      context,
                      Component('知迹 KnowTrace', '移动端 App', 'App', 'MIT', null, [
                        text,
                      ]),
                      own: true,
                    );
                  }
                },
              ),
              ListTile(
                key: const Key('about-notices'),
                leading: const Icon(Icons.favorite_border),
                title: const Text('开源软件声明'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => NoticesPage(
                      data?.items ?? const [],
                      fallback: data == null,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 26),
                child: Text(
                  'Copyright © 2026 gwj',
                  style: theme.textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// 详情单独滚动，中文用途不混进上游原文。
void _detail(BuildContext context, Component item, {bool own = false}) {
  Navigator.push<void>(
    context,
    MaterialPageRoute(
      builder: (context) => _Page(
        own ? '开源许可证' : '许可详情',
        ListView(
          key: const Key('license-detail'),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            SelectableText(
              item.displayName,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            SelectableText('${item.version} · ${item.license}'),
            if (own)
              const Padding(
                padding: EdgeInsets.only(top: 14),
                child: Text('本许可适用于知迹移动端 App。第三方组件及资源分别遵循各自的许可，详见「开源软件声明」。'),
              )
            else if (item.purpose != null)
              Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Text(item.purpose!),
              ),
            if (item.url != null)
              Align(
                alignment: Alignment.centerLeft,
                child: platformText(
                  context,
                  TextButton.icon(
                    onPressed: () => _external(context, item.url!),
                    icon: const Icon(Icons.open_in_new, size: 16),
                    label: const Text('上游项目'),
                  ),
                ),
              ),
            const Divider(height: 32),
            if (item.texts.isEmpty) const Text('许可原文待核实'),
            for (final text in item.texts)
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: SelectableText(
                  text,
                  style: const TextStyle(height: 1.55),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

/// 名称链接到上游，许可入口保留完整标识，版本和用途在详情中展示。
class _CoreProject extends StatelessWidget {
  const _CoreProject(this.item);
  final Component item;

  @override
  Widget build(BuildContext context) {
    final url = item.url;
    final style = TextButton.styleFrom(
      minimumSize: const Size(48, 48),
      padding: const EdgeInsets.symmetric(horizontal: 4),
    );
    return LayoutBuilder(
      builder: (context, bounds) => Row(
        children: [
          Expanded(
            child: Tooltip(
              message: item.displayName,
              child: platformText(
                context,
                TextButton(
                  key: ValueKey('core-home-${item.name}'),
                  style: style,
                  onPressed: url == null ? null : () => _external(context, url),
                  child: Row(
                    children: [
                      if (url != null) ...[
                        const Icon(
                          Icons.open_in_new,
                          size: 16,
                          semanticLabel: '外部链接',
                        ),
                        const SizedBox(width: 6),
                      ],
                      Expanded(
                        child: Text(
                          item.displayName,
                          textAlign: TextAlign.start,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: bounds.maxWidth * .55),
            child: platformText(
              context,
              TextButton(
                key: ValueKey('core-license-${item.name}'),
                style: style,
                onPressed: () => _detail(context, item),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(item.license, maxLines: 1, softWrap: false),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.chevron_right, size: 18),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 重点项目与搜索结果引用同一组件，返回时保留筛选和滚动位置。
class NoticesPage extends StatefulWidget {
  const NoticesPage(this.items, {super.key, this.fallback = false});
  final List<Component> items;
  final bool fallback;
  @override
  State<NoticesPage> createState() => _NoticesState();
}

/// 将 Flutter 依赖和引擎附带的原始声明单独呈现，避免误报为已启用插件。
class _NoticesState extends State<NoticesPage> {
  final query = TextEditingController();
  String group = '全部';
  @override
  void dispose() {
    query.dispose();
    super.dispose();
  }

  /// 筛选和从详情返回时保持当前列表的阅读位置。
  void filter(String next) {
    setState(() => group = next);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final list = widget.items
        .where(
          (item) =>
              (group == '全部' || item.group == group) &&
              item.matches(query.text),
        )
        .toList();
    return _Page(
      '开源软件声明',
      DefaultTabController(
        length: 2,
        child: Column(
          key: const Key('notices-page'),
          children: [
            const TabBar(
              tabs: [
                Tab(text: '致敬开源'),
                Tab(text: '全部组件'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ListView(
                    key: const PageStorageKey('thanks'),
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                    children: [
                      Card.filled(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                '每一页知识的背后，都有无数人默默贡献的代码。\n\n知迹建立在众多优秀的开源项目之上。从文字的呈现，到数据的保存，每一次阅读与记录，都离不开这些开源成果。\n\n感谢所有开源项目的作者、维护者和贡献者。',
                                style: TextStyle(height: 1.55),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                '愿知识自由流动，愿每一份贡献都有迹可循。',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (widget.fallback)
                        const Text('本机构建清单暂不可用，可查看 Flutter 随包声明。')
                      else ...[
                        const SizedBox(height: 20),
                        Text('核心项目', style: theme.textTheme.titleLarge),
                        for (final (index, item)
                            in widget.items
                                .where((e) => e.purpose != null)
                                .indexed) ...[
                          if (index > 0) const Divider(height: 1),
                          _CoreProject(item),
                        ],
                      ],
                      const Divider(height: 32),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Flutter 随包声明'),
                        subtitle: const Text('查看框架、引擎和插件随附的原始声明'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.push<void>(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const _RegistryPage(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  ListView(
                    key: const PageStorageKey('component-list'),
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                    children: [
                      const SizedBox(height: 16),
                      _Search(query, () => filter(group)),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        children: [
                          for (final name in {
                            '全部',
                            ...widget.items.map((e) => e.group),
                          })
                            if (theme.platform == TargetPlatform.iOS)
                              Semantics(
                                selected: group == name,
                                child: cu.CupertinoButton(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  onPressed: () => filter(name),
                                  color: group == name
                                      ? theme.colorScheme.primary
                                      : theme.colorScheme.surfaceContainerHigh,
                                  borderRadius: BorderRadius.circular(24),
                                  child: Text(
                                    name,
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: group == name
                                          ? theme.colorScheme.onPrimary
                                          : theme.colorScheme.onSurface,
                                    ),
                                  ),
                                ),
                              )
                            else
                              ChoiceChip(
                                label: Text(name),
                                selected: group == name,
                                onSelected: (_) => filter(name),
                              ),
                        ],
                      ),
                      if (list.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Text(
                            '共 ${list.length} 个组件',
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                      if (list.isEmpty)
                        platformText(
                          context,
                          TextButton(
                            onPressed: () {
                              query.clear();
                              filter('全部');
                            },
                            child: const Text('没有匹配的组件，清空筛选'),
                          ),
                        ),
                      for (final item in list) _row(context, item),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 搜索支持名称、许可证与 SPDX 标识。
class _Search extends StatelessWidget {
  const _Search(this.controller, this.changed);
  final TextEditingController controller;
  final VoidCallback changed;
  @override
  Widget build(BuildContext context) => TextField(
    key: const Key('notice-search'),
    controller: controller,
    onChanged: (_) => changed(),
    decoration: InputDecoration(
      labelText: '搜索组件、许可证或 SPDX',
      prefixIcon: const Icon(Icons.search),
      suffixIcon: platformIcon(
        context,
        IconButton(
          tooltip: '清空搜索',
          onPressed: () {
            controller.clear();
            changed();
          },
          icon: const Icon(Icons.clear),
        ),
      ),
    ),
  );
}

/// 保留名称、版本与许可三项，窄屏时允许多行。
Widget _row(BuildContext context, Component item) => ListTile(
  contentPadding: EdgeInsets.zero,
  title: Text(item.displayName),
  subtitle: Text('${item.version} · ${item.license}'),
  trailing: const Icon(Icons.chevron_right),
  onTap: () => _detail(context, item),
);

/// 延迟读取 Flutter 的大量随包声明，以免阻塞启动和关于页。
class _RegistryPage extends StatefulWidget {
  const _RegistryPage();
  @override
  State<_RegistryPage> createState() => _RegistryState();
}

/// 按需构建原文列表，保留同名组件的多份版权记录。
class _RegistryState extends State<_RegistryPage> {
  final entries = Catalog.registry();
  final query = TextEditingController();
  @override
  void dispose() {
    query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _Page(
    'Flutter 随包声明',
    Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _Search(query, () => setState(() {})),
          Expanded(
            child: FutureBuilder<List<Component>>(
              future: entries,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(child: Text('无法读取随包声明'));
                }
                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator.adaptive(),
                  );
                }
                final needle = query.text.trim().toLowerCase();
                final rows = snapshot.data!
                    .where(
                      (e) =>
                          e.matches(needle) ||
                          e.texts.any(
                            (text) => text.toLowerCase().contains(needle),
                          ),
                    )
                    .toList();
                if (rows.isEmpty) return const Center(child: Text('没有匹配的声明'));
                return ListView.builder(
                  itemCount: rows.length,
                  itemBuilder: (context, i) => _row(context, rows[i]),
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}
