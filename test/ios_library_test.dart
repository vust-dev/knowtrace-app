/// 使用与平台宿主相同的底部留白验证窄屏、滚动和输入。
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/ui/ios/ios_library.dart';
import 'package:knowtrace_app/core/server_link.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('iOS $brightness 长项目名、双倍字号、搜索和末行可达', (tester) async {
      tester.view.physicalSize = const Size(320, 700);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final link = ServerLink();
      addTearDown(link.dispose);
      var switches = 0;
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
            child: IosLibrary(
              searchAction: const Icon(Icons.search),
              link: link,
              workspace: '设计空间' * 8,
              project: '设计项目' * 8,
              switchProject: () => switches++,
              refresh: () async {},
              children: [
                for (var i = 0; i < 20; i++)
                  SizedBox(height: 60, child: Text('文章 $i')),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      // 展开和收起时都不允许品牌标记、文字和搜索图标分行。
      void checkHeader() {
        final title = tester.getCenter(find.text('知迹'));
        expect(tester.getCenter(find.byType(Image)).dy, closeTo(title.dy, 0.5));
        expect(
          tester.getCenter(find.byIcon(Icons.search)).dy,
          closeTo(title.dy, 0.5),
        );
      }

      checkHeader();
      final expanded = tester.getSize(find.byType(Image)).width;
      await tester.tap(find.byKey(const Key('project-switch')));
      expect(switches, 1);
      expect(find.byType(EditableText), findsNothing);
      await tester.scrollUntilVisible(
        find.text('文章 19'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(
        tester.getBottomLeft(find.text('文章 19')).dy,
        lessThanOrEqualTo(602),
      );
      checkHeader();
      expect(tester.getSize(find.byType(Image)).width, lessThan(expanded));
      expect(tester.takeException(), isNull);
    });
  }
}
