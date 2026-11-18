import 'package:hema_app/config/app_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Initializes the Supabase client when credentials are present.
/// Returns `null` if the app should run in local-only mode.
Future<SupabaseClient?> initializeSupabase(AppConfig config) async {
  if (!config.isConfigured) return null;
  await Supabase.initialize(
    url: config.supabaseUrl,
    anonKey: config.supabaseAnonKey,
    authOptions: const FlutterAuthClientOptions(
      autoRefreshToken: true,
      detectSessionInUri: false,
    ),
  );
  return Supabase.instance.client;
}
