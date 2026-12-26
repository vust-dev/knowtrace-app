/// 根据当前 Flutter 引擎注册的 UIKit 能力选择标签栏。
library;

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoTabBar;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../shared/app_tab.dart';

/// iPad 窗口变矮时仍可横排图文。按屏幕短边区分手机横屏，再按窗口宽度适配分屏。
bool usesWideIosTabs(BuildContext context) {
  final display = View.of(context).display;
  return display.size.shortestSide / display.devicePixelRatio >= 600 &&
      MediaQuery.sizeOf(context).width >= 600;
}

/// 两个原生视图在同一个 iOS 26 能力分支内注册，旧系统和组件测试使用 Cupertino。
Future<bool> hasIosGlass() async {
  try {
    return await const MethodChannel('knowtrace/tabs')
            .invokeMethod<bool>('available') ==
        true;
  } on MissingPluginException {
    return false;
  } on PlatformException catch (error) {
    debugPrint('系统玻璃控件不可用：$error');
    return false;
  }
}

/// UIKit 和 Cupertino 共用标签顺序与品牌色，安全区由标签栏处理一次。
class IosNavigationBar extends StatefulWidget {
  const IosNavigationBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final AppTab selected;
  final ValueChanged<AppTab> onSelected;

  @override
  State<IosNavigationBar> createState() => _IosNavigationBarState();
}

/// 系统版本由原生端判断，测试引擎和旧版 iOS 始终保留经典实现。
class _IosNavigationBarState extends State<IosNavigationBar> {
  bool _native = false;
  MethodChannel? _view;

  @override
  void initState() {
    super.initState();
    _checkAvailability();
  }

  /// 等待当前引擎确认已注册平台视图。
  Future<void> _checkAvailability() async {
    final available = await hasIosGlass();
    if (mounted && available) setState(() => _native = true);
  }

  /// 视图创建过程中也可能切换主题或标签，连接后重新发送最新状态。
  void _connect(int id) {
    if (!mounted) return;
    _view?.setMethodCallHandler(null);
    _view = MethodChannel('knowtrace/tabs/$id')
      ..setMethodCallHandler((call) async {
        final index = call.arguments;
        if (mounted &&
            (ModalRoute.isCurrentOf(context) ?? true) &&
            call.method == 'select' &&
            index is int &&
            index >= 0 &&
            index < AppTab.values.length) {
          widget.onSelected(AppTab.values[index]);
        }
      });
    _update();
  }

  Map<String, Object> get _options {
    final colors = Theme.of(context).colorScheme;
    return {
      'index': widget.selected.index,
      'dark': colors.brightness == Brightness.dark,
      'color': colors.primary.toARGB32(),
    };
  }

  /// 只在当前实例失去连接时降级，忽略已销毁视图的迟到响应。
  Future<void> _update() async {
    final view = _view;
    if (view == null) return;
    try {
      await view.invokeMethod<void>('update', _options);
    } on MissingPluginException {
      if (mounted && view == _view) setState(() => _native = false);
    } on PlatformException catch (error) {
      debugPrint('无法同步系统标签栏：$error');
      if (mounted && view == _view) setState(() => _native = false);
    }
  }

  @override
  void didUpdateWidget(IosNavigationBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected != oldWidget.selected) _update();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _update();
  }

  @override
  void dispose() {
    _view?.setMethodCallHandler(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selected = widget.selected;
    final colors = Theme.of(context).colorScheme;
    if (_native) {
      // 弹层覆盖期间只保留占位，避免底层 UIKit 标签栏参与前景列表的合成。
      final current = ModalRoute.isCurrentOf(context) ?? true;
      // 限制原生视图的命中范围，悬浮栏两侧仍可触摸底下的目录。
      return Center(
        heightFactor: 1,
        child: SizedBox(
          width: usesWideIosTabs(context) ? 560 : 320,
          height: 64 + MediaQuery.viewPaddingOf(context).bottom,
          child: Offstage(
            offstage: !current,
            child: UiKitView(
              viewType: 'knowtrace/tabs',
              creationParamsCodec: const StandardMessageCodec(),
              creationParams: {
                ..._options,
                'labels': [for (final tab in AppTab.values) tab.label],
                'keys': [
                  for (final tab in AppTab.values) 'navigation-${tab.name}',
                ],
              },
              onPlatformViewCreated: _connect,
            ),
          ),
        ),
      );
    }
    return CupertinoTabBar(
      currentIndex: selected.index,
      onTap: (index) => widget.onSelected(AppTab.values[index]),
      activeColor: colors.primary,
      inactiveColor: colors.onSurfaceVariant,
      backgroundColor: colors.surface,
      items: [
        for (final tab in AppTab.values)
          BottomNavigationBarItem(
            label: tab.label,
            icon: Icon(switch (tab) {
              AppTab.library =>
                tab == selected ? Icons.book : Icons.book_outlined,
              AppTab.history =>
                tab == selected ? Icons.watch_later : Icons.access_time,
              AppTab.annotations =>
                tab == selected ? Icons.edit : Icons.edit_outlined,
              AppTab.profile =>
                tab == selected ? Icons.person : Icons.person_outline,
            }, key: tab.navigationKey),
          ),
      ],
    );
  }
}
