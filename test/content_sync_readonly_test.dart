import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/repositories/content_repository.dart';
import 'package:hema_app/config/app_config.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/sync/content_sync_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

AppConfig? _loadConfig() {
  final fromEnv = AppConfig.fromEnvironment(
    processEnv: (key) => Platform.environment[key],
  );
  if (fromEnv.isConfigured) return fromEnv;

  for (final candidate in [
    'env.json',
    '../env.json',
    Directory.current.path.endsWith('test')
        ? '${Directory.current.parent.path}/env.json'
        : '${Directory.current.path}/env.json',
  ]) {
    final file = File(candidate);
    if (file.existsSync()) {
      final map = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      final config = AppConfig.fromMap(map);
      if (config.isConfigured) return config;
    }
  }
  return null;
}

class _AllowHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)..badCertificateCallback = null;
  }
}

void main() {
  final config = _loadConfig();

  test(
    'read-only delta sync into a local Drift database',
    () async {
      HttpOverrides.global = _AllowHttpOverrides();
      final client = SupabaseClient(
        config!.supabaseUrl,
        config.supabaseAnonKey,
        authOptions: const AuthClientOptions(autoRefreshToken: false),
      );
      final db = HemaDatabase.forExecutor(NativeDatabase.memory());
      addTearDown(db.close);

      final service = ContentSyncService(database: db, client: client);
      final report = await service.sync();

      expect(report.error, isNull, reason: report.error);
      expect(report.remoteVersion, greaterThan(0));
      expect(report.totalRows, greaterThan(0));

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
        'chapters': (await db.select(db.chapters).get()).length,
        'chapter_translations':
            (await db.select(db.chapterTranslations).get()).length,
        'text_passages': (await db.select(db.textPassages).get()).length,
        'passage_translations':
            (await db.select(db.passageTranslations).get()).length,
        'digital_exemplars':
            (await db.select(db.digitalExemplars).get()).length,
        'techniques': (await db.select(db.techniques).get()).length,
        'technique_translations':
            (await db.select(db.techniqueTranslations).get()).length,
        'technique_sources':
            (await db.select(db.techniqueSources).get()).length,
        'glossary_terms': (await db.select(db.glossaryTerms).get()).length,
        'glossary_translations':
            (await db.select(db.glossaryTranslations).get()).length,
        'images': (await db.select(db.images).get()).length,
        'passage_images': (await db.select(db.passageImages).get()).length,
      };

      // Parallel content rounds may add masters; the three core ones stay.
      expect(local['masters'], greaterThanOrEqualTo(3));
      final talhoffer = (await db.select(db.masters).get()).firstWhere(
        (m) => m.name.contains('Talhoffer'),
      );
      expect(talhoffer.birth, contains('1433'));
      final liechtenauer = (await db.select(db.masters).get()).firstWhere(
        (m) => m.name.contains('Liechtenauer'),
      );
      expect(liechtenauer.birth, contains('14'));
      // The live catalog grows while other content rounds run (e.g. DL-8);
      // assert the DL-7 baseline as a lower bound.
      expect(local['manuscripts'], greaterThanOrEqualTo(3));
      expect(local['text_passages'], greaterThanOrEqualTo(926));
      expect(local['techniques'], greaterThanOrEqualTo(442));
      expect(local['technique_translations'], greaterThanOrEqualTo(884));
      expect(local['technique_sources'], greaterThanOrEqualTo(676));
      expect(local['digital_exemplars'], greaterThanOrEqualTo(3));
      expect(local['chapters'], greaterThanOrEqualTo(650));
      expect(local['chapter_translations'], greaterThanOrEqualTo(1300));
      expect(local['glossary_terms'], greaterThanOrEqualTo(16));
      expect(local['passage_translations'], greaterThanOrEqualTo(1694));
      expect(local['images'], greaterThanOrEqualTo(372));
      expect(local['passage_images'], greaterThanOrEqualTo(498));

      final meta = await db.readSyncMeta();
      expect(meta.lastContentVersion, report.remoteVersion);

      // DL-12: a first sync on an empty device skips tombstones entirely.
      expect(report.counts['content_deletions'] ?? 0, 0);

      // Stale local rows for already-deleted figure links must be dropped.
      const deletedFigureId = '00819a3b-34bc-54f7-a907-41640a3b7bcc';
      final anyImage = (await db.select(db.images).get()).first;
      final anyPassage = (await db.select(db.textPassages).get()).first;
      await db
          .into(db.passageImages)
          .insert(
            PassageImagesCompanion.insert(
              id: deletedFigureId,
              passageId: anyPassage.id,
              imageId: anyImage.id,
              contentVersion: 0,
            ),
          );
      expect(
        (await (db.select(
          db.passageImages,
        )..where((t) => t.id.equals(deletedFigureId))).get()),
        isNotEmpty,
      );
      final afterDelete = await service.sync(force: true);
      expect(afterDelete.error, isNull, reason: afterDelete.error);
      // A forced sync is a repair pass and applies all tombstones.
      expect(afterDelete.counts['content_deletions'] ?? 0, greaterThan(0));
      expect(
        (await (db.select(
          db.passageImages,
        )..where((t) => t.id.equals(deletedFigureId))).get()),
        isEmpty,
      );
      expect(
        (await db.select(db.passageImages).get()).length,
        local['passage_images'],
      );

      // Coburg Hz. 014: the "Fechtbuch 1/2" chapters were removed upstream;
      // its passages now sit directly under the manuscript.
      final coburg = await (db.select(
        db.manuscripts,
      )..where((t) => t.shelfmark.equals('Hz.014'))).getSingleOrNull();
      if (coburg != null) {
        final coburgChapters = await (db.select(
          db.chapters,
        )..where((t) => t.manuscriptId.equals(coburg.id))).get();
        expect(coburgChapters, isEmpty);
        final work = await ContentRepository(db).getWork(coburg.id);
        expect(work!.unchapteredCount, greaterThanOrEqualTo(80));
        // ignore: avoid_print
        print('[coburg] chapters=0 passages=${work.unchapteredCount}');
      }

      // Delta no-op: a second pass must not re-fetch when versions match.
      final second = await service.sync();
      expect(second.skipped, isTrue);
      expect(second.totalRows, 0);

      final reportFile = File('docs/screenshots/sync_report.json');
      reportFile.parent.createSync(recursive: true);
      reportFile.writeAsStringSync(
        const JsonEncoder.withIndent('  ').convert({
          'remote_version': report.remoteVersion,
          'local_version': meta.lastContentVersion,
          'pulled': report.counts,
          'local_counts': local,
          'second_pass_skipped': second.skipped,
        }),
      );
    },
    skip: config == null
        ? 'No SUPABASE_URL / SUPABASE_ANON_KEY or env.json present'
        : false,
    timeout: const Timeout(Duration(minutes: 3)),
  );
}
