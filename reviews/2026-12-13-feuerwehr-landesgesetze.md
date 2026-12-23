# Semantische Prüfung: Feuerwehrgesetze (Wien, Tirol, Salzburg, Burgenland)

Geprüfte Dateien:
- `AustrianLawLean/WrFwG/Mitglieder.lean`, `AustrianLawLean/WrFwG/Betrieb.lean`
- `AustrianLawLean/TirLFG/Mitglieder.lean`, `AustrianLawLean/TirLFG/Kosten.lean`
- `AustrianLawLean/SbgFwG/Mitglieder.lean`, `AustrianLawLean/SbgFwG/Kosten.lean`
- `AustrianLawLean/BgldFwG/Mitglieder.lean`, `AustrianLawLean/BgldFwG/Kosten.lean`
- `AustrianLawLean/Fragen/Feuerwehr.lean`
- `AustrianLawLean/Faelle/Feuerwehreinsatz.lean`

Prüfmaßstab: `SKILL.md` (Achse 1: Rechtstext ↔ Lean-Modell; Achse 2: Prosa ↔ Lean-Satz) sowie die sechs Prüfpunkte des Auftrags.

---

## Gesamtbild zu den sechs Prüfpunkten

1. **Bestimmungen, Zahlen, Grenzen und Operatoren (alle vier Gesetze):** Keine verdrehten Ungleichungen, Rundungs- oder Arithmetikfehler im Modell (Klasse 1: 0). Alle Alters-, Frist-, Entfernungs-, Quoren-, Mehrheits-, Strafrahmen- und Versicherungssummengrenzen (`<` vs. `≤`, `2 * wahlberechtigte ≤ 3 * anwesende`, `gueltige < 2 * stimmen`, Cent-Umrechnungen) stimmen mit den zitierten Normtexten überein. Kleinere Lücke bei der beidseitigen Schwellenabsicherung in `SbgFwG/Mitglieder.lean` (siehe Klasse 4).
2. **Markierte Lesarten:** Alle im Auftrag genannten Lesarten sind ehrlich als **Lesart** ausgewiesen:
   - **Wien (`WrFwG/Mitglieder.lean`):** Höchstalter 50 Jahre (51. Lebensjahr nicht vollendet) wird explizit als Lesart gekennzeichnet und mit der engeren Lesart (`aufnahmealterEng`, `hoechstalter_lesarten`) verglichen; ebenso 4 Wochen = 28 Tage (`austrittWirksam`) und 5 Jahre bis Vortag des 5. Jahrestags (`funktionLetzterTag`).
   - **Tirol (`TirLFG/Mitglieder.lean`):** „60. Lebensjahr überschritten“ (`pflichtalterErfuellt`, ab dem Tag nach dem 60. Geburtstag via `Datum.vollendetNachAblauf`) und „doppelte Besetzung“ (`bildungMoeglich`, 20 Mitglieder) sowie Funktionsperiode (`amtsende`) und Reserveende (`reserveLetzterTag`) sind offen als Lesarten benannt.
   - **Salzburg (`SbgFwG/Mitglieder.lean`):** Median der Ortsklassen (`hoehereEinstufungMoeglich`, `hoechste_einstufung_median`: „erfüllt“ = mindestens Klasse `k`), Gruppen-Paare (`gruppen`), 3-Jahres-Wartefrist (`wiederaufnahmeAntragFruehestens`) und 2-Wochen-Einberufungsfrist (`einberufungRechtzeitig`) sind ehrlich gekennzeichnet; der Median-Satz ist mathematisch exakt.
   - **Burgenland (`BgldFwG/Mitglieder.lean`, `BgldFwG/Kosten.lean`):** Funktionsperiode im Schaltjahr wird vorbildlich in zwei Lesarten (`Ebene.periodenende` vs. `Ebene.periodenendeBisNaechsterBeginn`, `periodenende_lesarten`) gegenübergestellt; ebenso Reservestand (`reserveUebertritt`), Austritt (`austrittWirksam`), Strafregisterbescheinigung (`bescheinigungAktuell`), erste Wahl (`Kandidat.ersteWahl`) und Fristbeginn § 65 Abs 1 (`entschaedigungsantragRechtzeitig`: Einsatzende als Lesart).
3. **Salzburg § 3 Abs 1 (flache RIS-Tabelle):** Die Zuordnung der Spalten in `klasseEinwohner` (≤ 800, 2 800, 6 200, 12 000, darüber), `klasseBauten` (≤ 240, 600, 1 100, 2 000, darüber), `klasseGaestebetten` (≤ 500, 2 000, 4 000, 6 000, darüber) und `gruppen` (`1 → (2, 2)`, `2 → (3, 4)`, `3 → (4, 4)`, `4 → (4, 5)`, `5 → (5, 6)`) stimmt exakt mit dem zitierten RIS-Tabellentext überein.
4. **Ehrliche Ergebnistypen:** Wertungen (`eignung`, `leumund`, `ausruestungSichert`, `eigenerBrandschutzGefaehrdet`, `schutzGefaehrdet`, `groessereAusdehnung`, `vorsatzOderGrobeFahrlaessigkeit`, `ohneHinreichendenGrund`, `tauglich`) sind überwiegend ehrlich als `Wertung` mit Kleene-Verknüpfung („feststehend schlägt offen“) und ohne stilles `true`-Default modelliert. **Ausnahme:** `SbgFwG.Mitglieder.ueberstellungGeboten` lässt die gesetzliche Wertung „aus anderen wichtigen und berücksichtigungswürdigen Gründen“ in § 5 Abs 6 lit c stillschweigend weg und liefert `Bool := true` (siehe Klasse 2).
5. **Fragen (`Fragen/Feuerwehr.lean`) und Fall 6.30 (`Faelle/Feuerwehreinsatz.lean`):** Alle elf Antworten in `Fragen/Feuerwehr.lean` beginnen mit „Ja“, „Nein“ oder „Offen“ und stimmen inhaltlich mit den jeweiligen Theoremen überein (ein kleiner Redaktionsfehler in `frage_bgld_brand`, siehe Klasse 4). In Fall 6.30 stimmen die Altersberechnungen am 13. Dezember 2026 für Person A (geb. 15. 6. 2010 → 16 Jahre alt; Salzburg/Burgenland erfüllt, Wien nicht) und Person B (geb. 1. 6. 1962 → 64 Jahre alt; Wien zu alt, Salzburg/Burgenland geeignet, Burgenland Reservestand ab 31. 7. 2032, Tirol Aktivdienst bis Ende 2027) sowie `keller_kosten` und `hilfe_25_km` mit den bewiesenen Sätzen überein.
6. **Nicht-Leerheit:** Jedes Prädikat hat konkrete Beispiele für seine wesentlichen Ausgänge (`true`/`false` bzw. `.ja`/`.offen`/`.nein` sowie die Konstruktoren der Ergebnistypen).

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

### Klasse 2 — Direkte sachliche Widersprüche

#### 2.1 Gläubiger und Schuldner vertauscht in `## Befunde` (§ 37 Abs 5 SbgFwG 2018)
- **Datei / Stelle:** `AustrianLawLean/SbgFwG/Kosten.lean`, Zeile 34 (`## Befunde`, zu `ersatz_zulaessig_grenzen`, `unter_tarif_nie`)
- **Behauptung in der Prosa:** „**Wer den Einsatz verschuldet hat, kann zumindest den Tarifsatz fordern**; ein höherer Satz setzt einen Beschluss der Gemeindevertretung voraus.“
- **Rechtstext (§ 37 Abs 5 Satz 1 und 3):** „**Von demjenigen**, der den Einsatz der Feuerwehr verschuldet hat, **kann der Ersatz der Kosten verlangt werden** […] Für die jeweiligen Kostenersätze ist zumindest der Tarif nach der Tarifordnung gemäß Abs 7 heranzuziehen.“
- **Befund:** Gläubiger und Schuldner sind vertauscht. Nicht die Person, die den Einsatz verschuldet hat, fordert den Tarifsatz, sondern die Gemeinde/Feuerwehr fordert zumindest den Tarifsatz *von* demjenigen, der den Einsatz verschuldet hat.

#### 2.2 Gesetzliche Wertung in `ueberstellungGeboten` stillschweigend als `true` gesetzt (§ 5 Abs 6 lit c SbgFwG 2018)
- **Datei / Stelle:** `AustrianLawLean/SbgFwG/Mitglieder.lean`, Zeilen 177–188 (`ueberstellungGeboten`, `ueberstellung_grenzen`)
- **Rechtstext (§ 5 Abs 6 lit c):** Ein aktives Mitglied ist in die nicht aktive Mitgliedschaft zu überstellen, wenn es „nach mindestens fünfundzwanzigjähriger ununterbrochener und einwandfreier Dienstleistung **aus anderen wichtigen und berücksichtigungswürdigen Gründen** darum ersucht.“
- **Lean-Code:** `ueberstellungGeboten` liefert `Bool` statt `Wertung` und prüft für lit c nur `(ersuchen && 25 ≤ dienstjahre)`.
- **Befund & Gegenbeispiel:** Obwohl der Docstring (Z. 178) die Auslassung erwähnt („Wertung ‚wichtige Gründe‘ nicht modelliert: hier nur das Ersuchen“), führt der Ergebnistyp `Bool` dazu, dass `ueberstellungGeboten false false false 25 true = true` zurückgegeben wird — also eine Überstellungspflicht behauptet wird, obwohl die gesetzliche Wertung „wichtige und berücksichtigungswürdige Gründe“ fehlt bzw. offen ist. Im Docstring von `ueberstellung_grenzen` (Z. 183) wird dies ohne Einschränkung als „auf Ersuchen nach 24 Jahren nicht, nach 25 zu überstellen“ zusammengefasst. Für einen ehrlichen Ergebnistyp müsste `wichtigeGruende : Wertung` als Parameter aufgenommen und `Wertung` zurückgegeben werden (sodass bei offener Wertung `.offen` statt `true` entsteht).

---

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

#### 3.1 Zweite Hälfte des Docstrings in `amtsende_frueher` nicht mitbewiesen
- **Datei / Stelle:** `AustrianLawLean/TirLFG/Mitglieder.lean`, Zeilen 202–206 (`amtsende_frueher`)
- **Behauptung im Docstring:** „Befund: Das Amt endet nie nach der Altersgrenze **und nie nach der Funktionsperiode**.“
- **Tatsächlicher Lean-Typ:**
  ```lean
  Datum.le (amtsende geburt wahltag) (aktivdienstLetzterTag geburt) = true ∧
  (Datum.le (Datum.vortag (Datum.plusJahre wahltag 5)) (aktivdienstLetzterTag geburt) = true →
    amtsende geburt wahltag = Datum.vortag (Datum.plusJahre wahltag 5))
  ```
- **Befund:** Der erste Konjunktionszweig beweist `amtsende ≤ aktivdienstLetzterTag` („nie nach der Altersgrenze“). Der zweite Zweig beweist aber nur eine bedingte Gleichheit im `then`-Zweig (`periode ≤ aktivdienstLetzterTag → amtsende = periode`), **nicht** `Datum.le (amtsende geburt wahltag) (Datum.vortag (Datum.plusJahre wahltag 5)) = true`. Im Fall `aktivdienstLetzterTag < periode` (z. B. `geburt = ⟨1962, 6, 1⟩`, `wahltag = ⟨2026, 3, 1⟩`) ist der zweite Zweig nur leer erfüllt (`fun h' => by cases h'`), beweist also nicht `amtsende ≤ periode`.

---

### Klasse 4 — Kleinere Unschärfen

#### 4.1 Falscher Bezeichner in `## Befunde` (`GebuehrMoeglich`)
- **Datei / Stelle:** `AustrianLawLean/WrFwG/Betrieb.lean`, Zeile 54 (`## Befunde`)
- **Befund:** In Backticks wird `` `GebuehrMoeglich` `` genannt; der tatsächliche Konstruktor in `inductive Kosten` (Z. 138) heißt `Kosten.gebuehrMoeglich` (mit kleinem `g`).

#### 4.2 Zitiertes Theorem beweist nicht die konkreten Einzelwerte der Ersatzfreiheitsstrafe
- **Datei / Stelle:** `AustrianLawLean/WrFwG/Betrieb.lean`, Zeilen 51–52 (`## Befunde`) und Zeilen 194–196 (`ersatzfreiheit_hoechstens_sechs_wochen`)
- **Befund:** `## Befunde` behauptet „die Ersatzfreiheitsstrafe beträgt jeweils höchstens sechs, zwei und zwei Wochen (`ersatzfreiheit_hoechstens_sechs_wochen`)“. Das zitierte Theorem beweist aber nur die globale Obergrenze `∀ u, u.ersatzfreiheitWochen ≤ 6`, nicht die konkreten Werte `6`, `2`, `2` (dafür fehlt auch ein Beispielsatz analog zu `strafrahmen_beispiele`).

#### 4.3 Falsche Normangabe im Docstring von `neuwahlSpaetestens`
- **Datei / Stelle:** `AustrianLawLean/TirLFG/Mitglieder.lean`, Zeile 224 (`neuwahlSpaetestens`)
- **Befund:** Der Docstring zitiert „**§ 4 Abs 6 Satz 4** und Abs 8: Spätester Tag der Neuwahl nach vorzeitigem Ausscheiden: drei Monate.“ Die Dreimonatsfrist steht jedoch ausschließlich in **§ 4 Abs 8** (und ausdrücklich nur für *andere* Gründe als Abs 6). § 4 Abs 6 Satz 4 regelt die Vierwochenfrist für die Einberufung der Hauptversammlung nach Rechtskraft des Enthebungsbescheids (`einberufungSpaetestens`, Z. 227–228).

#### 4.4 Fehlende beidseitige Schwellenabsicherung in `klassen_grenzen` (§ 3 Abs 1 SbgFwG 2018)
- **Datei / Stelle:** `AustrianLawLean/SbgFwG/Mitglieder.lean`, Zeilen 127–133 (`klassen_grenzen`)
- **Befund:** Von den zwölf Klassenschwellen in `klasseEinwohner`, `klasseBauten` und `klasseGaestebetten` fehlen fünf im Beispielsatz `klassen_grenzen`. Fehlende Sätze (Vorschlag zur Ergänzung):
  - `klasseEinwohner 6200 = 3 ∧ klasseEinwohner 6201 = 4`
  - `klasseBauten 600 = 2 ∧ klasseBauten 601 = 3 ∧ klasseBauten 1100 = 3 ∧ klasseBauten 1101 = 4`
  - `klasseGaestebetten 2000 = 2 ∧ klasseGaestebetten 2001 = 3 ∧ klasseGaestebetten 4000 = 3 ∧ klasseGaestebetten 4001 = 4`

#### 4.5 Überschießender Docstring bei `wahl_quorum_grenzen`
- **Datei / Stelle:** `AustrianLawLean/SbgFwG/Mitglieder.lean`, Zeilen 223–227 (`wahl_quorum_grenzen`)
- **Befund:** Der Docstring von `wahl_quorum_grenzen` nennt „16 von 30 Stimmen gewinnen, 15 nicht;“, doch diese Aussage ist nicht Teil von `wahl_quorum_grenzen`, sondern steht erst im nachfolgenden Theorem `mehrheit_grenzen` (Z. 229–230).

#### 4.6 Doppeltes / fehlplatziertes Zitat in `frage_bgld_brand`
- **Datei / Stelle:** `AustrianLawLean/Fragen/Feuerwehr.lean`, Zeile 98 (`frage_bgld_brand`)
- **Befund:** Die Antwort lautet „Ja, aber nur für die verbrauchten Sondereinsatzmittel (Schaummittel; ‚jedenfalls zu ersetzen‘), den Einsatz selbst nicht („jedenfalls zu ersetzen“, § 64 Abs 1 Satz 2 Bgld. FwG 2019).“ Das wiederholte Zitat „jedenfalls zu ersetzen“ nach „den Einsatz selbst nicht“ ist sinnentstellend platziert; die Kostenfreiheit des Brandeinsatzes selbst folgt aus § 64 Abs 1 Satz 1 Z 1, die Ersatzpflicht für Sondereinsatzmittel aus Satz 2.

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 1, Klasse 4: 6

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 Gläubiger und Schuldner in `## Befunde` (`SbgFwG/Kosten.lean`) | Berichtigt: „Von dem, der den Einsatz verschuldet hat, kann der Ersatz … zumindest nach dem Tarif verlangt werden (die Gemeinde oder Feuerwehr fordert)“. |
| 2.2 `ueberstellungGeboten` ohne Wertung zu lit c (`SbgFwG/Mitglieder.lean`) | Der Funktion wurde der Parameter `wichtigeGruende : Wertung` gegeben; sie liefert jetzt `Wertung` (lit a und b als Tatsache, lit c als `und` mit der Wertung, beides durch `oder`). `ueberstellung_grenzen` zeigt `ja`, `offen` und `nein` für lit c. |
| 3.1 `amtsende_frueher` (`TirLFG/Mitglieder.lean`) | Der Satz beweist jetzt beide Hälften („nie nach der Altersgrenze“ und „nie nach der Funktionsperiode“) und dass das Amt mit einem der beiden Tage endet; dafür der Hilfssatz `le_total_datum`. |
| 4.1 Bezeichner `GebuehrMoeglich` (`WrFwG/Betrieb.lean`) | Zu `Kosten.gebuehrMoeglich` berichtigt. |
| 4.2 Ersatzfreiheitsstrafen nicht durch Einzelwerte belegt | Neuer Satz `ersatzfreiheit_beispiele` (6, 2, 2 Wochen); `## Befunde` nennt ihn. |
| 4.3 Normangabe `neuwahlSpaetestens` (`TirLFG/Mitglieder.lean`) | Auf § 4 Abs 8 beschränkt. |
| 4.4 Fehlende Klassengrenzen in `klassen_grenzen` | Alle zwölf Grenzen der Tabelle sind im Satz beidseitig belegt. |
| 4.5 Docstring `wahl_quorum_grenzen` | Die Mehrheitsangabe wurde entfernt (sie steht bei `mehrheit_grenzen`). |
| 4.6 Zitat in `frage_bgld_brand` | Die Antwort wurde umformuliert. |
