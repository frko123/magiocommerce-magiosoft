import 'package:flutter/material.dart';

import './app_colors.dart';
import '../constants/app_constants.dart';
import '../theme/app_spacing.dart';

class AppBottomNavigationTheme {
  static BottomNavigationBarThemeData lightBottomNavigationTheme =
      BottomNavigationBarThemeData(
    elevation: 0,
    selectedItemColor: AppColors.primary,
    unselectedItemColor: AppColors.magioGray,
  );

  static BottomNavigationBarThemeData darkBottomNavigationTheme =
      lightBottomNavigationTheme.copyWith();
}
