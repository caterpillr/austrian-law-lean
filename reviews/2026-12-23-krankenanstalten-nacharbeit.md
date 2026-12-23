# Review: Kostenbeitrag im Spital in Steiermark, Oberösterreich, Salzburg und Tirol (23. 12. 2026)

Hinweis: In Teilen überholt (Stand der Befunde und VfGH-Trefferzahl), siehe reviews/2026-12-23-pr1296-maintainer.md.

Umfang: `AustrianLawLean/Krankenanstalten/Kostenbeitrag.lean`, `AustrianLawLean/Krankenanstalten/Vergleich.lean`,
`AustrianLawLean/StKAG/Kostenbeitrag.lean`, `AustrianLawLean/OoeKAG/Kostenbeitrag.lean`,
`AustrianLawLean/SKAG/Kostenbeitrag.lean`, `AustrianLawLean/TirKAG/Kostenbeitrag.lean`,
`AustrianLawLean/Fragen/Krankenanstalten.lean`. Geprüft gegen § 74 StKAG, § 52 Oö. KAG 1997, § 62 SKAG, § 41a Tir KAG,
die Verordnungen und Verlautbarungen für 2026 und 2027 und einzelne weitere Bestimmungen der vier Gesetze.

Gesamt: Kein falsches Ergebnis innerhalb der modellierten Eingaben gefunden. Die Funde betreffen Bestimmungen außerhalb
der vier Hauptparagraphen, Reichweite der Aussagen und Satzzählung.

## Klasse 1 (falsches Ergebnis)

Keine.

## Klasse 2 (überzogene Aussage, fehlende Bedingung)

1. **§ 73 Abs 4 StKAG fehlt.** `StKAG/Kostenbeitrag.lean`, `## Nicht modelliert`, `verpflegstage`. Die Bestimmung nennt
   den Kostenbeitrag ausdrücklich: Er ist für den Aufnahme- und den Entlassungstag zu entrichten (ausgenommen die
   24-Stunden-Regel), und bei Überstellung hat nur die übernehmende Krankenanstalt Anspruch auf den Kostenbeitrag für
   diesen Tag. Das Modul führt sie nicht an und sagt von den übrigen Abschnitten, sie seien ohne Wirkung auf den
   Kostenbeitrag. Vorschlag: § 73 Abs 4 in „Fassung“ zitieren, bei `verpflegstage` nennen, Stand-Eintrag ergänzen.

2. **Überstellung ist zu weit gefasst.** `Krankenanstalten/Kostenbeitrag.lean`,
   `ueberstellung_ohne_doppelzaehlung`: „Alle vier Gesetze geben den Tag der Überstellung nur der übernehmenden
   Krankenanstalt“. § 52 Abs 1 Oö. KAG sagt das nur für die Überstellung in eine andere **öffentliche** Krankenanstalt
   **innerhalb Oberösterreichs**. Bei Überstellung von Linz nach Salzburg ordnet das Oö. Gesetz nichts an. Für die
   Steiermark steht die Regel nicht in § 74, sondern in § 73 Abs 4 (Fund 1).

3. **Behandlungskosten statt Kostenbeitrag.** `StKAG/Kostenbeitrag.lean`, `## Nicht modelliert`: „§§ 82 bis 85:
   Vorauszahlung, Einbringung, Verzugszinsen“. § 82 Abs 2 StKAG ordnet unmittelbar an, dass fremde Staatsangehörige
   statt der Gebühren „sowie Kostenbeiträge“ die tatsächlichen Behandlungskosten zahlen (mit Ausnahmen für
   Unabweisbarkeit, Asyl, gesetzlich Krankenversicherte und Angehörige, zwischenstaatlich Zugeordnete, EWR, humanitäre
   Hilfe). Für sozialversicherte Personen greifen die Ausnahmen in aller Regel, ein Gegenbeispiel mit den Eingaben des
   Moduls ist daher nicht belegt; die Beschreibung ist aber falsch, und die Bedingung steht nirgends. Ebenso kann nach
   § 44 Abs 3 Tir KAG eine Verordnung die Kostenbeiträge durch Behandlungskosten ersetzen; `TirKAG/Kostenbeitrag.lean`
   beschreibt § 44 nur als „Vorauszahlung“. `OoeKAG/Kostenbeitrag.lean` nennt bei § 63 nur „ausländische
   Staatsangehörige“, nicht die Wirkung (Abs 2: Verordnung, Behandlungskosten statt Kostenbeitrag). Das Salzburger Modul
   sagt es bei § 68 richtig. Vorschlag: in allen drei Modulen so wie im Salzburger benennen.

4. **Aufnahme- und Entlassungstag in Salzburg und Tirol ungesagt.** `SKAG/Kostenbeitrag.lean`,
   `TirKAG/Kostenbeitrag.lean`. § 62 SKAG und § 41a Tir KAG sagen nicht, ob eine Nacht ein oder zwei Verpflegs- bzw.
   Pflegetage sind; die Regeln über Aufnahme- und Entlassungstag in § 60 Abs 3 SKAG und §§ 40, 41 Abs 2 Tir KAG nennen
   nur Gebühren. `tage` ist bloße Eingabe, das ist in Ordnung, die offene Zählfrage sollte aber unter `## Nicht
   modelliert` stehen (sonst liegt die Oö. oder Stmk. Zählung nahe).

5. **Jahresgrenze nur je Aufruf bewiesen.** `StKAG`, `OoeKAG`, `TirKAG`, `hoechstens_2026` und die Befunde („2026 also
   höchstens 288,40 Euro“ usw.). Die Sätze begrenzen einen einzelnen Aufruf von `betrag`. Dass mehrere Aufenthalte
   eines Jahres zusammen unter der Grenze bleiben, folgt erst, wenn `vorher` richtig fortgeschrieben wird; dazu gibt es
   keinen Satz. Vorschlag (gemeinsame Form): `zaehltage h ⟨a, v, …⟩ + zaehltage h ⟨b, v + zaehltage h ⟨a, v, …⟩, …⟩
   ≤ h - v`, oder im Docstring „ein Aufruf“.

6. **Geltungsbeginn und Fortgeltung.** `StKAG/Kostenbeitrag.lean`, `TirKAG/Kostenbeitrag.lean`: „Erfasst sind
   Verpflegstage (Pflegetage) ab 1. Jänner 2026“. Erfasst ist nur 2026; 2027 ergibt `keinBetragErfasst`. Außerdem sind
   LGBl. Nr. 122/2025 (Stmk) und LGBl. Nr. 92/2025 (Tirol) nicht auf 2026 befristet und bleiben nach ihrem Wortlaut
   in Kraft, bis eine neue Verordnung sie ablöst, während das Gesetz zum 1. Jänner eine Anpassung verlangt. Dass das
   Modell für 2027 keinen Betrag nennt, ist vertretbar, der Grund sollte aber dastehen. Vorschlag: „Erfasst ist das
   Jahr 2026“ und ein Satz zur Fortgeltung.

## Klasse 3 (Formulierung, Fundstelle)

1. **Satzzählung in § 52 Abs 1 Oö. KAG.** `OoeKAG/Kostenbeitrag.lean`: Kopf („Satz 3 und 4“), `Pflicht` („Satz 1 und
   2“), `hoechstdauer` („Satz 3“), `pflegetage` („Satz 4“). Nach dem Gesetzestext ist die Voraussetzung Satz 1, die
   25 Tage Satz 2, Aufnahme- und Entlassungstag samt Überstellung Satz 3, die Ausnahmen Satz 4. Die Verschiebung kommt
   von der Abkürzung „Oö.“, an der `tools/saetze.py` einen Satz trennt. Die `@key`-Schlüssel folgen dem Werkzeug und
   können bleiben; die Docstrings sollten nach dem Gesetz zählen.

2. **Befund zur Einkommensgrenze.** `SKAG/Kostenbeitrag.lean`, erster Befund: Der genannte Satz `verringert_unter_voll`
   vergleicht nur die Beträge. Die Grenze „unter dem 1,5-Fachen“ zeigen nur zwei Beispiele zu `geringesEinkommen`, und
   `betrag` nimmt `gering` als freie Eingabe, ohne diese Funktion zu verwenden. Vorschlag: einen Satz
   `geringesEinkommen n r = true ↔ 2 * n < 3 * r` (als ausgewiesen) und im Docstring von `betrag` auf die Funktion
   verweisen.

## Ohne Befund

- Beträge und Jahre: 10,30 (Stmk 2026); 13,42 und 13,89 (Oö. 2026 und 2027); 13,50/10,00 und 14,00/10,40 (Salzburg);
  13,42 (Tirol 2026); Jahreshöchstbeträge 288,40, 335,50, 378,00, 280,00, 375,76 und 347,25 Euro.
- Höchstdauer 28 bzw. 25 Tage mit Grenzfällen 27/28 und 24/25 frühere Tage; 31. 12. 2025 ohne Betrag.
- 24-Stunden-Regel nur in der Steiermark; in Oberösterreich Aufnahme- und Entlassungstag je ein Tag.
- Ausnahmen je Gesetz vollständig (Stmk Z 1 bis 4 mit lit a, b und offener Wertung; Oö. Z 1 bis 5; Salzburg lit a
  bis f; Tirol lit a bis d mit offener Lesart zu lit c); unter 18-Jährige; Mehrlingsgeburten als ausgewiesene Lesart.
- Einkommensgrenze Salzburg: genau das 1,5-Fache ist nicht gering.
- 18. Geburtstag während des Aufenthalts: getrennte Eingabe ist bei `Jahresteil.minderjaehrig` beschrieben.
- Wörtliche Zitate aus den vier Paragraphen und den Verordnungen.
- `jahreswechsel_mehr_tage_gdw`, `betrag_offen_nur_mit_tagen`, `betrag_monoton`, `ooe_le_tirol`,
  `tirol_le_salzburg`, `stmk_le_ooe_ohne_vortage`, `stmk_teurer_als_ooe` und die Befunde dazu; die acht Fragen und
  ihre Antworten.
- `@nicht-modelliert`-Begründungen.
- Trefferzahlen der Suche beim VwGH (20), bei den LVwG (49) und beim VfGH (11) stimmen mit den gespeicherten
  Trefferlisten überein; die Inhalte aller Treffer wurden in diesem Review nicht nachgelesen.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 2.1 § 73 Abs 4 StKAG | im Modul zitiert, bei `verpflegstage` genannt, Eintrag im Stand, übrige Absätze begründet zugeordnet |
| 2.2 Überstellung | Docstring von `ueberstellung_ohne_doppelzaehlung` nennt die Fundstellen und die Einschränkung in Oberösterreich |
| 2.3 Behandlungskosten für Fremde | Steiermark: neue Eingabe `behandlungskostenStattBeitrag` mit Beispiel; Tirol § 44 Abs 3 und Oö § 63 Abs 2: ausgewiesene Annahme unter „Nicht modelliert“ |
| 2.4 Aufnahme- und Entlassungstag | für Salzburg und Tirol unter „Nicht modelliert“ genannt |
| 2.5 Obergrenze je Jahr | Docstrings sagen „je Aufruf“; neuer Satz `zwei_aufenthalte` für mehrere Aufenthalte |
| 2.6 Geltung nur 2026 | Geltungsbeginn und Betrag in Steiermark und Tirol nennen nur 2026 und das fehlende Ablaufdatum |
| 3.1 Satznummern § 52 Oö | Docstrings und Kopf folgen der Zählung des Gesetzes (die Schlüssel folgen dem Werkzeug, das bei „Oö.“ trennt) |
| 3.2 Befund Salzburg | die Einkommensgrenze wird mit `geringesEinkommen` und Beispielen belegt, `verringert_unter_voll` nur für den Betragsvergleich |

## Zweite Durchsicht (Gesetzestext)

Zuerst eigene Antworten aus Gesetzes- und Verordnungstexten, dann Vergleich mit dem Code. Ohne RIS-Abfrage und ohne Bau
(Sätze also nur gelesen). Klassen wie im Skill `semantische-pruefung` (anders gezählt als oben).

Ergebnis: Alle acht Antworten beginnen mit Ja, Nein oder Offen; sieben decken sich ohne Einschränkung mit der eigenen
Lösung, zu `stmk_schutzbeduerftig` siehe 3.1. Beträge, Höchstdauern, Grenztage (27/28/29 bzw. 24/25/26 Tage,
31. 12./1. 1., eine Nacht, genau 1,5 × Richtsatz, Überstellungstag) und Ausnahmen stimmen mit dem Wortlaut.

### Klasse 1 (verdrehte Ungleichung, Rundung)

Keine.

### Klasse 2 (Widerspruch zum Rechtstext)

1. **§ 447f Abs 7 ASVG „tritt neben diesen“.** `## Nicht modelliert` in `StKAG/Kostenbeitrag.lean`,
   `SKAG/Kostenbeitrag.lean`, `TirKAG/Kostenbeitrag.lean`. Dagegen § 74 Abs 1 Z 1 StKAG, § 62 Abs 1 lit f SKAG und
   § 41a Abs 2 lit d Tir KAG: ausgenommen ist, wer ‚bereits‘ einen Kostenbeitrag nach bundesgesetzlichen Regelungen
   leistet bzw. für wen er geleistet wird. Beispiel: mitversicherter erwachsener Angehöriger in Graz mit Beitrag nach
   § 447f Abs 7 ASVG; nach der Prosa zahlt er beide, nach dem Wortlaut von Z 1 liegt die Ausnahme nahe. § 447f Abs 7
   wurde nicht gelesen; § 89 StKAG nennt beide Beiträge nebeneinander, aber nicht für dieselbe Person. Vorschlag: „neben
   diesen tritt“ streichen und das Verhältnis zur Ausnahme als nicht geprüft nennen. In Oberösterreich (§ 64 Abs 2,
   keine solche Ausnahme) trifft der Satz nach dem Wortlaut zu.

### Klasse 3 (überzogen, fehlende Bedingung)

1. **Nachweispflicht fehlt.** § 74 Abs 1 letzter Satz StKAG: ‚Die Pflicht zum Nachweis der sozialen Schutzbedürftigkeit
   obliegt der Patientin/dem Patienten.‘ Weder in `StKAG/Kostenbeitrag.lean` noch unter `## Nicht modelliert`. Die Frage
   `stmk_schutzbeduerftig` fragt gerade nach dem bloßen Geltendmachen und antwortet „Offen“, ohne die Pflicht zu nennen.
   Vorschlag: Frage auf „die Verhältnisse sind nachgewiesen, die Beurteilung steht aus“ umstellen und den Satz bei
   `Ausnahmen.schutzbeduerftig` anführen.
2. **Nur öffentliche Krankenanstalten in Oberösterreich.** § 52 Abs 1 Oö. KAG: ‚durch die Träger der öffentlichen
   Krankenanstalten‘. `OoeKAG.Kostenbeitrag.Pflicht` hat dafür kein Feld, auch Kopf und `## Nicht modelliert` nennen es
   nicht; `betrag` liefert so auch für eine private Anstalt einen Betrag. Ob eine andere Bestimmung die Regel
   ausdehnt, ist nicht geprüft. Vorschlag: Feld `oeffentlicheAnstalt` oder ausgewiesene Annahme.
3. **Jahressätze ohne Bezug zum Modell.** `zwei_aufenthalte`, `jahreswechsel_mehr_tage_gdw`,
   `jahreswechsel_nie_weniger` (`Krankenanstalten/Kostenbeitrag.lean`) handeln nur von `min` und Subtraktion, nicht von
   `zaehltage` oder `betrag`. Ein geändertes `zaehltage` bräche sie nicht; die Befunde („teilen die 28 Tage“) stützen
   sich aber auf sie. Vorschlag: über `zaehltage` formulieren.

### Klasse 4 (kleinere Unschärfen)

1. `OoeKAG`, `SKAG`, `## Geltungsbeginn`: „Erfasst sind … ab 1. Jänner 2026“; erfasst sind nur 2026 und 2027.
2. Steiermark, eine Nacht über den Jahreswechsel (31. 12. abends bis 1. 1. früh, ein Beitrag): Welches Jahr Betrag und
   Höchstdauer bestimmt, sagen weder § 74 noch das Modul; unter `## Nicht modelliert` nennen.
3. `verpflegstage 10 10 false = some 1`: gleicher Tag und nicht innerhalb von 24 Stunden ist unmöglich, sollte `none`
   sein (ohne Folge für den Betrag).
4. Prüfblatt (außerhalb des Repos): „StKAG § 66 Abs 4, Aufnahme-/Entlassungstag und Überstellung“ ist falsch; § 66
   regelt die Gebührenklassen, gemeint ist § 73 Abs 4.

### Stichproben ohne Befund

- „Ohne Wirkung“ nachgelesen: §§ 66 und 67 SKAG, §§ 89 und 96 StKAG, §§ 46 und 48 Tir KAG (Anfang).
- Judikatur: die gespeicherte VwGH-Suche ‚Kostenbeitrag Krankenanstalt‘ zeigt 20 Treffer wie angegeben; in der
  Übersicht keine Nennung der vier Bestimmungen. Die Norm-Abfragen zeigen „keine Treffer“.
- Inkrafttreten und Ende: § 74 Abs 7 StKAG ab 1. 1. 2017 (§ 118a), Fortgeltung der Verordnungen für alte Tage.
- Neue Zeile in `site/befunde.md` und die Befunde in `Vergleich.lean` sagen nicht mehr als die Sätze und Quellen.

### Durchsicht der Lean-Aussagen (unabhängiger Agent)

Kein falscher, leerer oder unerfüllbarer Satz und kein ignorierter Parameter. Die Funde betrafen Prosa, die
mehr sagte als der Satz, und Definitionen, die als Befund auftraten.

### Erledigung (zweite Durchsicht und Lean-Aussagen)

| Fund | Was getan wurde |
|---|---|
| Klasse 2: ‚§ 447f tritt neben diesen‘ (StKAG, SKAG, Tir KAG) | gestrichen; das Verhältnis zur Ausnahme für Beiträge nach Bundesrecht ist als nicht geprüft genannt |
| 3.1 Nachweispflicht § 74 Abs 1 StKAG | im Modulkopf zitiert und in der Frage zur Schutzbedürftigkeit genannt |
| 3.2 Oö. KAG nur für öffentliche Krankenanstalten | ausgewiesene Annahme im Modulkopf und in den Fragen |
| 3.3 Jahreswechsel und zwei Aufenthalte nur über `min` | Befunde sagen das; Voraussetzung ‚Höchstdauer positiv‘ ergänzt; ‚zwei‘ statt ‚mehrere‘ |
| Klasse 4: ‚ab 2026‘, `verpflegstage` am selben Tag, Prüfblatt | auf 2026 und 2027 begrenzt; unmögliche Angabe liefert `none`; Fundstelle berichtigt |
| `betrag_monoton` ohne Anwendung | Beispiel wendet den Satz an |
| Definitionen als Befund | als ausgewiesen gekennzeichnet |
| `@key` § 73 Abs 4 bei `verpflegstage` | zum Satz zur Überstellung verschoben |
| Drei Sätze gleichen Namens | `stmk_hoechstens_2026`, `ooe_hoechstens_2026`, `tirol_hoechstens_2026`; Modultabelle nennt nur Sätze |
| Befundzeile ohne Reichweite, Frage zum Jahreswechsel | Einschränkung ergänzt |

## Abschließende Durchsicht

Alle Sätze und Definitionen noch einmal gegen die fünf Paragraphen, § 82 Abs 2 und § 118a StKAG und die Verordnungen
und Verlautbarungen gelesen. Ein falsches Ergebnis (Klasse 1) außerhalb der erfassten Jahre: `betrag` prüfte die Ausnahmen
vor dem Jahr und gab etwa für Minderjährige auch 2016 null Euro aus, obwohl § 74 Abs 7 StKAG erst seit 1. Jänner 2017
gilt. Geändert:

| Stelle | Was getan wurde |
|---|---|
| `Krankenanstalten/Kostenbeitrag.lean`, `betrag` | nicht erfasste Jahre ergeben immer `keinBetragErfasst`, auch bei Ausnahmen (`betrag_nicht_erfasst`); Beispiele für 2016 und das erste nicht erfasste Jahr in den Modulen der Länder |
| `OoeKAG/Kostenbeitrag.lean`, § 52 Abs 5 | Begründung war falsch (‚Verwendung der Beiträge‘); der Absatz regelt Einbringung und Daten |
| `StKAG/Kostenbeitrag.lean`, zweite Durchsicht Klasse 4 Nr. 2 | die Nacht über den Jahreswechsel steht jetzt unter „Nicht modelliert“ |
| `Krankenanstalten/Vergleich.lean` | Anrechnung von Tagen aus anderen Ländern: Aussage auf die vier Bestimmungen begrenzt (die Gesetze sind nicht ganz gelesen); Docstrings der drei Vergleichssätze ergänzt; Verweis auf Wien |
| `Fragen/Krankenanstalten.lean`, `eine_nacht` | Antwort zu Oberösterreich als Wortlaut gekennzeichnet |
