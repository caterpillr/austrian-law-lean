# Review: Salzburger Schulorganisations-Ausführungsgesetz 1995 (Ganztag, Deutschförderung, Cluster, Enteignung, Beiträge)

Geprüft: `SbgSchOAG/{Ganztag,Errichtung,Sachaufwand}.lean`, `Fragen/SalzburgPflichtschulen.lean` gegen die RIS-Texte (Cache), dazu §§ 54
und 60 (RIS) und das Erkenntnis LVwG Salzburg 405-10/1693/1/11-2026 (Zwischenstand der Themensammlung). Nicht gebaut.

**Ergebnis:** Kein Fund der Klasse 1. Fristen (§ 21 Abs 4 Z 2 und 3, § 27 Abs 2 und 7, § 42 samt Frühjahr 2020), Mindestzahlen, Zwei
Drittel, Clustergrenzen, Teilung, 40/60-Aufteilung, § 25 Rückwirkung und § 54 Abs 2 halten dem Text stand. Die zehn Fragen sind im
Ergebnis richtig; das wörtliche Zitat des LVwG und das Zitat aus § 1 Abs 9 stimmen. `gazette.py` nennt seit 1. November 2026 keine
Kundmachung zur Schulorganisation in Salzburg.

## Klasse 2 (falsche Aussage)

**2.1 Vorbehalt der Lehrerstunden und Räume gibt es für die Einrichtungspflicht nicht.**
Datei `Fragen/SalzburgPflichtschulen.lean`, `frage_salzburg_tagesbetreuung_drei_tage`: „die Betreuung steht unter dem Vorbehalt der
Lehrerstunden und Räume (§ 27 Abs 4 und § 14 Abs 3)“. Ebenso `SbgSchOAG/Ganztag.lean`, Docstring von `Betreuung`: „die Pflicht nach
Satz 1 (vorbehaltlich Lehrerstunden und Räumen nach § 14 Abs 3)“.
Beleg: § 27 Abs 4 Satz 1 lautet „Die Tagesbetreuung ist ab einer Mindestzahl von 15 … einzurichten“, ohne Vorbehalt. § 14 Abs 3 Satz 2
betrifft nur die „Bewilligung zur Festlegung der Schule als ganztägige Schulform“; in der Frage wird die Schule schon so geführt. Die
Lehrerstunden des § 27 Abs 4 (letzter Satz) binden nur die Ausnahme unter der Mindestzahl.
Vorschlag: Den Halbsatz in beiden Docstrings streichen, allenfalls: „vorausgesetzt, die Schule ist als ganztägige Schulform bewilligt
(§ 14 Abs 2 und 3)“.

## Klasse 3

**3.1** `Ganztag.weiteresKlassenSemester`: `some true` hängt nur an `bisher < 4`. Nach § 24 Abs 2 Satz 2 ist die Klasse nur zu besuchen,
„bis auf Grund der Testergebnisse …“ ein Deutschförderkurs oder der Unterricht ohne Förderung möglich ist. Ein Kind, das das nach einem
Semester erreicht, bekommt trotzdem `true`. Vorschlag: Testergebnis als Eingabe (`Wertung`), oder im Docstring sagen, dass `true` nur
die Höchstzahl meint und kein weiteres Semester zusagt.

**3.2** `SbgSchOAG/Sachaufwand.lean`: Titel und Modultabelle nennen „§§ 37 bis 42“, § 40 (Polytechnische Schulen: § 37 gilt sinngemäß)
ist weder modelliert noch unter „Nicht modelliert“ oder mit `@nicht-modelliert` genannt. Vorschlag: `errichtungBeitrag` und
`laufendBeitrag` ausdrücklich auch auf § 40 beziehen (`@key p40/t1`) und unter „Modelliert“ nennen.

**3.3** `Sachaufwand.sonderschuleLand_kein_beitrag` entfaltet nur die Definition (`if true then .keine`), steht aber ohne den Vermerk
„ausgewiesen“ als Befund und als Schlüsselsatz in der Modultabelle. Vorschlag: im Docstring ausweisen, aus der Modultabelle nehmen
(dort etwa `software_faelle` oder `sbgschoag_antrag_grenzen`), den Befund ohne Satzverweis führen oder streichen.

**3.4** `Sachaufwand.mittelschuleUmfang`: § 38 Abs 3 beschränkt nur die Gemeinde, die dem Sprengel der Schwerpunktmittelschule angehört
„und in der (dem) ein Schüler seinen Wohnsitz hat“. Die Funktion gibt `.nurLaufend` allein aus `schwerpunkt`; die beiden
Voraussetzungen stehen weder als Eingabe noch als Annahme. Vorschlag: als Annahme in den Docstring.

## Klasse 4

**4.1** `Ganztag.lean`, „Nicht modelliert“: „§ 25 Satz 1 (…, als Eingabe nur im Namen der Funktion)“ ist unverständlich; keine Funktion
trägt diese Eingabe. Vorschlag: den Zusatz streichen.

**4.2** `SbgSchOAG/Schulsachaufwand.lean` (nicht im Diff) führt „§ 36 bis § 40 …, § 41 bis § 43“ als nicht modelliert; §§ 37 bis 42
stehen jetzt teils in `Sachaufwand`. Vorschlag: Verweis auf `SbgSchOAG.Sachaufwand` ergänzen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 | Behoben: Vorbehalt aus der Antwort gestrichen. |
| 3.1 | Doc-Kommentar: `true` betrifft nur die Höchstzahl. |
| 3.2 | § 40 im Kopf genannt, ohne eigene Zuordnung. |
| 3.3 | Als ausgewiesen gekennzeichnet, aus der Modultabelle genommen. |
| 3.4 | Voraussetzungen des § 38 Abs 3 als Annahme genannt. |
| 4.1 | Halbsatz gestrichen. |
| 4.2 | Unverändert: die Datei liegt außerhalb dieses Beitrags. |
