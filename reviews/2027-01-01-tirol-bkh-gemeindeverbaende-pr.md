# Zweites Review: Tiroler Bezirkskrankenhäuser-Gemeindeverbände-Gesetz (20000095)

Geprüft am Gesetzestext (Fassung 2. Januar 2027): `TirBKHGVG/Organe.lean`, `TirBKHGVG/Beitraege.lean`, `Fragen/GemeindeverbaendeTirol.lean`.
Nicht gebaut; TGO 2001 und RIS nicht gelesen. Eigene Antworten vor den Modulen: Ja / Nein / Nein (mindestens drei, und alle Vorgeschlagenen) / Ja; die Ergebnisse stimmen überein.
Zahlen, Grenzen (20 %, 6 bis 10, 3 bis 5, Drittel, Zehntel, Fünftel, Hälfte, 50 %) und Lesarten zu Wiederholungswahl und Vertreter passen zum Text.

## Klasse 1

1. `Organe.lean:139` (Nachbesserung zum früheren Fund 3 unvollständig). Text § 4 Abs 7: „der Gemeindeverbandsobmann oder sein Vertreter nach § 7 Abs. 7“.
   Docstring von `beschlussfaehig`: Beschlussfähigkeit „der Versammlung (§ 3 Abs 6 Satz 1) und des Ausschusses (§ 4 Abs 7)“ mit Obmann oder Stellvertreter.
   Für den Ausschuss ist das falsch und widerspricht `beschlussfaehigAusschuss` (gleiche Eingabe: `false` gegen `true`, Zeilen 255/256).
   Fix: „und des Ausschusses (§ 4 Abs 7)“ streichen.

## Klasse 2

2. `Organe.lean:139-142`, `:61`. Text § 3 Abs 3: „Die konstituierende Gemeindeverbandsversammlung ist beschlussfähig, wenn alle Bürgermeister … ordnungsgemäß eingeladen wurden und mehr als die Hälfte von ihnen anwesend sind“.
   `beschlussfaehig` gilt laut Docstring für „die Versammlung“ und gibt ohne Obmann `false`, auch für die konstituierende Sitzung (dort gibt es noch keinen).
   Fix: Docstring „außer der konstituierenden Sitzung (§ 3 Abs 3, nicht gerechnet)“.
3. `Organe.lean:157-168`. Text § 3 Abs 7: „für Beschlüsse nach Abs. 2 lit. f und g jedoch die Einstimmigkeit erforderlich“.
   `beschlussErgebnis 4 1 5 = .angenommen`, während `einstimmigAnwesende 4 5 = false`; weder Docstring noch Typ schränken auf gewöhnliche Beschlüsse ein.
   Fix: Docstring „nur für Beschlüsse mit einfacher Mehrheit, nicht § 3 Abs 2 lit f und g“.
4. `Organe.lean:188-191`. Text § 4 Abs 1 lit b: „in denen die Krankenanstalt oder eine Abteilung oder ein Ambulatorium der Krankenanstalt gelegen ist“.
   Docstring: „Gemeinde mit der Krankenanstalt oder eine Gemeinde mit 20 Prozent“; Abteilung und Ambulatorium fehlen, Parameter heißt `inAnstaltsgemeinde`.
   Wer nur ein Ambulatorium hat und `false` eingibt, bekommt ein falsches „nein“. Fix: Docstring um „oder Abteilung oder Ambulatorium“ ergänzen (auch zum Parameter).
5. `Fragen/GemeindeverbaendeTirol.lean:28`. Text § 5 Abs 4: „doppelt so viele Namen … und der von allen darin zur Wahl vorgeschlagenen Personen sowie von mindestens einem Fünftel der Mitglieder … unterfertigt sein muß“.
   Antwort: „also braucht der Vorschlag mindestens drei Unterschriften“. Es fehlt, dass alle (hier sechs) Vorgeschlagenen unterschreiben müssen; so klingt ein Vorschlag mit drei Unterschriften ausreichend.
   Dass `s` neben `allePersonenUnterschrieben` steht, lässt offen, ob deren Unterschriften beim Fünftel mitzählen (Vorgeschlagene sind nach § 5 Abs 2 selbst Mitglieder; der Text sagt es nicht).
   Fix: Antwort um „sechs Namen und die Unterschriften aller Vorgeschlagenen“ ergänzen; in den Annahmen sagen, ob deren Unterschriften in `s` zählen (offen).
6. `Beitraege.lean:72`, `:76`, `:83`, `:27` (früherer Fund 5 nur im Namen erledigt). Text § 18 Abs 2: „angemessene monatliche Aufwandsentschädigung in der Höhe von höchstens 50 v. H.“.
   Docstrings und Befund: „Zulässig, wenn …“, „genau dann zulässig“, „Zulässigkeit“. Geprüft wird nur der Deckel; die Angemessenheit fehlt („genau dann“ ist falsch).
   Fix: „unter dem Höchstbetrag“ statt „zulässig“; Befund: „150,01 Euro überschreiten die Grenze“.

## Klasse 3

7. `Organe.lean:55`: Aufzählung der nicht gerechneten früheren Fassungen nennt § 10 nicht (Kopf Zeile 6 führt ihn als Fassung mit). Fix: „§§ 3 bis 7, 10 und 12a“.
8. `Organe.lean:41`: Befund sagt „im ersten Wahlgang“ für einen Beschluss; „gültig“ steht als Tatsache statt als Lesart. Fix: „bei der ersten Abstimmung“, „(Lesart: gültig)“.
9. `Beitraege.lean:26`: „bleibt ohne Betrag“ und `:27` „ganze Cent“ sind Entscheidungen des Modells, keine Befunde zum Gesetz. Fix: nach „Annahmen“ verschieben.
10. `Beitraege.lean:68-74`: Der Docstring sagt nicht, dass der Deckel monatlich gilt (`betragCent` ist ein Monatsbetrag).
11. `Fragen/GemeindeverbaendeTirol.lean:34`: „Bei fünf von zehn wird die Wahl wiederholt“ steht vor dem Vorbehalt; besser „wird wiederholt, sofern keine neuen Wahlvorschläge …“.

## Erledigung

1. Behoben: `beschlussfaehig` gilt nur für die Versammlung.
2. Behoben: konstituierende Sitzung ausgenommen.
3. Behoben im Docstring von `beschlussErgebnis`.
4. Behoben: Abteilung und Ambulatorium genannt.
5. Behoben in der Antwort; Mitzählen beim Fünftel als offen in den Annahmen.
6. Behoben: Höchstbetrag statt „zulässig“.
7., 8., 10., 11. Behoben.
9. Nicht geändert: Die beiden Befunde nennen die Folge der fehlenden Rundungsregel und bleiben stehen.
