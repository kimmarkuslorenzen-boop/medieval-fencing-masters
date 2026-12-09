import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:hema_app/data/local/database.dart';

/// Pure mapping from a Supabase/PostgREST row (JSON map) to a Drift companion.
/// Kept side-effect free so it can be unit-tested without SQLite or a network.
class ContentMapper {
  const ContentMapper();

  static DateTime? parseTime(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value.toUtc();
    return DateTime.tryParse(value.toString())?.toUtc();
  }

  static int parseInt(dynamic value, {int fallback = 0}) {
    if (value == null) return fallback;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString()) ?? fallback;
  }

  static bool parseBool(dynamic value, {bool fallback = false}) {
    if (value == null) return fallback;
    if (value is bool) return value;
    final s = value.toString().toLowerCase();
    if (s == 'true' || s == 't' || s == '1') return true;
    if (s == 'false' || s == 'f' || s == '0') return false;
    return fallback;
  }

  static String? encodeJsonish(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    return jsonEncode(value);
  }

  static Value<T?> opt<T>(T? v) => Value(v);

  AttributionsCompanion attribution(Map<String, dynamic> row) {
    return AttributionsCompanion(
      id: Value(row['id'] as String),
      sourceName: Value((row['source_name'] ?? '') as String),
      sourceUrl: opt(row['source_url'] as String?),
      author: opt(row['author'] as String?),
      licenseCode: Value((row['license_code'] ?? '') as String),
      licenseUrl: opt(row['license_url'] as String?),
      retrievedAt: opt(parseTime(row['retrieved_at'])),
      attributionText: opt(row['attribution_text'] as String?),
      modifications: opt(row['modifications'] as String?),
      approvalStatus: Value((row['approval_status'] ?? 'pending') as String),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  ArchivesCompanion archive(Map<String, dynamic> row) {
    return ArchivesCompanion(
      id: Value(row['id'] as String),
      name: Value((row['name'] ?? '') as String),
      city: opt(row['city'] as String?),
      country: opt(row['country'] as String?),
      website: opt(row['website'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  TraditionsCompanion tradition(Map<String, dynamic> row) {
    return TraditionsCompanion(
      id: Value(row['id'] as String),
      slug: Value((row['slug'] ?? '') as String),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  TraditionTranslationsCompanion traditionTranslation(
    Map<String, dynamic> row,
  ) {
    return TraditionTranslationsCompanion(
      id: Value(row['id'] as String),
      traditionId: Value(row['tradition_id'] as String),
      lang: Value((row['lang'] ?? 'de') as String),
      name: Value((row['name'] ?? '') as String),
      description: opt(row['description'] as String?),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  WeaponsCompanion weapon(Map<String, dynamic> row) {
    return WeaponsCompanion(
      id: Value(row['id'] as String),
      slug: Value((row['slug'] ?? '') as String),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  WeaponTranslationsCompanion weaponTranslation(Map<String, dynamic> row) {
    return WeaponTranslationsCompanion(
      id: Value(row['id'] as String),
      weaponId: Value(row['weapon_id'] as String),
      lang: Value((row['lang'] ?? 'de') as String),
      name: Value((row['name'] ?? '') as String),
      description: opt(row['description'] as String?),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  MastersCompanion master(Map<String, dynamic> row) {
    return MastersCompanion(
      id: Value(row['id'] as String),
      name: Value((row['name'] ?? '') as String),
      nameVariants: opt(encodeJsonish(row['name_variants'])),
      birth: opt(row['birth'] as String?),
      death: opt(row['death'] as String?),
      traditionId: opt(row['tradition_id'] as String?),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  MasterTranslationsCompanion masterTranslation(Map<String, dynamic> row) {
    return MasterTranslationsCompanion(
      id: Value(row['id'] as String),
      masterId: Value(row['master_id'] as String),
      lang: Value((row['lang'] ?? 'de') as String),
      bio: opt(row['bio'] as String?),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  ManuscriptsCompanion manuscript(Map<String, dynamic> row) {
    return ManuscriptsCompanion(
      id: Value(row['id'] as String),
      title: Value((row['title'] ?? '') as String),
      shelfmark: opt(row['shelfmark'] as String?),
      archiveId: opt(row['archive_id'] as String?),
      dating: opt(row['dating'] as String?),
      originalLanguage: opt(row['original_language'] as String?),
      masterId: opt(row['master_id'] as String?),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  ManuscriptTranslationsCompanion manuscriptTranslation(
    Map<String, dynamic> row,
  ) {
    return ManuscriptTranslationsCompanion(
      id: Value(row['id'] as String),
      manuscriptId: Value(row['manuscript_id'] as String),
      lang: Value((row['lang'] ?? 'de') as String),
      title: opt(row['title'] as String?),
      description: opt(row['description'] as String?),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  TextPassagesCompanion textPassage(Map<String, dynamic> row) {
    return TextPassagesCompanion(
      id: Value(row['id'] as String),
      manuscriptId: Value(row['manuscript_id'] as String),
      folioStart: opt(row['folio_start'] as String?),
      folioEnd: opt(row['folio_end'] as String?),
      chapterId: opt(row['chapter_id'] as String?),
      sortOrder: Value(parseInt(row['sort_order'])),
      originalText: opt(row['original_text'] as String?),
      transcription: opt(row['transcription'] as String?),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  PassageTranslationsCompanion passageTranslation(Map<String, dynamic> row) {
    return PassageTranslationsCompanion(
      id: Value(row['id'] as String),
      passageId: Value(row['passage_id'] as String),
      lang: Value((row['lang'] ?? 'de') as String),
      translatedText: Value((row['text'] ?? '') as String),
      translator: opt(row['translator'] as String?),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
      isAiGenerated: Value(parseBool(row['is_ai_generated'])),
      reviewStatus: Value((row['review_status'] as String?) ?? 'unreviewed'),
      generator: opt(row['generator'] as String?),
    );
  }

  ChaptersCompanion chapter(Map<String, dynamic> row) {
    return ChaptersCompanion(
      id: Value(row['id'] as String),
      manuscriptId: Value(row['manuscript_id'] as String),
      parentId: opt(row['parent_id'] as String?),
      sortOrder: Value(parseInt(row['sort_order'])),
      slug: Value((row['slug'] ?? '') as String),
      titleSource: opt(row['title_source'] as String?),
      origin: Value((row['origin'] ?? 'source') as String),
      attributionId: Value(row['attribution_id'] as String),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  ChapterTranslationsCompanion chapterTranslation(Map<String, dynamic> row) {
    return ChapterTranslationsCompanion(
      id: Value(row['id'] as String),
      chapterId: Value(row['chapter_id'] as String),
      lang: Value((row['lang'] ?? 'de') as String),
      title: Value((row['title'] ?? '') as String),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  DigitalExemplarsCompanion digitalExemplar(Map<String, dynamic> row) {
    return DigitalExemplarsCompanion(
      id: Value(row['id'] as String),
      manuscriptId: Value(row['manuscript_id'] as String),
      archiveId: opt(row['archive_id'] as String?),
      shelfmark: opt(row['shelfmark'] as String?),
      archiveOriginalUrl: Value((row['archive_original_url'] ?? '') as String),
      iiifManifestUrl: opt(row['iiif_manifest_url'] as String?),
      licenseCode: opt(row['license_code'] as String?),
      licenseUrl: opt(row['license_url'] as String?),
      isPrimary: Value(parseBool(row['is_primary'])),
      notes: opt(row['notes'] as String?),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  TechniquesCompanion technique(Map<String, dynamic> row) {
    return TechniquesCompanion(
      id: Value(row['id'] as String),
      weaponId: opt(row['weapon_id'] as String?),
      category: Value((row['category'] ?? 'other') as String),
      slug: Value((row['slug'] ?? '') as String),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
      originalName: opt(row['original_name'] as String?),
      nameVariants: opt(encodeJsonish(row['name_variants'])),
      reviewStatus: opt(row['review_status'] as String?),
    );
  }

  TechniqueTranslationsCompanion techniqueTranslation(
    Map<String, dynamic> row,
  ) {
    return TechniqueTranslationsCompanion(
      id: Value(row['id'] as String),
      techniqueId: Value(row['technique_id'] as String),
      lang: Value((row['lang'] ?? 'de') as String),
      name: Value((row['name'] ?? '') as String),
      description: opt(row['description'] as String?),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
      isAiGenerated: Value(parseBool(row['is_ai_generated'])),
      reviewStatus: opt(row['review_status'] as String?),
      generator: opt(row['generator'] as String?),
      label: opt(row['label'] as String?),
    );
  }

  TechniqueSourcesCompanion techniqueSource(Map<String, dynamic> row) {
    return TechniqueSourcesCompanion(
      id: Value(row['id'] as String),
      techniqueId: Value(row['technique_id'] as String),
      passageId: opt(row['passage_id'] as String?),
      pageId: opt(row['page_id'] as String?),
      note: opt(row['note'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
      role: opt(row['role'] as String?),
    );
  }

  GlossaryTermsCompanion glossaryTerm(Map<String, dynamic> row) {
    return GlossaryTermsCompanion(
      id: Value(row['id'] as String),
      slug: Value((row['slug'] ?? '') as String),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
      originalName: opt(row['original_name'] as String?),
      reviewStatus: opt(row['review_status'] as String?),
    );
  }

  GlossaryTranslationsCompanion glossaryTranslation(Map<String, dynamic> row) {
    return GlossaryTranslationsCompanion(
      id: Value(row['id'] as String),
      termId: Value(row['term_id'] as String),
      lang: Value((row['lang'] ?? 'de') as String),
      term: Value((row['term'] ?? '') as String),
      definition: opt(row['definition'] as String?),
      attributionId: opt(row['attribution_id'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
      isAiGenerated: Value(parseBool(row['is_ai_generated'])),
      reviewStatus: opt(row['review_status'] as String?),
      generator: opt(row['generator'] as String?),
      label: opt(row['label'] as String?),
    );
  }

  ImagesCompanion image(Map<String, dynamic> row) {
    return ImagesCompanion(
      id: Value(row['id'] as String),
      archiveId: Value(row['archive_id'] as String),
      manuscriptId: opt(row['manuscript_id'] as String?),
      shelfmark: Value((row['shelfmark'] ?? '') as String),
      folio: opt(row['folio'] as String?),
      label: opt(row['label'] as String?),
      iiifSourceUrl: Value((row['iiif_source_url'] ?? '') as String),
      viewerUrl: opt(row['viewer_url'] as String?),
      licenseCode: Value((row['license_code'] ?? '') as String),
      licenseUrl: opt(row['license_url'] as String?),
      attributionId: Value(row['attribution_id'] as String),
      storagePath: Value((row['storage_path'] ?? '') as String),
      publicUrl: opt(row['public_url'] as String?),
      mimeType: opt(row['mime_type'] as String?),
      width: opt(row['width'] == null ? null : parseInt(row['width'])),
      height: opt(row['height'] == null ? null : parseInt(row['height'])),
      bytes: opt(row['bytes'] == null ? null : parseInt(row['bytes'])),
      notes: opt(row['notes'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  SourceWorksCompanion sourceWork(Map<String, dynamic> row) {
    return SourceWorksCompanion(
      workId: Value(row['work_id'] as String),
      manuscriptId: opt(row['manuscript_id'] as String?),
      title: Value((row['title'] ?? '') as String),
      shelfmark: opt(row['shelfmark'] as String?),
      institution: opt(row['institution'] as String?),
      sourceObjectUrl: opt(row['source_object_url'] as String?),
      iiifManifestUrl: opt(row['iiif_manifest_url'] as String?),
      license: opt(row['license'] as String?),
      attribution: opt(row['attribution'] as String?),
      notes: opt(row['notes'] as String?),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  SourceImagesCompanion sourceImage(Map<String, dynamic> row) {
    return SourceImagesCompanion(
      id: Value(row['id'] as String),
      workId: Value(row['work_id'] as String),
      folio: opt(row['folio'] as String?),
      folioKind: opt(row['folio_kind'] as String?),
      matchKey: opt(row['match_key'] as String?),
      physIndex: opt(
        row['phys_index'] == null ? null : parseInt(row['phys_index']),
      ),
      canvasLabel: opt(row['canvas_label'] as String?),
      iiifServiceUrl: opt(row['institution_iiif_service_url'] as String?),
      thumbnailUrl: opt(row['thumbnail_url'] as String?),
      license: opt(row['license'] as String?),
      attribution: opt(row['attribution'] as String?),
      sourceObjectUrl: opt(row['source_object_url'] as String?),
      institutionObjectUrl: opt(row['institution_object_url'] as String?),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }

  PassageImagesCompanion passageImage(Map<String, dynamic> row) {
    return PassageImagesCompanion(
      id: Value(row['id'] as String),
      passageId: Value(row['passage_id'] as String),
      imageId: Value(row['image_id'] as String),
      figureLabel: opt(row['figure_label'] as String?),
      sortOrder: Value(parseInt(row['sort_order'])),
      assignmentConfidence: Value(
        (row['assignment_confidence'] ?? 'certain') as String,
      ),
      notes: opt(row['notes'] as String?),
      reviewStatus: opt(row['review_status'] as String?),
      createdAt: opt(parseTime(row['created_at'])),
      updatedAt: opt(parseTime(row['updated_at'])),
      contentVersion: Value(parseInt(row['content_version'])),
    );
  }
}

/// Result of a content sync pass, used by the UI and tests.
class SyncReport {
  const SyncReport({
    required this.remoteVersion,
    required this.localVersionBefore,
    required this.counts,
    required this.skipped,
    this.error,
  });

  final int remoteVersion;
  final int localVersionBefore;
  final Map<String, int> counts;
  final bool skipped;
  final String? error;

  int get totalRows => counts.values.fold(0, (a, b) => a + b);

  bool get isSuccess => error == null;
}
