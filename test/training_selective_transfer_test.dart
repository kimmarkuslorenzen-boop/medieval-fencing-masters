import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/ui/training/training_transfer_ui.dart';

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

  /// "Montag" (Zornhau + photo, one finished session), "Dienstag" (free).
  Future<Map<String, dynamic>> exportFile({
    bool images = true,
    bool sessions = true,
  }) async {
    final mo = await repo.createFolder('Montag');
    final di = await repo.createFolder('Dienstag');
    final b = (await repo.addTechniqueBlocks(mo.id, [
      (await repo.snapshotForTechnique('t1'))!,
    ])).single;
    await repo.addBlockImage(b, Uint8List.fromList([1, 2, 3]));
    await repo.addFreeBlock(di.id, note: 'Aufwärmen');
    final s = await repo.startSession(mo.id);
    await repo.finishSession(s, doneTechniqueIds: const ['t1']);
    final plan = await TrainingExporter(repo)
        .plan(TrainingSelection(folderIds: {mo.id, di.id}));
    expect(plan.sessionCount, 1);
    return TrainingExporter.buildJson(
      plan,
      includeUserImages: images,
      includeSessions: sessions,
    );
  }

  test('format v2: sessions are opt-in and come back linked to the new '
      'blocks; nothing existing is touched', () async {
    final without = await exportFile(sessions: false);
    expect(without['formatVersion'], 2);
    expect(
      (without['folders'] as List).any((f) => (f as Map)['sessions'] != null),
      isFalse,
    );
    await db.delete(db.localTrainingSessions).go();
    await db.delete(db.localSessionEntries).go();
    for (final f in await repo.listFolders()) {
      await repo.deleteFolder(f.folder.id);
    }

    final json = await exportFile();
    expect(json['contents'], {
      'folders': 2,
      'blocks': 2,
      'userImages': true,
      'poses': 0,
      'sessions': true,
    });
    final preview = TrainingImporter.parse(jsonEncode(json));
    expect(preview.sessionCount, 1);
    expect(preview.imageCount, 1);
    final before = await repo.listFolders();

    final res = await TrainingImporter(
      db,
      repo,
    ).apply(preview, importedFrom: 'Anna', looseFolderBaseName: 'Import');
    expect(res.folderIds, hasLength(2));
    expect(res.sessions, 1);
    // Originals untouched, imports are new folders next to them.
    final after = await repo.listFolders();
    expect(after, hasLength(before.length + 2));
    for (final f in before) {
      final again = after.firstWhere((a) => a.folder.id == f.folder.id);
      expect(again.folder.name, f.folder.name);
      expect(again.blockCount, f.blockCount);
    }
    final newMo = after.firstWhere((f) => f.folder.id == res.folderIds.first);
    expect(newMo.folder.name, 'Montag (2)');
    final runs = await repo.sessionsForFolder(newMo.folder.id);
    final (ses, entries) = runs.single;
    expect(ses.endedAt, isNotNull);
    final newBlock = (await repo.getFolderDetail(newMo.folder.id))!
        .blocks
        .single;
    expect(entries.single.blockId, newBlock.block.id);
    expect(newBlock.images.single.bytes, [1, 2, 3]);
  });

  test('only the ticked parts are imported', () async {
    final json = await exportFile();
    json['techniques'] = [
      TrainingExporter.techniqueRef((await repo.snapshotForTechnique('t2'))!),
    ];
    final preview = TrainingImporter.parse(jsonEncode(json));
    final before = (await repo.listFolders()).length;
    final res = await TrainingImporter(db, repo).apply(
      preview,
      importedFrom: 'Anna',
      looseFolderBaseName: 'Import',
      selection: const TrainingImportSelection(
        folderIndexes: {0},
        looseBlocks: false,
        images: false,
        sessions: false,
      ),
    );
    expect(res.folderIds, hasLength(1));
    expect(res.sessions, 0);
    expect(await repo.listFolders(), hasLength(before + 1));
    final d = (await repo.getFolderDetail(res.folderIds.single))!;
    expect(d.folder.name, 'Montag (2)');
    expect(d.blocks.single.images, isEmpty);
    expect(await repo.sessionsForFolder(d.folder.id), isEmpty);
    expect(
      const TrainingImportSelection(
        folderIndexes: {},
        looseBlocks: false,
      ).isEmptyFor(preview),
      isTrue,
    );
  });

  testWidgets('import overview lists the parts with checkboxes', (
    tester,
  ) async {
    late TrainingImportPreview preview;
    await tester.runAsync(() async {
      preview = TrainingImporter.parse(jsonEncode(await exportFile()));
    });
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('de'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: TrainingImportDialog(
            preview: preview,
            from: 'Anna',
            looseName: 'Import',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Montag'), findsOneWidget);
    expect(find.text('Dienstag'), findsOneWidget);
    expect(find.byKey(const Key('import-images')), findsOneWidget);
    expect(find.byKey(const Key('import-sessions')), findsOneWidget);
    expect(find.text('Trainingsverlauf (1 Sessions)'), findsOneWidget);
    FilledButton confirm() =>
        tester.widget<FilledButton>(find.byKey(const Key('import-confirm')));
    expect(confirm().onPressed, isNotNull);
    await tester.tap(find.byKey(const Key('import-folder-0')));
    await tester.tap(find.byKey(const Key('import-folder-1')));
    await tester.pump();
    expect(confirm().onPressed, isNull, reason: 'nothing ticked');
  });
}
