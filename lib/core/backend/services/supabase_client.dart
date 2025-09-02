// lib/backend/supabase/supabase_client.dart
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../env/env.dart';

class SB {
  static Future<void> init() async {
    await Supabase.initialize(
      url: Env.supabaseUrl,
      anonKey: Env.supabaseAnonKey,
      // Optional, recommended for mobile magic links / OAuth
      authOptions: const FlutterAuthClientOptions(
        authFlowType: AuthFlowType.pkce,
      ),
    );
  }

  SupabaseClient get client => Supabase.instance.client;
}
