import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/routing/app_router.dart' show blockSourceRoutes;
import 'package:hema_app/routing/source_links.dart';
import 'package:hema_app/ui/sources/technique_detail_screen.dart';
import 'package:hema_app/ui/training/block_detail_screen.dart';
import 'package:hema_app/ui/training/folder_detail_screen.dart';
import 'package:hema_app/ui/training/training_list_screen.dart';

import 'support/training_seed.dart';

void main() {
  test('catalog links from a block stay under the block', () {
    const block = '/training/folders/f1/blocks/b1';
    expect(
      sourceLinkFrom(block, '/sources/techniques/t1'),
      '$block/technique/t1',
    );
    expect(
      sourceLinkFrom(block, '/sources/works/w1/chapters/c1?passage=p1'),
      '$block/chapter/w1/c1?passage=p1',
    );
    expect(
      sourceLinkFrom('$block/chapter/w1/c1', '/sources/works/w1/chapters/c2'),
      '$block/chapter/w1/c2',
    );
    expect(sourceLinkFrom(block, '/sources/works/w1'), '$block/work/w1');
    expect(
      sourceLinkFrom(block, '/sources/works/w1/passages'),
      '$block/passages/w1',
    );
    // Outside training nothing changes.
    expect(
      sourceLinkFrom('/sources/techniques', '/sources/techniques/t1'),
      '/sources/techniques/t1',
    );
  });

  late HemaDatabase db;
  late TrainingRepository repo;
  setUp(() async {
    db = HemaDatabase.forExecutor(NativeDatabase.memory());
    repo = TrainingRepository(db);
    await seedTrainingCatalog(db);
  });
  tearDown(() => db.close());

  testWidgets('open a technique from a block, back returns to the block', (
    tester,
  ) async {
    final f = await repo.createFolder('Montag');
    final ids = await repo.addTechniqueBlocks(f.id, [
      (await repo.snapshotForTechnique('t1'))!,
    ]);
    final router = GoRouter(
      initialLocation: '/training/folders/${f.id}/blocks/${ids.single}',
      routes: [
        GoRoute(
          path: '/sources/techniques/:id',
          builder: (_, s) =>
              TechniqueDetailScreen(techniqueId: s.pathParameters['id']!),
        ),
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
                  routes: blockSourceRoutes,
                ),
              ],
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
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 50));
    });
    await settle(tester);
    // Pose button on the block (next to the own photos).
    expect(find.byKey(const Key('block-pose')), findsOneWidget);
    await tester.tap(find.byKey(const Key('block-open-technique')));
    await settle(tester);
    expect(find.byType(TechniqueDetailScreen), findsOneWidget);
    // ... and on the technique, next to the note pictures.
    expect(
      find.byKey(const Key('technique-pose'), skipOffstage: false),
      findsOneWidget,
    );
    expect(
      router.routerDelegate.currentConfiguration.last.matchedLocation,
      '/training/folders/${f.id}/blocks/${ids.single}/technique/t1',
    );
    await tester.tap(find.byTooltip('Zurück'));
    await settle(tester);
    expect(find.byType(TechniqueDetailScreen), findsNothing);
    expect(find.byKey(const Key('block-open-technique')), findsOneWidget);
    expect(
      router.routerDelegate.currentConfiguration.last.matchedLocation,
      '/training/folders/${f.id}/blocks/${ids.single}',
    );
  });
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
  }
}
