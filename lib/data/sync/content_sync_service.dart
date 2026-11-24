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
];

typedef RowUpserter = Future<void> Function(List<Map<String, dynamic>> rows);

/// Offline-first delta sync.
///
/// Remote `content_sync_state.content_version` is compared to the local
/// watermark. Only rows with `content_version > local` are fetched, upserted
/// into Drift, then FTS indexes are rebuilt. The UI reads exclusively from
/// SQLite, so the last snapshot remains available without a network.
class ContentSyncService {
  ContentSyncService({
    required HemaDatabase database,
    required SupabaseClient client,
    this.mapper = const ContentMapper(),
    this.pageSize = 500,
  }) : _db = database,
       _client = client;

  final HemaDatabase _db;
  final SupabaseClient _client;
  final ContentMapper mapper;
  final int pageSize;

  Future<SyncReport> sync({bool force = false}) async {
    final meta = await _db.readSyncMeta();
    final localVersion = force ? 0 : meta.lastContentVersion;

    final remoteRow = await _client
        .from('content_sync_state')
        .select('id, content_version, updated_at')
        .eq('id', 1)
        .single();
    final remoteVersion = ContentMapper.parseInt(remoteRow['content_version']);

    if (!force && localVersion >= remoteVersion) {
      return SyncReport(
        remoteVersion: remoteVersion,
        localVersionBefore: localVersion,
        counts: const {},
        skipped: true,
      );
    }

    final counts = <String, int>{};
    try {
      // Apply remote deletions first, then upserts, so a row that was
      // deleted and later re-inserted in the same version window comes back.
      counts['content_deletions'] = await _applyDeletions(localVersion);
      counts['attributions'] = await _pull(
        'attributions',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.attributions,
            rows.map(mapper.attribution).toList(),
          ),
        ),
      );
      counts['archives'] = await _pull(
        'archives',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.archives,
            rows.map(mapper.archive).toList(),
          ),
        ),
      );
      counts['traditions'] = await _pull(
        'traditions',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.traditions,
            rows.map(mapper.tradition).toList(),
          ),
        ),
      );
      counts['tradition_translations'] = await _pull(
        'tradition_translations',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.traditionTranslations,
            rows.map(mapper.traditionTranslation).toList(),
          ),
        ),
      );
      counts['weapons'] = await _pull(
        'weapons',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.weapons,
            rows.map(mapper.weapon).toList(),
          ),
        ),
      );
      counts['weapon_translations'] = await _pull(
        'weapon_translations',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.weaponTranslations,
            rows.map(mapper.weaponTranslation).toList(),
          ),
        ),
      );
      counts['masters'] = await _pull(
        'masters',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.masters,
            rows.map(mapper.master).toList(),
          ),
        ),
      );
      counts['master_translations'] = await _pull(
        'master_translations',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.masterTranslations,
            rows.map(mapper.masterTranslation).toList(),
          ),
        ),
      );
      counts['manuscripts'] = await _pull(
        'manuscripts',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.manuscripts,
            rows.map(mapper.manuscript).toList(),
          ),
        ),
      );
      counts['manuscript_translations'] = await _pull(
        'manuscript_translations',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.manuscriptTranslations,
            rows.map(mapper.manuscriptTranslation).toList(),
          ),
        ),
      );
      counts['chapters'] = await _pull(
        'chapters',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.chapters,
            rows.map(mapper.chapter).toList(),
          ),
        ),
      );
      counts['chapter_translations'] = await _pull(
        'chapter_translations',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.chapterTranslations,
            rows.map(mapper.chapterTranslation).toList(),
          ),
        ),
      );
      counts['text_passages'] = await _pull(
        'text_passages',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.textPassages,
            rows.map(mapper.textPassage).toList(),
          ),
        ),
      );
      counts['passage_translations'] = await _pull(
        'passage_translations',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.passageTranslations,
            rows.map(mapper.passageTranslation).toList(),
          ),
        ),
      );
      counts['digital_exemplars'] = await _pull(
        'digital_exemplars',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.digitalExemplars,
            rows.map(mapper.digitalExemplar).toList(),
          ),
        ),
      );
      counts['techniques'] = await _pull(
        'techniques',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.techniques,
            rows.map(mapper.technique).toList(),
          ),
        ),
      );
      counts['technique_translations'] = await _pull(
        'technique_translations',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.techniqueTranslations,
            rows.map(mapper.techniqueTranslation).toList(),
          ),
        ),
      );
      counts['technique_sources'] = await _pull(
        'technique_sources',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.techniqueSources,
            rows.map(mapper.techniqueSource).toList(),
          ),
        ),
      );
      counts['glossary_terms'] = await _pull(
        'glossary_terms',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.glossaryTerms,
            rows.map(mapper.glossaryTerm).toList(),
          ),
        ),
      );
      counts['glossary_translations'] = await _pull(
        'glossary_translations',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.glossaryTranslations,
            rows.map(mapper.glossaryTranslation).toList(),
          ),
        ),
      );
      counts['images'] = await _pull(
        'images',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.images,
            rows.map(mapper.image).toList(),
          ),
        ),
      );
      counts['passage_images'] = await _pull(
        'passage_images',
        localVersion,
        (rows) => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.passageImages,
            rows.map(mapper.passageImage).toList(),
          ),
        ),
      );

      await _db.rebuildFts();
      await _db.writeSyncMeta(
        version: remoteVersion,
        rowCount: counts.values.fold(0, (a, b) => a + b),
      );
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


  Future<int> _applyDeletions(int sinceVersion) async {
    var from = 0;
    var total = 0;
    while (true) {
      final to = from + pageSize - 1;
      final rows = await _client
          .from('content_deletions')
          .select()
          .gt('content_version', sinceVersion)
          .order('content_version')
          .order('id')
          .range(from, to);
      final list = (rows as List)
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
      for (final row in list) {
        final table = row['table_name'] as String? ?? '';
        final id = row['row_id'] as String? ?? '';
        if (table.isEmpty || id.isEmpty) continue;
        await _deleteLocalRow(table, id);
        total++;
      }
      if (list.length < pageSize) break;
      from += pageSize;
    }
    return total;
  }

  Future<void> _deleteLocalRow(String table, String id) async {
    switch (table) {
      case 'attributions':
        await (_db.delete(_db.attributions)..where((t) => t.id.equals(id))).go();
        break;
      case 'archives':
        await (_db.delete(_db.archives)..where((t) => t.id.equals(id))).go();
        break;
      case 'traditions':
        await (_db.delete(_db.traditions)..where((t) => t.id.equals(id))).go();
        break;
      case 'tradition_translations':
        await (_db.delete(_db.traditionTranslations)..where((t) => t.id.equals(id))).go();
        break;
      case 'weapons':
        await (_db.delete(_db.weapons)..where((t) => t.id.equals(id))).go();
        break;
      case 'weapon_translations':
        await (_db.delete(_db.weaponTranslations)..where((t) => t.id.equals(id))).go();
        break;
      case 'masters':
        await (_db.delete(_db.masters)..where((t) => t.id.equals(id))).go();
        break;
      case 'master_translations':
        await (_db.delete(_db.masterTranslations)..where((t) => t.id.equals(id))).go();
        break;
      case 'manuscripts':
        await (_db.delete(_db.manuscripts)..where((t) => t.id.equals(id))).go();
        break;
      case 'manuscript_translations':
        await (_db.delete(_db.manuscriptTranslations)..where((t) => t.id.equals(id))).go();
        break;
      case 'chapters':
        await (_db.delete(_db.chapterTranslations)..where((t) => t.chapterId.equals(id))).go();
        await (_db.delete(_db.chapters)..where((t) => t.id.equals(id))).go();
        break;
      case 'chapter_translations':
        await (_db.delete(_db.chapterTranslations)..where((t) => t.id.equals(id))).go();
        break;
      case 'text_passages':
        await (_db.delete(_db.passageTranslations)..where((t) => t.passageId.equals(id))).go();
        await (_db.delete(_db.passageImages)..where((t) => t.passageId.equals(id))).go();
        await (_db.delete(_db.textPassages)..where((t) => t.id.equals(id))).go();
        break;
      case 'passage_translations':
        await (_db.delete(_db.passageTranslations)..where((t) => t.id.equals(id))).go();
        break;
      case 'digital_exemplars':
        await (_db.delete(_db.digitalExemplars)..where((t) => t.id.equals(id))).go();
        break;
      case 'techniques':
        await (_db.delete(_db.techniqueTranslations)..where((t) => t.techniqueId.equals(id))).go();
        await (_db.delete(_db.techniqueSources)..where((t) => t.techniqueId.equals(id))).go();
        await (_db.delete(_db.techniques)..where((t) => t.id.equals(id))).go();
        break;
      case 'technique_translations':
        await (_db.delete(_db.techniqueTranslations)..where((t) => t.id.equals(id))).go();
        break;
      case 'technique_sources':
        await (_db.delete(_db.techniqueSources)..where((t) => t.id.equals(id))).go();
        break;
      case 'glossary_terms':
        await (_db.delete(_db.glossaryTranslations)..where((t) => t.termId.equals(id))).go();
        await (_db.delete(_db.glossaryTerms)..where((t) => t.id.equals(id))).go();
        break;
      case 'glossary_translations':
        await (_db.delete(_db.glossaryTranslations)..where((t) => t.id.equals(id))).go();
        break;
      case 'images':
        await (_db.delete(_db.passageImages)..where((t) => t.imageId.equals(id))).go();
        await (_db.delete(_db.images)..where((t) => t.id.equals(id))).go();
        break;
      case 'passage_images':
        await (_db.delete(_db.passageImages)..where((t) => t.id.equals(id))).go();
        break;
      default:
        break;
    }
  }

  Future<int> _pull(
    String table,
    int sinceVersion,
    RowUpserter upsert,
  ) async {
    var from = 0;
    var total = 0;
    while (true) {
      final to = from + pageSize - 1;
      final rows = await _client
          .from(table)
          .select()
          .gt('content_version', sinceVersion)
          .order('content_version')
          .order('id')
          .range(from, to);
      final list = (rows as List)
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
      if (list.isNotEmpty) {
        await upsert(list);
        total += list.length;
      }
      if (list.length < pageSize) break;
      from += pageSize;
    }
    return total;
  }
}
