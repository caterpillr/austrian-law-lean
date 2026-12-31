# Review 31. 12. 2026: Salzburger HeizV 2010, Emissionsgrenzwerte (§§ 17 bis 20a)

Grundlage: lokaler RIS-Gesamttext 20000675 (Stand 29. 12. 2026), frühere Fassungen der §§ 17 bis 20 und Gesamtfassung zum 15. Juli 2015. Kein Lean-Lauf; Modellergebnisse sind von Hand aus den Definitionen gerechnet. Zuerst wurden die Fragen und Grenzfälle nur aus dem Text beantwortet, dann mit dem Modell verglichen. Dateien: G = `SbgHeizV/Grenzwerte.lean`, F = `Fragen/HeizungSalzburgGrenzwerte.lean`.

## Befunde

### Klasse 1 (falsches Ergebnis)
1. G `bhkwGrenze`, Zweig `.p20a` (CO, NMHC): § 20a Abs 2 gilt „zusätzlich zu Abs 1“; Abs 1 verlangt daneben die Grenzwerte der Anlage 2 der Feuerungsanlagen-Verordnung 2019. Das Modell gibt nur `hoechstens` aus der Tabelle, also z. B. `eingehalten (bhkwGrenze .p20a 1000000 musterOhneBefreiung .erdgasFluessiggas .co) 120 = .ja`, obwohl die nicht gelesene Anlage 2 strenger sein kann. „Zusätzlich“ fehlt auch im Docstring, im Dateikopf und im Docstring zu `p20a_werte`. Vorschlag: eigener Ausgang „höchstens n und Anlage 2“, bei dem über n `nein` und sonst `offen` herauskommt.

### Klasse 2 (falsche oder überzogene Aussage)
2. G `eingehalten`, `mitAbgasverlust`, `abgas_oel_gas`: § 25 Abs 3 und § 26 Abs 3 sagen, wann ein Wert eingehalten ist: Beim Abgasverlust zählt das **gerundete** Messergebnis, bei der umfassenden Überprüfung wird die Messunsicherheit berücksichtigt. `mitAbgasverlust musterMangel 10 104` (10,4 %) erzeugt 40 Promille Überschreitung, und 12,1 % ergibt `offen`; auf ganze Prozent gerundet wäre das erste kein Mangel und das zweite `ja`. Auf welche Stelle zu runden ist, sagt der Text nicht. `eingehalten (.hoechstens 100) 101 = .nein` gilt bei der umfassenden Überprüfung nicht sicher. „Nicht modelliert“ nennt nur Messverfahren und Beurteilungswert, nicht Rundung und Messunsicherheit. Vorschlag: beide als Annahme nennen (Messwert ist bereits gerundet bzw. bereinigt) und im Kopf auf §§ 25 Abs 3, 26 Abs 3 verweisen. Das Prüfblatt führt §§ 23 bis 28 zu Unrecht als „no effect“.
3. G Befund „Für jüngere Werke gelten noch alte Zahlen“: nennt die Fassung 2015 ohne die zeitlichen Grenzen des § 39 Abs 4 (ab 5 MW seit 1. Jänner 2025 § 20a, 1 bis unter 5 MW ab 1. Jänner 2030). Für große Werke ist der Satz heute falsch. Ebenso F `frage_bhkw_2015`: „für Werke aus dieser Zeit gilt die Fassung von 2015“ stimmt ohne Zeitgrenze nur unter 1 MW.
4. `site/beitraege/befunde/APneu.md`: „Werke, die zwischen Juli 2010 und dem 20. Dezember 2018 in Betrieb gingen“. § 39 Abs 4 verlangt **errichtet** nach dem 1. Juli 2010 und **in Betrieb genommen** vor dem 20. Dezember 2018. Ein im Juni 2010 errichtetes, 2011 in Betrieb genommenes Werk unter 1 MW hat keine Grenzwerte (§ 38 Abs 4), fiele aber unter den Satz.

### Klasse 3 (kleiner)
5. G Befund „… unter 1 MW hat keine Emissionsgrenzwerte“: § 38 Abs 4 nimmt nur die Grenzwerte **des 4. Abschnitts** aus.
6. G Docstring `bhkwRegel`: „außer § 38 Abs 4 scheidet ohnehin aus“ ist unverständlich; am 1. Juli 2010 greift § 38 Abs 4 nie. Nach dem Wortlaut greift dann weder § 38 Abs 4 noch § 39 Abs 4; `offen` als Lesart ist vertretbar, die Gegenlesart (heutige Werte) sollte genannt sein.
7. G „Geltungsbeginn“: „erst seit dann gelten alle hier genannten Paragraphen in der modellierten Fassung“ widerspricht dem Kopf, nach dem § 39 (`LSB40025837`) erst seit 25. März 2022 gilt.
8. G: § 20a Abs 1 Satz 2 (§ 19 Abs 3 und 4 sinngemäß) fehlt im Zitat und unter „Nicht modelliert“. Ebenso fehlt die Annahme des § 1 Abs 2 (nur Anlagen für Raumheizung oder Warmwasser).
9. G „Rechtsprechung“: Suchwörter stehen in „…“; nach dem Hausstil ist das dem Normwortlaut vorbehalten (‚…‘ verwenden).
10. F `frage_heizungsalzburggrenzwerte_drei_jahre`: Die Antwort „Das ist offen“ betrifft die Frist, bewiesen ist nur `abgasInnerhalb … = .offen`. `sanierungsfrist … = .offen` mitbeweisen; die Antwort könnte sagen, dass ein Jahr (Z 1) jedenfalls in Betracht kommt.
11. Werke ab 1 MW, vor dem 1. Juli 2010 errichtet: `bhkwRegel` gibt sofort `.p20a` (wortgetreu, weil § 38 Abs 4 seit der Novelle LGBl 62/2020 nur mehr Werke unter 1 MW ausnimmt; die Fassung 2015 nahm alle aus). Jüngere Werke desselben Ausmaßes haben dagegen Übergangszeiten bis 2025 bzw. 2030. Ein Hinweis unter „Befunde“ wäre angebracht.
12. `SbgHeizV/Errichtung.lean`, „Nicht modelliert“: Nach der Änderung liest sich „§ 22 (Lagerung)“, als stünde auch § 22 in `SbgHeizV.Grenzwerte`. Im Rechtsstand nennen die Einträge zu §§ 29, 38 und 39 das neue Modul nicht unter `dateien`, obwohl es sie zitiert bzw. taggt.

## Geprüft ohne Befund
* Alle Zahlen des § 18 (feste Brennstoffe 20/20/19/19 %, CO 4500/3500/1800/1500; flüssig 10 %, Rußzahl 1 außer Ölbrennwert, CO 100; gasförmig 10 %, CO 100) und die Grenze 100 kW.
* § 20 heutige Fassung: alle Werte, Spaltengrenze 250 kW (250 kW gehört zur rechten Spalte), Ammoniak, Befreiung Inselbetrieb.
* § 20 Fassung bis 14. August 2019: Spaltenzuordnung aller Werte, 250 kW und 2,5 MW gehören zur linken Spalte, Holzgas-Fußnote (CO 1500 in beiden Spalten), Befreiungen.
* § 20a Abs 2: CO 100/120/250, NMHC 20/20.
* § 38 Abs 4 und § 39 Abs 4: 30. Juni, 1. und 2. Juli 2010; 19. und 20. Dezember 2018; 31. Dezember 2024 / 1. Jänner 2025; 31. Dezember 2029 / 1. Jänner 2030; 1 MW und 5 MW.
* Die Normzitate des Dateikopfs stehen wörtlich im jeweiligen Text.
* `tools/stellen.py`: 18/18 Absätze, 30/30 Sätze, keine Fehler.
* Prüfblatt, als „no effect“ markiert, nachgelesen: § 13 (Z 1 verweist auf den 4. Abschnitt, keine eigenen Werte) und § 16 (keine Zahl) bestätigt; §§ 23 bis 28 nicht (siehe 2).
* Die Rechtsprechungsabfrage (`ris.py judikatur "Heizungsanlagen-Verordnung" --gericht Lvwg`) wurde nicht wiederholt: Das Zeitfenster für RIS-Abfragen war geschlossen. Die Trefferzahlen im Dateikopf sind nicht geprüft.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | Neuer Ausgang `Grenze.hoechstensUndAnlage2`: über dem Wert `nein`, sonst `offen`; `bhkwGrenze` ab 1 MW verwendet ihn, Docstrings nennen „zusätzlich“. |
| 2 | Der Eingabewert ist als gerundetes Messergebnis bzw. Beurteilungswert beschrieben (`eingehalten`, `mitAbgasverlust`, Fragen); Prüfblatt: §§ 25, 26, 26a ändern ein Ergebnis. Die Rundungsstelle nennt die Verordnung nicht. |
| 3 | Befund nennt die Enden 2029 und 2024; die Frage spricht von einem so kleinen Werk. |
| 4 | Befund auf der Befundeseite: „nach dem 1. Juli 2010 errichtet und vor dem 20. Dezember 2018 in Betrieb genommen“. |
| 5 | „des 4. Abschnitts“ ergänzt. |
| 6 | Docstring von `bhkwRegel` neu gefasst, Gegenlesart genannt. |
| 7 | „Geltungsbeginn“ nennt § 39 getrennt. |
| 8 | Unter „Nicht modelliert“ ergänzt. |
| 9 | Suchbegriffe in ‚…‘. |
| 10 | `frage_heizungsalzburggrenzwerte_drei_jahre` beweist auch `sanierungsfrist = offen`. |
| 11 | Als Befund ergänzt. |
| 12 | Satz in `SbgHeizV.Errichtung` umgestellt; `stand/` führt das Modul bei §§ 38 und 39. |
