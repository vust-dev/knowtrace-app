import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/core/server_link.dart';
import 'package:knowtrace_app/features/library/library_page.dart';
import 'package:knowtrace_app/ui/connection_frame.dart';
import 'package:material_ui/material_ui.dart';

import 'ios_preview.dart';

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform 窄屏大字号下连接状态不挤占搜索，返回后恢复首页提示', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 740);
      addTearDown(tester.view.reset);
      final service = previewService();
      final notes = PreviewNotes(service);
      final link = service.client.link;
      var attached = false;
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: platform, brightness: Brightness.dark),
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          supportedLocales: const [Locale('zh', 'CN')],
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2)),
            child: ConnectionFrame(child: child!),
          ),
          home: Builder(
            builder: (context) {
              if (!attached) {
                attached = true;
                WidgetsBinding.instance.addPostFrameCallback(
                  (_) => ConnectionFrame.attach(context, link),
                );
              }
              return LibraryPage(
                service: service,
                storage: notes,
                onLogout: () async {},
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      final status = find.byKey(const Key('library-connection'));
      final banner = find.byKey(const Key('connection-banner'));
      final search = find.byKey(const Key('library-open-search'));
      final field = find.byKey(const Key('library-search'));
      expect(status, findsNothing);
      expect(field, findsNothing);
      final button = tester.getRect(search);
      for (final state in LinkState.values.where(
        (s) => !s.available || s == LinkState.restored,
      )) {
        link.value = state;
        await tester.pump();
        expect(tester.takeException(), isNull);
        expect(banner, findsNothing);
        expect(tester.getRect(search), button);
        expect(tester.getRect(status).right, lessThanOrEqualTo(button.left));
        expect(
          tester.getRect(status).left,
          greaterThanOrEqualTo(tester.getRect(find.text('知迹')).right),
        );
      }
      link.value = LinkState.offline;
      await tester.pumpAndSettle();
      final directory = find.byType(Scrollable).first;
      await tester.drag(directory, const Offset(0, -140));
      await tester.pumpAndSettle();
      final offset = tester.state<ScrollableState>(directory).position.pixels;
      expect(offset, greaterThan(0));
      await tester.tap(search);
      await tester.pumpAndSettle();
      expect(banner, findsOneWidget);
      expect(field, findsOneWidget);
      expect(tester.testTextInput.isVisible, isTrue);
      await tester.enterText(field, '知识');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(field, findsNothing);
      expect(status, findsOneWidget);
      expect(tester.state<ScrollableState>(directory).position.pixels, offset);
      expect(banner, findsNothing);
      await tester.tap(find.byKey(const Key('navigation-profile')));
      await tester.pumpAndSettle();
      expect(banner, findsOneWidget);
      await tester.tap(find.byKey(const Key('navigation-library')));
      await tester.pumpAndSettle();
      expect(banner, findsNothing);
      var retries = 0;
      link.start(
        network: const Stream.empty(),
        probe: (_) async {
          retries++;
        },
        retryAfter: () => null,
      );
      await tester.tap(status);
      await tester.pumpAndSettle();
      expect(retries, 1);
      await tester.pump(const Duration(seconds: 4));
      expect(status, findsNothing);
      link.stop();
    });
  }
}
