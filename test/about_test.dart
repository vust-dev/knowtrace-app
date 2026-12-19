/// 离线场景不依赖测试实例、管理员权限或外部浏览器。
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:knowtrace_app/features/about/about.dart';
import 'package:knowtrace_app/features/about/catalog.dart';

/// 同名版本保留各自署名，另有相同的许可文本。
Catalog sample({bool dirty = true}) => Catalog.fromJson({
  'version': '1.2.3',
  'number': '42',
  'commit': '1234567890',
  'dirty': dirty,
  'texts': ['Author A', 'Author B', 'License body'],
  'items': [
    for (final version in [2, 1])
      {
        'name': 'example',
        'version': '1.$version',
        'group': 'Dart',
        'license': 'Apache-2.0',
        'url': 'https://example.org',
        'texts': [version - 1, 2],
      },
    {
      'name': 'androidx.example:long-component-name',
      'version': '3',
      'group': 'Android',
      'license': 'MIT OR BSD-3-Clause',
      'texts': [0],
    },
  ],
});

void main() {
  test('区分构建基准与源码链接，保留同名版本与独立署名', () {
    final data = sample();
    expect(data.source, projectUrl);
    expect(sample(dirty: false).source, '$projectUrl/tree/1234567890');
    expect(data.items.map((e) => e.version), ['3', '1.1', '1.2']);
    expect(data.items[1].texts, ['Author A', 'License body']);
    expect(data.items[2].texts, ['Author B', 'License body']);
    expect(data.items[1].matches('Apache License'), isTrue);
    expect(data.items.first.matches('bsd-3-clause'), isTrue);
  });
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform 窄屏大字号下核心项目保持单行，详情保留用途和版本', (tester) async {
      const item = Component(
        'flutter_secure_storage',
        '10.3.4',
        'Dart',
        'BSD-3-Clause',
        'https://example.org',
        ['License body'],
      );
      tester.view.physicalSize = const Size(320, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: platform),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2)),
            child: child!,
          ),
          home: const NoticesPage([item]),
        ),
      );
      final home = find.byKey(ValueKey('core-home-${item.name}'));
      final license = find.byKey(ValueKey('core-license-${item.name}'));
      await tester.scrollUntilVisible(
        license,
        240,
        scrollable: find
            .descendant(
              of: find.byKey(const PageStorageKey('thanks')),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.pumpAndSettle();
      expect(
        tester.getCenter(home).dy,
        closeTo(tester.getCenter(license).dy, 1),
      );
      expect(
        tester.getRect(home).right,
        lessThanOrEqualTo(tester.getRect(license).left),
      );
      expect(tester.widget<Text>(find.text(item.name)).maxLines, 1);
      expect(find.text(item.purpose!), findsNothing);
      expect(find.text(item.version), findsNothing);
      await tester.tap(license);
      await tester.pumpAndSettle();
      expect(find.text('${item.version} · ${item.license}'), findsOneWidget);
      expect(find.text(item.purpose!), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
  for (final width in [360.0, 1080.0]) {
    testWidgets('深色大字号离线搜索、许可详情与返回 $width', (tester) async {
      tester.view.physicalSize = Size(width, 840);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(1.45)),
            child: child!,
          ),
          home: NoticesPage(sample().items),
        ),
      );
      await tester.tap(find.text('全部组件'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dart'));
      await tester.pumpAndSettle();
      final input = find.byKey(const Key('notice-search'));
      await tester.enterText(input, 'apache-2.0');
      await tester.pumpAndSettle();
      expect(find.text('example'), findsNWidgets(2));
      await tester.tap(find.text('1.2 · Apache-2.0'));
      await tester.pumpAndSettle();
      expect(find.text('Author B'), findsOneWidget);
      expect(find.text('License body'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(input).controller!.text, 'apache-2.0');
      expect(
        tester
            .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Dart'))
            .selected,
        isTrue,
      );
      await tester.enterText(input, 'unmatched');
      await tester.pumpAndSettle();
      await tester.tap(find.text('没有匹配的组件，清空筛选'));
      await tester.pumpAndSettle();
      expect(find.text('共 3 个组件'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
