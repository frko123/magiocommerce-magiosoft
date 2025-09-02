import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class AppState extends GetxController {
  // ========= THEME (unchanged) =========
  final _themeMode = ThemeMode.system.obs;
  ThemeMode get themeMode => _themeMode.value;
  ThemeData get currentTheme {
    switch (_themeMode.value) {
      case ThemeMode.dark: return AppTheme.darkTheme;
      case ThemeMode.light: return AppTheme.lightTheme;
      case ThemeMode.system:
      default:
        return AppTheme.lightTheme;
    }
  }
  void setThemeMode(ThemeMode mode) {
    _themeMode.value = mode;
    if (mode == ThemeMode.dark) {
      Get.changeTheme(AppTheme.darkTheme);
    } else if (mode == ThemeMode.light) {
      Get.changeTheme(AppTheme.lightTheme);
    } else {
      final isDark = WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.dark;
      Get.changeTheme(isDark ? AppTheme.darkTheme : AppTheme.lightTheme);
    }
  }
  void setPageTheme(bool useDarkTheme) => setThemeMode(useDarkTheme ? ThemeMode.dark : ThemeMode.light);

  // ========= LOCALE (unchanged) =========
  final _locale = const Locale('tr', 'TR').obs;
  Locale get locale => _locale.value;
  void changeLocale(String languageCode, String countryCode) {
    _locale.value = Locale(languageCode, countryCode);
    Get.updateLocale(_locale.value);
  }

  // ========= NAV (unchanged) =========
  final _selectedTab = 0.obs;
  int get selectedTab => _selectedTab.value;
  void changeNavPage({String? pageRouteName, int? index}) {
    _selectedTab.value = index ?? 0;
  }

  // ========= CURRENCY (NEW) =========
  // Keep code + symbol so we can format labels quickly on UI.
  final _currencyCode = 'USD'.obs;
  final _currencySymbol = '\$'.obs;
  RxString get rxCurrencyCode => _currencyCode;

  String get currencyCode => _currencyCode.value;
  String get currencySymbol => _currencySymbol.value;

  /// Set from a selector (e.g., 'TRY'/'₺', 'USD'/'$').
  /// If you later fetch currencies from DB, call this with the selected row.
  void setCurrency({required String code, required String symbol}) {
    _currencyCode.value = code.toUpperCase();
    _currencySymbol.value = symbol;
  }
}
