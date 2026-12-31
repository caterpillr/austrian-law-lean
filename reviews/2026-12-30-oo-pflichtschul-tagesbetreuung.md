# Review: Oö. POG 1992 § 3a Abs 4 bis 6, ganztägige Schulform (30. 12. 2026)

Geprüft: `AustrianLawLean/OOePflichtschulorgG/Tagesbetreuung.lean` und `Fragen.lean` gegen den lokalen RIS-Text `LOO40012416`
und § 37 im lokalen Gesetzestext. Zuerst wurde nur der Gesetzestext ausgewertet, dann das Modell. Kein RIS-Abruf, kein Build.

## Ergebnis aus dem Text (vor dem Modell)

| Anmeldungen | ohne 12er-Alternative | mit 12er-Alternative | Einstellung bei Absinken (15er-Weg / 12er-Weg) |
|---|---|---|---|
| 7 | nichts | nichts | ja / ja |
| 8, 9 | nichts | darf (Abs 5) | ja / nein |
| 10, 11 | darf | darf | nein / nein |
| 12, 14 | darf | muss (Abs 4 Z 2) | nein / nein |
| 15, 16 | muss | muss | nein / nein |

Die Zahlen der Definitionen stimmen mit dieser Tabelle überein. Abweichung nur bei 12 bis 14 mit Alternative (Befund 3).

## Befunde

1. **Klasse 1. Zitat Abs 5 nicht wörtlich** (Kopf von `Tagesbetreuung.lean`). Nach „die personellen Voraussetzungen“ fehlt ohne
   Auslassungszeichen „(Lehrerinnen und Lehrer, Erzieherinnen und Erzieher, Freizeitpädagoginnen und -pädagogen)“. Die übrigen
   „…“-Zitate des Kopfs stehen wörtlich im Text.
2. **Klasse 1. `frage_ganztaegig_14` (`Fragen.lean`) antwortet falsch bzw. unvollständig.** „Nicht aufgrund der Pflicht“ gilt nur
   ohne die 12er-Alternative; käme die Tagesbetreuung sonst nicht zustande, besteht bei 14 die Pflicht (Abs 4 Z 2). Die Frage nennt
   diese Annahme nicht (im Satz steht still `false`). Auch Bewilligung und Personal fehlen. „Wenn sie mindestens 10 Kinder hat“
   passt nicht zu einer Frage mit 14. Besser: „Ja, sie darf (Bewilligung, Personal); muss sie, wenn sonst nichts zustande käme.“
3. **Klasse 2. Überschneidung bei 12 bis 14 mit Alternative.** `abs5BefugtFestgestellt` und `pflichtBeginnFestgestellt` sind hier
   beide `true` („darf“ und „muss“). Der erste Halbsatz des Abs 5 erfasst dem Wortlaut nach auch diese Zahlen; dass die Pflicht
   vorgeht, steht weder unter `## Lesarten` noch in einem Satz. Der Docstring („Schulbeginn unter der Pflichtgrenze“) verdeckt das.
4. **Klasse 2. Bewilligung bei Abs 5.** Die Lesart ist benannt, aber fest verdrahtet: `bewilligt = false` gibt `some false`, ohne
   Satz, der den Unterschied zur Gegenlesart zeigt. Außerdem verschweigt der Kopf, dass § 37 Abs 3 Z 1 die Bewilligung nur bei
   15 bzw. 12 Anmeldungen vorsieht: Bei 8 bis 11 kann „bewilligt“ nur eine schon bestehende Bewilligung meinen.
5. **Klasse 2. `frage_einstellen_neun`.** „Wenn sie zu Beginn den Weg über 15 genommen hat“ lässt Schulen aus, die nach Abs 5 mit
   10 bis 14 begonnen haben (auch dort Grenze 10). „9 Kinder genügen“ gilt nur bei weiter gegebenem Personal (Abs 4 Satz 2).
   Ebenso sagt `untergrenze` und die Lesart „Weg des Schuljahresbeginns“ („über die Zahl 15“) nichts zum Abs-5-Beginn.
6. **Klasse 2. `frage_ganztaegig_15`.** „Zu Beginn eines Schuljahres angemeldet“ fehlt in Frage und Antwort.
7. **Klasse 2. `einstellenPflichtFestgestellt`, `fortfuehrungErlaubtFestgestellt`:** Die Docstrings sagen nicht, was `false` heißt
   (nur „Abs 6 verlangt keine Einstellung“ bzw. „Abs 4 Satz 2 erlaubt das Bleiben nicht“). Bei den beiden anderen ist es gesagt.
8. **Klasse 2. Datumswache.** „Die Funktionen geben für jeden Stichtag vor dem 1. September 2011 `none`“ gilt nur für
   `pflichtBeginn`, `abs5Befugt`, `einstellenPflicht`. Die `…Festgestellt`-Funktionen haben keinen Stichtag, und zu
   `fortfuehrungErlaubtFestgestellt` gibt es keine datierte Fassung. Die drei datierten Wachen selbst sind richtig.
9. **Klasse 2. Befunde.** „Ein Schulbeginn über 12 gilt nur …, ohne diese Bedingung bleibt es bei 15 (… Abs 5 zweiter Halbsatz)“:
   15 ist nur die Pflichtgrenze; nach Abs 5 darf ohne die Bedingung ab 10 geführt werden. Auch „Ein Schulbeginn gilt“ ist unklar.
10. **Klasse 2. `## Nicht modelliert`.** „§§ 4 ff., Abs 2 zu den Beiträgen“ ist unverständlich: Die Beiträge stehen in § 5 Abs 2,
    § 4 regelt den Schulerhalter, § 3a Abs 2 die verschränkte Abfolge. § 3a Abs 1 bis 3 fehlen in der Liste.
11. **Klasse 3. `abs5_und_pflicht_schliessen_aus`** ist nur für `sonstNichtZustande = false` bewiesen (gilt auch für `true`; mit
    Abs 4 Z 2 schließen sie einander nicht aus, Befund 3). Docstring `pflichtBeginnFestgestellt`: „Eine `false`“ statt „Ein `false`“.
12. **Klasse 3.** „Bewilligung der Bildungsdirektion“ ist der heutige Wortlaut des § 37 (Anm. LGBl. Nr. 64/2018); die Funktionen
    reichen bis 2011 zurück.

Nicht geprüft: die im Kopf genannten früheren Fassungen (`LOO40007145`, `LOO12004897`) und ihre Zeiträume.

Befunde der Klasse 1: 2

## Erledigung

| Befund | Erledigung |
| --- | --- |
| Klasse 1: Zitat zu § 3a Abs 5 ohne die Klammer „(Lehrerinnen und Lehrer, …)“ | Im Kopf von `Tagesbetreuung.lean` wörtlich ergänzt; `tools/zitate.py --offline` OK |
| Klasse 1: `frage_ganztaegig_14` gilt nur ohne die Zwölfer-Alternative | Antwort in `Fragen.lean` nennt die Annahmen und den Fall mit Alternative |
| Klasse 2: Befugnis (Abs 5) und Pflicht (Abs 4) gleichzeitig bei 12 bis 14 mit Alternative | Docstring von `abs5BefugtFestgestellt` nennt das Zusammentreffen |
| Klasse 2: Lesart der Bewilligung auch für Abs 5 | Im Kopf als Lesart genannt; kein eigener Gegensatz-Beispielsatz (offen) |
| Klasse 2: `frage_einstellen_neun` ließ Schulen aus, die mit 10 bis 14 begonnen haben | Frage auf den Start mit 15 eingegrenzt |
| Klasse 2: Docstrings von `einstellenPflichtFestgestellt` und `fortfuehrungErlaubtFestgestellt` sagen nicht, was `false` heißt | Ergänzt |
| Nicht bearbeitet: frühere Fassungen (`LOO40007145`, `LOO12004897`) nicht geprüft | Offen; im PR.md genannt |
