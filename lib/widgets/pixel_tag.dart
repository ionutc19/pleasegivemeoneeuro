import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/theme.dart';

/// A small square, hard-edged badge in a retro pixel-art style —
/// used sparingly as an accent against the rounded comic panels.
class PixelTag extends StatelessWidget {
  final String text;
  final Color color;

  const PixelTag({
    super.key,
    required this.text,
    this.color = AppTheme.comicYellow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: AppTheme.inkBlack, width: 2),
      ),
      child: Text(
        text,
        style: GoogleFonts.pressStart2p(
          fontSize: 10,
          color: AppTheme.inkBlack,
          height: 1,
        ),
      ),
    );
  }
}
