/// 涉及传输风险与删除操作时必须由用户主动选择。
library;

import 'package:material_ui/material_ui.dart';

import '../../ui/android/android_theme.dart';
import '../../ui/android/confirm_dialog.dart';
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
      builder: (ctx) {
        void cancel() => Navigator.pop(ctx, false);
        void accept() => Navigator.pop(ctx, true);
        final content = SingleChildScrollView(child: SelectableText(body));
        if (usesAndroid(ctx) && !destructive) {
          return AndroidConfirmDialog(
            title: Text(title),
            content: content,
            action: action,
            onCancel: cancel,
            onConfirm: accept,
          );
        }
        return platformAlert(
          ctx,
          title: Text(title),
          content: content,
          actions: [
            DialogChoice(onPressed: cancel, child: const Text('取消')),
            DialogChoice(
              primary: true,
              destructive: destructive,
              onPressed: accept,
              child: Text(action),
            ),
          ],
        );
      },
    ) ??
    false;
