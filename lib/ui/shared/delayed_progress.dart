/// 快速加载不显示进度条，等待期间不占用列表高度。
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// 只在加载期间挂载。请求完成或切走页面时一并取消计时。
class DelayedProgress extends StatefulWidget {
  const DelayedProgress({super.key});

  @override
  State<DelayedProgress> createState() => _DelayedProgressState();
}

class _DelayedProgressState extends State<DelayedProgress> {
  late final Timer timer;
  bool visible = false;

  @override
  void initState() {
    super.initState();
    timer = Timer(const Duration(milliseconds: 200), () {
      setState(() => visible = true);
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      visible ? const LinearProgressIndicator() : const SizedBox.shrink();
}
