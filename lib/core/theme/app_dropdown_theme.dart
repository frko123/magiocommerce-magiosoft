import 'package:flutter/material.dart';
import 'app_spacing.dart';

class AppDropdownTheme {
  /// Material 3 `DropdownMenu` (recommended)
  static DropdownMenuThemeData light(ColorScheme cs, TextTheme text) =>
      DropdownMenuThemeData(
        textStyle: text.bodyMedium,
        menuStyle: MenuStyle(
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.borderRadius),
            ),
          ),
          backgroundColor: MaterialStatePropertyAll(cs.surface),
          side: MaterialStatePropertyAll(
            BorderSide(color: cs.outline.withOpacity(.15)),
          ),
          elevation: const MaterialStatePropertyAll(8),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: cs.surface,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.medium, vertical: AppSpacing.small),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSpacing.borderRadius),
          ),
        ),
      );

  static DropdownMenuThemeData dark(ColorScheme cs, TextTheme text) =>
      DropdownMenuThemeData(
        textStyle: text.bodyMedium?.copyWith(color: Colors.white),
        menuStyle: MenuStyle(
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.borderRadius),
            ),
          ),
          backgroundColor: const MaterialStatePropertyAll(Color(0xFF1A1D24)),
          side: const MaterialStatePropertyAll(
            BorderSide(color: Colors.white10),
          ),
          elevation: const MaterialStatePropertyAll(8),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white.withOpacity(.06),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.medium, vertical: AppSpacing.small),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSpacing.borderRadius),
          ),
        ),
      );

}
