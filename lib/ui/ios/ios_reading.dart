/// 阅读、批注、编辑的 iOS 控件。业务页面保留权限判定和保存操作。
library;

import 'package:cupertino_ui/cupertino_ui.dart' as cu;
import 'package:flutter/gestures.dart' show DragStartBehavior;
import 'package:material_ui/material_ui.dart';

import 'ios_actions.dart';

/// 收紧顶部操作间距，为长标题保留单行空间。
PreferredSizeWidget iosContentBar(
  BuildContext context,
  String title, {
  required List<Widget> actions,
  VoidCallback? onBack,
  bool allowBack = true,
}) {
  final colors = Theme.of(context).colorScheme;
  return cu.CupertinoNavigationBar(
    automaticallyImplyLeading: false,
    transitionBetweenRoutes: false,
    backgroundColor: colors.surface,
    padding: const EdgeInsetsDirectional.symmetric(horizontal: 10),
    leading: allowBack && (onBack != null || Navigator.canPop(context))
        ? platformIcon(
            context,
            IconButton(
              key: const Key('ios-back'),
              tooltip: '返回',
              color: colors.primary,
              onPressed: onBack ?? () => Navigator.maybePop(context),
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 21),
            ),
            symbol: 'chevron.backward',
          )
        : null,
    middle: Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: colors.onSurface,
      ),
    ),
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: actions,
    ),
  );
}

/// 面板关闭后再执行所选操作，避免两个模态层争抢输入焦点。
Future<String?> iosActionMenu(
  BuildContext context,
  List<String> labels, {
  String? destructive,
}) {
  final color = Theme.of(context).colorScheme.primary;
  return cu.showCupertinoModalPopup<String>(
    context: context,
    builder: (ctx) => cu.CupertinoActionSheet(
      actions: [
        for (final label in labels)
          cu.CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(ctx, label),
            isDestructiveAction: label == destructive,
            child: Text(
              label,
              style: label == destructive ? null : TextStyle(color: color),
            ),
          ),
      ],
      cancelButton: cu.CupertinoActionSheetAction(
        onPressed: () => Navigator.pop(ctx),
        child: Text('取消', style: TextStyle(color: color)),
      ),
    ),
  );
}

/// iOS 26 分别使用两颗原生玻璃按钮，旧系统及大字号保留可换行的操作。
class IosReadingTools extends StatelessWidget {
  const IosReadingTools({
    super.key,
    required this.openNotes,
    required this.addNote,
  });
  final VoidCallback openNotes, addNote;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    minimum: const EdgeInsets.fromLTRB(12, 8, 12, 10),
    child: Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 350),
        child: Row(
          children: [
            Expanded(
              child: IosGlassAction(
                key: const Key('reader-notes'),
                label: '个人批注',
                height: 52,
                symbol: 'text.bubble',
                icon: const Icon(Icons.notes_rounded),
                onPressed: openNotes,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: IosGlassAction(
                key: const Key('note-new'),
                label: '全文想法',
                height: 52,
                primary: true,
                symbol: 'plus',
                icon: const Icon(Icons.add_rounded),
                onPressed: addNote,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// 输入区使用实色背景，保留可选择的文字、光标和键盘滚动行为。
InputDecoration iosInputDecoration(
  BuildContext context, {
  String? label,
  String? hint,
}) {
  final colors = Theme.of(context).colorScheme;
  return InputDecoration(
    labelText: label,
    hintText: hint,
    alignLabelWithHint: true,
    floatingLabelBehavior: FloatingLabelBehavior.always,
    filled: true,
    fillColor: colors.surfaceContainerLow,
    contentPadding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
  );
}

/// 编辑器不能直接弹出路由。只在正文左边距识别返回，复用按钮的草稿核对。
class IosEditorEdge extends StatefulWidget {
  const IosEditorEdge({super.key, required this.child, required this.leave});
  final Widget child;
  final VoidCallback leave;

  @override
  State<IosEditorEdge> createState() => _IosEditorEdgeState();
}

class _IosEditorEdgeState extends State<IosEditorEdge> {
  double distance = 0;
  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      widget.child,
      Positioned(
        left: 0,
        width: 14,
        top: 0,
        bottom: 0,
        child: GestureDetector(
          excludeFromSemantics: true,
          behavior: HitTestBehavior.translucent,
          // 快速滑动可能只有一个移动事件，必须包含识别器胜出前的位移。
          dragStartBehavior: DragStartBehavior.down,
          onHorizontalDragStart: (_) => distance = 0,
          onHorizontalDragUpdate: (event) => distance += event.delta.dx,
          onHorizontalDragEnd: (event) {
            if (distance > 72 && (event.primaryVelocity ?? 0) >= 0) {
              widget.leave();
            }
          },
        ),
      ),
    ],
  );
}

/// 保存状态与操作始终留在键盘上方。横屏或大字号时可独立滚动长错误提示。
class IosSaveStatus extends StatelessWidget {
  const IosSaveStatus({
    super.key,
    required this.message,
    required this.paused,
    required this.action,
  });
  final String message;
  final bool paused;
  final VoidCallback? action;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ColoredBox(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: Semantics(
                liveRegion: true,
                child: SingleChildScrollView(
                  child: Text(
                    message,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: paused
                          ? theme.colorScheme.error
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IosGlassAction(
              key: const Key('editor-draft-action'),
              width: 100,
              label: paused ? '核对版本' : '保存草稿',
              onPressed: action,
            ),
          ],
        ),
      ),
    );
  }
}
