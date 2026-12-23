import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/local/local_notes_repository.dart';
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/data/repositories/content_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/masters/masters_list_screen.dart';

void main() {
  group('own sources in the unified search (DL-16)', () {
    late HemaDatabase db;
    late OwnSourcesRepository own;
    late ContentRepository content;

    setUp(() {
      db = HemaDatabase.forExecutor(NativeDatabase.memory());
      own = OwnSourcesRepository(db);
      content = ContentRepository(db);
    });
    tearDown(() => db.close());

    test(
      'found by a word in transcription, original and translation',
      () async {
        final m = await own.createMaster('Meister Ulrich vom Berg');
        final c = await own.saveChapter(
          masterId: m.id,
          title: 'Vom Schaitelhaw',
          originalText: 'Der schaitler ist mit gefar',
          transcription: 'Der Scheitelhau bricht dem Pflug',
          translation: 'The scalp-cut breaks the plough guard',
        );

        final byTranscription = await content.search('Scheitelhau');
        final hit = byTranscription.chapters.single;
        expect(hit.isOwn, isTrue);
        expect(hit.id, c.id);
        expect(hit.workId, kOwnWorkId);
        expect(hit.subtitle, 'Meister Ulrich vom Berg');

        expect((await content.search('gefar')).chapters.single.id, c.id);
        expect((await content.search('plough')).chapters.single.id, c.id);
        final masterHit = (await content.search('Ulrich')).masters.single;
        expect(masterHit.isOwn, isTrue);
        expect(masterHit.id, m.id);
      },
    );

    test('index follows edit and is gone after delete', () async {
      final m = await own.createMaster('Testmeister');
      final c = await own.saveChapter(
        masterId: m.id,
        title: 'Kapitel',
        transcription: 'Zwerchhau von beiden Seiten',
      );
      expect((await content.search('Zwerchhau')).chapters, hasLength(1));

      await own.saveChapter(
        id: c.id,
        masterId: m.id,
        title: 'Kapitel',
        transcription: 'Schielhau gegen den Büffel',
      );
      expect((await content.search('Zwerchhau')).chapters, isEmpty);
      expect((await content.search('Schielhau')).chapters, hasLength(1));

      await own.renameMaster(m.id, 'Umbenannt');
      expect((await content.search('Testmeister')).masters, isEmpty);
      expect((await content.search('Umbenannt')).masters, hasLength(1));

      await own.deleteChapter(c.id);
      expect((await content.search('Schielhau')).chapters, isEmpty);

      final c2 = await own.saveChapter(
        masterId: m.id,
        title: 'Zweites',
        transcription: 'Krumphau auf die Hände',
      );
      expect((await content.search('Krumphau')).chapters.single.id, c2.id);
      await own.deleteMaster(m.id);
      expect((await content.search('Krumphau')).chapters, isEmpty);
      expect((await content.search('Umbenannt')).masters, isEmpty);
    });

    test('a catalog FTS rebuild keeps own entries', () async {
      final m = await own.createMaster('Eigener');
      await own.saveChapter(
        masterId: m.id,
        title: 'Notiz',
        transcription: 'Zornhau ort',
      );
      await db.rebuildFts();
      expect((await content.search('Zornhau')).chapters.single.isOwn, isTrue);
    });
  });

  group('import / export v2 (DL-15)', () {
    late HemaDatabase db;
    late OwnSourcesRepository own;
    var tick = 0;

    setUp(() {
      db = HemaDatabase.forExecutor(NativeDatabase.memory());
      tick = 0;
      own = OwnSourcesRepository(
        db,
        clock: () =>
            DateTime.utc(2026, 12, 2, 12).add(Duration(seconds: tick++)),
      );
    });
    tearDown(() => db.close());

    test(
      'exports and re-imports technique notes; duplicates are skipped',
      () async {
        final notes = LocalNotesRepository(db);
        await notes.saveBody(
          NoteTargets.technique,
          'tech-zorn',
          'Zornhau üben',
        );
        await notes.saveBody(NoteTargets.chapter, 'ch-1', 'Kapitelnotiz');
        final m = await own.createMaster('Ulrich');
        await own.saveChapter(
          masterId: m.id,
          title: 'K1',
          transcription: 'Text',
        );
        final file = await own.exportJsonString();
        final json = jsonDecode(file) as Map<String, dynamic>;
        expect(json['formatVersion'], kOwnSourcesFormatVersion);
        expect((json['notes'] as List), hasLength(2));

        // Same file again on the same device: everything is a duplicate.
        final again = await own.importJsonString(file);
        expect(again.added, 0);
        expect(again.merged, 0);
        expect(again.skipped, 4); // 1 master, 1 chapter, 2 notes

        // Fresh device.
        final db2 = HemaDatabase.forExecutor(NativeDatabase.memory());
        addTearDown(db2.close);
        final own2 = OwnSourcesRepository(db2);
        final result = await own2.importJsonString(file);
        expect(result.mastersAdded, 1);
        expect(result.chaptersAdded, 1);
        expect(result.notesAdded, 2);
        expect(
          (await LocalNotesRepository(
            db2,
          ).get(NoteTargets.technique, 'tech-zorn')).body,
          'Zornhau üben',
        );
        // Imported chapters are searchable right away.
        expect(
          (await ContentRepository(db2).search('Text')).chapters.single.isOwn,
          isTrue,
        );
      },
    );

    test(
      'same master/chapter created elsewhere (other ids) is not doubled',
      () async {
        final mine = await own.createMaster('Hans Lecküchner');
        await own.saveChapter(
          masterId: mine.id,
          title: 'Messer',
          transcription: 'Zornhau mit dem Messer',
        );
        final foreign = {
          'format': kOwnSourcesFormat,
          'formatVersion': 1,
          'masters': [
            {
              'id': 'other-device-master',
              'name': 'hans lecküchner',
              'updatedAt': '2026-12-01T10:00:00Z',
            },
          ],
          'chapters': [
            {
              'id': 'other-device-ch-1',
              'masterId': 'other-device-master',
              'title': 'Messer',
              'transcription': 'Zornhau mit dem Messer',
              'updatedAt': '2026-12-01T10:00:00Z',
            },
            {
              'id': 'other-device-ch-2',
              'masterId': 'other-device-master',
              'title': 'Ringen',
              'transcription': 'Ringen am Messer',
              'updatedAt': '2026-12-01T10:00:00Z',
            },
          ],
        };
        final r = await own.importJson(foreign);
        expect(r.mastersSkipped, 1);
        expect(r.chaptersSkipped, 1);
        expect(r.chaptersAdded, 1);
        expect(await own.listMasters(), hasLength(1));
        final chapters = await own.listChapters(masterId: mine.id);
        expect(chapters.map((c) => c.title), containsAll(['Messer', 'Ringen']));
      },
    );
  });

  testWidgets('Import/Export is a visible button in the Books bar', (
    tester,
  ) async {
    final db = HemaDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          hemaDatabaseProvider.overrideWith((ref) => db),
          contentSyncServiceProvider.overrideWith((ref) => null),
          mastersProvider.overrideWith(
            (ref) async => const [MasterListItem(id: 'm', name: 'Meyer')],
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
          home: const MastersListScreen(),
        ),
      ),
    );
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    // Import/Export lives in the "⋮" menu.
    await tester.tap(find.byKey(const Key('app-menu')));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    final button = find.byKey(const Key('import-export-button'));
    expect(button, findsOneWidget);
    await tester.tap(button);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.text('Importieren (JSON)'), findsOneWidget);
    expect(find.text('Exportieren (JSON)'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
