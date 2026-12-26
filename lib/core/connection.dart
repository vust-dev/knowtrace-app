/// 把每个网络客户端限制在用户确认的服务和代理基础路径内。
library;

import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;

import '../api/generated/api.dart';
import 'server_link.dart';

/// 地址不接受内嵌凭证、查询参数或片段。
Uri serviceUri(String input) {
  final raw = input.trim();
  final uri = Uri.parse(raw.contains('://') ? raw : 'https://$raw');
  if (!['https', 'http'].contains(uri.scheme) ||
      uri.host.isEmpty ||
      uri.userInfo.isNotEmpty ||
      uri.hasQuery ||
      uri.hasFragment ||
      uri.pathSegments.any(
        (s) => s.contains('/') || s.contains('\\') || s == '..' || s == '.',
      )) {
    throw const FormatException('服务器地址无效');
  }
  return Uri.parse(uri.toString().replaceFirst(RegExp(r'/+$'), ''));
}

/// 以完整叶证书指纹绑定主机，变更后在发出 HTTP 请求前终止连接。
String fingerprint(X509Certificate c) => sha256.convert(c.der).toString();

/// 无凭证握手取得待用户核实的证书。
Future<X509Certificate?> inspectCertificate(Uri uri) async {
  X509Certificate? candidate;
  try {
    final socket = await SecureSocket.connect(
      uri.host,
      uri.port,
      timeout: const Duration(seconds: 8),
      onBadCertificate: (c) {
        candidate = c;
        return false;
      },
    );
    socket.destroy();
  } on HandshakeException {
    if (candidate == null) rethrow;
  }
  return candidate;
}

/// 图片传输独立于普通 API 超时和离线判断，离开视口时只中止当前请求。
class AttachmentRequest extends http.Request {
  AttachmentRequest(Uri url) : super('GET', url);

  bool cancelled = false;
  void Function()? _abort;

  /// 响应头之前取消请求，响应头之后取消订阅以停止接收余下的字节。
  void cancel() {
    cancelled = true;
    _abort?.call();
  }

  /// 避免将二进制内容展开成逐个整数；限制异常响应的内存占用。
  Future<Uint8List> _receive(HttpClientResponse response) async {
    const limit = 64 * 1024 * 1024;
    final chunks = StreamIterator(response);
    _abort = () => unawaited(chunks.cancel());
    final bytes = BytesBuilder(copy: false);
    try {
      while (!cancelled && await chunks.moveNext()) {
        if (bytes.length + chunks.current.length > limit) {
          throw const FormatException('图片文件过大');
        }
        bytes.add(chunks.current);
      }
      if (cancelled) throw http.RequestAbortedException(url);
      return bytes.takeBytes();
    } finally {
      _abort = null;
      await chunks.cancel();
    }
  }
}

/// 按服务隔离连接池，仅持久化登录响应产生的会话。
class SessionClient extends http.BaseClient {
  SessionClient(this.base, {this.pin, this.cookie});

  /// 网络切换后新建连接池时继续执行相同的证书校验。
  HttpClient _newTransport() {
    final io = HttpClient(context: pin == null ? null : SecurityContext());
    io.connectionTimeout = const Duration(seconds: 10);
    if (pin != null) {
      io.badCertificateCallback = (c, host, port) =>
          host == base.host &&
          port == base.port &&
          fingerprint(c) == pin &&
          c.startValidity.isBefore(DateTime.now()) &&
          c.endValidity.isAfter(DateTime.now());
    }
    return io;
  }

  /// 已失效的长连接不再参与重连探测，允许旧池内在途请求正常结束。
  void renewTransport() {
    if (blocked) return;
    _io.close();
    _io = _newTransport();
  }

  final Uri base;
  final String? pin;
  late HttpClient _io = _newTransport();
  Cookie? cookie;
  void Function()? expired;
  void Function()? onSessionEnd;
  bool blocked = false;
  DateTime? retryAfter;
  final link = ServerLink();

  /// 限流时优先使用服务端的日期或秒数。
  void defer(String? value) {
    final seconds = int.tryParse(value ?? '');
    if (seconds == null && value != null) {
      try {
        retryAfter = HttpDate.parse(value);
        return;
      } on HttpException {
        // 非法日期按默认等待时间处理。
      }
    }
    retryAfter = DateTime.now().add(Duration(seconds: seconds ?? 60));
  }

  /// 检查路径作用域和 Secure、过期时间，拒绝跨域和过期 Cookie。
  bool accepts(Cookie c, Uri url) {
    final path = c.path ?? '/';
    final domain = c.domain?.replaceFirst(RegExp(r'^\.'), '').toLowerCase();
    return (domain == null || domain == base.host) &&
        (!c.secure || url.scheme == 'https') &&
        (url.path == path ||
            url.path.startsWith(path.endsWith('/') ? path : '$path/')) &&
        (c.maxAge == null || c.maxAge! > 0) &&
        (c.expires == null || c.expires!.isAfter(DateTime.now()));
  }

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final generation = link.epoch;
    if (request is AttachmentRequest) {
      // 附件超时或取消不代表整个服务离线。证书异常仍交给统一连接提示。
      try {
        return await _send(request).timeout(
          const Duration(seconds: 60),
          onTimeout: () {
            request.cancel();
            throw TimeoutException('图片请求超时');
          },
        );
      } on TlsException catch (e) {
        link.report(generation, error: e);
        rethrow;
      }
    }
    if (!link.available && request.method != 'GET') {
      throw StateError(link.value.label);
    }
    try {
      final response = await _send(request)
          .timeout(const Duration(seconds: 25));
      if (response.statusCode < 300) {
        link.report(generation);
      } else if (response.statusCode >= 500) {
        link.report(generation, error: ApiException(response.statusCode, ''));
      }
      return response;
    } catch (e) {
      link.report(generation, error: e);
      rethrow;
    }
  }

  /// 禁止自动跟随重定向，以免代理将用户凭证带到其他服务。
  Future<http.StreamedResponse> _send(http.BaseRequest request) async {
    final url = request.url;
    if (blocked ||
        url.origin != base.origin ||
        !url.path.startsWith('${base.path}/api/v1/') ||
        url.userInfo.isNotEmpty) {
      throw StateError('连接已暂停或地址超出范围');
    }
    final req = await _io.openUrl(request.method, url);
    if (request is AttachmentRequest) {
      if (request.cancelled || blocked) {
        req.abort();
        throw http.RequestAbortedException(url);
      }
      request._abort = () => req.abort(http.RequestAbortedException(url));
    }
    req.followRedirects = false;
    request.headers.forEach(req.headers.set);
    if (request.method != 'GET') req.headers.set('X-KnowTrace', '1');
    final login = url.path.endsWith('/auth/login');
    final current = cookie;
    if (!login && current != null && accepts(current, url)) {
      req.cookies.add(current);
    }
    await req.addStream(request.finalize());
    final res = await req.close();
    if (res.statusCode == 429) defer(res.headers.value('retry-after'));
    final validated =
        request is AttachmentRequest &&
        request.headers.containsKey('if-none-match') &&
        res.statusCode == HttpStatus.notModified;
    if (!validated &&
        (res.isRedirect || res.statusCode >= 300 && res.statusCode < 400)) {
      await res.drain<void>();
      throw const FormatException('服务器重定向');
    }
    if (login && res.statusCode == 200) {
      cookie = null;
      for (final c in res.cookies) {
        if (!accepts(c, Uri.parse('$base/api/v1/auth/me'))) continue;
        if (c.maxAge != null) {
          c.expires = DateTime.now().toUtc().add(Duration(seconds: c.maxAge!));
          c.maxAge = null;
        }
        cookie = c;
        break;
      }
    }
    if (res.statusCode == 401 && !login && current != null && !blocked) {
      expire();
    }
    final bytes = request is AttachmentRequest
        ? await request._receive(res)
        : await res.fold<List<int>>([], (b, v) => b..addAll(v));
    return http.StreamedResponse(
      Stream.value(bytes),
      res.statusCode,
      headers: {
        for (final name in ['etag', 'cache-control', 'vary'])
          if (res.headers[name] case final values?) name: values.join(', '),
        'content-type':
            res.headers.contentType?.toString() ?? 'application/json',
      },
    );
  }

  /// 账号不符与 401 都要中断当前会话。
  void expire() {
    if (blocked) return;
    blocked = true;
    cookie = null;
    link.stop();
    onSessionEnd?.call();
    _io.close();
    expired?.call();
  }

  @override
  void close() {
    blocked = true;
    link.stop();
    onSessionEnd?.call();
    _io.close(force: true);
  }
}

/// 对外只展示分类，避免在错误提示中泄露服务响应。
String describeError(Object e) {
  if (e is ApiException) {
    if (e.innerException != null) return describeError(e.innerException!);
    return switch (e.code) {
      401 => '登录失败或会话已过期，请重新登录',
      403 => '没有访问权限，请检查账号权限',
      404 => '资源不存在或已不可见',
      409 => '版本冲突，请核对最新内容',
      429 => '请求过于频繁，请稍后再试',
      _ => '服务器请求失败（HTTP ${e.code}）',
    };
  }
  if (e is TlsException) return '证书无法验证或已更换，请核对服务器证书';
  if (e is TimeoutException) return '连接超时，请检查网络';
  if (e is SocketException) {
    return e.message.contains('host lookup') ? '无法解析服务器地址' : '无法连接服务器，请检查地址与网络';
  }
  if (e is FormatException) return '地址无效或服务响应不符合契约';
  if (e is UnsupportedError) return '服务器不支持所需的 v1 接口';
  return '操作未完成，请检查服务器和本机存储后重试';
}
