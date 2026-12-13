# Semantische Prüfung: `GlBG/RahmenAllgemein`, `Fragen/GleichbehandlungRahmen` und Änderung an `GlBG/Rechtsfolgen.beweislast`

Geprüfte Dateien:
* `AustrianLawLean/GlBG/RahmenAllgemein.lean`
* `AustrianLawLean/Fragen/GleichbehandlungRahmen.lean`
* `AustrianLawLean/GlBG/Rechtsfolgen.lean` (Änderung an `beweislast`, `beweislast_ausgaenge` und zugehöriger Prosa)
* `CORRECTIONS.md` (neuer Eintrag zu `GlBG/Rechtsfolgen`)

Hinweis zur Quellenlage: Die im Paket gelisteten RIS-Rohdateien (`NOR40151376`, `NOR40151382`, `NOR40252060`) lagen im Prüfverzeichnis nicht separat vor; die Prüfung gegen den Gesetzestext stützt sich daher auf die im Dateikopf von `AustrianLawLean/GlBG/Rechtsfolgen.lean` abgedruckten Wortlautzitate (§ 12 Abs 1, 5, 11, 12 und § 26 Abs 11, 12 GlBG).

---

## Kurzbewertung der Prüfpunkte (1)–(5)

1. **Prosa/Docstrings vs. Sätze (Ungleichungsrichtungen, „genau dann“, 250 € / 166,66 €, Cent vs. Euro):** Alle Ungleichungsrichtungen und „genau dann“-Richtungen in den Theoremen sind korrekt; es gibt keinen Vorzeichen- oder Richtungsfehler (Klasse 1: 0). Die Umrechnungen zwischen Cent und Euro stimmen durchwegs (`50000` Cent = 500 €, `25000` Cent = 250 €, `16666` Cent = 166,66 €, `100000` Cent = 1 000 €). Unschärfen bestehen bei der Grenze `166,66 Euro` (Artefakt der Ganzzahl-Cent-Eingabe statt exakt `500/3 = 166,666…` Euro; Klasse 4) und bei der Formulierung „wächst“ im Kopftext für schwache Monotonie (Klasse 4).
2. **Änderung von `beweislast` (§ 12 Abs 12 GlBG) und Kennzeichnung als Lesart:** Materiell im Ergebnis ist `beweislast .offen .ja = .nichtFestgestellt` mit dem Wortlaut des § 12 Abs 12 GlBG vereinbar („Feststehend schlägt offen“ / Supervaluation: gleich ob die Glaubhaftmachung nach Satz 1 gelingt oder scheitert, führt ein gelungener Gegenbeweis nach Satz 2/3 zu `nichtFestgestellt`). Prozessual prüft § 12 Abs 12 Satz 1 jedoch zuerst die Glaubhaftmachung der klagenden Partei (vgl. OGH RS0123606), sodass das Vorziehen des Gegenbeweises eine Modell-Lesart ist. Diese Lesart ist in `GlBG/RahmenAllgemein.lean` (Zeile 23) ausgewiesen, aber weder in `GlBG/Rechtsfolgen.lean` (`def beweislast`, `## Annahmen`) noch in `Fragen/GleichbehandlungRahmen.lean` (`frage_beweislast_gegenbeweis`) als Lesart gekennzeichnet (Klasse 3). Zudem widerspricht der unveränderte Befund in `GlBG/Rechtsfolgen.lean` (Zeile 58) nun direkt der geänderten Definition (Klasse 2).
3. **Antworten der Fragen (`Fragen/GleichbehandlungRahmen.lean`):** Die vier Antworten sind inhaltlich im Modell richtig gerechnet, allerdings gehen die Antworten zu `frage_bewerbung_mindestens` und `frage_bewerbung_hoechstens` über die zugehörigen Einzelfall-Theoreme hinaus (Klasse 3), `frage_beweislast_gegenbeweis` weist die Lesart nicht aus (Klasse 3), und Titel/Einleitung kündigen „Aufstieg“ (§ 12 Abs 5) an, ohne dass eine Frage dazu existiert (Klasse 4).
4. **Reine Definitionsentfaltungen als Inhalt:** Ja — `belaestigung_nur_vermoegen_offen` (`:= rfl`), `einstellung_z1_vor` / `aufstieg_z1_vor` (`cases … rfl` auf das Wildcard-Muster) sowie `imRahmen_mindestens` / `imRahmen_hoechstens` entfalten nur Definitionen bzw. Modellkonventionen, ohne dass dies im jeweiligen Docstring ausgewiesen ist (Klasse 4).
5. **Schnittstelle (`Monoton`/`Exakt`):** `Verfeinerbar.flach` ist für `Rahmen` (mit `Rahmen.offen`) und `Rechtsfolgen.Ausgang` (mit `Ausgang.offen`) sachgerecht gewählt; `einstellung_monoton`, `aufstieg_monoton`, `beweislast_monoton` und `beweislast_exakt` nutzen `Grundlagen.WertungSchnittstelle` korrekt. Allerdings behauptet der Kopftext von `GlBG/RahmenAllgemein.lean` (Zeile 17) die Exaktheit nach `Grundlagen.WertungSchnittstelle` auch für `einstellung`, obwohl `Exakt` nur für `beweislast` bewiesen ist (Klasse 3).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Veralteter Befund zu `beweislast` widerspricht der geänderten Definition
* **Datei / Stelle:** `AustrianLawLean/GlBG/Rechtsfolgen.lean`, Zeile 58 (`## Befunde`, Punkt `Beweislast (beweislast)`)
* **Klasse:** 2
* **Behauptung in der Prosa:** „Wird die Diskriminierung nicht glaubhaft gemacht, ist sie nicht festgestellt (`nichtFestgestellt`); wird sie glaubhaft gemacht, entscheidet der Gegenbeweis; ohne Entscheidung bleibt `offen` (nie ‚festgestellt‘, nie ‚nicht festgestellt‘).“
* **Tatsächlicher Lean-Code:** In `def beweislast` (Zeilen 192–197) wurde der Zweig `| _, .ja => .nichtFestgestellt` eingeführt; `beweislast_ausgaenge` (Zeilen 294–298) beweist entsprechend `beweislast .offen .ja = .nichtFestgestellt` (sowie bereits zuvor `beweislast .nein .offen = .nichtFestgestellt`).
* **Gegenbeispiel:** `beweislast .offen .ja = .nichtFestgestellt` — die Glaubhaftmachung ist offen („ohne Entscheidung“), das Ergebnis ist dennoch `nichtFestgestellt`, nicht `offen`. Der Befund wurde bei der Änderung von `beweislast` nicht nachgeführt.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 Exaktheit nach `Grundlagen.WertungSchnittstelle` für `einstellung` behauptet, aber nicht bewiesen
* **Datei / Stelle:** `AustrianLawLean/GlBG/RahmenAllgemein.lean`, Zeile 17 (Kopftext, Punkt „Offen und Schnittstelle“)
* **Klasse:** 3
* **Behauptung in der Prosa:** „`einstellung`, `aufstieg` und `beweislast` verfeinern monoton; der Offen-Ausgang ist bei `einstellung` und `beweislast` genau (`Grundlagen.WertungSchnittstelle`).“
* **Tatsächlicher Lean-Code:** `Exakt` aus `Grundlagen.WertungSchnittstelle` wird nur für `beweislast` bewiesen (`beweislast_exakt`, Zeilen 204–216). Für `einstellung` (und ebenso für `aufstieg`) fehlt ein `Exakt`-Satz vollständig; im Modul stehen lediglich `einstellung_offen_gdw` (Zeile 150) und `aufstieg_offen_gdw` (Zeile 155), die nur die `offen`-Fälle charakterisieren und die Schnittstelle `Grundlagen.WertungSchnittstelle` gar nicht verwenden. (Sachlich wäre `Exakt` für `einstellung` und `aufstieg` beweisbar, ist aber nicht bewiesen.)

### 3.2 Antworten behaupten Allaussagen über jedes Monatsentgelt, die Sätze beweisen nur Einzelfälle
* **Datei / Stelle:** `AustrianLawLean/Fragen/GleichbehandlungRahmen.lean`, Zeilen 16–21 (`frage_bewerbung_mindestens`) und Zeilen 23–28 (`frage_bewerbung_hoechstens`)
* **Klasse:** 3
* **Behauptung in der Prosa:**
  * `frage_bewerbung_mindestens`: „das gilt für jedes Monatsentgelt, und ob der Arbeitgeber die 500-Euro-Grenze der Z 2 nachweist, ändert daran nichts (Z 1 geht vor).“
  * `frage_bewerbung_hoechstens`: „liegt der Rahmen bei höchstens 500 Euro, unabhängig vom Monatsentgelt.“
* **Tatsächlicher Lean-Code:** Beide Sätze prüfen per `decide` nur je ein konkretes Monatsentgelt (`200000` Cent bzw. `300000` Cent). Bei `frage_bewerbung_mindestens` wird der gefragte Betrag `399999` zudem nur für `nurVerweigerungBewiesen = .nein`, nicht auch für `.ja` geprüft (`400000` nur für `.ja`). Die allgemeinen Aussagen sind erst in `GlBG.RahmenAllgemein` (`einstellung_z1_gdw`, `einstellung_z1_vor`, `einstellung_z2_gdw`) bewiesen, werden in den Docstrings der Fragen aber nicht genannt oder verwendet.

### 3.3 Modell-Lesart bei `beweislast .offen .ja` nicht in `Rechtsfolgen.lean` und `frage_beweislast_gegenbeweis` ausgewiesen
* **Datei / Stelle:** `AustrianLawLean/GlBG/Rechtsfolgen.lean`, Zeilen 189–191 (`def beweislast`) und Zeile 61 (`## Annahmen`); `AustrianLawLean/Fragen/GleichbehandlungRahmen.lean`, Zeilen 36–40 (`frage_beweislast_gegenbeweis`)
* **Klasse:** 3
* **Behauptung in der Prosa:**
  * `def beweislast`: „Ein gelungener Gegenbeweis (`.ja`) schließt die Feststellung aus, auch wenn die Glaubhaftmachung offen ist …“
  * `frage_beweislast_gegenbeweis`: „Nein: Ist der Gegenbeweis des Beklagten nach § 12 Abs 12 Satz 2 gelungen, steht die Diskriminierung nicht fest, gleich ob die Glaubhaftmachung gelungen wäre.“
* **Problem:** Während `GlBG/RahmenAllgemein.lean` (Zeile 23) ehrlich als `Annahme` / `(Reading)` ausweist, dass nicht modelliert ist, ob ein Gericht den Gegenbeweis ohne vorherige Glaubhaftmachung überhaupt prüft, fehlt diese Kennzeichnung als Lesart an der Definition selbst (`Rechtsfolgen.lean`) sowie in der Antwort von `frage_beweislast_gegenbeweis` (die anders als die ersten beiden Fragen nicht einmal „im Modell“ oder eine „Annahme:“ nennt).

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Reine Definitionsentfaltungen im Docstring nicht ausgewiesen
* **Datei / Stelle:** `AustrianLawLean/GlBG/RahmenAllgemein.lean`, Zeilen 41–51 (`imRahmen_mindestens`, `imRahmen_hoechstens`), Zeilen 59–61 (`einstellung_z1_vor`), Zeilen 74–76 (`aufstieg_z1_vor`), Zeilen 138–139 (`belaestigung_nur_vermoegen_offen`)
* **Klasse:** 4
* **Befund:**
  * `belaestigung_nur_vermoegen_offen` ist wörtlich `:= rfl` (entfaltet nur `belaestigung .nein = .nichtBeziffert` und `imRahmen .nichtBeziffert b = .offen`), wird im Docstring aber als inhaltliche Aussage ohne Kennzeichnung als Definitionsentfaltung präsentiert.
  * `einstellung_z1_vor` und `aufstieg_z1_vor` sind jeweils `cases n <;> cases n' <;> rfl` auf das Wildcard-Muster `| .ja, _ => …` der Definition (das laut `Rechtsfolgen.lean` Zeile 61 eine Modellkonvention für einen sachlichen Widerspruch ist); `aufstieg_z1_vor` zitiert zudem `(§ 12 Abs 5)`, ohne den Charakter als Definitionsentfaltung/Modellkonvention zu nennen.
  * `imRahmen_mindestens` und `imRahmen_hoechstens` entfalten nur `imRahmen` und `Wertung.ofBool`, zitieren aber `§ 12 Abs 1 Z 1, …` bzw. `§ 12 Abs 1 Z 2, …`, ohne sie als Hilfssätze zur Definition auszuweisen.

### 4.2 Kopftext beschreibt schwache Monotonie ungenau als „wächst“
* **Datei / Stelle:** `AustrianLawLean/GlBG/RahmenAllgemein.lean`, Zeile 16 (Kopftext, Punkt „Belästigung“) zu `belaestigung_monoton` (Zeilen 125–129)
* **Klasse:** 4
* **Behauptung in der Prosa:** „Die Rechnung `entschaedigungBelaestigung` … wächst mit dem angemessenen Betrag …“
* **Tatsächlicher Lean-Code:** `belaestigung_monoton` beweist schwache Monotonie (`a ≤ a' → entschaedigungBelaestigung a ≤ entschaedigungBelaestigung a'`). Unter 1 000 Euro wächst der Betrag nicht, sondern bleibt konstant.
* **Gegenbeispiel:** `entschaedigungBelaestigung 10000 = 100000 = entschaedigungBelaestigung 50000` (100 € und 500 € ergeben beide 1 000 €). Der Docstring direkt am Satz (Zeile 125: „ergibt nie eine niedrigere Entschädigung“) ist korrekt; nur der Kopftext ist zu stark formuliert.

### 4.3 Grenze `166,66 Euro` ohne Hinweis auf Ganzzahl-Cent-Diskretisierung
* **Datei / Stelle:** `AustrianLawLean/GlBG/RahmenAllgemein.lean`, Zeile 15 (Kopftext) und Zeilen 95–97 (`z1_z2_aufstieg_ueberschneiden_gdw`)
* **Klasse:** 4
* **Behauptung in der Prosa:** „Beim Aufstieg überschneiden sich Z 1 und Z 2 genau bis zu einer Monatsdifferenz von 166,66 Euro (16 666 Cent); ab 166,67 Euro (drei Monate: 500,01 Euro) nicht mehr.“
* **Tatsächlicher Sachverhalt:** Exakt in Euro liegt die Grenze bei `500 / 3 = 166,666…` Euro (`166 2/3` Euro), da `3 × 166 2/3 = 500,00` Euro noch im Rahmen der Z 2 liegt. Die Grenze `166,66 Euro` entsteht nur durch die Modellierung von `d : Nat` in ganzen Cent (`3 × 16666 = 49998 ≤ 50000`, `3 × 16667 = 50001 > 50000`). In `## Nicht modelliert` (Zeile 28) ist die Cent-Eingabe zwar allgemein für „Monatsentgelte“ erwähnt, beim Satz selbst und im Kopftext fehlt aber der klärende Zusatz „in ganzen Cent“.

### 4.4 Titel und Einleitung von `GleichbehandlungRahmen.lean` nennen „Aufstieg“ (§ 12 Abs 5) ohne zugehörige Frage
* **Datei / Stelle:** `AustrianLawLean/Fragen/GleichbehandlungRahmen.lean`, Zeilen 4 und 6
* **Klasse:** 4
* **Behauptung in der Prosa:** Der Titel nennt `(Bewerbung, Aufstieg, Belästigung)` und Zeile 6 nennt `§ 12 Abs 1, 5, 11 und 12 GlBG`.
* **Tatsächlicher Inhalt:** Die vier Theoreme behandeln Bewerbung (`frage_bewerbung_mindestens`, `frage_bewerbung_hoechstens`), Belästigung (`frage_belaestigung_mindestens`) und Beweislast (`frage_beweislast_gegenbeweis`); zum Aufstieg (§ 12 Abs 5) enthält die Datei keine Frage, während „Beweislast“ im Klammerzusatz des Titels fehlt.

---

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 3, Klasse 4: 4

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 2.1 Befund zu `beweislast` veraltet | `## Befunde` in `GlBG/Rechtsfolgen.lean` nachgeführt (gelungener Gegenbeweis schließt die Feststellung auch bei offener Glaubhaftmachung aus, als Lesart). |
| 3.1 Exaktheit für `einstellung` nicht bewiesen | `einstellung_exakt` und `aufstieg_exakt` in `GlBG/RahmenAllgemein.lean` bewiesen; Kopftext nennt alle drei Sätze. |
| 3.2 Fragen beweisen nur Einzelfälle | `frage_bewerbung_mindestens` für beide Ausgänge des Nachweises der Z 2, `frage_bewerbung_hoechstens` für jedes Monatsentgelt; Docstrings nennen die Sätze. |
| 3.3 Lesart nicht ausgewiesen | Lesart in `## Annahmen` von `GlBG/Rechtsfolgen.lean` und in `frage_beweislast_gegenbeweis` genannt. |
| 4.1 Definitionsentfaltungen | Als „ausgewiesen“ gekennzeichnet (`imRahmen_mindestens`, `imRahmen_hoechstens`, `einstellung_z1_vor`, `aufstieg_z1_vor`, `belaestigung_nur_vermoegen_offen`). |
| 4.2 „wächst“ | Kopftext: „sinkt nie, wenn der angemessene Betrag steigt (unter 1 000 Euro bleibt sie gleich)“. |
| 4.3 166,66 Euro | „in ganzen Cent; exakt 500/3 Euro“ am Satz und im Kopf. |
| 4.4 Aufstieg ohne Frage | `frage_aufstieg_mindestens` ergänzt, Titel um „Beweislast“ ergänzt. |
