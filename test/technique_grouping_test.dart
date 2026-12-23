import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/providers/training_providers.dart';
import 'package:hema_app/ui/sources/technique_grouping.dart';
import 'package:hema_app/ui/sources/techniques_list_screen.dart';

// Meyer's three "Eisenport" entries as in the live catalogue: two long sword
// (guard on 1.8r, devices on 1.40r) and one rapier (2.54r).
const _items = [
  TechniqueListItem(
    id: 't-ls-guard',
    originalName: 'Eisenport',
    modernName: 'Iron Gate',
    category: 'leger',
    weaponName: 'Langes Schwert',
    masterName: 'Joachim Meyer',
    folio: '1.8r',
  ),
  TechniqueListItem(
    id: 't-ls-plays',
    originalName: 'Eisenport',
    modernName: 'Iron Gate (devices)',
    category: 'leger',
    weaponName: 'Langes Schwert',
    masterName: 'Joachim Meyer',
    folio: '1.40r',
  ),
  TechniqueListItem(
    id: 't-rapier',
    originalName: 'Eisenport',
    modernName: 'Iron Gate',
    category: 'leger',
    weaponName: 'Rapier',
    masterName: 'Joachim Meyer',
    folio: '2.54r',
  ),
  TechniqueListItem(
    id: 't-ochs',
    originalName: 'Ochs',
    modernName: 'Ox',
    category: 'leger',
    weaponName: 'Langes Schwert',
    masterName: 'Joachim Meyer',
    folio: '1.7r',
  ),
];

Widget _app(HemaDatabase db) => ProviderScope(
  overrides: [
    hemaDatabaseProvider.overrideWith((ref) => db),
    contentSyncServiceProvider.overrideWith((ref) => null),
    weaponsProvider.overrideWith((ref) async => const []),
    techniquesProvider.overrideWith((ref) async => _items),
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
    home: const TechniquesListScreen(),
  ),
);

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  test('groups by original name, case-insensitive, first-seen order', () {
    final groups = groupTechniquesByName([
      ..._items,
      const TechniqueListItem(
        id: 't-x',
        originalName: ' eisenport ',
        modernName: 'Iron Gate',
        category: 'leger',
      ),
    ]);
    expect(groups.map((g) => g.map((t) => t.id).toList()).toList(), [
      ['t-ls-guard', 't-ls-plays', 't-rapier', 't-x'],
      ['t-ochs'],
    ]);
    expect(distinctValues(['Rapier', null, 'Rapier', '', 'Langes Schwert']), [
      'Rapier',
      'Langes Schwert',
    ]);
  });

  testWidgets('three Eisenport entries become one expandable entry', (
    tester,
  ) async {
    final db = HemaDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(_app(db));
    await _settle(tester);

    // Collapsed: one Eisenport title with the hit count, Ochs unchanged.
    expect(find.text('Eisenport'), findsOneWidget);
    expect(
      find.text('3 Treffer · Joachim Meyer · Langes Schwert, Rapier'),
      findsOneWidget,
    );
    expect(find.text('Ochs'), findsOneWidget);
    expect(
      find.byKey(const Key('technique-group-entry-t-rapier')),
      findsNothing,
    );

    // Expanded: one line per entry with weapon, master and folio.
    await tester.tap(find.text('Eisenport'));
    await _settle(tester);
    expect(
      find.text('Langes Schwert · Joachim Meyer · Bl.\u00a01.8r'),
      findsOneWidget,
    );
    expect(
      find.text('Langes Schwert · Joachim Meyer · Bl.\u00a01.40r'),
      findsOneWidget,
    );
    expect(
      find.text('Rapier · Joachim Meyer · Bl.\u00a02.54r'),
      findsOneWidget,
    );
    // The differing modern name is shown, so the two long sword entries
    // can be told apart.
    expect(find.text('Iron Gate (devices)'), findsOneWidget);
    // Each entry keeps its own star.
    expect(
      find.byKey(const Key('favorite-technique-t-rapier')),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 50));
  });

  testWidgets('selection mode opens groups and shows one checkbox per entry', (
    tester,
  ) async {
    // Tall window, so the opened groups and Ochs all fit on screen.
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = HemaDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(_app(db));
    await _settle(tester);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(TechniquesListScreen)),
    );
    container.read(exportSelectionProvider.notifier).start();
    await _settle(tester);
    for (final id in ['t-ls-guard', 't-ls-plays', 't-rapier', 't-ochs']) {
      expect(find.byKey(Key('technique-check-$id')), findsOneWidget);
    }
    await tester.tap(find.byKey(const Key('technique-check-t-rapier')));
    await _settle(tester);
    expect(container.read(exportSelectionProvider).selection.techniqueIds, {
      't-rapier',
    });
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
