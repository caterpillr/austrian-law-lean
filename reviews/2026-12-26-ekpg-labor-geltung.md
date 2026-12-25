# Review: Eltern-Kind-Pass, Laboruntersuchungen, Geltung und Sperre (26. 12. 2026)

Gegenstand: `EKPG/Untersuchungsprogramm` (Laboruntersuchungen), `EKPG/Geltung` (neu), `Faelle/ElternKindPass`, `Fragen/ElternKindPass`. Geprüft
gegen den RIS-Text (EKPUV §§ 3, 9, 11, 13, 15, 16 und Anlage A; EKPG §§ 8 bis 10; KBGG §§ 7, 24c und 50 Abs 38). Die eigenen Antworten auf die
Prüffragen wurden vor dem Lesen des Codes notiert. Inoffiziell, keine Rechtsauskunft.

Bestätigt: Bei Feststellung in der 24. Woche sind die dritte bis fünfte Untersuchung und die Kindesuntersuchungen nötig, die erste
Laboruntersuchung in der als solche markierten Lesart ebenfalls. Zweite Laboruntersuchung bei Geburt in Woche 23 nicht nötig, 24 und 28 offen,
29 nötig. Stichtage des § 50 Abs 38 KBGG (30. 9. / 1. 10. 2026, 28. 2. / 1. 3. 2027) und des § 16 EKPUV (Geburt 30. 9. / 1. 10. 2026) stimmen.
`tools/zitate.py` ist für die vier Dateien grün; `EKPG.Geltung`, der Fall und die Fragen bauen mit `--wfail`. Die Abfrage der Rechtssätze (Justiz)
zur Norm „EKPG“ ergab erneut 0 Treffer; eine zusätzliche zu „KBGG §7“ mit dem Suchwort „Laboruntersuchung“ ebenfalls 0. Die nicht oder als
wirkungslos behandelten §§ 13 und 15 EKPUV (freiwillig) und §§ 8, 9 EKPG enthalten keine fehlende Rechenregel für das Kinderbetreuungsgeld.

## Klasse 1: falsches Ergebnis

1. `EKPG/Untersuchungsprogramm.lean`, `Nachweis.laborErste`, `Nachweis.laborZweite`, `laborErsteGenuegt`, `laborZweiteGenuegt`: Die Felder
   fragen nur, ob die Untersuchung „vorgenommen“ wurde, die Schwangerenuntersuchungen dagegen, ob sie „rechtzeitig“ erfolgten. Nach § 3 Abs 2 und
   4 EKPUV gehört die Laboruntersuchung zur ersten bzw. dritten Untersuchung und damit in deren Termin (Anlage A: „bis SSW 16“, „SSW 24 bis 28“).
   Beispiel: Feststellung in der 8. Woche, Geburt in der 40., alle zehn Untersuchungen rechtzeitig, die zweite Laboruntersuchung aus eigenem
   Verschulden erst in der 36. Woche. Wer das Feld nach seinem Doc-Kommentar mit `true` belegt, bekommt `ja`; nach § 3 Abs 4 und § 9 Abs 1
   EKPUV ist der Termin überschritten und nicht entschuldigt. Unter „Nicht modelliert“ steht nur das fehlende Fenster für die **nachgeholte**
   Untersuchung nach § 9 Abs 2, nicht das Fenster im Regelfall. Behebung: Felder als „rechtzeitig vorgenommen (wo das Fenster bei der
   Feststellung schon vorbei war: überhaupt vorgenommen)“ fassen, auch in den Doc-Kommentaren; die Entschuldigung auf § 9 Abs 1 EKPUV stützen.

## Klasse 2

Keine.

## Klasse 3: klein

1. Einbindung unvollständig: `AustrianLawLean.lean` importiert `EKPG.Geltung` nicht, `site/module.md` ist nicht neu erzeugt
   (`tools/module_erzeugen.py --pruefen` scheitert), und `stand/` hat keinen Eintrag für Anlage A (`NOR40280457`) und § 10 EKPG (`NOR40254559`).
2. `laborNichtZuVertreten` ist eine Wertung für zwei Untersuchungen (AGENTS.md: eine Wertung je Merkmal). Ist die erste entschuldigt und die
   zweite verschuldet versäumt, muss die Eingabe `.nein` sein; wer wegen der ersten `.ja` setzt, bekommt `ja`. Behebung: zwei Felder, oder im
   Doc-Kommentar „alle fehlenden Laboruntersuchungen“.
3. Kein Satz und kein Beispiel erreicht `laborNichtZuVertreten := .ja`. Eine Mutation, die bei fehlender Untersuchung nie mehr entschuldigt,
   bliebe unentdeckt; `frage_labor_nachholen` behauptet aber „konnten Sie nichts dafür, schadet es nicht“. Behebung: Beispiel mit
   `laborErste := false, laborNichtZuVertreten := .ja` und Ergebnis `.ja`, ebenso für die zweite.
4. `Fragen/ElternKindPass.lean`, `frage_sperre`: Die Antwort nennt das Nachbringen bis zum 18. Lebensmonat, der Satz beweist nur
   `unverschuldet … = .nein`. Behebung: eine Konjunktion mit `vollerAnspruch` an einem Beispiel mit nachgebrachten Bestätigungen.
5. `EKPG/Geltung.lean`, `ekpuvAnwendbar`: Das Tag `@key 20013273/p16/abs1/satz1-2` und das Entfernen von `@nicht-modelliert …/satz1` decken mehr,
   als modelliert ist. „Schwangerschaften“ nach dem 30. September 2026 (laufende Schwangerschaft) prüft die Funktion nicht; das steht nur als
   Aufzählungspunkt ohne Schlüssel.

## Klasse 4: Prosa

1. `EKPG/Untersuchungsprogramm.lean`, Lesarten: „vor dem Ende der bis zur Geburt vorgesehenen Untersuchungen liegt sie dann nicht“ ist
   unverständlich.
2. Ebenda, Befunde: Die Überschrift „Ohne Laboruntersuchung kein ‚ja‘“ gilt allgemein nur für die erste (`labor_erste_unentbehrlich`,
   `labor_erste_offen`); die zweite entfällt bei früher Geburt.
3. `frage_sperre` und `EKPG/Geltung.lean`: Gesperrt wird nach § 8 Abs 2 Z 5 und Abs 3 Z 5 EKPG der Zugriff von Gesundheitsdiensteanbietern, nicht
   der eigene Zugriff auf den eEKP. Die Frage sollte das sagen.
4. `Fragen/ElternKindPass.lean`, Kopf: Die Nachweisfristen rechne `KBGG.ElternKindPass`, „nicht diese Fragen“; `frage_sperre` antwortet nun selbst
   mit einer Frist.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| Klasse 1 | behoben: `Nachweis.laborErsteRechtzeitig`/`laborZweiteRechtzeitig` verlangen die rechtzeitige Vornahme (nach vorbeigegangenem Fenster: überhaupt, als Lesart genannt); Entschuldigung auf § 9 Abs 1 EKPUV und § 7 Abs 3 Z 1 KBGG gestützt. |
| 3.1 | behoben: Import, Modultabelle und `stand/` (mit Anlage A und § 10 EKPG) nachgezogen. |
| 3.2 | behoben: je Laboruntersuchung eine eigene Wertung. |
| 3.3 | behoben: `labor_entschuldigt`. |
| 3.4 | behoben: `frage_sperre` beweist auch, dass das Nachbringen zum vollen Anspruch führt. |
| 3.5 | behoben: `@key` nur noch für § 16 Abs 1 Satz 2; Satz 1 unter „Nicht modelliert“ mit Grund. |
| 4.1 | behoben: Lesart zur zweiten Laboruntersuchung neu gefasst. |
| 4.2 | behoben: Befund auf die erste Laboruntersuchung beschränkt, die zweite als Beispiele genannt. |
| 4.3 | behoben: die Frage spricht von der Sperre für Ärztinnen und Ärzte. |
| 4.4 | behoben: Kopf der Fragen angepasst. |
