import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart' hide Image;

/// Small catalog: Talhoffer / one work / chapter "Ringen" (+ sub-chapter)
/// with techniques Zornhau, Krumphau (and Unterhau in the sub-chapter);
/// "Ohnequelle" has an incomplete attribution on purpose.
Future<void> seedTrainingCatalog(HemaDatabase db) async {
  await db
      .into(db.attributions)
      .insert(
        AttributionsCompanion.insert(
          id: 'a1',
          sourceName: 'Wiktenauer',
          licenseCode: 'CC BY-SA 4.0',
          approvalStatus: 'approved',
          contentVersion: 1,
          sourceUrl: const Value('https://wiktenauer.com'),
        ),
      );
  await db
      .into(db.masters)
      .insert(
        MastersCompanion.insert(
          id: 'm1',
          name: 'Hans Talhoffer',
          contentVersion: 1,
        ),
      );
  await db
      .into(db.manuscripts)
      .insert(
        ManuscriptsCompanion.insert(
          id: 'w1',
          title: 'Thott 290',
          masterId: const Value('m1'),
          contentVersion: 1,
        ),
      );
  for (final (id, parent, title, so) in [
    ('c1', null, 'Ringen', 0),
    ('c2', 'c1', 'Ringen II', 1),
  ]) {
    await db
        .into(db.chapters)
        .insert(
          ChaptersCompanion.insert(
            id: id,
            manuscriptId: 'w1',
            parentId: Value(parent),
            sortOrder: so,
            slug: id,
            origin: 'test',
            attributionId: 'a1',
            titleSource: Value(title),
            contentVersion: 1,
          ),
        );
  }
  final techniques = [
    ('t1', 'zornhau', 'Zornhau', 'c1', 'a1', 1),
    ('t2', 'krumphau', 'Krumphau', 'c1', 'a1', 2),
    ('t3', 'unterhau', 'Unterhau', 'c2', 'a1', 3),
    ('t4', 'ohnequelle', 'Ohnequelle', null, null, 4),
  ];
  for (final (id, slug, name, chapter, attr, so) in techniques) {
    await db
        .into(db.techniques)
        .insert(
          TechniquesCompanion.insert(
            id: id,
            category: 'hau',
            slug: slug,
            originalName: Value(name),
            attributionId: Value(attr),
            contentVersion: 1,
          ),
        );
    await db
        .into(db.techniqueTranslations)
        .insert(
          TechniqueTranslationsCompanion.insert(
            id: 'tr-$id',
            techniqueId: id,
            lang: 'de',
            name: name,
            contentVersion: 1,
          ),
        );
    await db
        .into(db.textPassages)
        .insert(
          TextPassagesCompanion.insert(
            id: 'p-$id',
            manuscriptId: 'w1',
            chapterId: Value(chapter),
            sortOrder: so,
            folioStart: Value('${so}r'),
            originalText: Value('Katalogtext $name'),
            contentVersion: 1,
          ),
        );
    await db
        .into(db.techniqueSources)
        .insert(
          TechniqueSourcesCompanion.insert(
            id: 's-$id',
            techniqueId: id,
            passageId: Value('p-$id'),
            role: const Value('definition'),
            contentVersion: 1,
          ),
        );
  }
}
