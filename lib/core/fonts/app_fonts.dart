import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

/// App Font Families - IBM Plex Sans Arabic
class AppFonts {
  AppFonts._();

  static const String bold = 'IBM-Bold';
  static const String semiBold = 'IBM-SemiBold';
  static const String medium = 'IBM-Medium';
  static const String regular = 'IBM-Regular';
  static const String light = 'IBM-Light';
  static const String extraLight = 'IBM-ExtraLight';
  static const String thin = 'IBM-Thin';
}

/// App Text Styles
class AppTextStyles {
  AppTextStyles._();

  // Headings
  static TextStyle heading1 = const TextStyle(
    fontFamily: AppFonts.bold,
    fontSize: 32,
    color: AppColors.white,
  );

  static TextStyle heading2 = const TextStyle(
    fontFamily: AppFonts.bold,
    fontSize: 24,
    color: AppColors.white,
  );

  static TextStyle heading3 = const TextStyle(
    fontFamily: AppFonts.semiBold,
    fontSize: 20,
    color: AppColors.white,
  );

  // Body Text
  static TextStyle bodyLarge = const TextStyle(
    fontFamily: AppFonts.regular,
    fontSize: 18,
    color: AppColors.white,
  );

  static TextStyle bodyMedium = const TextStyle(
    fontFamily: AppFonts.regular,
    fontSize: 16,
    color: AppColors.white,
  );

  static TextStyle bodySmall = const TextStyle(
    fontFamily: AppFonts.regular,
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  // Special Styles
  static TextStyle goldText = const TextStyle(
    fontFamily: AppFonts.bold,
    fontSize: 18,
    color: AppColors.gold,
  );

  static TextStyle buttonText = const TextStyle(
    fontFamily: AppFonts.semiBold,
    fontSize: 16,
    color: AppColors.white,
  );

  static TextStyle caption = const TextStyle(
    fontFamily: AppFonts.light,
    fontSize: 12,
    color: AppColors.textSecondary,
  );
}
