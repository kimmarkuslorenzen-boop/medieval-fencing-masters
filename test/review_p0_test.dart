// Regression tests for the P0 findings of the December 2026 review
// (claude/review-befunde-konsolidiert.md): C1/S2/B3, H1, H2, H3, H4, S1.
import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/local/local_notes_repository.dart';
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/data/sync/training_account_guard.dart';
import 'package:hema_app/data/sync/training_folder_sync.dart';
import 'package:hema_app/data/sync/training_merge.dart';
import 'package:hema_app/data/sync/training_remote.dart';
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/pose/pose_png.dart';
import 'package:hema_app/ui/sources/chapter_notes_panel.dart';

import 'support/fake_training_remote.dart';
import 'support/training_seed.dart';

/// Real 1x1 PNGs (different pixels), so pose chunks can be embedded.
const _pngs = [
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGM4wcAAAAJcAMlDyBJGAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGNgOMEAAAGUAMlBGJ3rAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGNgYDgBAADMAMkncsFaAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGM4cYIBAAPsAZGMvwLmAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGNgOHECAAJcAZHdB/PRAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGM4wXACAAMkAZGwgErnAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGOIiooCAAIgAQ/kH0CsAAAAAElFTkSuQmCC',
];

Uint8List _png(int seed) => base64Decode(_pngs[seed % _pngs.length]);

void main() {
  group('C1/S2/B3: training data belongs to one account', () {
    late HemaDatabase db;
    setUp(() => db = HemaDatabase.forExecutor(NativeDatabase.memory()));
    tearDown(() => db.close());

    test(
      'the first account binds the data, another account is refused',
      () async {
        final remote = FakeRemote('user-a');
        final guard = TrainingAccountGuard(database: db, remote: remote);
        expect(await guard.check('user-a'), isNull);
        expect(await guard.owner(), 'user-a');
        expect(
          await guard.check('user-b'),
          TrainingAccountGuard.reasonMismatch,
        );
        expect(await guard.check('user-a'), isNull);
        expect(await guard.owner(), 'user-a', reason: 'never rebound');
      },
    );

    test('data synced before the guard is bound only with proof from the '
        'server', () async {
      final repo = TrainingRepository(db);
      final f = await repo.createFolder('Alt');
      await (db.update(db.localTrainingFolders)
            ..where((t) => t.id.equals(f.id)))
          .write(LocalTrainingFoldersCompanion(remoteId: Value(f.id)));

      // Signed in with an account that does not own the row (RLS hides it).
      final stranger = FakeRemote('user-b');
      expect(
        await TrainingAccountGuard(
          database: db,
          remote: stranger,
        ).check('user-b'),
        TrainingAccountGuard.reasonUnknown,
      );
      expect(await db.readKv(TrainingAccountGuard.ownerKey), isNull);

      // The owner's server copy proves it.
      final owner = FakeRemote('user-a');
      owner.tables['training_folders']![f.id] = {'id': f.id};
      expect(
        await TrainingAccountGuard(database: db, remote: owner).check('user-a'),
        isNull,
      );
      expect(await db.readKv(TrainingAccountGuard.ownerKey), 'user-a');
    });

    test('key/value store survives reads, writes and deletes', () async {
      expect(await db.readKv('x'), isNull);
      await db.writeKv('x', '1');
      await db.writeKv('x', '2');
      expect(await db.readKv('x'), '2');
      await db.writeKv('x', null);
      expect(await db.readKv('x'), isNull);
    });
  });

  group('H3: remote lists are read page by page', () {
    test('all pages are collected until a short page arrives', () async {
      final calls = <(int, int)>[];
      final rows = await SupabaseTrainingRemote.fetchAllPages((from, to) async {
        calls.add((from, to));
        final total = 2005;
        return [
          for (var i = from; i <= to && i < total; i++) {'id': 'r$i'},
        ];
      });
      expect(rows, hasLength(2005));
      expect(calls, [(0, 999), (1000, 1999), (2000, 2999)]);
    });

    test('a full last page is followed by one more (empty) request', () async {
      var n = 0;
      final rows = await SupabaseTrainingRemote.fetchAllPages((from, to) async {
        n++;
        return from == 0
            ? [
                for (var i = 0; i < 1000; i++) <String, dynamic>{'id': '$i'},
              ]
            : <Map<String, dynamic>>[];
      });
      expect(rows, hasLength(1000));
      expect(n, 2);
    });

    test('a failing page aborts instead of returning a partial list', () {
      expect(
        SupabaseTrainingRemote.fetchAllPages((from, to) async {
          if (from > 0) throw Exception('network');
          return [
            for (var i = 0; i < 1000; i++) <String, dynamic>{'id': '$i'},
          ];
        }),
        throwsException,
      );
    });

    test('technique_progress is paged by its own key', () {
      expect(
        SupabaseTrainingRemote.orderColumn('technique_progress'),
        'technique_id',
      );
      expect(SupabaseTrainingRemote.orderColumn('training_blocks'), 'id');
    });
  });

  group('H4: sync never overwrites unsynced local work', () {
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

    test('mayOverwrite compares the whole row', () {
      final t = DateTime.utc(2026, 12, 21, 12);
      TrainingFolder f(String name) => TrainingFolder(
        id: 'f',
        name: name,
        origin: 'own',
        pendingRemoteSync: false,
        pendingRemoteDelete: false,
        createdAt: t,
        updatedAt: t,
      );
      expect(mayOverwrite(null, null), isTrue);
      expect(mayOverwrite(f('A'), f('A')), isTrue);
      expect(mayOverwrite(f('B'), f('A')), isFalse, reason: 'same second');
      expect(mayOverwrite(null, f('A')), isFalse);
      expect(mayOverwrite(f('A'), null), isFalse);
    });

    test('laterThan lies at least one second after the server', () {
      final ahead = DateTime.now().toUtc().add(const Duration(minutes: 5));
      expect(laterThan(ahead), ahead.add(const Duration(seconds: 1)));
      final behind = DateTime.now().toUtc().subtract(const Duration(days: 1));
      expect(laterThan(behind).isAfter(behind), isTrue);
    });

    test('an edit made while the folder uploads stays pending and is sent '
        'next time', () async {
      final ra = TrainingRepository(a);
      final f = await ra.createFolder('Montag');
      remote.beforeUpsert = (table, row) async {
        if (table == 'training_folders' && row['name'] == 'Montag') {
          await ra.renameFolder(f.id, 'Dienstag');
        }
      };
      await sync(a);
      final after = (await ra.getFolder(f.id))!;
      expect(after.name, 'Dienstag');
      expect(after.pendingRemoteSync, isTrue);
      expect(remote.tables['training_folders']![f.id]!['name'], 'Montag');

      remote.beforeUpsert = null;
      await sync(a);
      expect(remote.tables['training_folders']![f.id]!['name'], 'Dienstag');
      expect((await ra.getFolder(f.id))!.pendingRemoteSync, isFalse);
    });

    test('a folder deleted on another device keeps new local blocks', () async {
      final ra = TrainingRepository(a);
      final rb = TrainingRepository(b);
      final f = await ra.createFolder('Montag');
      final old = await ra.addFreeBlock(f.id, note: 'alt');
      await sync(a);
      await sync(b);
      await rb.deleteFolder(f.id);
      await sync(b);
      expect(remote.tables['training_folders'], isEmpty);

      // Meanwhile on A, offline: a new block in that folder.
      final fresh = await ra.addFreeBlock(f.id, note: 'neu');
      await sync(a);

      expect(await ra.getFolder(f.id), isNotNull, reason: 'kept');
      final blocks = (await ra.listBlocks(f.id)).map((x) => x.block.id);
      expect(blocks, [fresh], reason: 'the old block follows the delete');
      expect(blocks, isNot(contains(old)));
      expect(remote.tables['training_folders']!.containsKey(f.id), isTrue);
      expect(remote.tables['training_blocks']!.containsKey(fresh), isTrue);

      // B gets the kept folder back with the new block.
      await sync(b);
      expect((await rb.listBlocks(f.id)).map((x) => x.block.note), ['neu']);
    });

    test('the user\'s own folder delete still goes through', () async {
      final ra = TrainingRepository(a);
      final f = await ra.createFolder('Weg');
      await ra.addFreeBlock(f.id, note: 'x');
      await sync(a);
      await ra.deleteFolder(f.id);
      await sync(a);
      await sync(a);
      expect(remote.tables['training_folders'], isEmpty);
      expect(await ra.getFolder(f.id), isNull);
    });

    test('a block edited while it uploads stays pending', () async {
      final ra = TrainingRepository(a);
      final f = await ra.createFolder('Montag');
      final id = await ra.addFreeBlock(f.id, note: 'eins');
      remote.beforeUpsert = (table, row) async {
        if (table == 'training_blocks' && row['note'] == 'eins') {
          await ra.updateBlockNote(id, 'zwei');
        }
      };
      await sync(a);
      final blk = (await ra.getBlock(id))!.block;
      expect(blk.note, 'zwei');
      expect(blk.pendingRemoteSync, isTrue);
      remote.beforeUpsert = null;
      await sync(a);
      expect(remote.tables['training_blocks']![id]!['note'], 'zwei');
    });
  });

  group('H1: notes are not lost', () {
    late HemaDatabase db;
    late LocalNotesRepository repo;
    setUp(() {
      db = HemaDatabase.forExecutor(NativeDatabase.memory());
      repo = LocalNotesRepository(db);
    });
    tearDown(() => db.close());

    test('adding or deleting a picture does not rewrite the text', () async {
      await repo.saveBody(NoteTargets.chapter, 'k', 'Text');
      final before = await repo.get(NoteTargets.chapter, 'k');
      final img = await repo.addImage(
        targetType: NoteTargets.chapter,
        targetId: 'k',
        bytes: _png(1),
      );
      expect((await repo.get(NoteTargets.chapter, 'k')).body, 'Text');
      await repo.deleteImage(img.id);
      final after = await repo.get(NoteTargets.chapter, 'k');
      expect(after.body, 'Text');
      expect(after.updatedAt!.isBefore(before.updatedAt!), isFalse);
    });

    test('touch creates an empty note for a picture without text', () async {
      await repo.addImage(
        targetType: NoteTargets.technique,
        targetId: 't',
        bytes: _png(2),
      );
      final n = await repo.get(NoteTargets.technique, 't');
      expect(n.body, '');
      expect(n.updatedAt, isNotNull);
      expect(n.images, hasLength(1));
    });

    testWidgets('text typed just before the panel closes is saved', (
      tester,
    ) async {
      await tester.runAsync(() async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [hemaDatabaseProvider.overrideWithValue(db)],
            child: const MaterialApp(
              locale: Locale('de'),
              localizationsDelegates: [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SingleChildScrollView(
                  child: ChapterNotesPanel(chapterId: 'kap'),
                ),
              ),
            ),
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 50));
        await tester.pump();
        await tester.enterText(
          find.byKey(const Key('chapter-notes-field')),
          'Letzte Zeile',
        );
        // Closed well within the 500 ms debounce.
        await tester.pumpWidget(const SizedBox());
        await Future<void>.delayed(const Duration(milliseconds: 100));
      });
      expect((await repo.get(NoteTargets.chapter, 'kap')).body, 'Letzte Zeile');
    });
  });

  group('H2: own-source import keeps what differs', () {
    late HemaDatabase db;
    late OwnSourcesRepository own;
    setUp(() {
      db = HemaDatabase.forExecutor(NativeDatabase.memory());
      own = OwnSourcesRepository(db);
    });
    tearDown(() => db.close());

    Future<Map<String, dynamic>> otherDevice(
      Future<void> Function(OwnSourcesRepository) fill,
    ) async {
      final db2 = HemaDatabase.forExecutor(NativeDatabase.memory());
      addTearDown(db2.close);
      final o2 = OwnSourcesRepository(db2);
      await fill(o2);
      return OwnSourcesRepository.parseFile(await o2.exportJsonString());
    }

    test('a different biography is appended, not dropped', () async {
      await own.createMaster('Hans Wurst', bio: 'Meine Notiz');
      final file = await otherDevice(
        (o) => o.createMaster('Hans Wurst', bio: 'Annas Notiz'),
      );
      final r = await own.importJson(file);
      expect(r.mastersMerged, 1);
      final bio = (await own.listMasters()).single.bio!;
      expect(bio, startsWith('Meine Notiz'));
      expect(bio, endsWith('Annas Notiz'));
    });

    test('a different translation becomes its own chapter; an empty one is '
        'filled', () async {
      final m = await own.createMaster('Hans Wurst');
      await own.saveChapter(
        masterId: m.id,
        title: 'Zornhau',
        transcription: 'Wer dir oberhawet',
        translation: 'Meine Übersetzung',
      );
      await own.saveChapter(
        masterId: m.id,
        title: 'Krumphau',
        transcription: 'Krump mit behendikait',
      );
      final file = await otherDevice((o) async {
        final m2 = await o.createMaster('Hans Wurst');
        await o.saveChapter(
          masterId: m2.id,
          title: 'Zornhau',
          transcription: 'Wer dir oberhawet',
          translation: 'Annas Übersetzung',
        );
        await o.saveChapter(
          masterId: m2.id,
          title: 'Krumphau',
          transcription: 'Krump mit behendikait',
          translation: 'Annas Krumphau',
        );
      });
      await own.importJson(file);
      final chapters = await own.listChapters(masterId: m.id);
      final zorn = chapters.where((c) => c.title == 'Zornhau').toList();
      expect(zorn.map((c) => c.translation).toSet(), {
        'Meine Übersetzung',
        'Annas Übersetzung',
      });
      final krump = chapters.where((c) => c.title == 'Krumphau').toList();
      expect(krump, hasLength(1));
      expect(krump.single.translation, 'Annas Krumphau');
    });

    test('unreadable pictures are counted and the type comes from the '
        'bytes', () async {
      final file = await otherDevice((o) async {
        final m = await o.createMaster('Hans Wurst');
        await o.saveChapter(
          masterId: m.id,
          title: 'Bilder',
          images: [OwnImageDraft(bytes: _png(3), mimeType: 'image/jpeg')],
        );
      });
      final chapter = (file['chapters'] as List).single as Map;
      (chapter['images'] as List).addAll([
        {'mimeType': 'image/png', 'data': 'kein base64!'},
        {
          'mimeType': 'image/png',
          'data': base64Encode([1, 2, 3, 4]),
        },
        'kaputt',
      ]);
      final r = await own.importJson(file);
      expect(r.imagesAdded, 1);
      expect(r.imagesSkipped, 3);
      final id = (await own.listChapters()).single.id;
      expect((await own.imagesFor(id)).single.mimeType, 'image/png');
    });

    test('sniffImageMime knows the usual formats', () {
      Uint8List b(List<int> v) => Uint8List.fromList(v);
      expect(
        OwnSourcesRepository.sniffImageMime(b([0xFF, 0xD8, 0xFF, 1])),
        'image/jpeg',
      );
      expect(OwnSourcesRepository.sniffImageMime(_png(0)), 'image/png');
      expect(
        OwnSourcesRepository.sniffImageMime(
          b([...'RIFF'.codeUnits, 0, 0, 0, 0, ...'WEBP'.codeUnits]),
        ),
        'image/webp',
      );
      expect(OwnSourcesRepository.sniffImageMime(b([1, 2, 3, 4])), isNull);
    });
  });

  group('S1: pose drawings need their own consent', () {
    late HemaDatabase db;
    late TrainingRepository repo;
    setUp(() async {
      db = HemaDatabase.forExecutor(NativeDatabase.memory());
      await seedTrainingCatalog(db);
      repo = TrainingRepository(db);
    });
    tearDown(() => db.close());

    List<Object?> exportedImages(Map<String, dynamic> json) => [
      for (final f in json['folders'] as List)
        for (final b in (f as Map)['blocks'] as List)
          ...((b as Map)['userImages'] as List? ?? const []),
    ];

    test('nothing leaves with both switches off; a fake pose marker counts '
        'as a photo', () async {
      final f = await repo.createFolder('Montag');
      final block = await repo.addFreeBlock(f.id, note: 'x');
      await repo.addBlockImage(
        block,
        embedPoseJson(_png(4), '{"v":1,"x":1}'),
        mimeType: 'image/png',
      );
      // A photo that only carries the marker without a pose object.
      await repo.addBlockImage(
        block,
        embedPoseJson(_png(5), 'kein json'),
        mimeType: 'image/png',
      );
      await repo.addBlockImage(block, _png(6));
      final plan = await TrainingExporter(repo)
          .plan(TrainingSelection(folderIds: {f.id}));
      expect(plan.poseCount, 1);
      expect(plan.userImageCount, 2);

      final none = TrainingExporter.buildJson(plan, includeUserImages: false);
      expect(exportedImages(none), isEmpty);
      expect((none['policy'] as Map)['poses'], 'not-included');

      final poses = TrainingExporter.buildJson(
        plan,
        includeUserImages: false,
        includePoses: true,
      );
      expect(exportedImages(poses), hasLength(1));

      final photos = TrainingExporter.buildJson(plan, includeUserImages: true);
      expect(exportedImages(photos), hasLength(2));
    });

    test('isPoseImage needs a pose object', () {
      expect(
        TrainingExporter.isPoseImage(embedPoseJson(_png(1), '{"v":1}')),
        isTrue,
      );
      expect(
        TrainingExporter.isPoseImage(embedPoseJson(_png(1), '[1,2]')),
        isFalse,
      );
      expect(TrainingExporter.isPoseImage(_png(1)), isFalse);
    });
  });
}
