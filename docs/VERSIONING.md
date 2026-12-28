# Versionierung

Ab Build 2 (14.12.2026) heißt die App **Medieval Fencing Masters** und trägt den sichtbaren Versionsnamen **1.0**.

## Regel

- Jeder weitere Build, der an Kim geht (APK, Web-Preview), zählt den Versionsnamen um 0.01 hoch: **1.0 → 1.01 → 1.02 → … → 1.09 → 1.10 → 1.11 → …**
- **2.0** gibt es nur auf Kims ausdrückliches Kommando.
- Die Build-Nummer (Android `versionCode`, iOS `CFBundleVersion`) steigt mit jedem Build um 1 und sinkt nie.

| Build | Versionsname | pubspec `version:` |
|------:|:-------------|:-------------------|
| 1 | 0.1.0 (vor 1.0) | `0.1.0+1` |
| 2 | **1.0** | `1.0.0+2` |
| 3 | 1.01 | `1.1.0+3` |
| 4 | 1.02 | `1.2.0+4` |
| 5 | 1.03 | `1.3.0+5` |
| 6 | 1.04 | `1.4.0+6` |

## Wo die Version steht (alle vier gemeinsam ändern)

1. `lib/config/app_version.dart`: `kAppVersionName` (z. B. `'1.01'`) und `kAppBuildNumber`. Die App zeigt daraus „Version 1.01“ unter *Über die App*.
2. `pubspec.yaml`: `version: <semver>+<build>`. pub verlangt drei Zahlen, darum gilt die feste Abbildung `1.0 → 1.0.0`, `1.01 → 1.1.0`, `1.12 → 1.12.0` (`semverForVersionName`). Den Namen „1.1“ gibt es nicht; nach 1.09 folgt 1.10.
3. `android/app/build.gradle.kts`: `versionName = "1.01"`. `versionCode` kommt aus der Build-Nummer in pubspec; bei `--split-per-abi` addiert Flutter je ABI 1000/2000/4000.
4. `ios/Runner/Info.plist`: `CFBundleShortVersionString` = `1.01`. `CFBundleVersion` kommt aus der Build-Nummer.

`test/app_version_test.dart` prüft, dass die vier Stellen zusammenpassen und der Name gültig ist.

## Gültigkeit

- Android `versionName`: freier Text, `1.01` ist gültig.
- iOS `CFBundleShortVersionString`: bis zu drei durch Punkte getrennte Ganzzahlen, nur Ziffern und Punkte. `1.0` und `1.01` sind gültig; iOS vergleicht die Teile als Zahlen, also `1.01` = `1.1`. Weil die Reihe nur hochzählt (1.09 → 1.10), bleibt die Reihenfolge eindeutig: 1.10 > 1.09.

## APK-Größe (arm64 < 25 MB)

Seit 1.0 ist der Spielraum knapp (Build 2: 24.873.778 Bytes). Deshalb:

- Splash- und Launcher-Bitmaps unter `android/app/src/main/res` sind WebP
  (bzw. mit `pngquant` verkleinerte PNG); die `drawable-night-*`-Kopien
  entfallen (Nacht-Splash nutzt dieselben Bilder, gleiche Farbe #1B1B1D).
- Nach `dart run flutter_native_splash:create` oder
  `dart run flutter_launcher_icons` diese Schritte wiederholen (PNG → WebP,
  Nacht-Ordner löschen), sonst wächst die APK um ~2 MB.
- Das About-Icon ist ein eigenes 256-px-Asset (`about_icon.png`); die
  1024-px-Quelle `app_icon.png` wird nicht mit ausgeliefert.
