// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'HEMA';

  @override
  String get tabMasters => 'Bücher';

  @override
  String get tabSources => 'Techniken';

  @override
  String get tabTraining => 'Training';

  @override
  String get mastersTitle => 'Bücher';

  @override
  String get masterDetailTitle => 'Meister';

  @override
  String get worksTitle => 'Werke';

  @override
  String get workDetailTitle => 'Werk';

  @override
  String get passagesTitle => 'Passagen';

  @override
  String get techniquesTitle => 'Techniken';

  @override
  String get techniqueDetailTitle => 'Technik';

  @override
  String get trainingTitle => 'Training';

  @override
  String get newSession => 'Neue Einheit';

  @override
  String get createSession => 'Einheit anlegen';

  @override
  String get sessionTitleLabel => 'Titel';

  @override
  String get sessionNotesLabel => 'Notizen';

  @override
  String get sessionCreated => 'Einheit lokal gespeichert';

  @override
  String get emptyMasters =>
      'Noch keine Meister auf diesem Gerät. Synchronisiere, um den Katalog zu laden.';

  @override
  String get emptyWorks =>
      'Noch keine Werke auf diesem Gerät. Synchronisiere, um den Katalog zu laden.';

  @override
  String get emptyTechniques =>
      'Noch keine Techniken auf diesem Gerät. Synchronisiere, um den Katalog zu laden.';

  @override
  String get emptyPassages =>
      'Für dieses Werk sind keine Passagen gespeichert.';

  @override
  String get emptyTraining =>
      'Noch keine Trainingseinheiten. Lege eine an – sie bleiben lokal gespeichert und funktionieren offline.';

  @override
  String get emptySources => 'Keine Belegstellen für diese Technik.';

  @override
  String get filterWeapon => 'Waffe';

  @override
  String get filterCategory => 'Kategorie';

  @override
  String get filterAll => 'Alle';

  @override
  String get attributionTitle => 'Quelle und Lizenz';

  @override
  String get authorLabel => 'Urheber';

  @override
  String get licenseLabel => 'Lizenz';

  @override
  String get sourceLabel => 'Quelle';

  @override
  String get openLink => 'Link öffnen';

  @override
  String get openScan => 'Scan öffnen (extern)';

  @override
  String get scanLinksTitle => 'Digitalisate';

  @override
  String get aiGenerated => '(KI-generiert)';

  @override
  String get aiUnreviewed => '(KI-generiert)';

  @override
  String get originalName => 'Historischer Name';

  @override
  String get modernName => 'Moderner Name';

  @override
  String get descriptionLabel => 'Beschreibung';

  @override
  String get biographyLabel => 'Lebenslauf';

  @override
  String get datingLabel => 'Datierung';

  @override
  String get shelfmarkLabel => 'Signatur';

  @override
  String get folioLabel => 'Folio';

  @override
  String get roleLabel => 'Rolle';

  @override
  String get syncNow => 'Synchronisieren';

  @override
  String get syncInProgress => 'Synchronisiere …';

  @override
  String syncUpToDate(int version) {
    return 'Katalog ist aktuell (Version $version)';
  }

  @override
  String syncDone(int rows, int version) {
    return '$rows Datensätze synchronisiert (Version $version)';
  }

  @override
  String get syncFailed => 'Synchronisation fehlgeschlagen';

  @override
  String get syncOfflineHint =>
      'Keine Verbindung. Zeige den letzten lokalen Stand.';

  @override
  String get configMissing =>
      'Supabase ist nicht konfiguriert. Übergib --dart-define-from-file=env.json oder setze SUPABASE_URL und SUPABASE_ANON_KEY.';

  @override
  String get authPlaceholder =>
      'Die Anmeldung folgt in einem späteren Schritt. Trainingseinheiten werden auf diesem Gerät gespeichert.';

  @override
  String get authSignedOut => 'Nicht angemeldet';

  @override
  String yearsLabel(String birth, String death) {
    return '$birth–$death';
  }

  @override
  String get primaryExemplar => 'Primär';

  @override
  String get searchHint => 'Suchen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get offlineBadge => 'Offline';

  @override
  String get localOnly => 'Nur lokal gespeichert';

  @override
  String get worksSection => 'Werke';

  @override
  String get techniquesSection => 'Techniken';

  @override
  String get seeAll => 'Alle anzeigen';

  @override
  String get seeAllTechniques => 'Alle Techniken anzeigen';

  @override
  String get categoryHau => 'Hau';

  @override
  String get categoryStueck => 'Stück';

  @override
  String get categoryLeger => 'Leger / Hut';

  @override
  String get categoryVersetzen => 'Versetzen';

  @override
  String get categoryBruch => 'Bruch';

  @override
  String get categoryStich => 'Stich';

  @override
  String get categoryHandarbeit => 'Handarbeit';

  @override
  String get categoryOther => 'Sonstiges';

  @override
  String get roleDefinition => 'Definition';

  @override
  String get roleApplication => 'Anwendung';

  @override
  String get roleMention => 'Erwähnung';

  @override
  String get citationsTitle => 'Belegstellen';

  @override
  String get accountTitle => 'Konto';

  @override
  String get login => 'Anmelden';

  @override
  String get register => 'Registrieren';

  @override
  String get logout => 'Abmelden';

  @override
  String get magicLink => 'Magic Link';

  @override
  String get sendMagicLink => 'Magic Link senden';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get sendResetEmail => 'Zurücksetzen-E-Mail senden';

  @override
  String get emailLabel => 'E-Mail';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get passwordConfirmLabel => 'Passwort bestätigen';

  @override
  String get passwordMismatch => 'Die Passwörter stimmen nicht überein.';

  @override
  String get newPasswordLabel => 'Neues Passwort wählen';

  @override
  String get savePassword => 'Passwort speichern';

  @override
  String get passwordUpdated => 'Passwort aktualisiert.';

  @override
  String get loginSuccess => 'Angemeldet.';

  @override
  String get registerSuccess =>
      'Konto angelegt. Falls eine Bestätigung nötig ist, prüfe dein Postfach.';

  @override
  String get magicLinkSent =>
      'Wenn die Adresse gültig ist, ist ein Anmeldelink unterwegs.';

  @override
  String get resetEmailSent =>
      'Wenn die Adresse gültig ist, ist ein Reset-Link unterwegs.';

  @override
  String get authSignedIn =>
      'Angemeldet. Trainingseinheiten können in die Cloud synchronisiert werden.';

  @override
  String get authOfflineHint =>
      'Ohne Konto funktioniert die App weiter offline. Einheiten bleiben auf diesem Gerät, bis du dich anmeldest.';

  @override
  String get trainingSyncInProgress => 'Synchronisiere Trainingseinheiten …';

  @override
  String get trainingSyncFailed => 'Training-Sync fehlgeschlagen';

  @override
  String trainingSyncDone(int uploaded, int downloaded) {
    return 'Training-Sync: $uploaded hochgeladen, $downloaded heruntergeladen';
  }

  @override
  String get searchHintFull =>
      'Meister, Werke, Kapitel, Techniken und Passagen suchen';

  @override
  String get searchEmptyPrompt =>
      'Suche in Meistern, Werken, Kapiteln, Techniken und Passagen. Vorsilben und historische Schreibweisen (Hau/Hauw, u/v) werden berücksichtigt.';

  @override
  String searchNoResults(String query) {
    return 'Keine Treffer für „$query“.';
  }

  @override
  String get searchTitle => 'Suche';

  @override
  String get chaptersTitle => 'Kapitel';

  @override
  String get chapterDetailTitle => 'Kapitel';

  @override
  String get emptyChapters =>
      'Für dieses Werk sind noch keine Kapitel hinterlegt.';

  @override
  String get proposedChapterBadge => 'Vorgeschlagen';

  @override
  String get historicalSourceTitle => 'Historische Quelle';

  @override
  String get transcriptionTitle => 'Originaltext (Transkription)';

  @override
  String get translationTitle => 'Moderne Übersetzung';

  @override
  String get translationPending => 'Übersetzung folgt';

  @override
  String get openArchiveScan => 'Scan im Archiv öffnen';

  @override
  String get trainingComingSoon =>
      'Training folgt in einem späteren Schritt. Der Katalog der Meister und Quellen steht bereits zur Verfügung.';

  @override
  String get subchaptersTitle => 'Unterkapitel';

  @override
  String get languageToggle => 'Sprache';

  @override
  String get mastersSection => 'Meister';

  @override
  String get chaptersSection => 'Kapitel';

  @override
  String get attrWhatDoesItMean => 'Was bedeutet das?';

  @override
  String get attrInfoBody =>
      'Diese Hinweise sagen, woher ein Text oder Bild stammt und was du damit tun darfst.\n\nGemeinfrei heißt: Das Werk ist nicht mehr urheberrechtlich geschützt und darf frei genutzt werden.\n\nMit Namensnennung (z. B. CC BY 4.0) heißt: Du darfst den Text nutzen, musst aber die angegebene Person oder Quelle nennen.\n\nWeitergabe unter gleichen Bedingungen (CC BY-SA) heißt zusätzlich, dass Bearbeitungen unter derselben Lizenz stehen müssen.\n\nEin Link führt zur Lizenz und zur originalen Quelle.';

  @override
  String get attrOpenLicense => 'Lizenztext öffnen';

  @override
  String get attrOpenSource => 'Quelle öffnen';

  @override
  String attrPlainTranscriptionBy(
    String author,
    String source,
    String license,
  ) {
    return 'Text: Transkription von $author ($source), frei nutzbar mit Namensnennung ($license)';
  }

  @override
  String attrPlainTranscriptionShareAlike(
    String author,
    String source,
    String license,
  ) {
    return 'Text: Angaben von $author ($source), frei nutzbar mit Namensnennung und Weitergabe unter gleichen Bedingungen ($license)';
  }

  @override
  String attrPlainTranscriptionPublicDomain(
    String author,
    String source,
    String license,
  ) {
    return 'Text: Transkription von $author ($source), gemeinfrei ($license)';
  }

  @override
  String attrPlainImagePublicDomain(String archive) {
    return 'Bild: Scan der $archive, gemeinfrei';
  }

  @override
  String attrPlainImagePublicDomainLicense(String archive, String license) {
    return 'Bild: Scan der $archive, gemeinfrei ($license)';
  }

  @override
  String get attrPlainEditorialTranslation =>
      'Übersetzung: modern formuliert, KI-generiert und ungeprüft; keine historische Quelle.';

  @override
  String attrPlainGeneric(
    String kind,
    String author,
    String source,
    String license,
  ) {
    return '$kind: $author ($source), Lizenz $license';
  }

  @override
  String figureLabel(String letter) {
    return 'Figur $letter';
  }

  @override
  String get imageAssignmentUncertain => 'Zuordnung unsicher';

  @override
  String get imageAiGenerated => '(KI-generiert)';

  @override
  String get wiktenauerImageTitle => 'Bild: Wiktenauer';

  @override
  String wiktenauerLibrary(String library) {
    return 'Bibliothek: $library';
  }

  @override
  String wiktenauerLicense(String license) {
    return 'Lizenz laut Wiktenauer: $license';
  }

  @override
  String get wiktenauerPageLink => 'Wiktenauer-Seite';

  @override
  String get wiktenauerFileLink => 'Datei-Seite (File:)';

  @override
  String get wiktenauerAiNote =>
      'Zuordnung zur Stelle regelbasiert ermittelt, nicht geprüft.';

  @override
  String wiktenauerFolio(String folio) {
    return 'Fol. $folio';
  }

  @override
  String get imageLoadError => 'Bild konnte nicht geladen werden.';

  @override
  String get imageOpenFullscreen => 'Bild vergrößern';

  @override
  String get closeAction => 'Schließen';

  @override
  String get tabTechnics => 'Techniken';

  @override
  String get personalNotes => 'Eigene Notizen';

  @override
  String get notesHint =>
      'Schreibe eigene Notizen. Sie bleiben auf diesem Gerät und werden beim Katalog-Sync nicht überschrieben.';

  @override
  String get addNoteImage => 'Bild hinzufügen';

  @override
  String get noteImageFromGallery => 'Aus der Galerie wählen';

  @override
  String get noteImageFromCamera => 'Foto aufnehmen';

  @override
  String get noteImagesWebHint =>
      'Im Browser kannst du Textnotizen schreiben und speichern. Bilder hinzufügen geht in der Android-App.';

  @override
  String get deleteNoteImage => 'Bild entfernen';

  @override
  String get notesSavedLocally => 'Auf diesem Gerät gespeichert';

  @override
  String get openChapter => 'Kapitel öffnen';

  @override
  String get bookLocation => 'Buchstelle';

  @override
  String get ownSourceBadge => 'Eigene Quelle';

  @override
  String get ownSourceAttribution =>
      'Quelle: Eigene Quelle (Nutzer) – von dir erfasst, nur lokal auf diesem Gerät gespeichert.';

  @override
  String get ownSourcesSection => 'Eigene Kapitel';

  @override
  String get addOwnChapter => 'Eigenes Kapitel anlegen';

  @override
  String get newOwnChapterTitle => 'Neues eigenes Kapitel';

  @override
  String get editOwnChapterTitle => 'Eigenes Kapitel bearbeiten';

  @override
  String get editAction => 'Bearbeiten';

  @override
  String get deleteAction => 'Löschen';

  @override
  String get renameAction => 'Umbenennen';

  @override
  String get ownMasterField => 'Meister';

  @override
  String get newMasterOption => 'Neuer Meister …';

  @override
  String get newMasterNameField => 'Name des neuen Meisters';

  @override
  String get parentChapterField => 'Elternkapitel (optional)';

  @override
  String get noParentOption => 'Keins (oberste Ebene)';

  @override
  String get chapterTitleField => 'Kapiteltitel';

  @override
  String get originalTextField => 'Originaltext';

  @override
  String get transcriptionField => 'Transkription';

  @override
  String get translationField => 'Moderne Übersetzung / Interpretation';

  @override
  String get imagesField => 'Bilder';

  @override
  String get requiredField => 'Pflichtfeld';

  @override
  String get originalTextTitle => 'Originaltext';

  @override
  String get deleteOwnChapterConfirm =>
      'Dieses eigene Kapitel samt Bildern und Notizen löschen? Unterkapitel rücken eine Ebene nach oben.';

  @override
  String get deleteOwnMasterConfirm =>
      'Diesen eigenen Meister und alle seine eigenen Kapitel löschen?';

  @override
  String get ownChapterSaved => 'Eigenes Kapitel gespeichert';

  @override
  String get ownChapterDeleted => 'Eigenes Kapitel gelöscht';

  @override
  String get exportOwnSources => 'Eigene Kapitel exportieren (JSON)';

  @override
  String get shareOwnSources => 'Eigene Kapitel teilen (JSON)';

  @override
  String get importOwnSources => 'Eigene Kapitel importieren (JSON)';

  @override
  String get nothingToExport =>
      'Noch keine eigenen Meister, Kapitel oder Notizen vorhanden.';

  @override
  String exportDone(int masters, int chapters) {
    return 'Export erstellt: $masters Meister, $chapters Kapitel';
  }

  @override
  String importDone(int added, int updated, int skipped) {
    return 'Import: $added neu, $updated aktualisiert, $skipped übersprungen';
  }

  @override
  String importFailed(String error) {
    return 'Import fehlgeschlagen: $error';
  }

  @override
  String get moreActions => 'Weitere Aktionen';

  @override
  String get emptyOwnChapter => 'Noch kein Text erfasst.';

  @override
  String get catalogLoading => 'Katalog wird geladen …';

  @override
  String catalogLoadingProgress(int done, int total) {
    return 'Katalog wird geladen … $done/$total';
  }

  @override
  String get catalogLoadingHint =>
      'Beim ersten Start werden Meister, Bücher und Texte auf dieses Gerät geladen. Danach funktioniert die App auch offline.';

  @override
  String get favoriteAdd => 'Als Favorit markieren';

  @override
  String get favoriteRemove => 'Favorit entfernen';

  @override
  String get favoritesSection => 'Favoriten';

  @override
  String get importExportTitle => 'Importieren / Exportieren';

  @override
  String get importAction => 'Importieren (JSON)';

  @override
  String get importActionHint =>
      'Eigene Meister, Kapitel und Notizen aus einer Datei übernehmen. Doppelte Einträge werden erkannt und übersprungen.';

  @override
  String get exportAction => 'Exportieren (JSON)';

  @override
  String get exportActionHint =>
      'Eigene Meister, Kapitel sowie Kapitel- und Techniknotizen als Datei sichern.';

  @override
  String get shareAction => 'Teilen (JSON)';

  @override
  String get dataSection => 'Daten';

  @override
  String exportDoneNotes(int masters, int chapters, int notes) {
    return 'Export erstellt: $masters Meister, $chapters Kapitel, $notes Notizen';
  }

  @override
  String get unchapteredPassagesTitle => 'Texte ohne Kapitel';

  @override
  String unchapteredPassagesCount(int count) {
    return '$count Passagen';
  }
}
