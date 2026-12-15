import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/ui/help/help_screen.dart';
import 'package:hema_app/ui/shell/app_menu.dart';
import 'package:url_launcher_platform_interface/link.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

class _FakeLauncher extends UrlLauncherPlatform {
  _FakeLauncher({this.result = true});
  final bool result;
  final launched = <String>[];

  @override
  LinkDelegate? get linkDelegate => null;

  @override
  Future<bool> canLaunch(String url) async => result;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    launched.add(url);
    return result;
  }
}

Widget _app(Widget home, {Locale locale = const Locale('de')}) => MaterialApp(
  locale: locale,
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

Widget _topBar() => Scaffold(
  appBar: AppBar(title: const Text('Bücher'), actions: const [AppMenuButton()]),
);

void main() {
  late UrlLauncherPlatform original;
  setUp(() => original = UrlLauncherPlatform.instance);
  tearDown(() => UrlLauncherPlatform.instance = original);

  test('PayPal donation URL and mailto link', () {
    expect(
      kDonateUri.toString(),
      'https://www.paypal.com/donate/?business=kim.lorenzen%40gmx.net'
      '&currency_code=EUR',
    );
  });

  testWidgets('top bar menu offers Hilfe, Spenden, Kontakt & Anregungen', (
    tester,
  ) async {
    await tester.pumpWidget(_app(_topBar()));
    expect(find.byKey(const Key('app-menu')), findsOneWidget);
    expect(find.byIcon(Icons.more_vert), findsOneWidget);
    await tester.tap(find.byKey(const Key('app-menu')));
    await tester.pumpAndSettle();
    expect(find.text('Hilfe'), findsOneWidget);
    expect(find.text('Spenden'), findsOneWidget);
    expect(find.text('Kontakt & Anregungen'), findsOneWidget);
    expect(find.byIcon(Icons.favorite_outline), findsOneWidget);
    expect(find.byIcon(Icons.mail_outline), findsOneWidget);
  });

  testWidgets('Hilfe opens the help with expandable sections', (tester) async {
    await tester.pumpWidget(_app(_topBar()));
    await tester.tap(find.byKey(const Key('app-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('menu-help')));
    await tester.pumpAndSettle();
    expect(find.byType(HelpScreen), findsOneWidget);
    expect(find.text('Hilfe & Anleitung'), findsOneWidget);
    final seen = <String>{};
    for (final id in [
      'nav',
      'chapters',
      'sources',
      'language',
      'training',
      'images',
      'transfer',
      'offline',
      'support',
    ]) {
      final f = find.byKey(Key('help-section-$id'));
      await tester.scrollUntilVisible(
        f,
        150,
        scrollable: find.byType(Scrollable).first,
      );
      expect(f, findsOneWidget, reason: id);
      seen.add(id);
    }
    expect(seen, hasLength(9));
    await tester.scrollUntilVisible(
      find.byKey(const Key('help-section-training')),
      -150,
      scrollable: find.byType(Scrollable).first,
    );
    // Sections start closed and open on tap.
    expect(find.textContaining('Nach oben, Nach unten'), findsNothing);
    await tester.tap(find.byKey(const Key('help-section-training')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Nach oben, Nach unten'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const Key('help-section-images')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byKey(const Key('help-section-images')));
    await tester.pumpAndSettle();
    expect(
      find.textContaining(
        'Eigene Bilder nur auf diesem Gerät, nicht im öffentlichen Katalog',
      ),
      findsOneWidget,
    );
  });

  testWidgets('help is available in English too', (tester) async {
    await tester.pumpWidget(
      _app(const HelpScreen(), locale: const Locale('en')),
    );
    expect(find.text('Help & guide'), findsOneWidget);
    expect(find.text('Training: folders, blocks and sessions'), findsOneWidget);
  });

  testWidgets('Spenden asks first, then opens PayPal externally', (
    tester,
  ) async {
    final fake = _FakeLauncher();
    UrlLauncherPlatform.instance = fake;
    await tester.pumpWidget(_app(_topBar()));
    await tester.tap(find.byKey(const Key('app-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('menu-donate')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('donate-open')), findsOneWidget);
    expect(fake.launched, isEmpty);
    // Cancel does not leave the app.
    await tester.tap(find.text('Abbrechen'));
    await tester.pumpAndSettle();
    expect(fake.launched, isEmpty);

    await tester.tap(find.byKey(const Key('app-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('menu-donate')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('donate-open')));
    await tester.pumpAndSettle();
    expect(fake.launched, [kDonateUri.toString()]);
  });

  testWidgets('Kontakt opens a mail draft with subject and version', (
    tester,
  ) async {
    final fake = _FakeLauncher();
    UrlLauncherPlatform.instance = fake;
    await tester.pumpWidget(_app(_topBar()));
    await tester.tap(find.byKey(const Key('app-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('menu-contact')));
    await tester.pumpAndSettle();
    expect(fake.launched, hasLength(1));
    final uri = Uri.parse(fake.launched.single);
    expect(uri.scheme, 'mailto');
    expect(uri.path, 'kim.lorenzen@gmx.net');
    expect(
      uri.queryParameters['subject'],
      'Medieval Fencing Masters – Anregung',
    );
    expect(
      uri.queryParameters['body'],
      contains('App-Version: 1.02 (Build 4)'),
    );
    expect(find.byKey(const Key('contact-dialog')), findsNothing);
  });

  testWidgets('without a mail app the address is shown and can be copied', (
    tester,
  ) async {
    UrlLauncherPlatform.instance = _FakeLauncher(result: false);
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    await tester.pumpWidget(_app(_topBar()));
    await tester.tap(find.byKey(const Key('app-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('menu-contact')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('contact-dialog')), findsOneWidget);
    expect(find.text('kim.lorenzen@gmx.net'), findsOneWidget);
    await tester.tap(find.byKey(const Key('contact-copy')));
    await tester.pumpAndSettle();
    expect(copied, 'kim.lorenzen@gmx.net');
  });
}
