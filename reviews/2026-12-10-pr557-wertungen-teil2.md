# Semantisches Review vom 10. Dezember 2026: PR #557 (pzauner), AP 177 Teil 2: Wertungsfelder in WEG/Aenderung, StGB/FahrlaessigeToetung, StGB/Verkehrsunfall und StPO/Haft

Geprüft nach `AGENTS.md` (Abschnitte 3 und 4, besonders 3.2 Wertungen); Muster in Gliederung und Strenge: `reviews/2026-12-10-pr541-wertungen-folge.md`. Gegenstand: Branch `pr557` (Commit `a71e225` von pzauner, Merge `e413324` mit `main`), lokal. `git diff main...pr557` zeigt **zwölf Dateien** (1497 Zeilen dazu, 480 weg): `WEG/Aenderung.lean`, `StGB/FahrlaessigeToetung.lean`, `StGB/Verkehrsunfall.lean`, `StPO/Haft.lean`, `StPO/Hinterbliebene.lean`, `Fragen/FahrlaessigeToetung.lean`, `Fragen/Strafprozess.lean`, `Fragen/Wohnungseigentum.lean`, `Faelle/RaufereiDiversion.lean`, `Faelle/Wallbox.lean`, `Faelle/Weihnachtsfeier.lean`, `site/module.md`. Nichts in `paket/`, kein `sorry`, kein neues Axiom, kein `native_decide`.

Die Funde sind im Arbeitsbaum behoben, soweit sie sich in der Sache klären ließen (geändert wurden nur Docstrings in `WEG/Aenderung.lean`, `StGB/FahrlaessigeToetung.lean`, `StPO/Haft.lean` und `Faelle/Wallbox.lean`; kein Code, keine Beweise; keine git- oder gh-Aktion). Was offen bleibt, steht unter „Issue-Kandidaten“ und „Hinweise“.

## Gesamturteil: übernehmen mit kleinen Korrekturen

Der Verhaltenserhalt ist **belegt**. Für alle Eingaben mit entschiedenen Werten (`ja`/`nein`) liefert jede geänderte Funktion dasselbe Ergebnis wie auf `main` (rund 680 000 Vergleiche in drei Modulen, null Abweichungen). Die Umstellung auf dreiwertige Eingaben ist korrekt (Eingaben mit entschiedenem Ergebnis behalten es bei jeder Verfeinerung) und exakt (jeder Offen-Ausgang hat mindestens zwei verschiedene Ergebnisse unter seinen Verfeinerungen). Die Offen-Ausgänge sind eigene Konstruktoren und wirken nie wie „zulässig“, „straflos“ oder „zugestimmt“. Gefunden wurden nur Fehler in der Prosa (eine Auslegung stand wie ein Wortlaut, einige Annahmen fehlten, ein Satz widersprach sich) und Lücken in der PR-Beschreibung.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2 (behoben), Klasse 4: 6.

## Werkzeuge und Quellen

* **Diff Datei für Datei gelesen** (alle zwölf), je Funktion alt (`git show main:<Datei>`) gegen neu.
* **Alt gegen neu, maschinell** (Scratchpad `/tmp/claude-1000/-home-hsy-p-austrian-law-lean/325e50d7-df24-4b28-bfa7-da02a0ad5020/scratchpad/cmp/`, nichts im Repo): die Dateien von `main` wurden unter den Namensräumen `AustrianLawLean.WEG.AenderungAlt`, `…StGB.FahrlaessigeToetungAlt` und `…StPO.HaftAlt` übersetzt (`cmpWEG.lean`, `cmpWEG2.lean`, `cmpStGB.lean`, `cmpHaft.lean`, je `lake env lean -M 3072` über `tools/begrenzt.sh`, `#eval`) und neben die PR-Fassungen gelegt. Verglichen wird die `Repr`-Ausgabe (Zeilenbreite 100000, sonst erscheinen Umbrüche als Scheinabweichung). Voraussetzung: die PR-Module waren erst gebaut (`lake build` der fünf geänderten Module, 46 Jobs), vorher lagen noch die `.olean`-Dateien von `main` im Cache.

  | Funktion | Eingaben | Abweichungen |
  |---|---|---|
  | `WEG.Aenderung.ersetzbarW` und `zustimmung`, alle entschiedenen Werte | 5632 | 0 |
  | `fiktion` (11 Arten × `uebersandt` × `rechtsfolgenGenannt` × `beschreibungKlar` ja/nein × 3 Zugänge × 9 heutige Tage × 10 Widersprüche) | 23 760 | 0 |
  | `zustimmungGilt` (alt, `Bool`) gegen `zustimmungGiltW` (neu; `ja` ↔ `true`, nie `offen`) | 7128 | 0 |
  | `ausgang`, 0 oder 1 Eigentümer (35 200) und 2 Eigentümer (405 504) | 440 704 | 0 (und kein Offen-Ausgang bei entschiedenen Eingaben) |
  | WEG, neue Dreiwertigkeit: `zustimmung` über alle Verfeinerungen | 28 512 | 0 Verstöße gegen Korrektheit, 0 gegen Exaktheit |
  | WEG, `ausgang` mit einem Eigentümer, alle Wertungen dreiwertig | 93 312 (davon 35 800 Offen-Ausgänge) | 0 Verstöße gegen Korrektheit, 0 gegen Exaktheit |
  | `StGB.FahrlaessigeToetung.beurteile`, `strafdrohung`, `hoechst` (2 Fassungen × 3 Zahlen von Toten × Wertungen entschieden, `befaehigtUndZumutbar` auch `offen` (war schon dreiwertig) × Rausch × weitere Merkmale) | 92 160 | 0 |
  | `zuToetung` (Verkehrsunfall → Sachverhalt) | 10 | 0 |
  | StGB, neue Dreiwertigkeit: alle fünf Wertungen `ja`/`nein`/`offen` (2 Fassungen × 3 Tote × 3^5 × 2^2 × 3 Rausch × 2^3) | 139 968 (davon 17 360 Offen-Ausgänge) | 0 Verstöße gegen Korrektheit, 0 gegen Exaktheit; `rauschQualifikationOffen b` hat immer eine erreichbare `norm b` (0 Verstöße) |
  | `StPO.Haft.festnahme` | 864 | 0 |
  | `pruefeUhaft` und `haftgrund`, alle entschiedenen Werte | 110 592 | 0 |
  | Haft, neue Dreiwertigkeit (`antrag`, `dringenderTatverdacht`, `vernommen`, `verhaeltnismaessig`, jeweils `ja`/`nein`/`offen`, mit den `Bool`-Parametern) | 11 664 (davon 324 Offen-Ausgänge) | 0 Verstöße gegen Korrektheit („zulässig“ und „unzulässig“ bleiben), 0 gegen Exaktheit; „zulässig trotz fehlender Erfordernisse“: 0 |

  Zusammen rund 950 000 Vergleiche (davon rund 680 000 alt gegen neu, rund 270 000 zur neuen Dreiwertigkeit). `Verkehrsunfall` wurde nicht eigens verglichen: `zuSachverhalt` baut nur die Struktur, und `zuToetung` und die Theoreme (`vertrauen_entlastet`, `beispiele_vertrauen`, `alkohol_hebt_strafrahmen`) laufen im Gate.
* **Normtexte** (`tools/ris.py`): WEG 2002 § 16 (Abs 2 Z 1 bis 3, Abs 3, 5, 6, 8), StGB §§ 6, 80, 81, 88 und StPO §§ 170 und 173 im Wortlaut gelesen; die Zitate in den Köpfen stimmen mit der Fassung vom 10. Dezember 2026 überein (Haft: Kopf zitiert die Fassung vom 4. Dezember 2026, dieselben Wortlaute).
* **Rechtsprechung** (`tools/ris.py judikatur … --text`, Volltext, nicht Zusammenfassung): RS0083236 (WEG 1975 § 13 Abs 2 Z 1 und WEG 2002 § 16 Abs 2): Der Rechtssatz lautet „Nicht jede Beeinträchtigung von Interessen der Miteigentümer steht der Änderung entgegen, sondern nur eine wesentliche Beeinträchtigung, die die Interessen der anderen Miteigentümer am Unterbleiben der Änderung so schutzwürdig erscheinen lässt, dass das Verfügungsrecht des Wohnungseigentümers über Änderung der im Wohnungseigentum stehenden Räumlichkeit hat zurückzustehen.“ Das stimmt mit dem Zitat im Kopf von `WEG/Aenderung.lean` überein; für die Wallbox-Aussage siehe Fund 2. RS0114575, RS0129960 und RS0092367 stimmen mit den Zitaten im Kopf von `StGB/FahrlaessigeToetung.lean` überein (die Zitate stehen unverändert im Kopf, der PR ergänzt nur die Parameterbeschreibungen).
* **PR-Beschreibung** (`gh pr view 557`, nur lesend): Abgleich in (e).
* **Code-Namen** in den hinzugefügten Zeilen: `verify/check_links.sh` löst alle Verweise auf (siehe Gate); Namen wie `Fiktion.verstaendigungOffen`, `Ausgang.erforderlichkeitOffen`, `Ergebnis.rauschQualifikationOffen`, `UhaftErgebnis.voraussetzungenOffen`, `ersetzbarW_mono`, `uhaft_zulaessig_oder_offen_iff` gibt es.
* **Aufrufer** (`grep` im ganzen Repo außer `reviews/`): nur die zwölf Dateien des PR nutzen `StPO.Haft`, `WEG.Aenderung`, `FahrlaessigeToetung` und `Verkehrsunfall.zuSachverhalt`; `zustimmungGilt` in Raumordnung ist ein gleichnamiger, unbeteiligter Name.
* **Gate** nach den Korrekturen: Ergebnisse am Ende.

## Die Prüfaufträge

### (a) Verhaltenserhalt und die beschriebenen Verhaltensänderungen

**Erhalt:** belegt (Tabelle). Die Umbauten, die das Verhalten bei entschiedenen Werten nicht ändern: `Bool` gegen `ja`/`nein` für `beeintraechtigungMoeglich`, `keineSchaedigung`, `wesentlichUndDauernd`, `beschreibungKlar` (WEG), `sorgfaltswidrig`, `vorhersehbar`, `zurechenbar`, `taetigkeitVorhersehbar` (StGB), `antrag`, `dringenderTatverdacht`, `vernommen` (StPO); `z3Wertung` als `und (nicht wesentlichUndDauernd) zumutbar`; `ersetzbarW` als Kleene-Konjunktion; `fahrlaessigW` als `und` über vier Wertungen; `vernehmungW = oder vernommen (ofBool vernehmungUnmoeglich)`.

**Beschriebene Änderungen bei offenen Eingaben** (die Beschreibung nennt sie, die Läufe bestätigen sie):

* WEG: `ersetzbarW`, `zustimmung`, `fiktion`, `zustimmungGiltW` und `ausgang` liefern bei offenen Eingaben Offen-Ausgänge (`erforderlichkeitOffen`, `verstaendigungOffen`, `fiktionOffen`, `ersetzungOffen`). Vor Ablauf der Zweimonatsfrist steht bei `keineSchaedigung = nein` schon `zustimmungFehlt` fest, auch wenn `beschreibungKlar` noch offen ist (`ausgang_vor_fristablauf_schaedigung`); Schweigen mit offener Beschreibung ist danach `offen`. Geprüft: 0 Verstöße gegen Korrektheit und Exaktheit.
* StGB: Bei `rausch = berauscht` ohne grobe Fahrlässigkeit und mit `taetigkeitVorhersehbar = offen` liefert `beurteile` `rauschQualifikationOffen` mit der feststehenden Grundnorm; dieser Ausgang hat `strafdrohung = none` und ist in `StPO/Hinterbliebene` für `diversionsErgebnis` eingebaut (`offen_nie_diversion_geboten`).
* StPO: `pruefeUhaft` liefert `voraussetzungenOffen`, wenn `antrag`, `dringenderTatverdacht` oder die Vernehmung offen sind, und `verhaeltnismaessigkeitOffen`, wenn nur die Verhältnismäßigkeit offen ist; sichere Hindernisse stehen davor.

**Voreinstellungen `.offen`:** `sorgfaltswidrig`, `vorhersehbar`, `zurechenbar`, `taetigkeitVorhersehbar` (StGB), `beeintraechtigungMoeglich`, `keineSchaedigung`, `wesentlichUndDauernd`, `beschreibungKlar` (WEG), `antrag`, `dringenderTatverdacht`, `vernommen` (StPO). Vorher: still `true`, `true`, `false`, `true` und so weiter. Beispiele mit Standardwerten, alt gegen neu: `beurteile .ab2016 {}` ist alt und neu `fahrlaessigkeitOffen`; `beurteile .ab2016 { befaehigtUndZumutbar := .ja }` war alt `norm n80Abs1` und ist neu `fahrlaessigkeitOffen`; mit `rausch := .berauscht` war es alt `norm n81Abs2`, neu `fahrlaessigkeitOffen`. Eingaben, die bisher still zu einem Ergebnis führten, liefern jetzt Offen-Ausgänge: die beabsichtigte Verhaltensänderung nach `AGENTS.md` 3.2 (Voreinstellung nur `.offen`).

**Aufrufer mit stiller früherer Entscheidung:** keiner übrig. Je Aufrufer geprüft, dass die früher stille Annahme jetzt im Text steht: `Faelle/Wallbox.lean` (`lenasWallbox` mit `beeintraechtigungMoeglich := .ja` und `keineSchaedigung := .ja`; `verstaendigung` mit `beschreibungKlar := .ja`), `Fragen/Wohnungseigentum.lean` (`wallbox_ohne_widerspruch`), `Faelle/Weihnachtsfeier.lean` (`gerhard` mit fünf `.ja`), `Fragen/FahrlaessigeToetung.lean` (`frage_155_statt_70`, `frage_rausch`, `frage_befaehigung_offen` mit ausdrücklichen `.ja`-Annahmen), `Faelle/RaufereiDiversion.lean` (`jonas_festnahme_und_haft` mit `.nein`/`.ja`, nennt `voraussetzungenOffen`), `Fragen/Strafprozess.lean` (`frage_uhaft_fluchtgefahr` nennt die Annahmen), `Verkehrsunfall.lean` (`zuSachverhalt` mit den drei Wertungen als Parametern), `StPO/Hinterbliebene.lean`.

### (b) Wertungen

* **Offen-Ausgänge nie wie „zulässig/straflos/zugestimmt“:** `UhaftErgebnis.voraussetzungenOffen` und `verhaeltnismaessigkeitOffen`, `Ergebnis.fahrlaessigkeitOffen` und `rauschQualifikationOffen`, `Zustimmung.erforderlichkeitOffen`, `Fiktion.verstaendigungOffen`, `Ausgang.erforderlichkeitOffen`, `fiktionOffen`, `ersetzungOffen` sind eigene Konstruktoren; `zustimmungGiltW` gibt bei Unklarheit `offen`, nie `ja`. `diversionsErgebnis` gibt für Offen-Ausgänge `none` (`offen_nie_diversion_geboten`).
* **Reihenfolge „sicheres Hindernis vor Offen“:** in `pruefeUhaft`, `fiktion` und `ausgang` greifen sichere Mängel vor den Offen-Ausgängen (`!(uebersandt && rechtsfolgenGenannt) || beschreibungKlar = .nein` vor `verstaendigungOffen`; `antrag`, `dringenderTatverdacht`, `vernehmungW` `nein` vor `voraussetzungenOffen`). Ein einziger Fall steht auf der anderen Seite, siehe Hinweis 5 (`fiktion` mit rechtzeitigem Widerspruch).
* **`…_bestimmt_bleibt` und verwandte Sätze:** je Satz Voraussetzung und Folgerung nachgelesen. Sie beweisen, was ihre Docstrings sagen (`ersetzbarW_mono`, `ersetzbarW_bestimmt_bleibt`, `zustimmung_bestimmt_bleibt`, `fiktion_bestimmt_bleibt`, `zustimmungGiltW_mono`, `ausgang_bestimmt_bleibt`, `fahrlaessigW_mono`, `rauschFall81Abs2_mono`, `beurteile_bestimmt_bleibt`, `beurteile_offen_bleibt`, `uhaft_zulaessig_iff`, `uhaft_zulaessig_oder_offen_iff`, `uhaft_unzulaessig_bleibt`, `uhaft_zulaessig_bleibt`, `uhaft_offen_unzulaessig_bleibt`). Die mechanischen Läufe (Korrektheit und Exaktheit) bestätigen die Sätze für alle aufgezählten Eingaben.
* **Bool-Parameter, deren `false` bei Offen wie ein Nein wirkt:** `gelindereMittelGenuegen`, `andereHaftGenuegt` und die Haftgründe (StPO), `darfOhneDuldung` (WEG), `mitRausch` (StGB) und `Verkehrsunfall.Fahrverhalten` (`ueberErlaubtesRisiko`, `erkennbar`, `vorkehrungen`) sind `Bool`, nicht Teil dieses PR (außer `Fahrverhalten`, das im Diff nur über `zuSachverhalt` berührt wird). `UhaftErgebnis.zulaessig` stützt sich still auf diese Voreinstellungen; siehe Fund 1.

### (c) Docstrings, Modulköpfe, `site/module.md`

* Kopf `WEG/Aenderung.lean`: § 16 Abs 2, 5, 6, 8 WEG 2002 wörtlich (stimmt); RS0083236 wie oben; die Aussage zu den Wertungen stimmt mit den Feldern und Sätzen überein. Docstring von `Fiktion.verstaendigungOffen` war ungenau (Hinweis 5, behoben); `darfOhneDuldung` hatte keinen Hinweis, dass die Wertung `wesentlichUndDauernd` dort nicht einfließt (Hinweis 6, behoben).
* Kopf `StGB/FahrlaessigeToetung.lean`: Zitate stimmen; im Docstring von `beurteile` stand „mehr als zwei Tote im Sinn der ‚größeren Zahl‘ (`groessereZahl` und zumindest zwei Tote)“: ein Widerspruch in einem Satz (Hinweis 4, behoben).
* Kopf `StPO/Haft.lean`: Zitate stimmen (§ 170 Abs 1 bis 3, § 173 Abs 1 bis 4, § 174, § 175).
* `site/module.md`: drei Zeilen mit neuen Satznamen (WEG, Haft, FahrlaessigeToetung); alle Namen gibt es, `verify/check_links.sh` löst sie auf. Keine Beanstandung.

### (d) Code-Schrift

Keine Beanstandung: alle Namen in Code-Schrift in den hinzugefügten Zeilen sind echte Deklarationen, Konstruktoren, Felder oder Namensräume; `verify/check_links.sh` bestätigt es. In den von mir ergänzten Sätzen sind es ebenfalls nur echte Namen (`zustimmungGiltW`, `ausgang`, `darfOhneDuldung`, `rauschFall81Abs2`, `lenasWallbox`, `verstaendigung`).

### (e) Beschreibung des PR

Gelesen wurde der Text des PR (`gh pr view 557`, nur lesend).

1. **Kombinationszahlen:** die Tabelle der Beschreibung (5632, 880, 528, 6144, 5184, 23 328, 5832, 18 432, 69 984, 576, 32 768, 1296; Summe 170 584) habe ich nachgerechnet: die Arithmetik stimmt, und meine größeren Läufe (oben) decken die genannten Eingabemengen ab und bestätigen die Ergebnisse (0 Abweichungen). Die Aufrufer-Zählung „9“ stimmt.
2. **Verhaltensänderungen bei offenen Eingaben:** die genannten Beispiele stimmen. Nicht in der Beschreibung genannt, aber im Diff: (i) die Voreinstellung `.offen` gilt auch für `sorgfaltswidrig`, `vorhersehbar` und `zurechenbar` (genannt ist nur `taetigkeitVorhersehbar`); (ii) der neue Ausgang `UhaftErgebnis.voraussetzungenOffen` und die Hilfsfunktion `vernehmungW`, mit `antrag` und `vernommen` als Wertungen; (iii) die geänderte Signatur von `Verkehrsunfall.zuSachverhalt` (drei Wertungen als Parameter). Alle drei sind im Code und in den Fragen und Fällen sauber behandelt; es fehlt nur die Erwähnung in der Beschreibung.
3. **„Zahl der Jobs“ und Gates:** `169202 Deklarationen`, `160685 Einträge` gelten für den Stand vor dem Merge mit `main`; nach dem Merge sind es 2531 Jobs, 170 298 Deklarationen und 161 477 Einträge (`verify/check_links.sh`).
4. **Dateien:** der Diff berührt genau die genannten zwölf Dateien; `PLAN.md`, `reviews/`, `stand.json`, `site/befunde.md` und `tools/` sind unberührt. Der Eintrag zu AP 177 in `PLAN.md` führt die umgestellten Felder noch als offen; nach dem Merge nachzuziehen (Hinweis 8).
5. Die Läufe der Beschreibung fanden „im temporären Scratchpad vor Commit“ statt und sind im Repository nicht nachvollziehbar; das Review hat sie unabhängig wiederholt (Tabelle), die Zahlen sind aber nur dadurch belegt.

## Funde

Schwere: **Klasse 1** (verdrehte Richtung/Rundung), **Klasse 2** (direkter sachlicher Widerspruch), **Klasse 3** (stille Festlegung, Prosa ohne Annahme), **Klasse 4** (Form, Hinweise).

### Klasse 1

Keine.

### Klasse 2

Keine. Die vier Rechtssätze (RS0083236, RS0114575, RS0129960, RS0092367) sind richtig wiedergegeben; die Wortlaute von WEG § 16, StGB §§ 6, 80, 81, 88 und StPO §§ 170, 173 stimmen mit den Köpfen überein.

### Klasse 3

1. **`StPO/Haft.lean`: `UhaftErgebnis.zulaessig` stützt sich still auf `Bool`-Voreinstellungen; weder der Konstruktor noch `pruefeUhaft` nennt die Annahme.**
   * **Ort:** `AustrianLawLean/StPO/Haft.lean`, Konstruktor `UhaftErgebnis.zulaessig` (kein Docstring) und Docstring von `pruefeUhaft`; der Konstruktor `verhaeltnismaessigkeitOffen` nennt die Annahme schon.
   * **Befund:** `pruefeUhaft` liefert `zulaessig`, wenn `antrag`, `dringenderTatverdacht`, Vernehmung und Verhältnismäßigkeit entschieden erfüllt sind, `haftgrund l = true` ist und `gelindereMittelGenuegen = false` und `andereHaftGenuegt = false` gelten. Die letzten drei sind `Bool` ohne Offen-Zustand; die Voreinstellung `false` wirkt für gelindere Mittel und andere Haft in Richtung „zulässig“. Nach `AGENTS.md` 3.2 darf eine Voreinstellung nur `.offen` sein oder die Annahme muss am Ergebnis stehen. Der Satz `uhaft_zulaessig_iff` nennt sie, die Prosa am Konstruktor und an `pruefeUhaft` nicht.
   * **Gegenbeispiel:** `pruefeUhaft` mit `antrag`, `dringenderTatverdacht`, `vernommen` und `verhaeltnismaessig` je `.ja` und einem Haftgrund ist `zulaessig`, obwohl nicht entschieden ist, ob gelindere Mittel (§ 173 Abs 5) genügen würden.
   * **behoben (Prosa):** `UhaftErgebnis.zulaessig` hat jetzt einen Docstring mit der Annahme („zulässig“ unter der Annahme der `Bool`-Parameter `haftgrund`, `gelindereMittelGenuegen`, `andereHaftGenuegt`); der Docstring von `pruefeUhaft` nennt sie ebenfalls und sagt, dass `antrag` und `vernommen` Tatsachen sind (offen heißt „unbekannt“), keine Wertungen. Die Umstellung der drei `Bool`-Eingaben auf `Wertung` ist nicht Teil des PR (Issue-Kandidat 2).

2. **`Faelle/Wallbox.lean`: Docstring von `lenasWallbox` gibt eine Auslegung als Wortlaut aus; Annahmen am Ergebnissatz fehlten.**
   * **Ort:** `AustrianLawLean/Faelle/Wallbox.lean`, Docstrings von `lenasWallbox` und `ohne_widerspruch`.
   * **Befund:** Der Docstring sagte, § 16 Abs 2 Satz 3 Z 1 WEG sperre die gerichtliche Ersetzung „erst bei einer tatsächlichen Schädigung oder wesentlichen Beeinträchtigung schutzwürdiger Interessen“. Der Wortlaut von Z 1 sagt „Die Änderung darf weder eine Schädigung des Hauses noch eine Beeinträchtigung schutzwürdiger Interessen … zur Folge haben“; „tatsächlich“ steht dort nicht, und „wesentlich“ steht nur im Rechtssatz RS0083236 (der „Beeinträchtigung“ auf die wesentliche eingrenzt), nicht im Gesetz. Die Gegenüberstellung von Satz 2 („möglich“) und Satz 3 Z 1 („zur Folge haben“) ist Auslegung, kein Rechtssatz. Dass `keineSchaedigung := ja` für die Wallbox gilt, ist eine Annahme, die `ohne_widerspruch` nur über `lenasWallbox` erbt und nicht nennt.
   * **behoben (Prosa):** der Docstring von `lenasWallbox` zitiert jetzt die Wendung „zur Folge hat“ und den Rechtssatz getrennt, und sagt, dass die Trennung von „möglich“ und „Folge“ Auslegung ist, nicht Rechtssatz; `ohne_widerspruch` nennt die Annahmen von `lenasWallbox` und `verstaendigung` (`keineSchaedigung := ja`, `beschreibungKlar := ja`).

### Klasse 4

3. **PR-Beschreibung:** siehe (e), Punkte 2, 3 und 5 (drei nicht genannte Änderungen, Zahlen nach dem Merge, Läufe nur im Scratchpad). Nichts zu ändern.
4. **`StGB/FahrlaessigeToetung.lean`, Docstring von `beurteile`:** „sind das mehr als zwei Tote im Sinn der ‚größeren Zahl‘ (`groessereZahl` und zumindest zwei Tote)“ widerspricht sich in einem Satz („mehr als zwei“ gegen „zumindest zwei“); der Code verlangt `groessereZahl` und mindestens zwei Tote. **behoben:** „mehrere Tote“.
5. **`WEG/Aenderung.lean`, `Fiktion.verstaendigungOffen`:** Der Docstring sagt „weder Mangel noch Fiktion steht fest“. Bei einem rechtzeitigen, formgerechten Widerspruch mit `beschreibungKlar = offen` meldet `fiktion` aber `verstaendigungOffen` (Prüfreihenfolge: Offen vor Widerspruch), obwohl in beiden Verfeinerungen „keine Fiktion“ feststeht (`widersprochen` oder `verstaendigungMangelhaft`). Auf `zustimmungGiltW` und `ausgang` hat das keine Wirkung (dort kommt `nein` heraus), nur das Etikett ist ungenau. **behoben (Prosa):** der Docstring nennt den Fall; ob `fiktion` den Widerspruch vor dem Offen-Ausgang prüfen soll, ist Issue-Kandidat 3.
6. **`darfOhneDuldung` und `mitRausch`:** beide Funktionen haben `Bool`-Parameter ohne Offen-Zustand (`wesentlichUndDauernd`, `rauschFall`); die dreiwertigen Gegenstücke sind `ausgang` und `rauschFall81Abs2` mit `rauschQualifikationOffen`. **behoben (Prosa):** beide Docstrings sagen das; kein Code geändert.
7. **`StGB/Verkehrsunfall.lean`, `Fahrverhalten`:** die Felder `ueberErlaubtesRisiko`, `erkennbar`, `vorkehrungen` sind weiter `Bool := false` (vorbestehend, nicht Teil des PR). `zuSachverhalt` reicht daraus `sorgfaltswidrig := ofBool (sorgfaltswidrig v)` an die Wertung durch, wirkt also nie `offen`; das ist so, weil `Fahrverhalten` Tatsachen beschreibt. Kein Fehler, aber nach `AGENTS.md` 3.2 prüfenswert (Issue-Kandidat 4).
8. **`PLAN.md`:** der AP-177-Eintrag führt diese Felder als offene Folgearbeit; nach dem Merge nachzuziehen (nicht geändert, laut Auftrag).

Zahlen: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2 (beide behoben), Klasse 4: 6 (4, 5 und 6 behoben, 3, 7 und 8 nur Hinweise).

## Gut gelöst (zur Kenntnis)

* **Tatsächlich unverändertes Verhalten bei entschiedenen Werten.** Rund 680 000 Eingaben gegen `main` in drei Modulen, null Abweichungen; die beschriebenen Änderungen sind genau die, die der PR nennt (bis auf die in (e) genannten Auslassungen in der Beschreibung).
* **Korrektheit und Exaktheit.** Die dreiwertigen Funktionen verlieren nie einen entschiedenen Ausgang bei einer Verfeinerung, und jeder Offen-Ausgang hat wirklich zwei verschiedene Verfeinerungen (maschinell über 28 512, 93 312, 139 968 und 11 664 Eingaben). Das ist mehr als „sieht richtig aus“.
* **Prüfreihenfolge „sicheres Hindernis vor Offen“** in `pruefeUhaft` und `ausgang`: ein sicherer Mangel wird nie von einem Offen-Ausgang zugedeckt; die Sätze `uhaft_unzulaessig_bleibt` und `ausgang_vor_fristablauf_schaedigung` beweisen das samt Grenzen.
* **Kleene-Rechnung** statt `Bool` (`und`, `oder`, `nicht`); die Monotonie ist über `und_mono` und die `Verfeinert`-Relation bewiesen.
* **`rauschQualifikationOffen` mit feststehender Grundnorm:** der Ausgang sagt, was sicher ist (`n80Abs1`/`n80Abs2`), und nimmt keine Strafdrohung vorweg (`strafdrohung = none`); `diversionsErgebnis` gibt dazu `none` (`offen_nie_diversion_geboten`).
* **Beispiele mit ausdrücklichen Annahmen:** `lenasWallbox`, `gerhard`, `jonas_festnahme_und_haft`, `frage_155_statt_70` und `frage_rausch` schreiben ihre Wertungen in den Docstring; das neue `example` in `Faelle/Wallbox.lean` zeigt ausdrücklich den Fall, in dem eine angenommene Schädigung schon vor Fristablauf alles entscheidet.

## Issue-Kandidaten

Nur Fragen, die der Code nicht entscheiden kann.

### § 16 Abs 2 WEG: Reicht RS0083236 für die Trennung zwischen „Beeinträchtigung möglich“ (Satz 2) und „Beeinträchtigung zur Folge“ (Satz 3 Z 1) bei der Wallbox, oder gibt es dazu eigene Rechtsprechung?
**Frage:** Das Modell führt `beeintraechtigungMoeglich` (Abs 2 Satz 2: Zustimmung nötig, wenn die Beeinträchtigung schutzwürdiger Interessen „möglich ist“) und `keineSchaedigung` (Satz 3 Z 1: Ersetzung nur, wenn die Änderung keine Schädigung und keine Beeinträchtigung „zur Folge“ hat) getrennt; RS0083236 sagt nur, dass nicht jede, sondern nur die wesentliche Beeinträchtigung entgegensteht. Wie weit trägt das die Trennung, und gibt es Rechtssätze zu Ladevorrichtungen (Leitungen über allgemeine Teile), die `keineSchaedigung` für die Wallbox entscheiden? Die Abfrage `ris.py judikatur "WEG §16"` fand dazu keinen einschlägigen Rechtssatz; zu klären wäre auch, ob die Fassung 2024 (Fiktion nach Abs 5) schon Rechtsprechung hat.

### § 173 Abs 1, 4 und 5 StPO: Sollen `gelindereMittelGenuegen`, `andereHaftGenuegt` und die Haftgründe als `Wertung` mit Offen-Ausgang geführt werden?
**Frage:** Heute sind es `Bool`-Parameter mit der Voreinstellung `false`, und `UhaftErgebnis.zulaessig` gilt unter dieser Annahme. Ob gelindere Mittel (Abs 5) „ihren Zweck erreichen können“, ist eine Wertung nach Abs 1 Satz 3; die Haftgründe (Abs 2) hängen an „bestimmten Tatsachen“ und einer Gefahrenprognose. Soll das Modell dafür einen eigenen Offen-Ausgang haben, und wenn ja: reicht ein Konstruktor `haftgrundOffen`, oder braucht es je Haftgrund einen? Eine Umstellung ändert die Signatur von `pruefeUhaft` und die Aufrufer in `Fragen/Strafprozess.lean` und `Faelle/RaufereiDiversion.lean`.

### § 16 Abs 5 WEG: Soll `fiktion` einen rechtzeitigen, formgerechten Widerspruch vor dem Offen-Ausgang `verstaendigungOffen` prüfen?
**Frage:** Heute geht `beschreibungKlar = offen` vor dem Widerspruch durch und liefert `verstaendigungOffen`, auch wenn in beiden Verfeinerungen „keine Fiktion“ feststeht. Das ist für `zustimmungGiltW` und `ausgang` folgenlos (dort kommt `nein`), aber `fiktion` selbst meldet dann ein ungenaues Etikett. Soll die Reihenfolge „sicher keine Fiktion, auch durch Widerspruch“ vor „offen“ gelten (wie bei den sicheren Mängeln), oder ist „Offen vor Widerspruch“ gewollt, weil die Verständigung erst ihre Wirksamkeit entscheidet?

### § 6 und § 88 StGB: Sollen `Verkehrsunfall.Fahrverhalten` (`ueberErlaubtesRisiko`, `erkennbar`, `vorkehrungen`) und `mitRausch` (`rauschFall`) auf `Wertung` mit Offen-Zustand umgestellt werden?
**Frage:** Die Felder sind `Bool := false` und Tatsachenparameter; `zuSachverhalt` setzt `sorgfaltswidrig` daraus. Ob jemand das erlaubte Risiko überschritten hat und ob die Gefahr erkennbar war (RS0114575, Vertrauensgrundsatz), ist eine Wertung. Soll `Fahrverhalten` dreiwertig werden (Voreinstellung `.offen`), und soll `mitRausch` die dreiwertige `rauschFall81Abs2` statt eines `Bool` nehmen? Das ändert `Verkehrsunfall` und `Koerperverletzung` und ihre Aufrufer.

## Rückmeldung für pzauner

Danke für den Umbau: Er ist sauber, und das Wichtigste stimmt. Ich habe die alten Fassungen von `WEG/Aenderung`, `StGB/FahrlaessigeToetung` und `StPO/Haft` unter anderem Namen neben die neuen gelegt und gegeneinander laufen lassen (zum Beispiel 23 760 Eingaben bei `fiktion`, 440 704 bei `ausgang`, 92 160 bei `beurteile`, 110 592 bei `pruefeUhaft`): bei entschiedenen Werten keine einzige Abweichung. Dazu habe ich die neue Dreiwertigkeit auf Korrektheit und Exaktheit geprüft (rund 270 000 Eingaben, 0 Verstöße). Die Offen-Ausgänge sind eigene Konstruktoren, nirgends wirkt „offen“ wie „zulässig“, und die Prüfreihenfolge (sicherer Mangel vor Offen) ist gut gelöst. Die Wortlaute von WEG § 16, StGB §§ 6, 80, 81, 88, StPO §§ 170, 173 und die Rechtssätze RS0083236, RS0114575, RS0129960 und RS0092367 habe ich im RIS nachgelesen: kein Widerspruch.

Was ich geändert habe (nur Docstrings, kein Code, kein Beweis): (1) `UhaftErgebnis.zulaessig` und `pruefeUhaft` nennen jetzt die stille Annahme für `haftgrund`, `gelindereMittelGenuegen` und `andereHaftGenuegt` (alles `Bool` ohne Offen-Zustand). (2) Im Docstring von `lenasWallbox` stand „tatsächliche Schädigung oder wesentliche Beeinträchtigung“ als Inhalt von § 16 Abs 2 Satz 3 Z 1; der Wortlaut sagt „zur Folge haben“, „wesentlich“ steht nur in RS0083236. Bitte bei Aussagen zu einem Rechtssatz immer den Wortlaut des Rechtssatzes nennen und Auslegung als solche kennzeichnen; `ohne_widerspruch` nennt jetzt die Annahmen. (3) `beurteile`: „mehr als zwei Tote … zumindest zwei Tote“ → „mehrere Tote“. (4) `Fiktion.verstaendigungOffen` nennt den Fall des rechtzeitigen Widerspruchs bei offener Beschreibung. (5) `darfOhneDuldung` und `mitRausch` sagen, dass ihre Parameter `Bool` ohne Offen-Zustand sind.

Für die Beschreibung: bitte nachtragen, dass die Voreinstellung `.offen` auch `sorgfaltswidrig`, `vorhersehbar` und `zurechenbar` betrifft (genannt ist nur `taetigkeitVorhersehbar`), dass `UhaftErgebnis.voraussetzungenOffen` und `vernehmungW` neu sind (`antrag` und `vernommen` als Wertungen) und dass `Verkehrsunfall.zuSachverhalt` eine neue Signatur hat. Die Zahlen nach dem Merge mit `main`: 2531 Jobs, 170 298 Deklarationen, 161 477 Einträge im Index. Für die nächste Runde stehen vier Fragen unter „Issue-Kandidaten“ (unter anderem `gelindereMittelGenuegen` und `andereHaftGenuegt` als Wertung, `Fahrverhalten` dreiwertig). Der AP-177-Eintrag in `PLAN.md` ist nach dem Merge nachzuziehen.

## Gate (nach den Korrekturen)

Lauf nach der letzten Änderung, alles grün (`GATE-OK`):

* `lake build AustrianLawLean --wfail`: Build completed successfully (2531 Jobs).
* `verify/check_sources.sh`: OK: Quellen.
* `lake env lean verify/Axioms.lean`: OK, 170 298 Deklarationen, Axiome nur `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: Ran 19 tests, OK.
* `verify/check_links.sh`: OK, alle Verweise auflösbar (161 477 Einträge im Index).
* `grep` nach `sorry`, `native_decide`, `axiom` in den zwölf geänderten Dateien des PR: keine Treffer.
* `git status`: geändert sind `AustrianLawLean/WEG/Aenderung.lean`, `AustrianLawLean/StGB/FahrlaessigeToetung.lean`, `AustrianLawLean/StPO/Haft.lean`, `AustrianLawLean/Faelle/Wallbox.lean` (alle unter den zwölf Dateien des PR; nur Prosa) und neu ist diese Review-Datei. Nichts in `paket/`; ich habe keine git- oder gh-Schreibaktion ausgeführt.
