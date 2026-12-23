import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Medieval Fencing Masters'**
  String get appTitle;

  /// No description provided for @tabMasters.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get tabMasters;

  /// No description provided for @tabSources.
  ///
  /// In en, this message translates to:
  /// **'Technics'**
  String get tabSources;

  /// No description provided for @tabTraining.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get tabTraining;

  /// No description provided for @mastersTitle.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get mastersTitle;

  /// No description provided for @masterDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Master'**
  String get masterDetailTitle;

  /// No description provided for @worksTitle.
  ///
  /// In en, this message translates to:
  /// **'Works'**
  String get worksTitle;

  /// No description provided for @workDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get workDetailTitle;

  /// No description provided for @passagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Passages'**
  String get passagesTitle;

  /// No description provided for @techniquesTitle.
  ///
  /// In en, this message translates to:
  /// **'Techniques'**
  String get techniquesTitle;

  /// No description provided for @techniqueDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Technique'**
  String get techniqueDetailTitle;

  /// No description provided for @trainingTitle.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get trainingTitle;

  /// No description provided for @newSession.
  ///
  /// In en, this message translates to:
  /// **'New session'**
  String get newSession;

  /// No description provided for @createSession.
  ///
  /// In en, this message translates to:
  /// **'Create session'**
  String get createSession;

  /// No description provided for @sessionTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get sessionTitleLabel;

  /// No description provided for @sessionNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get sessionNotesLabel;

  /// No description provided for @sessionCreated.
  ///
  /// In en, this message translates to:
  /// **'Session saved locally'**
  String get sessionCreated;

  /// No description provided for @emptyMasters.
  ///
  /// In en, this message translates to:
  /// **'No masters on this device yet. Synchronize to load the catalogue.'**
  String get emptyMasters;

  /// No description provided for @emptyWorks.
  ///
  /// In en, this message translates to:
  /// **'No works on this device yet. Synchronize to load the catalogue.'**
  String get emptyWorks;

  /// No description provided for @emptyTechniques.
  ///
  /// In en, this message translates to:
  /// **'No techniques on this device yet. Synchronize to load the catalogue.'**
  String get emptyTechniques;

  /// No description provided for @emptyPassages.
  ///
  /// In en, this message translates to:
  /// **'No passages stored for this work.'**
  String get emptyPassages;

  /// No description provided for @emptyTraining.
  ///
  /// In en, this message translates to:
  /// **'No training sessions yet. Create one — they are stored locally and work offline.'**
  String get emptyTraining;

  /// No description provided for @emptySources.
  ///
  /// In en, this message translates to:
  /// **'No source citations for this technique.'**
  String get emptySources;

  /// No description provided for @filterWeapon.
  ///
  /// In en, this message translates to:
  /// **'Weapon'**
  String get filterWeapon;

  /// No description provided for @filterCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get filterCategory;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @attributionTitle.
  ///
  /// In en, this message translates to:
  /// **'Source and licence'**
  String get attributionTitle;

  /// No description provided for @authorLabel.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get authorLabel;

  /// No description provided for @licenseLabel.
  ///
  /// In en, this message translates to:
  /// **'Licence'**
  String get licenseLabel;

  /// No description provided for @sourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get sourceLabel;

  /// No description provided for @openLink.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get openLink;

  /// No description provided for @openScan.
  ///
  /// In en, this message translates to:
  /// **'Open scan (external)'**
  String get openScan;

  /// No description provided for @scanLinksTitle.
  ///
  /// In en, this message translates to:
  /// **'Digitized copies'**
  String get scanLinksTitle;

  /// No description provided for @aiGenerated.
  ///
  /// In en, this message translates to:
  /// **'(AI generated)'**
  String get aiGenerated;

  /// No description provided for @aiUnreviewed.
  ///
  /// In en, this message translates to:
  /// **'(AI generated)'**
  String get aiUnreviewed;

  /// No description provided for @originalName.
  ///
  /// In en, this message translates to:
  /// **'Historical name'**
  String get originalName;

  /// No description provided for @modernName.
  ///
  /// In en, this message translates to:
  /// **'Modern name'**
  String get modernName;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionLabel;

  /// No description provided for @biographyLabel.
  ///
  /// In en, this message translates to:
  /// **'Biography'**
  String get biographyLabel;

  /// No description provided for @datingLabel.
  ///
  /// In en, this message translates to:
  /// **'Dating'**
  String get datingLabel;

  /// No description provided for @shelfmarkLabel.
  ///
  /// In en, this message translates to:
  /// **'Shelfmark'**
  String get shelfmarkLabel;

  /// No description provided for @folioLabel.
  ///
  /// In en, this message translates to:
  /// **'Folio'**
  String get folioLabel;

  /// No description provided for @roleLabel.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get roleLabel;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Synchronize'**
  String get syncNow;

  /// No description provided for @syncInProgress.
  ///
  /// In en, this message translates to:
  /// **'Synchronizing…'**
  String get syncInProgress;

  /// No description provided for @syncUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Catalogue is up to date (version {version})'**
  String syncUpToDate(int version);

  /// No description provided for @syncDone.
  ///
  /// In en, this message translates to:
  /// **'Synchronized {rows} records (version {version})'**
  String syncDone(int rows, int version);

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Synchronization failed'**
  String get syncFailed;

  /// No description provided for @syncOfflineHint.
  ///
  /// In en, this message translates to:
  /// **'No connection. Showing the last local snapshot.'**
  String get syncOfflineHint;

  /// No description provided for @configMissing.
  ///
  /// In en, this message translates to:
  /// **'Supabase is not configured. Pass --dart-define-from-file=env.json or add SUPABASE_URL and SUPABASE_ANON_KEY.'**
  String get configMissing;

  /// No description provided for @authPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Sign-in will follow in a later step. Training sessions are saved on this device.'**
  String get authPlaceholder;

  /// No description provided for @authSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Not signed in'**
  String get authSignedOut;

  /// No description provided for @yearsLabel.
  ///
  /// In en, this message translates to:
  /// **'{birth}–{death}'**
  String yearsLabel(String birth, String death);

  /// No description provided for @primaryExemplar.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get primaryExemplar;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchHint;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @offlineBadge.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offlineBadge;

  /// No description provided for @localOnly.
  ///
  /// In en, this message translates to:
  /// **'Stored locally'**
  String get localOnly;

  /// No description provided for @worksSection.
  ///
  /// In en, this message translates to:
  /// **'Works'**
  String get worksSection;

  /// No description provided for @techniquesSection.
  ///
  /// In en, this message translates to:
  /// **'Techniques'**
  String get techniquesSection;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// Prominent button under the techniques preview on the Sources hub
  ///
  /// In en, this message translates to:
  /// **'See all techniques'**
  String get seeAllTechniques;

  /// No description provided for @categoryHau.
  ///
  /// In en, this message translates to:
  /// **'Cut (Hau)'**
  String get categoryHau;

  /// No description provided for @categoryStueck.
  ///
  /// In en, this message translates to:
  /// **'Piece (Stück)'**
  String get categoryStueck;

  /// No description provided for @categoryLeger.
  ///
  /// In en, this message translates to:
  /// **'Guard (Leger)'**
  String get categoryLeger;

  /// No description provided for @categoryVersetzen.
  ///
  /// In en, this message translates to:
  /// **'Displacement'**
  String get categoryVersetzen;

  /// No description provided for @categoryBruch.
  ///
  /// In en, this message translates to:
  /// **'Break'**
  String get categoryBruch;

  /// No description provided for @categoryStich.
  ///
  /// In en, this message translates to:
  /// **'Thrust'**
  String get categoryStich;

  /// No description provided for @categoryHandarbeit.
  ///
  /// In en, this message translates to:
  /// **'Handwork'**
  String get categoryHandarbeit;

  /// No description provided for @categoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get categoryOther;

  /// No description provided for @roleDefinition.
  ///
  /// In en, this message translates to:
  /// **'Definition'**
  String get roleDefinition;

  /// No description provided for @roleApplication.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get roleApplication;

  /// No description provided for @roleMention.
  ///
  /// In en, this message translates to:
  /// **'Mention'**
  String get roleMention;

  /// No description provided for @citationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Source citations'**
  String get citationsTitle;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTitle;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get logout;

  /// No description provided for @magicLink.
  ///
  /// In en, this message translates to:
  /// **'Magic link'**
  String get magicLink;

  /// No description provided for @sendMagicLink.
  ///
  /// In en, this message translates to:
  /// **'Send magic link'**
  String get sendMagicLink;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @sendResetEmail.
  ///
  /// In en, this message translates to:
  /// **'Send reset email'**
  String get sendResetEmail;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get passwordConfirmLabel;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'The passwords do not match.'**
  String get passwordMismatch;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password'**
  String get newPasswordLabel;

  /// No description provided for @savePassword.
  ///
  /// In en, this message translates to:
  /// **'Save password'**
  String get savePassword;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated.'**
  String get passwordUpdated;

  /// No description provided for @loginSuccess.
  ///
  /// In en, this message translates to:
  /// **'Signed in.'**
  String get loginSuccess;

  /// No description provided for @registerSuccess.
  ///
  /// In en, this message translates to:
  /// **'Account created. Check your inbox if a confirmation email was sent.'**
  String get registerSuccess;

  /// No description provided for @magicLinkSent.
  ///
  /// In en, this message translates to:
  /// **'If the address is valid, a sign-in link is on its way.'**
  String get magicLinkSent;

  /// No description provided for @resetEmailSent.
  ///
  /// In en, this message translates to:
  /// **'If the address is valid, a reset link is on its way.'**
  String get resetEmailSent;

  /// No description provided for @authSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Signed in. Training sessions can sync to the cloud.'**
  String get authSignedIn;

  /// No description provided for @authOfflineHint.
  ///
  /// In en, this message translates to:
  /// **'Without an account the app keeps working offline. Sessions stay on this device until you sign in.'**
  String get authOfflineHint;

  /// No description provided for @trainingSyncInProgress.
  ///
  /// In en, this message translates to:
  /// **'Syncing training sessions…'**
  String get trainingSyncInProgress;

  /// No description provided for @trainingSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Training sync failed'**
  String get trainingSyncFailed;

  /// No description provided for @trainingSyncDone.
  ///
  /// In en, this message translates to:
  /// **'Training sync: {uploaded} uploaded, {downloaded} downloaded'**
  String trainingSyncDone(int uploaded, int downloaded);

  /// No description provided for @searchHintFull.
  ///
  /// In en, this message translates to:
  /// **'Search masters, works, chapters, techniques and passages'**
  String get searchHintFull;

  /// No description provided for @searchEmptyPrompt.
  ///
  /// In en, this message translates to:
  /// **'Search masters, works, chapters, techniques and passages. Prefixes and historical spellings (hau/hauw, u/v) are included.'**
  String get searchEmptyPrompt;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results for “{query}”.'**
  String searchNoResults(String query);

  /// No description provided for @searchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTitle;

  /// No description provided for @chaptersTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get chaptersTitle;

  /// No description provided for @chapterDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapterDetailTitle;

  /// No description provided for @emptyChapters.
  ///
  /// In en, this message translates to:
  /// **'No chapters have been stored for this work yet.'**
  String get emptyChapters;

  /// No description provided for @proposedChapterBadge.
  ///
  /// In en, this message translates to:
  /// **'Proposed'**
  String get proposedChapterBadge;

  /// No description provided for @historicalSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Historical source'**
  String get historicalSourceTitle;

  /// No description provided for @transcriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Original text (transcription)'**
  String get transcriptionTitle;

  /// No description provided for @translationTitle.
  ///
  /// In en, this message translates to:
  /// **'Modern translation'**
  String get translationTitle;

  /// No description provided for @translationPending.
  ///
  /// In en, this message translates to:
  /// **'Translation forthcoming'**
  String get translationPending;

  /// No description provided for @openArchiveScan.
  ///
  /// In en, this message translates to:
  /// **'Open scan in the archive'**
  String get openArchiveScan;

  /// No description provided for @trainingComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Training will follow in a later step. The catalogue of masters and sources is already available.'**
  String get trainingComingSoon;

  /// No description provided for @subchaptersTitle.
  ///
  /// In en, this message translates to:
  /// **'Subchapters'**
  String get subchaptersTitle;

  /// No description provided for @languageToggle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageToggle;

  /// No description provided for @mastersSection.
  ///
  /// In en, this message translates to:
  /// **'Masters'**
  String get mastersSection;

  /// No description provided for @chaptersSection.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get chaptersSection;

  /// No description provided for @attrWhatDoesItMean.
  ///
  /// In en, this message translates to:
  /// **'What does this mean?'**
  String get attrWhatDoesItMean;

  /// No description provided for @attrInfoBody.
  ///
  /// In en, this message translates to:
  /// **'These notes say where a text or image comes from and what you may do with it.\n\nPublic domain means the work is no longer under copyright and may be used freely.\n\nAttribution (e.g. CC BY 4.0) means you may use the text but must credit the named person or source.\n\nShareAlike (CC BY-SA) additionally means that adaptations must be released under the same licence.\n\nA link leads to the licence and to the original source.'**
  String get attrInfoBody;

  /// No description provided for @attrOpenLicense.
  ///
  /// In en, this message translates to:
  /// **'Open licence text'**
  String get attrOpenLicense;

  /// No description provided for @attrOpenSource.
  ///
  /// In en, this message translates to:
  /// **'Open source'**
  String get attrOpenSource;

  /// No description provided for @attrPlainTranscriptionBy.
  ///
  /// In en, this message translates to:
  /// **'Text: Transcription by {author} ({source}), free to use with attribution ({license})'**
  String attrPlainTranscriptionBy(String author, String source, String license);

  /// No description provided for @attrPlainTranscriptionShareAlike.
  ///
  /// In en, this message translates to:
  /// **'Text: Information from {author} ({source}), free to use with attribution and sharing under the same terms ({license})'**
  String attrPlainTranscriptionShareAlike(
    String author,
    String source,
    String license,
  );

  /// No description provided for @attrPlainTranscriptionPublicDomain.
  ///
  /// In en, this message translates to:
  /// **'Text: Transcription by {author} ({source}), public domain ({license})'**
  String attrPlainTranscriptionPublicDomain(
    String author,
    String source,
    String license,
  );

  /// No description provided for @attrPlainImagePublicDomain.
  ///
  /// In en, this message translates to:
  /// **'Image: Scan from {archive}, public domain'**
  String attrPlainImagePublicDomain(String archive);

  /// No description provided for @attrPlainImagePublicDomainLicense.
  ///
  /// In en, this message translates to:
  /// **'Image: Scan from {archive}, public domain ({license})'**
  String attrPlainImagePublicDomainLicense(String archive, String license);

  /// No description provided for @attrPlainEditorialTranslation.
  ///
  /// In en, this message translates to:
  /// **'Translation: modern wording, AI-generated and unreviewed; not a historical source.'**
  String get attrPlainEditorialTranslation;

  /// No description provided for @attrPlainGeneric.
  ///
  /// In en, this message translates to:
  /// **'{kind}: {author} ({source}), licence {license}'**
  String attrPlainGeneric(
    String kind,
    String author,
    String source,
    String license,
  );

  /// No description provided for @figureLabel.
  ///
  /// In en, this message translates to:
  /// **'Figure {letter}'**
  String figureLabel(String letter);

  /// No description provided for @imageAssignmentUncertain.
  ///
  /// In en, this message translates to:
  /// **'Assignment uncertain'**
  String get imageAssignmentUncertain;

  /// No description provided for @imageAiGenerated.
  ///
  /// In en, this message translates to:
  /// **'(AI-generated)'**
  String get imageAiGenerated;

  /// No description provided for @wiktenauerImageTitle.
  ///
  /// In en, this message translates to:
  /// **'Image: Wiktenauer'**
  String get wiktenauerImageTitle;

  /// No description provided for @wiktenauerLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library: {library}'**
  String wiktenauerLibrary(String library);

  /// No description provided for @wiktenauerLicense.
  ///
  /// In en, this message translates to:
  /// **'Licence as stated on Wiktenauer: {license}'**
  String wiktenauerLicense(String license);

  /// No description provided for @wiktenauerPageLink.
  ///
  /// In en, this message translates to:
  /// **'Wiktenauer page'**
  String get wiktenauerPageLink;

  /// No description provided for @wiktenauerFileLink.
  ///
  /// In en, this message translates to:
  /// **'File page (File:)'**
  String get wiktenauerFileLink;

  /// No description provided for @wiktenauerAiNote.
  ///
  /// In en, this message translates to:
  /// **'Placement on this passage was inferred by rules and is not reviewed.'**
  String get wiktenauerAiNote;

  /// No description provided for @wiktenauerFolio.
  ///
  /// In en, this message translates to:
  /// **'Fol. {folio}'**
  String wiktenauerFolio(String folio);

  /// No description provided for @imageLoadError.
  ///
  /// In en, this message translates to:
  /// **'The image could not be loaded.'**
  String get imageLoadError;

  /// No description provided for @imageOpenFullscreen.
  ///
  /// In en, this message translates to:
  /// **'View larger image'**
  String get imageOpenFullscreen;

  /// No description provided for @closeAction.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeAction;

  /// No description provided for @tabTechnics.
  ///
  /// In en, this message translates to:
  /// **'Technics'**
  String get tabTechnics;

  /// No description provided for @personalNotes.
  ///
  /// In en, this message translates to:
  /// **'Personal notes'**
  String get personalNotes;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Write your own notes. They stay on this device and are never overwritten by catalog sync.'**
  String get notesHint;

  /// No description provided for @addNoteImage.
  ///
  /// In en, this message translates to:
  /// **'Add image'**
  String get addNoteImage;

  /// No description provided for @noteImageFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get noteImageFromGallery;

  /// No description provided for @noteImageFromCamera.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get noteImageFromCamera;

  /// No description provided for @noteImagesWebHint.
  ///
  /// In en, this message translates to:
  /// **'On the web you can write and save text notes. Adding photos works in the Android app.'**
  String get noteImagesWebHint;

  /// No description provided for @deleteNoteImage.
  ///
  /// In en, this message translates to:
  /// **'Remove image'**
  String get deleteNoteImage;

  /// No description provided for @notesSavedLocally.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device'**
  String get notesSavedLocally;

  /// No description provided for @openChapter.
  ///
  /// In en, this message translates to:
  /// **'Open chapter'**
  String get openChapter;

  /// No description provided for @bookLocation.
  ///
  /// In en, this message translates to:
  /// **'Book passage'**
  String get bookLocation;

  /// No description provided for @ownSourceBadge.
  ///
  /// In en, this message translates to:
  /// **'Own source'**
  String get ownSourceBadge;

  /// No description provided for @ownSourceAttribution.
  ///
  /// In en, this message translates to:
  /// **'Source: Own source (user) – entered by you, stored locally on this device only.'**
  String get ownSourceAttribution;

  /// No description provided for @ownSourcesSection.
  ///
  /// In en, this message translates to:
  /// **'Own chapters'**
  String get ownSourcesSection;

  /// No description provided for @addOwnChapter.
  ///
  /// In en, this message translates to:
  /// **'Add own chapter'**
  String get addOwnChapter;

  /// No description provided for @newOwnChapterTitle.
  ///
  /// In en, this message translates to:
  /// **'New own chapter'**
  String get newOwnChapterTitle;

  /// No description provided for @editOwnChapterTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit own chapter'**
  String get editOwnChapterTitle;

  /// No description provided for @editAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editAction;

  /// No description provided for @deleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// No description provided for @renameAction.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get renameAction;

  /// No description provided for @ownMasterField.
  ///
  /// In en, this message translates to:
  /// **'Master'**
  String get ownMasterField;

  /// No description provided for @newMasterOption.
  ///
  /// In en, this message translates to:
  /// **'New master …'**
  String get newMasterOption;

  /// No description provided for @newMasterNameField.
  ///
  /// In en, this message translates to:
  /// **'Name of the new master'**
  String get newMasterNameField;

  /// No description provided for @parentChapterField.
  ///
  /// In en, this message translates to:
  /// **'Parent chapter (optional)'**
  String get parentChapterField;

  /// No description provided for @noParentOption.
  ///
  /// In en, this message translates to:
  /// **'None (top level)'**
  String get noParentOption;

  /// No description provided for @chapterTitleField.
  ///
  /// In en, this message translates to:
  /// **'Chapter title'**
  String get chapterTitleField;

  /// No description provided for @originalTextField.
  ///
  /// In en, this message translates to:
  /// **'Original text'**
  String get originalTextField;

  /// No description provided for @transcriptionField.
  ///
  /// In en, this message translates to:
  /// **'Transcription'**
  String get transcriptionField;

  /// No description provided for @translationField.
  ///
  /// In en, this message translates to:
  /// **'Modern translation / interpretation'**
  String get translationField;

  /// No description provided for @imagesField.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get imagesField;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredField;

  /// No description provided for @originalTextTitle.
  ///
  /// In en, this message translates to:
  /// **'Original text'**
  String get originalTextTitle;

  /// No description provided for @deleteOwnChapterConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this own chapter with its images and notes? Sub-chapters move up one level.'**
  String get deleteOwnChapterConfirm;

  /// No description provided for @deleteOwnMasterConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this own master and all of its own chapters?'**
  String get deleteOwnMasterConfirm;

  /// No description provided for @ownChapterSaved.
  ///
  /// In en, this message translates to:
  /// **'Own chapter saved'**
  String get ownChapterSaved;

  /// No description provided for @ownChapterDeleted.
  ///
  /// In en, this message translates to:
  /// **'Own chapter deleted'**
  String get ownChapterDeleted;

  /// No description provided for @exportOwnSources.
  ///
  /// In en, this message translates to:
  /// **'Export own chapters (JSON)'**
  String get exportOwnSources;

  /// No description provided for @shareOwnSources.
  ///
  /// In en, this message translates to:
  /// **'Share own chapters (JSON)'**
  String get shareOwnSources;

  /// No description provided for @importOwnSources.
  ///
  /// In en, this message translates to:
  /// **'Import own chapters (JSON)'**
  String get importOwnSources;

  /// No description provided for @nothingToExport.
  ///
  /// In en, this message translates to:
  /// **'No own masters, chapters or notes yet.'**
  String get nothingToExport;

  /// No description provided for @exportDone.
  ///
  /// In en, this message translates to:
  /// **'Export created: {masters} masters, {chapters} chapters'**
  String exportDone(int masters, int chapters);

  /// No description provided for @importDone.
  ///
  /// In en, this message translates to:
  /// **'Import: {added} new, {updated} updated, {skipped} skipped'**
  String importDone(int added, int updated, int skipped);

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String importFailed(String error);

  /// No description provided for @moreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get moreActions;

  /// No description provided for @emptyOwnChapter.
  ///
  /// In en, this message translates to:
  /// **'No text entered yet.'**
  String get emptyOwnChapter;

  /// No description provided for @catalogLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading catalogue …'**
  String get catalogLoading;

  /// No description provided for @catalogLoadingProgress.
  ///
  /// In en, this message translates to:
  /// **'Loading catalogue … {done}/{total}'**
  String catalogLoadingProgress(int done, int total);

  /// No description provided for @catalogLoadingHint.
  ///
  /// In en, this message translates to:
  /// **'On first start, masters, books and texts are downloaded to this device. Afterwards the app also works offline.'**
  String get catalogLoadingHint;

  /// No description provided for @favoriteAdd.
  ///
  /// In en, this message translates to:
  /// **'Mark as favourite'**
  String get favoriteAdd;

  /// No description provided for @favoriteRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove favourite'**
  String get favoriteRemove;

  /// No description provided for @favoritesSection.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get favoritesSection;

  /// No description provided for @techniqueGroupHits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 match} other{{count} matches}}'**
  String techniqueGroupHits(int count);

  /// No description provided for @folioShort.
  ///
  /// In en, this message translates to:
  /// **'fol. {folio}'**
  String folioShort(String folio);

  /// No description provided for @importExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import / export'**
  String get importExportTitle;

  /// No description provided for @importAction.
  ///
  /// In en, this message translates to:
  /// **'Import (JSON)'**
  String get importAction;

  /// No description provided for @importActionHint.
  ///
  /// In en, this message translates to:
  /// **'Load own masters, chapters and notes from a file. Duplicates are detected and skipped.'**
  String get importActionHint;

  /// No description provided for @exportAction.
  ///
  /// In en, this message translates to:
  /// **'Export (JSON)'**
  String get exportAction;

  /// No description provided for @exportActionHint.
  ///
  /// In en, this message translates to:
  /// **'Save own masters, chapters and chapter/technique notes to a file.'**
  String get exportActionHint;

  /// No description provided for @shareAction.
  ///
  /// In en, this message translates to:
  /// **'Share (JSON)'**
  String get shareAction;

  /// No description provided for @dataSection.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get dataSection;

  /// No description provided for @exportDoneNotes.
  ///
  /// In en, this message translates to:
  /// **'Export created: {masters} masters, {chapters} chapters, {notes} notes'**
  String exportDoneNotes(int masters, int chapters, int notes);

  /// No description provided for @unchapteredPassagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Texts without chapter'**
  String get unchapteredPassagesTitle;

  /// No description provided for @unchapteredPassagesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} passages'**
  String unchapteredPassagesCount(int count);

  /// No description provided for @foldersTitle.
  ///
  /// In en, this message translates to:
  /// **'Training folders'**
  String get foldersTitle;

  /// No description provided for @foldersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No training folders yet. Create a folder or add a block with the plus on a technique.'**
  String get foldersEmpty;

  /// No description provided for @folderNew.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get folderNew;

  /// No description provided for @folderNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get folderNameLabel;

  /// No description provided for @folderRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get folderRename;

  /// No description provided for @folderDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete folder'**
  String get folderDelete;

  /// No description provided for @folderDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}” with all its blocks? Catalog, favourites and progress stay.'**
  String folderDeleteConfirm(String name);

  /// No description provided for @folderBlockCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No blocks} =1{1 block} other{{count} blocks}}'**
  String folderBlockCount(int count);

  /// No description provided for @folderImportedBadge.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get folderImportedBadge;

  /// No description provided for @folderImportedFrom.
  ///
  /// In en, this message translates to:
  /// **'Imported from {from} on {date}'**
  String folderImportedFrom(String from, String date);

  /// No description provided for @folderImportedReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Review view. You can change order and blocks after “Add to my folders”.'**
  String get folderImportedReadOnly;

  /// No description provided for @folderAdopt.
  ///
  /// In en, this message translates to:
  /// **'Add to my folders'**
  String get folderAdopt;

  /// No description provided for @folderAdopted.
  ///
  /// In en, this message translates to:
  /// **'Copied as own folder “{name}”'**
  String folderAdopted(String name);

  /// No description provided for @folderEmptyBlocks.
  ///
  /// In en, this message translates to:
  /// **'This folder has no blocks yet. Add blocks with the plus on a technique or chapter, or create a free block.'**
  String get folderEmptyBlocks;

  /// No description provided for @blockFreeAdd.
  ///
  /// In en, this message translates to:
  /// **'Free block'**
  String get blockFreeAdd;

  /// No description provided for @blockFreeLabel.
  ///
  /// In en, this message translates to:
  /// **'No technique'**
  String get blockFreeLabel;

  /// No description provided for @blockPlaceholderLabel.
  ///
  /// In en, this message translates to:
  /// **'Not in catalog'**
  String get blockPlaceholderLabel;

  /// No description provided for @blockPlaceholderHint.
  ///
  /// In en, this message translates to:
  /// **'This technique is missing in your local catalog. Name and source come from the imported file.'**
  String get blockPlaceholderHint;

  /// No description provided for @blockNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Block note'**
  String get blockNoteLabel;

  /// No description provided for @blockNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Only for this block, e.g. tempo or partner drill'**
  String get blockNoteHint;

  /// No description provided for @blockDelete.
  ///
  /// In en, this message translates to:
  /// **'Remove block'**
  String get blockDelete;

  /// No description provided for @blockDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove only this block? The technique stays in the catalog and in other blocks.'**
  String get blockDeleteConfirm;

  /// No description provided for @blockDeleted.
  ///
  /// In en, this message translates to:
  /// **'Block removed'**
  String get blockDeleted;

  /// No description provided for @blockDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get blockDetailTitle;

  /// No description provided for @blockOwnImages.
  ///
  /// In en, this message translates to:
  /// **'Own images (only on this device, not in the public catalog)'**
  String get blockOwnImages;

  /// No description provided for @blockAddImage.
  ///
  /// In en, this message translates to:
  /// **'Add image'**
  String get blockAddImage;

  /// No description provided for @blockOpenTechnique.
  ///
  /// In en, this message translates to:
  /// **'Open technique'**
  String get blockOpenTechnique;

  /// No description provided for @blockMove.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder'**
  String get blockMove;

  /// No description provided for @addToFolder.
  ///
  /// In en, this message translates to:
  /// **'Add to training folder'**
  String get addToFolder;

  /// No description provided for @addToFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Which folder?'**
  String get addToFolderTitle;

  /// No description provided for @addedToFolder.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 block} other{{count} blocks}} added to “{name}”'**
  String addedToFolder(int count, String name);

  /// No description provided for @addedToFolderOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get addedToFolderOpen;

  /// No description provided for @chapterAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Techniques from “{chapter}”'**
  String chapterAddTitle(String chapter);

  /// No description provided for @chapterAddHint.
  ///
  /// In en, this message translates to:
  /// **'Each technique becomes its own block. Uncheck what you do not need.'**
  String get chapterAddHint;

  /// No description provided for @chapterAddNone.
  ///
  /// In en, this message translates to:
  /// **'No techniques are linked in this chapter.'**
  String get chapterAddNone;

  /// No description provided for @chapterAddConfirm.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Add 1 technique} other{Add {count} techniques}}'**
  String chapterAddConfirm(int count);

  /// No description provided for @sortOnce.
  ///
  /// In en, this message translates to:
  /// **'Sort once'**
  String get sortOnce;

  /// No description provided for @sortByName.
  ///
  /// In en, this message translates to:
  /// **'By name'**
  String get sortByName;

  /// No description provided for @sortByMaster.
  ///
  /// In en, this message translates to:
  /// **'By master'**
  String get sortByMaster;

  /// No description provided for @sortConfirm.
  ///
  /// In en, this message translates to:
  /// **'Sort the blocks once now? Your saved order will be replaced. Free blocks go to the end.'**
  String get sortConfirm;

  /// No description provided for @sessionStart.
  ///
  /// In en, this message translates to:
  /// **'Start session'**
  String get sessionStart;

  /// No description provided for @sessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get sessionTitle;

  /// No description provided for @sessionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get sessionDone;

  /// No description provided for @sessionFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish session'**
  String get sessionFinish;

  /// No description provided for @sessionFinished.
  ///
  /// In en, this message translates to:
  /// **'Session finished. Progress saved for {count, plural, =1{1 technique} other{{count} techniques}}.'**
  String sessionFinished(int count);

  /// No description provided for @sessionProgressLine.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Not trained yet} =1{Trained once, last {date}} other{Trained {count}×, last {date}}}'**
  String sessionProgressLine(int count, String date);

  /// No description provided for @sessionStep.
  ///
  /// In en, this message translates to:
  /// **'Block {index} of {total}'**
  String sessionStep(int index, int total);

  /// No description provided for @recentSessions.
  ///
  /// In en, this message translates to:
  /// **'Recent sessions'**
  String get recentSessions;

  /// No description provided for @selectMode.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectMode;

  /// No description provided for @selectionCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectionCount(int count);

  /// No description provided for @selectionClear.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get selectionClear;

  /// No description provided for @exportSelection.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get exportSelection;

  /// No description provided for @shareThis.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareThis;

  /// No description provided for @trainingImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get trainingImport;

  /// No description provided for @exportConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Export training'**
  String get exportConfirmTitle;

  /// No description provided for @exportConfirmSummary.
  ///
  /// In en, this message translates to:
  /// **'{folders, plural, =1{1 folder} other{{folders} folders}} · {blocks, plural, =1{1 block} other{{blocks} blocks}} · {techniques, plural, =1{1 technique} other{{techniques} techniques}}'**
  String exportConfirmSummary(int folders, int blocks, int techniques);

  /// No description provided for @exportAttributionNote.
  ///
  /// In en, this message translates to:
  /// **'Every technique reference carries ID, name, master, chapter, source, licence and language. Catalog texts are not embedded; the recipient resolves them by ID.'**
  String get exportAttributionNote;

  /// No description provided for @exportScansNote.
  ///
  /// In en, this message translates to:
  /// **'Archive scans are not put into the file.'**
  String get exportScansNote;

  /// No description provided for @exportUserImages.
  ///
  /// In en, this message translates to:
  /// **'Include own images ({count})'**
  String exportUserImages(int count);

  /// No description provided for @exportUserImagesHint.
  ///
  /// In en, this message translates to:
  /// **'Off by default. Photos can show venues, faces or other people.'**
  String get exportUserImagesHint;

  /// No description provided for @exportExcludedTitle.
  ///
  /// In en, this message translates to:
  /// **'Not exported (attribution incomplete):'**
  String get exportExcludedTitle;

  /// No description provided for @exportExcludedItem.
  ///
  /// In en, this message translates to:
  /// **'{name}: missing {fields}'**
  String exportExcludedItem(String name, String fields);

  /// No description provided for @exportSenderLabel.
  ///
  /// In en, this message translates to:
  /// **'Sender (optional, shown on import)'**
  String get exportSenderLabel;

  /// No description provided for @exportNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing to export.'**
  String get exportNothing;

  /// No description provided for @exportShareAction.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get exportShareAction;

  /// No description provided for @exportSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save file'**
  String get exportSaveAction;

  /// No description provided for @importLooseTarget.
  ///
  /// In en, this message translates to:
  /// **'Put single techniques and blocks into'**
  String get importLooseTarget;

  /// No description provided for @importLooseNewFolder.
  ///
  /// In en, this message translates to:
  /// **'New folder “{name}”'**
  String importLooseNewFolder(String name);

  /// No description provided for @importLooseFolderName.
  ///
  /// In en, this message translates to:
  /// **'Import from {date}'**
  String importLooseFolderName(String date);

  /// No description provided for @importPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Import training'**
  String get importPreviewTitle;

  /// No description provided for @importPreviewSummary.
  ///
  /// In en, this message translates to:
  /// **'{folders} folders and {loose} single items from “{from}”'**
  String importPreviewSummary(int folders, int loose, String from);

  /// No description provided for @importPreviewHint.
  ///
  /// In en, this message translates to:
  /// **'Imported folders appear as new, labelled folders to review. Existing folders are not changed.'**
  String get importPreviewHint;

  /// No description provided for @importDoneTraining.
  ///
  /// In en, this message translates to:
  /// **'Imported: {blocks, plural, =1{1 block} other{{blocks} blocks}}, {placeholders} of them placeholders'**
  String importDoneTraining(int blocks, int placeholders);

  /// No description provided for @importRejected.
  ///
  /// In en, this message translates to:
  /// **'File rejected: {reason}'**
  String importRejected(String reason);

  /// No description provided for @importReasonNotJson.
  ///
  /// In en, this message translates to:
  /// **'not a readable JSON file'**
  String get importReasonNotJson;

  /// No description provided for @importReasonWrongFormat.
  ///
  /// In en, this message translates to:
  /// **'neither a HEMA training file nor an own-sources file'**
  String get importReasonWrongFormat;

  /// No description provided for @importReasonNewer.
  ///
  /// In en, this message translates to:
  /// **'the file comes from a newer app version'**
  String get importReasonNewer;

  /// No description provided for @importReasonInvalid.
  ///
  /// In en, this message translates to:
  /// **'content incomplete or damaged ({detail})'**
  String importReasonInvalid(String detail);

  /// No description provided for @importAction2.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importAction2;

  /// No description provided for @attributionMissing.
  ///
  /// In en, this message translates to:
  /// **'Source or licence missing'**
  String get attributionMissing;

  /// No description provided for @licenseLine.
  ///
  /// In en, this message translates to:
  /// **'Source: {source} · Licence: {license}'**
  String licenseLine(String source, String license);

  /// No description provided for @progressOnTechnique.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressOnTechnique;

  /// No description provided for @aiGeneratedShort.
  ///
  /// In en, this message translates to:
  /// **'AI-generated'**
  String get aiGeneratedShort;

  /// No description provided for @trainingExportDone.
  ///
  /// In en, this message translates to:
  /// **'Exported: {blocks, plural, =1{1 block} other{{blocks} blocks}}, {techniques, plural, =1{1 technique} other{{techniques} techniques}}'**
  String trainingExportDone(int blocks, int techniques);

  /// No description provided for @chapterEntryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry} other{{count} entries}}'**
  String chapterEntryCount(int count);

  /// No description provided for @chapterAddPassagesHint.
  ///
  /// In en, this message translates to:
  /// **'No techniques are linked to this chapter. These pages/sections are added as single blocks (uncheck to skip):'**
  String get chapterAddPassagesHint;

  /// No description provided for @addPassageToFolder.
  ///
  /// In en, this message translates to:
  /// **'Add page to training folder'**
  String get addPassageToFolder;

  /// No description provided for @readerPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get readerPrevious;

  /// No description provided for @readerNext.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get readerNext;

  /// No description provided for @readerJumpList.
  ///
  /// In en, this message translates to:
  /// **'Pages in this group'**
  String get readerJumpList;

  /// No description provided for @readerStartAt.
  ///
  /// In en, this message translates to:
  /// **'Start reading at {label}'**
  String readerStartAt(String label);

  /// No description provided for @blockPassageKind.
  ///
  /// In en, this message translates to:
  /// **'Page/section'**
  String get blockPassageKind;

  /// No description provided for @blockOpenPage.
  ///
  /// In en, this message translates to:
  /// **'Open page in reader'**
  String get blockOpenPage;

  /// No description provided for @blockPassageMissing.
  ///
  /// In en, this message translates to:
  /// **'This page is not in the local catalog. Only name, source and licence are stored.'**
  String get blockPassageMissing;

  /// No description provided for @chapterAddPassagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Pages from “{title}”'**
  String chapterAddPassagesTitle(String title);

  /// No description provided for @chapterAddPassagesConfirm.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Add 1 page} other{Add {count} pages}}'**
  String chapterAddPassagesConfirm(int count);

  /// No description provided for @folderNewSub.
  ///
  /// In en, this message translates to:
  /// **'New subfolder'**
  String get folderNewSub;

  /// No description provided for @folderRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename folder'**
  String get folderRenameTitle;

  /// No description provided for @folderMove.
  ///
  /// In en, this message translates to:
  /// **'Move folder …'**
  String get folderMove;

  /// No description provided for @folderMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move folder to'**
  String get folderMoveTitle;

  /// No description provided for @folderMoveTop.
  ///
  /// In en, this message translates to:
  /// **'Top level'**
  String get folderMoveTop;

  /// No description provided for @folderMovedDone.
  ///
  /// In en, this message translates to:
  /// **'Folder moved'**
  String get folderMovedDone;

  /// No description provided for @folderDeleteNonEmpty.
  ///
  /// In en, this message translates to:
  /// **'“{name}” contains {blocks, plural, =0{no blocks} =1{1 block} other{{blocks} blocks}} and {subs, plural, =0{no subfolders} =1{1 subfolder} other{{subs} subfolders}} ({total, plural, =0{0 blocks} =1{1 block} other{{total} blocks}} in total). What should happen to them? Catalog, favourites and progress stay.'**
  String folderDeleteNonEmpty(String name, int blocks, int subs, int total);

  /// No description provided for @folderDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get folderDeleteAll;

  /// No description provided for @folderDeleteMoveToParent.
  ///
  /// In en, this message translates to:
  /// **'Move contents to “{parent}”'**
  String folderDeleteMoveToParent(String parent);

  /// No description provided for @folderDeleteMoveTo.
  ///
  /// In en, this message translates to:
  /// **'Move contents to …'**
  String get folderDeleteMoveTo;

  /// No description provided for @folderDeleteMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move subfolders to top level'**
  String get folderDeleteMoveUp;

  /// No description provided for @folderDeleteTargetTitle.
  ///
  /// In en, this message translates to:
  /// **'Move blocks to'**
  String get folderDeleteTargetTitle;

  /// No description provided for @folderDeletedDone.
  ///
  /// In en, this message translates to:
  /// **'Folder deleted'**
  String get folderDeletedDone;

  /// No description provided for @folderDeletedMoved.
  ///
  /// In en, this message translates to:
  /// **'Folder deleted, contents moved'**
  String get folderDeletedMoved;

  /// No description provided for @folderNoTarget.
  ///
  /// In en, this message translates to:
  /// **'There is no other folder. Create a target folder first.'**
  String get folderNoTarget;

  /// No description provided for @folderSubfolders.
  ///
  /// In en, this message translates to:
  /// **'Subfolders'**
  String get folderSubfolders;

  /// No description provided for @folderFromSubfolders.
  ///
  /// In en, this message translates to:
  /// **'From subfolders'**
  String get folderFromSubfolders;

  /// No description provided for @folderBlocksHere.
  ///
  /// In en, this message translates to:
  /// **'In this folder'**
  String get folderBlocksHere;

  /// No description provided for @folderOpenGroup.
  ///
  /// In en, this message translates to:
  /// **'Open folder'**
  String get folderOpenGroup;

  /// No description provided for @foldersViewFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get foldersViewFolders;

  /// No description provided for @foldersViewAll.
  ///
  /// In en, this message translates to:
  /// **'All blocks'**
  String get foldersViewAll;

  /// No description provided for @foldersAllEmpty.
  ///
  /// In en, this message translates to:
  /// **'No blocks in your folders yet.'**
  String get foldersAllEmpty;

  /// No description provided for @folderCountTotal.
  ///
  /// In en, this message translates to:
  /// **'{own, plural, =0{No blocks} =1{1 block} other{{own} blocks}} · {total} in total'**
  String folderCountTotal(int own, int total);

  /// No description provided for @folderSubfolderCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 subfolder} other{{count} subfolders}}'**
  String folderSubfolderCount(int count);

  /// No description provided for @blockMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get blockMoveUp;

  /// No description provided for @blockMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get blockMoveDown;

  /// No description provided for @blockMoveToFolder.
  ///
  /// In en, this message translates to:
  /// **'Move to another folder …'**
  String get blockMoveToFolder;

  /// No description provided for @blockMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move block to'**
  String get blockMoveTitle;

  /// No description provided for @blockMovedTo.
  ///
  /// In en, this message translates to:
  /// **'Moved to “{name}”'**
  String blockMovedTo(String name);

  /// No description provided for @blockReorderHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the handle or press and hold a block to reorder.'**
  String get blockReorderHint;

  /// No description provided for @folderDeleteNonEmptyFlat.
  ///
  /// In en, this message translates to:
  /// **'“{name}” contains {blocks, plural, =1{1 block} other{{blocks} blocks}}. What should happen to them? Catalog, favourites and progress stay.'**
  String folderDeleteNonEmptyFlat(String name, int blocks);

  /// No description provided for @facsimileHeading.
  ///
  /// In en, this message translates to:
  /// **'Facsimile: {count, plural, =1{1 page} other{{count} pages}} of this chapter'**
  String facsimileHeading(int count);

  /// No description provided for @facsimilePageLabel.
  ///
  /// In en, this message translates to:
  /// **'fol. {folio}'**
  String facsimilePageLabel(String folio);

  /// No description provided for @facsimileOpenPage.
  ///
  /// In en, this message translates to:
  /// **'View folio {folio} larger'**
  String facsimileOpenPage(String folio);

  /// No description provided for @facsimileSourceLine.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String facsimileSourceLine(String source);

  /// No description provided for @facsimileLicenseLine.
  ///
  /// In en, this message translates to:
  /// **'Licence: {license}'**
  String facsimileLicenseLine(String license);

  /// No description provided for @facsimileLoadHint.
  ///
  /// In en, this message translates to:
  /// **'Pages are loaded from the museum at reduced size only as you scroll (internet needed). The rest of the app works offline.'**
  String get facsimileLoadHint;

  /// No description provided for @facsimileNoText.
  ///
  /// In en, this message translates to:
  /// **'This chapter has no text yet. The facsimile pages show the source.'**
  String get facsimileNoText;

  /// No description provided for @facsimileWorkSummary.
  ///
  /// In en, this message translates to:
  /// **'Digitised: {count, plural, =1{1 page} other{{count} pages}} · {license}'**
  String facsimileWorkSummary(int count, String license);

  /// No description provided for @facsimileWorkTitle.
  ///
  /// In en, this message translates to:
  /// **'Digital facsimile'**
  String get facsimileWorkTitle;

  /// No description provided for @attributionLicenseLink.
  ///
  /// In en, this message translates to:
  /// **'Open licence'**
  String get attributionLicenseLink;

  /// No description provided for @trainingAddNone.
  ///
  /// In en, this message translates to:
  /// **'There is nothing here yet that can be added as a training block.'**
  String get trainingAddNone;

  /// No description provided for @addWorkTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapters from “{work}”'**
  String addWorkTitle(String work);

  /// No description provided for @addMasterTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapters by “{master}”'**
  String addMasterTitle(String master);

  /// No description provided for @addWorkHint.
  ///
  /// In en, this message translates to:
  /// **'Each chapter becomes its own block with source and licence. Uncheck what you do not need:'**
  String get addWorkHint;

  /// No description provided for @addWorkConfirm.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Add 1 chapter} other{Add {count} chapters}}'**
  String addWorkConfirm(int count);

  /// No description provided for @blockRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get blockRename;

  /// No description provided for @blockRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename block'**
  String get blockRenameTitle;

  /// No description provided for @blockNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get blockNameLabel;

  /// No description provided for @entryRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get entryRename;

  /// No description provided for @entryDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get entryDelete;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutTitle;

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String aboutVersion(String version);

  /// No description provided for @aboutBuild.
  ///
  /// In en, this message translates to:
  /// **'Build {build}'**
  String aboutBuild(int build);

  /// No description provided for @aboutText.
  ///
  /// In en, this message translates to:
  /// **'Historical fencing sources, techniques and training – usable offline. Every entry shows its source and licence; AI content is marked “(AI-generated)”. Your own notes, pictures and poses stay private on this device.'**
  String get aboutText;

  /// No description provided for @aboutLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open-source licences'**
  String get aboutLicenses;

  /// No description provided for @ownExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export your own content'**
  String get ownExportTitle;

  /// No description provided for @ownExportHint.
  ///
  /// In en, this message translates to:
  /// **'Choose what goes into the file:'**
  String get ownExportHint;

  /// No description provided for @ownImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import file'**
  String get ownImportTitle;

  /// No description provided for @ownImportHint.
  ///
  /// In en, this message translates to:
  /// **'The file contains the following. Choose what to take over. Nothing is overwritten or dropped: existing notes get the text appended, pictures are added, and in doubt an entry is created twice.'**
  String get ownImportHint;

  /// No description provided for @ownPartNotes.
  ///
  /// In en, this message translates to:
  /// **'Comments and notes'**
  String get ownPartNotes;

  /// No description provided for @ownPartNotesSub.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no notes with text} =1{1 note with text} other{{count} notes with text}}'**
  String ownPartNotesSub(int count);

  /// No description provided for @ownPartImages.
  ///
  /// In en, this message translates to:
  /// **'Pictures'**
  String get ownPartImages;

  /// No description provided for @ownPartImagesSub.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no pictures} =1{1 picture} other{{count} pictures}}'**
  String ownPartImagesSub(int count);

  /// No description provided for @ownPartOwnMasters.
  ///
  /// In en, this message translates to:
  /// **'New own masters (with chapters)'**
  String get ownPartOwnMasters;

  /// No description provided for @ownPartOwnMastersSub.
  ///
  /// In en, this message translates to:
  /// **'{masters, plural, =0{no own masters} =1{1 master} other{{masters} masters}}, {chapters, plural, =1{1 chapter} other{{chapters} chapters}}'**
  String ownPartOwnMastersSub(int masters, int chapters);

  /// No description provided for @ownPartAdditions.
  ///
  /// In en, this message translates to:
  /// **'Additions to existing masters'**
  String get ownPartAdditions;

  /// No description provided for @ownPartAdditionsSub.
  ///
  /// In en, this message translates to:
  /// **'{chapters, plural, =1{1 own chapter} other{{chapters} own chapters}}, {notes, plural, =1{1 note/pictures} other{{notes} notes/pictures}} on catalog chapters and techniques'**
  String ownPartAdditionsSub(int chapters, int notes);

  /// No description provided for @exportConfirm.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get exportConfirm;

  /// No description provided for @importConfirm.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importConfirm;

  /// No description provided for @importDoneMerge.
  ///
  /// In en, this message translates to:
  /// **'Import: {added} new, {merged} added to, {duplicated} created twice, {skipped} unchanged'**
  String importDoneMerge(int added, int merged, int duplicated, int skipped);

  /// No description provided for @importImagesSkipped.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 picture could not be read and was skipped.} other{{count} pictures could not be read and were skipped.}}'**
  String importImagesSkipped(int count);

  /// No description provided for @importFileEmpty.
  ///
  /// In en, this message translates to:
  /// **'The file contains nothing to import.'**
  String get importFileEmpty;

  /// No description provided for @exportSessions.
  ///
  /// In en, this message translates to:
  /// **'Include training history ({count} sessions)'**
  String exportSessions(int count);

  /// No description provided for @exportSessionsHint.
  ///
  /// In en, this message translates to:
  /// **'When each folder was trained, with notes and durations.'**
  String get exportSessionsHint;

  /// No description provided for @importPickHint.
  ///
  /// In en, this message translates to:
  /// **'Choose what to take over. Existing folders stay unchanged – imported folders are always added as new folders.'**
  String get importPickHint;

  /// No description provided for @importLooseBlocks.
  ///
  /// In en, this message translates to:
  /// **'Single blocks ({count})'**
  String importLooseBlocks(int count);

  /// No description provided for @importImages.
  ///
  /// In en, this message translates to:
  /// **'Own images and poses ({count})'**
  String importImages(int count);

  /// No description provided for @importSessions.
  ///
  /// In en, this message translates to:
  /// **'Training history ({count} sessions)'**
  String importSessions(int count);

  /// No description provided for @poseEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'HEMA pose'**
  String get poseEditorTitle;

  /// No description provided for @poseSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get poseSave;

  /// No description provided for @poseSaved.
  ///
  /// In en, this message translates to:
  /// **'Pose saved as a private picture'**
  String get poseSaved;

  /// No description provided for @poseButton.
  ///
  /// In en, this message translates to:
  /// **'Pose'**
  String get poseButton;

  /// No description provided for @poseButtonHint.
  ///
  /// In en, this message translates to:
  /// **'Draw the stance as a 3D figure – saved as a private picture'**
  String get poseButtonHint;

  /// No description provided for @ownImagesLabel.
  ///
  /// In en, this message translates to:
  /// **'Own images (only on this device, not in the public catalog)'**
  String get ownImagesLabel;

  /// No description provided for @poseEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit pose'**
  String get poseEdit;

  /// No description provided for @importNoImagesInFile.
  ///
  /// In en, this message translates to:
  /// **'The file contains no pictures – “Include own images” was off when it was exported.'**
  String get importNoImagesInFile;

  /// No description provided for @exportPoses.
  ///
  /// In en, this message translates to:
  /// **'Include pose drawings ({count})'**
  String exportPoses(int count);

  /// No description provided for @exportPosesHint.
  ///
  /// In en, this message translates to:
  /// **'Drawings from the pose editor, not photos. Switch off if they should not be shared.'**
  String get exportPosesHint;

  /// No description provided for @topMenuTooltip.
  ///
  /// In en, this message translates to:
  /// **'More: help, tip, contact'**
  String get topMenuTooltip;

  /// No description provided for @menuHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get menuHelp;

  /// No description provided for @menuTip.
  ///
  /// In en, this message translates to:
  /// **'Support the developer'**
  String get menuTip;

  /// No description provided for @tipSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Support the developer'**
  String get tipSheetTitle;

  /// No description provided for @tipSheetBody.
  ///
  /// In en, this message translates to:
  /// **'The app is and stays free. If you like it, you can leave a voluntary tip. It does not unlock any features.'**
  String get tipSheetBody;

  /// No description provided for @tipSmall.
  ///
  /// In en, this message translates to:
  /// **'Small tip'**
  String get tipSmall;

  /// No description provided for @tipMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium tip'**
  String get tipMedium;

  /// No description provided for @tipLarge.
  ///
  /// In en, this message translates to:
  /// **'Large tip'**
  String get tipLarge;

  /// No description provided for @tipLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading options …'**
  String get tipLoading;

  /// No description provided for @tipUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Tipping is currently not available on this device. Please try again later.'**
  String get tipUnavailable;

  /// No description provided for @tipThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your support!'**
  String get tipThanks;

  /// No description provided for @tipFailed.
  ///
  /// In en, this message translates to:
  /// **'The purchase could not be completed.'**
  String get tipFailed;

  /// No description provided for @tipCanceled.
  ///
  /// In en, this message translates to:
  /// **'Purchase cancelled.'**
  String get tipCanceled;

  /// No description provided for @menuContact.
  ///
  /// In en, this message translates to:
  /// **'Contact & suggestions'**
  String get menuContact;

  /// No description provided for @linkOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'The link could not be opened.'**
  String get linkOpenFailed;

  /// No description provided for @contactNoMailApp.
  ///
  /// In en, this message translates to:
  /// **'No mail app found. Write to:'**
  String get contactNoMailApp;

  /// No description provided for @contactCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy address'**
  String get contactCopy;

  /// No description provided for @contactCopied.
  ///
  /// In en, this message translates to:
  /// **'Address copied'**
  String get contactCopied;

  /// No description provided for @contactSubject.
  ///
  /// In en, this message translates to:
  /// **'Medieval Fencing Masters – suggestion'**
  String get contactSubject;

  /// No description provided for @contactBody.
  ///
  /// In en, this message translates to:
  /// **'App version: {version} (build {build})\n\nMy suggestion:\n'**
  String contactBody(String version, int build);

  /// No description provided for @helpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help & guide'**
  String get helpTitle;

  /// No description provided for @helpIntro.
  ///
  /// In en, this message translates to:
  /// **'Short guide to Medieval Fencing Masters. Tap a section to open it. The help is stored in the app and works offline.'**
  String get helpIntro;

  /// No description provided for @helpNavTitle.
  ///
  /// In en, this message translates to:
  /// **'Navigation: books, techniques, training'**
  String get helpNavTitle;

  /// No description provided for @helpNavBody.
  ///
  /// In en, this message translates to:
  /// **'There are three areas at the bottom:\n• Books: all masters with their works and chapters.\n• Techniques: all techniques, filterable by weapon and category (e.g. cut, piece, guard) and searchable.\n• Training: your training folders and sessions.\n\nDepending on the page, the top bar offers: + (create own chapter), DE | EN (language), the magnifier (search across masters, works, chapters, techniques and passages), sync, import/export (⇅) and this menu (⋮) with help, tip and contact.'**
  String get helpNavBody;

  /// No description provided for @helpChaptersTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapters and techniques'**
  String get helpChaptersTitle;

  /// No description provided for @helpChaptersBody.
  ///
  /// In en, this message translates to:
  /// **'In “Books” tap a master, then a work and a chapter. A chapter shows the original text (transcription), a translation if available and images from the source. The ‹ › arrows at the bottom move to the previous or next chapter.\n\nA technique shows names, weapon, category, master, work, description and the book reference. “Open chapter” leads to the source. The star marks favourites.\n\nBelow chapters and techniques you can write your own notes. They stay on this device.'**
  String get helpChaptersBody;

  /// No description provided for @helpSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sources, licences and “(KI-generiert)”'**
  String get helpSourcesTitle;

  /// No description provided for @helpSourcesBody.
  ///
  /// In en, this message translates to:
  /// **'Every entry names its source and licence, e.g. Wiktenauer / HEMA Bookshelf (CC BY-SA 4.0) or archives with facsimiles. “Open source” leads to the original page, ⓘ explains what the details mean.\n\n“(KI-generiert)” marks texts or translations created with AI that have not been reviewed. The original source text is always authoritative.'**
  String get helpSourcesBody;

  /// No description provided for @helpLangTitle.
  ///
  /// In en, this message translates to:
  /// **'Switching language'**
  String get helpLangTitle;

  /// No description provided for @helpLangBody.
  ///
  /// In en, this message translates to:
  /// **'“DE | EN” in the top bar switches between German and English. The choice applies to the whole app and is remembered. Source texts appear in the language they are available in.'**
  String get helpLangBody;

  /// No description provided for @helpTrainingTitle.
  ///
  /// In en, this message translates to:
  /// **'Training: folders, blocks and sessions'**
  String get helpTrainingTitle;

  /// No description provided for @helpTrainingBody.
  ///
  /// In en, this message translates to:
  /// **'• Create a folder: in Training tap “New folder” at the bottom. Folders can contain subfolders.\n• Add a technique or chapter: on the technique or chapter page tap ⊕ (“Add to training folder”) at the top and choose a folder or create a new one.\n• Free blocks (e.g. “warm-up”) are created inside a folder.\n• ⋮ menu on folders and blocks: rename, delete, move up, move down, move (“Move to another folder …” or “Move folder …”).\n• “Start session” at the bottom of a folder guides you block by block; tick off, take notes and save progress with “End session”.\n• Imported folders are for viewing. “Adopt into my folders” turns one into your own editable folder.'**
  String get helpTrainingBody;

  /// No description provided for @helpImagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Own images and poses'**
  String get helpImagesTitle;

  /// No description provided for @helpImagesBody.
  ///
  /// In en, this message translates to:
  /// **'Training blocks and notes on techniques and chapters offer “Add image” and “Pose”.\n• Pose opens the 3D pose editor. “Save” stores the pose as a new image; a new pose is always an additional image.\n• ✎ on a pose image reopens that pose. Saving then replaces only this one image.\n• ✕ on an image deletes exactly that image immediately.\n• You can also add own images and poses to imported blocks.\n\nPrivate: own images only on this device, not in the public catalogue. In the browser you can save text notes; adding images works in the Android app.'**
  String get helpImagesBody;

  /// No description provided for @helpTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'Export and import'**
  String get helpTransferTitle;

  /// No description provided for @helpTransferBody.
  ///
  /// In en, this message translates to:
  /// **'• Own content (notes, own chapters): in “Books” tap ⇅ “Import / Export” at the top.\n• Training: in Training tap “Import” (⤓) at the top; to share folders, blocks or techniques use “Select” (☑) or the share icon.\n• On export you tick what to include. Pose drawings are always included, own photos only if “Include own images” is ticked (default: off).\n• On import an overview shows what the file contains; you choose what to take over.\n• Import never overwrites anything: existing content stays, new content is added. An existing note gets the imported text appended. Training folders are always created as new folders.'**
  String get helpTransferBody;

  /// No description provided for @helpOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline use'**
  String get helpOfflineTitle;

  /// No description provided for @helpOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'On first start the app downloads masters, books and texts to the device. Afterwards it works offline, including help and the pose editor. The app fetches new catalogue content when you tap sync while online. Archive images (facsimiles) that load only when opened need internet.'**
  String get helpOfflineBody;

  /// No description provided for @helpSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Tip and contact'**
  String get helpSupportTitle;

  /// No description provided for @helpSupportBody.
  ///
  /// In en, this message translates to:
  /// **'In the ⋮ menu in the top bar:\n• Support the developer: you can leave a voluntary tip (via Google Play or the App Store). It does not unlock any features; all app features stay free. This item appears only in the Android and iOS apps.\n• Contact & suggestions opens your mail app with a message to Kim Lorenzen; the app version is already filled in. If there is no mail app, the app shows the address to copy.'**
  String get helpSupportBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
