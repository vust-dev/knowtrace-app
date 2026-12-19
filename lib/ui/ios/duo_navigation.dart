/// 由 UIKit 决定系统栏方向，Flutter 保留唯一的业务状态。
library;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../shared/app_tab.dart';

/// 连接当前登录页面，弹窗、键盘或二级路由覆盖时让出系统操作区。
class DuoNavigation extends ChangeNotifier {
  DuoNavigation(this.select);
  final ValueChanged<AppTab> select;
  static const _channel = MethodChannel('knowtrace/duo');
  String? edge;
  double? division;
  bool get supported => edge != null;
  bool get vertical => supported && edge != 'horizontal';
  bool _closed = false, _scheduled = false;
  bool _visible = false, _reading = false, _dark = false;
  AppTab _tab = AppTab.library;
  String? _last;
  Map<String, VoidCallback> _actions = {};

  /// 老系统和未注册插件的测试引擎继续沿用原导航。
  Future<void> attach() async {
    _channel.setMethodCallHandler((call) async {
      if (_closed) return;
      switch (call.method) {
        case 'layout':
          _layout(call.arguments);
        case 'select':
          final index = call.arguments;
          if (_visible &&
              index is int &&
              index >= 0 &&
              index < AppTab.values.length) {
            select(AppTab.values[index]);
          }
        case 'action':
          if (_visible && _reading) _actions[call.arguments]?.call();
      }
    });
    try {
      _layout(await _channel.invokeMethod<Object>('attach'));
    } on MissingPluginException {
      return;
    } on PlatformException catch (error) {
      debugPrint('无法连接折叠屏导航：$error');
    }
  }

  void _layout(Object? value) {
    if (_closed || value is! Map || value['edge'] is! String) return;
    edge = value['edge'] as String;
    division = value['partial'] == true
        ? (value['division'] as num?)?.toDouble()
        : null;
    notifyListeners();
  }

  /// 父页面与正文在同一帧更新，合并后一次交给 UIKit，避免旧文章操作短暂露出。
  void update(
    AppTab tab, {
    required bool visible,
    required bool reading,
    required bool dark,
  }) {
    _tab = tab;
    _visible = visible && vertical;
    _reading = reading && tab == AppTab.library;
    _dark = dark;
    if (supported) _schedule();
  }

  void tools(Map<String, VoidCallback> actions) {
    _actions = actions;
    _schedule();
  }

  void _schedule() {
    if (_scheduled || _closed) return;
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      if (_closed) return;
      final labels = _reading && _visible ? _actions.keys.toList() : <String>[];
      final signature = '$_tab/$_visible/$_dark/$labels';
      if (_last == signature) return;
      _last = signature;
      _channel.invokeMethod<void>('sync', {
        'index': _tab.index,
        'visible': _visible,
        'dark': _dark,
        'tools': labels,
        'labels': [for (final tab in AppTab.values) tab.label],
        'keys': [for (final tab in AppTab.values) 'navigation-${tab.name}'],
      });
    });
  }

  @override
  void dispose() {
    _closed = true;
    _actions = {};
    _channel.setMethodCallHandler(null);
    if (supported) {
      _channel.invokeMethod<void>('sync', {'visible': false, 'index': 0});
    }
    super.dispose();
  }
}

/// 两个栏位始终占据相同的元素位置，折叠时仅改变尺寸与可见性。
class DuoLibraryLayout extends StatelessWidget {
  const DuoLibraryLayout({
    super.key,
    required this.directory,
    required this.reader,
    required this.division,
  });
  final Widget directory;
  final Widget? reader;
  final double? division;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    bottom: false,
    child: LayoutBuilder(
      builder: (ctx, box) {
        final wide = box.maxWidth >= 740;
        final width = wide
            ? (division != null
                  ? (division! - MediaQuery.paddingOf(context).left).clamp(
                      280.0,
                      box.maxWidth - 300,
                    )
                  : (box.maxWidth * .37).clamp(290.0, 350.0))
            : box.maxWidth;
        return Stack(
          fit: StackFit.expand,
          children: [
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: width,
              child: Offstage(
                offstage: !wide && reader != null,
                child: directory,
              ),
            ),
            Positioned(
              left: wide ? width : 0,
              right: 0,
              top: 0,
              bottom: 0,
              child: Offstage(
                offstage: !wide && reader == null,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: wide
                        ? Border(
                            left: BorderSide(color: Theme.of(ctx).dividerColor),
                          )
                        : null,
                  ),
                  child: reader ?? const Center(child: Text('选择一篇文章开始阅读')),
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}
