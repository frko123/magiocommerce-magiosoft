import 'package:flutter/material.dart';

import './app_colors.dart';
import '../constants/app_constants.dart';

class AppIconTheme {
  static IconThemeData lightIconTheme = const IconThemeData(
    color: AppColors.textPrimary,
    size: AppConstants.xlarge,
  );

  static IconThemeData darkIconTheme = lightIconTheme.copyWith(
    color: AppColors.darkTextPrimary,
  );
}
