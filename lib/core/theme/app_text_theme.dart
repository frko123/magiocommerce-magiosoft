import 'package:flutter/material.dart';
import 'app_colors.dart';
import '../constants/app_constants.dart';

/// Material 3-complete text themes with light/dark colors.
/// Sizes follow M3 sensible defaults, tuned for e-commerce.
class AppTextTheme {
  // ---------- base helpers ----------
  static const _family = AppConstants.fontName;

  static TextStyle _s(
    double size, {
    FontWeight weight = FontWeight.w400,
    double? height,
    double? letterSpacing,
    required Color color,
  }) {
    return TextStyle(
      fontFamily: _family,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  // ---------- LIGHT ----------
  static final TextTheme lightTextTheme = TextTheme(
    // Display (hero / marketing)
    displayLarge: _s(48,
        weight: FontWeight.w700,
        height: 1.12,
        letterSpacing: -0.25,
        color: AppColors.textPrimary),
    displayMedium: _s(40,
        weight: FontWeight.w700,
        height: 1.15,
        letterSpacing: -0.15,
        color: AppColors.textPrimary),
    displaySmall: _s(32,
        weight: FontWeight.w700,
        height: 1.20,
        letterSpacing: -0.05,
        color: AppColors.textPrimary),

    // Headlines (section titles / cards)
    headlineLarge: _s(28,
        weight: FontWeight.w700, height: 1.20, color: AppColors.textPrimary),
    headlineMedium: _s(24,
        weight: FontWeight.w700, height: 1.22, color: AppColors.textPrimary),
    headlineSmall: _s(20,
        weight: FontWeight.w700, height: 1.24, color: AppColors.textPrimary),

    // Titles (prominent labels)
    titleLarge: _s(20,
        weight: FontWeight.w700, height: 1.26, color: AppColors.textPrimary),
    titleMedium: _s(16,
        weight: FontWeight.w600, height: 1.30, color: AppColors.textPrimary),
    titleSmall: _s(14,
        weight: FontWeight.w600, height: 1.32, color: AppColors.textPrimary),

    // Body (paragraphs)
    bodyLarge: _s(16,
        weight: FontWeight.w400, height: 1.45, color: AppColors.textPrimary),
    bodyMedium: _s(14,
        weight: FontWeight.w400, height: 1.45, color: AppColors.textPrimary),
    bodySmall: _s(12,
        weight: FontWeight.w400, height: 1.40, color: AppColors.textSecondary),

    // Labels (buttons / chips / helpers)
    labelLarge: _s(14,
        weight: FontWeight.w600,
        letterSpacing: 0.10,
        color: AppColors.textPrimary),
    labelMedium: _s(12,
        weight: FontWeight.w600,
        letterSpacing: 0.10,
        color: AppColors.textPrimary),
    labelSmall: _s(11,
        weight: FontWeight.w600,
        letterSpacing: 0.10,
        color: AppColors.textSecondary),
  );

  // ---------- DARK ----------
  static final TextTheme darkTextTheme = TextTheme(
    displayLarge: _s(48,
        weight: FontWeight.w700,
        height: 1.12,
        letterSpacing: -0.25,
        color: AppColors.darkTextPrimary),
    displayMedium: _s(40,
        weight: FontWeight.w700,
        height: 1.15,
        letterSpacing: -0.15,
        color: AppColors.darkTextPrimary),
    displaySmall: _s(32,
        weight: FontWeight.w700,
        height: 1.20,
        letterSpacing: -0.05,
        color: AppColors.darkTextPrimary),
    headlineLarge: _s(28,
        weight: FontWeight.w700,
        height: 1.20,
        color: AppColors.darkTextPrimary),
    headlineMedium: _s(24,
        weight: FontWeight.w700,
        height: 1.22,
        color: AppColors.darkTextPrimary),
    headlineSmall: _s(20,
        weight: FontWeight.w700,
        height: 1.24,
        color: AppColors.darkTextPrimary),
    titleLarge: _s(20,
        weight: FontWeight.w700,
        height: 1.26,
        color: AppColors.darkTextPrimary),
    titleMedium: _s(16,
        weight: FontWeight.w600,
        height: 1.30,
        color: AppColors.darkTextPrimary),
    titleSmall: _s(14,
        weight: FontWeight.w600,
        height: 1.32,
        color: AppColors.darkTextPrimary),
    bodyLarge: _s(16,
        weight: FontWeight.w400,
        height: 1.45,
        color: AppColors.darkTextPrimary),
    bodyMedium: _s(14,
        weight: FontWeight.w400,
        height: 1.45,
        color: AppColors.darkTextPrimary),
    bodySmall: _s(12,
        weight: FontWeight.w400,
        height: 1.40,
        color: AppColors.darkTextPrimary),
    labelLarge: _s(14,
        weight: FontWeight.w600,
        letterSpacing: 0.10,
        color: AppColors.darkTextPrimary),
    labelMedium: _s(12,
        weight: FontWeight.w600,
        letterSpacing: 0.10,
        color: AppColors.darkTextPrimary),
    labelSmall: _s(11,
        weight: FontWeight.w600,
        letterSpacing: 0.10,
        color: AppColors.darkTextPrimary),
  );
}
