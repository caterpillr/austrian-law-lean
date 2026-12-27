# MSchG 1979, Paket 1 (§§ 1 bis 14): Paketbericht

Stand: 27. Dezember 2026. Gesetz: Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`). Pakete 2 (§§ 15c bis 15r) und
3 (§§ 16 bis 39) sind nicht angefangen.

## Umfang

Neue Bestimmungen: §§ 1, 2, 2a, 2b, 3a, 4, 4a, 6, 7, 8, 8a, 9, 10a, 11, 13, 14. Dazu die bisher ungenannten Stellen der
§§ 3, 5, 10 und 12.

| Modul | Inhalt |
| --- | --- |
| `MSchG.GeltungGefahren1` | §§ 1, 2, 2a, 2b, 3a, § 10 Abs 8 |
| `MSchG.VerboteneArbeiten4` | § 3 Abs 3 und 3a, §§ 4, 4a, § 5 Abs 2 bis 4 |
| `MSchG.ArbeitszeitStillen6` | §§ 6 bis 9 |
| `MSchG.BefristungEntgelt10` | § 3 Abs 5, 6, 8, § 10 Abs 4 und 5, §§ 10a, 11, 13, 14 |
| `MSchG.DiagrammSchwangerArbeit` | Entscheidungsbaum, Seite `diagramme/schwanger-arbeit` |
| `Fragen.SchwangerArbeiten` | fünf Fragen (Heben, Kellnern, Befristung, Lohn, Stillzeit) |

Berichtigt nach dem Review vom 27. Dezember 2026 (`reviews/2026-12-27-mschg-paket-1-review.md`, Abschnitt Erledigung).

Geändert: `MSchG.Aufloesung` und `MSchG.Entlassungsschutz` (nur Markierungen), Webseiteneinträge, drei Punkte in
`site/befunde.md`, `tools/DotExport.lean`, `stand/`.

`tools/stellen.py --streng` über die Module des Pakets samt Aufloesung und Entlassungsschutz: 82/82 Absätze,
180/180 Sätze zugeordnet, 0 Fehler, 0 Warnungen.

## Nicht modelliert

* § 2a Abs 1 und 4: Grundpflicht und Heranziehung von Fachleuten ohne prüfbare Rechtsfolge.
* § 3a Abs 7 bis 9, Abs 10 Satz 3 und 4: Zuständigkeit, Organisation, Verordnungszeitpunkt. Abs 1 bis 6 sind außer Kraft;
  vor 2023 gibt `sonderfreistellungNeu` keine Antwort.
* § 3 Abs 3 Satz 2, Z 1 bis 3: Verordnung zu den Indikationen nicht erfasst. Abs 6 Satz 2, 3, 5 und Abs 7: Meldeinhalt und
  Zuständigkeit.
* § 9 Abs 3 und 4: Ermessen der Behörde.
* § 10 Abs 5 Satz 4, Abs 8 Satz 4 bis 6: Folgepflichten, Verweise, Verfahrensrecht.
* § 12 Abs 3: Abwägung des Gemütszustands bleibt beim Gericht.
* In `MSchG.Aufloesung`: § 10 Abs 1 bis 3 und 6 werden in `MSchG.Mutterschutz` gerechnet.

## Wortvergleich

| Funktion | Stelle | Tragende Worte |
| --- | --- | --- |
| `geltung` | § 1 Abs 1 | „Dieses Bundesgesetz gilt für“, „Lehrlinge“ |
| `geltung` | § 1 Abs 5 | „freie Dienstnehmerinnen“ |
| `zuBeurteilen` | § 2a Abs 2 und 3 | „soweit bekannt ist“ |
| `ueberpruefen` | § 2a Abs 5 | „Eine Überprüfung und erforderlichenfalls eine Anpassung“ |
| `stufe` | § 2b Abs 1 und 2 | „Ist eine Änderung der Arbeitsbedingungen“, „freizustellen“ |
| `sonderfreistellungNeu` | § 3a | „mit Ablauf des 31.12.2022 außer Kraft getreten“ |
| `anfechtungFreie` | § 10 Abs 8 | „binnen zwei Wochen“ |
| `lastGrenze, faellt` | § 4 Abs 2 Z 1 | „regelmäßig Lasten von mehr als 5 kg Gewicht“ |
| `faellt` | § 4 Abs 2 Z 2 | „nach Ablauf der 20. Schwangerschaftswoche“ |
| `faellt` | § 4 Abs 2 Z 13 | „Überdruck von mehr als 0,1 bar“ |
| `verbotWerdende` | § 4 Abs 2 bis 4 | „insbesondere“, „Im Zweifelsfall entscheidet das Arbeitsinspektorat“ |
| `verbotEinzelfall` | § 4 Abs 5 | „von einem Gutachten eines Arbeitsinspektions- oder Amtsarztes bestätigt wird“ |
| `verbotStillende` | § 4a Abs 2 | „keinesfalls mit Arbeiten oder Arbeitsverfahren gemäß § 4 Abs. 2 Z 1, 3, 4, 9, 12 und 13“ |
| `verbotNachEntbindung` | § 5 Abs 1 und 3 | „bis zum Ablauf von acht Wochen nach ihrer Entbindung“, „bis zum Ablauf von zwölf Wochen nach ihrer Entbindung“ |
| `zulassungAusgeschlossen`, `entgeltVerlust` | § 5 Abs 2 | „solange sie arbeitsunfähig sind“ |
| `behoerdenAuftrag` | § 5 Abs 4 | „in den ersten Monaten nach ihrer Entbindung“ |
| `unterrichtungGenuegt, pflichtenAbs5Erfuellt` | §§ 2a Abs 5, 18a Abs 1 | „schriftlich festzuhalten“ |
| `schlussStunde, einsatzErlaubt` | § 6 | „von zwanzig bis sechs Uhr“, „bis zweiundzwanzig Uhr“ |
| `sonntagErlaubt, ruheGenuegt` | § 7 | „mindestens 36 Stunden“, „nicht mehr als fünf Dienstnehmer“ |
| `arbeitszeitErlaubt` | § 8 | „neun Stunden“, „40 Stunden“ |
| `stillzeit` | § 9 Abs 1 | „mehr als viereinhalb Stunden“, „zweimal eine Stillzeit von je fünfundvierzig Minuten“ |
| `zustimmungNachAbs4` | § 10 Abs 4 | „im zweiten Lebensjahr des Kindes“ |
| `wiederaufnahmeAntrag` | § 10 Abs 5 | „innerhalb von zwei Monaten nach Wiederaufnahme“ |
| `gerechtfertigt` | § 10a Abs 2 | „sachlich gerechtfertigt“ |
| `ablaufFolge, ablaufBeiTermin` | § 10a Abs 1 | „gehemmt“ |
| `bewilligungBis` | § 11 | „Der Ablauf der Beschäftigungsbewilligung“ |
| `parteiNach13` | § 13 | „Im gerichtlichen Verfahren“ |
| `entgeltAnspruch` | §§ 14 Abs 1 bis 3, 22a | „13 Wochen“, „keinen Anspruch nach § 14 Abs. 2“ |
| `sonderzahlungAnteil` | § 14 Abs 4 | „sonstige, insbesondere einmalige Bezüge“ |

## Geänderte Ergebnisse und Signaturen

Gegenüber dem Stand vor dem Paket keine: die Module des Pakets sind neu, die älteren sind unverändert. Gegenüber dem
ersten Stand des Pakets:

* `verbotNachEntbindung (besonders) (verkuerzung tageSeit) (a)`: rechnet das Verbot jeder Arbeit nach § 5 Abs 1 davor; nie
  `nein`.
* `entgeltVerlust (arbeitsunfaehig …) : Option Bool`; `behoerdenAuftrag` mit `inDenErstenMonaten : Wertung`;
  `schutzpflichtTabakrauch` mit `raucht`.
* `sonntagErlaubt : Option Bool`, `klageRechtzeitig` und `wiederaufnahmeAntrag` mit `regel` und `Option Wertung`,
  `anfechtungFreie` mit `regel`.
* `entgeltAnspruch` mit `dienstrechtsAnspruch`, neuer Ausgang `ruhtDienstrecht`.
* `unterrichtungGenuegt` mit Dienststelle und Personalvertretung; neu `pflichtenAbs5Erfuellt`.
* Diagramm: neue Fragen und Blätter (`sonderregeln`), `listeAus`, `nachtAus`, `abendAus`, `Fall`.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. `Justiz`, Rechtssätze (`MuttSchG §x`): § 4, § 4a, § 6, § 8, § 11 je 1 Treffer, § 10a
9 Treffer, § 14 21 Treffer, §§ 1, 2, 2a, 2b, 3a, 7, 8a, 9, 13 je 0. Die Suche `MSchG 1979 §x` fand nichts. `VfGH`:
`MutterschutzG §14` 3 Treffer, `§4` 0, `MuttSchG §14` 0. `VwGH`: `MSchG 1979 §4` 10, `§14` 17, `§10a` 0, `MuttSchG §4` 0.
Gelesen und verwendet sind die in den Modulköpfen zitierten Entscheidungen. RS0103111 und RS0130178 sind nicht
einschlägig. Von den Treffern zu § 10a und § 14 (Justiz und VwGH) sind nicht alle ausgewertet. Nicht abgefragt: `VwGH` und
`VfGH` zu den übrigen Paragraphen, Entscheidungstexte, Unionsrecht (kein Ergebnis hängt davon ab).

## Spannungen

Eine eigene Überschrift: `MSchG.BefristungEntgelt10`, Art Ergänzung (Rechtfertigung einer Befristung nicht auf die
Aufzählung beschränkt). Die anderen Module führen nur Wortlautfragen.

## Mutation

`tools/mutiere.py -j 1`, erster Lauf über die fünf Modul-Dateien (vor dem Review): 595 gültige Mutanten, 8 überlebt, alle
gleichwertig. Nach der Behebung des Reviews nur über die geänderten und neuen Definitionen:

| Modul | gültig | getötet | überlebt |
| --- | --- | --- | --- |
| `VerboteneArbeiten4` | 36 | 35 | 1 |
| `ArbeitszeitStillen6` | 18 | 18 | 0 |
| `GeltungGefahren1` | 32 | 31 | 1 |
| `BefristungEntgelt10` | 36 | 36 | 0 |
| `DiagrammSchwangerArbeit` | 46 | 45 | 1 |

Überlebende: `faellt 0` gegen `faellt 1` in `verbotNachEntbindung` und vertauschte Argumente von `Wertung.und` in
`anfechtungFreie` sind gleichwertig. `max 22` gegen `max 21` in `nachtAus` war eine Lücke (Ende zwischen 21 und 22 Uhr);
ein Beispiel ist ergänzt, die Mutanten von `nachtAus` sind danach alle getötet.

## Offene Punkte und was nicht geprüft wurde

* Kein Gate, kein Vollbau, kein Link-Check der Webseite (`site/build.py` lief nicht; das Modul `markdown` fehlt hier). Die
  Links auf `fragen/mutterschutz-und-wochengeld.html` und die Diagrammseite prüft erst das Gate.
* Gebaut mit `--wfail`: die neuen Module, `Fragen.Mutterschutz`, `Faelle.Wochenbett`, `Formvorschriften.Uebersicht` und die
  geänderten MSchG-Module; dazu die Module aus `tools/DotExport.lean`.
* `wiederaufnahmeAntrag` und `klageRechtzeitig` geben vor 2000 `offen` (freie Tage nicht belegt).
* Was § 13d GehG und § 24b VBG geben, ist nicht gerechnet, nur genannt. Die Verordnung zu § 3 Abs 3 ist nicht erfasst.
* § 4 Abs 5 und 6 rechnet der Baum nicht; die Liste unter dem Bild nennt beides.
* § 163 ASVG (Sonderwochengeld) nur nach dem RIS-Stand gelesen, die Übergangsregel in § 800 ASVG nicht.
* Zwei RIS-Abfragen beim Nachtragen der Hashes liefen mit der Vorgabepause von 1 s statt 8 s.
