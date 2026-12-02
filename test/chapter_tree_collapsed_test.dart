import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/ui/sources/work_detail_screen.dart';

ChapterListItem _ch(
  String id,
  String title, [
  List<ChapterListItem> kids = const [],
]) {
  return ChapterListItem(
    id: id,
    manuscriptId: 'w',
    sortOrder: 0,
    slug: id,
    title: title,
    origin: 'source',
    children: kids,
  );
}

// Talhoffer-like tree: a top-level cell with nested folio groups.
final _tree = [
  _ch('ls', 'Langes Schwert', [
    _ch('f6', 'Fol. 6r–7v', [_ch('f6r', 'Zornhau (6r)')]),
    _ch('f8', 'Fol. 8r'),
  ]),
  _ch('ring', 'Ringen'),
];

Widget _host(Set<String> expanded) {
  return MaterialApp(
    locale: const Locale('de'),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: ListView(
        children: [
          for (final c in _tree)
            ChapterTreeTile(workId: 'w', chapter: c, expandedIds: expanded),
        ],
      ),
    ),
  );
}

void main() {
  testWidgets('chapters are collapsed by default, also at the top level', (
    tester,
  ) async {
    await tester.pumpWidget(_host(const {}));
    expect(find.text('Langes Schwert'), findsOneWidget);
    expect(find.text('Ringen'), findsOneWidget);
    expect(find.text('Fol. 6r–7v'), findsNothing);
    expect(find.text('Zornhau (6r)'), findsNothing);

    // Expands only on tap, one level at a time.
    await tester.tap(find.text('Langes Schwert'));
    await tester.pumpAndSettle();
    expect(find.text('Fol. 6r–7v'), findsOneWidget);
    expect(find.text('Fol. 8r'), findsOneWidget);
    expect(find.text('Zornhau (6r)'), findsNothing);
  });

  testWidgets('navigating to a chapter expands only the path to it', (
    tester,
  ) async {
    final path = chapterPathTo(_tree, 'f6r');
    expect(path, {'ls', 'f6', 'f6r'});
    await tester.pumpWidget(_host(path));
    await tester.pumpAndSettle();
    expect(find.text('Zornhau (6r)'), findsOneWidget);
    expect(find.text('Fol. 8r'), findsOneWidget); // sibling row, not expanded
    expect(find.text('Ringen'), findsOneWidget);
    expect(chapterPathTo(_tree, 'missing'), isEmpty);
    expect(chapterPathTo(_tree, null), isEmpty);
  });
}
