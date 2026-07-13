import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Ganti dengan font Anda di pubspec.yaml jika ada, misal: 'PlusJakartaSans'
  static const String fontFamily = 'Sans'; 

  static const TextStyle headline1 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28, // Dioptimalkan agar tidak terlalu masif di layar mobile
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
  );

  static const TextStyle headline2 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.2,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    color: AppColors.textSecondary,
  );
}