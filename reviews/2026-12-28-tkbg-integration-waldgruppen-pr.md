# Semantische Gegenprüfung: TKBG §§ 11, 15, 18, 21, 21a, 31a, 43, 44, 49 (Öffnungszeiten, Inklusion, Flexibel, Tagesbetreuung, Fragen)

Geprüft gegen den Gesamttext (Stand 28. 12. 2026), offline, ohne Build. Kein Fund der Klasse 1. Grenzwerte, Stufen des § 11 Abs 3, die Anteilsgrenzen des § 2 Abs 7, die Altersregeln und die nachgerechneten Fristtage passen.

## Klasse 2 (Lesart unmarkiert oder zu weit)

1. `TKBG/Tagesbetreuung.lean`, `genehmigungZuErteilen`: `.nein false .ja = .ja`, eine Auflage ersetzt also Betreuungsgewähr und fehlende Risikoanalyse. § 43 Abs 1: zu erteilen, wenn „eine Risikoanalyse, die den Vorgaben einer Verordnung nach Abs. 2 entspricht, vorgelegt wird“; Auflagen, „soweit dies zur Erfüllung dieser Erfordernisse notwendig ist“. Ob eine Auflage die Vorlage selbst ersetzen kann, sagt der Text nicht; im Kopf steht dazu keine Lesart.
   Vorschlag: ohne Analyse höchstens `.offen` (bei `auflageGenuegt = .nein` weiter `.nein`), Satz und Beispiel dazu.
2. `TKBG/Inklusion.lean`, `sprachfoerderungErlaubt`: Für Fachkräfte `.ja` (`sprachfoerderung_beides`: `true .keiner false = .ja`). § 31a regelt nur „Personen, die keine pädagogischen Fachkräfte sind“; über die Zulässigkeit des Einsatzes der anderen sagt er nichts. Auch für Nichtfachkräfte prüft die Funktion nur § 31a (nicht etwa § 29 Abs 1 und 12).
   Vorschlag: als `sprachnachweisErfuellt` führen (Fachkraft: `none`, nicht erfasst) oder „erlaubt“ im Namen und Docstring auf „§ 31a steht nicht entgegen“ zurücknehmen.
3. `TKBG/Tagesbetreuung.lean`, Befund 2, `## Spannungen`, `anteil_ohne_tiroler_wohnsitz`: „Wörtlich gerechnet tragen die Gemeinden weniger als 35 v. H.“. Wörtlich nennt nur Satz 3 die Stunden „in Tirol“, Satz 4 die Stunden der „Kinder mit Hauptwohnsitz in der Gemeinde“ ohne Ortsangabe. Die Aussage hängt an der Lesart aus `gemeindeBeitrag` (Gemeindestunden sind Teil der Tiroler Stunden); zählen auch Stunden außerhalb Tirols, kann die Summe 35 v. H. erreichen oder übersteigen. Bewiesen ist zudem ein Zahlenfall.
   Vorschlag: „Zum Beispiel, und wenn auch Satz 4 nur Stunden in Tirol meint, …“, in Befund und Spannungen.

## Klasse 3 (klein)

4. `TKBG/Flexibel.lean`, `anzeigeStand`: § 21 Abs 6 Satz 3 („die Genehmigung unter der Auflage zu erteilen“) und Abs 7 („bescheidmäßige Erledigung“): Ein genehmigender Bescheid in der Frist hat keine Eingabe; mit `zustimmung = false` bleibt der Stand `schwebend`. Vorschlag: Eingabe `genehmigt` wie in `TKBG.Errichtung.errichtungStand`, oder im Docstring sagen, dass `zustimmung` den Genehmigungsbescheid einschließt.
5. `TKBG/Flexibel.lean`, `## Nicht modelliert`: Im Kopf zitiert, aber weder gerechnet noch genannt sind § 21 Abs 1 letzter Satz („Eine Überschreitung der Gruppengröße nach § 10 Abs. 4 ist nicht zulässig“) und § 21 Abs 9 (Entzug). Auch die Assistenzkraft-Auflage (Abs 6 Satz 3) fehlt. In `Inklusion.lean` fehlt ebenso die Anzeigepflicht des § 18 Abs 2 Satz 1. Vorschlag: nennen.
6. `TKBG/Flexibel.lean`, `einrichtungZulaessig`: kein Satz und kein Beispiel, eine Mutation bleibt unbemerkt. Vorschlag: Satz mit `.ja`/`.nein`/`.offen`.
7. `TKBG/Tagesbetreuung.lean`, `entzug_ohne_stilllegung`: entfaltet nur `entzug`; der im Docstring und Befund behauptete Unterschied zu Einrichtungen ist nicht bewiesen, steht aber als Schlüsselsatz in der Modultabelle. Vorschlag: als Entfaltung ausweisen und aus der Tabelle nehmen, oder den Gegenfall mit `TKBG.Errichtung.aufsichtsmassnahmen` (Voraussetzungstatbestand nicht erfüllt, weil unverzüglich stillgelegt) mitbeweisen und im Docstring erklären.
8. `TKBG/Flexibel.lean`, `versuchZuGenehmigen`: § 15 Abs 2 erteilt „erforderlichenfalls unter Bedingungen und/oder Auflagen“. `nein` bei `aufgabeNichtGefaehrdet = .nein` stimmt nur, wenn die Eingaben schon mit möglichen Auflagen beurteilt sind. Vorschlag: im Docstring sagen (wie bei `genehmigungZuErteilen`).
9. `TKBG/Inklusion.lean` und `TKBG/Tagesbetreuung.lean`: beide haben `ohne_analyse_nein` (AGENTS.md: Satznamen projektweit eindeutig); `entzug_grenzen`, `beitrag_beispiel`, `aufnahme_grenzen`, `anteil_grenzen`, `wochen_grenzen`, `randzeit_stufen`, `altbewilligung_grenze` gibt es auch in anderen Gesetzen. Vorschlag: mindestens das Paar im Paket umbenennen.
10. `TKBG/Flexibel.lean`, `waldraeumeErfuellt`, `gruppen`: lit f spricht von „mehrgruppigen Einrichtungen“; nach § 21a Abs 1 kann ein Kindergarten einzelne Waldgruppen führen. Vorschlag: Docstring „Zahl aller Gruppen der Einrichtung, nicht nur der Waldgruppen“.

## Klasse 4 (Prosa)

11. `Fragen/KinderbildungInklusion.lean`, Kopf nennt § 31a, es gibt aber keine Frage dazu. Vorschlag: streichen oder Frage ergänzen.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Ohne vorgelegte Risikoanalyse ist `genehmigungZuErteilen` auch bei abhelfender Auflage `offen`; Grund im Docstring, Beispiel im Satz `mit_analyse`. |
| 2 | Docstring: `ja` heißt nur, dass § 31a nicht entgegensteht. |
| 3 | Befund als Beispiel formuliert, die Lesart zum vierten Satz genannt. |
| 4 | Docstrings: `zustimmung` schließt den genehmigenden Bescheid ein. |
| 5 | § 21 Abs 1 letzter Satz, Abs 6 letzter Satz, Abs 9 und § 18 Abs 2 Satz 1 unter ‚Nicht modelliert‘. |
| 6 | Satz `alterserweiterung_beide_voraussetzungen`. |
| 7 | Docstring sagt, dass der Satz die Definition entfaltet; in der Modultabelle steht `tagesbetreuung_entzug_grenzen`. |
| 8, 10 | Docstrings ergänzt. |
| 9 | Gleichnamige Sätze umbenannt. |
| 11 | Frage zu § 31a ergänzt. |
