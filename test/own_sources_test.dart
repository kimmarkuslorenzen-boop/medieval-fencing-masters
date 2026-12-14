import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/local/local_notes_repository.dart';
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/data/local/own_sources_tree.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/own/own_chapter_editor_screen.dart';
import 'package:hema_app/ui/sources/chapter_detail_screen.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

Uint8List _png() => Uint8List.fromList(
  base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
  ),
);

Widget _app(HemaDatabase db, Widget home) {
  return ProviderScope(
    overrides: [hemaDatabaseProvider.overrideWith((ref) => db)],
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

void main() {
  test('schema 6 -> 7 adds own-source tables and keeps notes', () async {
    final raw = sqlite3.sqlite3.openInMemory();
    // Build a real schema, then strip it back to version 6.
    final v7 = HemaDatabase.forExecutor(
      NativeDatabase.opened(raw, closeUnderlyingOnClose: false),
    );
    final notes = LocalNotesRepository(v7);
    await notes.saveBody(NoteTargets.chapter, 'ch-kept', 'keep me');
    await notes.saveBody(NoteTargets.technique, 'tech-kept', 'keep me too');
    await notes.addImage(
      targetType: NoteTargets.chapter,
      targetId: 'ch-kept',
      bytes: Uint8List.fromList([9, 8, 7]),
    );
    await v7.close();
    raw.execute('DROP TABLE user_chapter_images');
    raw.execute('DROP TABLE user_chapters');
    raw.execute('DROP TABLE user_masters');
    raw.execute('PRAGMA user_version = 6');

    final migrated = HemaDatabase.forExecutor(NativeDatabase.opened(raw));
    addTearDown(migrated.close);
    final repo = LocalNotesRepository(migrated);
    final kept = await repo.get(NoteTargets.chapter, 'ch-kept');
    expect(kept.body, 'keep me');
    expect(kept.images.single.bytes, [9, 8, 7]);
    expect(
      (await repo.get(NoteTargets.technique, 'tech-kept')).body,
      'keep me too',
    );

    final own = OwnSourcesRepository(migrated);
    final m = await own.createMaster('Hans Testmeister');
    final c = await own.saveChapter(masterId: m.id, title: 'Erstes Kapitel');
    expect((await own.getChapter(c.id))!.title, 'Erstes Kapitel');
    final version = await migrated
        .customSelect('PRAGMA user_version')
        .getSingle();
    expect(version.read<int>('user_version'), migrated.schemaVersion);
  });

  group('OwnSourcesRepository', () {
    late HemaDatabase db;
    late OwnSourcesRepository repo;
    var tick = 0;

    setUp(() {
      db = HemaDatabase.forExecutor(NativeDatabase.memory());
      tick = 0;
      repo = OwnSourcesRepository(
        db,
        clock: () =>
            DateTime.utc(2026, 11, 28, 12).add(Duration(seconds: tick++)),
      );
    });

    tearDown(() => db.close());

    test('creates, edits, nests and deletes chapters', () async {
      final m = await repo.createMaster('  Eigener Meister ');
      expect(m.name, 'Eigener Meister');
      final parent = await repo.saveChapter(
        masterId: m.id,
        title: 'Langschwert',
        transcription: 'Wer dir oberhawet',
        images: [OwnImageDraft(bytes: _png(), mimeType: 'image/png')],
      );
      final child = await repo.saveChapter(
        masterId: m.id,
        parentId: parent.id,
        title: 'Zornhau',
        originalText: 'Zornhaw',
        translation: 'Der Zornhau ...',
      );
      expect(child.parentId, parent.id);
      expect(await repo.imagesFor(parent.id), hasLength(1));

      // A chapter cannot become a child of its own descendant.
      final loop = await repo.saveChapter(
        id: parent.id,
        masterId: m.id,
        parentId: child.id,
        title: 'Langschwert',
        images: [
          for (final i in await repo.imagesFor(parent.id))
            OwnImageDraft(id: i.id, bytes: Uint8List.fromList(i.bytes)),
          OwnImageDraft(bytes: _png()),
        ],
      );
      expect(loop.parentId, isNull);
      expect(loop.createdAt.isAtSameMomentAs(parent.createdAt), isTrue);
      expect(loop.updatedAt.isAfter(parent.updatedAt), isTrue);
      expect(await repo.imagesFor(parent.id), hasLength(2));

      final tree = buildOwnChapterTree(await repo.listChapters(masterId: m.id));
      expect(tree.single.title, 'Langschwert');
      expect(tree.single.origin, kOwnOrigin);
      expect(tree.single.children.single.title, 'Zornhau');

      // Notes on an own chapter are removed with it; children move up.
      await LocalNotesRepository(db)
          .saveBody(NoteTargets.chapter, parent.id, 'note');
      await repo.deleteChapter(parent.id);
      expect(await repo.getChapter(parent.id), isNull);
      expect(await repo.imagesFor(parent.id), isEmpty);
      expect((await repo.getChapter(child.id))!.parentId, isNull);
      expect(
        (await LocalNotesRepository(
          db,
        ).get(NoteTargets.chapter, parent.id)).body,
        '',
      );

      await repo.deleteMaster(m.id);
      expect(await repo.listChapters(), isEmpty);
      expect(await repo.listMasters(), isEmpty);
    });

    test('own chapters can hang under an official master id', () async {
      final c = await repo.saveChapter(
        masterId: 'official-meyer',
        title: 'Notiz',
      );
      expect(
        (await repo.listChapters(masterId: 'official-meyer')).single.id,
        c.id,
      );
    });

    test(
      'JSON export/import round trip with versioning and duplicates',
      () async {
        final m = await repo.createMaster('Eigener Meister');
        final a = await repo.saveChapter(
          masterId: m.id,
          title: 'Kapitel A',
          originalText: 'Original',
          transcription: 'Transkription',
          translation: 'Übersetzung',
          images: [OwnImageDraft(bytes: _png(), mimeType: 'image/png')],
        );
        await repo.saveChapter(
          masterId: m.id,
          parentId: a.id,
          title: 'Kapitel B',
        );
        await repo.saveChapter(masterId: 'official-meyer', title: 'Zu Meyer');

        final json = await repo.exportJsonString(
          officialMasterNames: {'official-meyer': 'Joachim Meyer'},
        );
        final decoded = jsonDecode(json) as Map<String, dynamic>;
        expect(decoded['format'], kOwnSourcesFormat);
        expect(decoded['formatVersion'], kOwnSourcesFormatVersion);
        expect(decoded['masters'], hasLength(1));
        expect(decoded['chapters'], hasLength(3));
        final meyer = (decoded['chapters'] as List)
            .cast<Map<String, dynamic>>()
            .firstWhere((c) => c['masterId'] == 'official-meyer');
        expect(meyer['masterKind'], 'official');
        expect(meyer['masterName'], 'Joachim Meyer');
        final withImage = (decoded['chapters'] as List)
            .cast<Map<String, dynamic>>()
            .firstWhere((c) => c['id'] == a.id);
        expect(
          base64Decode((withImage['images'] as List).single['data'] as String),
          _png(),
        );

        // Fresh device.
        final db2 = HemaDatabase.forExecutor(NativeDatabase.memory());
        addTearDown(db2.close);
        final repo2 = OwnSourcesRepository(db2);
        final first = await repo2.importJsonString(json);
        expect(first.mastersAdded, 1);
        expect(first.chaptersAdded, 3);
        final imported = await repo2.getChapter(a.id);
        expect(imported!.originalText, 'Original');
        expect(imported.translation, 'Übersetzung');
        expect((await repo2.imagesFor(a.id)).single.bytes, _png());
        final tree = buildOwnChapterTree(
          await repo2.listChapters(masterId: m.id),
        );
        expect(tree.single.children.single.title, 'Kapitel B');

        // Same file again: everything is already here unchanged.
        final again = await repo2.importJsonString(json);
        expect(again.added, 0);
        expect(again.merged, 0);
        expect(again.duplicated, 0);
        expect(again.skipped, 4);

        // Edited on the source device: nothing is overwritten, the edited
        // chapter is added again as a copy (new id).
        await repo.saveChapter(
          id: a.id,
          masterId: m.id,
          title: 'Kapitel A (neu)',
          images: const [],
        );
        final newer = await repo2.importJsonString(
          await repo.exportJsonString(),
        );
        expect(newer.chaptersDuplicated, 1);
        expect((await repo2.getChapter(a.id))!.title, 'Kapitel A');
        expect((await repo2.imagesFor(a.id)).single.bytes, _png());
        final titles = [
          for (final c in await repo2.listChapters(masterId: m.id)) c.title,
        ];
        expect(titles, containsAll(['Kapitel A', 'Kapitel A (neu)']));

        // Unsupported files are rejected.
        final future = Map<String, dynamic>.from(decoded)
          ..['formatVersion'] = kOwnSourcesFormatVersion + 1;
        expect(
          () => repo2.importJson(future),
          throwsA(isA<OwnSourcesFormatException>()),
        );
        expect(
          () => repo2.importJsonString('{"format":"other","formatVersion":1}'),
          throwsA(isA<OwnSourcesFormatException>()),
        );
        expect(
          () => repo2.importJsonString('not json'),
          throwsA(isA<OwnSourcesFormatException>()),
        );
      },
    );
  });

  group('own chapter UI', () {
    late HemaDatabase db;

    setUp(() => db = HemaDatabase.forExecutor(NativeDatabase.memory()));
    tearDown(() => db.close());

    testWidgets('reader shows badge, source line, text blocks and notes', (
      tester,
    ) async {
      final repo = OwnSourcesRepository(db);
      final m = await repo.createMaster('Eigener Meister');
      final chapter = await repo.saveChapter(
        masterId: m.id,
        title: 'Mein Zornhau',
        originalText: 'Wer dir oberhawet',
        transcription: 'Wer dir überhaut',
        translation: 'Wer von oben schlägt',
      );
      await tester.pumpWidget(
        _app(
          db,
          ChapterDetailScreen(workId: kOwnWorkId, chapterId: chapter.id),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Mein Zornhau'), findsOneWidget);
      expect(find.byKey(const Key('own-source-badge')), findsOneWidget);
      expect(find.text('Eigene Quelle'), findsOneWidget);
      expect(find.byKey(const Key('own-source-attribution')), findsOneWidget);
      expect(find.textContaining('Eigene Quelle (Nutzer)'), findsOneWidget);
      expect(find.byKey(const Key('passage-original-body')), findsOneWidget);
      expect(find.text('Wer dir überhaut'), findsOneWidget);
      expect(find.text('Wer von oben schlägt'), findsOneWidget);
      expect(find.byKey(const Key('ai-generated-label')), findsNothing);
      expect(find.byKey(const Key('own-chapter-edit')), findsOneWidget);
      await tester.scrollUntilVisible(
        find.byKey(const Key('chapter-notes-panel')),
        200,
      );
      expect(find.byKey(const Key('chapter-notes-panel')), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
    });

    testWidgets('editor creates a chapter with a new master', (tester) async {
      tester.view.physicalSize = const Size(1200, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: '/start',
        routes: [
          GoRoute(
            path: '/start',
            builder: (c, s) => Scaffold(
              body: Builder(
                builder: (ctx) => TextButton(
                  onPressed: () => ctx.push('/own/chapters/new'),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/own/chapters/new',
            builder: (c, s) => const OwnChapterEditorScreen(),
          ),
          GoRoute(
            path: '/sources/works/:id/chapters/:cid',
            builder: (c, s) => ChapterDetailScreen(
              workId: s.pathParameters['id']!,
              chapterId: s.pathParameters['cid']!,
            ),
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            hemaDatabaseProvider.overrideWith((ref) => db),
            mastersProvider.overrideWith(
              (ref) async => const [
                MasterListItem(id: 'official-meyer', name: 'Joachim Meyer'),
              ],
            ),
          ],
          child: MaterialApp.router(
            locale: const Locale('de'),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Neues eigenes Kapitel'), findsOneWidget);

      // Validation: master and title are required.
      await tester.tap(find.byKey(const Key('own-chapter-save')));
      await tester.pumpAndSettle();
      expect(find.text('Pflichtfeld'), findsNWidgets(2));

      await tester.tap(find.byKey(const Key('own-master-field')));
      await tester.pumpAndSettle();
      expect(find.text('Joachim Meyer').last, findsOneWidget);
      await tester.tap(find.text('Neuer Meister …').last);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('own-new-master-field')),
        'Meister Test',
      );
      await tester.enterText(
        find.byKey(const Key('own-title-field')),
        'Kapitel X',
      );
      await tester.enterText(
        find.byKey(const Key('own-transcription-field')),
        'Transkript X',
      );
      await tester.tap(find.byKey(const Key('own-chapter-save')));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      final repo = OwnSourcesRepository(db);
      final masters = await repo.listMasters();
      final chapters = await repo.listChapters();
      expect(masters.single.name, 'Meister Test');
      expect(chapters.single.title, 'Kapitel X');
      expect(chapters.single.masterId, masters.single.id);
      // Navigated to the reader of the new chapter.
      expect(find.byKey(const Key('own-source-badge')), findsOneWidget);
      expect(find.text('Transkript X'), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
    });
  });
}
