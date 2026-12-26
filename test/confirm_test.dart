/// 分别检查常驻底色、按压区域与点击范围，防止按钮缩小后难以点按。
library;

import 'package:cupertino_ui/cupertino_ui.dart' as cu;
import 'package:flutter_test/flutter_test.dart';
import 'package:knowtrace_app/features/connection/confirm.dart';
import 'package:knowtrace_app/ui/android/android_theme.dart';
import 'package:material_ui/material_ui.dart';

/// 使用应用实际的 Android 主题，覆盖短标签、长标签与系统字体放大。
void main() {
  for (final (action, width, scale, stacked, brightness) in [
    ('提交修订', 412.0, 1.0, false, Brightness.light),
    ('提交修订', 412.0, 1.0, false, Brightness.dark),
    ('提交修订', 320.0, 1.0, false, Brightness.light),
    ('保留并返回', 412.0, 1.0, false, Brightness.light),
    ('确认并固定证书', 412.0, 1.0, false, Brightness.light),
    ('确认并固定证书', 320.0, 1.0, true, Brightness.light),
    ('提交修订', 320.0, 2.0, true, Brightness.light),
    ('确认并固定证书', 320.0, 2.0, true, Brightness.light),
  ]) {
    testWidgets('Android 取消与$action 常驻底色等大，宽 $width 字号 $scale $brightness', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 700);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: androidTheme(
            ThemeData(platform: TargetPlatform.android, brightness: brightness),
          ),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: const Scaffold(body: SizedBox()),
        ),
      );
      final result = confirm(
        tester.element(find.byType(Scaffold)),
        '确认操作',
        '请核对内容',
        action,
      );
      await tester.pumpAndSettle();
      final cancel = find.byKey(const Key('confirm-cancel'));
      final submit = find.byKey(const Key('confirm-accept'));
      final colors = Theme.of(tester.element(cancel)).colorScheme;
      final background = tester
          .widget<Material>(
            find.descendant(of: cancel, matching: find.byType(Material)),
          )
          .color;
      expect(background?.a, 1);
      expect(background, isNot(colors.surfaceContainerHigh));
      expect(background, isNot(colors.primary));
      expect(
        DefaultTextStyle.of(tester.element(find.text('取消'))).style.color,
        colors.onPrimaryContainer,
      );
      final cancelInk = find.descendant(
        of: cancel,
        matching: find.byType(InkWell),
      );
      final submitInk = find.descendant(
        of: submit,
        matching: find.byType(InkWell),
      );
      final left = tester.getRect(cancelInk);
      final right = tester.getRect(submitInk);
      expect(left.size, right.size);
      final hit = tester.getRect(cancel);
      expect(hit.size, tester.getSize(submit));
      expect(hit.height, greaterThanOrEqualTo(48));
      if (scale == 1) {
        expect(left.height, 40);
        expect(hit.height, 48);
        if (action == '提交修订') expect(left.width, closeTo(93, 1));
      }
      expect(
        DefaultTextStyle.of(tester.element(find.text('取消'))).style.fontSize,
        DefaultTextStyle.of(tester.element(find.text(action))).style.fontSize,
      );
      expect(
        tester.widget<InkWell>(cancelInk).customBorder,
        tester.widget<InkWell>(submitInk).customBorder,
      );
      if (stacked) {
        expect(left.bottom, lessThan(right.top));
        expect(left.left, right.left);
      } else {
        expect(left.right, lessThan(right.left));
        expect(left.top, right.top);
      }
      // 直接点击可见背景上方留出的触控区。
      await tester.tapAt(hit.topCenter + const Offset(0, 1));
      await tester.pumpAndSettle();
      expect(await result, isFalse);
      expect(tester.takeException(), isNull);
    });
  }

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('$platform 危险操作沿用警告色，取消后不执行', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: platform),
          home: const Scaffold(body: SizedBox()),
        ),
      );
      final context = tester.element(find.byType(Scaffold));
      final result = confirm(
        context,
        '放弃草稿？',
        '此操作无法恢复',
        '放弃',
        destructive: true,
      );
      await tester.pumpAndSettle();
      if (platform == TargetPlatform.iOS) {
        final choice = tester.widget<cu.CupertinoDialogAction>(
          find.widgetWithText(cu.CupertinoDialogAction, '放弃'),
        );
        expect(choice.isDestructiveAction, isTrue);
        expect(choice.isDefaultAction, isFalse);
      } else {
        expect(find.widgetWithText(TextButton, '放弃'), findsOneWidget);
        expect(
          DefaultTextStyle.of(tester.element(find.text('放弃'))).style.color,
          Theme.of(context).colorScheme.error,
        );
      }
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(await result, isFalse);
    });
  }

  testWidgets('iOS 普通确认框保留系统默认操作', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: TargetPlatform.iOS),
        home: const Scaffold(body: SizedBox()),
      ),
    );
    final result = confirm(
      tester.element(find.byType(Scaffold)),
      '保留本机输入？',
      '内容尚未同步',
      '保留并返回',
    );
    await tester.pumpAndSettle();
    final choice = find.widgetWithText(cu.CupertinoDialogAction, '保留并返回');
    expect(
      tester.widget<cu.CupertinoDialogAction>(choice).isDefaultAction,
      isTrue,
    );
    await tester.tap(choice);
    await tester.pumpAndSettle();
    expect(await result, isTrue);
  });
}
