// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'HEMA';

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
}
