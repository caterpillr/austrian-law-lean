# Semantische Prüfung: `SchwimmbeckenCarportMonoton` und `Fragen/Bauen`

**Geprüfte Dateien:**
* `AustrianLawLean/Bauordnung/SchwimmbeckenCarportMonoton.lean` (neu)
* `AustrianLawLean/Fragen/Bauen.lean` (Z. 119–148, zwei neue Fragen)

**Hinweis zur Prüfgrenze (fehlende Abhängigkeitsdateien im Prüfverzeichnis):**
Das Prüfverzeichnis enthält ausschließlich die beiden geänderten bzw. neuen Dateien (`files.txt`) und keine Dateien unter `sources/` (`sources.txt` ist leer). Die neun Querschnittsmodule (`WrBO.Querschnitt`, `NOeBO.Querschnitt`, `OoeBauO.Querschnitt`, `SbgBauPolG.Querschnitt`, `StmkBauG.Querschnitt`, `TBO.Querschnitt`, `VbgBauG.Querschnitt`, `KBO.Querschnitt`, `BgldBauG.Querschnitt`), `AustrianLawLean/Bauordnung/GartenhausMonoton.lean`, `AustrianLawLean/Bauordnung.lean` und `Grundlagen/Bauen.lean` liegen hier nicht vor.
* Die **Prüfachse 2 (Prosa ↔ Lean-Sätze)** konnte für beide Dateien vollständig durchgeführt werden.
* Die **inhaltliche Gegenprüfung** der Einzelländer-Aussagen („Salzburg und Tirol `none`“, „Vorarlberg immer Anzeige“, „Niederösterreich, Salzburg, Vorarlberg Carport `none`“) sowie der Grenzwerte (Wien 60 m³ / `kubikmeter 60 + 1` = +1 Liter, OÖ 1,50 m Tiefe, Kärnten 40 m² / 3,50 m Höhe) unmittelbar gegen die Definitionen in den neun Querschnitten war ohne diese Dateien nicht möglich und wird daher nicht als Fund gewertet (Null-Fehlalarm-Regel).

---

## Gesamtbild der fünf Prüfpunkte

1. **Docstring/Kopf ↔ Sätze (Allaussagen und Länderaussagen):** `schwimmbecken_kleiner_nie_strenger` und `carport_kleiner_nie_strenger` sind echte Allaussagen (`∀` über Land, alle Maße und `Lage` mit eingehaltenen Abstandsflächen). `schwimmbecken_kleiner_nicht_strenger` in `Fragen/Bauen.lean` kennzeichnet sich ehrlich als konkretes Beispiel (30 m³ vs. 40 m³) und verweist für die allgemeine Aussage auf den Hauptsatz. Die Einzelländer-Aussagen im Kopf werden jedoch von keinem Satz im Modul bewiesen (→ Klasse 3).
2. **Voraussetzung eingehaltener Abstandsflächen:** Im Wesentlichen ehrlich und transparent beschrieben — einschließlich des ausdrücklichen Hinweises, dass es sich um eine Lücke des Modells (`StmkBauG.meldung` → `none`) und nicht um eine Aussage des Gesetzes handelt und dass die Entbehrlichkeit in den anderen Ländern nicht bewiesen ist. Nur in der Einleitung und bei den `*_bleibt_modelliert`-Docstrings fehlt die Bedingung (→ Klasse 4).
3. **Beispiele und Gegenbeispiel (Steiermark):** Alle Ungleichungsrichtungen (`rang (kleiner) ≤ rang (größer)`) und das Steiermark-Gegenbeispiel (`abstandsflaechen_voraussetzung_pool_carport`, `steiermark_carport_ohne_abstand_offen`) sind logisch korrekt. Beim Steiermark-Carport (41 m²) steht im Text pauschal „Bewilligung“ statt „vereinfachte Bewilligung“ (→ Klasse 4).
4. **Lesart der Strenge-Ordnung:** Durchgängig und klar als **Lesart** (nicht Gesetzesaussage) gekennzeichnet (`SchwimmbeckenCarportMonoton.lean`, Z. 15–17, Z. 57–58; `Fragen/Bauen.lean`, Z. 125–126). Kein Fund.
5. **Grenzwerte im Kopf (`strenger_beispiel_pool_carport`):** Die im Text behaupteten konkreten Verfahrensarten (frei, bewilligungspflichtig, anzeigepflichtig, mitteilungspflichtig) werden vom Theorem nicht mitbewiesen — es beweist nur `rang (…) < rang (…)` (→ Klasse 3). Die Gegenprüfung der Schwellenwerte gegen die Querschnitte war mangels Querschnittsdateien nicht möglich.

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`rang (kleiner) ≤ rang (größer)` in `schwimmbecken_kleiner_nie_strenger`, `carport_kleiner_nie_strenger`, den beiden `example`-Beweisen und `schwimmbecken_kleiner_nicht_strenger`; `strenge r' ≤ strenge r` in `*_bleibt_modelliert`; `rang (kleiner) < rang (größer)` in `strenger_beispiel_pool_carport`) weisen in die korrekte Richtung.

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde im vorliegenden Quelltext.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

#### 3.1 Länderspezifische Behauptungen in `## Befunde` und `Fragen/Bauen.lean` ohne Beweis im Modul
* **Ort:**
  * `AustrianLawLean/Bauordnung/SchwimmbeckenCarportMonoton.lean`, Z. 21–26 (`## Befunde`, unter `schwimmbecken_kleiner_nie_strenger` und `carport_kleiner_nie_strenger`)
  * `AustrianLawLean/Fragen/Bauen.lean`, Z. 127–128 (Docstring zu `schwimmbecken_kleiner_nicht_strenger`)
* **Behauptung in der Prosa:**
  * „Salzburg und Tirol liefern für jedes Becken `none`, Vorarlberg immer die Anzeige.“ (Z. 23–24; für Salzburg und Tirol wiederholt in `Fragen/Bauen.lean`, Z. 127–128)
  * „Niederösterreich, Salzburg und Vorarlberg liefern für jeden Carport `none`.“ (Z. 25–26)
* **Tatsächliche Aussage im Lean-Code:** Weder `schwimmbecken_kleiner_nie_strenger` (Z. 59–74) noch `carport_kleiner_nie_strenger` (Z. 79–92) noch irgendein anderer Satz des Moduls beweist diese Aussagen; die Sätze zeigen ausschließlich `rang (verfahren land kleiner l) ≤ rang (verfahren land größer l)`. Insbesondere bei „Vorarlberg immer die Anzeige“ bleibt im Modul ungeprüft, ob das tatsächlich für **jede** `Lage` (etwa auch `schutzzone = true` — vgl. `## Nicht modelliert`, Z. 40) oder nur für bestimmte Lagen gilt.
* **Empfehlung:** Entweder eigene kleine Hilfssätze (z. B. `salzburg_tirol_schwimmbecken_none`, `vorarlberg_schwimmbecken_anzeige`, `noe_sbg_vbg_carport_none`) ergänzen — unter expliziter Angabe etwaiger `Lage`-Bedingungen — oder die Aussagen im Text als unbewiesene Beschreibung der Querschnitte kennzeichnen.

#### 3.2 Konkrete Verfahrensarten bei `strenger_beispiel_pool_carport` nicht mitbewiesen
* **Ort:** `AustrianLawLean/Bauordnung/SchwimmbeckenCarportMonoton.lean`, Z. 34–36 (`## Befunde`) und Z. 154–164 (`strenger_beispiel_pool_carport`)
* **Behauptung in der Prosa:**
  * Wien: Becken 60 m³ **frei**, 60 m³ und ein Liter **bewilligungspflichtig**
  * Oberösterreich: Becken mit 1,50 m Tiefe **frei**, mit 1,51 m **anzeigepflichtig**
  * Kärnten: Carport mit 40 m² und 3,50 m Höhe **mitteilungspflichtig**, mit 3,51 m **bewilligungspflichtig**
* **Tatsächliche Aussage im Lean-Code:** `strenger_beispiel_pool_carport` (Z. 157–164) beweist ausschließlich drei strikte Rang-Ungleichungen `rang (verfahren …) < rang (verfahren …)`. Die konkreten Verfahrenswerte (`some .frei`, `some .bewilligung`, `some .anzeige`, `some .mitteilung`) erscheinen im Satztyp nicht; formal wäre `rang a < rang b` beispielsweise auch erfüllt, wenn die größere Variante `none` ergäbe oder andere Verfahrensstufen vorlägen.
* **Empfehlung:** Im Satztyp die sechs konkreten `= some …`-Gleichungen mitbeweisen (oder zusätzlich als eigenes Theorem absichern), sodass die im Befund und Docstring genannten Verfahrensarten tatsächlich vom Kernel geprüft sind.

### Klasse 4 — Kleinere Unschärfen

#### 4.1 Fehlende Nennung von `abstandsflaechenEingehalten = true` in Einleitung und `*_bleibt_modelliert`-Docstrings
* **Ort:** `AustrianLawLean/Bauordnung/SchwimmbeckenCarportMonoton.lean`, Z. 8–10 (Einleitung), Z. 27–28 (`## Befunde`), Z. 94–95 (`schwimmbecken_bleibt_modelliert`) und Z. 109 (`carport_bleibt_modelliert`)
* **Behauptung in der Prosa:**
  * Z. 8–10: „Für **jedes** Schwimmbecken (…) und **jeden** Carport (…) gilt in allen neun Ländern, dass ein in allen Maßen kleineres oder gleich großes Vorhaben bei sonst gleichen Umständen nicht strenger behandelt wird.“
  * Z. 27–28 / Z. 94–95 / Z. 109: „Wo das Modell für das größere Schwimmbecken eine Antwort hat, hat es auch eine für das kleinere, und sie ist nicht strenger.“ / „Dasselbe für den Carport.“
* **Tatsächliche Aussage im Lean-Code:** Alle vier Sätze (`schwimmbecken_kleiner_nie_strenger`, `carport_kleiner_nie_strenger`, `schwimmbecken_bleibt_modelliert`, `carport_bleibt_modelliert`) setzen zusätzlich `(habst : l.abstandsflaechenEingehalten = true)` voraus. Ohne diese Voraussetzung gilt weder die Monotonie noch `*_bleibt_modelliert` — genau das zeigt das Gegenbeispiel `abstandsflaechen_voraussetzung_pool_carport` in der Steiermark (`some .bewilligung` bzw. `some .bewilligungVereinfacht` für das größere Vorhaben, `none` für das kleinere). Da `## Befunde` (Z. 22, Z. 29–33) die Voraussetzung direkt danach offenlegt, handelt es sich um eine Unschärfe im einleitenden Text bzw. in den Folgerungs-Docstrings.
* **Empfehlung:** In Z. 10 („bei sonst gleichen Umständen und eingehaltenen Abstandsflächen“) sowie in den Docstrings von `schwimmbecken_bleibt_modelliert` und `carport_bleibt_modelliert` die Bedingung „bei eingehaltenen Abstandsflächen“ ergänzen.

#### 4.2 „Bewilligung“ statt „vereinfachte Bewilligung“ beim Steiermark-Carport (41 m²)
* **Ort:** `AustrianLawLean/Bauordnung/SchwimmbeckenCarportMonoton.lean`, Z. 30–32 (`## Befunde`) und Z. 139–141 (`abstandsflaechen_voraussetzung_pool_carport`)
* **Behauptung in der Prosa:**
  * Z. 30–32: „Ein Becken mit 101 m³ braucht dort die Bewilligung (…) Ebenso beim Carport mit 41 m² gegenüber 40 m².“
  * Z. 140: „Das größere Vorhaben (Becken 101 m³, Carport 41 m²) hat eine Bewilligung“
* **Tatsächliche Aussage im Lean-Code:** In `abstandsflaechen_voraussetzung_pool_carport` (Z. 149) ergibt der Carport mit 41 m² `some .bewilligungVereinfacht` (vereinfachte Baubewilligung), nicht `some .bewilligung`. (In `AustrianLawLean/Fragen/Bauen.lean`, Z. 139 ist es dagegen exakt als „vereinfachte Baubewilligung“ benannt.)
* **Randnotiz (ohne eigene Zählung):** In `AustrianLawLean/Fragen/Bauen.lean`, Z. 122 nennt die Frage nur drei Beckenmaße („weniger Rauminhalt, Wasserfläche, Tiefe“), während die Antwort in Z. 125 korrekt „in allen vier Maßen“ (inkl. Höhe über dem Gelände) schreibt.
* **Empfehlung:** In Z. 32 und Z. 140 von `SchwimmbeckenCarportMonoton.lean` beim Carport mit 41 m² präzisieren: „vereinfachte Bewilligung“ (`.bewilligungVereinfacht`).

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 2

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 Länderaussagen ohne Beweis | Neuer Satz `laender_ohne_groessenabhaengigkeit` (für jede `Lage`, jedes Maß; Vorarlberg mit den Bedingungen Schutzzone/Abstandsflächen); Prosa angepasst („immer Anzeige“ nur bei eingehaltenen Abstandsflächen und ohne Schutzzone). |
| 3.2 Verfahrensarten im Beispiel | `strenger_beispiel_pool_carport` beweist jetzt die sechs `= some …`-Gleichungen und die Rangfolge. |
| 4.1 Voraussetzung in Einleitung und Folgerungen | Einleitung und Docstrings von `schwimmbecken_bleibt_modelliert` und `carport_bleibt_modelliert` nennen die eingehaltenen Abstandsflächen. |
| 4.2 „Bewilligung“ statt vereinfachter Bewilligung (Carport 41 m²) | Im Kopf und im Docstring von `abstandsflaechen_voraussetzung_pool_carport` berichtigt. |
| Randnotiz Frage mit drei Maßen | Frage nennt jetzt alle vier Maße. |
