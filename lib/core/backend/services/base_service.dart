// lib/core/backend/services/base_service.dart
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class BaseService {
  final SupabaseClient sb;
  const BaseService(this.sb);

  PostgrestTransformBuilder<dynamic> from(String table) => sb.from(table).select();
}
