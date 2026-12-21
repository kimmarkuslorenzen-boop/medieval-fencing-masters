import 'package:drift/drift.dart';
import 'package:hema_app/data/local/connection.dart';
import 'package:hema_app/data/local/tables.dart';
import 'package:hema_app/data/search/historical_text.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    Attributions,
    Archives,
    Traditions,
    TraditionTranslations,
    Weapons,
    WeaponTranslations,
    Masters,
    MasterTranslations,
    Manuscripts,
    ManuscriptTranslations,
    Chapters,
    ChapterTranslations,
    TextPassages,
    PassageTranslations,
    DigitalExemplars,
    Techniques,
    TechniqueTranslations,
    TechniqueSources,
    GlossaryTerms,
    GlossaryTranslations,
    Images,
    PassageImages,
    SourceWorks,
    SourceImages,
    LocalSyncMeta,
    LocalTrainingSessions,
    LocalSessionEntries,
    LocalNotes,
    LocalNoteImages,
    UserMasters,
    UserChapters,
    UserChapterImages,
    LocalFavorites,
    LocalTrainingFolders,
    LocalTrainingBlocks,
    LocalTrainingBlockImages,
    LocalTechniqueProgress,
  ],
)
class HemaDatabase extends _$HemaDatabase {
  HemaDatabase({QueryExecutor? executor})
    : super(openConnection(override: executor));

  HemaDatabase.forExecutor(super.e);

  static const historicalText = HistoricalText();

  @override
  int get schemaVersion => 14;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _createFts();
      await into(localSyncMeta).insert(
        const LocalSyncMetaCompanion(
          id: Value(1),
          lastContentVersion: Value(0),
        ),
      );
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(
          localTrainingSessions,
          localTrainingSessions.pendingRemoteDelete,
        );
        await m.createTable(localSessionEntries);
      }
      if (from < 3) {
        await m.createTable(chapters);
        await m.createTable(chapterTranslations);
        await m.addColumn(textPassages, textPassages.chapterId);
        await m.addColumn(
          passageTranslations,
          passageTranslations.isAiGenerated,
        );
        await m.addColumn(
          passageTranslations,
          passageTranslations.reviewStatus,
        );
        await m.addColumn(passageTranslations, passageTranslations.generator);
        await _createFts();
      }
      if (from < 4) {
        await m.createTable(images);
        await m.createTable(passageImages);
      }
      if (from < 5 && to < 6) {
        // Only relevant if an intermediate schema-5 binary ever opened
        // the database; current builds go straight to 6.
        await customStatement(
          "CREATE TABLE IF NOT EXISTS chapter_notes ("
          "chapter_id TEXT NOT NULL PRIMARY KEY, "
          "body TEXT NOT NULL DEFAULT '', "
          "updated_at INTEGER NOT NULL);",
        );
        await customStatement(
          "CREATE TABLE IF NOT EXISTS chapter_note_images ("
          "id TEXT NOT NULL PRIMARY KEY, "
          "chapter_id TEXT NOT NULL, "
          "local_path TEXT NULL, "
          "bytes BLOB NOT NULL, "
          "mime_type TEXT NOT NULL DEFAULT 'image/jpeg', "
          "sort_order INTEGER NOT NULL DEFAULT 0, "
          "created_at INTEGER NOT NULL);",
        );
      }
      if (from < 6) {
        await m.createTable(localNotes);
        await m.createTable(localNoteImages);
        final existing = await customSelect(
          "SELECT name FROM sqlite_master "
          "WHERE type = 'table' AND name IN "
          "('chapter_notes', 'chapter_note_images')",
        ).get();
        final names = {for (final row in existing) row.read<String>('name')};
        if (names.contains('chapter_notes')) {
          await customStatement(
            "INSERT OR IGNORE INTO local_notes "
            "(target_type, target_id, body, updated_at) "
            "SELECT 'chapter', chapter_id, body, updated_at "
            "FROM chapter_notes",
          );
        }
        if (names.contains('chapter_note_images')) {
          await customStatement(
            "INSERT OR IGNORE INTO local_note_images "
            "(id, target_type, target_id, local_path, bytes, mime_type, "
            "sort_order, created_at) "
            "SELECT id, 'chapter', chapter_id, local_path, bytes, "
            "mime_type, sort_order, created_at "
            "FROM chapter_note_images",
          );
        }
        await customStatement('DROP TABLE IF EXISTS chapter_note_images');
        await customStatement('DROP TABLE IF EXISTS chapter_notes');
      }
      if (from < 7) {
        // Own sources: additive only, notes and catalog stay untouched.
        await m.createTable(userMasters);
        await m.createTable(userChapters);
        await m.createTable(userChapterImages);
      }
      if (from < 8) {
        // passage_images.review_status (additive). Tables created by an
        // earlier step of this very upgrade already have the column.
        final cols = await customSelect("PRAGMA table_info('passage_images')")
            .get();
        final has = cols.any((r) => r.read<String>('name') == 'review_status');
        if (cols.isNotEmpty && !has) {
          await m.addColumn(passageImages, passageImages.reviewStatus);
        }
      }
      if (from < 9) {
        // Favourites (additive; notes, own sources and catalog untouched).
        await m.createTable(localFavorites);
        // Own masters/chapters become searchable (DL-16).
        await rebuildOwnIndex();
      }
      if (from < 10) {
        // Training folders, blocks, block photos, technique progress and the
        // session -> folder link (additive; sessions and entries untouched).
        await m.createTable(localTrainingFolders);
        await m.createTable(localTrainingBlocks);
        await m.createTable(localTrainingBlockImages);
        await m.createTable(localTechniqueProgress);
        // Tables created earlier in this same upgrade already have them.
        // Very old or partial files may lack the session tables entirely.
        if (!await _hasTable('local_training_sessions')) {
          await m.createTable(localTrainingSessions);
        } else if (!await _hasColumn('local_training_sessions', 'folder_id')) {
          await m.addColumn(
            localTrainingSessions,
            localTrainingSessions.folderId,
          );
        }
        if (!await _hasTable('local_session_entries')) {
          await m.createTable(localSessionEntries);
        } else if (!await _hasColumn('local_session_entries', 'block_id')) {
          await m.addColumn(localSessionEntries, localSessionEntries.blockId);
        }
      }
      if (from < 11) {
        // Passage blocks (additive). Created by step 10 of this same
        // upgrade -> the column already exists.
        if (!await _hasColumn('local_training_blocks', 'passage_id')) {
          await m.addColumn(localTrainingBlocks, localTrainingBlocks.passageId);
        }
      }
      if (from < 12) {
        // Nested training folders (additive). Created by step 10 of this
        // same upgrade -> the column already exists.
        if (!await _hasColumn('local_training_folders', 'parent_id')) {
          await m.addColumn(
            localTrainingFolders,
            localTrainingFolders.parentId,
          );
        }
      }
      if (from < 13) {
        // Facsimile tables (works, source_images; additive, e.g. Fiore dei
        // Liberi / Getty). Their server rows got a content_version only
        // after other clients had passed it, so the watermark is reset once:
        // the next sync is a full pull and cannot miss them.
        if (!await _hasTable('source_works')) {
          await m.createTable(sourceWorks);
        }
        if (!await _hasTable('source_images')) {
          await m.createTable(sourceImages);
        }
        if (await _hasTable('local_sync_meta')) {
          await customStatement(
            'UPDATE local_sync_meta SET last_content_version = 0',
          );
        }
      }
      if (from < 14) {
        // Manual folder order (device-local, additive). A table created by
        // step 10 of this same upgrade already has the column.
        if (!await _hasColumn('local_training_folders', 'position')) {
          await m.addColumn(
            localTrainingFolders,
            localTrainingFolders.position,
          );
        }
      }
    },
  );

  Future<bool> _hasTable(String table) async {
    final rows = await customSelect(
      "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?",
      variables: [Variable.withString(table)],
    ).get();
    return rows.isNotEmpty;
  }

  Future<bool> _hasColumn(String table, String column) async {
    final cols = await customSelect("PRAGMA table_info('$table')").get();
    return cols.any((r) => r.read<String>('name') == column);
  }

  Future<void> _createFts() async {
    await customStatement(
      "CREATE VIRTUAL TABLE IF NOT EXISTS passages_fts USING fts5("
      "passage_id UNINDEXED, text, tokenize = 'unicode61');",
    );
    await customStatement(
      "CREATE VIRTUAL TABLE IF NOT EXISTS techniques_fts USING fts5("
      "technique_id UNINDEXED, text, tokenize = 'unicode61');",
    );
    await customStatement(
      "CREATE VIRTUAL TABLE IF NOT EXISTS catalog_fts USING fts5("
      "kind UNINDEXED, item_id UNINDEXED, text, tokenize = 'unicode61');",
    );
  }

  // ------------------------------------------------------------- key/value

  /// Small key/value store outside the generated schema (no migration and
  /// no code generation needed). Created on first use.
  Future<void> _ensureKv() => customStatement(
    'CREATE TABLE IF NOT EXISTS local_kv '
    '(k TEXT NOT NULL PRIMARY KEY, v TEXT)',
  );

  Future<String?> readKv(String key) async {
    await _ensureKv();
    final rows = await customSelect(
      'SELECT v FROM local_kv WHERE k = ?',
      variables: [Variable.withString(key)],
    ).get();
    if (rows.isEmpty) return null;
    return rows.first.data['v'] as String?;
  }

  Future<void> writeKv(String key, String? value) async {
    await _ensureKv();
    if (value == null) {
      await customStatement('DELETE FROM local_kv WHERE k = ?', [key]);
      return;
    }
    await customStatement(
      'INSERT INTO local_kv (k, v) VALUES (?, ?) '
      'ON CONFLICT(k) DO UPDATE SET v = excluded.v',
      [key, value],
    );
  }

  /// Ids of training rows that were uploaded before (they carry a remote
  /// id). Used to check which account the local training data belongs to.
  Future<({List<String> folderIds, List<String> sessionIds})>
  syncedTrainingIds() async {
    final folders = await (select(
      localTrainingFolders,
    )..where((t) => t.remoteId.isNotNull())).get();
    final sessions = await (select(
      localTrainingSessions,
    )..where((t) => t.remoteId.isNotNull())).get();
    return (
      folderIds: [for (final f in folders) f.id],
      sessionIds: [for (final s in sessions) s.id],
    );
  }

  Future<LocalSyncMetaData> readSyncMeta() async {
    final row = await (select(
      localSyncMeta,
    )..where((t) => t.id.equals(1))).getSingleOrNull();
    if (row != null) return row;
    await into(localSyncMeta).insert(
      const LocalSyncMetaCompanion(id: Value(1), lastContentVersion: Value(0)),
    );
    return readSyncMeta();
  }

  Future<void> writeSyncMeta({
    required int version,
    required int rowCount,
    String? error,
  }) async {
    await into(localSyncMeta).insertOnConflictUpdate(
      LocalSyncMetaCompanion(
        id: const Value(1),
        lastContentVersion: Value(version),
        lastSyncAt: Value(DateTime.now().toUtc()),
        lastError: Value(error),
        lastRowCount: Value(rowCount),
      ),
    );
  }

  Future<void> _indexCatalog(String kind, String id, String raw) async {
    final text = raw.trim();
    if (text.isEmpty) return;
    await customInsert(
      'INSERT INTO catalog_fts(kind, item_id, text) VALUES (?, ?, ?)',
      variables: [
        Variable.withString(kind),
        Variable.withString(id),
        Variable.withString(historicalText.indexDocument(text)),
      ],
    );
  }

  // ---------- own sources in the unified search (DL-16) ----------

  /// FTS kinds for user-created content. Catalog rebuilds keep these rows.
  static const ownMasterKind = 'own_master';
  static const ownChapterKind = 'own_chapter';

  Future<void> _deleteCatalogDoc(String kind, String id) {
    return customStatement(
      'DELETE FROM catalog_fts WHERE kind = ? AND item_id = ?',
      [kind, id],
    );
  }

  /// Re-indexes one own master (or removes it when it no longer exists).
  Future<void> reindexOwnMaster(String id) async {
    await _createFts();
    await _deleteCatalogDoc(ownMasterKind, id);
    final m = await (select(
      userMasters,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (m == null) return;
    await _indexCatalog(ownMasterKind, m.id, '${m.name} ${m.bio ?? ''}');
  }

  /// Re-indexes one own chapter: title, original text, transcription and
  /// modern translation (or removes it when it no longer exists).
  Future<void> reindexOwnChapter(String id) async {
    await _createFts();
    await _deleteCatalogDoc(ownChapterKind, id);
    final c = await (select(
      userChapters,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (c == null) return;
    await _indexCatalog(
      ownChapterKind,
      c.id,
      [
        c.title,
        c.originalText,
        c.transcription,
        c.translation,
      ].whereType<String>().join('\n'),
    );
  }

  /// Full own-source index (used once by the schema 9 migration).
  Future<void> rebuildOwnIndex() async {
    await _createFts();
    await customStatement('DELETE FROM catalog_fts WHERE kind IN (?, ?)', [
      ownMasterKind,
      ownChapterKind,
    ]);
    for (final m in await select(userMasters).get()) {
      await reindexOwnMaster(m.id);
    }
    for (final c in await select(userChapters).get()) {
      await reindexOwnChapter(c.id);
    }
  }

  /// Rebuilds all FTS indexes in one transaction. Translations are loaded
  /// once and grouped in memory (no per-row lookups), and rows are written
  /// with one multi-row INSERT per chunk instead of one statement per row.
  Future<void> rebuildFts() async {
    await _createFts();
    final passages = await select(textPassages).get();
    final techs = await select(techniques).get();
    final techTrans = _groupBy(
      await select(techniqueTranslations).get(),
      (t) => t.techniqueId,
    );
    final masterRows = await select(masters).get();
    final masterTrans = _groupBy(
      await select(masterTranslations).get(),
      (t) => t.masterId,
    );
    final masterNames = {for (final m in masterRows) m.id: m.name};
    final works = await select(manuscripts).get();
    final workTrans = _groupBy(
      await select(manuscriptTranslations).get(),
      (t) => t.manuscriptId,
    );
    final chapterRows = await select(chapters).get();
    final chapterTrans = _groupBy(
      await select(chapterTranslations).get(),
      (t) => t.chapterId,
    );

    final passageDocs = <List<String>>[];
    final techniqueDocs = <List<String>>[];
    final catalogDocs = <List<String>>[];
    void catalog(String kind, String id, String raw) {
      final text = raw.trim();
      if (text.isEmpty) return;
      catalogDocs.add([kind, id, historicalText.indexDocument(text)]);
    }

    for (final p in passages) {
      final raw = (p.transcription ?? p.originalText ?? '').trim();
      if (raw.isEmpty) continue;
      final doc = historicalText.indexDocument(raw);
      passageDocs.add([p.id, doc]);
      catalogDocs.add(['passage', p.id, doc]);
    }
    for (final t in techs) {
      final buf = StringBuffer()
        ..write(t.originalName ?? '')
        ..write(' ')
        ..write(t.nameVariants ?? '')
        ..write(' ')
        ..write(t.slug);
      for (final tr in techTrans[t.id] ?? const <TechniqueTranslation>[]) {
        buf
          ..write(' ')
          ..write(tr.name)
          ..write(' ')
          ..write(tr.description ?? '');
      }
      final raw = buf.toString();
      final doc = historicalText.indexDocument(raw);
      techniqueDocs.add([t.id, doc]);
      if (raw.trim().isNotEmpty) catalogDocs.add(['technique', t.id, doc]);
    }
    for (final m in masterRows) {
      final buf = StringBuffer()
        ..write(m.name)
        ..write(' ')
        ..write(m.nameVariants ?? '')
        ..write(' ')
        ..write(m.birth ?? '')
        ..write(' ')
        ..write(m.death ?? '');
      for (final tr in masterTrans[m.id] ?? const <MasterTranslation>[]) {
        buf
          ..write(' ')
          ..write(tr.bio ?? '');
      }
      catalog('master', m.id, buf.toString());
    }
    for (final w in works) {
      final buf = StringBuffer()
        ..write(w.title)
        ..write(' ')
        ..write(w.masterId == null ? '' : (masterNames[w.masterId] ?? ''))
        ..write(' ')
        ..write(w.shelfmark ?? '')
        ..write(' ')
        ..write(w.dating ?? '');
      for (final tr in workTrans[w.id] ?? const <ManuscriptTranslation>[]) {
        buf
          ..write(' ')
          ..write(tr.title ?? '')
          ..write(' ')
          ..write(tr.description ?? '');
      }
      catalog('work', w.id, buf.toString());
    }
    for (final c in chapterRows) {
      final buf = StringBuffer()
        ..write(c.slug)
        ..write(' ')
        ..write(c.titleSource ?? '')
        ..write(' ')
        ..write(c.origin);
      for (final tr in chapterTrans[c.id] ?? const <ChapterTranslation>[]) {
        buf
          ..write(' ')
          ..write(tr.title);
      }
      catalog('chapter', c.id, buf.toString());
    }

    await transaction(() async {
      await customStatement('DELETE FROM passages_fts;');
      await customStatement('DELETE FROM techniques_fts;');
      await customStatement(
        "DELETE FROM catalog_fts WHERE kind NOT IN ('own_master', 'own_chapter');",
      );
      await _insertRows('passages_fts', const [
        'passage_id',
        'text',
      ], passageDocs);
      await _insertRows('techniques_fts', const [
        'technique_id',
        'text',
      ], techniqueDocs);
      await _insertRows('catalog_fts', const [
        'kind',
        'item_id',
        'text',
      ], catalogDocs);
    });
  }

  static Map<String, List<T>> _groupBy<T>(
    List<T> rows,
    String Function(T) key,
  ) {
    final out = <String, List<T>>{};
    for (final r in rows) {
      out.putIfAbsent(key(r), () => <T>[]).add(r);
    }
    return out;
  }

  /// Multi-row INSERT in chunks (SQLite's default variable limit is 32766).
  Future<void> _insertRows(
    String table,
    List<String> columns,
    List<List<String>> rows,
  ) async {
    if (rows.isEmpty) return;
    final perRow = columns.length;
    final chunk = 200;
    final rowSql = '(${List.filled(perRow, '?').join(', ')})';
    for (var i = 0; i < rows.length; i += chunk) {
      final end = i + chunk > rows.length ? rows.length : i + chunk;
      final slice = rows.sublist(i, end);
      await customStatement(
        'INSERT INTO $table(${columns.join(', ')}) VALUES '
        '${List.filled(slice.length, rowSql).join(', ')}',
        [for (final r in slice) ...r],
      );
    }
  }

  Future<List<String>> searchPassageIds(String query, {int limit = 50}) async {
    final match = historicalText.ftsQuery(query);
    if (match == '""') return const [];
    final rows = await customSelect(
      'SELECT passage_id FROM passages_fts WHERE passages_fts MATCH ? LIMIT ?',
      variables: [Variable.withString(match), Variable.withInt(limit)],
      readsFrom: {textPassages},
    ).get();
    return rows.map((r) => r.read<String>('passage_id')).toList();
  }

  Future<List<String>> searchTechniqueIds(
    String query, {
    int limit = 50,
  }) async {
    final match = historicalText.ftsQuery(query);
    if (match == '""') return const [];
    final rows = await customSelect(
      'SELECT technique_id FROM techniques_fts WHERE techniques_fts MATCH ? LIMIT ?',
      variables: [Variable.withString(match), Variable.withInt(limit)],
      readsFrom: {techniques},
    ).get();
    return rows.map((r) => r.read<String>('technique_id')).toList();
  }

  Future<List<({String kind, String id})>> searchCatalog(
    String query, {
    int limit = 80,
  }) async {
    final match = historicalText.ftsQuery(query);
    if (match == '""') return const [];
    const kinds = <String>[
      'master',
      'work',
      'chapter',
      'technique',
      'passage',
      ownMasterKind,
      ownChapterKind,
    ];
    final hits = <({String kind, String id})>[];
    for (final kind in kinds) {
      final rows = await customSelect(
        'SELECT kind, item_id FROM catalog_fts WHERE catalog_fts MATCH ? AND kind = ? LIMIT ?',
        variables: [
          Variable.withString(match),
          Variable.withString(kind),
          Variable.withInt(limit),
        ],
        readsFrom: {
          masters,
          manuscripts,
          chapters,
          textPassages,
          techniques,
          userMasters,
          userChapters,
        },
      ).get();
      hits.addAll(
        rows.map(
          (r) => (kind: r.read<String>('kind'), id: r.read<String>('item_id')),
        ),
      );
    }
    return hits;
  }
}
