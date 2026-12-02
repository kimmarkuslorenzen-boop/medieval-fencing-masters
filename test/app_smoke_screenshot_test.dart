import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/app.dart';
import 'package:hema_app/config/app_config.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/providers/providers.dart';

Future<void> _seed(HemaDatabase db) async {
  await db
      .into(db.attributions)
      .insert(
        AttributionsCompanion.insert(
          id: 'attr-1',
          sourceName: 'Wiktenauer',
          author: const Value('Michael Chidester'),
          licenseCode: 'CC BY 4.0',
          licenseUrl: const Value(
            'https://creativecommons.org/licenses/by/4.0/',
          ),
          sourceUrl: const Value('https://wiktenauer.com'),
          attributionText: const Value('Transkription, CC BY 4.0.'),
          approvalStatus: 'approved',
          contentVersion: 1,
        ),
      );
  await db
      .into(db.masters)
      .insert(
        MastersCompanion.insert(
          id: 'master-meyer',
          name: 'Joachim Meyer',
          birth: const Value('ca. 1537'),
          death: const Value('1571'),
          attributionId: const Value('attr-1'),
          contentVersion: 1,
        ),
      );
  await db
      .into(db.masters)
      .insert(
        MastersCompanion.insert(
          id: 'master-talhoffer',
          name: 'Hans Talhoffer',
          attributionId: const Value('attr-1'),
          contentVersion: 1,
        ),
      );
  await db
      .into(db.manuscripts)
      .insert(
        ManuscriptsCompanion.insert(
          id: 'work-meyer',
          title: 'Gründtliche Beschreibung der Kunst des Fechtens',
          dating: const Value('1570'),
          shelfmark: const Value('Milit.111'),
          masterId: const Value('master-meyer'),
          attributionId: const Value('attr-1'),
          contentVersion: 1,
        ),
      );
}

Future<void> _writePng(WidgetTester tester, String path) async {
  final box = tester.renderObject<RenderRepaintBoundary>(
    find.byKey(const Key('screenshot-boundary')),
  );
  await tester.runAsync(() async {
    final image = await box.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    expect(bytes, isNotNull);
    final file = File(path);
    file.parent.createSync(recursive: true);
    await file.writeAsBytes(bytes!.buffer.asUint8List());
  });
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('seeded app shows masters and can be screenshotted', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3;
    tester.platformDispatcher.localeTestValue = const Locale('de');
    tester.platformDispatcher.localesTestValue = [const Locale('de')];
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    final db = HemaDatabase.forExecutor(NativeDatabase.memory());
    addTearDown(db.close);
    await _seed(db);

    await tester.pumpWidget(
      RepaintBoundary(
        key: const Key('screenshot-boundary'),
        child: ProviderScope(
          overrides: [
            appConfigProvider.overrideWith(
              (ref) => const AppConfig(
                supabaseUrl: 'https://example.invalid',
                supabaseAnonKey: 'local-screenshot-placeholder',
              ),
            ),
            hemaDatabaseProvider.overrideWith((ref) => db),
            contentSyncServiceProvider.overrideWith((ref) => null),
          ],
          child: const HemaApp(showDebugBanner: false),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Bücher'), findsWidgets);
    expect(find.text('Joachim Meyer'), findsOneWidget);
    expect(find.text('Hans Talhoffer'), findsOneWidget);
    expect(find.textContaining('CC BY 4.0'), findsWidgets);
    expect(find.text('Techniken'), findsWidgets);
    expect(find.text('Training'), findsOneWidget);

    expect(find.byKey(const Key('add-own-chapter')), findsOneWidget);

    await _writePng(tester, 'docs/screenshots/masters_tab.png');
    // Dispose Drift stream queries (own sources) before the DB closes.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
  });
}
