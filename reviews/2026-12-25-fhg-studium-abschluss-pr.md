# Review vor dem Pull Request: FHG, Studienumfang, Abschluss, Antritte

Datum: 25. Dezember 2026. Gegenstand: `AustrianLawLean/FHG/Studium.lean`, `FHG/Abschluss.lean`, `FHG/Antritte.lean`, die Änderungen an
`FHG/Pruefungen.lean` und `Fragen/Fachhochschule.lean`. Vorgehen: zuerst eigene Antworten und Grenztage aus dem Gesetzestext (geltende und
frühere Fassungen, §§ 26 und 27), dann Vergleich mit dem Code; das frühere Review erst am Ende gelesen. Kein Lean-Build.

## Ergebnis

Klasse 1 (falsche Rechtsfolge durch verdrehte Ungleichung oder Rundung): kein Fund. Klasse 2 (Widerspruch, unehrlicher Typ): kein Fund. Die
Antworten der neuen Fragen beginnen mit Ja, Nein oder Offen und stimmen in ihrem Kern.

## Klasse 3: fehlende Prüfung

**P1.** `FHG/Studium.lean`, `jahresEctsZulaessig`: Die Funktion kennt die Zugangsbeschränkung nicht. Ab 2. Juli 2026 gibt sie für jeden nicht
berufsbegleitenden Studiengang mit weniger als 60 Punkten im Studienjahr `nein`. § 3 Abs 2 Z 2 letzter Satz (`NOR40278442`) erlaubt bei
Beschränkung nach § 4 Abs 4 vierter Satz, „die Anzahl der Anrechnungspunkte um bis zu 60“ zu reduzieren, und sagt nicht, wie sich die
Reduktion auf die Studienjahre verteilt. Beispiel: beschränkter Bachelor mit 150 Punkten in sechs Semestern, 50 je Jahr. `ectsZulaessig` hält
den Umfang für zulässig, `jahresEctsZulaessig .bachelor false 50` sagt `nein`. Vorschlag: Eingabe `zielgruppeBeschraenkt`; mit ihr und
`n < 60` `offen` (Lesart).

**P2.** `FHG/Antritte.lean`, „Geltungsbeginn“: Anders als in den Köpfen von `Studium.lean` und `Abschluss.lean` fehlen die
Diplomstudiengänge. Nach § 27 Abs 17 galt für ihre Studierenden bis 31. Dezember 2021 das FHStG in der Fassung BGBl. I Nr. 31/2018. Dessen
§ 13 Abs 6 (`NOR40201688`) kannte keine Ausnahme für geschlossene Fragen; `kopierRecht .geschlossen true` sagt für 2021 `nein`. Vorschlag: im
Kopf als Annahme nennen, dass Diplomstudiengänge nicht vorkommen.

## Klasse 4: Text

* **P3.** `FHG/Abschluss.lean`, `beurteilungZulaessig`: Der Docstring sagt nicht, dass die abschließende Gesamtprüfung ausgenommen ist. Für
  sie gilt die Skala des § 17 Abs 2; `beurteilungZulaessig (.note 1) .nein = .ja` betrifft sie nicht. Einen Satz ergänzen.
* **P4.** `Fragen/Fachhochschule.lean`, `frage_ohne_approbation`: „noch nicht approbiert“ kann auch „noch nicht beurteilt“ heißen. Zur
  Korrektur zurückgewiesen wird nach § 19 Abs 2 Satz 2 eine nicht approbierte Arbeit, nicht eine noch offene. Vorschlag: „wird sie nicht
  approbiert, geht sie mit einer Frist zur Korrektur zurück“.
* **P5.** `FHG/Abschluss.lean`, „Befunde“, Punkt zu `sperre_grenze`: „ein Antrag bis zum fünften Jahrestag ist zulässig“ liest sich als Frist
  für den Antrag; der ist anlässlich der Ablieferung zu stellen. Vorschlag: „eine beantragte Sperre bis zum fünften Jahrestag“.
* **P6.** `FHG/Antritte.lean`, „Rechtsprechung“: Der Schlusssatz beim Rechtssatz J02 („Die Bestimmung des Zitats ist § 126 StPO …“) ist
  unverständlich. Vorschlag: „Mit ‚dieser Bestimmung‘ ist § 126 StPO gemeint, nicht § 20 FHStG.“ Die Klammer „(`FHG §18`: Justiz 0, sonst
  ohne Treffer)“ in der Abfrageliste darüber ebenso streichen oder ausschreiben.

## Geprüft ohne Fund

* Grenztage 31. Dezember 2020 / 1. Jänner 2021, 30. September / 1. Oktober 2021, 30. Juni / 1. Juli 2024, 1. / 2. Juli 2026, fünfter
  Jahrestag samt 29. Februar, Semester- und Lehrveranstaltungsbeginn.
* `ectsZulaessig`, `bachelorEinrichtbar`, `curriculumPraktikum`, `einstellungsfrist`, `masterAbschluss`, `bachelorAbschluss`, `sperre`,
  `gesamtnote`, `abweichendeMethode`, `termineGenuegen`, `verbraucht`, `weitererAntritt`, `immanent`, `neuaufnahme`.
* `tools/zitate.py` für die drei neuen Module: ohne Fund. Rechtssätze J01 und J02 zu `FHStG §20` (VwGH) abgerufen.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| P1 | `jahresEctsZulaessig` hat die Eingabe `zielgruppeBeschraenkt`; unter 60 Punkten bei beschränktem Zugang `offen`, Beispiele ergänzt. |
| P2 | Kopf von `FHG.Antritte`: Diplomstudiengänge ausdrücklich nicht erfasst. |
| P3 | Doc-Kommentar von `beurteilungZulaessig` nennt die Ausnahme der Gesamtprüfung. |
| P4 | Antwort der Frage zur Approbation geändert. |
| P5 | Befund sagt ‚eine beantragte Sperre‘. |
| P6 | Schlusssatz zu J02 und Abfragezeile verständlich formuliert. |
