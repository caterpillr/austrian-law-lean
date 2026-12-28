# Review: Oö. Leichenbestattungsgesetz 1985 (zweite Durchsicht vor dem PR)

Datum: 28. Dezember 2026. Eine frische Claude-Instanz (Sonnet), zuerst Gesetzestext, Fragen und Signaturen, dann Modell, zuletzt
die Erledigungstabelle des Reviews vom 27. Dezember (`reviews/2026-12-27-bestattung-ooe-bgld-rest-ooe.md`). Kein Mensch hat die
Funde geprüft, kein Lean-Lauf. Keine Rechtsauskunft.

## Antworten vor dem Sichten des Codes

anzeige nein (§ 3 Abs 2 lit a); obduktion nein nur außerhalb der Regeln des Oö. KAG § 49 (§ 10 Abs 2 lässt sie unberührt);
aufbahrung nein, außer § 16 Abs 2 oder Entscheidung des Bürgermeisters; rueckgriff nein („kann“ Rückgriff nehmen); urne: keine
Bewilligung für die Überführung, außerhalb der Anlage § 21a; ueberfuehrung nein, außer Vermerk (enterdigt: § 27); aufnahme nein,
außer ein Gesetz steht entgegen; eigentuemerwechsel: Genehmigungsfiktion nach drei Monaten.

## Klasse 1 (falsches Ergebnis oder falsche Behauptung)

**N1. Obduktion in der öffentlichen Krankenanstalt fehlt.** `AustrianLawLean/OoeLBG/Totenbeschau.lean`, `privateObduktion`;
`AustrianLawLean/Fragen/BestattungOoeBgldRest.lean`, `frage_ooe_obduktion`.
§ 10 Abs 2 Oö. LBG: „Die Bestimmungen über Obduktionen in Krankenanstalten (§ 49 Oö. KAG 1997) sowie die Bestimmungen über
strafprozessuale Obduktionen werden durch dieses Gesetz nicht berührt.“ § 49 Abs 1 Oö. KAG 1997 (`LOO40011355`): Verstorbene
Patienten öffentlicher Krankenanstalten „sind zu obduzieren“, wenn das „zur Wahrung anderer öffentlicher oder wissenschaftlicher
Interessen, insbesondere wegen diagnostischer Unklarheit des Falles oder wegen eines vorgenommenen operativen Eingriffs,
erforderlich ist“, ohne Zustimmung und ohne behördliche Anordnung.
Die Frage fragt nach jeder Obduktion, „die keine Behörde anordnet“, und antwortet „Nein“. Das ist für diesen Fall falsch. Die
Funktion hat keine Eingabe dafür, und § 10 Abs 2 steht weder unter „Nicht modelliert“ noch in den Lesarten.
Vorschlag: Eingabe `oeffentlicheKrankenanstalt` in `privateObduktion` (dann `none`: § 49 Oö. KAG nicht modelliert), Kopf ergänzen,
Frage auf „außerhalb einer öffentlichen Krankenanstalt“ einschränken.

**N2. Aufbahrung vor der Totenbeschau in Leichenhalle und nach kirchlicher Vorschrift ist `ja`.**
`AustrianLawLean/OoeLBG/Pflicht.lean`, `aufbahrungZulaessig`. `d .leichenhalle 2 false false false _ = some .ja`, ebenso mit
`kirchlich = true`. § 5 Abs 2: „Veränderungen an der Leiche, insbesondere deren Reinigung, sowie die Umkleidung, Aufbahrung und
Einsargung dürfen vor Durchführung der Totenbeschau nur mit Zustimmung“ vorgenommen werden. Das Ergebnis widerspricht
`Totenbeschau.veraenderungZulaessig d false false false = some false`. Der Befund F7 ist damit nur für das Sterbehaus erledigt.
Vorschlag: bei `!beschauErfolgt && !zugestimmt` in allen Zweigen `nein` (mindestens `offen`).

**N3. Eine Zustimmung macht die zulässige Aufbahrung unzulässig.** Ebd.: `d .sterbehaus 2 true false false .ja = some .ja`, aber
`d .sterbehaus 2 true true false .ja = some .nein`. § 16 Abs 1 Satz 5 erlaubt die Aufbahrung im Sterbehaus bis 24 Stunden „ohne
Zustimmung“; eine erteilte Zustimmung kann das nicht zurücknehmen. Vorschlag: im Sterbehaus zuerst `stunden ≤ 24` (nach der
Totenbeschau `ja`), erst danach Zustimmung und Bedenken prüfen; ein Satz dafür.

## Klasse 2 (zu sicher oder Bedingung fehlt)

**N4. Sanitätspolizeiliche Bedenken führen sicher zu `nein`.** `Pflicht.spaeteBestattungZuBewilligen`, Satz
`bewilligung_ohne_bedenken` („steht eines fest, nicht“). § 15 Abs 1 Satz 4 nennt nur, wann zu bewilligen ist. Satz 5: „Falls es
zur Vermeidung von Gefahren für die Gesundheit und zur Wahrung der Pietät erforderlich ist, ist die Bewilligung unter
entsprechenden Auflagen und Bedingungen zu erteilen.“ Lassen sich Bedenken durch Auflagen beheben, ist eine Bewilligung möglich.
Vorschlag: `.nein` nur, wenn beide Wertungen verneint sind (dann `.ja`), sonst `offen`; Satz und Beispiele anpassen.

**N5. Zwingende Gründe für die Änderung der Lage erlauben Waschen und Einsargen trotz Bedenken.**
`Totenbeschau.veraenderungZulaessig`: `d true true true = some true` für „Reinigen, Umkleiden, Aufbahren, Einsargen“. § 5 Abs 3:
Die Leiche ist „in unveränderter Lage zu belassen“; „Dies gilt nicht, wenn die Veränderung der Lage aus zwingenden Gründen
geboten ist.“ Die Ausnahme nennt nur die Lage. Vorschlag: bei Bedenken und zwingenden Gründen `offen`, Doc-Kommentar und Satz
`vor_der_beschau` anpassen. (Folge der Erledigung von F15.)

## Klasse 3 (Prosa und Genauigkeit)

**N6.** `frage_ooe_aufbahrung`: Die Antwort „Ohne Zustimmung ... nur bis 24 Stunden“ verschweigt die beiden Wege ohne Zustimmung
der Totenbeschau: Entscheidung des Bürgermeisters nach Versagung (§ 16 Abs 1 Satz 4) und die kirchlich vorgeschriebene
Aufbahrung mit Anzeige (§ 16 Abs 2). Vorschlag: einen Satz ergänzen.

**N7.** `Totenbeschau.inKraft11` (20. April 1985): Der Text von `LOO12002806` enthält Änderungen aus LGBl. Nr. 84/1993 (Abs 1) und
59/1995. `obduzentNichtAusgeschlossen` antwortet also für 1985 bis 1993 nach späterem Text. Vorschlag: im Kopf als ungeprüfte
Annahme nennen oder den Geltungsbeginn entsprechend setzen.

**N8.** `Pflicht`, „Nicht modelliert“: § 15 Abs 6 (Bestattungspflicht für Tot- und Fehlgeburten und Körperteile, Übergabe an das
Bestattungsunternehmen) und § 15 Abs 2 Satz 3 (Verständigung des anatomischen Instituts) fehlen. F19 ist insoweit nicht erledigt.

**N9.** `Totenbeschau.berufen` gibt `herangezogen`, obwohl § 2 Abs 5 nur „kann ... heranziehen“ sagt (aus F16, in der Erledigung
nicht behandelt). Vorschlag: im Doc-Kommentar „kann herangezogen werden“.

## Klasse 4 (Stil)

**N10.** `Pflicht.anzeigeNoetig`, Doc-Kommentar: „§ 16 Abs 2: Abs 2 Satz 2:“ und „erfolgt,,“.

## Erledigung des Reviews vom 27. Dezember, nachgeprüft am Gesetzestext

| Befund | Ergebnis |
|---|---|
| F1 | in Ordnung |
| F15 | umgesetzt, aber zu weit: N5 |
| F2, F3, F5, F8, F9, F10, F11, F12 | in Ordnung |
| F4, F6, F14 | umgesetzt (F14 mit Tippfehler, N10) |
| F7 | nur für das Sterbehaus: N2 |
| F13, F18 | in Ordnung |
| F16 | Aufbewahrung in Ordnung; `berufen`: N9 |
| F17, F20 | in Ordnung |
| F19 | unvollständig: N8 |
| Prüfblatt | § 1 nennt die „Beschaupflicht in Grab-Kopf“; im Kopf von `Grab` steht sie nicht, `Totenbeschau` nennt nur § 1 Abs 2. |

## Stichproben „no effect“

§ 4 (`LOO40024866`, Auskunfts- und Befolgungspflicht) und § 37 (`LOO12002832`, Baurecht unberührt): kein Einwand. § 41
(`LOO40024891`, kompetenzkonforme Auslegung; im Prüfblatt als „changes a result“ ohne betroffene Antwort): kein Einwand.

## Erledigung

| Befund | Was gemacht wurde |
|---|---|
| N1 | `privateObduktion` hat die Eingabe `oeffentlicheKrankenanstalt`; steht dort die Grundlage nach § 10 Abs 4 nicht fest, `none`. Kopf und `frage_ooe_obduktion` eingeschränkt. |
| N2 | Vor der Totenbeschau ohne Zustimmung `nein`, auch in der Leichenhalle und bei kirchlicher Aufbahrung; Sterbehaus bis 24 Stunden bleibt `offen`. |
| N3 | Im Sterbehaus werden zuerst die 24 Stunden geprüft; eine Zustimmung schadet nicht mehr. |
| N4 | `ja` nur, wenn beide Wertungen verneint sind, sonst `offen`; Satz und Beispiele angepasst. |
| N5 | `veraenderungZulaessig` ist eine Wertung; Bedenken und zwingende Gründe ergeben `offen`. |
| N6 | Antwort um Bürgermeisterentscheidung und kirchliche Aufbahrung ergänzt. |
| N7 | Kopf nennt die Annahme zum Text des § 11 vor 1995. |
| N8 | § 15 Abs 2 Satz 3 und Abs 6 unter „Nicht modelliert“. |
| N9, N10 | Doc-Kommentare berichtigt. |
