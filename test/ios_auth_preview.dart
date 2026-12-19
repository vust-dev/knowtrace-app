/// 用内存中的连接记录预览登录入口，禁止发起账号请求。
library;

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:knowtrace_app/api/adapters/service.dart';
import 'package:knowtrace_app/app/knowtrace.dart';
import 'package:knowtrace_app/features/auth/auth_gate.dart';
import 'package:material_ui/material_ui.dart';

/// 只供模拟器和组件测试使用的离线服务。
class PreviewAuthService extends Service {
  PreviewAuthService(super.client);
  @override
  Future<void> probe() async {}
  @override
  Future<void> login(String username, String password) async =>
      throw StateError('离线预览');
}

/// 显示已配置服务但尚未登录的状态。
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  FlutterSecureStorage.setMockInitialValues({
    'knowtrace.session.v1': '{"base":"https://example.invalid","user":"demo"}',
  });
  const app = KnowTrace();
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: app.theme(Brightness.light),
      darkTheme: app.theme(Brightness.dark),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('zh', 'CN')],
      home: const AuthGate(createService: PreviewAuthService.new),
    ),
  );
}
