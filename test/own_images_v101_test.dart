import 'dart:async';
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
import 'package:hema_app/data/sync/training_folder_sync.dart';
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/pose/pose_png.dart';
import 'package:hema_app/ui/training/block_detail_screen.dart';

import 'support/training_seed.dart';
import 'support/fake_training_remote.dart';

/// Real 1x1 PNGs (different colours), optionally with a pose chunk inside.
const _pngs = [
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGM4wcAAAAJcAMlDyBJGAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGNgOMEAAAGUAMlBGJ3rAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGNgYDgBAADMAMkncsFaAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGM4cYIBAAPsAZGMvwLmAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGNgOHECAAJcAZHdB/PRAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGM4wXACAAMkAZGwgErnAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGOIiooCAAIgAQ/kH0CsAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGP49esXAAXgAu+YSct+AAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGPg4uICAABAAB9egfgSAAAAAElFTkSuQmCC',
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGOosGEAAAHkALWIMCT9AAAAAElFTkSuQmCC',
];

Uint8List _png({String? pose, int seed = 0}) {
  final base = base64Decode(_pngs[seed % _pngs.length]);
  return pose == null ? base : embedPoseJson(base, pose);
}

/// "Photo": a different valid picture, no pose data.
Uint8List _photo(int seed) => _png(seed: seed + 3);

/// Remote whose reads/uploads can run a hook, to replay a concurrent action.
class RacyRemote extends FakeRemote {
  RacyRemote(super.userId);
  Future<void> Function()? afterImageSnapshot;
  Future<void> Function()? duringUpload;

  @override
  Future<List<Map<String, dynamic>>> selectAll(String table) async {
    final rows = await super.selectAll(table);
    if (table == 'training_block_images' && afterImageSnapshot != null) {
      final hook = afterImageSnapshot!;
      afterImageSnapshot = null;
      await hook();
    }
    return rows;
  }

  @override
  Future<void> uploadObject(String p, Uint8List b, String m) async {
    await super.uploadObject(p, b, m);
    final hook = duringUpload;
    duringUpload = null;
    if (hook != null) await hook();
  }
}

void main() {
  late HemaDatabase db;
  late TrainingRepository repo;
  setUp(() async {
    db = HemaDatabase.forExecutor(NativeDatabase.memory());
    repo = TrainingRepository(db);
    await seedTrainingCatalog(db);
  });
  tearDown(() => db.close());

  group('add / replace / delete never touch other pictures', () {
    test(
      'every new pose is a new picture; editing replaces only that one',
      () async {
        final f = await repo.createFolder('Montag');
        final b = await repo.addFreeBlock(f.id);
        final one = await repo.addBlockImage(
          b,
          _png(pose: '{"v":1,"a":1}', seed: 0),
          mimeType: 'image/png',
        );
        final two = await repo.addBlockImage(
          b,
          _png(pose: '{"v":1,"a":2}', seed: 1),
          mimeType: 'image/png',
        );
        final photo = await repo.addBlockImage(b, _photo(9));
        expect({one, two, photo}, hasLength(3));
        expect((await repo.getBlock(b))!.images, hasLength(3));

        expect(
          await repo.replaceBlockImage(two, _png(pose: '{"v":1,"a":3}')),
          isTrue,
        );
        final images = (await repo.getBlock(b))!.images;
        expect(images.map((i) => i.id), [one, two, photo]);
        expect(readPoseJson(images[0].bytes), '{"v":1,"a":1}');
        expect(readPoseJson(images[1].bytes), '{"v":1,"a":3}');
        expect(images[2].bytes, _photo(9));
        // Editing something that does not exist changes nothing.
        expect(await repo.replaceBlockImage('nope', _photo(1)), isFalse);

        await repo.deleteBlockImage(one);
        expect((await repo.getBlock(b))!.images.map((i) => i.id), [two, photo]);
      },
    );

    test('technique pictures: add, replace one, delete one', () async {
      final n = LocalNotesRepository(db);
      final a = await n.addImage(
        targetType: NoteTargets.technique,
        targetId: 't1',
        bytes: _png(pose: '{"a":1}'),
        mimeType: 'image/png',
      );
      final b = await n.addImage(
        targetType: NoteTargets.technique,
        targetId: 't1',
        bytes: _png(pose: '{"a":2}'),
        mimeType: 'image/png',
      );
      await n.replaceImage(b.id, _png(pose: '{"a":5}'));
      var bundle = await n.get(NoteTargets.technique, 't1');
      expect(bundle.images.map((i) => readPoseJson(i.bytes)), [
        '{"a":1}',
        '{"a":5}',
      ]);
      // The watch stream follows picture changes, not only text changes.
      final seen = <int>[];
      final sub = n
          .watch(NoteTargets.technique, 't1')
          .listen((v) => seen.add(v.images.length));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await db.delete(db.localNoteImages).go(); // no note row touched
      await Future<void>.delayed(const Duration(milliseconds: 100));
      await sub.cancel();
      expect(seen.first, 2);
      expect(seen.last, 0);
      expect(a.id, isNot(b.id));
      bundle = await n.get(NoteTargets.technique, 't1');
      expect(bundle.images, isEmpty);
    });
  });

  group('sync does not eat or resurrect pictures', () {
    test(
      'a picture another run just uploaded is not deleted locally',
      () async {
        final remote = RacyRemote('user-1');
        final f = await repo.createFolder('Montag');
        final b = await repo.addFreeBlock(f.id);
        // First run: folder and block go up, the picture is still local.
        await TrainingFolderSync(database: db, remote: remote).sync();
        final id = await repo.addBlockImage(b, _photo(1));

        // Second run reads its remote snapshot; meanwhile a parallel run
        // uploads the picture and marks it as synced.
        remote.afterImageSnapshot = () async {
          await remote.uploadObject(
            'user-1/$b/$id.jpg',
            _photo(1),
            'image/jpeg',
          );
          await remote.upsert('training_block_images', {
            'id': id,
            'user_id': 'user-1',
            'block_id': b,
            'storage_path': 'user-1/$b/$id.jpg',
            'mime_type': 'image/jpeg',
            'sort_order': 0,
            'created_at': DateTime.now().toUtc().toIso8601String(),
            'updated_at': DateTime.now().toUtc().toIso8601String(),
          });
          await (db.update(
            db.localTrainingBlockImages,
          )..where((t) => t.id.equals(id))).write(
            LocalTrainingBlockImagesCompanion(
              remoteId: Value(id),
              pendingRemoteSync: const Value(false),
            ),
          );
        };
        await TrainingFolderSync(database: db, remote: remote).sync();
        expect((await repo.getBlock(b))!.images.map((i) => i.id), [id]);
      },
    );

    test('deleted while the upload runs: gone locally AND on the server, '
        'and it does not come back', () async {
      final remote = RacyRemote('user-1');
      final f = await repo.createFolder('Montag');
      final b = await repo.addFreeBlock(f.id);
      await TrainingFolderSync(database: db, remote: remote).sync();
      final id = await repo.addBlockImage(b, _photo(2));
      remote.duringUpload = () => repo.deleteBlockImage(id);
      await TrainingFolderSync(database: db, remote: remote).sync();
      expect(remote.tables['training_block_images'], isEmpty);
      expect(remote.objects, isEmpty);
      await TrainingFolderSync(database: db, remote: remote).sync();
      expect((await repo.getBlock(b))!.images, isEmpty);
    });

    test('delete of a synced picture reaches the server; a pose edit is '
        'uploaded', () async {
      final remote = FakeRemote('user-1');
      final f = await repo.createFolder('Montag');
      final b = await repo.addFreeBlock(f.id);
      final keep = await repo.addBlockImage(b, _photo(3));
      final gone = await repo.addBlockImage(b, _photo(4));
      Future<void> run() =>
          TrainingFolderSync(database: db, remote: remote).sync();
      await run();
      expect(remote.tables['training_block_images'], hasLength(2));
      await repo.deleteBlockImage(gone);
      await repo.replaceBlockImage(keep, _photo(5), mimeType: 'image/jpeg');
      await run();
      expect(remote.tables['training_block_images'], hasLength(1));
      expect(remote.objects.values.single, _photo(5));
      expect((await repo.getBlock(b))!.images.map((i) => i.id), [keep]);
    });
  });

  group('export / import of own pictures', () {
    Future<(String, String)> buildFile() async {
      final f = await repo.createFolder('Montag');
      final blocks = await repo.addTechniqueBlocks(f.id, [
        (await repo.snapshotForTechnique('t1'))!,
      ]);
      final b = blocks.single;
      await repo.addBlockImage(
        b,
        _png(pose: '{"v":1,"x":1}'),
        mimeType: 'image/png',
      );
      await repo.addBlockImage(b, _photo(7));
      final plan = await TrainingExporter(repo)
          .plan(TrainingSelection(folderIds: {f.id}));
      expect(plan.poseCount, 1);
      expect(plan.userImageCount, 1);
      // Pose drawings have their own switch in the export dialog (S1).
      final withoutPhotos = jsonEncode(
        TrainingExporter.buildJson(
          plan,
          includeUserImages: false,
          includePoses: true,
        ),
      );
      final withPhotos = jsonEncode(
        TrainingExporter.buildJson(
          plan,
          includeUserImages: true,
          includePoses: true,
        ),
      );
      return (withoutPhotos, withPhotos);
    }

    test(
      'poses travel with their switch, photos only with the opt-in',
      () async {
        final (without, withPhotos) = await buildFile();
        final p1 = TrainingImporter.parse(without);
        expect(p1.imageCount, 1, reason: 'the pose drawing is in the file');
        expect(p1.photosNotIncluded, isTrue);
        final p2 = TrainingImporter.parse(withPhotos);
        expect(p2.imageCount, 2);
      },
    );

    test('imported block shows the pictures; nothing is duplicated', () async {
      final (without, withPhotos) = await buildFile();
      final res = await TrainingImporter(db, repo).apply(
        TrainingImporter.parse(withPhotos),
        importedFrom: 'Anna',
        looseFolderBaseName: 'Import',
      );
      final detail = (await repo.getFolderDetail(res.folderIds.single))!;
      expect(detail.isImported, isTrue);
      final images = detail.blocks.single.images;
      expect(images, hasLength(2));
      expect(readPoseJson(images.first.bytes), '{"v":1,"x":1}');
      expect(images.first.mimeType, 'image/png');
      // Private: only block pictures, never catalog scans.
      expect(await db.select(db.sourceImages).get(), isEmpty);
      // The originals are untouched.
      final mine = (await repo.listFolders()).where((f) => !f.isImported);
      expect(mine, hasLength(1));
      expect(
        (await repo.getFolderDetail(mine.single.folder.id))!
            .blocks
            .single
            .images,
        hasLength(2),
      );
      // Photos left out by the sender are not imported when unticked.
      final res2 = await TrainingImporter(db, repo).apply(
        TrainingImporter.parse(without),
        importedFrom: 'Anna',
        looseFolderBaseName: 'Import',
        selection: const TrainingImportSelection(images: false),
      );
      expect(
        (await repo.getFolderDetail(res2.folderIds.single))!
            .blocks
            .single
            .images,
        isEmpty,
      );
    });
  });

  group('block screen', () {
    Widget app(Widget home) => ProviderScope(
      overrides: [
        hemaDatabaseProvider.overrideWith((ref) => db),
        contentSyncServiceProvider.overrideWith((ref) => null),
        currentUserProvider.overrideWith((ref) => null),
        trainingSyncServiceProvider.overrideWith((ref) => null),
      ],
      child: MaterialApp(
        locale: const Locale('de'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    );

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 12; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      }
    }

    Future<(String, String, List<String>)> seedBlock(
      WidgetTester tester, {
      required bool imported,
    }) async {
      late String folderId, blockId;
      final ids = <String>[];
      await tester.runAsync(() async {
        final f = await repo.createFolder('Montag');
        folderId = f.id;
        blockId = await repo.addFreeBlock(f.id, note: 'Hut');
        for (final bytes in [_photo(1), _png(pose: '{"v":1}'), _photo(3)]) {
          ids.add(await repo.addBlockImage(blockId, bytes));
        }
        if (imported) {
          await (db.update(
            db.localTrainingFolders,
          )..where((t) => t.id.equals(f.id))).write(
            const LocalTrainingFoldersCompanion(origin: Value('imported')),
          );
        }
      });
      return (folderId, blockId, ids);
    }

    for (final imported in [false, true]) {
      testWidgets('X removes the picture at once and only that one '
          '(${imported ? "imported, read-only" : "own"} block)', (
        tester,
      ) async {
        await tester.binding.setSurfaceSize(const Size(500, 1400));
        addTearDown(() => tester.binding.setSurfaceSize(null));
        final (folder, block, ids) = await seedBlock(
          tester,
          imported: imported,
        );
        await tester.pumpWidget(
          app(BlockDetailScreen(folderId: folder, blockId: block)),
        );
        addTearDown(() async {
          await tester.pumpWidget(const SizedBox());
          await tester.pump(const Duration(milliseconds: 50));
        });
        await settle(tester);
        for (final id in ids) {
          expect(find.byKey(ValueKey('block-image-$id')), findsOneWidget);
        }
        // Pose and add buttons exist on imported blocks as well.
        expect(find.byKey(const Key('block-pose')), findsOneWidget);
        expect(find.byKey(const Key('block-add-image')), findsOneWidget);
        expect(
          find.textContaining('nicht im öffentlichen Katalog'),
          findsOneWidget,
        );
        // Only the pose drawing has the edit pencil.
        expect(find.byKey(Key('block-image-edit-${ids[1]}')), findsOneWidget);
        expect(find.byKey(Key('block-image-edit-${ids[0]}')), findsNothing);

        await tester.tap(find.byKey(Key('block-image-delete-${ids[1]}')));
        await tester.pump(); // one frame: no waiting for the database
        expect(find.byKey(ValueKey('block-image-${ids[1]}')), findsNothing);
        await settle(tester);
        expect(find.byKey(ValueKey('block-image-${ids[0]}')), findsOneWidget);
        expect(find.byKey(ValueKey('block-image-${ids[2]}')), findsOneWidget);
        await tester.runAsync(() async {
          expect((await repo.getBlock(block))!.images.map((i) => i.id), [
            ids[0],
            ids[2],
          ]);
        });
        // A picture added afterwards (screen still open) removes nothing.
        late String added;
        var done = false;
        unawaited(
          repo.addBlockImage(block, _photo(4)).then((id) {
            added = id;
            done = true;
          }),
        );
        for (var i = 0; i < 20 && !done; i++) {
          await settle(tester);
        }
        expect(done, isTrue);
        await settle(tester);
        expect(find.byKey(ValueKey('block-image-${ids[0]}')), findsOneWidget);
        expect(find.byKey(ValueKey('block-image-${ids[2]}')), findsOneWidget);
        expect(find.byKey(ValueKey('block-image-$added')), findsOneWidget);
        expect(find.byKey(ValueKey('block-image-${ids[1]}')), findsNothing);
      });
    }
  });
}
