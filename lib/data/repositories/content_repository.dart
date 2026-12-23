import 'package:collection/collection.dart';
import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';
import 'package:hema_app/data/local/own_sources_repository.dart'
    show kOwnWorkId;
import 'package:hema_app/data/repositories/content_models.dart';
import 'package:hema_app/data/repositories/folio_ranges.dart';

/// UI reads only from the local Drift database (single source of truth).
class ContentRepository {
  ContentRepository(this._db);

  /// Slug suffix of page/section entries created by the chapter split.
  static final _splitChild = RegExp(r'--p\d{3}$');

  final HemaDatabase _db;

  Future<AttributionView?> attributionById(String? id) async {
    if (id == null) return null;
    final row = await (_db.select(
      _db.attributions,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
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
    final masters = await (_db.select(
      _db.masters,
    )..orderBy([(t) => OrderingTerm.asc(t.name)])).get();
    final result = <MasterListItem>[];
    for (final m in masters) {
      final trans = await (_db.select(
        _db.masterTranslations,
      )..where((t) => t.masterId.equals(m.id))).get();
      final bio = _pickLang(
        rows: trans,
        langOf: (t) => t.lang,
        lang: lang,
      )?.bio;
      String? traditionName;
      if (m.traditionId != null) {
        final names = await (_db.select(
          _db.traditionTranslations,
        )..where((t) => t.traditionId.equals(m.traditionId!))).get();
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
    final trans = await (_db.select(
      _db.manuscriptTranslations,
    )..where((t) => t.manuscriptId.equals(m.id))).get();
    final t = _pickLang(rows: trans, langOf: (r) => r.lang, lang: lang);
    String? masterName;
    if (m.masterId != null) {
      final master = await (_db.select(
        _db.masters,
      )..where((x) => x.id.equals(m.masterId!))).getSingleOrNull();
      masterName = master?.name;
    }
    final count = await (_db.select(
      _db.textPassages,
    )..where((t) => t.manuscriptId.equals(m.id))).get();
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

  Future<List<WorkDetail>> listWorksWithChaptersForMaster(
    String masterId, {
    String lang = 'de',
  }) async {
    final works = await listWorks(lang: lang, masterId: masterId);
    final details = <WorkDetail>[];
    for (final w in works) {
      final detail = await getWork(w.id, lang: lang);
      if (detail != null) details.add(detail);
    }
    return details;
  }

  Future<WorkDetail?> getWork(String id, {String lang = 'de'}) async {
    final row = await (_db.select(
      _db.manuscripts,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return null;
    final work = await _workItem(row, lang);
    final exemplars = await _exemplarsForWork(id);
    final chapters = await listChaptersForWork(id, lang: lang);
    final loose = await (_db.select(
      _db.textPassages,
    )..where((t) => t.manuscriptId.equals(id) & t.chapterId.isNull())).get();
    return WorkDetail(
      work: work,
      passages: const [],
      exemplars: exemplars,
      chapters: chapters,
      unchapteredCount: loose.length,
      facsimile: await facsimileForManuscript(id),
    );
  }

  /// Published facsimile of a book. Without [chapterTitle] only the
  /// provenance and the page count are returned; with it the pages whose
  /// folio lies in the title's ranges ("… (9r – 18v, 38r – 38v)") are
  /// included, in leaf order. Null when the book has no published pages.
  Future<FacsimileInfo?> facsimileForManuscript(
    String manuscriptId, {
    String? chapterTitle,
  }) async {
    final work = await (_db.select(
      _db.sourceWorks,
    )..where((t) => t.manuscriptId.equals(manuscriptId))).getSingleOrNull();
    if (work == null) return null;
    final rows = await (_db.select(
      _db.sourceImages,
    )..where((t) => t.workId.equals(work.workId))).get();
    if (rows.isEmpty) return null;
    final pages = <MapEntry<FolioKey, FacsimilePage>>[];
    if (chapterTitle != null) {
      final ranges = parseFolioRanges(chapterTitle);
      for (final r in rows) {
        final key = FolioKey.tryParse(r.matchKey ?? r.folio);
        final service = (r.iiifServiceUrl ?? '').trim();
        if (key == null || service.isEmpty) continue;
        if (!ranges.any((range) => range.contains(key))) continue;
        pages.add(
          MapEntry(
            key,
            FacsimilePage(
              id: r.id,
              folio: key.toString(),
              thumbnailUrl: (r.thumbnailUrl ?? '').trim().isNotEmpty
                  ? r.thumbnailUrl!
                  : '$service/full/,300/0/default.jpg',
              imageUrl: '$service/full/,1400/0/default.jpg',
              attribution: r.attribution ?? work.attribution,
              licenseUrl: r.license ?? work.license,
              sourceUrl: r.institutionObjectUrl ?? r.sourceObjectUrl,
            ),
          ),
        );
      }
      pages.sort((a, b) => a.key.compareTo(b.key));
    }
    return FacsimileInfo(
      workId: work.workId,
      title: work.title,
      institution: work.institution,
      attribution: work.attribution,
      licenseUrl: work.license,
      sourceUrl: work.sourceObjectUrl,
      pageCount: rows.length,
      pages: [for (final p in pages) p.value],
    );
  }

  /// Passages that sit directly under a work without a chapter.
  Future<List<PassageView>> listUnchapteredPassages(
    String workId, {
    String lang = 'de',
  }) async {
    final rows =
        await (_db.select(_db.textPassages)
              ..where(
                (t) => t.manuscriptId.equals(workId) & t.chapterId.isNull(),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
            .get();
    return [for (final r in rows) await _passageView(r, lang)];
  }

  Future<List<DigitalExemplarView>> _exemplarsForWork(
    String manuscriptId,
  ) async {
    final exemplars =
        await (_db.select(_db.digitalExemplars)
              ..where((t) => t.manuscriptId.equals(manuscriptId))
              ..orderBy([
                (t) => OrderingTerm.desc(t.isPrimary),
                (t) => OrderingTerm.asc(t.shelfmark),
              ]))
            .get();
    final exemplarViews = <DigitalExemplarView>[];
    for (final e in exemplars) {
      String? archiveName;
      if (e.archiveId != null) {
        final a = await (_db.select(
          _db.archives,
        )..where((t) => t.id.equals(e.archiveId!))).getSingleOrNull();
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
    return exemplarViews;
  }

  Future<List<ChapterListItem>> listChaptersForWork(
    String manuscriptId, {
    String lang = 'de',
  }) async => (await _chapterTree(manuscriptId, lang)).roots;

  /// Loads the whole chapter tree of a work with a fixed number of queries
  /// (chapters, titles, passage folios, attributions) instead of one set
  /// per chapter.
  Future<_ChapterTree> _chapterTree(String manuscriptId, String lang) async {
    final rows =
        await (_db.select(_db.chapters)
              ..where((t) => t.manuscriptId.equals(manuscriptId))
              ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
            .get();
    if (rows.isEmpty) return const _ChapterTree([], {});
    final trans = await _db
        .customSelect(
          'SELECT ct.chapter_id AS cid, ct.lang AS lang, ct.title AS title '
          'FROM chapter_translations ct '
          'JOIN chapters c ON c.id = ct.chapter_id WHERE c.manuscript_id = ?',
          variables: [Variable.withString(manuscriptId)],
          readsFrom: {_db.chapterTranslations, _db.chapters},
        )
        .get();
    final titlesBy = groupBy(trans, (r) => r.read<String>('cid'));
    final passages = await _db
        .customSelect(
          'SELECT chapter_id AS cid, folio_start AS fs, folio_end AS fe '
          'FROM text_passages WHERE manuscript_id = ? AND chapter_id IS NOT NULL '
          'ORDER BY sort_order',
          variables: [Variable.withString(manuscriptId)],
          readsFrom: {_db.textPassages},
        )
        .get();
    final passagesBy = groupBy(passages, (r) => r.read<String>('cid'));
    final attrIds = rows.map((r) => r.attributionId).toSet().toList();
    final attrs = {
      for (final a in await (_db.select(
        _db.attributions,
      )..where((t) => t.id.isIn(attrIds))).get())
        a.id: AttributionView.fromRow(a),
    };
    final byParent = groupBy(rows, (Chapter c) => c.parentId);
    final flat = <String, ChapterListItem>{};
    ChapterListItem build(Chapter row) {
      final kids = [
        for (final k in byParent[row.id] ?? const <Chapter>[]) build(k),
      ];
      final t = _pickLang(
        rows: titlesBy[row.id] ?? const [],
        langOf: (r) => r.read<String>('lang'),
        lang: lang,
      );
      final title = t?.read<String>('title');
      final ps = passagesBy[row.id] ?? const [];
      String? fs = ps.isEmpty ? null : ps.first.readNullable<String>('fs');
      String? fe = ps.isEmpty
          ? null
          : (ps.last.readNullable<String>('fe') ??
                ps.last.readNullable<String>('fs'));
      if (ps.isEmpty && kids.isNotEmpty) {
        // Group without own passages: folio range of its entries.
        fs = kids.map((k) => k.folioStart).firstWhereOrNull((f) => f != null);
        fe = kids.reversed
            .map((k) => k.folioEnd ?? k.folioStart)
            .firstWhereOrNull((f) => f != null);
      }
      final item = ChapterListItem(
        id: row.id,
        manuscriptId: row.manuscriptId,
        parentId: row.parentId,
        sortOrder: row.sortOrder,
        slug: row.slug,
        title: (title != null && title.isNotEmpty)
            ? title
            : (row.titleSource ?? row.slug),
        titleSource: row.titleSource,
        origin: row.origin,
        passageCount: ps.length,
        folioStart: fs,
        folioEnd: fe,
        children: kids,
        attribution: attrs[row.attributionId],
      );
      flat[row.id] = item;
      return item;
    }

    final ids = {for (final r in rows) r.id};
    // Roots, plus orphans whose parent is not (yet) synced.
    final roots = [
      for (final r in rows)
        if (r.parentId == null || !ids.contains(r.parentId)) build(r),
    ];
    return _ChapterTree(roots, flat);
  }

  Future<ChapterListItem?> getChapterItem(
    String id, {
    String lang = 'de',
  }) async {
    final row = await (_db.select(
      _db.chapters,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return null;
    final tree = await _chapterTree(row.manuscriptId, lang);
    return tree.flat[id];
  }

  Future<ChapterDetail?> getChapter(String id, {String lang = 'de'}) async {
    final row = await (_db.select(
      _db.chapters,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return null;
    final tree = await _chapterTree(row.manuscriptId, lang);
    final chapter = tree.flat[id];
    if (chapter == null) return null;
    final workRow = await (_db.select(
      _db.manuscripts,
    )..where((t) => t.id.equals(row.manuscriptId))).getSingleOrNull();
    if (workRow == null) return null;
    final work = await _workItem(workRow, lang);
    final parent = row.parentId == null ? null : tree.flat[row.parentId!];
    final passageRows =
        await (_db.select(_db.textPassages)
              ..where((t) => t.chapterId.equals(id))
              ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
            .get();
    final passages = <PassageView>[];
    for (final pr in passageRows) {
      passages.add(await _passageView(pr, lang));
    }
    final exemplars = await _exemplarsForWork(row.manuscriptId);
    // Reading order: depth-first, chapters with own passages.
    final order = <ChapterNavEntry>[];
    void walk(ChapterListItem c) {
      if (c.passageCount > 0) {
        final p = c.parentId == null ? null : tree.flat[c.parentId!];
        order.add(
          ChapterNavEntry(
            id: c.id,
            title: c.title,
            folioLabel: c.folioLabel,
            parentId: c.parentId,
            parentTitle: p?.title,
          ),
        );
      }
      for (final k in c.children) {
        walk(k);
      }
    }

    tree.roots.forEach(walk);
    final at = order.indexWhere((e) => e.id == id);
    ChapterNavEntry? firstReading;
    if (at < 0) {
      // A group: first reading unit inside it.
      final sub = <ChapterNavEntry>[];
      void collect(ChapterListItem c) {
        final hit = order.firstWhereOrNull((e) => e.id == c.id);
        if (hit != null) sub.add(hit);
        for (final k in c.children) {
          collect(k);
        }
      }

      collect(chapter);
      firstReading = sub.firstOrNull;
    }
    return ChapterDetail(
      chapter: chapter,
      work: work,
      parent: parent,
      children: chapter.children,
      passages: passages,
      exemplars: exemplars,
      facsimile: await _chapterFacsimile(
        row.manuscriptId,
        chapter.title,
        chapter.titleSource,
      ),
      siblings: at < 0
          ? const []
          : [
              for (final e in order)
                if (e.parentId == row.parentId) e,
            ],
      previous: at > 0 ? order[at - 1] : null,
      next: at >= 0 && at + 1 < order.length ? order[at + 1] : null,
      firstReading: firstReading,
    );
  }

  Future<FacsimileInfo?> _chapterFacsimile(
    String manuscriptId,
    String title,
    String? titleSource,
  ) async {
    var info = await facsimileForManuscript(manuscriptId, chapterTitle: title);
    if ((info?.pages.isEmpty ?? true) && titleSource != null) {
      info = await facsimileForManuscript(
        manuscriptId,
        chapterTitle: titleSource,
      );
    }
    return (info == null || info.pages.isEmpty) ? null : info;
  }

  Future<PassageView> _passageView(TextPassage p, String lang) async {
    final trans = await (_db.select(
      _db.passageTranslations,
    )..where((t) => t.passageId.equals(p.id))).get();
    final picked = _pickLang(rows: trans, langOf: (r) => r.lang, lang: lang);
    final transcription = p.transcription ?? p.originalText;
    final translation = picked?.translatedText;
    final hasTranslation = translation != null && translation.trim().isNotEmpty;
    return PassageView(
      id: p.id,
      manuscriptId: p.manuscriptId,
      sortOrder: p.sortOrder,
      folioStart: p.folioStart,
      folioEnd: p.folioEnd,
      chapterId: p.chapterId,
      text: hasTranslation ? translation : transcription,
      transcription: transcription,
      originalText: p.originalText,
      translation: hasTranslation ? translation : null,
      isAiGenerated: picked?.isAiGenerated ?? false,
      reviewStatus: picked?.reviewStatus,
      generator: picked?.generator,
      attribution: await attributionById(p.attributionId),
      translationAttribution: await attributionById(picked?.attributionId),
      images: await _imagesForPassage(p.id),
    );
  }

  Future<List<PassageImageView>> _imagesForPassage(String passageId) async {
    final links =
        await (_db.select(_db.passageImages)
              ..where((t) => t.passageId.equals(passageId))
              ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
            .get();
    final out = <PassageImageView>[];
    for (final link in links) {
      final image = await (_db.select(
        _db.images,
      )..where((t) => t.id.equals(link.imageId))).getSingleOrNull();
      if (image == null) continue;
      final url = (image.publicUrl ?? '').trim();
      if (url.isEmpty) continue;
      String? archiveName;
      final archive = await (_db.select(
        _db.archives,
      )..where((t) => t.id.equals(image.archiveId))).getSingleOrNull();
      archiveName = archive?.name;
      out.add(
        PassageImageView(
          id: link.id,
          imageId: image.id,
          publicUrl: url,
          figureLabel: link.figureLabel ?? image.label,
          sortOrder: link.sortOrder,
          folio: image.folio,
          shelfmark: image.shelfmark,
          archiveName: archiveName,
          viewerUrl: image.viewerUrl,
          licenseCode: image.licenseCode,
          licenseUrl: image.licenseUrl,
          assignmentConfidence: link.assignmentConfidence,
          reviewStatus: link.reviewStatus,
          width: image.width,
          height: image.height,
          bytes: image.bytes,
          attribution: await attributionById(image.attributionId),
        ),
      );
    }
    return out;
  }

  Future<List<WeaponOption>> listWeapons({String lang = 'de'}) async {
    final weapons = await (_db.select(
      _db.weapons,
    )..orderBy([(t) => OrderingTerm.asc(t.slug)])).get();
    final result = <WeaponOption>[];
    for (final wpn in weapons) {
      final trans = await (_db.select(
        _db.weaponTranslations,
      )..where((t) => t.weaponId.equals(wpn.id))).get();
      final name =
          _pickLang(rows: trans, langOf: (t) => t.lang, lang: lang)?.name ??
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
    final trans = await (_db.select(
      _db.techniqueTranslations,
    )..where((x) => x.techniqueId.equals(t.id))).get();
    final tr = _pickLang(rows: trans, langOf: (r) => r.lang, lang: lang);
    String? weaponName;
    if (t.weaponId != null) {
      final names = await (_db.select(
        _db.weaponTranslations,
      )..where((x) => x.weaponId.equals(t.weaponId!))).get();
      weaponName = _pickLang(
        rows: names,
        langOf: (r) => r.lang,
        lang: lang,
      )?.name;
    }
    String? workTitle;
    String? masterName;
    String? folio;
    // Main source: definition first, then application, then mention, so the
    // folio shown in the list is stable and points to the defining passage.
    const roleOrder = {'definition': 0, 'application': 1, 'mention': 2};
    final sources = await (_db.select(
      _db.techniqueSources,
    )..where((s) => s.techniqueId.equals(t.id))).get();
    sources.sort(
      (a, b) => (roleOrder[a.role] ?? 9).compareTo(roleOrder[b.role] ?? 9),
    );
    final mainSource = sources.where((s) => s.passageId != null).firstOrNull;
    if (mainSource != null) {
      final passage = await (_db.select(
        _db.textPassages,
      )..where((p) => p.id.equals(mainSource.passageId!))).getSingleOrNull();
      if (passage != null) {
        folio = passage.folioStart;
        final work = await (_db.select(
          _db.manuscripts,
        )..where((m) => m.id.equals(passage.manuscriptId))).getSingleOrNull();
        if (work != null) {
          final wtr = await (_db.select(
            _db.manuscriptTranslations,
          )..where((x) => x.manuscriptId.equals(work.id))).get();
          workTitle =
              _pickLang(rows: wtr, langOf: (r) => r.lang, lang: lang)?.title ??
              work.title;
          if (work.masterId != null) {
            final master = await (_db.select(
              _db.masters,
            )..where((m) => m.id.equals(work.masterId!))).getSingleOrNull();
            masterName = master?.name;
          }
        }
      }
    }
    return TechniqueListItem(
      id: t.id,
      originalName: t.originalName ?? t.slug,
      modernName: tr?.name ?? t.originalName ?? t.slug,
      category: t.category,
      weaponName: weaponName,
      weaponId: t.weaponId,
      workTitle: workTitle,
      masterName: masterName,
      folio: folio,
      isAiGenerated: tr?.isAiGenerated ?? false,
      reviewStatus: tr?.reviewStatus ?? t.reviewStatus,
      aiLabel: tr?.label,
      attribution: await attributionById(tr?.attributionId ?? t.attributionId),
    );
  }

  Future<TechniqueDetail?> getTechnique(String id, {String lang = 'de'}) async {
    final row = await (_db.select(
      _db.techniques,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return null;
    final item = await _techniqueItem(row, lang);
    final trans = await (_db.select(
      _db.techniqueTranslations,
    )..where((t) => t.techniqueId.equals(id))).get();
    final tr = _pickLang(rows: trans, langOf: (r) => r.lang, lang: lang);
    final sources = await (_db.select(
      _db.techniqueSources,
    )..where((t) => t.techniqueId.equals(id))).get();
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
        final p = await (_db.select(
          _db.textPassages,
        )..where((t) => t.id.equals(s.passageId!))).getSingleOrNull();
        if (p != null) passage = await _passageView(p, lang);
      }
      String? chapterId;
      String? workId;
      String? chapterTitle;
      String? workTitle;
      if (passage != null) {
        workId = passage.manuscriptId;
        chapterId = passage.chapterId;
        if (chapterId != null) {
          final ch = await (_db.select(
            _db.chapters,
          )..where((c) => c.id.equals(chapterId!))).getSingleOrNull();
          if (ch != null) {
            final ctr = await (_db.select(
              _db.chapterTranslations,
            )..where((x) => x.chapterId.equals(ch.id))).get();
            chapterTitle =
                _pickLang(
                  rows: ctr,
                  langOf: (r) => r.lang,
                  lang: lang,
                )?.title ??
                ch.titleSource ??
                ch.slug;
          }
        }
        final work = await (_db.select(
          _db.manuscripts,
        )..where((m) => m.id.equals(passage!.manuscriptId))).getSingleOrNull();
        if (work != null) {
          final wtr = await (_db.select(
            _db.manuscriptTranslations,
          )..where((x) => x.manuscriptId.equals(work.id))).get();
          workTitle =
              _pickLang(rows: wtr, langOf: (r) => r.lang, lang: lang)?.title ??
              work.title;
        }
      }
      sourceViews.add(
        TechniqueSourceView(
          id: s.id,
          role: s.role,
          note: s.note,
          passage: passage,
          chapterId: chapterId,
          workId: workId,
          chapterTitle: chapterTitle,
          workTitle: workTitle,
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
    return (_db.select(
      _db.localTrainingSessions,
    )..orderBy([(t) => OrderingTerm.desc(t.startedAt)])).get();
  }

  Future<void> addTrainingSession({
    required String id,
    required String title,
    required DateTime startedAt,
    String? notes,
  }) async {
    final now = DateTime.now().toUtc();
    await _db
        .into(_db.localTrainingSessions)
        .insert(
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

  Stream<List<Master>> watchMasters() => (_db.select(
    _db.masters,
  )..orderBy([(t) => OrderingTerm.asc(t.name)])).watch();

  Future<SearchResults> search(
    String query, {
    String lang = 'de',
    int limit = 40,
  }) async {
    final q = query.trim();
    if (q.isEmpty) return SearchResults(query: q);

    final catalog = await _db.searchCatalog(q, limit: limit * 3);
    final byKind = <String, List<String>>{};
    for (final hit in catalog) {
      final ids = byKind.putIfAbsent(hit.kind, () => <String>[]);
      if (!ids.contains(hit.id)) ids.add(hit.id);
    }

    // Fallback for older test DBs / partial indexes.
    if (!byKind.containsKey('technique')) {
      byKind['technique'] = await _db.searchTechniqueIds(q, limit: limit);
    }
    if (!byKind.containsKey('passage')) {
      byKind['passage'] = await _db.searchPassageIds(q, limit: limit);
    }

    List<String> take(String kind) =>
        (byKind[kind] ?? const <String>[]).take(limit).toList();

    final masters = <SearchHit>[];
    for (final id in take('master')) {
      final item = await getMaster(id, lang: lang);
      if (item == null) continue;
      final body = [
        item.name,
        item.lifeDates,
        item.traditionName ?? '',
        item.bio ?? '',
      ].join('\n');
      final snip = HemaDatabase.historicalText.snippet(body, q);
      masters.add(
        SearchHit(
          kind: SearchHitKind.master,
          id: item.id,
          title: item.name,
          subtitle: [
            if (item.lifeDates.isNotEmpty) item.lifeDates,
            if (item.traditionName != null) item.traditionName!,
          ].join(' · '),
          snippet: snip.text,
          masterId: item.id,
          attribution: item.attribution,
        ),
      );
    }

    // Own masters ("Eigene Quelle").
    for (final id in take(HemaDatabase.ownMasterKind)) {
      final m = await (_db.select(
        _db.userMasters,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (m == null) continue;
      final snip = HemaDatabase.historicalText.snippet(
        [m.name, m.bio ?? ''].join('\n'),
        q,
      );
      masters.add(
        SearchHit(
          kind: SearchHitKind.master,
          id: m.id,
          title: m.name,
          snippet: snip.text,
          masterId: m.id,
          isOwn: true,
        ),
      );
    }

    final works = <SearchHit>[];
    for (final id in take('work')) {
      final item = await getWork(id, lang: lang);
      if (item == null) continue;
      final w = item.work;
      final body = [
        w.title,
        w.shelfmark ?? '',
        w.dating ?? '',
        w.description ?? '',
      ].join('\n');
      final snip = HemaDatabase.historicalText.snippet(body, q);
      works.add(
        SearchHit(
          kind: SearchHitKind.work,
          id: w.id,
          title: w.title,
          subtitle: [
            if (w.masterName != null) w.masterName!,
            if (w.dating != null) w.dating!,
            if (w.shelfmark != null) w.shelfmark!,
          ].join(' · '),
          snippet: snip.text,
          workId: w.id,
          attribution: w.attribution,
        ),
      );
    }

    // One batched tree per work for chapter and passage hits.
    final trees = <String, _ChapterTree>{};
    Future<_ChapterTree> treeOf(String manuscriptId) async =>
        trees[manuscriptId] ??= await _chapterTree(manuscriptId, lang);
    final chapterManuscript = <String, String>{};
    Future<ChapterListItem?> chapterItem(String id) async {
      var mid = chapterManuscript[id];
      if (mid == null) {
        final row = await (_db.select(
          _db.chapters,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (row == null) return null;
        mid = chapterManuscript[id] = row.manuscriptId;
      }
      return (await treeOf(mid)).flat[id];
    }

    /// Group title of a reading unit: the parent for page entries of a
    /// split chapter, else the chapter itself.
    Future<String?> groupTitle(String? chapterId) async {
      if (chapterId == null) return null;
      final c = await chapterItem(chapterId);
      if (c == null) return null;
      if (c.parentId != null && _splitChild.hasMatch(c.slug)) {
        return (await chapterItem(c.parentId!))?.title ?? c.title;
      }
      return c.title;
    }

    final chapters = <SearchHit>[];
    for (final id in take('chapter')) {
      final item = await chapterItem(id);
      if (item == null) continue;
      final parent = item.parentId == null
          ? null
          : await chapterItem(item.parentId!);
      final work = await (_db.select(
        _db.manuscripts,
      )..where((t) => t.id.equals(item.manuscriptId))).getSingleOrNull();
      final body = [item.title, item.titleSource ?? '', item.slug].join('\n');
      final snip = HemaDatabase.historicalText.snippet(body, q);
      chapters.add(
        SearchHit(
          kind: SearchHitKind.chapter,
          id: item.id,
          title: item.title,
          subtitle: [
            if (work != null) work.title,
            if (parent != null) parent.title,
            if (item.folioLabel.isNotEmpty) item.folioLabel,
            if (item.isProposed) 'vorgeschlagen',
          ].join(' · '),
          snippet: snip.text,
          workId: item.manuscriptId,
          chapterId: item.id,
          folio: item.folioLabel,
          workTitle: work?.title,
        ),
      );
    }

    // Own chapters: title, original text, transcription, translation.
    for (final id in take(HemaDatabase.ownChapterKind)) {
      final c = await (_db.select(
        _db.userChapters,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (c == null) continue;
      final ownMaster = await (_db.select(
        _db.userMasters,
      )..where((t) => t.id.equals(c.masterId))).getSingleOrNull();
      final masterName =
          ownMaster?.name ??
          (await (_db.select(
            _db.masters,
          )..where((t) => t.id.equals(c.masterId))).getSingleOrNull())?.name;
      final body = [
        c.transcription ?? '',
        c.originalText ?? '',
        c.translation ?? '',
        c.title,
      ].where((t) => t.trim().isNotEmpty).join('\n');
      final snip = HemaDatabase.historicalText.snippet(body, q);
      chapters.add(
        SearchHit(
          kind: SearchHitKind.chapter,
          id: c.id,
          title: c.title,
          subtitle: masterName,
          snippet: snip.text,
          workId: kOwnWorkId,
          chapterId: c.id,
          masterId: c.masterId,
          isOwn: true,
        ),
      );
    }

    final techniques = <SearchHit>[];
    for (final id in take('technique')) {
      final item = await getTechnique(id, lang: lang);
      if (item == null) continue;
      final body = [
        item.item.originalName,
        item.item.modernName,
        item.description ?? '',
      ].join('\n');
      final snip = HemaDatabase.historicalText.snippet(body, q);
      techniques.add(
        SearchHit(
          kind: SearchHitKind.technique,
          id: item.item.id,
          title: item.item.originalName,
          subtitle: [
            item.item.modernName,
            if (item.item.weaponName != null) item.item.weaponName!,
            item.item.category,
          ].join(' · '),
          snippet: snip.text,
          isAiGenerated: item.item.isAiGenerated,
          reviewStatus: item.item.reviewStatus,
          aiLabel: item.item.aiLabel,
          attribution: item.item.attribution ?? item.translationAttribution,
        ),
      );
    }

    final passages = <SearchHit>[];
    for (final id in take('passage')) {
      final row = await (_db.select(
        _db.textPassages,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) continue;
      final view = await _passageView(row, lang);
      final work = await (_db.select(
        _db.manuscripts,
      )..where((t) => t.id.equals(row.manuscriptId))).getSingleOrNull();
      final text = view.transcription ?? view.text ?? '';
      final snip = HemaDatabase.historicalText.snippet(text, q);
      final group = await groupTitle(row.chapterId);
      passages.add(
        SearchHit(
          kind: SearchHitKind.passage,
          id: view.id,
          title: work?.title ?? view.folioLabel,
          subtitle: group == null
              ? null
              : [
                  group,
                  if (view.folioLabel.isNotEmpty) view.folioLabel,
                ].join(' · '),
          folio: view.folioLabel,
          workTitle: work?.title,
          workId: row.manuscriptId,
          chapterId: row.chapterId,
          snippet: snip.text,
          attribution: view.attribution,
        ),
      );
    }

    return SearchResults(
      query: q,
      masters: masters,
      works: works,
      chapters: chapters,
      techniques: techniques,
      passages: passages,
    );
  }

  Future<void> updateTrainingSession(LocalTrainingSession session) async {
    await (_db.update(
      _db.localTrainingSessions,
    )..where((t) => t.id.equals(session.id))).write(
      LocalTrainingSessionsCompanion(
        title: Value(session.title),
        startedAt: Value(session.startedAt),
        endedAt: Value(session.endedAt),
        notes: Value(session.notes),
        pendingRemoteSync: const Value(true),
        pendingRemoteDelete: const Value(false),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<void> deleteTrainingSession(String id) async {
    final row = await (_db.select(
      _db.localTrainingSessions,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return;
    if (row.remoteId == null && !row.pendingRemoteSync) {
      await (_db.delete(
        _db.localSessionEntries,
      )..where((t) => t.sessionId.equals(id))).go();
      await (_db.delete(
        _db.localTrainingSessions,
      )..where((t) => t.id.equals(id))).go();
      return;
    }
    await (_db.update(
      _db.localTrainingSessions,
    )..where((t) => t.id.equals(id))).write(
      LocalTrainingSessionsCompanion(
        pendingRemoteDelete: const Value(true),
        pendingRemoteSync: const Value(false),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<List<LocalTrainingSession>> listVisibleTrainingSessions() async {
    final all = await listTrainingSessions();
    return all.where((s) => !s.pendingRemoteDelete).toList();
  }
}

class _ChapterTree {
  const _ChapterTree(this.roots, this.flat);

  final List<ChapterListItem> roots;
  final Map<String, ChapterListItem> flat;
}
