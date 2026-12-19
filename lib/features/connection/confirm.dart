/// 涉及传输风险与删除操作时必须由用户主动选择。
library;

import 'package:material_ui/material_ui.dart';

import '../../ui/platform_controls.dart';

/// 用户取消、返回或关闭时均不执行操作。
Future<bool> confirm(
  BuildContext context,
  String title,
  String body,
  String action, {
  bool destructive = false,
}) async =>
    await showAdaptiveDialog<bool>(
      context: context,
      builder: (ctx) => platformAlert(
        ctx,
        title: Text(title),
        content: SingleChildScrollView(child: SelectableText(body)),
        actions: [
          DialogChoice(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('取消'),
          ),
          DialogChoice(
            primary: true,
            destructive: destructive,
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(action),
          ),
        ],
      ),
    ) ??
    false;
