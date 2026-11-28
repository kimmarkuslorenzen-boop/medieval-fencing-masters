import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/ui/widgets/attribution_widget.dart';

Widget wrap(Widget child, {Locale locale = const Locale('de')}) {
  return MaterialApp(
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: Scaffold(body: child),
  );
}

void main() {
  const attribution = AttributionView(
    id: 'attr-1',
    sourceName: 'HEMA Bookshelf',
    sourceUrl: 'https://www.hemabookshelf.com/meyer-translation',
    author: 'Michael Chidester',
    licenseCode: 'CC BY 4.0',
    licenseUrl: 'https://creativecommons.org/licenses/by/4.0/',
    attributionText: 'Meyer, Joachim. Transcribed by Michael Chidester. Medford: HEMA Bookshelf, 2023.',
  );

  testWidgets('shows author, licence and source in German', (tester) async {
    await tester.pumpWidget(
      wrap(const AttributionWidget(attribution: attribution)),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Michael Chidester'), findsWidgets);
    expect(find.textContaining('CC BY 4.0'), findsWidgets);
    expect(find.textContaining('HEMA Bookshelf'), findsWidgets);
    expect(find.text('Quelle und Lizenz'), findsOneWidget);
    expect(find.byKey(const Key('attribution-plain')), findsOneWidget);
    expect(find.textContaining('frei nutzbar mit Namensnennung'), findsWidgets);
    expect(find.byKey(const Key('attribution-info')), findsOneWidget);
    expect(find.byTooltip('Was bedeutet das?'), findsOneWidget);
    expect(find.byKey(const Key('attribution-link')), findsOneWidget);
    expect(find.byKey(const Key('attribution-license-link')), findsNothing);
    expect(find.text('Lizenztext öffnen'), findsNothing);
  });

  testWidgets('compact mode hides the title card chrome but keeps licence', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const AttributionWidget(attribution: attribution, compact: true)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Quelle und Lizenz'), findsNothing);
    expect(find.textContaining('CC BY 4.0'), findsWidgets);
    expect(find.text('Lizenztext öffnen'), findsNothing);
  });
}
