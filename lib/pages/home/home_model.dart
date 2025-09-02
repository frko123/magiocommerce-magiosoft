import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../utils/app_state.dart';
import '../../models/banner_item.dart';

// Services
import '../../core/backend/services/categories_service.dart';
import '../../core/backend/services/brands_service.dart';
import '../../core/backend/services/products_service.dart';

// UI models
import '../../models/category_model.dart';
import '../../models/brand_model.dart';
import '../../models/product_model.dart';

class HomeModel extends GetxController {
  final _sb = Supabase.instance.client;

  // App state (for currency)
  late final AppState appState;
  Worker? _currencyWorker;

  // ------- Banners -------
  final banners = <BannerItem>[].obs;

  // ------- Categories -------
  final categories = <CategoryModel>[].obs;
  final selectedCategorySlug = RxnString();
  final loadingCategories = false.obs;
  final errorCategories = RxnString();

  // ------- Brands -------
  final brands = <BrandModel>[].obs;
  final loadingBrands = false.obs;
  final errorBrands = RxnString();

  // ------- Products -------
  final featured = <ProductModel>[].obs;
  final loadingFeatured = false.obs;
  final errorFeatured = RxnString();

  final newArrivals = <ProductModel>[].obs;
  final loadingNewArrivals = false.obs;
  final errorNewArrivals = RxnString();

  @override
  void onInit() {
    super.onInit();
    appState = Get.find<AppState>();
    loadAll();

    // If currency changes, reload according to the currently selected category
    _currencyWorker = ever<String>(appState.rxCurrencyCode, (_) {
      _reloadForSelectedCategory();
    });
  }

  @override
  void onClose() {
    _currencyWorker?.dispose();
    super.onClose();
  }

  // --------------------------
  // Public API
  // --------------------------

  Future<void> loadAll() async {
    await Future.wait([
      loadCategories(),
      loadBrands(),
      _loadDemoBannersAsync(),
    ]);
    // Load products after taxonomy to avoid initial double fetch
    await _reloadForSelectedCategory();
  }

  /// Called by the CategorySelector chips
  void selectCategory(String? slug) {
    selectedCategorySlug.value = slug;
    _reloadForSelectedCategory();
  }

  // --------------------------
  // Internal helpers
  // --------------------------

  Future<void> _reloadForSelectedCategory() async {
    final slug = selectedCategorySlug.value;
    if (slug == null || slug.isEmpty) {
      // "All" selected -> generic feeds
      await Future.wait([
        loadFeaturedProducts(),
        loadNewArrivals(),
      ]);
    } else {
      await _loadProductsByCategorySlug(slug);
    }
  }

  Future<void> _loadProductsByCategorySlug(String slug,
      {int limit = 24}) async {
    // Filter both sections to the chosen category
    loadingFeatured.value = true;
    loadingNewArrivals.value = true;
    errorFeatured.value = null;
    errorNewArrivals.value = null;

    try {
      final svc = ProductsService(_sb);
      final list = await svc.fetchByCategorySlugForCurrency(
        slug,
        appState.currencyCode,
        limit: limit,
      );

      // Use same filtered list for both sections on Home
      featured.assignAll(list);
      newArrivals.assignAll(list);
    } catch (e) {
      errorFeatured.value = e.toString();
      errorNewArrivals.value = e.toString();
    } finally {
      loadingFeatured.value = false;
      loadingNewArrivals.value = false;
    }
  }

  // --------------------------
  // Banners
  // --------------------------
  Future<void> _loadDemoBannersAsync() async {
    banners.assignAll(const [
      BannerItem(
        id: 'b1',
        title: 'Summer Sale',
        subtitle: 'Up to 50% off selected lines',
        imageUrl:
            'https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=1400',
        type: BannerType.category,
        categoryId: 'summer-sale',
        sortOrder: 10,
      ),
      BannerItem(
        id: 'b2',
        title: 'New Sneakers',
        subtitle: 'Fresh drops just landed',
        imageUrl:
            'https://images.unsplash.com/photo-1519741497674-611481863552?q=80&w=1400',
        type: BannerType.product,
        productId: 'prod_12345',
        sortOrder: 20,
      ),
      BannerItem(
        id: 'b3',
        title: 'Lookbook',
        subtitle: 'Read the story behind the drop',
        imageUrl:
            'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?q=80&w=1400',
        type: BannerType.externalUrl,
        externalUrl: 'https://magiosoft.example.com/lookbook',
        sortOrder: 30,
      ),
      BannerItem(
        id: 'b4',
        title: 'Essentials',
        subtitle: 'Browse everyday must-haves',
        imageUrl:
            'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?q=80&w=1400',
        type: BannerType.deeplink,
        deeplinkRoute: '/search?query=essentials',
        sortOrder: 40,
      ),
    ]);
  }

  // --------------------------
  // Categories
  // --------------------------
  Future<void> loadCategories() async {
    loadingCategories.value = true;
    errorCategories.value = null;
    try {
      final svc = CategoriesService(_sb);
      final list = await svc.fetchActive();

      categories.assignAll([
        CategoryModel(
          id: '_all',
          parentId: null,
          name: 'All',
          slug: '',
          isActive: true,
          sortOrder: -999,
          iconOverride: HugeIcons.strokeRoundedBorderAll01,
        ),
        ...list,
      ]);
    } catch (e) {
      errorCategories.value = e.toString();
    } finally {
      loadingCategories.value = false;
    }
  }

  // --------------------------
  // Brands
  // --------------------------
  Future<void> loadBrands({int limit = 16}) async {
    loadingBrands.value = true;
    errorBrands.value = null;
    try {
      final svc = BrandsService(_sb);
      final list = await svc.fetchActive(limit: limit);
      brands.assignAll(list);
    } catch (e) {
      errorBrands.value = e.toString();
    } finally {
      loadingBrands.value = false;
    }
  }

  // --------------------------
  // Products (currency-aware)
  // --------------------------
  Future<void> loadFeaturedProducts({int limit = 12}) async {
    loadingFeatured.value = true;
    errorFeatured.value = null;
    try {
      final svc = ProductsService(_sb);
      final list =
          await svc.fetchFeaturedForCurrency(appState.currencyCode, limit: limit);
      featured.assignAll(list);
    } catch (e) {
      errorFeatured.value = e.toString();
    } finally {
      loadingFeatured.value = false;
    }
  }

  Future<void> loadNewArrivals({int limit = 12}) async {
    loadingNewArrivals.value = true;
    errorNewArrivals.value = null;
    try {
      final svc = ProductsService(_sb);
      final list = await svc
          .fetchNewArrivalsForCurrency(appState.currencyCode, limit: limit);
      newArrivals.assignAll(list);
    } catch (e) {
      errorNewArrivals.value = e.toString();
    } finally {
      loadingNewArrivals.value = false;
    }
  }
}
