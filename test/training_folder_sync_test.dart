import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/sync/training_folder_sync.dart';
import 'package:hema_app/data/sync/training_merge.dart';
import 'package:hema_app/data/sync/training_remote.dart';
import 'package:hema_app/data/training/training_repository.dart';

import 'support/training_seed.dart';

/// In-memory stand-in for Supabase with the same cascade rules as the
/// migration (folder -> blocks -> photo rows; objects are separate).
class FakeRemote implements TrainingRemote {
  FakeRemote(this.userId);

  @override
  final String? userId;
  final tables = <String, Map<String, Map<String, dynamic>>>{
    'training_folders': {},
    'training_blocks': {},
    'training_block_images': {},
    'technique_progress': {},
  };
  final objects = <String, Uint8List>{};

  /// false = the hierarchy migration is not applied on the server yet.
  bool hasParentIdColumn = true;

  String _key(String table, Map<String, dynamic> row) =>
      table == 'technique_progress'
      ? '${row['user_id']}|${row['technique_id']}'
      : row['id'] as String;

  @override
  Future<List<Map<String, dynamic>>> selectAll(String table) async => [
    for (final r in tables[table]!.values)
      Map.of(r)..remove(!hasParentIdColumn ? 'parent_id' : '_'),
  ];

  @override
  Future<List<Map<String, dynamic>>> selectIn(
    String table,
    String column,
    List<String> values,
  ) async => [
    for (final r in tables[table]!.values)
      if (values.contains(r[column])) Map.of(r),
  ];

  @override
  Future<Map<String, dynamic>?> upsert(
    String table,
    Map<String, dynamic> row, {
    String? onConflict,
  }) async {
    if (table == 'training_folders') {
      if (!hasParentIdColumn && row.containsKey('parent_id')) {
        throw Exception(
          "Could not find the 'parent_id' column of 'training_folders'",
        );
      }
      final p = row['parent_id'];
      // Same as the FK parent_id -> training_folders(id).
      if (p != null && !tables[table]!.containsKey(p)) {
        throw Exception('foreign key violation: parent_id $p');
      }
    }
    tables[table]![_key(table, row)] = Map.of(row);
    return Map.of(row);
  }

  @override
  Future<void> deleteWhere(String table, Map<String, String> match) async {
    final ids = [
      for (final e in tables[table]!.entries)
        if (match.entries.every((m) => e.value[m.key] == m.value)) e.key,
    ];
    for (final id in ids) {
      tables[table]!.remove(id);
      if (table == 'training_folders') {
        // on delete set null
        for (final r in tables[table]!.values) {
          if (r['parent_id'] == id) r['parent_id'] = null;
        }
        await deleteWhere('training_blocks', {'folder_id': id});
      }
      if (table == 'training_blocks') {
        await deleteWhere('training_block_images', {'block_id': id});
      }
    }
  }

  @override
  Future<void> uploadObject(
    String path,
    Uint8List bytes,
    String mimeType,
  ) async {
    objects[path] = bytes;
  }

  @override
  Future<Uint8List> downloadObject(String path) async => objects[path]!;

  @override
  Future<void> removeObjects(List<String> paths) async {
    paths.forEach(objects.remove);
  }
}

void main() {
  late HemaDatabase a;
  late HemaDatabase b;
  late FakeRemote remote;

  setUp(() async {
    a = HemaDatabase.forExecutor(NativeDatabase.memory());
    b = HemaDatabase.forExecutor(NativeDatabase.memory());
    await seedTrainingCatalog(a);
    await seedTrainingCatalog(b);
    remote = FakeRemote('user-1');
  });
  tearDown(() async {
    await a.close();
    await b.close();
  });

  Future<FolderSyncCounts> sync(HemaDatabase db) =>
      TrainingFolderSync(database: db, remote: remote).sync();

  test('folders, blocks, photos and progress travel between devices; '
      'last write wins; deletes propagate', () async {
    final ra = TrainingRepository(a);
    final rb = TrainingRepository(b);
    final f = await ra.createFolder('Montag');
    final snap = (await ra.snapshotForTechnique('t1'))!;
    final ids = await ra.addTechniqueBlocks(f.id, [snap, snap]);
    final free = await ra.addFreeBlock(f.id, note: 'Aufwärmen');
    await ra.addBlockImage(free, Uint8List.fromList([7, 7, 7]));
    final sid = await ra.startSession(f.id);
    await ra.finishSession(sid, doneTechniqueIds: ['t1']);

    final up = await sync(a);
    expect(up.uploaded, 1 + 3 + 1); // folder, 3 blocks, progress
    expect(up.imagesUploaded, 1);
    expect(remote.objects.keys.single, startsWith('user-1/$free/'));

    final down = await sync(b);
    expect(down.downloaded, 5);
    expect(down.imagesDownloaded, 1);
    final onB = (await rb.getFolderDetail(f.id))!;
    expect(onB.blocks.map((x) => x.block.techniqueName ?? x.block.note), [
      'Zornhau',
      'Zornhau',
      'Aufwärmen',
    ]);
    expect(onB.blocks.last.images.single.bytes, [7, 7, 7]);
    expect((await rb.progressFor('t1'))!.timesTrained, 1);

    // B edits a note later -> A downloads it.
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    await rb.updateBlockNote(ids.first, 'langsam');
    await sync(b);
    await sync(a);
    expect((await ra.getBlock(ids.first))!.block.note, 'langsam');

    // A deletes one block instance -> gone on B, the twin stays.
    await ra.deleteBlock(ids.last);
    await sync(a);
    await sync(b);
    expect((await rb.listBlocks(f.id)).map((x) => x.block.id), [
      ids.first,
      free,
    ]);

    // B deletes the folder -> photo object removed, A drops it locally.
    await rb.deleteFolder(f.id);
    await sync(b);
    expect(remote.tables['training_folders'], isEmpty);
    expect(remote.tables['training_blocks'], isEmpty);
    expect(remote.objects, isEmpty);
    await sync(a);
    expect(await ra.getFolderDetail(f.id), isNull);
    expect(await ra.listFolders(), isEmpty);
    // Progress and catalog stay.
    expect((await ra.progressFor('t1'))!.timesTrained, 1);
  });

  test('offline edits stay pending until a signed-in sync', () async {
    final ra = TrainingRepository(a);
    final f = await ra.createFolder('Offline');
    final noUser = FakeRemote(null);
    final c = await TrainingFolderSync(database: a, remote: noUser).sync();
    expect(c.total, 0);
    expect((await ra.getFolder(f.id))!.pendingRemoteSync, isTrue);
    await sync(a);
    expect((await ra.getFolder(f.id))!.pendingRemoteSync, isFalse);
  });

  test('nested folders and block order travel; parents upload first', () async {
    final ra = TrainingRepository(a);
    final rb = TrainingRepository(b);
    // Created child-first on purpose is impossible; the deepest folder is
    // simply the newest, the upload order must still be parents first.
    final root = await ra.createFolder('Prüfung');
    final lang = await ra.createFolder('Langes Schwert', parentId: root.id);
    final zwei = await ra.createFolder('Zweihand', parentId: lang.id);
    final snap = (await ra.snapshotForTechnique('t1'))!;
    final snap2 = (await ra.snapshotForTechnique('t2'))!;
    final ids = await ra.addTechniqueBlocks(lang.id, [snap, snap2]);
    await ra.reorderBlocks(lang.id, [ids.last, ids.first]);
    await sync(a);
    expect(remote.tables['training_folders']![zwei.id]!['parent_id'], lang.id);

    await sync(b);
    final onB = (await rb.getFolderDetail(root.id))!;
    expect(onB.subfolders.single.folder.name, 'Langes Schwert');
    expect(onB.nested.map((g) => g.path), ['Langes Schwert']);
    expect(onB.nested.single.blocks.map((x) => x.block.id), [
      ids.last,
      ids.first,
    ]);
    expect((await rb.getFolder(zwei.id))!.parentId, lang.id);

    // B moves a folder to the top level -> A follows.
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    await rb.moveFolder(zwei.id, null);
    await sync(b);
    await sync(a);
    expect((await ra.getFolder(zwei.id))!.parentId, isNull);
  });

  test('delete keeping contents: moved blocks survive the remote delete, '
      'their photo objects stay', () async {
    final ra = TrainingRepository(a);
    final root = await ra.createFolder('Prüfung');
    final sub = await ra.createFolder('Unter', parentId: root.id);
    final free = await ra.addFreeBlock(sub.id, note: 'Aufwärmen');
    await ra.addBlockImage(free, Uint8List.fromList([9, 9]));
    await sync(a); // everything is on the server now
    expect(remote.objects, hasLength(1));

    await ra.deleteFolderKeepContents(sub.id);
    await sync(a);
    expect(remote.tables['training_folders']!.containsKey(sub.id), isFalse);
    expect(remote.tables['training_blocks']![free]!['folder_id'], root.id);
    expect(remote.objects, hasLength(1), reason: 'photo is not removed');

    await sync(b);
    expect(
      (await TrainingRepository(b).listBlocks(root.id)).single.block.id,
      free,
    );
    // The photo row survived the cascade as well.
    expect(remote.tables['training_block_images'], hasLength(1));
  });

  test('delete everything removes subfolders and blocks remotely', () async {
    final ra = TrainingRepository(a);
    final root = await ra.createFolder('Prüfung');
    final sub = await ra.createFolder('Unter', parentId: root.id);
    await ra.addFreeBlock(sub.id);
    await sync(a);
    await ra.deleteFolder(root.id);
    await sync(a);
    expect(remote.tables['training_folders'], isEmpty);
    expect(remote.tables['training_blocks'], isEmpty);
    await sync(b);
    expect(await TrainingRepository(b).listFolders(), isEmpty);
  });

  test('server without parent_id column: sync works flat, local nesting '
      'is kept', () async {
    remote.hasParentIdColumn = false;
    final ra = TrainingRepository(a);
    final root = await ra.createFolder('Prüfung');
    final sub = await ra.createFolder('Unter', parentId: root.id);
    await ra.addFreeBlock(sub.id);
    await sync(a);
    expect(remote.tables['training_folders'], hasLength(2));
    expect((await ra.getFolder(sub.id))!.pendingRemoteSync, isFalse);

    // A remote edit of the folder name must not reset the local parent.
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    remote.tables['training_folders']![sub.id]!['name'] = 'Unter 2';
    remote.tables['training_folders']![sub.id]!['updated_at'] = DateTime.now()
        .toUtc()
        .add(const Duration(seconds: 5))
        .toIso8601String();
    await sync(a);
    final local = (await ra.getFolder(sub.id))!;
    expect(local.name, 'Unter 2');
    expect(local.parentId, root.id);
  });

  test('merge.record: synced row missing remotely is removed locally', () {
    const m = TrainingMerge();
    expect(
      m.record(hasLocal: true, hasRemote: false, wasSynced: true).action,
      MergeAction.deleteLocal,
    );
    expect(
      m.record(hasLocal: true, hasRemote: false, wasSynced: false).action,
      MergeAction.upload,
    );
    expect(
      m
          .record(
            hasLocal: true,
            hasRemote: false,
            wasSynced: true,
            pendingRemoteSync: true,
          )
          .action,
      MergeAction.upload,
    );
  });
}
