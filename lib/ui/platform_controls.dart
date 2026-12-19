/// 共享弹窗和导航栏仅按平台调整展示，操作结果由调用方处理。
library;

import 'package:cupertino_ui/cupertino_ui.dart' as cu;
import 'package:material_ui/material_ui.dart';

import 'ios/ios_reading.dart';

/// 二级页面统一保留返回手势和操作区。
PreferredSizeWidget detailBar(
  BuildContext context,
  String title, {
  List<Widget> actions = const [],
}) => Theme.of(context).platform == TargetPlatform.iOS
    ? iosContentBar(context, title, actions: actions)
    : AppBar(title: Text(title), actions: actions);

/// iOS 弹窗自身提供滚动区域，允许核对长证书、版本正文和合并输入。
Widget platformAlert(
  BuildContext context, {
  required Widget title,
  required Widget content,
  required List<Widget> actions,
}) {
  if (Theme.of(context).platform != TargetPlatform.iOS) {
    return AlertDialog(
      scrollable: content is! SingleChildScrollView,
      title: title,
      content: content,
      actions: actions,
    );
  }
  return cu.CupertinoAlertDialog(
    title: title,
    content: Material(
      type: MaterialType.transparency,
      child: DefaultTextStyle.merge(
        style: TextStyle(
          fontSize: 14,
          color: Theme.of(context).colorScheme.onSurface,
        ),
        child: content is SingleChildScrollView ? content.child! : content,
      ),
    ),
    actions: actions,
  );
}

/// 危险选项只作醒目标记，不会被设为默认操作。
class DialogChoice extends StatelessWidget {
  const DialogChoice({
    super.key,
    required this.onPressed,
    required this.child,
    this.primary = false,
    this.destructive = false,
  });
  final VoidCallback onPressed;
  final Widget child;
  final bool primary, destructive;

  @override
  Widget build(BuildContext context) {
    if (Theme.of(context).platform == TargetPlatform.iOS) {
      return cu.CupertinoDialogAction(
        onPressed: onPressed,
        isDestructiveAction: destructive,
        isDefaultAction: primary && !destructive,
        textStyle: destructive
            ? null
            : TextStyle(color: Theme.of(context).colorScheme.primary),
        child: child,
      );
    }
    if (destructive) {
      return TextButton(
        style: TextButton.styleFrom(
          foregroundColor: Theme.of(context).colorScheme.error,
        ),
        onPressed: onPressed,
        child: child,
      );
    }
    return primary
        ? FilledButton(onPressed: onPressed, child: child)
        : TextButton(onPressed: onPressed, child: child);
  }
}
