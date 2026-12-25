# Übersichtsseite „Hunde: Was gilt in welchem Bundesland?“ (25. 12. 2026)

Seite `site/hunde.md`, Werte in `AustrianLawLean/Hundehaltung/Uebersicht.lean` (Sätze `uebersicht_hunde_<land>` und
`uebersicht_abgabe_<land>`), Prüfung `verify/test_uebersicht_hunde.py`.

## Tabellenzeile → Funktion → Paragraph → Dokument

| Land | Leine/Maulkorb, Sachkunde, Haftpflicht, Meldung | Paragraph | NOR/LGBl-Dokument |
|---|---|---|---|
| Wien | `WrTHG.Leinenpflicht.verletzt`, `WrTHG.Sachkunde.nachweisNoetig` | § 5, § 5a | LWI40016667, LWI40016668 |
| Niederösterreich | `NOeHHG.Fuehren.verletzt`, `meldefrist`, `allgemeineSachkundeStunden` | §§ 4, 8 | LNO40062823, LNO40043939 |
| Oberösterreich | `OoeHHG.Hundehaltung` | §§ 2 bis 4, 6, 9 | LOO40025291–293, LOO40025911, LOO40025298 |
| Salzburg | `SbgLSG.Hundehaltung` | §§ 16a, 19, 21, 23; Ausbildungsverordnung § 1 | LSB40014154, LSB40014148, LSB40022489, LSB40014150, LSB40025111 |
| Steiermark | `StLSG.Tierhaltung.hundGesichert`, `StLSG.Hundekunde`, `GemeindeAbg.Hundeabgabe` | § 3b; Verordnung § 1; Abgabegesetz § 11 | LST40033360, LST40003238, LST40000153 |
| Tirol | `TirLPG.Hundehaltung` | § 6a; Sachkunde-Verordnung § 2 | LTI40052150, LTI40043782 |
| Kärnten | `KtnLSiG.Hundehaltung`, `GemeindeAbg.Hundeabgabe` | § 8; Abgabengesetz § 9 | LKT40004491, LKT12000236 |
| Burgenland | `BgldLSG.Hundehaltung` | §§ 16, 19, 22, 26 | LBG40020807, -810, -813, -817 |
| Vorarlberg | `VbgLSG.Hundehaltung` | § 6; Kampfhunde-Verordnung §§ 1, 2 | LVB40003455, LVB40003466, LVB40003467 |

Zweite Tabelle: `GemeindeAbg.Hundeabgabe.alterAbgabe` und `befreiungen`, `HAG.Hundeabgabe.hundAbgabepflichtig`,
`NOeHHG.Gefaehrlichkeit.verstossAbs1/Abs2`, `BgldLSG…hoechstzahlOhneBewilligung`, `OoeHHG…grosseHundeGleichzeitig`,
`WrTHG.Hundefuehrschein.zulassung`.

## Auslegungen

* „Im Ort“: öffentlicher Ort ohne Park, Verkehrsmittel und Menschenansammlung; Kärnten: Ort mit vielen Menschen,
  Tieren oder Verkehrsmitteln (§ 8 Abs 1 Satz 1). Das Mitführen abseits davon ist nicht modelliert.
* Keine Leinenpflicht in Salzburg, Burgenland, Vorarlberg heißt: das gelesene Landesgesetz verlangt nichts; die Gemeinde
  kann anordnen. Gemeindeverordnungen sind nicht eingerechnet.
* „Keine Liste“ (Burgenland, Kärnten, Salzburg, Steiermark, Tirol): in den gelesenen Gesetzen und Verordnungen keine
  Rassenliste (`rassenliste` im jeweiligen Landesmodul).
* Die Vorarlberger Kampfhunde-Verordnung von 1992 nennt in der Präambel § 2 Abs 2 LGBl 1/1987 und wird im RIS als
  geltend geführt.
* Meldefrist Kärnten und Steiermark ist die Meldung zur Abgabe.

## Fehlt, und warum

* Wien: Stunden des Sachkundekurses (Verordnung nicht gefunden).
* Kot an öffentlichen Orten: nur RIS-Verweise für Oberösterreich, Niederösterreich, Steiermark, Burgenland.
* Hund in der Mietwohnung: nicht in Lean, daher nicht auf der Seite.
* Beträge der Hundeabgabe und Strafhöhen: nicht Gegenstand.
* Rechtsprechung: je Landesgesetz abgefragt, keine Entscheidung gelesen und keine zitiert (Trefferzahlen in den
  Modulköpfen).

## Korrekturen

Seit dem Review: Die Befreiungen vom Bundeskurs fehlten (`CORRECTIONS.md`). Hash-Vergleich mit dem RIS vom 25. 12. 2026 für Wiener Tierhaltegesetz,
NÖ Hundehaltegesetz, StLSG und HAG: 28 Bestimmungen, 0 geändert.

## Prüfungen

Bau der neuen und direkt betroffenen Module mit `--wfail` grün; `stellen.py --streng` für die neuen Module 115/115
Absätze, 299/299 Sätze; `zitate.py` für die neuen Module ohne Fund. Kein Gate, kein Vollbau.
Seitentest mit 15 absichtlichen Änderungen der Seite (Zelle „oder“ zu „und“, Betrag, Rassenzahl, NOR-Nummer,
Modulpfad, Land, Zahl im Text darunter, Stand, Meldealter, zwei gelöschte Zeilen u. a.): alle 15 erkannt.

## Mutation

`mutiere.py -j 1` über die acht neuen Fachmodule: 167 Mutanten, 163 gültig, 159 getötet, 4 überlebt. Die vier ändern im
Beispielhund `OoeHHG…gewoehnlich` Alter, Befreiung oder Übergangsmerkmal; für einen Hund ohne spezielle Rasse und ohne
Auffälligkeit ändert das kein Ergebnis (gleichwertig). Die übrigen 4 Mutanten waren ungültig. Das Übersichtsmodul selbst
wurde nicht mutiert.

Nach dem Review: Änderungen, neue Funktionsnamen, Mutation und offene Punkte stehen in
`2026-12-25-uebersicht-hunde-review.md` unter „Erledigung“; die Angaben zu Prüfungen und Mutation oben gelten für die
erste Fassung.

## Entscheidungsbaum (25. 12. 2026)

Zwei Bilder oben auf der Seite, Modul `Hundehaltung/DiagrammAnschaffung.lean`: Kurs des Bundes (9 Knoten) und
Bundesland mit Rasse (15 Knoten). Vereinfacht: ohne Fristen und Befreiungen der Landeskurse, ohne Mindestalter für
auffällige Hunde, ohne Gemeindeverordnungen; Salzburg, Steiermark und Tirol sowie Kärnten und Burgenland in je einem
Ende. Für die Ausgabe sind `tools/DotExport.lean` und `tools/dot_export.sh` um die zwei Bilder ergänzt.

## Gate

Volles Gate am 25. Dezember 2026 auf `fd347ac26`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
