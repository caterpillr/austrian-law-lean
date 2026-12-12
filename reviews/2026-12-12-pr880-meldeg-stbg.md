# Semantisches Review vom 12. Dezember 2026: PR #880 (caterpillr), MeldeG §§ 1 bis 5 (Ausnahmen von der Meldepflicht, Beherbergung, Hauptwohnsitz) und StbG § 10 Abs 5 Satz 4 bis 6 (Lebensunterhalt)

Dritte, unabhängige Prüfung nach `AGENTS.md` (Abschnitt 3, 3.2 Wertungen und Kernlogik, 4.8 Spannungen) und
`.agents/skills/semantische-pruefung/SKILL.md`; Muster in Gliederung und Strenge: `reviews/2026-12-12-pr879-verkehr.md` und `reviews/2026-12-11-pr863-bbg.md`.
Die vier mitgebrachten Berichte (`reviews/2026-12-10-meldeg-ausnahmen-hauptwohnsitz.md`, `reviews/2026-12-11-stbg-lebensunterhalt-abs5.md`,
`reviews/2026-12-12-meldeg-ausnahmen-hauptwohnsitz-pr.md`, `reviews/2026-12-12-stbg-lebensunterhalt-abs5-pr.md`) habe ich erst nach der eigenen Prüfung gegengelesen.
Gegenstand: Branch `pr880` (main eingemergt), `git diff main` ohne Berichte: `MeldeG/Meldepflicht.lean` (1 192 Zeilen), `StbG/Lebensunterhalt.lean` (920),
`Fragen/Meldepflicht.lean` (neu, 6 Fragen), `Fragen/Staatsbuergerschaft.lean` (neu, 5 Fragen), `Faelle/Einbuergerung.lean`, `AustrianLawLean.lean` (zwei Importe),
`CORRECTIONS.md` (eine Zeile), `site/befunde.md` (zwei Befunde), `site/module.md` (zwei Zeilen), `site/build.py` (nur `FRAGEN_GRUPPE`, harmlos), `stand.json` (drei Normen neu:
MeldeG § 2 und § 5, ASVG § 292). Nichts in `.github/`, `tools/`, `verify/`, `paper/`; keine neuen Abhängigkeiten oder Netzzugriffe.

Im Arbeitsbaum geändert (Einzelheiten unter „Hinweise für den Hauptagenten“): zwölf neue `example` (vier in `MeldeG/Meldepflicht.lean`, acht in `StbG/Lebensunterhalt.lean`) für 16 überlebende und 18 nur von einem allgemeinen
Beweis (nicht von einem Beispiel) gefangene Mutanten, Prosa in zwei Befunden von `site/befunde.md`. **Keine bestehende Definition geändert.** Keine git- oder gh-Schreibaktion.

## Gesamturteil: mergen: ja (mit den Ergänzungen im Arbeitsbaum)

**Rechtslage, Zahlen und Zitate stimmen.** Alle Normzitate (§ 1 Abs 3, 4, 7, 8; § 2 Abs 1 bis 3; § 3 Abs 1, 3; § 4 Abs 1; § 5 Abs 1 bis 3; § 11 Abs 4; § 22 Abs 1 MeldeG; § 10 Abs 1 Z 7, 1b, 5 StbG;
§ 292 Abs 3 und Anm. 1, § 293 Anm. 2 ASVG) stehen wörtlich im RIS-Text vom 12. 12. 2026 (`tools/zitate.py`: alle Gesetzeszitate gefunden; gemeldet werden nur Zitate aus Urteilen und
Materialien, die das Werkzeug nicht prüft). Die Rechtssätze habe ich einzeln im RIS gegen den Wortlaut gelegt (Liste unten). Die Rechenkerne beider Module habe ich in Python unabhängig
nachgebaut und mit Lean verglichen: **keine Abweichung** in 88 200 + 6 480 + 439 Meldepflicht-, Frist- und Wohnsitz-Fällenn und in 3 000 + 3 600 Lebensunterhalt-Fällen.
Kernlogik 3.2: keine neue Voreinstellung, Ratchet 1 477 unverändert. Mutationstest: 197 Mutanten (109 MeldeG, 88 StbG), 16 Lücken in Beispielen gefunden und geschlossen (dazu 18 nur vom Beweis gefangene Mutanten), am Ende alle getötet.

Zwei Dinge sind keine Fehler, aber Entscheidungen für Harald (Klasse 3, Issue-Kandidaten unten): die Antwort `gesichert` bei der Spannung „durchgehend“ (ohne Offen-Ausgang, anders als bei Satz 6)
und die „Ja“-Antwort in `Fragen/Staatsbuergerschaft.lean` (`frage_schwankendes_einkommen`) dazu.

## Werkzeuge und Quellen

* `python3 tools/ris.py "Meldegesetz 1991" § 1`, `§ 2`, `§ 3`, `§ 4`, `§ 5`, `§ 11`, `§ 22` (Fassung 12. 12. 2026); `ris.py "Exekutionsordnung" § 291a`; `python3 tools/zitate.py` für beide Module.
* Rechtsprechung (`ris.py judikatur`, je Abfrage Norm plus Suchwort, `--gericht Vwgh --text`): `"MeldeG §2 Abs3"` (5 Treffer), `"MeldeG 1991 §2 Abs2"`, `"StbG 1985 §10 Abs5"` mit den Suchworten
  „vollen freien Station“, „einkommensstärksten“, „kumulativ Ausgleichszulagenrichtsätzen“, „durchgehend Sozialhilfeleistungen“ (7 Treffer), „Haushaltsrichtsatz“, „Pensionsalters“, „späteren Rückzahlung“,
  „wiederkehrender Natur“, „Durchrechnung Kalenderjahr“, „bestehendes Vermögen an sich“, „Es reicht allein ein über dem Durchschnitt“, „in jedem Monat Richtsatz“, „einzelnen Monaten Richtsatz unterschritten“ (je 0 Treffer).
  Jedes wörtliche Zitat des Kopfs habe ich mit einem kleinen Skript (Normalisierung von Leerzeichen und Anführungszeichen) gegen den Rechtssatztext gelegt: alle gefunden.
* Eigener Nachbau: Python (`datetime`, `Fraction`) gegen Lean-`#eval` (Dateien im Scratchpad, nicht im Repo): `meldepflicht` für alle 3 Arten × 7 Personengruppen × 3 Wertungen × 2 (anderswo gemeldet) an 700 Tagesdaten
  (sieben Beginne um Monatsenden, Schaltjahr und Jahreswechsel, je 0 bis 99 Tage Dauer); `mitUnterbrechung` (2 160 Eingaben × 3 Wertungen „aufgegeben“); `anmeldung`, `abmeldungRechtzeitig`, `umzugErfuellt`, `gastAnmeldung`,
  `reisegruppeAusgenommen`, `langzeitgast`, `langzeitgastFrist` (66 Fälle), `hauptwohnsitz` für alle Listen bis Länge 3 aus fünf Wohnsitzen; `pruefen`, `zeitraumZulaessig`, `erreichtA`, `erreichtB`, `schwelleErreichtMit`,
  `jederMonatErreicht`, `schwelleErreicht` für 3 000 pseudozufällige Eingaben (Zeitraum teils unzulässig, Kinderbetreuungsgeld, Sozialhilfe, alle drei Wertungen, `f` aus {0, 38 643, 37 627, 10 000}), `mindesteinkommen`
  gegen die exakte Bruchrechnung für 3 600 Fälle.

## Die Prüfaufträge

### (1) Rechtslage

**MeldeG.**
* `istWohnung`, `hoechstensDreiTage`, `meldepflicht` setzen § 1 Abs 4 und § 2 Abs 1 bis 3 richtig um: Ausnahmen des Abs 2 unabhängig von einer anderen Meldung (Z 1 nur in Wohnungen, Z 3 nur in Wohnungen, Z 2 und 4 überall),
  Ausnahmen des Abs 3 nur bei „schon anderswo gemeldet“ (Z 1 nur Wohnung). Der Nachbau mit derselben Rangfolge der Ausnahmegründe ergibt in allen 88 200 Eingaben dasselbe.
* Zählung der Fristen ist als Lesart ausgewiesen (Annahme 3): „nicht länger als drei Tage“ = bis zu drei Tage nach dem Tag der Unterkunftnahme, „zwei Monate“ = bis zum durch seine Zahl entsprechenden Tag, am Monatsende
  geklemmt (AVG § 32 Abs 2 sinngemäß). Beidseitig geprüft: 5. bis 8. März ja, bis 9. März nein; 1. März bis 1. Mai ja, bis 2. Mai nein; 31. 12. bis 28. 2. ja, bis 1. 3. nein; Hotel 24 Stunden (1 440 Minuten ja, 1 441 nein);
  Langzeitgast: 1. 5. nein, 2. 5. ja, fällig 4. 5., der 5. 5. verspätet; Reisegruppe 8/7 Gäste, 14/15 Tage.
* § 5 Abs 2 („spätestens am dritten Tag nach Ablauf der zwei Monate“): `langzeitgastFrist` = `plusMonate 2` + 3 Tage, für alle Beginne gleich dem Nachbau (z. B. 31. 1. → 31. 3. + 3 = 3. 4.). Die Aussage `wohnung_ohne_nachfrist`
  ist eine Rechnung (der Tag des § 5 Abs 2 liegt für jedes gültige Datum nach dem letzten Tag des § 3 Abs 1), ehrlich als „Lesart“ und „Rechnung“ ausgewiesen; sie sagt nicht, dass das Gesetz für Wohnungen keine Nachfrist kennt.
* § 22 Abs 1: 726 und 2 180 Euro stimmen mit dem RIS-Text. § 11 Abs 4: ein Monat stimmt.
* § 1 Abs 7: `hauptwohnsitz` gleich dem Nachbau für alle 156 Listen (auch Naheverhältnis 0, Gleichstand, Wohnsitz ohne Mittelpunkt mit hohem Wert).
* **VwGH 98/02/0449** (Rechtssatz X01): Wortlaut stimmt („JEWEILS VOR ERREICHEN DER ZWEIMONATSFRIST“, „für sich allein … nicht als Aufgabe der Unterkunft gewertet“, „Entfernung der persönlichen Gegenstände des täglichen Gebrauches“, „gänzlich gelöst“).
  Dass daraus ein einziger Aufenthalt vom ersten Beginn bis zum letzten Ende folgt, steht nicht im Rechtssatz; der Kopf, `mitUnterbrechung` und `Fragen/Meldepflicht.lean` kennzeichnen das als Lesart des Modells und lassen die Aufgabe als Wertung
  offen. Der Rechtssatz sagt auch nicht, wie lang die Abwesenheit sein darf (so im Kopf vermerkt). Richtig eingeordnet. 2002/05/0929 X02 und 2001/10/0209 X02: Wortlaut stimmt, die Einordnung („Reklamationsverfahren, nicht modelliert“; „Hauptwohnsitz hängt
  nicht von der Meldung ab“) ist richtig. 94/08/0188 X01 (ergangen zu § 27 AlVG, Normen MeldeG 1991 § 2 Abs 2 Z 1) und Ro 2016/01/0011 (Inhaftierte, Abs 2 Z 4) stimmen als Quelle.

**StbG.**
* § 10 Abs 5 Satz 4 bis 6 wörtlich RIS. Satz 4: „einmalig ein Betrag bis zu der in § 292 Abs. 3 ASVG festgelegten Höhe unberücksichtigt“; Anm. 1 zu § 292 ASVG (376,27 Euro für 2025, 386,43 Euro für 2026) stimmt, ebenso die Richtsätze
  1 217,96 / 1 273,99 / 1 308,39 Euro (Summe 380 034 Cent, Durchschnitt 126 678 Cent, durch drei teilbar, das „Aufrunden“ in `mindesteinkommen` zeigt sich daher in den Beispielen nicht, siehe Mutanten S32 und S33).
* Satz 4 als „je Monat einmal“ ist Lesart (Annahme 5, in Kopf, Befund, `Fragen` und `Faelle` genannt); VwGH Ra 2021/01/0338 und Ra 2023/01/0208 stützen die Richtung („schmälert … die in Abzug zu bringenden regelmäßigen Aufwendungen“). Zahlen nachgerechnet:
  Schwelle 126 678 Cent; 600 Euro Miete → 148 035 (ohne Satz 4: 186 678); 386,43 Euro Miete → 126 678, 386,44 → 126 679; „1 500 Euro bei 600 Euro Miete reichen nur mit Satz 4“ (36 × 150 000 − 36 × 21 357 = 4 631 148 ≥ 4 560 408).
* Satz 5: `anrechenbarerUnterhalt` nimmt den pfändbaren Teil (`EO.Existenzminimum.pfaendbar`). Das ist richtig gelesen: § 291a EO ist überschrieben „Unpfändbarer Freibetrag („Existenzminimum“)“ und umfasst Grundbeträge und Steigerungsbeträge (Abs 1 bis 3);
  der „übersteigende Einkommensteil“ ist die Berechnungsgrundlage über diesem Freibetrag. `n` zählt den Fremden mit („für jede Person, der der Verpflichtete gesetzlichen Unterhalt gewährt“); Annahme 6 nennt es.
* Satz 6: Lesarten A und B sind vollständig gekennzeichnet (Annahme 7). Das Ergebnis `offenLesartSatz6` trägt `pruefen` dann, wenn A, nicht aber B erfüllt ist; Nachbau stimmt (4 solche von 3 000 Zufallsfällen, dazu die festen Beispiele).
  Die Aussage der Materialien („Entscheidungszeitpunkt“ statt „Antragszeitpunkt“ im Gesetz) habe ich nicht gegen die Regierungsvorlage 2303 BlgNR 24. GP gelesen (nicht im RIS, hier kein Zugriff); sie wird vom Kopf nur als Hinweis geführt und trägt keinen Satz.
* **„Durchgehend“ (Spannung).** Siehe eigener Abschnitt unten (Klasse 3, a).
* Rechtsprechung: alle wörtlichen Zitate des Kopfs stehen in den Rechtssätzen (Ra 2021/01/0338 L09, Ra 2017/01/0127 L03, Ra 2019/01/0085 L04 und L03, Ra 2021/01/0261 L04, Ro 2020/01/0003 J06 und J02, Ra 2019/01/0138 L03 und L04,
  Ra 2017/01/0013 L04, 2006/01/0888 X02, 2010/01/0001, 2010/01/0057, 2008/01/0494, Ro 2017/01/0003 J03 und J04, Ra 2019/01/0004 L05 und L06, Ra 2025/01/0149 L03); „Rechtssätze 2018 bis 2022“ stimmt (6 gleichlautende Rechtssätze:
  Ra 2017/01/0013, Ra 2019/01/0085, Ro 2019/01/0010, Ra 2020/01/0289, Ra 2019/01/0138, Ro 2020/01/0003; dazu der ältere 2006/01/0888, also die „sieben Treffer“ des Kopfs).
* **CORRECTIONS-Zeile des PR:** stimmt. Mit 650 Euro Aufwendungen und Satz 4 reicht auch der Zeitraum mit dem Arbeitslosengeld (Summe 4 891 148 ≥ 4 560 408 Cent), ohne Satz 4 nicht (3 500 000); der Satz „ändere keines der Ergebnisse (die Lücke beträgt über 10 000 Euro)“
  war falsch, denn Satz 4 hebt die Summe um 36 × 386,43 = 13 911 Euro. Mit 950 Euro Aufwendungen (Miete 820 Euro) gilt die ursprüngliche Aussage wieder (regulär mit Satz 4 ja, ohne nein; Lücken-Zeitraum nein; Ersatzzeitraum ja). Eine reine Anpassung des fiktiven Sachverhalts
  (kein Praxisfall, deshalb gilt Punkt 12 der Arbeitsregeln nicht); die Zeile sagt das offen („damit seine Aussage … wieder gilt“). Format wie die Nachbarzeilen. Die Zeile steht zwischen den Zeilen vom 11. 12., die Tabelle ist aber schon bisher nicht streng nach Datum sortiert.

### (2) Mathematik der Sätze

* `laenger_bleibt_pflicht`, `frueher_bleibt_pflicht`, `pflicht_mono` (Beweis über alle Fälle), `abs3_nur_mit_anderer_meldung`, `ohne_andere_meldung_drei_tage` (Wohnung, allgemein, nicht anderswo gemeldet: zu melden genau ab dem vierten Tag),
  `fahrzeug_wie_istWohnung`, `keiner_iff`, `eindeutig_ueberwiegt`, `ohne_mittelpunkt_egal`, `unterbrechung_hilft_nicht`, `nach_24_stunden_verspaetet`, `rechtzeitig_nur_unverzueglich`: Aussage und Voraussetzungen stimmen mit Docstring und Name; keine leere
  oder triviale Aussage. `wohnung_ohne_nachfrist` ist eine echte Aussage über alle gültigen Daten ab 2000 (braucht `plusMonate`-Monotonie), aber nur eine Rechnung (im Docstring so benannt); `reiseleiter_meldet_sich` entfaltet die Definition (ausgewiesen).
* StbG: `hoehere_aufwendungen_nie_besser`, `satz4_hilft_nur` (mit Satz 4 mindestens so günstig), `aufwendungen_bis_f_zaehlen_nicht`, `ueber_f_cent_fuer_cent`, `gleichmaessig_genau` (für alle Werte; Nachbau mit exakter Bruchrechnung bestätigt),
  `jeder_monat_dann_durchschnitt`, `lesartB_dann_lesartA`, `kbg_schadet_nie`, `gesichert_nur_wenn_beide_lesarten`, `pruefen_kbg_schadet_nie`, `pruefen_monoton`: richtig gerichtet und erfüllbar (jeder Ausgang von `pruefen` wird in `pruefen_ausgaenge` erreicht;
  `offenLesartSatz6` hat feste Beispiele und kommt in 4 von 3 000 Zufallsfällen vor).
* Docstring ↔ Satz: `kbg_lesarten` (A erfüllt, B nicht, ohne KBG keine, Monate 7 bis 9 wirken nicht), `miete600_genau`, `miete_bis_freie_station_genau`, `zwei_monate_grenze`, `drei_tage_grenze`, `langzeitgast_grenze`, `reisegruppe_grenzen` rechnen genau, was die Docstrings sagen.
  `monateKbgGemischt` und die anderen Beispielzeiträume stimmen mit ihren Beschreibungen (nachgerechnet: 3 000 Euro in Monat 1, 0 in Monat 2, 1 230 Euro sonst; A: 13 826 034 ≥ 13 681 224; B: Durchschnitt aller Monate 1 245,00 Euro < 1 266,78 Euro).
* Offen-Ausgänge: `meldepflicht_monoton_exakt`, `gastAnmeldung_monoton_exakt`, `mitUnterbrechung_monoton`, `pruefen_monoton` (mit der ausdrücklichen Aussage, dass `offenLesartSatz6` nicht exakt ist) und die Instanzen `Verfeinerbar` sind richtig.
  Feststehendes schlägt Offenes: `meldepflicht` wertet Tatbestandsausschlüsse und Ausnahmen vor der Wertung „unentgeltlich“ aus (Abs 2 vor Abs 3 Z 1; Pflegling, Heim, Gemeinschaftsunterkunft vor Z 1); in `pruefen` steht `gesichert` vor `unverschuldet` vor `offenLesartSatz6` vor `offenAbs1b`.

### (3) Kernlogik-Regeln (3.2)

* **`python3 verify/kernlogik.py`:** 1 477 Bool-Voreinstellungen (Bestand 1 477), 0 harte Verstöße, 1 Warnung (`KMG/Prospektverfahren.lean`, nicht aus diesem PR). Der Ratchet steigt nicht.
* **Neue Strukturen ohne Voreinstellung:** `Aufnahme` (`unentgeltlich : Wertung`, `anderswoGemeldet : Bool` Tatsache, kein Default), `Reisegruppe`, `Monat`, `Richtsaetze`, `Umzug`; `pruefen` nimmt `ohneSozialhilfe : Bool` (Tatsache) und `unverschuldet : Wertung` als Parameter ohne Default.
  `Wohnsitz.mittelpunkt : Bool` ist Bestand und im Docstring von `keiner_iff` als solcher ausgewiesen.
* **Keine Projektion einer Wertung auf `Bool`:** `meldepflicht`, `gastAnmeldung`, `mitUnterbrechung` und `pruefen` haben dreiwertige Ergebnistypen. Einzige Projektion: `lebensunterhalt` in `Faelle/Einbuergerung.lean`
  (`pruefen … == .gesichert`) mit ausdrücklichem Docstring, dass die Offen-Ausgänge mit den Eingaben des Falls unerreichbar sind; `StbG.Verleihung.pruefe` nimmt das Ergebnis als `Bool`. Das ist vertretbar, aber eine stille Projektion für andere Aufrufer: Hinweis, kein Fund.
* **Tat- und Rechtsfrage getrennt:** „unentgeltlich“, „unverzüglich“, „aufgegeben“, „familiärer Verbund“, „unverschuldet“ sind `Wertung`; Tage, Sammelliste, Sozialhilfe sind Tatsachen.
* **Offen-Ausgänge:** `Meldepflicht.offen` führt zwei Ursachen zusammen (offene Wertung; Grenze des Modells bei verschiedenen Angaben der Abschnitte), im Docstring des Konstruktors getrennt benannt. Nie „erlaubt/wirksam/Anspruch“: `offen` ist weder Ausnahme noch Pflicht.
* **Lesarten gekennzeichnet:** MeldeG Annahmen 1 bis 7 (Zählung, `Naheverhältnis`, Gruppen schließen einander aus, Tage ab 2000), StbG Annahmen 1 bis 7 (Zeitraum, Richtsätze 2024 bis 2026, Satz 4 je Monat und `f` für alle Monate, Satz 5, Satz 6 A und B,
  `ohneSozialhilfe` für den ganzen Zeitraum). Beschriftung genügt.
* **Fragen:** elf Fragen, jede Antwort beginnt mit Ja, Nein oder Offen, die Beispiele rechnen (alle `decide`); siehe Klasse 3 (a) zur „Ja“-Antwort bei schwankendem Einkommen.

## Funde

### Klasse 1 und 2

Keine. Weder eine Zahl, Frist, Grenze noch ein Zitat ist falsch; kein Satz sagt etwas anderes als sein Docstring; keine Offen-Ausgabe wird als „erlaubt“, „gesichert“ oder „Anspruch“ gelesen.

### Klasse 3

**(a) „Durchgehend“: Der Rechtssatz sagt wörtlich etwas Strengeres, als das Modell rechnet, und das Modell hat dafür keinen Offen-Ausgang (Entscheidung, kein Fehler).**
Die sechs gleichlautenden Rechtssätze (Ra 2017/01/0013 RS 4 und fünf Folgeentscheidungen bis Ro 2020/01/0003, 2018 bis 2022) lauten wörtlich: „… hinreichend gesichert, wenn in der geltend gemachten Zeit der letzten sechs Jahre vor Antragstellung sein Einkommen
**durchgehend** dem Durchschnitt der Richtsätze des § 293 ASVG der letzten drei Jahre vor Antragstellung erreicht hat, ohne dass dabei Sozialhilfeleistungen der Gebietskörperschaften in Anspruch genommen wurden.“ Grammatisch gehört „durchgehend“ zu „sein Einkommen … erreicht hat“
(also: jeder Monat), nicht zum Sozialhilfebezug; die Lesart des Moduls („nur Zeitraum ohne Sozialhilfe“) ist die weniger naheliegende, aber vertretbare: Das Gesetz sagt „im Durchschnitt von 36 Monaten“, Ra 2017/01/0127 (das der Rechtssatz selbst zitiert, Rn. 9)
spricht von den „einkommensstärksten“ Monaten „für die Ermittlung des durchschnittlichen Einkommens“, und die frühere Formel (2006/01/0888) stand neben einer zugelassenen Durchrechnung (2010/01/0001). Ich habe zwei weitere Suchen gemacht („in jedem Monat Richtsatz“,
„einzelnen Monaten Richtsatz unterschritten“: je 0 Treffer) und keine Entscheidung nach 2013 gefunden, die trotz erreichten Durchschnitts auf einzelne Monate abstellt; die Aussage des Moduls ist also belegt. Die Spannung ist im Kopf richtig und vollständig ausgewiesen
(Wortlaut, Rechtssatz mit Wortlaut, Gegenstelle, Modell, Satz `durchschnitt_ohne_jeden_monat`). Offen bleibt die Frage, wie das Modell antworten soll: `pruefen` gibt für 18 Monate mit 1 600 und 18 mit 1 000 Euro `gesichert` (Fragen: „Ja“), während es bei der ebenso offenen Frage des Satzes 6
`offenLesartSatz6` ausgibt. Das ist nach 4.8 zulässig („welcher Lesart das Modell folgt“), aber uneinheitlich; ein Ausgang `offenLesartDurchgehend` (A: Durchschnitt, B: `jederMonatErreicht`, mit `jederMonatErreicht → Durchschnitt` schon bewiesen) wäre die Form von 3.2 und
würde `pruefen` nur an einer Stelle ändern. Das ist ein Umbau der Logik und gehört dem Hauptagenten: Issue-Kandidat 1. Bis dahin ist die „Ja“-Antwort in `frage_schwankendes_einkommen` mit der Lesart und der Gegenlinie versehen (steht in der Antwort), aber sie beginnt mit „Ja“.

**(b) Lücken in den Beispielen (behoben).** 16 Mutanten überlebten die Beispiele und Sätze (Abschnitt Mutationstest); alle sind echte Lücken (keine äquivalenten): die Zeitraumgrenzen (72/73 Monate, 0, Doppelte, die „letzten sechs“ als 5/6/7), `jederMonatErreicht` an der Schwelle,
der sechste und siebte Monat bei Kinderbetreuungsgeld, `pruefen` mit unzulässigem Zeitraum und Lesart A, `Entschieden` der Instanz `Verfeinerbar Ergebnis`, `freieStation2025`, die Abmeldefrist ohne Ummeldung (vom Auszug, nicht vom Einzug) und `zusammen` (zwei Ausnahmen, offen gegen Ausnahme).
Zusätzlich 18 Mutanten, die nur ein allgemeiner Beweis (nicht ein Beispiel) fing: Anmeldung am Tag der Unterkunftnahme, Abmeldung vor der Anmeldung bei Ummeldung, `dauerTage`, Hotel mit kurzem Aufenthalt und mit Unentgeltlichkeit, `gleicheAngaben` je Feld, Wohnsitz mit Naheverhältnis 0, Aufrunden des Richtsatz-Durchschnitts
bei einer nicht durch drei teilbaren Summe, Lesart A und B und der Durchschnitt aller Monate genau an der Schwelle. Alle sind jetzt durch Beispiele gefasst.

**(c) Die Richtsätze der „letzten drei Jahre“ (Hinweis, kein Fund).** Das Modul rechnet für einen Antrag 2026 mit 2024 bis 2026 (Annahme 2, Lesart; Ra 2017/01/0127: der Antragszeitpunkt ist maßgebend). Ob das laufende Jahr zu den „letzten drei Jahren vor Antragstellung“ zählt (oder 2023 bis 2025), sagt weder Gesetz noch
Rechtssatz; die Lesart ist ausgewiesen und im Fall und in den Fragen genannt. Wer das ändern will, ändert nur den Parameter `Richtsaetze`.

### Klasse 4: Prosa, Zitate, Hinweise

* **(a) `site/befunde.md`, Befund „Bei der Einbürgerung zählen Miete …“ (behoben).** Die Überschrift und der erste Satz stellten „einmalig der Wert der vollen freien Station“ ohne Hinweis dar, obwohl das Modul „einmal je Monat“, die Richtsätze 2024 bis 2026 und den Wert 2026 für alle Monate als Lesarten führt (AGENTS 3, „Befunde klar abgrenzen“).
  Ergänzt: „‚einmalig‘ liest das Modell als einmal je Monat …“, und ein Satz zur Spannung „durchgehend“ mit Verweis auf `StbG.Lebensunterhalt.durchschnitt_ohne_jeden_monat`.
* **(b) Nicht gegen das Original geprüft:** die wörtlichen Zitate aus ErläutRV 2303 BlgNR 24. GP (Kopf `StbG/Lebensunterhalt.lean`); das RIS führt keine Materialien. Der Rechtssatz Ra 2019/01/0138 RS 4 gibt den ersten Teil sinngemäß („ausweislich der Gesetzesmaterialien … beliebig vom Fremden … gewählt werden können“) wieder, das stützt den ersten Zitatteil.
* **(c) `Faelle/Einbuergerung.lean`:** Der Kopf nennt `dilara_ehe` weiter ohne Satz 4 (Lebensunterhalt als gesichert vorausgesetzt) und sagt es; richtig.
* **(d) Reihenfolge der CORRECTIONS-Zeile:** unwichtig (siehe oben).

## Mutationstest

**197 Mutanten** (109 in `MeldeG/Meldepflicht.lean`, 88 in `StbG/Lebensunterhalt.lean`); je Mutant werden das Modul (mit `lean -o`) und seine Fragen-Datei gegen die gebauten `.olean` (Symlink-Overlay, je Mutant eigenes Verzeichnis, danach gelöscht) übersetzt; ein Mutant gilt als getötet, wenn
das Modul oder die Fragen-Datei einen Fehler melden. Arten: Schwellen und Konstanten (3 Tage, 2 Monate, 24 Stunden, 14 Tage, 8 Gäste, 36 Monate, 72 Monate, 6 Monate, 386,43 und 376,27 Euro, die drei Richtsätze, 726 und 2 180 Euro, 12 und 36 als Faktoren), Vergleichsoperatoren (`<` ↔ `≤`, `∧` ↔ `∨`, `&&` ↔ `||`),
Zweige und Ausgänge (`ja`/`nein`/`offen`, jeder Ausnahmegrund, `keineWohnung`), ausgelassene Bedingungen (Wohnung, andere Meldung, Sozialhilfe, zulässiger Zeitraum, Nodup, jedes Feld von `gleicheAngaben`), vertauschte Argumente (`auszug`/`einzug`, `x`/`y`, `max`/`min`),
Rechenfehler (`+`/`-`, Anfangswert 0 → 1, Aufrunden, `f` ignoriert, `f - a`), Beispieldaten, Instanzfelder von `Verfeinerbar`.

| Gruppe | Mutanten | Ergebnis |
| --- | --- | --- |
| MeldeG: `istWohnung`, `hauptwohnsitz` und Helfer (M01 bis M11, M96 bis M99) | 15 | alle getötet (Helfer `kandidaten`, `spitze`, `ausSpitze`: nur vom Gleichheitssatz `hauptwohnsitz_eq` gefangen, äquivalent im Verhalten, bewusst so) |
| MeldeG: `anmeldung`, `abmeldungRechtzeitig`, `umzugErfuellt`, § 11, § 22 (M12 bis M29, W13 bis W15) | 21 | **M24 überlebte** (Abmeldefrist vom Einzug statt Auszug), jetzt getötet |
| MeldeG: `dauerTage`, Drei-Tage- und Zwei-Monate-Grenze, `meldepflicht` (M30 bis M57, W02 bis W04, W07, W08, W17) | 34 | alle getötet |
| MeldeG: `zusammen`, `gleicheAngaben`, `mitUnterbrechung` (M58 bis M73) | 16 | **M59 und M60 überlebten** (`zusammen`: offen gegen Ausnahme, zweiter gegen erster Abschnitt), jetzt getötet |
| MeldeG: Hotel, Langzeitgast, Reisegruppe, Familie (M74 bis M94, W16, W18) | 23 | alle getötet |
| StbG: Richtsätze, `netto`, `zeitraumZulaessig`, `schwelleErreicht`, `lebensunterhaltGesichert`, `freieStation` (S01 bis S23) | 23 | **S07 bis S12 (Zeitraumgrenzen), S21 (`freieStation2025`) überlebten**, jetzt getötet |
| StbG: `nettoMit`, `summeMit`, `schwelleErreichtMit`, `mindesteinkommen`, `jederMonatErreicht` (S24 bis S39, S80 bis S83, S88 bis S90, S95) | 24 | **S37 und S38 (`jederMonatErreicht` an der Schwelle) überlebten**, jetzt getötet; S32 und S33 (Aufrunden) nur vom Beweis gefangen, jetzt auch von einem Beispiel |
| StbG: `anrechenbarerUnterhalt`, `kbgMonat`, `beitragA`, `erreichtA`, `erreichtB` (S40 bis S57, S92, S94, S96) | 21 | **S44 (`kbgMonat` `<` statt `≤` 6) überlebte**, jetzt getötet; S52, S54, S56 nur vom Beweis gefangen, jetzt von Beispielen |
| StbG: `pruefen`, `Ergebnis`, Instanz, Beispieldaten (S58 bis S78 ohne S73) | 20 | **S66 (`pruefen` ohne Zeitraumprüfung bei Lesart A), S72 (`Entschieden` der Instanz), S78 (Beispieldaten)** überlebten, jetzt getötet; S60 nur vom Beweis gefangen, jetzt von einem Beispiel |

* **Quote:** vor den Ergänzungen 181 von 197 Mutanten getötet (91,9 Prozent); alle 16 Überlebenden sind echte Lücken (keine äquivalenten): M24, M59, M60, S07, S08, S09, S10, S11, S12, S21, S37, S38, S44, S66, S72, S78. **Nach den Ergänzungen 197 von 197.**
  S78 ändert nur Beispieldaten (die Einkommen von `monateSchwankend`, Ergebnis unverändert); es überlebte, weil keine Zeile die Summe 46 800 Euro festhielt, die der Docstring nennt; jetzt steht sie in einem Beispiel.
* **Nur von einem Beweis getötet** (nach den Ergänzungen ohne Beispiel-Fehler): die Helfer M96 bis M99 (`kandidaten`, `spitze` …; sie sind Hilfsbegriffe und werden nur durch `hauptwohnsitz_eq` mit `hauptwohnsitz` verbunden), S21 (`rfl`-Beispiel), S71 und S72 (Instanz, `simp`-Beispiel und Beweis von `pruefen_monoton`).
* **Reproduktion:** je Mutant wird das Muster in einer Kopie der einen Datei ersetzt (kommt genau einmal vor, sonst Abbruch), dann `lean -M 3072 -o …` gegen ein Verzeichnis mit Symlinks auf die gebauten `.olean`, danach die Fragen-Datei; Skripte im Scratchpad
  (`mutlib.py`, `mut_meldeg.py`, `mut_stbg.py`, `run_mut.py`).

## Geprüft ohne Fund

* **Normzitate, Dokumentnummern:** `NOR40247577` (§ 1), `NOR40231598` (§ 2), `NOR40257117` (§ 3), `NOR40257118` (§ 4), `NOR40247580` (§ 5), `NOR40257120` (§ 11), `NOR40257125` (§ 22), `NOR40278073` (StbG § 10), `NOR40270819` (ASVG § 292), `NOR40270820` (ASVG § 293) stimmen mit den RIS-Abfragen.
* **Rechtsprechung:** alle Zitate und Geschäftszahlen, Daten und ECLI-Nummern stimmen mit den Rechtssätzen; die Einordnungen („Anwendung“, „Lesart“, „kein eigener Rechtsprechungssatz“) sind richtig gesetzt.
* **Fragen:** alle elf rechnen mit den Sätzen; Wochentage stimmen (5. März 2027 Freitag, 8. März Montag, 9. März Dienstag); Zahlen der Antworten nachgerechnet (386,43 + 213,57 = 600; 1 480,35 − 213,57 = 1 266,78).
* **`site/befunde.md`, `site/module.md`, `site/build.py`, `stand.json`, `AustrianLawLean.lean`:** stimmen mit dem Code überein; `site/build.py` ändert nur die Gruppenzuordnung der Fragen.
* **Abnehmer:** `Faelle/Einbuergerung`, `Faelle/Elektrikerin`, `StbG/Verleihung`, `PassG/Ausstellung`, `FamZeitbG/Anspruch`, `Faelle/Papamonat`, `Faelle/OrfBeitragWG`, `Fragen/Datenschutz` bauen weiter (Gesamtbau grün).

## Hinweise für den Hauptagenten

* **Im Arbeitsbaum geändert (nicht committet, kein `git add`):**
  * `AustrianLawLean/MeldeG/Meldepflicht.lean`: vier `example`: Abmeldefrist ohne Ummeldung vom Auszugstag; `zusammen` und `mitUnterbrechung` bei zwei Ausnahmen und bei offener Wertung; Abschnitte mit verschiedenen Angaben (Art, Gruppe, andere Meldung); Randfälle (Anmeldung am Einzugstag, Ummeldung mit früherer Abmeldung, `dauerTage`,
    Hauptwohnsitz mit Naheverhältnis 0, Hotel ohne Drei-Tage- und Zwei-Monate-Ausnahme).
  * `AustrianLawLean/StbG/Lebensunterhalt.lean`: acht `example`: Grenzen von `zeitraumZulaessig` beidseitig; `freieStation2025` und `2026`; Grenze von `jederMonatErreicht` und Summe von `monateSchwankend`; Grenze `kbgMonat`; Aufrunden, Lesart A, Lesart B und Durchschnitt aller Monate genau an der Schwelle;
    `pruefen` bei unzulässigem Zeitraum, mit Sozialhilfe, mit Lesart A; `Entschieden` für `Ergebnis`.
  * `site/befunde.md`: Befund zur Einbürgerung (Lesarten genannt, Spannung „durchgehend“ verwiesen).
  * `reviews/2026-12-12-pr880-meldeg-stbg.md` (diese Datei).
* **Nicht angefasst:** `PLAN.md` (Review-Stand für #880 bitte nachtragen), `AGENTS.md`, `tools/`, `verify/`, `paper/`, `stand.json`, `CORRECTIONS.md`, die vier mitgebrachten Berichte, alle bestehenden Definitionen und Sätze.
* **Rückmeldung an caterpillr:** Rechtslage, Zitate, Rechtssätze und Zahlen sind sauber, die Spannung „durchgehend“ ist vorbildlich belegt. Neu sind 16 Lücken in den Beispielen (Zeitraumgrenzen, `jederMonatErreicht`, `kbgMonat`, `zusammen`, Abmeldefrist) und die Frage, ob `pruefen` bei „durchgehend“ offen sagen soll.
* **Kein Issue wurde angelegt.** Die Kandidaten unten sind Beschreibungen; ob und wie sie angelegt werden, entscheidet der Hauptagent.

## Issue-Kandidaten

### Soll `StbG.Lebensunterhalt.pruefen` bei der Spannung „durchgehend“ einen Offen-Ausgang haben (wie bei Satz 6)?

Frage: Sechs gleichlautende Rechtssätze des VwGH (Ra 2017/01/0013 RS 4, Ra 2019/01/0085, Ro 2019/01/0010, Ra 2020/01/0289, Ra 2019/01/0138, Ro 2020/01/0003; 2018 bis 2022) sagen, der Lebensunterhalt sei gesichert, wenn das Einkommen „durchgehend dem Durchschnitt der Richtsätze … erreicht hat“; das Gesetz verlangt „im Durchschnitt von 36 Monaten“ und Ra 2017/01/0127 spricht von den „einkommensstärksten“ Monaten für das „durchschnittliche Einkommen“. Das Modell rechnet mit dem Durchschnitt und liest „durchgehend“ als Aussage über den Sozialhilfebezug. Soll `pruefen` einen Ausgang bekommen (etwa `offenLesartDurchgehend`: Durchschnitt erreicht, nicht aber jeder Monat), und soll die „Ja“-Antwort in `Fragen/Staatsbuergerschaft.lean` (`frage_schwankendes_einkommen`) dann „Offen“ lauten? Zur Zeit gilt: `pruefen` gibt `gesichert`, wo `jederMonatErreicht` falsch ist.
Beispiel: 18 Monate 1 600 Euro, 18 Monate 1 000 Euro, keine Aufwendungen (`StbG.Lebensunterhalt.monateSchwankend`): `pruefen richtsaetze2024bis2026 freieStation2026 [] monateSchwankend true .nein = .gesichert`, `jederMonatErreicht … = false` (`durchschnitt_ohne_jeden_monat`).
Datei und Deklaration: `StbG/Lebensunterhalt.lean` (`pruefen`, `Ergebnis`, `jederMonatErreicht`, Spannung „Im Durchschnitt“ im Gesetz, „durchgehend erreicht“ in den Rechtssätzen); `Fragen/Staatsbuergerschaft.lean`. Das Modell nimmt an: Durchschnitt der 36 Monate genügt (Wortlaut, Ra 2017/01/0127). Eine Entscheidung nach 2013, die trotz erreichten Durchschnitts auf einzelne Monate abstellt, wurde nicht gefunden (7 plus 2 Suchen). Hinweis: Eine Änderung des Ergebnistyps trifft auch `Faelle/Einbuergerung.lean` (`lebensunterhalt` projiziert auf `Bool`) und `StbG/Verleihung.lean`.

## CORRECTIONS.md-Kandidat

keiner (die Zeile des PR stimmt, siehe Prüfauftrag 1; Quelle um dieses Review ergänzen). Falls der Hauptagent die Quelle ergänzen will: Zelle „Quelle / Commit“ der Zeile vom 12. 12. 2026 (`Faelle/Einbuergerung.lean`, Fall 7.1) erweitern um `reviews/2026-12-12-pr880-meldeg-stbg.md`.
Keine weitere Korrektur nötig: Es gibt keine Klasse 1 oder 2.

## Gate (nach den Ergänzungen)

* `tools/begrenzt.sh lake build AustrianLawLean --wfail` (`BEGRENZT_MAX=5G`): Build completed successfully (2 871 Jobs), keine Warnung.
* `verify/check_sources.sh`: OK: Quellen; Kernlogik: 1 477 (Bestand 1 477), 0 harte Verstöße, 1 Warnung (Bestand, `KMG/Prospektverfahren`, nicht aus diesem PR). `python3 verify/kernlogik.py` dasselbe.
* `lake env lean verify/Axioms.lean`: OK, 197 960 Deklarationen, Axiome innerhalb von `propext`, `Classical.choice`, `Quot.sound`.
* `python3 verify/test_ris.py`: OK.
* `verify/check_links.sh`: OK, alle Verweise auf die API sind auflösbar (179 372 Einträge im Index).
* `git status`: geändert `AustrianLawLean/MeldeG/Meldepflicht.lean`, `AustrianLawLean/StbG/Lebensunterhalt.lean`, `site/befunde.md`; neu diese Datei. Keine git- oder gh-Schreibaktion.
