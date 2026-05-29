import 'package:flutter/material.dart';

/// A Bank (abank.kg) brand palette.
abstract final class AppColors {
  static const Color primaryGreen = Color(0xFF007A3D);
  static const Color primaryGreenDark = Color(0xFF005C2E);
  static const Color accentGreen = Color(0xFF8DC63F);
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF666666);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF5F7F5);
  static const Color borderLight = Color(0xFFE5E8E5);
  static const Color errorRed = Color(0xFFD32F2F);

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryGreenDark, primaryGreen, accentGreen],
  );
}
