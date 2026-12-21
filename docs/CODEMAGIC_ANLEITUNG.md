# iOS-App mit Codemagic bauen – Schritt für Schritt

Für „Medieval Fencing Masters“ (Version 1.02). Geschrieben für Nicht-Entwicklerinnen.
Du brauchst: einen Computer mit Browser, deine Codemagic-Anmeldung, später ein iPhone.

**Wichtig vorab**

- Es wird **nichts automatisch hochgeladen**. Du lädst den Code selbst zu GitHub hoch.
- Die Datei mit den Zugangsdaten (`env.json`) ist **nicht** im Paket. Du trägst die zwei Werte bei Codemagic als geschützte Variablen ein (Schritt 3).
- Gib **niemals** den Supabase-`service_role`-Schlüssel weiter. Gebraucht wird nur der **anon / publishable key**.
- Die **Bundle-ID** der iOS-App ist `de.hema.app.hemaApp`. Sie ist gültig und bleibt so.

Das Paket heißt `hema-app-codemagic.zip`.

**Was ist im Paket `hema-app-codemagic.zip`?** Der komplette App-Code (Stand Version 1.02, inkl. `codemagic.yaml`), aber **ohne** Zugangsdaten und **ohne** Build-Ordner. Aus Platzgründen (Grenze 25 MB) sind zwei Dinge **nicht** enthalten:

- die Versionsgeschichte (Ordner `.git`) – sie ist wegen der großen Screenshot-Bilder in alten Versionen ca. 41 MB groß,
- der Ordner `docs/screenshots` (nur Dokumentations-Bilder und Berichte, für die App und den Build nicht nötig).

Das ist für Codemagic kein Problem: Mit den Schritten unten entsteht ein neues, sauberes Repository mit dem aktuellen Stand.

---

## Schritt 1 – Code in ein privates GitHub-Repository legen

Codemagic baut den Code aus einem Git-Repository. Wir empfehlen **GitHub**.

1. Gehe auf https://github.com und melde dich an (oder lege ein kostenloses Konto an).
2. Klicke oben rechts auf **+** → **New repository**.
3. **Repository name:** z. B. `fencing-masters`. Wähle **Private**. Lass „Add a README“ **aus**. Klicke **Create repository**.

### Weg A (empfohlen): GitHub Desktop

Der Web-Upload ist auf 100 Dateien pro Vorgang und 25 MB pro Datei begrenzt; das Projekt hat ca. 300 Dateien. Mit GitHub Desktop gibt es diese Grenze nicht.

1. Installiere **GitHub Desktop**: https://desktop.github.com und melde dich mit deinem GitHub-Konto an.
2. Entpacke `hema-app-codemagic.zip` in einen Ordner, z. B. `Dokumente/fencing-masters`.
3. In GitHub Desktop: **File → Add local repository…** und den entpackten Ordner `hema-app` wählen.
4. Es erscheint der Hinweis, dass dies kein Git-Repository ist: Klicke auf **„create a repository“**. Im nächsten Fenster als Namen z. B. `fencing-masters` eintragen, **Git ignore: None**, und **Create repository** klicken.
5. Prüfe, dass die Liste der Änderungen auch `codemagic.yaml`, `.gitignore` und `ios/Runner/Info.plist` enthält. Unten links eine Zusammenfassung eintragen (z. B. „iOS-Version“) und **Commit to main** klicken.
6. Klicke oben auf **Publish repository**. Prüfe, dass **„Keep this code private“** angehakt ist, und bestätige.
   - Falls du das Repository weiter oben schon selbst angelegt hast: **Repository → Repository settings → Remote** und die Adresse `https://github.com/<dein-name>/fencing-masters.git` eintragen, dann **Push origin**.

### Weg B: Upload über die GitHub-Webseite

1. Entpacke die ZIP-Datei. **Achtung:** Die Webseite lädt **keine versteckten Ordner** hoch (z. B. `.git`) und höchstens 100 Dateien pro Vorgang.
2. Öffne dein neues Repository und klicke **uploading an existing file** (oder **Add file → Upload files**).
3. Ziehe den **Inhalt** des entpackten Ordners (nicht den Ordner selbst und nicht die ZIP-Datei) in das Feld. Es sind ca. 300 Dateien, also in mehreren Durchgängen hochladen – jeweils ganze Unterordner (z. B. `lib`, `ios`, `android`, …), damit die Ordnerstruktur erhalten bleibt.
4. Unten **Commit changes** klicken.
5. Prüfe danach, dass im Repository die Datei **`codemagic.yaml`** direkt oben liegt (neben `pubspec.yaml`).

---

## Schritt 2 – Repository in Codemagic verbinden

1. Melde dich bei https://codemagic.io an.
2. **Applications → Add application**. Wähle **GitHub** und erlaube Codemagic den Zugriff (bei privaten Repositories ggf. nur dieses eine Repository freigeben).
3. Wähle das Repository `fencing-masters` und als Projekttyp **Flutter App**.
4. Öffne die App in Codemagic. Unter den Einstellungen muss als Konfiguration **codemagic.yaml** verwendet werden (nicht der „Workflow Editor“). Codemagic erkennt die Datei automatisch, sobald sie im Repository liegt.
5. Falls `codemagic.yaml` nicht erkannt wird: Prüfe, ob die Datei wirklich im Hauptordner des Repositories liegt.

---

## Schritt 3 – Supabase-Zugangsdaten als Variablen hinterlegen

Die App lädt ihren Katalog von Supabase. Codemagic erzeugt die fehlende Datei `env.json` vor dem Bauen selbst aus zwei Variablen.

1. **Werte holen:** Öffne https://supabase.com/dashboard, wähle das Projekt mit der Kennung **`cvilhsdhvmjbqwsghnrk`**. Gehe zu **Project Settings → API** (je nach Ansicht „API Keys“).
   - **Project URL** → das ist `SUPABASE_URL` (sieht aus wie `https://cvilhsdhvmjbqwsghnrk.supabase.co`).
   - **anon public** bzw. **publishable key** → das ist `SUPABASE_ANON_KEY`.
   - **Nicht** den `service_role` / **secret key** verwenden!
2. In Codemagic: **Teams** (bzw. dein persönliches Team) → **Global variables and secrets** → neue Gruppe anlegen mit dem Namen **`hema_supabase`** (genau so schreiben).
3. Variable **`SUPABASE_URL`** hinzufügen, Wert einfügen.
4. Variable **`SUPABASE_ANON_KEY`** hinzufügen, Wert einfügen und **Secret** anhaken.
5. Speichern. Die Workflows in `codemagic.yaml` verwenden die Gruppe `hema_supabase` bereits.

Fehlt eine Variable, bricht der Build mit der Meldung „SUPABASE_URL and/or SUPABASE_ANON_KEY are not set“ ab.

---

## Schritt 4 – Zuerst den Test ohne Signatur starten

Dieser Lauf braucht **kein** Apple-Entwicklerkonto. Er prüft, ob der Code auf einem Mac sauber als iOS-App gebaut werden kann.

1. In Codemagic die App öffnen → **Start new build**.
2. Branch `main` (oder wie er heißt) wählen und als Workflow **„iOS – unsigned build check (no Apple account needed)“** (`ios-unsigned-check`).
3. **Start new build** klicken. Ein Lauf dauert meist 10–20 Minuten.
4. Ergebnis:
   - **Grün / finished:** Alles gut, weiter mit Schritt 5.
   - **Rot / failed:** Öffne den roten Schritt im Protokoll und vergleiche mit „Typische Fehler“ unten.
5. Du bekommst zusätzlich eine E-Mail an `kim.lorenzen@gmx.net`.

---

## Schritt 5 – Apple-Konto, App und API-Schlüssel (für TestFlight)

1. **Apple Developer Program** beitreten: https://developer.apple.com/programs/enroll/ – kostet **99 € pro Jahr** (bzw. 99 USD). Die Freigabe kann einige Tage dauern. Du brauchst eine Apple-ID mit Zwei-Faktor-Anmeldung.
2. **Bundle-ID registrieren:** In https://developer.apple.com/account → **Certificates, IDs & Profiles → Identifiers → +** → **App IDs** → **App**. Beschreibung: `Medieval Fencing Masters`, **Bundle ID: Explicit** = `de.hema.app.hemaApp`. Speichern. (Codemagic kann das auch selbst anlegen, wenn der API-Schlüssel passt.)
3. **App in App Store Connect anlegen:** https://appstoreconnect.apple.com → **Apps → + → Neue App**.
   - Plattform: iOS
   - Name: `Medieval Fencing Masters` (muss im App Store einmalig sein; falls vergeben, einen Zusatz wählen)
   - Hauptsprache: Deutsch
   - Bundle ID: `de.hema.app.hemaApp`
   - SKU: z. B. `fencing-masters-ios`
4. **App Store Connect API-Schlüssel erstellen:** App Store Connect → **Benutzer und Zugriff (Users and Access) → Integrationen (Integrations) → App Store Connect API** (bzw. „Team-Schlüssel“).
   - **+** klicken, Name z. B. `Codemagic`, **Zugriff: App Manager**.
   - **Generieren**, dann **API-Schlüssel laden** (`.p8`-Datei). **Die Datei kann nur einmal heruntergeladen werden** – sicher aufbewahren.
   - Notiere **Issuer ID** und **Key ID**.
5. **Schlüssel in Codemagic hinterlegen:** Codemagic → **Teams → Team integrations → Developer Portal → Manage keys → Add key**.
   - Name: **`hema_app_store_connect`** (genau so, denn so steht es in `codemagic.yaml`).
   - Issuer ID, Key ID eintragen und die `.p8`-Datei hochladen. Speichern.
6. **Verteilungszertifikat erzeugen:** Codemagic → Einstellungen → **codemagic.yaml settings → Code signing identities → iOS certificates → Generate certificate**. Schlüssel `hema_app_store_connect` wählen, Typ **Apple Distribution**. Die angebotene `.p12`-Datei samt Passwort sofort sicher ablegen (nur einmal herunterladbar). Apple erlaubt höchstens drei Verteilungszertifikate.
7. **Bereitstellungsprofil anlegen:** https://developer.apple.com/account → **Certificates, IDs & Profiles → Profiles → +** → **Distribution: App Store Connect** → App ID `de.hema.app.hemaApp` → das eben von Codemagic erzeugte Zertifikat wählen → Name z. B. `HEMA App Store` → **Generate**.
8. **Profil in Codemagic holen:** **Code signing identities → iOS provisioning profiles → Fetch profiles** → Schlüssel wählen → das App-Store-Profil für `de.hema.app.hemaApp` anhaken, Referenzname vergeben → **Download selected**. Ein grüner Haken zeigt, dass das passende Zertifikat vorhanden ist.
   - Ohne Schritt 6–8 bricht der Build sofort ab mit „No matching profiles found for bundle identifier "de.hema.app.hemaApp" and distribution type "app_store"“. Codemagic legt das Profil bei dieser Konfiguration nicht selbst an.

---

## Schritt 6 – Signierten Build zu TestFlight schicken und testen

1. Codemagic → App → **Start new build** → Workflow **„iOS – signed build to TestFlight“** (`ios-testflight`) → starten.
2. Der Build wird signiert und zu App Store Connect hochgeladen. Apple verarbeitet ihn danach einige Minuten. Die Build-Nummer wird automatisch vergeben (letzte TestFlight-Nummer + 1, mindestens die Nummer aus `pubspec.yaml`).
3. In App Store Connect → deine App → **TestFlight**:
   - Beim ersten Mal fragt Apple ggf. nach Export-Bestimmungen (Verschlüsselung). Die App ist dafür schon vorbereitet (`ITSAppUsesNonExemptEncryption = false`).
   - Unter **Interne Tests** eine Gruppe anlegen und dich selbst als Testerin hinzufügen (interne Tester brauchen einen Benutzer in App Store Connect).
4. Auf dem iPhone die App **TestFlight** aus dem App Store installieren, die Einladungs-E-Mail öffnen und **Medieval Fencing Masters** installieren.
5. Testen: Katalog laden, Training, Pose-Editor, **Bild hinzufügen** (fragt nach Zugriff auf Fotos/Kamera – das ist normal), Menü ⋮ mit Hilfe, Entwickler unterstützen (Trinkgeld, braucht Sandbox-Tester und angelegte Produkte, siehe `docs/TRINKGELD_EINRICHTUNG.md`), Kontakt.

---

## Typische Fehler und Lösungen

| Meldung / Problem | Lösung |
|---|---|
| `SUPABASE_URL and/or SUPABASE_ANON_KEY are not set` | Gruppe `hema_supabase` fehlt oder heißt anders, oder die Variablen sind falsch geschrieben (Schritt 3). |
| App startet, zeigt aber „Supabase ist nicht konfiguriert“ | Werte in der Gruppe prüfen (URL mit `https://`, richtiger anon key). |
| `codemagic.yaml` wird nicht gefunden | Datei liegt nicht im Hauptordner des Repositories (Schritt 1, Weg B, Punkt 5). |
| `No matching profiles found` / Code signing error | Zertifikat oder App-Store-Profil fehlt in Codemagic (Schritt 5.6–5.8), das Profil ist nicht für `de.hema.app.hemaApp` oder nicht vom Typ App Store, oder es wurde nach einer Änderung an Zertifikat/App ID ungültig (neu erzeugen und erneut holen). Außerdem: API-Schlüssel heißt `hema_app_store_connect` und hat die Rolle App Manager. |
| `No suitable application records were found` beim Upload | App wurde in App Store Connect noch nicht angelegt (Schritt 5.3) oder die Bundle-ID stimmt nicht überein. |
| `Redundant Binary Upload` / Build-Nummer schon vorhanden | Einfach erneut bauen; die Build-Nummer wird automatisch erhöht. |
| App Store Connect meldet fehlende Nutzungsbeschreibung (`NSCameraUsageDescription` / `NSPhotoLibraryUsageDescription`) | Sollte nicht passieren, die Texte sind in `ios/Runner/Info.plist` eingetragen. |
| Build dauert sehr lange / Zeitüberschreitung | Erneut starten; beim ersten Lauf lädt Codemagic viele Pakete. |
| Flutter-Version nicht gefunden | In `codemagic.yaml` steht `flutter: 3.50.0`. Falls Codemagic diese Version nicht anbietet, `3.50.0` durch `stable` ersetzen. |

## Was im Projekt für iOS vorbereitet wurde

- `codemagic.yaml` mit den zwei Workflows.
- `scripts/ci_write_env_json.sh` erzeugt `env.json` aus den Codemagic-Variablen (Werte werden nie ausgegeben).
- `scripts/ci_ios_build_number.sh` bestimmt die Build-Nummer.
- `ios/Runner/Info.plist`: Texte für Kamera- und Fotozugriff ergänzt, Verschlüsselungsangabe ergänzt.
- `.gitignore` schließt `env.json`, `key.properties`, Keystores und Build-Ordner aus.

---

## Android (Google Play)

Für Android gibt es den Workflow **„Android – signed app bundle for Google Play“** (`android-play-release`). Er braucht den Upload-Keystore unter dem Namen `hema_upload_keystore` und die Variablengruppe `hema_supabase`. Schritte und Play-Console-Hinweise: `docs/ANDROID_PLAY_RELEASE.md`.
