// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Medieval Fencing Masters';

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
  String techniqueGroupHits(int count) {
    return '$count Treffer';
  }

  @override
  String folioShort(String folio) {
    return 'Bl. $folio';
  }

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

  @override
  String get foldersTitle => 'Trainingsordner';

  @override
  String get foldersEmpty =>
      'Noch keine Trainingsordner. Lege einen Ordner an oder füge über das Plus an einer Technik einen Block hinzu.';

  @override
  String get folderNew => 'Neuer Ordner';

  @override
  String get folderNameLabel => 'Name des Ordners';

  @override
  String get folderRename => 'Umbenennen';

  @override
  String get folderDelete => 'Ordner löschen';

  @override
  String folderDeleteConfirm(String name) {
    return '„$name“ mit allen Blöcken löschen? Katalog, Favoriten und Fortschritt bleiben erhalten.';
  }

  @override
  String folderBlockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Blöcke',
      one: '1 Block',
      zero: 'Keine Blöcke',
    );
    return '$_temp0';
  }

  @override
  String get folderImportedBadge => 'Importiert';

  @override
  String folderImportedFrom(String from, String date) {
    return 'Importiert von $from am $date';
  }

  @override
  String get folderImportedReadOnly =>
      'Ansicht zum Nachschauen. Reihenfolge und Blöcke kannst du erst nach „Übernehmen in meine Ordner“ ändern.';

  @override
  String get folderAdopt => 'Übernehmen in meine Ordner';

  @override
  String folderAdopted(String name) {
    return 'Als eigener Ordner „$name“ übernommen';
  }

  @override
  String get folderEmptyBlocks =>
      'Dieser Ordner hat noch keine Blöcke. Füge über das Plus an einer Technik oder einem Kapitel Blöcke hinzu oder lege einen freien Block an.';

  @override
  String get blockFreeAdd => 'Freier Block';

  @override
  String get blockFreeLabel => 'Ohne Technik';

  @override
  String get blockPlaceholderLabel => 'Nicht im Katalog';

  @override
  String get blockPlaceholderHint =>
      'Diese Technik fehlt in deinem lokalen Katalog. Name und Quelle stammen aus der importierten Datei.';

  @override
  String get blockNoteLabel => 'Notiz zum Block';

  @override
  String get blockNoteHint =>
      'Nur für diesen Block, z. B. Tempo oder Partnerübung';

  @override
  String get blockDelete => 'Block entfernen';

  @override
  String get blockDeleteConfirm =>
      'Nur diesen Block entfernen? Die Technik bleibt im Katalog und in anderen Blöcken.';

  @override
  String get blockDeleted => 'Block entfernt';

  @override
  String get blockDetailTitle => 'Block';

  @override
  String get blockOwnImages =>
      'Eigene Bilder (nur auf diesem Gerät, nicht im öffentlichen Katalog)';

  @override
  String get blockAddImage => 'Bild hinzufügen';

  @override
  String get blockOpenTechnique => 'Technik öffnen';

  @override
  String get blockMove => 'Ziehen zum Umsortieren';

  @override
  String get addToFolder => 'Zu Trainingsordner hinzufügen';

  @override
  String get addToFolderTitle => 'In welchen Ordner?';

  @override
  String addedToFolder(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Blöcke',
      one: '1 Block',
    );
    return '$_temp0 zu „$name“ hinzugefügt';
  }

  @override
  String get addedToFolderOpen => 'Öffnen';

  @override
  String chapterAddTitle(String chapter) {
    return 'Techniken aus „$chapter“';
  }

  @override
  String get chapterAddHint =>
      'Jede Technik wird ein eigener Block. Abwählen, was du nicht brauchst.';

  @override
  String get chapterAddNone =>
      'In diesem Kapitel sind keine Techniken verknüpft.';

  @override
  String chapterAddConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Techniken hinzufügen',
      one: '1 Technik hinzufügen',
    );
    return '$_temp0';
  }

  @override
  String get sortOnce => 'Einmalig sortieren';

  @override
  String get sortByName => 'Nach Name';

  @override
  String get sortByMaster => 'Nach Meister';

  @override
  String get sortConfirm =>
      'Blöcke jetzt einmalig sortieren? Deine gespeicherte Reihenfolge wird dabei überschrieben. Freie Blöcke kommen ans Ende.';

  @override
  String get sessionStart => 'Session starten';

  @override
  String get sessionTitle => 'Session';

  @override
  String get sessionDone => 'Erledigt';

  @override
  String get sessionFinish => 'Session beenden';

  @override
  String sessionFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Techniken',
      one: '1 Technik',
    );
    return 'Session beendet. Fortschritt für $_temp0 gespeichert.';
  }

  @override
  String sessionProgressLine(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count× trainiert, zuletzt $date',
      one: '1× trainiert, zuletzt $date',
      zero: 'Noch nicht trainiert',
    );
    return '$_temp0';
  }

  @override
  String sessionStep(int index, int total) {
    return 'Block $index von $total';
  }

  @override
  String get recentSessions => 'Letzte Sessions';

  @override
  String get selectMode => 'Auswählen';

  @override
  String selectionCount(int count) {
    return '$count ausgewählt';
  }

  @override
  String get selectionClear => 'Auswahl aufheben';

  @override
  String get exportSelection => 'Exportieren';

  @override
  String get shareThis => 'Teilen';

  @override
  String get trainingImport => 'Importieren';

  @override
  String get exportConfirmTitle => 'Training exportieren';

  @override
  String exportConfirmSummary(int folders, int blocks, int techniques) {
    String _temp0 = intl.Intl.pluralLogic(
      blocks,
      locale: localeName,
      other: '$blocks Blöcke',
      one: '1 Block',
    );
    String _temp1 = intl.Intl.pluralLogic(
      techniques,
      locale: localeName,
      other: '$techniques Techniken',
      one: '1 Technik',
    );
    return '$folders Ordner · $_temp0 · $_temp1';
  }

  @override
  String get exportAttributionNote =>
      'Jeder Technikbezug enthält ID, Name, Meister, Kapitel, Quelle, Lizenz und Sprache. Katalogtexte werden nicht eingebettet, sondern beim Empfänger über die ID aufgelöst.';

  @override
  String get exportScansNote => 'Archiv-Scans kommen nicht in die Datei.';

  @override
  String exportUserImages(int count) {
    return 'Eigene Bilder mitsenden ($count)';
  }

  @override
  String get exportUserImagesHint =>
      'Standard aus. Fotos können Hallen, Gesichter oder Dritte zeigen.';

  @override
  String get exportExcludedTitle =>
      'Nicht exportiert (Attribution unvollständig):';

  @override
  String exportExcludedItem(String name, String fields) {
    return '$name: fehlt $fields';
  }

  @override
  String get exportSenderLabel => 'Absender (optional, erscheint beim Import)';

  @override
  String get exportNothing => 'Nichts zu exportieren.';

  @override
  String get exportShareAction => 'Teilen';

  @override
  String get exportSaveAction => 'Datei speichern';

  @override
  String get importLooseTarget => 'Einzelne Techniken und Blöcke ablegen in';

  @override
  String importLooseNewFolder(String name) {
    return 'Neuer Ordner „$name“';
  }

  @override
  String importLooseFolderName(String date) {
    return 'Import vom $date';
  }

  @override
  String get importPreviewTitle => 'Training importieren';

  @override
  String importPreviewSummary(int folders, int loose, String from) {
    return '$folders Ordner und $loose einzelne Einträge aus „$from“';
  }

  @override
  String get importPreviewHint =>
      'Importierte Ordner erscheinen als neue, gekennzeichnete Ordner zum Nachschauen. Bestehende Ordner werden nicht verändert.';

  @override
  String importDoneTraining(int blocks, int placeholders) {
    String _temp0 = intl.Intl.pluralLogic(
      blocks,
      locale: localeName,
      other: '$blocks Blöcke',
      one: '1 Block',
    );
    return 'Importiert: $_temp0, davon $placeholders Platzhalter';
  }

  @override
  String importRejected(String reason) {
    return 'Datei abgelehnt: $reason';
  }

  @override
  String get importReasonNotJson => 'keine lesbare JSON-Datei';

  @override
  String get importReasonWrongFormat =>
      'keine HEMA-Trainingsdatei und keine Datei eigener Quellen';

  @override
  String get importReasonNewer =>
      'die Datei stammt aus einer neueren App-Version';

  @override
  String importReasonInvalid(String detail) {
    return 'Inhalt unvollständig oder beschädigt ($detail)';
  }

  @override
  String get importAction2 => 'Importieren';

  @override
  String get attributionMissing => 'Quelle oder Lizenz fehlt';

  @override
  String licenseLine(String source, String license) {
    return 'Quelle: $source · Lizenz: $license';
  }

  @override
  String get progressOnTechnique => 'Fortschritt';

  @override
  String get aiGeneratedShort => 'KI-generiert';

  @override
  String trainingExportDone(int blocks, int techniques) {
    String _temp0 = intl.Intl.pluralLogic(
      blocks,
      locale: localeName,
      other: '$blocks Blöcke',
      one: '1 Block',
    );
    String _temp1 = intl.Intl.pluralLogic(
      techniques,
      locale: localeName,
      other: '$techniques Techniken',
      one: '1 Technik',
    );
    return 'Exportiert: $_temp0, $_temp1';
  }

  @override
  String chapterEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '1 Eintrag',
    );
    return '$_temp0';
  }

  @override
  String get chapterAddPassagesHint =>
      'Mit diesem Kapitel sind keine Techniken verknüpft. Diese Seiten/Abschnitte werden als einzelne Blöcke übernommen (abwählbar):';

  @override
  String get addPassageToFolder => 'Seite in Trainingsordner legen';

  @override
  String get readerPrevious => 'Vorherige Seite';

  @override
  String get readerNext => 'Nächste Seite';

  @override
  String get readerJumpList => 'Seiten dieser Gruppe';

  @override
  String readerStartAt(String label) {
    return 'Lesen ab $label';
  }

  @override
  String get blockPassageKind => 'Seite/Abschnitt';

  @override
  String get blockOpenPage => 'Seite im Reader öffnen';

  @override
  String get blockPassageMissing =>
      'Diese Seite ist nicht im lokalen Katalog. Gespeichert sind nur Name, Quelle und Lizenz.';

  @override
  String chapterAddPassagesTitle(String title) {
    return 'Seiten aus „$title“';
  }

  @override
  String chapterAddPassagesConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seiten hinzufügen',
      one: '1 Seite hinzufügen',
    );
    return '$_temp0';
  }

  @override
  String get folderNewSub => 'Neuer Unterordner';

  @override
  String get folderRenameTitle => 'Ordner umbenennen';

  @override
  String get folderMove => 'Ordner verschieben …';

  @override
  String get folderMoveTitle => 'Ordner verschieben nach';

  @override
  String get folderMoveTop => 'Oberste Ebene';

  @override
  String get folderMovedDone => 'Ordner verschoben';

  @override
  String folderDeleteNonEmpty(String name, int blocks, int subs, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      blocks,
      locale: localeName,
      other: '$blocks Blöcke',
      one: '1 Block',
      zero: 'keine Blöcke',
    );
    String _temp1 = intl.Intl.pluralLogic(
      subs,
      locale: localeName,
      other: '$subs Unterordner',
      one: '1 Unterordner',
      zero: 'keine Unterordner',
    );
    String _temp2 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total Blöcke',
      one: '1 Block',
      zero: '0 Blöcke',
    );
    return '„$name“ enthält $_temp0 und $_temp1 (zusammen $_temp2). Was soll damit passieren? Katalog, Favoriten und Fortschritt bleiben.';
  }

  @override
  String get folderDeleteAll => 'Alles löschen';

  @override
  String folderDeleteMoveToParent(String parent) {
    return 'Inhalt nach „$parent“ verschieben';
  }

  @override
  String get folderDeleteMoveTo => 'Inhalt verschieben nach …';

  @override
  String get folderDeleteMoveUp => 'Unterordner nach oben holen';

  @override
  String get folderDeleteTargetTitle => 'Blöcke verschieben nach';

  @override
  String get folderDeletedDone => 'Ordner gelöscht';

  @override
  String get folderDeletedMoved => 'Ordner gelöscht, Inhalt verschoben';

  @override
  String get folderNoTarget =>
      'Kein anderer Ordner vorhanden. Lege zuerst einen Zielordner an.';

  @override
  String get folderSubfolders => 'Unterordner';

  @override
  String get folderFromSubfolders => 'Aus Unterordnern';

  @override
  String get folderBlocksHere => 'In diesem Ordner';

  @override
  String get folderOpenGroup => 'Ordner öffnen';

  @override
  String get foldersViewFolders => 'Ordner';

  @override
  String get foldersViewAll => 'Alle Blöcke';

  @override
  String get foldersAllEmpty => 'Noch keine Blöcke in deinen Ordnern.';

  @override
  String folderCountTotal(int own, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      own,
      locale: localeName,
      other: '$own Blöcke',
      one: '1 Block',
      zero: 'Keine Blöcke',
    );
    return '$_temp0 · $total insgesamt';
  }

  @override
  String folderSubfolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Unterordner',
      one: '1 Unterordner',
    );
    return '$_temp0';
  }

  @override
  String get blockMoveUp => 'Nach oben';

  @override
  String get blockMoveDown => 'Nach unten';

  @override
  String get blockMoveToFolder => 'In anderen Ordner verschieben …';

  @override
  String get blockMoveTitle => 'Block verschieben nach';

  @override
  String blockMovedTo(String name) {
    return 'Verschoben nach „$name“';
  }

  @override
  String get blockReorderHint =>
      'Zum Sortieren am Griff ziehen oder den Block lange gedrückt halten.';

  @override
  String folderDeleteNonEmptyFlat(String name, int blocks) {
    String _temp0 = intl.Intl.pluralLogic(
      blocks,
      locale: localeName,
      other: '$blocks Blöcke',
      one: '1 Block',
    );
    return '„$name“ enthält $_temp0. Was soll damit passieren? Katalog, Favoriten und Fortschritt bleiben.';
  }

  @override
  String facsimileHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seiten',
      one: '1 Seite',
    );
    return 'Faksimile: $_temp0 dieses Kapitels';
  }

  @override
  String facsimilePageLabel(String folio) {
    return 'Bl. $folio';
  }

  @override
  String facsimileOpenPage(String folio) {
    return 'Blatt $folio vergrößern';
  }

  @override
  String facsimileSourceLine(String source) {
    return 'Quelle: $source';
  }

  @override
  String facsimileLicenseLine(String license) {
    return 'Lizenz: $license';
  }

  @override
  String get facsimileLoadHint =>
      'Die Seiten werden erst beim Blättern in reduzierter Größe vom Museum geladen (Internet nötig). Der Rest der App funktioniert offline.';

  @override
  String get facsimileNoText =>
      'Zu diesem Kapitel gibt es noch keinen Text. Die Faksimile-Seiten zeigen die Quelle.';

  @override
  String facsimileWorkSummary(int count, String license) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seiten',
      one: '1 Seite',
    );
    return 'Digitalisat: $_temp0 · $license';
  }

  @override
  String get facsimileWorkTitle => 'Digitalisat';

  @override
  String get attributionLicenseLink => 'Lizenz öffnen';

  @override
  String get trainingAddNone =>
      'Hier gibt es noch nichts, was sich als Trainingsblock hinzufügen lässt.';

  @override
  String addWorkTitle(String work) {
    return 'Kapitel aus „$work“';
  }

  @override
  String addMasterTitle(String master) {
    return 'Kapitel von „$master“';
  }

  @override
  String get addWorkHint =>
      'Jedes Kapitel wird ein eigener Block mit Quelle und Lizenz. Abwählen, was du nicht brauchst:';

  @override
  String addWorkConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kapitel hinzufügen',
      one: '1 Kapitel hinzufügen',
    );
    return '$_temp0';
  }

  @override
  String get blockRename => 'Umbenennen';

  @override
  String get blockRenameTitle => 'Block umbenennen';

  @override
  String get blockNameLabel => 'Name';

  @override
  String get entryRename => 'Umbenennen';

  @override
  String get entryDelete => 'Löschen';

  @override
  String get aboutTitle => 'Über die App';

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
      'Historische Fechtquellen, Techniken und Training – offline nutzbar. Jeder Eintrag zeigt Quelle und Lizenz; KI-Inhalte sind als „(KI-generiert)“ gekennzeichnet. Eigene Notizen, Bilder und Posen bleiben privat auf diesem Gerät.';

  @override
  String get aboutLicenses => 'Open-Source-Lizenzen';

  @override
  String get ownExportTitle => 'Eigene Inhalte exportieren';

  @override
  String get ownExportHint => 'Wähle, was in die Datei soll:';

  @override
  String get ownImportTitle => 'Datei importieren';

  @override
  String get ownImportHint =>
      'Die Datei enthält das hier. Wähle, was übernommen wird. Es wird nichts überschrieben oder verworfen: Vorhandene Notizen bekommen den Text angehängt, Bilder kommen dazu, im Zweifel wird ein Eintrag doppelt angelegt.';

  @override
  String get ownPartNotes => 'Kommentare und Notizen';

  @override
  String ownPartNotesSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Notizen mit Text',
      one: '1 Notiz mit Text',
      zero: 'keine Notizen mit Text',
    );
    return '$_temp0';
  }

  @override
  String get ownPartImages => 'Bilder';

  @override
  String ownPartImagesSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bilder',
      one: '1 Bild',
      zero: 'keine Bilder',
    );
    return '$_temp0';
  }

  @override
  String get ownPartOwnMasters => 'Neue eigene Meister (mit Kapiteln)';

  @override
  String ownPartOwnMastersSub(int masters, int chapters) {
    String _temp0 = intl.Intl.pluralLogic(
      masters,
      locale: localeName,
      other: '$masters Meister',
      one: '1 Meister',
      zero: 'keine eigenen Meister',
    );
    String _temp1 = intl.Intl.pluralLogic(
      chapters,
      locale: localeName,
      other: '$chapters Kapitel',
      one: '1 Kapitel',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get ownPartAdditions => 'Ergänzungen zu vorhandenen Meistern';

  @override
  String ownPartAdditionsSub(int chapters, int notes) {
    String _temp0 = intl.Intl.pluralLogic(
      chapters,
      locale: localeName,
      other: '$chapters eigene Kapitel',
      one: '1 eigenes Kapitel',
    );
    String _temp1 = intl.Intl.pluralLogic(
      notes,
      locale: localeName,
      other: '$notes Notizen/Bilder',
      one: '1 Notiz/Bilder',
    );
    return '$_temp0, $_temp1 an Katalog-Kapiteln und -Techniken';
  }

  @override
  String get exportConfirm => 'Exportieren';

  @override
  String get importConfirm => 'Importieren';

  @override
  String importDoneMerge(int added, int merged, int duplicated, int skipped) {
    return 'Import: $added neu, $merged ergänzt, $duplicated doppelt angelegt, $skipped unverändert';
  }

  @override
  String importImagesSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Bilder konnten nicht gelesen werden und wurden übersprungen.',
      one: '1 Bild konnte nicht gelesen werden und wurde übersprungen.',
    );
    return '$_temp0';
  }

  @override
  String get importFileEmpty => 'Die Datei enthält nichts zum Importieren.';

  @override
  String exportSessions(int count) {
    return 'Trainingsverlauf mitgeben ($count Sessions)';
  }

  @override
  String get exportSessionsHint =>
      'Wann welcher Ordner trainiert wurde, mit Notizen und Dauer.';

  @override
  String get importPickHint =>
      'Wähle aus, was übernommen wird. Bestehende Ordner bleiben unverändert – Importiertes kommt immer als neuer Ordner dazu.';

  @override
  String importLooseBlocks(int count) {
    return 'Einzelne Blöcke ($count)';
  }

  @override
  String importImages(int count) {
    return 'Eigene Bilder und Posen ($count)';
  }

  @override
  String importSessions(int count) {
    return 'Trainingsverlauf ($count Sessions)';
  }

  @override
  String get poseEditorTitle => 'HEMA-Pose';

  @override
  String get poseSave => 'Speichern';

  @override
  String get poseSaved => 'Pose als privates Bild gespeichert';

  @override
  String get poseButton => 'Pose';

  @override
  String get poseButtonHint =>
      'Stellung als 3D-Figur zeichnen – wird als privates Bild gespeichert';

  @override
  String get ownImagesLabel =>
      'Eigene Bilder (nur auf diesem Gerät, nicht im öffentlichen Katalog)';

  @override
  String get poseEdit => 'Pose bearbeiten';

  @override
  String get importNoImagesInFile =>
      'Die Datei enthält keine Bilder – beim Export war „Eigene Bilder mitsenden“ aus.';

  @override
  String exportPoses(int count) {
    return 'Posen-Zeichnungen mitsenden ($count)';
  }

  @override
  String get exportPosesHint =>
      'Zeichnungen aus dem Posen-Editor, keine Fotos. Ausschalten, wenn sie nicht weitergegeben werden sollen.';

  @override
  String get topMenuTooltip => 'Mehr: Hilfe, Trinkgeld, Kontakt';

  @override
  String get menuHelp => 'Hilfe';

  @override
  String get menuTip => 'Entwickler unterstützen';

  @override
  String get tipSheetTitle => 'Entwickler unterstützen';

  @override
  String get tipSheetBody =>
      'Die App ist und bleibt kostenlos. Wenn sie dir gefällt, kannst du freiwillig ein Trinkgeld geben. Es schaltet keine Funktionen frei.';

  @override
  String get tipSmall => 'Kleines Trinkgeld';

  @override
  String get tipMedium => 'Mittleres Trinkgeld';

  @override
  String get tipLarge => 'Großes Trinkgeld';

  @override
  String get tipLoading => 'Angebote werden geladen …';

  @override
  String get tipUnavailable =>
      'Trinkgeld ist auf diesem Gerät gerade nicht verfügbar. Bitte versuche es später noch einmal.';

  @override
  String get tipThanks => 'Vielen Dank für deine Unterstützung!';

  @override
  String get tipFailed => 'Der Kauf konnte nicht abgeschlossen werden.';

  @override
  String get tipCanceled => 'Kauf abgebrochen.';

  @override
  String get menuContact => 'Kontakt & Anregungen';

  @override
  String get linkOpenFailed => 'Der Link konnte nicht geöffnet werden.';

  @override
  String get contactNoMailApp => 'Keine Mail-App gefunden. Schreib an:';

  @override
  String get contactCopy => 'Adresse kopieren';

  @override
  String get contactCopied => 'Adresse kopiert';

  @override
  String get contactSubject => 'Medieval Fencing Masters – Anregung';

  @override
  String contactBody(String version, int build) {
    return 'App-Version: $version (Build $build)\n\nMeine Anregung:\n';
  }

  @override
  String get helpTitle => 'Hilfe & Anleitung';

  @override
  String get helpIntro =>
      'Kurze Anleitung zu Medieval Fencing Masters. Tippe auf einen Abschnitt, um ihn zu öffnen. Die Hilfe ist in der App gespeichert und funktioniert offline.';

  @override
  String get helpNavTitle => 'Navigation: Bücher, Techniken, Training';

  @override
  String get helpNavBody =>
      'Unten gibt es drei Bereiche:\n• Bücher: alle Meister mit ihren Werken und Kapiteln.\n• Techniken: alle Techniken, filterbar nach Waffe und Kategorie (z. B. Hau, Stück, Leger / Hut) und durchsuchbar.\n• Training: deine Trainingsordner und Sessions.\n\nOben in der Leiste findest du je nach Seite: + (eigenes Kapitel anlegen), DE | EN (Sprache), die Lupe (Suche über Meister, Werke, Kapitel, Techniken und Passagen), Synchronisieren, Importieren/Exportieren (⇅) und dieses Menü (⋮) mit Hilfe, Trinkgeld und Kontakt.';

  @override
  String get helpChaptersTitle => 'Kapitel und Techniken';

  @override
  String get helpChaptersBody =>
      'Tippe in „Bücher“ auf einen Meister, dann auf ein Werk und ein Kapitel. Ein Kapitel zeigt den Originaltext (Transkription), ggf. eine Übersetzung und Abbildungen aus der Quelle. Mit den Pfeilen ‹ › unten blätterst du zum vorigen bzw. nächsten Kapitel.\n\nEine Technik zeigt Namen, Waffe, Kategorie, Meister, Werk, Beschreibung und die Buchstelle. Über „Kapitel öffnen“ gelangst du zur Quelle. Der Stern markiert Favoriten.\n\nUnter Kapiteln und Techniken kannst du eigene Notizen schreiben. Sie bleiben auf diesem Gerät.';

  @override
  String get helpSourcesTitle => 'Quellen, Lizenzen und „(KI-generiert)“';

  @override
  String get helpSourcesBody =>
      'Jeder Eintrag nennt Quelle und Lizenz, z. B. Wiktenauer / HEMA Bookshelf (CC BY-SA 4.0) oder Archive mit Faksimiles. „Quelle öffnen“ führt zur Originalseite, das ⓘ erklärt, was die Angaben bedeuten.\n\n„(KI-generiert)“ kennzeichnet Texte oder Übersetzungen, die mit KI erstellt wurden und nicht redaktionell geprüft sind. Maßgeblich ist immer der Originaltext der Quelle.';

  @override
  String get helpLangTitle => 'Sprache wechseln';

  @override
  String get helpLangBody =>
      'Mit „DE | EN“ oben in der Leiste wechselst du zwischen Deutsch und Englisch. Die Wahl gilt für die ganze App und bleibt gespeichert. Quelltexte erscheinen in der Sprache, in der sie vorliegen.';

  @override
  String get helpTrainingTitle => 'Training: Ordner, Blöcke und Sessions';

  @override
  String get helpTrainingBody =>
      '• Ordner anlegen: im Bereich Training unten auf „Neuer Ordner“ tippen. Ordner können Unterordner enthalten.\n• Technik oder Kapitel hinzufügen: auf der Technik- bzw. Kapitelseite oben das ⊕ („Zu Trainingsordner hinzufügen“) tippen und den Ordner wählen oder einen neuen anlegen.\n• Freie Blöcke (z. B. „Aufwärmen“) legst du im Ordner an.\n• ⋮-Menü an Ordnern und Blöcken: Umbenennen, Löschen, Nach oben, Nach unten, Verschieben („In anderen Ordner verschieben …“ bzw. „Ordner verschieben …“).\n• „Session starten“ unten im Ordner führt dich Block für Block durch das Training; abhaken, Notizen machen und mit „Session beenden“ den Fortschritt speichern.\n• Importierte Ordner sind zum Nachschauen. Mit „Übernehmen in meine Ordner“ wird daraus ein eigener, bearbeitbarer Ordner.';

  @override
  String get helpImagesTitle => 'Eigene Bilder und Posen';

  @override
  String get helpImagesBody =>
      'In Trainingsblöcken sowie bei Notizen zu Techniken und Kapiteln gibt es „Bild hinzufügen“ und „Pose“.\n• Pose öffnet den 3D-Pose-Editor. „Speichern“ legt die Pose als neues Bild ab; eine neue Pose ist immer ein zusätzliches Bild.\n• ✎ am Pose-Bild öffnet diese Pose erneut. Speichern ersetzt dann nur dieses eine Bild.\n• ✕ am Bild löscht genau dieses Bild sofort.\n• Auch bei importierten Blöcken kannst du eigene Bilder und Posen hinzufügen.\n\nPrivat: Eigene Bilder nur auf diesem Gerät, nicht im öffentlichen Katalog. Im Browser kannst du Textnotizen speichern; Bilder hinzufügen geht in der Android-App.';

  @override
  String get helpTransferTitle => 'Export und Import';

  @override
  String get helpTransferBody =>
      '• Eigene Inhalte (Notizen, eigene Kapitel): in „Bücher“ oben auf ⇅ „Importieren / Exportieren“.\n• Training: im Bereich Training oben „Importieren“ (⤓); zum Teilen von Ordnern, Blöcken oder Techniken „Auswählen“ (☑) oder das Teilen-Symbol.\n• Beim Export wählst du per Häkchen, was mitkommt. Posen-Zeichnungen werden immer mitgesendet, eigene Fotos nur, wenn „Eigene Bilder mitsenden“ angehakt ist (Standard: aus).\n• Beim Import zeigt eine Übersicht, was die Datei enthält; du wählst, was übernommen wird.\n• Import überschreibt nie etwas: Vorhandenes bleibt, Neues kommt dazu. Eine vorhandene Notiz bekommt den importierten Text angehängt. Trainingsordner werden immer als neue Ordner angelegt.';

  @override
  String get helpOfflineTitle => 'Offline nutzen';

  @override
  String get helpOfflineBody =>
      'Beim ersten Start lädt die App Meister, Bücher und Texte auf das Gerät. Danach funktioniert sie offline, auch die Hilfe und der Pose-Editor. Neue Kataloginhalte holt die App, wenn du online auf Synchronisieren tippst. Bilder aus Archiven (Faksimiles), die erst beim Öffnen geladen werden, brauchen Internet.';

  @override
  String get helpSupportTitle => 'Trinkgeld und Kontakt';

  @override
  String get helpSupportBody =>
      'Im Menü ⋮ oben in der Leiste:\n• Entwickler unterstützen: Du kannst freiwillig ein Trinkgeld geben (über Google Play bzw. den App Store). Es schaltet keine Funktionen frei; alle Funktionen der App bleiben kostenlos. Der Punkt erscheint nur in der Android- und iOS-App.\n• Kontakt & Anregungen öffnet deine Mail-App mit einer Nachricht an Kim Lorenzen; die App-Version ist schon eingetragen. Gibt es keine Mail-App, zeigt die App die Adresse zum Kopieren.';
}
