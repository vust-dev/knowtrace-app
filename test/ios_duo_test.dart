/// 模拟系统栏方向变化，确认折叠只改变布局，不销毁阅读器和输入。
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/features/library/library_page.dart';
import 'package:knowtrace_app/features/reader/reader.dart';
import 'package:knowtrace_app/ui/ios/ios_library.dart';
import 'package:knowtrace_app/ui/adaptive/adaptive_navigation_bar.dart';

import 'ios_preview.dart';

void main() {
  testWidgets('内外屏往返、半折叠和竖屏切换保留正文及未提交批注', (tester) async {
    const channel = MethodChannel('knowtrace/duo');
    final messenger = tester.binding.defaultBinaryMessenger;
    final service = previewService();
    addTearDown(service.client.close);
    final sync = <Map>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'attach') {
        return {'edge': 'trailing', 'partial': false};
      }
      if (call.method == 'sync') sync.add(call.arguments as Map);
      return null;
    });
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(951, 669);
    addTearDown(tester.view.reset);

    /// 注入 UIKit 回传的姿态和系统栏方向。
    Future<void> emit(String method, Object value) async {
      await messenger.handlePlatformMessage(
        channel.name,
        const StandardMethodCodec().encodeMethodCall(MethodCall(method, value)),
        (_) {},
      );
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.iOS),
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: LibraryPage(
          service: service,
          storage: PreviewNotes(service),
          onLogout: () async {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(AdaptiveNavigationBar), findsNothing);
    final article = find.text('移动端阅读体验设计指南').first;
    await tester.ensureVisible(article);
    await tester.tap(article);
    await tester.pumpAndSettle();
    final reader = tester.state(find.byType(Reader));
    expect(sync.last['tools'], contains('全文想法'));
    final scroll = tester
        .widget<SingleChildScrollView>(find.byKey(const ValueKey('r')))
        .controller!;
    scroll.jumpTo(60);
    await tester.pumpAndSettle();
    tester.view.physicalSize = const Size(466, 678);
    await tester.pumpAndSettle();
    expect(find.byType(IosLibrary), findsNothing);
    expect(tester.state(find.byType(Reader)), same(reader));
    expect(scroll.offset, 60);
    await emit('action', '全文想法');
    expect(sync.last['visible'], false);
    await tester.enterText(find.byKey(const Key('note-input')), '未提交想法');
    tester.view.physicalSize = const Size(951, 669);
    tester.view.padding = const FakeViewPadding(right: 84);
    await emit('layout', {
      'edge': 'trailing',
      'partial': true,
      'division': 475.5,
    });
    expect(find.text('未提交想法'), findsOneWidget);
    await tester.tap(find.text('取消'));
    await tester.pumpAndSettle();
    expect(find.byType(IosLibrary), findsOneWidget);
    expect(tester.state(find.byType(Reader)), same(reader));
    expect(tester.getTopLeft(find.byType(Reader)).dx, 475.5);
    tester.view.resetPadding();
    tester.view.physicalSize = const Size(669, 951);
    await emit('layout', {'edge': 'horizontal', 'partial': false});
    expect(find.byType(AdaptiveNavigationBar), findsOneWidget);
    expect(tester.state(find.byType(Reader)), same(reader));
    await tester.tap(find.byTooltip('返回'));
    await tester.pumpAndSettle();
    expect(find.byType(Reader), findsNothing);
    expect(find.byType(IosLibrary), findsOneWidget);
  });
}
