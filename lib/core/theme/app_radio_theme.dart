import 'package:flutter/material.dart';

import './app_colors.dart';
import '../theme/app_spacing.dart';

class AppRadioTheme {
  static RadioThemeData lightRadioTheme = RadioThemeData(
    fillColor: WidgetStateProperty.resolveWith<Color>((Set<WidgetState> states) {
    if (states.contains(WidgetState.disabled)) {
      return AppColors.textPrimary.withOpacity(.32);
    }
    return AppColors.textPrimary;
  })
  );

  static RadioThemeData darkRadioTheme = lightRadioTheme.copyWith(
    fillColor: WidgetStateProperty.resolveWith<Color>((Set<WidgetState> states) {
    if (states.contains(WidgetState.disabled)) {
      return AppColors.darkTextPrimary.withOpacity(.32);
    }
    return AppColors.darkTextPrimary;
  })
  );
}
