import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/training/block_ref.dart';
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/masters/master_detail_screen.dart';
import 'package:hema_app/ui/sources/chapter_detail_screen.dart';
import 'package:hema_app/ui/sources/technique_detail_screen.dart';
import 'package:hema_app/ui/sources/work_detail_screen.dart';
import 'package:hema_app/ui/sources/work_passages_screen.dart';
import 'package:hema_app/ui/training/block_detail_screen.dart';
import 'package:hema_app/ui/training/folder_detail_screen.dart';
import 'package:hema_app/ui/training/training_list_screen.dart';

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

  Future<List<String>> names([String? parent]) async => [
    for (final f in await repo.listFolders())
      if (f.parentId == parent) f.folder.name,
  ];

  group('data', () {
    test('BlockRef: plain id is a passage, prefixes mean chapter/page', () {
      expect(BlockRef.parse('abc').kind, BlockRefKind.passage);
      expect(BlockRef.parse('abc').id, 'abc');
      final c = BlockRef.parse(BlockRef.chapter('x1'));
      expect((c.kind, c.id), (BlockRefKind.chapter, 'x1'));
      final p = BlockRef.parse(BlockRef.page('x2'));
      expect((p.kind, p.id), (BlockRefKind.page, 'x2'));
      expect(c.raw, 'chapter:x1');
    });

    test('folders move up/down among their siblings, per level', () async {
      final a = await repo.createFolder('A');
      final b = await repo.createFolder('B');
      final c = await repo.createFolder('C');
      final sub = await repo.createFolder('Sub', parentId: a.id);
      final before = await names();
      expect(before.toSet(), {'A', 'B', 'C'});
      final last = before.last;
      final id = {'A': a.id, 'B': b.id, 'C': c.id}[last]!;
      await repo.moveFolderBy(id, -1);
      final after = await names();
      expect(after[after.length - 2], last);
      // Edges are no-ops.
      await repo.moveFolderBy(id, 99);
      await repo.moveFolderBy(sub.id, -1);
      expect(await names(a.id), ['Sub']);
      await repo.moveFolderBy(id, 1);
      expect((await names()).last, last);
    });

    test(
      'moving a folder keeps cycles out and resets its manual place',
      () async {
        final a = await repo.createFolder('A');
        final b = await repo.createFolder('B', parentId: a.id);
        await repo.moveFolderBy(a.id, 1);
        expect(
          () => repo.moveFolder(a.id, b.id),
          throwsA(anything),
          reason: 'a folder cannot move below itself',
        );
        await repo.moveFolder(b.id, null);
        expect((await repo.getFolder(b.id))!.parentId, isNull);
        expect((await repo.getFolder(b.id))!.position, isNull);
      },
    );

    test('renameBlock changes the shown name, not the attribution', () async {
      final f = await repo.createFolder('Montag');
      final ids = await repo.addTechniqueBlocks(f.id, [
        (await repo.snapshotForTechnique('t1'))!,
      ]);
      await repo.renameBlock(ids.single, '  Mein Zorn  ');
      final b = (await repo.listBlocks(f.id)).single.block;
      expect(b.techniqueName, 'Mein Zorn');
      expect(b.sourceName, 'Wiktenauer');
      expect(b.licenseCode, 'CC BY-SA 4.0');
      expect(b.pendingRemoteSync, isTrue);
      await repo.renameBlock(ids.single, '   ');
      expect(
        (await repo.listBlocks(f.id)).single.block.techniqueName,
        'Mein Zorn',
      );
    });

    test('a chapter is a trainable block with source and licence', () async {
      final f = await repo.createFolder('Montag');
      final snap = await repo.snapshotForChapter('c1');
      expect(snap, isNotNull);
      expect(snap!.passageId, 'chapter:c1');
      expect(snap.missingAttribution(), isEmpty);
      await repo.addPassageBlocks(f.id, [snap]);
      final b = (await repo.listBlocks(f.id)).single;
      expect(b.block.techniqueName, 'Ringen');
      expect(b.isPassage, isTrue);
      expect(b.block.licenseCode, 'CC BY-SA 4.0');
      expect(
        await repo.readerRouteForPassage('chapter:c1'),
        '/sources/works/w1/chapters/c1',
      );
    });

    test('work and master units list the top-level chapters', () async {
      final w = await repo.chapterUnitsForWork('w1');
      expect(w.map((u) => u.id), ['chapter:c1']);
      final m = await repo.chapterUnitsForMaster('m1');
      expect(m.map((u) => u.id), ['chapter:c1']);
    });
  });

  Future<void> pump(WidgetTester tester, String initial) async {
    final router = GoRouter(
      initialLocation: initial,
      routes: [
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
          ],
        ),
        GoRoute(
          path: '/t/:id',
          builder: (_, s) =>
              TechniqueDetailScreen(techniqueId: s.pathParameters['id']!),
        ),
        GoRoute(
          path: '/w/:id',
          builder: (_, s) => WorkDetailScreen(workId: s.pathParameters['id']!),
        ),
        GoRoute(
          path: '/wp/:id',
          builder: (_, s) =>
              WorkPassagesScreen(workId: s.pathParameters['id']!),
        ),
        GoRoute(
          path: '/m/:id',
          builder: (_, s) =>
              MasterDetailScreen(masterId: s.pathParameters['id']!),
        ),
        GoRoute(
          path: '/c/:id',
          builder: (_, s) => ChapterDetailScreen(
            workId: 'w1',
            chapterId: s.pathParameters['id']!,
          ),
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
  }

  Future<void> cleanup(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 50));
  }

  testWidgets('every trainable detail page has the plus at the top', (
    tester,
  ) async {
    for (final route in [
      '/t/t1',
      '/t/t4',
      '/w/w1',
      '/wp/w1',
      '/m/m1',
      '/c/c1',
    ]) {
      await pump(tester, route);
      expect(
        find.descendant(
          of: find.byType(AppBar),
          matching: find.byKey(const Key('training-add')),
        ),
        findsOneWidget,
        reason: route,
      );
      await cleanup(tester);
    }
  });

  testWidgets('plus on a work adds its chapters as blocks', (tester) async {
    final f = await repo.createFolder('Montag');
    await pump(tester, '/w/w1');
    await tester.tap(find.byKey(const Key('training-add')));
    await settle(tester);
    expect(find.text('Kapitel aus „Thott 290“'), findsOneWidget);
    await tester.tap(find.byKey(const Key('chapter-add-confirm')));
    await settle(tester);
    await tester.tap(find.byKey(Key('picker-folder-${f.id}')));
    await settle(tester);
    final blocks = await repo.listBlocks(f.id);
    expect(blocks.map((b) => b.block.passageId), ['chapter:c1']);
    await cleanup(tester);
  });

  testWidgets('one ⋮ menu: same five items for folders and blocks', (
    tester,
  ) async {
    final a = await repo.createFolder('Alpha');
    final b = await repo.createFolder('Beta');
    final ids = await repo.addTechniqueBlocks(a.id, [
      (await repo.snapshotForTechnique('t1'))!,
      (await repo.snapshotForTechnique('t2'))!,
    ]);
    Future<void> openMenu(WidgetTester t, String key) async {
      await t.tap(find.byKey(Key(key)));
      await settle(t);
    }

    List<String> items(String kind, String id) => [
      for (final n in ['rename', 'delete', 'up', 'down', 'move'])
        if (find.byKey(Key('$kind-$n-$id')).evaluate().isNotEmpty) n,
    ];

    // Overview (top level): folder rows have the full menu.
    await pump(tester, '/training');
    for (final f in [a, b]) {
      await openMenu(tester, 'folder-menu-${f.id}');
      expect(items('folder', f.id), ['rename', 'delete', 'up', 'down', 'move']);
      await tester.tapAt(const Offset(5, 5));
      await settle(tester);
    }
    // Up/down are greyed out at the ends, so exactly one of them is enabled.
    final order = [for (final f in await repo.listFolders()) f.folder.id];
    await openMenu(tester, 'folder-menu-${order.first}');
    var up = tester.widget<PopupMenuItem>(
      find.byKey(Key('folder-up-${order.first}')),
    );
    expect(up.enabled, isFalse);
    await tester.tapAt(const Offset(5, 5));
    await settle(tester);

    // Move the last folder up from the overview.
    await openMenu(tester, 'folder-menu-${order.last}');
    await tester.tap(find.byKey(Key('folder-up-${order.last}')));
    await settle(tester);
    expect([
      for (final f in await repo.listFolders()) f.folder.id,
    ], order.reversed.toList());

    // Inside a folder: block rows have the same menu.
    await pump(tester, '/training/folders/${a.id}');
    await openMenu(tester, 'block-menu-${ids[0]}');
    expect(items('block', ids[0]), ['rename', 'delete', 'up', 'down', 'move']);
    await tester.tap(find.byKey(Key('block-down-${ids[0]}')));
    await settle(tester);
    expect(
      [for (final x in await repo.listBlocks(a.id)) x.block.id],
      [ids[1], ids[0]],
    );

    // The top bar no longer has rename/delete icons; they are in the menu.
    expect(find.byKey(const Key('folder-rename')), findsNothing);
    expect(find.byKey(const Key('folder-delete')), findsNothing);
    expect(find.byKey(Key('folder-menu-${a.id}')), findsOneWidget);
    await cleanup(tester);
  });

  testWidgets('block: rename and delete (with confirmation) from the menu', (
    tester,
  ) async {
    final f = await repo.createFolder('Montag');
    final ids = await repo.addTechniqueBlocks(f.id, [
      (await repo.snapshotForTechnique('t1'))!,
      (await repo.snapshotForTechnique('t2'))!,
    ]);
    await pump(tester, '/training/folders/${f.id}');
    await tester.tap(find.byKey(Key('block-menu-${ids[0]}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('block-rename-${ids[0]}')));
    await settle(tester);
    await tester.enterText(find.byKey(const Key('folder-name-field')), 'Wut');
    await tester.tap(find.byKey(const Key('folder-name-save')));
    await settle(tester);
    expect(find.text('Wut'), findsOneWidget);

    await tester.tap(find.byKey(Key('block-menu-${ids[1]}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('block-delete-${ids[1]}')));
    await settle(tester);
    expect(find.byKey(const Key('block-delete-dialog')), findsOneWidget);
    await tester.tap(find.text('Abbrechen'));
    await settle(tester);
    expect(await repo.listBlocks(f.id), hasLength(2));
    await tester.tap(find.byKey(Key('block-menu-${ids[1]}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('block-delete-${ids[1]}')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('confirm-ok')));
    await settle(tester);
    expect(await repo.listBlocks(f.id), hasLength(1));
    await cleanup(tester);
  });

  testWidgets('folder move from the menu: never below itself', (tester) async {
    final a = await repo.createFolder('Alpha');
    final sub = await repo.createFolder('Sub', parentId: a.id);
    final z = await repo.createFolder('Zeta');
    await pump(tester, '/training');
    await tester.tap(find.byKey(Key('folder-menu-${a.id}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('folder-move-${a.id}')));
    await settle(tester);
    expect(find.byKey(Key('target-folder-${a.id}')), findsNothing);
    expect(find.byKey(Key('target-folder-${sub.id}')), findsNothing);
    await tester.tap(find.byKey(Key('target-folder-${z.id}')));
    await settle(tester);
    expect((await repo.getFolder(a.id))!.parentId, z.id);
    await cleanup(tester);
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
  }
}
