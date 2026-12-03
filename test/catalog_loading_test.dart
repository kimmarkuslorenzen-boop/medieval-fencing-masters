import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hema_app/data/local/database.dart' hide Image;
import 'package:hema_app/data/sync/content_mapper.dart';
import 'package:hema_app/data/sync/content_sync_service.dart';
import 'package:hema_app/l10n/generated/app_localizations.dart';
import 'package:hema_app/providers/providers.dart';
import 'package:hema_app/ui/widgets/catalog_loading.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Sync stand-in: reports progress, then waits for [release].
class _FakeSync extends ContentSyncService {
  _FakeSync(HemaDatabase db, {this.fail = false})
    : super(
        database: db,
        client: SupabaseClient(
          'http://127.0.0.1:9',
          'test',
          authOptions: const AuthClientOptions(autoRefreshToken: false),
        ),
      );

  final bool fail;
  final release = Completer<void>();
  final catalogStep = Completer<void>();

  @override
  Future<SyncReport> sync({
    bool force = false,
    SyncProgressCallback? onProgress,
  }) async {
    onProgress?.call(
      const SyncProgress(
        phase: SyncPhase.catalog,
        tablesDone: 8,
        tablesTotal: 22,
      ),
    );
    await catalogStep.future;
    onProgress?.call(
      const SyncProgress(
        phase: SyncPhase.texts,
        tablesDone: 18,
        tablesTotal: 22,
        catalogReady: true,
      ),
    );
    await release.future;
    if (fail) {
      return const SyncReport(
        remoteVersion: 5,
        localVersionBefore: 0,
        counts: {},
        skipped: false,
        error: 'offline',
      );
    }
    return const SyncReport(
      remoteVersion: 5,
      localVersionBefore: 0,
      counts: {},
      skipped: false,
    );
  }
}

Widget _host(ProviderContainer container) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      locale: const Locale('de'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(
        body: CatalogEmptyOrLoading(emptyMessage: 'Noch keine Meister'),
      ),
    ),
  );
}

void main() {
  late HemaDatabase db;

  setUp(() {
    db = HemaDatabase.forExecutor(NativeDatabase.memory());
  });
  tearDown(() => db.close());

  testWidgets(
    'first start shows spinner with progress, never the empty state',
    (tester) async {
      final fake = _FakeSync(db);
      final container = ProviderContainer(
        overrides: [
          hemaDatabaseProvider.overrideWith((ref) => db),
          contentSyncServiceProvider.overrideWith((ref) => fake),
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(_host(container));
      await tester.runAsync(() => container.read(syncMetaProvider.future));
      await tester.pump();

      // Never synced, sync not started yet: spinner.
      expect(find.byKey(const Key('catalog-loading')), findsOneWidget);
      expect(find.text('Noch keine Meister'), findsNothing);

      final running = container.read(syncControllerProvider.notifier).sync();
      await tester.pump();
      expect(find.byKey(const Key('catalog-loading')), findsOneWidget);
      expect(find.text('Katalog wird geladen … 8/22'), findsOneWidget);
      expect(find.text('Noch keine Meister'), findsNothing);

      fake.catalogStep.complete();
      await tester.pump();
      // Catalog stored: screens render real data (here: genuinely none).
      expect(container.read(catalogStatusProvider).isLoading, isFalse);

      fake.release.complete();
      await tester.runAsync(() => running);
      await tester.pump();
      expect(find.text('Noch keine Meister'), findsOneWidget);
      expect(find.byKey(const Key('catalog-loading')), findsNothing);
    },
  );

  testWidgets('a failed first sync shows the error, not the empty state', (
    tester,
  ) async {
    final fake = _FakeSync(db, fail: true);
    final container = ProviderContainer(
      overrides: [
        hemaDatabaseProvider.overrideWith((ref) => db),
        contentSyncServiceProvider.overrideWith((ref) => fake),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(_host(container));
    final running = container.read(syncControllerProvider.notifier).sync();
    fake.catalogStep.complete();
    fake.release.complete();
    await tester.runAsync(() => running);
    await tester.runAsync(() => container.read(syncMetaProvider.future));
    await tester.pump();
    expect(find.byKey(const Key('catalog-load-failed')), findsOneWidget);
    expect(find.textContaining('offline'), findsOneWidget);
    expect(find.text('Noch keine Meister'), findsNothing);
  });

  testWidgets(
    'a list still re-querying keeps the spinner, not the empty state',
    (tester) async {
      final container = ProviderContainer(
        overrides: [
          hemaDatabaseProvider.overrideWith((ref) => db),
          contentSyncServiceProvider.overrideWith((ref) => null),
        ],
      );
      addTearDown(container.dispose);
      Widget host(bool refreshing) => UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: const Locale('de'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: CatalogEmptyOrLoading(
              emptyMessage: 'Noch keine Meister',
              refreshing: refreshing,
            ),
          ),
        ),
      );
      await tester.pumpWidget(host(true));
      expect(find.byKey(const Key('catalog-loading')), findsOneWidget);
      expect(find.text('Noch keine Meister'), findsNothing);
      await tester.pumpWidget(host(false));
      expect(find.text('Noch keine Meister'), findsOneWidget);
    },
  );

  test('no Supabase config: catalog is "ready" so screens can show hints', () {
    final container = ProviderContainer(
      overrides: [
        hemaDatabaseProvider.overrideWith((ref) => db),
        contentSyncServiceProvider.overrideWith((ref) => null),
      ],
    );
    addTearDown(container.dispose);
    expect(container.read(catalogStatusProvider).load, CatalogLoad.ready);
  });
}
