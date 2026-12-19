/// 知识库标题与连接提示共用一行，状态变化不改变目录高度。
library;

import 'package:material_ui/material_ui.dart';

import '../../core/server_link.dart';

/// 目录，包括平板左栏，按实际分配宽度布局。
class LibraryTitle extends StatelessWidget {
  const LibraryTitle({
    super.key,
    required this.link,
    this.logoSize = 32,
    this.fontSize = 22,
  });

  final ServerLink link;
  final double logoSize, fontSize;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (_, box) => Row(
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: box.maxWidth * .55),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/brand.png',
                    width: logoSize,
                    height: logoSize,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '知迹',
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: ValueListenableBuilder(
            valueListenable: link,
            builder: (_, state, _) => state == LinkState.online
                ? const SizedBox.shrink()
                : _ConnectionStatus(state: state, retry: link.check),
          ),
        ),
      ],
    ),
  );
}

/// 先缩短文案，再退为图标；完整原因通过长按提示和读屏保留。
class _ConnectionStatus extends StatelessWidget {
  const _ConnectionStatus({required this.state, required this.retry});
  final LinkState state;
  final VoidCallback retry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final (icon, label, short, color) = switch (state) {
      LinkState.offline => (
        Icons.wifi_off_rounded,
        state.label,
        '已断网',
        colors.onSurfaceVariant,
      ),
      LinkState.checking => (
        Icons.sync_rounded,
        '正在连接…',
        '连接中',
        colors.brightness == Brightness.dark
            ? const Color(0xffffb65c)
            : const Color(0xffa74c00),
      ),
      LinkState.certificate => (
        Icons.gpp_bad_outlined,
        '证书异常',
        '证书异常',
        colors.error,
      ),
      LinkState.unavailable || LinkState.unreachable => (
        Icons.cloud_off_outlined,
        state.label,
        '服务异常',
        colors.error,
      ),
      LinkState.restored || LinkState.online => (
        Icons.cloud_done_outlined,
        state.label,
        '已恢复',
        colors.primary,
      ),
    };
    final canRetry = !state.available && state != LinkState.checking;
    final description = canRetry ? '${state.label}，点按重试' : state.label;
    final style = Theme.of(context).textTheme.labelMedium!
        .copyWith(fontSize: 13, color: color, fontWeight: FontWeight.w600);
    return LayoutBuilder(
      builder: (context, box) {
        final size = MediaQuery.textScalerOf(context).scale(13);
        final width = box.maxWidth - 32;
        final text = width >= size * label.length
            ? label
            : width >= size * short.length
            ? short
            : '';
        return Semantics(
          key: const Key('library-connection'),
          liveRegion: true,
          button: canRetry,
          label: description,
          excludeSemantics: true,
          onTap: canRetry ? retry : null,
          child: Tooltip(
            message: description,
            child: InkWell(
              onTap: canRetry ? retry : null,
              borderRadius: BorderRadius.circular(24),
              child: SizedBox(
                height: 48,
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(icon, size: 18, color: color),
                        if (text.isNotEmpty) ...[
                          const SizedBox(width: 5),
                          Text(
                            text,
                            style: style,
                            maxLines: 1,
                            softWrap: false,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
