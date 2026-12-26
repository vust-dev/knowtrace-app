/// 顶栏使用无背景的系统图标，分页和浮动操作保留玻璃样式。
library;

import 'package:cupertino_ui/cupertino_ui.dart' as cu;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'ios_navigation_bar.dart';

/// 顶栏与分页共用图标和点击尺寸，只有分页需要额外指定圆形底板直径。
abstract final class IosIconMetrics {
  static const double target = 44;
  static const double glassDiameter = 32;
  static const double symbolSize = 16;
  static const double spacing = 4;
}

/// 浮动操作由 UIKit 接收点击，兼容路径保留文字缩放和禁用语义。
class IosGlassAction extends StatefulWidget {
  const IosGlassAction({
    super.key,
    required this.label,
    required this.onPressed,
    this.symbol,
    this.icon,
    this.primary = false,
    this.iconOnly = false,
    this.plainIconColor,
    this.height = IosIconMetrics.target,
    this.width,
  });
  final String label;
  final VoidCallback? onPressed;
  final String? symbol;
  final Widget? icon;
  final bool primary, iconOnly;

  /// 无背景图标使用主题前景色或操作指定的颜色，玻璃按钮留空。
  final Color? plainIconColor;

  final double height;
  final double? width;

  @override
  State<IosGlassAction> createState() => _IosGlassActionState();
}

/// 连接随原生视图释放，已被其他路由覆盖的按钮不能发起新操作。
class _IosGlassActionState extends State<IosGlassAction> {
  late final available = hasIosGlass();
  MethodChannel? channel;

  /// 每个实例单独回传，始终读取最新的业务回调。
  void connect(int id) {
    if (!mounted) return;
    channel?.setMethodCallHandler(null);
    channel = MethodChannel('knowtrace/reading-tools/$id')
      ..setMethodCallHandler((call) async {
        if (mounted &&
            call.method == 'press' &&
            (ModalRoute.isCurrentOf(context) ?? true)) {
          widget.onPressed?.call();
        }
      });
  }

  @override
  void dispose() {
    channel?.setMethodCallHandler(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final large = MediaQuery.textScalerOf(context).scale(15) > 19;
    final dark = colors.brightness == Brightness.dark;
    final enabled = widget.onPressed != null;
    final tint = widget.plainIconColor ?? colors.primary;
    final fg = widget.primary ? colors.onPrimary : tint;
    final symbol = widget.symbol;
    return SizedBox(
      width: widget.width,
      child: FutureBuilder<bool>(
        future: available,
        builder: (_, snap) {
          if (snap.data == true &&
              !MediaQuery.highContrastOf(context) &&
              (!large || widget.iconOnly)) {
            return SizedBox(
              height: widget.height,
              child: UiKitView(
                key: ValueKey((
                  dark,
                  enabled,
                  widget.label,
                  symbol,
                  widget.primary,
                  widget.iconOnly,
                  widget.plainIconColor,
                )),
                viewType: 'knowtrace/reading-tools',
                creationParamsCodec: const StandardMessageCodec(),
                creationParams: {
                  'label': widget.label,
                  'iconOnly': widget.iconOnly,
                  if (widget.iconOnly) ...{
                    'symbolSize': IosIconMetrics.symbolSize,
                    if (widget.plainIconColor != null)
                      'plain': true
                    else
                      'diameter': IosIconMetrics.glassDiameter,
                  },
                  'primary': widget.primary,
                  'enabled': enabled,
                  'dark': dark,
                  'color': tint.toARGB32(),
                  'symbol': ?symbol,
                  if (widget.key case ValueKey<String> key)
                    'identifier': key.value,
                },
                onPlatformViewCreated: connect,
              ),
            );
          }
          return cu.CupertinoButton(
            minimumSize: Size(IosIconMetrics.target, widget.height),
            padding: widget.iconOnly
                ? EdgeInsets.zero
                : const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
            color: widget.primary
                ? colors.primary
                : widget.iconOnly
                ? null
                : colors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(36),
            onPressed: widget.onPressed,
            child: IconTheme(
              data: IconThemeData(
                size: widget.iconOnly ? IosIconMetrics.symbolSize : 21,
                color: enabled
                    ? fg
                    : colors.onSurfaceVariant.withValues(alpha: .45),
              ),
              child: widget.iconOnly
                  ? widget.icon!
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (!large && widget.icon != null) ...[
                          widget.icon!,
                          const SizedBox(width: 6),
                        ],
                        Flexible(
                          child: Text(
                            widget.label,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              color: enabled ? fg : colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}

/// 顶栏系统图标默认无背景，提交等主要操作沿用按钮指定的前景色。
Widget platformIcon(
  BuildContext context,
  IconButton button, {
  String? symbol,
  bool glassBackground = false,
  bool destructive = false,
  int count = 0,
}) {
  if (Theme.of(context).platform != TargetPlatform.iOS) return button;
  final colors = Theme.of(context).colorScheme;
  final label = button.tooltip!;
  final icon = button.icon;
  final action = symbol == null
      ? cu.CupertinoButton(
          key: button.key,
          padding: EdgeInsets.zero,
          minimumSize: const Size.square(44),
          onPressed: button.onPressed,
          child: IconTheme(
            data: IconThemeData(
              size: 22,
              color: destructive ? colors.error : colors.primary,
            ),
            child: icon,
          ),
        )
      : IosGlassAction(
          key: button.key,
          label: label,
          onPressed: button.onPressed,
          symbol: symbol,
          icon: icon is Badge ? icon.child : icon,
          iconOnly: true,
          plainIconColor: glassBackground
              ? null
              : button.color ?? colors.onSurface,
          width: IosIconMetrics.target,
        );
  return Tooltip(
    message: label,
    child: count > 0
        ? Badge(
            label: Text('$count'),
            alignment: Alignment.topRight,
            child: action,
          )
        : action,
  );
}

/// 内联链接保留正文底色，危险操作使用错误色。
Widget platformText(
  BuildContext context,
  ButtonStyleButton button, {
  Color? color,
  bool destructive = false,
}) {
  if (Theme.of(context).platform != TargetPlatform.iOS) return button;
  final colors = Theme.of(context).colorScheme;
  final primary = button is FilledButton;
  final fg = button.onPressed == null
      ? colors.onSurface.withValues(alpha: .4)
      : destructive
      ? colors.error
      : color ?? (primary ? colors.onPrimary : colors.primary);
  return cu.CupertinoButton(
    key: button.key,
    onPressed: button.onPressed,
    padding: EdgeInsets.symmetric(horizontal: primary ? 18 : 8, vertical: 8),
    minimumSize: const Size(44, 44),
    color: primary ? colors.primary : null,
    borderRadius: BorderRadius.circular(30),
    child: DefaultTextStyle(
      style: TextStyle(color: fg, fontSize: 15, fontWeight: FontWeight.w500),
      textAlign: TextAlign.center,
      child: IconTheme(
        data: IconThemeData(color: fg, size: 18),
        child: button.child!,
      ),
    ),
  );
}
