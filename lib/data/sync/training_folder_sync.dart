import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/sync/content_mapper.dart';
import 'package:hema_app/data/sync/training_merge.dart';
import 'package:hema_app/data/sync/training_remote.dart';

/// Syncs folders, blocks, block photos and technique progress, in that
/// order (parents first), last-write-wins on `updated_at`.
class TrainingFolderSync {
  TrainingFolderSync({
    required HemaDatabase database,
    required this.remote,
    this.merge = const TrainingMerge(),
  }) : _db = database;

  final HemaDatabase _db;
  final TrainingRemote remote;
  final TrainingMerge merge;

  static String? _iso(DateTime? d) => d?.toUtc().toIso8601String();
  static DateTime? _t(Object? v) => ContentMapper.parseTime(v);

  Future<TrainingFolder?> _folder(String id) => (_db.select(
    _db.localTrainingFolders,
  )..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<TrainingBlock?> _block(String id) => (_db.select(
    _db.localTrainingBlocks,
  )..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<FolderSyncCounts> sync() async {
    final uid = remote.userId;
    final counts = FolderSyncCounts();
    if (uid == null) return counts;
    await _folders(uid, counts, deletes: false);
    await _blocks(uid, counts);
    await _images(uid, counts);
    // Remote folder deletes last: blocks and subfolders moved out of a
    // deleted folder are uploaded by then, so the remote cascade (and the
    // photo cleanup below) only touches what was really deleted.
    await _folders(uid, counts, deletes: true);
    await _progress(uid, counts);
    return counts;
  }

  // ---------------------------------------------------------------- folders

  Map<String, dynamic> _folderRow(String uid, TrainingFolder f) => {
    'id': f.id,
    'user_id': uid,
    'parent_id': f.parentId,
    'name': f.name,
    'notes': f.notes,
    'origin': f.origin,
    'imported_from': f.importedFrom,
    'imported_at': _iso(f.importedAt),
    'last_used_at': _iso(f.lastUsedAt),
    'created_at': _iso(f.createdAt),
    'updated_at': _iso(f.updatedAt),
  };

  /// True once the remote has been seen without a `parent_id` column (the
  /// hierarchy migration is not applied yet): folders sync flat, the
  /// local nesting is kept.
  bool _remoteLacksParentId = false;

  Future<Map<String, dynamic>?> _upsertFolder(Map<String, dynamic> row) async {
    if (_remoteLacksParentId) {
      return remote.upsert('training_folders', _flat(row));
    }
    try {
      return await remote.upsert('training_folders', row);
    } catch (e) {
      if (!'$e'.contains('parent_id')) rethrow;
      _remoteLacksParentId = true;
      return remote.upsert('training_folders', _flat(row));
    }
  }

  Map<String, dynamic> _flat(Map<String, dynamic> row) =>
      {...row}..remove('parent_id');

  /// Parents before children (a child row references its parent).
  List<String> _parentsFirst(
    Map<String, TrainingFolder> byId,
    Iterable<String> ids,
  ) {
    int depth(String id) {
      var n = 0;
      final seen = {id};
      var p = byId[id]?.parentId;
      while (p != null && byId.containsKey(p) && seen.add(p)) {
        n++;
        p = byId[p]!.parentId;
      }
      return n;
    }

    final list = ids.toList();
    list.sort((a, b) => depth(a).compareTo(depth(b)));
    return list;
  }

  Future<void> _folders(
    String uid,
    FolderSyncCounts c, {
    required bool deletes,
  }) async {
    final remoteRows = await remote.selectAll('training_folders');
    if (remoteRows.isNotEmpty && !remoteRows.first.containsKey('parent_id')) {
      _remoteLacksParentId = true;
    }
    final remoteById = {for (final r in remoteRows) r['id'] as String: r};
    final local = await _db.select(_db.localTrainingFolders).get();
    final localById = {for (final f in local) f.id: f};
    for (final id in _parentsFirst(localById, {
      ...localById.keys,
      ...remoteById.keys,
    })) {
      final l = localById[id];
      final r = remoteById[id];
      final d = merge.record(
        hasLocal: l != null,
        hasRemote: r != null,
        localUpdated: l?.updatedAt,
        remoteUpdated: _t(r?['updated_at']),
        pendingRemoteSync: l?.pendingRemoteSync ?? false,
        pendingRemoteDelete: l?.pendingRemoteDelete ?? false,
        wasSynced: l?.remoteId != null,
      );
      if (deletes != (d.action == MergeAction.deleteRemote)) continue;
      switch (d.action) {
        case MergeAction.upload:
          await _uploadFolder(uid, l!);
          c.uploaded++;
        case MergeAction.download:
          final written = await _db.transaction(() async {
            if (!mayOverwrite(await _folder(id), l)) {
              return false;
            }
            await _db
                .into(_db.localTrainingFolders)
                .insertOnConflictUpdate(
                  LocalTrainingFoldersCompanion.insert(
                    id: id,
                    // Remote without the column: keep the local nesting.
                    parentId: r!.containsKey('parent_id')
                        ? Value(r['parent_id'] as String?)
                        : const Value.absent(),
                    name: (r['name'] as String?) ?? '',
                    notes: Value(r['notes'] as String?),
                    origin: Value((r['origin'] as String?) ?? 'own'),
                    importedFrom: Value(r['imported_from'] as String?),
                    importedAt: Value(_t(r['imported_at'])),
                    lastUsedAt: Value(_t(r['last_used_at'])),
                    remoteId: Value(id),
                    pendingRemoteSync: const Value(false),
                    pendingRemoteDelete: const Value(false),
                    createdAt: _t(r['created_at']) ?? DateTime.now().toUtc(),
                    updatedAt: _t(r['updated_at']) ?? DateTime.now().toUtc(),
                  ),
                );
            return true;
          });
          if (written) c.downloaded++;
        case MergeAction.deleteRemote:
          // Storage objects are not removed by the row cascade.
          final blocks = await remote.selectIn('training_blocks', 'folder_id', [
            id,
          ]);
          final images = await remote.selectIn(
            'training_block_images',
            'block_id',
            [for (final b in blocks) b['id'] as String],
          );
          await remote.removeObjects([
            for (final i in images) i['storage_path'] as String,
          ]);
          await remote.deleteWhere('training_folders', {'id': id});
          await _deleteFolderLocally(id);
          c.deletedRemote++;
        case MergeAction.deleteLocal:
          // Deleted on another device. H4: keep it if it changed here in
          // the meantime or still holds unsynced blocks or subfolders, and
          // upload it again right away (parents come first, so blocks and
          // subfolders uploaded after it find their parent on the server).
          final outcome = await _db.transaction(() async {
            if (!mayOverwrite(await _folder(id), l)) return _Gone.changed;
            // Only for a delete made elsewhere; the user's own delete
            // (pendingRemoteDelete) always goes through.
            if (!l!.pendingRemoteDelete && await _hasUnsyncedContent(id)) {
              return _Gone.keep;
            }
            await _deleteFolderLocally(id);
            return _Gone.deleted;
          });
          if (outcome == _Gone.deleted) c.deletedLocal++;
          if (outcome == _Gone.keep) {
            final kept = await _folder(id);
            if (kept != null) {
              await _uploadFolder(uid, kept);
              c.uploaded++;
            }
          }
        case MergeAction.skip:
          break;
      }
    }
  }

  Future<void> _uploadFolder(String uid, TrainingFolder l) async {
    final id = l.id;
    final saved = await _upsertFolder(_folderRow(uid, l));
    final serverUpdated = _t(saved?['updated_at']);
    // H4: only the uploaded version loses its pending flag.
    await _db.transaction(() async {
      final current = await _folder(id);
      if (current == null) return;
      final same = mayOverwrite(current, l);
      await (_db.update(
        _db.localTrainingFolders,
      )..where((t) => t.id.equals(id))).write(
        LocalTrainingFoldersCompanion(
          remoteId: Value(id),
          pendingRemoteSync: Value(!same && !current.pendingRemoteDelete),
          updatedAt: Value(
            same ? (serverUpdated ?? l.updatedAt) : laterThan(serverUpdated),
          ),
        ),
      );
    });
  }

  /// Blocks or subfolders anywhere below [folderId] with local changes
  /// the server has not seen yet. The whole chain of parents above such
  /// work is kept, so a kept folder never points to a deleted parent.
  Future<bool> _hasUnsyncedContent(String folderId) async {
    final seen = <String>{};
    final queue = [folderId];
    while (queue.isNotEmpty) {
      final id = queue.removeLast();
      if (!seen.add(id)) continue;
      final dirtyBlocks =
          await (_db.select(_db.localTrainingBlocks)..where(
                (t) =>
                    t.folderId.equals(id) &
                    (t.pendingRemoteSync.equals(true) | t.remoteId.isNull()),
              ))
              .get();
      if (dirtyBlocks.isNotEmpty) return true;
      final children = await (_db.select(
        _db.localTrainingFolders,
      )..where((t) => t.parentId.equals(id))).get();
      for (final child in children) {
        if (child.pendingRemoteDelete) continue;
        if (child.pendingRemoteSync || child.remoteId == null) return true;
        queue.add(child.id);
      }
    }
    return false;
  }

  Future<void> _deleteFolderLocally(String id) async {
    final blocks = await (_db.select(
      _db.localTrainingBlocks,
    )..where((t) => t.folderId.equals(id))).get();
    if (blocks.isNotEmpty) {
      await (_db.delete(
        _db.localTrainingBlockImages,
      )..where((t) => t.blockId.isIn(blocks.map((b) => b.id)))).go();
    }
    await (_db.delete(
      _db.localTrainingBlocks,
    )..where((t) => t.folderId.equals(id))).go();
    await (_db.delete(
      _db.localTrainingFolders,
    )..where((t) => t.id.equals(id))).go();
  }

  // ----------------------------------------------------------------- blocks

  Map<String, dynamic> _blockRow(String uid, TrainingBlock b) => {
    'id': b.id,
    'user_id': uid,
    'folder_id': b.folderId,
    'position': b.position,
    'technique_id': b.techniqueId,
    'technique_origin': b.techniqueOrigin,
    'passage_id': b.passageId,
    'technique_slug': b.techniqueSlug,
    'technique_name': b.techniqueName,
    'technique_original_name': b.techniqueOriginalName,
    'master_name': b.masterName,
    'chapter_title': b.chapterTitle,
    'work_title': b.workTitle,
    'folio': b.folio,
    'source_name': b.sourceName,
    'source_url': b.sourceUrl,
    'source_author': b.sourceAuthor,
    'license_code': b.licenseCode,
    'license_url': b.licenseUrl,
    'lang': b.lang,
    'is_ai_generated': b.isAiGenerated,
    'note': b.note,
    'created_at': _iso(b.createdAt),
    'updated_at': _iso(b.updatedAt),
  };

  LocalTrainingBlocksCompanion _blockFromRow(Map<String, dynamic> r) =>
      LocalTrainingBlocksCompanion.insert(
        id: r['id'] as String,
        folderId: r['folder_id'] as String,
        position: Value(ContentMapper.parseInt(r['position'])),
        techniqueId: Value(r['technique_id'] as String?),
        techniqueOrigin: Value((r['technique_origin'] as String?) ?? 'none'),
        passageId: Value(r['passage_id'] as String?),
        techniqueSlug: Value(r['technique_slug'] as String?),
        techniqueName: Value(r['technique_name'] as String?),
        techniqueOriginalName: Value(r['technique_original_name'] as String?),
        masterName: Value(r['master_name'] as String?),
        chapterTitle: Value(r['chapter_title'] as String?),
        workTitle: Value(r['work_title'] as String?),
        folio: Value(r['folio'] as String?),
        sourceName: Value(r['source_name'] as String?),
        sourceUrl: Value(r['source_url'] as String?),
        sourceAuthor: Value(r['source_author'] as String?),
        licenseCode: Value(r['license_code'] as String?),
        licenseUrl: Value(r['license_url'] as String?),
        lang: Value(r['lang'] as String?),
        isAiGenerated: Value(r['is_ai_generated'] == true),
        note: Value(r['note'] as String?),
        remoteId: Value(r['id'] as String),
        pendingRemoteSync: const Value(false),
        pendingRemoteDelete: const Value(false),
        createdAt: _t(r['created_at']) ?? DateTime.now().toUtc(),
        updatedAt: _t(r['updated_at']) ?? DateTime.now().toUtc(),
      );

  Future<void> _blocks(String uid, FolderSyncCounts c) async {
    final remoteRows = await remote.selectAll('training_blocks');
    final remoteById = {for (final r in remoteRows) r['id'] as String: r};
    final local = await _db.select(_db.localTrainingBlocks).get();
    final localById = {for (final b in local) b.id: b};
    final folderIds = {
      for (final f in await _db.select(_db.localTrainingFolders).get())
        if (!f.pendingRemoteDelete) f.id,
    };
    for (final id in {...localById.keys, ...remoteById.keys}) {
      final l = localById[id];
      final r = remoteById[id];
      final d = merge.record(
        hasLocal: l != null,
        hasRemote: r != null,
        localUpdated: l?.updatedAt,
        remoteUpdated: _t(r?['updated_at']),
        pendingRemoteSync: l?.pendingRemoteSync ?? false,
        pendingRemoteDelete: l?.pendingRemoteDelete ?? false,
        wasSynced: l?.remoteId != null,
      );
      switch (d.action) {
        case MergeAction.upload:
          if (!folderIds.contains(l!.folderId)) break;
          final saved = await remote.upsert(
            'training_blocks',
            _blockRow(uid, l),
          );
          final serverUpdated = _t(saved?['updated_at']);
          // H4: only the uploaded version loses its pending flag.
          await _db.transaction(() async {
            final current = await _block(id);
            if (current == null) return;
            final same = mayOverwrite(current, l);
            await (_db.update(
              _db.localTrainingBlocks,
            )..where((t) => t.id.equals(id))).write(
              LocalTrainingBlocksCompanion(
                remoteId: Value(id),
                pendingRemoteSync: Value(!same && !current.pendingRemoteDelete),
                updatedAt: Value(
                  same
                      ? (serverUpdated ?? l.updatedAt)
                      : laterThan(serverUpdated),
                ),
              ),
            );
          });
          c.uploaded++;
        case MergeAction.download:
          if (!folderIds.contains(r!['folder_id'])) break;
          final written = await _db.transaction(() async {
            if (!mayOverwrite(await _block(id), l)) {
              return false;
            }
            await _db
                .into(_db.localTrainingBlocks)
                .insertOnConflictUpdate(_blockFromRow(r));
            return true;
          });
          if (written) c.downloaded++;
        case MergeAction.deleteRemote:
          final images = await remote.selectIn(
            'training_block_images',
            'block_id',
            [id],
          );
          await remote.removeObjects([
            for (final i in images) i['storage_path'] as String,
          ]);
          await remote.deleteWhere('training_blocks', {'id': id});
          await _deleteBlockLocally(id);
          c.deletedRemote++;
        case MergeAction.deleteLocal:
          // H4: a block edited during this run is kept (and re-uploaded).
          final deleted = await _db.transaction(() async {
            if (!mayOverwrite(await _block(id), l)) {
              return false;
            }
            await _deleteBlockLocally(id);
            return true;
          });
          if (deleted) c.deletedLocal++;
        case MergeAction.skip:
          break;
      }
    }
  }

  Future<void> _deleteBlockLocally(String id) async {
    await (_db.delete(
      _db.localTrainingBlockImages,
    )..where((t) => t.blockId.equals(id))).go();
    await (_db.delete(
      _db.localTrainingBlocks,
    )..where((t) => t.id.equals(id))).go();
  }

  // ----------------------------------------------------------- block photos

  Future<void> _images(String uid, FolderSyncCounts c) async {
    // Local first, remote second: a picture that is marked as uploaded in
    // the local snapshot is then guaranteed to be in the remote snapshot.
    // (The other order deleted a freshly uploaded picture locally.)
    final local = await _db.select(_db.localTrainingBlockImages).get();
    final localById = {for (final i in local) i.id: i};
    final remoteRows = await remote.selectAll('training_block_images');
    final remoteById = {for (final r in remoteRows) r['id'] as String: r};
    final syncedBlocks = {
      for (final b in await _db.select(_db.localTrainingBlocks).get())
        if (b.remoteId != null && !b.pendingRemoteDelete) b.id,
    };
    for (final id in {...localById.keys, ...remoteById.keys}) {
      final l = localById[id];
      final r = remoteById[id];
      if (l != null && l.pendingRemoteDelete) {
        if (r != null) {
          await remote.removeObjects([r['storage_path'] as String]);
          await remote.deleteWhere('training_block_images', {'id': id});
        }
        await (_db.delete(
          _db.localTrainingBlockImages,
        )..where((t) => t.id.equals(id))).go();
        c.deletedRemote++;
      } else if (l != null && r == null) {
        if (l.remoteId != null && !l.pendingRemoteSync) {
          // Deleted on another device. Re-read: never drop a picture that
          // changed locally while this run was talking to the server.
          final fresh = await (_db.select(
            _db.localTrainingBlockImages,
          )..where((t) => t.id.equals(id))).getSingleOrNull();
          if (fresh == null || fresh.pendingRemoteSync) continue;
          await (_db.delete(
            _db.localTrainingBlockImages,
          )..where((t) => t.id.equals(id))).go();
          c.deletedLocal++;
          continue;
        }
        if (!syncedBlocks.contains(l.blockId)) continue; // parent first
        final ext = l.mimeType == 'image/png' ? 'png' : 'jpg';
        final path = '$uid/${l.blockId}/${l.id}.$ext';
        await remote.uploadObject(path, l.bytes, l.mimeType);
        await remote.upsert('training_block_images', {
          'id': l.id,
          'user_id': uid,
          'block_id': l.blockId,
          'storage_path': path,
          'mime_type': l.mimeType,
          'sort_order': l.sortOrder,
          'created_at': _iso(l.createdAt),
          'updated_at': _iso(l.updatedAt),
        });
        // Deleted by the user while the upload ran: take it back off the
        // server instead of letting it come back as a "new" picture.
        final after = await (_db.select(
          _db.localTrainingBlockImages,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (after == null) {
          await remote.removeObjects([path]);
          await remote.deleteWhere('training_block_images', {'id': id});
          continue;
        }
        await (_db.update(
          _db.localTrainingBlockImages,
        )..where((t) => t.id.equals(id))).write(
          LocalTrainingBlockImagesCompanion(
            storagePath: Value(path),
            remoteId: Value(id),
            pendingRemoteSync: Value(after.updatedAt.isAfter(l.updatedAt)),
          ),
        );
        c.imagesUploaded++;
      } else if (l != null && r != null && l.pendingRemoteSync) {
        // Edited locally (a pose was changed): upload the new bytes.
        final ext = l.mimeType == 'image/png' ? 'png' : 'jpg';
        final path =
            (r['storage_path'] as String?) ?? '$uid/${l.blockId}/${l.id}.$ext';
        await remote.uploadObject(path, l.bytes, l.mimeType);
        await remote.upsert('training_block_images', {
          'id': l.id,
          'user_id': uid,
          'block_id': l.blockId,
          'storage_path': path,
          'mime_type': l.mimeType,
          'sort_order': l.sortOrder,
          'created_at': _iso(l.createdAt),
          'updated_at': _iso(l.updatedAt),
        });
        await (_db.update(_db.localTrainingBlockImages)
              ..where((t) => t.id.equals(id) & t.updatedAt.equals(l.updatedAt)))
            .write(
              LocalTrainingBlockImagesCompanion(
                storagePath: Value(path),
                remoteId: Value(id),
                pendingRemoteSync: const Value(false),
              ),
            );
        c.imagesUploaded++;
      } else if (l == null && r != null) {
        final blockId = r['block_id'] as String;
        final hasBlock = await (_db.select(
          _db.localTrainingBlocks,
        )..where((t) => t.id.equals(blockId))).getSingleOrNull();
        if (hasBlock == null) continue;
        final path = r['storage_path'] as String;
        final bytes = await remote.downloadObject(path);
        await _db
            .into(_db.localTrainingBlockImages)
            .insertOnConflictUpdate(
              LocalTrainingBlockImagesCompanion.insert(
                id: id,
                blockId: blockId,
                bytes: bytes,
                mimeType: Value((r['mime_type'] as String?) ?? 'image/jpeg'),
                sortOrder: Value(ContentMapper.parseInt(r['sort_order'])),
                storagePath: Value(path),
                remoteId: Value(id),
                pendingRemoteSync: const Value(false),
                createdAt: _t(r['created_at']) ?? DateTime.now().toUtc(),
                updatedAt: _t(r['updated_at']) ?? DateTime.now().toUtc(),
              ),
            );
        c.imagesDownloaded++;
      }
    }
  }

  // --------------------------------------------------------------- progress

  Future<void> _progress(String uid, FolderSyncCounts c) async {
    final remoteRows = await remote.selectAll('technique_progress');
    final remoteById = {
      for (final r in remoteRows) r['technique_id'] as String: r,
    };
    final local = await _db.select(_db.localTechniqueProgress).get();
    final localById = {for (final p in local) p.techniqueId: p};
    for (final id in {...localById.keys, ...remoteById.keys}) {
      final l = localById[id];
      final r = remoteById[id];
      final d = merge.session(
        hasLocal: l != null,
        hasRemote: r != null,
        localUpdated: l?.updatedAt,
        remoteUpdated: _t(r?['updated_at']),
        pendingRemoteSync: l?.pendingRemoteSync ?? false,
      );
      if (d.action == MergeAction.upload) {
        final saved = await remote.upsert('technique_progress', {
          'user_id': uid,
          'technique_id': id,
          'last_trained_at': _iso(l!.lastTrainedAt),
          'times_trained': l.timesTrained,
          'updated_at': _iso(l.updatedAt),
        }, onConflict: 'user_id,technique_id');
        final serverUpdated = _t(saved?['updated_at']);
        // H4: a progress row changed during the upload stays pending.
        await _db.transaction(() async {
          final current = await (_db.select(
            _db.localTechniqueProgress,
          )..where((t) => t.techniqueId.equals(id))).getSingleOrNull();
          if (current == null) return;
          final same = mayOverwrite(current, l);
          await (_db.update(
            _db.localTechniqueProgress,
          )..where((t) => t.techniqueId.equals(id))).write(
            LocalTechniqueProgressCompanion(
              pendingRemoteSync: Value(!same),
              updatedAt: Value(
                same
                    ? (serverUpdated ?? l.updatedAt)
                    : laterThan(serverUpdated),
              ),
            ),
          );
        });
        c.uploaded++;
      } else if (d.action == MergeAction.download) {
        final written = await _db.transaction(() async {
          final current = await (_db.select(
            _db.localTechniqueProgress,
          )..where((t) => t.techniqueId.equals(id))).getSingleOrNull();
          if (!mayOverwrite(current, l)) return false;
          await _db
              .into(_db.localTechniqueProgress)
              .insertOnConflictUpdate(
                LocalTechniqueProgressCompanion.insert(
                  techniqueId: id,
                  lastTrainedAt: Value(_t(r!['last_trained_at'])),
                  timesTrained: Value(
                    ContentMapper.parseInt(r['times_trained']),
                  ),
                  pendingRemoteSync: const Value(false),
                  updatedAt: _t(r['updated_at']) ?? DateTime.now().toUtc(),
                ),
              );
          return true;
        });
        if (written) c.downloaded++;
      }
    }
  }
}

/// What happened to a folder that was deleted on another device.
enum _Gone { changed, keep, deleted }
