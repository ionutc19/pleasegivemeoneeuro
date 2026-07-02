import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  static const Color primaryColor = Color(0xFFFF5C8A);
  static const Color secondaryColor = Color(0xFFFFC93C);
  static const Color accentColor = Color(0xFF6EC6FF);
  static const Color surfaceColor = Color(0xFFFFF7EE);
  static const Color successColor = Color(0xFF3ECF8E);
  static const Color errorColor = Color(0xFFE6435B);

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: Brightness.light,
        surface: surfaceColor,
        secondary: secondaryColor,
        error: errorColor,
      ),
      scaffoldBackgroundColor: surfaceColor,
    );

    final textTheme = GoogleFonts.baloo2TextTheme(base.textTheme).copyWith(
      bodyLarge: GoogleFonts.quicksand(textStyle: base.textTheme.bodyLarge),
      bodyMedium: GoogleFonts.quicksand(textStyle: base.textTheme.bodyMedium),
      bodySmall: GoogleFonts.quicksand(textStyle: base.textTheme.bodySmall),
    );

    return base.copyWith(
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: surfaceColor,
        foregroundColor: base.colorScheme.onSurface,
        titleTextStyle: GoogleFonts.baloo2(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: base.colorScheme.onSurface,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: primaryColor.withValues(alpha: 0.25)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          textStyle: GoogleFonts.baloo2(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          elevation: 3,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      ),
    );
  }
}
