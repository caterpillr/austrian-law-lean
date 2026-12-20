# Review: Jugendschutz, Grenzminute als Lesart (20. 12. 2026)

Geprüft: `AustrianLawLean/Jugendschutz/AusgehzeitenGrenzminute.lean`, `AustrianLawLean/Fragen/JugendschutzGrenzminute.lean`, gegen
`AustrianLawLean/Jugendschutz/Ausgehzeiten.lean` und die neun Ländermodule (`WrJSchG.Ausgehzeiten`, `BgldJSchG.Querschnitt`, `KJSG.Querschnitt`,
`NOeJG.Querschnitt`, `OoeJSchG.Querschnitt`, `SJG.Querschnitt`, `StJG.Querschnitt`, `TJG.Querschnitt`, `VbgKJG.Querschnitt`). Gebaut:
`lake build AustrianLawLean.Fragen.JugendschutzGrenzminute --wfail` grün. Kein RIS-Abruf nötig (Wortlaute stehen in den Modulköpfen).

## Ergebnis

Klasse 1 (Modellfehler): 0. Klasse 2 (Aussage über den Beweis hinaus): 3. Klasse 3 (Lesart, Kennzeichnung, Konsistenz): 2. Klasse 4 (Prosa, Form): 2.

Bestätigt: Die Tabelle in `erlaubteZeitG` stimmt mit allen neun `erlaubteZeit` überein (Standard 5:00 bis 23:00 / 5:00 bis 1:00; Oberösterreich
22:00 / 0:00; Salzburg 21:00 / 23:00 / 1:00), zudem als Satz `erlaubteZeitG_erlaubt`. `lesartFassung` trägt die Wortlaute: Wien, Burgenland, Niederösterreich
(„erlaubt“), Steiermark („Der Aufenthalt ist erlaubt“), Oberösterreich („erlaubt“) gegen Kärnten („verboten“), Salzburg („nicht erlaubt“), Tirol, Vorarlberg
(„nicht aufhalten“). Sie ist in Kopf und Docstring als Lesart gekennzeichnet.

## Klasse 2

1. `ooe_nicht_strenger_als_tirol` und der Befund „Oberösterreich ist dann nicht mehr strenger als jedes Land der Standardgruppe“ (Kopf und Docstring): Der
   Satz zeigt nur ein Land (Tirol) an einer Minute (5:00 Uhr, 13 Jahre). „Jedes Land der Standardgruppe“ stimmt für Wien, Burgenland, Niederösterreich und
   Steiermark gerade nicht (dort bleibt Oberösterreich strenger, `ooe_strenger_als_standard`), und auch gegenüber Kärnten, Tirol und Vorarlberg bleibt es bis
   auf 5:00 Uhr strenger (`ooe_strenger_als_standard_fassung`). Die Überschrift behauptet mehr als bewiesen und widerspricht dem nächsten Satz. Besser:
   „Die Ordnung Oberösterreich strenger als Standard bricht gegenüber Kärnten, Tirol und Vorarlberg an der Minute 5:00 Uhr.“
2. Kopf, Abschnitt „Was fehlte“: „Dieses Modul beweist beides“. Bewiesen sind Monotonie (`erlaubteZeitG_monoton`), `standard_gleichG` und die beiden
   `…_strenger_als_standardG`. Nicht bewiesen sind die echte Strenge (`ooe_echt_strenger`, `salzburg_echt_strenger`), die Unvergleichbarkeit von
   Oberösterreich und Salzburg und `laender_gleich_gdw` für `erlaubteZeitG`. Entweder „Monotonie und Gleichheit der Standardgruppe“ schreiben oder die
   Sätze nachliefern.
3. `frage_aelter_nie_strenger_lesart`: Die Antwort nennt „bei jeder Lesart“ und „sowie in der Lesart nach der Fassung“. Der Satz beweist nur die beiden einheitlichen
   Lesarten (`g : Grenzminute`); die Fassungs-Lesart steht in `erlaubteZeitFassung_monoton`, nicht in diesem Satz. Entweder `erlaubteZeitFassung`-Fall als
   zweiten Teil in den Satz aufnehmen oder die Antwort kürzen („in beiden einheitlichen Lesarten“; „jede Lesart“ ist nicht mehr als diese zwei).

## Klasse 3

4. `Jugendschutz/Ausgehzeiten.lean` (Kopf, Absatz „Lesart der Grenzen“) sagt weiter „nicht bewiesen“ und „das beweist dieses Modul nicht“, ohne Verweis auf
   `AusgehzeitenGrenzminute`. Beim Berühren nachziehen (Verweis; die dort genannten Grenzminuten 23:00, 1:00, 5:00 sind nur für die Standardgruppe vollständig,
   das neue Modul nennt zusätzlich 0:00, 21:00, 22:00 für Oberösterreich und Salzburg).
5. `lesartFassung` hat den Auffangzweig `| _ => .erlaubt`. Das ist eine stille Voreinstellung der Lesart: Käme ein zehntes Land (oder ein Umbau von
   `Bundesland`), bekäme es unbemerkt `.erlaubt`. Die fünf Länder ausdrücklich aufzählen (Hausregel zu Voreinstellungen, „offene Lesarten nicht im Code
   entscheiden“). Ferner: Der Kopf von `KJSG.Querschnitt` beschreibt Kärnten als „erlaubt 5:00 bis 23:00“ modelliert, während `lesartFassung` Kärnten
   als `.verboten` führt; kein Fehler, aber im Kopf des neuen Moduls einen Satz dazu (Kärnten wird hier gegen die Einheitslesart des Ländermoduls umgelesen).

## Klasse 4

6. `ab`, `bis` und `zeitG` sind sehr allgemeine Namen im Namensraum `Jugendschutz` (Satznamen sind projektweit eindeutig zu halten; `ZPO/Inkrafttreten636.lean`
   hat ein `bis`, derzeit anderer Namensraum). Besser `abG`, `bisG` oder `Grenzminute.ab`.
7. `ooe_strenger_als_standard_fassung`: Docstring „…, es sei denn, die Uhrzeit ist 5:00 Uhr und das Land liest offen; unter 16 Jahren“ ist verschachtelt; der
   Satz sagt: Bei Abweichung gelten `t.minute = 300`, `alter < 16` und Lesart `.verboten`. So schreiben.

## Fragen (Punkt 4)

* `frage_dreizehn_um_2300`: Antwort-Beginn „Offen, das hängt an der Lesart“ ist richtig und trägt die Annahme (Wien erlaubt-, Tirol verbotene Fassung); „eine
  Entscheidung dazu wurde nicht gesucht“ ehrlich. In Ordnung.
* `frage_dreizehn_um_2230`: Antwort „Nein“ trägt, „(im Modell)“ steht da; „unterscheiden sich nur an den Minuten …“ ist bewiesen als „stimmen außerhalb überein“,
  nicht, dass sie an jeder der sechs Minuten für jedes Land und Alter abweichen. Der Wortlaut ist vertretbar.
* Annahmen (ohne Begleitung, Heimweg, Ausnahmen) stehen im Kopf der Fragendatei, nicht in den einzelnen Fragen; für Frage 1 („allein auf der Straße“) genügt das.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | Befund und Docstring zu `ooe_nicht_strenger_als_tirol` auf Tirol und die Minute 5:00 Uhr beschränkt; Verweis auf `ooe_strenger_als_standard_fassung` für die übrigen Länder |
| 2 | Kopf nennt jetzt genau, was für `erlaubteZeitG` bewiesen ist (nicht echte Strenge, nicht Unvergleichbarkeit) |
| 3 | Antwort in `frage_aelter_nie_strenger_lesart` auf die beiden einheitlichen Lesarten beschränkt, Fassungs-Lesart mit Verweis auf `erlaubteZeitFassung_monoton` |
| 4 | Kopf von `Jugendschutz/Ausgehzeiten.lean` verweist auf das neue Modul |
| 5 | `lesartFassung` zählt alle neun Länder auf; Satz zu Kärnten im Kopf |
| 6 | `ab`, `bis` umbenannt in `abG`, `bisG` |
| 7 | Docstring von `ooe_strenger_als_standard_fassung` neu gefasst |
