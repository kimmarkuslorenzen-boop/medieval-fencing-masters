// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Medieval Fencing Masters';

  @override
  String get tabMasters => 'Books';

  @override
  String get tabSources => 'Technics';

  @override
  String get tabTraining => 'Training';

  @override
  String get mastersTitle => 'Books';

  @override
  String get masterDetailTitle => 'Master';

  @override
  String get worksTitle => 'Works';

  @override
  String get workDetailTitle => 'Work';

  @override
  String get passagesTitle => 'Passages';

  @override
  String get techniquesTitle => 'Techniques';

  @override
  String get techniqueDetailTitle => 'Technique';

  @override
  String get trainingTitle => 'Training';

  @override
  String get newSession => 'New session';

  @override
  String get createSession => 'Create session';

  @override
  String get sessionTitleLabel => 'Title';

  @override
  String get sessionNotesLabel => 'Notes';

  @override
  String get sessionCreated => 'Session saved locally';

  @override
  String get emptyMasters =>
      'No masters on this device yet. Synchronize to load the catalogue.';

  @override
  String get emptyWorks =>
      'No works on this device yet. Synchronize to load the catalogue.';

  @override
  String get emptyTechniques =>
      'No techniques on this device yet. Synchronize to load the catalogue.';

  @override
  String get emptyPassages => 'No passages stored for this work.';

  @override
  String get emptyTraining =>
      'No training sessions yet. Create one — they are stored locally and work offline.';

  @override
  String get emptySources => 'No source citations for this technique.';

  @override
  String get filterWeapon => 'Weapon';

  @override
  String get filterCategory => 'Category';

  @override
  String get filterAll => 'All';

  @override
  String get attributionTitle => 'Source and licence';

  @override
  String get authorLabel => 'Author';

  @override
  String get licenseLabel => 'Licence';

  @override
  String get sourceLabel => 'Source';

  @override
  String get openLink => 'Open link';

  @override
  String get openScan => 'Open scan (external)';

  @override
  String get scanLinksTitle => 'Digitized copies';

  @override
  String get aiGenerated => '(AI generated)';

  @override
  String get aiUnreviewed => '(AI generated)';

  @override
  String get originalName => 'Historical name';

  @override
  String get modernName => 'Modern name';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get biographyLabel => 'Biography';

  @override
  String get datingLabel => 'Dating';

  @override
  String get shelfmarkLabel => 'Shelfmark';

  @override
  String get folioLabel => 'Folio';

  @override
  String get roleLabel => 'Role';

  @override
  String get syncNow => 'Synchronize';

  @override
  String get syncInProgress => 'Synchronizing…';

  @override
  String syncUpToDate(int version) {
    return 'Catalogue is up to date (version $version)';
  }

  @override
  String syncDone(int rows, int version) {
    return 'Synchronized $rows records (version $version)';
  }

  @override
  String get syncFailed => 'Synchronization failed';

  @override
  String get syncOfflineHint =>
      'No connection. Showing the last local snapshot.';

  @override
  String get configMissing =>
      'Supabase is not configured. Pass --dart-define-from-file=env.json or add SUPABASE_URL and SUPABASE_ANON_KEY.';

  @override
  String get authPlaceholder =>
      'Sign-in will follow in a later step. Training sessions are saved on this device.';

  @override
  String get authSignedOut => 'Not signed in';

  @override
  String yearsLabel(String birth, String death) {
    return '$birth–$death';
  }

  @override
  String get primaryExemplar => 'Primary';

  @override
  String get searchHint => 'Search';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get offlineBadge => 'Offline';

  @override
  String get localOnly => 'Stored locally';

  @override
  String get worksSection => 'Works';

  @override
  String get techniquesSection => 'Techniques';

  @override
  String get seeAll => 'See all';

  @override
  String get seeAllTechniques => 'See all techniques';

  @override
  String get categoryHau => 'Cut (Hau)';

  @override
  String get categoryStueck => 'Piece (Stück)';

  @override
  String get categoryLeger => 'Guard (Leger)';

  @override
  String get categoryVersetzen => 'Displacement';

  @override
  String get categoryBruch => 'Break';

  @override
  String get categoryStich => 'Thrust';

  @override
  String get categoryHandarbeit => 'Handwork';

  @override
  String get categoryOther => 'Other';

  @override
  String get roleDefinition => 'Definition';

  @override
  String get roleApplication => 'Application';

  @override
  String get roleMention => 'Mention';

  @override
  String get citationsTitle => 'Source citations';

  @override
  String get accountTitle => 'Account';

  @override
  String get login => 'Sign in';

  @override
  String get register => 'Register';

  @override
  String get logout => 'Sign out';

  @override
  String get magicLink => 'Magic link';

  @override
  String get sendMagicLink => 'Send magic link';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get sendResetEmail => 'Send reset email';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordConfirmLabel => 'Confirm password';

  @override
  String get passwordMismatch => 'The passwords do not match.';

  @override
  String get newPasswordLabel => 'Choose a new password';

  @override
  String get savePassword => 'Save password';

  @override
  String get passwordUpdated => 'Password updated.';

  @override
  String get loginSuccess => 'Signed in.';

  @override
  String get registerSuccess =>
      'Account created. Check your inbox if a confirmation email was sent.';

  @override
  String get magicLinkSent =>
      'If the address is valid, a sign-in link is on its way.';

  @override
  String get resetEmailSent =>
      'If the address is valid, a reset link is on its way.';

  @override
  String get authSignedIn =>
      'Signed in. Training sessions can sync to the cloud.';

  @override
  String get authOfflineHint =>
      'Without an account the app keeps working offline. Sessions stay on this device until you sign in.';

  @override
  String get trainingSyncInProgress => 'Syncing training sessions…';

  @override
  String get trainingSyncFailed => 'Training sync failed';

  @override
  String trainingSyncDone(int uploaded, int downloaded) {
    return 'Training sync: $uploaded uploaded, $downloaded downloaded';
  }

  @override
  String get searchHintFull =>
      'Search masters, works, chapters, techniques and passages';

  @override
  String get searchEmptyPrompt =>
      'Search masters, works, chapters, techniques and passages. Prefixes and historical spellings (hau/hauw, u/v) are included.';

  @override
  String searchNoResults(String query) {
    return 'No results for “$query”.';
  }

  @override
  String get searchTitle => 'Search';

  @override
  String get chaptersTitle => 'Chapters';

  @override
  String get chapterDetailTitle => 'Chapter';

  @override
  String get emptyChapters => 'No chapters have been stored for this work yet.';

  @override
  String get proposedChapterBadge => 'Proposed';

  @override
  String get historicalSourceTitle => 'Historical source';

  @override
  String get transcriptionTitle => 'Original text (transcription)';

  @override
  String get translationTitle => 'Modern translation';

  @override
  String get translationPending => 'Translation forthcoming';

  @override
  String get openArchiveScan => 'Open scan in the archive';

  @override
  String get trainingComingSoon =>
      'Training will follow in a later step. The catalogue of masters and sources is already available.';

  @override
  String get subchaptersTitle => 'Subchapters';

  @override
  String get languageToggle => 'Language';

  @override
  String get mastersSection => 'Masters';

  @override
  String get chaptersSection => 'Chapters';

  @override
  String get attrWhatDoesItMean => 'What does this mean?';

  @override
  String get attrInfoBody =>
      'These notes say where a text or image comes from and what you may do with it.\n\nPublic domain means the work is no longer under copyright and may be used freely.\n\nAttribution (e.g. CC BY 4.0) means you may use the text but must credit the named person or source.\n\nShareAlike (CC BY-SA) additionally means that adaptations must be released under the same licence.\n\nA link leads to the licence and to the original source.';

  @override
  String get attrOpenLicense => 'Open licence text';

  @override
  String get attrOpenSource => 'Open source';

  @override
  String attrPlainTranscriptionBy(
    String author,
    String source,
    String license,
  ) {
    return 'Text: Transcription by $author ($source), free to use with attribution ($license)';
  }

  @override
  String attrPlainTranscriptionShareAlike(
    String author,
    String source,
    String license,
  ) {
    return 'Text: Information from $author ($source), free to use with attribution and sharing under the same terms ($license)';
  }

  @override
  String attrPlainTranscriptionPublicDomain(
    String author,
    String source,
    String license,
  ) {
    return 'Text: Transcription by $author ($source), public domain ($license)';
  }

  @override
  String attrPlainImagePublicDomain(String archive) {
    return 'Image: Scan from $archive, public domain';
  }

  @override
  String attrPlainImagePublicDomainLicense(String archive, String license) {
    return 'Image: Scan from $archive, public domain ($license)';
  }

  @override
  String get attrPlainEditorialTranslation =>
      'Translation: modern wording, AI-generated and unreviewed; not a historical source.';

  @override
  String attrPlainGeneric(
    String kind,
    String author,
    String source,
    String license,
  ) {
    return '$kind: $author ($source), licence $license';
  }

  @override
  String figureLabel(String letter) {
    return 'Figure $letter';
  }

  @override
  String get imageAssignmentUncertain => 'Assignment uncertain';

  @override
  String get imageAiGenerated => '(AI-generated)';

  @override
  String get wiktenauerImageTitle => 'Image: Wiktenauer';

  @override
  String wiktenauerLibrary(String library) {
    return 'Library: $library';
  }

  @override
  String wiktenauerLicense(String license) {
    return 'Licence as stated on Wiktenauer: $license';
  }

  @override
  String get wiktenauerPageLink => 'Wiktenauer page';

  @override
  String get wiktenauerFileLink => 'File page (File:)';

  @override
  String get wiktenauerAiNote =>
      'Placement on this passage was inferred by rules and is not reviewed.';

  @override
  String wiktenauerFolio(String folio) {
    return 'Fol. $folio';
  }

  @override
  String get imageLoadError => 'The image could not be loaded.';

  @override
  String get imageOpenFullscreen => 'View larger image';

  @override
  String get closeAction => 'Close';

  @override
  String get tabTechnics => 'Technics';

  @override
  String get personalNotes => 'Personal notes';

  @override
  String get notesHint =>
      'Write your own notes. They stay on this device and are never overwritten by catalog sync.';

  @override
  String get addNoteImage => 'Add image';

  @override
  String get noteImageFromGallery => 'Choose from gallery';

  @override
  String get noteImageFromCamera => 'Take photo';

  @override
  String get noteImagesWebHint =>
      'On the web you can write and save text notes. Adding photos works in the Android app.';

  @override
  String get deleteNoteImage => 'Remove image';

  @override
  String get notesSavedLocally => 'Saved on this device';

  @override
  String get openChapter => 'Open chapter';

  @override
  String get bookLocation => 'Book passage';

  @override
  String get ownSourceBadge => 'Own source';

  @override
  String get ownSourceAttribution =>
      'Source: Own source (user) – entered by you, stored locally on this device only.';

  @override
  String get ownSourcesSection => 'Own chapters';

  @override
  String get addOwnChapter => 'Add own chapter';

  @override
  String get newOwnChapterTitle => 'New own chapter';

  @override
  String get editOwnChapterTitle => 'Edit own chapter';

  @override
  String get editAction => 'Edit';

  @override
  String get deleteAction => 'Delete';

  @override
  String get renameAction => 'Rename';

  @override
  String get ownMasterField => 'Master';

  @override
  String get newMasterOption => 'New master …';

  @override
  String get newMasterNameField => 'Name of the new master';

  @override
  String get parentChapterField => 'Parent chapter (optional)';

  @override
  String get noParentOption => 'None (top level)';

  @override
  String get chapterTitleField => 'Chapter title';

  @override
  String get originalTextField => 'Original text';

  @override
  String get transcriptionField => 'Transcription';

  @override
  String get translationField => 'Modern translation / interpretation';

  @override
  String get imagesField => 'Images';

  @override
  String get requiredField => 'Required';

  @override
  String get originalTextTitle => 'Original text';

  @override
  String get deleteOwnChapterConfirm =>
      'Delete this own chapter with its images and notes? Sub-chapters move up one level.';

  @override
  String get deleteOwnMasterConfirm =>
      'Delete this own master and all of its own chapters?';

  @override
  String get ownChapterSaved => 'Own chapter saved';

  @override
  String get ownChapterDeleted => 'Own chapter deleted';

  @override
  String get exportOwnSources => 'Export own chapters (JSON)';

  @override
  String get shareOwnSources => 'Share own chapters (JSON)';

  @override
  String get importOwnSources => 'Import own chapters (JSON)';

  @override
  String get nothingToExport => 'No own masters, chapters or notes yet.';

  @override
  String exportDone(int masters, int chapters) {
    return 'Export created: $masters masters, $chapters chapters';
  }

  @override
  String importDone(int added, int updated, int skipped) {
    return 'Import: $added new, $updated updated, $skipped skipped';
  }

  @override
  String importFailed(String error) {
    return 'Import failed: $error';
  }

  @override
  String get moreActions => 'More actions';

  @override
  String get emptyOwnChapter => 'No text entered yet.';

  @override
  String get catalogLoading => 'Loading catalogue …';

  @override
  String catalogLoadingProgress(int done, int total) {
    return 'Loading catalogue … $done/$total';
  }

  @override
  String get catalogLoadingHint =>
      'On first start, masters, books and texts are downloaded to this device. Afterwards the app also works offline.';

  @override
  String get favoriteAdd => 'Mark as favourite';

  @override
  String get favoriteRemove => 'Remove favourite';

  @override
  String get favoritesSection => 'Favourites';

  @override
  String techniqueGroupHits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches',
      one: '1 match',
    );
    return '$_temp0';
  }

  @override
  String folioShort(String folio) {
    return 'fol. $folio';
  }

  @override
  String get importExportTitle => 'Import / export';

  @override
  String get importAction => 'Import (JSON)';

  @override
  String get importActionHint =>
      'Load own masters, chapters and notes from a file. Duplicates are detected and skipped.';

  @override
  String get exportAction => 'Export (JSON)';

  @override
  String get exportActionHint =>
      'Save own masters, chapters and chapter/technique notes to a file.';

  @override
  String get shareAction => 'Share (JSON)';

  @override
  String get dataSection => 'Data';

  @override
  String exportDoneNotes(int masters, int chapters, int notes) {
    return 'Export created: $masters masters, $chapters chapters, $notes notes';
  }

  @override
  String get unchapteredPassagesTitle => 'Texts without chapter';

  @override
  String unchapteredPassagesCount(int count) {
    return '$count passages';
  }

  @override
  String get foldersTitle => 'Training folders';

  @override
  String get foldersEmpty =>
      'No training folders yet. Create a folder or add a block with the plus on a technique.';

  @override
  String get folderNew => 'New folder';

  @override
  String get folderNameLabel => 'Folder name';

  @override
  String get folderRename => 'Rename';

  @override
  String get folderDelete => 'Delete folder';

  @override
  String folderDeleteConfirm(String name) {
    return 'Delete “$name” with all its blocks? Catalog, favourites and progress stay.';
  }

  @override
  String folderBlockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blocks',
      one: '1 block',
      zero: 'No blocks',
    );
    return '$_temp0';
  }

  @override
  String get folderImportedBadge => 'Imported';

  @override
  String folderImportedFrom(String from, String date) {
    return 'Imported from $from on $date';
  }

  @override
  String get folderImportedReadOnly =>
      'Review view. You can change order and blocks after “Add to my folders”.';

  @override
  String get folderAdopt => 'Add to my folders';

  @override
  String folderAdopted(String name) {
    return 'Copied as own folder “$name”';
  }

  @override
  String get folderEmptyBlocks =>
      'This folder has no blocks yet. Add blocks with the plus on a technique or chapter, or create a free block.';

  @override
  String get blockFreeAdd => 'Free block';

  @override
  String get blockFreeLabel => 'No technique';

  @override
  String get blockPlaceholderLabel => 'Not in catalog';

  @override
  String get blockPlaceholderHint =>
      'This technique is missing in your local catalog. Name and source come from the imported file.';

  @override
  String get blockNoteLabel => 'Block note';

  @override
  String get blockNoteHint =>
      'Only for this block, e.g. tempo or partner drill';

  @override
  String get blockDelete => 'Remove block';

  @override
  String get blockDeleteConfirm =>
      'Remove only this block? The technique stays in the catalog and in other blocks.';

  @override
  String get blockDeleted => 'Block removed';

  @override
  String get blockDetailTitle => 'Block';

  @override
  String get blockOwnImages =>
      'Own images (only on this device, not in the public catalog)';

  @override
  String get blockAddImage => 'Add image';

  @override
  String get blockOpenTechnique => 'Open technique';

  @override
  String get blockMove => 'Drag to reorder';

  @override
  String get addToFolder => 'Add to training folder';

  @override
  String get addToFolderTitle => 'Which folder?';

  @override
  String addedToFolder(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blocks',
      one: '1 block',
    );
    return '$_temp0 added to “$name”';
  }

  @override
  String get addedToFolderOpen => 'Open';

  @override
  String chapterAddTitle(String chapter) {
    return 'Techniques from “$chapter”';
  }

  @override
  String get chapterAddHint =>
      'Each technique becomes its own block. Uncheck what you do not need.';

  @override
  String get chapterAddNone => 'No techniques are linked in this chapter.';

  @override
  String chapterAddConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count techniques',
      one: 'Add 1 technique',
    );
    return '$_temp0';
  }

  @override
  String get sortOnce => 'Sort once';

  @override
  String get sortByName => 'By name';

  @override
  String get sortByMaster => 'By master';

  @override
  String get sortConfirm =>
      'Sort the blocks once now? Your saved order will be replaced. Free blocks go to the end.';

  @override
  String get sessionStart => 'Start session';

  @override
  String get sessionTitle => 'Session';

  @override
  String get sessionDone => 'Done';

  @override
  String get sessionFinish => 'Finish session';

  @override
  String sessionFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count techniques',
      one: '1 technique',
    );
    return 'Session finished. Progress saved for $_temp0.';
  }

  @override
  String sessionProgressLine(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trained $count×, last $date',
      one: 'Trained once, last $date',
      zero: 'Not trained yet',
    );
    return '$_temp0';
  }

  @override
  String sessionStep(int index, int total) {
    return 'Block $index of $total';
  }

  @override
  String get recentSessions => 'Recent sessions';

  @override
  String get selectMode => 'Select';

  @override
  String selectionCount(int count) {
    return '$count selected';
  }

  @override
  String get selectionClear => 'Clear selection';

  @override
  String get exportSelection => 'Export';

  @override
  String get shareThis => 'Share';

  @override
  String get trainingImport => 'Import';

  @override
  String get exportConfirmTitle => 'Export training';

  @override
  String exportConfirmSummary(int folders, int blocks, int techniques) {
    String _temp0 = intl.Intl.pluralLogic(
      folders,
      locale: localeName,
      other: '$folders folders',
      one: '1 folder',
    );
    String _temp1 = intl.Intl.pluralLogic(
      blocks,
      locale: localeName,
      other: '$blocks blocks',
      one: '1 block',
    );
    String _temp2 = intl.Intl.pluralLogic(
      techniques,
      locale: localeName,
      other: '$techniques techniques',
      one: '1 technique',
    );
    return '$_temp0 · $_temp1 · $_temp2';
  }

  @override
  String get exportAttributionNote =>
      'Every technique reference carries ID, name, master, chapter, source, licence and language. Catalog texts are not embedded; the recipient resolves them by ID.';

  @override
  String get exportScansNote => 'Archive scans are not put into the file.';

  @override
  String exportUserImages(int count) {
    return 'Include own images ($count)';
  }

  @override
  String get exportUserImagesHint =>
      'Off by default. Photos can show venues, faces or other people.';

  @override
  String get exportExcludedTitle => 'Not exported (attribution incomplete):';

  @override
  String exportExcludedItem(String name, String fields) {
    return '$name: missing $fields';
  }

  @override
  String get exportSenderLabel => 'Sender (optional, shown on import)';

  @override
  String get exportNothing => 'Nothing to export.';

  @override
  String get exportShareAction => 'Share';

  @override
  String get exportSaveAction => 'Save file';

  @override
  String get importLooseTarget => 'Put single techniques and blocks into';

  @override
  String importLooseNewFolder(String name) {
    return 'New folder “$name”';
  }

  @override
  String importLooseFolderName(String date) {
    return 'Import from $date';
  }

  @override
  String get importPreviewTitle => 'Import training';

  @override
  String importPreviewSummary(int folders, int loose, String from) {
    return '$folders folders and $loose single items from “$from”';
  }

  @override
  String get importPreviewHint =>
      'Imported folders appear as new, labelled folders to review. Existing folders are not changed.';

  @override
  String importDoneTraining(int blocks, int placeholders) {
    String _temp0 = intl.Intl.pluralLogic(
      blocks,
      locale: localeName,
      other: '$blocks blocks',
      one: '1 block',
    );
    return 'Imported: $_temp0, $placeholders of them placeholders';
  }

  @override
  String importRejected(String reason) {
    return 'File rejected: $reason';
  }

  @override
  String get importReasonNotJson => 'not a readable JSON file';

  @override
  String get importReasonWrongFormat =>
      'neither a HEMA training file nor an own-sources file';

  @override
  String get importReasonNewer => 'the file comes from a newer app version';

  @override
  String importReasonInvalid(String detail) {
    return 'content incomplete or damaged ($detail)';
  }

  @override
  String get importAction2 => 'Import';

  @override
  String get attributionMissing => 'Source or licence missing';

  @override
  String licenseLine(String source, String license) {
    return 'Source: $source · Licence: $license';
  }

  @override
  String get progressOnTechnique => 'Progress';

  @override
  String get aiGeneratedShort => 'AI-generated';

  @override
  String trainingExportDone(int blocks, int techniques) {
    String _temp0 = intl.Intl.pluralLogic(
      blocks,
      locale: localeName,
      other: '$blocks blocks',
      one: '1 block',
    );
    String _temp1 = intl.Intl.pluralLogic(
      techniques,
      locale: localeName,
      other: '$techniques techniques',
      one: '1 technique',
    );
    return 'Exported: $_temp0, $_temp1';
  }

  @override
  String chapterEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '1 entry',
    );
    return '$_temp0';
  }

  @override
  String get chapterAddPassagesHint =>
      'No techniques are linked to this chapter. These pages/sections are added as single blocks (uncheck to skip):';

  @override
  String get addPassageToFolder => 'Add page to training folder';

  @override
  String get readerPrevious => 'Previous page';

  @override
  String get readerNext => 'Next page';

  @override
  String get readerJumpList => 'Pages in this group';

  @override
  String readerStartAt(String label) {
    return 'Start reading at $label';
  }

  @override
  String get blockPassageKind => 'Page/section';

  @override
  String get blockOpenPage => 'Open page in reader';

  @override
  String get blockPassageMissing =>
      'This page is not in the local catalog. Only name, source and licence are stored.';

  @override
  String chapterAddPassagesTitle(String title) {
    return 'Pages from “$title”';
  }

  @override
  String chapterAddPassagesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count pages',
      one: 'Add 1 page',
    );
    return '$_temp0';
  }

  @override
  String get folderNewSub => 'New subfolder';

  @override
  String get folderRenameTitle => 'Rename folder';

  @override
  String get folderMove => 'Move folder …';

  @override
  String get folderMoveTitle => 'Move folder to';

  @override
  String get folderMoveTop => 'Top level';

  @override
  String get folderMovedDone => 'Folder moved';

  @override
  String folderDeleteNonEmpty(String name, int blocks, int subs, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      blocks,
      locale: localeName,
      other: '$blocks blocks',
      one: '1 block',
      zero: 'no blocks',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subs,
      locale: localeName,
      other: '$subs subfolders',
      one: '1 subfolder',
      zero: 'no subfolders',
    );
    String _temp2 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total blocks',
      one: '1 block',
      zero: '0 blocks',
    );
    return '“$name” contains $_temp0 and $_temp1 ($_temp2 in total). What should happen to them? Catalog, favourites and progress stay.';
  }

  @override
  String get folderDeleteAll => 'Delete everything';

  @override
  String folderDeleteMoveToParent(String parent) {
    return 'Move contents to “$parent”';
  }

  @override
  String get folderDeleteMoveTo => 'Move contents to …';

  @override
  String get folderDeleteMoveUp => 'Move subfolders to top level';

  @override
  String get folderDeleteTargetTitle => 'Move blocks to';

  @override
  String get folderDeletedDone => 'Folder deleted';

  @override
  String get folderDeletedMoved => 'Folder deleted, contents moved';

  @override
  String get folderNoTarget =>
      'There is no other folder. Create a target folder first.';

  @override
  String get folderSubfolders => 'Subfolders';

  @override
  String get folderFromSubfolders => 'From subfolders';

  @override
  String get folderBlocksHere => 'In this folder';

  @override
  String get folderOpenGroup => 'Open folder';

  @override
  String get foldersViewFolders => 'Folders';

  @override
  String get foldersViewAll => 'All blocks';

  @override
  String get foldersAllEmpty => 'No blocks in your folders yet.';

  @override
  String folderCountTotal(int own, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      own,
      locale: localeName,
      other: '$own blocks',
      one: '1 block',
      zero: 'No blocks',
    );
    return '$_temp0 · $total in total';
  }

  @override
  String folderSubfolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subfolders',
      one: '1 subfolder',
    );
    return '$_temp0';
  }

  @override
  String get blockMoveUp => 'Move up';

  @override
  String get blockMoveDown => 'Move down';

  @override
  String get blockMoveToFolder => 'Move to another folder …';

  @override
  String get blockMoveTitle => 'Move block to';

  @override
  String blockMovedTo(String name) {
    return 'Moved to “$name”';
  }

  @override
  String get blockReorderHint =>
      'Drag the handle or press and hold a block to reorder.';

  @override
  String folderDeleteNonEmptyFlat(String name, int blocks) {
    String _temp0 = intl.Intl.pluralLogic(
      blocks,
      locale: localeName,
      other: '$blocks blocks',
      one: '1 block',
    );
    return '“$name” contains $_temp0. What should happen to them? Catalog, favourites and progress stay.';
  }

  @override
  String facsimileHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return 'Facsimile: $_temp0 of this chapter';
  }

  @override
  String facsimilePageLabel(String folio) {
    return 'fol. $folio';
  }

  @override
  String facsimileOpenPage(String folio) {
    return 'View folio $folio larger';
  }

  @override
  String facsimileSourceLine(String source) {
    return 'Source: $source';
  }

  @override
  String facsimileLicenseLine(String license) {
    return 'Licence: $license';
  }

  @override
  String get facsimileLoadHint =>
      'Pages are loaded from the museum at reduced size only as you scroll (internet needed). The rest of the app works offline.';

  @override
  String get facsimileNoText =>
      'This chapter has no text yet. The facsimile pages show the source.';

  @override
  String facsimileWorkSummary(int count, String license) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return 'Digitised: $_temp0 · $license';
  }

  @override
  String get facsimileWorkTitle => 'Digital facsimile';

  @override
  String get attributionLicenseLink => 'Open licence';

  @override
  String get trainingAddNone =>
      'There is nothing here yet that can be added as a training block.';

  @override
  String addWorkTitle(String work) {
    return 'Chapters from “$work”';
  }

  @override
  String addMasterTitle(String master) {
    return 'Chapters by “$master”';
  }

  @override
  String get addWorkHint =>
      'Each chapter becomes its own block with source and licence. Uncheck what you do not need:';

  @override
  String addWorkConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count chapters',
      one: 'Add 1 chapter',
    );
    return '$_temp0';
  }

  @override
  String get blockRename => 'Rename';

  @override
  String get blockRenameTitle => 'Rename block';

  @override
  String get blockNameLabel => 'Name';

  @override
  String get entryRename => 'Rename';

  @override
  String get entryDelete => 'Delete';

  @override
  String get aboutTitle => 'About';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String aboutBuild(int build) {
    return 'Build $build';
  }

  @override
  String get aboutText =>
      'Historical fencing sources, techniques and training – usable offline. Every entry shows its source and licence; AI content is marked “(AI-generated)”. Your own notes, pictures and poses stay private on this device.';

  @override
  String get aboutLicenses => 'Open-source licences';

  @override
  String get ownExportTitle => 'Export your own content';

  @override
  String get ownExportHint => 'Choose what goes into the file:';

  @override
  String get ownImportTitle => 'Import file';

  @override
  String get ownImportHint =>
      'The file contains the following. Choose what to take over. Nothing is overwritten or dropped: existing notes get the text appended, pictures are added, and in doubt an entry is created twice.';

  @override
  String get ownPartNotes => 'Comments and notes';

  @override
  String ownPartNotesSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes with text',
      one: '1 note with text',
      zero: 'no notes with text',
    );
    return '$_temp0';
  }

  @override
  String get ownPartImages => 'Pictures';

  @override
  String ownPartImagesSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pictures',
      one: '1 picture',
      zero: 'no pictures',
    );
    return '$_temp0';
  }

  @override
  String get ownPartOwnMasters => 'New own masters (with chapters)';

  @override
  String ownPartOwnMastersSub(int masters, int chapters) {
    String _temp0 = intl.Intl.pluralLogic(
      masters,
      locale: localeName,
      other: '$masters masters',
      one: '1 master',
      zero: 'no own masters',
    );
    String _temp1 = intl.Intl.pluralLogic(
      chapters,
      locale: localeName,
      other: '$chapters chapters',
      one: '1 chapter',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get ownPartAdditions => 'Additions to existing masters';

  @override
  String ownPartAdditionsSub(int chapters, int notes) {
    String _temp0 = intl.Intl.pluralLogic(
      chapters,
      locale: localeName,
      other: '$chapters own chapters',
      one: '1 own chapter',
    );
    String _temp1 = intl.Intl.pluralLogic(
      notes,
      locale: localeName,
      other: '$notes notes/pictures',
      one: '1 note/pictures',
    );
    return '$_temp0, $_temp1 on catalog chapters and techniques';
  }

  @override
  String get exportConfirm => 'Export';

  @override
  String get importConfirm => 'Import';

  @override
  String importDoneMerge(int added, int merged, int duplicated, int skipped) {
    return 'Import: $added new, $merged added to, $duplicated created twice, $skipped unchanged';
  }

  @override
  String importImagesSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pictures could not be read and were skipped.',
      one: '1 picture could not be read and was skipped.',
    );
    return '$_temp0';
  }

  @override
  String get importFileEmpty => 'The file contains nothing to import.';

  @override
  String exportSessions(int count) {
    return 'Include training history ($count sessions)';
  }

  @override
  String get exportSessionsHint =>
      'When each folder was trained, with notes and durations.';

  @override
  String get importPickHint =>
      'Choose what to take over. Existing folders stay unchanged – imported folders are always added as new folders.';

  @override
  String importLooseBlocks(int count) {
    return 'Single blocks ($count)';
  }

  @override
  String importImages(int count) {
    return 'Own images and poses ($count)';
  }

  @override
  String importSessions(int count) {
    return 'Training history ($count sessions)';
  }

  @override
  String get poseEditorTitle => 'HEMA pose';

  @override
  String get poseSave => 'Save';

  @override
  String get poseSaved => 'Pose saved as a private picture';

  @override
  String get poseButton => 'Pose';

  @override
  String get poseButtonHint =>
      'Draw the stance as a 3D figure – saved as a private picture';

  @override
  String get ownImagesLabel =>
      'Own images (only on this device, not in the public catalog)';

  @override
  String get poseEdit => 'Edit pose';

  @override
  String get importNoImagesInFile =>
      'The file contains no pictures – “Include own images” was off when it was exported.';

  @override
  String exportPoses(int count) {
    return 'Include pose drawings ($count)';
  }

  @override
  String get exportPosesHint =>
      'Drawings from the pose editor, not photos. Switch off if they should not be shared.';

  @override
  String get topMenuTooltip => 'More: help, tip, contact';

  @override
  String get menuHelp => 'Help';

  @override
  String get menuTip => 'Support the developer';

  @override
  String get tipSheetTitle => 'Support the developer';

  @override
  String get tipSheetBody =>
      'The app is and stays free. If you like it, you can leave a voluntary tip. It does not unlock any features.';

  @override
  String get tipSmall => 'Small tip';

  @override
  String get tipMedium => 'Medium tip';

  @override
  String get tipLarge => 'Large tip';

  @override
  String get tipLoading => 'Loading options …';

  @override
  String get tipUnavailable =>
      'Tipping is currently not available on this device. Please try again later.';

  @override
  String get tipThanks => 'Thank you for your support!';

  @override
  String get tipFailed => 'The purchase could not be completed.';

  @override
  String get tipCanceled => 'Purchase cancelled.';

  @override
  String get menuContact => 'Contact & suggestions';

  @override
  String get linkOpenFailed => 'The link could not be opened.';

  @override
  String get contactNoMailApp => 'No mail app found. Write to:';

  @override
  String get contactCopy => 'Copy address';

  @override
  String get contactCopied => 'Address copied';

  @override
  String get contactSubject => 'Medieval Fencing Masters – suggestion';

  @override
  String contactBody(String version, int build) {
    return 'App version: $version (build $build)\n\nMy suggestion:\n';
  }

  @override
  String get helpTitle => 'Help & guide';

  @override
  String get helpIntro =>
      'Short guide to Medieval Fencing Masters. Tap a section to open it. The help is stored in the app and works offline.';

  @override
  String get helpNavTitle => 'Navigation: books, techniques, training';

  @override
  String get helpNavBody =>
      'There are three areas at the bottom:\n• Books: all masters with their works and chapters.\n• Techniques: all techniques, filterable by weapon and category (e.g. cut, piece, guard) and searchable.\n• Training: your training folders and sessions.\n\nDepending on the page, the top bar offers: + (create own chapter), DE | EN (language), the magnifier (search across masters, works, chapters, techniques and passages), sync, import/export (⇅) and this menu (⋮) with help, tip and contact.';

  @override
  String get helpChaptersTitle => 'Chapters and techniques';

  @override
  String get helpChaptersBody =>
      'In “Books” tap a master, then a work and a chapter. A chapter shows the original text (transcription), a translation if available and images from the source. The ‹ › arrows at the bottom move to the previous or next chapter.\n\nA technique shows names, weapon, category, master, work, description and the book reference. “Open chapter” leads to the source. The star marks favourites.\n\nBelow chapters and techniques you can write your own notes. They stay on this device.';

  @override
  String get helpSourcesTitle => 'Sources, licences and “(KI-generiert)”';

  @override
  String get helpSourcesBody =>
      'Every entry names its source and licence, e.g. Wiktenauer / HEMA Bookshelf (CC BY-SA 4.0) or archives with facsimiles. “Open source” leads to the original page, ⓘ explains what the details mean.\n\n“(KI-generiert)” marks texts or translations created with AI that have not been reviewed. The original source text is always authoritative.';

  @override
  String get helpLangTitle => 'Switching language';

  @override
  String get helpLangBody =>
      '“DE | EN” in the top bar switches between German and English. The choice applies to the whole app and is remembered. Source texts appear in the language they are available in.';

  @override
  String get helpTrainingTitle => 'Training: folders, blocks and sessions';

  @override
  String get helpTrainingBody =>
      '• Create a folder: in Training tap “New folder” at the bottom. Folders can contain subfolders.\n• Add a technique or chapter: on the technique or chapter page tap ⊕ (“Add to training folder”) at the top and choose a folder or create a new one.\n• Free blocks (e.g. “warm-up”) are created inside a folder.\n• ⋮ menu on folders and blocks: rename, delete, move up, move down, move (“Move to another folder …” or “Move folder …”).\n• “Start session” at the bottom of a folder guides you block by block; tick off, take notes and save progress with “End session”.\n• Imported folders are for viewing. “Adopt into my folders” turns one into your own editable folder.';

  @override
  String get helpImagesTitle => 'Own images and poses';

  @override
  String get helpImagesBody =>
      'Training blocks and notes on techniques and chapters offer “Add image” and “Pose”.\n• Pose opens the 3D pose editor. “Save” stores the pose as a new image; a new pose is always an additional image.\n• ✎ on a pose image reopens that pose. Saving then replaces only this one image.\n• ✕ on an image deletes exactly that image immediately.\n• You can also add own images and poses to imported blocks.\n\nPrivate: own images only on this device, not in the public catalogue. In the browser you can save text notes; adding images works in the Android app.';

  @override
  String get helpTransferTitle => 'Export and import';

  @override
  String get helpTransferBody =>
      '• Own content (notes, own chapters): in “Books” tap ⇅ “Import / Export” at the top.\n• Training: in Training tap “Import” (⤓) at the top; to share folders, blocks or techniques use “Select” (☑) or the share icon.\n• On export you tick what to include. Pose drawings are always included, own photos only if “Include own images” is ticked (default: off).\n• On import an overview shows what the file contains; you choose what to take over.\n• Import never overwrites anything: existing content stays, new content is added. An existing note gets the imported text appended. Training folders are always created as new folders.';

  @override
  String get helpOfflineTitle => 'Offline use';

  @override
  String get helpOfflineBody =>
      'On first start the app downloads masters, books and texts to the device. Afterwards it works offline, including help and the pose editor. The app fetches new catalogue content when you tap sync while online. Archive images (facsimiles) that load only when opened need internet.';

  @override
  String get helpSupportTitle => 'Tip and contact';

  @override
  String get helpSupportBody =>
      'In the ⋮ menu in the top bar:\n• Support the developer: you can leave a voluntary tip (via Google Play or the App Store). It does not unlock any features; all app features stay free. This item appears only in the Android and iOS apps.\n• Contact & suggestions opens your mail app with a message to Kim Lorenzen; the app version is already filled in. If there is no mail app, the app shows the address to copy.';
}
