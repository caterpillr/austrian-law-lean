# Semantische Prüfung: Paket Bausparkassengesetz (BSpG)

Geprüfte Dateien:
- `AustrianLawLean/BSpG/Begriffe.lean` (§ 1 BSpG, `NOR40137551`; OGH RS0119033)
- `AustrianLawLean/BSpG/Zinsen.lean` (§ 7 Abs 3, § 4 Abs 2 und 3 BSpG, `NOR40020804`, `NOR40239137`)
- `AustrianLawLean/BSpG/Sicherstellung.lean` (§ 8 Abs 2 und 4, § 10 BSpG, `NOR40137553`, `NOR40068129`)
- `AustrianLawLean/Fragen/Bausparen.lean`

## Überblick der geprüften Punkte ohne Beanstandung

- **Wortlautzitate:** Alle in den Dateiköpfen zitierten Gesetzestexte (§ 1 Abs 1–5, § 4 Abs 2–3, § 7 Abs 3, § 8 Abs 2 und 4, § 10 Abs 1, 2, 3 Z 5, 4 und 5 BSpG) stimmen wörtlich mit den RIS-Texten überein.
- **Ungleichungen und beidseitige Grenzen:** Sämtliche Ungleichungen (`beleihungErlaubt`, `lebensversicherungDeckt`, `gesamtQuoteOk`, `ohneBesicherungQuoteOk`, `zwischendarlehenErlaubt`, `entnahmeErlaubt`) bilden „höchstens“, „bis zu“, „nicht übersteigen“, „nicht mehr als“ und den 3-vH-Sockel („übersteigen“) in der richtigen Richtung, ohne Rundung und ohne `Nat`-Subtraktionsunterlauf ab und sind beidseitig an der Cent-Grenze abgesichert (`beleihung_grenze`, `lebensversicherung_grenze`, `ohne_besicherung_grenze`, `gesamtquote_grenze`, `zwischendarlehen_grenze`, `entnahme_grenze`, `entnahme_unter_sockel`).
- **Zählung in § 10 Abs 5 Satz 1 BSpG:** `zaehltAufQuote` und `zaehlt_auf_quote_gdw` treffen exakt Z 2, 3, 5, 7, 8 und 9 (`true`) gegenüber Z 1, 4 und 6 (`false`).
- **Wertungs-Defaults:** Keine stillen `.ja`- oder `.nein`-Defaults in `Vorhaben`, `Einzahlung` oder `Klausel` (die zwei `Wertung`-Felder in `Klausel` haben den Default `.offen`, alle `Bool`-Felder sind Pflichtfelder).
- **Deklarierte Lesarten:** Die Lesarten zu § 7 Abs 3 Z 2 (`herabsetzungVerpflichtend`), § 10 Abs 5 (Überschneidungsfreiheit der Gruppen in `Bestand`) und § 8 Abs 4 Satz 3 (3-vH-Sockel in `entnahmeErlaubt`) sind im Quelltext ausdrücklich als Lesarten ausgewiesen (zur Cent-Gleichheit in `zufuehrungKorrekt` siehe Klasse 3).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/BSpG/Sicherstellung.lean`, `ersatz_rest_nach_deckel` (Z. 151–157)
- **Behauptung im Docstring (Z. 151–152):** „Nutzt eine Bausparkasse die Ausnahme ‚geringe Höhe‘ voll aus (genau 20 vH), bleiben für **alle Ersatzsicherheiten zusammen** höchstens weitere 20 vH.“
- **Tatsächliche Aussage im Lean-Code und Gesetz:** `ersatz_rest_nach_deckel` begrenzt `b.mitErsatz`, das laut `Bestand` (Z. 129) nur Ersatzsicherheiten nach § 10 Abs 3 Z 2, 3, 5, 7 bis 9 umfasst. Nach § 10 Abs 5 Satz 1 BSpG und `zaehlt_auf_quote_gdw` (Z. 114–116) zählen Ersatzsicherheiten nach Z 1 (Bankgarantien/Bürgschaften von Kreditinstituten), Z 4 (Haftungsübernahme Bund/Land/Mitgliedstaat) und Z 6 (Haftungsübernahme Gemeinde) **nicht** auf die 40-vH-Quote.
- **Warum Klasse 2:** Direkter sachlicher Widerspruch zu § 10 Abs 5 Satz 1 BSpG und zum eigenen Satz `zaehlt_auf_quote_gdw` (in `## Befunde`, Z. 47, ist die Einschränkung auf Z 2, 3, 5, 7 bis 9 korrekt genannt, im Docstring von `ersatz_rest_nach_deckel` fehlt sie).

### 2.2 `AustrianLawLean/BSpG/Zinsen.lean`, `## Befunde` (Z. 45–46) und `abs3_offen_bei_offener_wertung` (Z. 119–122)
- **Behauptung in Prosa:**
  - `## Befunde` (Z. 45–46): „Sind alle Tatsachen günstig und eine Wertung nicht entschieden, bleibt das Ergebnis offen; es wird nie als ‚verbindlich‘ gelesen.“
  - Docstring zu `abs3_offen_bei_offener_wertung` (Z. 119–120): „Sind alle Tatsachen günstig und ist eine Wertung nicht entschieden, bleibt das Ergebnis offen und wird nie wie ‚verbindlich‘ gelesen.“
- **Tatsächliche Aussage im Lean-Code:** Erstens beweist `abs3_offen_bei_offener_wertung` nur einen einzigen konkreten Fall (`abs3 (muster true .ja .offen true true) = .offen`), keine allgemeine Aussage. Zweitens ist die allgemeine Behauptung in der Prosa im Modell **falsch**, sobald die *andere* Wertung `.nein` ist.
- **Gegenbeispiel:** `muster true .nein .offen true true` hat alle Tatsachen günstig (`true`) und eine unentschiedene Wertung (`.offen`), ergibt aber `abs3 (muster true .nein .offen true true) = .nein` — nicht `.offen`.
- **Warum Klasse 2:** Direkter sachlicher Widerspruch zwischen der uneingeschränkten Prosa-Aussage und der Definition `abs3` (zudem beweist das Theorem nur ein Einzelbeispiel).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/BSpG/Begriffe.lean`, `## Befunde` (Z. 59–61) und `erfasst_nein_bei_fehlendem_bezug` (Z. 200–204)
- **Behauptung in Prosa:**
  - `## Befunde` (Z. 59–61): „**Eine feststehende Verneinung des Bezugs schlägt ein offenes Merkmal** (`erfasst_nein_bei_fehlendem_bezug`): Steht fest, dass ein Vorhaben keinen Wohnbezug hat, ist es nicht ‚wohnungswirtschaftlich‘, gleichgültig wie die anderen Wertungen ausgehen; ohne diese Feststellung bleibt das Ergebnis offen (`erfasst_offen_bei_offenem_bezug`).“
  - Docstring (Z. 200): „**Feststehend schlägt offen:** …“
- **Tatsächliche Aussage im Lean-Code:** `Vorhaben` (Z. 141–145) besitzt nur ein **einziges** `Wertung`-Feld (`bezug`). Es gibt kein zweites offenes Merkmal und keine „anderen Wertungen“, die geschlagen werden könnten; `erfasst ⟨v, .nein⟩ = .nein` entfaltet für die sieben betroffenen Verwendungen lediglich `v.bezug`. Außerdem beweist der Satz `erfasst = .nein` (nicht `gruppe ≠ .wohnungswirtschaftlich`), gilt ebenso für `.pflege` (wo `bezug` Pflegebedürftigkeit/Angehörige meint, nicht Wohnbezug) und schließt `.erschliessung` (Z 6, ebenfalls wohnungswirtschaftlich!) durch `h2 : v ≠ .erschliessung` ausdrücklich aus (`erfasst ⟨.erschliessung, .nein⟩ = .ja`).
- **Warum Klasse 3:** Die Prosa behauptet eine Regel („feststehend schlägt offen“, „andere Wertungen“), die im Modell mangels zweiter Wertung gar nicht stattfindet, und verengt/verfehlt den Anwendungsbereich des Satzes.

### 3.2 `AustrianLawLean/BSpG/Zinsen.lean`, `## Befunde` (Z. 47) und `abs3_monoton` (Z. 124–129)
- **Behauptung in `## Befunde` (Z. 47):** „**Monotonie** (`abs3_monoton`): Entscheidet man eine Wertung, verfeinert sich das Ergebnis.“
- **Tatsächliche Aussage im Lean-Code:** `Klausel` hat zwei `Wertung`-Felder (`sachlichGerechtfertigt` und `unabhaengigVomWillen`), aber `abs3_monoton` beweist Monotonie nur im ersten Feld (`sachlichGerechtfertigt`). Monotonie in `unabhaengigVomWillen` ist nicht bewiesen.
- **Warum Klasse 3:** Nicht mitbewiesener Teil gegenüber der allgemeinen Formulierung in `## Befunde` (der Docstring von `abs3_monoton` selbst schränkt korrekt auf die „erste Wertung“ ein).

### 3.3 `AustrianLawLean/BSpG/Sicherstellung.lean`, `zufuehrungKorrekt` (Z. 185–189)
- **Behauptung im Docstring (Z. 185–186):** „**Lesart:** ‚zu 70 vH‘ heißt genau 70 vH (weder mehr noch weniger); das Gesetz regelt die Rundung nicht, das Modell vergleicht ohne Rundung.“
- **Tatsächliche Aussage im Lean-Code:** `def zufuehrungKorrekt (mehrertrag zufuehrung : Nat) : Bool := zufuehrung * 100 = mehrertrag * 70`. Da beide Beträge ganze Cent (`Nat`) sind, ist die Gleichung äquivalent zu `zufuehrung * 10 = mehrertrag * 7`. Für 90 % aller möglichen Mehrerträge (`mehrertrag % 10 ≠ 0`) existiert **kein einziger** Cent-Betrag `zufuehrung`, für den `zufuehrungKorrekt` `true` liefert.
- **Gegenbeispiel:** Bei `mehrertrag = 101` Cent (1,01 Euro; 70 % = 70,7 Cent) gilt `zufuehrungKorrekt 101 70 = false` und `zufuehrungKorrekt 101 71 = false` (und `∀ z : Nat, zufuehrungKorrekt 101 z = false`).
- **Warum Klasse 3:** Die im Gesetz nicht geregelte Rundung wird nicht offen gelassen (etwa über `Wertung.offen`), sondern macht die Pflicht im Modell für jeden nicht durch 10 Cent teilbaren Mehrertrag unerfüllbar; `zufuehrung_grenze` (Z. 191–193) testet nur den glatten Wert `100000` Cent.

### 3.4 `AustrianLawLean/Fragen/Bausparen.lean`, `frage_massstab_unabhaengig` (Z. 36–40)
- **Behauptung in Frage/Antwort (Z. 37–39):** „Die Klausel koppelt den Zinssatz an einen Maßstab im Vertrag und sieht Erhöhung und Herabsetzung vor. Ob der Maßstab von der Bausparkasse unabhängig ist, ist noch nicht entschieden. Wirkt die Klausel dann? **Antwort:** Offen, das Modell entscheidet die Wertung nicht; die übrigen Voraussetzungen sind erfüllt.“
- **Tatsächliche Aussage im Lean-Code:** `abs3 (muster true .ja .offen true true) = .offen`.
- **Mängel:**
  1. Die Frage sagt „Zinssatz“ statt des Gesetzesbegriffs **„Einlagenzinssatz“** — § 7 Abs 3 BSpG gilt nur für den Einlagenzinssatz, nicht für den Darlehenszinssatz (§ 4 Abs 1 Z 2 BSpG). Außerdem fehlen die gesetzlichen Begriffe „Verbraucher“, „verpflichtend“ und „verbindlich“ („Wirkt die Klausel dann?“).
  2. Die Frage sagt nichts dazu, ob der Maßstab **sachlich gerechtfertigt** ist; der Lean-Satz setzt dennoch stillschweigend `sachlichGerechtfertigt = .ja` ein (bei `.nein` wäre das Ergebnis `.nein`, nicht `.offen`).
- **Warum Klasse 3:** Wesentliche Voraussetzung (`sachlichGerechtfertigt = .ja`) wird im Lean-Satz ohne Grundlage in der Frage fixiert, und der Kernbegriff „Einlagenzinssatz“ wird auf „Zinssatz“ verallgemeinert.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/BSpG/Begriffe.lean`, Dateikopf (Z. 7–8)
- **Text:** „§ 1 BSpG (`NOR40137551`, in Kraft seit 1. April 2012, zuletzt geändert durch BGBl. I Nr. 103/2005 für Abs 1, 4 und 5).“
- **Befund:** Laut RIS (`NOR40137551`) wurde § 1 BSpG zuletzt durch **BGBl. I Nr. 22/2012** (in Kraft seit 1. April 2012) geändert, was auch Abs 1 (Satz 3) betrifft; die Angabe „zuletzt geändert durch BGBl. I Nr. 103/2005 für Abs 1, 4 und 5“ ist für Abs 1 ungenau.

### 4.2 `AustrianLawLean/BSpG/Begriffe.lean`, `Vorhaben` (Z. 137)
- **Text:** „Z 3 und Z 4 ‚für die in Z 1 oder 2 genannten Zwecke‘“
- **Befund:** § 1 Abs 3 Z 4 BSpG lautet im RIS „für unter **Z 1 bis 3** genannte Zwecke“ (nicht nur Z 1 oder 2). In `Verwendung.abloese` (Z. 95) ist es richtig zitiert, im Docstring von `Vorhaben` (Z. 137) verkürzt.

### 4.3 `AustrianLawLean/BSpG/Begriffe.lean`, `## Befunde` (Z. 55–58) und `glaeubiger_unabhaengig` (Z. 180–183)
- **Text:** `## Befunde` (Z. 55–56): „Nach RS0119033 bleibt der Minderjährige als Vertragspartner Gläubiger, **wer immer einzahlt** und ob die Zuwendung wirksam war.“
- **Befund:** OGH RS0119033 behandelt konkret Einzahlungen des *Erziehungsberechtigten* (im Namen des Minderjährigen oder als Drittzahler iSd § 1422 ABGB), nicht beliebige Dritte; entsprechend hat `Person` (Z. 159–164) auch nur die zwei Konstruktoren `.minderjaehriger` und `.erziehungsberechtigter`. Zudem ist `glaeubiger_unabhaengig` eine reine Definitionsentfaltung (`rfl`), ohne dass dies im Docstring ausgewiesen ist.

### 4.4 `AustrianLawLean/BSpG/Begriffe.lean`, `example` (Z. 216–218)
- **Text:** „Jede Gruppe wird erreicht; `sonstiges` ist die einzige Verwendung ohne Gruppe.“
- **Befund:** Das `example` prüft nur 4 der 10 Konstruktoren von `Verwendung` (`.wohngebaeude`, `.bildung`, `.pflege`, `.sonstiges`) und zeigt daher nicht, dass `sonstiges` die *einzige* Verwendung ohne Gruppe ist (auch wenn dies für `gruppe` zutrifft).

### 4.5 `AustrianLawLean/BSpG/Sicherstellung.lean`, `## Befunde` (Z. 53–54)
- **Text:** „Bei Bauspareinlagen von 10 000 000 Euro ist ein Fonds von 300 000 Euro der Sockel; darüber liegende Beträge sind frei, ein Cent mehr nicht.“
- **Befund:** In `entnahme_grenze` (Z. 203–204) beträgt der Fonds 350 000 Euro und die zulässige Entnahme 50 000 Euro (50 000,01 Euro sind unzulässig). Da `## Befunde` weder die Fondshöhe noch die 50 000 Euro nennt, hängt „ein Cent mehr nicht“ grammatikalisch in der Luft.

### 4.6 `AustrianLawLean/Fragen/Bausparen.lean`, `frage_nur_senken` (Z. 29–34)
- **Text:** „Mein Bausparvertrag sagt, die Bausparkasse **darf** den Einlagenzinssatz nach unten anpassen … **Antwort:** Nein, ohne verpflichtende Erhöhung ist die Klausel für einen Verbraucher nach § 7 Abs 3 BSpG nicht verbindlich, **gleichgültig ob der Maßstab sonst unbedenklich ist**.“
- **Befund:** Erstens codiert der Lean-Term `muster true .ja .ja false true` eine *verpflichtende* Herabsetzung (`herabsetzungVerpflichtend = true`), obwohl die Frage nur ein Dürfen („darf“) nennt (am Ergebnis `.nein` ändert das wegen `erhoehungVerpflichtend = false` nichts). Zweitens beweist `frage_nur_senken` nur diesen einen Fall mit unbedenklichem Maßstab, nicht die allgemeine Unabhängigkeit vom Maßstab (diese beweist `Zinsen.ohne_erhoehung_nein`).

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 4, Klasse 4: 6

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 2.1 | Docstring von `ersatz_rest_nach_deckel` auf die Ersatzsicherheiten eingeschränkt, die auf die Quote zählen (Abs 3 Z 2, 3, 5, 7 bis 9). |
| 2.2 | Prosa berichtigt; der Einzelfall-Satz ersetzt durch die allgemeinen Sätze `abs3_offen_wenn` und `abs3_nein_bei_verneinung` (mit Beispielen). |
| 3.1 | Befund und Docstring umformuliert (keine „feststehend schlägt offen“-Behauptung für ein einzelnes Feld); der Verweis geht auf `sonstiges_nie_erfasst`. |
| 3.2 | `abs3_monoton_unabhaengig` für die zweite Wertung ergänzt; Befund nennt beide Sätze. |
| 3.3 | `zufuehrungKorrekt` auf Rundung auf den Cent gelesen (Lesart ausgewiesen); `zufuehrung_erfuellbar`, `zufuehrung_gerundet`, `zufuehrung_genau_nur_bei_zehntel` neu. |
| 3.4 | Fragen auf „Einlagenzinssatz“, „Verbraucher“, „sachlich gerechtfertigt“, „verbindlich“ umgestellt. |
| 4.1 | Angabe zur letzten Änderung gestrichen (nicht gegen die Änderungsgesetze geprüft). |
| 4.2 | Docstring von `Vorhaben`: Z 4 „für unter Z 1 bis 3 genannte Zwecke“. |
| 4.3 | Befund genauer („erziehungsberechtigte Person“) und als „ausgewiesen“ gekennzeichnet. |
| 4.4 | Satz `nicht_genannt_gdw` ergänzt. |
| 4.5 | Befund mit den Zahlen von `entnahme_grenze`. |
| 4.6 | Frage auf eine verpflichtende Herabsetzung umformuliert (passend zum Lean-Term). |
