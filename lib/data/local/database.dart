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
    LocalSessionEntries,
  ],
)
class HemaDatabase extends _$HemaDatabase {
  HemaDatabase({QueryExecutor? executor}) : super(openConnection(override: executor));

  HemaDatabase.forExecutor(super.e);

  static const historicalText = HistoricalText();

  @override
  int get schemaVersion => 2;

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

  Future<void> rebuildFts() async {
    await _createFts();
    await customStatement('DELETE FROM passages_fts;');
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
    }
    await customStatement('DELETE FROM techniques_fts;');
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
      await customInsert(
        'INSERT INTO techniques_fts(technique_id, text) VALUES (?, ?)',
        variables: [
          Variable.withString(t.id),
          Variable.withString(historicalText.indexDocument(buf.toString())),
        ],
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
}
