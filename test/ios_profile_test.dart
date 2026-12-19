/// 以实际个人中心验证大字号、受控主题和个人入口，不访问网络或数据库。
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/api/adapters/service.dart';
import 'package:knowtrace_app/api/generated/api.dart'
    show Account, ServerCapabilities;
import 'package:knowtrace_app/app/knowtrace.dart';
import 'package:knowtrace_app/core/connection.dart';
import 'package:knowtrace_app/data/library_repository.dart';
import 'package:knowtrace_app/features/profile/profile.dart';
import 'package:knowtrace_app/ui/ios/ios_profile.dart';

import 'ios_preview.dart' show PreviewNotes;

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('iOS 我的 $brightness 窄屏双倍字号、主题取消和字号保存', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 700);
      addTearDown(tester.view.reset);
      final service =
          Service(
              SessionClient(
                serviceUri(
                  'https://example.invalid/very/long/address/for/test',
                ),
              ),
            )
            ..account = Account(
              id: 'u',
              username: '很长的用户名' * 6,
              createdAt: '',
              deletedAt: null,
              isActive: true,
              isAdmin: false,
            )
            ..capabilities = ServerCapabilities(
              anchorFormat: 1,
              annotationSync: false,
              annotations: false,
              annotationTokens: false,
              voiceAnnotations: false,
              apiVersion: 'v1',
              serverVersion: '0.1.0',
            );
      final notes = PreviewNotes(service);
      addTearDown(service.client.close);
      addTearDown(notes.dispose);
      addTearDown(() => appTheme.value = ThemeMode.system);
      var taps = 0;
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(
            platform: TargetPlatform.iOS,
            brightness: brightness,
          ),
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          supportedLocales: const [Locale('zh', 'CN')],
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(320, 700),
              padding: EdgeInsets.only(bottom: 98),
              textScaler: TextScaler.linear(2),
            ),
            child: Profile(
              notes: notes,
              repo: LibraryRepository(service.api),
              logout: () async {},
              onNotes: () => taps++,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(IosProfile), findsOneWidget);
      expect(
        tester.widget<Text>(find.text(service.account.username)).maxLines,
        1,
      );
      await tester.tap(find.text('我的批注'));
      expect(taps, 1);
      expect(tester.takeException(), isNull);
      final theme = find.byKey(const Key('profile-theme'));
      await tester.scrollUntilVisible(
        theme,
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(theme);
      await tester.pumpAndSettle();
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(appTheme.value, ThemeMode.system);
      await tester.tap(theme);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('profile-theme-dark')));
      await tester.pumpAndSettle();
      expect(appTheme.value, ThemeMode.dark);
      final slider = find.byKey(const Key('profile-font-size'));
      await tester.ensureVisible(slider);
      await tester.pumpAndSettle();
      // Cupertino 只接受从滑块开始的拖动，16 在 14 至 24 区间的五分之一处。
      final bounds = tester.getRect(slider).deflate(22);
      await tester.dragFrom(
        bounds.centerLeft + Offset(bounds.width / 5, 0),
        const Offset(90, 0),
      );
      await tester.pumpAndSettle();
      expect(notes.font, greaterThan(16));
      expect(find.text('正文字号 · ${notes.font.round()}'), findsOneWidget);
      final logout = find.byKey(const Key('profile-logout'));
      await tester.ensureVisible(logout);
      await tester.pumpAndSettle();
      expect(tester.getBottomLeft(logout).dy, lessThanOrEqualTo(602));
      expect(tester.takeException(), isNull);
    });
  }
}
