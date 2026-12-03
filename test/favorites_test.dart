import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/local/favorites_repository.dart';
import 'package:hema_app/data/local/local_notes_repository.dart';
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/masters/masters_list_screen.dart';
import 'package:hema_app/ui/sources/techniques_list_screen.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

Widget _app(HemaDatabase db, Widget home) {
  return ProviderScope(
    overrides: [
      hemaDatabaseProvider.overrideWith((ref) => db),
      contentSyncServiceProvider.overrideWith((ref) => null),
      mastersProvider.overrideWith(
        (ref) async => const [
          MasterListItem(id: 'm-a', name: 'Albrecht Dürer'),
          MasterListItem(id: 'm-l', name: 'Johannes Liechtenauer'),
          MasterListItem(id: 'm-t', name: 'Hans Talhoffer'),
        ],
      ),
      weaponsProvider.overrideWith((ref) async => const []),
      techniquesProvider.overrideWith(
        (ref) async => const [
          TechniqueListItem(
            id: 't-k',
            originalName: 'Krumphau',
            modernName: 'Krumphau (krumm)',
            category: 'hau',
          ),
          TechniqueListItem(
            id: 't-z',
            originalName: 'Zornhau',
            modernName: 'Zornhau (Zorn)',
            category: 'hau',
          ),
        ],
      ),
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
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

double _top(WidgetTester tester, String text) =>
    tester.getTopLeft(find.text(text).first).dy;

void main() {
  test('favoritesFirst is a stable partition', () {
    final out = favoritesFirst(['a', 'b', 'c', 'd', 'e'], {'d', 'b'}, (s) => s);
    expect(out, ['b', 'd', 'a', 'c', 'e']);
    expect(favoritesFirst(['x', 'y'], const {}, (s) => s), ['x', 'y']);
  });

  test('un-starring keeps a sync-ready tombstone row', () async {
    final db = HemaDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);
    var t = 0;
    final repo = FavoritesRepository(
      db,
      clock: () => DateTime.utc(2026, 12, 2, 18).add(Duration(seconds: t++)),
    );
    expect(await repo.toggle(FavoriteTargets.master, 'm-t'), isTrue);
    expect(await repo.ids(FavoriteTargets.master), {'m-t'});
    expect(await repo.toggle(FavoriteTargets.master, 'm-t'), isFalse);
    expect(await repo.ids(FavoriteTargets.master), isEmpty);
    final row = await db.select(db.localFavorites).getSingle();
    expect(row.isFavorite, isFalse);
    expect(row.pendingRemoteSync, isTrue);
    expect(row.updatedAt.isAfter(DateTime.utc(2026, 12, 2, 18)), isTrue);
  });

  test(
    'schema 8 -> 9 adds favourites and keeps notes and own sources',
    () async {
      final raw = sqlite3.sqlite3.openInMemory();
      final v9 = HemaDatabase.forExecutor(
        NativeDatabase.opened(raw, closeUnderlyingOnClose: false),
      );
      final notes = LocalNotesRepository(v9);
      await notes.saveBody(NoteTargets.chapter, 'ch-kept', 'Kapitelnotiz');
      await notes.saveBody(NoteTargets.technique, 'tech-kept', 'Technotiz');
      await notes.addImage(
        targetType: NoteTargets.technique,
        targetId: 'tech-kept',
        bytes: Uint8List.fromList([1, 2, 3]),
      );
      final own = OwnSourcesRepository(v9);
      final m = await own.createMaster('Eigener Meister');
      await own.saveChapter(
        masterId: m.id,
        title: 'Eigenes Kapitel',
        transcription: 'Der Zornhau bricht alle Oberhäue',
      );
      await v9.close();
      raw.execute('DROP TABLE local_favorites');
      raw.execute('PRAGMA user_version = 8');

      final migrated = HemaDatabase.forExecutor(NativeDatabase.opened(raw));
      addTearDown(migrated.close);
      final repo = LocalNotesRepository(migrated);
      expect(
        (await repo.get(NoteTargets.chapter, 'ch-kept')).body,
        'Kapitelnotiz',
      );
      final tech = await repo.get(NoteTargets.technique, 'tech-kept');
      expect(tech.body, 'Technotiz');
      expect(tech.images.single.bytes, [1, 2, 3]);
      final ownAfter = OwnSourcesRepository(migrated);
      expect((await ownAfter.listMasters()).single.name, 'Eigener Meister');
      expect(
        (await ownAfter.listChapters()).single.transcription,
        contains('Zornhau'),
      );
      final favs = FavoritesRepository(migrated);
      await favs.setFavorite(FavoriteTargets.technique, 'tech-kept', true);
      expect(await favs.ids(FavoriteTargets.technique), {'tech-kept'});
      final version = await migrated
          .customSelect('PRAGMA user_version')
          .getSingle();
      expect(version.read<int>('user_version'), migrated.schemaVersion);
    },
  );

  testWidgets('starred masters move to the top, others keep their order', (
    tester,
  ) async {
    final db = HemaDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(_app(db, const MastersListScreen()));
    await _settle(tester);
    expect(
      _top(tester, 'Albrecht Dürer'),
      lessThan(_top(tester, 'Hans Talhoffer')),
    );

    await tester.tap(find.byKey(const Key('favorite-master-m-t')));
    await _settle(tester);
    expect(
      _top(tester, 'Hans Talhoffer'),
      lessThan(_top(tester, 'Albrecht Dürer')),
    );
    expect(
      _top(tester, 'Albrecht Dürer'),
      lessThan(_top(tester, 'Johannes Liechtenauer')),
    );
    expect(find.byTooltip('Favorit entfernen'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 50));
  });

  testWidgets('starred techniques get a Favoriten group at the very top', (
    tester,
  ) async {
    final db = HemaDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.runAsync(
      () =>
          FavoritesRepository(db)
              .setFavorite(FavoriteTargets.technique, 't-z', true),
    );
    await tester.pumpWidget(_app(db, const TechniquesListScreen()));
    await _settle(tester);
    final header = find.byKey(const Key('technique-favorites-header'));
    expect(header, findsOneWidget);
    expect(tester.getTopLeft(header).dy, lessThan(_top(tester, 'Zornhau')));
    expect(_top(tester, 'Zornhau'), lessThan(_top(tester, 'Krumphau')));
    // Not listed twice.
    expect(find.byKey(const Key('favorite-technique-t-z')), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
