import 'package:drift/drift.dart';
import 'package:hema_app/data/local/connection.dart';
import 'package:hema_app/data/local/tables.dart';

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
    TextPassages,
    PassageTranslations,
    DigitalExemplars,
    Techniques,
    TechniqueTranslations,
    TechniqueSources,
    GlossaryTerms,
    GlossaryTranslations,
    LocalSyncMeta,
    LocalTrainingSessions,
  ],
)
class HemaDatabase extends _$HemaDatabase {
  HemaDatabase({QueryExecutor? executor}) : super(openConnection(override: executor));

  HemaDatabase.forExecutor(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await customStatement(
            "CREATE VIRTUAL TABLE IF NOT EXISTS passages_fts USING fts5("
            "passage_id UNINDEXED, text, tokenize = 'unicode61');",
          );
          await customStatement(
            "CREATE VIRTUAL TABLE IF NOT EXISTS techniques_fts USING fts5("
            "technique_id UNINDEXED, text, tokenize = 'unicode61');",
          );
          await into(localSyncMeta).insert(
            const LocalSyncMetaCompanion(
              id: Value(1),
              lastContentVersion: Value(0),
            ),
          );
        },
        onUpgrade: (m, from, to) async {},
      );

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

  Future<void> rebuildFts() async {
    await customStatement('DELETE FROM passages_fts;');
    await customStatement(
      "INSERT INTO passages_fts(passage_id, text) "
      "SELECT id, coalesce(transcription, original_text, '') FROM text_passages;",
    );
    await customStatement('DELETE FROM techniques_fts;');
    await customStatement(
      "INSERT INTO techniques_fts(technique_id, text) "
      "SELECT t.id, trim("
      "coalesce(t.original_name, '') || ' ' || "
      "coalesce(t.name_variants, '') || ' ' || "
      "coalesce(t.slug, '') || ' ' || "
      "coalesce(group_concat(tr.name || ' ' || coalesce(tr.description, '')), '')"
      ") FROM techniques t "
      "LEFT JOIN technique_translations tr ON tr.technique_id = t.id "
      "GROUP BY t.id;",
    );
  }

  Future<List<String>> searchPassageIds(String query, {int limit = 50}) async {
    final q = query.trim();
    if (q.isEmpty) return const [];
    final rows = await customSelect(
      'SELECT passage_id FROM passages_fts WHERE passages_fts MATCH ? LIMIT ?',
      variables: [Variable.withString(_ftsQuery(q)), Variable.withInt(limit)],
      readsFrom: {textPassages},
    ).get();
    return rows.map((r) => r.read<String>('passage_id')).toList();
  }

  Future<List<String>> searchTechniqueIds(String query, {int limit = 50}) async {
    final q = query.trim();
    if (q.isEmpty) return const [];
    final rows = await customSelect(
      'SELECT technique_id FROM techniques_fts WHERE techniques_fts MATCH ? LIMIT ?',
      variables: [Variable.withString(_ftsQuery(q)), Variable.withInt(limit)],
      readsFrom: {techniques},
    ).get();
    return rows.map((r) => r.read<String>('technique_id')).toList();
  }

  static String _ftsQuery(String raw) {
    final token = raw.replaceAll(RegExp(r'[^\wÄÖÜäöüß\-]+', unicode: true), ' ').trim();
    if (token.isEmpty) return '""';
    return token
        .split(RegExp(r'\s+'))
        .where((t) => t.isNotEmpty)
        .map((t) => '$t*')
        .join(' AND ');
  }
}
