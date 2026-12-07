# Review vom 7. Dezember 2026: Paper „Vergessene Übergangsregel oder eingebaute Formel?“ (`paper/vignette/vergessene-uebergangsregel.tex`)

Geprüft: das ganze Paper (Entwurf aus Commit `40a2bb3`, im Auftrag noch `285ab4e`) nach AGENTS.md 4.11 und 4.12 gegen `AustrianLawLean/BStMG/Vignette.lean`, `reviews/2026-12-07-ap105.md`, die Quellen (RIS,
Mautordnung Version 89 im Original, parlament.gv.at, VfGH und OGH im Volltext). Die Funde sind in der `.tex`-Datei, in `paper/vignette/README.md` und im Kommentarentwurf `paket/tmp-AP105/issue78-kommentar.md` eingearbeitet.

## Bestätigt ohne Fund

* **Rechtsangaben und Daten:** § 11 Abs 1 und 2 (Satz 2 wörtlich), § 12 Abs 5 letzter Satz, § 12 Abs 3 in der Fassung vom 1. 6. 2023 (`NOR40180768`), § 33 Abs 18 Z 9 („ist zuzulassen“), § 33 Abs 19, Art 18 Abs 2 B-VG:
  Wortlaut stimmt mit dem RIS überein; die Dokumentnummern der Fußnoten stehen im RIS. Vignettenpreisverordnung 2025: § 6 Abs 1 (Inkrafttreten mit Ablauf des Tages der Kundmachung), § 6 Abs 2 und 3; „seit
  23. 10. 2025 in Kraft“ stimmt mit der RIS-Fassungsliste. Tabelle 1: acht Verordnungen 2017 bis 2025 nachgezählt (BGBl. II Nr. 251/2017, 225/2018, 244/2019, 410/2020, 387/2021, 405/2022, 307/2024, 225/2025; keine für
  2023), Stellen und Formeln stimmen, Unterschied „zur Straßenbenützung“ (bis 2024) und „zur Benützung der Mautstrecken“ (2025) stimmt.
* **Rechenbeispiele:** Zweimonatsvignette ab 2. 10. 2025 gilt bis Ablauf des 2. 12. 2025; Jahresvignette 2025 vom 1. 12. 2024 bis 31. 1. 2026; Zweimonatsvignette ab 15. 11. 2025 bis 15. 1. 2026; § 6 Abs 3 der
  Verordnung 2025 hebt die von 2024 mit Ablauf des 30. 11. 2025 auf; Jahresvignetten 2025, 2026 und 2027 berechtigen alle im Jahr 2026 (mit Scratch-Rechnung in Lean nachgezählt).
* **Materialien:** Zitate aus den ErläutRV (Z 6, „Übergang zu einer Entrichtung … unter Entfall der Klebevignette“) und dem Vorblatt („Vollständiger Umstieg auf die digitale Vignette ab dem Vignettenjahr 2027“) stimmen
  wörtlich, die URLs (`fname_1714896.pdf`, `imfname_1714898.pdf`) liefern die genannten Dokumente; Nationalrat 20. 11. 2025, Bundesrat 4. 12. 2025 ohne Einspruch laut Gegenstandsseite 227; Ausschussbericht 288
  d.B. ohne Änderung.
* **Mautordnung:** Die Zitate aus Punkt 1.5.1 bis 1.5.3 und 2.1, Version 89 (GZ 325.009/1-I/K2-2003, zuletzt 2026-0.937.324, „Gültig mit 1.12.2026“), stimmen wörtlich mit dem PDF überein (`pdftotext` der Datei vom 27. 11. 2026).
* **Lean-Auszüge:** Auszug 1 (`LesartAb`, `erfasst`, `klebevignetteZulaessig`) und Auszug 2 (`lesarten_weichen_ab_gdw`, `bruecke_zwei_preise`) stimmen mit der Datei überein (Kommentare und `deriving` weggelassen, wie in der
  Bildunterschrift gesagt). Alle genannten Satznamen existieren (`erfasst_wortlaut_iff`, `lesarten_gleich_sonst`, `wortlaut_strenger`, `mautordnung_punkt_1_5`, `bruecke_beispiele`, `rueckwirkung_woertlich`).
* **Zahlen über die Bibliothek:** Keine handgezählte Zahl (Module, Sätze, Zeilen) im Text; `tools/paper_zahlen.py --pruefen` meldet OK (die Datei `paper/zahlen.tex` gehört dem Hauptbericht, das Vignetten-Paper nutzt sie nicht).
* **Recount „alle Verordnungen 2017 bis 2025“:** Die Aussage „jede Vignettenpreisverordnung, die das RIS für die Jahre 2017 bis 2025 zeigt“ stimmt (acht, über `ris.py gesetz "Vignettenpreisverordnung"` mit `--datum` 2018 bis 2025).
* **Keine Namen von Privatpersonen** (4.12): nur die Autoren und Behördenbezeichnungen. **Haftungshinweis:** „Inoffizielle Untersuchung, keine Rechtsauskunft“ im Kopf und im Schlussabsatz.
* **Autorenzeile und KI-Abschnitt** wie in den anderen Papers (Harald Schilly; Claude (Opus 5.5) mit Fußnote auf Abschnitt „Einsatz von KI“).
* **These und Ergebnis ehrlich:** Der Text nennt das Ergebnis „gemischt“, führt „Was die Beobachtungen nicht tragen“ (Gegenstand Entrichtung statt Preis, Gültigkeit gegen Berechtigung, Formel für Jahresvignette erst seit der Verordnung
  2025) und „Was offen bleibt“. Es wird nirgends behauptet, die Frage sei entschieden.
* **Build:** `latexmk -pdf` baut ohne Fehler und ohne Overfull-Boxen, 6 Seiten, keine `undefined`-Verweise; zwei Underfull-Warnungen in langen URL-Fußnoten (§ 14 BStMG, OTS-Link), kosmetisch. `paper/vignette/*.pdf` und die
  Build-Dateien bleiben unversioniert (`paper/.gitignore`).

---

## Funde

### Klasse 2: Direkte sachliche Widersprüche

1. **Rechtsnatur der Mautordnung veraltet (Abschnitt „Mautordnung und ASFINAG“, Absatz „Rechtsnatur“; Abschnitt „Was offen bleibt“, Punkt „Mautordnung und Gesetz“; Abstract).**
   Das Paper schrieb: Der VwGH habe die Mautordnung als Durchführungsverordnung eingeordnet, „der OGH ebenso“ (RS0124049); „Eine Verordnung erlässt eine Verwaltungsbehörde auf Grund der Gesetze“. Seit VfGH 24. 6. 2025,
   V 3/2025 ua (Rz 62: „nicht als Verordnung, sondern als Rechtsakt des Privatrechts konzipiert“; Rz 58, 60, 61) und OGH 12. 8. 2025, 8 Ob 102/25w (Rz 15: Allgemeine Geschäftsbedingungen; RS0124049 „gegenteilig“) ist das nicht
   mehr haltbar; der VwGH hat nach dem 24. 6. 2025 nichts dazu entschieden (RIS 7. 12. 2026). Die Entscheidungen betreffen die Blaulicht-Ausnahme, nicht Punkt 1.5. Zudem steht Punkt 1.5 in Teil A I, den die ASFINAG
   festlegt und der Bundesminister nur genehmigt (Präambel Punkt 3, § 14 Abs 1 und 2 BStMG); nur Teil A II ist vom Bundesminister erlassen. **Erledigt:** Absatz neu geschrieben (beide Linien mit Fußnoten: VwGH Ra 2020/06/0156
   Rechtssatz 4 samt „unmittelbar verbindliche Regelungen“, VfGH Rz 62, 58, 60, 61, OGH Rz 15, RS0124049 T3, RIS-Abfrage), danach „Für Punkt 1.5 folgt daraus nur, dass sein Gewicht … offen ist“; Aufzählungspunkt „Mautordnung und
   Gesetz“ und Abstract nennen die verschiedenen Beurteilungen.
2. **„Seit 2017“ (Abstract) / „jede Vignettenpreisverordnung“.** Die Formel „ab dem 1. Dezember X … zur Straßenbenützung berechtigen“ steht schon in den Verordnungen für 2013 bis 2016 (BGBl. II Nr. 171/2013, 263/2014, 223/2015,
   264/2016, je § 4 Abs 2; die Jahresvignette dort „im Jahr X+1 zur Straßenbenützung berechtigen“). „Seit 2017“ war nur der Beginn der Tabelle, nicht der Beginn der Formel. **Erledigt:** Abstract „seit mindestens 2013“;
   Fußnote nennt die vier Verordnungen (ältere nicht gelesen).
3. **Datumszeile und KI-Abschnitt (`\date{Entwurf, …}`; „Ein Review … steht noch aus“).** Nach dem Review nicht mehr wahr. **Erledigt:** „Version 1.0, 7. Dezember 2026“ (wie die anderen Papers) und ein Satz zum Review samt dem
   Hinweis, dass der Entwurf die Rechtsnatur nach der Rechtslage vor 2025 beschrieben hatte (ehrlich, nicht versteckt). Ob Version 1.0 so bleibt, entscheidet Harald (Tag).

### Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

4. **Materialien einseitig.** Die Parlamentskorrespondenz Nr. 1006 (6. 11. 2025: das duale System solle „mit 1. Dezember 2026 nicht mehr weitergeführt“ werden) und Nr. 1046 (20. 11. 2025: Klebevignetten würden „mit 1. Dezember 2026
   endgültig durch die ‚digitale Vignette‘ ersetzt“) fehlten; sie sprechen eher für das Ende zum Stichtag, sind aber Pressemitteilungen, keine Materialien im engeren Sinn, und sagen zur Jahresvignette 2026 nichts. **Erledigt:**
   Satz mit Fußnote (beide Lesarten genannt: Ende zum Stichtag oder Ende des Verkaufs).
5. **Eintagesvignette: Lesart des Satzbaus nicht offengelegt.** Der Relativsatz „die ab dem 1. Dezember 2026 … berechtigen“ kann sich grammatisch auch auf die Eintagesvignette beziehen; das Modell (und das Paper) behandeln sie als
   immer digital (Punkt 1.5.4, Erläuterungen „alle Vignettentypen“). **Erledigt:** Satz im Abschnitt „Die zwei Lesarten in Lean“ (Lesart, nicht entschieden; die Gegenlesart ließe die Eintagesvignette vom 30. 11. 2026 als Klebevignette zu).
6. **„Dass die wörtliche Lesart genau den Wortlaut wiedergibt, ist ein Satz“.** Der Satz `erfasst_wortlaut_iff` zeigt nur: Die Funktion `erfasst .wortlaut` ist genau die Aussage „an einem Tag ab dem Stichtag berechtigt“; ob das der Wortlaut
   ist, ist die Lesart. **Erledigt:** umformuliert („erfasst genau die Vignetten, die an einem Tag ab dem 1. Dezember 2026 berechtigen“).
7. **„Preis, der am Erwerb hängt“.** Nicht belegt; belegt ist nur, dass der Preis beim Kauf zu zahlen ist. **Erledigt:** „der beim Kauf zu zahlen ist“.

### Klasse 4: Kleinere Unschärfen

* „(Stand 27. 11. 2026)“ bei der Mautordnung war missverständlich (es ist das Datum der PDF-Datei; der Text sagt „Gültig mit 1.12.2026“). **Erledigt:** „Datei vom 27. 11. 2026“.
* `paper/vignette/README.md` sagte „Entwurf, noch ohne Review“. **Erledigt.** Kopfkommentar der `.tex` nennt die beiden Reviews.
* Die RIS-Abfrage zu § 11 (24 VwGH-Rechtssätze) ist nur mit „Abfragen am 7. 12. 2026“ belegt; der Satz stimmt (alle 24 gelesen, siehe `reviews/2026-12-07-ap105.md`).

## Eingearbeitet

* `paper/vignette/vergessene-uebergangsregel.tex`: Abstract, Abschnitt „Gesetz und Materialien“ (Parlamentskorrespondenz), Abschnitt „Die Formel in den Preisnormen“ (2013 bis 2016, „beim Kauf“), Abschnitt „Mautordnung und ASFINAG“ (Rechtsnatur neu), Abschnitt „Die zwei Lesarten in Lean“ (Formulierung, Eintagesvignette), „Was offen bleibt“, KI-Abschnitt, Datumszeile, Kopfkommentar.
* `paper/vignette/README.md`.
* `paket/tmp-AP105/issue78-kommentar.md` (nicht gepostet; `<HASH>` bleibt): Berichtigung des früheren Kommentars zur Rechtsnatur, „seit mindestens 2013“, Parlamentskorrespondenz, Verweis auf die Reviews.
* Bau: `latexmk -pdf` ohne Warnungen außer den zwei Underfull-Boxen in Fußnoten; `tools/paper_zahlen.py --pruefen` OK.

## Issues

Keine neuen Issues. Die offene Frage ist Issue 78; der Kommentarentwurf berichtigt die Rechtsnatur der Mautordnung (siehe `reviews/2026-12-07-ap105.md`, Abschnitt Issues).

## Urteil

Nach den Änderungen ist das Paper aus Sicht des Reviews tag-reif (Tag `vignette-v1.0`), mit zwei Entscheidungen für Harald: (a) Der bereits gepostete Kommentar zu Issue 78 und Haralds Entscheidung vom 7. 12. 2026 beruhen auf der überholten
Rechtsnatur (VwGH 2022); soll der Kommentar berichtigt werden (Entwurf liegt bereit), bevor das Paper erscheint? (b) Version „1.0“ und Tag.

Inoffiziell, keine Rechtsauskunft.
