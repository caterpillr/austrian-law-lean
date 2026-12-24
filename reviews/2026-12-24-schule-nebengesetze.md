# Review: SchVG §§ 6–10 und SchUG-BKV §§ 5, 28, 31, 32 (24. 12. 2026)

Geprüft gegen die gespeicherten RIS-Texte (keine Abfragen, kein Build). `SVG` = `SchVG/Landesvertretung.lean`, `D` = `SchUGBer/Dauer.lean`, `F` = `Fragen/SchulNebengesetze.lean`.
In Ordnung: Normzitate in „…“ stehen im Text, Stichtage stimmen mit den R2-Fassungsdaten überein, alle Fragen beginnen mit Ja, Nein oder Offen.
Die Ergebnisse der letzten Judikatur-Abfragen lagen bei diesem Review noch nicht vor und sind hier nicht geprüft.

## Klasse 1 (falsche Antwort oder falsche Aussage)
1. **D `hoechstdauerSemester`, `weiterbesuchUeberschreitetHoechstdauer`, `hoechstdauerStichtag`, `hoechstdauer_grenze`, `hoechstdauer_zum_datum`; F `frage_neuntes_semester`; Befund „Die Höchstdauer ist scharf“.**
   § 31: das Zweifache der Ausbildungsdauer, bei vier Jahren also acht Jahre = 16 Semester. Das Modell verdoppelt `vorgesehen`, gibt aber für „vier Jahre (acht Semester)“ `4` ein: Höchstdauer 8 Semester, also die einfache Dauer. Die Antwort „Nein“ ist falsch, richtig ist **Ja** (Ende erst beim 17. Semester, § 32 Abs 1 Z 3; andere Gründe vorbehalten).
   `hoechstdauer_beispiel_zwei_semester` liest dasselbe Argument als Semesterzahl. Docstring „das siebte Semester ist noch im Rahmen“: `4 7 = false` betrifft das achte. Der Befund hat zudem einen abgebrochenen Satz („Die Die Einheit Semester …“).
2. **D `darfWiederholen`, `wiederholung_einmal`, `wiederholenStichtag`; F `frage_zweite_wiederholung`; Befund „Wiederholen ist nur einmal möglich“; Annahme (3).**
   § 28 Abs 2: Der Schulleiter kann in besonders berücksichtigungswürdigen Fällen eine weitere Wiederholung des Moduls bewilligen. Das Modell sagt `false`, die Frage „Nein“; richtig ist Offen (nur mit Bewilligung), in einem eigenen Ausgang.
   Annahme (3) „zweite Wiederholung ist Kolloquium-Sache“ ist falsch (Abs 2 betrifft das Modul). Der Befund („nach einer zweiten Wiederholung gibt es keine dritte“) widerspricht sich. „§ 28 Abs 2 bis 4“ in „Nicht modelliert“: Abs 3 ist aufgehoben, Abs 4 gibt es im Text nicht.
3. **SVG `auflageMindestens2Wochen`, `auflageStichtag`.** § 9 Abs 2: Auflage „vom Tag der Wahlausschreibung an, durch mindestens zwei Wochen“. Die Funktion kennt nur das Ende, nicht den Beginn. Eine Auflage vom 10. bis 15. März (Ausschreibung 1. März) gilt in beiden Lesarten als „mindestens zwei Wochen lang“. Beginn als Eingabe führen oder den Beginn am Ausschreibungstag als Annahme nennen und Namen und Docstring einschränken.
4. **SVG Befund zu `zulaessige_zahlen` und Docstring `mitglieder_drittel`.** „13 oder 31 … auch wenn sie innerhalb der Grenzen liegt“: 31 liegt über 30 (§ 6 Abs 1).

## Klasse 2 (weiter als der Beweis)
5. **SVG Befund „Die Funktion endet nur bei einem Schulwechsel …“, `nur_schulwechsel_ohne_bereichswechsel_endet_nicht`.** „nur in einem einzigen Fall nicht“: § 7 Abs 3 letzter Satz nennt einen zweiten (Antreten zur Reife-, Befähigungs- oder Abschlussprüfung). Der Satz gilt nur über die selbst gewählte Aufzählung `Funktionsende`, die diesen Fall weglässt. Der Befund sagt beides.
6. **D Befund „Erneute Aufnahme … nur nach einer Abmeldung möglich“, `nur_abmeldung_wiederaufnahme`; F `frage_nach_abschluss`, `frage_nach_abmeldung`.** Der Satz betrifft nur die Sperre des § 5 Abs 1 Z 3 für **ordentliche** Studierende.
   § 6 Abs 1 erlaubt trotzdem die Aufnahme als außerordentlicher Studierender (einzelne Module; wichtige Gründe), also ist das unbedingte „Nein“ zu weit. Vereinbarte Privatschulgründe (§ 32 Abs 4) nennt § 5 Abs 1 Z 3 nicht. Das „Ja“ nach Abmeldung setzt § 5 Abs 1 Z 1 und 2 voraus.
7. **SVG „## Rechtsprechung“: „gibt es also keine Entscheidung“.** Gesucht wurde nur das Wort „Schülervertretung“, ohne Justiz; die LVwG-Suche ist nach dem Abrufbericht nicht bestätigt. Richtig ist „bei dieser Suche keine gefunden“.

## Klasse 3 (Lesart unklar oder fehlt)
8. **SVG `beispielWahltag`; F `frage_ausschreibung_zu_spaet`.** 29. März 2027 ist Ostermontag und liegt nicht am Ende des Unterrichtsjahres: Nach § 7 Abs 1 kann an diesem Tag nicht gewählt werden. Einen Schultag im Juni oder Juli nehmen.
9. **SVG `bekanntgabeRechtzeitig`, `bekanntgabe_grenze`.** § 9 Abs 1 verlangt, dass die Verständigung spätestens drei Wochen vorher **zugestellt werden kann**. Das Modell setzt Bekanntgabe am 21. Tag als rechtzeitig (ohne Zustellweg). Die Lesart steht nur im Docstring, nicht in den Annahmen; der Befund sagt es unbedingt.
   Außerdem ist „keine Verschiebung auf Werktage“ fest entschieden; AGENTS.md verlangt bei Rückwärtsfristen eine offene Lesart.
10. **F `frage_auflage_offen`.** Die Frage nennt den Tag der Ausschreibung nicht; der Satz setzt den 1. März voraus. In die Frage aufnehmen.
11. **D „## Rechtsprechung“.** „Abfrage … läuft noch (siehe „Nicht modelliert“)“: dort steht nichts dazu. „zehn Vwgh-Entscheidungen gelesen“: der Abrufbericht führt mindestens Ra 2020/22/0083 als nicht gelesen. Gerade diese nennt die Höchstdauer bei einem viersemestrigen Kolleg (Parteivorbringen) und gehört gelesen.

## Klasse 4 (Wortlaut, Verweise)
12. **SVG „Nicht modelliert“.** Bundesschülervertretung ist §§ 21–24 (nicht 20–22), Zentrallehranstaltenschülervertretung §§ 25–28 (nicht 23–25), Verfahren §§ 29–33. § 9 Abs 3 (Einwendungen, drei Tage) fehlt. Titel und Modultabelle nennen §§ 6–10, für §§ 8 und 10 gibt es keine Definition.
13. **D „Nicht modelliert“.** Das Übergangsrecht der Novelle BGBl. I Nr. 105/2026 steht in § 69 **Abs 25**, nicht „Abs 23 Z 2 und Z 6“ (Abs 23 ist BGBl. I Nr. 121/2024, Z 6 aufgehoben).
14. **D „## Geltungsbeginn“ und Befund Stichtag.** Bei § 32 fehlt die Fassung 1. 3. 1997 bis 31. 8. 2010; `hoechstdauerStichtag` fehlt bei den Stichtag-Funktionen. „die Beendigung muss … ab 1. November 2022 liegen“ ist eine Grenze des Modells, nicht des Gesetzes.
15. **SVG `auflage_lesarten_verschieden`.** Für Lesart A fehlt die Gegenseite der Grenze (13. März: `false`).

## Schritt 1 (blind)
13 Mitglieder: Nein. 15: Ja (§ 6). Ausschreibung 2. 3. 2027: Nein (§ 9 Abs 1), mit dem Vorbehalt, dass an diesem Wahltag nicht gewählt werden kann (§ 7 Abs 1).
Für den 29. 3. 2027: späteste Ausschreibung 1. 3.; Zustellbarkeit der Bekanntgabe bis 8. 3. (Absendung entsprechend früher); Auflage ab 1. 3. bis 14. 3. (Tag mitgezählt) bzw. 15. 3. (nicht mitgezählt).
Schulwechsel im selben Bereich: Nein. Auflage 1.–14. 3.: Offen. Nach Abmeldung wieder: Ja (§ 5 Abs 1 Z 3). Nach Abschluss: Nein als ordentlicher Studierender, § 6 bleibt.
Neuntes Semester bei vier Jahren: **Ja** (§ 31: 16 Semester). Zweite Modulwiederholung: Offen, nur mit Bewilligung (§ 28 Abs 2).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Höchstdauer (Klasse 1) | Richtig: Das Modell verlangte Semester; vier Jahre sind acht Semester, Höchstdauer sechzehn. `SchUGBer/Dauer.lean` (`hoechstdauerSemester`, `hoechstdauer_grenze`, `hoechstdauer_zum_datum`, Befund, Annahme 1); `Fragen/SchulNebengesetze.lean`: neuntes Semester Ja, siebzehntes Nein. |
| 2 Wiederholung, § 28 Abs 2 (Klasse 1) | Richtig, § 28 Abs 2 Satz 1 („kann der Schulleiter … bewilligen“) gelesen. `darfWiederholen` gibt nur Absatz 1 wieder; Befund, Annahme 3, „Nicht modelliert“ und die Frage (Nein ohne Bewilligung) angepasst. Abs 4 gibt es nicht; aus „Nicht modelliert“ gestrichen. |
| 3 Auflage ohne Beginn (Klasse 1) | Die Funktion hat keinen Beginn-Parameter; Annahme 4 und Docstring sagen jetzt: die Auflage beginnt am Tag der Ausschreibung, andere Beginntage sind nicht geprüft. Der Befund ist entsprechend eingeschränkt. |
| 4 Drittel 31 (Klasse 1) | Befund und Docstring: 13 liegt innerhalb der Grenzen und scheitert an der Teilung; 31 scheitert an der Obergrenze. |
| 5 Schulwechsel „einziger Fall“ (Klasse 2) | Befund umformuliert: fünf im Modell geführte Gründe; das Antreten zur Reifeprüfung ist im Modell kein Grund und steht unter „Nicht modelliert“. |
| 6 Wiederaufnahme nur ordentlich (Klasse 2) | Befund und Fragen auf ordentliche Studierende beschränkt; außerordentliche (§ 6) nicht modelliert; Ja nach Abmeldung nur bei erfüllten Aufnahmevoraussetzungen. |
| 7 Rechtsprechungssatz (Klasse 2) | Wortlaut korrigiert: bei dieser Suche (Vwgh, Vfgh, LVwG; Justiz nicht abgefragt) keine Entscheidung zu diesem Gesetz. |
| 8 Ostermontag (Klasse 3) | Rechenbeispiel auf Donnerstag 17. Juni 2027 umgestellt; alle Grenzsätze neu (20./21. Mai, 27./28. Mai, Auflage 2./3. Juni), Annahme 6 nennt es als Rechenbeispiel. |
| 9 Zustellung und Verschiebung (Klasse 3) | Annahmen 2 und 3 ergänzt: ohne Verschiebung als Lesart, „zugestellt werden kann“ als Bekanntgabe 21 Tage vorher, Zustellwege nicht geprüft. |
| 10 Frage Auflage (Klasse 3) | Frage nennt jetzt Ausschreibung und Ende (20. Mai bis 2. Juni 2027). |
| 11 Rechtsprechungsangaben SchUGBer (Klasse 3) | Gelesen nur Ro 2023/10/0014 und Ra 2017/22/0098; Ra 2020/22/0083 und die übrigen gespeicherten Entscheidungen als nicht gelesen benannt; die gezielte Abfrage zu § 31 und § 28 ist im RIS-Abruf nicht bestätigt. |
| 12 Paragraphenzahlen SchVG (Klasse 4) | Korrigiert: §§ 21 bis 24, 25 bis 28, 29 bis 33; § 9 Abs 3 und § 8 in „Nicht modelliert“; Titel auf §§ 6, 7 und 9. |
| 13 Übergang Novelle 105/2026 (Klasse 4) | Richtig: § 69 Abs 25; die Angabe Abs 23 Z 6 gestrichen. |
| 14 Geltungsbeginn § 32 (Klasse 4) | Fassung 1. 3. 1997 bis 31. 8. 2010 ergänzt; `hoechstdauerStichtag` für § 31 mit Stichtag 1. 3. 1997 ergänzt; „Grenze des Modells“ benannt. |
| 15 Gegenseite Lesart A (Klasse 4) | `auflage_lesarten_verschieden` um Tag + 12 (false) ergänzt. |

Nachtrag: Die Abfragen zu Höchstdauer, Landesschülervertretung und Wiederholung und die Zitatprüfung sind erledigt; das Ergebnis
steht in den Modulköpfen. Zu Fund 9 rechnet das Modell inzwischen anders als in der Tabelle: Fällt der zurückgerechnete Tag auf einen
Sonntag oder Feiertag, ist das Ergebnis zwischen dem Werktag davor und diesem Tag offen.
