# Review vor dem PR: Oö. POG 1992 § 3a Abs 4 bis 6 (30. 12. 2026)

Geprüft: `OOePflichtschulorgG/Tagesbetreuung.lean` und `Fragen.lean` gegen den RIS-Text (§ 3a `LOO40012416`, § 37). Kein Build.

**Nachrechnung aus dem Text** (Gesetz zuerst gelesen; die Antworten nicht streng blind, weil der Diff vor dem Aufschreiben
sichtbar war): Frage 15 ja (mit Bewilligung, Personal, zu Schuljahresbeginn), Frage 14 ja (Abs 5), Frage 9 ja (Beginn mit
15, Grenze 10). Grenzzahlen 7 bis 16 wie im Modell; vor dem 1. September 2011 `none`. Kein Widerspruch im Ergebnis.

Zitate wörtlich (`tools/zitate.py --offline`: OK). Rechtsprechungssuche wiederholt und um die fehlenden Kombinationen der
beiden Suchworte ergänzt: nur Ra 2024/10/0040 (zu § 53), wie im Kopf.

## Befunde

Klasse 1: keine.

1. **Klasse 2. `frage_ganztaegig_15`, `frage_ganztaegig_14` (`Fragen.lean`): Bedingung fehlt.** Abs 4 und 5 knüpfen an die
   Anmeldung „zu Beginn eines Schuljahres“. Beispiel: 15 Anmeldungen erst im März begründen keine Pflicht, die Antwort sagt
   „Ja“. Fix: „zu Beginn eines Schuljahres“ in beide Fragen aufnehmen.
2. **Klasse 3. `untergrenze`, Lesart „Weg des Schuljahresbeginns“, `frage_einstellen_neun`.** Die Eingabe ist als „über 15
   oder über 12“ beschrieben. Ein Beginn nach Abs 5 (etwa 9 Kinder, sonst kein Zustandekommen; oder 11 ohne diese
   Bedingung) ist keines von beiden, hat aber die Grenze 8 bzw. 10. Die Frage setzt den Beginn mit 15 fest, die Antwort sagt
   dennoch „wenn sie den Weg über 15 genommen hat“ und beweist als zweiten Teil den Weg über 12. Fix: `zweiterWeg` als
   „Führung nach den Werten bei sonstigem Nichtzustandekommen“ beschreiben (Abs 4 und 5); Antwort „Ja, Grenze 10 (Lesart)“,
   den Weg über 12 als eigenen Satz außerhalb der Antwort.
3. **Klasse 3. `## Befunde`.** „Ein Schulbeginn über 12 gilt nur …, ohne diese Bedingung bleibt es bei 15“ ist so falsch:
   12 Kinder ohne die Bedingung dürfen nach Abs 5 ganztägig beginnen. Gemeint ist die Pflicht. „Die Untergrenze … fällt
   zusammen mit der Befugnis“ ist unverständlich (gemeint: sie gleicht den Mindestzahlen des Abs 5).
4. **Klasse 3. `## Nicht modelliert`.** § 3a Abs 1 bis 3 fehlen (Abs 2 hat eine Rechenregel: alle angemeldet, zwei Drittel
   Zustimmung). „§§ 4 ff., Abs 2 zu den Beiträgen“ ist unverständlich (Beiträge: § 5 Abs 2).
5. **Klasse 3. Lesart Bewilligung bei Abs 5.** Kein Satz oder Beispiel zeigt die Gegenlesart. Nicht genannt ist, dass nach
   § 37 Abs 3 Z 1 nur bei 15 bzw. 12 Anmeldungen bewilligt wird: Bei 8 bis 11 kann nur eine ältere Bewilligung gemeint sein.
6. **Klasse 3. Fragen 2 und 3** nennen das Land nicht („eine Schule“). Fix: „oberösterreichische Pflichtschule“.
7. **Klasse 3. `Tagesbetreuung.lean`** hat keine Zeile `-- Modultabelle:`; das Modul fehlt damit in der Inhaltsübersicht.
8. **Klasse 3. Sätze und Docstrings.** `pflicht_unter_15_ohne_fallback`, `neun_nur_auf_zweitem_weg` und
   `abs5_und_pflicht_schliessen_aus` entfalten nur die Definitionen, ohne das zu sagen. Der letzte spricht von der Pflicht,
   behauptet aber nur `abs5Befugt… = false`. „Eine `false`“ statt „Ein `false`“. „Die Funktionen geben … `none`“ gilt nur für
   die drei Funktionen mit Stichtag.
9. **Klasse 3. `reviews/2026-12-30-oo-pflichtschul-tagesbetreuung.md`.** Die „Erledigung“ übergeht die dortigen Befunde 6
   und 8 bis 12; 6, 9 und 10 bestehen noch (hier 1, 3, 4). Fix: je Befund eine Zeile.

Prüfblatt: §§ 3b, 3c und 37 nachgelesen; „ohne Wirkung“ hält für die modellierten Zahlen (zu § 37 siehe Befund 5).

## Erledigung (30. Dezember 2026)

| Befund | Ergebnis |
|---|---|
| 1 Schuljahresbeginn in den Fragen | ergänzt |
| 2 Untergrenze und Frage zu neun Kindern | Lesart, Docstring und Antwort neu gefasst |
| 3, 4 Befunde und Nicht modelliert | neu gefasst; § 3a Abs 1 bis 3 genannt |
| 5 Bewilligung bei Abs 5 | § 37 Abs 3 Z 1 im Kopf genannt (Wortlaut nachgelesen) |
| 6 bis 8 | Land in den Fragen, Modultabelle-Zeile, Sätze als ausgewiesen bezeichnet |
| 9 offene Punkte des früheren Reviews | frühere Befunde 6, 9 und 10 sind mit 1, 3 und 4 erledigt; 8 (Datumswache) im Kopf berichtigt; 11 (Docstrings) berichtigt; 12 (Bildungsdirektion seit LGBl. Nr. 64/2018) ohne Änderung: das Modell nennt nur die Bewilligung |
