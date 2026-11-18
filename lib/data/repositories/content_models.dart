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

class PassageView {
  const PassageView({
    required this.id,
    required this.manuscriptId,
    required this.sortOrder,
    this.folioStart,
    this.folioEnd,
    this.text,
    this.attribution,
  });

  final String id;
  final String manuscriptId;
  final int sortOrder;
  final String? folioStart;
  final String? folioEnd;
  final String? text;
  final AttributionView? attribution;

  String get folioLabel {
    final start = folioStart;
    final end = folioEnd;
    if (start == null || start.isEmpty) return '';
    if (end == null || end.isEmpty || end == start) return start;
    return '$start–$end';
  }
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
  const WeaponOption({required this.id, required this.slug, required this.name});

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
  });

  final String id;
  final String? role;
  final String? note;
  final PassageView? passage;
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
  });

  final WorkListItem work;
  final List<PassageView> passages;
  final List<DigitalExemplarView> exemplars;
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
    this.isAiGenerated = false,
    this.reviewStatus,
    this.aiLabel,
    this.attribution,
  });

  final SearchHitKind kind;
  final String id;
  final String title;
  final String snippet;
  final String? subtitle;
  final String? folio;
  final String? workTitle;
  final String? workId;
  final bool isAiGenerated;
  final String? reviewStatus;
  final String? aiLabel;
  final AttributionView? attribution;
}

enum SearchHitKind { technique, passage }

class SearchResults {
  const SearchResults({
    required this.query,
    this.techniques = const [],
    this.passages = const [],
  });

  final String query;
  final List<SearchHit> techniques;
  final List<SearchHit> passages;

  int get total => techniques.length + passages.length;

  bool get isEmpty => total == 0;
}
