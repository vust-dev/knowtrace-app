/// Android 普通确认框以两种常驻底色区分主次操作，保留完整的触控范围。
library;

import 'dart:math' show max, min;

import 'package:material_ui/material_ui.dart';

/// 优先收紧水平留白，单行容不下完整操作名称时改为上下排列。
class AndroidConfirmDialog extends StatelessWidget {
  const AndroidConfirmDialog({
    super.key,
    required this.title,
    required this.content,
    required this.action,
    required this.onCancel,
    required this.onConfirm,
  });

  final Widget title, content;
  final String action;
  final VoidCallback onCancel, onConfirm;

  @override
  Widget build(BuildContext context) {
    const gap = 8.0;
    const cancel = '取消';
    const preferredPadding = EdgeInsets.symmetric(horizontal: 16);
    const insets = EdgeInsets.symmetric(horizontal: 40, vertical: 24);
    const actionsPadding = EdgeInsets.fromLTRB(24, 0, 24, 24);
    const padding = EdgeInsets.symmetric(horizontal: 12, vertical: 4);
    final colors = Theme.of(context).colorScheme;
    final label =
        FilledButtonTheme.of(context).style?.textStyle?.resolve({}) ??
        Theme.of(context).textTheme.labelLarge!;

    /// 以单行宽度决定横排空间，以实际折行高度保证两个按钮等高。
    Size measure(String text, double available) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: label),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
        locale: Localizations.maybeLocaleOf(context),
      );
      try {
        painter.layout(maxWidth: max(0, available - padding.horizontal));
        return Size(painter.maxIntrinsicWidth.ceilToDouble(), painter.height);
      } finally {
        painter.dispose();
      }
    }

    // AlertDialog 会预先测量内容的固有尺寸，因此在弹窗外获取可用宽度。
    return LayoutBuilder(
      builder: (context, constraints) {
        final available =
            constraints.maxWidth -
            MediaQuery.viewInsetsOf(context).horizontal -
            insets.horizontal -
            actionsPadding.horizontal;
        final secondary = measure(cancel, available);
        final primary = measure(action, available);
        final textWidth = max(secondary.width, primary.width);
        final preferred = textWidth + preferredPadding.horizontal;
        final half = (available - gap) / 2;
        // 留足单行文字的空间，否则由弹窗将两个操作自动排成两行。
        final width = half >= textWidth + padding.horizontal
            ? min(half, preferred)
            : preferred;
        final height = max(
          40.0,
          max(secondary.height, primary.height) + padding.vertical,
        );
        final style = FilledButton.styleFrom(
          textStyle: label,
          padding: padding,
          minimumSize: Size(width, height),
          tapTargetSize: MaterialTapTargetSize.padded,
        );
        return AlertDialog(
          title: title,
          content: content,
          insetPadding: insets,
          actionsPadding: actionsPadding,
          buttonPadding: const EdgeInsets.symmetric(horizontal: gap),
          actionsOverflowButtonSpacing: gap,
          actions: [
            FilledButton.tonal(
              key: const Key('confirm-cancel'),
              style: style.copyWith(
                backgroundColor: WidgetStatePropertyAll(
                  Color.alphaBlend(
                    colors.primary.withValues(alpha: .14),
                    colors.primaryContainer,
                  ),
                ),
                foregroundColor: WidgetStatePropertyAll(
                  colors.onPrimaryContainer,
                ),
              ),
              onPressed: onCancel,
              child: const Text(cancel),
            ),
            FilledButton(
              key: const Key('confirm-accept'),
              style: style,
              onPressed: onConfirm,
              child: Text(action, textAlign: TextAlign.center),
            ),
          ],
        );
      },
    );
  }
}
