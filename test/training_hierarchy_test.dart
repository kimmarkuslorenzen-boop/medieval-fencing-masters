import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import 'support/training_seed.dart';

void main() {
  late HemaDatabase db;
  late TrainingRepository repo;

  setUp(() async {
    db = HemaDatabase.forExecutor(NativeDatabase.memory());
    repo = TrainingRepository(db);
    await seedTrainingCatalog(db);
  });
  tearDown(() => db.close());

  Future<String> technique(String folderId, String id) async =>
      (await repo.addTechniqueBlocks(folderId, [
        (await repo.snapshotForTechnique(id))!,
      ])).single;

  /// Prüfung (Zornhau) > Langes Schwert (Krumphau, free) > Zweihand (Unterhau)
  ///                   > Ringen (empty)
  Future<Map<String, String>> tree() async {
    final root = await repo.createFolder('Prüfung');
    final lang = await repo.createFolder('Langes Schwert', parentId: root.id);
    final zwei = await repo.createFolder('Zweihand', parentId: lang.id);
    final ringen = await repo.createFolder('Ringen', parentId: root.id);
    await technique(root.id, 't1');
    await technique(lang.id, 't2');
    await repo.addFreeBlock(lang.id, note: 'Aufwärmen');
    await technique(zwei.id, 't3');
    return {
      'root': root.id,
      'lang': lang.id,
      'zwei': zwei.id,
      'ringen': ringen.id,
    };
  }

  test('summaries: own and total counts, subfolders and path label', () async {
    final t = await tree();
    final byId = {for (final f in await repo.listFolders()) f.folder.id: f};
    final root = byId[t['root']]!;
    expect(root.blockCount, 1);
    expect(root.totalBlockCount, 4);
    expect(root.subfolderCount, 2);
    expect(root.path, 'Prüfung');
    expect(byId[t['lang']]!.totalBlockCount, 3);
    expect(byId[t['zwei']]!.path, 'Prüfung › Langes Schwert › Zweihand');
    expect(byId[t['ringen']]!.totalBlockCount, 0);
  });

  test('parent detail lists subfolders and groups nested blocks', () async {
    final t = await tree();
    final d = (await repo.getFolderDetail(t['root']!))!;
    expect(d.blocks, hasLength(1));
    expect(d.subfolders.map((f) => f.folder.name).toSet(), {
      'Langes Schwert',
      'Ringen',
    });
    // Only folders with blocks, depth first, paths relative to the parent.
    expect(d.nested.map((g) => g.path), [
      'Langes Schwert',
      'Langes Schwert › Zweihand',
    ]);
    expect(d.nested.first.blocks, hasLength(2));
    expect(d.nested.last.blocks.single.block.techniqueName, 'Unterhau');
    // A leaf shows its parent path.
    expect(
      (await repo.getFolderDetail(t['zwei']!))!.pathLabel,
      'Prüfung › Langes Schwert › Zweihand',
    );
    // Overview: all blocks grouped by full path.
    final all = await repo.listAllBlocksGrouped();
    expect(all.map((g) => g.path), [
      'Prüfung',
      'Prüfung › Langes Schwert',
      'Prüfung › Langes Schwert › Zweihand',
    ]);
  });

  test(
    'block order: drag, up/down and move to another folder persist',
    () async {
      final f = await repo.createFolder('Montag');
      final g = await repo.createFolder('Dienstag');
      final a = await technique(f.id, 't1');
      final b = await technique(f.id, 't2');
      final c = await technique(f.id, 't3');
      Future<List<String>> order() async => [
        for (final x in await repo.listBlocks(f.id)) x.block.id,
      ];
      expect(await order(), [a, b, c]);

      await repo.reorderBlocks(f.id, [c, a, b]); // drag
      expect(await order(), [c, a, b]);
      expect(
        (await repo.getBlock(c))!.block.pendingRemoteSync,
        isTrue,
        reason: 'order changes are synced',
      );

      await repo.moveBlockBy(c, 1);
      expect(await order(), [a, c, b]);
      await repo.moveBlockBy(a, -1); // already first: no-op
      await repo.moveBlockBy(b, 1); // already last: no-op
      expect(await order(), [a, c, b]);

      await technique(g.id, 't1');
      await repo.moveBlock(c, g.id);
      expect(await order(), [a, b]);
      final inG = await repo.listBlocks(g.id);
      expect(inG.map((x) => x.block.id).last, c);
      expect(inG, hasLength(2));
      expect(inG.last.block.position, 1);
    },
  );

  test('moveBlock refuses an imported (read-only) target', () async {
    final f = await repo.createFolder('Montag');
    final imp = await repo.createFolder(
      'Import',
      origin: FolderOrigin.imported,
    );
    final a = await technique(f.id, 't1');
    expect(() => repo.moveBlock(a, imp.id), throwsStateError);
  });

  test('moveFolder: no cycles, sibling names stay unique, same name is fine '
      'under different parents', () async {
    final t = await tree();
    expect(() => repo.moveFolder(t['root']!, t['zwei']), throwsStateError);
    expect(() => repo.moveFolder(t['lang']!, t['lang']), throwsStateError);

    final other = await repo.createFolder('Ringen'); // top level
    await repo.moveFolder(other.id, t['root']); // clashes with sub "Ringen"
    expect((await repo.getFolder(other.id))!.name, 'Ringen (2)');
    expect((await repo.getFolder(other.id))!.pendingRemoteSync, isTrue);
    final free = await repo.createFolder('Ringen', parentId: t['lang']);
    expect(free.name, 'Ringen');
    await repo.moveFolder(t['zwei']!, null);
    expect((await repo.getFolder(t['zwei']!))!.parentId, isNull);
  });

  test('delete info and delete everything removes the whole tree', () async {
    final t = await tree();
    final info = await repo.deleteInfo(t['root']!);
    expect((info.blocks, info.subfolders, info.totalBlocks), (1, 3, 4));
    expect(info.isEmpty, isFalse);
    expect((await repo.deleteInfo(t['ringen']!)).isEmpty, isTrue);

    await repo.deleteFolder(t['root']!);
    expect(await repo.listFolders(), isEmpty);
    expect(await db.select(db.localTrainingBlocks).get(), isEmpty);
    // Catalog stays.
    expect((await repo.snapshotForTechnique('t1')), isNotNull);
  });

  test(
    'delete keeping contents: blocks to the parent, subfolders move up',
    () async {
      final t = await tree();
      await repo.deleteFolderKeepContents(t['lang']!);
      expect(await repo.getFolder(t['lang']!), isNull);
      final root = (await repo.getFolderDetail(t['root']!))!;
      expect(root.blocks, hasLength(3)); // own + the two moved ones
      expect(root.blocks.last.block.note, 'Aufwärmen');
      expect(root.subfolders.map((f) => f.folder.name).toSet(), {
        'Zweihand',
        'Ringen',
      });
      expect((await repo.getFolder(t['zwei']!))!.parentId, t['root']);
      expect(await repo.listBlocks(t['zwei']!), hasLength(1));
    },
  );

  test(
    'delete keeping contents at top level needs a target for blocks',
    () async {
      final t = await tree();
      final target = await repo.createFolder('Archiv');
      expect(() => repo.deleteFolderKeepContents(t['root']!), throwsStateError);
      expect(
        () => repo.deleteFolderKeepContents(
          t['root']!,
          targetFolderId: t['lang'],
        ),
        throwsStateError,
        reason: 'a target inside the deleted tree is refused',
      );
      await repo.deleteFolderKeepContents(
        t['root']!,
        targetFolderId: target.id,
      );
      expect(await repo.getFolder(t['root']!), isNull);
      expect(await repo.listBlocks(target.id), hasLength(1));
      // Subfolders became top-level folders and keep their blocks.
      expect((await repo.getFolder(t['lang']!))!.parentId, isNull);
      expect(await repo.listBlocks(t['lang']!), hasLength(2));
    },
  );

  test('synced folders become tombstones; moved blocks are kept', () async {
    final t = await tree();
    await (db.update(db.localTrainingFolders)
          ..where((x) => x.id.equals(t['lang']!)))
        .write(const LocalTrainingFoldersCompanion(remoteId: Value('x')));
    await repo.deleteFolderKeepContents(t['lang']!);
    final row = (await repo.getFolder(t['lang']!))!;
    expect(row.pendingRemoteDelete, isTrue);
    expect(await repo.listBlocks(t['lang']!), isEmpty);
    expect((await repo.getFolderDetail(t['root']!))!.blocks, hasLength(3));
  });

  test(
    'export carries the hierarchy, import rebuilds it (parents first)',
    () async {
      final t = await tree();
      final plan = await TrainingExporter(repo)
          .plan(TrainingSelection(folderIds: {t['root']!}));
      expect(plan.folderCount, 4, reason: 'subfolders are included');
      final json = TrainingExporter.buildJson(plan, includeUserImages: false);
      final folders = json['folders'] as List;
      expect(folders.first.containsKey('parent'), isFalse);
      expect(
        folders.where((f) => (f as Map).containsKey('parent')),
        hasLength(3),
      );
      expect(json['formatVersion'], kTrainingFormatVersion);

      final res = await TrainingImporter(db, repo).apply(
        TrainingImporter.parse(jsonEncode(json)),
        importedFrom: 'Anna',
        looseFolderBaseName: 'Import',
      );
      expect(res.folderIds, hasLength(4));
      final imported = (await repo.listFolders())
          .where((f) => f.isImported)
          .toList();
      final top = imported.singleWhere((f) => f.parentId == null);
      expect(top.folder.name, 'Prüfung (2)');
      expect(top.subfolderCount, 2);
      expect(top.totalBlockCount, 4);
      expect(
        imported.map((f) => f.path),
        contains('Prüfung (2) › Langes Schwert › Zweihand'),
      );
    },
  );

  test('exporting only a subfolder leaves the parent out', () async {
    final t = await tree();
    final plan = await TrainingExporter(repo)
        .plan(TrainingSelection(folderIds: {t['lang']!}));
    expect(plan.folderCount, 2);
    final json = TrainingExporter.buildJson(plan, includeUserImages: false);
    final folders = json['folders'] as List;
    expect((folders.first as Map).containsKey('parent'), isFalse);
    expect((folders.last as Map)['parent'], t['lang']);
  });

  test('a file without hierarchy (older format) imports flat; a cycle does '
      'not hang', () async {
    final flat = jsonEncode({
      'format': kTrainingFormat,
      'formatVersion': 1,
      'folders': [
        {'id': 'a', 'name': 'A', 'blocks': []},
        {'id': 'b', 'name': 'B', 'blocks': []},
      ],
    });
    var res = await TrainingImporter(db, repo).apply(
      TrainingImporter.parse(flat),
      importedFrom: 'x',
      looseFolderBaseName: 'Import',
    );
    expect(res.folderIds, hasLength(2));
    expect((await repo.listFolders()).every((f) => f.parentId == null), isTrue);

    final cyc = jsonEncode({
      'format': kTrainingFormat,
      'formatVersion': 1,
      'folders': [
        {'id': 'a', 'parent': 'b', 'name': 'X', 'blocks': []},
        {'id': 'b', 'parent': 'a', 'name': 'Y', 'blocks': []},
      ],
    });
    res = await TrainingImporter(db, repo).apply(
      TrainingImporter.parse(cyc),
      importedFrom: 'x',
      looseFolderBaseName: 'Import',
    );
    expect(res.folderIds, hasLength(2));
  });

  test('adopting an imported folder copies its subfolders too', () async {
    final t = await tree();
    final plan = await TrainingExporter(repo)
        .plan(TrainingSelection(folderIds: {t['root']!}));
    final res = await TrainingImporter(db, repo).apply(
      TrainingImporter.parse(
        jsonEncode(TrainingExporter.buildJson(plan, includeUserImages: false)),
      ),
      importedFrom: 'Anna',
      looseFolderBaseName: 'Import',
    );
    final copy = await repo.adoptFolder(res.folderIds.first);
    final d = (await repo.getFolderDetail(copy.id))!;
    expect(d.folder.origin, FolderOrigin.own);
    expect(d.subfolders, hasLength(2));
    expect(d.nested.map((g) => g.path), [
      'Langes Schwert',
      'Langes Schwert › Zweihand',
    ]);
    expect(d.subfolders.every((f) => !f.isImported), isTrue);
  });

  test('migration 11 -> 12 adds parent_id and keeps folders', () async {
    final raw = sqlite3.sqlite3.openInMemory();
    final v12 = HemaDatabase.forExecutor(
      NativeDatabase.opened(raw, closeUnderlyingOnClose: false),
    );
    final r = TrainingRepository(v12);
    final f = await r.createFolder('Alt');
    await r.addFreeBlock(f.id, note: 'Aufwärmen');
    await v12.close();
    raw.execute('ALTER TABLE local_training_folders DROP COLUMN parent_id');
    raw.execute('PRAGMA user_version = 11');

    final migrated = HemaDatabase.forExecutor(NativeDatabase.opened(raw));
    addTearDown(migrated.close);
    final folders = await migrated.select(migrated.localTrainingFolders).get();
    expect(folders.single.name, 'Alt');
    expect(folders.single.parentId, isNull);
    final cols = raw.select("PRAGMA table_info('local_training_folders')");
    expect(cols.map((c) => c['name']), contains('parent_id'));
    final r2 = TrainingRepository(migrated);
    final sub = await r2.createFolder('Unter', parentId: f.id);
    expect(
      (await r2.getFolderDetail(f.id))!.subfolders.single.folder.id,
      sub.id,
    );
  });
}
