import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF121212); // Deep charcoal
  static const Color surface = Color(0xFF1E1E1E);
  static const Color primary = Color(0xFF00E5FF); // Neon blue
  static const Color secondary = Color(0xFFB388FF); // Purple
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFAAAAAA);
  static const Color inputFill = Color(0xFF2A2A2A);
  static const Color error = Color(0xFFFF5252);
}

class AppGradients {
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [AppColors.primary, AppColors.secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
