/// 只对内容与个人功能入口着色，操作按钮沿用主题图标。
library;

import 'package:material_ui/material_ui.dart';

/// 图形同时表达类型，颜色不是唯一辨识手段。
enum ContentKind {
  folder,
  openFolder,
  article,
  reading,
  notes,
  draft,
  history,
  sync,
  cleanup,
  theme,
}

/// 与标题共享语义，避免读屏对图标和标题重复播报。
class ContentIcon extends StatelessWidget {
  const ContentIcon(this.kind, {super.key});
  final ContentKind kind;
  @override
  Widget build(BuildContext context) => CustomPaint(
    size: const Size.square(30),
    painter: _PaperIcon(kind, Theme.of(context).brightness == Brightness.dark),
  );
}

/// 直接读取展开控制器，恢复目录位置时也能显示正确的文件夹形态。
class FolderIcon extends StatelessWidget {
  const FolderIcon({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = ExpansibleController.of(context);
    return ListenableBuilder(
      listenable: controller,
      builder: (_, _) => ContentIcon(
        controller.isExpanded ? ContentKind.openFolder : ContentKind.folder,
      ),
    );
  }
}

/// 以 32 个单位绘制纸张、折角、高光与阴影。
class _PaperIcon extends CustomPainter {
  const _PaperIcon(this.kind, this.dark);
  final ContentKind kind;
  final bool dark;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 32);
    final ink = Paint()..isAntiAlias = true;
    const white = Color(0xfffffefa);
    void fill(Path path, Color color, [Color? bottom]) {
      ink
        ..style = PaintingStyle.fill
        ..color = color
        ..shader = bottom == null
            ? null
            : LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [color, bottom],
              ).createShader(path.getBounds());
      canvas.drawPath(path, ink);
    }

    void line(Path path, Color color, [double weight = 1.8]) {
      ink
        ..shader = null
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = weight
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round;
      canvas.drawPath(path, ink);
    }

    Path box(double x, double y, double w, double h, double r) => Path()
      ..addRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), Radius.circular(r)),
      );
    void shadow(Path p) => canvas.drawShadow(
      p,
      dark ? Colors.black : const Color(0x5523433a),
      2,
      false,
    );
    switch (kind) {
      case ContentKind.folder:
      case ContentKind.openFolder:
        final open = kind == ContentKind.openFolder;
        final back = Path()
          ..moveTo(3, 24)
          ..lineTo(3, 8)
          ..quadraticBezierTo(3, 5, 6, 5)
          ..lineTo(12, 5)
          ..lineTo(15, 8)
          ..lineTo(26, 8)
          ..quadraticBezierTo(29, 8, 29, 11)
          ..lineTo(29, 24)
          ..quadraticBezierTo(29, 27, 26, 27)
          ..lineTo(6, 27)
          ..quadraticBezierTo(3, 27, 3, 24);
        shadow(back);
        fill(back, const Color(0xffefa135), const Color(0xffca631b));
        fill(box(5, open ? 8 : 10, 21, 14, 2), white);
        if (open) {
          line(
            Path()
              ..moveTo(8, 11)
              ..lineTo(19, 11),
            const Color(0xfff6c488),
            1,
          );
        }
        final front = Path()
          ..moveTo(3, 24)
          ..lineTo(open ? 1 : 2, open ? 16 : 14)
          ..quadraticBezierTo(1, open ? 13 : 11, 5, open ? 13 : 11)
          ..lineTo(28, open ? 13 : 11)
          ..quadraticBezierTo(31, open ? 13 : 11, 30, 16)
          ..lineTo(28, 25)
          ..quadraticBezierTo(27.5, 27, 25, 27)
          ..lineTo(6, 27)
          ..quadraticBezierTo(3, 27, 3, 24);
        fill(
          front,
          open ? const Color(0xffffc35b) : const Color(0xffffdf89),
          open ? const Color(0xfff28b32) : const Color(0xffeea833),
        );
        line(
          Path()
            ..moveTo(6, open ? 14 : 12)
            ..lineTo(26, open ? 14 : 12),
          const Color(0x77fffcec),
          1,
        );
      case ContentKind.article:
      case ContentKind.notes:
      case ContentKind.draft:
        final draft = kind == ContentKind.draft;
        final note = kind == ContentKind.notes;
        final tone = note
            ? const Color(0xff8663cf)
            : draft
            ? const Color(0xffe37b31)
            : const Color(0xff488ac6);
        final page = Path()
          ..moveTo(5, 6)
          ..quadraticBezierTo(5, 3, 8, 3)
          ..lineTo(20, 3)
          ..lineTo(26, 9)
          ..lineTo(26, 26)
          ..quadraticBezierTo(26, 29, 23, 29)
          ..lineTo(8, 29)
          ..quadraticBezierTo(5, 29, 5, 26)
          ..close();
        shadow(page);
        fill(page, Color.lerp(tone, white, .34)!, tone);
        fill(
          Path()
            ..moveTo(19, 3)
            ..lineTo(19, 8)
            ..quadraticBezierTo(19, 10, 21, 10)
            ..lineTo(26, 10)
            ..close(),
          Colors.white70,
        );
        line(
          Path()
            ..moveTo(10, 13)
            ..lineTo(20, 13)
            ..moveTo(10, 17)
            ..lineTo(18, 17)
            ..moveTo(10, 21)
            ..lineTo(15, 21),
          white,
          1.65,
        );
        if (note || draft) {
          canvas.save();
          canvas.translate(24, 21);
          canvas.rotate(.66);
          final pencil = box(-2.6, -9, 5.2, 15, 1.4);
          shadow(pencil);
          fill(pencil, const Color(0xffffd675), const Color(0xffffa436));
          fill(
            Path()
              ..moveTo(-2.5, 6)
              ..lineTo(2.5, 6)
              ..lineTo(0, 10)
              ..close(),
            const Color(0xff96633d),
          );
          fill(box(-2.6, -9, 5.2, 3.2, 1.2), white);
          canvas.restore();
        }
      case ContentKind.reading:
        final book = box(4, 3, 23, 26, 4);
        shadow(book);
        fill(book, const Color(0xff50c596), const Color(0xff087963));
        fill(box(7, 23, 20, 4, 2), white);
        line(
          Path()
            ..moveTo(9, 6)
            ..lineTo(9, 20),
          const Color(0x80e2fff0),
          1.2,
        );
        fill(
          Path()
            ..moveTo(16, 3)
            ..lineTo(22, 3)
            ..lineTo(22, 16)
            ..lineTo(19, 13)
            ..lineTo(16, 16)
            ..close(),
          const Color(0xffffd483),
        );
      case ContentKind.cleanup:
        canvas.save();
        canvas.translate(16, 16);
        canvas.rotate(.55);
        fill(
          box(-2, -15, 4, 15, 2),
          const Color(0xffffca77),
          const Color(0xffb76932),
        );
        final brush = Path()
          ..moveTo(-7, 0)
          ..lineTo(7, 0)
          ..quadraticBezierTo(7, 7, 10, 11)
          ..quadraticBezierTo(0, 15, -11, 11)
          ..quadraticBezierTo(-7, 6, -7, 0);
        shadow(brush);
        fill(brush, const Color(0xff77e4df), const Color(0xff1486aa));
        fill(
          box(-8, -2, 16, 5, 2),
          const Color(0xff469fbe),
          const Color(0xff175681),
        );
        line(
          Path()
            ..moveTo(-3, 7)
            ..lineTo(-4, 11)
            ..moveTo(2, 8)
            ..lineTo(2.5, 12),
          Colors.white70,
          1.4,
        );
        canvas.restore();
      case ContentKind.theme:
        final sky = box(3, 3, 26, 26, 13);
        shadow(sky);
        fill(sky, const Color(0xff9596f0), const Color(0xff444493));
        fill(
          box(5, 7, 14, 14, 7),
          const Color(0xffffef99),
          const Color(0xffffa62f),
        );
        final moon = Path()
          ..moveTo(20, 7)
          ..cubicTo(16, 14, 21, 19, 27, 18)
          ..cubicTo(25, 26, 14, 28, 11, 20)
          ..cubicTo(8, 13, 14, 7, 20, 7);
        fill(moon, white, const Color(0xffcddaff));
        line(
          Path()
            ..moveTo(23, 10)
            ..lineTo(23, 14)
            ..moveTo(21, 12)
            ..lineTo(25, 12),
          white,
          1.4,
        );
      case ContentKind.history:
      case ContentKind.sync:
        final sync = kind == ContentKind.sync;
        final disc = box(3, 3, 26, 26, 13);
        shadow(disc);
        fill(
          disc,
          sync ? const Color(0xff67d6b7) : const Color(0xff83ceef),
          sync ? const Color(0xff108674) : const Color(0xff3b83be),
        );
        if (sync) {
          for (var i = 0; i < 2; i++) {
            canvas.save();
            canvas.translate(16, 16);
            canvas.rotate(i * 3.14159265);
            line(
              Path()
                ..moveTo(-7, -1)
                ..cubicTo(-6, -8, 2, -10, 6, -4)
                ..moveTo(6, -8)
                ..lineTo(6, -4)
                ..lineTo(2, -4),
              white,
              2,
            );
            canvas.restore();
          }
        } else {
          line(
            Path()
              ..moveTo(16, 8)
              ..lineTo(16, 16)
              ..lineTo(21, 19),
            white,
            2.4,
          );
        }
    }
  }

  @override
  bool shouldRepaint(_PaperIcon old) => old.kind != kind || old.dark != dark;
}
