import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const bgDark = Color(0xFF0A0A0A);
  static const cardDark = Color(0xFF141414);
  static const elevated = Color(0xFF1A1A1A);
  static const bgLight = Color(0xFFFFFFFF);
  static const bgMuted = Color(0xFFF5F5F5);
  static const accent = Color(0xFFC5FF3A);
  static const accentHover = Color(0xFFD4FF66);
  static const textWhite = Color(0xFFFFFFFF);
  static const textGray = Color(0xFFA0A0A0);
  static const textDark = Color(0xFF1A1A1A);
  static const textDarkSec = Color(0xFF666666);
  static const borderSubtle = Color(0x14FFFFFF);
}

class AppBreakpoints {
  static const double mobile = 768;
  static const double tablet = 1024;
  static const double maxContent = 1200;
}

class AppTheme {
  static TextStyle h1(Color color) => GoogleFonts.plusJakartaSans(
        fontSize: 48,
        fontWeight: FontWeight.w800,
        color: color,
        height: 1.15,
      );

  static TextStyle h2(Color color) => GoogleFonts.plusJakartaSans(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        color: color,
        height: 1.2,
      );

  static TextStyle h3(Color color) => GoogleFonts.plusJakartaSans(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: color,
        height: 1.3,
      );

  static TextStyle body(Color color) => GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: color,
        height: 1.6,
      );

  static TextStyle bodySmall(Color color) => GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: color,
        height: 1.5,
      );

  static TextStyle label(Color color) => GoogleFonts.plusJakartaSans(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: color,
        letterSpacing: 0.5,
      );

  static TextStyle stat(Color color) => GoogleFonts.plusJakartaSans(
        fontSize: 40,
        fontWeight: FontWeight.w800,
        color: color,
      );

  static ThemeData get theme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.bgDark,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          surface: AppColors.bgDark,
        ),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      );
}
