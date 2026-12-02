import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/repositories/content_repository.dart';
import 'package:hema_app/data/sync/training_sync_service.dart';
import 'package:supabase/supabase.dart';
import 'package:uuid/uuid.dart';

Map<String, dynamic>? _loadCreds() {
  for (final path in [
    '/tmp/hema_auth_test.json',
    '${Directory.systemTemp.path}/hema_auth_test.json',
  ]) {
    final file = File(path);
    if (file.existsSync()) {
      return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    }
  }
  return null;
}

class _AllowHttpOverrides extends HttpOverrides {}

void main() {
  final creds = _loadCreds();

  test(
    'training upload, download and owner-only RLS',
    () async {
      HttpOverrides.global = _AllowHttpOverrides();
      final url = creds!['SUPABASE_URL'] as String;
      final anon = creds['SUPABASE_ANON_KEY'] as String;
      final userA = creds['user_a'] as Map<String, dynamic>;
      final userB = creds['user_b'] as Map<String, dynamic>;

      final clientA = SupabaseClient(
        url,
        anon,
        authOptions: const AuthClientOptions(autoRefreshToken: false),
      );
      final clientB = SupabaseClient(
        url,
        anon,
        authOptions: const AuthClientOptions(autoRefreshToken: false),
      );
      addTearDown(() async {
        await clientA.auth.signOut();
        await clientB.auth.signOut();
        clientA.dispose();
        clientB.dispose();
      });

      final loginA = await clientA.auth.signInWithPassword(
        email: userA['email'] as String,
        password: userA['password'] as String,
      );
      expect(loginA.user, isNotNull);
      expect(loginA.session, isNotNull);

      final dbA = HemaDatabase.forExecutor(NativeDatabase.memory());
      addTearDown(dbA.close);
      final repoA = ContentRepository(dbA);
      final sessionId = const Uuid().v4();
      await repoA.addTrainingSession(
        id: sessionId,
        title: 'Live-Sync-Einheit',
        startedAt: DateTime.now().toUtc(),
        notes: 'nur für den Live-Test',
      );

      final syncA = TrainingSyncService(database: dbA, client: clientA);
      final up = await syncA.sync();
      expect(up.error, isNull, reason: up.error);
      expect(up.uploaded, greaterThanOrEqualTo(1));

      // Fresh local database, same user: must download the session.
      final dbA2 = HemaDatabase.forExecutor(NativeDatabase.memory());
      addTearDown(dbA2.close);
      final down = await TrainingSyncService(
        database: dbA2,
        client: clientA,
      ).sync();
      expect(down.error, isNull, reason: down.error);
      expect(down.downloaded, greaterThanOrEqualTo(1));
      final local = await ContentRepository(dbA2).listVisibleTrainingSessions();
      expect(
        local.any((s) => s.id == sessionId && s.title == 'Live-Sync-Einheit'),
        isTrue,
      );

      // User B must not see A's sessions (RLS).
      final loginB = await clientB.auth.signInWithPassword(
        email: userB['email'] as String,
        password: userB['password'] as String,
      );
      expect(loginB.user, isNotNull);
      final visibleToB = await clientB.from('training_sessions').select();
      expect(visibleToB, isEmpty);
      final direct = await clientB
          .from('training_sessions')
          .select()
          .eq('id', sessionId);
      expect(direct, isEmpty);

      // B cannot insert a row under A's user_id.
      var rlsWriteBlocked = false;
      try {
        await clientB.from('training_sessions').insert({
          'id': const Uuid().v4(),
          'user_id': userA['id'],
          'title': 'should-fail',
          'started_at': DateTime.now().toUtc().toIso8601String(),
        });
      } catch (_) {
        rlsWriteBlocked = true;
      }
      expect(rlsWriteBlocked, isTrue);

      File('docs/screenshots/auth_sync_live_report.json')
        ..parent.createSync(recursive: true)
        ..writeAsStringSync(
          const JsonEncoder.withIndent('  ').convert({
            'uploaded': up.uploaded,
            'downloaded': down.downloaded,
            'foreign_user_visible_rows': (visibleToB as List).length,
            'foreign_user_direct_lookup': (direct as List).length,
            'rls_write_blocked': rlsWriteBlocked,
          }),
        );
    },
    skip: creds == null ? 'No /tmp/hema_auth_test.json' : false,
    timeout: const Timeout(Duration(minutes: 3)),
  );
}
