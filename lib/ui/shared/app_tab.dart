/// 主导航的顺序、文案和测试标识由两端共用。
library;

import 'package:flutter/widgets.dart';

/// 顺序与知识库宿主的 IndexedStack 一致，平台控件只回传标签。
enum AppTab {
  library('知识库'),
  history('阅读历史'),
  annotations('我的批注'),
  profile('我的');

  const AppTab(this.label);
  final String label;

  /// 切换选中图标或语言时不改变自动化定位标识。
  Key get navigationKey => ValueKey('navigation-$name');
}
