import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/ui/widgets/passage_image_widget.dart';

Widget wrap(Widget child, {Locale locale = const Locale('de')}) => MaterialApp(
  locale: locale,
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  home: Scaffold(body: SingleChildScrollView(child: child)),
);

PassageImageView view({
  String? review,
  String conf = 'certain',
  String source = 'Wiktenauer',
}) => PassageImageView(
  id: 'pi1',
  imageId: 'img1',
  publicUrl: 'https://example.invalid/x.jpg',
  folio: '12r',
  archiveName: 'Universitätsbibliothek Augsburg',
  viewerUrl: 'https://wiktenauer.com/wiki/File:Cod.I.6.4%C2%BA.3_012r.jpg',
  licenseCode: 'Public domain (laut Wiktenauer)',
  assignmentConfidence: conf,
  reviewStatus: review,
  attribution: AttributionView(
    id: 'a1',
    sourceName: source,
    sourceUrl: 'https://wiktenauer.com/wiki/Codex_Lew_(Cod.I.6.4%C2%BA.3)',
    author: 'Universitätsbibliothek Augsburg',
    licenseCode: 'Public domain (laut Wiktenauer)',
  ),
);

void main() {
  testWidgets('Wiktenauer image shows label, library, licence and both links', (
    t,
  ) async {
    await t.pumpWidget(wrap(PassageImageCard(image: view())));
    await t.pump();
    expect(find.text('Bild: Wiktenauer'), findsOneWidget);
    expect(find.text('Fol. 12r'), findsOneWidget);
    expect(
      find.textContaining('Universitätsbibliothek Augsburg'),
      findsWidgets,
    );
    expect(
      find.textContaining('Public domain (laut Wiktenauer)'),
      findsWidgets,
    );
    expect(find.byKey(const Key('wiktenauer-page-link')), findsOneWidget);
    expect(find.byKey(const Key('wiktenauer-file-link')), findsOneWidget);
    expect(find.byKey(const Key('image-ai-chip')), findsNothing);
  });

  testWidgets('unreviewed rule-based match shows (KI-generiert) chip', (
    t,
  ) async {
    await t.pumpWidget(
      wrap(
        PassageImageCard(
          image: view(review: 'unreviewed', conf: 'uncertain'),
        ),
      ),
    );
    await t.pump();
    expect(find.byKey(const Key('image-ai-chip')), findsOneWidget);
    expect(find.text('(KI-generiert)'), findsOneWidget);
    expect(find.text('Zuordnung unsicher'), findsOneWidget);
  });

  testWidgets('other sources keep the generic attribution block', (t) async {
    await t.pumpWidget(
      wrap(PassageImageCard(image: view(source: 'SLUB Dresden'))),
    );
    await t.pump();
    expect(find.byKey(const Key('wiktenauer-source')), findsNothing);
    expect(find.byKey(const Key('attribution-plain')), findsOneWidget);
  });

  testWidgets('English locale', (t) async {
    await t.pumpWidget(
      wrap(
        PassageImageCard(image: view(review: 'unreviewed')),
        locale: const Locale('en'),
      ),
    );
    await t.pump();
    expect(find.text('Image: Wiktenauer'), findsOneWidget);
    expect(find.text('(AI-generated)'), findsOneWidget);
  });
}
