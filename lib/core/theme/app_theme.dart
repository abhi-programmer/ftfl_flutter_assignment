import 'package:flutter/material.dart';
import 'package:ftfl_practical_demo/core/constants/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';


class AppTheme {
  static ThemeData light = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorSchemeSeed: AppColors.primary,
    textTheme: GoogleFonts.poppinsTextTheme(),
  );
}