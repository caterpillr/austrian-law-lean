# Review UUIG Salzburg §§ 26–31, § 52 Abs 19 (30. Dezember 2026)

M = `AustrianLawLean/SbgUIG/Umweltinformation.lean`, F = `AustrianLawLean/Fragen/StatistikGeodaten1.lean`. Werte unten mit `#eval` nachgerechnet.

## Funde

1. **[1] M `covidOffen`, `rechtzeitigBescheid`, `rechtzeitigGeheimhaltung`, `rechtzeitigErledigung` (§§ 27, 30, 31; COVID-19-VwBG § 2).** `covidOffen` nimmt für jede Funktion das Ende von `erledigungsfrist` (4 Wochen), nie die eigene Frist.
   - Bescheid, Einlangen 1. 2. 2020, Tag 10. 4. 2020: `nein`, obwohl die 2 Monate (1. 4.) in den Zeitraum fallen (richtig `offen`).
   - Geheimhaltung, Zugang 1. 3. 2020, Tag 15. 4. 2020: `offen`, obwohl die 2 Wochen am 15. 3. vor dem Zeitraum endeten (richtig `nein`).
   - Erledigung, 1. 2. 2020, verlängert `.ja` (bis 28. 3.), Tag 15. 4.: `nein` (richtig `offen`). Auch das verlängerte Ende beim Bescheid wird aus der falschen Frist berechnet. Der Befund zu `covidOffen` behauptet das Gegenteil.
2. **[1] M `emissionAblehnbar`, `emission_nur_z1_z4_z5`, Befund (§ 28 Abs 3 Satz 2).** „bleiben als Ablehnungsgründe nur § 29 Abs 2 Z 1, 4 und 5“ ist falsch: Ausgeschlossen sind nur Abs 2 Z 2, 3, 6, 7, 8. Alle Gründe des § 29 Abs 1 (Z 1–5) bleiben. Beispiel: ein missbräuchliches Begehren nach Emissionsdaten (Abs 1 Z 1) darf abgelehnt werden.
3. **[1] M `rechtzeitigErledigung`, `rechtzeitigBescheid`; F `frage_frist_eine_monat`, `frage_bescheid_zwei_monate` (§ 27 Abs 1 „unverzüglich, längstens aber“; § 31 Abs 1 „ohne unnötigen Aufschub, spätestens aber“).** `ja` („rechtzeitig“) bis zur Höchstfrist, obwohl diese nur notwendig ist. Eine sofort beantwortbare Anfrage vom 11. 1., erledigt am 11. 2., ergibt `ja`. Weder Docstring noch Kopf sagen, dass `ja` nur „Höchstfrist gewahrt“ heißt; beim Bescheid fehlt „ohne unnötigen Aufschub“ ganz.
4. **[1] F `frage_samstag_offen`.** „Ab Dienstag ist die Antwort in jedem Fall zu spät“: Der Satz gilt nur ohne Verlängerung (`.nein`) und nur für das eine Datum 23. 1. 2027. Mit wirksamer Verlängerung (§ 27 Abs 2) ist der 26. 1. rechtzeitig. Allgemein („meine Frist endet an einem Samstag“) ist auch ein freier Montag denkbar. Bewiesen ist kein Allsatz.
5. **[2] M Kopf „Geltungsbeginn“/„Nicht modelliert“, `erledigungsfrist` (§ 52 Abs 19 Z 2, § 26 Abs 2).** Begehren vor dem 23. 12., Präzisierung danach: Das Modell setzt `einlangen` = Präzisierung und rechnet neues Recht. Das Verfahren lief aber am 23. 12. vielleicht schon (dann altes Recht). Die Lesart ist nicht genannt. Beispiel: Begehren 10. 12., Präzisierung 28. 12.: neu 28. 1., alt (28 Tage) 25. 1.
6. **[2] M Kopf, `rechtzeitigErledigung`, „Nicht modelliert“ (§ 27 Abs 2 Satz 3 alt).** Genannt ist nur die Mitteilung „binnen eines Monats“. Für Begehren vor dem 23. 12. gilt „binnen drei Wochen“. Wer `verlaengert` nach dem Docstring füllt, hält bei einem Begehren vom 1. 12. eine Mitteilung in der vierten Woche für wirksam.
7. **[2] M `mitzuteilen`/`ueberschreitung` (§ 28 Abs 2 Z 4 und Abs 3 Satz 2).** Überschreitungen von Emissionsgrenzwerten sind Emissionsinformationen. Die Lesart, dass Abs 3 Satz 2 auch hier Z 6/7 ausschließt (dann bei Abs 1 `nein`, Abs 2 `ja`: mitteilen), fehlt, ebenso der Widerspruch zum Schlussteil. Das Modell gibt `offen` und nennt nur zwei Lesarten.
8. **[2] M `rechtzeitigBescheid`, „Nicht modelliert“ (§ 31 Abs 4).** Abs 4 nimmt Angelegenheiten des Datenschutzes im automationsunterstützten Datenverkehr von Abs 1 aus. Das ist weder Eingabe noch Annahme, sondern als „keine Frist“ abgetan. In so einem Fall liefert das Modell trotzdem `nein` („Bescheid verspätet“).
9. **[2] M Kopf „Geltungsbeginn“.** „geben alle Funktionen `offen`“ stimmt nicht: `erledigungsfrist`, `verlaengerteFrist`, `mitzuteilen`, `emissionAblehnbar` haben keine Datumsschranke (Einlangen 2010 liefert ein Datum).
10. **[2] M `verlaengerteFrist` (§ 27 Abs 2 „um einen weiteren Monat“).** `plusMonate 2` ist eine nicht genannte Lesart. Einlangen 31. 1. 2027: Modell 31. 3.; Grundfrist 28. 2. plus ein Monat ergäbe 28. 3. Am 30. 3. sagt das Modell `ja`.
11. **[3] M `mitzuteilen` (§ 29 Abs 1 „kann unterbleiben“, Abs 3).** `nein` heißt nur „keine Pflicht“, nicht „darf nicht mitgeteilt werden“. Das sollte dastehen, ebenso dass `abs1`/`abs2` das Ergebnis nach der Abwägung des Abs 3 meinen.
12. **[3] M Kopf.** Alte Fassung § 27 „7. 10. 2007“: laut RIS-Dokument `LSB40008804` Inkrafttreten 1. 10. 2007.
13. **[3] M „Nicht modelliert“ (§ 52).** „Abs 2 bis 18 … betreffen andere Abschnitte, mit Ausnahme von Abs 19“: Abs 9 und 10 betreffen §§ 26, 29, 31; der Satz widerspricht sich zudem.
14. **[3] M `rechtzeitigGeheimhaltung` (§ 30 Abs 1).** Fristbeginn mit dem Zugang ist eine Lesart, aber nicht so bezeichnet.
15. **[3] M „Rechtsprechung“.** „Für §§ 27, 30 und 31 gibt es keine Entscheidung im RIS“ ist weiter als die Abfrage (nur Kurztitel). Besser: „mit dieser Abfrage nicht gefunden“.
16. **[3] F `frage_frist_eine_monat`.** Verlängerung: „schriftlich“ fehlt; Fristbeginn bei Präzisierung fehlt. Das Theorem belegt nur das Datum.

## Geprüft ohne Fund

- Alle wörtlichen Zitate im Kopf (§§ 27 neu/alt, 28, 30, 31, 52 Abs 19) stimmen mit dem Text überein.
- 22./23. 12. 2026: 19. 1. bzw. 23. 1. 2027; 11. 1. → 11. 2.; 31. 1. → 28. 2.
- Samstag 23. 1.: bis 23. `ja`, 24./25. `offen`, ab 26. `nein` (ohne Verlängerung). Der Kopf nennt die Verschiebung nach § 33 AVG ausdrücklich als offen.
- Bescheid 15. 1. → 15. 3. 2027; Geheimhaltung 1. 2. → 15. 2. 2027.
- Z 1, 2, 3, 5 hängen nur an § 29 Abs 1; Z 4 bei (nein, nein) `ja`, bei (ja, ja) `nein`.
- `verlaengerung_kuerzt_nie` und `covidOffen_ja_iff` decken ihre Docstrings.
- Die Fragen beginnen mit Ja bzw. „Das ist offen“ und nennen Salzburg.

Reviewer: fresh subagent, no access to the author's reasoning.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Corona-Hemmung nahm immer die Erledigungsfrist | behoben: `covidOffen` erhält je Funktion das eigene Ende (Erledigung: verlängerte Frist; Bescheid: zwei Monate; Geheimhaltung: zwei Wochen) |
| 2 Emissionen: falsche Aufzählung im Befund | behoben: Befund nennt jetzt nur die Gründe des § 29 Abs 2; Abs 1 bleibt unberührt |
| 3 `ja` als Rechtzeitigkeit ohne „unverzüglich“ | behoben in Befund, Frage 1 und Frage 3 (Höchstfrist, „ohne unnötigen Aufschub“) |
| 4 Samstags-Frage als Allsatz | behoben: die Antwort gilt ohne Verlängerung; mit wirksamer Verlängerung ändert sich das |
| 5 Präzisierung und Fassung | nicht gerechnet; als Lesart unter „Nicht modelliert“ benannt, der Aufrufer wählt den Tag |
| 6 Mitteilung der Verlängerung „binnen drei Wochen“ (alt) | benannt unter „Nicht modelliert“; die Mitteilung bleibt Eingabe |
| 7 Lesart Abs 3 Satz 2 für Z 4 | nicht geändert: das Modell führt zwei Lesarten, die dritte ist nicht gesondert benannt (offene Frage an den Maintainer) |
| 8 § 31 Abs 4 (Datenschutz) | benannt: der Aufrufer muss den Fall ausschließen |
| 9 Geltungsbeginn sagt „alle Funktionen offen“ | behoben: Wortlaut präzisiert |
| 10 Verlängerung „um einen weiteren Monat“ auf die Grundfrist | behoben: `verlaengerteFrist` rechnet Grundfrist + ein Monat (alt: + 28 Tage) |
| 11 `nein` heißt nicht „darf nicht“ | im Befund ergänzt |
| 12 Inkrafttreten 1. 10. 2007 | behoben |
| 13 § 52 „widerspricht sich“ | behoben: Abs 9, 10 und 19 einzeln genannt |
| 14 Fristbeginn Geheimhaltung | als Lesart benannt |
| 15 „keine Entscheidung im RIS“ | behoben: „mit dieser Abfrage nichts gefunden; je Paragraph nicht abgefragt“ |
| 16 Schriftlichkeit und Präzisierung in der Frage | nicht geändert: die Antwort betrifft nur die Frist |
