import 'package:flutter/material.dart';
import 'package:magiosoft_mobile/core/theme/app_colors.dart';
import 'app_spacing.dart';

class AppButtonTheme {
  // FILLED (Material 3 primary button)
  static FilledButtonThemeData filledLight(ColorScheme cs, TextTheme text) =>
      FilledButtonThemeData(
        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.borderRadius))),
          textStyle: WidgetStatePropertyAll(text.labelLarge),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return cs.primary.withOpacity(.4);
            }
            return AppColors.primary;
          }),
          foregroundColor: const WidgetStatePropertyAll(Colors.white),
          elevation: const WidgetStatePropertyAll(0),
        ),
      );

  static FilledButtonThemeData filledDark(ColorScheme cs, TextTheme text) =>
      FilledButtonThemeData(
        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.borderRadius))),
          textStyle: WidgetStatePropertyAll(
            text.labelLarge!.copyWith(color: AppColors.darkTextPrimary)),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return cs.primary.withOpacity(.35);
            }
            return AppColors.primary;
          }),
          iconColor: const WidgetStatePropertyAll(AppColors.darkTextPrimary),
          foregroundColor: const WidgetStatePropertyAll(Colors.white),
          elevation: const WidgetStatePropertyAll(0),
        ),
      );

  // OUTLINED
  static OutlinedButtonThemeData outlinedLight(ColorScheme cs, TextTheme text) =>
      OutlinedButtonThemeData(
        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.borderRadius))),
          textStyle: WidgetStatePropertyAll(text.labelLarge),
          side: WidgetStatePropertyAll(
            BorderSide(color: cs.outline.withOpacity(.5))),
          foregroundColor: WidgetStatePropertyAll(cs.onSurface),
          overlayColor: WidgetStatePropertyAll(cs.primary.withOpacity(.08)),
        ),
      );

  static OutlinedButtonThemeData outlinedDark(ColorScheme cs, TextTheme text) =>
      OutlinedButtonThemeData(
        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.borderRadius))),
          textStyle: WidgetStatePropertyAll(
            text.labelLarge!.copyWith(color: Colors.white)),
          side: const WidgetStatePropertyAll(
            BorderSide(color: Colors.white24)),
          foregroundColor: const WidgetStatePropertyAll(Colors.white),
          overlayColor: WidgetStatePropertyAll(cs.primary.withOpacity(.12)),
        ),
      );

  // TEXT
  static TextButtonThemeData textLight(ColorScheme cs, TextTheme text) =>
      TextButtonThemeData(
        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.borderRadius))),
          textStyle: WidgetStatePropertyAll(text.labelLarge),
          foregroundColor: WidgetStatePropertyAll(cs.primary),
          overlayColor: WidgetStatePropertyAll(cs.primary.withOpacity(.08)),
        ),
      );

  static TextButtonThemeData textDark(ColorScheme cs, TextTheme text) =>
      TextButtonThemeData(
        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.borderRadius))),
          textStyle: WidgetStatePropertyAll(
            text.labelLarge!.copyWith(color: Colors.white)),
          foregroundColor: const WidgetStatePropertyAll(Colors.white),
          overlayColor: WidgetStatePropertyAll(cs.primary.withOpacity(.12)),
        ),
      );

  // (Optional) ICON BUTTONS 
  static IconButtonThemeData iconLight(ColorScheme cs) =>
      IconButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStatePropertyAll(cs.onSurface),
          overlayColor: WidgetStatePropertyAll(cs.primary.withOpacity(.08)),
        ),
      );

  static IconButtonThemeData iconDark(ColorScheme cs) =>
      const IconButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStatePropertyAll(Colors.white),
          overlayColor: WidgetStatePropertyAll(Colors.white24),
        ),
      );
}
