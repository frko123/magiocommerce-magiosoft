// lib/utils/app_state.dart
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class AppState extends GetxController {
  // ThemeMode as the single source of truth
  final _themeMode = ThemeMode.system.obs;

  ThemeMode get themeMode => _themeMode.value;

  // For places that only care about ThemeData (GetMaterialApp)
  ThemeData get currentTheme {
    switch (_themeMode.value) {
      case ThemeMode.dark:
        return AppTheme.darkTheme;
      case ThemeMode.light:
        return AppTheme.lightTheme;
      case ThemeMode.system:
      default:
        return AppTheme.lightTheme; // used only by Get.changeTheme fallbacks
    }
  }

  // Preferred: set ThemeMode directly (System/Light/Dark)
  void setThemeMode(ThemeMode mode) {
    _themeMode.value = mode;
    // Update GetX theme immediately for live rebuilds
    if (mode == ThemeMode.dark) {
      Get.changeTheme(AppTheme.darkTheme);
    } else if (mode == ThemeMode.light) {
      Get.changeTheme(AppTheme.lightTheme);
    } else {
      // System: pick based on platform brightness at this moment
      final isDark =
          WidgetsBinding.instance.platformDispatcher.platformBrightness ==
              Brightness.dark;
      Get.changeTheme(isDark ? AppTheme.darkTheme : AppTheme.lightTheme);
    }
  }

  // Backward-compatible: toggle by bool (used by pages)
  void setPageTheme(bool useDarkTheme) {
    setThemeMode(useDarkTheme ? ThemeMode.dark : ThemeMode.light);
  }

  // ---- Localization (unchanged) ----
  final _locale = const Locale('en', 'US').obs;
  Locale get locale => _locale.value;
  void changeLocale(String languageCode, String countryCode) {
    _locale.value = Locale(languageCode, countryCode);
    Get.updateLocale(_locale.value);
  }

  // ---- Bottom Navigation (unchanged) ----
  final _selectedTab = 0.obs;
  int get selectedTab => _selectedTab.value;
  void changeNavPage({String? pageRouteName, int? index}) {
    _selectedTab.value = index ?? 0;
  }
}
