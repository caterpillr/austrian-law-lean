# Review: Feuerwehrgesetze Wien, Burgenland, Salzburg, Tirol (Altersgrenzen)

## Umfang

Diff der vier Module und der Fragen-Datei; `.ris-cache` LWI40012570, LBG40021940, LSB40020766, LSB40020768, LTI40048029, LTI40048036; SKILL.md (Lesarten, Grenzen, Namen). Kein RIS-Abruf, kein `lake`. Kurzform unten: `X:n` = `AustrianLawLean/XFwG/Dienstpflicht.lean` Zeile n, `F:n` = `Fragen/FeuerwehrVierLaender.lean` Zeile n.

## Befunde

1. **Klasse 1.** Tir:23-25, `tirPflichtAlter`, `tir_pflicht_18_bis_60`, F:53: „mit 60 bestellbar“ ist falsch, mindestens nicht entschieden. LTI40048029: „das 60. Lebensjahr überschritten haben“. Das 60. Lebensjahr endet mit dem 60. Geburtstag; wer 60 und einen Tag alt ist, hat es überschritten. Näher liegt Ausschluss ab `alter = 60` (höchstens der Geburtstag selbst ist streitig). Das Modell schließt erst ab 61 aus und nennt die Gegenlesart nicht.
2. **Klasse 1.** Bgld:70-71, `bgl_jugend_oder_aktiv`: „die Feuerwehrjugend endet mit der Vollendung des 16. Lebensjahres“ widerspricht LBG40021940 Abs 4 Satz 2: Übertritt „spätestens mit 1. Jänner des … folgenden Jahres“. Ein 16-Jähriger kann bis dahin Jugendmitglied sein (so auch `bglUebertrittFaellig` im selben Modul). Der Satz betrifft nur die Aufnahmealter.
3. **Klasse 2.** Bgld:89-103, F:36-39: Geburtstag am Monatsersten ist nicht bedacht. Wird das Lebensjahr mit Ablauf des Vortags vollendet, so vollendet eine am 1. März 1956 Geborene das 70. im Februar 2026 und ist ab April (nicht Mai) Reserve. Die Lesart fehlt; „Ab Mai 2026“ gilt nicht für jede im März Geborene. Die Monatsregel selbst (Ablauf des Folgemonats) ist richtig gelesen.
4. **Klasse 2.** Tir:26-28, `tirAktivImJahr`: dieselbe Randlage beim 1. Jänner (geboren 1.1.1960: Vollendung Ende 2024, Ende des Dienstes 2024 statt 2025); nicht genannt. Die Kalenderjahr-Regel ist sonst richtig.
5. **Klasse 2.** Tir:62-63, 72: „`true` heißt … noch nicht beendet“ und „2025 noch nicht beendet“ sagen zu viel. § 17 Abs 1 sagt „endet jedenfalls“ (spätestens); `true` heißt nur „nicht durch die Altersgrenze beendet“. Ebenso Tir:50.
6. **Klasse 2.** Wien:17-21: Die Gegenlesart „wird hier nicht festgelegt“, der Code legt sie aber fest (`alter ≤ 50`), und kein Satz zeigt den Unterschied bei 50 (AGENTS.md, offene Lesarten). `wien_grenze_50` zeigt nur die gewählte Lesart.
7. **Klasse 2.** Wien:30 („Ein Ende … durch Altersgrenze kennt das Gesetz nicht“) und Wien:37 („Keine Entscheidung legt § 5 Abs 4 aus“): Ersteres ist mit den genannten Dateien (nur § 5) nicht belegt; letzteres sagt mehr als eine Suche mit zwei Suchworten. „In der Suche nicht gefunden“ schreiben. Rechtsprechung sonst weder belegbar noch widerlegbar.
8. **Klasse 2.** Sbg:49, 70: „Eignung … mit 15 gegeben“, „mit 15 geeignet“. LSB40020768 verlangt zusätzlich lit b bis d; gemeint ist nur das Alterserfordernis.
9. **Klasse 2.** F:39: Der Satz beweist nur Mai = Reserve; „Im April noch aktiv“ und „ab“ stehen nicht darin (`bgl_reserve_mai_2026` hätte beides). F:58-59 ebenso: „2025 noch nicht beendet“ steht nicht im Satz.
10. **Klasse 2.** F:32-33: „kann ich aber in die Feuerwehrjugend aufgenommen werden“ ohne „sofern sie dafür gesundheitlich geeignet sind“ (Abs 4) und ohne Zustimmung (Abs 2); „was das Alter betrifft“ fehlt für diesen Teil.
11. **Klasse 3.** F:37: Antwort beginnt mit „Ab Mai 2026“, nicht mit Ja, Nein oder Offen.
12. **Klasse 3.** F:56-57: Frage mit doppelter Verneinung; „Nein, nicht nach dem Alter“ liest sich, als beende nicht das Alter den Dienst. Besser: „Ist mein aktiver Dienst 2026 noch offen?“ / „Nein, er endete altersbedingt mit Ablauf 2025.“
13. **Klasse 3.** Bgld:38: „§ 41 Abs 4 zweiter Satz, gesundheitliche Eignung“: Die Eignung steht im ersten Satz; der zweite (Übertritt) ist modelliert.
14. **Klasse 3.** Bgld:31, Tir:29: „vollendete“ in „…“ steht so in keinem der zitierten Texte (dort „vollendet“, „Vollendung“).
15. **Klasse 3.** Bgld:52: „überzustellen“; der Text sagt „treten … über“ (von selbst).
16. **Klasse 3.** Bgld:89-91: Docstring von `bglReserveStand` ist sprachlich verunglückt („nach dem Monat … und dem folgenden Monat mit dessen Ablauf liegt“).
17. **Klasse 3.** Tir:7: „letzte Änderung LGBl. Nr. 85/2023“; beide Cache-Dateien sagen „zuletzt geändert durch LGBl.Nr. 83/2022“. Falls 85/2023 andere Paragraphen betrifft, so sagen.
18. **Kein Fehler.** Grenzen Wien 17, Bgld 16/Jugend, Bgld Übertritt `geburtsjahr + 17`, Sbg 10, 15 bis unter 70, ab 70: Richtung und Einschluss passen zum Text. `sbg_eignung_endet_mit_ueberstellung` ist allgemein bewiesen. Fragen Wien (17, 51), Sbg (10, 70), Tirol 61 passen zu ihren Sätzen.
19. **Kein Fehler (Hinweis).** Nicht modelliert, aber berechenbar: Tir § 17 Abs 2 (Amtsende wie Abs 1) und Abs 1 Reserve höchstens fünf Jahre; Bgld Abs 2 Beginn rückwirkend mit Monatsersten. Alle als Auslassung vertretbar. Angaben zu anderen Paragraphen (Wien §§ 3a, 6-12, 16; Bgld § 38; Sbg § 31; Tir § 4) nicht geprüft.

## Prüfung der Zitate

| Zitat im Modulkopf | wörtlich |
| --- | --- |
| Wien § 5 Abs 4 (Blockzitat; „ein Mindestalter von 17“, „ein Höchstalter von 50 Jahren“) | ja |
| Bgld § 41 Abs 3 Z 3 „das 16. Lebensjahr vollendet haben“ | ja |
| Bgld § 41 Abs 4 (Auszug) und Abs 5 (samt Teilzitaten in den Lesarten) | ja |
| Sbg § 5 Abs 3, § 5 Abs 6 lit a, § 7 Abs 1 lit a, „vollendet“ | ja |
| Tir § 5 Abs 3 lit a, § 17 Abs 1 (samt Teilzitaten in den Lesarten) | ja |
| Bgld, Tir „vollendete“ | nein (Befund 14) |

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| 1 | Behoben: Die Grenze 60 in § 5 Abs 3 lit a LFG 2001 ist als Lesart ausgewiesen (einschließend im Modell, Gegenlesart im Dateikopf); der Satz prüft nur 17, 18, 59 und 61; die Frage zum Alter 61 bleibt. |
| 2 | Behoben: Der Docstring unterscheidet Aufnahmealter (Feuerwehrjugend bis zur Vollendung des 16. Lebensjahres) und den Übertritt zum 1. Jänner des Folgejahres (`bglUebertrittFaellig`). |
| 3 | Behoben: Lesart „Vollendung am Monatsersten“ im Dateikopf; die Frage nennt jetzt den 15. März 1956. |
| 4 | Nicht übernommen: Ein Geburtstag am 1. Jänner 1960 vollendet das 65. Lebensjahr am 1. Jänner 2025, also im Jahr 2025; das Modell gibt dafür 2025 (`true`) und 2026 (`false`) richtig wieder. Die Kalenderjahr-Lesart steht im Dateikopf. |
| 5 | Behoben: „endet jedenfalls“ wörtlich; `true` heißt nur „durch die Altersgrenze noch nicht beendet“, andere Gründe nicht geprüft. |
| 6 | Behoben: Im Dateikopf steht, dass das Modell die einschließende Lesart wählt und unter der anderen 50 ausgeschlossen wäre; `wien_grenze_50` zeigt die gewählte Lesart. |
| 7 | Teilweise behoben: „nicht entschieden“ durch „Die Suche fand keine Entscheidung“ ersetzt. Die Aussage zum fehlenden Altersende in § 12 stützt sich auf den vollen Gesetzestext im RIS (§ 12 Abs 1 nennt Entlassung, Austritt, Ausschluss), nicht auf die Cache-Datei dieser Prüfung. |
| 8 | Behoben: „mit 15 erfüllt das Altersmerkmal“; die übrigen Voraussetzungen des § 7 Abs 1 lit b bis d sind genannt, nicht geprüft. |
| 9 | Behoben: Der Frage-Satz beweist jetzt April (aktiv) und Mai (Reserve) zugleich. |
| 10 | Behoben: Die Antwort nennt gesundheitliche Eignung und Zustimmung (§ 41 Abs 2 und 4), nicht modelliert. |
| 11 | Behoben: Die Frage ist Ja/Nein-Frage („Werde ich im Mai 2026 … Reserve sein?“), die Antwort beginnt mit „Ja.“. |
| 12 | Behoben: Die Antwort lautet „Nein. … im Jahr 2026 ist er altersbedingt beendet“. |
| 13 | Behoben: „§ 41 Abs 4 erster Satz“ (Eignung) und Abs 2 (Zustimmung). |
| 14 | Behoben: „vollendete“ steht in ‚…‘ (kein Norm-Zitat). |
| 15 | Behoben: „treten … über“ statt „überzustellen“. |
| 16 | Behoben: Docstring von `bglReserveStand` neu formuliert. |
| 17 | Geklärt: Die Gesamtfassung nennt im RIS-Kopf (§ 0) LGBl. Nr. 85/2023; die § 5-Datei nennt 83/2022 als Änderung dieser Bestimmung. Der Modulkopf nennt jetzt die Gesamtfassung mit § 0 als Quelle. |
