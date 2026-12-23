# Medieval Fencing Masters

(Projektname im Code: HEMA-App / `hema_app`; Package-/Bundle-ID bleiben `de.hema.app…`.)

Offline-first Flutter-App (Android + iOS) für historische Fechtquellen,
Techniken und Training. Texte liegen lokal in SQLite (Drift, FTS5) und
werden per Delta-Sync aus dem Supabase-Projekt geladen. Die UI liest
ausschließlich aus der lokalen Datenbank, sodass der letzte Stand auch
ohne Netz verfügbar ist. Scans werden nicht synchronisiert; für Meyer
1570 zeigt die App nur externe Digitalisat-Links (z. B. UB Leipzig, BSB).

## Voraussetzungen

- Flutter SDK **stable** (entwickelt mit Flutter 3.50.0 / Dart 3.14.0)
- Für Geräte-Builds: Android SDK bzw. Xcode (nicht Teil dieses Gerüsts)
- Eine lokale `env.json` mit der öffentlichen Projekt-URL und dem
  Anon-/Publishable-Key (siehe unten)

## Einrichtung

```bash
git clone <repo> hema-app
cd hema-app
flutter pub get
cp env.json.example env.json
# SUPABASE_URL und SUPABASE_ANON_KEY eintragen. Die Datei ist gitignored.
```

`env.json`:

```json
{
  "SUPABASE_URL": "https://YOUR_PROJECT.supabase.co",
  "SUPABASE_ANON_KEY": "YOUR_ANON_OR_PUBLISHABLE_KEY"
}
```

Schlüssel niemals im Quellcode hartkodieren. Die App liest sie über
`--dart-define-from-file=env.json` oder über die Umgebungsvariablen
`SUPABASE_URL` und `SUPABASE_ANON_KEY`.

## Starten

```bash
flutter run --dart-define-from-file=env.json
# oder
./tool/run_dev.sh
```

In VS Code/Cursor liegt eine Launch-Konfiguration unter
`.vscode/launch.json`.

Ohne gültige Credentials startet die App im lokalen Modus (leerer
Katalog, bereits angelegte Trainingseinheiten bleiben erhalten).

## Tests und Analyse

```bash
flutter analyze
flutter test
# Live-Sync (nur lesend) gegen die echte Datenbank:
flutter test test/content_sync_readonly_test.dart --name "read-only"
```

Der Sync-Test lädt `env.json` bzw. die Umgebungsvariablen, zieht die
öffentlichen Content-Tabellen per Anon-Key (RLS) und schreibt die
Zählwerte nach `docs/screenshots/sync_report.json`.

## Web

`web/sqlite3.wasm` und `web/drift_worker.js` gehören zur jeweiligen Drift-Version
(siehe `pubspec.lock`, aktuell 2.35.4) und können bei Bedarf mit
`./tool/download_drift_web_assets.sh` erneut geladen werden. Dokumentation:
https://drift.simonbinder.eu/platforms/web/

```bash
flutter build web --release --dart-define-from-file=env.json --no-web-resources-cdn
python3 tool/serve_web.py --bind 127.0.0.1 --port 4173
# oder direkt:
flutter run -d chrome --dart-define-from-file=env.json
```

`tool/serve_web.py` setzt den MIME-Typ `application/wasm` sowie die Header
`Cross-Origin-Opener-Policy: same-origin` und
`Cross-Origin-Embedder-Policy: credentialless` (für Drift/OPFS; ohne Header
fällt Drift auf IndexedDB zurück).

Eine ausführliche Testanleitung (öffentlicher Preview-Link, Emulator,
Simulator, Testkonto) steht in `TESTING.md`.

Ein Linux-Desktop- oder Debug-APK-Build setzt clang/CMake/ninja bzw.
JDK plus Android-SDK voraus.

`flutter analyze` kann unter Flutter 3.50 Hinweise ausgeben, dass
`package:flutter/material.dart` zugunsten von `package:material_ui`
veraltet sei. Das sind Infos, keine Fehler.

## Architektur

```
lib/
  main.dart / app.dart     Start, ProviderScope, MaterialApp.router
  config/app_config.dart   URL + Anon-Key aus dart-define / Umgebung
  l10n/                    ARB DE + EN (flutter gen-l10n)
  routing/app_router.dart  go_router, Bottom-Navigation, Detail-Routen
  data/local/              Drift-Schema, FTS5, lokale Trainingseinheiten
  data/sync/               ContentMapper + ContentSyncService (Delta)
  data/repositories/       UI-Leseschicht nur gegen SQLite
  ui/                      Screens und Pflicht-Widgets (Attribution, KI)
```

**Navigation** (drei Tabs plus Details):

- `/masters`, `/masters/:id`
- `/sources`, `/sources/works/:id`, `/sources/techniques`, `/sources/techniques/:id`
- `/training`

**Sync.** `content_sync_state.content_version` wird mit einem lokalen
Wasserzeichen verglichen. Es werden nur Zeilen mit größerer
`content_version` geholt und per Upsert in Drift geschrieben. Danach
werden die FTS5-Indizes für Passagen und Techniken neu aufgebaut.
Nicht synchronisiert: `manuscript_pages`, `scan_packages`, `media_assets`
und nutzereigene Tabellen.

**Pflichtregeln in der UI.** Jeder Datensatz zeigt Quelle und Lizenz
(`AttributionWidget`: Urheber, Lizenz, Link). KI-/redaktionelle Texte
mit `is_ai_generated` oder `review_status = unreviewed` tragen den
sichtbaren Hinweis „(KI-generiert)“.

**Training.** Einheiten entstehen lokal in Drift und funktionieren
offline. Eine Synchronisation nach `training_sessions` ist vorbereitet
(`pendingRemoteSync`), setzt aber ein späteres Login voraus. Auth ist
derzeit ein Platzhalter.

## Anmeldung und Training-Sync

Die App läuft weiter ohne Konto (offline, nur lokale Einheiten). Über das
Konto-Icon (AppBar, auch im Training-Tab) erreichst du `/account`:

- E-Mail + Passwort: Registrieren, Anmelden, Abmelden
- „Passwort vergessen?“ sendet eine Reset-Mail
- Magic Link (OTP) mit demselben Redirect

Die Session wird von `supabase_flutter` lokal gespeichert und automatisch
erneuert. Nach dem Login (und erneut bei Netz-Rückkehr bzw. App-Resume)
werden lokale Einheiten mit `pendingRemoteSync` nach `training_sessions`
und `session_entries` hochgeladen; Remote-Einheiten des Users kommen
herunter. Konflikte: **last-write-wins** über `updated_at`. Die lokale
UUID ist zugleich die Remote-ID (client-generierte UUIDs sind erlaubt).

### Was im Supabase-Dashboard einzustellen ist

Die MCP-Tools können die gehosteten Auth-Einstellungen nicht lesen oder
schreiben. Bitte prüfe unter
[Authentication → URL Configuration](https://supabase.com/dashboard/project/cvilhsdhvmjbqwsghnrk/auth/url-configuration):

- **Site URL:** z. B. eine spätere Web-URL oder vorerst
  `de.hema.app://login-callback`
- **Additional Redirect URLs:** unbedingt
  `de.hema.app://login-callback`
  (Android- und iOS-Deep-Link sind in der App bereits hinterlegt)

Unter **Authentication → Providers → Email**:

- **Confirm email:** Wenn an, muss nach der Registrierung der Posteingang
  bestätigt werden, bevor ein Login möglich ist. Für den ersten internen
  Test kann die Bestätigung ausgeschaltet werden.
- **SMTP:** Magic Link, Bestätigung und „Passwort vergessen“ brauchen
  einen funktionierenden Mailversand (Project Settings → Auth / SMTP).
  Ohne SMTP kommen diese Mails nicht an.

## Suche

Das Suchicon in der AppBar (Bücher, Techniken, Training) öffnet
`/search`. Die Suche läuft **offline** gegen die lokale FTS5-Datenbank
(Debounce 300 ms). Varianten wie Hau/Hauw, u/v, ä/ae, Kreutz/Kreuz werden
beim Indexieren und in der Anfrage ergänzt. Treffer sind nach Techniken
und Passagen gruppiert, mit Snippet, Werk und Folio; Tippen öffnet das
Detail. Quelle/Lizenz erscheinen auch in den Treffern; KI-Text ist farblich und kursiv gekennzeichnet.

## Bekannte Lücken des Gerüsts

- Keine Tombstones: gelöschte Remote-Zeilen bleiben lokal liegen, bis
  ein Force-Sync die Tabellen ersetzt (aktuell nur Upsert).
- Auth-Mails (Magic Link, Reset, Bestätigung) hängen am Dashboard-SMTP.
- Die Suche hebt nur die eingegebene Schreibweise hervor, nicht alle
  historischen Varianten im Snippet.
- Kein Caching von Scans (gewollt).

## Lizenz

Der **Quellcode** steht unter der [MIT-Lizenz](LICENSE) (Kim Markus Lorenzen).

Nicht von dieser Lizenz erfasst:

- **Inhalte der App** (Quellentexte, Transkriptionen, Übersetzungen, Bilder
  und Faksimiles). Sie liegen nicht in diesem Repository, sondern werden aus
  dem Katalog geladen. Es gelten die Lizenzen der jeweiligen Quellen, die die
  App bei jedem Datensatz anzeigt.
- **Name und Symbol** „Medieval Fencing Masters" (`assets/branding`). Wer den
  Code für eine eigene App verwendet, nimmt bitte einen eigenen Namen und ein
  eigenes Symbol.
- Drittkomponenten behalten ihre Lizenz, z. B. three.js in
  `assets/pose/LICENSE-three.txt`.
