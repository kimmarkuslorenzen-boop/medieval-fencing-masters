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
    LocalSyncMeta,
    LocalTrainingSessions,
    LocalSessionEntries,
    LocalNotes,
    LocalNoteImages,
    UserMasters,
    UserChapters,
    UserChapterImages,
  ],
)
class HemaDatabase extends _$HemaDatabase {
  HemaDatabase({QueryExecutor? executor}) : super(openConnection(override: executor));

  HemaDatabase.forExecutor(super.e);

  static const historicalText = HistoricalText();

  @override
  int get schemaVersion => 8;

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
            await m.addColumn(
              passageTranslations,
              passageTranslations.generator,
            );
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
            final cols = await customSelect(
              "PRAGMA table_info('passage_images')",
            ).get();
            final has = cols.any((r) => r.read<String>('name') == 'review_status');
            if (cols.isNotEmpty && !has) {
              await m.addColumn(passageImages, passageImages.reviewStatus);
            }
          }
        },
      );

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

  Future<LocalSyncMetaData> readSyncMeta() async {
    final row = await (select(localSyncMeta)..where((t) => t.id.equals(1)))
        .getSingleOrNull();
    if (row != null) return row;
    await into(localSyncMeta).insert(
      const LocalSyncMetaCompanion(
        id: Value(1),
        lastContentVersion: Value(0),
      ),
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

  Future<void> rebuildFts() async {
    await _createFts();
    await customStatement('DELETE FROM passages_fts;');
    await customStatement('DELETE FROM techniques_fts;');
    await customStatement('DELETE FROM catalog_fts;');

    final passages = await select(textPassages).get();
    for (final p in passages) {
      final raw = (p.transcription ?? p.originalText ?? '').trim();
      if (raw.isEmpty) continue;
      await customInsert(
        'INSERT INTO passages_fts(passage_id, text) VALUES (?, ?)',
        variables: [
          Variable.withString(p.id),
          Variable.withString(historicalText.indexDocument(raw)),
        ],
      );
      await _indexCatalog('passage', p.id, raw);
    }

    final techs = await select(techniques).get();
    for (final t in techs) {
      final trans = await (select(techniqueTranslations)
            ..where((x) => x.techniqueId.equals(t.id)))
          .get();
      final buf = StringBuffer()
        ..write(t.originalName ?? '')
        ..write(' ')
        ..write(t.nameVariants ?? '')
        ..write(' ')
        ..write(t.slug);
      for (final tr in trans) {
        buf
          ..write(' ')
          ..write(tr.name)
          ..write(' ')
          ..write(tr.description ?? '');
      }
      final raw = buf.toString();
      await customInsert(
        'INSERT INTO techniques_fts(technique_id, text) VALUES (?, ?)',
        variables: [
          Variable.withString(t.id),
          Variable.withString(historicalText.indexDocument(raw)),
        ],
      );
      await _indexCatalog('technique', t.id, raw);
    }

    final masterRows = await select(masters).get();
    for (final m in masterRows) {
      final trans = await (select(masterTranslations)
            ..where((x) => x.masterId.equals(m.id)))
          .get();
      final buf = StringBuffer()
        ..write(m.name)
        ..write(' ')
        ..write(m.nameVariants ?? '')
        ..write(' ')
        ..write(m.birth ?? '')
        ..write(' ')
        ..write(m.death ?? '');
      for (final tr in trans) {
        buf
          ..write(' ')
          ..write(tr.bio ?? '');
      }
      await _indexCatalog('master', m.id, buf.toString());
    }

    final works = await select(manuscripts).get();
    for (final w in works) {
      final trans = await (select(manuscriptTranslations)
            ..where((x) => x.manuscriptId.equals(w.id)))
          .get();
      String masterName = '';
      if (w.masterId != null) {
        final master = await (select(masters)
              ..where((t) => t.id.equals(w.masterId!)))
            .getSingleOrNull();
        masterName = master?.name ?? '';
      }
      final buf = StringBuffer()
        ..write(w.title)
        ..write(' ')
        ..write(masterName)
        ..write(' ')
        ..write(w.shelfmark ?? '')
        ..write(' ')
        ..write(w.dating ?? '');
      for (final tr in trans) {
        buf
          ..write(' ')
          ..write(tr.title ?? '')
          ..write(' ')
          ..write(tr.description ?? '');
      }
      await _indexCatalog('work', w.id, buf.toString());
    }

    final chapterRows = await select(chapters).get();
    for (final c in chapterRows) {
      final trans = await (select(chapterTranslations)
            ..where((x) => x.chapterId.equals(c.id)))
          .get();
      final buf = StringBuffer()
        ..write(c.slug)
        ..write(' ')
        ..write(c.titleSource ?? '')
        ..write(' ')
        ..write(c.origin);
      for (final tr in trans) {
        buf
          ..write(' ')
          ..write(tr.title);
      }
      await _indexCatalog('chapter', c.id, buf.toString());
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

  Future<List<String>> searchTechniqueIds(String query, {int limit = 50}) async {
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
    const kinds = <String>['master', 'work', 'chapter', 'technique', 'passage'];
    final hits = <({String kind, String id})>[];
    for (final kind in kinds) {
      final rows = await customSelect(
        'SELECT kind, item_id FROM catalog_fts WHERE catalog_fts MATCH ? AND kind = ? LIMIT ?',
        variables: [
          Variable.withString(match),
          Variable.withString(kind),
          Variable.withInt(limit),
        ],
        readsFrom: {masters, manuscripts, chapters, textPassages, techniques},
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
