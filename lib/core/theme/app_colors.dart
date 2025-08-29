import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  //MagioBlue
  static const Color primary = Color(0xFF010B3A);
  //MagioGreen
  static const Color primaryVariant = Color(0xFF42F5C5);

  //Other Colors -- You can always add some other fancy colors here :)
  //MagioYellow
  static const Color magioYellow = Color(0xFFF8F991);
  //magioBlack
  static const Color magioBlack = Color(0xFF000000);
  //magioOrange
  static const Color magioOrange = Color(0xFFF7996E);
  //magioBlue
  static const Color magioBlue = Color(0xFF004AAD);
  //magioWhite
  static const Color magioWhite = Color(0xFFFFFFFF);
  //magioGray
  static const Color magioGray = Color(0xFF9FA0C3);
  //magioGradients
  static const LinearGradient magioGradient = LinearGradient(
    colors: [
      AppColors.magioBlack,
      AppColors.primary,
    ],
  );
  static const LinearGradient magioGradientSecondary = LinearGradient(
    colors: [
      AppColors.primaryVariant,
      AppColors.magioBlue,
    ],
  );

  // Background Colors
  static const Color background = Color(0xFFFCFDFF);
  static const Color surface = magioWhite;

  // Text Colors
  static const Color textPrimary = magioBlack;
  static const Color textSecondary = Color(0xFF757575);

  //Divider Color
  static const Color dividerColor = Color(0xffE1E2E3);

  //Form Field Colors
  static const Color formFieldColor = dividerColor;

  // Error Colors
  static const Color error = Color(0xFFB00020);

  //Success Colors
  static const Color success = Color(0xFF04724D);

  // Dark Mode Variants
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1F1F1F);
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
}
