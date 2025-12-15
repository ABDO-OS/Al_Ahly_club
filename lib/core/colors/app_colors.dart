import 'package:flutter/material.dart';

/// Al Ahly Club Official Colors
/// Only these colors should be used throughout the app
class AppColors {
  AppColors._();

  // Primary Colors
  static const Color black = Color(0xFF000000);
  static const Color darkRed = Color(0xFF8B0000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color gold = Color(0xFFD4AF37);

  // Gradient Colors
  static const Color darkRedLight = Color(0xFFB22222);
  static const Color goldLight = Color(0xFFFFD700);

  // Background Colors
  static const Color backgroundDark = Color(0xFF0A0A0A);
  static const Color backgroundLight = Color(0xFF1A1A1A);

  // Text Colors
  static const Color textPrimary = white;
  static const Color textSecondary = Color(0xFFB0B0B0);

  // Glow Colors
  static const Color whiteGlow = Color(0x40FFFFFF);
  static const Color redGlow = Color(0x408B0000);
  static const Color goldGlow = Color(0x40D4AF37);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [darkRed, black],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [gold, goldLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const RadialGradient whiteGlowGradient = RadialGradient(
    colors: [whiteGlow, Colors.transparent],
    radius: 0.8,
  );
}

