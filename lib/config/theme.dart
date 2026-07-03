import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  static const Color comicRed = Color(0xFFE4231C);
  static const Color comicYellow = Color(0xFFFFD400);
  static const Color comicBlue = Color(0xFF0072CE);
  static const Color inkBlack = Color(0xFF111111);
  static const Color paper = Color(0xFFFFF8E7);
  static const Color successColor = Color(0xFF1FA84C);
  static const Color alertOrange = Color(0xFFFF6B35);

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: comicRed,
        brightness: Brightness.light,
        surface: paper,
        secondary: comicYellow,
        error: alertOrange,
      ),
      scaffoldBackgroundColor: paper,
    );

    final textTheme = base.textTheme.copyWith(
      headlineLarge: GoogleFonts.bangers(
          fontSize: 40, color: inkBlack, letterSpacing: 1),
      headlineMedium: GoogleFonts.bangers(
          fontSize: 32, color: inkBlack, letterSpacing: 1),
      headlineSmall: GoogleFonts.bangers(
          fontSize: 26, color: inkBlack, letterSpacing: 0.5),
      titleLarge: GoogleFonts.bangers(
          fontSize: 22, color: inkBlack, letterSpacing: 0.5),
      titleMedium: GoogleFonts.bangers(fontSize: 18, color: inkBlack),
      titleSmall: GoogleFonts.comicNeue(
          fontSize: 16, fontWeight: FontWeight.w700, color: inkBlack),
      bodyLarge: GoogleFonts.comicNeue(
          fontSize: 18, fontWeight: FontWeight.w700, color: inkBlack),
      bodyMedium: GoogleFonts.comicNeue(
          fontSize: 16, fontWeight: FontWeight.w700, color: inkBlack),
      bodySmall: GoogleFonts.comicNeue(
          fontSize: 13, fontWeight: FontWeight.w600, color: inkBlack),
      labelLarge: GoogleFonts.pressStart2p(fontSize: 11, color: inkBlack),
    );

    return base.copyWith(
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: paper,
        foregroundColor: inkBlack,
        titleTextStyle: GoogleFonts.bangers(
          fontSize: 24,
          letterSpacing: 1,
          color: inkBlack,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: inkBlack, width: 3),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: inkBlack, width: 3),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: comicBlue, width: 3),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        hintStyle: GoogleFonts.comicNeue(
          fontWeight: FontWeight.w600,
          color: inkBlack.withValues(alpha: 0.4),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: comicRed,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(color: inkBlack, width: 3),
          ),
          textStyle: GoogleFonts.bangers(fontSize: 18, letterSpacing: 1),
          elevation: 0,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: inkBlack,
          textStyle: GoogleFonts.comicNeue(
            fontWeight: FontWeight.w800,
            fontSize: 15,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: inkBlack, width: 3),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      ),
    );
  }
}
