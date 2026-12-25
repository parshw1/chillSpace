import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';

/// Drawn in code, so no image assets are needed.
class PlanetLogo extends StatelessWidget {
  const PlanetLogo({super.key, this.size = 120});
  final double size;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _PlanetPainter());
}

class _PlanetPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final planet = Rect.fromCircle(center: Offset.zero, radius: s * .3);
    final ring = Rect.fromCenter(
        center: Offset.zero, width: s * .96, height: s * .3);
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * .055
      ..strokeCap = StrokeCap.round
      ..color = AppColors.primary;

    canvas.translate(s / 2, s / 2);
    canvas.rotate(-.35);
    canvas.drawArc(ring, pi, pi, false, ringPaint); // behind the planet
    canvas.drawCircle(
      Offset.zero,
      s * .3,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFC4B5FD), Color(0xFF6D28D9)],
        ).createShader(planet),
    );
    canvas.drawArc(ring, 0, pi, false, ringPaint); // in front
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
