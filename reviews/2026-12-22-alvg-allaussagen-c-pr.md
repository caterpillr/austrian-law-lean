# AlVG-Allaussagen (§§ 20 bis 25, 29, 30, 35 bis 38, 41 bis 43a, 49 bis 55, 82): dritte Durchsicht

Ein weiterer frischer Claude-Agent las die Module und Fragen gegen die Normtexte, ohne die früheren Reviews. Gebaut wurde dabei nichts, die meisten
Grundmodule und die Entscheidungen lagen ihm nicht vor. Ergebnis: Klasse 1: 0, Klasse 2: 4, Klasse 3: 11. Die Funde wurden gegen den Wortlaut geprüft;
dabei fielen zwei weitere Punkte auf (unten, Nr. 16 und 17).

## Erledigung

| Nr. | Klasse | Fund | Erledigung |
|---|---|---|---|
| 1 | 2 | § 23 Abs 6: `uebergang` zieht die Krankenversicherungsbeiträge vom Gewährten ab | Lesart des Grundmoduls, im Kopf von `PensionsleistungenAllaussagen` genannt (`gewaehrt` einschließlich der Beiträge); Definition unverändert |
| 2 | 2 | § 23 Abs 7: der Prozentsatz steht in § 42 und ist nicht frei | Kopf und Docstring berichtigt; dass das Grundmodul nur ganze Prozent nimmt, ist genannt |
| 3 | 2 | § 20 Abs 3: Bedingung „minderjährig oder behindert, Haushalt oder Obsorge“ verkürzt wiedergegeben | beide Docstrings ergänzt |
| 4 | 2 | § 82 Abs 7 letzter Satz: Neufassung bei späterem Anspruchsbeginn | Offenlassen ist die Entscheidung des Grundmoduls (wie zu § 79 Abs 194); die Gegenlesart steht jetzt im Kopf und in der Frage |
| 5 | 3 | § 25 Abs 3: Verschulden auch für falsche Angaben ist eine Lesart | im Docstring von `dritte_gdw` genannt |
| 6 | 3 | § 25 Abs 2: Anteile für acht Wochen | im Docstring von `sonderbeitrag_hoehe` genannt |
| 7 | 3 | §§ 22 und 42: Fassungen gelten bis 31. 12. 2026 | in beiden Köpfen genannt |
| 8 | 3 | § 82 Abs 5: `nein` heißt nur, dass Abs 5 nicht eingreift | im Kopf genannt |
| 9 | 3 | Befund zu 42,5 vH ohne Einschränkung | auf ausgewiesene Werte (`some p`) eingeschränkt |
| 10 | 3 | § 30 Abs 1 Satz 2 nennt die Änderung der Lage der Arbeitszeit nicht | im Kopf und in der Frage genannt |
| 11 | 3 | § 30 Abs 1 Satz 1 setzt eine Maßnahme nach § 29 voraus | als Annahme genannt |
| 12 | 3 | § 49 Abs 2: Entschuldigen mit triftigem Grund | Docstring berichtigt |
| 13 | 3 | Beträge des Schulungszuschlags sind nicht die angepassten | in der Frage genannt |
| 14 | 3 | „öftere“ Kontrollmeldungen: `n` nicht geprüft | im Docstring genannt |
| 15 | 3 | „sechs oder acht“ nur als Schranke bewiesen | `rueckforderungWochen_grenzen` beweist jetzt `w = 6 ∨ w = 8` |
| 16 | 2 | Frage zum Nebenverdienst: „Wird mein Arbeitslosengeld gekürzt? Nein“ übergeht § 12 (Tage der Beschäftigung) | Frage auf die Anrechnung nach § 21a eingeschränkt, § 12 genannt |
| 17 | 3 | § 22 Abs 1 und 3 neu ab 1. 1. 2027 (§ 79 Abs 193, § 80 Abs 20) | Kopf ergänzt; das Schalttag-Beispiel nutzt jetzt 2024/25 statt 2028/29 |
