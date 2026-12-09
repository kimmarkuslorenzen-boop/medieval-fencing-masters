import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/sync/content_mapper.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Content tables pulled over the public (RLS-filtered) API.
/// Scans (`manuscript_pages`, `scan_packages`, `media_assets`) are excluded
/// on purpose: the app stores only texts and external archive links.
const kSyncedTables = <String>[
  'attributions',
  'archives',
  'traditions',
  'tradition_translations',
  'weapons',
  'weapon_translations',
  'masters',
  'master_translations',
  'manuscripts',
  'manuscript_translations',
  'chapters',
  'chapter_translations',
  'text_passages',
  'passage_translations',
  'digital_exemplars',
  'techniques',
  'technique_translations',
  'technique_sources',
  'glossary_terms',
  'glossary_translations',
  'images',
  'passage_images',
  'works',
  'source_images',
];

typedef RowUpserter = Future<void> Function(List<Map<String, dynamic>> rows);

/// Tables the catalog screens (masters, books, chapter trees, techniques)
/// need. They are pulled first; once all are in, the UI is refreshed while
/// texts, translations and image metadata keep loading in the background.
const kCatalogTables = <String>{
  'attributions',
  'archives',
  'traditions',
  'tradition_translations',
  'weapons',
  'weapon_translations',
  'masters',
  'master_translations',
  'manuscripts',
  'manuscript_translations',
  'chapters',
  'chapter_translations',
  'techniques',
  'technique_translations',
  'technique_sources',
  'digital_exemplars',
  'glossary_terms',
  'glossary_translations',
  'works',
};

/// Explicit column lists (exactly what [ContentMapper] reads), so new or
/// heavy server-side columns never inflate the download.
const kSyncColumns = <String, String>{
  'attributions':
      'id,source_name,source_url,author,license_code,license_url,retrieved_at,'
      'attribution_text,modifications,approval_status,created_at,updated_at,'
      'content_version',
  'archives':
      'id,name,city,country,website,created_at,updated_at,content_version',
  'traditions': 'id,slug,attribution_id,created_at,updated_at,content_version',
  'tradition_translations':
      'id,tradition_id,lang,name,description,attribution_id,created_at,'
      'updated_at,content_version',
  'weapons': 'id,slug,attribution_id,created_at,updated_at,content_version',
  'weapon_translations':
      'id,weapon_id,lang,name,description,attribution_id,created_at,updated_at,'
      'content_version',
  'masters':
      'id,name,name_variants,birth,death,tradition_id,attribution_id,'
      'created_at,updated_at,content_version',
  'master_translations':
      'id,master_id,lang,bio,attribution_id,created_at,updated_at,'
      'content_version',
  'manuscripts':
      'id,title,shelfmark,archive_id,dating,original_language,master_id,'
      'attribution_id,created_at,updated_at,content_version',
  'manuscript_translations':
      'id,manuscript_id,lang,title,description,attribution_id,created_at,'
      'updated_at,content_version',
  'chapters':
      'id,manuscript_id,parent_id,sort_order,slug,title_source,origin,'
      'attribution_id,created_at,updated_at,content_version',
  'chapter_translations':
      'id,chapter_id,lang,title,created_at,updated_at,content_version',
  'text_passages':
      'id,manuscript_id,folio_start,folio_end,chapter_id,sort_order,'
      'original_text,transcription,attribution_id,created_at,updated_at,'
      'content_version',
  'passage_translations':
      'id,passage_id,lang,text,translator,attribution_id,created_at,updated_at,'
      'content_version,is_ai_generated,review_status,generator',
  'digital_exemplars':
      'id,manuscript_id,archive_id,shelfmark,archive_original_url,'
      'iiif_manifest_url,license_code,license_url,is_primary,notes,'
      'attribution_id,created_at,updated_at,content_version',
  'techniques':
      'id,weapon_id,category,slug,attribution_id,created_at,updated_at,'
      'content_version,original_name,name_variants,review_status',
  'technique_translations':
      'id,technique_id,lang,name,description,attribution_id,created_at,'
      'updated_at,content_version,is_ai_generated,review_status,generator,label',
  'technique_sources':
      'id,technique_id,passage_id,page_id,note,created_at,updated_at,'
      'content_version,role',
  'glossary_terms':
      'id,slug,attribution_id,created_at,updated_at,content_version,'
      'original_name,review_status',
  'glossary_translations':
      'id,term_id,lang,term,definition,attribution_id,created_at,updated_at,'
      'content_version,is_ai_generated,review_status,generator,label',
  'images':
      'id,archive_id,manuscript_id,shelfmark,folio,label,iiif_source_url,'
      'viewer_url,license_code,license_url,attribution_id,storage_path,'
      'public_url,mime_type,width,height,bytes,notes,created_at,updated_at,'
      'content_version',
  'passage_images':
      'id,passage_id,image_id,figure_label,sort_order,assignment_confidence,'
      'notes,review_status,created_at,updated_at,content_version',
  // Facsimile provenance (works) and published folios (source_images). Only
  // the columns the app shows; image bytes stay at the holding institution.
  'works':
      'work_id,manuscript_id,title,shelfmark,institution,source_object_url,'
      'iiif_manifest_url,license,attribution,notes,updated_at,content_version',
  'source_images':
      'id,work_id,folio,folio_kind,match_key,phys_index,canvas_label,'
      'institution_iiif_service_url,thumbnail_url,license,attribution,'
      'source_object_url,institution_object_url,updated_at,content_version',
  'content_deletions': 'id,table_name,row_id,content_version',
};

/// Keyset column per table (default `id`); `works` has a text key.
const kSyncKeyColumns = <String, String>{'works': 'work_id'};

/// Pull order: catalog first (masters/books/chapters), heavy text tables last.
const kSyncPriority = <String>[
  'masters',
  'master_translations',
  'traditions',
  'tradition_translations',
  'attributions',
  'manuscripts',
  'manuscript_translations',
  'chapters',
  'chapter_translations',
  'weapons',
  'weapon_translations',
  'techniques',
  'technique_translations',
  'technique_sources',
  'archives',
  'digital_exemplars',
  'glossary_terms',
  'glossary_translations',
  'text_passages',
  'passage_translations',
  'images',
  'passage_images',
  'works',
  'source_images',
];

enum SyncPhase { checking, deletions, catalog, texts, indexing, done }

/// Progress of a running content sync, for the first-start spinner.
class SyncProgress {
  const SyncProgress({
    required this.phase,
    required this.tablesDone,
    required this.tablesTotal,
    this.catalogReady = false,
  });

  final SyncPhase phase;
  final int tablesDone;
  final int tablesTotal;

  /// True once masters, books, chapters and techniques are stored locally.
  final bool catalogReady;
}

typedef SyncProgressCallback = void Function(SyncProgress progress);

/// Offline-first delta sync.
///
/// Remote `content_sync_state.content_version` is compared to the local
/// watermark. Only rows with `local < content_version <= remote` are fetched
/// (keyset pagination by id, several tables in parallel), upserted into
/// Drift, then FTS indexes are rebuilt in one pass. The UI reads exclusively
/// from SQLite, so the last snapshot remains available without a network.
class ContentSyncService {
  ContentSyncService({
    required HemaDatabase database,
    required SupabaseClient client,
    this.mapper = const ContentMapper(),
    this.pageSize = 1000,
    this.parallelTables = 6,
  }) : _db = database,
       _client = client;

  final HemaDatabase _db;
  final SupabaseClient _client;
  final ContentMapper mapper;

  /// PostgREST `max-rows` on this project is 1000; larger pages are capped.
  final int pageSize;

  /// How many tables are downloaded at the same time.
  final int parallelTables;

  /// Last timing breakdown (ms), for tests and diagnostics.
  final Map<String, int> lastTimings = {};

  Map<String, RowUpserter> _upserters() {
    Future<void> Function(List<Map<String, dynamic>>) up<T extends Table, D>(
      TableInfo<T, D> table,
      Insertable<D> Function(Map<String, dynamic>) map,
    ) {
      return (rows) => _db.batch(
        (b) => b.insertAllOnConflictUpdate(table, rows.map(map).toList()),
      );
    }

    return {
      'attributions': up(_db.attributions, mapper.attribution),
      'archives': up(_db.archives, mapper.archive),
      'traditions': up(_db.traditions, mapper.tradition),
      'tradition_translations': up(
        _db.traditionTranslations,
        mapper.traditionTranslation,
      ),
      'weapons': up(_db.weapons, mapper.weapon),
      'weapon_translations': up(
        _db.weaponTranslations,
        mapper.weaponTranslation,
      ),
      'masters': up(_db.masters, mapper.master),
      'master_translations': up(
        _db.masterTranslations,
        mapper.masterTranslation,
      ),
      'manuscripts': up(_db.manuscripts, mapper.manuscript),
      'manuscript_translations': up(
        _db.manuscriptTranslations,
        mapper.manuscriptTranslation,
      ),
      'chapters': up(_db.chapters, mapper.chapter),
      'chapter_translations': up(
        _db.chapterTranslations,
        mapper.chapterTranslation,
      ),
      'text_passages': up(_db.textPassages, mapper.textPassage),
      'passage_translations': up(
        _db.passageTranslations,
        mapper.passageTranslation,
      ),
      'digital_exemplars': up(_db.digitalExemplars, mapper.digitalExemplar),
      'techniques': up(_db.techniques, mapper.technique),
      'technique_translations': up(
        _db.techniqueTranslations,
        mapper.techniqueTranslation,
      ),
      'technique_sources': up(_db.techniqueSources, mapper.techniqueSource),
      'glossary_terms': up(_db.glossaryTerms, mapper.glossaryTerm),
      'glossary_translations': up(
        _db.glossaryTranslations,
        mapper.glossaryTranslation,
      ),
      'images': up(_db.images, mapper.image),
      'passage_images': up(_db.passageImages, mapper.passageImage),
      'works': up(_db.sourceWorks, mapper.sourceWork),
      'source_images': up(_db.sourceImages, mapper.sourceImage),
    };
  }

  Future<SyncReport> sync({
    bool force = false,
    SyncProgressCallback? onProgress,
  }) async {
    final total = Stopwatch()..start();
    lastTimings.clear();
    final meta = await _db.readSyncMeta();
    final localVersion = force ? 0 : meta.lastContentVersion;
    final tableCount = kSyncPriority.length;
    void report(SyncPhase phase, int done, {bool catalogReady = false}) {
      onProgress?.call(
        SyncProgress(
          phase: phase,
          tablesDone: done,
          tablesTotal: tableCount,
          catalogReady: catalogReady,
        ),
      );
    }

    report(SyncPhase.checking, 0);
    final remoteRow = await _client
        .from('content_sync_state')
        .select('id, content_version, updated_at')
        .eq('id', 1)
        .single();
    final remoteVersion = ContentMapper.parseInt(remoteRow['content_version']);

    if (!force && localVersion >= remoteVersion) {
      report(SyncPhase.done, tableCount, catalogReady: true);
      return SyncReport(
        remoteVersion: remoteVersion,
        localVersionBefore: localVersion,
        counts: const {},
        skipped: true,
      );
    }

    final counts = <String, int>{};
    try {
      // Tombstones only matter for rows this device already has. A device
      // that never finished a sync (watermark 0) has none, so the first
      // start skips them. A forced sync ("Synchronisieren" button) is a
      // repair pass and applies all tombstones.
      final applyDeletions = force || meta.lastContentVersion > 0;
      final deletionsSince = force ? 0 : meta.lastContentVersion;
      final sw = Stopwatch()..start();
      if (applyDeletions) {
        report(SyncPhase.deletions, 0);
        counts['content_deletions'] = await _applyDeletions(
          deletionsSince,
          remoteVersion,
        );
      } else {
        counts['content_deletions'] = 0;
      }
      lastTimings['deletions'] = sw.elapsedMilliseconds;

      // Parallel pulls; catalog tables are first in the queue.
      sw.reset();
      final upserters = _upserters();
      final queue = List<String>.of(kSyncPriority);
      final pendingCatalog = Set<String>.of(kCatalogTables);
      var done = 0;
      var catalogReady = false;
      report(SyncPhase.catalog, 0);
      Future<void> worker() async {
        while (queue.isNotEmpty) {
          final table = queue.removeAt(0);
          counts[table] = await _pull(
            table,
            localVersion,
            remoteVersion,
            upserters[table]!,
          );
          done++;
          pendingCatalog.remove(table);
          if (!catalogReady && pendingCatalog.isEmpty) {
            catalogReady = true;
            lastTimings['catalogReady'] = total.elapsedMilliseconds;
          }
          report(
            catalogReady ? SyncPhase.texts : SyncPhase.catalog,
            done,
            catalogReady: catalogReady,
          );
        }
      }

      await Future.wait([for (var i = 0; i < parallelTables; i++) worker()]);
      lastTimings['pull'] = sw.elapsedMilliseconds;

      sw.reset();
      report(SyncPhase.indexing, tableCount, catalogReady: true);
      await _db.rebuildFts();
      lastTimings['fts'] = sw.elapsedMilliseconds;
      await _db.writeSyncMeta(
        version: remoteVersion,
        rowCount: counts.values.fold(0, (a, b) => a + b),
      );
      lastTimings['total'] = total.elapsedMilliseconds;
      report(SyncPhase.done, tableCount, catalogReady: true);
      return SyncReport(
        remoteVersion: remoteVersion,
        localVersionBefore: meta.lastContentVersion,
        counts: counts,
        skipped: false,
      );
    } catch (e) {
      await _db.writeSyncMeta(
        version: meta.lastContentVersion,
        rowCount: meta.lastRowCount,
        error: e.toString(),
      );
      return SyncReport(
        remoteVersion: remoteVersion,
        localVersionBefore: meta.lastContentVersion,
        counts: counts,
        skipped: false,
        error: e.toString(),
      );
    }
  }

  /// Downloads tombstones in `(since, until]` and applies them in a single
  /// transaction, grouped per table (one `DELETE ... IN (...)` per chunk
  /// instead of one statement per row).
  Future<int> _applyDeletions(int sinceVersion, int untilVersion) async {
    final byTable = <String, List<String>>{};
    var total = 0;
    await _fetchPages('content_deletions', sinceVersion, untilVersion, (
      rows,
    ) async {
      for (final row in rows) {
        final table = row['table_name'] as String? ?? '';
        final id = row['row_id'] as String? ?? '';
        if (table.isEmpty || id.isEmpty) continue;
        byTable.putIfAbsent(table, () => <String>[]).add(id);
        total++;
      }
    });
    if (byTable.isEmpty) return 0;
    await _db.transaction(() async {
      for (final entry in byTable.entries) {
        final ids = entry.value;
        for (var i = 0; i < ids.length; i += 500) {
          final chunk = ids.sublist(
            i,
            i + 500 > ids.length ? ids.length : i + 500,
          );
          await _deleteLocalRows(entry.key, chunk);
        }
      }
    });
    return total;
  }

  Future<void> _deleteLocalRows(String table, List<String> ids) async {
    switch (table) {
      case 'attributions':
        await (_db.delete(_db.attributions)..where((t) => t.id.isIn(ids))).go();
      case 'archives':
        await (_db.delete(_db.archives)..where((t) => t.id.isIn(ids))).go();
      case 'traditions':
        await (_db.delete(_db.traditions)..where((t) => t.id.isIn(ids))).go();
      case 'tradition_translations':
        await (_db.delete(
          _db.traditionTranslations,
        )..where((t) => t.id.isIn(ids))).go();
      case 'weapons':
        await (_db.delete(_db.weapons)..where((t) => t.id.isIn(ids))).go();
      case 'weapon_translations':
        await (_db.delete(
          _db.weaponTranslations,
        )..where((t) => t.id.isIn(ids))).go();
      case 'masters':
        await (_db.delete(_db.masters)..where((t) => t.id.isIn(ids))).go();
      case 'master_translations':
        await (_db.delete(
          _db.masterTranslations,
        )..where((t) => t.id.isIn(ids))).go();
      case 'manuscripts':
        await (_db.delete(_db.manuscripts)..where((t) => t.id.isIn(ids))).go();
      case 'manuscript_translations':
        await (_db.delete(
          _db.manuscriptTranslations,
        )..where((t) => t.id.isIn(ids))).go();
      case 'chapters':
        await (_db.delete(
          _db.chapterTranslations,
        )..where((t) => t.chapterId.isIn(ids))).go();
        await (_db.delete(_db.chapters)..where((t) => t.id.isIn(ids))).go();
      case 'chapter_translations':
        await (_db.delete(
          _db.chapterTranslations,
        )..where((t) => t.id.isIn(ids))).go();
      case 'text_passages':
        await (_db.delete(
          _db.passageTranslations,
        )..where((t) => t.passageId.isIn(ids))).go();
        await (_db.delete(
          _db.passageImages,
        )..where((t) => t.passageId.isIn(ids))).go();
        await (_db.delete(_db.textPassages)..where((t) => t.id.isIn(ids))).go();
      case 'passage_translations':
        await (_db.delete(
          _db.passageTranslations,
        )..where((t) => t.id.isIn(ids))).go();
      case 'digital_exemplars':
        await (_db.delete(
          _db.digitalExemplars,
        )..where((t) => t.id.isIn(ids))).go();
      case 'techniques':
        await (_db.delete(
          _db.techniqueTranslations,
        )..where((t) => t.techniqueId.isIn(ids))).go();
        await (_db.delete(
          _db.techniqueSources,
        )..where((t) => t.techniqueId.isIn(ids))).go();
        await (_db.delete(_db.techniques)..where((t) => t.id.isIn(ids))).go();
      case 'technique_translations':
        await (_db.delete(
          _db.techniqueTranslations,
        )..where((t) => t.id.isIn(ids))).go();
      case 'technique_sources':
        await (_db.delete(
          _db.techniqueSources,
        )..where((t) => t.id.isIn(ids))).go();
      case 'glossary_terms':
        await (_db.delete(
          _db.glossaryTranslations,
        )..where((t) => t.termId.isIn(ids))).go();
        await (_db.delete(
          _db.glossaryTerms,
        )..where((t) => t.id.isIn(ids))).go();
      case 'glossary_translations':
        await (_db.delete(
          _db.glossaryTranslations,
        )..where((t) => t.id.isIn(ids))).go();
      case 'images':
        await (_db.delete(
          _db.passageImages,
        )..where((t) => t.imageId.isIn(ids))).go();
        await (_db.delete(_db.images)..where((t) => t.id.isIn(ids))).go();
      case 'passage_images':
        await (_db.delete(
          _db.passageImages,
        )..where((t) => t.id.isIn(ids))).go();
      case 'source_images':
        await (_db.delete(_db.sourceImages)..where((t) => t.id.isIn(ids))).go();
      default:
        break;
    }
  }

  Future<int> _pull(
    String table,
    int sinceVersion,
    int untilVersion,
    RowUpserter upsert,
  ) async {
    var total = 0;
    await _fetchPages(table, sinceVersion, untilVersion, (rows) async {
      await upsert(rows);
      total += rows.length;
    });
    return total;
  }

  /// Keyset pagination by `id` inside the version window `(since, until]`.
  /// Unlike offset paging this cannot skip rows when the server changes
  /// content while the download runs: rows touched meanwhile get a version
  /// above [untilVersion] and come with the next sync.
  Future<void> _fetchPages(
    String table,
    int sinceVersion,
    int untilVersion,
    Future<void> Function(List<Map<String, dynamic>> rows) onPage,
  ) async {
    String? lastId;
    final columns = kSyncColumns[table] ?? '*';
    final keyColumn = kSyncKeyColumns[table] ?? 'id';
    while (true) {
      var query = _client
          .from(table)
          .select(columns)
          .gt('content_version', sinceVersion)
          .lte('content_version', untilVersion);
      if (lastId != null) query = query.gt(keyColumn, lastId);
      final rows = await query
          .order(keyColumn, ascending: true)
          .limit(pageSize);
      final list = (rows as List)
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
      if (list.isNotEmpty) {
        await onPage(list);
        lastId = list.last[keyColumn] as String?;
      }
      if (list.length < pageSize || lastId == null) break;
    }
  }
}
