import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:magiosoft_mobile/core/widgets/banner_carousel.dart';
import 'package:magiosoft_mobile/core/widgets/custom_text_field.dart';

import './home_model.dart';
import '../../utils/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/custom_bottom_navigation.dart';

class HomePage extends StatelessWidget {
  static const routeName = '/home';
  final AppState appState = Get.find<AppState>();
  //To change custom page theme, only update it here, there should be no other changes necessary besides the gradient background.
  final bool useDarkThemeForPage = false;
  final HomeModel homeModel = Get.isRegistered<HomeModel>()
      ? Get.find<HomeModel>()
      : Get.put(HomeModel());
  HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      bottomNavigationBar: CustomBottomNavigation(),
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        toolbarHeight: 0,
        elevation: 0.0,
        backgroundColor: Colors.transparent,
        systemOverlayStyle: useDarkThemeForPage
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Search
                CustomTextField(
                  prefixIcon: Icon(HugeIcons.strokeRoundedSearch01),
                  hintText: 'Ürünlerimizi keşfetmeye başla...',
                  borderRadius: AppSpacing.borderRadius,
                ),
                SizedBox(
                  height: AppSpacing.medium,
                ),
                BannerCarousel(items: homeModel.banners),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
