/// 编辑页自动保存个人草稿，顶栏只保留预览切换和共享提交。
library;

import 'package:material_ui/material_ui.dart';

import '../../ui/ios/ios_actions.dart';
import '../../ui/ios/ios_reading.dart';

/// 两项操作始终并排显示，提交用主题主色区分，长按可查看操作名称。
PreferredSizeWidget editorBar(
  BuildContext context, {
  required bool preview,
  required VoidCallback onBack,
  required VoidCallback? onPreview,
  required VoidCallback? onSubmit,
}) {
  final theme = Theme.of(context);
  final actions = <Widget>[
    platformIcon(
      context,
      IconButton(
        key: const Key('editor-preview'),
        tooltip: preview ? '编辑' : '预览',
        icon: Icon(preview ? Icons.edit_outlined : Icons.visibility_outlined),
        onPressed: onPreview,
      ),
      symbol: preview ? 'square.and.pencil' : 'eye',
      plain: true,
    ),
    platformIcon(
      context,
      IconButton(
        key: const Key('editor-submit'),
        tooltip: '提交修订',
        color: theme.colorScheme.primary,
        icon: const Icon(Icons.check_circle_outline_rounded),
        onPressed: onSubmit,
      ),
      symbol: 'checkmark.circle',
      plain: true,
    ),
  ];
  if (theme.platform == TargetPlatform.iOS) {
    return iosContentBar(context, '编辑文章', actions: actions, onBack: onBack);
  }
  return AppBar(
    title: const FittedBox(
      fit: BoxFit.scaleDown,
      child: Text('编辑文章', maxLines: 1),
    ),
    titleSpacing: 12,
    leading: BackButton(onPressed: onBack),
    actionsPadding: const EdgeInsetsDirectional.only(end: 4),
    actions: actions,
  );
}

/// 草稿状态固定在表单上方。只有发生冲突或写入结果未知时提供核对入口。
class EditorDraftStatus extends StatelessWidget {
  const EditorDraftStatus({
    super.key,
    required this.message,
    required this.synced,
    required this.paused,
    required this.onReview,
  });

  final String message;
  final bool synced, paused;
  final VoidCallback? onReview;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 32, maxHeight: 84),
        child: Row(
          children: [
            if (synced) ...[
              Icon(Icons.check_rounded, color: colors.primary, size: 18),
              const SizedBox(width: 6),
            ],
            Expanded(
              child: Semantics(
                liveRegion: true,
                child: SingleChildScrollView(
                  child: Text(
                    message,
                    key: const Key('editor-draft-status'),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: paused ? colors.error : colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),
            if (paused)
              platformText(
                context,
                TextButton(
                  key: const Key('editor-draft-action'),
                  onPressed: onReview,
                  child: const Text('核对版本'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
