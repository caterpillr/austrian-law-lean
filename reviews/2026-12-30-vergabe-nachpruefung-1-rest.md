# Review: Nachprüfung von Vergaben in Oberösterreich, Tirol und Wien

Geprüft gegen `OÖ-20000435.txt`, `Tir-20000737.txt`, `Wr-20000606.txt` (Fassung 30. 12. 2026), erst nur der Text, dann die Module.
Klasse 1 = falsches Ergebnis, 2 = fehlende Bedingung oder Ausnahme, 3 = Formulierung. Die Funde 1, 2, 3, 5, 6 und 10 sind mit `#eval` nachgerechnet (bei 2 und 3 für OÖ).
Kurz: OoeF, TirF, WienF = `…/Fristen.lean` der Module `OoeVergaberechtsschutz`, `TirVergabenachpruefung`, `WienVergaberechtsschutz`.

## Befunde

1. **Klasse 1.** WienF, `entscheidungFeststellung`. § 30 Abs 2 setzt die sechs Wochen nur für „§ 28 Abs. 1 Z 2 bis 4 und Abs. 2“ (Z 5 nur im Verfahren
   nach § 8 Abs 4 Z 3). Die Funktion hat keine Antragsart: Einlangen 2. 6. 2026, Entscheidung 1. 9. 2026 ergibt `nein`, auch für Z 1, wo keine Frist gilt.
2. **Klasse 1.** OoeF und TirF, `entscheidungNichtigerklaerung`, `entscheidungFeststellung`, `entscheidungEinstweilig`: kein COVID-Ausschluss, obwohl der
   gemeinsame Kopf (`LandesVergabe/Nachpruefung.lean`) Entscheidungsfristen bis 30. 4. 2020 als gehemmt führt. OÖ, Einlangen 1. 4. 2020, Entscheidung
   10. 6. 2020: `nein` (mit Hemmung liefe die Frist erst ab Mai).
3. **Klasse 1.** OoeF/TirF, `feststellungsEnde`, `abs9Ende`/`abs7Ende`: `covidBetroffenAntrag` (Grenze 5. 4. 2020) statt `covidBetroffen` (30. 4.), das die
   Länder-Schwestern für Feststellungen nehmen (`LandesVergabe/Feststellung.lean`). OÖ, Kenntnis 20. 4. 2020, Antrag 28. 10. 2020: `nein`. Die Köpfe sagen
   zudem, jede Frist im Zeitraum 22. 3. bis 30. 4. ergebe `none`; das stimmt nicht.
4. **Klasse 2.** Alle drei, `feststellungsEnde`: Verfahrenshilfe fehlt und steht nicht unter „Nicht modelliert“. OÖ § 21a Abs 2, Tir § 4 Abs 2, Wien § 9
   Abs 2: die Antragsfrist „beginnt“ erst mit Zustellung des Bestellungsbeschlusses und der Unterlagen. Das Modell sagt dann fälschlich verspätet.
5. **Klasse 2.** OoeF/TirF, `mutwillenstrafeImRahmen`: OÖ § 21 und Tir § 23 Abs 4 gelten nur „im Nachprüfungsverfahren und im Verfahren zur Erlassung einer
   einstweiligen Verfügung“. Die Bedingung fehlt in Eingabe und Docstring; für ein Feststellungsverfahren wäre `true` bei 20.000 € falsch (dort § 35 AVG).
6. **Klasse 2.** Alle drei, `abs9Ende`/`abs7Ende`/`abs6Ende`: `ausnahme` wirkt auf jede Antragsart. OÖ § 16 Abs 10, Tir § 21 Abs 8, Wien § 31 Abs 7 gelten
   nur für Anträge nach Z 2. `sonst` ist als Z 3 oder 4 definiert und gibt bei `.offen` trotzdem `offen` statt des feststehenden Ergebnisses.
7. **Klasse 2.** Alle drei, `antragsEnde`, `direktEnde`: die Grenze „bis zur Zuschlagserteilung bzw. bis zur Widerrufserklärung“ (OÖ § 3 Abs 1, Wien § 18
   Abs 1, Tir § 9) fehlt, obwohl `mitZuschlagsgrenze` im gemeinsamen Baustein bereitsteht; auch nicht als nicht modelliert genannt. `frage_oo_post_frist`
   und `frage_ti_elektronisch` antworten „bis …“ ohne diesen Vorbehalt.
8. **Klasse 2.** Köpfe, „Nicht modelliert“: „keine Frist mit Tag“ ist falsch. Einwendungen binnen zehn Tagen bei sonstigem Verlust der Parteistellung: OÖ § 6
   Abs 3 (Kopf: „§ 5 bis § 11 … keine eigene Frist“), Tir § 13 Abs 3 (Kopf: „§ 11 bis § 17 … keine Frist“), Wien § 22 Abs 3 (Kopf: „§ 18 bis § 23“).
   Wien zählt auch § 28 dazu; § 28 Abs 4 hat sechs Wochen, längstens sechs Monate (bei OÖ § 12 Abs 4 und Tir § 18 Abs 4 richtig genannt).
9. **Klasse 1.** `Fragen/VergabeNachpruefungLaender.lean`, `frage_oo_bieter_30_tage`: „Mitteilung der Zuschlagsentscheidung“. Die 30 Tage des § 16 Abs 9 Z 1
   laufen ab der Mitteilung nach § 144 Abs 2 bzw. § 306 Abs 2 BVergG, also über den erteilten Zuschlag (so wörtlich Wien § 31 Abs 6 Z 1: „Mitteilung der
   Zuschlagserteilung“). Wer ab der Zuschlagsentscheidung rechnet, bekommt ein falsches Datum; „Zuschlag am selben Tag“ passt dazu nicht.
10. **Klasse 2.** Alle drei, Fall `sonst` (Satz 1): „binnen sechs Monaten ab dem auf die Zuschlagserteilung folgenden Tag“. Das Modell rechnet Zuschlag
    plus sechs Monate. Zählt man ab dem Folgetag, weicht es am Monatsende ab: Zuschlag Mi 30. 9. 2026, Modell Ende Di 30. 3. 2027 und am 31. 3. `nein`;
    Lesart ab 1. 10. reicht bis 31. 3. oder 1. 4. Die Lesart ist genannt, aber hart verdrahtet, ohne Gegenbeispiel-Satz und nicht `offen`.
11. **Klasse 2.** TirF, `abs7Ende`, `.nichtBieterZ2` mit Zuschlag vor 1. 3. 2019: `none` („zweite Fassung … nicht abgeglichen“). § 28 Abs 4 gibt die
    Fassung der Z 2 im Text: ebenfalls 30 Tage ab erstmaliger Verfügbarkeit der Bekanntgabe. Das Ende wäre berechenbar.
12. **Klasse 3.** WienF, Kopf „Geltungsbeginn“: „alle Funktionen die Eingabe `einleitung` … (Mutwillensstrafe: `none`)“, aber `mutwillenstrafeImRahmen`
    hat keine `einleitung` und liefert `Bool`. Ebenso OoeF: „vor dem 5. Oktober 2018 liefern die Funktionen `none`“, die Mutwillensstrafe nicht.
13. **Klasse 3.** TirF und WienF, Geltungsbeginn: Tir § 28 Abs 2 und Wien § 34 Abs 3 knüpfen nur für anhängige Verfahren und beendete Vergabeverfahren an
    die Einleitung an, nicht für jeden neuen Antrag. `none` ist vorsichtig; „Maßgeblich ist … die Einleitung“ sagt mehr als der Text.
14. **Klasse 3.** Verweise ins Leere: OoeF „§ 4 Abs 3 bis 7“ (§ 4 hat drei Absätze); TirF „§ 10 Abs 4 bis 6“ (§ 10 hat drei). TirF, Docstring von
    `entscheidungNichtigerklaerung` nennt einen Parameter `monate`, den es nicht gibt. `frage_ti_elektronisch`: „nach dem 22. August“, Code: ab diesem Tag.

## Ohne Befund

10/15 Tage, Direktvergabe, sechs Monate Feststellung, 30 Tage, Entscheidungsfristen samt 15 Tagen, Wien 42 Tage ab dem letzten Einwendungstag,
1 %/20.000 € und 40.000 € (nur Tir) stimmen mit dem Text. Die Lesart Satz 1 für Nicht-Bieter mit Z 3/4 folgt aus dem Wortlaut („Abweichend“ erfasst
nur die genannten Fälle). „Gewahrt, wenn abgesendet“ steht ausdrücklich nur beim Satz zur einstweiligen Verfügung und ist sonst als Lesart genannt.
Die Cent-Rechnung ist sachgerecht.

## Erledigung

Die Module wurden neu aufgebaut (gemeinsamer Kern `LandesVergabe/Fristkern.lean`); in der Reihenfolge der Funde oben behoben sind: die
Antragsarten bei der Wiener Feststellungsentscheidung, die Hemmung bei Entscheidungsfristen und die COVID-Grenze bei Feststellungsfristen,
die Verfahrenshilfe, die Verfahrensart bei der Mutwillensstrafe, die Ausnahme nur für Z 2, die Zuschlagsgrenze, die Einwendungsfristen,
die Frage zur Zuschlagserteilung, die Spanne beim Fristbeginn am Folgetag, Tirols § 28 Abs 4 und die Kopftexte. Eine zweite
Gegenprüfung steht in `2026-12-30-vergabe-nachpruefung-1-rest-b.md`.
