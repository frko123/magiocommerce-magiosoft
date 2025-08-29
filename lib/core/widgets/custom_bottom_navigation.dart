import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../utils/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

class CustomBottomNavigation extends StatelessWidget {
  CustomBottomNavigation({Key? key}) : super(key: key);
  final AppState appState = Get.find<AppState>();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: EdgeInsets.symmetric(
            horizontal: AppSpacing.large, vertical: AppSpacing.large),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 30,
              offset: const Offset(0, 20),
            )
          ],
        ),
        child: Obx(
          () => ClipRRect(
            borderRadius:
                BorderRadius.circular(AppSpacing.fullRoundedBorderRadius),
            child: BottomNavigationBar(
              currentIndex: appState.selectedTab,
              onTap: (i) {
                appState.changeNavPage(index: i);
                switch (i) {
                  case 0:
                    Get.offAllNamed('/home');
                    break;
                  case 1:
                    Get.offAllNamed('/favorites');
                    break;
                  case 2:
                    Get.offAllNamed('/cart');
                    break;
                  case 3:
                    Get.offAllNamed('/products');
                    break;
                  case 4:
                    Get.offAllNamed('/settings');
                    break;
                }
              },
              type: BottomNavigationBarType.fixed, // important for 5 items
              showSelectedLabels: true, // ensure visible
              showUnselectedLabels: false,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(HugeIcons.strokeRoundedHome01),
                  label: "Ana Sayfa",
                ),
                BottomNavigationBarItem(
                    icon: Icon(HugeIcons.strokeRoundedFavourite),
                    label: "Favoriler"),
                BottomNavigationBarItem(
                    icon: Icon(HugeIcons.strokeRoundedShoppingBag01),
                    label: "Sepetim"),
                BottomNavigationBarItem(
                    icon: Icon(HugeIcons.strokeRoundedCatalogue),
                    label: "Ürünler"),
                BottomNavigationBarItem(
                  icon: Icon(HugeIcons.strokeRoundedAccountSetting03),
                  label: "Ayarlarım",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
