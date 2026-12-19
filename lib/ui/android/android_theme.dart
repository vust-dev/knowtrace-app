/// Android 使用分层表面与品牌色，正文沿用原有阅读配色。
library;

import 'package:material_ui/material_ui.dart';

/// 使用主题平台，保证组件测试和运行时走相同的分支。
bool usesAndroid(BuildContext context) =>
    Theme.of(context).platform == TargetPlatform.android;

/// 仅调整 Android 组件默认值，不覆盖编辑器和搜索框自定义边框。
ThemeData androidTheme(ThemeData base) {
  final dark = base.brightness == Brightness.dark;
  final colors = base.colorScheme.copyWith(
    surfaceContainerLowest: Color(dark ? 0xff1c2c29 : 0xffffffff),
    surfaceContainerLow: Color(dark ? 0xff0e1917 : 0xfff1f5f2),
    surfaceContainer: Color(dark ? 0xff213430 : 0xffe8f0eb),
    primaryContainer: Color(dark ? 0xff18483d : 0xffd5f2e6),
    onPrimaryContainer: Color(dark ? 0xffc2f5e4 : 0xff104c3c),
  );
  return base.copyWith(
    colorScheme: colors,
    appBarTheme: AppBarThemeData(
      backgroundColor: colors.surface,
      foregroundColor: colors.onSurface,
      elevation: 0,
      scrolledUnderElevation: 3,
      shadowColor: Colors.transparent,
      surfaceTintColor: colors.primary,
      titleTextStyle: base.textTheme.titleLarge?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: colors.onSurface,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(48, 50),
        textStyle: base.textTheme.titleSmall?.copyWith(
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
        shape: const StadiumBorder(),
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),
    expansionTileTheme: ExpansionTileThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      textColor: colors.primary,
      iconColor: colors.primary,
    ),
  );
}
