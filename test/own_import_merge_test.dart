import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/local/local_notes_repository.dart';
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/own/own_sources_io.dart';

Uint8List _img(int seed) => Uint8List.fromList([137, 80, 78, 71, seed, seed]);

void main() {
  late HemaDatabase db;
  late OwnSourcesRepository own;
  late LocalNotesRepository notes;
  setUp(() {
    db = HemaDatabase.forExecutor(NativeDatabase.memory());
    own = OwnSourcesRepository(db);
    notes = LocalNotesRepository(db);
  });
  tearDown(() => db.close());

  /// A second device with its own data, exporting everything.
  Future<String> otherDeviceFile(
    Future<void> Function(OwnSourcesRepository, LocalNotesRepository) fill, {
    OwnExportOptions options = const OwnExportOptions(),
  }) async {
    final db2 = HemaDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db2.close);
    final o2 = OwnSourcesRepository(db2);
    await fill(o2, LocalNotesRepository(db2));
    return o2.exportJsonString(
      officialMasterNames: const {'meyer': 'Joachim Meyer'},
      options: options,
    );
  }

  group('import never overwrites or drops', () {
    test(
      'a note that exists gets the text appended, images are added',
      () async {
        await notes.saveBody(NoteTargets.technique, 'zorn', 'Meine Notiz');
        await notes.addImage(
          targetType: NoteTargets.technique,
          targetId: 'zorn',
          bytes: _img(1),
        );
        final file = await otherDeviceFile((o, n) async {
          await n.saveBody(NoteTargets.technique, 'zorn', 'Von Anna');
          await n.addImage(
            targetType: NoteTargets.technique,
            targetId: 'zorn',
            bytes: _img(1), // same picture as ours
          );
          await n.addImage(
            targetType: NoteTargets.technique,
            targetId: 'zorn',
            bytes: _img(2),
          );
          await n.saveBody(NoteTargets.chapter, 'kap-1', 'Neu hier');
        });
        final r = await own.importJsonString(file);
        expect(r.notesMerged, 1);
        expect(r.notesAdded, 1);
        expect(r.imagesAdded, 1);
        final zorn = await notes.get(NoteTargets.technique, 'zorn');
        expect(zorn.body, startsWith('Meine Notiz'));
        expect(zorn.body, contains('——— Import '));
        expect(zorn.body, endsWith('Von Anna'));
        expect(zorn.images.map((i) => i.bytes.last), [1, 2]);
        expect(
          (await notes.get(NoteTargets.chapter, 'kap-1')).body,
          'Neu hier',
        );

        // The same file again changes nothing.
        final again = await own.importJsonString(file);
        expect(again.added + again.merged + again.duplicated, 0);
        expect(
          (await notes.get(
            NoteTargets.technique,
            'zorn',
          )).body.split('Von Anna').length,
          2,
        );
      },
    );

    test('an id taken by different content is added as a copy', () async {
      final mine = await own.createMaster('Mein Meister');
      final file = jsonEncode({
        'format': kOwnSourcesFormat,
        'formatVersion': 2,
        'masters': [
          {'id': mine.id, 'name': 'Ganz anderer Meister'},
        ],
        'chapters': [
          {
            'id': 'c-1',
            'masterId': mine.id,
            'masterKind': 'own',
            'title': 'Kapitel',
            'transcription': 'Text',
          },
        ],
      });
      final r = await own.importJsonString(file);
      expect(r.mastersDuplicated, 1);
      expect(r.chaptersAdded, 1);
      final masters = await own.listMasters();
      expect(masters.map((m) => m.name).toSet(), {
        'Mein Meister',
        'Ganz anderer Meister',
      });
      final copy = masters.firstWhere((m) => m.name != 'Mein Meister');
      expect(copy.id, isNot(mine.id));
      // The chapter hangs under the copy, not under my master.
      expect((await own.getChapter('c-1'))!.masterId, copy.id);
      expect(await own.listChapters(masterId: mine.id), isEmpty);
    });

    test('old v1 files (no notes, no masterKind) still import', () async {
      final file = jsonEncode({
        'format': kOwnSourcesFormat,
        'formatVersion': 1,
        'masters': [
          {'id': 'm-1', 'name': 'Ulrich'},
        ],
        'chapters': [
          {'id': 'c-1', 'masterId': 'm-1', 'title': 'K1'},
          {'id': 'c-2', 'masterId': 'm-1', 'parentId': 'c-1', 'title': 'K2'},
          {'id': 'c-3', 'masterId': 'meyer', 'title': 'Zu Meyer'},
        ],
      });
      final preview = OwnFilePreview.of(OwnSourcesRepository.parseFile(file));
      expect(preview.ownMasterNames, ['Ulrich']);
      expect(preview.ownChapters, 2);
      expect(preview.additionChapters, 1);
      final r = await own.importJsonString(file);
      expect(r.mastersAdded, 1);
      expect(r.chaptersAdded, 3);
      expect((await own.getChapter('c-2'))!.parentId, 'c-1');
    });
  });

  group('selective export and import', () {
    Future<void> fill(OwnSourcesRepository o, LocalNotesRepository n) async {
      final m = await o.createMaster('Ulrich');
      final c = await o.saveChapter(
        masterId: m.id,
        title: 'Eigenes Kapitel',
        images: [OwnImageDraft(bytes: _img(3))],
      );
      await n.saveBody(NoteTargets.chapter, c.id, 'Notiz am eigenen Kapitel');
      await o.saveChapter(masterId: 'meyer', title: 'Ergänzung zu Meyer');
      await n.saveBody(NoteTargets.technique, 'zorn', 'Zornhau-Notiz');
      await n.addImage(
        targetType: NoteTargets.technique,
        targetId: 'zorn',
        bytes: _img(4),
      );
    }

    test('export writes only the chosen parts', () async {
      await fill(own, notes);
      Future<Map<String, dynamic>> export(OwnExportOptions o) async =>
          jsonDecode(await own.exportJsonString(options: o))
              as Map<String, dynamic>;

      final all = await export(const OwnExportOptions());
      expect(all['formatVersion'], 3);
      expect(all['masters'], hasLength(1));
      expect(all['chapters'], hasLength(2));
      expect(all['notes'], hasLength(2));

      final noImages = await export(const OwnExportOptions(images: false));
      for (final c in noImages['chapters'] as List) {
        expect(c['images'], isEmpty);
      }
      for (final n in noImages['notes'] as List) {
        expect(n['images'], isEmpty);
      }

      final noNotes = await export(const OwnExportOptions(notes: false));
      // Only the technique note survives (its picture), without text.
      final n = (noNotes['notes'] as List).single as Map;
      expect(n['targetId'], 'zorn');
      expect(n['body'], '');

      final onlyAdditions = await export(
        const OwnExportOptions(ownMasters: false),
      );
      expect(onlyAdditions['masters'], isEmpty);
      expect(
        (onlyAdditions['chapters'] as List).single['title'],
        'Ergänzung zu Meyer',
      );
      expect((onlyAdditions['notes'] as List).single['targetId'], 'zorn');
      expect(onlyAdditions['contents'], {
        'notes': true,
        'images': true,
        'ownMasters': false,
        'additions': true,
      });

      final onlyOwn = await export(const OwnExportOptions(additions: false));
      expect(onlyOwn['masters'], hasLength(1));
      expect((onlyOwn['chapters'] as List).single['title'], 'Eigenes Kapitel');
      expect(
        (onlyOwn['notes'] as List).single['body'],
        'Notiz am eigenen Kapitel',
      );
    });

    test('import takes only the chosen parts', () async {
      final file = await otherDeviceFile(fill);
      final preview = OwnFilePreview.of(OwnSourcesRepository.parseFile(file));
      expect(preview.ownMasterNames, ['Ulrich']);
      expect(preview.ownChapters, 1);
      expect(preview.additionChapters, 1);
      expect(preview.additionMasterNames, ['Joachim Meyer']);
      expect(preview.notesWithText, 2);
      expect(preview.images, 2);

      final r = await own.importJsonString(
        file,
        options: const OwnExportOptions(ownMasters: false, images: false),
      );
      expect(r.mastersAdded, 0);
      expect(await own.listMasters(), isEmpty);
      expect((await own.listChapters()).single.title, 'Ergänzung zu Meyer');
      final zorn = await notes.get(NoteTargets.technique, 'zorn');
      expect(zorn.body, 'Zornhau-Notiz');
      expect(zorn.images, isEmpty);

      // Later the rest: own master with chapter and its picture.
      final r2 = await own.importJsonString(file);
      expect(r2.mastersAdded, 1);
      expect(r2.chaptersAdded, 1);
      expect(r2.imagesAdded, 2);
      final ulrich = (await own.listMasters()).single;
      final ch = (await own.listChapters(masterId: ulrich.id)).single;
      expect((await own.imagesFor(ch.id)).single.bytes, _img(3));
    });
  });

  Widget app(Widget home) => ProviderScope(
    overrides: [
      hemaDatabaseProvider.overrideWith((ref) => db),
      contentSyncServiceProvider.overrideWith((ref) => null),
      mastersProvider.overrideWith((ref) async => const []),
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

  testWidgets('export from the sheet works after the sheet has closed', (
    tester,
  ) async {
    await tester.runAsync(() async {
      await own.createMaster('Ulrich');
      await notes.saveBody(NoteTargets.technique, 'zorn', 'Notiz');
    });
    await tester.pumpWidget(
      app(
        Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                key: const Key('open-sheet'),
                onPressed: () => showImportExportSheet(context),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byKey(const Key('open-sheet')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('export-own-sources')));
    await settle(tester);
    // The sheet is gone, the export selection is shown (no ref crash).
    expect(find.byKey(const Key('import-export-sheet')), findsNothing);
    expect(find.byKey(const Key('own-parts-dialog')), findsOneWidget);
    expect(find.text('Eigene Inhalte exportieren'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Abbrechen'));
    await settle(tester);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('import overview: counts, uncheck, import', (tester) async {
    late String file;
    await tester.runAsync(() async {
      file = await otherDeviceFile((o, n) async {
        await o.createMaster('Ulrich');
        await n.saveBody(NoteTargets.technique, 'zorn', 'Von Anna');
      });
    });
    late BuildContext ctx;
    await tester.pumpWidget(
      app(
        Builder(
          builder: (context) {
            ctx = context;
            return const Scaffold(body: SizedBox());
          },
        ),
      ),
    );
    final container = ProviderScope.containerOf(ctx, listen: false);
    final done = importOwnSourcesText(ctx, container, file);
    await settle(tester);
    expect(find.byKey(const Key('own-parts-dialog')), findsOneWidget);
    expect(find.text('Datei importieren'), findsOneWidget);
    expect(find.textContaining('Ulrich'), findsOneWidget);
    // No pictures in the file: that box is greyed out.
    final images = tester.widget<CheckboxListTile>(
      find.byKey(const Key('own-part-images')),
    );
    expect(images.onChanged, isNull);
    await tester.tap(find.byKey(const Key('own-part-own-masters')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('own-parts-confirm')));
    await settle(tester);
    await tester.runAsync(() => done);
    await settle(tester);
    expect(find.byKey(const Key('own-import-done')), findsOneWidget);
    await tester.runAsync(() async {
      expect(await own.listMasters(), isEmpty);
      expect((await notes.get(NoteTargets.technique, 'zorn')).body, 'Von Anna');
    });
    await tester.pumpWidget(const SizedBox());
  });
}
