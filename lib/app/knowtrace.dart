/// 全应用共用的明暗主题和本地化。
library;

import 'package:material_ui/material_ui.dart';

import '../features/auth/auth_gate.dart';
import '../ui/android/android_theme.dart';
import '../ui/connection_frame.dart';

/// 跟随当前账号偏好。
final appTheme = ValueNotifier(ThemeMode.system);

/// 主题切换保留当前路由和输入状态。
class KnowTrace extends StatelessWidget {
  const KnowTrace({super.key});

  /// 保持正文色和阅读面之间的对比度。
  ThemeData theme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final colors =
        ColorScheme.fromSeed(
          seedColor: const Color(0xff087963),
          brightness: brightness,
        ).copyWith(
          primary: Color(dark ? 0xff75d6ba : 0xff087963),
          onPrimary: Color(dark ? 0xff00382e : 0xffffffff),
          surface: Color(dark ? 0xff13211f : 0xfffcfefc),
          onSurface: Color(dark ? 0xffe2eee9 : 0xff213632),
        );
    final border = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    );
    final base = ThemeData(
      colorScheme: colors,
      scaffoldBackgroundColor: colors.surface,
      inputDecorationTheme: const InputDecorationThemeData(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: border,
        ),
      ),
    );
    return base.platform == TargetPlatform.android ? androidTheme(base) : base;
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: appTheme,
    builder: (context, mode, _) => MaterialApp(
      themeMode: mode,
      title: 'KnowTrace',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('zh', 'CN')],
      theme: theme(Brightness.light),
      darkTheme: theme(Brightness.dark),
      builder: (_, child) => ConnectionFrame(child: child!),
      home: const AuthGate(),
    ),
  );
}
