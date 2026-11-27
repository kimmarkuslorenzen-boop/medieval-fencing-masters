import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/chapter_notes_repository.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/sources/chapter_notes_panel.dart';

void main() {
  late HemaDatabase db;
  late ChapterNotesRepository repo;

  setUp(() {
    db = HemaDatabase.forExecutor(NativeDatabase.memory());
    repo = ChapterNotesRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('saves and reloads text notes per chapter id', () async {
    await repo.saveBody('ch-a', 'Meyer: first tempo.');
    await repo.saveBody('ch-b', 'other chapter');
    final a = await repo.get('ch-a');
    final b = await repo.get('ch-b');
    expect(a.body, 'Meyer: first tempo.');
    expect(b.body, 'other chapter');
    await repo.saveBody('ch-a', 'updated');
    expect((await repo.get('ch-a')).body, 'updated');
    expect((await repo.get('ch-b')).body, 'other chapter');
  });

  test('attaches and deletes local images without touching other chapters',
      () async {
    await repo.saveBody('ch-a', 'notes');
    final img = await repo.addImage(
      chapterId: 'ch-a',
      bytes: Uint8List.fromList(List<int>.generate(32, (i) => i)),
      mimeType: 'image/png',
    );
    expect((await repo.get('ch-a')).images, hasLength(1));
    expect((await repo.get('ch-a')).images.first.bytes, hasLength(32));
    expect((await repo.get('ch-b')).images, isEmpty);

    await repo.deleteImage(img.id);
    expect((await repo.get('ch-a')).images, isEmpty);
    expect((await repo.get('ch-a')).body, 'notes');
  });

  testWidgets('shows an editable notes field under the heading', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          hemaDatabaseProvider.overrideWith((ref) => db),
        ],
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

    expect((await repo.get('ch-widget')).body, 'Mein Einstieg in den Zornhau.');

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
