# Review vor dem PR: § 879 ABGB, Haftung naher Angehöriger (#397)

## Gegenstand

`ABGB/Angehoerigenbuergschaft.lean`, `Fragen/Angehoerigenbuergschaft.lean`, der Zusatz im Kopf von `Grundlagen/Abwaegung.lean`, die Zeile in
`site/befunde.md` und das erste Review. Zuerst eigene Antworten nur aus den gespeicherten Texten (1 Ob 544/95, 8 Ob 253/99k, 6 Ob 117/00z,
8 Ob 61/05m, OLG Wien 16 R 35/26y, RS0048300, RS0048309, RS0113490), dann Vergleich. RIS nicht abgefragt, Lean nicht gebaut.

Eigene Antworten vorab: (a) Missverhältnis ohne beeinträchtigte Entscheidungsfreiheit: nicht sittenwidrig (Mäßigung nach § 25d KSchG möglich).
(b) Nicht geschäftsunerfahren: streitig (Hauptsatz RS0048300 gegen T6 und 8 Ob 253/99k). (c) Wesentliches Eigeninteresse: nach allem Gelesenen
eher nicht sittenwidrig (T31, Hauptsatz RS0048300); nur die allgemeine Gesamtwürdigung nach T6 ließe anderes zu. (d) Ohne Eigeninteresse:
sittenwidrig möglich, in Ausnahmefällen; auch bloße Teilnichtigkeit. (e) Die drei Systemelemente kumulativ (T5, T12), nicht alle aufgezählten
Faktoren (T6). Sonderfälle: Pfandhaftung (T11), getrennt lebende Geschwister (T3), §§ 25c, 25d KSchG bei Verträgen ab 1997.

## Ergebnis

Kein Fund der Klasse 1 oder 2. Die Antworten (a), (b), (d), (e) stimmen mit dem Modell überein, (c) siehe Fund 3. Die »…«-Zitate stehen
wortgleich in den genannten Quellen; Gericht, Datum und Geschäftszahl stimmen. Die Docstrings decken sich mit den Sätzen.

## Funde

1. **Klasse 3, `ABGB/Angehoerigenbuergschaft.lean`, Kopf, „Annahmen“.** „8 Ob 253/99k betrifft nur die fehlende Unerfahrenheit“ trifft nicht zu.
   Die Entscheidung behandelt auch ein eigenes Interesse, die zugesagte Belohnung von DEM 100.000: Für sie gelte dasselbe (sie trete zurück),
   und sie sei nach dem Akt kein wesentliches Motiv gewesen. Vorschlag: „zum Eigeninteresse sagt 8 Ob 253/99k nur, dass eine zugesagte Belohnung,
   die kein wesentliches Motiv war, das Urteil nicht abwendet; über ein wesentliches Eigeninteresse entscheidet sie nicht.“
2. **Klasse 3, ebendort, „Rechtsprechung“, „(nach T7 die drei Elemente)“.** T7 zählt krasses Missverhältnis, verdünnte Entscheidungsfreiheit und
   Kenntnis auf. Die „drei Elemente“ des nächsten Punkts und des Modells sind dagegen Inhalt, Freiheit und Kenntnis, das Missverhältnis steht
   ausdrücklich außerhalb. Vorschlag: „(T12 steht bei T7: Missverhältnis, verdünnte Entscheidungsfreiheit, Kenntnis)“. Das Ergebnis des
   Modells ändert sich nicht, es verlangt alle vier.
3. **Klasse 3, `sittenwidrig`, `## Spannungen`, `Fragen`.** Alle Elemente `ja`, `eigeninteresse := .ja`: Das Modell sagt `offen`; für ein `ja`
   gibt es keine gelesene Quelle, T31 spricht für „nein“. Als Analogie ist das nur unter „Annahmen“ ausgewiesen; Spannung und Fragen behandeln
   allein die Unerfahrenheit. Vorschlag: in der Spannung unter „Modell“ einen Satz ergänzen (bei wesentlichem Eigeninteresse ebenfalls `offen`,
   T31 als Gegenstimme), ohne Codeänderung.
4. **Klasse 4, `site/befunde.md`.** „in 8 Ob 253/99k trat ihr Fehlen hinter andere Umstände zurück“: Zurückgetreten ist, dass der Bürge eine
   besondere Unerfahrenheit gar nicht behauptet hatte; entschieden war die Sache damit nicht (Zurückverweisung). Vorschlag: „in 8 Ob 253/99k
   hinderte es das nicht, dass der Bürge keine besondere Unerfahrenheit behauptet hatte (Sache zurückverwiesen)“.
5. **Klasse 4, `## Stand der Suche`.** OLG Wien 16 R 35/26y ist nicht bloß „zu Wucher ergangen“: Es geht vor allem um die Mäßigung nach
   § 25d KSchG und verneint daneben § 879 Abs 2 Z 4 ABGB. Vorschlag: „das vor allem § 25d KSchG betrifft“.
6. **Klasse 4, `## Spannungen`.** Bei OGH 4 Ob 354/98g fehlt das Datum (26. 1. 1999), das das Format verlangt.
7. **Klasse 4, Kopf, „Annahmen“ und `## Nicht modelliert`.** Genannt sind Wucher und § 25d KSchG, nicht die Aufklärung nach § 25c KSchG, deren
   Verletzung die Haftung eines Verbrauchers ganz entfallen lassen kann (8 Ob 61/05m gibt die Regel wieder). Vorschlag: mit nennen.

## Zum Prüfblatt

Die Angaben zur Rechtsprechung (Beisätze T5, T6, T12, T31; 62, 34 und 12 Geschäftszahlen; 10 Treffer der Textsuche) stimmen mit den
gespeicherten Seiten. Nachgeprüft: Die Rechtssatzsuchen zu § 879 ABGB mit ‚Eigeninteresse‘, ‚Geschäftsunerfahrenheit Bürgschaft‘ und
‚Bürgschaft Angehörige‘ haben je genau einen Treffer, RS0048300.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | Belohnung in den Annahmen des Modulkopfs genannt. |
| 2 | Verweis von T7 auf T5 geändert, das die drei Elemente des Modells nennt. |
| 3 | T31 in der Spannung ergänzt; `offen` bleibt. |
| 4 | Zeile in `site/befunde.md` genauer gefasst. |
| 5 | Stand der Suche: OLG Wien vor allem zu § 25d KSchG. |
| 6 | Datum zu 4 Ob 354/98g ergänzt. |
| 7 | § 25c KSchG in Annahmen und „Nicht modelliert“ genannt. |

## Nachtrag der Endkontrolle

Klasse 3: In der Entscheidungskette von RS0048300 fehlte OGH 1 Ob 39/10g, 20. 4. 2010 (T36: Formel des Hauptsatzes wiederholt; ‚Beis ähnlich wie
T31‘). Das ist die jüngste Entscheidung der Kette, zu der der Rechtssatz die Formel ausdrücklich anführt. Im Modulkopf und in der Spannung
ergänzt; der Entscheidungstext ist nicht gelesen. Am Code ändert sich nichts.
