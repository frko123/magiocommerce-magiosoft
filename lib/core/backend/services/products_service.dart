import 'package:magiosoft_mobile/core/backend/services/base_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../backend/dto/product_dto.dart';
import '../../../models/product_model.dart';
import '../../../utils/dto_mappers.dart';

import 'categories_service.dart';
import 'brands_service.dart';

class ProductsService extends BaseService {
  ProductsService(super.sb);

  Future<String?> _currencyIdForCode(String code) async {
    final r = await sb
        .from('currencies')
        .select('id')
        .eq('code', code.toUpperCase())
        .eq('is_active', true)
        .limit(1);
    if (r is List && r.isNotEmpty) return r.first['id'] as String;

    // fallback to default currency
    final d = await sb
        .from('currencies')
        .select('id')
        .eq('is_default', true)
        .eq('is_active', true)
        .limit(1);
    if (d is List && d.isNotEmpty) return d.first['id'] as String;

    return null;
  }

  // ---------- Home listings (uses products_with_display_price view) ----------

  Future<List<ProductModel>> fetchFeaturedForCurrency(
    String currencyCode, {
    int limit = 12,
  }) async {
    final currencyId = await _currencyIdForCode(currencyCode);
    if (currencyId == null) return <ProductModel>[];

    final rows = await sb
        .from('products_with_display_price')
        .select(
            'id,business_id,category_id,brand_id,name,slug,description,image_url,is_active,created_at,display_price,currency_id')
        .eq('currency_id', currencyId)
        .order('created_at', ascending: false)
        .limit(limit);

    return (rows as List).map((j) {
      final dto = ProductDto.fromJson(j);
      final displayPrice = j['display_price'] as num?;
      return dto.toModel(minPrice: displayPrice);
    }).toList();
  }

  Future<List<ProductModel>> fetchNewArrivalsForCurrency(
    String currencyCode, {
    int limit = 12,
  }) async {
    final currencyId = await _currencyIdForCode(currencyCode);
    if (currencyId == null) return <ProductModel>[];

    final rows = await sb
        .from('products_with_display_price')
        .select(
            'id,business_id,category_id,brand_id,name,slug,description,image_url,is_active,created_at,display_price,currency_id')
        .eq('currency_id', currencyId)
        .order('created_at', ascending: false)
        .limit(limit);

    return (rows as List).map((j) {
      final dto = ProductDto.fromJson(j);
      final displayPrice = j['display_price'] as num?;
      return dto.toModel(minPrice: displayPrice);
    }).toList();
  }

  // ---------- Filters (category/brand) with currency ----------

  Future<List<ProductModel>> fetchByCategoryIdForCurrency(
    String categoryId,
    String currencyCode, {
    int limit = 24,
    int offset = 0,
  }) async {
    final currencyId = await _currencyIdForCode(currencyCode);
    if (currencyId == null) return <ProductModel>[];

    final rows = await sb
        .from('products_with_display_price')
        .select(
            'id,business_id,category_id,brand_id,name,slug,description,image_url,is_active,created_at,display_price,currency_id')
        .eq('category_id', categoryId)
        .eq('currency_id', currencyId)
        .order('created_at', ascending: false)
        .range(offset, offset + limit - 1);

    return (rows as List).map((j) {
      final dto = ProductDto.fromJson(j);
      final displayPrice = j['display_price'] as num?;
      return dto.toModel(minPrice: displayPrice);
    }).toList();
  }

  Future<List<ProductModel>> fetchByCategorySlugForCurrency(
    String slug,
    String currencyCode, {
    int limit = 24,
    int offset = 0,
  }) async {
    final cat = await CategoriesService(sb).getBySlug(slug);
    if (cat == null) return <ProductModel>[];
    return fetchByCategoryIdForCurrency(
      cat.id,
      currencyCode,
      limit: limit,
      offset: offset,
    );
  }

  Future<List<ProductModel>> fetchByBrandSlugForCurrency(
    String slug,
    String currencyCode, {
    int limit = 24,
    int offset = 0,
  }) async {
    final brand = await BrandsService(sb).getBySlug(slug);
    if (brand == null) return <ProductModel>[];

    final currencyId = await _currencyIdForCode(currencyCode);
    if (currencyId == null) return <ProductModel>[];

    final rows = await sb
        .from('products_with_display_price')
        .select(
            'id,business_id,category_id,brand_id,name,slug,description,image_url,is_active,created_at,display_price,currency_id')
        .eq('brand_id', brand.id)
        .eq('currency_id', currencyId)
        .order('created_at', ascending: false)
        .range(offset, offset + limit - 1);

    return (rows as List).map((j) {
      final dto = ProductDto.fromJson(j);
      final displayPrice = j['display_price'] as num?;
      return dto.toModel(minPrice: displayPrice);
    }).toList();
  }

  // ---------- Product Detail: list every variant with price (resolved) ----------

  Future<List<Map<String, dynamic>>> fetchVariantsWithResolvedPriceRaw(
    String productId,
    String currencyCode,
  ) async {
    final currencyId = await _currencyIdForCode(currencyCode);
    if (currencyId == null) return <Map<String, dynamic>>[];

    // variant_prices_resolved provides one row per variant per currency (direct or converted)
    final rows = await sb
        .from('variant_prices_resolved')
        .select('id,product_id,sku,price,stock,image_url,currency_id')
        .eq('product_id', productId)
        .eq('currency_id', currencyId)
        .order('sku', ascending: true);

    return (rows as List).cast<Map<String, dynamic>>();
  }
}
