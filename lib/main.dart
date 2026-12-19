/// 移动端入口。
library;

import 'package:material_ui/material_ui.dart';

import 'app/knowtrace.dart';

/// 插件初始化依赖 Flutter 绑定。
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const KnowTrace());
}
