/// Runtime configuration. URL and anon key are never hardcoded.
///
/// Preferred sources, in order:
/// 1. `--dart-define-from-file=env.json` or `--dart-define=SUPABASE_URL=...`
/// 2. Process environment variables `SUPABASE_URL` / `SUPABASE_ANON_KEY`
///    (useful for VM tests and CI).
///
/// `env.json` itself is gitignored. See `env.json.example`.
class AppConfig {
  const AppConfig({
    required this.supabaseUrl,
    required this.supabaseAnonKey,
  });

  final String supabaseUrl;
  final String supabaseAnonKey;

  bool get isConfigured {
    if (supabaseUrl.isEmpty || supabaseAnonKey.isEmpty) return false;
    if (supabaseUrl.contains('YOUR_') || supabaseAnonKey.contains('YOUR_')) {
      return false;
    }
    return Uri.tryParse(supabaseUrl)?.hasScheme ?? false;
  }

  factory AppConfig.fromEnvironment({
    String? Function(String key)? processEnv,
  }) {
    var url = const String.fromEnvironment('SUPABASE_URL');
    var key = const String.fromEnvironment('SUPABASE_ANON_KEY');
    if (processEnv != null) {
      if (url.isEmpty) url = processEnv('SUPABASE_URL') ?? '';
      if (key.isEmpty) key = processEnv('SUPABASE_ANON_KEY') ?? '';
    }
    return AppConfig(supabaseUrl: url, supabaseAnonKey: key);
  }

  static AppConfig fromMap(Map<String, dynamic> map) {
    return AppConfig(
      supabaseUrl: (map['SUPABASE_URL'] ?? '').toString(),
      supabaseAnonKey: (map['SUPABASE_ANON_KEY'] ?? '').toString(),
    );
  }
}
