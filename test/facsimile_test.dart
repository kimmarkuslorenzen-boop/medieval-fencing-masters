import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/repositories/content_repository.dart';
import 'package:hema_app/data/repositories/folio_ranges.dart';
import 'package:hema_app/data/sync/content_mapper.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/theme/app_theme.dart';
import 'package:hema_app/ui/widgets/facsimile_widget.dart';

const _getty = 'https://media.getty.edu/iiif/image';
const _cc0 = 'https://creativecommons.org/publicdomain/zero/1.0/';
const _credit =
    'The J. Paul Getty Museum, Los Angeles, Ms. Ludwig XV 13 (83.MR.183). '
    "Digital image courtesy of the Getty's Open Content Program (CC0 1.0).";

Future<HemaDatabase> _seed() async {
  final db = HemaDatabase.forExecutor(NativeDatabase.memory());
  await db
      .into(db.manuscripts)
      .insert(
        ManuscriptsCompanion.insert(
          id: 'ms1',
          title: 'Ms. Ludwig XV 13',
          contentVersion: 1,
        ),
      );
  await db
      .into(db.chapters)
      .insert(
        ChaptersCompanion.insert(
          id: 'c-dolch',
          manuscriptId: 'ms1',
          sortOrder: 1,
          slug: '04-dolch',
          origin: 'source',
          attributionId: 'a1',
          contentVersion: 1,
          titleSource: const Value('Dagger (9r – 10v, 12r – 12v)'),
        ),
      );
  await db
      .into(db.chapters)
      .insert(
        ChaptersCompanion.insert(
          id: 'c-none',
          manuscriptId: 'ms1',
          sortOrder: 2,
          slug: '99-ohne',
          origin: 'source',
          attributionId: 'a1',
          contentVersion: 1,
          titleSource: const Value('Without range'),
        ),
      );
  await db
      .into(db.sourceWorks)
      .insert(
        SourceWorksCompanion.insert(
          workId: 'fiore',
          title: 'Il Fior di Battaglia',
          contentVersion: 9,
          manuscriptId: const Value('ms1'),
          license: const Value(_cc0),
          attribution: const Value(_credit),
          sourceObjectUrl: const Value('https://www.getty.edu/art/x'),
        ),
      );
  // physical order differs from folio order: 12v sits at position 2.
  final rows = [
    ('012v', '12v', 2),
    ('009r', '9r', 20),
    ('009v', '9v', 21),
    ('010r', '10r', 22),
    ('010v', '10v', 23),
    ('011r', '11r', 24),
    ('012r', '12r', 26),
    ('013r', '13r', 27),
  ];
  for (final (folio, key, phys) in rows) {
    await db
        .into(db.sourceImages)
        .insert(
          SourceImagesCompanion.insert(
            id: 'img-$key',
            workId: 'fiore',
            contentVersion: 10,
            folio: Value(folio),
            matchKey: Value(key),
            physIndex: Value(phys),
            iiifServiceUrl: Value('$_getty/$key'),
            thumbnailUrl: Value('$_getty/$key/full/,300/0/default.jpg'),
            license: const Value(_cc0),
            attribution: const Value(_credit),
          ),
        );
  }
  return db;
}

Widget _wrap(Widget child) => MaterialApp(
  locale: const Locale('de'),
  theme: AppTheme.light(),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  home: Scaffold(body: SingleChildScrollView(child: child)),
);

void main() {
  group('folio ranges', () {
    test('parses ranges, single leaves and multiple parts', () {
      final r = parseFolioRanges('Mounted fencing (41r – 45v, 46v)');
      expect(r, hasLength(2));
      expect(r[0].start, const FolioKey(41, 0));
      expect(r[0].end, const FolioKey(45, 1));
      expect(r[1].start, const FolioKey(46, 1));
      expect(r[1].end, const FolioKey(46, 1));
      expect(
        parseFolioRanges('Baton (8v)').single.contains(const FolioKey(8, 1)),
        isTrue,
      );
    });

    test('a bare leaf spans recto and verso; junk is ignored', () {
      final r = parseFolioRanges('Foo (12)').single;
      expect(r.contains(const FolioKey(12, 0)), isTrue);
      expect(r.contains(const FolioKey(12, 1)), isTrue);
      expect(parseFolioRanges('No range'), isEmpty);
      expect(parseFolioRanges('Foo (see above)'), isEmpty);
      expect(parseFolioRanges(null), isEmpty);
    });

    test('recto sorts before verso, numbers numerically', () {
      final keys = [
        FolioKey.tryParse('10r')!,
        FolioKey.tryParse('009v')!,
        FolioKey.tryParse('9r')!,
      ]..sort();
      expect(keys.map((k) => k.toString()), ['9r', '9v', '10r']);
    });
  });

  test('mapper maps works and source_images rows', () {
    const mapper = ContentMapper();
    final w = mapper.sourceWork({
      'work_id': 'fiore',
      'manuscript_id': 'ms1',
      'title': 'T',
      'license': _cc0,
      'content_version': 157345,
    });
    expect(w.workId.value, 'fiore');
    expect(w.contentVersion.value, 157345);
    final s = mapper.sourceImage({
      'id': 'i1',
      'work_id': 'fiore',
      'match_key': '9r',
      'phys_index': 20,
      'institution_iiif_service_url': '$_getty/x',
      'content_version': 157253,
    });
    expect(s.matchKey.value, '9r');
    expect(s.physIndex.value, 20);
    expect(s.contentVersion.value, 157253);
  });

  group('repository', () {
    test(
      'chapter gets its pages in leaf order, with source and licence',
      () async {
        final db = await _seed();
        addTearDown(db.close);
        final repo = ContentRepository(db);
        final detail = await repo.getChapter('c-dolch');
        final f = detail!.facsimile!;
        expect(f.pages.map((p) => p.folio), [
          '9r',
          '9v',
          '10r',
          '10v',
          '12r',
          '12v',
        ]);
        expect(f.pageCount, 8);
        expect(f.licenseLabel, 'CC0 1.0');
        expect(f.attribution, contains('Getty'));
        final p = f.pages.first;
        expect(p.thumbnailUrl, endsWith('/full/,300/0/default.jpg'));
        expect(p.imageUrl, '$_getty/9r/full/,1400/0/default.jpg');
        expect(p.imageUrl, isNot(contains('/max/')));
        expect(p.licenseLabel, 'CC0 1.0');
      },
    );

    test(
      'chapter without a range has none; work overview has the count',
      () async {
        final db = await _seed();
        addTearDown(db.close);
        final repo = ContentRepository(db);
        expect((await repo.getChapter('c-none'))!.facsimile, isNull);
        final work = await repo.getWork('ms1');
        expect(work!.facsimile!.pageCount, 8);
        expect(work.facsimile!.pages, isEmpty);
      },
    );

    test('a book without a facsimile has none', () async {
      final db = await _seed();
      addTearDown(db.close);
      expect(
        await ContentRepository(db).facsimileForManuscript('other'),
        isNull,
      );
    });
  });

  testWidgets('strip shows heading, licence and source; tap opens viewer', (
    tester,
  ) async {
    final db = await _seed();
    addTearDown(db.close);
    final detail = await ContentRepository(db).getChapter('c-dolch');
    await tester.pumpWidget(_wrap(FacsimileStrip(info: detail!.facsimile!)));
    await tester.pump();
    expect(find.text('Faksimile: 6 Seiten dieses Kapitels'), findsOneWidget);
    expect(find.textContaining('Getty Museum'), findsWidgets);
    expect(find.text('Lizenz: CC0 1.0'), findsWidgets);
    expect(find.byKey(const Key('facsimile-page-9r')), findsOneWidget);
    await tester.tap(find.byKey(const Key('facsimile-page-9r')));
    await tester.pump();
    expect(find.byKey(const Key('facsimile-viewer-9r')), findsOneWidget);
    // credit is repeated inside the viewer
    expect(find.byKey(const Key('facsimile-credit')), findsAtLeastNWidgets(2));
    // rotate in 90 degree steps
    RotatedBox box() => tester.widget<RotatedBox>(
      find.descendant(
        of: find.byKey(const Key('facsimile-viewer-9r')),
        matching: find.byType(RotatedBox),
      ),
    );
    expect(box().quarterTurns, 0);
    await tester.tap(find.byKey(const Key('facsimile-rotate')));
    await tester.pump();
    expect(box().quarterTurns, 1);
  });
}
