# Testen der HEMA-App

Kurzantleitung, um die aktuelle Version selbst zu bedienen (Web, Android-Emulator, iOS-Simulator).

## 1. Web-Link (schnellster Weg)

Öffne im Browser (Desktop oder Handy):

**https://diamond-runner-0t70d.ship.place/**

Der erste Start dauert ein paar Sekunden (CanvasKit + Katalog-Sync). Danach solltest du drei Meister sehen (Talhoffer, Meyer, Liechtenauer). Unten rechts kann ein Hinweis „Hosted on ship.page“ stehen; den kannst du schließen.

**Der Link ist temporär.** Er läuft voraussichtlich bis **Dienstag, 1. Dezember 2026, 20:14 Uhr (Europe/Berlin)** ab und ändert sich nicht, solange die Seite nicht neu veröffentlicht wird. Er hängt nicht an einem Prozess auf der Entwicklungsmaschine.

Bitte prüfe mindestens:

1. App startet, nach dem Sync erscheinen die **Meister**. Bei Hans Talhoffer steht das Datum **fl. 1433–1467**.
2. Alle drei Tabs: **Meister**, **Quellen / Techniken**, **Training** (Training zeigt „kommt bald“; der Login ist aus der Hauptnavigation ausgeblendet).
3. Einen Meister öffnen (Talhoffer oder Meyer): Biografie und darunter direkt die **Kapitel** (bei mehreren Werken mit Werktitel als Abschnittskopf; keine eigene Works-Ebene mehr). Ein Kapitel öffnen, z. B. Meyer **Langschwert / Huten / Ochs**, **Pflug**, **Tag**, **Langort** oder **Kronhau**: pro Passage die Folio-Angabe als Kopf sowie getrennte Blöcke **Originaltext (Transkription)** und **Moderne Übersetzung**. Bei vorhandener Übersetzung steht das Label **KI-generiert / ungeprüft** direkt unter der Überschrift; fehlt sie, steht **Übersetzung folgt**. Die frühere Box „Historische Quellen“ (Archivnamen oben) ist entfernt; Autor/Quelle **Wiktenauer** bleibt im Lizenzhinweis.
4. Bei Meyer-Ochs erscheinen nach der Passage die Holzschnitt-Tafeln (Figur B) mit sichtbarer, verlinkter Quelle und Lizenz ("Bild: Scan der ..., gemeinfrei"). Antippen öffnet die Vollbild-/Zoom-Ansicht. Weitere Tafeln: Langort Figur A, Einhorn Figur E, Zwerchhau/Windhau Figur H, Tag Figur C.
5. Der Lizenzhinweis ist als Klartext formuliert (z. B. „Text: Transkription von …, frei nutzbar mit Namensnennung (CC BY 4.0)“) und hat ein Info-Icon **Was bedeutet das?**.
6. Oben rechts **DE | EN** umschalten; die Übersetzung folgt der App-Sprache (wo noch keine Übersetzung vorliegt, steht „Übersetzung folgt“ / „Translation forthcoming“).
7. Die Suche unter **Meister** (Suchfeld) liefert Treffer, z. B. nach „Talhoffer“.
8. Eine Technik öffnen; der Lizenzhinweis sowie ggf. **KI-generiert / ungeprüft** müssen sichtbar sein.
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

## 3. Android-Emulator

Nur auf deinem Rechner, nicht in dieser Entwicklungsumgebung (kein vollständig eingerichtetes Android-SDK).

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

## 4. iOS-Simulator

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
- **Authentication → URL Configuration**: Für den Web-Test muss die Preview-URL in **Redirect URLs** stehen, z. B. `https://diamond-runner-0t70d.ship.place/` (und ggf. `http://localhost:4173/` bzw. `http://localhost:*/` für lokale Läufe). Der App-Deep-Link `de.hema.app://login-callback` gilt für Android/iOS, nicht für den Browser.

Ohne Konto bleibt die App nutzbar; Trainingseinheiten liegen dann nur lokal im jeweiligen Browser bzw. auf dem Gerät.

## Bekannte Einschränkungen im Web

- Die öffentliche Preview setzt keine COOP/COEP-Header; Drift fällt dann auf IndexedDB zurück (in den Tests hat der Katalog trotzdem geladen). Lokal mit `tool/serve_web.py` sind die Header gesetzt (OPFS, falls der Browser das unterstützt).
- Magic Link und Passwort-Reset brauchen die oben genannte Redirect-URL plus SMTP. Der Deep-Link `de.hema.app://login-callback` öffnet auf dem Handy nicht die Web-App.
- Die App nutzt Hash-Routen (`/#/masters`, `/#/search?q=zornhau`, …).
- Im Web kann die untere Navigation den letzten Listeninhalt leicht überdecken; der FAB „Neue Einheit“ wird kurz vom Snackbar verdeckt.
- Private- oder Tracking-Schutz-Modi können persistente Speicherung einschränken.
