import 'package:flutter/material.dart';
import '../config/theme.dart';

/// A card with a thick ink border and a hard (non-blurred) offset shadow,
/// giving the classic comic-panel / pop-art "pop" look.
class ComicPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color backgroundColor;
  final Color shadowColor;
  final double borderRadius;

  const ComicPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.backgroundColor = Colors.white,
    this.shadowColor = AppTheme.inkBlack,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 6, bottom: 6),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: AppTheme.inkBlack, width: 3),
          boxShadow: [
            BoxShadow(color: shadowColor, offset: const Offset(6, 6)),
          ],
        ),
        child: child,
      ),
    );
  }
}
