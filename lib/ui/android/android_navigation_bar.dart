/// Android 导航的样式与选中动画由 Material 控件管理。
library;

import 'package:material_ui/material_ui.dart';

import '../shared/app_tab.dart';

/// 仅在 Material 控件边界转换索引，业务入口使用标签语义。
class AndroidNavigationBar extends StatelessWidget {
  const AndroidNavigationBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final AppTab selected;
  final ValueChanged<AppTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return NavigationBar(
      backgroundColor: colors.surfaceContainerLowest,
      elevation: 0,
      height: 74,
      animationDuration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 280),
      indicatorColor: colors.primaryContainer,
      indicatorShape: const StadiumBorder(),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final active = states.contains(WidgetState.selected);
        return theme.textTheme.labelMedium?.copyWith(
          color: active ? colors.primary : colors.onSurfaceVariant,
          fontWeight: active ? FontWeight.w800 : FontWeight.w500,
        );
      }),
      selectedIndex: selected.index,
      onDestinationSelected: (index) => onSelected(AppTab.values[index]),
      destinations: [
        for (final tab in AppTab.values)
          NavigationDestination(
            key: tab.navigationKey,
            label: tab.label,
            icon: Icon(switch (tab) {
              AppTab.library => Icons.auto_stories_outlined,
              AppTab.history => Icons.history_rounded,
              AppTab.annotations => Icons.sticky_note_2_outlined,
              AppTab.profile => Icons.person_outline,
            }),
            selectedIcon: switch (tab) {
              AppTab.library => Icon(Icons.auto_stories, color: colors.primary),
              AppTab.history => Icon(Icons.watch_later, color: colors.primary),
              AppTab.annotations => Icon(
                Icons.sticky_note_2,
                color: colors.primary,
              ),
              AppTab.profile => Icon(Icons.person, color: colors.primary),
            },
          ),
      ],
    );
  }
}
