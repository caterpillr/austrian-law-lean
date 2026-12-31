# Review K-HeizG: Kleinfeuerung, mittelgroße Anlage, umfassende Überprüfung (31. Dezember 2026)

Geprüft gegen den lokalen Gesetzestext (Krnt-20000257.txt, LKT40016678/14793/14794). Kein RIS-Abruf, nichts gebaut.

## Befunde

1. **Klasse 1**, `Begriffe.kombiniertMittelgross`, `kombiniert_zwei_kleine`, `frage_zwei_kessel`: § 20a Abs 1 erfasst nur „Eine aus zwei oder mehreren mittelgroßen Feuerungsanlagen gebildete Kombination“, und lit a/b sprechen von „dieser mittelgroßen Feuerungsanlagen“.
   Zwei Kessel zu je 600 kW sind nach § 3 Z 38a nicht mittelgroß, also nach dem Wortlaut nicht erfasst. Das Modell sagt `.ja` (auch die Antwort „Ja“ samt Registrierungsfolge), ohne Lesart-Hinweis.
   Ebenso liefert `[1200]` (eine einzige Anlage) eine „Kombination“. Vorschlag: jede Leistung mit `mittelgross` prüfen und mindestens zwei verlangen; eine andere Lesart wäre als offen zu führen.
2. **Klasse 1**, dieselbe Funktion und `@key 20000257/p20a/abs1`: Der Schlusssatz fehlt: „Diese Bestimmungen kommen nicht zur Anwendung, wenn die Feuerungsanlagen nicht gleichzeitig betrieben werden.“
   Es gibt keine Eingabe dafür und keinen Eintrag unter „Nicht modelliert“; bei nicht gleichzeitigem Betrieb ist `.ja` falsch.
3. **Klasse 1**, dieselbe Funktion und Frage 1: Anl. 4 Art II Abs 2: „§ 20a Abs. 1, in der Fassung des Art. I, gilt nicht für diese mittelgroßen Feuerungsanlagen.“ (Altanlagen).
   Die Ausnahme ist weder Eingabe noch Annahme, und die Frage nennt kein Inbetriebnahmedatum. Die Antwort „Ja“ gilt nicht für Altanlagen.
4. **Klasse 3**, `kombiniertMittelgross` bei Summe ab 50 MW: Der Kopf nennt die Obergrenze „offen“, der Code gibt trotzdem fest `.nein` (etwa `[30000, 30000]`). Bei offener Lesart gehört dort `.offen` hin, samt Satz am Beispiel.
5. **Klasse 2**, Kopf `Begriffe`, „Nicht modelliert“: „§ 20a Abs 3 bis 5 und § 32 Abs 2 (Altanlagen, Registrierung bis 1. Jänner 2020)“ ist falsch zugeordnet. Die Altanlagenregel steht in Anl. 4 Art II Abs 2.
   § 32 Abs 2 hebt das K-HeizG LGBl. Nr. 63/1998 auf; § 20a Abs 3 bis 5 betreffen Umweltbundesamt, Änderungsanzeige und Registerdaten.
6. **Klasse 2**, Docstring `kombiniert_zwei_kleine`: „Ohne gemeinsamen Schornstein und ohne Wertung `ja` gilt die Kombination nicht.“ Bei `.offen` ist das Ergebnis `.offen` (so auch Frage 1); bewiesen ist nur der Fall `.nein`.
7. **Klasse 2**, Docstring `vor_giltab_none`: Er handelt von 20 000 kW und „mehr als 20 MW“, der Satz beweist aber `none` am 20. Dezember 2018.
8. **Klasse 2**, `giltAb`, `ersteUeberpruefung`, Kopf „Geltungsbeginn“: Anl. 4 Art II Abs 1 Z 1 nennt nur „§ 21 Abs. 2 lit. b Z 2 und 3“, nicht Z 1. Z 1 fällt, falls von LGBl. 21/2018 überhaupt geändert, unter Z 2 („die übrigen Bestimmungen“, früherer Termin).
   Der 21. Dezember 2018 ist für Z 1 also nicht belegt. `none` ist nur vorsichtig, der Grund muss aber als Modellgrenze benannt werden.
9. **Klasse 2**, Docstring `ersteUeberpruefung` („Pflicht zur umfassenden Überprüfung“) und Antwort Frage 2 („Alle drei Jahre“): § 21 Abs 2 verpflichtet die Verordnung („sind jedenfalls folgende Überprüfungen vorzusehen“); den Betreiber bindet § 22 Abs 1 an „die in der Verordnung nach § 21 vorgesehenen Überprüfungen“.
   Abs 3a erlaubt „Ausnahmen von den Überprüfungen in technisch begründeten Fällen“. Dieser Vorbehalt fehlt in Antwort 2 (dort nur: kürzerer Zeitraum ungeprüft).
10. **Klasse 2**, `@nicht-modelliert 20000257/p3`: Die übrigen Z gehören angeblich alle zu Herstellerpflichten (§§ 4 bis 19). Z 12 (Blockheizkraftwerk), Z 14 (Brennstoffwärmeleistung), Z 40 (Nennwärmeleistung) und Z 41 (nicht standardisierte biogene Brennstoffe) tragen aber § 21 und die Module.
11. **Klasse 3**, `kleinfeuerung`: § 3 Z 33 verlangt außer „bis zu einer Nennwärmeleistung von 400 kW“ auch Zweck (Raumheizung, Warmwasser), Feuerstätte und Abgasanlage. Der Kopf sagt „nur als Zahlengrenzen“, der Docstring nicht; `true` heißt nur „innerhalb der Leistungsgrenze“.
12. **Klasse 4**, Kopf `Ueberpruefung`, Lesart Z 1: „Fristende offen, siehe Kopf zu § 21 Abs 2 lit b Z 1“ verweist auf sich selbst.

## Eigene Antworten

- Schwellen: Kleinfeuerung bis einschließlich 400 kW Nennwärme; mittelgroß ab einschließlich 1 MW bis ausschließlich 50 MW; Z 2 „1 MW bis 20 MW“ beidseitig einschließlich; Z 3 „mehr als 20 MW“.
- 300 kW: kein wiederkehrendes Intervall im Gesetz; Z 1 nur bei nicht standardisierten biogenen Brennstoffen oder BHKW.
- 1000 kW: alle drei Jahre (Brennstoffwärme). 20 000 kW: alle drei Jahre. 20 001 kW: jährlich.
- 2 × 600 kW, gemeinsamer Schornstein: nach dem Wortlaut keine Kombination mittelgroßer Anlagen, daher nicht nach § 20a Abs 1 mittelgroß.
- 20. Dezember 2018: § 20a und Z 2/3 in der Fassung LGBl. 21/2018 gelten noch nicht; für Z 1 ergibt der Text diesen Stichtag nicht.
- 21. Dezember 2018: beide gelten (§ 20a Abs 1 nicht für Altanlagen nach Art II Abs 2).

## Gesamturteil

Die Schwellenwerte und die Intervalle nach § 21 Abs 2 lit b Z 2 und 3 samt Grenzen und Stichtag sind richtig abgebildet. Die Aggregation nach § 20a Abs 1 ist dagegen nicht wortlauttreu: Sie lässt das Merkmal „mittelgroßen“, den Schlusssatz zum gleichzeitigen Betrieb und die Altanlagenausnahme weg.
`kombiniertMittelgross`, der zugehörige Satz, Frage 1 und die Modultabellenzeile sollten vor dem Commit korrigiert werden.

## Erledigung

| Nr. | Klasse | Erledigung |
| --- | --- | --- |
| 1 | 1 | Vorfrage (Einzelanlagen unter 1 MW) als `offen` geführt, Kopf nennt die Lesart; `kombiniertMittelgross`: `offen` statt `ja`, Beispiel `kombiniert_zwei_kleine`. |
| 2 | 1 | Schlusssatz „nicht gleichzeitig betrieben“ als Eingabe `gleichzeitig`; Ergebnis `nein`, Satz `kombiniert_ausnahmen`. |
| 3 | 1 | Altanlagen (Anl. 4 Art II Abs 2) als Eingabe `altanlage`; Ergebnis `nein`, Satz `kombiniert_ausnahmen`. |
| 4 | 3 | Summe ab 50 MW ist `offen` (Kopf: Obergrenze nicht entschieden); Satz `kombiniert_obergrenze`. |
| 5 | 2 | Kopf korrigiert: § 20a Abs 3 bis 5 und § 32 Abs 2 sowie Anl. 4 Art II Abs 2 getrennt aufgeführt. |
| 6 | 2 | Docstring `kombiniert_zwei_kleine` nennt nur, was bewiesen ist (`nein` bei fehlendem Schornstein). |
| 7 | 2 | Docstring `vor_giltab_none` beschreibt jetzt das Datum, nicht die 20-MW-Grenze. |
| 8 | 2 | Kopf „Geltungsbeginn“: Z 1 hat kein belegtes Datum; `none` vor 21. 12. 2018 als Modellgrenze benannt. |
| 9 | 2 | Docstring Z 1 und Antwort 2: Verordnung als Träger der Pflicht, Ausnahmen nach Abs 3a genannt. |
| 10 | 2 | `@nicht-modelliert` § 3: Begründung korrigiert; Z 12, 14, 40, 41 als Tatsachen-Eingaben für § 21 genannt. |
| 11 | 3 | `kleinfeuerung`: Docstring nennt, dass nur die Leistungsgrenze geprüft wird. |
| 12 | 4 | Selbstverweis im Kopf durch „Abschnitt Nicht modelliert“ ersetzt. |
