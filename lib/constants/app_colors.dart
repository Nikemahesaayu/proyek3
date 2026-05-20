import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFC0182C);
  static const Color primaryDark = Color(0xFF4D0012);
  static const Color primaryLight = Color(0xFFCF4C4C);
  static const Color background = Color(0xFFF5F5F5);
  static const Color white = Colors.white;
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textHint = Color(0xFF9E9E9E);
  static const Color divider = Color(0xFFEEEEEE);

  // Gradient merah
  static const LinearGradient redGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF4D0012), Color(0xFFCF4C4C)],
  );

  static const LinearGradient redGradientLR = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4D0012), Color(0xFFCF4C4C)],
  );
}

class AppDimens {
  static const double paddingL = 16.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusFull = 100.0;
}