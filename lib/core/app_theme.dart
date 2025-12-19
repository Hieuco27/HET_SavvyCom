import 'package:flutter/material.dart';

/// Centralized color definitions for the app.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFF050509);
  static const Color backgroundAccent = Color(0xFF111118);
  static const Color overlayDark = Color(0xFF050509);

  static const Color border = Color(0xFF2A2A33);
  static const Color appleBorder = Color.fromARGB(255, 255, 255, 255);
  static const Color googleBorder = Color(0xFF444444);

  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFF9E9EA7);

  static const Color buttonText = Colors.white;

  static const Color gradientStart = Color(0xFFF5A623);
  static const Color gradientEnd = Color(0xFFF76B1C);
}

/// Reusable gradient definitions for buttons and other widgets.
class AppGradients {
  AppGradients._();

  /// Primary button gradient (orange to light orange)
  static const LinearGradient primaryButton = LinearGradient(
    colors: <Color>[
      AppColors.gradientStart,
      Color.from(alpha: 1, red: 0.941, green: 0.643, blue: 0.475),
    ],
  );

  /// Alternative gradient configurations can be added here
  /// Example:
  /// static const LinearGradient secondaryButton = LinearGradient(...);
}

/// Application themes.
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final ThemeData base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.gradientEnd,
      dividerColor: AppColors.border,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.gradientEnd,
        secondary: AppColors.gradientStart,
        background: AppColors.background,
        surface: AppColors.backgroundAccent,
        outline: AppColors.border,
      ),
      textTheme: base.textTheme.copyWith(
        headlineMedium: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 28,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
        titleLarge: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w500,
        ),
        bodyMedium: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
        ),
        labelLarge: const TextStyle(
          color: AppColors.buttonText,
          fontSize: 15,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.1,
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        showCheckmark: false,
      ),
    );
  }
}

