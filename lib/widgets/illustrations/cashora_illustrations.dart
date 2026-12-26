import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

enum CashoraIllustrationType {
  shield,
  atm,
  fraud,
  checklist,
  quiz,
  rights,
  emergency,
}

class CashoraIllustration extends StatelessWidget {
  const CashoraIllustration({
    super.key,
    required this.type,
    this.size = 120,
  });

  final CashoraIllustrationType type;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _CashoraIllustrationPainter(type),
      ),
    );
  }
}

class _CashoraIllustrationPainter extends CustomPainter {
  _CashoraIllustrationPainter(this.type);

  final CashoraIllustrationType type;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.width;
    final double scale = s / 120;
    canvas.save();
    canvas.scale(scale, scale);

    switch (type) {
      case CashoraIllustrationType.shield:
        _drawShield(canvas);
      case CashoraIllustrationType.atm:
        _drawAtm(canvas);
      case CashoraIllustrationType.fraud:
        _drawFraud(canvas);
      case CashoraIllustrationType.checklist:
        _drawChecklist(canvas);
      case CashoraIllustrationType.quiz:
        _drawQuiz(canvas);
      case CashoraIllustrationType.rights:
        _drawRights(canvas);
      case CashoraIllustrationType.emergency:
        _drawEmergency(canvas);
    }
    canvas.restore();
  }

  void _drawShield(Canvas canvas) {
    final Paint halo = Paint()
      ..color = AppColors.lightBlue.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(const Offset(60, 60), 54, halo);
    canvas.drawCircle(
      const Offset(60, 60),
      44,
      Paint()
        ..color = AppColors.teal.withValues(alpha: 0.14)
        ..style = PaintingStyle.fill,
    );

    final Path shield = Path()
      ..moveTo(60, 14)
      ..lineTo(98, 28)
      ..lineTo(98, 60)
      ..cubicTo(98, 84, 82, 100, 60, 110)
      ..cubicTo(38, 100, 22, 84, 22, 60)
      ..lineTo(22, 28)
      ..close();

    canvas.drawShadow(shield, AppColors.navy.withValues(alpha: 0.25), 10, false);
    canvas.drawPath(
      shield,
      Paint()
        ..shader = const LinearGradient(
          colors: <Color>[AppColors.navySoft, AppColors.teal],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(const Rect.fromLTWH(20, 14, 80, 96)),
    );
    canvas.drawPath(
      shield,
      Paint()
        ..color = AppColors.white.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    final Path check = Path()
      ..moveTo(42, 61)
      ..lineTo(55, 74)
      ..lineTo(80, 46);
    canvas.drawPath(
      check,
      Paint()
        ..color = AppColors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    _sparkle(canvas, const Offset(18, 24), 5, AppColors.lightBlue);
    _sparkle(canvas, const Offset(104, 88), 4, AppColors.tealLight);
  }

  void _drawAtm(Canvas canvas) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(16, 12, 88, 98), const Radius.circular(14)),
      Paint()
        ..shader = const LinearGradient(
          colors: <Color>[AppColors.navy, AppColors.navySoft],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(const Rect.fromLTWH(16, 12, 88, 98)),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(26, 22, 68, 36), const Radius.circular(8)),
      Paint()..color = AppColors.lightBlue,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(31, 27, 58, 26), const Radius.circular(5)),
      Paint()..color = AppColors.white,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(36, 34, 30, 4), const Radius.circular(2)),
      Paint()..color = AppColors.teal,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(36, 42, 44, 3), const Radius.circular(2)),
      Paint()..color = AppColors.divider,
    );
    for (int row = 0; row < 2; row++) {
      for (int col = 0; col < 3; col++) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(31 + col * 13, 64 + row * 10, 9, 7),
            const Radius.circular(2),
          ),
          Paint()..color = AppColors.sky,
        );
      }
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(72, 66, 22, 6), const Radius.circular(3)),
      Paint()..color = AppColors.tealLight,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(30, 90, 60, 9), const Radius.circular(4)),
      Paint()..color = AppColors.navyDeep,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(38, 92, 44, 4), const Radius.circular(2)),
      Paint()..color = AppColors.teal,
    );
    _sparkle(canvas, const Offset(106, 26), 5, AppColors.teal);
  }

  void _drawFraud(Canvas canvas) {
    canvas.drawCircle(
      const Offset(60, 60),
      48,
      Paint()..color = AppColors.warning.withValues(alpha: 0.15),
    );
    final Path triangle = Path()
      ..moveTo(60, 16)
      ..lineTo(106, 96)
      ..lineTo(14, 96)
      ..close();
    canvas.drawPath(
      triangle,
      Paint()
        ..shader = const LinearGradient(
          colors: <Color>[Color(0xFFFBBF24), Color(0xFFF59E0B)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(const Rect.fromLTWH(14, 16, 92, 80)),
    );
    canvas.drawPath(
      triangle,
      Paint()
        ..color = AppColors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(56, 38, 8, 34), const Radius.circular(4)),
      Paint()..color = AppColors.navy,
    );
    canvas.drawCircle(const Offset(60, 84), 5, Paint()..color = AppColors.navy);
    canvas.drawCircle(
      const Offset(60, 84),
      2,
      Paint()..color = AppColors.warning,
    );
  }

  void _drawChecklist(Canvas canvas) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(22, 16, 76, 92), const Radius.circular(12)),
      Paint()
        ..shader = const LinearGradient(
          colors: <Color>[AppColors.lightBlue, AppColors.teal],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(const Rect.fromLTWH(22, 16, 76, 92)),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(28, 24, 64, 78), const Radius.circular(8)),
      Paint()..color = AppColors.white,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(45, 10, 30, 14), const Radius.circular(6)),
      Paint()..color = AppColors.navy,
    );
    for (int i = 0; i < 3; i++) {
      final double y = 38 + i * 19;
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(36, y, 12, 12), const Radius.circular(3)),
        Paint()..color = i == 2 ? AppColors.divider : AppColors.teal,
      );
      if (i != 2) {
        final Path tick = Path()
          ..moveTo(38.5, y + 6)
          ..lineTo(41, y + 8.5)
          ..lineTo(45.5, y + 3.5);
        canvas.drawPath(
          tick,
          Paint()
            ..color = AppColors.white
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round,
        );
      }
      canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromLTWH(54, y + 3, 30, 5), const Radius.circular(2.5)),
        Paint()..color = AppColors.sky,
      );
    }
  }

  void _drawQuiz(Canvas canvas) {
    canvas.drawCircle(
      const Offset(60, 60),
      48,
      Paint()..color = AppColors.teal.withValues(alpha: 0.13),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(24, 18, 72, 84), const Radius.circular(14)),
      Paint()
        ..shader = const LinearGradient(
          colors: <Color>[AppColors.navy, AppColors.navySoft],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(const Rect.fromLTWH(24, 18, 72, 84)),
    );
    canvas.drawCircle(const Offset(60, 50), 17, Paint()..color = AppColors.teal);
    canvas.drawCircle(const Offset(60, 50), 11, Paint()..color = AppColors.tealLight);
    final Path cup = Path()
      ..moveTo(52, 44)
      ..lineTo(68, 44)
      ..lineTo(65, 57)
      ..lineTo(55, 57)
      ..close();
    canvas.drawPath(cup, Paint()..color = AppColors.navy);
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(38, 76, 44, 6), const Radius.circular(3)),
      Paint()..color = AppColors.lightBlue,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(44, 87, 32, 5), const Radius.circular(2.5)),
      Paint()..color = AppColors.white.withValues(alpha: 0.55),
    );
    _sparkle(canvas, const Offset(100, 26), 5, AppColors.warning);
  }

  void _drawRights(Canvas canvas) {
    canvas.drawCircle(
      const Offset(60, 60),
      48,
      Paint()..color = AppColors.lightBlue.withValues(alpha: 0.18),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(30, 16, 60, 88), const Radius.circular(10)),
      Paint()..color = AppColors.white,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(30, 16, 60, 88), const Radius.circular(10)),
      Paint()
        ..color = AppColors.navy
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    canvas.drawCircle(const Offset(60, 48), 14, Paint()..color = AppColors.teal);
    canvas.drawCircle(const Offset(60, 48), 8, Paint()..color = AppColors.tealLight);
    final Path check = Path()
      ..moveTo(55, 48)
      ..lineTo(59, 52)
      ..lineTo(66, 44);
    canvas.drawPath(
      check,
      Paint()
        ..color = AppColors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    for (int i = 0; i < 3; i++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(40, 70 + i * 9, 40 - i * 6, 4),
          const Radius.circular(2),
        ),
        Paint()..color = AppColors.sky,
      );
    }
  }

  void _drawEmergency(Canvas canvas) {
    canvas.drawCircle(
      const Offset(60, 60),
      50,
      Paint()..color = AppColors.danger.withValues(alpha: 0.12),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(38, 14, 44, 92), const Radius.circular(12)),
      Paint()..color = AppColors.navy,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(43, 24, 34, 68), const Radius.circular(6)),
      Paint()..color = AppColors.white,
    );
    canvas.drawCircle(const Offset(60, 102), 3, Paint()..color = AppColors.lightBlue);
    canvas.drawCircle(const Offset(60, 56), 18, Paint()..color = AppColors.danger);
    canvas.drawRRect(
      RRect.fromRectAndRadius(const Rect.fromLTWH(57.5, 44, 5, 18), const Radius.circular(2.5)),
      Paint()..color = AppColors.white,
    );
    canvas.drawCircle(const Offset(60, 68), 3, Paint()..color = AppColors.white);
  }

  void _sparkle(Canvas canvas, Offset center, double radius, Color color) {
    final Path path = Path();
    for (int i = 0; i < 4; i++) {
      final double angle = i * math.pi / 2;
      final double outer = i.isEven ? radius : radius * 0.32;
      final Offset p = center + Offset(math.cos(angle) * outer, math.sin(angle) * outer);
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _CashoraIllustrationPainter oldDelegate) =>
      oldDelegate.type != type;
}
