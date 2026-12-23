# Review: Gartenhaus, Lücken in Steiermark und Burgenland (Issue #987)

Geprüft: `StmkBauG/Querschnitt.lean`, `BgldBauG/Querschnitt.lean`, `Bauordnung/GartenhausGrenzen.lean`,
`Bauordnung/GartenhausMonoton.lean`, `Fragen/Bauen.lean`, `Fragen/BauenGrenzen.lean`. Grundlage: die
Gesetzestexte (Steiermärkisches und Burgenländisches Baugesetz) und die gespeicherten VwGH-Dokumente, keine
neuen Abfragen. Die Antworten auf die Grenzfälle wurden vor dem Lesen der Änderung aus dem Gesetzestext gebildet.

## Ergebnis

Kein falsches Ergebnis (Klasse 1) gefunden. Die Grenzen 40 m² / 40 m² und 1 dm² sowie 5,00 m / 5,01 m in der
Steiermark, die Meldung nur bei eingehaltenen Abständen (§ 21 Abs 4) und die Burgenländer Regel (§ 16 Abs 1 und
3: 15 und 20 m² geringfügig, wenn baupolizeiliche Interessen nicht wesentlich beeinträchtigt werden; 30 m² nicht
schon deshalb bewilligungspflichtig) stimmen mit dem Text überein. Die betroffenen Module bauen mit `--wfail`,
die Zitatprüfung der zwei Querschnitte ist grün, die zitierten Stellen aus Ra 2016/06/0030, Ra 2018/06/0108
und 2003/06/0064 stehen so in den gespeicherten Texten.

## Gate

**G1. `tools/stellen.py` scheitert an den neu markierten Modulen.** Durch die neuen Tags `@key` nimmt
`BgldBauG/Querschnitt.lean` erstmals an der Satzabdeckung teil: § 16 Abs 2 und Abs 3 sind ohne Zuordnung
(2 Fehler, dazu 19 Warnungen). `StmkBauG/Querschnitt.lean` (`meldungVerletztAbstand`, `p21/abs4`) meldet
derzeit „kein Text für § 21“; mit Text sind für § 21 Abs 1 bis 3 ebenfalls Fehler zu erwarten (nicht geprüft).
Entweder die Tags entfernen oder die übrigen Absätze zuordnen.

## Klasse 2 (irreführend)

**F1. `site/befunde.md`, Befund „Gartenhaus: Die Grenze je Land für jede Grundfläche“ widerspricht der
Änderung.** Dort steht „auch nicht im vereinfachten Verfahren der Steiermark, das hier als Baubewilligung
zählt“. Seit der Änderung nennt das Modell für ein steirisches Häuschen über 40 m² im Hausgarten das
ordentliche Verfahren (`grenze_steiermark`). Den Halbsatz streichen.

## Klasse 3 (ungenau)

**F2. `StmkBauG/Querschnitt.lean`, `## Befunde`: „Außerhalb des Baulands gilt für ein Nebengebäude das
vereinfachte Verfahren.“** Als Aussage über das Gesetz zu weit: § 21 Abs 1 Z 1 (Land- und Forstwirtschaft, bis
40 m² Gesamtfläche, ohne Berührung von Nachbarrechten) und § 21 Abs 1 Z 2 lit m (Kleingartenanlagen) machen
solche Gebäude auch außerhalb des Baulands meldepflichtig. Beides steht unter „Nicht modelliert“; der Satz
braucht „im Modell“ oder die zwei Ausnahmen.

**F3. `StmkBauG.meldungVerletztAbstand`: Name.** Der Docstring sagt, `true` heiße „steht fest“ und `false` sei
kein „nein“. Nach AGENTS.md heißt eine solche Funktion `…Festgestellt` oder `…Feststehend`.

**F4. § 21 Abs 1 Z 3 Stmk. BauG als Lesart nicht genannt.** `verfahren` verlangt für jedes Häuschen mit mehr
als 5,0 m Firsthöhe das ordentliche Verfahren. Z 3 erklärt im Bauland auch „kleinere bauliche Anlagen“ für
meldepflichtig, die mit den Anlagen der Z 2 nach Größe, Zweck und Auswirkungen auf die Nachbarn vergleichbar
sind. Für eine kleine, aber etwas zu hohe Hütte (10 m², 5,01 m) ist das nicht offenkundig ausgeschlossen. Das
Ergebnis ist vertretbar (hohe Bauten wirken stärker auf Nachbarn), die Annahme sollte aber unter „Nicht
modelliert“ stehen.

**F5. Stand und Korrekturenliste.** Die Zeile „Fassung:“ nennt neu § 4 und § 41 Stmk. BauG; in
`stand/Stmk-BauG-20000070.json` fehlen beide Einträge. Die Änderung berichtigt ein veröffentlichtes Ergebnis
(Steiermark über 40 m²: vereinfachtes statt ordentliches Verfahren); eine Zeile in `CORRECTIONS.md` fehlt.

## Klasse 4 (Prosa)

* `Fragen/BauenGrenzen.lean`, `frage_fuenfundvierzig_quadratmeter`: „Baubewilligung (auch im vereinfachten
  Verfahren)“ hat für 45 m² im Hausgarten keinen Anwendungsfall mehr.
* `Bauordnung/GartenhausGrenzen.lean`: „Fassung“ nennt noch den 4. Dezember 2026, der steirische Querschnitt
  jetzt den 23.
* `BgldBauG/Querschnitt.lean`, Rechtssatz L02: Nach dem abgebrochenen Zitat ist der Rest schwer lesbar („die in
  der demonstrativen Aufzählung … nenne“). Der Rechtssatz spricht von der Aufzählung von Vorhaben, „an denen
  keine baupolizeilichen Interessen bestehen“; das ist der tragende Teil und fehlt.
* `BgldBauG.verfahren_setzt_nein_voraus`: Bewiesen ist nur, dass `verfahren`, wo es antwortet, mit der Antwort
  unter `nein` übereinstimmt. Dass die Liste das voraussetzt, folgt aus dem Wortlaut, nicht aus dem Satz.

## Nachgeprüft ohne Fund

* Lesart „`hoehe` ist die Firsthöhe“: unter „Nicht modelliert“ ausgewiesen.
* „Über 40 m² kein Nebengebäude, daher § 19 Z 1“: folgt aus § 4 Z 47, § 19 Z 1, § 20 Z 2 lit d.
* Gesamtfläche mehrerer Nebengebäude (§ 21 Abs 1 Z 2 lit g): ausgewiesen.
* Als ohne Wirkung behandelt und bestätigt: § 33 Stmk. BauG (Ablauf des vereinfachten Verfahrens), § 18 Bgld.
  BauG (mündliche Verhandlung), Übergangsbestimmungen des Bgld. BauG (anhängige Verfahren, Inkrafttreten).
* 2003/06/0064: Die Gerätehütte (11 x 2 m, 1 m von der Grenze) war gemeldet; der VwGH hält sie ohne Zulassung
  nach § 13 Abs 8 für vorschriftswidrig. Die Übertragung auf den heutigen Abs 4 ist als Anwendung bezeichnet.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| G1 (`stellen.py`, `@key`) | Beide neuen `@key`-Marken entfernt; die Querschnitte beanspruchen keine vollständige Zuordnung der Absätze. |
| F1 (`site/befunde.md`) | Satz über das vereinfachte Verfahren der Steiermark gestrichen. |
| F2 (außerhalb des Baulands) | Als Aussage des Modells gefasst, die Meldefälle § 21 Abs 1 Z 1 und Z 2 lit m genannt. |
| F3 (Name) | `meldungVerletztAbstandFestgestellt`. |
| F4 (§ 21 Abs 1 Z 3) | Unter „Nicht modelliert“ genannt. |
| F5 (Stand, Korrektur) | Einträge für §§ 4 und 41 mit Hash in `stand/`; Zeile in `CORRECTIONS.md`. |
| Klasse 4 | `Fragen/BauenGrenzen.lean` ohne Klammer, Fassungsdatum in `GartenhausGrenzen.lean` ergänzt, Rechtssatz L02 wörtlich, Satz umbenannt in `verfahren_stimmt_mit_beurteilung_nein`. |
