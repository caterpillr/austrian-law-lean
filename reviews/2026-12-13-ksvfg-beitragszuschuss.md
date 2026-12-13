# Semantische Prüfung: KSVFG (`Anspruch`, `Zuschuss`, `Fragen/Kuenstler`)

Geprüfte Dateien:
* `AustrianLawLean/KSVFG/Anspruch.lean`
* `AustrianLawLean/KSVFG/Zuschuss.lean`
* `AustrianLawLean/Fragen/Kuenstler.lean`

Abgleichsbasis: gespeicherte RIS-Quellen (`NOR40168048`, `NOR40255001`, `NOR40168062`, `NOR40220746`, `NOR40220747`, `NOR40255002`, `NOR40220749`, `NOR40168065`, `NOR40199562`, `NOR40199563`, `NOR40177275`, `NOR40264322`) sowie die Kriterien aus `SKILL.md`.

## Kurzprüfung der Schwerpunkte

1. **Definitionen gegen Wortlaut:** Faktoren (`12 * g`, `(65 + 6 * kinder) * g`), „überschreiten nicht“ (`≤` in `obergrenzeEingehalten`), Nebentätigkeit „bis zur Hälfte“ (`min j.nebentaetigkeit (untergrenze g / 2)`), § 17 Abs 7 (`durchschnittErreicht`), § 17 Abs 8 (`frueherNichtErreicht < 5` sowie `2020 ≤ kalenderjahr ≤ 2022`), § 17 Abs 9 (`untergrenzeMonate`), § 19 Abs 1 (`2001 ≤ jahr ≤ antragsjahr ≤ jahr + 4`), § 18 Abs 3 und 4 (`aliquot`, `verteile` in der Reihenfolge PV → KV → UV), § 22a Abs 6 (`zuschussMonate`) und § 23 Abs 1 Satz 3 (`rueckzahlungObergrenze`, `rueckzahlungUntergrenze`) sind im Kern korrekt formalisiert. Ausnahme: In `rueckwirkungAbs2` (§ 19 Abs 2) fehlt die Prüfung von Satz 4 (keine Zeiträume vor dem 1. Jänner 2001), siehe Klasse 3.
2. **Lesarten:** Die sechs Lesarten in `Anspruch.lean` (Verweis auf § 5 Abs 2 Z 2 ASVG, Abs 9 anteilig nach Monaten, Abs 7 Summe gegen Dreifaches, § 19 Abs 1 inklusive Antragsjahr) und die drei Lesarten in `Zuschuss.lean` (geltender Betrag 1 896 Euro mangels neuerer VO, Abs 3 ein Zwölftel je Monat, § 23 Abs 1 Satz 3 Deckelung durch den geleisteten Zuschuss) sind ehrlich markiert und im Docstring bzw. unter `Annahmen` mit ihrem Ergebnis benannt. Nur bei `durchschnittErreicht` bleibt unausgesprochen, dass ein einziges `g` für alle drei Jahre unterstellt wird (Klasse 4).
3. **Prosa ↔ Sätze und Zahlenbeispiele (2026: `g = 551,10 €`):** Alle Zahlenbeispiele stimmen rechnerisch (Untergrenze `12 × 551,10 = 6 613,20 €`, Hälfte `3 306,60 €`, Dreifaches `19 839,60 €`, Obergrenze `65 × 551,10 = 35 821,50 €`, +1 Kind `39 128,10 €`, +2 Kinder `42 434,70 €`, Zuschuss `1 896 € = 12 × 158 €`, 6 Monate `948 €`, 9 Monate `1 422 €`, Aufteilung `1 500 + 396 = 1 896 €`, Rückzahlung `36 321,50 − 35 821,50 = 500 €`). Bei zwei Monotoniesätzen ist jedoch die Richtung im Docstring verdreht (Klasse 1), und bei `aliquot_le_jahresbetrag` widerspricht der Docstring der eigenen Definition und Hypothese (Klasse 2).
4. **Verweis „§ 5 Abs. 2 Z 2 ASVG“:** Die Behauptung stimmt gegen die gespeicherten RIS-Fassungen. In `NOR40177275` (Fassung 01.01.2016) enthielt § 5 Abs 2 ASVG noch Z 1 (Tagesgrenze) und Z 2 (Monatsgrenze 415,72 €). In `NOR40264322` (geltende Fassung ab 01.01.2023) hat § 5 Abs 2 ASVG keine Zifferngliederung mehr („Ein Beschäftigungsverhältnis gilt als geringfügig, wenn daraus im Kalendermonat kein höheres Entgelt als 425,70 € (Anm. 1) gebührt.“). Der Verweis auf „Z 2“ geht im geltenden Wortlaut tatsächlich ins Leere (kleine Ungenauigkeit bei der Aufzählung von Abs 5 Z 3: siehe Klasse 4).
5. **Fragen (`AustrianLawLean/Fragen/Kuenstler.lean`):** Alle sechs Antworten beginnen mit „Ja“ bzw. „Nein“ und stimmen inhaltlich mit den bewiesenen Sätzen überein (eine kleine Quantoren-Unschärfe bei `frage_nebentaetigkeit`: siehe Klasse 4).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

### 1. `AustrianLawLean/KSVFG/Anspruch.lean`, `obergrenze_mono` (Z. 247–250)
* **Klasse:** 1
* **Behauptung im Docstring:** „Mehr Kinder **heben** die Obergrenze nie: Wer die Obergrenze mit `k` Kindern einhält, hält sie auch mit mehr Kindern ein.“
* **Tatsächliche Aussage im Lean-Code:** `(h : k ≤ k') : obergrenze g k ≤ obergrenze g k'`. Mit mehr Kindern **sinkt** die Obergrenze nie (sie steigt vielmehr um `6 * g` je Kind, wie `obergrenze_kind` in Z. 241–245 zeigt). Der erste Satzteil im Docstring kehrt die Richtung der bewiesenen Ungleichung genau um und widerspricht dem eigenen zweiten Satzteil.
* **Gegenbeispiel:** Für `g = 55110` (2026), `k = 0`, `k' = 1` gilt `obergrenze 55110 0 = 3582150 < 3912810 = obergrenze 55110 1`: Mehr Kinder heben die Obergrenze um 3 306,60 Euro.

### 2. `AustrianLawLean/KSVFG/Zuschuss.lean`, `betrag_ruhen_mono` (Z. 176–180)
* **Klasse:** 1
* **Behauptung im Docstring:** „Mehr Monate des Ruhens **verringern** den Zuschuss nie (Monotonie in den Ruhensmonaten, `Nat`-Subtraktion: ab mehr Ruhensmonaten als Anspruchsmonaten gebührt nichts).“
* **Tatsächliche Aussage im Lean-Code:** `(h : r ≤ r') : betrag m r' ≤ betrag m r`. Mit mehr Ruhensmonaten (`r ≤ r'`) wird der Zuschuss kleiner oder gleich (`betrag m r' ≤ betrag m r`), d. h. mehr Monate des Ruhens **erhöhen** den Zuschuss nie.
* **Gegenbeispiel:** Für `m = 12`, `r = 0`, `r' = 3` gilt `betrag 12 0 = 189600` (1 896 Euro), aber `betrag 12 3 = 142200` (1 422 Euro, vgl. `ruhen_beispiel` in Z. 174): Drei Monate Ruhen verringern den Zuschuss um 474 Euro.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 3. `AustrianLawLean/KSVFG/Zuschuss.lean`, `aliquot_le_jahresbetrag` (Z. 182–186)
* **Klasse:** 2
* **Behauptung im Docstring:** „Der Zuschuss eines Jahres übersteigt nie den Jahresbetrag, **auch wenn mehr als zwölf Monate eingegeben werden**: Für `m ≤ 12` gilt `aliquot jahresbetrag m ≤ jahresbetrag`.“
* **Tatsächliche Aussage im Lean-Code:** `aliquot (betrag monate : Nat) : Nat := betrag * monate / 12` (Z. 90) begrenzt `monate` nicht auf 12, und der Satz `aliquot_le_jahresbetrag` verlangt ausdrücklich die Hypothese `(h : m ≤ 12)`. Die Behauptung „auch wenn mehr als zwölf Monate eingegeben werden“ ist im Modell falsch.
* **Gegenbeispiel:** Für `m = 13` ergibt `aliquot jahresbetrag 13 = 189600 * 13 / 12 = 205400` (2 054 Euro) > `189600` (`jahresbetrag`).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 4. `AustrianLawLean/KSVFG/Anspruch.lean`, `rueckwirkungAbs2` (Z. 386–390)
* **Klasse:** 3
* **Behauptung im Docstring:** „§ 19 Abs 2 **Satz 2 bis 4**: Für Zeiträume, für die die Pflichtversicherung nachträglich festgestellt wurde, besteht der Anspruch nur bei fristgerechtem Antrag und wenn die Annahme des Nichtbestehens nicht auf einer Meldepflichtverletzung oder unwahren oder unvollständigen Angaben beruht …“
* **Tatsächliche Aussage im Lean-Code:** `def rueckwirkungAbs2 (feststellung antrag : Datum) (verletzt : Bool) : Bool := antragFristgerecht feststellung antrag && !verletzt`. § 19 Abs 2 **Satz 4** K-SVFG (`NOR40168062`) lautet jedoch: „Abs. 1 letzter Satz ist anzuwenden“ (kein Anspruch für vor dem 1. Jänner 2001 liegende Zeiträume). Die Definition nimmt keinen Zeitraum bzw. kein Kalenderjahr entgegen und prüft `2001 ≤ jahr` nicht; Satz 4 ist damit entgegen dem Docstring nicht modelliert.
* **Gegenbeispiel:** `rueckwirkungAbs2 ⟨2001, 2, 1⟩ ⟨2001, 3, 1⟩ false = true`, obwohl ein im Jahr 2000 liegender Zeitraum nach § 19 Abs 2 Satz 4 iVm Abs 1 Satz 2 ausgeschlossen wäre.

---

## Klasse 4 — Kleinere Unschärfen

### 5. `AustrianLawLean/KSVFG/Anspruch.lean`, `## Befunde` (Z. 74–75)
* **Klasse:** 4
* **Behauptung in `## Befunde`:** „§ 17 Abs 1 Z 2 und Z 4, **Abs 5 Z 3** und Abs 6 verweisen auf ‚Betrages gemäß § 5 Abs. 2 Z 2 ASVG‘.“
* **Tatsächlicher Wortlaut (`NOR40255001`):** § 17 Abs 5 Z 3 verweist auf „bis zur Hälfte des Betrages gemäß Abs. 1 Z 2“, also nur mittelbar auf § 5 Abs 2 Z 2 ASVG. Den wörtlichen Verweis auf „Betrages gemäß § 5 Abs. 2 Z 2 ASVG“ enthalten nur Abs 1 Z 2, Abs 1 Z 4 und Abs 6.

### 6. `AustrianLawLean/KSVFG/Anspruch.lean` (Z. 9) und `AustrianLawLean/KSVFG/Zuschuss.lean` (Z. 8), Dateikopf
* **Klasse:** 4
* **Behauptung im Dateikopf:** `§ 19 NOR40168062 (ab 15. 1. 2015)` bzw. `§ 23 NOR40168065 (ab 15. 1. 2015)`.
* **Tatsächliche Angabe in den RIS-Quellen:** Sowohl `NOR40168062.txt` als auch `NOR40168065.txt` weisen das Inkrafttretensdatum **14.01.2015** aus (BGBl. I Nr. 15/2015).

### 7. `AustrianLawLean/KSVFG/Anspruch.lean`, `rueckwirkung_grenzen` (Z. 372–378) und `durchschnitt_dreijahr_beispiel` (Z. 343–348)
* **Klasse:** 4
* **Unvollständige beidseitige Schwellenabsicherung / implizite Annahme:**
  * In `rueckwirkung_grenzen` ist die obere Grenze `jahr ≤ antragsjahr` nur auf der unzulässigen Seite getestet (`rueckwirkungMoeglich 2026 2027 = false`), nicht am letzten noch zulässigen Wert (`rueckwirkungMoeglich 2026 2026 = true` fehlt).
  * In `durchschnitt_dreijahr_beispiel` wird die Dreijahresgrenze (19 839,60 Euro) mit 24 000 Euro vs. 18 000 Euro getestet statt scharf am Übergangspunkt (`1983960` vs. `1983959` Cent). Zudem verwendet `durchschnittErreicht (g a b c : Nat)` stillschweigend eine einheitliche Geringfügigkeitsgrenze `g` für alle drei Jahre, obwohl `g` jährlich aufgewertet wird (vgl. `NOR40264322`, Anm. 1).
* **Vorschlag:** `rueckwirkungMoeglich 2026 2026 = true` in `rueckwirkung_grenzen` sowie einen scharfen Grenzsatz `durchschnittErreicht geringfuegigkeit2026 661320 661320 661320 = true ∧ durchschnittErreicht geringfuegigkeit2026 661320 661320 661319 = false` ergänzen.

### 8. `AustrianLawLean/Fragen/Kuenstler.lean`, `frage_nebentaetigkeit` (Z. 40–47)
* **Klasse:** 4
* **Behauptung in der Antwort:** „allein erreichen sie die Untergrenze eines vollen Kalenderjahres **nie**.“
* **Tatsächliche Aussage im Lean-Satz:** Der Typ von `frage_nebentaetigkeit` prüft nur den Einzelwert `nebentaetigkeit := 5000000` (50 000 Euro), obwohl der im Beweis aufgerufene Satz `nebentaetigkeit_allein_reicht_nie` die Aussage bereits für jedes `n : Nat` liefert. Ein allquantifizierter Satztyp (`∀ n, untergrenzeErreicht geringfuegigkeit2026 { beispiel with kuenstlerisch := 0, nebentaetigkeit := n } = false`) würde die Antwort direkt decken.

---

Funde: Klasse 1: 2, Klasse 2: 1, Klasse 3: 1, Klasse 4: 4

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 `obergrenze_mono` (Klasse 1) | Docstring berichtigt: Mehr Kinder senken die Obergrenze nie. |
| 2 `betrag_ruhen_mono` (Klasse 1) | Docstring berichtigt: Mehr Monate des Ruhens erhöhen den Zuschuss nie. |
| 3 `aliquot_le_jahresbetrag` (Klasse 2) | Docstring auf die Hypothese `m ≤ 12` beschränkt, Hinweis, dass `aliquot` die Monate nicht begrenzt. |
| 4 `rueckwirkungAbs2` (Klasse 3) | Neuer Parameter `jahr`, Prüfung `2001 ≤ jahr` (Satz 4 mit Abs 1 letzter Satz); Beispielsatz um 2001 und 2000 erweitert. |
| 5 Befund Abs 5 Z 3 (Klasse 4) | Aus der Aufzählung der wörtlichen Verweise gestrichen. |
| 6 Inkrafttreten 14. 1. 2015 (Klasse 4) | In beiden Köpfen berichtigt. |
| 7 Grenzen (Klasse 4) | `rueckwirkungMoeglich 2026 2026 = true` und scharfer Dreijahres-Grenzsatz ergänzt; gleiches `g` für drei Jahre in Annahme 5 und im Docstring genannt. |
| 8 `frage_nebentaetigkeit` (Klasse 4) | Satztyp auf `∀ n` umgestellt. |
