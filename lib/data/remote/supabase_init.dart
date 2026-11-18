import 'package:hema_app/config/app_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Initializes the Supabase client when credentials are present.
/// Returns `null` if the app should run in local-only mode.
///
/// The session is persisted by supabase_flutter (local storage).
/// Magic-link and recovery URLs use `de.hema.app://login-callback`.
Future<SupabaseClient?> initializeSupabase(AppConfig config) async {
  if (!config.isConfigured) return null;
  await Supabase.initialize(
    url: config.supabaseUrl,
    anonKey: config.supabaseAnonKey,
    authOptions: const FlutterAuthClientOptions(
      autoRefreshToken: true,
      detectSessionInUri: true,
    ),
  );
  return Supabase.instance.client;
}
