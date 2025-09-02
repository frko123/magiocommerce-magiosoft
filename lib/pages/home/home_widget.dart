import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:magiosoft_mobile/core/theme/app_colors.dart';

import 'package:magiosoft_mobile/core/widgets/banner_carousel.dart';
import 'package:magiosoft_mobile/core/widgets/category_selector.dart';
import 'package:magiosoft_mobile/core/widgets/custom_text_field.dart';

import './home_model.dart';
import '../../models/product_model.dart';
import '../../utils/app_state.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/custom_bottom_navigation.dart';

class HomePage extends StatelessWidget {
  static const routeName = '/home';
  final AppState appState = Get.find<AppState>();

  // Keep a single HomeModel instance
  final HomeModel homeModel = Get.isRegistered<HomeModel>()
      ? Get.find<HomeModel>()
      : Get.put(HomeModel());

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      bottomNavigationBar: CustomBottomNavigation(),
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        systemOverlayStyle:
            isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        toolbarHeight: 0,
        elevation: 0.0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search
                CustomTextField(
                  prefixIcon: const Icon(HugeIcons.strokeRoundedSearch01),
                  hintText: 'Ürünlerimizi keşfetmeye başla...',
                  borderRadius: AppSpacing.borderRadius,
                ),
                const SizedBox(height: AppSpacing.medium),

                // Banners (reactive)
                Obx(() {
                  final items = homeModel.banners;
                  if (items.isEmpty) return const SizedBox.shrink();
                  return BannerCarousel(items: items.toList());
                }),
                const SizedBox(height: AppSpacing.large),

                // Categories
                const CategorySelector(),
                const SizedBox(height: AppSpacing.large),

                // Featured
                _SectionHeader(
                  title: 'Öne Çıkanlar',
                  onSeeAll: () {
                    // TODO: navigate to a full list page if you have one
                  },
                ),
                const SizedBox(height: 8),
                Obx(() {
                  if (homeModel.loadingFeatured.value) {
                    return const _ProductsSkeleton();
                  }
                  if (homeModel.errorFeatured.value != null) {
                    return Text(
                      'Öne çıkan ürünler yüklenemedi',
                      style:
                          theme.textTheme.bodySmall?.copyWith(color: cs.error),
                    );
                  }
                  final items = homeModel.featured;
                  if (items.isEmpty) {
                    return Text('Şu an ürün bulunamadı',
                        style: theme.textTheme.bodyMedium);
                  }
                  return _ProductGrid(items: items.toList());
                }),
                const SizedBox(height: AppSpacing.large),

                // New Arrivals
                _SectionHeader(
                  title: 'Yeni Gelenler',
                  onSeeAll: () {
                    // TODO: navigate to new arrivals page
                  },
                ),
                const SizedBox(height: 8),
                Obx(() {
                  if (homeModel.loadingNewArrivals.value) {
                    return const _ProductsSkeleton();
                  }
                  if (homeModel.errorNewArrivals.value != null) {
                    return Text(
                      'Yeni gelenler yüklenemedi',
                      style:
                          theme.textTheme.bodySmall?.copyWith(color: cs.error),
                    );
                  }
                  final items = homeModel.newArrivals;
                  if (items.isEmpty) {
                    return Text('Henüz yeni ürün eklenmedi',
                        style: theme.textTheme.bodyMedium);
                  }
                  return _ProductGrid(items: items.toList());
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;
  const _SectionHeader({required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Text(title,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        const Spacer(),
        if (onSeeAll != null)
          TextButton(onPressed: onSeeAll, child: const Text('Tümünü gör')),
      ],
    );
  }
}

class _ProductGrid extends StatelessWidget {
  final List<ProductModel> items;
  const _ProductGrid({required this.items});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = width >= 900
        ? 4
        : width >= 600
            ? 3
            : 2;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, i) {
        final p = items[i];
        return _ProductTile(p: p);
      },
    );
  }
}

class _ProductTile extends StatelessWidget {
  final ProductModel p;
  const _ProductTile({required this.p});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final AppState appState = Get.find<AppState>();
    return InkWell(
      splashColor: AppColors.dividerColor,
      borderRadius: BorderRadius.circular(AppSpacing.borderRadius),
      onTap: () {
        // TODO: Get.toNamed('/product/${p.slug}');
      },
      child: Card(
        margin: EdgeInsets.all(AppSpacing.xxsmall),
        elevation: 0.5,
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            AspectRatio(
              aspectRatio: 1,
              child: p.imageUrl == null || p.imageUrl!.isEmpty
                  ? Container(color: cs.surfaceVariant.withOpacity(.5))
                  : Image.network(p.imageUrl!, fit: BoxFit.cover),
            ),
            // Title & price
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  if (p.minPrice != null)
                    Text(
                      '${appState.currencySymbol} ${p.minPrice!.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductsSkeleton extends StatelessWidget {
  const _ProductsSkeleton();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = width >= 900
        ? 4
        : width >= 600
            ? 3
            : 2;
    final base = Theme.of(context).brightness == Brightness.dark
        ? Colors.white.withOpacity(.08)
        : Colors.black12;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: crossAxisCount * 2,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (_, __) => Column(
        children: [
          Expanded(child: Container(color: base)),
          const SizedBox(height: 8),
          Container(height: 12, color: base),
          const SizedBox(height: 6),
          Container(height: 12, width: 60, color: base),
        ],
      ),
    );
  }
}
