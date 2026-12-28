# Review: Salzburger L-VBG 2000, Teilzeit, Karenz, Auszeiten, Entgelt (§§ 22a, 22b, 35 bis 41c, 50, 53, 55), 28. 12. 2026

Geprüft: `SbgLVBG/Teilzeit.lean`, `SbgLVBG/Karenz.lean`, `SbgLVBG/Auszeiten.lean`, `SbgLVBG/Entgelt.lean`,
`Fragen/SbgLandesdienstAuszeiten.lean`. Zuerst wurden Gesetzestext, Fragen und Signaturen für sich gelesen, dann die Modelle.
Nicht mit Lean nachgerechnet; die Ergebnisse folgen aus den Definitionen. Die Rechtsprechung wurde nicht abgefragt, Inkrafttretensdaten
nur gegen die §§ 82 bis 87 gehalten. Die wörtlichen Zitate „…“ der vier Module stimmen mit dem Gesetzestext überein.
Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Klasse 1: falsches Ergebnis

1. **`Karenz.bildungskarenzVereinbar` / `Teilzeit.bildungsteilzeitVereinbar`, Feld `inUnwirksamkeitszeit`.** § 35a Abs 2: „Für die Dauer
   eines in eine Bildungskarenz fallenden Beschäftigungsverbotes … ist die Vereinbarung über die Bildungskarenz unwirksam“; § 22a Abs 5
   verweist sinngemäß. Unwirksam ist die Vereinbarung nur für diese Dauer. Das Modell sagt zur ganzen Vereinbarung `nein` bzw. `false`.
   Gegenbeispiel: zwölf Monate Bildungskarenz, in die acht Wochen Zivildienst fallen: `some .nein`.
   Vorschlag: das Feld aus der Vereinbarkeit nehmen und eine eigene Funktion „an diesem Tag unwirksam“ führen.
2. **`Teilzeit.wechselZurKarenz`.** § 22a Abs 4: „Wurde in der Vereinbarung die höchstzulässige Dauer der Bildungsteilzeit von zwei Jahren
   nicht ausgeschöpft“. Maßgeblich ist die vereinbarte Dauer, das Modell rechnet mit der genutzten. Gegenbeispiel: 24 Monate vereinbart,
   nach 12 Monaten Wechsel: `wechselZurKarenz 12 6 0 true = true`, nach dem Wortlaut ist in der Vereinbarung nichts unausgeschöpft.
   Vorschlag: Parameter `vereinbarteMonate`; eine Lesart „genutzt“ höchstens als `offen`.
3. **`Auszeiten.hospizZuGewaehren`, weitere Freistellungen für Kinder.** § 41b Abs 1a: „noch zwei weitere Male eine Freistellung in der Dauer
   von jeweils höchstens neun Monaten“. Das Modell verlangt für neun Monate auch hier `verlaengert = true`.
   Gegenbeispiel: `hospizZuGewaehren ⟨2026,3,1⟩ true true true .krankesKind 9 1 false = some false`.
4. **`Auszeiten.hoechstAnzahl .sterbebegleitung = 1`.** Der Text begrenzt die Sterbebegleitung nur in der Dauer („je Anlassfall“), nicht in der
   Zahl. `vorher` zählt laut Docstring Freistellungen „aus demselben Grund“; wer früher einen anderen Angehörigen begleitet hat, bekommt ein
   sicheres `false`. Vorschlag: keine Anzahlgrenze bei Z 1, `monate` je Anlassfall.
5. **`frage_wiedereingliederung`.** Die Frage sagt „schon länger als drei Monate dabei“. § 22b Abs 1 Z 2 verlangt drei Monate „vor Beginn des
   Krankenstandes“. Wer vier Monate dabei ist, wovon sechs Wochen Krankenstand sind, erfüllt die Frage und nicht das Gesetz.
   Vorschlag: „schon vor dem Krankenstand mindestens drei Monate“. In der Antwort die Schriftform nennen.
6. **`Karenz.bildungskarenzVereinbar`, Geltungsbeginn 1. 3. 2023.** Nach § 87 Abs 28 Z 1 gilt § 35a Abs 1 in der Fassung LGBl Nr 15/2024
   erst ab dem Monatsersten nach deren Kundmachung, also 2024. Der Dateikopf nennt für `LSB40027959` „ab 1. 3. 2023“, und die Funktion
   antwortet schon für 2023. Vorschlag: Datum im RIS nachsehen (vermutlich 1. 3. 2024) und in Kopf, Funktion und Beispielen ändern.

## Klasse 2: Lücke

7. **`Entgelt.vorrueckungstermin`, § 83 Abs 3 bis 5.** Auf Bedienstete, die bei Kundmachung von LGBl Nr 99/2012 im Dienst waren und keinen
   Antrag gestellt haben, sind „die §§ 53 und 54 weiterhin in der am 31. Dezember 2003 geltenden Fassung anzuwenden“. Weder Eingabe noch
   ‚Nicht modelliert‘; die Funktion gehört gerade zu den alten Dienstverhältnissen.
8. **`Entgelt.vorrueckungstermin` und `frage_vorrueckung`, Karenzurlaub.** Nach § 36 Abs 1 zählt ein sonstiger Karenzurlaub nicht; er
   verschiebt den Termin. Weder Funktion noch Frage nennen die Annahme (keine nicht zählenden Zeiten). Die Frage bejaht sonst zu glatt.
9. **Sperrfristen sind keine Voraussetzung der Vereinbarkeit.** `wiedereingliederungVereinbar` gibt `.ja`, auch wenn die letzte vor einem
   Monat geendet hat (§ 22b Abs 3 letzter Satz, 18 Monate); `bildungsteilzeitVereinbar` gibt `true` ein Jahr nach dem letzten Antritt
   (§ 22a Abs 2, vier Jahre). Ebenso gibt `anspruchAngehoerige` für Z 3 `true` ohne die Grenzen des § 38 Abs 2 (einmal, ein bis drei
   Monate). Die Einzelfunktionen gibt es, die Docstrings sagen aber nicht, dass sie zusätzlich nötig sind. Vorschlag: einbeziehen.
10. **`Entgelt.haftbezug`, zweite Lesart.** „Von der Kürzung befreit sind jedoch jene Beträge, die … als unpfändbarer Freibetrag gelten“ kann
    auch heißen, dass nur der Teil über dem Freibetrag gekürzt wird. Bei Bezug 3 000 und Freibetrag 1 000 Euro: Modell 2 000, andere
    Lesart 2 333,33 Euro. Die Wahl steht nicht unter ‚Lesarten‘ und kein Satz zeigt den Unterschied.
11. **`Karenz.anspruchAngehoerige`, § 38 Abs 1 Z 3.** ‚gemäß Z 2‘ kann nur die Person meinen (Angehörige nach § 41b Abs 1 mit Pflegegeld).
    Das Modell entscheidet die offene Lesart fest und gibt ohne gänzliche Beanspruchung bei Demenz ein sicheres `false`; kein Satz zeigt den
    Unterschied. Vorschlag: für diesen Fall `offen`.
12. **`Entgelt.austrittsanspruch`.** § 50 Abs 3 begrenzt den Anspruch auf den Zeitraum bis zum Vertragsablauf oder zur ordnungsmäßigen
    Kündigung. Die Funktion hat keine solche Eingabe und gibt auch für `n = 100` das Entgelt. Verschulden des Dienstgebers steht nur im
    Docstring.
13. **`Karenz.spaetestesEnde`, ganze Monate.** Mit 119 Monaten und 20 Tagen früherem Urlaub ist die Grenze bei Antritt am 15. 2. 2026 noch im
    Februar erreicht; mit `119` kommt der 31. 3. 2026, mit `120` `none`. Vorschlag: frühere Zeiten in Monaten und Tagen, oder die Annahme nennen.
14. **§§ 22a, 22b ab 1. 7. 2027.** § 87 Abs 34 nimmt die §§ 21a bis 27 nicht vom Gesetz weg, sondern setzt sie in neuer Fassung in Kraft.
    `Teilzeit` (‚Geltungsbeginn‘) sagt „treten … außer Kraft“, der Kopf der Fragen „entfallen diese Bestimmungen“. Richtig: Die gelesene
    Fassung der §§ 22a, 22b endet; die §§ 35 bis 72 entfallen.

## Klasse 3: kleiner

15. **`Teilzeit.antrittRechtzeitig` und `Karenz.meldungRechtzeitig`** verschieben nach § 33 Abs 2 AVG (mit 24. Dezember). Die ‚Lesarten‘ von
    `Teilzeit` nennen § 903 ABGB, die von `Karenz` sagen zu § 38 Abs 4 nichts. Beispiel: Ende des Anlassfalls 24. 11. 2026, Antritt 28. 12.:
    `offen`; der AVG-Rahmen ist in einem privatrechtlichen Dienstverhältnis nicht angeordnet. Vorschlag: Rahmen des § 903 ABGB oder als Lesart
    ausweisen.
16. **§ 41a Abs 5 Satz 2** („Während der Dauer einer solchen Hemmung darf die Freistellung nicht angetreten werden“) ist weder Eingabe von
    `rahmenzeitPlan` noch unter ‚Nicht modelliert‘.
17. **`Karenz.angerechneteMonate`, `bisherAngerechnet`.** § 36 Abs 6 rechnet alle früher berücksichtigten Karenzurlaubszeiten an (außer
    kraft Gesetzes oder mit Rechtsanspruch), der Docstring nur solche „aus Abs 4 Z 2“.
18. **Modulköpfe ohne `## Rechtsprechung` und `## Befunde`** (Mindestumfang nach AGENTS.md); auch nicht gesagt, ob gesucht wurde.

## Klasse 4: Prosa

19. `Karenz`, ‚Nicht modelliert‘: `antragRechtzeitig` gibt es nicht (gemeint `zweiMonateRechtzeitig`); die Schwelle „mehr als drei Monate“
    des § 38 Abs 2 ist nicht modelliert.
20. `Auszeiten`, ‚Nicht modelliert‘: § 41a hat nur sieben Absätze; „8 bis 9“ sind § 50 Abs 8 und 9. In `Entgelt` fehlen dort § 50 Abs 5, Abs 8
    Sätze 2 bis 5 (Nebengebühren, Neuberechnung, Übergenuss) und Abs 9.
21. Alle vier Module: „§ 1 Abs 2 und 3“; Abs 2 ist entfallen. Die Verordnung nach § 2 kann ebenfalls Gruppen ausnehmen.
22. Fristen und Meldepflicht (§ 22b Abs 5, § 35b Abs 2, § 38 Abs 4) fehlen auf den Übersichtsseiten; `stand/` hat für die neuen Module noch
    keine Einträge.

## Ohne Befund

* Grenztage: Jahrestage nach § 22a Abs 2 und § 35a Abs 1 (offen), § 35 Abs 3 (Monatsende, auch Antritt am Ersten), § 35b Abs 1 (28 und 31
  Tage), § 35b Abs 2 (zurückgerechnet), § 41a Abs 2 und 5, § 37 Abs 1, Außerkrafttreten der §§ 35 bis 55 am 30. 6. 2027.
* Lesarten: § 53 Abs 3 Satz 2 als Vorrückungstermin (sonst hätte der Satz keinen Sinn), § 36 Abs 3 nur Vorrückung, § 50 Abs 4
  Kalendertage (ausgewiesen), § 50 Abs 7 Ausschluss der Kinderzulage.
* Fragen zu Bildungsteilzeit, Frühkarenz, sonstigem Karenzurlaub, Pflegekarenz, Pflegegeldstufe 2, Rahmenzeit und Entgelt tragen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | § 35a Abs 2 (und § 22a Abs 5) macht die Vereinbarung nur für die Dauer unwirksam: eigene Funktionen `wirksamAnDiesemTag`, `bildungskarenzWirksamAnDiesemTag`; die Vereinbarkeit hängt nicht mehr daran. |
| 2 | `wechselZurKarenz` rechnet mit der vereinbarten Dauer. |
| 3 | `weitereFreistellungKind`: weitere Freistellungen für das Kind je höchstens neun Monate, ohne `verlaengert`. |
| 4 | Für die Sterbebegleitung keine Höchstzahl mehr. |
| 5 | Frage nennt drei Monate Dienst vor Beginn des Krankenstands. |
| 6 | § 35a: Antworten erst ab 1. 3. 2024; Abweichung zu den RIS-Metadaten im Kopf genannt. |
| 7, 8 | `vorrueckungstermin` hat die Eingaben `alteFassungWeiter` (§ 83 Abs 5) und `nichtZaehlendeZeiten` (§ 36): dann `none`. |
| 9 | Sperren von vier Jahren und 18 Monaten sind Teil der Vereinbarkeit; `anspruchAngehoerige` prüft § 38 Abs 2 für Z 3. |
| 10 | Zweite Lesart der Haftkürzung; `haftbezug` gibt bei Abweichung `none`. |
| 11 | Z 3 ohne gänzliche Beanspruchung ist `offen`. |
| 12 | `austrittsanspruch` endet mit dem Zeitraum (`bisEnde`). |
| 13 | `spaetestesEnde` gibt bei angebrochenen früheren Monaten `none`. |
| 14 | §§ 21a bis 27 erhalten ab 1. 7. 2027 eine neue Fassung (§ 87 Abs 34); Modul- und Fragenkopf berichtigt. |
| 15 | Docstring und Lesart zur Verschiebung an freien Tagen berichtigt. |
| 16 | `rahmenzeitPlan` hat die Eingabe `antrittInHemmung`. |
| 17, 19, 20, 21 | Texte berichtigt. |
| 18 | Abschnitte `## Rechtsprechung` und `## Befunde` in den Modulköpfen ergänzt. |
| 22 | Stand-Einträge kommen mit dem Integrationscommit; die Zeilen der Übersichtsseiten sind vorbereitet. |
