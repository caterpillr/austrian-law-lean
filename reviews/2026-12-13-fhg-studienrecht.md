# Semantische Prüfung: Paket FHG (`Zugang`, `Beitrag`, `Anerkennung`, `Pruefungen`), `Fragen/Fachhochschule` und `Faelle/Fachhochschulstudium`

Geprüfte Dateien:
* `AustrianLawLean/FHG/Zugang.lean`
* `AustrianLawLean/FHG/Beitrag.lean`
* `AustrianLawLean/FHG/Anerkennung.lean`
* `AustrianLawLean/FHG/Pruefungen.lean`
* `AustrianLawLean/Fragen/Fachhochschule.lean`
* `AustrianLawLean/Faelle/Fachhochschulstudium.lean`

Maßstab: `SKILL.md` (Prüfachse 1: Rechtstext & Judikatur ↔ Lean-Modell; Prüfachse 2: Prosa ↔ Lean-Satz; Fehlerklassen 1 bis 4).

---

## Kurzbefund zu den Schwerpunkten

* **Richtungstests & Monotonie (Klasse 1):** Alle Ungleichungen, Äquivalenzen und Monotoniesätze (`bachelor_monoton`, `master_monoton`, `zusatz_frist_hoechstens_drittes_semester`, `zulaessig_gdw_hoechstbetrag`, `pruefe_mono`, `gesamt_hoechstens_90`, `hoechstausmass_summe`, `summe_bindet_erst_ueber_90`, `zulaessig_mono`, `pflicht_monoton`, `antrittMoeglich_iff`, `lage_satzung_mono`, `drei_antritte`, `jahrWiederholungMitRS_monoton`) weisen die richtige Richtung auf. Keine Klasse-1-Funde.
* **`Anerkennung.zaehltFuerDeckel`:** Die Zuordnung der vier Tatbestände des § 78 Abs 1 Z 2 UG (`lit. b` und `lit. c` → `true`; `lit. a` und `lit. d` → `false`) entspricht dem Verweis in § 12 Abs 3 FHG. Die fachliche Einschränkung innerhalb von lit. b und lit. c fehlt jedoch in `Herkunft` und in `## Nicht modelliert` (siehe Klasse 3).
* **`Zugang.bachelor` und `Zugang.master`:** Beide dreiwertigen Falltabellen sind logisch vollständig, exakt und monoton (einschließlich `(.offen, .ja)` mit `zusatzNoetig = false` → `.ohneAuflage` und `(.offen, .ohneAuflage)` → `.ohneAuflage`).
* **`Pruefungen.lage`:** Die Zählung (`0` = Erstantritt, `1` = erste Wiederholung, `2` = zweite Wiederholung, `3..2+z` = Satzung, darüber `keineMehr`) bildet § 18 Abs 1 und Abs 3 FHG zahlenmäßig korrekt ab; im Docstring von `Lage.ersteWiederholung` besteht aber ein Widerspruch zur Mitverwendung für Gesamtprüfungen (siehe Klasse 3).
* **Spannung § 18 Abs 4 FHG (2019 vs. 2021) und Judikatur (`RS0132735`, `RS0132736`, `VwGH Ro 2014/10/0034`):** Die drei Rechtssätze werden sauber wiedergegeben und nicht überdehnt. Dass `RS0132736` zur Fassung 2019 erging („ist möglich“, „zu beantragen“) und eine Übertragung auf die geltende Fassung ab 2021 („steht … das Recht … zu“, „bekannt zu geben“) eine Analogie ist, wird über den Parameter `uebertragung : Wertung` in `jahrWiederholungMitRS` transparent und logisch sauber modelliert. Lediglich die Bezeichnung „Antrag“ im Befundtext und Satznamen vermischt alte und neue Terminologie (siehe Klasse 4).
* **Ehrliche Ergebnistypen & Defaults:** Alle `structure`-Felder sind Pflichtfelder ohne versteckte Defaults. `Wertung` (`.offen`), `Beitrag.Ergebnis` (`.nichtGeregelt`), `Zugang.rueckerstattungPflicht` und `Pruefungen.Lage.keineMehr` vermeiden grundsätzlich unehrliche `true`-Ausgaben.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/FHG/Zugang.lean` (`letztesSemester`, `zusatzRechtzeitig`, `zusatz_frist_hoechstens_drittes_semester`, Zeilen 62–64, 262–288) sowie `AustrianLawLean/Fragen/Fachhochschule.lean` (`frage_zusatzpruefungen_frist`, Zeilen 39–44)
* **Gesetzestext (§ 4 Abs 8 Satz 1 und 2 FHG):** „Studienanfängerinnen und Studienanfänger mit einschlägiger beruflicher Qualifikation haben die vorgeschriebenen Zusatzprüfungen entweder **vor Aufnahme des Studiums** abzulegen oder **bis zu einem bestimmten Zeitpunkt des Studiums**, **jedenfalls** vor Eintritt in das zweite Studienjahr, nachzuweisen. Im Falle eines berufsbegleitend organisierten Studiums kann eine angemessene Verlängerung dieser Frist **bis längstens** Ende des dritten Semesters vorgesehen werden.“
* **Behauptung im Docstring / Befund:** `zusatz_frist_hoechstens_drittes_semester` (Zeilen 284–285) behauptet: „Die Verlängerung geht nie über das dritte Semester hinaus **und die Grundregel nie unter das zweite**.“ `zusatz_frist_grenze` (Zeile 273) erklärt den Nachweis im zweiten Semester pauschal für rechtzeitig; ebenso `Fragen/Fachhochschule.lean` (`frage_zusatzpruefungen_frist`, Zeile 40: „ohne vorgesehene Verlängerung jedenfalls vor dem zweiten Studienjahr, also bis Ende des zweiten Semesters“).
* **Tatsächliche Aussage im Lean-Code:** `letztesSemester` gibt starr `2` (bzw. `3`) zurück; `zusatzRechtzeitig false false 2` liefert bedingungslos `true`.
* **Warum das ein Widerspruch ist:** § 4 Abs 8 normiert eine gesetzliche **Höchstfrist** („jedenfalls vor Eintritt in das zweite Studienjahr“ / „bis längstens Ende des dritten Semesters“), keine Mindestfrist zugunsten der Studierenden. Das Curriculum oder die Fachhochschule kann den Nachweis bereits **vor Aufnahme des Studiums** (Semester 0) oder zu einem früheren Zeitpunkt (z. B. Ende 1. Semester) verlangen, und auch eine Verlängerung bei berufsbegleitendem Studium muss nicht das volle dritte Semester ausschöpfen. Die Aussage „die Grundregel [geht] nie unter das zweite“ widerspricht dem Wortlaut des § 4 Abs 8 Satz 1 direkt; unter `## Nicht modelliert` ist diese Verkürzung nicht offengelegt.
* **Gegenbeispiel:** Verlangt ein Curriculum die Zusatzprüfungen vor Aufnahme des Studiums (`s = 0`), ist ein Nachweis im 2. Semester verspätet, obwohl `zusatzRechtzeitig false false 2 = true` liefert.

### 2.2 `AustrianLawLean/FHG/Anerkennung.lean` (`## Befunde`, Zeilen 52–53, zu `pflicht`)
* **Behauptung im Befund:** „fehlt der Antrag, gibt es keine Pflicht (`pflicht_ohne_antrag`), steht ein wesentlicher Unterschied fest, gibt es sie nicht (`pflicht_unterschied`), **sonst ist das Ergebnis offen**.“
* **Tatsächliche Aussage im Lean-Code:** `pflicht` (Zeilen 184–185) lautet `if !antrag then .nein else Wertung.nicht wesentlicheUnterschiede`.
* **Gegenbeispiel:** Für `antrag = true` und `wesentlicheUnterschiede = .nein` (feststehend kein wesentlicher Unterschied) ergibt `pflicht true .nein = .ja` (so auch in `pflicht_beispiele`, Zeile 197), **nicht** `.offen`. Der Befund unterschlägt den positiven Pflichtfall und widerspricht damit dem eigenen Code.

### 2.3 `AustrianLawLean/FHG/Beitrag.lean` (`pruefe`, Zeilen 94–105)
* **Gesetzestext (§ 2 Abs 2 Satz 2 und 3 FHG):** Satz 2 begrenzt Beiträge für die erfasste Drittstaatengruppe (§ 64 NAG, außerhalb der Personengruppenverordnung) auf „höchstens kostendeckende Beiträge“. Satz 3 bestimmt ausdrücklich: „Die betragliche Einschränkung **des ersten Satzes** gilt nicht für Bildungsaktivitäten von Erhaltern, die ausschließlich in Drittstaaten angeboten und durchgeführt werden.“
* **Tatsächliche Aussage im Lean-Code:** `pruefe` prüft `if f.ausschliesslichDrittstaat then .nichtGeregelt` (Zeile 100) **vor** dem Zweig für Satz 2 (`else if f.drittstaatOhnePersonengruppe && f.aufenthaltStudierende`, Zeile 101).
* **Warum das ein Widerspruch ist:** Durch diese Prüfungsreihenfolge schaltet Satz 3 im Modell nicht nur die betragliche Einschränkung des ersten Satzes (363,36 Euro), sondern auch die Kostendeckungsgrenze des **zweiten Satzes** aus, obwohl der Wortlaut ausdrücklich nur „des ersten Satzes“ nennt. Diese Ausweitung ist weder durch den Wortlaut gedeckt noch als Lesart ausgewiesen.
* **Gegenbeispiel:** Für `f := { beispielDrittstaat with ausschliesslichDrittstaat := true }` (mit `kostenCent = 900000`) liefert `pruefe f 900001` `.nichtGeregelt` statt `.unzulaessig` nach Satz 2.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/FHG/Zugang.lean` (`reife_ja`, Zeilen 145–148)
* **Behauptung im Docstring:** „Befund: Jede der Urkunden Z 1, 2, 4 genügt für die Reife; **ohne Urkunde und ohne ausländisches Zeugnis fehlt sie.**“
* **Tatsächliche Aussage im Lean-Code:** `reife_ja` beweist ausschließlich `(u.reifezeugnis || u.studienberechtigung || u.postsekundaerAbschluss) = true → universitaetsreife u = .ja`. Der zweite Teil (Fehlen der Reife ohne Urkunde und ohne ausländisches Zeugnis) ist nicht Teil des Theorems (sondern wird nur an einem Einzelbeispiel in `reife_beispiele`, Zeile 152, gezeigt).

### 3.2 `AustrianLawLean/FHG/Beitrag.lean` (`## Befunde`, Zeilen 40–41; `pauschaleUnzulaessig`, Zeilen 163–167)
* **Behauptung im Befund und Docstring:** `## Befunde` (Zeilen 40–41) schreibt zu `pauschaleUnzulaessig`: „Eine pauschalierte Einhebung für den regulären Betrieb ist unzulässig, **tatsächlich anfallende Mehrkosten sind individuell zu verrechnen (Abs 4).**“ Der Docstring von `pauschaleUnzulaessig` (Zeilen 164–165) ergänzt: „Tatsächlich anfallende Mehrkosten sind individuell zu verrechnen, **nicht pauschal**.“
* **Tatsächliche Aussage im Lean-Code:** `pauschaleUnzulaessig (pauschaliert regulaererBetrieb : Bool) : Bool := pauschaliert && regulaererBetrieb` bildet ausschließlich § 2 Abs 4 **Satz 1** ab, nicht Satz 2.
* **Gegenbeispiel:** Für pauschalierte Mehrkosten außerhalb des regulären Betriebs liefert `pauschaleUnzulaessig true false = false`. Erst der Docstring von `pauschale_beispiele` (Zeile 170) stellt klar, dass Abs 4 Satz 2 hier nicht erfasst ist.

### 3.3 `AustrianLawLean/FHG/Anerkennung.lean` (`Herkunft`, Zeilen 69–86)
* **Gesetzestext (§ 12 Abs 3 FHG i. V. m. § 78 Abs 1 Z 2 lit b und c UG):** Erfasst sind Prüfungen einer BHS nur „**in den für die künftige Berufstätigkeit erforderlichen berufsqualifizierenden Fächern**“ (lit b) und einer AHS mit musischer oder sportlicher Ausbildung nur „**in künstlerischen und künstlerisch-wissenschaftlichen sowie in sportlichen und sportlich-wissenschaftlichen Fächern**“ (lit c).
* **Tatsächliche Aussage im Lean-Code:** Die Konstruktoren `Herkunft.bhs` und `Herkunft.ahsMusischSportlich` benennen und prüfen nur den Schultyp, ohne diese gesetzliche Fächereinschränkung abzubilden oder unter `## Nicht modelliert` offenzulegen.

### 3.4 `AustrianLawLean/FHG/Pruefungen.lean` (`senat_zulaessig`, Zeilen 149–151)
* **Behauptung im Docstring:** „Grenze beidseitig: drei Personen genügen, zwei nicht; **bei vier ist ein Dirimierungsrecht nötig, bei drei und fünf nicht.**“
* **Tatsächliche Aussage im Lean-Code:** `senat_zulaessig` beweist nur `senatZulaessig 3 = true ∧ senatZulaessig 2 = false ∧ senatZulaessig 4 = true`. Die Aussagen zum Dirimierungsrecht stehen nicht in diesem Satz, sondern erst im Folgesatz `dirimierung_noetig` (Zeilen 154–155).

### 3.5 `AustrianLawLean/FHG/Pruefungen.lean` (`Lage.ersteWiederholung` und `lage`, Zeilen 160–181)
* **Behauptung im Docstring:** `lage` (Zeilen 173–175) beansprucht Geltung für abschließende Lehrveranstaltungsprüfungen (§ 18 Abs 1) **und** für abschließende Gesamtprüfungen (§ 18 Abs 3, „die Gesamtprüfung ist nach § 16 ohnehin kommissionell“). Zugleich dokumentiert `Lage.ersteWiederholung` (Zeile 163) diesen Ausgang pauschal als „Erste Wiederholung **(nicht kommissionell)**“, was für Gesamtprüfungen nach § 18 Abs 3 nicht zutrifft.
* **Fehlende Abgrenzung:** Außerdem bleiben § 18 Abs 2 FHG (Lehrveranstaltungen mit immanentem Prüfungscharakter: Nachfrist als 1. Wiederholung, kommissionelle Prüfung als 2. Wiederholung, ohne gesetzliche Satzungserweiterung) sowie § 21 Satz 5 FHG (Nichtanrechnung einer aufgehobenen Prüfung auf die zulässige Zahl der Antritte `n`) unmodelliert, ohne unter `## Nicht modelliert` genannt zu werden.

### 3.6 `AustrianLawLean/Faelle/Fachhochschulstudium.lean` (`beitrag_marie`, Zeilen 84–86)
* **Behauptung im Docstring:** „Der Beitrag: Marie darf 363,36 Euro zahlen, nicht mehr (EWR-Studierende); **Ida (Drittstaat, kostendeckend, 4 000 Euro Kosten) bis zu 4 000 Euro.**“
* **Tatsächliche Aussage im Lean-Code:** `beitrag_marie` beweist ausschließlich `Beitrag.pruefe Beitrag.beispielInland 36336 = .zulaessig ∧ Beitrag.pruefe Beitrag.beispielInland 36337 = .unzulaessig`. Der Teil zu Ida wird erst im nachfolgenden Satz `beitrag_ida` (Zeilen 89–93) bewiesen. (Daneben ist die Formulierung „Marie darf … zahlen“ ungenau: § 2 Abs 2 begrenzt die Berechtigung des Erhalters zur Einhebung.)

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/FHG/Beitrag.lean` (`## Nicht modelliert`, Zeile 45)
* **Unschärfe:** Der Text nennt in Backticks die Eingabe `` `inPersonengruppe` ``; ein solches Feld existiert in `structure Fall` (Zeilen 80–92) nicht. Das tatsächliche Feld heißt `drittstaatOhnePersonengruppe` (Zeile 85).

### 4.2 `AustrianLawLean/FHG/Anerkennung.lean` (`gesamt_hoechstens_90`, Zeile 125)
* **Unschärfe:** Der Docstring von `gesamt_hoechstens_90` nennt als Satznamen `` Satz (`hoechstausmass_summe`) ``. Tatsächlich heißt das dort definierte Theorem `gesamt_hoechstens_90`; `hoechstausmass_summe` ist erst der nächste Satz ab Zeile 133.

### 4.3 `AustrianLawLean/FHG/Anerkennung.lean` (`postsekundaer_zaehlt_nicht`, Zeilen 161–164)
* **Unschärfe:** Der Docstring behauptet „Prüfungen aus **lit a und d** ändern die Rechnung nach Abs 3 nicht“, obwohl `postsekundaer_zaehlt_nicht` nur lit a (`.postsekundaer`) behandelt; lit d folgt direkt darunter in `konservatorium_zaehlt_nicht` (Zeilen 167–169).

### 4.4 `AustrianLawLean/FHG/Pruefungen.lean` (`## Befunde`, Zeile 74; `jahrWiederholung_antrag_grenze`, Zeile 137)
* **Unschärfe:** `## Befunde` spricht von „ein Monat (**Antrag** auf Wiederholung des Studienjahres)“ und der zugehörige Satz heißt `jahrWiederholung_antrag_grenze`. Die einmonatige Frist gilt jedoch erst nach der geltenden Fassung des § 18 Abs 4 Satz 2 FHG ab 2021, die ausdrücklich eine **Bekanntgabe** („bekannt zu geben“) und gerade keinen „Antrag“ mehr vorsieht („zu beantragen“ war die historische Fassung 2019, die keine Monatsfrist enthielt). Die Docstrings in Zeilen 116 und 136 verwenden bereits korrekt „bekannt gegeben“ / „Bekanntgabe“.

### 4.5 `AustrianLawLean/FHG/Pruefungen.lean` (`einsichtRechtzeitig`, `zeugnisRechtzeitig`, `beschwerdeRechtzeitig`, `jahrWiederholungFristgerecht`, Zeilen 104–118; `dirimierungNoetig`, Zeile 147)
* **Unschärfe (Randfälle):** Alle vier Fristfunktionen prüfen nur die Obergrenze (`≤ fristende`), nicht ob das Handlungsdatum am oder nach dem auslösenden Ereignis liegt (Gegenbeispiel: `einsichtRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 8, 1⟩ = true`). Ebenso prüft `dirimierungNoetig` nur `n % 2 = 0` ohne die Mindestgröße `3 ≤ n` aus § 15 Abs 3 Satz 1 (Gegenbeispiel: `dirimierungNoetig 0 = true`, `dirimierungNoetig 2 = true`).

### 4.6 `AustrianLawLean/FHG/Zugang.lean` (`bachelor_beruflich_mit_zusatz`, Zeilen 161–163)
* **Unschärfe:** Der Satz beweist mit `:= rfl` ausschließlich die Entfaltung eines Zweigs von `bachelor`, ohne dies im Docstring oder in `## Befunde` als definitorisch auszuweisen (anders als `Beitrag.gleicher_betrag_wie_ug`, das ausdrücklich „ausgewiesen“ vermerkt).

---

Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 6, Klasse 4: 6

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 Höchstfrist Zusatzprüfungen | `zusatzRechtzeitig` heißt jetzt `innerhalbHoechstfrist`; Docstrings, Befund, Frage und Fall sagen „Höchstfrist“, eine frühere Frist des Curriculums steht als nicht modelliert. |
| 2.2 Befund `pflicht` | Befund nennt jetzt auch den Pflichtfall (`pflicht_beispiele`). |
| 2.3 Satz 3 nur „des ersten Satzes“ | `pruefe` prüft die Drittstaatengruppe (Kostendeckung) vor der Ausnahme; neues Beispiel in `nicht_geregelt_beispiele`; `pruefe_mono` neu bewiesen. |
| 3.1 bis 3.4, 3.6 | Docstrings an die Sätze angepasst (`reife_ja`, `pauschaleUnzulaessig` nur Satz 1, `senat_zulaessig`, `beitrag_marie`). |
| 3.3 Fächereinschränkung lit b, c | unter „Nicht modelliert“ aufgenommen. |
| 3.5 | Docstring `Lage.ersteWiederholung` präzisiert; § 18 Abs 2 und § 21 Satz 5 unter „Nicht modelliert“. |
| 4.1 bis 4.4 | Namen und Verweise berichtigt; `jahrWiederholung_antrag_grenze` heißt `jahrWiederholung_frist_grenze`. |
| 4.5 | Fristfunktionen prüfen auch, dass die Handlung nicht vor dem Beginn liegt; `dirimierungNoetig` verlangt `3 ≤ n`. |
| 4.6 | `bachelor_beruflich_mit_zusatz` als ausgewiesen gekennzeichnet. |
