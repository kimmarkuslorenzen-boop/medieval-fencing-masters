import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hema_app/auth/auth_service.dart';
import 'package:hema_app/config/app_config.dart';
import 'package:hema_app/config/features.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/data/repositories/content_repository.dart';
import 'package:hema_app/data/sync/content_mapper.dart';
import 'package:hema_app/data/sync/content_sync_service.dart';
import 'package:hema_app/data/sync/training_merge.dart';
import 'package:hema_app/data/sync/training_sync_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hema_app/data/local/local_notes_repository.dart';
import 'package:hema_app/data/local/own_sources_repository.dart';
import 'package:hema_app/data/local/favorites_repository.dart';

final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig.fromEnvironment();
});

final supabaseClientProvider = Provider<SupabaseClient?>((ref) {
  final config = ref.watch(appConfigProvider);
  if (!config.isConfigured) return null;
  try {
    return Supabase.instance.client;
  } catch (_) {
    return null;
  }
});

final hemaDatabaseProvider = Provider<HemaDatabase>((ref) {
  final db = HemaDatabase();
  ref.onDispose(db.close);
  return db;
});

final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  return ContentRepository(ref.watch(hemaDatabaseProvider));
});

final contentSyncServiceProvider = Provider<ContentSyncService?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) return null;
  return ContentSyncService(
    database: ref.watch(hemaDatabaseProvider),
    client: client,
  );
});

final localeOverrideProvider = NotifierProvider<LocaleOverride, String?>(
  LocaleOverride.new,
);

class LocaleOverride extends Notifier<String?> {
  @override
  String? build() => null;

  void setLang(String lang) => state = lang;
}

final localeLangProvider = Provider<String>((ref) {
  return ref.watch(localeOverrideProvider) ?? 'de';
});

class SyncController extends Notifier<AsyncValue<SyncReport?>> {
  @override
  AsyncValue<SyncReport?> build() => const AsyncValue.data(null);

  bool _running = false;

  Future<void> sync({bool force = false}) async {
    final service = ref.read(contentSyncServiceProvider);
    if (service == null) {
      state = AsyncValue.error(
        StateError('supabase-not-configured'),
        StackTrace.current,
      );
      return;
    }
    if (_running) return;
    _running = true;
    var catalogRefreshed = false;
    final progress = ref.read(syncProgressProvider.notifier);
    state = const AsyncValue.loading();
    try {
      state = await AsyncValue.guard(
        () => service.sync(
          force: force,
          onProgress: (p) {
            progress.set(p);
            // Masters, books, chapters and techniques are stored: show them
            // now while texts, translations and images keep loading.
            if (p.catalogReady && !catalogRefreshed) {
              catalogRefreshed = true;
              _invalidateCatalog();
            }
          },
        ),
      );
    } finally {
      _running = false;
      progress.set(null);
    }
    if (service.lastTimings.isNotEmpty) {
      debugPrint('[hema-sync] ${service.lastTimings}');
    }
    _invalidateCatalog();
    ref.invalidate(syncMetaProvider);
    ref.invalidate(workDetailProvider);
    ref.invalidate(chapterDetailProvider);
    ref.invalidate(unchapteredPassagesProvider);
    ref.invalidate(techniqueDetailProvider);
    ref.invalidate(searchResultsProvider);
  }

  void _invalidateCatalog() {
    ref.invalidate(mastersProvider);
    ref.invalidate(masterDetailProvider);
    ref.invalidate(worksProvider);
    ref.invalidate(worksForMasterProvider);
    ref.invalidate(techniquesProvider);
    ref.invalidate(weaponsProvider);
    ref.invalidate(worksWithChaptersForMasterProvider);
  }
}

final syncControllerProvider =
    NotifierProvider<SyncController, AsyncValue<SyncReport?>>(
      SyncController.new,
    );

class SyncProgressController extends Notifier<SyncProgress?> {
  @override
  SyncProgress? build() => null;

  void set(SyncProgress? value) => state = value;
}

/// Live progress of the running content sync (null when idle).
final syncProgressProvider =
    NotifierProvider<SyncProgressController, SyncProgress?>(
      SyncProgressController.new,
    );

final syncMetaProvider = FutureProvider<LocalSyncMetaData>((ref) {
  return ref.watch(hemaDatabaseProvider).readSyncMeta();
});

enum CatalogLoad { loading, failed, ready }

class CatalogStatus {
  const CatalogStatus(this.load, {this.progress, this.error});

  final CatalogLoad load;
  final SyncProgress? progress;
  final String? error;

  bool get isLoading => load == CatalogLoad.loading;
}

/// Whether the catalog screens may show their "nothing here" empty state.
///
/// While the device has never finished a sync, or a running sync has not
/// stored the catalog tables yet, screens show a spinner with progress
/// instead. A failed first sync is reported as an error, not as "empty".
final catalogStatusProvider = Provider<CatalogStatus>((ref) {
  if (ref.watch(contentSyncServiceProvider) == null) {
    return const CatalogStatus(CatalogLoad.ready);
  }
  final sync = ref.watch(syncControllerProvider);
  final progress = ref.watch(syncProgressProvider);
  final meta = ref.watch(syncMetaProvider).asData?.value;
  final hasCatalog = (meta?.lastContentVersion ?? 0) > 0;
  if (sync.isLoading) {
    if (progress?.catalogReady ?? false) {
      return const CatalogStatus(CatalogLoad.ready);
    }
    return CatalogStatus(CatalogLoad.loading, progress: progress);
  }
  if (sync.hasError) {
    return hasCatalog
        ? const CatalogStatus(CatalogLoad.ready)
        : CatalogStatus(CatalogLoad.failed, error: sync.error.toString());
  }
  final report = sync.asData?.value;
  if (report != null) {
    if (report.error != null && !hasCatalog) {
      return CatalogStatus(CatalogLoad.failed, error: report.error);
    }
    return const CatalogStatus(CatalogLoad.ready);
  }
  // No sync finished in this session yet; the app starts one right after
  // the first frame, so a device without a catalog is still loading.
  if (meta == null || !hasCatalog) {
    return const CatalogStatus(CatalogLoad.loading);
  }
  return const CatalogStatus(CatalogLoad.ready);
});

final mastersProvider = FutureProvider<List<MasterListItem>>((ref) {
  final lang = ref.watch(localeLangProvider);
  return ref.watch(contentRepositoryProvider).listMasters(lang: lang);
});

final masterDetailProvider = FutureProvider.family<MasterListItem?, String>((
  ref,
  id,
) {
  final lang = ref.watch(localeLangProvider);
  return ref.watch(contentRepositoryProvider).getMaster(id, lang: lang);
});

final worksForMasterProvider =
    FutureProvider.family<List<WorkListItem>, String>((ref, masterId) {
      final lang = ref.watch(localeLangProvider);
      return ref
          .watch(contentRepositoryProvider)
          .listWorks(lang: lang, masterId: masterId);
    });

final worksProvider = FutureProvider<List<WorkListItem>>((ref) {
  final lang = ref.watch(localeLangProvider);
  return ref.watch(contentRepositoryProvider).listWorks(lang: lang);
});

final workDetailProvider = FutureProvider.family<WorkDetail?, String>((
  ref,
  id,
) {
  final lang = ref.watch(localeLangProvider);
  return ref.watch(contentRepositoryProvider).getWork(id, lang: lang);
});

final worksWithChaptersForMasterProvider =
    FutureProvider.family<List<WorkDetail>, String>((ref, masterId) {
      final lang = ref.watch(localeLangProvider);
      return ref
          .watch(contentRepositoryProvider)
          .listWorksWithChaptersForMaster(masterId, lang: lang);
    });

final unchapteredPassagesProvider =
    FutureProvider.family<List<PassageView>, String>((ref, workId) {
      final lang = ref.watch(localeLangProvider);
      return ref
          .watch(contentRepositoryProvider)
          .listUnchapteredPassages(workId, lang: lang);
    });

final chapterDetailProvider = FutureProvider.family<ChapterDetail?, String>((
  ref,
  id,
) {
  final lang = ref.watch(localeLangProvider);
  return ref.watch(contentRepositoryProvider).getChapter(id, lang: lang);
});

class TechniqueFilter {
  const TechniqueFilter({this.weaponId, this.category, this.search});

  final String? weaponId;
  final String? category;
  final String? search;

  TechniqueFilter copyWith({
    String? weaponId,
    String? category,
    String? search,
    bool clearWeapon = false,
    bool clearCategory = false,
  }) {
    return TechniqueFilter(
      weaponId: clearWeapon ? null : (weaponId ?? this.weaponId),
      category: clearCategory ? null : (category ?? this.category),
      search: search ?? this.search,
    );
  }
}

class TechniqueFilterController extends Notifier<TechniqueFilter> {
  @override
  TechniqueFilter build() => const TechniqueFilter();

  void setWeapon(String? id) =>
      state = state.copyWith(weaponId: id, clearWeapon: id == null);

  void setCategory(String? category) => state = state.copyWith(
    category: category,
    clearCategory: category == null,
  );

  void setSearch(String? search) => state = state.copyWith(search: search);
}

final techniqueFilterProvider =
    NotifierProvider<TechniqueFilterController, TechniqueFilter>(
      TechniqueFilterController.new,
    );

final weaponsProvider = FutureProvider<List<WeaponOption>>((ref) {
  final lang = ref.watch(localeLangProvider);
  return ref.watch(contentRepositoryProvider).listWeapons(lang: lang);
});

final techniquesProvider = FutureProvider<List<TechniqueListItem>>((ref) {
  final lang = ref.watch(localeLangProvider);
  final filter = ref.watch(techniqueFilterProvider);
  return ref
      .watch(contentRepositoryProvider)
      .listTechniques(
        lang: lang,
        weaponId: filter.weaponId,
        category: filter.category,
        search: filter.search,
      );
});

final techniqueDetailProvider = FutureProvider.family<TechniqueDetail?, String>(
  (ref, id) {
    final lang = ref.watch(localeLangProvider);
    return ref.watch(contentRepositoryProvider).getTechnique(id, lang: lang);
  },
);

final trainingSessionsProvider = FutureProvider((ref) {
  return ref.watch(contentRepositoryProvider).listVisibleTrainingSessions();
});

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref.watch(supabaseClientProvider));
});

final authStateProvider = StreamProvider<AuthState?>((ref) {
  return ref.watch(authServiceProvider).authStateChanges();
});

final currentUserProvider = Provider<User?>((ref) {
  ref.watch(authStateProvider);
  return ref.watch(authServiceProvider).currentUser;
});

final trainingSyncServiceProvider = Provider<TrainingSyncService?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) return null;
  return TrainingSyncService(
    database: ref.watch(hemaDatabaseProvider),
    client: client,
  );
});

class TrainingSyncController extends Notifier<AsyncValue<TrainingSyncReport?>> {
  @override
  AsyncValue<TrainingSyncReport?> build() => const AsyncValue.data(null);

  Future<void>? _running;
  bool _again = false;

  /// One sync at a time. Every add/delete/pose save asks for a sync; two
  /// overlapping runs used to see a half-uploaded picture and delete it
  /// locally. A request that arrives while a run is active queues exactly
  /// one more run after it.
  ///
  /// While the account UI is hidden (kShowAccount == false) there is no way
  /// to see, switch or sign out of an account, so nothing is synced: a
  /// session left on the device must not upload or merge local training
  /// data unnoticed (review finding C1/S2).
  Future<void> sync() {
    if (!kShowAccount) return Future.value();
    final user = ref.read(currentUserProvider);
    final service = ref.read(trainingSyncServiceProvider);
    if (user == null || service == null) return Future.value();
    final running = _running;
    if (running != null) {
      _again = true;
      return running;
    }
    final run = _drain(service);
    _running = run;
    return run.whenComplete(() => _running = null);
  }

  Future<void> _drain(TrainingSyncService service) async {
    do {
      _again = false;
      state = const AsyncValue.loading();
      state = await AsyncValue.guard(service.sync);
      ref.invalidate(trainingSessionsProvider);
    } while (_again);
  }
}

final trainingSyncControllerProvider =
    NotifierProvider<TrainingSyncController, AsyncValue<TrainingSyncReport?>>(
      TrainingSyncController.new,
    );

final searchQueryProvider = Provider<String>((ref) => '');

final searchResultsProvider = FutureProvider.family<SearchResults, String>((
  ref,
  query,
) {
  final lang = ref.watch(localeLangProvider);
  return ref.watch(contentRepositoryProvider).search(query, lang: lang);
});

final localNotesRepositoryProvider = Provider<LocalNotesRepository>((ref) {
  return LocalNotesRepository(ref.watch(hemaDatabaseProvider));
});

final localNoteProvider = StreamProvider.family<LocalNoteBundle, NoteTarget>((
  ref,
  target,
) {
  return ref.watch(localNotesRepositoryProvider).watch(target.type, target.id);
});

final ownSourcesRepositoryProvider = Provider<OwnSourcesRepository>((ref) {
  return OwnSourcesRepository(ref.watch(hemaDatabaseProvider));
});

final ownMastersProvider = StreamProvider<List<UserMaster>>((ref) {
  return ref.watch(ownSourcesRepositoryProvider).watchMasters();
});

final ownMasterProvider = StreamProvider.family<UserMaster?, String>((ref, id) {
  return ref.watch(ownSourcesRepositoryProvider).watchMaster(id);
});

final ownChaptersForMasterProvider =
    StreamProvider.family<List<UserChapter>, String>((ref, masterId) {
      return ref
          .watch(ownSourcesRepositoryProvider)
          .watchChaptersForMaster(masterId);
    });

final allOwnChaptersProvider = StreamProvider<List<UserChapter>>((ref) {
  return ref.watch(ownSourcesRepositoryProvider).watchAllChapters();
});

final ownChapterProvider = StreamProvider.family<OwnChapterBundle?, String>((
  ref,
  id,
) {
  return ref.watch(ownSourcesRepositoryProvider).watchChapter(id);
});

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return FavoritesRepository(ref.watch(hemaDatabaseProvider));
});

/// Starred ids for `master` or `technique` (live).
final favoriteIdsProvider = StreamProvider.family<Set<String>, String>((
  ref,
  targetType,
) {
  return ref.watch(favoritesRepositoryProvider).watchIds(targetType);
});
