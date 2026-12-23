# Review 23. Dezember 2026: Gebührenhöhe Kanal/Wasser, Abwägung mit Ausgleich, Oö. NSchG § 10 Abs 2

Zweites, unabhängiges Review. Geprüft gegen die gespeicherten Entscheidungstexte, Trefferlisten, Gesetzestexte, den Ausschussbericht 1103/2019 und die Vorlage 1031/2019; keine neue Abfrage, kein eigener Build.

## Klasse 1 (falsche Tatsachenbehauptung)

1. **Trefferzahl der Oö. Entscheidungen ist falsch.** `AustrianLawLean/Naturschutz/Tabelle.lean`, Abschnitt `## Rechtsprechung`, Punkt „Weitere Suche“: „zehn Treffer, davon vier Oö. (die beiden oben genannten Entscheidungen 552484 und 550455 sowie 500831 und 552168)“.
   * Gegenbeispiel: Die Trefferliste zu ‚außerhalb geschlossenen Ortschaften Bebauungsplan Naturschutzgesetz‘ enthält von den Oö. Entscheidungen nur 552484 und 550455; die übrigen sind aus Tirol, Niederösterreich und Kärnten. 500831 und 552168 kommen darin nicht vor, sie stammen aus der Suche nach ‚Fließgewässeruferschutzbereich‘.
   * Vorschlag: „zehn Treffer, davon zwei Oö. (552484 und 550455)“. Die Aussage, dass keine der Entscheidungen das „oder“ entscheidet, für die vier Oö. Entscheidungen aus beiden Suchen formulieren.

## Klasse 2

Keine.

## Klasse 3 (Aussage weiter als Satz oder Quelle, fehlender Pflichteintrag)

2. **„`.ja` setzt voraus, dass der Verwendungszweck erkennbar ist“ gilt nicht für jedes `.ja`.** `GemeindeAbg/Kanal.lean`, `fagHoehe`. Gegenbeispiel: `fagHoehe 100 100 .offen = .ja` ohne jeden Zweck. Vorschlag: „Die Eingabe `zusammenhang = .ja` setzt voraus …“.
3. **Befund zur Ortslage nennt die Bedingungen des Satzes nicht.** `site/befunde.md` (Versiegelung an der Donau) sagt, die Lesarten gingen „genau dann“ auseinander, wenn genau ein Merkmal vorliegt. `ooe_versiegelung_lesarten_verschieden_gdw` verlangt außerdem Grünland, Schutzbereich und mehr als 5 m². Gegenbeispiel: 4 m² in einer Ortschaft ohne Bebauungsplan, beide Lesarten frei. Ebenso der Befund im Kopf von `Naturschutz/Tabelle.lean`. Vorschlag: „Bei mehr als 5 m² im Grünland und Schutzbereich gehen …“.
4. **Korrekturenliste ohne Eintrag zu den Gebühren.** Bisher hieß es am Satz `gebuehr_doppeltes_erfordernis`, ein Aufkommen bis zum Doppelten „ist zulässig“; jetzt gilt das nur als Zahlengrenze. Das ist eine inhaltliche Korrektur an einem veröffentlichten Modell. Vorschlag: eine Zeile in `CORRECTIONS.md` für `Kanal.lean` und `Wasser.lean`.

## Klasse 4 (Unschärfen)

5. `Fragen/Gebuehrengruende.lean`, `frage_folgekosten`: „So lag der Fall in VfGH B260/01“ schließt die Annahme ein, der Zweck sei aus den Verordnungsakten erkennbar. B260/01 stützt sich auf das unwidersprochene Vorbringen der Marktgemeinde; die Akten sind erst in V76/2023 Thema. Vorschlag: „Höhe und Widmung wie in B260/01 (nach dem unwidersprochenen Vorbringen).“
6. `Kanal.lean`, Rechtsprechung zu V76/2023: „(daneben wegen der Unsachlichkeit der Mindestgebühr)“ ist unvollständig; der Rechtssatz nennt auch die unterschiedliche Gebührenhöhe für Eigentums- und Mietwohnungen.
7. `gebuehrPruefen` in `Kanal.lean` und `Wasser.lean`: Der Docstring sagt nicht, dass `.zulaessig` nur „nicht über dem Doppelten“ heißt (steht nur in den Annahmen).
8. `Wasser.gebuehrPruefen_zulaessig_gdw_fagHoehe`: Die Hypothese `_hn` wird im Beweis nicht gebraucht; der Docstring begründet den Ausschluss inhaltlich. Als Einschränkung der Aussage vertretbar, sonst streichen.
9. `Fragen/OoeUferschutz.lean`, `frage_ortschaft_ohne_plan`: verunglückter Satz „Angenommen sind Grünland, die Donau dass nicht § 9 anzuwenden ist“. Vorschlag: „Angenommen sind Grünland, dass nicht § 9 anzuwenden ist und …“.

## Ohne Fund

* Zitate aus B260/01 (Rechtssatz und Text), V76/2023 ua und § 17 Abs 3 Z 4 FAG 2024 stehen so in den Texten; Instanz und Ergebnis stimmen.
* Abwägung: Die Sätze halten, was Docstrings, Fragen und Befund sagen; die Voraussetzungen sind mit Beispielen erfüllt, die Additivität ist durchgehend als Lesart gekennzeichnet.
* Oö.: Wortlaut, beide Zitate aus dem Ausschussbericht samt Seiten, § 9 Abs 4, Art. IV Abs 2 und die Weitergeltung der Donauuferschutz-Ausnahmeverordnung stimmen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Gegen die Trefferliste nachgezählt: zwei Oö. Kopf von `Naturschutz/Tabelle.lean` berichtigt. |
| 2 | Docstring von `fagHoehe`: „Die Eingabe `zusammenhang = .ja` setzt voraus …“. |
| 3 | Befund in `site/befunde.md` nennt mehr als 5 m², Grünland und Schutzbereich. Im Kopf von `Tabelle.lean` steht die Bedingung beim genannten Satz. |
| 4 | Zwei Zeilen in `CORRECTIONS.md` (Gebühren; Geltungsangabe von `LOO40002248`). |
| 5 | Frage nennt das unwidersprochene Vorbringen. |
| 6 | Grund zu Eigentums- und Mietwohnungen ergänzt. |
| 7 | Docstrings beider `gebuehrPruefen` nennen die Zahlengrenze. |
| 8 | Unverändert: Die Hypothese schränkt die Aussage absichtlich ein. |
| 9 | Satz berichtigt. |

## Nachtrag aus der Schlussdurchsicht

`GemeindeAbg/Kanal.lean`, Annahme 7, sagte, zu den übrigen Landesgesetzen sei keine Entscheidung gelesen. Der Entscheidungstext VfGH 2. 3. 2005, G76/02 ua (Burgenland, frühere Fassung des § 11 Abs 1 Kanalabgabegesetz) war aber gelesen (`GemeindeAbg/Abfall.lean` nennt ihn). Berichtigt; die Entscheidung steht jetzt unter `## Rechtsprechung`, sie wiederholt das Erfordernis des inneren Zusammenhangs.
