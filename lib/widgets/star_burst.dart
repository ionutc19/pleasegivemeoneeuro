import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../config/theme.dart';

/// A spiky sunburst shape, the classic comic "BOOM!" callout device —
/// meant to sit behind a CTA button.
class StarBurst extends StatelessWidget {
  final double size;
  final Color color;

  const StarBurst({
    super.key,
    this.size = 160,
    this.color = AppTheme.comicYellow,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _StarBurstPainter(color: color),
    );
  }
}

class _StarBurstPainter extends CustomPainter {
  final Color color;

  _StarBurstPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = size.width / 2;
    final innerRadius = outerRadius * 0.72;
    const points = 12;
    final path = Path();
    for (var i = 0; i < points * 2; i++) {
      final radius = i.isEven ? outerRadius : innerRadius;
      final angle = (math.pi / points) * i - math.pi / 2;
      final offset = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      if (i == 0) {
        path.moveTo(offset.dx, offset.dy);
      } else {
        path.lineTo(offset.dx, offset.dy);
      }
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _StarBurstPainter oldDelegate) =>
      oldDelegate.color != color;
}
