# Semantische Gegenprüfung: Materialien zum Stichtag 1. September, Kindergarten-Pflichtjahr (Issue #80)

Stand 23. 12. 2026. Gegenstand: Änderungen an `AustrianLawLean/NOeKGG/Anschluss.lean` (Abschnitt `## Materialien`, neuer Befund,
`Stichtagslesart`, `vereinbarungJahr`, `schulJahr`, `zweck_genau_dann`, `zweck_fuer_alle_gdw`, `noe_zweck_gdw`, Beispiele), an den Köpfen von
`AustrianLawLean/NOeKGG/Pflichtjahr.lean` und `AustrianLawLean/SchPflG/Schulpflicht.lean`. Zuerst wurden nur die Texte gelesen (Art. 5 der
Vereinbarung, § 19a NÖ KG 2006, § 2 SchPflG, ErläutRV 1494 BlgNR XXVII. GP zu Art. 5, Motivenbericht Ltg.-298/K-4-2009) und die Frage selbst
beantwortet, danach die Änderung verglichen. Keine Rechtsauskunft.

## Eigene Antwort vor dem Vergleich

| Geburtstag | Vereinbarung, Vollendung mit Ablauf des Vortags / erst am Geburtstag | NÖ KG § 19a | SchPflG § 2 Abs 1, Vortag / am Geburtstag und „folgend“ strikt danach |
|---|---|---|---|
| 31. 8. 2021 | 2026 / 2026 | 2026 | 2027 / 2027 |
| 1. 9. 2021 | 2026 / 2027 | 2026 | 2027 / 2028 |
| 2. 9. 2021 | 2027 / 2027 | 2027 | 2028 / 2028 |

Beim 31. 8. und 2. 9. liegt das Pflichtjahr in jeder Kombination unmittelbar vor der Schulpflicht. Beim 1. 9. nur, wenn Vereinbarung und
SchPflG gleich gelesen werden; bei NÖ nur, wenn das SchPflG den 1. September einschließt. Die Materialien geben den Zweck her: Die ErläutRV
richten das Alter an der Schulpflicht aus, um alle Kinder im letzten Jahr davor zu erfassen (Vereinbarung 2022, „Stichtag 31. August“); der
Motivenbericht nennt 2009 Kinder, die im Folgejahr schulpflichtig werden. Sie geben nicht her, wie „vollendet“ beim 1. September zu rechnen
ist, legen § 2 SchPflG nicht aus und betreffen nicht die heutige Wendung „bis inklusive 1. September“. Das deckt sich mit der Änderung.

## Ergebnis

Klasse 1: keine Funde. Die Zitate aus beiden Materialien stimmen wörtlich. Die vier Werte je Lesart sind richtig definiert, die drei neuen
Sätze sagen, was ihre Namen sagen, und bauen mit `--wfail`. Die Funde betreffen die erzeugte Modultabelle und die Reichweite der Prosa.

## Klasse 2: sachliche Widersprüche

**F1. `site/module.md` ist veraltet.** Die Zeile `-- Modultabelle:` in `NOeKGG/Anschluss.lean` nennt jetzt `zweck_fuer_alle_gdw`, die erzeugte
Datei wurde nicht neu geschrieben. `python3 tools/module_erzeugen.py --pruefen` meldet einen FEHLER, das Gate ist damit rot. Abhilfe:
`python3 tools/module_erzeugen.py` und die Datei mitcommitten.

## Klasse 3: überzogen oder unvollständig

**F2. „Für jedes Geburtsdatum“ lässt SchPflG § 2 Abs 2 aus, und die gelesene Fundstelle dazu fehlt.** Der neue Befund sagt, die Vereinbarung
erfasse bei gleicher Lesart „für jedes Geburtsdatum genau das Jahr vor der Schulpflicht“ (`zweck_fuer_alle_gdw`). `schulJahr` rechnet nur mit
dem Geburtstag. Gegenbeispiel: geboren am 20. 8. 2021, errechneter Termin 10. 10. 2021, Wunsch nach § 2 Abs 2: `vereinbarungErsterJahr`
gibt 2026, `SchPflG.Schulpflicht.beginnMitMKP` den 1. 9. 2028. Gerade diesen Fall nennen die ErläutRV zu Art. 5: ‚Auch frühgeborene Kinder,
die auf Wunsch der Eltern bzw. sonstigen mit der Obsorge betrauten Personen ein Jahr später eingeschult werden, sind in diesem zusätzlichen
Kindergartenjahr von der Besuchspflicht nicht umfasst.‘ Der Abschnitt `## Materialien` zitiert den Satz davor und lässt diesen weg; Art. 5
Abs 1 selbst enthält die Ausnahme nicht. Vorschlag: im Befund und bei den Sätzen ‚ohne § 2 Abs 2 SchPflG‘ ergänzen, den Satz der ErläutRV
unter `## Materialien` aufnehmen und die Abweichung zum Wortlaut nennen (oder unter `## Nicht modelliert` führen). Dieselbe Einschränkung
gilt für den schon vorhandenen Befund zu `vereinbarung_letztes_jahr_vor_schule`.

## Klasse 4: kleinere Unschärfen

**F3. `Stichtagslesart.ausschliesslich` braucht beim SchPflG zwei Annahmen.** Der Doc-Kommentar sagt „erst der Geburtstag zählt“. Für
`schulJahr .ausschliesslich` (2028 beim 1. 9. 2021) muss außerdem „folgenden 1. September“ den Tag der Vollendung ausschließen. Bei Vollendung
am Geburtstag und „folgend“ einschließlich dieses Tages käme 2027 heraus. `Pflichtjahr.lean` nennt diese zweite Annahme (‚nach dem
Geburtstag‘), der neue Kommentar sollte es auch. Dazu passt ein Hinweis, dass `Grundlagen/Lebensalter.lean` mit VwGH 84/03/0354 die Zählung am
Geburtstag kennt und für Pflichten ‚bis zur Vollendung‘ die Frage offen lässt.

**F4. „Erfasst genau das Jahr“ betrifft nur den Beginn.** Die Sätze vergleichen das erste Pflichtjahr. Das Ende nach Art. 5 Abs 1 Satz 2 („bis
zum 31. August nach Vollendung des sechsten Lebensjahres“), bei dem sich beim 31. August und 1. September dieselbe Zählfrage stellt, ist nicht
modelliert. Der Befund sollte ‚das erste Pflichtjahr ist genau das Jahr vor der Schulpflicht‘ sagen.

**F5. „Materialien … wurden nicht gefunden“ ohne Suche.** Zur heutigen Wendung ‚inklusive‘ (`Anschluss.lean`, `Pflichtjahr.lean`) steht nicht,
wo gesucht wurde. Eine halbe Zeile (durchsuchte Seite, Gesetzgebungsperiode oder Novelle) macht die Aussage prüfbar.

## Geprüft und in Ordnung

* ErläutRV-Zitat und Motivenbericht-Zitat wörtlich im Text der Materialien. Der Motivenbericht führt tatsächlich § 19a ein.
* `LNO40049918` gilt ab 1. September 2020 (RIS-Abruf zum 31. 8. 2020: noch `LNO40040961` mit „bis zum 31. August … vollendet“; zum 1. 9. 2020:
  neue Fassung).
* `vereinbarungJahr`, `schulJahr`: Grenzfälle 31. 8., 1. 9., 2. 9. wie in der Tabelle oben. `zweck_genau_dann` ist eine echte Äquivalenz,
  `zweck_fuer_alle_gdw` und `noe_zweck_gdw` ebenso. Die neuen Namen sind eindeutig.
* Der Befund kennzeichnet den Schluss als Schluss des Modells und sagt, dass der Zweck die Vereinbarung betrifft, nicht die Auslegung des
  SchPflG. Für NÖ ruht er auf dem Zweck von 2009, was der Abschnitt `## Materialien` offenlegt.
* `Schulpflicht.lean`: Die Ergänzung behauptet nicht mehr als die Quellen.
* Judikaturabfrage `"SchPflG §2"` beim VwGH wiederholt: 10 Treffer wie im Prüfblatt und im Modulkopf. Gezeigt wurden nur Kennungen und Normen;
  die Rechtssatztexte wurden hier nicht neu gelesen (die Aussage zu 2008/10/0332 steht wörtlich im Modul).
  Die anderen Abfragen des Prüfblatts wurden nicht wiederholt. Die Grenztage des Prüfblatts stimmen mit der Tabelle oben überein.
* `tools/zitate.py` für `Anschluss.lean` und `tools/hinweise.py --nur-fehler` ohne Fehler. Das übrige Gate wurde nicht ausgeführt, eine
  Mutationsprüfung nicht gemacht.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | `site/module.md` mit `tools/module_erzeugen.py` neu erzeugt. |
| F2 | In `NOeKGG/Anschluss.lean` Einschränkung auf den Schulbeginn ohne § 2 Abs 2 SchPflG in beiden Befunden und bei `zweck_genau_dann`; Satz der Erläuterungen zu Frühgeborenen unter Materialien ergänzt. |
| F3 | Doc-Kommentar von `Stichtagslesart` nennt, dass „folgend“ in der ausschließlichen Lesart den Tag der Vollendung ausschließt. |
| F4 | Befund spricht vom ersten Pflichtjahr; Art. 5 Abs 1 Satz 2 als nicht berührt genannt. |
| F5 | Ort und Datum der Suche nach den Materialien von 2020 genannt. |
