# Testen der HEMA-App

Kurzantleitung, um die aktuelle Version selbst zu bedienen (Web, Android-Emulator, iOS-Simulator).

## Version 1.03 (17. Dez. 2026)

- **Spendenbutton (PayPal) entfernt.** Stattdessen im Menü ⋮ **„Entwickler unterstützen“**: freiwilliges Trinkgeld als In-App-Kauf (Google Play Billing / Apple StoreKit), nur in der Android- und iOS-App sichtbar, nicht im Web. Die Produkte `tip_small`, `tip_medium`, `tip_large` müssen vorher in den Stores angelegt sein (`docs/TRINKGELD_EINRICHTUNG.md`); sonst steht im Fenster „Trinkgeld ist auf diesem Gerät gerade nicht verfügbar“.
- **Testen:** Android über den internen Test mit Lizenztester-Konto, iOS über TestFlight mit Sandbox-Tester. Käufe sind dort kostenlos.
- Release-Builds für Android brauchen den Upload-Keystore (`docs/ANDROID_PLAY_RELEASE.md`); Codemagic-Workflow `android-play-release` baut das App Bundle.
- **Über die App:** „Version 1.03 (Build 5)“.

## Version 1.02 (15. Dez. 2026)

- **Menü ⋮ oben in der Leiste** (überall neben DE | EN): **Hilfe**, **Spenden** (in 1.02: PayPal im Browser; seit 1.03 ersetzt durch „Entwickler unterstützen“), **Kontakt & Anregungen** (Mail an kim.lorenzen@gmx.net mit Betreff „Medieval Fencing Masters – Anregung“ und App-Version; ohne Mail-App Adresse mit Kopieren-Knopf).
- **Hilfe & Anleitung:** neun aufklappbare Abschnitte (DE/EN), offline in der App.
- **Über die App:** „Version 1.02 (Build 4)“.
- Web-Preview 1.02: **https://bead-cabinet-nk09q.ship.place/** (gültig bis 22.12.2026 08:45 MEZ).

## Version 1.01 (14. Dez. 2026)

- **Bilder löschen:** Das ✕ am Bild (Training-Block, Technik-/Kapitel-Notizen) blendet das Bild sofort aus und löscht es dann in der lokalen Datenbank; ein Synchronisieren kann es nicht mehr zurückbringen oder ein frisch hinzugefügtes Bild entfernen (Sync-Läufe laufen nacheinander).
- **Pose:** Eine neue Pose ist immer ein neues, zusätzliches Bild. Eine gespeicherte Pose öffnest du über den Stift (✎) am Bild; „Speichern“ ersetzt dann nur dieses eine Bild.
- **Importierte Blöcke (nur ansehen):** Bild hinzufügen, Pose und ✕ funktionieren auch dort. Das sind private Ergänzungen; der importierte Inhalt bleibt unverändert.
- **Eigene Bilder (nur auf diesem Gerät, nicht im öffentlichen Katalog):** so heißt der Abschnitt jetzt überall. Beim Training-Export reisen Posen immer mit, Fotos nur mit Häkchen „Eigene Bilder mitsenden“ (Standard aus). Ohne Häkchen enthält die Datei keine Fotos; der Import weist darauf hin. Importierte Bilder kommen als eigene Bilder an den neuen Block, nie in den Katalog; Import ändert nichts Vorhandenes.
- Web-Preview 1.01: **https://bead-cabinet-nk09q.ship.place/** (gültig bis 21.12.2026 19:33 MEZ; neuer Link, weil anonyme ship.page-Drops sich nicht an Ort und Stelle ersetzen lassen). Der alte Link `cuboid-lemur-z5ewv` bleibt bis 21.12.2026 17:40 MEZ gültig.

## Version 1.0 – „Medieval Fencing Masters“ (14. Dez. 2026)

- **Name und Version:** Die App heißt überall „Medieval Fencing Masters“ (Package-/Bundle-ID unverändert). **Über die App** zeigt „Version 1.0“ (Build 2); erreichbar über das ⓘ im Training-Tab und im Menü Importieren/Exportieren → **Über die App**. Versionsschema: `docs/VERSIONING.md`.
- **Konto:** Anmelden/Konto ist ausgeblendet (`kShowAccount = false` in `lib/config/features.dart`); der Code bleibt.
- **Training:** „Neuer Ordner“ und „Session starten“ sitzen unten an der gewohnten FAB-Position, auch bei Android-3-Tasten-Navigation. Die Pfeile ‹ › im Kapitel-Reader sitzen ebenfalls tiefer. Eine Technik oder Quelle, die aus einem Trainingsblock geöffnet wurde, führt mit „Zurück“ wieder zum selben Block.
- **Eigene Inhalte:** Import überschreibt und verwirft nichts: Vorhandene Einträge bleiben, Neues kommt dazu, bei gleicher ID mit anderem Inhalt entsteht eine Kopie. Eine vorhandene Notiz bekommt den importierten Text unter einer Trennlinie mit Datum angehängt, Bilder kommen dazu. Export: Dialog mit Häkchen (Kommentare/Notizen, Bilder, neue eigene Meister mit Kapiteln, Ergänzungen zu vorhandenen Meistern). Import: Übersicht, was die Datei enthält (Anzahlen, Meisternamen), dann Auswahl. Format v3, alte Dateien v1/v2 werden weiter importiert.
- **Training-Export/-Import:** Export mit optionalem Trainingsverlauf (Sessions). Import-Übersicht mit Häkchen je Ordner, einzelne Blöcke, eigene Fotos, Trainingsverlauf. Importierte Ordner werden immer als neue Ordner angelegt. Format v2, v1 wird weiter importiert.
- **Pose:** **Pose** neben „Bild hinzufügen“ bei Technik-Notizen und bei Trainingsblöcken öffnet den HEMA-Pose-Editor (three.js lokal, offline). **Speichern** legt ein PNG als privates Bild ab. Auf dem Handy sind die Einstellungen ein einklappbares Panel unten. Eine gespeicherte Pose öffnest du mit dem Stift am Bild (Pose-Daten im PNG eingebettet); ein neuer Pose-Aufruf startet leer (ab 1.01).

## 1. Web-Link (schnellster Weg)

Öffne im Browser (Desktop oder Handy):

**https://glowing-shroud-hvva9.ship.place/**

Der erste Start dauert ein paar Sekunden (CanvasKit + Katalog-Sync). Danach siehst du die Meister (Stand 10.12.2026, Link gültig bis 17.12.2026 19:59 MEZ), unter anderem neu **Fiore dei Liberi** (Italienische Schule). Unten rechts kann ein Hinweis „Hosted on ship.page“ stehen; den kannst du schließen.

**Der Link ist temporär.** Er läuft voraussichtlich bis **Mittwoch, 16. Dezember 2026, 21:09 Uhr (Europe/Berlin)** ab und ändert sich nicht, solange die Seite nicht neu veröffentlicht wird. Er hängt nicht an einem Prozess auf der Entwicklungsmaschine.

Neu am 9. Dez. 2026: Fiore dei Liberi (Italienische Schule) mit Getty-Faksimile:

- **Bücher** → *Fiore dei Liberi* (Tradition „Italienische Schule“) → vier Handschriften: Getty Ms. Ludwig XV 13 mit 13 Kapiteln; Morgan M.383, BnF Latin 11269 und Pisani Dossi sind nur verlinkt (Bilder werden nie eingebettet).
- Das Werk **Il Fior di Battaglia (Ms. Ludwig XV 13)** zeigt oben die Karte **Digitalisat** (92 Seiten, Getty Open Content, CC0 1.0, mit Quelle und Lizenz). Jedes Kapitel (z. B. *Dolch (9r – 18v, 38r – 38v)*) zeigt darunter die zugehörigen Faksimile-Seiten als Leiste; sie werden erst beim Blättern in reduzierter Größe (300 px Vorschau, 1400 px beim Vergrößern) von media.getty.edu geladen. Tippen öffnet die Seite zum Zoomen, mit Quelle, Lizenz und Link zur Getty-Objektseite.
- Zu den Fiore-Kapiteln gibt es **noch keinen Text** (nur Titel mit Folio-Bereich; keine Transkription/Übersetzung in der Datenbank). Der Hinweis „Zu diesem Kapitel gibt es noch keinen Text“ erscheint, die Seiten zeigen die Quelle.
- Technik: Tabellen `works` und `source_images` haben jetzt `content_version` (Migration `20261209210000_works_source_images_sync.sql`, live eingespielt); die App synchronisiert sie als lokale Tabellen `source_works` / `source_images` (Schema 13). Beim Update auf Schema 13 wird die Sync-Marke einmal zurückgesetzt, damit jedes Gerät alles neu lädt. Nur veröffentlichte Seiten (`source_images.is_published`) sind öffentlich lesbar; derzeit nur die 92 Fiore-Seiten.

Neu am 8. Dez. 2026: Training, Ordner verschachteln, sortieren, umbenennen, löschen:

- **Reihenfolge ändern:** Im Ordner die Blöcke am Griff (zwei Striche rechts) ziehen oder den Block lange gedrückt halten. Alternativ im ⋮ am Block **Nach oben / Nach unten / In anderen Ordner verschieben …**. Die Reihenfolge wird gespeichert, synchronisiert und beim Export mitgegeben.
- **Übergeordnete Ebene:** Ordner können Unterordner haben (Ordner öffnen → **Neuer Unterordner**, oder ⋮ → **Ordner verschieben …**). Ein Elternordner zeigt oben seine **Unterordner** und unten **Aus Unterordnern** (die Blöcke aller Unterordner, nach Unterordner gruppiert; Tippen auf den Ordnernamen öffnet ihn). In der Übersicht stehen Unterordner eingerückt mit „n Blöcke · m insgesamt“. Mit **Ordner | Alle Blöcke** oben zeigst du alle Blöcke aller Ordner, gruppiert nach Pfad („Prüfungsvorbereitung › Langes Schwert“).
- **Umbenennen und Löschen:** In der Ordnerliste an jedem Ordner ⋮ (Unterordner, Umbenennen, Verschieben, Löschen); im Ordner selbst die Symbole Stift und Papierkorb. Hat der Ordner Inhalt, fragt der Dialog: **Alles löschen** (inklusive Unterordner) oder **Inhalt verschieben** (zum Elternordner, bei einem Ordner ganz oben wählst du den Zielordner; Unterordner rücken eine Ebene nach oben). Katalog, Favoriten und Fortschritt bleiben immer.
- Export/Import nimmt Unterordner mit (Feld `parent` in der JSON-Datei, Format bleibt Version 1; ältere Dateien ohne dieses Feld importieren wie bisher). **Übernehmen in meine Ordner** kopiert auch die Unterordner.
- Synchronisierung: Die Hierarchie braucht die Spalte `training_folders.parent_id` (Migration `20261208190000_training_folders_parent.sql`, noch **nicht** auf dem Live-Projekt eingespielt). Bis dahin synchronisieren Ordner flach; die Verschachtelung bleibt lokal auf dem Gerät erhalten und nichts geht verloren.

Neu am 7. Dez. 2026: Seiten-Navigation, Plus an Passagen, Talhoffer 1467:

- Lange Kapitel sind jetzt in Seiten/Abschnitte geteilt. Das alte Kapitel bleibt als Gruppe erhalten, die Einträge heißen nach Folio („85r“, „85v · 2“). Ein Beispiel ist Hans von Speyer → **Bogen zwifach**: Auf der Gruppenseite steht **Lesen ab 85r**. Unten im Reader gibt es **‹ / ›** (auch Wischen), die Anzeige „85v · 2 · 3/7“ und, beim Antippen der Anzeige, die Liste aller Seiten der Gruppe. Nach der letzten Seite geht es direkt in die nächste Gruppe weiter.
- Jede Passage hat oben rechts ein **Plus** (Seite in Trainingsordner legen). Dabei entsteht ein Block „Seite/Abschnitt“ mit Werk, Meister, Folio, Quelle und Lizenz. Im Block öffnet **Seite im Reader öffnen** die Stelle wieder. Hat ein Kapitel keine Techniken, bietet das Plus oben rechts alle Seiten an; alle sind angehakt und lassen sich einzeln abwählen.
- Talhoffer, **Talhoffer Fechtbuch (Cod.icon. 394a, München 1467)**: Es gibt nur noch **Langes Schwert (fol. 2r–35r)** mit 67 Tafeln. Die Tafeln sind reine BSB-Scans ohne Beischrift und ohne „Übersetzung folgt“; Quelle und Lizenz lauten BSB, Public Domain Mark 1.0.
- Werke mit vielen Kapiteln öffnen schneller, weil Unterkapitel erst beim Aufklappen gebaut werden.

Trainingsordner (neu, 3. Dez. 2026), kurz:

- Training → **Neuer Ordner**. Unter Techniken das **Plus** an einer Technik → Ordner wählen (zuletzt genutzte oben, „Neuer Ordner“ möglich).
- Kapitel öffnen (z. B. Liechtenauer-Zettel „Fünf Meisterhaue“) → Plus oben rechts → Techniken einzeln abwählbar, jede wird ein eigener Block.
- Im Ordner: Reihenfolge per Griff ziehen, Menü ⋮ → **Freier Block** (Notiz + eigenes Foto, privat), **Einmalig sortieren** (mit Rückfrage), **Neuer Unterordner**, Verschieben, Umbenennen, Löschen (mit Rückfrage und Inhalts-Auswahl).
- **Session starten** → Blöcke abhaken → **Session beenden**: Fortschritt steht danach an der Technik („1× trainiert …“).
- **Teilen** (Ordner, Block, Technik) oder Mehrfachauswahl (Häkchen-Symbol in Techniken/Training) → Export-Übersicht → JSON-Datei. **Importieren** (Pfeil-Symbol in Trainingsordner) zeigt erst eine Vorschau; importierte Ordner sind markiert und schreibgeschützt bis **Übernehmen in meine Ordner**. Fehlende Techniken erscheinen als Platzhalter „Nicht im Katalog“.

Bitte prüfe mindestens:

1. App startet, nach dem Sync erscheinen die **Meister**. Bei Hans Talhoffer steht das Datum **fl. 1433–1467**.
2. Alle drei Tabs: **Bücher**, **Techniken**, **Training** (Training öffnet die **Trainingsordner**; der Login ist aus der Hauptnavigation ausgeblendet).
3. Einen Meister öffnen (Talhoffer oder Meyer): Biografie und darunter direkt die **Kapitel** (bei mehreren Werken mit Werktitel als Abschnittskopf; keine eigene Works-Ebene mehr). Ein Kapitel öffnen, z. B. Meyer **Langschwert / Huten / Ochs**, **Pflug**, **Tag**, **Langort** oder **Kronhau**: pro Passage die Folio-Angabe als Kopf sowie getrennte Blöcke **Originaltext (Transkription)** und **Moderne Übersetzung**. Bei vorhandener Übersetzung steht das Label **(KI-generiert)** / **(AI generated)** direkt unter der Überschrift; fehlt sie, steht **Übersetzung folgt**. Die frühere Box „Historische Quellen“ (Archivnamen oben) ist entfernt; Autor/Quelle **Wiktenauer** bleibt im Lizenzhinweis.
4. Bei Meyer-Ochs erscheinen nach der Passage die Holzschnitt-Tafeln (Figur B) mit sichtbarer, verlinkter Quelle und Lizenz ("Bild: Scan der ..., gemeinfrei"). Antippen öffnet die Vollbild-/Zoom-Ansicht. Weitere Tafeln: Langort Figur A, Einhorn Figur E, Zwerchhau/Windhau Figur H, Tag Figur C.
5. Der Lizenzhinweis ist als Klartext formuliert (z. B. „Text: Transkription von …, frei nutzbar mit Namensnennung (CC BY 4.0)“) und hat ein Info-Icon **Was bedeutet das?**. Ein Extra-Button „Lizenztext öffnen“ erscheint nicht mehr; Quelle und Lizenz bleiben im Satz und über **Quelle öffnen** erreichbar.
6. Oben rechts **DE | EN** umschalten; die Übersetzung folgt der App-Sprache (wo noch keine Übersetzung vorliegt, steht „Übersetzung folgt“ / „Translation forthcoming“).
7. Die Suche unter **Bücher** (Suchfeld) liefert Treffer, z. B. nach „Talhoffer“.
8. Unter **Techniken** erscheinen die Punkte aus den importierten Büchern (Meyer, Talhoffer, Liechtenauer), gruppiert nach Kategorien wie Häue/Leger, filterbar nach Waffe. Eine Technik öffnen (z. B. **Abschneiden** oder ein Liechtenauer-Punkt): Buchstelle (Kapitel/Folio), Transkription, Übersetzung, ggf. Originalscan, Quelle/Lizenz und **Kapitel öffnen**. Ganz unten steht das Feld **Eigene Notizen** / **Personal notes** (lokal pro Technik-ID).
9. Unter **Techniken** / **Technics** (unten und oben gleichlautend) erscheint die durchsuchbare Technikenliste (ohne Works-Liste). Der Tab **Bücher** / **Books** öffnet weiterhin die Meisterliste.
10. Ein Kapitel öffnen (Meyer, Talhoffer oder Liechtenauer): Originaltext muss auf dem Pergament-Hintergrund in Hell- und Dunkelmodus dunkel und gut lesbar sein. Ganz unten, nach Text, Übersetzungen und ggf. Bild, steht das Feld **Eigene Notizen** / **Personal notes** (Text bleibt lokal auf dem Gerät; Bilder in der Android-App).
11. Talhoffer, **Zettel vom langen Schwert**: eigene Kapitel an den roten Rubriken, darunter **Daz ist von dem schaittler Die ussrichtung**, **von den vier leger** und **von den vir versetzen**.
12. Unter **Bücher** **Johannes Liechtenauer** öffnen (Datierung fl. 14. Jh. / ca. 1300-1389) und sein Werk **Zettel zum langen Schwert** mit der feinen Kapitelstruktur (Vorrede, Fünf Meisterhaue, Vier Leger, Vier Versätzen usw.).
5. Suche (Lupen-Icon) nach `zornhau` – Treffer mit Snippet und Hervorhebung.
6. Im Tab Training eine Einheit anlegen. Ohne Login bleibt sie nur lokal auf diesem Gerät/Browser.
7. Konto-Icon: Registrierung/Login testen (siehe Abschnitt „Testkonto“).

## 2. Web lokal starten

Voraussetzungen: Flutter SDK (stable) und eine lokale `env.json` (siehe unten).

```bash
cd hema-app
./tool/download_drift_web_assets.sh   # falls web/sqlite3.wasm noch fehlt
flutter run -d chrome --dart-define-from-file=env.json
```

Release-Build und lokaler Server (mit WASM-MIME-Typ sowie COOP/COEP für Drift/OPFS):

```bash
flutter build web --release --dart-define-from-file=env.json --no-web-resources-cdn
python3 tool/serve_web.py --bind 127.0.0.1 --port 4173
# dann http://127.0.0.1:4173 öffnen
```

Das fertige `build/web` liegt zusätzlich als Archiv unter `/workspace/hema-app-web.tar.gz`.

## 3. Android-APK (direkt installierbar)

Eine schlanke, signierte **arm64-APK** liegt unter **`/workspace/hema-app-arm64.apk`** (ca. 21,5 MB, APK Signature Scheme v2, Test-Keystore) für typische Telefone. Die universelle Fat-APK liegt unter **`/workspace/hema-app-android.apk`** (ca. 62 MB, gleiche Signatur). Beide sind nicht für den Play Store bestimmt, lassen sich aber unmittelbar auf einem Android-Gerät installieren. Für die meisten aktuellen Telefone reicht die arm64-Variante.

Installation auf dem Telefon:

1. Die Datei `hema-app-arm64.apk` (oder die Fat-APK `hema-app-android.apk`) auf das Gerät kopieren (USB, Drive, E-Mail an sich selbst o. Ä.).
2. In den Android-Einstellungen die Installation aus unbekannten Quellen für die verwendete App (Dateien, Chrome, Drive ...) zulassen, falls das System danach fragt.
3. Die APK öffnen und installieren. Beim ersten Start synchronisiert die App den Katalog (Meyer, Talhoffer und Liechtenauer) aus Supabase.

Die App ist mit einem lokalen Test-Keystore signiert (`android/app/hema-release.keystore`, Passwort in `android/key.properties`). Beides ist gitignored und nicht fuer eine Store-Veroeffentlichung gedacht. Ein Update aus einer anders signierten APK (z. B. Debug) setzt in der Regel eine Neuinstallation voraus.

Lokal selbst bauen (JDK 17 oder neuer, Android SDK mit Platform 36 / Build-Tools, Flutter stable):

```bash
cd hema-app
# env.json mit den Supabase-Werten anlegen, falls noch nicht vorhanden
# Optional eigenes Release-Signing: Keystore erzeugen und android/key.properties
#   anlegen (siehe android/.gitignore; Dateien nicht committen). Ohne key.properties
#   faellt der Release-Build auf das Debug-Signing zurück.
flutter pub get
flutter build apk --release --split-per-abi --dart-define-from-file=env.json
# arm64: build/app/outputs/flutter-apk/app-arm64-v8a-release.apk
flutter build apk --release --dart-define-from-file=env.json
# Fat: build/app/outputs/flutter-apk/app-release.apk
```

## 4. Android-Emulator

Auf deinem Rechner mit Android Studio bzw. dem Android SDK.

1. [Android Studio](https://developer.android.com/studio) installieren.
2. Über **Device Manager** ein AVD anlegen, z. B. Pixel 6 mit aktuellem System-Image (API 34 oder neuer) inkl. Play Store, falls angeboten.
3. Emulator starten, dann im Projekt:

```bash
cd hema-app
cp env.json.example env.json   # falls noch nicht vorhanden, Werte eintragen
flutter pub get
flutter run --dart-define-from-file=env.json
```

`flutter devices` muss das Emulator-Gerät zeigen. Beim ersten Start installiert Flutter die App; der Katalog kommt per Sync ins lokale SQLite.

## 5. iOS-Simulator

Nur auf einem **Mac mit Xcode**.

1. Xcode aus dem App Store installieren und einmal öffnen (Zusatzkomponenten bestätigen).
2. Simulator starten:

```bash
open -a Simulator
cd hema-app
flutter run --dart-define-from-file=env.json
```

Oder ein konkretes Gerät wählen: `flutter devices`, danach `flutter run -d "iPhone 16" --dart-define-from-file=env.json`.

## 5. env.json anlegen (ohne den Key zu committen)

Die Datei `env.json` ist gitignored und darf nicht ins Repository.

```bash
cp env.json.example env.json
```

Eintrag:

```json
{
  "SUPABASE_URL": "https://cvilhsdhvmjbqwsghnrk.supabase.co",
  "SUPABASE_ANON_KEY": "DEIN_ANON_KEY"
}
```

Die URL kennst du. Den **Anon- bzw. Publishable-Key** holst du im Dashboard unter **Project Settings → API**. Nur diesen öffentlichen Key verwenden, niemals den Service-Role-Key.

## 6. Testkonto (E-Mail-Signup)

Die Auth-Einstellungen im gehosteten Dashboard kann dieses Setup nicht auslesen oder ändern. Bitte prüfe selbst:

- **Authentication → Providers → Email → Confirm email**
  - Wenn **an** und **kein SMTP** konfiguriert ist: Die Registrierung legt oft einen User an, die Bestätigungsmail kommt aber nicht an. Ein Login ist dann erst möglich, nachdem du den User im Dashboard manuell bestätigt oder „Confirm email“ für den internen Test ausgeschaltet hast.
  - Wenn **aus**: Registrierung mit E-Mail und Passwort sollte sofort funktionieren, auch ohne SMTP.
- **SMTP** (Project Settings → Authentication): nötig für Bestätigungsmails, **Passwort vergessen** und **Magic Link**. Ohne SMTP kommen diese Mails nicht an.
- **Authentication → URL Configuration**: Für den Web-Test muss die Preview-URL in **Redirect URLs** stehen, z. B. `https://chisel-crop-lhrk3.ship.place/` (und ggf. `http://localhost:4173/` bzw. `http://localhost:*/` für lokale Läufe). Der App-Deep-Link `de.hema.app://login-callback` gilt für Android/iOS, nicht für den Browser.

Ohne Konto bleibt die App nutzbar; Trainingseinheiten liegen dann nur lokal im jeweiligen Browser bzw. auf dem Gerät.

## Bekannte Einschränkungen im Web

- Die öffentliche Preview setzt keine COOP/COEP-Header; Drift fällt dann auf IndexedDB zurück (in den Tests hat der Katalog trotzdem geladen). Lokal mit `tool/serve_web.py` sind die Header gesetzt (OPFS, falls der Browser das unterstützt).
- Magic Link und Passwort-Reset brauchen die oben genannte Redirect-URL plus SMTP. Der Deep-Link `de.hema.app://login-callback` öffnet auf dem Handy nicht die Web-App.
- Die App nutzt Hash-Routen (`/#/masters`, `/#/search?q=zornhau`, …).
- Im Web kann die untere Navigation den letzten Listeninhalt leicht überdecken; der FAB „Neue Einheit“ wird kurz vom Snackbar verdeckt.
- Private- oder Tracking-Schutz-Modi können persistente Speicherung einschränken.

### Eigene Kapitel und Meister (Eigene Quelle)

- In **Bücher** oben rechts das **+** antippen: Editor „Neues eigenes Kapitel“ mit Meister (offiziell, eigener oder „Neuer Meister …“), optionalem Elternkapitel, Kapiteltitel, Originaltext, Transkription, moderner Übersetzung/Interpretation und Bildern (lokal; Android: Galerie oder Kamera, Web: Dateiauswahl).
- Nach dem Speichern öffnet sich das Kapitel im normalen Reader mit Badge **Eigene Quelle** und dem Hinweis „Quelle: Eigene Quelle (Nutzer)“; darunter funktionieren **Eigene Notizen** wie bei offiziellen Kapiteln. Oben: Bearbeiten (Stift) und Löschen (Papierkorb).
- Unter dem jeweiligen Meister erscheint ein Abschnitt **Eigene Kapitel** mit derselben Baumdarstellung; eigene Meister stehen am Ende der Bücher-Liste mit Badge.
- Menü ⋮ oben rechts: **Eigene Kapitel exportieren (JSON)**, auf Android zusätzlich **teilen**, und **importieren**. Erneuter Import derselben Datei meldet alles als übersprungen; neuere Änderungen (updated_at) ersetzen ältere.
- Im Web liegen eigene Inhalte nur im Speicher dieses Browsers (Website-Daten löschen = weg); regelmäßig exportieren.
