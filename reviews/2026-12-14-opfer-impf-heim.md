# Semantische Prüfung: HOG, ImpfSchG und Fragen (`OpferImpfHeim`)

Geprüfte Dateien:
- `AustrianLawLean/HOG/Anspruch.lean`
- `AustrianLawLean/HOG/Rente.lean`
- `AustrianLawLean/ImpfSchG/Anspruch.lean`
- `AustrianLawLean/ImpfSchG/Leistungen.lean`
- `AustrianLawLean/Fragen/OpferImpfHeim.lean`

Geprüfte Quellen: `sources/NOR11010575.txt`, `NOR12131775.txt`, `NOR12131776.txt`, `NOR40020001.txt`, `NOR40065042.txt`, `NOR40193710.txt`, `NOR40204774.txt`, `NOR40206248.txt`, `NOR40241673.txt`, `NOR40250784.txt`, `NOR40260610.txt`.

## Zusammenfassung der Prüfungen ohne Beanstandung

- **Ungleichungsrichtungen und Zeitgrenzen:** Alle vier geprüften Datums- und Zeitgrenzen sind richtungstreu und beidseitig abgesichert:
  - `HOG/Anspruch.lean` (`imZeitraum`, `zeitraum_grenzen`): `19450509 < d ∧ d ≤ 19991231` entspricht § 1 Abs 1, 2 und 4 HOG („nach dem 9. Mai 1945 bis zum 31. Dezember 1999“).
  - `ImpfSchG/Anspruch.lean` (`zeitlichPasst`, `pocken_grenze`, `impfgesetz_grenze`): `d ≤ 19801231` entspricht § 1 Z 2 ImpfSchG („bis zum 31. Dezember 1980“); `19450427 ≤ d` entspricht § 1a ImpfSchG („ab 27. April 1945“).
  - Alle Monotonie- und Abstandssätze (`rund_mono`, `rente_mono_faktor`, `rund_abstand`, `pauschale_untergrenze`, `pauschale_mono_tage`) haben die korrekte Ungleichungsrichtung.
- **Rundungsregel § 2 Abs 2 HOG:** `rundeZehnCent c := (c + 5) / 10 * 10` in `HOG/Rente.lean` setzt „unter 5 Cent zu vernachlässigen und ein Betrag von 5 Cent an auf 10 Cent zu ergänzen“ exakt um (beidseitig belegt in `rund_grenze`). Auch das vorherige ganzzahlige Abschneiden von `grundbetragCent * z / n` auf ganze Cent verändert für $n > 0$ das Rundungsergebnis auf volle 10 Cent nicht, weil die Rundungsgrenze 5 Cent ganzzahlig ist ($d + r < 5 \iff d \le 4$ für $r \in [0, 1)$).
- **Kennzeichnung von „Lesart“ und „Rechtsprechung“:** Die Engführung `Ort.sonstige` (`HOG/Anspruch.lean`), das Abschneiden von Cent-Bruchteilen (`HOG/Rente.lean`, `ImpfSchG/Leistungen.lean`) und das Abstellen auf das Impfdatum in § 1a (`ImpfSchG/Anspruch.lean`) sind als „Lesart“ gekennzeichnet. Die in `HOG/Anspruch.lean` herangezogenen OGH-Rechtssätze (`RS0143764`, `RS0133504`, `RS0133915`) sind im Dateikopf als Rechtsprechung ausgewiesen; `RS0143764` klärt tatsächlich eine über den bloßen Wortlaut von § 1 Abs 4 HOG („Ebenso gleichgestellt“) hinausgehende Frage.
- **Antwortformat in `Fragen/OpferImpfHeim.lean`:** Alle sechs Antworten beginnen mit „Ja“ oder „Nein“, und das jeweilige Ja/Nein stimmt mit dem Wahrheitswert des bewiesenen Lean-Satzes überein (inhaltliche Einschränkungen siehe Klasse 3 und 4).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/ImpfSchG/Leistungen.lean` (Zeilen 29–30, 48–49, 60–61; `pauschaleCent`, `pauschale_untergrenze`)
- **Klasse:** 2
- **Behauptung im Docstring / Befund:** `pauschaleCent` wird als „§ 2a Abs 2 Satz 1 ImpfSchG: 883,56 € in Cent“ definiert, und `## Befunde` sowie `pauschale_untergrenze` behaupten ohne Zeit- oder Standeseinschränkung: „sie hat eine Untergrenze von 883,56 Euro“ / „Die Pauschale liegt nie unter 883,56 €.“ Unter `## Nicht modelliert` fehlt jeder Hinweis auf Valorisierungen.
- **Tatsächliche Rechtslage / Quelle:** `sources/NOR11010575.txt` (§ 0 ImpfSchG) weist unter Punkt 3 ausdrücklich fortlaufende Betragsanpassungen aus (`Betragsanpassungen: BGBl. II Nr. 419/2022; BGBl. II Nr. 402/2023; BGBl. II Nr. 364/2024; BGBl. II Nr. 247/2025`). Der Betrag `883,56 €` stammt aus der Fassung BGBl. I Nr. 70/2001 (Inkrafttreten 1. 1. 2002, `NOR40020001.txt`) und ist lediglich der historische Grundbetrag des Gesetzes.
- **Warum Fund:** Gemäß Prüfmaßstab muss ein angepasster Betrag als Grundbetrag des Gesetzes **und** als geltender Wert mit Fundstelle (Verordnung/Kundmachung) ausgewiesen werden; hier fehlen sowohl die Kennzeichnung als historischer Grundbetrag als auch die genannten Anpassungsverordnungen.

### 2.2 `AustrianLawLean/ImpfSchG/Leistungen.lean` (Zeile 38, `## Nicht modelliert`)
- **Klasse:** 2
- **Behauptung im Docstring:** „§ 2a Abs 3 (Mehrbetrag bei Nachweis der Kosten): nur als Tatsachenfeld, nicht berechnet.“
- **Tatsächliche Aussage im Lean-Code:** In `ImpfSchG/Leistungen.lean` (Zeilen 46–92) gibt es weder eine `structure` noch irgendein Tatsachenfeld für § 2a Abs 3. Die einzigen Definitionen sind `pauschaleCent`, `pauschaleMitAnstalt` und `heilkostenAnspruch`.
- **Warum Fund:** Direkter sachlicher Widerspruch zwischen der Beschreibung im Dateikopf und dem tatsächlichen Lean-Code (§ 2a Abs 3 ist überhaupt nicht modelliert).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/HOG/Anspruch.lean` (Zeilen 54–55, `## Befunde`, und Zeilen 164–167, `nachweis_genuegt_ohne_entschaedigung`)
- **Klasse:** 3
- **Behauptung im Befund:** „`nachweis_genuegt_ohne_entschaedigung`: Wer keine Entschädigung erhalten hat, braucht den Nachweis der Gewalt (Abs 2 und 4); wer sie erhalten hat, braucht ihn nicht (Abs 1). Beide Wege verlangen dieselben Orte.“
- **Tatsächliche Aussage im Lean-Code:** `nachweis_genuegt_ohne_entschaedigung` trägt die Hypothesen `(he : s.entschaedigungErhalten = false) (hw : s.gewaltWahrscheinlich = true)` und beweist nur, dass bei fehlender Entschädigung und vorliegendem Nachweis `anspruchDemGrunde s = (imZeitraum s && ortErfasst s.ort && pensionErfuellt s.pension)` gilt.
- **Warum Fund:** Der zweite Teil der Behauptung („wer sie erhalten hat, braucht ihn nicht (Abs 1)“) wird von `nachweis_genuegt_ohne_entschaedigung` nicht mitbewiesen und existiert in der gesamten Datei nicht als allgemeines Theorem (es gibt nur ein einzelnes `example` in Zeile 149). Auch der erste Teil („braucht den Nachweis“) wird erst zusammen mit `ohne_entschaedigung_und_nachweis` (Zeilen 170–173) abgedeckt.

### 3.2 `AustrianLawLean/ImpfSchG/Anspruch.lean` (Zeilen 71–88; `Fall`, `zeitlichPasst`, `entschaedigt`)
- **Klasse:** 3
- **Behauptung / Normtext:** § 1a ImpfSchG (`sources/NOR12131775.txt`) gewährt Entschädigung für Schäden nach dem Impfgesetz 1874, die „ab 27. April 1945 **im Bundesgebiet** verursacht worden sind“.
- **Tatsächliche Aussage im Lean-Code:** `Fall` enthält nur die Felder `grundlage`, `impfDatum` und `schadenDurchImpfung`. `entschaedigt` prüft das Tatbestandsmerkmal „im Bundesgebiet“ nicht, und `## Nicht modelliert` (Zeilen 39–50) legt diese Auslassung nicht offen.
- **Gegenbeispiel:** `entschaedigt (fall .impfgesetz1874 19460101 true)` ergibt `true`, auch wenn die Impfung/Schädigung nach dem Reichsimpfgesetz 1874 außerhalb Österreichs (etwa in Deutschland) stattfand und nach § 1a ImpfSchG gerade kein Anspruch besteht.

### 3.3 `AustrianLawLean/Fragen/OpferImpfHeim.lean` (Zeilen 18–26, `frage_heim_entschaedigung_regelpension`)
- **Klasse:** 3
- **Behauptung in der Antwort:** „Die Rente beginnt mit dem Monat nach Erreichen des Regelpensionsalters, spätestens dann (§ 1 Abs 1 HOG).“
- **Tatsächliche Aussage im Lean-Code und Gesetz:**
  1. Das Theorem `frage_heim_entschaedigung_regelpension` beweist ausschließlich `anspruchDemGrunde (fall 19750301 .heim .regelpensionsalter true false) = true`; der Leistungsbeginn ist laut `HOG/Rente.lean` (Zeile 45) nicht modelliert und wird durch den Satz nicht mitbewiesen.
  2. Inhaltlich blendet der Satz § 5 Abs 1 Satz 3 HOG (`sources/NOR40206248.txt`) aus: Hat die Person das Regelpensionsalter wie in der Frage formuliert bereits „inzwischen“ erreicht und stellt den Antrag erst später, gebührt die Rentenleistung nicht rückwirkend ab dem Monat nach Erreichen des Regelpensionsalters, sondern erst „mit dem auf die Antragstellung folgenden Monat“.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/HOG/Anspruch.lean` (Zeile 56, `## Befunde`)
- **Klasse:** 4
- **Befund:** `## Befunde` nennt den Bezeichner `` `klinik_nur_als_kind` ``. Ein Theorem oder eine Definition dieses Namens existiert in `HOG/Anspruch.lean` nicht; in Zeile 176 steht lediglich ein unbenanntes `example` für `Ort.sonstige`.

### 4.2 `AustrianLawLean/HOG/Anspruch.lean` (Zeilen 66–67, `## Nicht modelliert`)
- **Klasse:** 4
- **Befund:** Der Dateikopf verweist für den Beginn der Leistung nach § 5 Abs 1 auf `HOG/Rente.lean` („Beginn der Leistung (§ 5 Abs 1, siehe `HOG/Rente.lean`)“). In `HOG/Rente.lean` (Zeile 45) ist § 5 Abs 1 jedoch ebenfalls nicht modelliert.

### 4.3 `AustrianLawLean/HOG/Rente.lean` (Zeilen 32–34, `## Befunde`)
- **Klasse:** 4
- **Befund:** Unter dem einzigen genannten Bezeichner `` `ruht_nicht_bei_hausarrest` `` werden drei Aussagen zusammengefasst (Hausarrest, Freiheitsstrafe in der Anstalt, Unterbringung nach §§ 21 bis 23 StGB). `ruht_nicht_bei_hausarrest` (Zeile 116) beweist nur den Hausarrest; die beiden anderen Aussagen werden von den im Abschnitt `## Befunde` nicht genannten Sätzen `ruht_bei_haft` (Zeile 119) und `ruht_bei_massnahme` (Zeile 122) bewiesen.

### 4.4 `AustrianLawLean/HOG/Rente.lean` (Zeilen 94–95, `example`)
- **Klasse:** 4
- **Befund:** Der Docstring schreibt „Faktor 1,0333…: 309,99 € werden zu 310,00 € aufgerundet (Rest 9 Cent)“, während der Lean-Code den exakten, nicht periodischen Bruch `10333 / 10000` (`1,0333`) verwendet. Mit dem periodischen Faktor $1{,}0333\ldots = 31/30$ wäre $300{,}00 \times 31/30 = 310{,}00\text{ €}$ exakt ohne Rest von 9 Cent.

### 4.5 `AustrianLawLean/ImpfSchG/Anspruch.lean` (Zeile 32, `## Befunde`, und Zeile 41, `## Nicht modelliert`)
- **Klasse:** 4
- **Befund:** Zwei Bezeichner in Backticks existieren nicht unter dem genannten Namen:
  - Zeile 32 nennt `` `entschaedigungsGrund` ``; die Definition heißt `entschaedigt` (Zeile 87).
  - Zeile 41 nennt `` `empfehlung` ``; der Konstruktor heißt `empfehlungVerordnung` (Zeile 65).

### 4.6 `AustrianLawLean/Fragen/OpferImpfHeim.lean` (Zeilen 57–62, `frage_dauerfolge_heilkosten`)
- **Klasse:** 4
- **Befund:** Die Frage nennt ausdrücklich eine Impfung „auf Empfehlung im Mutter-Kind-Paß“ (§ 1b Abs 3 ImpfSchG) mit bleibender Gehörschädigung. Das Theorem beweist jedoch nur `heilkostenAnspruch true false = true` (§ 2a Abs 1) und prüft die in der Frage genannte Anspruchsgrundlage `.mutterKindPass` über `ImpfSchG.Anspruch.entschaedigt` nicht mit.

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 3, Klasse 4: 6

---

## Erledigung

Geprüft gegen Code und RIS-Quelle, dann behoben (Gemini-Bericht, gemeinsam mit Eigenprüfung). Keine Funde der Klasse 1.

| Fund | Erledigung |
|---|---|
| 2.1 Betrag 883,56 € als geltender Wert? | Quelle geprüft: Kopfzeile von `ImpfSchG` nennt Betragsanpassungen (BGBl. II 419/2022, 402/2023, 364/2024, 247/2025); der RIS-Text von § 2a steht in der Fassung ab 2002. Ob die Anpassungen § 2a betreffen, ist **nicht geprüft**. Im Dateikopf und in `Leistungen.lean` als offen markiert; Satz formuliert als „Grundbetrag des Textes“. |
| 2.2 § 2a Abs 3 „als Tatsachenfeld“ | Falsch im Docstring: kein Feld. Dateikopf korrigiert („nicht modelliert, kein Feld“). |
| 3.1 Befund zu `nachweis_genuegt_ohne_entschaedigung` | Befund auf das bewiesene Theorem eingeschränkt; der Fall „mit Entschädigung“ steht als Disjunktion in `gewaltGrundlage`, nicht als Theorem. |
| 3.2 „im Bundesgebiet“ in § 1a | Nicht modelliert, in „Nicht modelliert“ genannt (Lesart: Inland unterstellt). |
| 3.3 Antwort zum Leistungsbeginn | Antwort auf „Ja, dem Grunde nach“ reduziert; Beginn nach § 5 Abs 1 ausdrücklich nicht geprüft. |
| 4.1 Bezeichner `klinik_nur_als_kind` | Existiert nicht; Befund nennt das Beispiel nach `zeitraum_grenzen`. |
| 4.2 Verweis Beginn auf `HOG/Rente.lean` | Falsch; Dateikopf sagt jetzt „nicht modelliert“. |
| 4.3 Befund `ruht_nicht_bei_hausarrest` | Die drei Sätze einzeln benannt. |
| 4.4 Beispiel 1,0333… | Docstring nennt den Bruch 10333/10000 genau. |
| 4.5 Bezeichner `entschaedigungsGrund`, `empfehlung` | Auf `entschaedigt` und `empfehlungVerordnung` geändert. |
| 4.6 Frage Mutter-Kind-Paß | Theorem prüft jetzt `entschaedigt` für `mutterKindPass` und die Heilkosten. |
