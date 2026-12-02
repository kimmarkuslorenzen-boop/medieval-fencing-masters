// Live first-start timing probe (DL-12). Opt-in because it downloads the
// whole catalogue: HEMA_TIMING=1 flutter test test/sync_timing_live_test.dart
import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/config/app_config.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/sync/content_sync_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  final enabled =
      Platform.environment['HEMA_TIMING'] == '1' &&
      File('env.json').existsSync();

  test(
    'first sync timing on an empty file database',
    () async {
      final map = jsonDecode(
        File('env.json').readAsStringSync(),
      ) as Map<String, dynamic>;
      final config = AppConfig.fromMap(map);
      final client = SupabaseClient(
        config.supabaseUrl,
        config.supabaseAnonKey,
        authOptions: const AuthClientOptions(autoRefreshToken: false),
      );
      final dir = Directory.systemTemp.createTempSync('hema_timing');
      final file = File('${dir.path}/hema.sqlite');
      final db = HemaDatabase.forExecutor(NativeDatabase(file));
      addTearDown(() async {
        await db.close();
        dir.deleteSync(recursive: true);
      });
      await db.readSyncMeta();

      final service = ContentSyncService(database: db, client: client);
      final sw = Stopwatch()..start();
      int? mastersVisibleMs;
      final report = await service.sync(
        onProgress: (p) {
          if (p.catalogReady && mastersVisibleMs == null) {
            mastersVisibleMs = sw.elapsedMilliseconds;
          }
        },
      );
      final totalMs = sw.elapsedMilliseconds;
      expect(report.error, isNull, reason: report.error);
      final masters = await db.select(db.masters).get();
      expect(masters, isNotEmpty);

      sw.reset();
      await db.rebuildFts();
      final ftsAgainMs = sw.elapsedMilliseconds;

      // ignore: avoid_print
      print(
        'TIMING catalogReady=${mastersVisibleMs}ms total=${totalMs}ms '
        'timings=${service.lastTimings} rebuildFtsAgain=${ftsAgainMs}ms '
        'rows=${report.totalRows} masters=${masters.length}',
      );
    },
    skip: enabled ? false : 'set HEMA_TIMING=1 (live network)',
    timeout: const Timeout(Duration(minutes: 15)),
  );
}
