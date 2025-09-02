// lib/core/backend/services/brands_service.dart
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../utils/dto_mappers.dart';
import '../../backend/dto/brand_dto.dart';
import '../../../models/brand_model.dart';
import 'base_service.dart';

class BrandsService extends BaseService {
  BrandsService(SupabaseClient sb) : super(sb);

  Future<List<BrandModel>> fetchActive({int limit = 24}) async {
    final rows = await sb
        .from('brands')
        .select('id,name,slug,logo_url,is_active')
        .eq('is_active', true)
        .order('name')
        .limit(limit);

    return (rows as List)
        .map((j) => BrandDto.fromJson(j).toModel())
        .toList();
  }

  Future<BrandModel?> getBySlug(String slug) async {
    final rows = await sb
        .from('brands')
        .select('id,name,slug,logo_url,is_active')
        .eq('slug', slug)
        .eq('is_active', true)
        .limit(1);

    if (rows is List && rows.isNotEmpty) {
      return BrandDto.fromJson(rows.first).toModel();
    }
    return null;
  }
}
