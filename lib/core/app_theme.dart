import 'package:flutter/material.dart';
import 'package:het_app/core/app_colors.dart';

/// Centralized color definitions for the app.

/// Reusable gradient definitions for buttons and other widgets.
class AppGradients {
  AppGradients._();
  /// Primary button gradient (orange to light orange)
  static const LinearGradient primaryButton = LinearGradient(
    colors: <Color>[
      AppColors.gradientStart,
      AppColors.gradientEnd,
    ],
  );
}

/// Reusable gradient definitions.
class AppGradients {
  AppGradients._();

  static const LinearGradient primaryButton = LinearGradient(
    colors: <Color>[
      AppColors.gradientStart,
      Color.from(alpha: 1, red: 0.941, green: 0.643, blue: 0.475),
    ],
  );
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
        surface: AppColors.surface,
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
          color: AppColors.textPrimary,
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

