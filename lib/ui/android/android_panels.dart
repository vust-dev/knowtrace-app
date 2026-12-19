/// Android 首页与个人中心的品牌色面板和设置分组。
library;

import 'package:material_ui/material_ui.dart';

/// 折页装饰只出现在尾部，文字和触控由上层组件提供。
class FoldedPanel extends StatelessWidget {
  const FoldedPanel({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.primaryContainer,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: _FoldPainter(colors.primary)),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

/// 从右下向外展开的三张折页，沿用启动标记的折线方向。
class _FoldPainter extends CustomPainter {
  const _FoldPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(size.width, size.height);
    final paint = Paint();
    final width = size.width * .39;
    for (final (x, y, opacity) in const [
      (.72, 1.22, .06),
      (.38, .94, .08),
      (.04, .62, .10),
    ]) {
      final page = Path()
        ..moveTo(-width, 0)
        ..quadraticBezierTo(
          -width * .74,
          -size.height * .12,
          -width * x,
          -size.height * y,
        )
        ..lineTo(0, -size.height * .35)
        ..lineTo(0, 0)
        ..close();
      canvas.drawPath(page, paint..color = color.withValues(alpha: opacity));
    }
  }

  @override
  bool shouldRepaint(_FoldPainter oldDelegate) => oldDelegate.color != color;
}

/// 工作空间是项目的上级，长名称只占一行，点击后在选择器查看全称。
class AndroidProjectSwitch extends StatelessWidget {
  const AndroidProjectSwitch({
    super.key,
    required this.workspace,
    required this.project,
    required this.onTap,
  });

  final String? workspace, project;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return FoldedPanel(
      child: InkWell(
        key: const Key('project-switch'),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 14, 16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '工作空间 · ${workspace ?? "请选择"}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        if (project != null) ...[
                          Text(
                            '项目',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Expanded(
                          child: Text(
                            project ?? '选择项目',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: colors.onPrimaryContainer,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              CircleAvatar(
                radius: 20,
                backgroundColor: colors.surface.withValues(alpha: .86),
                child: Icon(Icons.unfold_more_rounded, color: colors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 同组入口共用一个圆角表面，分隔线从文字列开始。
class AndroidSettingsGroup extends StatelessWidget {
  const AndroidSettingsGroup({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: ListTileTheme(
        data: const ListTileThemeData(
          contentPadding: EdgeInsets.symmetric(horizontal: 16),
          minLeadingWidth: 32,
          horizontalTitleGap: 12,
          minTileHeight: 54,
        ),
        child: Column(
          children: [
            for (final (index, child) in children.indexed) ...[
              if (index > 0)
                Divider(
                  height: 1,
                  indent: 60,
                  endIndent: 16,
                  color: colors.outlineVariant.withValues(alpha: .45),
                ),
              child,
            ],
          ],
        ),
      ),
    );
  }
}
