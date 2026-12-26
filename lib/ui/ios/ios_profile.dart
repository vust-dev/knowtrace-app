/// 个人中心的 iOS 布局与偏好控件，不直接读写账户数据。
library;

import 'package:cupertino_ui/cupertino_ui.dart' as cu;
import 'package:material_ui/material_ui.dart';

import '../content_icon.dart';
import 'ios_navigation_bar.dart';
import 'ios_page_header.dart';

/// 大标题滚动收起，底部留白由外层悬浮栏传入。
class IosProfile extends StatelessWidget {
  const IosProfile({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final background = colors.brightness == Brightness.dark
        ? const Color(0xff0c1615)
        : const Color(0xfff2f4f5);
    // 宽屏只让背景延伸到底栏后面，避免字号滑块和标签争用点击区域。
    final reserveTabs = usesWideIosTabs(context);
    final bottom = reserveTabs ? 0.0 : MediaQuery.paddingOf(context).bottom;
    return Material(
      color: background,
      child: SafeArea(
        top: false,
        bottom: reserveTabs,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: CustomScrollView(
              key: const PageStorageKey('ios-profile-scroll'),
              slivers: [
                SliverPersistentHeader(
                  pinned: true,
                  delegate: IosPageHeader(
                    title: '我的',
                    top: MediaQuery.paddingOf(context).top,
                    background: background,
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(16, 8, 16, bottom + 20),
                  sliver: SliverList.list(children: children),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 系统内嵌分组负责圆角与分隔线，复用各业务行的权限和操作。
class IosSettingsGroup extends StatelessWidget {
  const IosSettingsGroup({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListTileTheme(
      data: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        minLeadingWidth: 30,
        horizontalTitleGap: 12,
        minTileHeight: 54,
        titleTextStyle: TextStyle(fontSize: 17, color: colors.onSurface),
        subtitleTextStyle: TextStyle(
          fontSize: 14,
          color: colors.onSurfaceVariant,
        ),
        iconColor: colors.onSurfaceVariant.withValues(alpha: .65),
      ),
      child: cu.CupertinoListSection.insetGrouped(
        margin: EdgeInsets.zero,
        topMargin: 0,
        backgroundColor: Colors.transparent,
        decoration: BoxDecoration(
          color: colors.brightness == Brightness.dark
              ? colors.surfaceContainer
              : Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        dividerMargin: 58,
        additionalDividerMargin: 0,
        separatorColor: colors.outlineVariant.withValues(alpha: .6),
        children: [
          for (final child in children)
            Material(type: MaterialType.transparency, child: child),
        ],
      ),
    );
  }
}

/// 通过整行打开选择面板，取消时不写入主题偏好。
class IosThemePicker extends StatelessWidget {
  const IosThemePicker({
    super.key,
    required this.value,
    required this.onChanged,
  });
  final ThemeMode value;
  final ValueChanged<ThemeMode> onChanged;
  static const _labels = ['跟随系统', '浅色', '深色'];

  /// 面板只返回用户选择，存储逻辑由个人中心统一处理。
  Future<void> _choose(BuildContext context) async {
    final color = Theme.of(context).colorScheme.primary;
    final choice = await cu.showCupertinoModalPopup<ThemeMode>(
      context: context,
      builder: (sheet) => cu.CupertinoActionSheet(
        title: const Text('主题'),
        actions: [
          for (final mode in ThemeMode.values)
            cu.CupertinoActionSheetAction(
              key: Key('profile-theme-${mode.name}'),
              isDefaultAction: mode == value,
              onPressed: () => Navigator.pop(sheet, mode),
              child: Semantics(
                selected: mode == value,
                child: Text(
                  _labels[mode.index],
                  style: TextStyle(color: color),
                ),
              ),
            ),
        ],
        cancelButton: cu.CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(sheet),
          child: Text('取消', style: TextStyle(color: color)),
        ),
      ),
    );
    if (context.mounted && choice != null && choice != value) onChanged(choice);
  }

  @override
  Widget build(BuildContext context) {
    final large = MediaQuery.textScalerOf(context).scale(17) > 22;
    final label = Text(
      _labels[value.index],
      style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
    );
    return ListTile(
      key: const Key('profile-theme'),
      leading: const ContentIcon(ContentKind.theme),
      title: const Text('主题'),
      subtitle: large ? label : null,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!large) label,
          const Icon(Icons.unfold_more_rounded, size: 20),
        ],
      ),
      onTap: () => _choose(context),
    );
  }
}

/// 预览字号跟随滑块，松手后才保存选择。
class IosFontSlider extends StatelessWidget {
  const IosFontSlider({
    super.key,
    required this.size,
    required this.onChanged,
    required this.onChangeEnd,
  });
  final double size;
  final ValueChanged<double> onChanged, onChangeEnd;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return ListTile(
      leading: Icon(Icons.format_size_rounded, color: color),
      title: Text('正文字号 · ${size.round()}', style: TextStyle(fontSize: size)),
      subtitle: Semantics(
        label: '正文字号',
        value: '${size.round()}',
        child: SizedBox(
          height: 44,
          width: double.infinity,
          child: cu.CupertinoSlider(
            key: const Key('profile-font-size'),
            min: 14,
            max: 24,
            divisions: 5,
            value: size,
            activeColor: color,
            onChanged: onChanged,
            onChangeEnd: onChangeEnd,
          ),
        ),
      ),
    );
  }
}
