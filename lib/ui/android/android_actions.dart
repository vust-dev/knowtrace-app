/// Android 的阅读和输入操作共用主次按钮布局。
library;

import 'package:material_ui/material_ui.dart';

/// 优先保留完整按钮名称。窄屏大字号下收起装饰图标，不能容纳两列时允许换行。
class AndroidActionPair extends StatelessWidget {
  const AndroidActionPair({
    super.key,
    required this.secondaryKey,
    required this.secondary,
    required this.onSecondary,
    required this.primaryKey,
    required this.primary,
    required this.onPrimary,
    this.secondaryIcon,
    this.primaryIcon,
  });
  final Key secondaryKey, primaryKey;
  final String secondary, primary;
  final VoidCallback? onSecondary, onPrimary;
  final IconData? secondaryIcon, primaryIcon;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final size = MediaQuery.textScalerOf(context).scale(15);
      final space = (box.maxWidth - 12) / 2;
      final icons = space >= size * 4 + 56;
      final colors = Theme.of(context).colorScheme;
      final style = FilledButton.styleFrom(
        minimumSize: const Size(0, 52),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      );
      return Row(
        children: [
          Expanded(
            child: FilledButton.tonalIcon(
              key: secondaryKey,
              style: style.copyWith(
                backgroundColor: WidgetStateProperty.resolveWith(
                  (states) => states.contains(WidgetState.disabled)
                      ? null
                      : colors.primaryContainer,
                ),
                foregroundColor: WidgetStateProperty.resolveWith(
                  (states) => states.contains(WidgetState.disabled)
                      ? null
                      : colors.onPrimaryContainer,
                ),
              ),
              onPressed: onSecondary,
              icon: icons && secondaryIcon != null ? Icon(secondaryIcon) : null,
              label: Text(secondary, textAlign: TextAlign.center),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: FilledButton.icon(
              key: primaryKey,
              style: style,
              onPressed: onPrimary,
              icon: icons && primaryIcon != null ? Icon(primaryIcon) : null,
              label: Text(primary, textAlign: TextAlign.center),
            ),
          ),
        ],
      );
    },
  );
}

/// 阅读工具在平板上居中，底部手势区保留给系统。
class AndroidReadingTools extends StatelessWidget {
  const AndroidReadingTools({
    super.key,
    required this.openNotes,
    required this.addNote,
  });
  final VoidCallback openNotes, addNote;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    minimum: const EdgeInsets.fromLTRB(14, 8, 14, 10),
    child: Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Material(
          color: Theme.of(context).colorScheme.surfaceContainerLowest,
          elevation: 4,
          shadowColor: Colors.black26,
          borderRadius: BorderRadius.circular(34),
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: AndroidActionPair(
              secondaryKey: const Key('reader-notes'),
              secondary: '个人批注',
              onSecondary: openNotes,
              secondaryIcon: Icons.notes_rounded,
              primaryKey: const Key('note-new'),
              primary: '全文想法',
              onPrimary: addNote,
              primaryIcon: Icons.add_rounded,
            ),
          ),
        ),
      ),
    ),
  );
}
