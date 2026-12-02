import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/repositories/content_repository.dart';

void main() {
  test('passages without chapter are counted and listed', () async {
    final db = HemaDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);
    await db
        .into(db.masters)
        .insert(
          MastersCompanion.insert(
            id: 'm1',
            name: 'Talhoffer',
            contentVersion: 1,
          ),
        );
    await db
        .into(db.manuscripts)
        .insert(
          ManuscriptsCompanion.insert(
            id: 'w1',
            title: 'Coburg',
            contentVersion: 1,
          ),
        );
    for (var i = 0; i < 3; i++) {
      await db
          .into(db.textPassages)
          .insert(
            TextPassagesCompanion.insert(
              id: 'p$i',
              manuscriptId: 'w1',
              sortOrder: i,
              contentVersion: 1,
              originalText: Value('Text $i'),
            ),
          );
    }
    final repo = ContentRepository(db);
    final work = await repo.getWork('w1');
    expect(work!.chapters, isEmpty);
    expect(work.unchapteredCount, 3);
    final list = await repo.listUnchapteredPassages('w1');
    expect(list.map((p) => p.id), ['p0', 'p1', 'p2']);
  });
}
