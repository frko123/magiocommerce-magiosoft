import 'package:flutter/material.dart';
import 'app_spacing.dart';

class AppListTileTheme {
  static ListTileThemeData light(ColorScheme cs, TextTheme text) =>
      ListTileThemeData(
        dense: false,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.small,
        ),
        iconColor: cs.onSurfaceVariant,
        textColor: cs.onSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.borderRadius),
          side: BorderSide(color: cs.outline.withOpacity(.15)),
        ),
        tileColor: cs.surface,
        selectedColor: cs.primary,
        selectedTileColor: cs.primary.withOpacity(.06),
      );

  static ListTileThemeData dark(ColorScheme cs, TextTheme text) =>
      ListTileThemeData(
        dense: false,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.small,
        ),
        iconColor: Colors.white70,
        textColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.borderRadius),
          side: BorderSide(color: Colors.white10),
        ),
        tileColor: Colors.white.withOpacity(.06),
        selectedColor: cs.primary,
        selectedTileColor: cs.primary.withOpacity(.12),
      );
}
