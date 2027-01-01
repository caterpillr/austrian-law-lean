# Review: NÖ Gemeinde-Bezügegesetz (20000131), weiterer Durchgang vor dem PR

Keine Rechtsauskunft.

**Urteil:** Nach Korrektur der Befunde 1 und 2 (beides Fragentexte) einreichbar. Kein Fund der Klasse 1.

## Geprüft
`AustrianLawLean/NOeGBezG/Amtsbezug.lean`, `Pension.lean`, `Option.lean`, `AustrianLawLean/Fragen/NOeGBezG.lean`. Normtext: lokale
Gesamtfassung zum 1. 1. 2027 (NÖ-20000131); für Befund 2 auch § 15 NÖ LBG 1997 (NÖ-20000052). Zuerst eigene Antworten aus Text,
Fragen und Signaturen, dann das Modell, danach die früheren Reviews.

## Schritt 1 (Grenztage, aus dem Text)
- 31. 12. 1998 fristgerecht (Donnerstag), 1. 1. 1999 nicht. Ausscheiden 30. 6. 1974 ohne, 1. 7. 1974 mit Anspruch (§ 19).
- Tod 8. 3. 1991 ohne, 10. 3. 1991 mit Hinterbliebenenpension; 9. 3. 1991 nach § 20 Abs 5 nicht ausgeschlossen.
- 113 Monate = 9 Jahre, 114 = 10 (§ 12 Abs 1, für § 22 Abs 1 als Lesart). § 27: Juni 2005 720, Juli 2005 722, Juli 2007 738.
- 1.200 Einwohner: Spanne 35 bis 50 v.H.; für heute amtierende Bürgermeister gilt aber § 25 Abs 1 (Gesetz 1997).

## Befunde
1. **Klasse 2.** `Fragen/NOeGBezG.lean`, `frage_noe_gbezg_neues_recht`: Die Frage („noch keine zehn Jahre, und haben nichts erklärt“) wird mit „Nein“ beantwortet. Mit der im Modell gewählten Rundung (§§ 22 Abs 1, 12 Abs 1) gelten 114 bis 119 Monate als zehn Jahre: Wer 9 Jahre und 7 Monate hatte, ist Altfall (`stellung false true 115 none = some .altfall`), das alte Gesetz gilt weiter. Vorschlag: „noch keine neuneinhalb Jahre“ fragen oder die Rundung in Frage und Antwort nennen.
2. **Klasse 2.** ebd., `frage_noe_gbezg_festsetzung`: Gefragt wird in der Gegenwart, ob der Gemeinderat 40 v.H. festsetzen darf; „Ja … wenn das NÖ Gemeinde-Bezügegesetz gilt“ sagt nicht, wann. Für Bürgermeister nach § 25 Abs 1 (jede erstmalige Betrauung nach dem 30. 6. 1998) gilt das Gesetz 1997, dessen § 15 Abs 1 für 1.001 bis 2.500 Einwohner einen festen Satz (42 %) vorsieht. Die Spanne des § 4 ist für Zeiträume ab 1. 7. 1998 nur noch Maßstab der Altfälle und Optierenden (§§ 22 Abs 4, 24 Abs 1, so der Kopf von `Amtsbezug`). Vorschlag: Frage auf diesen Maßstab umstellen oder in der Antwort sagen, dass für heute neu betraute Bürgermeister das Gesetz 1997 gilt.
3. **Klasse 3.** `Pension.lean`, `pensionsProzent` und Kopf „Nicht modelliert“: § 20 Abs 2 („Laufende Zuwendungen nach § 12 bleiben von den Bestimmungen der Novelle LGBl. 1005–6 unberührt“) wird nur als „§ 20 Abs 1 bis 4“ aufgezählt. Vor dieser Novelle angefallene Pensionen richten sich insoweit nach dem früheren Recht; `pensionsProzent` rechnet ohne Datum den heutigen Satz. Vorschlag: im Docstring und Kopf sagen, dass solche Altpensionen nicht erfasst sind (auch im Prüfblatt steht „kein Einfluss“).
4. **Klasse 3.** `frage_noe_gbezg_abfindung`: Das „Ja“ nennt die Ausnahme des § 15 Abs 2 nicht (der Anspruch auf Abfindung erlischt, wenn die Wählbarkeit wegen gerichtlicher Verurteilung verloren geht oder ginge). Vorschlag: ein Halbsatz in der Antwort.

## Stichproben
- Prüfblatt „no effect“, neu gelesen: § 9 (Entstehen, Erlöschen) und § 26a (Entfall der Anpassung bis 2012, Bemessungsgrundlage ist Eingabe): zutreffend. § 20 Abs 1 bis 4: für Abs 2 nicht zutreffend (Befund 3).
- Rechtsprechung: die Angabe der Trefferzahlen zu ‚Gemeinde-BezügeG NÖ‘ (Lvwg 3, Vwgh, Vfgh, Justiz 0) stimmt mit dem Index der Abfrage überein. Der Wortlaut der VwGH-Rechtssätze (2010/12/0176, 94/12/0077) liegt lokal nicht vor und ist nicht geprüft.
- Alle „…“-Zitate der vier Dateien stehen wörtlich im Gesamttext. Stufen, Schwellen 114, Faktoren, Tabelle des § 27, Beitragsstufen und Optionssätze ohne Befund.

## Erledigung

| Befund | Was geschah |
|---|---|
| 1 | Behoben: Die Frage nennt neuneinhalb Jahre. |
| 2 | Behoben: Die Frage spricht vom Altfall, die Antwort nennt das Gesetz 1997 für spätere Bürgermeister. |
| 3 | Behoben: § 20 Abs 2 im Docstring, im Kopf und im Prüfblatt. |
| 4 | Behoben: Antwort nennt § 15 Abs 2. |
