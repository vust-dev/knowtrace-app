/// 管理服务探测、会话恢复及登录前后的页面生命周期。
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:material_ui/material_ui.dart';

import '../../api/adapters/service.dart';
import '../../api/generated/api.dart' show ApiException;
import '../../core/connection.dart';
import '../../ui/launch.dart';
import '../../ui/ios/ios_auth.dart';
import '../../ui/android/android_theme.dart';
import '../../ui/connection_frame.dart';
import '../about/about.dart';
import '../connection/confirm.dart';
import '../library/library_page.dart';

/// 服务配置与 Cookie 放在同一份系统安全存储记录中。
class AuthGate extends StatefulWidget {
  const AuthGate({super.key, this.createService});

  /// 可在测试里控制服务探测和身份校验的完成时机。
  final Service Function(SessionClient)? createService;
  @override
  State<AuthGate> createState() => _AuthGateState();
}

/// 切换连接前释放原连接池，禁止沿用旧账号。
class _AuthGateState extends State<AuthGate> {
  final address = TextEditingController();
  final user = TextEditingController();
  final password = TextEditingController();
  final vault = const FlutterSecureStorage();
  static const key = 'knowtrace.session.v1';
  bool busy = true, active = false, restoring = true;
  String? error, restoreError;
  Service? server;
  @override
  void initState() {
    super.initState();
    restore();
  }

  @override
  void dispose() {
    address.dispose();
    user.dispose();
    password.dispose();
    server?.client.close();
    super.dispose();
  }

  /// 冷启动重新验证账号，网络异常不擦除本地凭据。
  Future<void> restore() async {
    if (!restoring) {
      setState(() {
        restoring = true;
        busy = true;
        restoreError = null;
        error = null;
      });
    }
    Service? attempt;
    try {
      final stored = await vault.read(key: key);
      if (!mounted || stored == null) return;
      final data = jsonDecode(stored);
      address.text = data['base'];
      user.text = data['user'];
      final s = (widget.createService ?? Service.new)(
        SessionClient(serviceUri(address.text), pin: data['pin']),
      );
      attempt = s;
      await s.probe();
      if (!mounted) {
        s.client.close();
        return;
      }
      server = s;
      if (data['cookie'] != null) {
        s.client.cookie = Cookie.fromSetCookieValue(data['cookie']);
        await s.restore(data['id']);
        if (mounted) openSession(s);
      }
    } catch (e) {
      final previous = server;
      attempt?.client.close();
      if (previous != null && e is ApiException && e.code == 401) {
        server = Service(
          SessionClient(previous.client.base, pin: previous.client.pin),
        )..capabilities = previous.capabilities;
        error = '会话已过期，请重新登录';
      } else {
        server = null;
        restoreError = describeError(e);
      }
    } finally {
      if (mounted) {
        setState(() {
          busy = false;
          restoring = false;
        });
      }
    }
  }

  /// 持久化时不保留密码，退出后仅保留地址和账号名。
  Future<void> persist(Service s, bool signedIn) => vault.write(
    key: key,
    value: jsonEncode({
      'base': s.client.base.toString(),
      'pin': s.client.pin,
      'user': user.text.trim(),
      if (signedIn) ...{
        'cookie': s.client.cookie.toString(),
        'id': s.account.id,
      },
    }),
  );

  /// 过期时阻止继续读写，返回登录页。
  void openSession(Service s) {
    active = true;
    final link = s.client.link;
    ConnectionFrame.attach(context, link);
    link.start(
      network: Connectivity().onConnectivityChanged.map(
        (types) => !types.contains(ConnectivityResult.none),
      ),
      retryAfter: () => s.client.retryAfter,
      probe: (recovering) async {
        final epoch = link.epoch;
        if (recovering) s.client.renewTransport();
        await s.probe();
        if (recovering && !s.client.blocked && link.epoch == epoch) {
          await s.restore(s.account.id);
        }
      },
    );
    s.client.expired = () {
      if (!mounted || server != s) return;
      ConnectionFrame.attach(context, null);
      Navigator.of(context).popUntil((r) => r.isFirst);
      setState(() {
        active = false;
        error = '会话已过期，请重新登录';
        server = Service(SessionClient(s.client.base, pin: s.client.pin))
          ..capabilities = s.capabilities;
      });
      persist(s, false);
    };
  }

  /// 对 HTTP 和不受信任的叶证书分别征求确认。
  Future<void> connect() async {
    final uri = serviceUri(address.text);
    if (uri.scheme == 'http' &&
        !await confirm(
          context,
          '使用明文 HTTP？',
          '$uri\n密码和会话可能被截获。仅在可信测试网络中继续。',
          '接受风险并连接',
          destructive: true,
        )) {
      return;
    }
    var s = Service(SessionClient(uri));
    try {
      await s.probe();
    } catch (e) {
      s.client.close();
      if (e is! TlsException &&
          !(e is ApiException && e.innerException is TlsException)) {
        rethrow;
      }
      final c = await inspectCertificate(uri);
      if (c == null ||
          !mounted ||
          !await confirm(
            context,
            '核对自签名证书',
            '$uri\n主题 ${c.subject}\n签发者 ${c.issuer}\n有效期 ${c.startValidity} 至 ${c.endValidity}\nSHA-256\n${fingerprint(c)}\n请与服务器管理端独立核对。',
            '确认并固定证书',
          )) {
        return;
      }
      s = Service(SessionClient(uri, pin: fingerprint(c)));
      await s.probe();
    }
    server = s;
  }

  /// 同一时刻只执行一次连接或登录。
  Future<void> submit() async {
    if (busy) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final s = server;
      if (s == null) {
        await connect();
        return;
      }
      if (user.text.trim().isEmpty || password.text.isEmpty) {
        error = '请输入用户名和密码';
        return;
      }
      await s.login(user.text.trim(), password.text);
      password.clear();
      await persist(s, true);
      openSession(s);
    } catch (e) {
      error = describeError(e);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  /// 先请求服务端注销，失败时明确提示。
  Future<void> logout() async {
    final s = server!;
    try {
      await s.api.logoutApiV1AuthLogoutPost('1').requiredData;
      await persist(s, false);
      s.client.close();
      if (mounted) {
        ConnectionFrame.attach(context, null);
        setState(() {
          active = false;
          server = null;
          error = null;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(describeError(e))));
      }
    }
  }

  @override
  Widget build(BuildContext context) => LaunchFrame(
    restoring: restoring,
    error: restoreError,
    retry: restore,
    changeServer: () => setState(() {
      restoreError = null;
      user.clear();
      password.clear();
    }),
    child: restoring || restoreError != null
        ? const SizedBox.shrink()
        : _content(context),
  );

  /// 两步表单共用品牌栏，保留输入地址和更换服务器入口。
  Widget _content(BuildContext context) {
    final s = server;
    if (active && s != null) {
      return LibraryPage(key: ObjectKey(s), service: s, onLogout: logout);
    }
    final theme = Theme.of(context);

    /// 先移除信任记录，再释放连接并返回地址输入。
    Future<void> changeServer() async {
      await vault.delete(key: key);
      s!.client.close();
      password.clear();
      if (mounted) {
        setState(() {
          server = null;
          error = null;
        });
      }
    }

    if (theme.platform == TargetPlatform.iOS) {
      return IosAuthForm(
        address: address,
        user: user,
        password: password,
        busy: busy,
        error: error,
        submit: submit,
        changeServer: s == null ? null : changeServer,
        about: () => openAbout(context),
      );
    }
    final android = usesAndroid(context);
    final showLandscape =
        android &&
        MediaQuery.sizeOf(context).height >= 700 &&
        MediaQuery.viewInsetsOf(context).bottom == 0 &&
        MediaQuery.textScalerOf(context).scale(16) <= 20;
    return Scaffold(
      body: CustomPaint(
        painter: showLandscape
            ? LaunchLandscape(theme.brightness == Brightness.dark, 1)
            : null,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 410),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (android) ...[
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.asset(
                            'assets/brand.png',
                            width: 76,
                            height: 76,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '知迹 KnowTrace',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ] else
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/brand.png',
                              width: 48,
                              height: 48,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Flexible(
                            child: Text(
                              '知迹 KnowTrace',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 32),
                    if (s == null)
                      TextField(
                        key: const Key('server-url'),
                        enabled: !busy,
                        controller: address,
                        keyboardType: TextInputType.url,
                        autocorrect: false,
                        decoration: const InputDecoration(
                          labelText: '服务器地址',
                          hintText: 'https://',
                          prefixIcon: Icon(Icons.dns_outlined),
                        ),
                        onSubmitted: (_) => submit(),
                      )
                    else ...[
                      TextField(
                        key: const Key('username'),
                        controller: user,
                        enabled: !busy,
                        decoration: const InputDecoration(
                          labelText: '用户名',
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        key: const Key('password'),
                        controller: password,
                        enabled: !busy,
                        obscureText: true,
                        enableSuggestions: false,
                        autocorrect: false,
                        decoration: const InputDecoration(
                          labelText: '密码',
                          prefixIcon: Icon(Icons.lock_outline),
                        ),
                        onSubmitted: (_) => submit(),
                      ),
                    ],
                    if (error != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Text(
                          error!,
                          style: TextStyle(color: theme.colorScheme.error),
                        ),
                      ),
                    const SizedBox(height: 24),
                    FilledButton(
                      key: const Key('auth-submit'),
                      onPressed: busy ? null : submit,
                      child: Text(
                        busy
                            ? '正在验证…'
                            : s == null
                            ? '连接服务器'
                            : '登录',
                      ),
                    ),
                    if (s != null)
                      TextButton(
                        onPressed: busy ? null : changeServer,
                        child: const Text('更换服务器并清除信任设置'),
                      ),
                    TextButton(
                      key: const Key('auth-about'),
                      onPressed: () => openAbout(context),
                      child: const Text('关于知迹'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
