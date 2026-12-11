import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFFDC2A3C); // PetPal red
  static const maroon = Color(0xFF9E434E); // app bars
  static const grey = Color(0xFF9E9E9E);
  static const text = Color(0xFF1A1A1A);
}

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary)
        .copyWith(primary: AppColors.primary),
    scaffoldBackgroundColor: Colors.white,
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}
