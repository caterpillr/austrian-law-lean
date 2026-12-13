# Semantische Prüfung: Berufsbezeichnungen vier Gesundheitsberufe (HebG, MTDG, PsychThG, PsychG)

Geprüfte Dateien:
* `AustrianLawLean/HebG/Berechtigung.lean` (gegen `NOR40243905`, `NOR40243911`)
* `AustrianLawLean/MTDG/Berechtigung.lean` (gegen `NOR40264008`, `NOR40264062`)
* `AustrianLawLean/PsychThG/Berechtigung.lean` (gegen `NOR40261779`, `NOR40261826`)
* `AustrianLawLean/PsychG/Berechtigung.lean` (gegen `NOR40155190`, `NOR40155191`)
* `AustrianLawLean/Fragen/Gesundheitsberufe.lean`

## Überblick der unauffälligen Prüfpunkte

* **Wörtliche Kopfzitate:** Alle in den Abschnitten `Zitate:` im Dateikopf wörtlich (`„…“`) zitierten Normteile der vier Module stimmen wortgenau mit den RIS-Texten (`NOR40243905`, `NOR40243911`, `NOR40264008`, `NOR40264062`, `NOR40261779`, `NOR40261826`, `NOR40155190`, `NOR40155191`) überein.
* **Ungleichungen und Implikationsrichtungen:** Alle Ungleichungen (`250 ≤ betrag ∧ betrag ≤ 5000` in `PsychThG.Berechtigung.strafeZulaessig`, `300 ≤ ects` in `PsychG.Berechtigung.berechtigt`) sowie die Richtungen der bewiesenen Sätze (`verboten_genau_ohne_berechtigung`, `taeuschend_immer_verboten`, `strafe_grenzen`, `grenze_300_ects`) sind korrekt herum formuliert.
* **Markierung der Lesarten:** Sowohl „Der Beruf ist die Einheit (Lesart)“ in `AustrianLawLean/MTDG/Berechtigung.lean` (Zeilen 36–39, ausdrücklich mit „Ein Rechtssatz dazu liegt nicht vor“) als auch „Der Titel ist ein Nachweis, kein Tätigkeitsrecht (Lesart)“ in `AustrianLawLean/PsychG/Berechtigung.lean` (Zeilen 38–41) sind ehrlich als Lesarten gekennzeichnet und nicht als Rechtssätze ausgegeben.

---

## Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2: Direkte sachliche Widersprüche

### 2.1 Falschzitat „diesen“ im Befund des MTD-Moduls
* **Datei / Zeilen / Abschnitt:** `AustrianLawLean/MTDG/Berechtigung.lean`, Zeilen 36–37 (`## Befunde`, „Der Beruf ist die Einheit (Lesart)“).
* **Behauptung im Text:** „§ 3 Abs 1 und § 57 Abs 1 Z 3 knüpfen die Berechtigung an ‚diesen‘ Beruf.“
* **Tatsächlicher RIS-Wortlaut:** Das wörtlich in Anführungszeichen gesetzte Wort „diesen“ kommt weder in § 3 Abs 1 (`NOR40264008`) noch in § 57 Abs 1 Z 3 (`NOR40264062`) vor. § 3 Abs 1 spricht von „zur Ausübung **eines** gehobenen medizinisch-therapeutisch-diagnostischen Gesundheitsberufs“, „in Ausübung **ihres** Berufs“ und „die **entsprechende** Berufsbezeichnung gemäß § 1 Abs. 1“; § 57 Abs 1 Z 3 spricht von „einer der in diesem Bundesgesetz festgelegten Berufsbezeichnungen“ bzw. „eine solche Berufsbezeichnung“.

---

## Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 Fehlende Hypothese `taeuschend = false` im Docstring von `verstoss_ohne_berechtigung`
* **Datei / Zeilen / Bezeichner:** `AustrianLawLean/PsychThG/Berechtigung.lean`, Zeilen 98–107 (`verstoss_ohne_berechtigung`).
* **Behauptung im Docstring:** „Ohne Berechtigung und ohne Ausnahme ist der Titel verboten, und nur dann.“
* **Tatsächliche Aussage im Lean-Code:** Der Satz lautet
  `verstoss_ohne_berechtigung (p : Person) (h : p.hinweisNichtausuebung = false) (ht : p.taeuschend = false) : verstoss p = true ↔ p.fuehrtBezeichnung = true ∧ p.berechtigt = false`.
  Er trägt neben `h` die wesentliche Zusatzhypothese `ht : p.taeuschend = false`, die der Docstring verschweigt, obwohl der Satz über `verstoss` (nicht bloß `titelVerstoss`) spricht.
* **Gegenbeispiel (ohne `ht`):** Für `p = { berechtigt := true, fuehrtBezeichnung := false, hinweisNichtausuebung := false, taeuschend := true }` gilt `verstoss p = true`, obwohl `p.berechtigt = true` und `p.fuehrtBezeichnung = false`.

### 3.2 Unvollständige Tatbestandsvoraussetzungen der Ausnahme nach § 8 Abs 4 PThG 2024
* **Datei / Zeilen / Bezeichner:** `AustrianLawLean/PsychThG/Berechtigung.lean`, Zeilen 72–73 (`Person.hinweisNichtausuebung`).
* **Behauptung im Docstring:** „Ausnahme nach § 8 Abs 4 (Berufsende, Ruhen oder Ausübung im Ausland, mit Hinweis auf die Nichtausübung).“
* **Tatsächlicher RIS-Wortlaut (`NOR40261779`):** § 8 Abs 4 PThG 2024 verlangt zusätzlich zwei wesentliche Voraussetzungen: (1) die Person muss **Berufsangehörige/r** sein und (2) **„sofern kein Bezug zu einer inländischen Berufsausübung gegeben ist“**. Beides fehlt in der Beschreibung des Feldes und wird auch unter `## Nicht modelliert` nicht ausgewiesen.
* **Gegenbeispiel:** Eine ehemalige Psychotherapeutin, die ihre Bezeichnung mit Hinweis auf Nichtausübung im Zusammenhang mit einer inländischen Berufsausübung verwendet, erfüllt § 8 Abs 4 nicht, würde aber bei unkritischer Ausfüllung nach dem Docstring als `hinweisNichtausuebung := true` (straffrei) eingeordnet.

### 3.3 Überzogene Aussage „300 genügen“ und unvollständige Umsetzung von § 4 Abs 1 PlG 2013
* **Datei / Zeilen / Bezeichner:** `AustrianLawLean/PsychG/Berechtigung.lean`, Zeilen 35–37 (`## Befunde`, `grenze_300_ects`) und Zeilen 60–64 (`berechtigt`).
* **Behauptung im Text:** „Das Studium der Psychologie berechtigt nach § 4 Abs 1 nur mit mindestens 300 ECTS-Anrechnungspunkten. 299 Punkte reichen nicht, 300 genügen.“ Entsprechend definiert `berechtigt (ects : Nat) (anderer : Bool) : Bool := decide (300 ≤ ects) || anderer` die Berechtigung nach Abs 1 allein über `300 ≤ ects`.
* **Tatsächlicher RIS-Wortlaut (`NOR40155190`):** § 4 Abs 1 verlangt kumulativ, dass die Person (a) an einer anerkannten inländischen oder EU-/EWR-/Schweizer postsekundären Bildungseinrichtung, (b) das Studium der Psychologie, (c) mit mindestens 300 ECTS-Anrechnungspunkten **und** (d) **erfolgreich absolviert** hat. Diese weiteren Voraussetzungen sind weder im Modell noch unter `## Nicht modelliert` ausgewiesen.
* **Gegenbeispiel:** Wer 300 ECTS-Punkte gesammelt hat, das Studium aber noch nicht erfolgreich abgeschlossen hat (oder es an einer nicht anerkannten Drittstaatsuniversität absolviert hat), ist nach § 4 Abs 1 nicht berechtigt, erhält im Modell aber `berechtigt 300 false = true`.

### 3.4 Uneingeschränktes „Ja“ und nicht mitbewiesener Gegenschluss in `frage_psychotherapeutin_ruhend`
* **Datei / Zeilen / Bezeichner:** `AustrianLawLean/Fragen/Gesundheitsberufe.lean`, Zeilen 30–35 (`frage_psychotherapeutin_ruhend`).
* **Behauptung in Frage/Antwort:** „Ja. Nach § 8 Abs 4 PThG 2024 dürfen Berufsangehörige, die ihre Tätigkeit beendet haben, die Bezeichnung mit einem Hinweis auf die Nichtausübung weiterhin führen. Ohne diesen Hinweis wäre es nach § 8 Abs 6 und § 55 Abs 4 eine Verwaltungsübertretung.“
* **Tatsächlicher RIS-Wortlaut und Lean-Code:**
  1. Die Antwort unterschlägt die gesetzliche Voraussetzung des § 8 Abs 4 PThG 2024 (`NOR40261779`) **„sofern kein Bezug zu einer inländischen Berufsausübung gegeben ist“** (und die Frage spricht nur von abgeschlossener Ausbildung, nicht eindeutig von der Eigenschaft als Berufsangehörige). Gegenbeispiel: Bei Bezug zu einer inländischen Berufsausübung ist das Führen trotz Hinweis unzulässig.
  2. Der zweite Antwortsatz („Ohne diesen Hinweis wäre es … eine Verwaltungsübertretung“) wird von `frage_psychotherapeutin_ruhend` nicht mitbewiesen; der Satz prüft ausschließlich `hinweisNichtausuebung := true` (`= false`).

### 3.5 Unvollständige Gesetzesbegründung und nicht mitbewiesene Teile in `frage_logopaedin_berechtigt`
* **Datei / Zeilen / Bezeichner:** `AustrianLawLean/Fragen/Gesundheitsberufe.lean`, Zeilen 23–28 (`frage_logopaedin_berechtigt`).
* **Behauptung in der Antwort:** „Ja. Wer für den MTD-Beruf berechtigt ist, führt dessen Bezeichnung nach § 3 Abs 1 MTD-Gesetz 2024 (Pflicht); das Führen ohne Berechtigung ist nach § 3 Abs 5 Z 1 verboten.“
* **Tatsächlicher RIS-Wortlaut und Lean-Code:**
  1. Nach § 3 Abs 1 MTD-Gesetz 2024 (`NOR40264008`) besteht die Führungspflicht nur **„in Ausübung ihres Berufs“**, nicht allgemein.
  2. Der Satz `frage_logopaedin_berechtigt` beweist nur `uebertretungTitel { berechtigt := true, fuehrtBezeichnung := true } = false`. Weder die Führungspflicht (im Modell ergibt `uebertretungTitel { berechtigt := true, fuehrtBezeichnung := false }` ebenfalls `false`) noch das Verbot ohne Berechtigung werden mitbewiesen.

### 3.6 Nicht modellierte Geldstrafe, fehlende Subsidiarität und verkürzte Begründung in `frage_psychologin_299_ects`
* **Datei / Zeilen / Bezeichner:** `AustrianLawLean/Fragen/Gesundheitsberufe.lean`, Zeilen 37–42 (`frage_psychologin_299_ects`).
* **Behauptung in der Antwort:** „Nein. Nach § 4 Abs 1 Psychologengesetz 2013 braucht es mindestens 300 ECTS-Anrechnungspunkte. Mit 299 fehlt ein Punkt; das Führen ist nach § 5 eine Verwaltungsübertretung mit Geldstrafe bis zu 15 000 Euro.“
* **Tatsächlicher RIS-Wortlaut und Lean-Code:**
  1. Die Geldstrafe bis zu 15 000 Euro ist weder im Theorem noch überhaupt im Modul `AustrianLawLean/PsychG/Berechtigung.lean` modelliert.
  2. § 5 PlG 2013 (`NOR40155191`) enthält eine Subsidiaritätsklausel („sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung erfüllt“), die in der Antwort fehlt.
  3. Die Formulierung „Mit 299 fehlt ein Punkt“ verkürzt § 4 Abs 1 um das Erfordernis des erfolgreich abgeschlossenen Studiums (bloßes Sammeln von 300 ECTS reicht nicht).

---

## Klasse 4: Kleinere Unschärfen

### 4.1 Nicht existierender Bezeichner `strafe_zulaessig` in `## Befunde`
* **Datei / Zeilen / Bezeichner:** `AustrianLawLean/PsychThG/Berechtigung.lean`, Zeile 48 (`## Befunde`).
* **Befund:** In `## Befunde` steht „Strafe mit Untergrenze (`strafe_zulaessig`)“. Ein Bezeichner `strafe_zulaessig` existiert im Modul nicht; die Definition heißt `strafeZulaessig` (Zeile 95), der zugehörige Grenzwertsatz heißt `strafe_grenzen` (Zeile 116).

### 4.2 Fehlende beidseitige Absicherung der Höchststrafen (HebG, MTDG) und fehlende Strafmodellierung (PsychG)
* **Dateien / Zeilen / Bezeichner:**
  * `AustrianLawLean/HebG/Berechtigung.lean`, Zeilen 66–67 (`hoechststrafeEuro := 3600`);
  * `AustrianLawLean/MTDG/Berechtigung.lean`, Zeilen 69–70 (`hoechststrafeEuro := 5000`);
  * `AustrianLawLean/PsychG/Berechtigung.lean`, Zeilen 2, 19–23 (Modultitel „und Strafe (§ 4 Abs 1 bis 4, § 5 …)“, Zitat von § 5 mit „bis zu 15 000 Euro“).
* **Befund:** In `HebG.Berechtigung` und `MTDG.Berechtigung` sind `hoechststrafeEuro` ungenutzte Konstanten ohne Prüf-Funktion, Rechenbeispiel oder beidseitige Grenzabsicherung. In `PsychG.Berechtigung` fehlt die 15 000-Euro-Obergrenze im Lean-Code vollständig.
* **Vorschlag fehlender Sätze (analog `PsychThG.Berechtigung.strafe_grenzen`):**
  * `HebG.Berechtigung`: `def strafeZulaessig (betrag : Nat) : Bool := decide (betrag ≤ hoechststrafeEuro)` und `theorem strafe_grenze : strafeZulaessig 3600 = true ∧ strafeZulaessig 3601 = false := by decide`.
  * `MTDG.Berechtigung`: `def strafeZulaessig (betrag : Nat) : Bool := decide (betrag ≤ hoechststrafeEuro)` und `theorem strafe_grenze : strafeZulaessig 5000 = true ∧ strafeZulaessig 5001 = false := by decide`.
  * `PsychG.Berechtigung`: `def hoechststrafeEuro : Nat := 15000`, `def strafeZulaessig (betrag : Nat) : Bool := decide (betrag ≤ hoechststrafeEuro)` und `theorem strafe_grenze : strafeZulaessig 15000 = true ∧ strafeZulaessig 15001 = false := by decide`.

### 4.3 Falsche Gesetzesabkürzungen im Kopf / in der Judikatur-Abfrage und fehlender Verweis auf Abs 2 in `## Nicht modelliert`
* **Dateien / Zeilen:**
  * `AustrianLawLean/PsychG/Berechtigung.lean`, Zeilen 6, 30 und 47;
  * `AustrianLawLean/PsychThG/Berechtigung.lean`, Zeile 36.
* **Befund:**
  1. `PsychG/Berechtigung.lean` nennt im Kopf (Zeile 6) die Abkürzung `PsyG` und sucht in `## Rechtsprechung` (Zeile 30) nach `"PsychG §4"`; die amtliche RIS-Abkürzung laut `NOR40155190`/`NOR40155191` lautet **`PlG 2013`**. Ebenso sucht `PsychThG/Berechtigung.lean` (Zeile 36) nach `"PsychThG §8"` statt **`PThG 2024`** (`NOR40261779`). Ein falsches Suchkürzel kann „0 Treffer“ erzeugen, obwohl Judikatur existieren könnte.
  2. `PsychG/Berechtigung.lean`, Zeile 47 (`## Nicht modelliert`) nennt für `anderer` nur „(Abs 3, Nostrifizierung)“ und lässt **Abs 2** (Magister/Doktorat) weg, obwohl der Docstring von `berechtigt` (Zeile 61) und das Beispiel in Zeile 96 Abs 2 ausdrücklich einschließen.

### 4.4 Kleinere Unschärfen in `Fragen/Gesundheitsberufe.lean` (`frage_hebamme_ohne_ausbildung`, Satzname `frage_psychotherapeutin_ruhend`)
* **Datei / Zeilen / Bezeichner:** `AustrianLawLean/Fragen/Gesundheitsberufe.lean`, Zeilen 16–21 (`frage_hebamme_ohne_ausbildung`) und Zeile 33 (`frage_psychotherapeutin_ruhend`).
* **Befund:**
  1. In `frage_hebamme_ohne_ausbildung` nennt die Antwort „mit einer Geldstrafe bis zu 3 600 Euro“, was im Theorem `uebertretungTitel … = true` nicht mitgeprüft wird; zudem schildert die Frage eine aktive Geburtshilfe-Tätigkeit („Ich helfe Frauen bei der Geburt“), die zusätzlich § 54a Abs 1 Z 1 HebG berührt, worauf die Antwort nicht hinweist.
  2. Der Satzname `frage_psychotherapeutin_ruhend` (Zeile 33) verweist auf das Ruhen (§ 8 Abs 4 Z 2 PThG 2024), während Frage und Antwort die Beendigung der Berufstätigkeit (§ 8 Abs 4 Z 1) schildern.

### 4.5 Ungenaue Paragrafenzuordnungen in `## Nicht modelliert` des MTD-Moduls
* **Datei / Zeilen:** `AustrianLawLean/MTDG/Berechtigung.lean`, Zeilen 43–44 und 48 (`## Nicht modelliert`).
* **Befund:**
  1. Zeilen 43–44 fassen § 3 Abs 3 und Abs 4 als „Ausbildungsbezeichnungen (§ 3 Abs 3 und Abs 4: Zusatzbezeichnungen nach Sonderausbildung oder Spezialisierung)“ zusammen; laut `NOR40264008` regelt Abs 3 EWR-/Schweizer Ausbildungsbezeichnungen, Abs 4 hingegen Zusatzbezeichnungen nach Sonderausbildung oder Spezialisierung.
  2. Zeile 48 führt § 57 Abs 1 Z 4 unter „Tätigkeitsverbote“ auf, obwohl Z 4 laut `NOR40264062` auch Zuwiderhandlungen gegen § 3 Abs 5 (Bezeichnungsrecht) umfasst.

### 4.6 Nicht ausgewiesene Definitionsentfaltungen in `HebG.Berechtigung` und `MTDG.Berechtigung`
* **Dateien / Zeilen / Bezeichner:**
  * `AustrianLawLean/HebG/Berechtigung.lean`, Zeilen 73–82 (`verboten_genau_ohne_berechtigung`, `fuehrung_ohne_taetigkeit`);
  * `AustrianLawLean/MTDG/Berechtigung.lean`, Zeilen 76–85 (`verboten_genau_ohne_berechtigung`, `fuehrung_ohne_taetigkeit`).
* **Befund:** Beide Sätze entfalten in beiden Modulen unmittelbar die Definitionen `fuehrungVerboten` bzw. `uebertretungTitel`, weisen dies aber in ihren Docstrings nicht ausdrücklich aus.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 6, Klasse 4: 6

---

## Erledigung

Alle 15 Funde (Klasse 2 bis 4) sind behoben; Klasse 1 war leer. Dateien: `AustrianLawLean/HebG/Berechtigung.lean`, `AustrianLawLean/MTDG/Berechtigung.lean`, `AustrianLawLean/PsychThG/Berechtigung.lean`, `AustrianLawLean/PsychG/Berechtigung.lean`, `AustrianLawLean/Fragen/Gesundheitsberufe.lean`.

| Fund | Erledigung |
|---|---|
| 2.1 falsches Zitat „diesen“ (MTDG) | Anführungszeichen entfernt, Lesart als Paraphrase formuliert. |
| 3.1 fehlende Annahme `taeuschend = false` (PThG) | Docstring nennt beide Annahmen; ohne sie gilt der Satz nicht. |
| 3.2 Ausnahme § 8 Abs 4 ohne „kein Bezug zu einer inländischen Berufsausübung“ (PThG) | Bedingung als Tatsache des Aufrufers im Feld-Docstring und im Befund. |
| 3.3 § 4 Abs 1 PlG ohne „erfolgreich absolviert“ | Docstring und Befund: erfolgreicher Abschluss und anerkannte Einrichtung sind Annahmen des Aufrufers. |
| 3.4 Frage zur Psychotherapeutin mit Gegenschluss | Antwort mit Annahme „kein Bezug zu einer inländischen Berufsausübung“; Satz heißt jetzt `frage_psychotherapeutin_nicht_praktiziert`. |
| 3.5 Logopädinnen-Frage: Führungspflicht nicht bewiesen | Antwort nennt die Pflicht als solche und sagt, dass der Satz nur das Führen mit Berechtigung prüft. |
| 3.6 Strafe und Subsidiarität in der PsychG-Frage | Geldstrafe als `hoechststrafeEuro = 15000` mit `strafe_grenze` modelliert; Subsidiarität und Annahme des erfolgreichen Abschlusses in Frage und Modul genannt. |
| 4.1 Bezeichner `strafe_zulaessig` im Befund | Im Befund auf `strafeZulaessig` und `strafe_grenze` korrigiert. |
| 4.2 Höchststrafen ohne Grenzsatz | `strafeZulaessig` und `strafe_grenze` in HebG (3 600), MTDG (5 000) und PsychG (15 000). |
| 4.3 falsche Suchkürzel und fehlendes Abs 2 | Abfragen mit RIS-Kürzeln wiederholt (PThG 2024 §8, PlG 2013 §4, MTDG §3); Kopf PsychG nennt PlG 2013; Abs 2 in „Nicht modelliert“. Ergebnis: MTDG §3 Vwgh 3 Treffer, alle zur Vorgängerfassung, nicht ausgewertet. |
| 4.4 Hebammen-Frage mit Geburtshilfe, Satzname | Frage nur noch zum Titel; Hinweis, dass Tätigkeit (§ 54a Abs 1 Z 1) nicht geprüft wird; Satzname bereinigt. |
| 4.5 Paragrafenzuordnung in „Nicht modelliert“ (MTDG) | § 3 Abs 3 (EWR-Ausbildung) und Abs 4 (Zusatzbezeichnung) getrennt; § 57 Abs 1 Z 4 nennt § 3 Abs 5 als Ganzes nicht modelliert. |
| 4.6 Definitionsentfaltungen nicht ausgewiesen | Docstrings als „ausgewiesen“ gekennzeichnet (HebG, MTDG, PThG, PsychG). |
