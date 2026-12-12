# Semantische Prüfung: Heimopferrentengesetz (HOG, BGBl. I Nr. 69/2017)

Geprüfte Dateien:
- `AustrianLawLean/HOPFRG/Anspruch.lean`
- `AustrianLawLean/HOPFRG/Hoehe.lean`
- `AustrianLawLean/HOPFRG/Verfahren.lean`
- `AustrianLawLean/Fragen/Heimopferrente.lean`
- `AustrianLawLean/Faelle/Heimopferrente.lean`

Geprüfte Quellen: RIS-Normtexte (`NOR40250784`, `NOR40204774`, `NOR40260610`, `NOR40198276`, `NOR40206248`, `NOR40206249`, `NOR40193698`, `NOR40250787`, `NOR40278015`) sowie die zehn Anpassungsfaktor-Verordnungen 2018–2027 (`NOR40199104`, `NOR40209362`, `NOR40218744`, `NOR40227364`, `NOR40239062`, `NOR40247433`, `NOR40256378`, `NOR40265962`, `NOR40272341`, `NOR40281407`). Die zitierten OGH-Rechtssätze (`RS0143764`, `RS0133504`, `RS0133503`, `RS0133915`) lagen nicht als eigene Quelldateien vor und wurden daher auf Zuschreibungsdisziplin und interne Konsistenz geprüft.

---

## Überblick der Prüfpunkte (ohne Mängel)

1. **Wörtliche Gesetzeszitate:** Alle wörtlichen Zitate in `Anspruch.lean` (§ 1 Abs 1–4, § 3 Abs 1), `Hoehe.lean` (§ 2 Abs 1–2, § 19a, Art. 1 der Faktorenverordnungen) und `Verfahren.lean` (§ 5 Abs 1 und 6, § 8, § 9, § 19b Abs 1 Satz 1, § 20 Abs 2) stimmen wortgleich mit den RIS-Dateien überein (Auslassungen korrekt mit `[…]` gekennzeichnet). Ausnahme beim Geltungsbeginn von § 19a: siehe Fund 2.1.
2. **Jahresbeträge 2017–2027 nachgerechnet (§ 2 Abs 1–2, § 19a HOG):**
   - 2017: `300,00 €` (Grundbetrag)
   - 2018 (`× 1,022` nach § 19a): `300,00 × 1,022 = 306,600 €` → **`306,60 €`** (mit ASVG-Faktor `1,016`: `304,80 €`)
   - 2019 (`× 1,020`): `306,60 × 1,020 = 312,732 €` → **`312,70 €`**
   - 2020 (`× 1,018`): `312,70 × 1,018 = 318,3286 €` → **`318,30 €`**
   - 2021 (`× 1,015`): `318,30 × 1,015 = 323,0745 €` → **`323,10 €`**
   - 2022 (`× 1,018`): `323,10 × 1,018 = 328,9158 €` → **`328,90 €`**
   - 2023 (`× 1,058`): `328,90 × 1,058 = 347,9762 €` → **`348,00 €`**
   - 2024 (`× 1,097`): `348,00 × 1,097 = 381,756 €` → **`381,80 €`**
   - 2025 (`× 1,046`): `381,80 × 1,046 = 399,3628 €` → **`399,40 €`**
   - 2026 (`× 1,027`): `399,40 × 1,027 = 410,1838 €` → **`410,20 €`**
   - 2027 (`× 1,034`): `410,20 × 1,034 = 424,1468 €` → **`424,10 €`**
   Alle elf Beträge in `betrag_nach_regel` und die Rundungsregel in `einmalGerundet` stimmen exakt.
3. **Lesarten-Kennzeichnung:** Alle fünf kritischen Modellierungsentscheidungen sind ehrlich als Lesart bzw. Rechtsprechungsübernahme ausgewiesen: Fristende der Jahresfrist als Vortag des Jahrestages (`Verfahren.lean`), 28 Tage Anzeigefrist (`Verfahren.lean`), VOG-Anrechnung als Abzug nicht unter 0 (`Hoehe.lean`), sinngemäße Anwendung auf spätere Anfallszeitpunkte (`Verfahren.lean`, `Faelle/Heimopferrente.lean`) sowie die Erstreckung der Rentenvoraussetzung auf § 1 Abs 4 nach RS0143764 (`Anspruch.lean`).
4. **Ungleichungsrichtungen, beidseitige Grenzen und Vorrang feststehender Mängel:** Alle Ungleichungen (`imZeitraum`, `foldl_nicht_unter`, `kette_nie_unter_start`, `kette_waechst`, `rente_plus_vog`, `rente_hoechstens_betrag`, `beginn_spaeter_nach_antrag`, `beginn_mono`, `gebuehrtFuerMonat`, `anzeigeRechtzeitig`) weisen in die richtige Richtung; die Grenzen (`zeitraum_grenzen`, `rente_grenze`, `beginn_frist_grenzen`, `beginn_neue_rechtslage_grenzen`, `erloeschen_grenzen`, `anzeige_grenze`) sind beidseitig geprüft; feststehende Mängel gehen vor offenen Wertungen (`pruefen_zeitraum_vor_wertung`, `pruefen_rente_vor_wertung`).
5. **Wochentage und Kalenderdaten (`Faelle/Heimopferrente.lean`):** Alle vier Wochentage sind korrekt (Samstag, 15. Oktober 2022; Montag, 6. März 2023; Dienstag, 3. November 2026; Donnerstag, 3. Dezember 2026), ebenso die Fristenden (`28. Februar 2023`, `1. Dezember 2026`) und die Monatsanzahl (13 Monatsraten von März 2022 bis März 2023).

---

## Funde

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

### Klasse 2 — Direkte sachliche Widersprüche

#### Fund 2.1 — Falsches Inkrafttretensdatum für § 19a HOG im Dateikopf
- **Datei / Stelle:** `AustrianLawLean/HOPFRG/Hoehe.lean`, Dateikopf (Zeile 7)
- **Behauptung im Text:** `§ 19a (NOR40198276, ab 15. 11. 2017).`
- **Tatsächlicher RIS-Text (`sources/NOR40198276.txt`):** `BG § 19a 14.11.2017` (Inkrafttretensdatum ist der **14. November 2017**, Änderungsdatum `13.11.2017`).
- **Begründung:** Direkter sachlicher Widerspruch zum zitierten RIS-Eintrag (`15. 11. 2017` statt `14. 11. 2017`).

#### Fund 2.2 — Falsche Bezeichnung „Verbrechensopferfonds (VOG)“ im Fragetext
- **Datei / Stelle:** `AustrianLawLean/Fragen/Heimopferrente.lean`, `frage_vog_anrechnung` (Zeile 42)
- **Behauptung im Text:** „Ich bekomme vom **Verbrechensopferfonds (VOG)** einen Ersatz des Verdienstentganges von 150 € im Monat.“
- **Tatsächlicher RIS-Text (§ 2 Abs 1 Satz 2 HOG, `NOR40260610`):** „ein nach dem **Verbrechensopfergesetz (VOG)**, BGBl. Nr. 288/1972, […] erbrachter Ersatz des Verdienstentganges“.
- **Begründung:** Die Abkürzung VOG steht für das *Verbrechensopfergesetz*, nicht für einen „Verbrechensopferfonds“.

---

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

#### Fund 3.1 — `faktor_wie_pflegegeld` beweist nur 2020–2027, nicht 2019–2027
- **Datei / Stelle:** `AustrianLawLean/HOPFRG/Hoehe.lean`, `faktor_wie_pflegegeld` (Zeilen 132–135)
- **Behauptung im Docstring:** „Die Faktoren von **2019 bis 2027** sind dieselben wie in der Pflegegeldanpassung (`BPGG.Anpassung.faktor`, § 108f ASVG); sie kommen aus denselben Verordnungen.“
- **Tatsächliche Aussage im Lean-Code:** `(List.range 8).all (fun n => faktor (2020 + n) == AustrianLawLean.BPGG.Anpassung.faktor (2020 + n)) = true`.
- **Begründung:** `List.range 8` durchläuft `n = 0, …, 7`, prüft also nur die Jahre **2020 bis 2027**. Das Jahr **2019** wird vom Theorem nicht erfasst.

#### Fund 3.2 — `faktoren_ueber_eins`: Prosa behauptet „über 1,000“, Satz beweist nur `1000 ≤ f`
- **Datei / Stelle:** `AustrianLawLean/HOPFRG/Hoehe.lean`, `## Befunde` (Zeile 51) und `faktoren_ueber_eins` (Zeilen 137–138)
- **Behauptung in Befund / Docstring:** „Die zehn Faktoren des Modells liegen alle **über** 1,000 (`faktoren_ueber_eins`).“ / „Alle zehn Faktoren des Modells liegen **über** 1,000.“
- **Tatsächliche Aussage im Lean-Code:** `∀ j ∈ List.range 10, ∃ f, faktor (2018 + j) = some f ∧ 1000 ≤ f`.
- **Begründung:** Der Satz beweist nur die schwache Ungleichung `1000 ≤ f` („mindestens 1,000“), nicht das behauptete strenge `1000 < f` (auch wenn die zehn konkreten Werte tatsächlich `≥ 1015` sind).

#### Fund 3.3 — Beispiel nach `kette_waechst` wendet `kette_nie_unter_start` nicht an
- **Datei / Stelle:** `AustrianLawLean/HOPFRG/Hoehe.lean`, `example` (Zeilen 192–198)
- **Behauptung im Docstring:** „**Beispiel (Anwendung von `kette_waechst` und `kette_nie_unter_start`):** Von 2026 auf 2027 (Faktor 1,034) steigt der Betrag von 410,20 auf 424,10 Euro; **der Betrag liegt über den 300 Euro.**“
- **Tatsächliche Aussage im Lean-Code:** Bewiesen werden lediglich `kette … ≤ kette (… ++ [1034])` (via `kette_waechst`) sowie die Gleichungen `= 41020` und `= 42410`.
- **Begründung:** Weder `kette_nie_unter_start` noch ein Vergleich mit `grundbetragCent` (`30000`) wird im Beispiel aufgerufen oder bewiesen.

#### Fund 3.4 — `einmal_runden_2026` beweist Aussagen zu 2019–2025 nicht mit
- **Datei / Stelle:** `AustrianLawLean/HOPFRG/Hoehe.lean`, `## Befunde` (Zeilen 52–54) und `einmal_runden_2026` (Zeilen 210–213)
- **Behauptung in Befund / Docstring:** „Auch 2020 (318,40 statt 318,30 Euro) und 2022 (329,00 statt 328,90 Euro) weichen ab, 2019, 2021, 2023 bis 2025 nicht.“ (und in `## Befunde`: „ebenso weichen 2020 und 2022 um 10 Cent ab“).
- **Tatsächliche Aussage im Lean-Code:** `einmalGerundet [1022, 1020, 1018, 1015, 1018, 1058, 1097, 1046, 1027] = 41010 ∧ betragJahr 2026 = some 41020`.
- **Begründung:** Die Zusatzbehauptungen zu den Jahren 2019 bis 2025 sind rechnerisch richtig, werden im Lean-Satz aber nicht mitbewiesen.

---

### Klasse 4 — Kleinere Unschärfen

#### Fund 4.1 — Reine Definitionsentfaltungen (`:= rfl`) nicht als solche ausgewiesen
- **Datei / Stelle:** `AustrianLawLean/HOPFRG/Anspruch.lean`, `traeger_pension` und `traeger_sonst` (Zeilen 344–348)
- **Behauptung im Docstring:** „**Satz (§ 3 Abs 1 Z 1):** Wer Pension aus einem der fünf Systeme bezieht, wendet sich an dessen Träger.“ / „**Satz (§ 3 Abs 1 Z 2):** Alle sonstigen Antragsteller wenden sich an das Bundesamt für Soziales und Behindertenwesen.“
- **Tatsächliche Aussage im Lean-Code:** Beide Beweise sind ausschließlich `:= rfl` (unmittelbare Entfaltung von `def traeger`).
- **Begründung:** Nach `SKILL.md` (Achse 1, Punkt 6) müssen Sätze, die nur eine Definition entfalten, im Docstring ausgewiesen sein. Zudem verengt der Docstring von `traeger_pension` (und `## Befunde`, Zeile 90) „Pension, Ruhegenuss oder Rehabilitationsgeld“ (§ 3 Abs 1 Z 1 HOG) verkürzend auf „Pension“.

#### Fund 4.2 — Begründungszuschreibung an „die Entscheidung“ trotz bloßer Rechtssatz-Lektüre
- **Datei / Stelle:** `AustrianLawLean/HOPFRG/Anspruch.lean`, `## Rechtsprechung` zu RS0143764 (Zeilen 54–55 und 62–63)
- **Behauptung im Text:** Zeile 54–55 erklärt: „Gelesen sind die Rechtssätze, nicht die vollen Entscheidungstexte.“ Zeile 62–63 ergänzt dennoch: „(die Entscheidung liest ‚gleichgestellt‘ als Gleichstellung mit den Personen des Abs 1, die den Pensionsbezug verlangen)“.
- **Begründung:** Im unmittelbar davor wörtlich zitierten Rechtssatz RS0143764 kommt diese Begründung („liest ‚gleichgestellt‘ als …“) nicht vor; ohne Lektüre des Volltexts sollte sie nicht der Entscheidung zugeschrieben werden.

#### Fund 4.3 — `ruht_massnahme`: Docstring stärker als dreiwertiger Ergebnistyp `Ruhen`
- **Datei / Stelle:** `AustrianLawLean/HOPFRG/Verfahren.lean`, `ruht_massnahme` (Zeilen 243–247)
- **Behauptung im Docstring:** „Jede der drei Maßnahmen lässt den Anspruch ruhen, wenn sie auf Kosten des Bundes erfolgt, **und nicht, wenn nicht.**“
- **Tatsächliche Aussage im Lean-Code:** `ruhen (.massnahme a true) = .ruht ∧ ruhen (.massnahme a false) = .keinRuhensgrundGenannt`.
- **Begründung:** Für `aufKostenDesBundes = false` liefert das Modell bewusst `.keinRuhensgrundGenannt` („Abs 6 nennt keinen Ruhensgrund […]; ob etwas anderes gilt, sagt das Modell nicht“, Zeile 226–227), nicht `.ruhtNichtAusdruecklich`. Die Formulierung „und nicht, wenn nicht“ verwischt diese saubere Unterscheidung.

#### Fund 4.4 — `faktor_2018_abweichend`: Docstring greift auf den Folgesatz vor
- **Datei / Stelle:** `AustrianLawLean/HOPFRG/Hoehe.lean`, `faktor_2018_abweichend` (Zeilen 124–126)
- **Behauptung im Docstring:** „Für 2018 gilt der Faktor 1,022 statt des ASVG-Faktors 1,016; die Beträge sind 306,60 **und 304,80 Euro**.“
- **Tatsächliche Aussage im Lean-Code:** `faktor 2018 = some 1022 ∧ faktor 2018 ≠ some asvgFaktor2018 ∧ betragJahr 2018 = some 30660`.
- **Begründung:** Der Betrag `304,80 Euro` wird nicht in `faktor_2018_abweichend`, sondern erst im nächsten Satz `betrag_2018_bei_asvg_faktor` bewiesen.

#### Fund 4.5 — `moser_anspruch` und `moser_beginn`: Docstrings greifen jeweils auf den Folgesatz vor
- **Datei / Stelle:** `AustrianLawLean/Faelle/Heimopferrente.lean`, `moser_anspruch` (Zeilen 50–51) und `moser_beginn` (Zeilen 57–61)
- **Behauptung im Docstring:**
  - `moser_anspruch`: „Der Anspruch besteht (Annahme: Unterbringung bejaht). **Ohne Pension bestünde er noch nicht.**“
  - `moser_beginn`: „Der Beginn: Anfall 1. März 2022, Antrag am 15. Oktober 2022 […] → Beginn 1. März 2022. **Antrag am 6. März 2023 → Beginn 1. April 2023.**“
- **Tatsächliche Aussage im Lean-Code:** `moser_anspruch` beweist nur `Anspruch.pruefen moser = .anspruch` (der zweite Satz steht erst in `moser_ohne_pension`); `moser_beginn` beweist nur den Antrag am 15. 10. 2022 und das Fristende (der Antrag am 6. 3. 2023 steht erst in `moser_spaeter_antrag`).

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 4, Klasse 4: 5

---

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Dateikopf `HOPFRG/Hoehe.lean`: § 19a „ab 14. 11. 2017“ (so im RIS-Verzeichnis des Gesetzes). |
| 2.2 | `Fragen/Heimopferrente.lean`: „nach dem Verbrechensopfergesetz (VOG)“. |
| 3.1 | Docstring `faktor_wie_pflegegeld`: „2020 bis 2027“. |
| 3.2 | Prosa und Docstring: „mindestens 1,000“. |
| 3.3 | Docstring des Beispiels: Hinweis, dass „über 300 Euro“ dort nicht mitbewiesen wird. |
| 3.4 | Docstring und Befund: Abweichungen 2020 und 2022 als Nachrechnung, nicht als Satz, gekennzeichnet. |
| 4.1 | `traeger_pension`, `traeger_sonst` als Definitionsentfaltung ausgewiesen; Wortlaut „Pension, Ruhegenuss oder Rehabilitationsgeld“. |
| 4.2 | Zuschreibung an die Entscheidung gestrichen („Begründung nicht gelesen“). |
| 4.3 | Docstring `ruht_massnahme`: `keinRuhensgrundGenannt` statt „nicht“. |
| 4.4 | Docstring `faktor_2018_abweichend` verweist für 304,80 € auf `betrag_2018_bei_asvg_faktor`. |
| 4.5 | Docstrings `moser_anspruch` und `moser_beginn` auf den bewiesenen Inhalt gekürzt. |

Hinweis: Der Bericht wurde mit Gemini 4 Neon (medium) erstellt; die Rechtssätze lagen dem Prüfer nicht als Quelle vor.
