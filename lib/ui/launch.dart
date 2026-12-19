/// 让系统启动画面自然过渡到会话恢复，动画不阻塞路由。
library;

import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart' as cu;
import 'package:material_ui/material_ui.dart';

import 'ios/ios_actions.dart';

import '../features/about/about.dart';

/// 首次恢复期间仅构建品牌画面，结束后直接切换到最终页面。
class LaunchFrame extends StatelessWidget {
  const LaunchFrame({
    super.key,
    required this.restoring,
    required this.child,
    this.error,
    this.retry,
    this.changeServer,
  });
  final bool restoring;
  final Widget child;
  final String? error;
  final VoidCallback? retry, changeServer;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final reduce = MediaQuery.disableAnimationsOf(context);
    final ink = Color(dark ? 0xffcce9d9 : 0xff164b3d);
    const serif = TextStyle(
      fontFamily: 'LaunchSerif',
      fontWeight: FontWeight.w600,
    );
    return AnimatedSwitcher(
      duration: Duration(milliseconds: reduce ? 0 : 320),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      child: !restoring && error == null
          ? KeyedSubtree(key: const Key('session-ready'), child: child)
          : Scaffold(
              key: const Key('launch'),
              backgroundColor: Color(dark ? 0xff112923 : 0xfffcfaf2),
              body: TweenAnimationBuilder<double>(
                tween: Tween(begin: reduce ? 1 : 0, end: 1),
                duration: Duration(milliseconds: reduce ? 0 : 920),
                curve: Curves.easeOutCubic,
                builder: (context, t, _) => CustomPaint(
                  painter: LaunchLandscape(dark, t),
                  child: SafeArea(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Transform.translate(
                              offset: Offset(0, 76 * (1 - t)),
                              child: Image.asset(
                                'assets/launch/fold.png',
                                height: 168,
                                width: 168,
                                excludeFromSemantics: true,
                              ),
                            ),
                            Opacity(
                              opacity: .25 + .75 * t,
                              child: Text(
                                '知迹',
                                style: serif.copyWith(
                                  fontSize: 38,
                                  letterSpacing: 6,
                                  color: ink,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'KNOWTRACE',
                              style: TextStyle(
                                fontSize: 12,
                                letterSpacing: 4,
                                color: ink.withValues(alpha: .78),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 36),
                            if (error == null) ...[
                              Text(
                                '知识，正在徐徐展开',
                                style: serif.copyWith(
                                  fontSize: 15,
                                  letterSpacing: 2,
                                  color: ink.withValues(alpha: .86),
                                ),
                              ),
                              const SizedBox(height: 24),
                              Semantics(
                                label: '正在检查连接与登录状态',
                                liveRegion: true,
                                child:
                                    Theme.of(context).platform ==
                                        TargetPlatform.iOS
                                    ? cu.CupertinoActivityIndicator(
                                        color: ink,
                                        animating: !reduce,
                                      )
                                    : SizedBox(
                                        width: 96,
                                        height: 2,
                                        child: LinearProgressIndicator(
                                          value: reduce ? 1 : null,
                                          color: ink.withValues(alpha: .65),
                                          backgroundColor: ink.withValues(
                                            alpha: .1,
                                          ),
                                        ),
                                      ),
                              ),
                            ] else ...[
                              Text(
                                error!,
                                textAlign: TextAlign.center,
                                style: TextStyle(color: ink),
                              ),
                              const SizedBox(height: 16),
                              Wrap(
                                spacing: 16,
                                alignment: WrapAlignment.center,
                                children: [
                                  platformText(
                                    context,
                                    TextButton(
                                      onPressed: changeServer,
                                      child: const Text('更换服务器'),
                                    ),
                                  ),
                                  platformText(
                                    context,
                                    FilledButton(
                                      onPressed: retry,
                                      child: const Text('重新连接'),
                                    ),
                                  ),
                                ],
                              ),
                              platformText(
                                context,
                                TextButton(
                                  key: const Key('restore-about'),
                                  onPressed: () => openAbout(context),
                                  child: const Text('关于知迹'),
                                ),
                              ),
                            ],
                            const SizedBox(height: 42),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

/// 远山、雾气与书页共用一个中缝，展开时只改变书页的弧度。
class LaunchLandscape extends CustomPainter {
  const LaunchLandscape(this.dark, this.unfold);
  final bool dark;
  final double unfold;
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final random = math.Random(37);
    final jade = Color(dark ? 0xff81cfad : 0xff237c63);
    final gold = Color(dark ? 0xffffd38b : 0xffbf893f);
    final brush = Paint();
    final area = Offset.zero & size;
    brush.shader =
        RadialGradient(
          colors: [gold.withValues(alpha: .13), gold.withValues(alpha: 0)],
        ).createShader(
          Rect.fromCircle(center: Offset(.77 * w, .19 * h), radius: .44 * w),
        );
    canvas.drawRect(area, brush);
    brush.shader = null;
    for (var i = 0; i < 1800; i++) {
      brush.color = jade.withValues(alpha: random.nextDouble() * .055);
      canvas.drawCircle(
        Offset(random.nextDouble() * w, random.nextDouble() * h),
        .5,
        brush,
      );
    }
    final depth = math.min(260.0, h * .29);
    // 山脊和纸张纹理使用不同的不透明度，避免渐变被噪点的透明度再次衰减。
    canvas.drawCircle(
      Offset(.79 * w, h - depth * .965),
      depth * .092,
      Paint()..color = gold.withValues(alpha: .38),
    );
    brush.color = Colors.white;
    for (var k = 0; k < 4; k++) {
      final ridge = Path()..moveTo(0, h);
      for (double x = 0; x <= w + 3; x += 3) {
        final u = x / w;
        final y =
            h -
            depth *
                (.73 -
                    .155 * k +
                    .16 * math.cos(u * 6.28 + k * .65) +
                    .089 * math.sin(u * 15 + 1.2 * k) +
                    .021 * math.sin(45 * u + k) +
                    .012 * random.nextDouble());
        ridge.lineTo(x, y);
      }
      ridge.lineTo(w, h);
      ridge.close();
      brush.shader =
          LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              jade.withValues(alpha: .18 + k * .053),
              jade.withValues(alpha: .01),
            ],
          ).createShader(
            Rect.fromLTWH(
              0,
              h - depth * (1 - .15 * k),
              w,
              depth * (.9 - .15 * k),
            ),
          );
      canvas.drawPath(ridge, brush);
    }
    brush.shader = null;
    for (final bird in [
      (0.185, 1.022, 6.0),
      (0.24, 1.085, 4.1),
      (0.29, 1.044, 3.2),
    ]) {
      final x = w * bird.$1, y = h - depth * bird.$2, r = bird.$3;
      canvas.drawPath(
        Path()
          ..moveTo(x - r, y - r * .4)
          ..quadraticBezierTo(x - r * .3, y - r * .35, x, y)
          ..quadraticBezierTo(x + r * .24, y - r * .57, x + r, y - r * .73),
        Paint()
          ..color = jade.withValues(alpha: .64)
          ..strokeWidth = 1
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round,
      );
    }
    for (var i = 0; i < 22; i++) {
      brush.color = gold.withValues(alpha: .23 + random.nextDouble() * .38);
      canvas.drawCircle(
        Offset(
          random.nextDouble() * w,
          h - depth * (.2 + random.nextDouble() * .72),
        ),
        .5 + random.nextDouble() * 1.6,
        brush,
      );
    }
    for (final side in [-1, 1]) {
      canvas.save();
      canvas.translate(w / 2, h - depth * .065);
      canvas.scale(side * w / 2, depth);
      for (var i = 0; i < 6; i++) {
        final rise = (.21 + .29 * unfold) * (1 - i * .14);
        final page = Path()
          ..moveTo(0, 0)
          ..cubicTo(.23, -rise, .64, -rise * .55, 1.08, -rise * 1.16)
          ..lineTo(1.08, .1)
          ..lineTo(0, .1)
          ..close();
        canvas.drawPath(
          page,
          Paint()..color = Color(dark ? 0x28142c25 : 0x44fffbee),
        );
        canvas.drawPath(
          page,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = .003
            ..color = (i == 0 ? gold : jade).withValues(
              alpha: i == 0 ? .61 : .34,
            ),
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(LaunchLandscape old) =>
      old.dark != dark || old.unfold != unfold;
}
