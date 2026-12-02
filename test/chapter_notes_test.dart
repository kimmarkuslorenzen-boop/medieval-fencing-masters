import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/local/local_notes_repository.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/sources/chapter_notes_panel.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

void main() {
  late HemaDatabase db;
  late LocalNotesRepository repo;

  group('local notes', () {
    setUp(() {
      db = HemaDatabase.forExecutor(NativeDatabase.memory());
      repo = LocalNotesRepository(db);
    });

    tearDown(() async {
      await db.close();
    });

    test('saves and reloads text notes per chapter id', () async {
      await repo.saveBody(NoteTargets.chapter, 'ch-a', 'Meyer: first tempo.');
      await repo.saveBody(NoteTargets.chapter, 'ch-b', 'other chapter');
      final a = await repo.get(NoteTargets.chapter, 'ch-a');
      final b = await repo.get(NoteTargets.chapter, 'ch-b');
      expect(a.body, 'Meyer: first tempo.');
      expect(b.body, 'other chapter');
      await repo.saveBody(NoteTargets.chapter, 'ch-a', 'updated');
      expect((await repo.get(NoteTargets.chapter, 'ch-a')).body, 'updated');
      expect(
        (await repo.get(NoteTargets.chapter, 'ch-b')).body,
        'other chapter',
      );
    });

    test(
      'keeps chapter and technique notes with the same id isolated',
      () async {
        await repo.saveBody(NoteTargets.chapter, 'shared', 'chapter note');
        await repo.saveBody(NoteTargets.technique, 'shared', 'technique note');
        expect(
          (await repo.get(NoteTargets.chapter, 'shared')).body,
          'chapter note',
        );
        expect(
          (await repo.get(NoteTargets.technique, 'shared')).body,
          'technique note',
        );
      },
    );

    test(
      'attaches and deletes local images without touching other chapters',
      () async {
        await repo.saveBody(NoteTargets.chapter, 'ch-a', 'notes');
        final img = await repo.addImage(
          targetType: NoteTargets.chapter,
          targetId: 'ch-a',
          bytes: Uint8List.fromList(List<int>.generate(32, (i) => i)),
          mimeType: 'image/png',
        );
        expect(
          (await repo.get(NoteTargets.chapter, 'ch-a')).images,
          hasLength(1),
        );
        expect(
          (await repo.get(NoteTargets.chapter, 'ch-a')).images.first.bytes,
          hasLength(32),
        );
        expect((await repo.get(NoteTargets.chapter, 'ch-b')).images, isEmpty);
        expect((await repo.get(NoteTargets.technique, 'ch-a')).images, isEmpty);

        await repo.deleteImage(img.id);
        expect((await repo.get(NoteTargets.chapter, 'ch-a')).images, isEmpty);
        expect((await repo.get(NoteTargets.chapter, 'ch-a')).body, 'notes');
      },
    );
  }); // end group local notes

  test(
    'migrates existing chapter notes from schema 5 without data loss',
    () async {
      final raw = sqlite3.sqlite3.openInMemory();
      raw.execute('''
      CREATE TABLE chapter_notes (
        chapter_id TEXT NOT NULL PRIMARY KEY,
        body TEXT NOT NULL DEFAULT '',
        updated_at INTEGER NOT NULL
      );
    ''');
      raw.execute('''
      CREATE TABLE chapter_note_images (
        id TEXT NOT NULL PRIMARY KEY,
        chapter_id TEXT NOT NULL,
        local_path TEXT NULL,
        bytes BLOB NOT NULL,
        mime_type TEXT NOT NULL DEFAULT 'image/jpeg',
        sort_order INTEGER NOT NULL DEFAULT 0,
        created_at INTEGER NOT NULL
      );
    ''');
      // Drift stores DateTime as unix seconds.
      final now = DateTime.utc(2026, 11, 27).millisecondsSinceEpoch ~/ 1000;
      raw.execute(
        'INSERT INTO chapter_notes (chapter_id, body, updated_at) VALUES (?, ?, ?)',
        ['ch-kept', 'do not lose this', now],
      );
      raw.execute(
        'INSERT INTO chapter_note_images '
        '(id, chapter_id, bytes, mime_type, sort_order, created_at) '
        'VALUES (?, ?, ?, ?, ?, ?)',
        [
          'img-kept',
          'ch-kept',
          Uint8List.fromList([1, 2, 3, 4]),
          'image/png',
          0,
          now,
        ],
      );
      raw.execute('PRAGMA user_version = 5');

      final migrated = HemaDatabase.forExecutor(NativeDatabase.opened(raw));
      addTearDown(migrated.close);
      final migratedRepo = LocalNotesRepository(migrated);
      final kept = await migratedRepo.get(NoteTargets.chapter, 'ch-kept');
      expect(kept.body, 'do not lose this');
      expect(kept.images, hasLength(1));
      expect(kept.images.first.bytes, [1, 2, 3, 4]);

      await migratedRepo.saveBody(
        NoteTargets.technique,
        'tech-new',
        'technique after migration',
      );
      expect(
        (await migratedRepo.get(NoteTargets.technique, 'tech-new')).body,
        'technique after migration',
      );
      expect(
        (await migratedRepo.get(NoteTargets.chapter, 'ch-kept')).body,
        'do not lose this',
      );

      final leftover = await migrated
          .customSelect(
            "SELECT name FROM sqlite_master WHERE type = 'table' "
            "AND name IN ('chapter_notes', 'chapter_note_images')",
          )
          .get();
      expect(leftover, isEmpty);
    },
  );

  group('notes panel', () {
    late HemaDatabase db;
    late LocalNotesRepository repo;

    setUp(() {
      db = HemaDatabase.forExecutor(NativeDatabase.memory());
      repo = LocalNotesRepository(db);
    });

    tearDown(() async {
      await db.close();
    });

    testWidgets('shows an editable notes field under the heading', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [hemaDatabaseProvider.overrideWith((ref) => db)],
          child: const MaterialApp(
            locale: Locale('de'),
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(body: ChapterNotesPanel(chapterId: 'ch-widget')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('chapter-notes-panel')), findsOneWidget);
      expect(find.text('Eigene Notizen'), findsOneWidget);
      expect(find.byKey(const Key('chapter-notes-field')), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('chapter-notes-field')),
        'Mein Einstieg in den Zornhau.',
      );
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pumpAndSettle();

      expect(
        (await repo.get(NoteTargets.chapter, 'ch-widget')).body,
        'Mein Einstieg in den Zornhau.',
      );

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
    });

    testWidgets('shows the same notes field on a technique', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [hemaDatabaseProvider.overrideWith((ref) => db)],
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
              body: LocalNotesPanel.technique(techniqueId: 'tech-widget'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('technique-notes-panel')), findsOneWidget);
      expect(find.text('Eigene Notizen'), findsOneWidget);
      expect(find.byKey(const Key('technique-notes-field')), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('technique-notes-field')),
        'Abschneiden: eigener Kommentar.',
      );
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pumpAndSettle();

      expect(
        (await repo.get(NoteTargets.technique, 'tech-widget')).body,
        'Abschneiden: eigener Kommentar.',
      );
      expect(
        (await repo.get(NoteTargets.chapter, 'tech-widget')).body,
        isEmpty,
      );

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 50));
    });
  });
}
