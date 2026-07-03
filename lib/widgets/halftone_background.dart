import 'package:flutter/material.dart';
import '../config/theme.dart';

/// Wraps [child] with a subtle halftone dot-grid texture, a classic
/// comic-print background device.
class HalftoneBackground extends StatelessWidget {
  final Widget child;

  const HalftoneBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _HalftonePainter(),
      child: child,
    );
  }
}

class _HalftonePainter extends CustomPainter {
  static final Paint _dotPaint = Paint()
    ..color = AppTheme.inkBlack.withValues(alpha: 0.06);

  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 18.0;
    const radius = 3.0;
    for (double y = 0; y < size.height; y += spacing) {
      for (double x = 0; x < size.width; x += spacing) {
        canvas.drawCircle(Offset(x, y), radius, _dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _HalftonePainter oldDelegate) => false;
}
