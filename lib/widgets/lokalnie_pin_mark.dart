import 'package:flutter/material.dart';

import '../theme/widzew_colors.dart';

/// Resolution-independent white map pin with a house cut-out.
/// Matches the Android VectorDrawable `splash_pin`.
class LokalniePinMark extends StatelessWidget {
  final double size;

  const LokalniePinMark({super.key, this.size = 144});

  @override
  Widget build(BuildContext context) {
    final houseColor = Theme.of(context).colorScheme.primary;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: LokalniePinPainter(houseColor: houseColor),
        isComplex: true,
        willChange: false,
      ),
    );
  }
}

class LokalniePinPainter extends CustomPainter {
  final Color houseColor;

  const LokalniePinPainter({this.houseColor = WidzewColors.red});

  @override
  void paint(Canvas canvas, Size size) {
    final pin = Paint()
      ..color = WidzewColors.white
      ..style = PaintingStyle.fill
      ..isAntiAlias = true
      ..filterQuality = FilterQuality.high;
    final house = Paint()
      ..color = houseColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true
      ..filterQuality = FilterQuality.high;

    canvas.drawPath(LokalniePinGeometry.pinPath(size), pin);
    canvas.drawPath(LokalniePinGeometry.housePath(size), house);
    canvas.drawPath(LokalniePinGeometry.doorPath(size), pin);
  }

  @override
  bool shouldRepaint(covariant LokalniePinPainter oldDelegate) =>
      oldDelegate.houseColor != houseColor;
}

class LokalniePinGeometry {
  static const cx = 0.50;
  static const cy = 0.40;
  static const radius = 0.22;

  static Path pinPath(Size size) {
    final center = Offset(size.width * cx, size.height * cy);
    final r = size.shortestSide * radius;
    final spread = r * 0.82;
    final tip = Offset(center.dx, center.dy + r * 2.10);
    return Path()
      ..addOval(Rect.fromCircle(center: center, radius: r))
      ..addOval(
        Rect.fromCircle(
          center: Offset(center.dx, center.dy + r * 0.22),
          radius: r * 0.72,
        ),
      )
      ..moveTo(center.dx - spread, center.dy + r * 0.28)
      ..lineTo(center.dx + spread, center.dy + r * 0.28)
      ..lineTo(tip.dx, tip.dy)
      ..close();
  }

  static Path housePath(Size size) {
    final center = Offset(size.width * cx, size.height * cy);
    final r = size.shortestSide * radius;
    final half = r * 0.38;
    final bodyTop = center.dy - r * 0.04;
    final bodyBottom = center.dy + r * 0.40;
    final body = RRect.fromLTRBR(
      center.dx - half,
      bodyTop,
      center.dx + half,
      bodyBottom,
      Radius.circular(r * 0.04),
    );
    return Path()
      ..moveTo(center.dx, center.dy - r * 0.50)
      ..lineTo(center.dx - half - r * 0.10, bodyTop + r * 0.10)
      ..lineTo(center.dx + half + r * 0.10, bodyTop + r * 0.10)
      ..close()
      ..addRRect(body);
  }

  static Path doorPath(Size size) {
    final center = Offset(size.width * cx, size.height * cy);
    final r = size.shortestSide * radius;
    final bodyBottom = center.dy + r * 0.40;
    final doorHalf = r * 0.09;
    return Path()
      ..addRRect(
        RRect.fromLTRBR(
          center.dx - doorHalf,
          bodyBottom - r * 0.22,
          center.dx + doorHalf,
          bodyBottom,
          Radius.circular(r * 0.02),
        ),
      );
  }
}
