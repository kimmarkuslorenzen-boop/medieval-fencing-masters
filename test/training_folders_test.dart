import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/local/favorites_repository.dart';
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

  Future<TechniqueSnapshot> snap(String id) async =>
      (await repo.snapshotForTechnique(id))!;

  test(
    'snapshot carries name, master, chapter, source, licence, lang',
    () async {
      final s = await snap('t1');
      expect(s.name, 'Zornhau');
      expect(s.masterName, 'Hans Talhoffer');
      expect(s.chapterTitle, 'Ringen');
      expect(s.sourceName, 'Wiktenauer');
      expect(s.licenseCode, 'CC BY-SA 4.0');
      expect(s.lang, 'de');
      expect(s.slug, 'zornhau');
      expect(s.missingAttribution(), isEmpty);
      expect(
        (await snap('t4')).missingAttribution(),
        containsAll(['chapter', 'source', 'license']),
      );
    },
  );

  test('same technique in several folders and twice in one; free block; '
      'delete removes only that instance; catalog and star stay', () async {
    final a = await repo.createFolder('Montag');
    final b = await repo.createFolder('Prüfung');
    final z = await snap('t1');
    await repo.addTechniqueBlocks(a.id, [z]);
    final second = await repo.addTechniqueBlocks(a.id, [z]);
    await repo.addTechniqueBlocks(b.id, [z]);
    final free = await repo.addFreeBlock(a.id, note: 'Aufwärmen');
    await repo.addBlockImage(free, Uint8List.fromList([1, 2, 3]));
    await FavoritesRepository(db)
        .setFavorite(FavoriteTargets.technique, 't1', true);

    var blocks = await repo.listBlocks(a.id);
    expect(blocks.map((x) => x.block.techniqueId), ['t1', 't1', null]);
    expect(blocks.last.isFree, isTrue);
    expect(blocks.last.images, hasLength(1));
    expect(blocks.map((x) => x.block.position), [0, 1, 2]);

    await repo.deleteBlock(second.single);
    blocks = await repo.listBlocks(a.id);
    expect(blocks, hasLength(2));
    expect(await repo.listBlocks(b.id), hasLength(1));

    await repo.deleteFolder(a.id);
    expect(await repo.getFolderDetail(a.id), isNull);
    expect(await (db.select(db.localTrainingBlockImages)).get(), isEmpty);
    expect(await db.select(db.techniques).get(), hasLength(4));
    expect(await FavoritesRepository(db).ids(FavoriteTargets.technique), {
      't1',
    });
    expect(await repo.listBlocks(b.id), hasLength(1));
  });

  test('manual order is saved; sort is a one-time stable action', () async {
    final f = await repo.createFolder('Folge');
    await repo.addTechniqueBlocks(f.id, [
      await snap('t2'),
      await snap('t1'),
      await snap('t3'),
    ]);
    final free = await repo.addFreeBlock(f.id, note: 'Pause');
    var ids = (await repo.listBlocks(f.id)).map((b) => b.block.id).toList();
    await repo.reorderBlocks(f.id, [ids[3], ids[2], ids[0], ids[1]]);
    var names = (await repo.listBlocks(f.id))
        .map((b) => b.block.techniqueName ?? 'frei');
    expect(names, ['frei', 'Unterhau', 'Krumphau', 'Zornhau']);
    await repo.sortBlocksOnce(f.id, BlockSort.name);
    names = (await repo.listBlocks(f.id))
        .map((b) => b.block.techniqueName ?? 'frei');
    expect(names, ['Krumphau', 'Unterhau', 'Zornhau', 'frei']);
    // Adding later appends; no automatic re-sort.
    await repo.addTechniqueBlocks(f.id, [await snap('t2')]);
    names = (await repo.listBlocks(f.id))
        .map((b) => b.block.techniqueName ?? 'frei');
    expect(names.last, 'Krumphau');
    expect(free, isNotEmpty);
  });

  test('chapter techniques via technique_sources -> passages.chapter_id, '
      'incl. sub-chapters, each once', () async {
    final list = await repo.techniquesForChapter('c1');
    expect(list.map((t) => t.name), ['Zornhau', 'Krumphau', 'Unterhau']);
    expect((await repo.techniquesForChapter('c2')).map((t) => t.id), ['t3']);
  });

  test(
    'session runs a folder in saved order; progress is on the technique',
    () async {
      final f = await repo.createFolder('Einheit');
      await repo.addTechniqueBlocks(f.id, [await snap('t1'), await snap('t1')]);
      await repo.addFreeBlock(f.id, note: 'Dehnen');
      final sid = await repo.startSession(f.id);
      final session = (await repo.getSession(sid))!;
      expect(session.folderId, f.id);
      final entries = await repo.sessionEntries(sid);
      expect(entries.map((e) => e.techniqueId), ['t1', 't1', null]);
      expect(entries.every((e) => e.blockId != null), isTrue);
      await repo.finishSession(sid, doneTechniqueIds: ['t1', 't1']);
      final p = (await repo.progressFor('t1'))!;
      expect(p.timesTrained, 1);
      expect(p.lastTrainedAt, isNotNull);
      expect((await repo.getSession(sid))!.endedAt, isNotNull);
    },
  );

  group('export', () {
    test('mixed selection; required attribution; no catalog text; '
        'photos only with opt-in', () async {
      final f = await repo.createFolder('Tag 1');
      await repo.addTechniqueBlocks(f.id, [await snap('t1'), await snap('t4')]);
      final free = await repo.addFreeBlock(f.id, note: 'Hallensetup');
      await repo.addBlockImage(free, Uint8List.fromList([9, 9, 9]));
      final other = await repo.createFolder('Tag 2');
      final loose = await repo.addTechniqueBlocks(other.id, [await snap('t2')]);
      final exporter = TrainingExporter(repo);
      final plan = await exporter.plan(
        TrainingSelection(
          folderIds: {f.id},
          blockIds: {...loose},
          techniqueIds: {'t3', 't4'},
        ),
      );
      expect(plan.folderCount, 1);
      expect(plan.blockCount, 3); // Zornhau + free + loose Krumphau
      expect(plan.techniqueCount, 1); // Unterhau
      expect(plan.excluded.map((e) => e.name), ['Ohnequelle', 'Ohnequelle']);
      expect(plan.excluded.first.missing, contains('license'));
      expect(plan.userImageCount, 1);

      final without = jsonEncode(
        TrainingExporter.buildJson(plan, includeUserImages: false),
      );
      expect(without, isNot(contains('Katalogtext')));
      expect(without, isNot(contains('"userImages":[')));
      final data = jsonDecode(without) as Map<String, dynamic>;
      expect(data['format'], kTrainingFormat);
      expect(data['formatVersion'], kTrainingFormatVersion);
      final ref = (data['folders'][0]['blocks'][0]['technique']) as Map;
      expect(ref['id'], 't1');
      expect(ref['stableId'], 'zornhau');
      expect(ref['master'], 'Hans Talhoffer');
      expect(ref['chapter'], 'Ringen');
      expect(ref['license']['code'], 'CC BY-SA 4.0');
      expect(ref['source']['name'], 'Wiktenauer');
      expect(ref['lang'], 'de');

      final withImages = jsonEncode(
        TrainingExporter.buildJson(plan, includeUserImages: true),
      );
      expect(withImages, contains('"userImages":['));
    });
  });

  group('import', () {
    Map<String, dynamic> file() => {
      'format': kTrainingFormat,
      'formatVersion': 1,
      'exportedBy': 'Trainerin Anna',
      'folders': [
        {
          'name': 'Montag',
          'blocks': [
            {
              'kind': 'technique',
              'technique': {
                'id': 'other-db-id',
                'stableId': 'zornhau',
                'name': 'Zornhau',
                'master': 'Hans Talhoffer',
                'chapter': 'Ringen',
                'source': {'name': 'Wiktenauer'},
                'license': {'code': 'CC BY-SA 4.0'},
                'lang': 'de',
              },
              'note': 'langsam',
            },
            {
              'kind': 'technique',
              'technique': {
                'id': 'gibt-es-nicht',
                'stableId': 'geheimhau',
                'name': 'Geheimhau',
                'master': 'Meister X',
                'chapter': 'Kapitel Y',
                'source': {'name': 'Privat'},
                'license': {'code': 'CC BY 4.0'},
                'lang': 'de',
              },
            },
            {
              'kind': 'free',
              'note': 'Aufwärmen',
              'userImages': [
                {
                  'mimeType': 'image/jpeg',
                  'data': base64Encode([1, 2]),
                },
              ],
            },
          ],
        },
      ],
      'techniques': [
        {
          'id': 't2',
          'stableId': 'krumphau',
          'name': 'Krumphau',
          'master': 'Hans Talhoffer',
          'chapter': 'Ringen',
          'source': {'name': 'Wiktenauer'},
          'license': {'code': 'CC BY-SA 4.0'},
          'lang': 'de',
        },
      ],
    };

    test('imported folder is new and marked; collision gets a suffix; '
        'missing id -> placeholder; loose -> "Import vom"', () async {
      await repo.createFolder('Montag'); // collision
      final preview = TrainingImporter.parse(jsonEncode(file()));
      expect(preview.blockCount, 4);
      final res = await TrainingImporter(db, repo).apply(
        preview,
        importedFrom: preview.exportedBy!,
        looseFolderBaseName: 'Import vom 03.12.2026',
      );
      expect(res.placeholders, 1);
      expect(res.folderIds, hasLength(2));
      final imported = (await repo.getFolderDetail(res.folderIds.first))!;
      expect(imported.folder.name, 'Montag (2)');
      expect(imported.isImported, isTrue);
      expect(imported.folder.importedFrom, 'Trainerin Anna');
      expect(imported.folder.importedAt, isNotNull);
      final b = imported.blocks;
      expect(b[0].block.techniqueOrigin, TechniqueOrigin.catalog);
      expect(b[0].block.techniqueId, 't1'); // resolved by stable id
      expect(b[0].block.note, 'langsam');
      expect(b[1].isPlaceholder, isTrue);
      expect(b[1].block.techniqueName, 'Geheimhau');
      expect(b[1].block.licenseCode, 'CC BY 4.0');
      expect(b[2].isFree, isTrue);
      expect(b[2].images, hasLength(1));
      final loose = (await repo.getFolderDetail(res.folderIds.last))!;
      expect(loose.folder.name, 'Import vom 03.12.2026');
      expect(loose.blocks.single.block.techniqueId, 't2');
      // Original own folder untouched (no silent merge).
      final own = (await repo.listFolders()).where(
        (f) => f.folder.name == 'Montag',
      );
      expect(own.single.blockCount, 0);
    });

    test('loose items can go into a chosen target folder', () async {
      final target = await repo.createFolder('Ziel');
      await repo.addFreeBlock(target.id, note: 'vorher');
      final data = file()..remove('folders');
      final res = await TrainingImporter(db, repo).apply(
        TrainingImporter.parse(jsonEncode(data)),
        importedFrom: 'x.json',
        looseFolderBaseName: 'Import vom heute',
        looseTargetFolderId: target.id,
      );
      expect(res.folderIds, isEmpty);
      final blocks = await repo.listBlocks(target.id);
      expect(blocks.map((b) => b.block.note ?? b.block.techniqueName), [
        'vorher',
        'Krumphau',
      ]);
    });

    test('adopt makes an own editable copy; the imported view stays', () async {
      final res = await TrainingImporter(db, repo).apply(
        TrainingImporter.parse(jsonEncode(file())),
        importedFrom: 'Anna',
        looseFolderBaseName: 'Import',
      );
      final copy = await repo.adoptFolder(res.folderIds.first);
      expect(copy.origin, FolderOrigin.own);
      expect(copy.name, 'Montag (2)');
      final blocks = await repo.listBlocks(copy.id);
      expect(blocks, hasLength(3));
      expect(blocks[1].isPlaceholder, isTrue);
      expect(blocks[2].images, hasLength(1));
      expect(await repo.getFolderDetail(res.folderIds.first), isNotNull);
    });

    test('unreadable or foreign files are rejected as a whole', () async {
      expect(
        () => TrainingImporter.parse('kein json'),
        throwsA(
          isA<TrainingFileException>().having((e) => e.reason, 'r', 'not-json'),
        ),
      );
      expect(
        () => TrainingImporter.parse(
          jsonEncode({'format': 'hema-own-sources', 'formatVersion': 2}),
        ),
        throwsA(
          isA<TrainingFileException>().having(
            (e) => e.reason,
            'r',
            'wrong-format',
          ),
        ),
      );
      expect(
        () => TrainingImporter.parse(
          jsonEncode({
            'format': kTrainingFormat,
            'formatVersion': 99,
            'folders': [],
          }),
        ),
        throwsA(
          isA<TrainingFileException>().having(
            (e) => e.reason,
            'r',
            'newer-version',
          ),
        ),
      );
      final broken = file();
      (broken['folders'] as List).first['blocks'] = 'nope';
      expect(
        () => TrainingImporter.parse(jsonEncode(broken)),
        throwsA(isA<TrainingFileException>()),
      );
      expect(await repo.listFolders(), isEmpty);
      expect(detectTransferFile(jsonEncode(file())), TransferFileKind.training);
      expect(
        detectTransferFile(jsonEncode({'format': 'hema-own-sources'})),
        TransferFileKind.ownSources,
      );
      expect(detectTransferFile('[]'), TransferFileKind.unknown);
    });

    test(
      'round trip: export -> import keeps order, notes and attribution',
      () async {
        final f = await repo.createFolder('Rundreise');
        await repo.addTechniqueBlocks(f.id, [
          await snap('t2'),
          await snap('t1'),
        ]);
        await repo.addFreeBlock(f.id, note: 'Ende');
        final plan = await TrainingExporter(repo)
            .plan(TrainingSelection(folderIds: {f.id}));
        final json = jsonEncode(
          TrainingExporter.buildJson(plan, includeUserImages: false),
        );
        final res = await TrainingImporter(db, repo).apply(
          TrainingImporter.parse(json),
          importedFrom: 'file.json',
          looseFolderBaseName: 'Import',
        );
        final back = (await repo.getFolderDetail(res.folderIds.single))!;
        expect(back.folder.name, 'Rundreise (2)');
        expect(back.blocks.map((b) => b.block.techniqueName ?? b.block.note), [
          'Krumphau',
          'Zornhau',
          'Ende',
        ]);
        expect(back.blocks.first.block.sourceName, 'Wiktenauer');
      },
    );
  });

  test(
    'migration 9 -> 10 keeps sessions, entries, notes and favourites',
    () async {
      final raw = sqlite3.sqlite3.openInMemory();
      final v10 = HemaDatabase.forExecutor(
        NativeDatabase.opened(raw, closeUnderlyingOnClose: false),
      );
      await v10.customSelect('SELECT 1').get();
      final now = DateTime.now().toUtc();
      await v10
          .into(v10.localTrainingSessions)
          .insert(
            LocalTrainingSessionsCompanion.insert(
              id: 's1',
              title: 'Alt',
              startedAt: now,
              createdAt: now,
              updatedAt: now,
            ),
          );
      await v10
          .into(v10.localSessionEntries)
          .insert(
            LocalSessionEntriesCompanion.insert(
              id: 'e1',
              sessionId: 's1',
              createdAt: now,
              updatedAt: now,
            ),
          );
      await FavoritesRepository(v10)
          .setFavorite(FavoriteTargets.master, 'm1', true);
      await v10.close();
      // Turn it back into a v9 database.
      for (final t in [
        'local_training_folders',
        'local_training_blocks',
        'local_training_block_images',
        'local_technique_progress',
      ]) {
        raw.execute('DROP TABLE $t');
      }
      raw.execute('ALTER TABLE local_training_sessions DROP COLUMN folder_id');
      raw.execute('ALTER TABLE local_session_entries DROP COLUMN block_id');
      raw.execute('PRAGMA user_version = 9');

      final migrated = HemaDatabase.forExecutor(NativeDatabase.opened(raw));
      addTearDown(migrated.close);
      final sessions = await migrated
          .select(migrated.localTrainingSessions)
          .get();
      expect(sessions.single.title, 'Alt');
      expect(sessions.single.folderId, isNull);
      expect(
        (await migrated.select(migrated.localSessionEntries).get())
            .single
            .blockId,
        isNull,
      );
      expect(await FavoritesRepository(migrated).ids(FavoriteTargets.master), {
        'm1',
      });
      final r = TrainingRepository(migrated);
      final f = await r.createFolder('Neu');
      expect((await r.listFolders()).single.folder.id, f.id);
    },
  );
}
