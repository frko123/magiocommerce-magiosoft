import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes/app_routes.dart'; // Route configuration
import './utils/app_state.dart'; // Global app state
import './core/theme/app_gradients.dart';
import './core/backend/services/supabase_client.dart';
import './core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SB.init();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final AppState appState = Get.put(AppState());

  MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Magiosoft',
        theme: appState.currentTheme, // Light mode theme
        darkTheme: AppTheme.darkTheme,
        initialRoute: AppRoutes.home, // Initial route
        getPages: AppRoutes.routes, // List of pages
        locale: Get.find<AppState>().locale, // Localization support
        fallbackLocale: const Locale('tr', 'TR'), // Default locale
        builder: (context, child) {
          final g = Theme.of(context).extension<AppGradients>()!;
          return DecoratedBox(
            decoration: BoxDecoration(gradient: g.background),
            child: child ?? const SizedBox.shrink(),
          );
        },
        themeMode: appState.themeMode,
      ),
    );
  }
}
