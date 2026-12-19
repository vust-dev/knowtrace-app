/// 在主题指定的平台上渲染底部导航，方便跨平台组件测试。
library;

import 'package:material_ui/material_ui.dart';

import '../android/android_navigation_bar.dart';
import '../ios/ios_navigation_bar.dart';
import '../shared/app_tab.dart';

/// 页面持有选中状态，导航不创建独立路由栈或标签控制器。
class AdaptiveNavigationBar extends StatelessWidget {
  const AdaptiveNavigationBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final AppTab selected;
  final ValueChanged<AppTab> onSelected;

  @override
  Widget build(BuildContext context) =>
      Theme.of(context).platform == TargetPlatform.iOS
      ? IosNavigationBar(selected: selected, onSelected: onSelected)
      : AndroidNavigationBar(selected: selected, onSelected: onSelected);
}
