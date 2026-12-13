# Semantische Prüfung: `FSGGV/SehenAllaussagen.lean` und `Fragen/Sehvermoegen.lean`

Geprüfte Dateien:
- `AustrianLawLean/FSGGV/SehenAllaussagen.lean`
- `AustrianLawLean/Fragen/Sehvermoegen.lean`
- Begleitänderungen in `AustrianLawLean.lean`, `site/befunde.md`, `site/build.py`, `site/module.md`

Normquellen:
- § 7 FSG-GV (`NOR40216795`)
- § 8 FSG-GV (`NOR40131378`)

## Zusammenfassung zu den Prüfpunkten (1)–(5)

1. **Docstrings & `## Befunde` vs. bewiesene Sätze:** Alle Ungleichungs- und Monotonierichtungen (`visus_mono`, `gesichtsfeld_mono`, `wartefrist_mono_heute`, `wartefrist_mono_eintritt`, `wartefrist_laenge`) stimmen. Allaussagen („für jede Eingabe“) und konkrete Beispiele (`visus_zwei_ohne_eins`, `gesichtsfeld_eins_ohne_zwei`, `glaeser_differenz_eigen`, `wartefrist_grenzen_erreicht`) sind sauber getrennt. Ein nicht mitbewiesener Teil findet sich im Docstring von `einaeugig_zwei_iff` (Klasse 3), dazu kleinere Unschärfen bei `gesichtsfeld_teil_bedingt`, den `2000 ≤ jahr`-Voraussetzungen der Wartefrist-Sätze und einem Verweis in `site/befunde.md` (Klasse 4).
2. **Wörtliche Zitate aus § 7 Abs 2 und § 8 Abs 2, 4 FSG-GV:** Alle vier Zitate im Dateikopf von `SehenAllaussagen.lean` (Zeilen 10–17) sowie die Kurz-Zitate in `SehenAllaussagen.lean` (Zeilen 126, 167, 295) und `Fragen/Sehvermoegen.lean` (Zeilen 16, 26) stehen wortgleich im RIS-Text (`NOR40216795`, `NOR40131378`). Lediglich die Satzzählung in `gesichtsfeld_teil_zwei` (Zeile 126) ist falsch: „in keinem Fall“ steht in § 8 Abs 3 **Satz 6**, nicht Satz 4 (Klasse 4).
3. **Sechs-Monate-Frist als Monatsfrist (182 bis 185 Tage):** Korrekt gerechnet und beidseitig belegt. Sechs Kalendermonate (`plusMonate eintritt 6`) dauern zwischen 181 Tagen (z. B. 31. Jänner 2026 bis 31. Juli 2026: 28+31+30+31+30+31 = 181; ebenso 31. August 2026 bis 28. Februar 2027 mit Klemmung: 30+31+30+31+31+28 = 181) und 184 Tagen (z. B. 1. März 2027 bis 1. September 2027: 31+30+31+30+31+31 = 184). Zusammen mit dem Folgetag (`einaeugigkeitFruehestens`) liegt der frühestmögliche Erteilungstag für jeden gültigen Eintritt ab 2000 zwischen 182 und 185 Tagen nach dem Eintritt (`wartefrist_laenge`), und beide Grenzen werden erreicht (`wartefrist_grenzen_erreicht`: 1. August 2026 = +182 Tage; 2. September 2027 = +185 Tage).
4. **Kennzeichnung von `visus_zwei_gibt_eins` und `gesichtsfeldTeil` Gruppe 2:**
   - `visus_zwei_gibt_eins`: Die Voraussetzung `hb : a ≤ b` („beidäugiges Sehen nicht schlechter als das bessere Auge“) ist sowohl in `## Befunde` (Zeilen 24–26) als auch im Docstring (Zeile 80) klar und zutreffend als **Annahme** (Messung, nicht Gesetz) ausgewiesen.
   - `gesichtsfeldTeil` Gruppe 2 (`gesichtsfeld_teil_zwei`): In `## Befunde` (Zeile 29) als „Lesart von `gesichtsfeldTeil`“ eingeordnet; im Docstring von `gesichtsfeld_teil_zwei` (Zeile 126) fehlt jedoch die Kennzeichnung als reine Definitionsentfaltung (`simp only [gesichtsfeldTeil]`) und die Verweisung nennt falsch „Satz 4“ statt „Satz 6“ (Klasse 4).
5. **Fragen in `AustrianLawLean/Fragen/Sehvermoegen.lean`:** Alle drei Fragen (`frage_einaeugig_wartefrist`, `frage_gesichtsfeld_gruppen`, `frage_glaeser_differenz`) stimmen inhaltlich mit dem jeweils bewiesenen Satz, den verlinkten Sätzen aus `SehenAllaussagen.lean` und dem Gesetzestext (§ 7 Abs 2 Z 2, § 8 Abs 2, 3, 4 FSG-GV) überein; die Lesart der Monatsfrist und die Alternativen Z 2/Z 3 des § 8 Abs 2 sind korrekt angegeben.

---

## Befunde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/FSGGV/SehenAllaussagen.lean`, `einaeugig_zwei_iff` (Zeilen 295–298)**
   - **Behauptung im Docstring:** „Gruppe 2: ‚unter Bedingungen‘ genau dann, wenn die Wartefrist abgelaufen ist und beide Augen mindestens 0,8 haben (Lesart des ‚auf beiden Augen‘, siehe `Sehen`), **sonst ‚nicht erfüllt‘**.“
   - **Tatsächliche Aussage im Lean-Code:** `einaeugigTeil .zwei .ja v1 v2 w = .unterBedingungen ↔ (w = true ∧ 80 ≤ v1 ∧ 80 ≤ v2)`.
   - **Warum:** Da `Teil` vier Konstruktoren hat (`.erfuellt`, `.unterBedingungen`, `.nichtErfuellt`, `.offen`), beweist eine Äquivalenz für `.unterBedingungen` allein nur, dass im Gegenfall `≠ .unterBedingungen` gilt, nicht aber `= .nichtErfuellt` (insbesondere wird `.offen` durch diesen Satz allein nicht ausgeschlossen). Vergleichbar mit `gesichtsfeld_teil_zwei` bräuchte der Zusatz „sonst ‚nicht erfüllt‘“ eine Gleichung `einaeugigTeil .zwei .ja v1 v2 w = if w && 80 ≤ v1 && 80 ≤ v2 then .unterBedingungen else .nichtErfuellt` (oder den Zusatz aus dem Docstring streichen; in `## Befunde` Zeile 39 steht er bereits nicht).

### Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/FSGGV/SehenAllaussagen.lean`, `gesichtsfeld_teil_zwei` (Zeilen 126–129)**
   - **Behauptung im Docstring:** „§ 8 Abs 3 **Satz 4** (Gruppe 2 ‚in keinem Fall‘): Bei Gruppe 2 ist der Teil erfüllt oder nicht erfüllt, nie ‚unter Bedingungen‘ und nie offen, gleichgültig, wie die Wertung über das Überlappen lautet.“
   - **Tatsächlicher Befund:** Im RIS-Text (`NOR40131378`) ist der Satz „Eine Lenkberechtigung der Gruppe 2 darf in keinem Fall einer Gesichtsfeldeinschränkung erteilt oder belassen werden.“ **§ 8 Abs 3 Satz 6**, nicht Satz 4 (Satz 4 betrifft nicht überlappende Defekte der Gesichtsfelder beider Augen bei Gruppe 1). Außerdem besteht der Beweis von `gesichtsfeld_teil_zwei` ausschließlich aus `simp only [gesichtsfeldTeil]` (reine Definitionsentfaltung), ohne dass dies im Docstring selbst ausgewiesen wird (ebenso bei weiteren reinen Entfaltungssätzen wie `visus_eins_iff`, `visus_zwei_iff`, `gesichtsfeld_teil_genuegt`, `einaeugig_wartefrist` und `korrektur_bedenken`, anders als bei `einaeugig_eins_ohne_visus`).

2. **`AustrianLawLean/FSGGV/SehenAllaussagen.lean`, `gesichtsfeld_teil_bedingt` (Zeilen 131–134)**
   - **Behauptung im Docstring:** „‚Unter Bedingungen‘ gibt es nur für Gruppe 1, und nur bei mangelhaftem Gesichtsfeld **ohne festgestelltes Überlappen**.“
   - **Tatsächliche Aussage im Lean-Code:** `g = .eins ∧ gesichtsfeldGenuegt g f = false ∧ w = .nein`.
   - **Warum:** „Ohne festgestelltes Überlappen“ klingt nach `w ≠ .ja` (würde also auch `w = .offen` einschließen). Der Satz verlangt aber `w = .nein`, also ausdrücklich verneintes Überlappen (bei `w = .offen` ist das Ergebnis nicht `.unterBedingungen`). Treffender wäre „mit verneintem Überlappen (`w = .nein`)“.

3. **`AustrianLawLean/FSGGV/SehenAllaussagen.lean`, `wartefrist_iff`, `wartefrist_mono_heute`, `wartefrist_mono_eintritt` (Zeilen 219–255; `## Befunde`, Zeilen 35–37)**
   - **Behauptung im Docstring / `## Befunde`:** Die drei Sätze formulieren die Äquivalenz bzw. Monotonie ohne Hinweis auf die Jahresgrenze; „für jeden Eintritt ab 2000“ wird erst bei `wartefrist_laenge` genannt.
   - **Tatsächliche Aussage im Lean-Code:** Alle drei Sätze tragen die technischen Voraussetzungen `gueltig = true` und `2000 ≤ jahr` (wegen `Datum.toTag`). Das sollte in den Docstrings (oder pauschal am Abschnittsanfang) kurz vermerkt sein.

4. **`site/befunde.md`, Eintrag zu Einäugigkeit / Sehvermögen (Zeile 331)**
   - **Behauptung:** „Ein Gesichtsfeld, das für Gruppe 2 reicht, reicht für Gruppe 1, nicht umgekehrt (`FSGGV.SehenAllaussagen.gesichtsfeld_zwei_gibt_eins`)“.
   - **Tatsächlicher Befund:** `gesichtsfeld_zwei_gibt_eins` beweist nur die Hinrichtung (Gruppe 2 → Gruppe 1); „nicht umgekehrt“ wird durch `FSGGV.SehenAllaussagen.gesichtsfeld_eins_ohne_zwei` bewiesen, das hier fehlt. (Für „die Differenzgrenze von 2 Dioptrien bei den Gläsern ist eine eigene Bedingung“ direkt daneben wäre ergänzend zu `glaeser_iff` der Verweis auf `FSGGV.SehenAllaussagen.glaeser_differenz_eigen` präziser.)

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 4

## Erledigung

| Fund | Erledigt |
|---|---|
| Klasse 3: `einaeugig_zwei_iff`, „sonst nicht erfüllt“ nicht bewiesen | Docstring eingeschränkt; neuer Satz `einaeugig_zwei_sonst` beweist die Gleichung mit „nicht erfüllt“ im Gegenfall |
| Klasse 4: `gesichtsfeld_teil_zwei`, Satz 4 statt Satz 6; Definitionsentfaltung nicht ausgewiesen | Satzzählung auf Satz 6 berichtigt (am RIS-Text nachgezählt), Beweis als „ausgewiesen“ gekennzeichnet |
| Klasse 4: `gesichtsfeld_teil_bedingt`, „ohne festgestelltes Überlappen“ | Docstring: verneintes Überlappen (`w = .nein`), bei offener Wertung nicht „unter Bedingungen“ |
| Klasse 4: Jahresgrenze der Wartefrist-Sätze nicht genannt | Hinweis am Abschnittsanfang |
| Klasse 4: `site/befunde.md` Verweis auf Gegenbeispiele | `gesichtsfeld_eins_ohne_zwei` und `glaeser_differenz_eigen` ergänzt |
