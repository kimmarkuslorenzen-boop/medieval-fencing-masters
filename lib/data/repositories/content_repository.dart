import 'package:collection/collection.dart';
import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/repositories/content_models.dart';

/// UI reads only from the local Drift database (single source of truth).
class ContentRepository {
  ContentRepository(this._db);

  final HemaDatabase _db;

  Future<AttributionView?> attributionById(String? id) async {
    if (id == null) return null;
    final row = await (_db.select(_db.attributions)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : AttributionView.fromRow(row);
  }

  T? _pickLang<T>({
    required List<T> rows,
    required String Function(T) langOf,
    required String lang,
  }) {
    return rows.firstWhereOrNull((r) => langOf(r) == lang) ??
        rows.firstWhereOrNull((r) => langOf(r) == 'de') ??
        rows.firstWhereOrNull((r) => langOf(r) == 'en') ??
        rows.firstOrNull;
  }

  Future<List<MasterListItem>> listMasters({String lang = 'de'}) async {
    final masters = await (_db.select(_db.masters)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
    final result = <MasterListItem>[];
    for (final m in masters) {
      final trans = await (_db.select(_db.masterTranslations)
            ..where((t) => t.masterId.equals(m.id)))
          .get();
      final bio = _pickLang(
        rows: trans,
        langOf: (t) => t.lang,
        lang: lang,
      )?.bio;
      String? traditionName;
      if (m.traditionId != null) {
        final names = await (_db.select(_db.traditionTranslations)
              ..where((t) => t.traditionId.equals(m.traditionId!)))
            .get();
        traditionName = _pickLang(
          rows: names,
          langOf: (t) => t.lang,
          lang: lang,
        )?.name;
      }
      result.add(
        MasterListItem(
          id: m.id,
          name: m.name,
          birth: m.birth,
          death: m.death,
          traditionName: traditionName,
          bio: bio,
          attribution: await attributionById(m.attributionId),
        ),
      );
    }
    return result;
  }

  Future<MasterListItem?> getMaster(String id, {String lang = 'de'}) async {
    final all = await listMasters(lang: lang);
    return all.firstWhereOrNull((m) => m.id == id);
  }

  Future<List<WorkListItem>> listWorks({
    String lang = 'de',
    String? masterId,
  }) async {
    final query = _db.select(_db.manuscripts)
      ..orderBy([(t) => OrderingTerm.asc(t.title)]);
    if (masterId != null) {
      query.where((t) => t.masterId.equals(masterId));
    }
    final rows = await query.get();
    final result = <WorkListItem>[];
    for (final m in rows) {
      result.add(await _workItem(m, lang));
    }
    return result;
  }

  Future<WorkListItem> _workItem(Manuscript m, String lang) async {
    final trans = await (_db.select(_db.manuscriptTranslations)
          ..where((t) => t.manuscriptId.equals(m.id)))
        .get();
    final t = _pickLang(rows: trans, langOf: (r) => r.lang, lang: lang);
    String? masterName;
    if (m.masterId != null) {
      final master = await (_db.select(_db.masters)
            ..where((x) => x.id.equals(m.masterId!)))
          .getSingleOrNull();
      masterName = master?.name;
    }
    final count = await (_db.select(_db.textPassages)
          ..where((t) => t.manuscriptId.equals(m.id)))
        .get();
    return WorkListItem(
      id: m.id,
      title: (t?.title?.isNotEmpty ?? false) ? t!.title! : m.title,
      dating: m.dating,
      shelfmark: m.shelfmark,
      masterName: masterName,
      description: t?.description,
      passageCount: count.length,
      attribution: await attributionById(m.attributionId),
    );
  }

  Future<WorkDetail?> getWork(String id, {String lang = 'de'}) async {
    final row = await (_db.select(_db.manuscripts)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    final work = await _workItem(row, lang);
    final passages = await (_db.select(_db.textPassages)
          ..where((t) => t.manuscriptId.equals(id))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    final passageViews = <PassageView>[];
    for (final p in passages) {
      passageViews.add(await _passageView(p, lang));
    }
    final exemplars = await (_db.select(_db.digitalExemplars)
          ..where((t) => t.manuscriptId.equals(id))
          ..orderBy([
            (t) => OrderingTerm.desc(t.isPrimary),
            (t) => OrderingTerm.asc(t.shelfmark),
          ]))
        .get();
    final exemplarViews = <DigitalExemplarView>[];
    for (final e in exemplars) {
      String? archiveName;
      if (e.archiveId != null) {
        final a = await (_db.select(_db.archives)
              ..where((t) => t.id.equals(e.archiveId!)))
            .getSingleOrNull();
        archiveName = a?.name;
      }
      exemplarViews.add(
        DigitalExemplarView(
          id: e.id,
          url: e.archiveOriginalUrl,
          isPrimary: e.isPrimary,
          shelfmark: e.shelfmark,
          archiveName: archiveName,
          licenseCode: e.licenseCode,
          licenseUrl: e.licenseUrl,
          iiifManifestUrl: e.iiifManifestUrl,
          notes: e.notes,
          attribution: await attributionById(e.attributionId),
        ),
      );
    }
    return WorkDetail(work: work, passages: passageViews, exemplars: exemplarViews);
  }

  Future<PassageView> _passageView(TextPassage p, String lang) async {
    final trans = await (_db.select(_db.passageTranslations)
          ..where((t) => t.passageId.equals(p.id)))
        .get();
    final t = _pickLang(rows: trans, langOf: (r) => r.lang, lang: lang);
    final text = t?.translatedText ?? p.transcription ?? p.originalText;
    return PassageView(
      id: p.id,
      manuscriptId: p.manuscriptId,
      sortOrder: p.sortOrder,
      folioStart: p.folioStart,
      folioEnd: p.folioEnd,
      text: text,
      attribution: await attributionById(p.attributionId),
    );
  }

  Future<List<WeaponOption>> listWeapons({String lang = 'de'}) async {
    final weapons = await (_db.select(_db.weapons)
          ..orderBy([(t) => OrderingTerm.asc(t.slug)]))
        .get();
    final result = <WeaponOption>[];
    for (final wpn in weapons) {
      final trans = await (_db.select(_db.weaponTranslations)
            ..where((t) => t.weaponId.equals(wpn.id)))
          .get();
      final name = _pickLang(
            rows: trans,
            langOf: (t) => t.lang,
            lang: lang,
          )?.name ??
          wpn.slug;
      result.add(WeaponOption(id: wpn.id, slug: wpn.slug, name: name));
    }
    return result;
  }

  Future<List<TechniqueListItem>> listTechniques({
    String lang = 'de',
    String? weaponId,
    String? category,
    String? search,
  }) async {
    var ids = <String>[];
    if (search != null && search.trim().isNotEmpty) {
      ids = await _db.searchTechniqueIds(search);
      if (ids.isEmpty) return const [];
    }
    final query = _db.select(_db.techniques)
      ..orderBy([(t) => OrderingTerm.asc(t.originalName)]);
    if (weaponId != null) query.where((t) => t.weaponId.equals(weaponId));
    if (category != null) query.where((t) => t.category.equals(category));
    if (ids.isNotEmpty) query.where((t) => t.id.isIn(ids));
    final rows = await query.get();
    final result = <TechniqueListItem>[];
    for (final t in rows) {
      result.add(await _techniqueItem(t, lang));
    }
    return result;
  }

  Future<TechniqueListItem> _techniqueItem(Technique t, String lang) async {
    final trans = await (_db.select(_db.techniqueTranslations)
          ..where((x) => x.techniqueId.equals(t.id)))
        .get();
    final tr = _pickLang(rows: trans, langOf: (r) => r.lang, lang: lang);
    String? weaponName;
    if (t.weaponId != null) {
      final names = await (_db.select(_db.weaponTranslations)
            ..where((x) => x.weaponId.equals(t.weaponId!)))
          .get();
      weaponName = _pickLang(
        rows: names,
        langOf: (r) => r.lang,
        lang: lang,
      )?.name;
    }
    return TechniqueListItem(
      id: t.id,
      originalName: t.originalName ?? t.slug,
      modernName: tr?.name ?? t.originalName ?? t.slug,
      category: t.category,
      weaponName: weaponName,
      weaponId: t.weaponId,
      isAiGenerated: tr?.isAiGenerated ?? false,
      reviewStatus: tr?.reviewStatus ?? t.reviewStatus,
      aiLabel: tr?.label,
      attribution: await attributionById(tr?.attributionId ?? t.attributionId),
    );
  }

  Future<TechniqueDetail?> getTechnique(String id, {String lang = 'de'}) async {
    final row = await (_db.select(_db.techniques)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return null;
    final item = await _techniqueItem(row, lang);
    final trans = await (_db.select(_db.techniqueTranslations)
          ..where((t) => t.techniqueId.equals(id)))
        .get();
    final tr = _pickLang(rows: trans, langOf: (r) => r.lang, lang: lang);
    final sources = await (_db.select(_db.techniqueSources)
          ..where((t) => t.techniqueId.equals(id)))
        .get();
    // Stable order: definition, application, mention, then folio.
    const roleOrder = {'definition': 0, 'application': 1, 'mention': 2};
    sources.sort((a, b) {
      final ra = roleOrder[a.role] ?? 9;
      final rb = roleOrder[b.role] ?? 9;
      return ra.compareTo(rb);
    });
    final sourceViews = <TechniqueSourceView>[];
    for (final s in sources) {
      PassageView? passage;
      if (s.passageId != null) {
        final p = await (_db.select(_db.textPassages)
              ..where((t) => t.id.equals(s.passageId!)))
            .getSingleOrNull();
        if (p != null) passage = await _passageView(p, lang);
      }
      sourceViews.add(
        TechniqueSourceView(
          id: s.id,
          role: s.role,
          note: s.note,
          passage: passage,
        ),
      );
    }
    return TechniqueDetail(
      item: item,
      description: tr?.description,
      translationAttribution: await attributionById(tr?.attributionId),
      sources: sourceViews,
    );
  }

  Future<List<LocalTrainingSession>> listTrainingSessions() {
    return (_db.select(_db.localTrainingSessions)
          ..orderBy([(t) => OrderingTerm.desc(t.startedAt)]))
        .get();
  }

  Future<void> addTrainingSession({
    required String id,
    required String title,
    required DateTime startedAt,
    String? notes,
  }) async {
    final now = DateTime.now().toUtc();
    await _db.into(_db.localTrainingSessions).insert(
          LocalTrainingSessionsCompanion.insert(
            id: id,
            title: title,
            startedAt: startedAt.toUtc(),
            notes: Value(notes),
            pendingRemoteSync: const Value(true),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Stream<List<Master>> watchMasters() =>
      (_db.select(_db.masters)..orderBy([(t) => OrderingTerm.asc(t.name)]))
          .watch();
}
