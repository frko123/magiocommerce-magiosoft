import 'package:get/get.dart';
import '../pages/home/home_widget.dart';
import '../pages/settings/settings_widget.dart';

class AppRoutes {
  static const home = '/';
  static const settings= '/settings';

  static final routes = [
    GetPage(name: home, page: () => HomePage()),
    GetPage(name: settings, page: () => SettingsPage()),
  ];
}