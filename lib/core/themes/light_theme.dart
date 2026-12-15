import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import 'package:mobile_app/core/constants/app_colors.dart';

class LightTheme {
  static ThemeData theme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBackground,

    colorScheme: ColorScheme.fromSeed(
      surfaceContainer: AppColors.surfaceContainerLight,
      outline: AppColors.outlineLight,

      onSurface: AppColors.inSurfaceLightText,

      surface: AppColors.darkSurface,

      primaryContainer: AppColors.primary,

      secondaryContainer: AppColors.primary,

      onPrimary: AppColors.primary,
      onPrimaryFixed: Color(0xffE1E0FF),

      tertiary: AppColors.primary,

      seedColor: AppColors.primary,
      brightness: Brightness.light,
    ),

    textTheme: TextTheme(
      displayLarge: GoogleFonts.afacadFlux(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 44 / 36,
        letterSpacing: -0.5,
        color: Colors.black,
      ),

      displayMedium: GoogleFonts.afacadFlux(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 30 / 24,
        letterSpacing: -0.2,
        color: Colors.black,
      ),

      headlineMedium: GoogleFonts.afacadFlux(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 26 / 20,
        letterSpacing: -0.1,
        color: Colors.black,
      ),

      titleLarge: GoogleFonts.instrumentSans(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 24 / 18,
        color: Colors.black,
      ),

      titleMedium: GoogleFonts.instrumentSans(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 22 / 16,
        color: Colors.black,
      ),

      titleSmall: GoogleFonts.instrumentSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 20 / 14,
        color: Colors.black,
      ),

      bodyLarge: GoogleFonts.instrumentSans(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24 / 16,
        color: Colors.black,
      ),

      bodyMedium: GoogleFonts.instrumentSans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 20 / 14,
        color: Colors.black,
      ),

      bodySmall: GoogleFonts.instrumentSans(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 16 / 12,
        letterSpacing: -0.1,
        color: Colors.black,
      ),

      labelLarge: GoogleFonts.instrumentSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 20 / 14,
        letterSpacing: -0.1,
        color: Colors.black,
      ),

      labelMedium: GoogleFonts.instrumentSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 16 / 12,
        letterSpacing: -0.2,
        color: Colors.black,
      ),

      labelSmall: GoogleFonts.instrumentSans(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        height: 14 / 11,
        letterSpacing: -0.2,
        color: Colors.black,
      ),
    ),
  );
}
