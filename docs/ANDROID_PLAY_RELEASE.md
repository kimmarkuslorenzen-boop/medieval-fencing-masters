# Android: Release für Google Play

## 1. Upload-Keystore

Play verlangt ein signiertes App Bundle (`.aab`). Release-Builds brechen jetzt ab, wenn `android/key.properties` fehlt; es gibt keinen Debug-Fallback mehr.

**Hast du schon einen Keystore** (von der bisherigen APK)? Dann nimm genau diesen. Sonst:

```bash
keytool -genkeypair -v -keystore hema-upload.keystore -alias hema-upload \
  -keyalg RSA -keysize 2048 -validity 10000
```

Bewahre Datei **und** beide Passwörter getrennt vom Projekt auf (Passwortmanager, Sicherungskopie). Niemals ins Repository (steht in `.gitignore`). Bei „Play App Signing“ (Standard bei neuen Apps) ist dies nur der **Upload-Schlüssel**; den eigentlichen App-Signaturschlüssel verwaltet Google.

## 2. Keystore in Codemagic hinterlegen

1. Codemagic → **Teams → Code signing identities → Android keystores** (die Menübezeichnung kann leicht abweichen).
2. Keystore-Datei hochladen, Passwörter und Alias eintragen.
3. **Referenzname: `hema_upload_keystore`** (genau so; er steht in `codemagic.yaml`).
4. Die Variablengruppe `hema_supabase` (SUPABASE_URL, SUPABASE_ANON_KEY) wird auch hier benutzt.

## 3. Bundle bauen

Codemagic → **Start new build** → Workflow **„Android – signed app bundle for Google Play“** (`android-play-release`). Das Ergebnis `app-release.aab` liegt unter den Artefakten. Die Versionsnummer (`versionCode`) ist die Build-Nummer aus `pubspec.yaml` plus dem Codemagic-Zähler, sie steigt also bei jedem Build.

Der Workflow führt zuerst `flutter test` aus. Schlägt ein Test fehl, entsteht kein Bundle.

## 4. Play Console

1. App anlegen. Die **App-ID (`de.hema.app.hema_app`) lässt sich später nicht mehr ändern.**
2. Erstes Bundle manuell hochladen (Interner Test). Danach kann Codemagic optional automatisch hochladen (Block `google_play` in `codemagic.yaml`, Dienstkonto nötig).
3. Zielversion prüfen: Neue Apps und Updates müssen Android 16 (API-Level 36) oder höher ansprechen. Flutter setzt das im Standard; falls die Konsole beim Upload meckert, `targetSdk` in `android/app/build.gradle.kts` anheben.
4. Pflichtangaben: Datenschutzerklärung (öffentliche URL, siehe `docs/DATENSCHUTZ.md`), Datensicherheit, Inhaltseinstufung, Zielgruppe, Trader-Status, Kontakt-E-Mail, Store-Eintrag (Icon 512×512, Feature-Grafik 1024×500, mindestens zwei Screenshots, Texte DE/EN).
5. **Privates Entwicklerkonto, erstellt nach dem 13.11.2023:** vor dem Produktionszugang ein geschlossener Test mit mindestens 12 Testern, die 14 Tage am Stück eingetragen sind (besser 15–20 einladen).
6. Trinkgeld-Produkte anlegen: `docs/TRINKGELD_EINRICHTUNG.md`.

## 5. Angaben für das Formular „Datensicherheit“ (zu prüfen)

Stand der Code-Analyse für 1.03:

- Die App lädt den Katalog (Meister, Bücher, Texte, Bilder) aus Supabase herunter. Dabei erfährt der Server technisch die IP-Adresse.
- Konto und Anmeldung sind ausgeblendet (`kShowAccount = false`). Der Abgleich von Trainingsdaten läuft nur mit Anmeldung und findet deshalb nicht statt.
- Eigene Notizen, Bilder, Posen und Training bleiben auf dem Gerät. Export und Import geschehen nur auf Wunsch der Nutzerin oder des Nutzers (Teilen-Dialog).
- Kamera/Fotos: nur für eigene Bilder, lokal gespeichert.
- Käufe (Trinkgeld) wickelt Google Play ab.

Bitte vor dem Ausfüllen mit dem tatsächlichen Stand der Supabase-Einstellungen abgleichen (z. B. ob dort Zugriffsprotokolle geführt werden).
