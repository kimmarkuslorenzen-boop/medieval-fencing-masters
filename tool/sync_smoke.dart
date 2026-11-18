import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:hema_app/config/app_config.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/sync/content_sync_service.dart';
import 'package:supabase/supabase.dart';

Future<void> main() async {
  final envFile = File('env.json');
  if (!envFile.existsSync()) {
    stderr.writeln('env.json missing');
    exit(2);
  }
  final config = AppConfig.fromMap(
    jsonDecode(envFile.readAsStringSync()) as Map<String, dynamic>,
  );
  if (!config.isConfigured) {
    stderr.writeln('env.json is not configured');
    exit(2);
  }

  final client = SupabaseClient(
    config.supabaseUrl,
    config.supabaseAnonKey,
    authOptions: const AuthClientOptions(autoRefreshToken: false),
  );
  final db = HemaDatabase.forExecutor(NativeDatabase.memory());
  try {
    final service = ContentSyncService(database: db, client: client);
    final report = await service.sync();
    if (report.error != null) {
      stderr.writeln('Sync failed: ${report.error}');
      exit(1);
    }
    final local = <String, int>{
      'attributions': (await db.select(db.attributions).get()).length,
      'archives': (await db.select(db.archives).get()).length,
      'traditions': (await db.select(db.traditions).get()).length,
      'tradition_translations':
          (await db.select(db.traditionTranslations).get()).length,
      'weapons': (await db.select(db.weapons).get()).length,
      'weapon_translations':
          (await db.select(db.weaponTranslations).get()).length,
      'masters': (await db.select(db.masters).get()).length,
      'master_translations':
          (await db.select(db.masterTranslations).get()).length,
      'manuscripts': (await db.select(db.manuscripts).get()).length,
      'manuscript_translations':
          (await db.select(db.manuscriptTranslations).get()).length,
      'text_passages': (await db.select(db.textPassages).get()).length,
      'passage_translations':
          (await db.select(db.passageTranslations).get()).length,
      'digital_exemplars': (await db.select(db.digitalExemplars).get()).length,
      'techniques': (await db.select(db.techniques).get()).length,
      'technique_translations':
          (await db.select(db.techniqueTranslations).get()).length,
      'technique_sources': (await db.select(db.techniqueSources).get()).length,
      'glossary_terms': (await db.select(db.glossaryTerms).get()).length,
      'glossary_translations':
          (await db.select(db.glossaryTranslations).get()).length,
    };
    final second = await service.sync();
    final out = {
      'remote_version': report.remoteVersion,
      'pulled': report.counts,
      'local_counts': local,
      'second_pass_skipped': second.skipped,
    };
    final file = File('docs/screenshots/sync_report.json')
      ..parent.createSync(recursive: true);
    file.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(out));
    stdout.writeln(const JsonEncoder.withIndent('  ').convert(out));
  } finally {
    await db.close();
    client.dispose();
  }
}
