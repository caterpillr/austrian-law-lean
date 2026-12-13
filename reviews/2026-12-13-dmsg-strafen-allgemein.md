# Semantische Prüfung: `AustrianLawLean/DMSG/Strafen.lean` (Abschnitt „Allgemeine Sätze“ und neuer Befund-Punkt)

Geprüft wurden die Änderungen in `AustrianLawLean/DMSG/Strafen.lean` (neuer Befund-Punkt im Dateikopf, Zeilen 71–75, sowie der neue Abschnitt „Allgemeine Sätze“, Zeilen 260–328) gegen die im Dateikopf zitierten Normtexte des § 37 DMSG und die Definitionen im Modul.

## Zusammenfassung der Prüfpunkte

* **Rahmen und Höchstbeträge (§ 37 DMSG):** Alle im Modell und in den neuen Sätzen verwendeten Rahmen, Behördenzuständigkeiten, Euro-Cent-Umrechnungen und Fristen stimmen mit dem zitierten Wortlaut des § 37 DMSG überein (Abs 1: Landesgericht, 360 Tagessätze; Abs 2 Z 1: BVB, 50 800 Euro = `5080000` Cent; Abs 3 Z 2: BVB, 25 400 Euro = `2540000` Cent, Verfall möglich; Abs 4 Z 1, 2, 5: BVB, 5 000 Euro = `500000` Cent, kein Verfall; Abs 5 Z 1: BVB, 2 100 Euro = `210000` Cent; Abs 9: 5 Jahre = 60 Monate).
* **Lesart bei zusammentreffenden Verstößen (§ 10 Abs 1 und 2):** Die Priorisierung von § 10 Abs 1 (§ 37 Abs 3) vor § 10 Abs 2 (§ 37 Abs 4) in `deliktFuerSuche` ist im neuen Befund-Punkt (Zeile 73), in der Abschnittseinleitung (Zeile 263) und im Docstring von `beide_verbote_schwereres_delikt` (Zeile 273) durchgängig als **Lesart** gekennzeichnet.
* **Docstrings, Richtungen und Beispiele:** Die Ungleichungen (`500000 < 2540000`, `210000 ≤ c ∧ c ≤ 5080000`) und die Antitonie in `abs9_antiton` haben die richtige Richtung. Bei `hoechstCent_schranken` und `allgemeine_saetze_beispiele` gehen die Docstrings jedoch über das tatsächlich Bewiesene hinaus (Klasse 3), und der Beispielblock deckt nicht alle allgemeinen Sätze ab (Klasse 4).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `hoechstCent_schranken`: Docstring behauptet Existenz und Zerstörungs-Ausnahme, Satz beweist nur bedingte Schranken
* **Datei & Zeilen:** `AustrianLawLean/DMSG/Strafen.lean`, Zeilen 302–306
* **Deklaration:** `hoechstCent_schranken`
* **Klasse:** 3
* **Behauptung im Docstring:** „Allgemein: Jedes vorsätzlich begangene Delikt des Modells hat einen Höchstbetrag in Euro-Cent zwischen 2 100 und 50 800 Euro, außer der Zerstörung (Tagessätze, gerichtlich).“
* **Tatsächliche Aussage im Lean-Code:**
  ```lean
  theorem hoechstCent_schranken (d : Delikt) (c : Nat) (h : hoechstCent d true = some c) :
      210000 ≤ c ∧ c ≤ 5080000
  ```
* **Begründung:** Durch die Prämisse `h : hoechstCent d true = some c` beweist der Satz nur: *sofern* `hoechstCent d true` einen Cent-Betrag `some c` liefert, liegt dieser zwischen `210000` und `5080000`. Er beweist weder, dass jedes Delikt `d ≠ .zerstoerung` tatsächlich einen Euro-Cent-Höchstbetrag hat (`∃ c, hoechstCent d true = some c`), noch, dass `.zerstoerung` keinen hat (`hoechstCent .zerstoerung true = none`, Tagessätze, gerichtlich). Als Gegenbeispiel auf Modellebene würde eine geänderte Funktion `hoechstCent`, die für alle Delikte `none` oder für `.zerstoerung` ebenfalls `some 300000` zurückgibt, `hoechstCent_schranken` weiterhin erfüllen. (Zwar stehen die Einzelwerte bereits in `rangfolge_hoechstbetraege` und die Gerichtszuständigkeit in `nur_zerstoerung_gerichtlich`, der Docstring von `hoechstCent_schranken` behauptet aber mehr, als dieser Satz selbst beweist.)

### 2. `allgemeine_saetze_beispiele`: Docstring verspricht „nur das Gerät“ und „beide Verbote“, der Satz prüft beides nicht
* **Datei & Zeilen:** `AustrianLawLean/DMSG/Strafen.lean`, Zeilen 315–328
* **Deklaration:** `allgemeine_saetze_beispiele`
* **Klasse:** 3
* **Behauptung im Docstring:** „Auf dem geschützten Grundstück sucht der Sondengänger nach Denkmalen (beide Verbote): Nachforschung, Verfall möglich; ohne Suche nach Denkmalen nur das Gerät, kein Verfall; mit Bewilligung kein Delikt; 61 Monate sind auch mit weiteren 12 Monaten nicht verfolgbar.“
* **Tatsächliche Aussage im Lean-Code:**
  * Für den Fall ohne Suche nach Denkmalen steht nur `verfallMoeglich .metallsuchgeraetAufGeschuetztemGrund = Bodenfunde.verbotenAbs1 { sondengaenger with suchtDenkmale := false, grundstueckMitGeschuetztemDenkmal := true }`. Es fehlt das Konjunkt `deliktFuerSuche { sondengaenger with suchtDenkmale := false, grundstueckMitGeschuetztemDenkmal := true } = some .metallsuchgeraetAufGeschuetztemGrund` („nur das Gerät“).
  * Für den ersten Fall („beide Verbote“) wird nicht geprüft, dass tatsächlich auch `Bodenfunde.verbotenAbs2 { sondengaenger with grundstueckMitGeschuetztemDenkmal := true } = true` gilt.
  * Die beiden Verfall-Konjunkte prüfen nur die Gleichheit `verfallMoeglich … = Bodenfunde.verbotenAbs1 …` (zwar tatsächlich `true = true` bzw. `false = false`, also nicht leer, aber ohne explizites `= true` für „Verfall möglich“ bzw. `= false` für „kein Verfall“).
* **Begründung:** Der Teil „ohne Suche nach Denkmalen nur das Gerät“ ist in `allgemeine_saetze_beispiele` schlicht nicht enthalten (er war nur weiter oben in `fund_delikte_beispiel` geprüft worden), und das Vorliegen beider Verbote im ersten Beispiel wird im Satz nicht mitbewiesen.

---

## Klasse 4 — Kleinere Unschärfen

### 1. `allgemeine_saetze_beispiele`: Kein Beispiel für `hoechstCent_schranken` und nur eine Seite bei `abs9_antiton`
* **Datei & Zeilen:** `AustrianLawLean/DMSG/Strafen.lean`, Zeilen 315–328
* **Deklaration:** `allgemeine_saetze_beispiele`
* **Klasse:** 4
* **Begründung:** Der Satz ist als Beispielsammlung „zu den allgemeinen Sätzen“ angelegt, enthält aber kein Beispiel zu `hoechstCent_schranken` (weder untere noch obere Schranke noch die `none`-Ausnahme `.zerstoerung`). Bei `abs9_antiton` wird nur `verfolgbarNachAbs9 (61 + 12) = false` geprüft, ohne die Ausgangsseite `verfolgbarNachAbs9 61 = false` im selben Beispiel mitzuführen (die Grenze `60`/`61` ist allerdings bereits beidseitig in `rahmen_beispiele`, Zeile 257, abgesichert).
* **Vorschlag:** In `allgemeine_saetze_beispiele` die fehlenden Konjunkte ergänzen, z. B. `Bodenfunde.verbotenAbs2 { sondengaenger with grundstueckMitGeschuetztemDenkmal := true } = true`, `deliktFuerSuche { sondengaenger with suchtDenkmale := false, grundstueckMitGeschuetztemDenkmal := true } = some .metallsuchgeraetAufGeschuetztemGrund`, `hoechstCent .veraeusserungOhneBewilligung true = some 210000`, `hoechstCent .veraenderung true = some 5080000` und `verfolgbarNachAbs9 61 = false`.

### 2. Abschnittseinleitung „Allgemeine Sätze“: „Die Sätze oben prüfen einzelne Werte“ übersieht bereits vorhandene allgemeine Sätze
* **Datei & Zeilen:** `AustrianLawLean/DMSG/Strafen.lean`, Zeilen 260–264
* **Deklaration:** Abschnitts-Kommentar `### Allgemeine Sätze (für alle Eingaben)`
* **Klasse:** 4
* **Begründung:** Die Einleitung behauptet pauschal „Die Sätze oben prüfen einzelne Werte.“ Oberhalb von Zeile 260 stehen jedoch neben den Einzelbeispielen bereits vier allquantifizierte Sätze (`nur_zerstoerung_gerichtlich`, `fahrlaessig_nicht_nach_37`, `suche_delikt_hat_rahmen` und `nach_fuenf_jahren_nicht_mehr`). Die Formulierung sollte entsprechend eingeschränkt werden (z. B. „Die Beispielsätze oben prüfen einzelne Werte“).

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 2

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3, 1 (`hoechstCent_schranken`) | Docstring auf die bedingte Aussage gekürzt; Verweis auf `rangfolge_hoechstbetraege` und `nur_zerstoerung_gerichtlich` für Existenz und Ausnahme der Zerstörung. |
| Klasse 3, 2 (`allgemeine_saetze_beispiele`) | Beispiel um `verbotenAbs1`/`verbotenAbs2`, das Delikt „nur Gerät“ und ausdrückliche `= true`/`= false` für den Verfall ergänzt. |
| Klasse 4, 1 | Beispiele für beide Enden der Schranken (2 100 und 50 800 Euro) und für `verfolgbarNachAbs9 60/61` ergänzt. |
| Klasse 4, 2 | Einleitung: „Die Beispielsätze oben“. |
