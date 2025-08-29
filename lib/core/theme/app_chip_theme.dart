import 'package:flutter/material.dart';
import 'app_spacing.dart';

class AppChipTheme {
  static ChipThemeData light(ColorScheme cs, TextTheme text) => ChipThemeData(
        backgroundColor: cs.surface,
        selectedColor: cs.primary.withOpacity(.15),
        disabledColor: cs.surfaceVariant.withOpacity(.5),
        labelStyle: text.labelMedium!,
        secondaryLabelStyle: text.labelMedium!,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium, vertical: AppSpacing.xsmall),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: cs.outline.withOpacity(.2)),
        ),
        iconTheme: IconThemeData(color: cs.onSurfaceVariant),
        showCheckmark: false,
      );

  static ChipThemeData dark(ColorScheme cs, TextTheme text) => ChipThemeData(
        backgroundColor: Colors.white.withOpacity(.06),
        selectedColor: cs.primary.withOpacity(.25),
        disabledColor: Colors.white10,
        labelStyle: text.labelMedium!.copyWith(color: Colors.white),
        secondaryLabelStyle: text.labelMedium!.copyWith(color: Colors.white),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium, vertical: AppSpacing.xsmall),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Colors.white10),
        ),
        iconTheme: const IconThemeData(color: Colors.white70),
        showCheckmark: false,
      );
}
