// lib/core/theme/app_text_field_theme.dart
import 'package:flutter/material.dart';
import 'app_spacing.dart';

class AppTextFieldTheme {
  static const _radius = AppSpacing.borderRadius;

  static InputDecorationTheme light(ColorScheme cs, TextTheme text) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: BorderSide(color: cs.outline.withOpacity(.35), width: 1),
    );
    final focused = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: BorderSide(color: cs.primary, width: 1.5),
    );
    final error = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: BorderSide(color: cs.error, width: 1.5),
    );

    return InputDecorationTheme(
      isDense: true,
      filled: true,
      fillColor: cs.surface,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.medium, vertical: AppSpacing.small),

      border: border,
      enabledBorder: border,
      disabledBorder: border.copyWith(
        borderSide: BorderSide(color: cs.outline.withOpacity(.2))),
      focusedBorder: focused,
      errorBorder: error,
      focusedErrorBorder: error,

      hintStyle: text.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
      labelStyle: text.bodySmall?.copyWith(color: cs.onSurfaceVariant),
      helperStyle: text.bodySmall?.copyWith(color: cs.onSurfaceVariant),
      errorStyle: text.bodySmall?.copyWith(color: cs.error),

      prefixIconColor: cs.onSurfaceVariant,
      suffixIconColor: cs.onSurfaceVariant,

      // Material 3 uses this for filled fields’ elevation tint
      // Keep subtle by removing extra surface tint glow
      // (works best with your gradient background)
      alignLabelWithHint: false,
    );
  }

  static InputDecorationTheme dark(ColorScheme cs, TextTheme text) {
    final baseColor = const Color(0xFFFFFFFF);
    final subtle = baseColor.withOpacity(.70);
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: const BorderSide(color: Colors.white10, width: 1),
    );
    final focused = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: BorderSide(color: cs.primary, width: 1.5),
    );
    final error = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: BorderSide(color: cs.error, width: 1.5),
    );

    return InputDecorationTheme(
      isDense: true,
      filled: true,
      fillColor: baseColor.withOpacity(.06),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.medium, vertical: AppSpacing.small),

      border: border,
      enabledBorder: border,
      disabledBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(_radius)),
        borderSide: BorderSide(color: Colors.white10, width: 1),
      ),
      focusedBorder: focused,
      errorBorder: error,
      focusedErrorBorder: error,

      hintStyle: text.bodyMedium?.copyWith(color: subtle),
      labelStyle: text.bodySmall?.copyWith(color: subtle),
      helperStyle: text.bodySmall?.copyWith(color: subtle),
      errorStyle: text.bodySmall?.copyWith(color: cs.error),

      prefixIconColor: subtle,
      suffixIconColor: subtle,
      alignLabelWithHint: false,
    );
  }

  /// Optional: cursor & selection colors that match the scheme.
  static TextSelectionThemeData selectionLight(ColorScheme cs) =>
      TextSelectionThemeData(
        cursorColor: cs.primary,
        selectionColor: cs.primary.withOpacity(.20),
        selectionHandleColor: cs.primary,
      );

  static TextSelectionThemeData selectionDark(ColorScheme cs) =>
      TextSelectionThemeData(
        cursorColor: cs.primary,
        selectionColor: cs.primary.withOpacity(.35),
        selectionHandleColor: cs.primary,
      );
}
