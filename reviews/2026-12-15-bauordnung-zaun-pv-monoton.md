# Semantische Prüfung: `EinfriedungPhotovoltaikMonoton` und `Fragen/BauenZaunPv`

Geprüfte Dateien:
- `AustrianLawLean/Bauordnung/EinfriedungPhotovoltaikMonoton.lean`
- `AustrianLawLean/Fragen/BauenZaunPv.lean`
- begleitend im Diff: `site/befunde.md`, `site/module.md`

## Prüfrahmen und Prüfbarkeit (Hinweis zu Prüfachse 1)

Im vorliegenden Prüfpaket sind die beiden neuen Lean-Dateien sowie die geänderten Einträge in `AustrianLawLean.lean`, `site/befunde.md`, `site/build.py` und `site/module.md` enthalten. Die neun zugrunde liegenden Querschnittsmodule (`WrBO/Querschnitt.lean`, `NOeBO/Querschnitt.lean`, `OoeBauO/Querschnitt.lean`, `SbgBauPolG/Querschnitt.lean`, `StmkBauG/Querschnitt.lean`, `TBO/Querschnitt.lean`, `VbgBauG/Querschnitt.lean`, `KBO/Querschnitt.lean`, `BgldBauG/Querschnitt.lean`), `AustrianLawLean/Bauordnung/GartenhausMonoton.lean` sowie die zugehörigen Bauordnungs-Gesetzestexte liegen im Prüfpaket nicht vor (`sources/` enthält lediglich `NOR40279911.txt` zu § 33 EStG 1988; `NOR12041210` ist als nicht verfügbar vermerkt).

Dementsprechend gilt:
- **Prüfachse 2 (Prosa/Docstrings/Befunde/Fragen ↔ Lean-Sätze)** wurde vollständig und zeilengenau geprüft.
- **Prüfachse 1 (Beispielwerte ↔ Definitionen der neun Querschnitte und zitierte Gesetzestexte, Prüffrage 2):** Dass die in `strenger_beispiel_zaun_pv`, `abstandsflaechen_voraussetzung_zaun_pv` und `Fragen/BauenZaunPv.lean` genannten Beispielwerte zu den Lean-Definitionen der neun Querschnitte passen, wird bei grünem Build über `decide` vom Lean-Kernel gesichert. Eine unabhängige Gegenprüfung der neun Querschnittsdefinitionen gegen deren zitierte RIS-Gesetzestexte war mangels mitgelieferter Querschnitts- und Normdateien nicht möglich und wird daher nicht behauptet.

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

- In `EinfriedungPhotovoltaikMonoton.einfriedung_niedriger_nie_strenger` (Z. 62–66) und `EinfriedungPhotovoltaikMonoton.photovoltaik_kleiner_nie_strenger` (Z. 82–85) stimmen die Richtungen der Ungleichungen: Aus `h' ≤ h`, `s' ≤ s` bzw. `a' ≤ a`, `b' ≤ b` folgt jeweils `rang (kleineres Vorhaben) ≤ rang (größeres Vorhaben)`, also „nie strenger behandelt“ (schwache Monotonie).

### Klasse 2 — Direkte sachliche Widersprüche

1. **`AustrianLawLean/Fragen/BauenZaunPv.lean`, `pv_wien_16kw` (Z. 23–30) — Klasse 2**
   - **Behauptung in Name und Frage:** Der Satz heißt `pv_wien_16kw`; die Frage lautet: *„Eine Photovoltaikanlage mit **16 kW** auf dem Dach in Wien (keine Schutzzone, keine elektrizitätsrechtliche Pflicht): Brauche ich eine Baubewilligung, wenn 15 kW noch frei wären?“* Die Antwort behauptet pauschal: *„Ja, im Modell sind bis 15 kW baurechtlich frei, darüber ist die Anlage baubewilligungspflichtig“*.
   - **Tatsächliche Aussage im Lean-Code:**
     ```lean
     WrBO.verfahren (.photovoltaik ⟨kilowatt 15, true, 100, true⟩) Lage.hausgarten = some .frei ∧
     WrBO.verfahren (.photovoltaik ⟨kilowatt 15 + 1, true, 100, true⟩) Lage.hausgarten = some .bewilligung
     ```
   - **Warum das ein Fund ist:** In Lean bindet Funktionsanwendung stärker als `+`, sodass `kilowatt 15 + 1` für `(kilowatt 15) + 1`, also **15 kW und 1 W** (`15 001 W`), steht — wie in `EinfriedungPhotovoltaikMonoton.strenger_beispiel_zaun_pv` (Z. 141–143) auch korrekt als „15 kW und 1 W“ kommentiert. Der gefragte Wert **16 kW** (`kilowatt 16`) kommt im Theorem gar nicht vor. Zudem deckt der Satz weder die allgemeine Aussage „bis 15 kW / darüber“ ab (es werden nur zwei Einzelwerte geprüft), noch nennt die Frage die implizit fixierten Modellparameter `dachparallel = true`, Gesamthöhe `100` cm und `Lage.hausgarten` (insb. `ortsbild = false`, `abstandsflaechenEingehalten = true`).

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

2. **`AustrianLawLean/Bauordnung/EinfriedungPhotovoltaikMonoton.lean`, `pv_ohne_groessenabhaengigkeit` (Z. 98–104) sowie `## Befunde` (Z. 27–29) — Klasse 3**
   - **Behauptung im Docstring / Befund:** Der Docstring (Z. 98–100) behauptet: *„Tirol und Burgenland liefern für jede Anlage `none`, Kärnten außerhalb der Schutzzone die Mitteilung (so die Querschnitte `TBO`, `BgldBauG`, `KBO`; **in der Schutzzone ist die Antwort in allen dreien `none`**).“* Auch `## Befunde` (Z. 27–29) stellt die Aussage für Tirol und Burgenland ohne Schutzzonen-Einschränkung unter Verweis auf `pv_ohne_groessenabhaengigkeit` dar.
   - **Tatsächliche Aussage im Lean-Code:**
     ```lean
     theorem pv_ohne_groessenabhaengigkeit (p : Photovoltaik) (l : Lage) (hs : l.schutzzone = false) :
         verfahren .tirol (.photovoltaik p) l = none ∧ verfahren .burgenland (.photovoltaik p) l = none ∧
         verfahren .kaernten (.photovoltaik p) l = some .mitteilung
     ```
   - **Warum das ein Fund ist:** Die Hypothese `hs : l.schutzzone = false` schränkt **alle drei** Konjunkte ein. Der im Docstring behauptete Schutzzonenfall (`l.schutzzone = true` → in allen drei Ländern `none`) wird durch diesen Satz überhaupt nicht mitbewiesen; ebenso wenig beweist der Satz für Tirol und Burgenland den Fall `l.schutzzone = true`. Gegenbeispiel für die Behauptungsreichweite: Für jede `Lage` mit `l.schutzzone = true` ist `pv_ohne_groessenabhaengigkeit` nicht anwendbar.

3. **`AustrianLawLean/Fragen/BauenZaunPv.lean`, `zaun_ooe_mauer` (Z. 14–21) — Klasse 3**
   - **Behauptung im Docstring:** *„Nein, im Modell ist die Mauer **bis 1,50 m** frei und **über 1,50 m** anzeigepflichtig“*.
   - **Tatsächliche Aussage im Lean-Code:**
     ```lean
     OoeBauO.verfahren (.einfriedung 150 30 true) Lage.hausgarten = some .frei ∧
     OoeBauO.verfahren (.einfriedung 151 30 true) Lage.hausgarten = some .anzeige
     ```
   - **Warum das ein Fund ist:** Der Satz beweist keine Allaussage über alle Höhen `≤ 150` cm und `> 150` cm, sondern nur das einzelne Wertepaar `150` cm und `151` cm bei Sockelhöhe `30` cm und `Lage.hausgarten` (womit neben Bauland und eingehaltenen Abstandsflächen auch weitere `Lage`-Felder wie fehlende Schutzzone/Ortsbild fixiert sind, die in der Frage nicht genannt werden). Die Antwort formuliert also eine allgemeine Bereichsaussage, während der Satz nur zwei Einzelpunkte am Übergang belegt.

### Klasse 4 — Kleinere Unschärfen

4. **`AustrianLawLean/Bauordnung/EinfriedungPhotovoltaikMonoton.lean`, `## Befunde` (Z. 31–34) zu `abstandsflaechen_voraussetzung_zaun_pv` (Z. 125–134) — Klasse 4**
   - **Behauptung im Befund:** *„Eine Einfriedung mit 1,51 m braucht dort das vereinfachte Verfahren; **eine mit 1,50 m wäre mitteilungspflichtig, aber nur bei eingehaltenen Abstandsflächen (`StmkBauG.meldung`)**, sonst kennt das Modell keine Antwort.“*
   - **Tatsächliche Aussage im Lean-Code:** `abstandsflaechen_voraussetzung_zaun_pv` beweist für die steirische Einfriedung nur die beiden Fälle mit `abstandsflaechenEingehalten := false` (`151` cm → `some .bewilligungVereinfacht`, `150` cm → `none`). Anders als bei der steirischen PV-Anlage (deren Positivfall `350` cm mit `Lage.hausgarten` → `some .mitteilung` in `strenger_beispiel_zaun_pv`, Z. 151, bewiesen wird), ist der Positivfall `150` cm mit eingehaltenen Abstandsflächen → `some .mitteilung` in diesem Modul nicht mitbewiesen.

5. **`AustrianLawLean/Fragen/BauenZaunPv.lean`, `zaun_stmk_abstandsflaechen_offen` (Z. 32–40) — Klasse 4**
   - **Behauptung im Docstring:** *„Offen im Modell: **Für 1,51 m kennt es das vereinfachte Verfahren**, für 1,50 m ohne eingehaltene Abstandsflächen keine Antwort (`none`).“*
   - **Tatsächliche Aussage im Lean-Code:** Der Satz `zaun_stmk_abstandsflaechen_offen` beweist nur den 1,50-m-Fall (`= none`). Der 1,51-m-Fall ist zwar über den Verweis auf `EinfriedungPhotovoltaikMonoton.abstandsflaechen_voraussetzung_zaun_pv` abgedeckt, fehlt aber im eigenen Satz; zudem bleiben Sockelhöhe (`30` cm), Leichtbauweise (`false`) und die übrigen Felder von `Lage.hausgarten` in der Frage unerwähnt.

---

## Zusammenfassung zu den fünf Prüffragen

1. **Prosa, Docstrings und Befunde vs. bewiesene Sätze:** Die beiden zentralen Allaussagen (`einfriedung_niedriger_nie_strenger`, `photovoltaik_kleiner_nie_strenger`) sind mit ihren Quantoren, der festen Bauart/Anbringung, derselben `Lage` und der Voraussetzung `abstandsflaechenEingehalten = true` sauber und richtungstreu beschrieben. Einschränkungen bestehen bei `pv_ohne_groessenabhaengigkeit` (Schutzzonenfall nicht mitbewiesen, Fund 2), beim steirischen Positivfall `150` cm im Befundtext (Fund 4) sowie in `Fragen/BauenZaunPv.lean` (Funde 1, 3, 5).
2. **Beispielwerte vs. neun Querschnitte und Gesetzestexte:** Die Beispielwerte in `strenger_beispiel_zaun_pv` und `abstandsflaechen_voraussetzung_zaun_pv` (Wien 2,50 m / 15 kW, OÖ 1,50 m gemauert, Kärnten 2 m, Steiermark 3,50 m / 1,50 m) entsprechen der Prosa in `EinfriedungPhotovoltaikMonoton.lean`; in `Fragen/BauenZaunPv.lean` weicht dagegen `pv_wien_16kw` ab (`kilowatt 15 + 1` statt `kilowatt 16`, Fund 1). Eine unmittelbare Gegenprüfung der neun Querschnitte gegen ihre RIS-Gesetzestexte war im vorliegenden Prüfpaket nicht möglich (siehe Prüfrahmen oben).
3. **Lesart der Strenge:** Ehrlich und transparent gekennzeichnet. Der Dateikopf von `EinfriedungPhotovoltaikMonoton.lean` (Z. 17–19), der Docstring von `einfriedung_niedriger_nie_strenger` (Z. 61) und `site/befunde.md` (Z. 239) weisen `strenge`/`rang` ausdrücklich als **Lesart** aus `GartenhausMonoton` (inkl. `none` als größtem Wert) und nicht als Aussage eines Gesetzes aus.
4. **Antworten und Annahmen in `Fragen/BauenZaunPv.lean`:** Die rechtlich-modellbezogenen Tendenzen der Antworten sind nachvollziehbar, aber `pv_wien_16kw` prüft tatsächlich 15 kW + 1 W statt 16 kW (Fund 1), `zaun_ooe_mauer` und `pv_wien_16kw` formulieren Bereichsaussagen statt Einzelpunktaussagen (Funde 1, 3), `zaun_stmk_abstandsflaechen_offen` beweist selbst nur einen der beiden genannten Fälle (Fund 5), und in allen drei Fragen bleiben einzelne durch `Lage.hausgarten` bzw. die Konstruktoren fixierte Parameter (z. B. Sockelhöhe, `dachparallel`, `ortsbild = false`) unerwähnt.
5. **Voraussetzung eingehaltener Abstandsflächen für alle Länder:** Sehr ehrlich dargestellt. Sowohl der Dateikopf als auch `## Befunde` (Z. 31–36) und `abstandsflaechen_voraussetzung_zaun_pv` machen deutlich, dass die Voraussetzung wegen einer Modelllücke (`none` in `StmkBauG.meldung`) in der Steiermark notwendig ist, keine Aussage des Gesetzes darstellt und das Modul nicht beweist, ob sie in den übrigen acht Ländern entbehrlich wäre.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 2, Klasse 4: 2

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 2) `pv_wien_16kw` prüfte 15 kW und 1 W statt 16 kW | Satz prüft jetzt `kilowatt 16`; Frage nennt Dachparallelität, Höhe und Hausgarten als Annahmen. |
| 2 (Klasse 3) Schutzzone in `pv_ohne_groessenabhaengigkeit` nicht mitbewiesen | Neuer Satz `pv_schutzzone_none` (Schutzzone: `none` in Tirol, Burgenland, Kärnten); Docstring und Befund verweisen darauf. |
| 3 (Klasse 3) `zaun_ooe_mauer` als Bereichsaussage formuliert | Antwort nennt Sockel und Hausgarten und beschränkt die Einzelwerte auf 1,50 m und 1,51 m; die Allaussage ist als solche benannt. |
| 4 (Klasse 4) Positivfall Steiermark 1,50 m mit Abstandsflächen fehlte | In `abstandsflaechen_voraussetzung_zaun_pv` ergänzt (`some .mitteilung`). |
| 5 (Klasse 4) Frage Steiermark beweist nur 1,50 m | Satz enthält jetzt auch 1,51 m; Annahmen (Sockel, Bauart) in der Frage genannt. |
