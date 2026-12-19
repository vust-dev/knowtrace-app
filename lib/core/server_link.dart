/// 一个已登录会话的连通性。设备网络只用于触发检测，恢复须通过服务和身份校验。
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../api/generated/api.dart' show ApiException;

/// 离线期间不能将本机保存显示为已同步。
enum LinkState {
  online('已连接'),
  offline('网络已断开'),
  unreachable('无法连接服务器'),
  unavailable('服务器暂不可用'),
  certificate('服务器证书异常'),
  checking('正在重新连接…'),
  restored('已恢复连接');

  const LinkState(this.label);
  final String label;
  bool get available => this == online || this == restored;
}

/// 忽略切换网络或退出后迟到的结果。健康请求推迟空闲探测，失败按上限退避。
class ServerLink extends ValueNotifier<LinkState> {
  ServerLink() : super(LinkState.online);
  static const _delays = [5, 10, 20, 30, 60];
  Timer? _timer, _hide;
  StreamSubscription<bool>? _network;
  Future<void> Function(bool)? _probe;
  DateTime? Function()? _retryAfter;
  bool _foreground = true, _deviceOffline = false, _testing = false;
  int _attempt = 0, _epoch = 0;
  bool get available => value.available;
  bool get foreground => _foreground;
  int get epoch => _epoch;

  /// 首次登录已验证身份，初始网络通知无需再次发请求。
  void start({
    required Stream<bool> network,
    required Future<void> Function(bool verifyAccount) probe,
    required DateTime? Function() retryAfter,
  }) {
    _probe = probe;
    _retryAfter = retryAfter;
    _schedule();
    var first = true;
    _network = network.listen(
      (connected) {
        final initial = first;
        first = false;
        _deviceOffline = !connected;
        if (!_foreground) return;
        if (!connected) {
          _fail(LinkState.offline);
        } else if (!initial || !available) {
          unawaited(check());
        }
      },
      onError: (Object _) {
        // 系统网络事件不可用时仍通过业务请求和空闲探测判断。
        _deviceOffline = false;
        _schedule();
      },
    );
  }

  /// 仅对连接类错误和服务故障转入离线。权限、限流和版本冲突由业务处理。
  static LinkState? failure(Object error) {
    if (error is ApiException) {
      if (error.innerException != null) return failure(error.innerException!);
      return error.code >= 500 && error.code < 600
          ? LinkState.unavailable
          : null;
    }
    if (error is TlsException) return LinkState.certificate;
    if (error is SocketException ||
        error is TimeoutException ||
        error is HttpException ||
        error is http.ClientException) {
      return LinkState.unreachable;
    }
    return null;
  }

  /// 请求开始时取得代次。旧网络返回不能撤销新状态，普通成功也不能替代重连校验。
  void report(int generation, {Object? error}) {
    if (_probe == null || generation != _epoch || !_foreground || _testing) {
      return;
    }
    if (error == null) {
      if (available) _schedule();
    } else {
      final reason = failure(error);
      if (reason != null && available) _fail(reason);
    }
  }

  /// 在前台空闲时才轮询，设备明确无网络时只等待系统通知或手动重试。
  void _schedule() {
    _timer?.cancel();
    if (_probe == null || !_foreground || _deviceOffline) return;
    final seconds = available ? 30 : _delays[_attempt];
    final delay = Duration(seconds: seconds);
    final wait =
        _retryAfter?.call()?.difference(DateTime.now()) ?? Duration.zero;
    _timer = Timer(wait > delay ? wait : delay, check);
  }

  void _fail(LinkState reason) {
    _epoch++;
    _testing = false;
    _hide?.cancel();
    if (value == LinkState.checking && _attempt < _delays.length - 1) {
      _attempt++;
    }
    value = reason;
    _schedule();
  }

  /// 切后台立即作废在途探测，返回时主动确认当前服务器。
  void pause() {
    _foreground = false;
    _epoch++;
    _testing = false;
    _timer?.cancel();
  }

  Future<void> resume() async {
    _foreground = true;
    await check();
  }

  /// 网络切换和主动重试共用同一轮探测。失败时保留提示，恢复提示只停留片刻。
  Future<void> check() async {
    final probe = _probe;
    if (!_foreground || probe == null || _testing) return;
    if (_retryAfter?.call()?.isAfter(DateTime.now()) == true) {
      _schedule();
      return;
    }
    _timer?.cancel();
    _testing = true;
    final generation = ++_epoch;
    final recovering = !available;
    if (recovering) value = LinkState.checking;
    try {
      await probe(recovering).timeout(const Duration(seconds: 10));
      if (generation != _epoch) return;
      _testing = false;
      _deviceOffline = false;
      _attempt = 0;
      if (recovering) {
        value = LinkState.restored;
        _hide = Timer(const Duration(seconds: 3), () {
          if (value == LinkState.restored) value = LinkState.online;
        });
      }
      _schedule();
    } catch (e) {
      if (generation != _epoch) return;
      _fail(
        _deviceOffline
            ? LinkState.offline
            : failure(e) ?? LinkState.unavailable,
      );
    }
  }

  /// 退出和会话失效时解绑，不能跨账号复用定时器或网络事件。
  void stop() {
    pause();
    _probe = null;
    _hide?.cancel();
    _network?.cancel();
    _network = null;
    value = LinkState.online;
  }
}
