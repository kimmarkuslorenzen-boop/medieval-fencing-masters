import 'package:hema_app/data/local/database.dart';

class AttributionView {
  const AttributionView({
    required this.id,
    required this.sourceName,
    required this.licenseCode,
    this.sourceUrl,
    this.author,
    this.licenseUrl,
    this.attributionText,
    this.approvalStatus,
  });

  final String id;
  final String sourceName;
  final String? sourceUrl;
  final String? author;
  final String licenseCode;
  final String? licenseUrl;
  final String? attributionText;
  final String? approvalStatus;

  factory AttributionView.fromRow(Attribution row) {
    return AttributionView(
      id: row.id,
      sourceName: row.sourceName,
      sourceUrl: row.sourceUrl,
      author: row.author,
      licenseCode: row.licenseCode,
      licenseUrl: row.licenseUrl,
      attributionText: row.attributionText,
      approvalStatus: row.approvalStatus,
    );
  }
}

class MasterListItem {
  const MasterListItem({
    required this.id,
    required this.name,
    this.birth,
    this.death,
    this.traditionName,
    this.bio,
    this.attribution,
  });

  final String id;
  final String name;
  final String? birth;
  final String? death;
  final String? traditionName;
  final String? bio;
  final AttributionView? attribution;

  /// Floruit-only values live in [birth] (e.g. "fl. 1433–1467") and must
  /// not be joined with a missing death as "fl. …–?".
  String get lifeDates {
    final b = (birth ?? '').trim();
    final d = (death ?? '').trim();
    if (b.isNotEmpty && d.isNotEmpty) return '$b–$d';
    if (b.isNotEmpty) return b;
    return d;
  }
}

class WorkListItem {
  const WorkListItem({
    required this.id,
    required this.title,
    this.dating,
    this.shelfmark,
    this.masterName,
    this.description,
    this.passageCount = 0,
    this.attribution,
  });

  final String id;
  final String title;
  final String? dating;
  final String? shelfmark;
  final String? masterName;
  final String? description;
  final int passageCount;
  final AttributionView? attribution;
}

/// One facsimile page that stays at the holding institution (IIIF). Only
/// reduced renditions are requested.
class FacsimilePage {
  const FacsimilePage({
    required this.id,
    required this.folio,
    required this.thumbnailUrl,
    required this.imageUrl,
    this.attribution,
    this.licenseUrl,
    this.sourceUrl,
  });

  final String id;
  final String folio;

  /// Small rendition for the page strip (about 300 px high).
  final String thumbnailUrl;

  /// Reduced rendition for the zoom viewer (about 1400 px high).
  final String imageUrl;
  final String? attribution;
  final String? licenseUrl;
  final String? sourceUrl;

  String get licenseLabel => facsimileLicenseLabel(licenseUrl);
}

/// Readable short licence name for a licence URL (e.g. CC0 1.0).
String facsimileLicenseLabel(String? url) {
  final u = (url ?? '').toLowerCase();
  if (u.isEmpty) return '';
  if (u.contains('publicdomain/zero')) return 'CC0 1.0';
  if (u.contains('publicdomain/mark')) return 'Public Domain Mark 1.0';
  final m = RegExp(r'licenses/([a-z\-]+)/([0-9.]+)').firstMatch(u);
  if (m != null) return 'CC ${m.group(1)!.toUpperCase()} ${m.group(2)}';
  return url!;
}

/// Facsimile of a digitised work (provenance) with the pages that belong to
/// the chapter in question (all published pages for a work overview).
class FacsimileInfo {
  const FacsimileInfo({
    required this.workId,
    required this.title,
    required this.pageCount,
    required this.pages,
    this.institution,
    this.attribution,
    this.licenseUrl,
    this.sourceUrl,
  });

  final String workId;
  final String title;
  final String? institution;
  final String? attribution;
  final String? licenseUrl;
  final String? sourceUrl;

  /// All published pages of the work.
  final int pageCount;

  /// Pages of the chapter (empty for the work overview).
  final List<FacsimilePage> pages;

  String get licenseLabel => facsimileLicenseLabel(licenseUrl);
}

class PassageView {
  const PassageView({
    required this.id,
    required this.manuscriptId,
    required this.sortOrder,
    this.folioStart,
    this.folioEnd,
    this.chapterId,
    this.text,
    this.transcription,
    this.originalText,
    this.translation,
    this.isAiGenerated = false,
    this.reviewStatus,
    this.generator,
    this.attribution,
    this.translationAttribution,
    this.images = const [],
  });

  final String id;
  final String manuscriptId;
  final int sortOrder;
  final String? folioStart;
  final String? folioEnd;
  final String? chapterId;
  final String? text;
  final String? transcription;
  final String? originalText;
  final String? translation;
  final bool isAiGenerated;
  final String? reviewStatus;
  final String? generator;
  final AttributionView? attribution;
  final AttributionView? translationAttribution;
  final List<PassageImageView> images;

  String get folioLabel {
    final start = folioStart;
    final end = folioEnd;
    if (start == null || start.isEmpty) return '';
    if (end == null || end.isEmpty || end == start) return start;
    return '$start–$end';
  }
}

class PassageImageView {
  const PassageImageView({
    required this.id,
    required this.imageId,
    required this.publicUrl,
    this.figureLabel,
    this.sortOrder = 0,
    this.folio,
    this.shelfmark,
    this.archiveName,
    this.viewerUrl,
    this.licenseCode,
    this.licenseUrl,
    this.assignmentConfidence = 'certain',
    this.reviewStatus,
    this.width,
    this.height,
    this.bytes,
    this.attribution,
  });

  final String id;
  final String imageId;
  final String publicUrl;
  final String? figureLabel;
  final int sortOrder;
  final String? folio;
  final String? shelfmark;
  final String? archiveName;
  final String? viewerUrl;
  final String? licenseCode;
  final String? licenseUrl;
  final String assignmentConfidence;
  final String? reviewStatus;
  final int? width;
  final int? height;
  final int? bytes;
  final AttributionView? attribution;

  bool get isUncertain => assignmentConfidence == 'uncertain';

  /// Rule-based assignment that nobody has checked yet ("KI-generiert").
  bool get isUnreviewed => reviewStatus == 'unreviewed';

  /// Image taken over from Wiktenauer (separate source block with page URL,
  /// File: page, holding library and licence as stated there).
  bool get isWiktenauer =>
      (attribution?.sourceName ?? '').trim().toLowerCase() == 'wiktenauer';
}

class DigitalExemplarView {
  const DigitalExemplarView({
    required this.id,
    required this.url,
    required this.isPrimary,
    this.shelfmark,
    this.archiveName,
    this.licenseCode,
    this.licenseUrl,
    this.iiifManifestUrl,
    this.notes,
    this.attribution,
  });

  final String id;
  final String url;
  final bool isPrimary;
  final String? shelfmark;
  final String? archiveName;
  final String? licenseCode;
  final String? licenseUrl;
  final String? iiifManifestUrl;
  final String? notes;
  final AttributionView? attribution;
}

class WeaponOption {
  const WeaponOption({
    required this.id,
    required this.slug,
    required this.name,
  });

  final String id;
  final String slug;
  final String name;
}

class TechniqueListItem {
  const TechniqueListItem({
    required this.id,
    required this.originalName,
    required this.modernName,
    required this.category,
    this.weaponName,
    this.weaponId,
    this.workTitle,
    this.masterName,
    this.folio,
    this.isAiGenerated = false,
    this.reviewStatus,
    this.aiLabel,
    this.attribution,
  });

  final String id;
  final String originalName;
  final String modernName;
  final String category;
  final String? weaponName;
  final String? weaponId;
  final String? workTitle;
  final String? masterName;

  /// Folio of the main source passage (definition first), e.g. "1.8r".
  final String? folio;
  final bool isAiGenerated;
  final String? reviewStatus;
  final String? aiLabel;
  final AttributionView? attribution;
}

class TechniqueSourceView {
  const TechniqueSourceView({
    required this.id,
    required this.role,
    this.note,
    this.passage,
    this.chapterId,
    this.workId,
    this.chapterTitle,
    this.workTitle,
  });

  final String id;
  final String? role;
  final String? note;
  final PassageView? passage;
  final String? chapterId;
  final String? workId;
  final String? chapterTitle;
  final String? workTitle;
}

class TechniqueDetail {
  const TechniqueDetail({
    required this.item,
    required this.sources,
    this.description,
    this.translationAttribution,
  });

  final TechniqueListItem item;
  final String? description;
  final AttributionView? translationAttribution;
  final List<TechniqueSourceView> sources;
}

class WorkDetail {
  const WorkDetail({
    required this.work,
    required this.passages,
    required this.exemplars,
    this.chapters = const [],
    this.unchapteredCount = 0,
    this.facsimile,
  });

  final WorkListItem work;

  /// Published facsimile (e.g. Getty CC0) of this book, if any.
  final FacsimileInfo? facsimile;
  final List<PassageView> passages;

  /// Passages directly under the work (no chapter), e.g. Coburg Hz. 014.
  final int unchapteredCount;
  final List<DigitalExemplarView> exemplars;
  final List<ChapterListItem> chapters;
}

class ChapterListItem {
  const ChapterListItem({
    required this.id,
    required this.manuscriptId,
    required this.sortOrder,
    required this.slug,
    required this.title,
    required this.origin,
    this.parentId,
    this.titleSource,
    this.passageCount = 0,
    this.folioStart,
    this.folioEnd,
    this.children = const [],
    this.attribution,
  });

  final String id;
  final String manuscriptId;
  final String? parentId;
  final int sortOrder;
  final String slug;
  final String title;
  final String? titleSource;
  final String origin;
  final int passageCount;
  final String? folioStart;
  final String? folioEnd;
  final List<ChapterListItem> children;
  final AttributionView? attribution;

  bool get isProposed => origin == 'proposed';

  String get folioLabel {
    final start = folioStart;
    final end = folioEnd;
    if (start == null || start.isEmpty) return '';
    if (end == null || end.isEmpty || end == start) return start;
    return '$start–$end';
  }
}

/// A reading unit (chapter with own passages) in the work's reading
/// order, for prev/next and the folio jump list.
class ChapterNavEntry {
  const ChapterNavEntry({
    required this.id,
    required this.title,
    this.folioLabel = '',
    this.parentId,
    this.parentTitle,
  });

  final String id;
  final String title;
  final String folioLabel;
  final String? parentId;
  final String? parentTitle;
}

class ChapterDetail {
  const ChapterDetail({
    required this.chapter,
    required this.work,
    required this.passages,
    required this.exemplars,
    this.parent,
    this.children = const [],
    this.siblings = const [],
    this.previous,
    this.next,
    this.firstReading,
    this.facsimile,
  });

  final ChapterListItem chapter;

  /// Facsimile pages that belong to this chapter (by folio range).
  final FacsimileInfo? facsimile;
  final WorkListItem work;
  final ChapterListItem? parent;
  final List<ChapterListItem> children;
  final List<PassageView> passages;
  final List<DigitalExemplarView> exemplars;

  /// Reading units of the same group (same parent), in order; contains
  /// this chapter when it has passages.
  final List<ChapterNavEntry> siblings;

  /// Previous/next reading unit across the whole work (seamless into the
  /// neighbouring group).
  final ChapterNavEntry? previous;
  final ChapterNavEntry? next;

  /// For a group without own passages: its first reading unit.
  final ChapterNavEntry? firstReading;

  /// 1-based position among [siblings]; 0 when not a reading unit.
  int get indexInGroup => siblings.indexWhere((e) => e.id == chapter.id) + 1;
}

class SearchHit {
  const SearchHit({
    required this.kind,
    required this.id,
    required this.title,
    required this.snippet,
    this.subtitle,
    this.folio,
    this.workTitle,
    this.workId,
    this.chapterId,
    this.masterId,
    this.isAiGenerated = false,
    this.reviewStatus,
    this.aiLabel,
    this.attribution,
    this.isOwn = false,
  });

  final SearchHitKind kind;

  /// User-created master/chapter ("Eigene Quelle").
  final bool isOwn;
  final String id;
  final String title;
  final String snippet;
  final String? subtitle;
  final String? folio;
  final String? workTitle;
  final String? workId;
  final String? chapterId;
  final String? masterId;
  final bool isAiGenerated;
  final String? reviewStatus;
  final String? aiLabel;
  final AttributionView? attribution;
}

enum SearchHitKind { master, work, chapter, technique, passage }

class SearchResults {
  const SearchResults({
    required this.query,
    this.masters = const [],
    this.works = const [],
    this.chapters = const [],
    this.techniques = const [],
    this.passages = const [],
  });

  final String query;
  final List<SearchHit> masters;
  final List<SearchHit> works;
  final List<SearchHit> chapters;
  final List<SearchHit> techniques;
  final List<SearchHit> passages;

  int get total =>
      masters.length +
      works.length +
      chapters.length +
      techniques.length +
      passages.length;

  bool get isEmpty => total == 0;
}
