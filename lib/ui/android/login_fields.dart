/// 只向 Android 通知登录框之间的焦点交接，不传递账号或密码。
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// 表单持有焦点，账号和密码内容仍由登录流程管理。
class AndroidLoginFields extends StatefulWidget {
  const AndroidLoginFields({
    super.key,
    required this.username,
    required this.password,
    required this.enabled,
    required this.onSubmit,
  });

  final TextEditingController username, password;
  final bool enabled;
  final VoidCallback onSubmit;

  @override
  State<AndroidLoginFields> createState() => _AndroidLoginFieldsState();
}

/// 仅小米设备注册输入法通道。表单被替换时同步撤销未完成的请求。
class _AndroidLoginFieldsState extends State<AndroidLoginFields> {
  static const _channel = OptionalMethodChannel('knowtrace/login-ime');
  final username = FocusNode();
  final password = FocusNode();
  FocusNode? _current;

  @override
  void initState() {
    super.initState();
    username.addListener(_changed);
    password.addListener(_changed);
  }

  /// 两个节点的监听顺序不固定，按最终焦点去重，首次进入表单无需交接。
  void _changed() {
    final next = username.hasPrimaryFocus
        ? username
        : password.hasPrimaryFocus
        ? password
        : null;
    if (_current == next) return;
    final previous = _current;
    _current = next;
    if (previous != null) {
      unawaited(
        _channel.invokeMethod<void>(next == null ? 'cancel' : 'switch'),
      );
    }
  }

  @override
  void dispose() {
    if (_current != null) unawaited(_channel.invokeMethod<void>('cancel'));
    username.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 16,
    children: [
      TextField(
        key: const Key('username'),
        focusNode: username,
        controller: widget.username,
        enabled: widget.enabled,
        decoration: const InputDecoration(
          labelText: '用户名',
          prefixIcon: Icon(Icons.person_outline),
        ),
        textInputAction: TextInputAction.next,
      ),
      TextField(
        key: const Key('password'),
        focusNode: password,
        controller: widget.password,
        enabled: widget.enabled,
        obscureText: true,
        enableSuggestions: false,
        autocorrect: false,
        decoration: const InputDecoration(
          labelText: '密码',
          prefixIcon: Icon(Icons.lock_outline),
        ),
        onSubmitted: (_) => widget.onSubmit(),
      ),
    ],
  );
}
