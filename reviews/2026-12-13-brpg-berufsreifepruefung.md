# Semantische Prüfung: Berufsreifeprüfungsgesetz (BRPG)

Geprüfte Dateien:
* `AustrianLawLean/BRPG/Zugang.lean`
* `AustrianLawLean/BRPG/Pruefung.lean`
* `AustrianLawLean/Fragen/Berufsreifepruefung.lean`
* `AustrianLawLean/Faelle/Berufsreifepruefung.lean`

Abgeglichene Normtexte in `sources/`: `NOR40275529.txt` (§ 1), `NOR40192069.txt` (§ 3), `NOR40192070.txt` (§ 4), `NOR40197022.txt` (§ 6), `NOR40192072.txt` (§ 7), `NOR40275531.txt` (§ 8b), `NOR40192074.txt` (§ 9).

---

## Überblick zu den Schwerpunkten

1. **Zahlen und Grenzen von `genuegt` (§ 1 Abs 1 Z 3, 4, 5, 9, 10, 12) und `antrittZulaessig` (§ 4 Abs 3):** Alle numerischen Schwellen (36/35 Monate, 30/29 Monate, 19. Geburtstag / Vortag, 2/3 bisherige Antritte ohne Zugang) sind rechnerisch richtig modelliert und beidseitig abgesichert. Sachliche Mängel bestehen jedoch bei der Struktur von § 1 Abs 1 Z 3 (Klasse 2) und bei der Übergabe von `zugang` an `Antritt.zugangErfuellt` für Personen mit bereits vorhandener Reifeprüfung (Klasse 2).
2. **Lesart zu § 1 Abs 1 Z 10 (zweite Alternative unter drei Jahren `offen`):** Syntaktisch nicht plausibel — „jeweils gemeinsam mit einer mindestens dreijährigen beruflichen Tätigkeit“ steht vor „sowie“ und bezieht sich auf die beiden Schultypen der ersten Alternative, nicht auf die Berufstätigen-Schulformen danach (Klasse 4).
3. **`fruehesteWiederholung`, `wiederholungZulaessig` und `weitererAntritt` (§ 7 Abs 3, 4):** Plausibel und sauber als Lesarten deklariert (Ausgangstag, „nach Ablauf von zwei Monaten“ als Folgetag nach Fristende gemäß § 902 Abs 2 ABGB, beidseitig inkl. Klemmregel und Schranken 60–63 Tage, je Teilprüfung höchstens drei Wiederholungen = vier Fehlversuche bis zum Scheitern). Keine Funde.
4. **`anerkennung` (§ 8b Abs 1, 2, 2a):** Die Umsetzung von Abs 1, Abs 2 Satz 1 und Satz 2 („jedenfalls“ für standardisierte Klausuren in Deutsch und Mathematik, nicht jedoch für Lebende Fremdsprache) ist zutreffend. Bei Abs 2a widerspricht jedoch Annahme (5) („jede Studienberechtigungsprüfung des Fachs“) der gesetzlichen Einschränkung auf „Mathematik 3“ und „Lebende Fremdsprache 2“ (Klasse 2).
5. **`gesamt` (§ 9, § 8b Abs 4):** Die Lesart, dass entfallene Teilprüfungen (§ 3 Abs 2) nicht als „vor der zuständigen Prüfungskommission abzulegen“ zählen, ist juristisch plausibel und konsequent umgesetzt; `bestanden_hat_beurteilte` und `bestanden_kein_nicht_genuegend` beweisen ihre Aussagen. Lediglich `alle_anerkannt_unzulaessig` bleibt hinter seiner allgemeinen Behauptung zurück (Klasse 3).
6. **Rechtsprechung im Kopf von `Pruefung.lean`:** In `sources/` sind ausschließlich die sieben Gesetzestexte (`NOR*.txt`) gespeichert, jedoch keine Entscheidungsdateien (`.html.txt`) zu den zitierten VfGH- und BVwG-Entscheidungen (VfGH V 11/2018, V 68/2017, G 145/2024; BVwG W224 2143357-1, W111 2294156-2, W203 2240626-1, W111 2311459-2). Ein wortlautgenauer Abgleich der Entscheidungszitate gegen gespeicherte Quellen war daher nicht möglich. Inhaltlich geht der Satz aus VfGH V 11/2018 (abschließende Festlegung durch Verordnung, Ausschluss einer Einzelfallprüfung) tatsächlich über den bloßen Wortlaut des § 3 Abs 2 BRPG hinaus; im Lean-Code ist `entfall_nur_nach_verordnung` ehrlich als reine Umsetzungsentfaltung ausgewiesen.
7. **Docstrings, Fragen und Fall:** In `Zugang.lean` und `Pruefung.lean` bestehen mehrere Überdehnungen zwischen Prosa und Theorem (Klasse 3) sowie kleinere Unschärfen (Klasse 4). In `AustrianLawLean/Fragen/Berufsreifepruefung.lean` (alle 7 Fragen) und `AustrianLawLean/Faelle/Berufsreifepruefung.lean` (alle Daten, Fristen, Geburtstags- und Fünfjahresgrenzen sowie Teilstände) stimmen alle Antworten, Daten und Sätze ohne Befund überein.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 1. § 1 Abs 1 Z 3 BRPG: Berufsberechtigung aus lit. b auch für mittlere Schulen (lit. a) verlangt
* **Datei / Stelle:** `AustrianLawLean/BRPG/Zugang.lean`, `Vorbildung.mittlereSchule` (Z. 108–110), `genuegt` (Z. 153), `dauer_grenzen` (Z. 181–183).
* **Behauptung / Modell:** Das Modell fasst Z 3 lit. a und lit. b in einen einzigen Konstruktor `mittlereSchule (dauerMonate : Nat) (berufsberechtigung : Bool)` zusammen und verlangt in `genuegt` ausnahmslos `decide (dreiJahre ≤ d) && b`.
* **Widerspruch zum Rechtstext:** § 1 Abs 1 Z 3 BRPG (`NOR40275529.txt`) lautet: „mindestens dreijährige a) mittlere Schule oder b) Schule nach einem vom zuständigen Bundesminister genehmigten oder erlassenen Organisationsstatut, mit deren erfolgreichem Abschluss zumindest eine Berufsberechtigung für ein aufgrund einer bundes- oder landesgesetzlichen Regelung erlassenes Berufsbild verbunden ist“. Der Relativsatz zur Berufsberechtigung steht ausschließlich in `lit. b` (Statutschulen), nicht bei `lit. a` (mittlere Schule). Eine entsprechende Lesart ist im Kopf nicht ausgewiesen.
* **Gegenbeispiel:** Absolvent einer dreijährigen mittleren Schule (§ 1 Abs 1 Z 3 lit. a) ohne gesondert nachgewiesene Berufsberechtigung (`mittlereSchule 36 false`): nach dem Wortlaut genügt der Abschluss, das Modell liefert `.nein` (`dauer_grenzen`, Z. 183).

### 2. § 1 Abs 1 iVm § 4 Abs 3 Satz 2 BRPG: Personen *mit* Reifeprüfung erhalten bei `antrittZulaessig` bis zu drei Antritte als `.ja`
* **Datei / Stelle:** `AustrianLawLean/BRPG/Zugang.lean`, `Antritt.zugangErfuellt` (Z. 235–237) und `antrittZulaessig` (Z. 255–256).
* **Behauptung / Modell:** Der Docstring von `Antritt.zugangErfuellt` verweist ausdrücklich auf `zugang` („aus `zugang`; `offen` bleibt offen“). `antrittZulaessig` verknüpft `a.zugangErfuellt` per `Wertung.oder` mit `hoechstDreiOhneZugang a`.
* **Widerspruch zum Rechtstext:** `zugang false _` (Person hat bereits eine Reifeprüfung) liefert `.nein`, genau wie eine noch fehlende Vorbildung. § 4 Abs 3 Satz 2 BRPG (`NOR40192070.txt`) erlaubt vorgezogene Antritte zu höchstens drei Teilprüfungen aber nur „vor erfolgreichem Abschluss einer der in § 1 Abs. 1 genannten Ausbildungen bzw. Prüfungen“, nicht für Personen, die wegen bereits abgelegter Reifeprüfung nach § 1 Abs 1 Satz 1 („Personen ohne Reifeprüfung“) überhaupt nicht zugangsberechtigt sind.
* **Gegenbeispiel:** Mit `z := zugang false .meister` (`= .nein`) ergibt `antrittZulaessig (antritt ⟨2000, 6, 15⟩ ⟨2020, 6, 15⟩ z 0 false) = .ja`, obwohl die Person bereits die Matura besitzt.

### 3. § 8b Abs 2a BRPG: Annahme (5) weitet die Anerkennung auf „jede Studienberechtigungsprüfung des Fachs“ aus
* **Datei / Stelle:** `AustrianLawLean/BRPG/Pruefung.lean`, Annahme (5) (Z. 125–127) im Vergleich zu `Quelle.studienberechtigung` (Z. 259–261) und `anerkennung` (Z. 283).
* **Behauptung / Modell:** Annahme (5) erklärt: „Mit dem Auswahlprinzip der Anerkennung nach § 8b Abs 2a (Pflichtfächer ‚Mathematik 3‘, ‚Lebende Fremdsprache 2‘) wird jede Studienberechtigungsprüfung des Fachs als Quelle für die Teilprüfung desselben Fachs behandelt.“
* **Widerspruch zum Rechtstext:** § 8b Abs 2a erster Teil BRPG (`NOR40275531.txt`) anerkennt nach StudBerG und HStBG ausdrücklich nur „Mathematik 3“ und „Lebende Fremdsprache 2“, nicht aber niedrigere Stufen wie „Mathematik 1“, „Mathematik 2“ oder „Lebende Fremdsprache 1“. Das widerspricht sowohl dem Gesetzestext als auch dem engeren Docstring von `Quelle.studienberechtigung` (Z. 259–260).
* **Gegenbeispiel:** Eine Studienberechtigungsprüfung in „Mathematik 1“ oder „Lebende Fremdsprache 1“ ist nach § 8b Abs 2a nicht anzuerkennen, würde nach Annahme (5) aber als `.studienberechtigung .mathematik` bzw. `.fremdsprache` mit `.ja` bewertet.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `bhs_module_unter_drei_jahren_offen` beweist nur zwei Einzelwerte statt einer allgemeinen Aussage
* **Datei / Stelle:** `AustrianLawLean/BRPG/Zugang.lean`, `## Befunde` (Z. 63–67) und `bhs_module_unter_drei_jahren_offen` (Z. 217–221).
* **Behauptung:** „Die erste Alternative braucht drei Jahre Berufstätigkeit in jedem Fall, die zweite ist darunter offen, ab drei Jahren nach beiden Lesarten erfüllt.“
* **Tatsächlicher Satz:** Prüft ausschließlich die konkreten Werte `36` und `35` (`genuegt (.bhsModule 36) = .ja ∧ genuegt (.bhsModule 35) = .offen ∧ genuegt (.bhsSchulstufen 36) = .ja ∧ genuegt (.bhsSchulstufen 35) = .nein`), enthält aber keine Allquantifizierung über `m ≥ 36` und `m < 36`.

### 2. `dienstpruefung_grenzen` beweist „auch die längste Dienstzeit nicht“ nur für `m = 600`
* **Datei / Stelle:** `AustrianLawLean/BRPG/Zugang.lean`, `dienstpruefung_grenzen` (Z. 198–202).
* **Behauptung:** „ohne passende Einstufung genügt auch die längste Dienstzeit nicht“.
* **Tatsächlicher Satz:** Beweist nur den einzelnen Punkt `genuegt (.dienstpruefung false 600) = .nein` statt `∀ m, genuegt (.dienstpruefung false m) = .nein`.

### 3. Docstring von `neunzehn_grenzen` verspricht Höchstzahl-Beispiele, die im Satz fehlen
* **Datei / Stelle:** `AustrianLawLean/BRPG/Zugang.lean`, `neunzehn_grenzen` (Z. 283–287) und `hoechstzahl_grenzen` (Z. 294–298).
* **Behauptung:** Der Docstring von `neunzehn_grenzen` kündigt neben den Altersgrenzen auch die Grenzen der Höchstzahl an („und der Höchstzahl (der dritte Antritt ohne Zugang ja, der vierte nein; offen, wo der Zugang offen ist und die Höchstzahl überschritten)“).
* **Tatsächlicher Satz:** `neunzehn_grenzen` beweist nur die drei Altersgrenz-Beispiele; die Höchstzahl-Beispiele wurden in den nachfolgenden, undokumentierten Satz `hoechstzahl_grenzen` ausgelagert.

### 4. Docstring von `reife_klausur_ja` und `## Befunde` beanspruchen Teile, die im Satz fehlen
* **Datei / Stelle:** `AustrianLawLean/BRPG/Pruefung.lean`, `## Befunde` (Z. 98–100), `reife_klausur_ja` (Z. 292–299) und `reife_fremdsprache_offen` (Z. 301–306).
* **Behauptung:** Der Docstring von `reife_klausur_ja` nennt u. a. „Fremdsprache der Reifeprüfung `offen`, wenn die Gleichwertigkeit offen ist“ und „ein Pflichtfach in Fachbereich nicht anerkennbar“. Außerdem beruft sich `## Befunde` (Z. 98–99) für standardisierte Klausurprüfungen in „Deutsch und Mathematik“ auf `reife_klausur_ja`.
* **Tatsächlicher Satz:** Die Fremdsprachen- und Fachbereichs-Beispiele fehlen in `reife_klausur_ja` und stehen erst im nachfolgenden, undokumentierten Satz `reife_fremdsprache_offen`. Zudem prüft `reife_klausur_ja` die standardisierte Reifeprüfungs-Klausur nur für `.deutsch` (mit `w = .offen`), nicht für `.mathematik`.

### 5. `alle_anerkannt_unzulaessig` beweist nur einen Einzelpunkt (viermal `.anerkannt`), nicht „entfallen oder anerkannt“
* **Datei / Stelle:** `AustrianLawLean/BRPG/Pruefung.lean`, `## Befunde` (Z. 113–115) und `alle_anerkannt_unzulaessig` (Z. 562–566).
* **Behauptung:** „Wenn alle vier Teilprüfungen entfallen oder anerkannt sind, ist die Anerkennung unzulässig.“
* **Tatsächlicher Satz:** Prüft lediglich ein einziges konkretes Beispiel, in dem alle vier Teilprüfungen `.anerkannt` (und `fehlversuche := 0`) sind; weder eine Allquantifizierung noch irgendein Fall mit `.entfallen` ist enthalten.

---

## Klasse 4 — Kleinere Unschärfen

### 1. Unplausible Lesart zu § 1 Abs 1 Z 10 zweite Alternative (`bhsModule` unter 36 Monaten `.offen`)
* **Datei / Stelle:** `AustrianLawLean/BRPG/Zugang.lean`, `## Befunde` (Z. 63–67) und `genuegt` (Z. 161).
* **Befund:** In § 1 Abs 1 Z 10 BRPG (`NOR40275529.txt`) steht „jeweils gemeinsam mit einer mindestens dreijährigen beruflichen Tätigkeit“ unmittelbar nach den beiden Schultypen der ersten Alternative („einer berufsbildenden höheren Schule oder einer höheren Anstalt der Lehrer- und Erzieherbildung“) und *vor* „sowie“. Grammatikalisch bindet „jeweils“ die beiden Schultypen der ersten Alternative; die nach „sowie“ genannte zweite Alternative (erste vier Semester einer BHS oder HLA für Berufstätige) steht ohne dieses Dreijahreserfordernis. Die Bewertung als `.offen` für `m < 36` schwächt einen nach dem Wortlaut klaren Fall unnötig ab (kein falscher Ausschluss als `.nein`, aber eine sprachlich nicht gedeckte Lesart).

### 2. Off-by-one im Docstring von `muster`
* **Datei / Stelle:** `AustrianLawLean/BRPG/Zugang.lean`, `muster` (Z. 263–266).
* **Befund:** Der Docstring beschreibt `muster` als „am Tag nach dem 19. Geburtstag“, definiert aber `geburt := ⟨2000, 6, 15⟩` und `tag := ⟨2019, 6, 15⟩` — also den 19. Geburtstag selbst (so wird `muster` in `neunzehn_grenzen`, Z. 286, auch verwendet).

### 3. Verweis auf ein nicht vorhandenes Arbeitsdokument („Übergabe“)
* **Datei / Stelle:** `AustrianLawLean/BRPG/Pruefung.lean`, `## Nicht modelliert` (Z. 155).
* **Befund:** Der Modul-Kopf enthält den internen Verweis `(siehe „Befunde“ in der Übergabe: § 3 Abs 3 Z 2 ist die Projektarbeit und keine eigene Teilprüfung)`, der auf kein Dokument im Repository zeigt.

### 4. Falsch platzierter Docstring bei `beurteiltPositiv` / `gesamt_ausgaenge`
* **Datei / Stelle:** `AustrianLawLean/BRPG/Pruefung.lean`, `beurteiltPositiv` (Z. 534–538) und `gesamt_ausgaenge` (Z. 544–554).
* **Befund:** Der Docstring „Beispiele: jeder Ausgang von `gesamt`…“ steht über der Hilfsdefinition `beurteiltPositiv` statt über dem Theorem `gesamt_ausgaenge`.

---

Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 5, Klasse 4: 4

---

## Erledigung

Vorbemerkung: Dieser Bericht stammt von Gemini 4 Neon (medium) über `agy`. Die Funde wurden gegen den Gesetzestext geprüft.

| Fund | Erledigung |
|---|---|
| Klasse 2, 1: Z 3 Berufsberechtigung nur bei lit. b | Berechtigt in der Sache, aber nicht eindeutig: Der Relativsatz steht nach lit. b und kann beide Buchstaben meinen. `Vorbildung` hat jetzt `mittlereSchule` (lit. a) und `statutschule` (lit. b); lit. a ohne Berufsberechtigung ist `offen` (statt `nein`), lit. b ohne `nein`; Annahme 5 im Kopf von `BRPG/Zugang.lean`; `dauer_grenzen` angepasst. |
| Klasse 2, 2: Person mit Reifeprüfung bekäme bis zu drei Antritte | Berechtigt. `Antritt` hat das Pflichtfeld `ohneReifepruefung`, `zugangErfuellt` kommt aus `genuegt`; neuer Satz `mit_reifepruefung_nie`; Beispiele in `neunzehn_grenzen`; Fragen und Fall angepasst. |
| Klasse 2, 3: Annahme 5 zu § 8b Abs 2a zu weit | Berechtigt (Formulierung). Annahme 5 und der Docstring von `Quelle.studienberechtigung` sagen jetzt: nur Prüfungen in „Mathematik 3“ und „Lebende Fremdsprache 2“ sind Quelle; niedrigere Stufen nicht (Eingabe). |
| Klasse 3, 1: `bhs_module_unter_drei_jahren_offen` nur Einzelwerte | Neuer Satz `bhs_alternativen_allgemein` (für jede Dauer). |
| Klasse 3, 2: `dienstpruefung_grenzen` nur `m = 600` | Neuer Satz `dienstpruefung_ohne_einstufung` (für jede Dauer). |
| Klasse 3, 3: Docstring `neunzehn_grenzen` nennt Höchstzahl-Beispiele | Docstrings beider Sätze getrennt und angepasst. |
| Klasse 3, 4: Docstring `reife_klausur_ja` / Befunde | Beispiel für standardisierte Mathematik-Klausur ergänzt, Docstrings der Sätze `reife_klausur_ja` und `reife_fremdsprache_offen` getrennt. |
| Klasse 3, 5: `alle_anerkannt_unzulaessig` nur Einzelpunkt | Jetzt allgemein über alle Stände „anerkannt oder entfallen“ (Hilfssatz `entfallen_oder_anerkannt`), Beispiele `alle_anerkannt_beispiel` mit `.entfallen`. |
| Klasse 4, 1: Lesart Z 10 zweite Alternative | Kein Fehler im Modell, aber der Satzbau ist nicht so eindeutig, wie der Bericht meint („jeweils gemeinsam mit einer … Tätigkeit sowie erfolgreicher Abschluss aller Module …“ lässt auch zu, dass „sowie“ beide Teile an die Tätigkeit bindet). Beibehalten (`offen` statt `nein`, nie `ja` ohne Grund); Begründung im Kopf von `BRPG/Zugang.lean` ergänzt. |
| Klasse 4, 2: Docstring `muster` „Tag nach dem 19. Geburtstag“ | Berichtigt („am 19. Geburtstag“). |
| Klasse 4, 3: Verweis „Übergabe“ | Ersetzt durch eine Aussage im Kopf (mutmaßlicher Verweisfehler im Gesetzestext). |
| Klasse 4, 4: Docstring `beurteiltPositiv`/`gesamt_ausgaenge` | Docstring zum Theorem verschoben. |
| Schwerpunkt 6: Entscheidungstexte nicht in `sources/` | Die Zitate aus VfGH V 11/2018, V 68/2017 und den BVwG-Entscheidungen wurden vom Autor wörtlich gegen die im RIS gelesenen Texte geprüft (Vergleich nach Whitespace-Normalisierung). Keine Änderung. |
