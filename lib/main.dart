import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/app.dart';
import 'package:hema_app/config/app_config.dart';
import 'package:hema_app/data/remote/supabase_init.dart';
import 'package:hema_app/providers/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final config = AppConfig.fromEnvironment();
  await initializeSupabase(config);
  runApp(
    ProviderScope(
      overrides: [
        appConfigProvider.overrideWith((ref) => config),
      ],
      child: const HemaApp(),
    ),
  );
}
