# Review: Wiener Energieeffizienzgesetz 2026 (öffentliche Einrichtungen), 2. 1. 2027

Geprüft: `AustrianLawLean/WrEEffG/Oeffentliche.lean`, `AustrianLawLean/Fragen/WrEnergieeffizienz.lean` und das Prüfblatt, gegen den Gesetzestext. Erst blind (nur Docstrings, Signaturen, Fragen), dann gegen die Rümpfe. Lake und Gate nicht ausgeführt. Keine Rechtsauskunft.

## Befunde

1. `Oeffentliche.lean:Verstoss`/`strafe` (samt Docstring und `## Befunde`) und `Fragen:frage_quote_verfehlt_keine_strafe`, Klasse 1. § 19 Abs 1 Z 2: „unrichtige Angaben gemäß § 8 Abs. 2 übermittelt **oder die Übermittlung der Angaben unterlässt**“.
   Das Modell kennt nur `unrichtigeAngaben`; das Unterlassen fehlt. Die Antwort sagt „Strafbar sind nur die Verletzung der Auskunftspflicht und unrichtige Angaben“: Wer die Angaben nicht übermittelt, hielte sich für straflos. Konstruktor, Fall in `strafe`, Beispiel, Befund und Antwort ergänzen.
2. `Fragen:frage_amtsgebaeude_800` und `Oeffentliche.lean:pruefpflichtNach10`, Klasse 1. § 10 Abs 1 Satz 1: „Öffentliche Einrichtungen haben die Nutzung von Energieleistungsverträgen für die Renovierung großer Gebäude, die sich im Eigentum öffentlicher Einrichtungen befinden, soweit zu gewährleisten, als dies technisch und kosteneffizient durchführbar ist.“
   Die Antwort sagt: „Ob sie dann abgeschlossen werden, sagt das Gesetz nicht.“ Das ist falsch: Bei eigenen großen Gebäuden ist die Nutzung zu gewährleisten, soweit durchführbar. Satz 1 ist nirgends modelliert oder als nicht modelliert genannt, der `@key` beansprucht aber den ganzen Abs 1.
3. `Oeffentliche.lean:einsparzielErreicht` (Docstring, `@nicht-modelliert abs3`, `## Nicht modelliert`), `Fragen:frage_einsparung_2027_offen`, Prüfblatt Zeile „§ 5 Abs 3 bis 8“, Klasse 1. § 5 Abs 3 Satz 2: „Verringerungen des Endenergieverbrauchs im öffentlichen Verkehr **können für die Erfüllung der Verpflichtung gemäß Abs. 1 berücksichtigt werden**.“
   Das Modell sagt „Der Verbrauch ist ohne öffentlichen Verkehr zu nehmen“, die Antwort „Der öffentliche Verkehr zählt nicht (§ 5 Abs 2)“. Ausgenommen ist er nur von der Pflicht; seine Einsparungen dürfen angerechnet werden. Damit kann ein Ergebnis „nicht erreicht“ falsch sein. Das Prüfblatt führt die Stelle als „no effect“.
4. `Oeffentliche.lean:bewertungspflicht`, Klasse 2. § 4 Abs 1: „in relevanten Sektoren bei Planungs-, Politik- und größeren Investitionsentscheidungen“; andere Sektoren als Energie zählen nur, „soweit diese Sektoren Auswirkungen auf den Energieverbrauch und die Energieeffizienz haben“.
   Die Funktion liefert für jede Entscheidung über 100 Mio Euro `true`. Sektor und Art der Entscheidung sind weder Eingabe noch ausgewiesene Annahme.
5. `Oeffentliche.lean:renovierungsquoteErfuellt`, Klasse 2. § 6 Abs 1: „zu renovieren und damit zu Niedrigstenergiegebäuden oder Nullemissionsgebäuden umzubauen“.
   Docstring und Parameter `renoviertM2` nennen die Bedingung nicht: Auch eine gewöhnliche Renovierung würde mitgezählt.
6. `Oeffentliche.lean:Gebaeude`/`imAusgangswert`, Klasse 2. § 6 Abs 2: „Gesamtfläche der **konditionierten** Gebäude **im Eigentum** öffentlicher Einrichtungen“.
   Beides ist weder Feld noch ausgewiesene Annahme; ein unbeheiztes oder nur genutztes Gebäude mit 251 m² geht in den Ausgangswert ein.
7. `Oeffentliche.lean:pflicht` (Docstring), Klasse 2. § 6 Abs 5 Schlussteil: „Die **in Z 1 und 2** genannten Gebäude sind soweit zu renovieren, als dies technisch und kosteneffizient möglich und gesetzlich zulässig ist.“
   Der Docstring schreibt dieses „soweit“ allen drei Ausnahmen zu. Für Z 3 steht es nicht dort (nur „eingeschränkt anwendbar“ und die Nachweispflicht). `offen` ist vertretbar, die Begründung ist es nicht.
8. `Fragen:frage_geschaetzte_daten`, `frage_quote_verfehlt_keine_strafe`, Klasse 3. Die Antworten sagen mehr als ihr Satz: „Ab dem 12. Oktober 2027 nicht mehr“ steht nur als `example` im Modul (zudem Umkehrschluss aus „bis zum“, als Lesart nennen); Strafkatalog und 10.000 Euro stehen nicht im Satz der Frage. Beide Aussagen in die Sätze aufnehmen.
9. `Oeffentliche.lean:Gebaeude`, `pruefpflichtNach10`, Klasse 4. „mehr als 250 m2“ bzw. „750 m2“: Flächen nur in ganzen m²; 250,5 m² lässt sich nicht eingeben, Abrunden ergäbe das falsche Ergebnis. Rundungsverbot als Annahme nennen oder kleinere Einheit.
10. Prüfblatt Zeile „§ 8“, Klasse 4. „no effect“ trifft nicht ganz: § 8 Abs 2 bestimmt, welche Angaben nach § 19 Abs 1 Z 2 strafbewehrt sind (die Verbrauchsdaten nur „soweit diese Angaben vorliegen“); freiwillige Angaben nach Abs 3 fallen nicht darunter.

## Bestätigt

* § 4 Abs 1 Grenzen: 100 Mio bzw. 175 Mio genau nein, ein Cent darüber ja.
* § 5 Abs 1, 2027: j = 6, von Hand: kumulativ 981 000 > 886 000 (nicht erreicht), je Jahr 981 000 ≤ 981 000 (erreicht). „Offen“ ist richtig.
* § 20 Abs 1: 11. 10. 2027 ja, 12. 10. nein. § 20 Abs 2 und § 6 Abs 6: aus 2026 für 2027 bis 2029, aus 2027 für 2028 und 2029.
* § 6: 250 m² nein, 251 m² ja; genau 3 % erfüllt; Abs 4 als „oder“ mit sozialem Wohnzweck; Anrechnung Z 1 und 2 ja, Z 3 nein.
* § 7 Abs 1: 31. 12. 2030 ja, 1. 1. 2031 nein. § 10 Abs 1 Satz 2: 750 nein, 751 ja. § 24: RIS-Beginn 17. 7. 2026.
* § 19: Renovierungsquote und Einsparung sind nicht genannt; `keineUebertretung` ist als „nach diesem Gesetz“ ehrlich bezeichnet. `hoechstens 1000000` Cent und die Beschränkung auf Einrichtungen außerhalb der Gebietskörperschaften stimmen.
* Die vier Sätze des Moduls beweisen, was Name und Docstring sagen.
* Prüfblatt „no effect“, Stichprobe: § 9 (Verweis) und § 10 Abs 2 (Kann-Regel, Erhaltungspflicht ohne gerechnete Folge) halten; § 5 Abs 3 hält nicht (Befund 3), § 8 nur eingeschränkt (Befund 10).

Zusammenfassung: 3 Befunde der Klasse 1, 4 der Klasse 2 (dazu 1 der Klasse 3 und 2 der Klasse 4).

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1 (§ 19 Abs 1 Z 2, Klasse 1) | `Verstoss.unterlassteUebermittlung` eingeführt, `strafe` gibt dafür bis 10.000 Euro (für Träger außerhalb Gebietskörperschaften), Befunde, Frage und Prüfblatt angepasst, Beispiele ergänzt |
| 2 (§ 10 Abs 1 Satz 1, Klasse 1) | Satz 1 als Wertung nicht gerechnet (Tag `@nicht-modelliert`), `@key` auf Satz 2 eingeschränkt, Antwort der Frage auf „offen“ für die Nutzungspflicht geändert |
| 3 (§ 5 Abs 3 Satz 2, Klasse 1) | Verkehrseinsparungen als anrechenbar beschrieben (gehen in die Eingabe `verbrauch`), Frage, Docstring, Prüfblatt und Abgleich angepasst |
| 4 (§ 4 Abs 1 Sektoren und Entscheidungsart, Klasse 2) | im Docstring als Eingabe benannt (nicht gerechnet) |
| 5 (§ 6 Abs 1 Umbau zu Niedrigstenergie, Klasse 2) | Docstring: `renoviertM2` ist die umgebaute Fläche |
| 6 (§ 6 Abs 2 konditioniert, im Eigentum, Klasse 2) | Docstring: nur solche Gebäude werden eingegeben |
| 7 (§ 6 Abs 5 Schlussteil, Klasse 2) | Docstring von `pflicht` und `anrechenbar` getrennt: „soweit“ nur für Z 1 und 2 |
| 8 (Antworten sagen mehr, Klasse 3) | Antwort zur Einsparung auf „offen“ mit Lesarten; „ab 12. 10. nicht mehr“ gestrichen |
| 9 (Flächen in ganzen m², Klasse 4) | im Docstring als Annahme genannt |
| 10 (Prüfblatt § 8, Klasse 4) | Zeile auf „changes a result“ geändert |

Zwei Grenzfälle der Klasse 1 hat das Modell vorher nicht gefangen. Das ist der Grund, warum die Fragen vor dem Abgleich erneut geprüft wurden. Nach der Überarbeitung: `stellen` 0 Fehler, Zitate OK.
