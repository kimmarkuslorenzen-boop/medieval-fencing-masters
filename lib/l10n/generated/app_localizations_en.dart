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
  String get tabMasters => 'Masters';

  @override
  String get tabSources => 'Sources / Techniques';

  @override
  String get tabTraining => 'Training';

  @override
  String get mastersTitle => 'Masters';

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
  String get aiGenerated => 'AI-generated';

  @override
  String get aiUnreviewed => 'AI-generated / unreviewed';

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
}
