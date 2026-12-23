import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/training/add_to_folder.dart';
import 'package:hema_app/ui/training/block_detail_screen.dart';
import 'package:hema_app/ui/training/folder_detail_screen.dart';
import 'package:hema_app/ui/training/session_screen.dart';
import 'package:hema_app/ui/training/training_list_screen.dart';
import 'package:hema_app/ui/training/training_transfer_ui.dart';

import 'support/training_seed.dart';

/// Test-only page with the two "Plus" entry points and a file opener.
class _Launcher extends ConsumerWidget {
  const _Launcher();

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    body: Column(
      children: [
        const AddToFolderButton(techniqueId: 't1'),
        TextButton(
          key: const Key('plus-chapter'),
          onPressed: () => addChapterToFolder(
            context,
            ref,
            chapterId: 'c1',
            chapterTitle: 'Ringen',
          ),
          child: const Text('chapter'),
        ),
        TextButton(
          key: const Key('open-bad-file'),
          onPressed: () => handleOpenedFile(
            context,
            ref,
            bytes: Uint8List.fromList(utf8.encode('{"format":"other"}')),
            fileName: 'x.json',
          ),
          child: const Text('bad'),
        ),
      ],
    ),
  );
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

  Future<GoRouter> pumpApp(WidgetTester tester, String initial) async {
    final router = GoRouter(
      initialLocation: initial,
      routes: [
        GoRoute(path: '/launcher', builder: (_, _) => const _Launcher()),
        GoRoute(
          path: '/training',
          builder: (_, _) => const TrainingListScreen(),
          routes: [
            GoRoute(
              path: 'folders/:id',
              builder: (_, s) =>
                  FolderDetailScreen(folderId: s.pathParameters['id']!),
              routes: [
                GoRoute(
                  path: 'blocks/:blockId',
                  builder: (_, s) => BlockDetailScreen(
                    folderId: s.pathParameters['id']!,
                    blockId: s.pathParameters['blockId']!,
                  ),
                ),
              ],
            ),
            GoRoute(
              path: 'sessions/:id',
              builder: (_, s) =>
                  SessionScreen(sessionId: s.pathParameters['id']!),
            ),
          ],
        ),
      ],
    );
    await tester.binding.setSurfaceSize(const Size(500, 1000));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          hemaDatabaseProvider.overrideWith((ref) => db),
          contentSyncServiceProvider.overrideWith((ref) => null),
          currentUserProvider.overrideWith((ref) => null),
          trainingSyncServiceProvider.overrideWith((ref) => null),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          locale: const Locale('de'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await settle(tester);
    return router;
  }

  Future<void> cleanup(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 50));
  }

  testWidgets('folder list: create a folder and stay in the overview', (
    tester,
  ) async {
    await pumpApp(tester, '/training');
    expect(find.textContaining('Noch keine Trainingsordner'), findsOneWidget);
    // Import lives in the "⋮" menu.
    await tester.tap(find.byKey(const Key('app-menu')));
    await settle(tester);
    expect(find.byKey(const Key('training-import')), findsOneWidget);
    await tester.tapAt(const Offset(2, 2)); // close the menu
    await settle(tester);
    await tester.tap(find.byKey(const Key('folder-new')));
    await settle(tester);
    await tester.enterText(
      find.byKey(const Key('folder-name-field')),
      'Montag',
    );
    await tester.tap(find.byKey(const Key('folder-name-save')));
    await settle(tester);
    // Stays in the overview: the new folder is in the list, not opened.
    expect(find.text('Montag'), findsOneWidget);
    expect(find.byKey(const Key('folder-list')), findsOneWidget);
    expect(find.byKey(const Key('folder-new')), findsOneWidget);
    expect(find.textContaining('Dieser Ordner hat noch keine'), findsNothing);
    expect((await repo.listFolders()).single.folder.name, 'Montag');
    await cleanup(tester);
  });

  testWidgets('plus on a technique: picker with last used on top', (
    tester,
  ) async {
    final old = await repo.createFolder('Alt');
    final used = await repo.createFolder('Zuletzt');
    await repo.addFreeBlock(used.id);
    // Older creation vs. a recent use (DateTime is stored per second).
    await (db.update(
      db.localTrainingFolders,
    )..where((t) => t.id.equals(old.id))).write(
      LocalTrainingFoldersCompanion(
        createdAt: Value(DateTime(2026, 1, 1)),
        lastUsedAt: Value(DateTime(2026, 1, 2)),
      ),
    );
    await (db.update(
      db.localTrainingFolders,
    )..where((t) => t.id.equals(used.id))).write(
      LocalTrainingFoldersCompanion(
        createdAt: Value(DateTime(2025, 1, 1)),
        lastUsedAt: Value(DateTime(2026, 11, 30)),
      ),
    );
    await pumpApp(tester, '/launcher');
    await tester.tap(find.byKey(const Key('add-to-folder-t1')));
    await settle(tester);
    expect(find.byKey(const Key('picker-new-folder')), findsOneWidget);
    final yUsed = tester
        .getTopLeft(find.byKey(Key('picker-folder-${used.id}')))
        .dy;
    final yOld = tester
        .getTopLeft(find.byKey(Key('picker-folder-${old.id}')))
        .dy;
    expect(yUsed, lessThan(yOld));
    await tester.tap(find.byKey(Key('picker-folder-${old.id}')));
    await settle(tester);
    final blocks = await repo.listBlocks(old.id);
    expect(blocks.single.block.techniqueId, 't1');
    expect(find.textContaining('1 Block zu „Alt“'), findsOneWidget);
    await cleanup(tester);
  });

  testWidgets('plus on a chapter: checklist, uncheck one, single blocks', (
    tester,
  ) async {
    await pumpApp(tester, '/launcher');
    await tester.tap(find.byKey(const Key('plus-chapter')));
    await settle(tester);
    expect(find.byKey(const Key('chapter-add-dialog')), findsOneWidget);
    expect(find.text('3 Techniken hinzufügen'), findsOneWidget);
    await tester.tap(find.byKey(const Key('chapter-technique-t2')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('chapter-add-confirm')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('picker-new-folder')));
    await settle(tester);
    await tester.enterText(
      find.byKey(const Key('folder-name-field')),
      'Ringen',
    );
    await tester.tap(find.byKey(const Key('folder-name-save')));
    await settle(tester);
    final f = (await repo.listFolders()).single;
    final blocks = await repo.listBlocks(f.folder.id);
    expect(blocks.map((b) => b.block.techniqueId), ['t1', 't3']);
    await cleanup(tester);
  });

  testWidgets('folder detail shows free block, photo marker and attribution', (
    tester,
  ) async {
    final f = await repo.createFolder('Montag');
    final snap = await repo.snapshotForTechnique('t1');
    await repo.addTechniqueBlocks(f.id, [snap!]);
    final free = await repo.addFreeBlock(f.id, note: 'Aufwärmen 10 min');
    await repo.addBlockImage(free, Uint8List.fromList(_png1x1));
    await pumpApp(tester, '/training/folders/${f.id}');
    expect(find.text('Zornhau'), findsOneWidget);
    expect(find.text('Aufwärmen 10 min'), findsOneWidget);
    expect(find.text('Ohne Technik'), findsOneWidget);
    expect(find.textContaining('Lizenz: CC BY-SA 4.0'), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsOneWidget);
    expect(find.byKey(const Key('session-start')), findsOneWidget);
    await cleanup(tester);
  });

  testWidgets('session from a folder writes progress on the technique', (
    tester,
  ) async {
    final f = await repo.createFolder('Montag');
    final s1 = await repo.snapshotForTechnique('t1');
    final s2 = await repo.snapshotForTechnique('t2');
    await repo.addTechniqueBlocks(f.id, [s1!, s2!]);
    await pumpApp(tester, '/training/folders/${f.id}');
    await tester.tap(find.byKey(const Key('session-start')));
    await settle(tester);
    expect(find.text('Block 1 von 2'), findsOneWidget);
    await tester.tap(find.byKey(const Key('session-entry-0')));
    await settle(tester);
    expect(find.text('Block 2 von 2'), findsOneWidget);
    await tester.tap(find.byKey(const Key('session-finish')));
    await settle(tester);
    expect((await repo.progressFor('t1'))!.timesTrained, 1);
    expect(await repo.progressFor('t2'), isNull);
    expect(find.textContaining('1× trainiert'), findsOneWidget);
    await cleanup(tester);
  });

  testWidgets('imported folder is read-only until adopted', (tester) async {
    final f = await repo.createFolder('Montag');
    await repo.addTechniqueBlocks(f.id, [
      (await repo.snapshotForTechnique('t1'))!,
    ]);
    final plan = await TrainingExporter(repo)
        .plan(TrainingSelection(folderIds: {f.id}));
    final data = jsonDecode(
      jsonEncode(TrainingExporter.buildJson(plan, includeUserImages: false)),
    ) as Map<String, dynamic>;
    final ref = data['folders'][0]['blocks'][0]['technique'] as Map;
    ref['id'] = 'zz';
    ref['stableId'] = 'gibtsnicht';
    final res = await TrainingImporter(db, repo).apply(
      TrainingImporter.parse(jsonEncode(data)),
      importedFrom: 'Anna',
      looseFolderBaseName: 'Import vom 03.12.2026',
    );
    await pumpApp(tester, '/training/folders/${res.folderIds.single}');
    expect(find.byKey(const Key('imported-banner')), findsOneWidget);
    expect(find.text('Nicht im Katalog'), findsOneWidget);
    await tester.tap(find.byKey(const Key('folder-adopt')));
    await settle(tester);
    expect(find.byKey(const Key('imported-banner')), findsNothing);
    expect(find.text('Montag (3)'), findsOneWidget);
    final folders = await repo.listFolders();
    expect(folders, hasLength(3));
    await cleanup(tester);
  });

  testWidgets('export confirm lists counts and excluded techniques', (
    tester,
  ) async {
    final f = await repo.createFolder('Montag');
    await repo.addTechniqueBlocks(f.id, [
      (await repo.snapshotForTechnique('t1'))!,
      (await repo.snapshotForTechnique('t4'))!,
    ]);
    await pumpApp(tester, '/training/folders/${f.id}');
    await tester.tap(find.byKey(const Key('folder-share')));
    await settle(tester);
    expect(find.byKey(const Key('export-confirm-dialog')), findsOneWidget);
    expect(find.text('1 Ordner · 1 Block · 0 Techniken'), findsOneWidget);
    expect(find.byKey(const Key('export-excluded-Ohnequelle')), findsOneWidget);
    await tester.tap(find.text('Abbrechen'));
    await settle(tester);
    await cleanup(tester);
  });

  Future<Map<String, String>> nestedTree() async {
    final root = await repo.createFolder('Prüfung');
    final lang = await repo.createFolder('Langes Schwert', parentId: root.id);
    await repo.addTechniqueBlocks(root.id, [
      (await repo.snapshotForTechnique('t1'))!,
    ]);
    await repo.addTechniqueBlocks(lang.id, [
      (await repo.snapshotForTechnique('t2'))!,
      (await repo.snapshotForTechnique('t3'))!,
    ]);
    return {'root': root.id, 'lang': lang.id};
  }

  testWidgets('overview: subfolders are indented with aggregate counts, '
      '"Alle Blöcke" groups blocks by folder path', (tester) async {
    final t = await nestedTree();
    await pumpApp(tester, '/training');
    expect(find.byKey(Key('folder-${t['root']}')), findsOneWidget);
    expect(find.byKey(Key('folder-${t['lang']}')), findsOneWidget);
    expect(find.textContaining('3 insgesamt'), findsOneWidget);
    expect(find.text('1 Unterordner'), findsOneWidget);
    await tester.tap(find.text('Alle Blöcke'));
    await settle(tester);
    expect(find.byKey(Key('group-${t['root']}')), findsOneWidget);
    expect(find.text('Prüfung › Langes Schwert'), findsOneWidget);
    expect(find.text('Krumphau'), findsOneWidget);
    expect(find.text('Unterhau'), findsOneWidget);
    expect(find.byKey(Key('folder-${t['root']}')), findsNothing);
    await cleanup(tester);
  });

  testWidgets('parent folder shows subfolders and their blocks grouped', (
    tester,
  ) async {
    final t = await nestedTree();
    await pumpApp(tester, '/training/folders/${t['root']}');
    expect(find.byKey(Key('subfolder-${t['lang']}')), findsOneWidget);
    expect(find.text('Aus Unterordnern'), findsOneWidget);
    expect(find.byKey(Key('nested-group-${t['lang']}')), findsOneWidget);
    expect(find.text('Krumphau'), findsOneWidget);
    expect(find.text('Unterhau'), findsOneWidget);
    expect(find.text('Zornhau'), findsOneWidget); // own block, reorderable
    // Tapping a nested block opens it; the subfolder opens its own page
    // with the parent path in the title.
    await tester.tap(find.byKey(Key('subfolder-${t['lang']}')));
    await settle(tester);
    expect(find.byKey(const Key('folder-parent-path')), findsOneWidget);
    expect(find.text('Prüfung'), findsOneWidget);
    expect(find.text('Krumphau'), findsOneWidget);
    await tester.tap(find.byKey(const Key('folder-back')));
    await settle(tester);
    expect(find.byKey(Key('subfolder-${t['lang']}')), findsOneWidget);
    await cleanup(tester);
  });

  testWidgets('blocks reorder by drag handle and by the block menu', (
    tester,
  ) async {
    final f = await repo.createFolder('Montag');
    final ids = await repo.addTechniqueBlocks(f.id, [
      (await repo.snapshotForTechnique('t1'))!,
      (await repo.snapshotForTechnique('t2'))!,
      (await repo.snapshotForTechnique('t3'))!,
    ]);
    Future<List<String>> order() async => [
      for (final b in await repo.listBlocks(f.id)) b.block.id,
    ];
    await pumpApp(tester, '/training/folders/${f.id}');

    // Drag the first block's handle below the third.
    final handle = find.descendant(
      of: find.byKey(Key('block-${ids[0]}')),
      matching: find.byIcon(Icons.drag_handle),
    );
    final g = await tester.startGesture(tester.getCenter(handle));
    await tester.pump(const Duration(milliseconds: 100));
    await g.moveBy(const Offset(0, 40));
    await tester.pump();
    await g.moveBy(const Offset(0, 520));
    await tester.pump();
    await g.up();
    await settle(tester);
    expect(await order(), [ids[1], ids[2], ids[0]]);

    // Block menu: move up.
    await tester.tap(find.byKey(Key('block-menu-${ids[0]}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('block-up-${ids[0]}')));
    await settle(tester);
    expect(await order(), [ids[1], ids[0], ids[2]]);
    await cleanup(tester);
  });

  testWidgets('rename a folder from the list menu and from the detail page', (
    tester,
  ) async {
    final f = await repo.createFolder('Montag');
    await pumpApp(tester, '/training');
    await tester.tap(find.byKey(Key('folder-menu-${f.id}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('folder-rename-${f.id}')));
    await settle(tester);
    await tester.enterText(
      find.byKey(const Key('folder-name-field')),
      'Dienstag',
    );
    await tester.tap(find.byKey(const Key('folder-name-save')));
    await settle(tester);
    expect((await repo.getFolder(f.id))!.name, 'Dienstag');
    expect(find.text('Dienstag'), findsOneWidget);

    await tester.tap(find.byKey(Key('folder-${f.id}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('folder-menu-${f.id}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('folder-rename-${f.id}')));
    await settle(tester);
    await tester.enterText(
      find.byKey(const Key('folder-name-field')),
      'Freitag',
    );
    await tester.tap(find.byKey(const Key('folder-name-save')));
    await settle(tester);
    expect((await repo.getFolder(f.id))!.name, 'Freitag');
    await cleanup(tester);
  });

  testWidgets('delete a folder with content: move it to the parent or '
      'delete everything', (tester) async {
    final t = await nestedTree();
    await pumpApp(tester, '/training/folders/${t['lang']}');
    await tester.tap(find.byKey(Key('folder-menu-${t['lang']}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('folder-delete-${t['lang']}')));
    await settle(tester);
    expect(find.byKey(const Key('folder-delete-dialog')), findsOneWidget);
    expect(find.textContaining('2 Blöcke'), findsWidgets);
    expect(find.text('Inhalt nach „Prüfung“ verschieben'), findsOneWidget);
    expect(find.text('Alles löschen'), findsOneWidget);
    await tester.tap(find.byKey(const Key('folder-delete-move')));
    await settle(tester);
    expect(await repo.getFolder(t['lang']!), isNull);
    expect((await repo.listBlocks(t['root']!)), hasLength(3));
    // Back on the parent, the blocks are its own now.
    expect(find.text('Krumphau'), findsOneWidget);
    expect(find.text('Aus Unterordnern'), findsNothing);

    // Delete everything on the (now childless) parent.
    await tester.tap(find.byKey(Key('folder-menu-${t['root']}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('folder-delete-${t['root']}')));
    await settle(tester);
    expect(find.byKey(const Key('folder-delete-dialog')), findsOneWidget);
    await tester.tap(find.byKey(const Key('folder-delete-all')));
    await settle(tester);
    expect(await repo.listFolders(), isEmpty);
    expect(find.textContaining('Noch keine Trainingsordner'), findsOneWidget);
    await cleanup(tester);
  });

  testWidgets('delete from the list: a top-level folder with blocks asks '
      'for a target folder for the move option', (tester) async {
    final t = await nestedTree();
    final other = await repo.createFolder('Archiv');
    await pumpApp(tester, '/training');
    await tester.tap(find.byKey(Key('folder-menu-${t['root']}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('folder-delete-${t['root']}')));
    await settle(tester);
    expect(find.text('Inhalt verschieben nach …'), findsOneWidget);
    await tester.tap(find.byKey(const Key('folder-delete-move')));
    await settle(tester);
    // The deleted folder's tree is not offered as a target.
    expect(find.byKey(Key('target-folder-${t['lang']}')), findsNothing);
    await tester.tap(find.byKey(Key('target-folder-${other.id}')));
    await settle(tester);
    expect(await repo.getFolder(t['root']!), isNull);
    expect(await repo.listBlocks(other.id), hasLength(1));
    expect((await repo.getFolder(t['lang']!))!.parentId, isNull);
    await cleanup(tester);
  });

  testWidgets('empty folder: plain confirm; cancel keeps it', (tester) async {
    final f = await repo.createFolder('Leer');
    await pumpApp(tester, '/training/folders/${f.id}');
    await tester.tap(find.byKey(Key('folder-menu-${f.id}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('folder-delete-${f.id}')));
    await settle(tester);
    expect(find.byKey(const Key('folder-delete-all')), findsNothing);
    await tester.tap(find.text('Abbrechen'));
    await settle(tester);
    expect(await repo.getFolder(f.id), isNotNull);
    await tester.tap(find.byKey(Key('folder-menu-${f.id}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('folder-delete-${f.id}')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('confirm-ok')));
    await settle(tester);
    expect(await repo.getFolder(f.id), isNull);
    await cleanup(tester);
  });

  testWidgets('an unknown .json is rejected clearly', (tester) async {
    await pumpApp(tester, '/launcher');
    await tester.tap(find.byKey(const Key('open-bad-file')));
    await settle(tester);
    expect(find.textContaining('Datei abgelehnt'), findsOneWidget);
    await cleanup(tester);
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
  }
}

const _png1x1 = <int>[
  0x89,
  0x50,
  0x4E,
  0x47,
  0x0D,
  0x0A,
  0x1A,
  0x0A,
  0x00,
  0x00,
  0x00,
  0x0D,
  0x49,
  0x48,
  0x44,
  0x52,
  0x00,
  0x00,
  0x00,
  0x01,
  0x00,
  0x00,
  0x00,
  0x01,
  0x08,
  0x06,
  0x00,
  0x00,
  0x00,
  0x1F,
  0x15,
  0xC4,
  0x89,
  0x00,
  0x00,
  0x00,
  0x0D,
  0x49,
  0x44,
  0x41,
  0x54,
  0x78,
  0x9C,
  0x63,
  0xF8,
  0xCF,
  0xC0,
  0xF0,
  0x1F,
  0x00,
  0x05,
  0x00,
  0x01,
  0xFF,
  0x89,
  0x99,
  0x3D,
  0x1D,
  0x00,
  0x00,
  0x00,
  0x00,
  0x49,
  0x45,
  0x4E,
  0x44,
  0xAE,
  0x42,
  0x60,
  0x82,
];
