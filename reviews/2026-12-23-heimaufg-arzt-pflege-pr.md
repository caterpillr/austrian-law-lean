# Review: HeimAufG § 5 Abs 1, Arzt und pflegerische Maßnahmen (Issue #131)

Geprüft: Diff, § 5 (`NOR40192836`), § 22 HeimAufG, ErläutRV 601 BlgNR XXIV. GP (Vorblatt, Erläuterungen, Gesetzestext), AB 608 BlgNR XXIV. GP.
Nicht geprüft: kein Lean-Lauf, keine RIS-Abfrage (die Aussage, im RIS sei keine Entscheidung zu einem Arzt gefunden worden, ist nicht nachgeprüft).

## Ergebnis

Keine Funde der Klassen K1, K2 oder K3. Drei kleine Funde der Klasse K4.

## Funde

1. **K4, `HeimAufG/Freiheitsbeschraenkung.lean`, Befund „Kein Arzt …“:** „Ein Anlass war, dass ärztliche Anordnungen oftmals nur ‚pro forma‘ erfolgten (S. 20)“
   stellt als Tatsache hin, was die ErläutRV einer Studie zuschreiben („Dies führt nach einer Studie … dazu …“). Vorschlag: „nach einer dort zitierten Studie“.
2. **K4, ebenda, Fundstelle:** Die Überschrift ‚Zu Z 2 (§ 5 Abs. 1 und 2)‘ und der erste Satz darunter stehen schon auf S. 19; „S. 20 f“ trifft alle Zitate,
   nicht den Beginn des Abschnitts. Vorschlag: „19 ff, ‚Zu Z 2 …‘“ oder so lassen.
3. **K4, ebenda, Gegenstelle:** „von Pflegepersonen“ ist weiter als der Text („von einem Angehörigen des gehobenen Dienstes für Gesundheits- und Krankenpflege“).
   Vorschlag: „vom gehobenen Pflegedienst“.

## Geprüft und in Ordnung

* Wortlautzitat § 5 Abs 1 Z 2 in den Spannungen: wortgleich.
* Materialienzitate ‚können diese … angeordnet werden‘, ‚betrauten und in der Einrichtung beschäftigten Angehörigen des gehobenen Dienstes‘, ‚(auch)‘, ‚pro forma‘: wortgleich.
* Seiten: lit e auf S. 6, ‚(auch)‘ und ‚pro forma‘ auf S. 20, das Gegenüberstellungszitat auf S. 20 f.
* Justizausschuss: § 5 Abs 1 im Ausschusstext gleicht der Regierungsvorlage; geändert wurde Abs 2. Z 1 und Z 2 entsprechen dem geltenden Text (die spätere Ergänzung betrifft Z 3).
* Gegenlesart: genannt und vorsichtig eingeordnet („deutbar“); das Abgrenzungskriterium (§ 2 ÄrzteG, § 14 GuKG) steht im Punkt davor.
* Beschäftigungserfordernis: offen ausgewiesen (Spannung und Konstruktor), das Modell folgt dem Wortlaut.
* `frage_bettgitter_aerztin`: Frage, „Nein“ und beide Teile des Satzes passen zusammen.
* Übergangsrecht: § 22 Abs 2 (Beschränkungen ab 1. Juli 2010) steht im Modul; § 22 Abs 3 (2. ErwSchG) ändert für Z 1 und Z 2 nichts.

## Erledigung

| Fund | Erledigung |
|---|---|
| K4 ‚pro forma‘ | jetzt „nach einer dort zitierten Studie“ |
| K4 S. 19 | unverändert: „S. 20 f“ gibt die Seiten der zitierten Sätze an, nicht den Beginn des Abschnitts |
| K4 „Pflegepersonen“ | jetzt „vom gehobenen Dienst für Gesundheits- und Krankenpflege“ |
