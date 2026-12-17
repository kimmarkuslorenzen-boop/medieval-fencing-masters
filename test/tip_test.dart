import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/tips/tip_store.dart';
import 'package:hema_app/ui/shell/app_menu.dart';

class _FakeTipStore implements TipStore {
  _FakeTipStore({
    this.products = const [
      TipProduct(id: 'tip_small', title: 'Small', price: '1,99 €'),
      TipProduct(id: 'tip_medium', title: 'Medium', price: '4,99 €'),
      TipProduct(id: 'tip_large', title: 'Large', price: '9,99 €'),
    ],
    this.result = TipResult.thanks,
  });

  final List<TipProduct> products;
  final TipResult result;
  final bought = <String>[];
  bool disposed = false;

  @override
  Future<List<TipProduct>> loadProducts() async => products;

  @override
  Future<TipResult> buy(TipProduct product) async {
    bought.add(product.id);
    return result;
  }

  @override
  void dispose() => disposed = true;
}

Widget _app({Locale locale = const Locale('de')}) => MaterialApp(
  locale: locale,
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(
    appBar: AppBar(title: const Text('Bücher'), actions: const [AppMenuButton()]),
  ),
);

Future<void> _openTipSheet(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('app-menu')));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('menu-tip')));
  await tester.pumpAndSettle();
}

void main() {
  tearDown(() => debugTipStoreFactory = null);

  test('tip product ids are the three consumables', () {
    expect(kTipProductIds, ['tip_small', 'tip_medium', 'tip_large']);
  });

  testWidgets('menu has no donation entry and no external payment link', (
    tester,
  ) async {
    debugTipStoreFactory = _FakeTipStore.new;
    await tester.pumpWidget(_app());
    await tester.tap(find.byKey(const Key('app-menu')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('menu-tip')), findsOneWidget);
    expect(find.byKey(const Key('menu-donate')), findsNothing);
  });

  testWidgets('tip sheet shows the store options with store prices', (
    tester,
  ) async {
    final store = _FakeTipStore();
    debugTipStoreFactory = () => store;
    await tester.pumpWidget(_app());
    await _openTipSheet(tester);
    expect(find.byKey(const Key('tip-sheet')), findsOneWidget);
    expect(find.text('Kleines Trinkgeld'), findsOneWidget);
    expect(find.text('Mittleres Trinkgeld'), findsOneWidget);
    expect(find.text('Großes Trinkgeld'), findsOneWidget);
    expect(find.text('1,99 €'), findsOneWidget);
    expect(find.text('9,99 €'), findsOneWidget);
    expect(store.bought, isEmpty);
  });

  testWidgets('buying a tip shows the thank-you and uses the product id', (
    tester,
  ) async {
    final store = _FakeTipStore();
    debugTipStoreFactory = () => store;
    await tester.pumpWidget(_app());
    await _openTipSheet(tester);
    await tester.tap(find.byKey(const Key('tip-option-tip_medium')));
    await tester.pumpAndSettle();
    expect(store.bought, ['tip_medium']);
    expect(find.byKey(const Key('tip-thanks')), findsOneWidget);
    expect(find.text('Vielen Dank für deine Unterstützung!'), findsOneWidget);
    await tester.tap(find.byKey(const Key('tip-close')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('tip-sheet')), findsNothing);
    expect(store.disposed, isTrue);
  });

  testWidgets('a failed purchase shows an error and keeps the options', (
    tester,
  ) async {
    debugTipStoreFactory = () => _FakeTipStore(result: TipResult.failed);
    await tester.pumpWidget(_app());
    await _openTipSheet(tester);
    await tester.tap(find.byKey(const Key('tip-option-tip_small')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('tip-failed')), findsOneWidget);
    expect(find.byKey(const Key('tip-option-tip_small')), findsOneWidget);
    expect(find.byKey(const Key('tip-thanks')), findsNothing);
  });

  testWidgets('a cancelled purchase keeps the options without an error', (
    tester,
  ) async {
    debugTipStoreFactory = () => _FakeTipStore(result: TipResult.canceled);
    await tester.pumpWidget(_app());
    await _openTipSheet(tester);
    await tester.tap(find.byKey(const Key('tip-option-tip_large')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('tip-canceled')), findsOneWidget);
    expect(find.byKey(const Key('tip-failed')), findsNothing);
    expect(find.byKey(const Key('tip-option-tip_large')), findsOneWidget);
  });

  testWidgets('without store products the sheet says tipping is unavailable', (
    tester,
  ) async {
    debugTipStoreFactory = () => _FakeTipStore(products: const []);
    await tester.pumpWidget(_app());
    await _openTipSheet(tester);
    expect(find.byKey(const Key('tip-unavailable')), findsOneWidget);
    expect(find.byKey(const Key('tip-option-tip_small')), findsNothing);
  });

  testWidgets('tip sheet is available in English', (tester) async {
    debugTipStoreFactory = _FakeTipStore.new;
    await tester.pumpWidget(_app(locale: const Locale('en')));
    await _openTipSheet(tester);
    expect(find.text('Small tip'), findsOneWidget);
    expect(find.text('Support the developer'), findsWidgets);
  });
}
