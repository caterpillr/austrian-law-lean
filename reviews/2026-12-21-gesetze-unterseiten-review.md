# Review gesetze-unterseiten (a993c875, efe59861, Merge 833a7824)

Geprüft nur lesend. Ich habe `verify/test_gesetze.py` einmal laufen lassen (42 Tests, OK, 141 s) und `gesetze_gliederung.py pruefen` (OK, 33 Warnungen). Die Mutationen habe ich in einem Python-Prozess per Monkeypatch gemacht, im Worktree wurde nichts verändert. Ein Gate, Vollbau oder Astro-Bau lief nicht.

## K1 (falsch)
Keine Befunde.

## K2 (irreführend / fehlt Wesentliches)

**K2-1: Lean-Ordner `MSchG` verliert die Gesetzeszuordnung (Rechtsprechungsseite).**
- Stelle: `tools/rechtsprechung_seite.py:871-885`, `gesetze_kennen`.
- Die Liste hat jetzt `MSchG 1970` (Markenschutz) und `MSchG 1979` (Mutterschutz). Beide haben den Schlüssel `mschg`. Der Filter „genauer Treffer“ findet für den Ordner `MSchG` keinen, und die Treffermenge bleibt bei zwei Einträgen. Dann fehlt `AustrianLawLean/MSchG` in `out`.
- Der Ordner `AustrianLawLean/MSchG/` enthält ausschließlich Mutterschutz 1979 (Docstrings: „Mutterschutzgesetz 1979, Gesetzesnummer 10008464“). Er verliert damit still den Link auf `gesetze/mschg-1979.html` und den Titel.
- SMG und UStG sind richtig: `SMG` ergibt `smg.html`, `UStG` ergibt `ustg-1994.html`. Ein Test dafür fehlt aber (siehe K3-1).
- Fix: eine kleine Ausnahmetabelle Ordner -> Kürzel (`{"MSchG": "MSchG 1979"}`) in `gesetze_kennen`, oder bei Mehrdeutigkeit eine Fehlermeldung statt stiller Auslassung. Dazu ein Test mit `gesetze_kennen()["MSchG"]["kurz"] == "MSchG 1979"` und `["SMG"]["kurz"] == "SMG"`.

**K2-2: Die Regel „bis etwa 55 Bestimmungen“ gilt nicht.**
- Stelle: `tools/gesetze_seite.py:56` (`GANZ_AUF_EINER_SEITE = 22000` Byte), `AGENTS.md:~319` und `site/gesetze.md` sagen „rund 55 Bestimmungen“.
- Gemessen: Das größte Gesetz mit Tabelle direkt auf der Seite ist `PStG-DV 2013` mit 81 Bestimmungen (`StbG` 76, `WG 2001` 73, `HSG 2014`/`JGG 1988`/`KflG` 72). Dagegen bekommen `UStG 1994` (44 Bestimmungen, 4 Seiten), `KBGG` (62), `MRK` und `VwGVG` (je 64) Unterseiten. Grund ist die Byte-Schwelle: Zeilen mit vielen Lean-Modulen sind lang.
- Gezählt: 277 Gesetze haben die Tabelle auf der Seite, 120 haben Unterseiten.
- Das widerspricht Haralds Vorgabe (etwa 55) und dem Text in AGENTS.md. Besonders UStG mit 44 Bestimmungen auf 4 Unterseiten wirkt unfertig.
- Fix, entweder oder:
  - Die Regel in AGENTS.md ändern auf „höchstens 22 000 Byte Tabellenzeilen (je nach Zahl der Module rund 40 bis 80 Bestimmungen)“, oder
  - zusätzlich eine Zahlengrenze: `ganz = n <= 55 or kosten <= GANZ_AUF_EINER_SEITE // 2`, oder besser `ganz = n <= 60 and kosten <= SEITEN_GRENZE`, damit die Seite unter dem Limit bleibt.
  - Mit der Grenze 46 000 Byte (`SEITEN_GRENZE`) wären Seiten bis etwa 46 KB Tabelle möglich. Das bleibt weit unter 100 KB.

## K3 (klein)

**K3-1: Test-Lücken.**
- `verify/test_gesetze.py` hat keinen Test für `rechtsprechung_seite.gesetze_kennen` (SMG gegen SMG 1988, MSchG). Eine Mutation dort würde nicht auffallen.
- Die Mutationen, die ich geprüft habe:
  - `seitenname` ohne Umlaut-Umschrift: scheitert (`test_seitenname_und_dateiname`, `test_liste`). Gut.
  - `seitenname` bildet Kollisionen (nur das erste Wort): scheitert (Test auf doppelte Namen). Gut.
  - Nicht abgedeckt: Gesetz mit gleichem Kürzel und verschiedener Nummer (MSchG 1970/1979) wird nur über die Eindeutigkeit der Kürzel in `liste.json` geprüft. Das reicht; ein Test, dass `abholen` die Dateinamen nicht überschreibt, fehlt.
- `test_kleine_gesetze_ohne_unterseiten` rechnet mit derselben Funktion `kosten` und derselben Schwelle wie der Code. Er prüft die Kohärenz, nicht die Vorgabe „etwa 55“. Ein Test „höchstens N Bestimmungen bei Tabelle, mindestens M bei Unterseiten“ würde K2-2 fangen.

**K3-2: Die Wirkung von `--fehlende` und das Überleben der g1min-Marken.**
- `tools/gesetze_gliederung.py:141-149`, `172`. `von_hand_gesetzt` liest die vorhandene Datei in `site/gesetze/` und übernimmt Paare (Dokumentnummer, Text). Das Überleben eines neuen `abholen` ist damit gesichert, sofern die Datei existiert und der Text gleich bleibt. Ändert das RIS den Text oder wird die Datei gelöscht, ist die Marke still weg. Der Test `test_zwischentitel_g1min_und_warnung` prüft nur UGB § 115.
- Fix: im Docstring erwähnen, dass die Markierung nur in der Datei in `site/gesetze/` steht (nicht im Zwischenspeicher), oder einen Test hinzufügen, der `abholen` mit `von_hand_gesetzt` auf einer Arbeitskopie nachspielt.

**K3-3: Die Hand-Zwischentitel sind inkonsistent.**
- `JN`: § 2 und § 5 sind `g1min`, aber `§ 1` hat `['g1','Ordentliche Gerichte.']` direkt hinter `g1min "Erster Abschnitt."`. Dasselbe Muster, nur anders behandelt (`site/gesetze/JN.json`, § 1).
- Außerdem bleiben 33 Warnungen von `pruefen` offen (zum Beispiel MinroG § 197/§ 220, NRWO § 97/§ 100, PrivSchG, SchPflG, B-VG Art. 34/50, MaklerG § 26, ZPO 89). Für ZPO und B-VG ist das alt. Die neuen Gesetze haben die Warnungen weder abgearbeitet noch ausgeschlossen. Wirkung: „B. Bundesrat“ steht im B-VG als eigene oberste Einheit.

**K3-4: Commit-Text weicht ab.**
- efe59861 sagt „53 Zwischentitel in 17 Gesetzen“. Gemessen gegen den Zwischenspeicher: 53 Änderungen, aber in 15 Dateien (AMG, APSG, ASGG, ASchG, AktG, DMSG, EisbKrV 2012, FMedG, GSpG, GewO 1994, JN, JournG, MaklerG, VBG, aerzteg-1998). Zahl der Gesetze im Text korrigieren.

## K4 (Hinweis)

- **Wo die 53 stehen:** nur in den Daten `site/gesetze/<datei>.json` (Typ `g1min` statt `g1`), nicht im Code und nicht im Zwischenspeicher. Der Zwischenspeicher enthält das RIS-Original (dort steht teils schon `g1min`, zum Beispiel AMSG, ASVG, deshalb zählen insgesamt 505 `g1min` in den neuen Dateien).
- **Plausibilität der Stichproben:**
  - AktG § 25 „Gründungsprüfung.“ vor § 26 „Umfang der Gründungsprüfung“: plausibel.
  - ASchG § 4 „Ermittlung und Beurteilung der Gefahren“: plausibel (Zwischentitel im Abschnitt).
  - JN § 2 „Instanzenverhältnis der Gerichte.“, § 5: plausibel.
  - VBG § 57 „Vertragsprofessoren“: plausibel.
  - GSpG § 6 „Bestimmte Lotterien“: plausibel.
  - Alle sind „Typ und Lage, nicht im RIS angesehen“ (Commit-Text). Kein Beleg im PDF, aber alle 53 sind Überschriften ohne Gliederungswort, die vorher auf der obersten Ebene gelandet wären.
- **Daten gegen Zwischenspeicher:** Ich habe alle 356 neuen Dateien (nicht nur 5 bis 8) automatisch mit `.ris-cache/gesetze/` verglichen.
  - Zahl der Bestimmungen (`anzahl` = Länge der Liste `*-liste-2026-12-21.json`) und die Menge der NOR-Nummern: identisch, 0 Abweichungen.
  - Überschriften (`u`) und Gliederung (`g`): identisch bis auf die 53 `g1min`. `pruefen` meldet OK (Zahl gleich `umfang.json`).
  - 2 Dateien mit Eigennamen (`ABGB` und andere 41 alte) haben keine `-liste-2026-12-21.json`, das sind die alten Gesetze.
- **PsychotherapieG § 13** (`stand/PsychotherapieG-10010620.json`): `ausser_kraft: 2024-12-31` ist belegt. `.ris-cache/NOR40161840.txt` enthält „aufgehoben durch BGBl. I Nr. 49/2024 … § 13 25.04.2014 31.12.2024“. Die Liste der geltenden Fassung vom 21. 12. 2026 (`site/gesetze/PsychotherapieG.json`, 8 Dokumente) enthält § 13 nicht (nur §§ 0, 3 bis 9). Folgen für Lean: nur `AustrianLawLean/PsychThG/Berechtigung.lean`, das § 13 als „Vorgängerrecht, nur als Analogie“ zitiert und selbst schreibt (Zeile 48), das alte § 13 Abs 3 habe „bis Ablauf des 31. Dezember 2024“ gegolten. Konsistent, keine Änderung nötig.
- **Alte Unterseiten der fünf Gesetze (ZustG, EPG, UmgrStG, VersG, VGG):** Ein grep über `site/`, `web/src`, `tools/`, `verify/`, `AustrianLawLean/`, `AGENTS.md` auf `gesetze/(zustg|epg|umgrstg|versg|vgg)[/#.]` findet nichts. Keine Weiterleitungen im Diff (Hausregel eingehalten).
- **Namen:**
  - `seitenname` und `dateiname`: ASCII, eindeutig (Test), höchstens 80 Zeichen. Nur ein Name wird gekürzt (`vollzug-von-strafen-…-ueberwachten-ha`). Keine Kollision mit `gruppen`, `sachgebiet`.
  - Doppelte Kürzel: MSchG 1970/1979, UStG 1994/UStG 1994 Anhang und SMG/SMG 1988 haben eigene Kürzel und Seiten (`mschg-1970`, `mschg-1979`, `ustg-1994`, `ustg-1994-anhang`, `smg`, `smg-1988`). In der Sachgebietstabelle läuft die Zuordnung über die Gesetzesnummer, nicht über das Kürzel (`site/build.py:2328`). Die einzige Schwäche steht bei K2-1.
  - Dateinamen in `site/gesetze/`: 41 alte Dateien mit Leerzeichen (`BDG 1979.json`), keine Umlaute. Leerzeichen in Dateinamen sind gewollt (alte Dateien), nicht falsch.
- **Webseiten-Regeln:** Im Diff (`web/src/pages/gesetze/[kurz].astro`, `content.config.ts`) gibt es keine neuen Farben, keine externen Server, keine neuen „Dokumente“-Texte für Leser. „Dokument“ steht nur in Docstrings (RIS-Fachwort) und in der bestehenden Zeile „ein Dokument des RIS“ unter `Bestimmung` (Erklärung des Begriffs). Der Text auf der Seite sagt „Bestimmungen“.
- **`web/src/pages/gesetze/[kurz].astro`:** Die Tabelle bei kleinen Gesetzen nutzt `class="gesetze sortierbar"` und dieselben Komponenten wie die Einheitsseite; `getStaticPaths` nimmt `id` (ASCII-Seitenname). Das Schema `tabelle: reihen.optional()` ist korrekt, `reihen` wird mit den Einheiten geteilt.
- **Größe:**
  - `site/gesetze/` 3,8 MB auf der Platte (3,0 MB Inhalt), keine byte-gleichen Dateien. Größte Datei `ASVG.json` 127 KB.
  - Größte Markdown-Seite aus `gs.baue`: 41,8 KB (`gesetze/eo/dritte-abteilung-zwangsversteigerung.html`). Alle Seiten unter 60 KB, der Test `test_seitengroesse` prüft das. Keine Seite über 100 KB.
  - Seiten gesamt: 2 097 Markdown-Seiten (1 700 Unterseiten). Die Astro-Daten sind pro Gesetz getrennt (ABGB 528 KB, ASVG 340 KB, UGB 263 KB), kein Gesamtproblem. Doppelt sind nur die `ris`-URL je Zeile und Zahlen; für die Zeile steht die Nummer im Link. Kleine Ersparnis möglich (URL aus `nor` ableiten), nicht nötig.
  - Der Build erzeugt 5 146 HTML-Seiten: nicht nachgezählt (kein Astro-Bau).
- **AGENTS.md (Zeile ~319) und `site/gesetze.md`:** Sachlich richtig bis auf die „rund 55“ (K2-2). Die AGENTS-Zeile ist sehr lang (mehrere Regeln in einer Zeile); Vorschlag: den neuen Absatz zu Kürzel, Seitenname, Dateiname und kleinen Gesetzen in einen eigenen Unterpunkt auslagern. In `site/gesetze.md` ist der Satz „bei den Landesgesetzen steht das Kürzel noch ohne Link“ richtig.
- **Kosten von `abholen` ohne Argument:** Der Docstring nennt rund 40 000 Abfragen. Das ist ein Hinweis, dass nie `abholen` ohne `--gesetz` oder `--fehlende` laufen soll; die Hausregel „1 Abfrage/s“ gilt über `hoeflich.py`.

## Gesamturteil

Das Werkzeug ist korrekt: Namen eindeutig und ASCII, doppelte Kürzel sauber getrennt, alle 356 neuen Dateien stimmen mit dem RIS-Zwischenspeicher überein (Zahlen, NOR, Überschriften), keine toten Links auf die entfallenen Unterseiten, keine Weiterleitungen, Tests (42) grün, Mutationen an `seitenname` scheitern. Vor dem Merge bitte nachziehen:
1. K2-1: `MSchG` in `gesetze_kennen` richtig auflösen (plus Test).
2. K2-2: die Schwelle für kleine Gesetze an Haralds Vorgabe angleichen oder den Text in AGENTS.md und `site/gesetze.md` ehrlich ändern (UStG 1994 mit 44 Bestimmungen hat 4 Unterseiten, PStG-DV 2013 mit 81 keine).
3. K3-4: Zahl im Commit-Text (15 statt 17) bei Gelegenheit.
Der Rest sind Hinweise.

## Behebung und Gate

* K2-1 und K2-2 sind mit f2ff18af behoben (Zuordnung von MSchG über Ordnername bzw. Gesetzesnummer, sonst Fehler; Regel für kleine Gesetze).
* Gate am 21. 12. 2026 auf 63f76eaf: alle 19 Prüfungen grün. 18 liefen in einem Durchgang, der danach am Zeitlimit abbrach; die Negativkontrollen (31, alle abgelehnt) wurden auf demselben Stand allein nachgeholt.
