import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:mobile_app/core/constants/app_colors.dart';

class DarkTheme {
  static ThemeData theme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,

    colorScheme: ColorScheme.fromSeed(
      surfaceContainer: AppColors.surfaceContainerDark,
      outline: AppColors.outlineDark,

      onSurface: AppColors.inSurfaceDarkText,

      surface: AppColors.surface,

      primaryContainer: AppColors.primaryContainer,

      secondaryContainer: AppColors.darkBackground,

      onPrimary: AppColors.surface,
      onPrimaryFixed: AppColors.primary,

      tertiary: AppColors.success,

      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    ),

    textTheme: TextTheme(
      displayLarge: GoogleFonts.afacadFlux(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 44 / 36,
        letterSpacing: -0.5,
        color: Colors.white,
      ),

      displayMedium: GoogleFonts.afacadFlux(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 30 / 24,
        letterSpacing: -0.2,
        color: Colors.white,
      ),

      headlineMedium: GoogleFonts.afacadFlux(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 26 / 20,
        letterSpacing: -0.1,
        color: Colors.white,
      ),

      titleLarge: GoogleFonts.instrumentSans(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 24 / 18,
        color: Colors.white,
      ),

      titleMedium: GoogleFonts.instrumentSans(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 22 / 16,
        color: Colors.white,
      ),

      titleSmall: GoogleFonts.instrumentSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 20 / 14,
        color: Colors.white,
      ),

      bodyLarge: GoogleFonts.instrumentSans(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24 / 16,
        color: Colors.white,
      ),

      bodyMedium: GoogleFonts.instrumentSans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 20 / 14,
        color: Colors.white,
      ),

      bodySmall: GoogleFonts.instrumentSans(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 16 / 12,
        color: Colors.white,
      ),

      labelLarge: GoogleFonts.instrumentSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 20 / 14,
        color: Colors.white,
      ),

      labelMedium: GoogleFonts.instrumentSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 16 / 12,
        color: Colors.white,
      ),

      labelSmall: GoogleFonts.instrumentSans(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        height: 14 / 11,
        color: Colors.white,
      ),
    ),
  );
}
