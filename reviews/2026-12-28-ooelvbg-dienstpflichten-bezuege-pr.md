# Review (vor dem PR): Oö. LVBG §§ 10a, 13, 14, 15, 28, 30a bis 30d, 79 Abs 3, 80 Abs 7

Zweite semantische Gegenprüfung vom 28. 12. 2026. Zuerst wurden die Fragen und Grenzfälle aus dem gespeicherten Wortlaut
beantwortet, danach wurde mit den fünf Modulen und `Fragen/OoeLandesdienstBezuege.lean` verglichen. Zusätzlich gelesen: die
Vorfassungen der §§ 10a, 14 und 28 sowie §§ 2, 61, 72a, 81 aus der gespeicherten Gesamtfassung. Keine eigene RIS-Abfrage, kein
Build. Keine Rechtsauskunft.

**Antworten:** Die sechs Antworten der Fragen stimmen mit der eigenen Lösung überein, die zum Landtagsmandat nur bei
Vollbeschäftigung (1.2). Die Beträge 13 Wochen, 400 und 291 Euro, 10 und 5 %, die Staffel des § 28 Abs 4, 50 %, 90/180 und
45/90 Stunden, 8/16/78 Stunden stimmen mit dem Wortlaut überein.

## Klasse 1 (falsches Rechtsergebnis)

**1.1 `OoeLVBG/Zuteilung.lean:80`, `dauerZulaessig`: sicheres „nein“ über 456 Tagen auch bei mehreren Kalenderjahren.**
§ 10a Abs 2: „im Kalenderjahr 13 Wochen“; Abs 3: „Eine darüber hinausgehende Dienstzuteilung ist bis zur Dauer von einem Jahr
[…] zulässig“. Die Grenze 456 = 365 + 91 rechnet die 13 Wochen nur einmal ab. Unter der zweiten Lesart, die das Modul offen
hält (nur der Teil über 13 Wochen wird gemessen), sind sie je Kalenderjahr abzuziehen. Gegenbeispiel: `[365, 92]`, Betrieb
verlangt es: über den 13 Wochen liegen 274 + 1 = 275 Tage, das Modell sagt `.nein`. Auch der in
`zulaessig_ohne_zustimmung_beispiele` bewiesene Fall `[300, 157] = some .nein` ist so falsch entschieden (275 Tage).
Korrektur: Obergrenze `365 + (z.tageJeKalenderjahr.map (min · 91)).sum`; das Beispiel ersetzen (etwa `[366, 182]`, Summe 548 >
547) und die Zahl „456“ in Kopf (Zeile 33) und Docstring (Zeile 76) anpassen.

**1.2 `OoeLVBG/Mandat.lean:69`, `freistellungGenuegt`: `some false` für Teilzeitbeschäftigte.**
§ 30a Abs 1: „in dem von ihm beantragten prozentuellen Ausmaß der regelmäßigen Wochendienstzeit […], wobei das Ausmaß seiner
Dienstverpflichtung 50% der regelmäßigen Wochendienstzeit nicht überschreiten darf.“ Begrenzt ist die verbleibende
Dienstverpflichtung, nicht die Freistellung. Gegenbeispiel: Teilzeit 60 %, Freistellung 10 %, verbleibend 50 %: zulässig, das
Modell sagt `some false`. Korrektur: Parameter `beschaeftigungProzent` (Ergebnis `beschaeftigung - freistellung ≤ 50`) oder
„vollbeschäftigt“ als Voraussetzung in Docstring, Befund (Zeile 34) und Frage (`Fragen/OoeLandesdienstBezuege.lean:45`) nennen.

## Klasse 2 (irreführend)

**2.1 `OoeLVBG/Zuteilung.lean:67`: „§ 81 Abs 3 (Nachtarbeit)“ gibt es so nicht.** § 81 Abs 3 lautet: „§ 51 Abs. 3 Oö. LBG ist
nicht auf Sachverhalte anzuwenden, die sich vor Inkrafttreten […] ereignet haben.“ Die Ausnahme für Nachtarbeiter steht nur in
§ 23e Abs 3. Korrektur: „oder § 81 Abs 3“ streichen und „(Nachtarbeit)“ zu § 23e Abs 3 setzen.

**2.2 `OoeLVBG/Nebenbeschaeftigung.lean:159`, `darfAusgeuebt`: „nein“ trotz vorläufiger Genehmigung.** § 14 Abs 6a lässt die
vorläufige Genehmigung durch Weisung zu, Abs 7: „gilt […] vorläufig als erteilt“. Die Funktion kennt nur `genehmigt`; wer die
Fiktion hat (`vorlaeufigErlaubt = some .ja`) und `genehmigt := false` setzt, bekommt `some .nein`. Korrektur: im Docstring
sagen, dass `genehmigt` die vorläufig erteilte (Abs 6a, 7) einschließt, oder `vorlaeufigErlaubt` als Eingabe einbeziehen.

## Klasse 3 (kleinere Punkte)

**3.1 `Nebenbeschaeftigung.lean:187`, `ein_grund_genuegt`:** Docstring „Schon ein einziger zutreffender Grund verbietet“,
bewiesen ist nur `befangenheit = .ja`. Korrektur: Hypothese als Disjunktion über alle fünf Felder.

**3.2 `Jubilaeum.lean:91`, `grenzen_doppelt`:** Docstring „an den vollen Jahren 1 bis 8“ (Befund Zeile 29 „an jeder“),
bewiesen sind 1, 2 und 8. Korrektur: die Jahre 3 bis 7 als Beispiele ergänzen.

**3.3 `Nebenbeschaeftigung.lean:116`, `zuGenehmigen`:** § 14 Abs 7: „erforderlichenfalls unter Bedingungen, Befristungen oder
Auflagen - zu erteilen“. Das sichere `.nein` gilt nur, wenn auch Auflagen den Grund nicht beseitigen. Als Lesart der
Eingabe `Hindernisse` nennen.

**3.4 `Nebenbeschaeftigung.lean:75`, `istNebenbeschaeftigung`:** ohne Stichtag. Die Ausnahmen des Abs 1 Satz 3 (politische
Funktionen usw.) fehlen in der Vorfassung bis 31. 12. 2014 (`LOO40011649`). Im Kopf unter „Geltungsbeginn“ nennen.

**3.5 `Bezuege.lean:115` und `:137`, `kuerzungBesteht`, `kuerzungBeginn`:** weder `gg2001` noch eine Zeitgrenze (auch 1995
gibt es ein sicheres Datum), anders als die übrigen Funktionen zu § 15. Als Voraussetzung in die Docstrings.

**3.6 `Bezuege.lean:102`, § 25c Abs 7:** „Ansprüche aus Zeitwertkontoguthaben sind nicht nach § 15 Abs. 4 […] zu kürzen.“
Die Ausnahme fehlt; unter „Nicht modelliert“ nennen.

**3.7 `Mandat.lean:123`, `freistellungStunden`:** „wird nur in vollen Stunden gewährt“ folgt nur aus dem Typ `Nat`; eine freie
Zeit von 37,5 Stunden (`freieZeit` bei fünf Monaten) kann nicht eingesetzt werden, eine Rundung nennt das Modell nicht.
Docstring entsprechend einschränken.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 | Behoben: Die Grenze ist ein Jahr zuzüglich je Kalenderjahr höchstens 91 Tage, darunter `offen`; Beispiele auf beiden Seiten. |
| 1.2 | Behoben: `freistellungGenuegt` hat das Beschäftigungsausmaß als Eingabe; die Frage setzt Vollbeschäftigung voraus. |
| 2.1 | Behoben: § 81 Abs 3 gestrichen. |
| 2.2 | Behoben im Doc-Kommentar: `genehmigt` schließt die vorläufige Genehmigung ein. |
| 3.1, 3.2 | Behoben: Satz über alle fünf Gründe; Beispiele für die Jahre 1 bis 8. |
| 3.3 bis 3.7 | Behoben in Doc-Kommentaren, Geltungsbeginn und „Nicht modelliert“. |

Diese Korrekturen wurden durch Build und Gate geprüft, nicht von einem weiteren Reviewer.
