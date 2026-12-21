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

const _fioreMaster = '476e8c23-fbe2-46d5-8914-67c06509b0d8';
const _fioreManuscript = '229288ec-570c-415e-8448-1cf859aea689';

/// Live check against the public API (read-only): Fiore dei Liberi and its
/// Getty facsimile reach a client, also one that already stood at the
/// content version before the facsimile tables were stamped.
void main() {
  final config = _loadConfig();

  SupabaseClient newClient() => SupabaseClient(
    config!.supabaseUrl,
    config.supabaseAnonKey,
    authOptions: const AuthClientOptions(autoRefreshToken: false),
  );

  test(
    'a fresh client gets Fiore with 92 published Getty folios',
    () async {
      HttpOverrides.global = _AllowHttpOverrides();
      final db = HemaDatabase.forExecutor(NativeDatabase.memory());
      addTearDown(db.close);
      final report = await ContentSyncService(
        database: db,
        client: newClient(),
      ).sync();
      expect(report.error, isNull, reason: report.error);

      expect(
        await (db.select(
          db.masters,
        )..where((t) => t.id.equals(_fioreMaster))).get(),
        hasLength(1),
      );
      final ms = await (db.select(
        db.manuscripts,
      )..where((t) => t.masterId.equals(_fioreMaster))).get();
      // The four original Fiore manuscripts; the catalogue may grow (e.g.
      // MS XXIV San Daniele, added 2026-12-20), so no exact count.
      expect(
        ms.map((m) => m.id),
        containsAll(const [
          _fioreManuscript, // Getty Ms. Ludwig XV 13
          '9ccd54da-8019-40df-a373-5e7882f4ebb3', // Pisani Dossi
          'be783b11-3d3a-4971-ba6f-3b0b0c67dbdb', // BnF Latin 11269
          'd2740f44-c567-4deb-a8f0-76854d1e23b1', // Morgan M.383
        ]),
      );
      final images = await (db.select(
        db.sourceImages,
      )..where((t) => t.workId.equals('fiore_getty_ludwig_xv_13'))).get();
      expect(images, hasLength(92));
      expect(
        images.every((i) => (i.license ?? '').contains('zero/1.0')),
        isTrue,
      );
      expect(
        images.every((i) => (i.attribution ?? '').contains('Getty')),
        isTrue,
      );

      final repo = ContentRepository(db);
      final work = await repo.getWork(_fioreManuscript);
      expect(work!.chapters, hasLength(13));
      expect(work.facsimile!.pageCount, 92);
      final dagger = work.chapters.firstWhere((c) => c.slug == '04-dolch');
      final chapter = await repo.getChapter(dagger.id);
      // 9r-18v (20 leaves, incl. the 12v leaf) and 38r-38v
      expect(chapter!.facsimile!.pages, hasLength(22));
      // Morgan, BnF and Pisani Dossi stay link-only.
      for (final id in ['d2740f44-c567-4deb-a8f0-76854d1e23b1']) {
        expect((await repo.getWork(id))?.facsimile, isNull);
      }
    },
    skip: config == null ? 'env.json missing' : false,
    timeout: const Timeout(Duration(minutes: 3)),
  );

  test(
    'a client at the pre-stamp maximum (157151) still receives the folios',
    () async {
      HttpOverrides.global = _AllowHttpOverrides();
      final db = HemaDatabase.forExecutor(NativeDatabase.memory());
      addTearDown(db.close);
      await db.writeSyncMeta(version: 157151, rowCount: 0);
      final report = await ContentSyncService(
        database: db,
        client: newClient(),
      ).sync();
      expect(report.error, isNull, reason: report.error);
      expect(report.counts['source_images'], greaterThanOrEqualTo(92));
      expect(report.counts['works'], greaterThanOrEqualTo(1));
      expect(
        (await db.select(db.sourceImages).get()).length,
        report.counts['source_images'],
      );
    },
    skip: config == null ? 'env.json missing' : false,
    timeout: const Timeout(Duration(minutes: 3)),
  );
}
