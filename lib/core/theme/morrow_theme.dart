import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class MorrowColors {
  static const canvas = Color(0xFFF7F5F0);
  static const surface = Color(0xFFFFFFFF);
  static const ink = Color(0xFF20211F);
  static const muted = Color(0xFF77756F);
  static const accent = Color(0xFF315EAB);
  static const accentWash = Color(0xFFEAF0FA);
  static const border = Color(0xFFE8E5DE);
  static const subtle = Color(0xFFA6A39B);
  static const danger = Color(0xFFA34E45);
}

abstract final class MorrowTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: MorrowColors.canvas,
      colorScheme: const ColorScheme.light(
        primary: MorrowColors.accent,
        onPrimary: MorrowColors.surface,
        secondary: MorrowColors.accent,
        onSecondary: MorrowColors.surface,
        surface: MorrowColors.surface,
        onSurface: MorrowColors.ink,
        error: MorrowColors.danger,
        onError: MorrowColors.surface,
        outline: MorrowColors.border,
      ),
    );

    final text = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      displayLarge: GoogleFonts.instrumentSerif(
        fontSize: 56,
        height: 0.99,
        letterSpacing: -0.8,
        color: MorrowColors.ink,
      ),
      displayMedium: GoogleFonts.instrumentSerif(
        fontSize: 47,
        height: 1.02,
        letterSpacing: -0.5,
        color: MorrowColors.ink,
      ),
      headlineMedium: GoogleFonts.instrumentSerif(
        fontSize: 34,
        height: 1.08,
        color: MorrowColors.ink,
      ),
      titleLarge: GoogleFonts.instrumentSerif(
        fontSize: 28,
        height: 1.1,
        color: MorrowColors.ink,
      ),
      bodyLarge: GoogleFonts.literata(
        fontSize: 17,
        height: 1.8,
        color: MorrowColors.ink,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        height: 1.65,
        color: MorrowColors.muted,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: MorrowColors.ink,
      ),
    );

    return base.copyWith(
      textTheme: text,
      dividerColor: MorrowColors.border,
      appBarTheme: const AppBarTheme(
        backgroundColor: MorrowColors.canvas,
        foregroundColor: MorrowColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: MorrowColors.surface,
        hintStyle: GoogleFonts.inter(color: MorrowColors.subtle, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: MorrowColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: MorrowColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: MorrowColors.accent, width: 1.3),
        ),
      ),
    );
  }
}
