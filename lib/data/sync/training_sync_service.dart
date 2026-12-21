import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/sync/content_mapper.dart';
import 'package:hema_app/data/sync/training_account_guard.dart';
import 'package:hema_app/data/sync/training_folder_sync.dart';
import 'package:hema_app/data/sync/training_merge.dart';
import 'package:hema_app/data/sync/training_remote.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Bidirectional sync of the signed-in user's training data.
/// Conflict rule: last-write-wins on [updated_at]. The local UUID is also
/// the remote primary key (client-generated IDs are accepted by Postgres).
class TrainingSyncService {
  TrainingSyncService({
    required HemaDatabase database,
    required SupabaseClient client,
    this.merge = const TrainingMerge(),
    TrainingRemote? remote,
  }) : _db = database,
       _client = client,
       _remote = remote ?? SupabaseTrainingRemote(client);

  final HemaDatabase _db;
  final SupabaseClient _client;
  final TrainingMerge merge;
  final TrainingRemote _remote;

  Future<TrainingSyncReport> sync() async {
    final user = _client.auth.currentUser;
    if (user == null) {
      return const TrainingSyncReport(skippedReason: 'not-logged-in');
    }
    try {
      // C1/S2/B3: the local training data belongs to one account. Another
      // account must neither receive it nor delete it.
      final blocked = await TrainingAccountGuard(
        database: _db,
        remote: _remote,
      ).check(user.id);
      if (blocked != null) {
        return TrainingSyncReport(skippedReason: blocked);
      }
      // Folders and blocks first: sessions reference them (schema v10).
      final folders = await TrainingFolderSync(
        database: _db,
        remote: _remote,
        merge: merge,
      ).sync();
      // H3: read every page; a cut-off list would look like remote deletes.
      final remoteList = await SupabaseTrainingRemote.fetchAllPages(
        (from, to) => _client
            .from('training_sessions')
            .select('*, session_entries(*)')
            .order('id', ascending: true)
            .range(from, to),
      );
      final remoteById = {
        for (final row in remoteList) row['id'] as String: row,
      };

      final localSessions = await _db.select(_db.localTrainingSessions).get();
      final localById = {for (final s in localSessions) s.id: s};

      final ids = {...localById.keys, ...remoteById.keys};
      var uploaded = 0;
      var downloaded = 0;
      var deletedRemote = 0;
      var skipped = 0;
      var entriesUploaded = 0;
      var entriesDownloaded = 0;

      for (final id in ids) {
        final local = localById[id];
        final remote = remoteById[id];
        final decision = merge.session(
          hasLocal: local != null,
          hasRemote: remote != null,
          localUpdated: local?.updatedAt,
          remoteUpdated: ContentMapper.parseTime(remote?['updated_at']),
          pendingRemoteSync: local?.pendingRemoteSync ?? false,
          pendingRemoteDelete: local?.pendingRemoteDelete ?? false,
        );
        switch (decision.action) {
          case MergeAction.upload:
            await _uploadSession(user.id, local!);
            uploaded++;
            entriesUploaded += await _syncEntries(id, localId: local.id);
          case MergeAction.download:
            // H4: skipped when the session was edited during this run.
            if (await _downloadSession(remote!, snapshot: local)) {
              downloaded++;
              entriesDownloaded += await _replaceLocalEntries(id, remote);
            }
          case MergeAction.deleteRemote:
            await _client.from('training_sessions').delete().eq('id', id);
            await (_db.delete(
              _db.localSessionEntries,
            )..where((t) => t.sessionId.equals(id))).go();
            await (_db.delete(
              _db.localTrainingSessions,
            )..where((t) => t.id.equals(id))).go();
            deletedRemote++;
          case MergeAction.deleteLocal:
            // Only the user's own delete ends here (pendingRemoteDelete and
            // the server row is already gone); sessions use the session
            // rule, which never deletes a row for being missing remotely.
            await (_db.delete(
              _db.localSessionEntries,
            )..where((t) => t.sessionId.equals(id))).go();
            await (_db.delete(
              _db.localTrainingSessions,
            )..where((t) => t.id.equals(id))).go();
          case MergeAction.skip:
            skipped++;
            if (local != null) {
              // Keep entries in sync even when the parent timestamp is equal.
              entriesUploaded += await _syncEntries(id, localId: local.id);
            }
        }
      }
      return TrainingSyncReport(
        uploaded: uploaded,
        downloaded: downloaded,
        deletedRemote: deletedRemote,
        skipped: skipped,
        entriesUploaded: entriesUploaded,
        entriesDownloaded: entriesDownloaded,
        foldersUploaded: folders.uploaded + folders.imagesUploaded,
        foldersDownloaded: folders.downloaded + folders.imagesDownloaded,
      );
    } catch (e) {
      return TrainingSyncReport(error: e.toString());
    }
  }

  Future<void> _uploadSession(String userId, LocalTrainingSession local) async {
    final payload = {
      'id': local.id,
      'user_id': userId,
      'title': local.title,
      'started_at': local.startedAt.toUtc().toIso8601String(),
      'ended_at': local.endedAt?.toUtc().toIso8601String(),
      'notes': local.notes,
      'folder_id': local.folderId,
      'created_at': local.createdAt.toUtc().toIso8601String(),
      'updated_at': local.updatedAt.toUtc().toIso8601String(),
    };
    await _client.from('training_sessions').upsert(payload);
    // Re-read server updated_at (trigger may set now() on update).
    final saved = await _client
        .from('training_sessions')
        .select('updated_at')
        .eq('id', local.id)
        .maybeSingle();
    final serverUpdated = ContentMapper.parseTime(saved?['updated_at']);
    // H4: clear the pending flag only if the row is still the uploaded
    // version. A change made while the upload ran stays pending and gets a
    // timestamp after the server's, so the next run uploads it instead of
    // overwriting it with the older server copy.
    await _db.transaction(() async {
      final current = await (_db.select(
        _db.localTrainingSessions,
      )..where((t) => t.id.equals(local.id))).getSingleOrNull();
      if (current == null) return;
      final same = mayOverwrite(current, local);
      await (_db.update(
        _db.localTrainingSessions,
      )..where((t) => t.id.equals(local.id))).write(
        LocalTrainingSessionsCompanion(
          remoteId: Value(local.id),
          pendingRemoteSync: Value(!same && !current.pendingRemoteDelete),
          updatedAt: Value(
            same
                ? (serverUpdated ?? local.updatedAt)
                : laterThan(serverUpdated),
          ),
        ),
      );
    });
  }

  Future<bool> _downloadSession(
    Map<String, dynamic> row, {
    LocalTrainingSession? snapshot,
  }) async {
    final id = row['id'] as String;
    final started =
        ContentMapper.parseTime(row['started_at']) ?? DateTime.now().toUtc();
    final created = ContentMapper.parseTime(row['created_at']) ?? started;
    final updated = ContentMapper.parseTime(row['updated_at']) ?? created;
    return _db.transaction(() async {
      final current = await (_db.select(
        _db.localTrainingSessions,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (!mayOverwrite(current, snapshot)) {
        return false;
      }
      await _db
          .into(_db.localTrainingSessions)
          .insertOnConflictUpdate(
            LocalTrainingSessionsCompanion(
              id: Value(id),
              title: Value((row['title'] as String?) ?? ''),
              startedAt: Value(started),
              endedAt: Value(ContentMapper.parseTime(row['ended_at'])),
              notes: Value(row['notes'] as String?),
              folderId: Value(row['folder_id'] as String?),
              remoteId: Value(id),
              pendingRemoteSync: const Value(false),
              pendingRemoteDelete: const Value(false),
              createdAt: Value(created),
              updatedAt: Value(updated),
            ),
          );
      return true;
    });
  }

  /// Replaces the synced entries of a session with the remote ones. Entries
  /// with unsynced local edits or deletes are kept (H4).
  Future<int> _replaceLocalEntries(
    String sessionId,
    Map<String, dynamic> remoteSession,
  ) async {
    final raw = remoteSession['session_entries'];
    final rows = raw is List
        ? raw.map((e) => Map<String, dynamic>.from(e as Map)).toList()
        : <Map<String, dynamic>>[];
    return _db.transaction(() async {
      final dirty = {
        for (final e
            in await (_db.select(_db.localSessionEntries)..where(
                  (t) =>
                      t.sessionId.equals(sessionId) &
                      (t.pendingRemoteSync.equals(true) |
                          t.pendingRemoteDelete.equals(true)),
                ))
                .get())
          e.id,
      };
      await (_db.delete(_db.localSessionEntries)..where(
            (t) =>
                t.sessionId.equals(sessionId) &
                t.pendingRemoteSync.equals(false) &
                t.pendingRemoteDelete.equals(false),
          ))
          .go();
      var written = 0;
      for (final row in rows) {
        if (dirty.contains(row['id'])) continue;
        await _upsertLocalEntry(row, pending: false);
        written++;
      }
      return written;
    });
  }

  Future<int> _syncEntries(String sessionId, {required String localId}) async {
    final localEntries = await (_db.select(
      _db.localSessionEntries,
    )..where((t) => t.sessionId.equals(sessionId))).get();
    final remoteList = await SupabaseTrainingRemote.fetchAllPages(
      (from, to) => _client
          .from('session_entries')
          .select()
          .eq('session_id', sessionId)
          .order('id', ascending: true)
          .range(from, to),
    );
    final remoteById = {for (final row in remoteList) row['id'] as String: row};
    final localById = {for (final e in localEntries) e.id: e};
    final ids = {...localById.keys, ...remoteById.keys};
    var uploaded = 0;
    for (final id in ids) {
      final local = localById[id];
      final remote = remoteById[id];
      final decision = merge.session(
        hasLocal: local != null,
        hasRemote: remote != null,
        localUpdated: local?.updatedAt,
        remoteUpdated: ContentMapper.parseTime(remote?['updated_at']),
        pendingRemoteSync: local?.pendingRemoteSync ?? false,
        pendingRemoteDelete: local?.pendingRemoteDelete ?? false,
      );
      switch (decision.action) {
        case MergeAction.upload:
          await _uploadEntry(local!);
          uploaded++;
        case MergeAction.download:
          await _db.transaction(() async {
            final current = await (_db.select(
              _db.localSessionEntries,
            )..where((t) => t.id.equals(id))).getSingleOrNull();
            if (!mayOverwrite(current, local)) {
              return;
            }
            await _upsertLocalEntry(remote!, pending: false);
          });
        case MergeAction.deleteRemote:
          await _client.from('session_entries').delete().eq('id', id);
          await (_db.delete(
            _db.localSessionEntries,
          )..where((t) => t.id.equals(id))).go();
        case MergeAction.deleteLocal:
          // The user's own delete (see the session case above).
          await (_db.delete(
            _db.localSessionEntries,
          )..where((t) => t.id.equals(id))).go();
        case MergeAction.skip:
          break;
      }
    }
    return uploaded;
  }

  Future<void> _uploadEntry(LocalSessionEntry entry) async {
    final saved = await _client
        .from('session_entries')
        .upsert({
          'id': entry.id,
          'session_id': entry.sessionId,
          'block_id': entry.blockId,
          'drill_id': entry.drillId,
          'technique_id': entry.techniqueId,
          'duration_seconds': entry.durationSeconds,
          'notes': entry.notes,
          'sort_order': entry.sortOrder,
          'created_at': entry.createdAt.toUtc().toIso8601String(),
          'updated_at': entry.updatedAt.toUtc().toIso8601String(),
        })
        .select('updated_at')
        .maybeSingle();
    // The server stamps updated_at itself on update (trigger).
    final serverUpdated = ContentMapper.parseTime(saved?['updated_at']);
    // H4: an entry changed or deleted during the upload stays pending, with
    // a timestamp after the server's so the next run uploads it.
    await _db.transaction(() async {
      final current = await (_db.select(
        _db.localSessionEntries,
      )..where((t) => t.id.equals(entry.id))).getSingleOrNull();
      if (current == null) return;
      final same = mayOverwrite(current, entry);
      await (_db.update(
        _db.localSessionEntries,
      )..where((t) => t.id.equals(entry.id))).write(
        LocalSessionEntriesCompanion(
          pendingRemoteSync: Value(!same && !current.pendingRemoteDelete),
          updatedAt: Value(
            same
                ? (serverUpdated ?? entry.updatedAt)
                : laterThan(serverUpdated),
          ),
        ),
      );
    });
  }

  Future<void> _upsertLocalEntry(
    Map<String, dynamic> row, {
    required bool pending,
  }) async {
    final created =
        ContentMapper.parseTime(row['created_at']) ?? DateTime.now().toUtc();
    await _db
        .into(_db.localSessionEntries)
        .insertOnConflictUpdate(
          LocalSessionEntriesCompanion(
            id: Value(row['id'] as String),
            sessionId: Value(row['session_id'] as String),
            blockId: Value(row['block_id'] as String?),
            drillId: Value(row['drill_id'] as String?),
            techniqueId: Value(row['technique_id'] as String?),
            durationSeconds: Value(
              row['duration_seconds'] == null
                  ? null
                  : ContentMapper.parseInt(row['duration_seconds']),
            ),
            notes: Value(row['notes'] as String?),
            sortOrder: Value(ContentMapper.parseInt(row['sort_order'])),
            pendingRemoteSync: Value(pending),
            pendingRemoteDelete: const Value(false),
            createdAt: Value(created),
            updatedAt: Value(
              ContentMapper.parseTime(row['updated_at']) ?? created,
            ),
          ),
        );
  }
}
