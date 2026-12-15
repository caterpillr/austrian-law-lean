# Semantische Prüfung: Sozialhilfe-Ersatz in Burgenland, Niederösterreich und Salzburg

Geprüfte Dateien:
- `AustrianLawLean/BgldSHG/Ersatz.lean` (§§ 22, 23 Bgld. SHG 2024; Quellen: `LBG40026464`, `LBG40026465`, `LBG40026446`)
- `AustrianLawLean/NOeSHAG/Ersatz.lean` (§§ 31 bis 35 NÖ SAG; Quellen: `LNO40042712` bis `LNO40042716`)
- `AustrianLawLean/SbgSHG/Ersatz.lean` (§§ 43 bis 45, § 17 S.SHG; Quellen: `LSB40028127`, `LSB40009622`, `LSB40024120`, `LSB40028717`)
- `AustrianLawLean/Fragen/SozialhilfeLaender.lean` (sechs Fragen)
- `site/befunde.md`, `site/module.md`

## Prüfpunkte 1 bis 7 im Überblick

1. **Zitate und Dateikopf-Aussagen:** Alle wörtlichen Gesetzeszitate in den drei Modulen stimmen mit den RIS-Quellentexten überein. Bei den nicht wörtlichen Docstring-Aussagen gibt es jedoch sachliche Fehler (nicht existierender „§ 23 Abs 5 Satz 2“ im Burgenland; behauptete, aber nicht implementierte Existenzgefährdung nach § 45 Abs 2 in Salzburg; siehe Klasse 2).
2. **Fristen und Lesarten:** Die jahresgenauen Grenzen passen zum jeweiligen Wortlaut: Bei Hilfe im Jahr `j` endet das Hilfejahr am 31. 12. `j`; „nach drei Jahren vom Ablauf des Jahres an“ (Bgld. § 22 Abs 5 Satz 1) und „mehr als drei Jahre verstrichen“ (NÖ § 35 Abs 1) entsprechen `jahrGeltend ≤ jahrHilfe + 3`, „mehr als fünf Jahre vergangen“ (Bgld. § 22 Abs 5 Satz 4) und „längstens innerhalb von fünf Jahren nach Ablauf des Kalenderjahres“ (S.SHG § 45 Abs 1 Satz 1) entsprechen `jahrGeltend ≤ jahrHilfe + 5`. Die jahresgenaue Zählung ist in allen drei Modulen unter `**Annahmen:**` und in den Funktions-Docstrings als **Lesart** ausgewiesen.
3. **Bgld. § 22 Abs 5 Satz 3 (Erben):** Korrekt umgesetzt. In `nochGeltendZuMachen` gilt für `.erbe` ausschließlich `erbenfristOffen` (`jahrGeltend ≤ jahrHilfe + 5`), nicht die Dreijahresfrist. Bei `.hilfeempfaenger` und `.dritter` schließt `grundbuch = true` die Dreijahresfrist aus (`grundbuch_ohne_frist` trägt die passende Hypothese `g ≠ .erbe`).
4. **NÖ § 33 (`geschenk_grenze`):** Die Grenzen in `geschenkfristOffen` (`beginn ≤ monat + 12 ∧ monat ≤ ende + 36`) und `geschenk_grenze` (bei Hilfe von Monat 100 bis 110: `88` = 12 Monate davor `true`, `87` `false`; `146` = 36 Monate danach `true`, `147` `false`) passen zur monatsgenauen Lesart von „innerhalb des letzten Jahres vor Beginn …, während oder drei Jahre nach der Hilfeleistung“. Der Docstring von `geschenkfristOffen` schreibt allerdings fälschlich „oder“ statt „und“ (siehe Klasse 2).
5. **S.SHG § 45 Abs 1 (`nichtGeregelt`):** Die Fünfjahresfrist ist korrekt an die Hilfegewährung nach § 17 (`heim = true`) gebunden; für `heim = false` liefert `geltendmachungsfrist` ehrlich `.nichtGeregelt` statt `.laeuft` oder `.abgelaufen`.
6. **Nicht-Leerheit und beidseitige Absicherung:** Jede Entscheidungsfunktion erreicht alle ihre Ausgänge, und alle Zeitgrenzen sind beidseitig durch Beispiele abgesichert. Es fehlen jedoch einzelne Rechenbeispiele für den zweiten Zweig von `min` (`erbenhaftung` in NÖ und Salzburg, `geschenkersatz` in NÖ) sowie für einzelne Bool-Zweige (`epidemie` in Bgld., siehe Klasse 4).
7. **Fragen (`Fragen/SozialhilfeLaender.lean`):** Alle sechs Antworten beginnen mit „Ja“ oder „Nein“. In `tochter_salzburg` widerspricht jedoch der Parameter `false` (`kindGrossjaehrig`) der Angabe „45 Jahre alt“ in der Frage (Klasse 2), und in `erben_2024` ist die bejahende Antwort breiter als der bloße Fristnachweis im Theorem (Klasse 3).

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

### Klasse 2 — Direkte sachliche Widersprüche

1. **Behaupteter Ausschluss nach § 45 Abs 2 im Modell nicht vorhanden**
   - **Datei / Stelle:** `AustrianLawLean/SbgSHG/Ersatz.lean`, Zeilen 60–61 (Dateikopf, `## Nicht modelliert`)
   - **Behauptung in Prosa:** „Die Härte- und Existenzschutzregeln des § 45 Abs 2 als Wertung: das Modell kennt nur die Tatsache, dass die Existenz gefährdet ist, und behandelt sie als Ausschluss.“
   - **Tatsächlicher Lean-Code:** Keine einzige Definition im Modul (`geltendmachungsfrist`, `kostenersatzEntfaellt`, `einkommenZurechenbar`, `erbenhaftung`, `voraussetzungenErfuellt`) hat einen Parameter oder Zweig für eine Existenzgefährdung nach § 45 Abs 2 S.SHG. `voraussetzungenErfuellt` (Z. 122–123) prüft nur `erfolgNichtGefaehrdet` (§ 43 Abs 1 Satz 4: Gefährdung des Erfolgs der Hilfeleistung), nicht die wirtschaftliche Existenz der Ersatzpflichtigen nach § 45 Abs 2.

2. **Verweis auf nicht existierenden „§ 23 Abs 5 Satz 2“**
   - **Datei / Stelle:** `AustrianLawLean/BgldSHG/Ersatz.lean`, Zeilen 55–56 (Dateikopf, `## Nicht modelliert`)
   - **Behauptung in Prosa:** „Die Härteklauseln (§ 22 Abs 3, § 23 Abs 2 zur Sittlichkeit, § 23 Abs 5 Satz 2 in Verbindung mit Abs 2 zur Härte) als Wertungen…“
   - **Tatsächlicher Rechtstext (`LBG40026465`):** § 23 Abs 5 Bgld. SHG 2024 besteht nur aus einem einzigen Satz („§ 22 Abs. 5 ist auf Abs. 1 und 2 sinngemäß anzuwenden.“). Einen „§ 23 Abs 5 Satz 2“ gibt es nicht. Die soziale Härte bei Dritten steht direkt in § 23 Abs 2 (neben der Sittlichkeit); die besondere Härte gegenüber Erben steht in § 22 Abs 5 Satz 5.

3. **Docstring von `geschenkfristOffen` schreibt „oder“ statt „und“**
   - **Datei / Stelle:** `AustrianLawLean/NOeSHAG/Ersatz.lean`, Zeilen 88–92 (`geschenkfristOffen`)
   - **Behauptung im Docstring:** „Das Geschenk fällt in das Fenster, wenn sein Monat höchstens zwölf Monate vor dem ersten Monat der Hilfe (`beginn`) **oder** höchstens 36 Monate nach dem letzten Monat der Hilfe (`ende`) liegt.“
   - **Tatsächlicher Lean-Code:** `decide (beginn ≤ monat + 12 ∧ monat ≤ ende + 36)` (Konjunktion `∧`).
   - **Gegenbeispiel:** Bei `beginn = 100`, `ende = 110`, `monat = 87` ist die zweite Bedingung (`87 ≤ 146`) erfüllt, sodass „oder“ `true` liefern müsste; tatsächlich gilt `geschenkfristOffen 100 110 87 = false` (bewiesen in `geschenk_grenze`).

4. **Altersangabe „45 Jahre alt“ widerspricht `kindGrossjaehrig = false`**
   - **Datei / Stelle:** `AustrianLawLean/Fragen/SozialhilfeLaender.lean`, Zeilen 62–68 (`tochter_salzburg`)
   - **Behauptung in der Frage:** „Ich bin 45 Jahre alt und die Tochter meiner Mutter.“
   - **Tatsächlicher Lean-Code:** `kostenersatzEntfaellt .kindGegenueberEltern false = true`. Der zweite Parameter von `kostenersatzEntfaellt` ist `kindGrossjaehrig : Bool` (`SbgSHG/Ersatz.lean`, Z. 104). Eine 45-jährige Tochter ist großjährig (`true`), nicht minderjährig (`false`). Das Theorem geht nur deshalb durch, weil der Zweig `.kindGegenueberEltern` den Parameter `kindGrossjaehrig` ignoriert.

---

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

5. **Überzogene Folgebehauptung zur Ersatzpflicht des Kindes und nicht erwähnte Ausnahme § 23 Abs 4**
   - **Datei / Stelle:** `AustrianLawLean/BgldSHG/Ersatz.lean`, Zeilen 40–42 (`## Befunde`), Zeilen 131–138 (`kind_ausgenommen_nur_im_pflegebereich` und `example`)
   - **Behauptung in Prosa:** „Außerhalb dieser Fälle ist das Kind zum Ersatz heranzuziehen (zweiter Teil desselben Satzes, `kind_ausgenommen_nur_im_pflegebereich`).“ (Z. 41–42) sowie „Ohne Pflegebereich (z. B. Kostenersatz für eine Haushaltsfinanzierung) ist das Kind zum Ersatz heranzuziehen.“ (Z. 136–137).
   - **Tatsächlicher Lean-Code und Rechtstext (`LBG40026465`):** `kind_ausgenommen_nur_im_pflegebereich` beweist nur `vomErsatzDritterAusgenommen .kindGegenueberElternteil false = false`, also lediglich den Wegfall der Ausnahme des § 23 Abs 1 Satz 2. Eine Ersatzpflicht entsteht nach § 23 Abs 1 Satz 1 erst bei bestehender Unterhaltspflicht und nachträglich hervorgekommenem höherem Einkommen zur Zeit der Hilfeleistung; zudem ist die weitere gesetzliche Ausnahme des § 23 Abs 4 (wesentlicher Anteil der Pflege durch Angehörige bei mobilen Diensten) weder modelliert noch unter `## Nicht modelliert` aufgeführt.

6. **Docstring von `ersatz_ausnahme_minderjaehrig` behauptet Z 1 und Z 3, Theorem beweist nur Z 1**
   - **Datei / Stelle:** `AustrianLawLean/BgldSHG/Ersatz.lean`, Zeilen 189–193 (`ersatz_ausnahme_minderjaehrig`)
   - **Behauptung im Docstring:** „§ 22 Abs 2 Z 1 und Z 3: Kosten für Leistungen vor der Volljährigkeit sind nicht zu ersetzen; Lebensunterhalt ist nicht zu ersetzen, außer ein bekanntes, aber vorerst nicht verfügbares Einkommen bestand.“
   - **Tatsächlicher Lean-Code:** `theorem ersatz_ausnahme_minderjaehrig` beweist nur `ersatzAusgenommen true false false false = true` (Z 1). Der zweite Teil zu Z 3 (Lebensunterhalt / bekanntes Einkommen) steht erst im separaten unbenannten `example` in den Zeilen 195–197.

7. **Befund zu `geschenk_grenze` überzieht Zeitfenster zur Ersatzpflicht**
   - **Datei / Stelle:** `AustrianLawLean/NOeSHAG/Ersatz.lean`, Zeilen 47–49 (`## Befunde`)
   - **Behauptung in Prosa:** „Ein Geschenk binnen eines Jahres vor Beginn, während oder drei Jahre nach der Hilfe löst die Ersatzpflicht des Geschenknehmers aus…“
   - **Tatsächlicher Lean-Code und Rechtstext (`LNO40042714`, `LNO40042712`):** `geschenk_grenze` beweist nur das Zeitfenster (`geschenkfristOffen`). Für die Ersatzpflicht fehlen im Befund und Theorem der Ausschluss des § 33 Abs 1 Satz 2 (nach § 7 Abs 2 Z 4 von der Verwertung ausgenommenes Vermögen; in `**Annahmen:**` Z. 57–58 genannt, aber im Befund weggelassen) sowie die Grundvoraussetzung des § 31 Abs 1 (Leistung aufgrund eines Rechtsanspruchs).

8. **Frage `erben_2024` bejaht Rückforderung und nennt Nachlassgrenze, beweist aber nur offene Frist**
   - **Datei / Stelle:** `AustrianLawLean/Fragen/SozialhilfeLaender.lean`, Zeilen 27–34 (`erben_2024`)
   - **Behauptung in Prosa:** Antwort „Ja. Gegenüber den Erben gilt die Fünfjahresfrist des § 22 Abs 5 Satz 4, die im Jahr 2024 noch läuft. Die Erben haften allerdings nur bis zum Wert des Nachlasses (§ 22 Abs 4).“
   - **Tatsächlicher Lean-Code:** `erben_2024` beweist ausschließlich `nochGeltendZuMachen .erbe false 2020 2024 = true`. Weder die Nachlassgrenze (§ 22 Abs 4) noch die Voraussetzungen der Ersatzpflicht dem Grunde nach (§ 22 Abs 1, keine Ausnahme nach § 22 Abs 2, keine besondere Härte nach § 22 Abs 5 Satz 5) sind im Theorem enthalten oder unter `**Annahme:**` ausgewiesen.

---

### Klasse 4 — Kleinere Unschärfen

9. **`frist_frueher_nie_spaeter` ohne Untergrenze `j ≤ k'`**
   - **Datei / Stelle:** `AustrianLawLean/SbgSHG/Ersatz.lean`, Zeilen 38–39 (`## Befunde`) und Zeilen 144–153 (`frist_frueher_nie_spaeter`)
   - **Behauptung:** „Eine im Jahr `k` noch laufende Frist lief in jedem früheren Jahr `k'` ebenfalls.“
   - **Tatsächlicher Lean-Code:** `frist_frueher_nie_spaeter` setzt nur `k' ≤ k` voraus, nicht `j ≤ k'` (und `geltendmachungsfrist` prüft nicht `jahrHilfe ≤ jahrGeltend`).
   - **Gegenbeispiel:** Für `j = 2025`, `k = 2026`, `k' = 1990` liefert der Satz `geltendmachungsfrist true 2025 1990 = .laeuft`, obwohl 1990 noch keine Hilfe gewährt war und keine Frist lief.

10. **All-Aussage im Befund, Einzelwert im Theorem `kostenersatz_entfaellt_eltern_kind`**
    - **Datei / Stelle:** `AustrianLawLean/SbgSHG/Ersatz.lean`, Zeilen 40–41 (`## Befunde`) und Zeilen 155–158 (`kostenersatz_entfaellt_eltern_kind`)
    - **Behauptung:** „Kinder müssen ihren Eltern gegenüber nie Ersatz leisten“ (`kostenersatz_entfaellt_eltern_kind`).
    - **Tatsächlicher Lean-Code:** Das Theorem beweist nur den Einzelwert `kostenersatzEntfaellt .kindGegenueberEltern false = true` statt `∀ g : Bool, kostenersatzEntfaellt .kindGegenueberEltern g = true`.

11. **Fehlende Rechenbeispiele für `erbenhaftung` und den zweiten `min`-Zweig von `geschenkersatz` in NÖ**
    - **Datei / Stelle:** `AustrianLawLean/NOeSHAG/Ersatz.lean`, Zeilen 139–147 (`geschenkersatz`, `erbenhaftung`)
    - **Befund:** Für `geschenkersatz` gibt es nur ein Rechenbeispiel, in dem der Geschenkwert bindet (`geschenkersatz 400000 600000 = 400000`, Z. 140), aber keines, in dem die Kosten binden (Vorschlag: `example : geschenkersatz 600000 400000 = 400000 := by decide`). Für `erbenhaftung` fehlt jedes konkrete Rechenbeispiel (Vorschlag: `example : erbenhaftung 300000 500000 = 300000 := by decide` und `example : erbenhaftung 800000 500000 = 500000 := by decide`). Zudem sind bei `ersatzgrund` (Z. 149–160) die positiven Zweige `z2 = true` und `z3 = true` nicht einzeln als Beispiel belegt.

12. **Fehlendes zweites Rechenbeispiel für `erbenhaftung` in Salzburg**
    - **Datei / Stelle:** `AustrianLawLean/SbgSHG/Ersatz.lean`, Zeilen 183–185 (`erbenhaftung`)
    - **Befund:** Für `erbenhaftung` gibt es nur das Beispiel `nachlass < kosten` (`erbenhaftung 200000 700000 = 200000`, Z. 184), kein Beispiel für `kosten < nachlass` (Vorschlag: `example : erbenhaftung 700000 200000 = 200000 := by decide`).

13. **Fehlende Beispiele für `epidemie = true` und den offenen Fall bei `.dritter` im Burgenland**
    - **Datei / Stelle:** `AustrianLawLean/BgldSHG/Ersatz.lean`, Zeilen 164–167 und Zeilen 191–197 (`ersatzAusgenommen`, `nochGeltendZuMachen`)
    - **Befund:** Der Zweig `epidemie = true` (§ 22 Abs 2 Z 2 EpiG) in `ersatzAusgenommen` wird in keinem Satz oder Beispiel geprüft (Vorschlag: `example : ersatzAusgenommen false true false false = true := by decide`). Für `.dritter` ohne Grundbuch ist in Z. 165 nur die abgelaufene Seite (`2024 = false`) als konkretes Beispiel vorhanden, nicht die offene Seite (`2023 = true`).

14. **Überspitzte Kurzfassung zu Salzburg in `site/befunde.md`**
    - **Datei / Stelle:** `site/befunde.md`, Zeile 21
    - **Behauptung:** „Salzburg: fünf Jahre nur bei Unterbringung, sonst keine Frist im Gesetz.“
    - **Tatsächlicher Befund in `SbgSHG/Ersatz.lean` (Z. 36–37, 72–73, 134):** Nur § 45 Abs 1 S.SHG setzt für andere Hilfen als § 17 keine Frist; andere Vorschriften sind ausdrücklich nicht geprüft (`nichtGeregelt`). Präziser wäre „sonst in § 45 Abs 1 keine Frist geregelt“.

Funde: Klasse 1: 0, Klasse 2: 4, Klasse 3: 4, Klasse 4: 6

---

## Erledigung

Alle 14 Funde wurden gegen Code und Wortlaut geprüft; alle wurden bestätigt und behoben (Fund 2: der Verweis auf „§ 23 Abs 5 Satz 2“ war ein eigener Fehler beim Abschreiben; § 23 Abs 5 hat nur einen Satz).

| Fund | Erledigung |
|---|---|
| 1 (S.SHG § 45 Abs 2 als Ausschluss behauptet) | Dateikopf: Existenzschutz ist nicht modelliert; `voraussetzungenErfuellt` prüft sie nicht. |
| 2 (Bgld. „§ 23 Abs 5 Satz 2“) | Dateikopf: Härteklauseln richtig benannt (§ 22 Abs 3, § 22 Abs 5 Satz 5, § 23 Abs 2, § 23 Abs 4). |
| 3 (NÖ `geschenkfristOffen`: „oder“ statt „und“) | Docstring korrigiert zu „nicht früher … und zugleich nicht später …“. |
| 4 (`tochter_salzburg` mit 45 Jahre und `false`) | Theorem mit `kindGrossjaehrig = true` (erwachsene Tochter); der Parameter gilt nur für lit b. |
| 5 (Bgld. Kind für Eltern: „heranzuziehen“ überzogen; § 23 Abs 4 fehlte) | Befund und Beispiel: „nicht ausgenommen“, Ersatzpflicht hängt von Unterhaltspflicht und höherem Einkommen ab; § 23 Abs 4 unter „Nicht modelliert“. |
| 6 (`ersatz_ausnahme_minderjaehrig` ohne Z 3) | Theorem als Konjunktion über Z 1, Z 3 (zwei Fälle); Beispiel Z 2 ergänzt. |
| 7 (NÖ Befund überzieht Geschenk-Ersatzpflicht) | Befund: Fenster ja, Ersatzpflicht zusätzlich von § 33 Abs 1 Satz 2 und § 31 Abs 1 abhängig, nicht als Satz bewiesen. |
| 8 (`erben_2024` bejaht Rückforderung breiter) | Antwort: „Ja, was die Frist betrifft“; Anspruch dem Grunde nach nicht geprüft. |
| 9 (`frist_frueher_nie_spaeter` ohne `j ≤ k'`) | Hypothese `_hj : j ≤ k'` ergänzt; Befund beschreibt den Bereich ab dem Hilfejahr. Der Name bleibt mit Unterstrich, weil der Beweis sie nicht braucht (Linter). |
| 10 (`kostenersatz_entfaellt_eltern_kind` nur Einzelwert) | Satz für alle `g : Bool` (`rfl`). |
| 11 (Rechenbeispiele NÖ: `geschenkersatz`, `erbenhaftung`, `ersatzgrund`) | Beispiele für den zweiten Zweig von `min` und für Z 2 und Z 3 ergänzt. |
| 12 (S.SHG `erbenhaftung`, zweiter Zweig) | Beispiel `erbenhaftung 700000 200000 = 200000` ergänzt. |
| 13 (Bgld. `epidemie`, offene Seite bei `.dritter`) | Beispiele für Epidemie (Z 2) und für `.dritter` im Jahr 2023 ergänzt. |
| 14 (`site/befunde.md` Salzburg zu knapp) | Zeile präzisiert: „sonst ist in § 45 Abs 1 keine Frist geregelt“. |

Die Prüfpunkte 1 bis 7 des Berichts (Fristgrenzen, Erbenregel, Geschenkfenster, `nichtGeregelt`, Antwortanfänge) sind nach Prüfung bestätigt.
