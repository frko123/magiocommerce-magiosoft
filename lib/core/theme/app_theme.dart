import 'package:flutter/material.dart';
import './app_button_theme.dart';
import './app_colors.dart';
import 'app_bottom_navigation_theme.dart';
import 'app_chip_theme.dart';
import 'app_dropdown_theme.dart';
import 'app_icon_theme.dart';
import 'app_list_tile_theme.dart';
import 'app_radio_theme.dart';
import 'app_text_theme.dart';
import 'app_gradients.dart';
import '../constants/app_constants.dart';
import 'app_text_field_theme.dart';

class AppTheme {
  static ThemeData lightTheme = (() {
    final cs = ColorScheme.fromSeed(
        seedColor: AppColors.primary, brightness: Brightness.light);
    final text = AppTextTheme.lightTextTheme;
    return ThemeData(
      useMaterial3: true,
      colorScheme: cs,
      textTheme: text,
      listTileTheme: AppListTileTheme.light(cs, text),
      dropdownMenuTheme: AppDropdownTheme.light(cs, text),
      // TEXT FIELDS
      inputDecorationTheme: AppTextFieldTheme.light(cs, text),
      textSelectionTheme: AppTextFieldTheme.selectionLight(cs),
      extensions: const [AppGradients(background: _lightBackground)],
      chipTheme: AppChipTheme.light(cs, text),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedItemColor: cs.primary,
        unselectedItemColor: cs.onSurfaceVariant,

        // ↓ smaller label fonts
        selectedLabelStyle: text.labelSmall?.copyWith(
          fontSize: 10, // <- adjust here
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: text.labelSmall?.copyWith(
          fontSize: 10, // <- adjust here
          fontWeight: FontWeight.w500,
        ),

        // (optional) also shrink icons a bit
        selectedIconTheme: const IconThemeData(size: 20),
        unselectedIconTheme: const IconThemeData(size: 20),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cs.surface,
        indicatorColor: cs.primary.withOpacity(.12),
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final base = text.labelSmall!;
          return states.contains(WidgetState.selected)
              ? base.copyWith(color: cs.primary, fontWeight: FontWeight.w400)
              : base.copyWith(color: cs.onSurfaceVariant);
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          return IconThemeData(
            color: states.contains(WidgetState.selected)
                ? cs.primary
                : cs.onSurfaceVariant,
            size: 24,
          );
        }),
      ),
      filledButtonTheme: AppButtonTheme.filledLight(cs, text),
      outlinedButtonTheme: AppButtonTheme.outlinedLight(cs, text),
      textButtonTheme: AppButtonTheme.textLight(cs, text),
      iconButtonTheme: AppButtonTheme.iconLight(cs),
      scaffoldBackgroundColor: Colors.transparent,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: Colors.black,
      ),
    );
  })();

  static ThemeData darkTheme = (() {
    final cs = ColorScheme.fromSeed(
        seedColor: AppColors.primary, brightness: Brightness.dark);
    final text = AppTextTheme.darkTextTheme;
    return ThemeData(
      useMaterial3: true,
      colorScheme: cs,
      textTheme: text,
      inputDecorationTheme: AppTextFieldTheme.dark(cs, text),
      textSelectionTheme: AppTextFieldTheme.selectionDark(cs),
      extensions: const [AppGradients(background: _darkBackground)],
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedItemColor: cs.primary,
        unselectedItemColor: cs.onSurfaceVariant,

        // ↓ smaller label fonts
        selectedLabelStyle: text.labelSmall?.copyWith(
          fontSize: 10, // <- adjust here
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: text.labelSmall?.copyWith(
          fontSize: 10, // <- adjust here
          fontWeight: FontWeight.w500,
        ),

        // (optional) also shrink icons a bit
        selectedIconTheme: const IconThemeData(size: 20),
        unselectedIconTheme: const IconThemeData(size: 20),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFF141821),
        indicatorColor: cs.primary.withOpacity(.20),
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final base = text.labelSmall!;
          return states.contains(WidgetState.selected)
              ? base.copyWith(color: Colors.white, fontWeight: FontWeight.w400)
              : base.copyWith(color: Colors.white70);
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          return IconThemeData(
            color: states.contains(WidgetState.selected)
                ? Colors.white
                : Colors.white70,
            size: 24,
          );
        }),
      ),
      listTileTheme: AppListTileTheme.dark(cs, text),
      dropdownMenuTheme: AppDropdownTheme.dark(cs, text),
      chipTheme: AppChipTheme.dark(cs, text),
      filledButtonTheme: AppButtonTheme.filledDark(cs, text),
      outlinedButtonTheme: AppButtonTheme.outlinedDark(cs, text),
      textButtonTheme: AppButtonTheme.textDark(cs, text),
      iconButtonTheme: AppButtonTheme.iconDark(cs),
      scaffoldBackgroundColor: Colors.transparent,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: Colors.white,
      ),
    );
  })();
  static const _lightBackground = LinearGradient(
    colors: [Color(0xFFF9F9F9), Color(0xFFF3F3F3)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const _darkBackground = LinearGradient(
    colors: [Color(0xFF0E1015), Color(0xFF1A1D24)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
