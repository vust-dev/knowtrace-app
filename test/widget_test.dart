/// 使用空安全存储验证首次启动及不同可用宽度。
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/app/knowtrace.dart';

/// 首次启动不能默认连接任何内网地址。
void main() {
  for (final size in [const Size(360, 700), const Size(1100, 780)]) {
    testWidgets('首次运行及明文取消 $size', (tester) async {
      FlutterSecureStorage.setMockInitialValues({});
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const KnowTrace());
      await tester.pumpAndSettle();
      expect(find.text('知迹 KnowTrace'), findsOneWidget);
      expect(find.text('连接知识库'), findsNothing);
      expect(find.text('登录知识库'), findsNothing);
      expect(find.text('服务器地址'), findsOneWidget);
      expect(find.byKey(const Key('auth-about')), findsOneWidget);
      final address = find.byKey(const Key('server-url'));
      await tester.enterText(address, 'http://localhost/proxy');
      await tester.tap(find.byKey(const Key('auth-submit')));
      await tester.pumpAndSettle();
      expect(find.text('使用明文 HTTP？'), findsOneWidget);
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(find.text('http://localhost/proxy'), findsOneWidget);
      expect(find.byKey(const Key('password')), findsNothing);
    });
  }
}
