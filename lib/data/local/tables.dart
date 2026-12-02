import 'package:drift/drift.dart';

/// Local copies of the public content tables. Column names follow the
/// Supabase schema so delta sync can map rows 1:1.
class Attributions extends Table {
  TextColumn get id => text()();
  TextColumn get sourceName => text()();
  TextColumn get sourceUrl => text().nullable()();
  TextColumn get author => text().nullable()();
  TextColumn get licenseCode => text()();
  TextColumn get licenseUrl => text().nullable()();
  DateTimeColumn get retrievedAt => dateTime().nullable()();
  TextColumn get attributionText => text().nullable()();
  TextColumn get modifications => text().nullable()();
  TextColumn get approvalStatus => text()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Archives extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get city => text().nullable()();
  TextColumn get country => text().nullable()();
  TextColumn get website => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Traditions extends Table {
  TextColumn get id => text()();
  TextColumn get slug => text()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class TraditionTranslations extends Table {
  TextColumn get id => text()();
  TextColumn get traditionId => text()();
  TextColumn get lang => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Weapons extends Table {
  TextColumn get id => text()();
  TextColumn get slug => text()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class WeaponTranslations extends Table {
  TextColumn get id => text()();
  TextColumn get weaponId => text()();
  TextColumn get lang => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Masters extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get nameVariants => text().nullable()();
  TextColumn get birth => text().nullable()();
  TextColumn get death => text().nullable()();
  TextColumn get traditionId => text().nullable()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class MasterTranslations extends Table {
  TextColumn get id => text()();
  TextColumn get masterId => text()();
  TextColumn get lang => text()();
  TextColumn get bio => text().nullable()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Manuscripts extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get shelfmark => text().nullable()();
  TextColumn get archiveId => text().nullable()();
  TextColumn get dating => text().nullable()();
  TextColumn get originalLanguage => text().nullable()();
  TextColumn get masterId => text().nullable()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class ManuscriptTranslations extends Table {
  TextColumn get id => text()();
  TextColumn get manuscriptId => text()();
  TextColumn get lang => text()();
  TextColumn get title => text().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Chapters extends Table {
  TextColumn get id => text()();
  TextColumn get manuscriptId => text()();
  TextColumn get parentId => text().nullable()();
  IntColumn get sortOrder => integer()();
  TextColumn get slug => text()();
  TextColumn get titleSource => text().nullable()();
  TextColumn get origin => text()();
  TextColumn get attributionId => text()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class ChapterTranslations extends Table {
  TextColumn get id => text()();
  TextColumn get chapterId => text()();
  TextColumn get lang => text()();
  TextColumn get title => text()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class TextPassages extends Table {
  TextColumn get id => text()();
  TextColumn get manuscriptId => text()();
  TextColumn get folioStart => text().nullable()();
  TextColumn get folioEnd => text().nullable()();
  TextColumn get chapterId => text().nullable()();
  IntColumn get sortOrder => integer()();
  TextColumn get originalText => text().nullable()();
  TextColumn get transcription => text().nullable()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class PassageTranslations extends Table {
  TextColumn get id => text()();
  TextColumn get passageId => text()();
  TextColumn get lang => text()();
  TextColumn get translatedText => text().named('text')();
  TextColumn get translator => text().nullable()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();
  BoolColumn get isAiGenerated =>
      boolean().withDefault(const Constant(false))();
  TextColumn get reviewStatus =>
      text().withDefault(const Constant('unreviewed'))();
  TextColumn get generator => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Scan *files* are not synced. This table only stores verified external
/// archive links (e.g. Meyer 1570 at UB Leipzig / BSB).
class DigitalExemplars extends Table {
  TextColumn get id => text()();
  TextColumn get manuscriptId => text()();
  TextColumn get archiveId => text().nullable()();
  TextColumn get shelfmark => text().nullable()();
  TextColumn get archiveOriginalUrl => text()();
  TextColumn get iiifManifestUrl => text().nullable()();
  TextColumn get licenseCode => text().nullable()();
  TextColumn get licenseUrl => text().nullable()();
  BoolColumn get isPrimary => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Techniques extends Table {
  TextColumn get id => text()();
  TextColumn get weaponId => text().nullable()();
  TextColumn get category => text()();
  TextColumn get slug => text()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();
  TextColumn get originalName => text().nullable()();
  TextColumn get nameVariants => text().nullable()();
  TextColumn get reviewStatus => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class TechniqueTranslations extends Table {
  TextColumn get id => text()();
  TextColumn get techniqueId => text()();
  TextColumn get lang => text()();
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();
  BoolColumn get isAiGenerated =>
      boolean().withDefault(const Constant(false))();
  TextColumn get reviewStatus => text().nullable()();
  TextColumn get generator => text().nullable()();
  TextColumn get label => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class TechniqueSources extends Table {
  TextColumn get id => text()();
  TextColumn get techniqueId => text()();
  TextColumn get passageId => text().nullable()();
  TextColumn get pageId => text().nullable()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();
  TextColumn get role => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class GlossaryTerms extends Table {
  TextColumn get id => text()();
  TextColumn get slug => text()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();
  TextColumn get originalName => text().nullable()();
  TextColumn get reviewStatus => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class GlossaryTranslations extends Table {
  TextColumn get id => text()();
  TextColumn get termId => text()();
  TextColumn get lang => text()();
  TextColumn get term => text()();
  TextColumn get definition => text().nullable()();
  TextColumn get attributionId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();
  BoolColumn get isAiGenerated =>
      boolean().withDefault(const Constant(false))();
  TextColumn get reviewStatus => text().nullable()();
  TextColumn get generator => text().nullable()();
  TextColumn get label => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Local watermark for delta sync against `content_sync_state`.
class LocalSyncMeta extends Table {
  IntColumn get id => integer()();
  IntColumn get lastContentVersion =>
      integer().withDefault(const Constant(0))();
  DateTimeColumn get lastSyncAt => dateTime().nullable()();
  TextColumn get lastError => text().nullable()();
  IntColumn get lastRowCount => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Training sessions live on-device first. Remote push to
/// `training_sessions` is optional and only happens after login.
class LocalTrainingSessions extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get remoteId => text().nullable()();
  BoolColumn get pendingRemoteSync =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get pendingRemoteDelete =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Local copy of `session_entries`. Synced with the parent session.
class LocalSessionEntries extends Table {
  TextColumn get id => text()();
  TextColumn get sessionId => text()();
  TextColumn get drillId => text().nullable()();
  TextColumn get techniqueId => text().nullable()();
  IntColumn get durationSeconds => integer().nullable()();
  TextColumn get notes => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  BoolColumn get pendingRemoteSync =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get pendingRemoteDelete =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Metadata for original archive scans stored in Supabase Storage.
/// Bytes are not kept in SQLite; the app loads [publicUrl] lazily.
class Images extends Table {
  TextColumn get id => text()();
  TextColumn get archiveId => text()();
  TextColumn get manuscriptId => text().nullable()();
  TextColumn get shelfmark => text()();
  TextColumn get folio => text().nullable()();
  TextColumn get label => text().nullable()();
  TextColumn get iiifSourceUrl => text()();
  TextColumn get viewerUrl => text().nullable()();
  TextColumn get licenseCode => text()();
  TextColumn get licenseUrl => text().nullable()();
  TextColumn get attributionId => text()();
  TextColumn get storagePath => text()();
  TextColumn get publicUrl => text().nullable()();
  TextColumn get mimeType => text().nullable()();
  IntColumn get width => integer().nullable()();
  IntColumn get height => integer().nullable()();
  IntColumn get bytes => integer().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class PassageImages extends Table {
  TextColumn get id => text()();
  TextColumn get passageId => text()();
  TextColumn get imageId => text()();
  TextColumn get figureLabel => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  TextColumn get assignmentConfidence =>
      text().withDefault(const Constant('certain'))();
  TextColumn get notes => text().nullable()();

  /// 'unreviewed' for rule-based (KI-generiert) assignments, null otherwise.
  TextColumn get reviewStatus => text().nullable()();
  DateTimeColumn get createdAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  IntColumn get contentVersion => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Local-only personal notes for a catalog item (chapter or technique).
/// Never synced to Supabase. Identified by [targetType] + [targetId].
class LocalNotes extends Table {
  TextColumn get targetType => text()();
  TextColumn get targetId => text()();
  TextColumn get body => text().withDefault(const Constant(''))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {targetType, targetId};
}

/// Local-only images attached to a personal note. Bytes live in SQLite so
/// they survive on every platform; a documents-folder copy is optional on
/// native builds.
class LocalNoteImages extends Table {
  TextColumn get id => text()();
  TextColumn get targetType => text()();
  TextColumn get targetId => text()();
  TextColumn get localPath => text().nullable()();
  BlobColumn get bytes => blob()();
  TextColumn get mimeType => text().withDefault(const Constant('image/jpeg'))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// User-created masters ("Eigene Quelle"). Local-only for now, but shaped
/// for a later sync: UUID primary key plus created/updated timestamps.
class UserMasters extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get bio => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// User-created chapters. [masterId] points either at an official master
/// (catalog `masters.id`) or at a [UserMasters] row. [parentId] references
/// another user chapter to allow a hierarchy.
class UserChapters extends Table {
  TextColumn get id => text()();
  TextColumn get masterId => text()();
  TextColumn get parentId => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  TextColumn get title => text()();
  TextColumn get originalText => text().nullable()();
  TextColumn get transcription => text().nullable()();
  TextColumn get translation => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Images attached to a user chapter. Bytes are stored in SQLite so they
/// work on web and native alike and can be exported as base64.
class UserChapterImages extends Table {
  TextColumn get id => text()();
  TextColumn get chapterId => text()();
  BlobColumn get bytes => blob()();
  TextColumn get mimeType => text().withDefault(const Constant('image/jpeg'))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Local favourites (star toggle) for masters and techniques. Offline-first
/// and sync-ready: un-starring keeps the row with `isFavorite = false` and a
/// fresh `updatedAt` (tombstone for last-write-wins), `pendingRemoteSync`
/// marks rows a future account sync still has to upload. Official content
/// tables are never touched.
@DataClassName('LocalFavorite')
class LocalFavorites extends Table {
  /// `master` (catalog or own master) or `technique`.
  TextColumn get targetType => text()();
  TextColumn get targetId => text()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(true))();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get pendingRemoteSync =>
      boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {targetType, targetId};
}
