# Review: Fleischuntersuchungsgebühren Kärnten und Steiermark (31. 12. 2026)

Geprüft gegen den Gesetzestext: K-FlUGG (20000272), Kärntner Gebührenverordnung (20000275), Stmk. Gesetz (20000848),
StFlUGV 2024 (20001779), dazu die Module und `Fragen/Fleischuntersuchung.lean`. Nicht gebaut. `tools/zitate.py`: ohne Fehler.
Beträge der Kärntner Tabellen, der StFlUGV 2026 und die vier Werte 2025 nachgeprüft: stimmen.

## Klasse 1 (falsches Ergebnis)

**1.1** `KrntFleischUG/Gesetz.lean`, `abrechnungAusKasse`, Zweig `.bewilligtBis`: Ein verlängertes Fristende an einem freien Tag
wird nicht wie das Grundende behandelt. Beispiel: Untersuchung 10. 3. 2026, bewilligt bis Samstag, 15. 8. 2026 (Feiertag),
Übermittlung Montag, 17. 8.: Ergebnis `.nein`. Der Befund sagt, die Verschiebung sei weder angeordnet noch ausgeschlossen
(§ 8 Abs 2 und 3), und `uebermittlungRechtzeitig` wie auch `.beantragt` rechnen so. Vorschlag: bis `fristendeBao108 ende` `.offen`
(ebenso beim Vergleich mit `hoechstensBis`); Beispiel dazu.

**1.2** `KrntFleischUG/Tarif.lean`, `schlachtungGebuehr` mit `.rehGamsMuffelDam` oder `.schwarzRotwild`: rechnet die Basisgebühr
von 13,97 Euro dazu. § 1 Abs 1 lit a: „pro Schlachtung“; lit d regelt die „Fleischuntersuchung bei Wildhuftieren“, keine
Schlachtung; auch § 1 Abs 4 nennt nur lit a und b. Ob bei Wild eine Basisgebühr anfällt, sagt der Text nicht. Vorschlag: für die
beiden Wildarten `.offen`, oder die Lesart in den Annahmen nennen und als Eingabe führen.

## Klasse 2 (irreführend)

**2.1** `StmkFleischUGG/Gesetz.lean`, Befund „Kleine Beträge bleiben dadurch lange gleich“ und das Beispiel zu `angepasst … 330`:
Das Beispiel nimmt nur die vier passenden Beträge. Die Verordnung selbst hat 2026 gerade die kleinen Sätze erhöht (§ 4 Abs 1,
Fassung 2025 gegen 2026): Schweine 0,20 auf 0,30, Schafe 0,30 auf 0,40, Rinder 0,90 auf 1,00, Kaninchen 1,00 auf 1,10 Euro. Bei
3,3 % gäbe `angepasst` 20, 30, 90 und 100 Cent. „Ist nicht geprüft“ ist damit zu schwach. Vorschlag: im Befund und Docstring sagen,
dass die Rückstandssätze 2026 nicht dieser Rechnung folgen, und den 30-Cent-Satz als reine Rechenaussage zu § 2 Abs 3 fassen.

## Klasse 3 (fehlt)

**3.1** `KrntFleischUG/Gesetz.lean`, „Nicht modelliert“: § 11 Abs 2 und 3 fehlen, obwohl § 11 in der Modultabelle steht. Abs 2
enthält eine Frist (Vorschuss am letzten Werktag vor der Untersuchung entrichtbar, Bescheid rechtzeitig). Ebenso fehlen § 8 Abs 1
und § 12 Abs 1 Satz 1 und 2 (Vorschüsse im Monat der Entrichtung). Vorschlag: ergänzen oder modellieren.

**3.2** `KrntFleischUG/Tarif.lean`, „Nicht modelliert“ (Modultabelle „§§ 1 bis 6“): § 4 Abs 1 und 2 (Vergütung ist die Grundgebühr,
ohne Zuschläge) und § 6 Abs 2 und 3 (kürzester Weg, Weg nur einmal je Tag und Betrieb) fehlen. § 6 Abs 2 und 3 begrenzen, was
`wegentschaedigung` mit frei eingegebenen Kilometern liefert. Vorschlag: als nicht modelliert nennen.

## Klasse 4 (kosmetisch)

* `StmkFleischUGV/Gebuehren.lean`, Kopf „Geltungsbeginn“: „§ 2 Abs 1 Z 10 und Abs 8“; § 6a Abs 2 nennt „§ 2 Abs 1 und 8“.
* `aufwandersatz`, Docstring: „sowie in den Fällen des § 2 Abs. 6“ (§ 4 Abs 3) fehlt.
* `wegentschaedigung`: dass die 0,23 Euro je Kilometer (nicht je Vorgang) gelten, ist eine Lesart und steht nicht bei den Annahmen.
* `frage_fleisch_stmk_halbe_erste`: Der Vorbehalt Bundestarif steht in der Antwort, der Satz belegt ihn nicht.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1.1 | Bewilligtes Ende an freiem Tag: nächster Werktag `offen`. |
| 1.2 | Wildhuftiere in `schlachtungGebuehr`: `offen`. |
| 2.1 | Befund nennt, dass die Sätze 2026 nicht allein aus der Anpassungsregel folgen. |
| 3.1, 3.2 | Unter „Nicht modelliert“ ergänzt. |
| Klasse 4 | Nicht geändert: Zitierweise und Docstrings ohne Einfluss auf ein Ergebnis. |
