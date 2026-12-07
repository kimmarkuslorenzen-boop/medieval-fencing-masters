import 'dart:convert';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/data/repositories/content_repository.dart';
import 'package:hema_app/data/training/training_repository.dart';
import 'package:hema_app/data/training/training_transfer.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/ui/sources/chapter_detail_screen.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite3;

/// Work "w9": group "Langes Schwert" (g1) split into page entries 97r,
/// 97v, 98r (one passage each), followed by group "Ringen" (g2) with page
/// 99r. Passage of 98r is image-free text, 99r has no text at all.
Future<void> seedSplitWork(HemaDatabase db) async {
  await db
      .into(db.attributions)
      .insert(
        AttributionsCompanion.insert(
          id: 'a9',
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
          id: 'm9',
          name: 'Peter von Danzig',
          contentVersion: 1,
        ),
      );
  await db
      .into(db.manuscripts)
      .insert(
        ManuscriptsCompanion.insert(
          id: 'w9',
          title: 'Codex 44 A 8',
          masterId: const Value('m9'),
          contentVersion: 1,
        ),
      );
  final chapters = [
    ('g1', null, 'Langes Schwert', 'ls', 10),
    ('g1-1', 'g1', '97r', 'ls--p001', 20),
    ('g1-2', 'g1', '97v', 'ls--p002', 30),
    ('g1-3', 'g1', '98r', 'ls--p003', 40),
    ('g2', null, 'Ringen', 'ringen', 50),
    ('g2-1', 'g2', '99r', 'ringen--p001', 60),
  ];
  for (final (id, parent, title, slug, so) in chapters) {
    await db
        .into(db.chapters)
        .insert(
          ChaptersCompanion.insert(
            id: id,
            manuscriptId: 'w9',
            parentId: Value(parent),
            sortOrder: so,
            slug: slug,
            origin: 'source',
            attributionId: 'a9',
            titleSource: Value(title),
            contentVersion: 1,
          ),
        );
  }
  for (final (i, (cid, folio)) in [
    ('g1-1', '97r'),
    ('g1-2', '97v'),
    ('g1-3', '98r'),
    ('g2-1', '99r'),
  ].indexed) {
    await db
        .into(db.textPassages)
        .insert(
          TextPassagesCompanion.insert(
            id: 'pp$i',
            manuscriptId: 'w9',
            chapterId: Value(cid),
            sortOrder: i,
            folioStart: Value(folio),
            transcription: Value(folio == '99r' ? null : 'Text $folio'),
            attributionId: const Value('a9'),
            contentVersion: 1,
          ),
        );
  }
}

void main() {
  late HemaDatabase db;
  late TrainingRepository training;
  late ContentRepository content;

  setUp(() async {
    db = HemaDatabase.forExecutor(NativeDatabase.memory());
    training = TrainingRepository(db);
    content = ContentRepository(db);
    await seedSplitWork(db);
  });
  tearDown(() => db.close());

  group('passage blocks', () {
    test('snapshot names group + folio, carries source/licence, '
        'never the text', () async {
      final s = (await training.snapshotForPassage('pp1'))!;
      expect(s.passageId, 'pp1');
      expect(s.id, isEmpty);
      expect(s.name, '97v · Langes Schwert');
      expect(s.chapterTitle, 'Langes Schwert');
      expect(s.workTitle, 'Codex 44 A 8');
      expect(s.masterName, 'Peter von Danzig');
      expect(s.folio, '97v');
      expect(s.sourceName, 'Wiktenauer');
      expect(s.licenseCode, 'CC BY-SA 4.0');
      expect(s.lang, 'de');
      expect(s.missingAttribution(), isEmpty);
    });

    test('descriptive page chapter keeps its title, chapter = group', () async {
      await (db.update(db.chapters)..where((c) => c.id.equals('g2-1'))).write(
        const ChaptersCompanion(
          slug: Value('ringen-fol-99r'),
          titleSource: Value('fol. 99r / Tafel 1'),
        ),
      );
      final s = (await training.snapshotForPassage('pp3'))!;
      expect(s.name, 'fol. 99r / Tafel 1');
      expect(s.chapterTitle, 'Ringen');
      expect(s.folio, '99r');
    });

    test('add, list, session without technique progress', () async {
      final f = await training.createFolder('Danzig');
      await training.addPassageBlocks(f.id, [
        (await training.snapshotForPassage('pp0'))!,
        (await training.snapshotForPassage('pp1'))!,
      ]);
      final blocks = await training.listBlocks(f.id);
      expect(blocks.map((b) => b.block.passageId), ['pp0', 'pp1']);
      expect(blocks.every((b) => b.isPassage && !b.isFree), isTrue);
      expect(blocks.first.block.techniqueOrigin, TechniqueOrigin.passage);
      expect(blocks.first.block.techniqueId, isNull);
      final sid = await training.startSession(f.id);
      final entries = await training.sessionEntries(sid);
      expect(entries.map((e) => e.techniqueId), [null, null]);
      expect(entries.map((e) => e.blockId), blocks.map((b) => b.block.id));
      await training.finishSession(sid, doneTechniqueIds: const []);
      expect(await db.select(db.localTechniqueProgress).get(), isEmpty);
      expect(
        await training.readerRouteForPassage('pp1'),
        '/sources/works/w9/chapters/g1-2?passage=pp1',
      );
    });

    test(
      'chapter fallback: all passages of the group in reading order',
      () async {
        expect(await training.techniquesForChapter('g1'), isEmpty);
        final ps = await training.passagesForChapter('g1');
        expect(ps.map((p) => p.label), ['97r', '97v', '98r']);
      },
    );

    test('export holds id + attribution only; import resolves by id or '
        'makes a placeholder', () async {
      final f = await training.createFolder('Export');
      await training.addPassageBlocks(f.id, [
        (await training.snapshotForPassage('pp2'))!,
      ]);
      final plan = await TrainingExporter(training)
          .plan(TrainingSelection(folderIds: {f.id}));
      expect(plan.excluded, isEmpty);
      final json = TrainingExporter.buildJson(plan, includeUserImages: false);
      final text = jsonEncode(json);
      expect(text, isNot(contains('Text 98r')));
      final block = (json['folders'] as List).single['blocks'][0] as Map;
      expect(block['kind'], 'passage');
      expect((block['passage'] as Map)['id'], 'pp2');
      expect((block['passage'] as Map)['license'], {'code': 'CC BY-SA 4.0'});

      // Same catalog: resolved by id.
      final importer = TrainingImporter(db, training);
      final res = await importer.apply(
        TrainingImporter.parse(text),
        importedFrom: 'test',
        looseFolderBaseName: 'Lose',
      );
      expect(res.placeholders, 0);
      final imported = await training.listBlocks(res.folderIds.single);
      expect(imported.single.block.techniqueOrigin, TechniqueOrigin.passage);
      expect(imported.single.block.passageId, 'pp2');

      // Unknown passage id -> placeholder with the snapshot.
      final foreign = text.replaceAll('"pp2"', '"unknown-passage"');
      final res2 = await importer.apply(
        TrainingImporter.parse(foreign),
        importedFrom: 'test',
        looseFolderBaseName: 'Lose',
      );
      expect(res2.placeholders, 1);
      final ph = (await training.listBlocks(res2.folderIds.single)).single;
      expect(ph.block.techniqueOrigin, TechniqueOrigin.passageMissing);
      expect(ph.isPlaceholder, isTrue);
      expect(ph.block.sourceName, 'Wiktenauer');
      expect(ph.block.folio, '98r');
    });
  });

  group('split navigation', () {
    test('siblings, position, prev/next seamless across groups', () async {
      final d = (await content.getChapter('g1-2'))!;
      expect(d.parent!.title, 'Langes Schwert');
      expect(d.siblings.map((e) => e.title), ['97r', '97v', '98r']);
      expect(d.indexInGroup, 2);
      expect(d.previous!.id, 'g1-1');
      expect(d.next!.id, 'g1-3');
      final last = (await content.getChapter('g1-3'))!;
      expect(last.next!.id, 'g2-1');
      expect(last.next!.parentTitle, 'Ringen');
      final first = (await content.getChapter('g1-1'))!;
      expect(first.previous, isNull);
    });

    test('group page offers its first page; tree is batched with folio '
        'range for groups', () async {
      final g = (await content.getChapter('g1'))!;
      expect(g.firstReading!.id, 'g1-1');
      expect(g.siblings, isEmpty);
      expect(g.children, hasLength(3));
      final roots = await content.listChaptersForWork('w9');
      expect(roots.map((r) => r.title), ['Langes Schwert', 'Ringen']);
      expect(roots.first.folioLabel, '97r–98r');
      expect(roots.first.children.map((c) => c.passageCount), [1, 1, 1]);
    });

    testWidgets('nav bar shows "97v · 2/3" and the jump list', (tester) async {
      final d = (await tester.runAsync(() => content.getChapter('g1-2')))!;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('de'),
          home: Scaffold(
            bottomNavigationBar: ReaderNavBar(workId: 'w9', detail: d),
          ),
        ),
      );
      expect(find.text('97v · 2/3'), findsOneWidget);
      await tester.tap(find.byKey(const Key('reader-position')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('reader-jump-g1-1')), findsOneWidget);
      expect(find.byKey(const Key('reader-jump-g1-3')), findsOneWidget);
    });

    testWidgets('image-only passage: no empty transcription, no '
        '"translation pending"', (tester) async {
      const passage = PassageView(
        id: 'x',
        manuscriptId: 'w9',
        sortOrder: 0,
        folioStart: '2r',
        attribution: AttributionView(
          id: 'a',
          sourceName: 'BSB',
          licenseCode: 'Public Domain Mark 1.0',
        ),
        images: [
          PassageImageView(
            id: 'pi',
            imageId: 'i',
            publicUrl: 'https://example.org/x.jpg',
            sortOrder: 0,
            assignmentConfidence: 'certain',
          ),
        ],
      );
      await tester.pumpWidget(
        const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('de'),
          home: Scaffold(body: PassageCard(passage: passage)),
        ),
      );
      expect(find.byKey(const Key('passage-image-only')), findsOneWidget);
      expect(
        find.byKey(const Key('passage-transcription-heading')),
        findsNothing,
      );
      expect(find.byKey(const Key('translation-pending')), findsNothing);
    });
  });

  test('migration 10 -> 11 keeps blocks and adds passage_id', () async {
    final raw = sqlite3.sqlite3.openInMemory();
    final v11 = HemaDatabase.forExecutor(
      NativeDatabase.opened(raw, closeUnderlyingOnClose: false),
    );
    final r = TrainingRepository(v11);
    final f = await r.createFolder('Alt');
    await r.addFreeBlock(f.id, note: 'Aufwärmen');
    await v11.close();
    raw.execute('ALTER TABLE local_training_blocks DROP COLUMN passage_id');
    raw.execute('PRAGMA user_version = 10');

    final migrated = HemaDatabase.forExecutor(NativeDatabase.opened(raw));
    addTearDown(migrated.close);
    final blocks = await migrated.select(migrated.localTrainingBlocks).get();
    expect(blocks.single.note, 'Aufwärmen');
    expect(blocks.single.passageId, isNull);
    final cols = raw.select("PRAGMA table_info('local_training_blocks')");
    expect(cols.map((c) => c['name']), contains('passage_id'));
    await seedSplitWork(migrated);
    final r2 = TrainingRepository(migrated);
    await r2.addPassageBlocks(f.id, [(await r2.snapshotForPassage('pp0'))!]);
    expect((await r2.listBlocks(f.id)).last.block.passageId, 'pp0');
  });
}
