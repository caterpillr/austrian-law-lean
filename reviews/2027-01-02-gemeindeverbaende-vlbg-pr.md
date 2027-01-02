# Review: Vorarlberger Gemeindeverbände (Verordnungen 20000049, 20000780, 20000827)

Datum: 2. Jänner 2027. Unabhängige semantische Gegenprüfung (`.agents/skills/semantische-pruefung/SKILL.md`) der Module unter
`AustrianLawLean/VlbgGemeindeverbaende/` und der Fragen `AustrianLawLean/Fragen/GemeindeverbaendeVorarlberg.lean`.

Geprüft gegen die zwischengespeicherte Gesamtfassung der drei Verordnungen (Geltung 2. Jänner 2027) und, soweit vorhanden, gegen frühere
Fassungen (`LVB40000717`, `LVB40000719`, `LVB40000724`, `LVB40028542`, `LVB40028543`, `LVB40028545`). Keine neuen RIS-Abfragen, kein
Build; das Vorarlberger Gemeindegesetz lag nicht vor. Die Rechtsprechung wurde nicht erneut abgefragt.

## Befunde

| Nr. | Klasse | Datei, Deklaration | Quelle | Befund | Vorschlag |
| --- | --- | --- | --- | --- | --- |
| 1 | 2 | `Verbandsverordnung.lean`, `finanzkraftCent` (Haushaltsjahr 2020), Beispiel `finanzkraftCent 2020 true 100 200 = some 100` | § 11 Abs 1 (`LVB40042795`): „die Finanzkraft im Jahr 2020 bestimmt sich nach dem Voranschlag 2019.“ Frühere Fassung `LVB40000719` (§ 8, bis 18. 4. 2019): „50 v.H. der Gesamteinnahmen des Voranschlages“ | Die Funktion nimmt für 2020 die Hälfte der Einzahlungen der operativen Gebarung eines Finanzierungsvoranschlages 2019, auch im ersten Jahr. § 11 Abs 1 nennt nur die Quelle (Voranschlag 2019), nicht diese Größe. Für den Voranschlag 2019 galt nach dem früheren § 8 die Hälfte der Gesamteinnahmen, im ersten Jahr des laufenden Jahres. Das Ergebnis `some …` kann also auf der falschen Größe beruhen. | Für 2020 `none` (`if haushaltsjahr ≤ 2020 then none`), Beispiel anpassen, `@key …/p11@LVB40042795/abs1` durch einen Eintrag „nicht modelliert: Größe im Voranschlag 2019 nicht bestimmt“ ersetzen. Im Abschnitt „Geltungsbeginn“ festhalten, dass der frühere § 8 bereits einen Finanzkraft-Satz mit den Gesamteinnahmen hatte. |
| 2 | 4 | `Schulerhalterverband.lean`, `ausschussEinladungGewahrt`, `vorstandEinladungGewahrt`, `darfVergeben` | § 6 Abs 4, § 7 Abs 6 und Abs 4 | Die `@key` decken ganze Absätze, abgebildet ist nur ein Teil: § 6 Abs 4 nur Satz 3, § 7 Abs 6 nicht die Einberufung auf Verlangen zweier Mitglieder, § 7 Abs 4 nicht der Ausschluss von Voranschlag, Rechnungsabschluss und Geschäftsbericht. Der letzte Punkt steht auch im freien Hinweis unter „Nicht modelliert“ nicht. | `@key` auf Satzebene; die übrigen Sätze als `@nicht-modelliert` mit Grund. |
| 3 | 4 | `Verbandsverordnung.lean`, Modulkopf und Zeile `-- Modultabelle:` | § 8 (`LVB40042791`) | `veroeffentlichungsort` setzt § 8 um, aber die Liste der Dokumentnummern im Kopf und die Modultabelle („§§ 3, 4, 6, 7, 11“) nennen § 8 nicht. | `LVB40042791` (§ 8) ergänzen, Zeile auf „§§ 3, 4, 6, 7, 8, 11“, Erzeugnisse neu erzeugen. |
| 4 | 4 | `Krankenhausverband.lean`, Befund zu `vlbgAuDreiVonFuenf` | § 7 Abs 2 | Der Befund spricht allgemein von „zwei aus zwei verschiedenen anderen Gemeinden“, der Satz prüft nur Schoppernau und Warth. Die Aussage stimmt, ist aber nur an einem Beispiel gezeigt. | „zum Beispiel einer aus Schoppernau und einer aus Warth“ oder Allsatz. |
| 5 | 4 | Beispiele in allen drei Modulen | Geltungstage | Für mehrere Stichtage fehlt das Beispiel am ersten geltenden Tag: `sonstigeBeitrag` (20. 12. 1990), `vorstandBeschlussfaehig` (12. 10. 1985), `verlangenDerGemeinde` (11. 11. 2025), `veroeffentlichungsort` (30. 7. 2022). | Je ein `example` mit diesem Tag. |

Keine Funde der Klassen 1 und 3.

## Ohne Fund

- Wertgrenzen 725 Euro und 14.530 Euro, Verteilungsschlüssel (beide Fassungen des § 2 von 20000827), Sitzzahlen (beide Fassungen des § 6),
  Beschlussfähigkeit, Zu- und Abschläge nach § 3 Abs 3, Vorschuss, Urkundenfertigung, Eilbefugnisse, Termine nach § 11 Abs 2 von 20000049
  samt Wochenenden, Zehnjahresgrenze (gleich in `LVB40000717`), Wirksamwerden nach § 4 Abs 3.
- Die sechs Fragen und ihre Antworten entsprechen dem Wortlaut.
- Als „ohne Wirkung“ eingestufte Bestimmungen, stichprobenweise neu gelesen (§§ 10 und 11 von 20000780, § 12 von 20000049): Die Einstufung
  trägt.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| Klasse 2 | `finanzkraftCent` gibt bis 2020 `none`; § 11 Abs 1 unter „Nicht modelliert“; früherer § 8 im Geltungsbeginn genannt. |
| Klasse 4 | § 8 in der Modultabelle ergänzt. Die `@key`-Marken über teilweise modellierte Absätze, der allgemein formulierte Befund zu drei Stimmen aus Au (ein Beispiel) und fehlende Beispiele am ersten Geltungstag bleiben. |
