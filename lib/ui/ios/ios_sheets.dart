/// 保留平台各自的路由、键盘和拖动行为，使用相同的业务内容。
library;

import 'package:cupertino_ui/cupertino_ui.dart' as cu;
import 'package:material_ui/material_ui.dart';

import 'ios_actions.dart';

/// 共享页面由 Material 路由承载时，显式压暗背景，避免白色面板与正文连成一片。
class _ContentSheetRoute<T> extends cu.CupertinoSheetRoute<T> {
  _ContentSheetRoute({
    required super.scrollableBuilder,
    required super.showDragHandle,
  }) : super(topGap: .23, hasPlatformViews: true);

  @override
  Color get barrierColor => const Color(0x42000000);
}

/// 统一内容列表的下拉返回和遮罩，原生按钮随所在页面一起过渡。
Future<T?> showContentSheet<T>(
  BuildContext context,
  ScrollableWidgetBuilder builder, {
  bool showDragHandle = true,
}) => Navigator.of(context, rootNavigator: true).push<T>(
  _ContentSheetRoute<T>(
    scrollableBuilder: builder,
    showDragHandle: showDragHandle,
  ),
);

/// 由 Cupertino 面板接管下拉关闭，列表与面板共享滚动控制器。
Future<T?> showSelectionSheet<T>({
  required BuildContext context,
  required String title,
  required Widget Function(BuildContext, ScrollController?) builder,
  bool useSafeArea = false,
  bool? showDragHandle,
}) {
  if (Theme.of(context).platform != TargetPlatform.iOS) {
    return showModalBottomSheet<T>(
      context: context,
      useSafeArea: useSafeArea,
      showDragHandle: showDragHandle,
      builder: (ctx) => builder(ctx, null),
    );
  }
  return showContentSheet<T>(
    context,
    (ctx, controller) => Material(
      color: Theme.of(ctx).colorScheme.surface,
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(ctx).textTheme.titleMedium,
                    ),
                  ),
                  platformIcon(
                    ctx,
                    IconButton(
                      tooltip: '关闭',
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                    symbol: 'xmark',
                  ),
                ],
              ),
            ),
            Expanded(child: builder(ctx, controller)),
          ],
        ),
      ),
    ),
  );
}

/// 输入面板只允许通过取消或保存离开，避免拖动或点击遮罩丢失输入。
Future<bool?> showNoteComposer(BuildContext context, WidgetBuilder builder) {
  if (Theme.of(context).platform != TargetPlatform.iOS) {
    return showModalBottomSheet<bool>(
      context: context,
      isDismissible: false,
      enableDrag: false,
      useSafeArea: true,
      isScrollControlled: true,
      builder: builder,
    );
  }
  return cu.showCupertinoModalPopup<bool>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => SafeArea(
      bottom: false,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Material(
            color: Theme.of(ctx).colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
            clipBehavior: Clip.antiAlias,
            child: Builder(builder: builder),
          ),
        ),
      ),
    ),
  );
}
