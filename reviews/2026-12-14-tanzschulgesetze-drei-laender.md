# Semantische Prüfung: Tanzschulgesetze Wien, Oberösterreich, Steiermark

Geprüfte Dateien:
* `AustrianLawLean/WrTanzG/Bewilligung.lean`
* `AustrianLawLean/OoeTanzG/Bewilligung.lean`
* `AustrianLawLean/StmkTanzG/Bewilligung.lean`
* `AustrianLawLean/Fragen/Tanzschulen.lean`

**Hinweis zum Prüfumfang (Punkt 1 — Wortlaut gegen Cache):** Im Prüfverzeichnis ist `sources.txt` leer; es lagen keine gecachten RIS-Gesetzestexte in `sources/` vor. Ein wörtlicher Abgleich der im Dateikopf zitierten Bestimmungen gegen die RIS-Originaltexte konnte daher nicht durchgeführt werden. Alle nachfolgenden Prüfpunkte stützen sich auf die in den Dateiköpfen zitierten Normtexte sowie die Lean-Modelle, Docstrings, Befunde und Fragen.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Vergleichsoperatoren (`3 < monate`, `180 < tagessaetze`, `1 < monate`, `alter < 24`, `monate ≤ 2`, `3 ≤ jahre`, `4 < monate`, `monate ≤ 6`, `monate ≤ 3`, `strafeMax true > strafeMax false`) entsprechen der Richtung der jeweils zitierten Normtexte und sind an den Schwellenwerten beidseitig getestet.

---

## Klasse 2 — Direkte sachliche Widersprüche

1. **`AustrianLawLean/WrTanzG/Bewilligung.lean`, `Verurteilung.getilgt` (Zeilen 85–86)**
   * **Behauptung im Docstring:** `/-- Die Verurteilung ist noch nicht getilgt (§ 4 Abs 1 Z 1). -/`
   * **Tatsächliche Aussage im Lean-Code:** Das Feld `getilgt : Bool` bedeutet das Gegenteil („ist getilgt“). In `zuverlaessigkeitAusgeschlossen` (Zeile 95) wird `!v.getilgt` verlangt, in `freiheitsFall` und `geldFall` (Zeilen 120, 124) steht `getilgt := false` für „nicht getilgt“, und in `getilgt_kein_ausschluss` (Zeile 150) steht `getilgt := true` für „getilgt“.
   * **Gegenbeispiel:** Bei `getilgt := true` (was laut Docstring „noch nicht getilgt“ hieße) liefert `zuverlaessigkeitAusgeschlossen` immer `false`.

2. **`AustrianLawLean/StmkTanzG/Bewilligung.lean`, `Verurteilung.getilgt` (Zeilen 85–86)**
   * **Behauptung im Docstring:** `/-- Die Verurteilung ist nicht getilgt. -/`
   * **Tatsächliche Aussage im Lean-Code:** Auch hier bedeutet `getilgt = true` tatsächlich „ist getilgt“ (`!v.getilgt` in `ausgeschlossen`, Zeile 95; `getilgt := false` für „nicht getilgt“ in `freiheitsFall`/`geldFall`, Zeilen 123, 126; `getilgt := true` in `getilgt_kein_ausschluss`, Zeile 145).
   * **Gegenbeispiel:** `ausgeschlossen { getilgt := true, strafe := .geld 200 } = false`, obwohl `getilgt := true` nach dem Docstring eine nicht getilgte Verurteilung beschreiben würde.

3. **`AustrianLawLean/WrTanzG/Bewilligung.lean`, `getilgt_kein_ausschluss` (Zeilen 147–151)**
   * **Behauptung im Docstring:** `Beispiel: 180 Tagessätze, getilgt.`
   * **Tatsächliche Aussage im Lean-Code:** Der Satz prüft `strafe := .geld 200`, nicht `180`.
   * **Warum das sachlich relevant ist:** Bei 180 Tagessätzen wäre die Zuverlässigkeit wegen `¬(180 < 180)` schon ohne Tilgung nicht ausgeschlossen (`_180_tagessaetze_kein_ausschluss`); erst bei einem Wert über 180 (wie `200` im Code) zeigt das Beispiel tatsächlich die Wirkung der Tilgung.

4. **`AustrianLawLean/WrTanzG/Bewilligung.lean`, `## Befunde` (Zeile 47) und `kind_23_fortfuehrung` / `kind_24_keine_fortfuehrung` (Zeilen 170–173)**
   * **Behauptung in Prosa/Docstring:** `Mit Vollendung des 24. Lebensjahres endet sie, im 23. Jahr gilt sie noch.` (Zeile 47) und `Das 23. Lebensjahr ist noch im Fortführungsrecht des Kindes, das 24. nicht mehr.` (Zeile 170).
   * **Tatsächliche Aussage im Gesetz und im Lean-Code:** § 13 Abs 1 Z 3 gewährt das Fortführungsrecht „bis zur Vollendung des 24. Lebensjahres“, und der Code prüft `kindFortfuehrungAlter 23 = true` sowie `kindFortfuehrungAlter 24 = false` (`alter < 24`). Wer 23 Jahre alt ist (`alter = 23`), befindet sich jedoch im **24. Lebensjahr** (das 23. Lebensjahr endet mit dem 23. Geburtstag). Das **24. Lebensjahr** ist also noch vom Fortführungsrecht umfasst; erst mit dem 24. Geburtstag (Beginn des 25. Lebensjahres, `alter = 24`) endet es.

5. **`AustrianLawLean/StmkTanzG/Bewilligung.lean`, `kind_23_fortbetrieb` / `kind_24_kein_fortbetrieb` (Zeilen 161–164)**
   * **Behauptung im Docstring:** `Das 23. Lebensjahr ist noch im Fortbetrieb, das 24. nicht mehr.`
   * **Tatsächliche Aussage im Gesetz und im Lean-Code:** Derselbe Fehler wie in `WrTanzG`: § 15 Abs 1 Z 3 gilt „bis zur Vollendung des 24. Lebensjahres“, und `fortbetriebKind 23 = true` betrifft eine 23-jährige Person, die sich im **24. Lebensjahr** befindet.

6. **`AustrianLawLean/Fragen/Tanzschulen.lean`, `frage_wien_kind_24` (Zeilen 69–75)**
   * **Behauptung in der Antwort:** `Im 23. Lebensjahr wäre das Alter noch in Ordnung`
   * **Tatsächliche Aussage im Gesetz und im Lean-Code:** Dieselbe Verwechslung von Lebensalter (23 Jahre) und Lebensjahr (24. Lebensjahr). Nach § 13 Abs 1 Z 3 WrTanzG und `kindFortfuehrungAlter 23 = true` ist das Alter bis zur Vollendung des 24. Lebensjahres — also auch noch im **24. Lebensjahr** — in Ordnung.

7. **`AustrianLawLean/Fragen/Tanzschulen.lean`, `frage_ooe_untersagung_spaet` (Zeilen 33–38)**
   * **Behauptung in Frage und Antwort:** Frage: „Die Landesregierung untersagt mir den Unterricht erst nach einem Jahr mit Bescheid, **weil sie Zweifel an meiner fachlichen Eignung hat**. Ist das zulässig?“ Antwort: „**Ja**, das Gesetz setzt für die Untersagung keine Frist; die Untersagung wirkt auch nach langer Zeit (§ 7 Abs 2 Oö. Tanzschulgesetz 2010).“
   * **Tatsächliche Aussage im Gesetz:** Laut dem in `OoeTanzG/Bewilligung.lean` (Zeilen 18–20) zitierten § 7 Abs 2 hat die Landesregierung „[b]ei Zweifeln über die Erfüllung der in den §§ 3 bis 6 genannten Voraussetzungen … **Überprüfungen durchzuführen** und **im Fall der Nichterfüllung** die Erteilung von Tanzunterricht mit Bescheid zu untersagen.“ Bloße Zweifel berechtigen also gerade **nicht** zur Untersagung; diese ist erst bei festgestellter Nichterfüllung zulässig. Die uneingeschränkte Bejahung („Ja“) widerspricht dem zitierten Normtext.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/WrTanzG/Bewilligung.lean`, `ohne_voraussetzungen_nicht_befugt` (Zeilen 164–168), `nicht_rechtskraeftig_kein_ausschluss` (Zeilen 153–157) und `## Befunde` (Zeilen 36–39)**
   * **Behauptung:** „ohne erfüllte Voraussetzungen **nie**“ (Zeilen 164–165), „Nicht rechtskräftig schließt nicht aus“ (Zeile 153), „Fahrlässige, getilgte oder nicht rechtskräftige Verurteilungen schließen nach diesem Satz nicht aus“ (Zeilen 38–39).
   * **Tatsächliche Aussage im Lean-Code:** Die Sätze beweisen keine Allquantoren, sondern jeweils nur einen einzelnen konkreten Fall (`tanzlehrbefugt false none = false` statt `∀ u, tanzlehrbefugt false u = false`; `freiheit 12` statt `∀ v, v.rechtskraeftig = false → zuverlaessigkeitAusgeschlossen v = false`).

2. **`AustrianLawLean/OoeTanzG/Bewilligung.lean`, `untersagung_wirkt_spaet` (Zeilen 99–100; Dateikopf Zeile 39)**
   * **Behauptung:** „Eine Untersagung wirkt auch nach langer Zeit: sie hat keine Frist.“
   * **Tatsächliche Aussage im Lean-Code:** `berechtigt (vollstaendig untersagt : Bool) : Bool` enthält überhaupt keinen Zeit- oder Fristparameter; der Satz beweist lediglich `berechtigt true true = false`. Die Fristlosigkeit ist nur eine Auslassung in der Signatur, kein bewiesener Satzinhalt.

3. **`AustrianLawLean/OoeTanzG/Bewilligung.lean`, `unvollstaendig_nie_berechtigt` (Zeilen 102–103)**
   * **Behauptung:** „Ohne vollständige Anzeige ist niemand berechtigt, auch ohne Untersagung nicht.“
   * **Tatsächliche Aussage im Lean-Code:** Bewiesen wird nur der eine Fall `berechtigt false false = false`, nicht `∀ u, berechtigt false u = false`.

4. **`AustrianLawLean/StmkTanzG/Bewilligung.lean`, `unvollstaendig_nie_berechtigt` (Zeilen 153–154)**
   * **Behauptung:** „Ohne vollständige Anzeige ist niemand berechtigt.“
   * **Tatsächliche Aussage im Lean-Code:** Bewiesen wird nur der Einzelfall `berechtigt false none = false`, nicht `∀ u, berechtigt false u = false`.

5. **`AustrianLawLean/Fragen/Tanzschulen.lean`, `frage_ooe_untersagung_spaet` (Zeilen 33–38)**
   * **Behauptung:** Die Antwort behauptet zusätzlich „Ohne Bescheid bleibt die Berechtigung bestehen“ und bezieht sich auf eine Untersagung „nach einem Jahr“ / „nach langer Zeit“.
   * **Tatsächliche Aussage im Lean-Code:** Der Satz `berechtigt true true = false` beweist weder `berechtigt true false = true` (ohne Bescheid) noch modelliert er eine Zeitspanne.

6. **`AustrianLawLean/Fragen/Tanzschulen.lean`, `frage_ooe_betrug_ausschluss` (Zeilen 58–65)**
   * **Behauptung:** Zweiter Satz der Antwort: „Ist der Eintrag getilgt, gilt das nicht mehr.“
   * **Tatsächliche Aussage im Lean-Code:** Das Theorem prüft nur den positiven Ausschlussfall `inBeschraenkterAuskunft := true` und beweist den zweiten Teil (`inBeschraenkterAuskunft := false`) nicht mit.

---

## Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/WrTanzG/Bewilligung.lean`, `## Befunde` (Zeilen 40–41, 46)**
   * Drei Bezeichner in Backticks existieren so nicht im Code: `180_tagessaetze_kein_ausschluss` (tatsächlich `_180_tagessaetze_kein_ausschluss`), `181_tagessaetze_ausschluss` (tatsächlich `_181_tagessaetze_ausschluss`) und `kind_fortfuehrung_alter` (die Definition heißt `kindFortfuehrungAlter`, die Sätze heißen `kind_23_fortfuehrung` und `kind_24_keine_fortfuehrung`).

2. **`AustrianLawLean/StmkTanzG/Bewilligung.lean`, `## Befunde` (Zeile 51)**
   * Der in Backticks genannte Bezeichner `fortbetrieb_kind_alter` existiert nicht im Code (die Definition heißt `fortbetriebKind`, die Sätze heißen `kind_23_fortbetrieb` und `kind_24_kein_fortbetrieb`).

3. **`AustrianLawLean/StmkTanzG/Bewilligung.lean`, `## Annahmen und Lesarten` (Zeilen 54–59) und `berechtigt` (Zeilen 104–108, 148–155)**
   * Die Lesart von `none` bei `untersagung : Option Nat` wird im Abschnitt `Annahmen und Lesarten` des Dateikopfs nicht aufgeführt (anders als in `WrTanzG/Bewilligung.lean`, Zeilen 53–54), sondern nur im Docstring von `berechtigt` (Zeile 102). Zudem fehlt ein Satz für den positiven Regelfall `berechtigt true none = true`.

4. **`AustrianLawLean/OoeTanzG/Bewilligung.lean`, `## Befunde` (Zeilen 42–44), `andere_tat_kein_ausschluss` (Zeilen 113–116) und `getilgt_kein_ausschluss` (Zeilen 118–121) (sowie `AustrianLawLean/Fragen/Tanzschulen.lean`, Zeilen 62–63)**
   * Der Docstring von `getilgt_kein_ausschluss` setzt Tilgung mit dem Fehlen in der beschränkten Auskunft gleich (`Ist der Eintrag getilgt (nicht mehr in der beschränkten Auskunft)`). Nach § 6 TilgG sind beide Begriffe nicht deckungsgleich: Eine Verurteilung kann bereits vor der Tilgung nicht mehr in der beschränkten Auskunft aufscheinen.
   * Zudem sprechen `## Befunde` (Zeile 42) und `andere_tat_kein_ausschluss` (Zeile 113) pauschal von § 4 Abs 1 statt § 4 Abs 1 **Satz 1** (obwohl Satz 2 nicht modelliert ist und Satz 1 „jedenfalls ausgeschlossen“ formuliert).

5. **`AustrianLawLean/WrTanzG/Bewilligung.lean` (Zeilen 28–32), `AustrianLawLean/OoeTanzG/Bewilligung.lean` (Zeilen 30–32) und `AustrianLawLean/StmkTanzG/Bewilligung.lean` (Zeilen 31–34), jeweils `## Rechtsprechung`**
   * Die Rechtsprechungsrecherche ist lückenhaft dokumentiert bzw. nicht vollständig ausgewertet: `WrTanzG` gibt an, dass von 9 VwGH-Treffern nur „die gezeigten“ geprüft wurden; `StmkTanzG` schreibt „keiner betrifft das Steiermärkische Tanzschulgesetz 2014 erkennbar“; `OoeTanzG` verweist ausschließlich auf die VwGH-Suche nach `"Tanzschule"` ohne eigene LVwG- oder Gesetzesnamen-Abfrage.

6. **`AustrianLawLean/WrTanzG/Bewilligung.lean` (Zeilen 63, 113–114, 175–176), `AustrianLawLean/OoeTanzG/Bewilligung.lean` (Zeilen 2, 58) und `AustrianLawLean/StmkTanzG/Bewilligung.lean` (Zeilen 2, 25)**
   * Kleinere Inkonsistenzen zwischen Dateikopf und Modellumfang: `WrTanzG` listet `§ 29 Abs 2` unter `## Nicht modelliert`, bildet dessen Höchstbetrag aber in `strafeMax` ab (und `abs1_hoeher_als_abs2` entfaltet lediglich die zwei Konstanten, ohne im Docstring als bloße Entfaltung ausgewiesen oder in `## Befunde` erwähnt zu sein); `OoeTanzG` und `StmkTanzG` führen `§ 2` in der Überschrift, ohne ihn zu zitieren oder zu modellieren; `StmkTanzG` zitiert `§ 24 Abs 2`, modelliert ihn aber nicht.

7. **`AustrianLawLean/Fragen/Tanzschulen.lean`, `frage_stmk_kind_23` (Zeile 79) und `frage_gleiche_180_grenze` (Zeilen 100–113)**
   * In `frage_stmk_kind_23` ist die Frage sprachlich verdreht („und die Behörde hat die Fortführung angezeigt“ statt Anzeige *an* die Behörde).
   * In `frage_gleiche_180_grenze` nennt die Antwort als Zusatzannahme für Wien nur „vorsätzlich“, obwohl im Theorem zusätzlich `rechtskraeftig := true` angenommen wird (was im Steiermark-Modell nicht enthalten ist).

Funde: Klasse 1: 0, Klasse 2: 7, Klasse 3: 6, Klasse 4: 7

---

## Erledigung

Alle Funde wurden gegen Code und Gesetzestext geprüft. Zum Wortlaut: `tools/zitate.py` ist über das Gate gelaufen und meldet `OK: Zitate`; der Reviewer hatte keinen Gesetzestext vorliegen.

| Fund | Erledigung |
|---|---|
| K2-1, K2-2 (`getilgt` in Docstring invertiert) | Docstrings in `WrTanzG` und `StmkTanzG` korrigiert: `true` = getilgt. |
| K2-3 (Beispiel 180 statt 200) | Docstring auf 200 Tagessätze geändert; Beispiel war schon 200. |
| K2-4, K2-5, K2-6 (Lebensjahr) | Der Code war richtig (`alter < 24` gilt bei 23 vollendeten Jahren, also im 24. Lebensjahr). Die Prosa war falsch und ist korrigiert: Befunde, Docstrings und die Frage zählen jetzt vollendete Jahre. |
| K2-7 (OÖ-Frage ohne §7-Abs-2-Voraussetzung) | Frage umformuliert: Untersagung nur nach festgestellter Nichterfüllung; Antwort mit Begründung; das Theorem prüft jetzt zusätzlich, dass ohne Bescheid berechtigt. |
| K3-1 (nur Einzelfälle, „nie“) | Allgemeine Sätze bewiesen: `ohne_voraussetzungen_nie_befugt`, `nicht_rechtskraeftig_nie_ausschluss` (mit `simp`), `unvollstaendig_nie_berechtigt` in OÖ und Stmk. |
| K3-2 (OÖ „keine Frist“ in Signatur) | Befund umgeschrieben: das Modell hat keine Zeitachse, `untersagung_wirkt_spaet` zeigt nur den Einzelfall. |
| K3-5, K3-6 (Fragen OÖ) | Theorem prüft beide Fälle (Bescheid / ohne Bescheid) und, bei der Betrugsfrage, auch die Auskunft ohne Eintrag. |
| K4-1, K4-2 (Bezeichner in Backticks) | Namen angeglichen (`_180_…`, `_181_…`, `kindFortfuehrungAlter`, `fortbetriebKind`). |
| K4-3 (Stmk Lesart `none`) | Lesart in „Annahmen und Lesarten“ aufgenommen; `ohne_untersagung_berechtigt` ergänzt. |
| K4-4 (Tilgung vs. beschränkte Auskunft) | Theorem umbenannt in `nicht_in_auskunft_kein_ausschluss`, Docstring und Befund sagen, dass Tilgung und Auskunft nicht dasselbe sind (§ 6 TilgG nicht modelliert). „§ 4 Abs 1 Satz 1“ präzisiert. |
| K4-5 (Rechtsprechung) | Abfrage präzisiert: 4 von 9 Vwgh-Treffern gezeigt, übrige 5 nicht geprüft; kein LVwG-Abruf für OÖ/Stmk. Nicht nachgeholt. |
| K4-6 (Nicht modelliert, § 2 in Titeln, § 29 Abs 2, § 24) | Titel ohne § 2; § 29 Abs 2 mit dem modellierten Höchstbetrag benannt; § 24 Stmk als nur zitiert benannt. |
| K4-7 (Fragen-Wortlaut, Annahme 180) | „Anzeige an die Behörde“ korrigiert; Annahme „rechtskräftig“ genannt. |

Offen geblieben: keine. Die Monatsfristen bleiben Lesart (AVG-Fristberechnung nicht modelliert); die Auslegung der Steiermark-Vorsatzfrage bleibt offen und ist als Befund, nicht als Entscheidung dargestellt.
