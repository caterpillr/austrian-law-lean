# Review: Weingesetz 2009 §§ 9 bis 12, 25, 57, 61 (Qualitätsstufen, Prüfnummer, Lese, Strafen)

Stand 31. 12. 2026. Geprüft gegen die RIS-Texte im Zwischenspeicher; nicht gebaut. `gazette.py find "Weingesetz" WeinG`: keine
Kundmachung seit 1. 11. 2026. Ergebnis: ein Fund der Klasse 1, zwei der Klasse 2, drei kleinere.

## Klasse 1 (falsches Ergebnis)

**1. Zweite Prädikatsbezeichnung wird nicht geprüft.**
Datei `AustrianLawLean/WeinG/Qualitaetsstufen.lean`, `stufeErfuellt` (über sie auch `praedikatImVerkehr`).
Bei `zweiteStufe := some z` prüft die Funktion nur das Verbot für Eiswein und Strohwein, nicht die Voraussetzungen von z.
Gegenbeispiel: `stufeErfuellt ⟨2026,9,1⟩ 190 { musterPraedikat .spaetlese with zweiteStufe := some .trockenbeerenauslese }`
ergibt `erfuellt`. Ein Wein mit 19° KMW dürfte danach auch als Trockenbeerenauslese bezeichnet werden.
§ 11 Abs 1 Z 5 verlangt dafür 30° KMW (und höchstens 2,4 g/l flüchtige Säure), Abs 2 Z 1 die Voraussetzungen der
angeführten Weine.
Vorschlag: für `some z` mit z ≠ Stufe auch Mindestmostgewicht und Säuregrenze von z verlangen; die Lesemerkmale von z als
eigene Wertung führen oder `lesemerkmale` ausdrücklich für beide Stufen gelten lassen. Satz dazu: Spätlese mit zweiter
Bezeichnung Trockenbeerenauslese bei 190 ergibt `nichtErfuellt`, bei 300 `erfuellt`.

## Klasse 2 (falsche Aussage)

**2. „§ 10 Abs 1 und 5 lauteten seit 2009 wie heute“ ist für Abs 5 falsch.**
Datei `WeinG/Qualitaetsstufen.lean`, Kopf, Abschnitt „Geltungsbeginn“.
`NOR40111447` (ab 18. 11. 2009), Abs 5 Z 3 und 4: „höchstens 9 g je Liter beträgt“ und „der Gesamtalkoholgehalt höchstens
13% vol. beträgt“. Heute: 4 g bzw. 9 g mit Säurebedingung und vorhandener Alkohol höchstens 12,9. Nur Abs 1 ist gleich.
Vorschlag: „§ 10 Abs 1 lautete seit 2009 wie heute; Abs 5 erlaubte 2009 bis 9 g/l Zucker ohne Säurebedingung und stellte auf
höchstens 13 % vol Gesamtalkohol ab.“ Bis wann diese Fassung galt, vorher am Dokument nachsehen.

**3. Frage zur sechsten Untersuchung: „Nein“ gilt nicht für den gestellten Sachverhalt.**
Datei `Fragen/WeinStufen.lean`, `frage_sechste_untersuchung`.
Gefragt ist nach fünf „untersuchen lassen“, der Satz rechnet mit fünf schon **kostenlosen** (`vorherKostenlos = 5`).
Wurde bei einer der fünf keine Prüfnummer erteilt, war sie nicht kostenlos (§ 25 Abs 12: „Weitere Voraussetzung für die
kostenlose Untersuchung ist, dass die staatliche Prüfnummer erteilt wird“); dann kann die sechste kostenlos sein müssen.
Vorschlag: „… heuer schon fünf kostenlose Untersuchungen gehabt. Muss die nächste auch kostenlos sein?“

## Klasse 3 und 4 (kleiner)

**4. (3) Vollernter nur für Spätlese und Eiswein.** `WeinG/Lese.lean`, `vorfuehrung`, `vollernterMeldung`.
§ 12 Abs 5 Satz 3 gestattet Traubenvollernter „bei der Lese von Trauben für Spätlese- und Eiswein“; der Kopf führt
`p12/abs5/satz3` als modelliert, die Gestattung und ihre Reichweite kommen aber weder im Code noch unter „Nicht modelliert“
vor. `vollernterMeldung` kann `rechtzeitig` auch bei einer Lese für andere Prädikatsweine liefern, ohne das zu sagen.
Vorschlag: unter „Nicht modelliert“ und im Docstring nennen, dass die Zulässigkeit des Vollernters nicht geprüft wird.

**5. (4) Unverständlicher Befund.** `WeinG/Lese.lean`, `## Befunde`, zweiter Punkt: „muss am Vortag bis 19:00 Uhr
verständigen; um 9:00 nicht mehr“. Gemeint ist: Beginnt die Lese erst um 9:00 oder später, entfällt die zusätzliche
Verständigung. So hinschreiben.

**6. (4) Befunde ohne Hinweis auf die Lesart.** `WeinG/Pruefnummer.lean`, `## Befunde`, Punkte 1 und 2: Beginn der Sperre
erst nach vier Wochen und Sperre noch am Jahrestag sind Lesarten (unter „Annahmen“ samt Gegenlesart). Je „nach der Lesart
des Modells“ ergänzen.

## Ohne Befund

Grenzwerte der §§ 9, 10 Abs 1 und 5, 11 Abs 1 und 3, 12 Abs 3 bis 6 und 9, 25 Abs 4, 7, 10 und 12; Strafrahmen und
Schuldform der §§ 57 und 61; die Kette § 16 Abs 2, § 18 Abs 1 Z 3, § 57 Abs 1 Z 1; die offene Lesart zu § 61 Abs 3 Z 2;
die übrigen sieben Fragen. Die VwGH-Angaben zu § 61 Abs 4 stimmen mit den gespeicherten Rechtssätzen überein.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: `grenzenErfuellt` gilt auch für die zweite Bezeichnung; Satz `zweite_bezeichnung_grenzen`. |
| 2 | Behoben: Kopf beschreibt § 10 Abs 5 in der Fassung von 2009 getrennt. |
| 3 | Behoben: Frage spricht von fünf kostenlosen Untersuchungen. |
| 4 | Unter „Nicht modelliert“ von `WeinG/Lese.lean` ausgewiesen. |
| 5 | Befund neu formuliert. |
| 6 | Lesarten in beiden Befunden genannt. |
