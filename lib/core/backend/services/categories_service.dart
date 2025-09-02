// lib/core/backend/services/categories_service.dart
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../utils/dto_mappers.dart';
import '../../backend/dto/category_dto.dart';
import '../../../models/category_model.dart';
import 'base_service.dart';

class CategoriesService extends BaseService {
  CategoriesService(SupabaseClient sb) : super(sb);

  /// Top-level categories (parent_id is null) — active only
  Future<List<CategoryModel>> fetchTop({int limit = 12}) async {
    final rows = await sb
        .from('categories')
        .select('*')
        .isFilter('parent_id', null)
        .eq('is_active', true)
        .order('sort_order')
        .limit(limit);

    return (rows as List)
        .map((j) => CategoryDto.fromJson(j).toModel())
        .toList();
  }

  /// All active categories (any depth). Use in menus / search filters.
  Future<List<CategoryModel>> fetchActive({int? limit}) async {
    var q = sb
        .from('categories')
        .select('*')
        .eq('is_active', true)
        .order('sort_order', ascending: true);

    if (limit != null) q = q.limit(limit);

    final rows = await q;
    return (rows as List)
        .map((j) => CategoryDto.fromJson(j).toModel())
        .toList();
  }

  /// Resolve a category by slug (active only)
  Future<CategoryModel?> getBySlug(String slug) async {
    final rows = await sb
        .from('categories')
        .select('id,parent_id,name,slug,image_url,is_active,sort_order')
        .eq('slug', slug)
        .eq('is_active', true)
        .limit(1);

    if (rows is List && rows.isNotEmpty) {
      return CategoryDto.fromJson(rows.first).toModel();
    }
    return null;
  }
}
