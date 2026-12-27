import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/bookmarks_repository.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/bookmarks/bookmark_button.dart';
import 'package:hema_app/ui/bookmarks/bookmarks_screen.dart';

void main() {
  test('several marks, one resume mark per work, removal', () async {
    final db = HemaDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = BookmarksRepository(db);
    await repo.setMark('p1', note: ' wichtig ');
    await repo.setMark('p2');
    await repo.setResume('w1', 'p1');
    await repo.setResume('w1', 'p2');
    final marks = await repo.watchMarks().first;
    expect(marks, {'p1': 'wichtig', 'p2': ''});
    expect(await repo.watchResumes().first, {'w1': 'p2'});
    final all = await repo.watchAll().first;
    expect(all.length, 3);
    expect(all.where((b) => b.isResume).single.passageId, 'p2');
    await repo.removeMark('p1');
    await repo.removeResume('w1');
    expect(await repo.watchMarks().first, {'p2': ''});
    expect(await repo.watchResumes().first, isEmpty);
  });

  testWidgets('button sets a bookmark, screen lists and removes it', (
    tester,
  ) async {
    final db = HemaDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [hemaDatabaseProvider.overrideWith((ref) => db)],
        child: const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                PassageBookmarkButton(passageId: 'p9', workId: 'w9'),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byKey(const Key('bookmark-p9')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('bookmark-note')), 'Zornhau');
    await tester.tap(find.byKey(const Key('bookmark-save')));
    await tester.pumpAndSettle();
    expect(await BookmarksRepository(db).watchMarks().first, {
      'p9': 'Zornhau',
    });
    expect(find.byIcon(Icons.bookmark), findsOneWidget);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [hemaDatabaseProvider.overrideWith((ref) => db)],
        child: const MaterialApp(home: BookmarksScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('bookmark-tile-bookmark-p9')), findsOneWidget);
    expect(find.textContaining('Zornhau'), findsOneWidget);
    await tester.tap(find.byKey(const Key('bookmark-delete-bookmark-p9')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('bookmarks-screen')), findsOneWidget);
    expect(find.byKey(const Key('bookmark-tile-bookmark-p9')), findsNothing);
  });
}
