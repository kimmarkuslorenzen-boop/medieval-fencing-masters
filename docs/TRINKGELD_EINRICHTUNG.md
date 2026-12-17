# Trinkgeld einrichten (Google Play und App Store)

Seit Version 1.03 gibt es im Menü ⋮ den Punkt **„Entwickler unterstützen“** (nur in der Android- und iOS-App). Er bietet drei freiwillige Trinkgeld-Beträge als **verbrauchbare In-App-Produkte** an. Es werden keine Funktionen freigeschaltet. Die Preise stellt der jeweilige Store ein; die App zeigt nur an, was der Store liefert. Einen PayPal- oder anderen externen Zahlungslink gibt es nicht mehr.

Solange die Produkte im Store nicht angelegt sind, zeigt das Fenster „Trinkgeld ist auf diesem Gerät gerade nicht verfügbar“. Das ist kein Fehler.

## Die drei Produkte (in beiden Stores gleich)

| Produkt-ID (exakt so) | Typ | Anzeigename DE | Anzeigename EN | Preisvorschlag |
|---|---|---|---|---|
| `tip_small` | verbrauchbar / consumable | Kleines Trinkgeld | Small tip | 1,99 € |
| `tip_medium` | verbrauchbar / consumable | Mittleres Trinkgeld | Medium tip | 4,99 € |
| `tip_large` | verbrauchbar / consumable | Großes Trinkgeld | Large tip | 9,99 € |

Die Preise sind nur ein Vorschlag; entscheide selbst. Die IDs stehen in `lib/tips/tip_store.dart` (`kTipProductIds`). Wer sie ändert, muss Code und Stores gemeinsam ändern.

Beschreibungstext (Vorschlag): „Freiwilliges Trinkgeld für die Entwicklung der App. Schaltet keine Funktionen frei.“ / „Voluntary tip to support development of the app. Does not unlock any features.“

## Google Play

Voraussetzungen: Play-Console-Konto, App angelegt, **Zahlungsprofil (Händlerkonto)** mit Bankverbindung eingerichtet. Wenn die Konsole nach einer Trader-Erklärung fragt, beantworte sie. Bei Monetarisierung zeigt Google deine volle Anschrift öffentlich an.

1. Lade zuerst ein App Bundle dieser Version (1.03 oder neuer) in einen Test-Track hoch (z. B. „Interner Test“). Erst dann lassen sich In-App-Produkte anlegen, weil Google die Billing-Berechtigung im hochgeladenen Bundle prüft. Die Billing-Bibliothek bringt diese Berechtigung selbst mit.
2. Play Console → deine App → **Mit Google Play Geld verdienen / Monetize → Produkte → In-App-Produkte → Produkt erstellen**.
3. Produkt-ID `tip_small` (genau so, nicht änderbar), Name, Beschreibung, Preis eintragen, speichern und **aktivieren**. Das Gleiche für `tip_medium` und `tip_large`.
4. **Testen:** Play Console → **Einstellungen → Lizenztests**: dein Google-Konto als Lizenztester eintragen. Die App über den Link des internen Tests aus dem Play Store installieren (nicht per APK) und ein Trinkgeld kaufen. Testkäufe werden nicht abgerechnet.

Hinweis: Die genauen Bezeichnungen der Menüs können sich bei Google ändern.

## App Store (iOS)

Voraussetzungen: Apple Developer Program, **Paid Applications Agreement** unterschrieben (nur der Account Holder kann das), Bankverbindung und Steuerformular (für Entwickler außerhalb der USA meist W-8BEN) in App Store Connect hinterlegt.

1. App Store Connect → **Business → Verträge** (Agreements): Paid Apps Agreement prüfen. Der Status muss „Aktiv“ sein.
2. Deine App → **Monetarisierung → In-App-Käufe** (In-App Purchases) → **Erstellen**.
3. Typ **Verbrauchbar** (Consumable), Referenzname frei (z. B. „Trinkgeld klein“), Produkt-ID `tip_small`, Preisstufe wählen. Lokalisierung für Deutsch und Englisch mit Anzeigename und Beschreibung ergänzen.
4. Für die Prüfung verlangt Apple einen Screenshot des Trinkgeld-Fensters und kurze Prüfhinweise („Voluntary tip, unlocks no features“). Beim ersten Mal reichst du die Produkte zusammen mit einer App-Version ein.
5. **Testen:** App Store Connect → **Benutzer und Zugriff → Sandbox** → Sandbox-Tester anlegen. Auf dem iPhone mit diesem Tester anmelden (Einstellungen → App Store → Sandbox-Konto) und die App über TestFlight installieren. Sandbox-Käufe kosten nichts.
6. Sollte der Build meckern, dass „In-App Purchase“ fehlt: im Apple-Developer-Portal beim App-Identifier `de.hema.app.hemaApp` die Capability „In-App Purchase“ aktivieren. Normalerweise ist sie standardmäßig an, und eine eigene Entitlements-Datei braucht es dafür nicht.

## Wie die App einen Kauf behandelt

- Das Paket `in_app_purchase` spricht unter Android Google Play Billing und unter iOS StoreKit an.
- Ein Kauf ist **verbrauchbar**: man kann beliebig oft Trinkgeld geben. Unter Android wird der Kauf automatisch verbraucht und bestätigt (Google erstattet unbestätigte Käufe nach drei Tagen), unter iOS schließt die App die Transaktion ab.
- Nicht abgeschlossene Käufe (z. B. wenn die Zahlung länger dauert) meldet der Store, sobald das Trinkgeld-Fenster das nächste Mal geöffnet wird.
- Der Entwickler erhält keine personenbezogenen Daten des Käufers in der App; Umsätze siehst du in den Berichten der Stores.

## Offen / bitte selbst prüfen

- Gebührensatz der Stores und steuerliche Behandlung der Einnahmen (Steuerberater fragen).
- Richtlinien der Stores zu Trinkgeld vor jeder Einreichung kurz gegenlesen. Apple erlaubt Trinkgeld an Entwickler über In-App-Kauf (Richtlinie 3.1.1).
