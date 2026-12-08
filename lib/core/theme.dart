import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Primary & Deep Teal
  static const Color primary = Color(0xFF0F7F69);
  static const Color brand = Color(0xFF2AB391);
  static const Color deepTeal = Color(0xFF0B3D34);

  // Brass / Gold Accents
  static const Color brass = Color(0xFFB07A22);
  static const Color softBrass = Color(0xFFF7ECD6);

  // Neutral Background & Surface
  static const Color background = Color(0xFFF1F5F3);
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFDCE5E1);
  static const Color softTeal = Color(0xFFE2F4EE);

  // Text colors
  static const Color textInk = Color(0xFF10231F);
  static const Color textBody = Color(0xFF3F504B);
  static const Color textMuted = Color(0xFF5F706B);

  // Status & Badges
  static const Color statusOk = Color(0xFF1E8A5B);
  static const Color statusOkSoft = Color(0xFFE0F3E9);
  static const Color statusInfo = Color(0xFF2B6AA3);
  static const Color statusInfoSoft = Color(0xFFE3EEF8);
  static const Color statusBad = Color(0xFFBF3B32);
  static const Color statusBadSoft = Color(0xFFFBE6E3);
  static const Color grey = Color(0xFFE9EEEC);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        secondary: deepTeal,
        surface: surface,
      ),
      scaffoldBackgroundColor: background,
      fontFamily: GoogleFonts.manrope().fontFamily,
      textTheme: TextTheme(
        displayLarge: GoogleFonts.manrope(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          color: textInk,
        ),
        displayMedium: GoogleFonts.manrope(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: textInk,
        ),
        displaySmall: GoogleFonts.manrope(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: textInk,
        ),
        headlineMedium: GoogleFonts.manrope(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: textInk,
        ),
        titleLarge: GoogleFonts.manrope(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: textInk,
        ),
        bodyLarge: GoogleFonts.manrope(
          fontSize: 15,
          fontWeight: FontWeight.normal,
          color: textBody,
        ),
        bodyMedium: GoogleFonts.manrope(
          fontSize: 13,
          fontWeight: FontWeight.normal,
          color: textMuted,
        ),
        labelLarge: GoogleFonts.manrope(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        foregroundColor: textInk,
        elevation: 0,
        centerTitle: false,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.manrope(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: textInk,
        ),
        iconTheme: const IconThemeData(color: textInk),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: border, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primary, width: 1.5),
        ),
        hintStyle: GoogleFonts.manrope(color: textMuted, fontSize: 14),
      ),
    );
  }
}
