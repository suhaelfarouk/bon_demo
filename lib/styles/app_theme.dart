import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../styles/color_styles.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.baseColorsPopBlack500,
      brightness: Brightness.light,
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.hankenGrotesk(
        fontSize: 32,
        fontWeight: FontWeight.w900,
        color: AppColors.baseColorsPopBlack500,
      ),
      displayMedium: GoogleFonts.hankenGrotesk(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: AppColors.baseColorsPopBlack500,
      ),
      displaySmall: GoogleFonts.hankenGrotesk(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.baseColorsPopBlack500,
      ),
      headlineLarge: GoogleFonts.hankenGrotesk(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.baseColorsPopBlack500,
      ),
      headlineMedium: GoogleFonts.hankenGrotesk(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: AppColors.baseColorsPopBlack500,
      ),
      bodyLarge: GoogleFonts.hankenGrotesk(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.baseColorsPopBlack500,
      ),
      bodyMedium: GoogleFonts.hankenGrotesk(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.baseColorsPopBlack500,
      ),
      labelLarge: GoogleFonts.hankenGrotesk(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.baseColorsPopWhite500,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.baseColorsPopBlack500,
        foregroundColor: AppColors.baseColorsPopWhite500,
        textStyle: GoogleFonts.hankenGrotesk(
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.baseColorsPopWhite500,
      titleTextStyle: GoogleFonts.hankenGrotesk(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.baseColorsPopBlack500,
      ),
      iconTheme: IconThemeData(color: AppColors.baseColorsPopBlack500),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.baseColorsPopBlack500,
      brightness: Brightness.dark,
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.hankenGrotesk(
        fontSize: 32,
        fontWeight: FontWeight.w900,
        color: AppColors.baseColorsPopWhite500,
      ),
      bodyLarge: GoogleFonts.hankenGrotesk(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.baseColorsPopWhite500,
      ),
    ),
  );
}
