# Semantische Prüfung: `LDG/BerufsschuleAllaussagen.lean` und `Fragen/Lehrerdienstrecht.lean`

Geprüft wurden `AustrianLawLean/LDG/BerufsschuleAllaussagen.lean`, die zwei neuen Fragen am Ende von `AustrianLawLean/Fragen/Lehrerdienstrecht.lean` sowie die zugehörigen Einträge in `site/befunde.md`, `site/module.md` und `stand.json` gegen § 52 LDG 1984 (`NOR40277182`, gültig vom 1. 9. 2026 bis 31. 8. 2029) nach dem Standard von `semantische-pruefung`.

## Überblick zu den Schwerpunkten

1. **Docstrings, Befunde, Ungleichungsrichtungen und Quantoren:** Alle Ungleichungen und Monotonie-/Antitonierichtungen zeigen in die richtige Richtung (keine Klasse-1-Funde). Alle Sätze in `BerufsschuleAllaussagen.lean` sind allquantifiziert (mit den im Text genannten Intervall- bzw. Positivitätsbedingungen). Drei Behauptungen in `## Befunde`, einem Docstring und einer Frage gehen jedoch über das im jeweiligen Satztyp Bewiesene hinaus (Klasse 3).
2. **Wörtliche Zitate (§ 52 Abs 3, 10, 11, 18 LDG):** Alle vier Zitate im Kopf von `AustrianLawLean/LDG/BerufsschuleAllaussagen.lean` (Zeilen 11–19) stimmen wörtlich mit `NOR40277182` überein.
3. **Obergrenze von vier Wochenstunden (§ 52 Abs 3) und 0,25-Zuschlag:** Die Aussage, dass die Obergrenze „nicht mehr als vier Wochenstunden“ bei Z 1 und Z 2 nie bindet, ist für die geltende Fassung (`NOR40277182`, die in Abs 3 nur Z 1 und Z 2 mit je höchstens 2 Wochenstunden enthält) richtig. Dass der Zuschlag von 0,25 Wochenstunden („Darüber hinaus“ an lehrgangsmäßigen Berufsschulen) nicht unter den Deckel fällt, ist in `## Befunde`, in `gesamtminderung_hoechstens` und in `frage_minderung_deckel` sauber als **Lesart** gekennzeichnet. Allerdings beweist `frage_minderung_deckel` im Satztyp selbst nicht die Wirkungslosigkeit des Deckels (siehe Klasse 3).
4. **Annahmen und Lesarten der Definitionen:** Die Definitionen aus `LDG.Berufsschule` werden unverändert übernommen; die Abrundung auf volle Gruppen (Issue #277) und die Angabe der Anspruchsberechtigungen durch den Aufrufer sind konsistent als Lesarten/Annahmen ausgewiesen und nicht verschärft. Nur bei `abzugsstunden_werkstaette_ge_iff` und in `site/befunde.md` fehlt die implizite Bedingung, dass die jeweils andere Schülergruppe `0` ist (siehe Klasse 4).
5. **Beispiele an Grenzen:** Zu den genannten Schwellen 840/839 und 1288/1287 Schüler (`abzugsstunden_ge_iff`, Abs-11-Sätze, `frage_stellvertretung_schuelerzahl`) sowie zu 811/812 Schülern (`abzugsstunden_mono`), 5/5 Anspruchsberechtigungen (`gesamtminderung`), 26 Anlagen / 21 Klassen (`minderungEdv`) und 12,66/12,65 Stunden (`erfuellt`) sind konkrete Beispiele vorhanden. Für `abzugsstunden_werkstaette_ge_iff` (600/599 bzw. 920/919 Werkstättenschüler) fehlt ein entsprechendes Beispiel.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 1. `AustrianLawLean/LDG/BerufsschuleAllaussagen.lean`, Zeile 41 und Zeilen 261–264 — `hoechstminderungViertel_le` (Klasse 3)
* **Behauptung im Befund (Zeile 41):** „Viertel-Minderung (`hoechstminderungViertel_le`): **Höchstens ein Viertel der Lehrverpflichtung**, nie mehr als diese selbst; ab 1. 9. 2029 keine.“
* **Tatsächliche Aussage im Lean-Code (Zeilen 262–263):**
  `hoechstminderungViertel f lv ≤ lv ∧ (f = .ohneViertel → hoechstminderungViertel f lv = 0)`
* **Begründung:** Der Satz beweist nur `≤ lv` („nie mehr als diese selbst“) und den Wegfall in `.ohneViertel`, aber **nicht** die Viertel-Schranke (`4 * hoechstminderungViertel f lv ≤ lv` bzw. `hoechstminderungViertel f lv ≤ lv / 4`). Eine fehlerhafte Definition `hoechstminderungViertel .mitViertel lv := lv` (100 % statt 25 %) würde `hoechstminderungViertel_le` ebenfalls erfüllen. Entweder sollte der Satz um `hoechstminderungViertel f lv ≤ lv / 4` (bzw. `4 * hoechstminderungViertel f lv ≤ lv`) verstärkt oder der Befund auf das tatsächlich Bewiesene beschränkt werden.

### 2. `AustrianLawLean/LDG/BerufsschuleAllaussagen.lean`, Zeilen 163–168 — `minderungSchularbeiten_mono` (Klasse 3)
* **Behauptung im Docstring (Zeile 163):** „Abs 3 Z 1 und 2: Die Minderung je Fachgruppe wächst mit der Zahl der Anspruchsberechtigungen **und beträgt höchstens zwei Wochenstunden**.“
* **Tatsächliche Aussage im Lean-Code (Zeilen 164–165):**
  `{a b : Nat} (h : a ≤ b) : minderungSchularbeiten a ≤ minderungSchularbeiten b`
* **Begründung:** Der zweite Teil der Behauptung („und beträgt höchstens zwei Wochenstunden“) ist nicht Bestandteil von `minderungSchularbeiten_mono`, sondern wird erst im nachfolgenden Satz `minderungSchularbeiten_le` (Zeilen 170–174) bewiesen. Zudem legt „wächst“ strenges Wachstum nahe, obwohl nur schwache Monotonie (Treppenfunktion) vorliegt (Gegenbeispiel für strenges Wachstum: `1 < 4`, aber `minderungSchularbeiten 1 = minderungSchularbeiten 4 = 100`). Besser: „nimmt mit der Zahl der Anspruchsberechtigungen nie ab“ und den Verweis auf die Obergrenze aus diesem Docstring streichen.

### 3. `AustrianLawLean/Fragen/Lehrerdienstrecht.lean`, Zeilen 85–95 — `frage_minderung_deckel` (Klasse 3)
* **Behauptung im Docstring (Zeile 86):** „Die Obergrenze ‚nicht mehr als vier Wochenstunden‘ wirkt bei Z 1 und 2 nie.“
* **Tatsächliche Aussage im Lean-Code (Zeile 89):**
  `gesamtminderung 5 5 true = 425 ∧ gesamtminderung 5 5 false = 400 ∧ (∀ a b : Nat, gesamtminderung a b false ≤ 400)`
* **Begründung:** Der dritte Konjunktionszweig `∀ a b : Nat, gesamtminderung a b false ≤ 400` sagt nicht aus, dass der Deckel wirkungslos ist — diese Ungleichung gälte wegen `min 400 (...)` in `gesamtminderung` selbst dann, wenn Z 1 und Z 2 zusammen 500 ergäben und der Deckel tatsächlich abschnitte. Zwar wird im *Beweis* `gesamtminderung_deckel_wirkungslos` angewendet, aber im *Satztyp* erscheint die Wirkungslosigkeit nicht. Um die Aussage im Satz abzubilden, müsste der dritte Teil `∀ a b : Nat, gesamtminderung a b false = minderungSchularbeiten a + minderungSchularbeiten b` (oder `minderungSchularbeiten a + minderungSchularbeiten b ≤ 400`) lauten.

---

## Klasse 4 — Kleinere Unschärfen

### 1. `AustrianLawLean/LDG/BerufsschuleAllaussagen.lean`, Zeile 32 und Zeilen 65–69 — `abzugsstunden_werkstaette_ge_iff` (Klasse 4)
* **Behauptung in Befund (Zeile 32) und Docstring (Zeile 65):** „beziehungsweise `20 · n` Werkstättenschülern“ / „mindestens `n` Abzugsstunden genau ab `20 · n` solchen Schülern.“
* **Tatsächliche Aussage im Lean-Code (Zeilen 66–67):**
  `n ≤ abzugsstunden 0 werkstaetten ↔ 20 * n ≤ werkstaetten`
* **Begründung:** Im Gegensatz zu `abzugsstunden_ge_iff` („ohne Werkstättenschüler“) fehlt hier der Zusatz „(ohne sonstige Schüler)“, obwohl `schueler = 0` fixiert ist. Mit sonstigen Schülern gilt die Äquivalenz nicht (Gegenbeispiel: `schueler = 28`, `werkstaetten = 0` ergibt `1 ≤ abzugsstunden 28 0`, obwohl `20 * 1 ≤ 0` falsch ist). Außerdem fehlt ein konkretes Grenzbeispiel für Werkstättenschüler (z. B. `600`/`599` für 30 und `920`/`919` für 46 Abzugsstunden).

### 2. `AustrianLawLean/LDG/BerufsschuleAllaussagen.lean`, Zeile 34 und Zeilen 125–130 — `stellvertretung_summe` (Klasse 4)
* **Behauptung in Befund (Zeile 34) und Docstring (Zeile 125):** „zwischen 23 und 46 Abzugsstunden ergibt die Mindestlehrverpflichtung der Stellvertretung zusammen mit den über 23 hinausgehenden Abzugsstunden immer 23.“
* **Tatsächliche Aussage im Lean-Code (Zeilen 127–128):**
  `{abzug : Nat} (h1 : 23 ≤ abzug) (h2 : abzug ≤ 46) : stellvertretungMinimum abzug + (abzug - 23) = 23`
* **Begründung:** Nach § 52 Abs 11 Satz 1 LDG ist eine Stellvertretung erst bei mehr als 29 (also ab 30) Abzugsstunden zu bestellen. Im Bereich `23 ≤ abzug ≤ 29` existiert rechtlich keine Stellvertretung; der Satz beschreibt dort lediglich eine arithmetische Eigenschaft der total definierten Hilfsfunktion `stellvertretungMinimum`. Ein kurzer Hinweis im Docstring (oder die Einschränkung auf `30 ≤ abzug` für den Anwendungsbereich der Stellvertretung) wäre präziser.

### 3. `site/befunde.md`, Zeile 62 — Eintrag „Berufsschulleitung: Stellvertretung ab 840 Schülern, Deckel ohne Wirkung.“ (Klasse 4)
* **Behauptung (Zeile 62):** „Im Modell (Abrundung auf volle Gruppen) ist eine Stellvertretung genau ab 840 Schülern zu bestellen, und die Obergrenze von vier Wochenstunden in § 52 Abs 3 LDG bindet bei Z 1 und Z 2 nie.“
* **Begründung:** Die Aussage „genau ab 840 Schülern“ lässt die Bedingung „ohne Werkstätten- oder Laboratoriumsunterricht“ weg. Mit Werkstättenschülern ist die Schwelle von 30 Abzugsstunden bereits bei 600 Werkstättenschülern erreicht (`abzugsstunden 0 600 = 30`). Zudem fehlen — anders als bei den umliegenden Einträgen in `site/befunde.md` — die Verweise auf die bewiesenen Satznamen in Backticks (`abzugsstunden_ge_iff`, `stellvertretungNoetig_iff`, `gesamtminderung_deckel_wirkungslos`).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 3

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3, Nr. 1 (`hoechstminderungViertel_le`) | Der Satz beweist jetzt `≤ lv / 4`; Befund und Docstring angepasst. |
| Klasse 3, Nr. 2 (`minderungSchularbeiten_mono`) | Docstring auf „nimmt nie ab (Treppenfunktion)“ beschränkt; die Obergrenze steht bei `minderungSchularbeiten_le`. |
| Klasse 3, Nr. 3 (`frage_minderung_deckel`) | Dritter Teil lautet jetzt `gesamtminderung a b false = minderungSchularbeiten a + minderungSchularbeiten b` für alle `a`, `b`; Antworttext nennt das. |
| Klasse 4, Nr. 1 (`abzugsstunden_werkstaette_ge_iff`) | Bedingung „keine sonstigen Schüler“ in Kopf und Docstring ergänzt; Beispiel mit 600/599 und 920/919 Werkstättenschülern. |
| Klasse 4, Nr. 2 (`stellvertretung_summe`) | Hinweis im Docstring und Befund, dass rechtlich erst ab 30 Abzugsstunden eine Stellvertretung besteht. |
| Klasse 4, Nr. 3 (`site/befunde.md`) | Bedingung „ohne Werkstättenunterricht“ (bei lauter Werkstättenschülern ab 600) und Satznamen ergänzt. |
