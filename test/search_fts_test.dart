import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/config/app_config.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/repositories/content_repository.dart';
import 'package:hema_app/data/sync/content_sync_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

AppConfig? _loadConfig() {
  final fromEnv = AppConfig.fromEnvironment(
    processEnv: (key) => Platform.environment[key],
  );
  if (fromEnv.isConfigured) return fromEnv;
  final file = File('env.json');
  if (file.existsSync()) {
    final config = AppConfig.fromMap(
      jsonDecode(file.readAsStringSync()) as Map<String, dynamic>,
    );
    if (config.isConfigured) return config;
  }
  return null;
}

Future<HemaDatabase> _seeded() async {
  final db = HemaDatabase.forExecutor(NativeDatabase.memory());
  await db
      .into(db.attributions)
      .insert(
        AttributionsCompanion.insert(
          id: 'attr-1',
          sourceName: 'HEMA Bookshelf',
          author: const Value('Michael Chidester'),
          licenseCode: 'CC BY 4.0',
          approvalStatus: 'approved',
          contentVersion: 1,
        ),
      );
  await db
      .into(db.manuscripts)
      .insert(
        ManuscriptsCompanion.insert(
          id: 'ms-meyer',
          title: 'Gründtliche Beschreibung der Kunst des Fechtens',
          dating: const Value('1570'),
          attributionId: const Value('attr-1'),
          contentVersion: 1,
        ),
      );
  await db
      .into(db.weapons)
      .insert(
        WeaponsCompanion.insert(
          id: 'w-ls',
          slug: 'langes-schwert',
          attributionId: const Value('attr-1'),
          contentVersion: 1,
        ),
      );
  Future<void> tech({
    required String id,
    required String original,
    required String modern,
    required String folio,
    required String passage,
  }) async {
    await db
        .into(db.techniques)
        .insert(
          TechniquesCompanion.insert(
            id: id,
            weaponId: const Value('w-ls'),
            category: 'hau',
            slug: original.toLowerCase(),
            attributionId: const Value('attr-1'),
            contentVersion: 1,
            originalName: Value(original),
            nameVariants: Value('["$original"]'),
            reviewStatus: const Value('unreviewed'),
          ),
        );
    await db
        .into(db.techniqueTranslations)
        .insert(
          TechniqueTranslationsCompanion.insert(
            id: '$id-de',
            techniqueId: id,
            lang: 'de',
            name: modern,
            description: Value('Beschreibung von $modern / $original.'),
            attributionId: const Value('attr-1'),
            contentVersion: 1,
            isAiGenerated: const Value(true),
            reviewStatus: const Value('unreviewed'),
            label: const Value('KI-generiert'),
          ),
        );
    final pid = 'p-$id';
    await db
        .into(db.textPassages)
        .insert(
          TextPassagesCompanion.insert(
            id: pid,
            manuscriptId: 'ms-meyer',
            folioStart: Value(folio),
            sortOrder: int.parse(
              folio.replaceAll(RegExp(r'[^0-9]'), '').padLeft(1, '1'),
            ),
            transcription: Value(passage),
            attributionId: const Value('attr-1'),
            contentVersion: 1,
          ),
        );
  }

  await tech(
    id: 't-zorn',
    original: 'Zornhauw',
    modern: 'Zornhau',
    folio: '1.11r',
    passage: 'Item merck den Zornhauw, der ist ein oberer Hauw vom Tag.',
  );
  await tech(
    id: 't-oberhut',
    original: 'Tag oder Oberhut',
    modern: 'Oberhut',
    folio: '1.6v',
    passage: 'Das ist die hut vom Tag oder die Oberhut.',
  );
  await tech(
    id: 't-kreutz',
    original: 'Kreutzhut',
    modern: 'Kreuzhut',
    folio: '3.4r',
    passage: 'Die Kreutzhut mit dem Rappier oder Degen.',
  );
  await db
      .into(db.masters)
      .insert(
        MastersCompanion.insert(
          id: 'm-talhoffer',
          name: 'Hans Talhoffer',
          nameVariants: const Value('["Hans Thalhofer","Hans Talhofer"]'),
          birth: const Value('fl. 1433–1467'),
          attributionId: const Value('attr-1'),
          contentVersion: 1,
        ),
      );
  await db
      .into(db.chapters)
      .insert(
        ChaptersCompanion.insert(
          id: 'ch-ringen',
          manuscriptId: 'ms-meyer',
          sortOrder: 1,
          slug: 'ringen',
          titleSource: const Value('Ringen'),
          origin: 'source',
          attributionId: 'attr-1',
          contentVersion: 1,
        ),
      );
  await db
      .into(db.chapterTranslations)
      .insert(
        ChapterTranslationsCompanion.insert(
          id: 'ch-ringen-de',
          chapterId: 'ch-ringen',
          lang: 'de',
          title: 'Ringen',
          contentVersion: 1,
        ),
      );
  await db.rebuildFts();
  return db;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'fixture FTS finds zornhau, Oberhut and Kreutzhut with variants',
    () async {
      final db = await _seeded();
      addTearDown(db.close);
      final repo = ContentRepository(db);

      final zorn = await repo.search('zornhau');
      expect(
        zorn.techniques,
        isNotEmpty,
        reason: 'zornhau should hit Zornhauw',
      );
      expect(zorn.techniques.first.title, contains('Zornhauw'));
      expect(zorn.passages, isNotEmpty);
      expect(zorn.passages.first.folio, '1.11r');
      expect(zorn.passages.first.workTitle, contains('Fechtens'));
      expect(zorn.techniques.first.isAiGenerated, isTrue);
      expect(zorn.techniques.first.attribution?.licenseCode, 'CC BY 4.0');

      final hut = await repo.search('Oberhut');
      expect(hut.techniques.any((h) => h.title.contains('Oberhut')), isTrue);
      expect(hut.total, greaterThan(0));

      final kreutz = await repo.search('Kreutzhut');
      expect(
        kreutz.techniques.any((h) => h.title.contains('Kreutzhut')),
        isTrue,
      );

      // u/v variant of hut
      final hutV = await repo.search('oberhvt');
      expect(hutV.total, greaterThan(0));

      final master = await repo.search('Talhoffer');
      expect(
        master.masters,
        isNotEmpty,
        reason: 'master FTS should find Talhoffer',
      );
      expect(master.masters.first.title, contains('Talhoffer'));
      expect(master.masters.first.subtitle, contains('fl. 1433'));

      final chapter = await repo.search('Ringen');
      expect(chapter.chapters.any((h) => h.title.contains('Ringen')), isTrue);
    },
  );

  final config = _loadConfig();
  test(
    'live catalogue search for zornhau / Oberhut / Kreutzhut',
    () async {
      HttpOverrides.global = _AllowHttpOverrides();
      final client = SupabaseClient(
        config!.supabaseUrl,
        config.supabaseAnonKey,
        authOptions: const AuthClientOptions(autoRefreshToken: false),
      );
      final db = HemaDatabase.forExecutor(NativeDatabase.memory());
      addTearDown(db.close);
      final sync = ContentSyncService(database: db, client: client);
      final report = await sync.sync();
      expect(report.error, isNull, reason: report.error);
      await db.rebuildFts();
      final repo = ContentRepository(db);
      final counts = <String, int>{};
      for (final term in [
        'zornhau',
        'Oberhut',
        'Kreutzhut',
        'Talhoffer',
        'Meyer',
      ]) {
        final r = await repo.search(term);
        counts[term] = r.total;
        expect(r.total, greaterThan(0), reason: 'expected hits for $term');
        if (term == 'Talhoffer') {
          expect(r.masters, isNotEmpty, reason: 'Talhoffer should hit masters');
        }
        if (term == 'Meyer') {
          expect(
            r.masters.isNotEmpty || r.works.isNotEmpty,
            isTrue,
            reason: 'Meyer should hit a master or work',
          );
        }
      }
      File('docs/screenshots/search_live_report.json')
        ..parent.createSync(recursive: true)
        ..writeAsStringSync(
          const JsonEncoder.withIndent('  ').convert({
            'counts': counts,
            'content_version': report.remoteVersion,
          }),
        );
    },
    skip: config == null ? 'No env.json / supabase credentials' : false,
    timeout: const Timeout(Duration(minutes: 3)),
  );
}

class _AllowHttpOverrides extends HttpOverrides {}
