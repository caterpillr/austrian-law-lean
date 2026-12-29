# Semantische Prüfung: K-SHG 2021 § 6, Ausnahmen zum persönlichen Kreis (29. 12. 2026)

Gegenstand: `KtnSHG/Personenkreis.lean`, `Fragen/KtnSHGPersonenkreis.lean`, Änderungen an `KtnSHG/Anspruch.lean` (alle unter `AustrianLawLean/`).

## Eigene Antworten aus dem Gesetzestext (vor Lektüre des Modells; Kärnten 2026)

* (a) Asylwerberin, rechtmäßig, gewaltbedroht: Wohnmöglichkeit nach Abs 7 mit §§ 18 bis 20 im Einzelfall (Kann-Leistung; § 18 nennt Gewalt durch Angehörige oder Lebensgefährten). Lebensunterhalt nein (Abs 5 Z 2; Abs 7 weicht für §§ 12 bis 17 nur von Abs 3 und 4 ab).
* (b) Kurzzeitpflege: nach Z 6 kein Ausschluss. Offen: Sie ist stationär, ob Z 7 sie erfasst, hängt daran, ob die ausgenommene § 9-Leistung eine „in Z 4 oder 6 genannte“ ist.
* (c) Suchtbehandlung auswärts: Abs 6 hält den Aufenthalt, nicht den Hauptwohnsitz. Offen: Z 7 bei stationärer Vollversorgung ohne Leistungen nach dem Gesetz; Abs 6 sagt dazu nichts.
* (d) Fremde seit einem Jahr, Gewalt: Lebensunterhalt nach Abs 7 möglich (Gewaltbedrohung in beiden Zweigen), wenn rechtmäßig aufhältig; nicht für Asylwerber, subsidiär Schutzberechtigte, ohne Kärntner Wohnsitz oder bei Z 3, 4, 6, 7.
* Grenztage: 30. 4. 2023 ohne Abs 6 und 7; ab 1. 5. 2023 mit. 31. 12. 2024 noch Abs 2, ohne Z 6 und 7; ab 1. 1. 2025 umgekehrt. Art. V LGBl. Nr. 82/2024 Abs 3 betrifft nur § 14.

Das Modell stimmt damit bei Status, Stichtagen, Abs 6 (samt Z 1, als Lesart ausgewiesen), Gewaltbedrohung in beiden Zweigen und Abs 7 für §§ 18 bis 20 überein. Abweichungen unten.

## Klasse 1 (falsches Ergebnis)

1. **`frage_gewalt_lebensunterhalt`**: Gefragt ist „sind keine Österreicherin“, die Antwort ist „Ja, im Einzelfall und wenn Sie rechtmäßig in Österreich sind“. Gegenbeispiel: subsidiär Schutzberechtigte, rechtmäßig, ein Jahr hier, gewaltbedroht: `persoenlich … .paragraphen12bis17 { musterFremd 12 with status := .subsidiaer } … ja = some nein` (Abs 5 Z 5). Ebenso Asylwerberin (widerspricht `frage_gewaltschutz_asylwerberin`) und ohne Kärntner Hauptwohnsitz. Vorschlag: Ausnahmen nennen und eine als zweite Konjunktion beweisen.

## Klasse 2 (fehlende Voraussetzung, versteckte Lesart)

2. **Gewaltbedrohung „(§ 18)“**: § 18 Abs 1 erfasst nur Gewalt durch Angehörige oder Lebensgefährten. Weder der Docstring zum Parameter `gewalt` (`persoenlich`) noch `## Lesarten` noch die Fragen 1 und 4 („vor Gewalt bedroht“, „Gewalt zu entkommen“) sagen das. `KtnSHG.Sonderleistungen.wohnmoeglichkeit18` gibt bei `Gewalt.andere` `none`; die neue Antwort „Ja“ passt dazu nicht. Ob der Klammerverweis Abs 7 ebenso begrenzt, als Lesart nennen und die Fragen auf Angehörige oder Lebensgefährten stellen.
3. **Z 7 neben Abs 6 (`frage_behandlung_auswaerts`, `abs6_behandlung`)**: Beide setzen `stationaerGedeckt := false`. Eine stationäre Suchtbehandlung deckt typisch Unterhalt und Wohnen; werden dort keine Leistungen der genannten Art erbracht, ergibt `ausschlussZ7` mit demselben Fall `nein`. Die Antwort „Nein, solange …“ nennt das nicht. Ob Z 7 medizinische Aufenthalte nach Abs 6 erfasst, ist offen (§ 12 Abs 6 kennt Leistungen an Personen in stationären Einrichtungen): als offene Lesart führen, mindestens in Antwort und `## Lesarten`.
4. **Z 7 neben § 9 K-PBG (`kurzzeitpflege_schliesst_nicht_aus`, `frage_kurzzeitpflege`)**: auch hier `stationaerGedeckt := false`, obwohl die befristete Unterbringung stationär ist. Die Antwort „Nein“ setzt voraus, dass die § 9-Leistung als „in Z 6 genannte“ zählt oder Z 7 sonst nicht greift (`genannteLeistungenDort := true` kommt vom Aufrufer). Lesart nicht genannt.

## Klasse 3 (Prosa weiter als der Satz)

5. `abs6_ersetzt_keinen_hauptwohnsitz`: Docstring „ab 2025“, bewiesen nur für den 1. 1. 2025.
6. `kern_reicht_fuer_18_bis_20`: Docstring „für alle Personen und Lagen“, Stichtag fest 1. 3. 2026 (die Aussage gilt ab 1. 5. 2023).
7. Befund zu `abs7_nicht_12_bis_17` („Für §§ 12 bis 17 bleibt es bei den Ausschlüssen“): nur drei Beispiele (Z 2, Z 5, Hauptwohnsitz), kein Allsatz; Z 3, 4, 6, 7 nicht gezeigt.

## Klasse 4 (Kleinigkeit)

8. `aufenthaltErfuellt`: `obdachlosBestaetigt := true` mit `tatsaechlichKtn := false` ergibt bis 2024 `ja`, obwohl Abs 2 den tatsächlichen dauernden Aufenthalt nachgewiesen verlangt und Abs 5 Z 1 sonst ausschließt; widersprüchliche Eingabe nicht abgefangen.
9. `python3 tools/module_erzeugen.py --pruefen` schlägt fehl: `AustrianLawLean.lean` und `site/module.md` enthalten die neuen Module noch nicht.

## Geprüft ohne Fund

* Wortlaut-Zitate (`tools/zitate.py`: OK); Bau von `Fragen.KtnSHGPersonenkreis` mit `--wfail` grün; die Änderungen an `Anspruch.lean` stimmen mit dem Text.
* Rechtsprechung wiederholt (LVwG, „SHG Krnt 2021 §6“): dieselben vier Treffer; keiner entscheidet Abs 6, Abs 7 oder Z 6 und 7 (KLVwG-118/2/2024 betrifft einen Spitalsaufenthalt ohne Kärntner Wohnsitz und zitiert Abs 6 nur im Normtext, soweit per Textsuche gesichtet). VwGH nicht erneut abgefragt; Volltexte nur gezielt durchsucht.

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1 | `frage_gewalt_lebensunterhalt` neu: EU-Bürgerin, Hauptwohnsitz und rechtmäßiger Aufenthalt genannt, Asylwerber und subsidiär Schutzberechtigte ausgenommen, Beispiel im Satz. |
| 2 | Lesart zu ‚(§ 18)‘ im Kopf von `KtnSHG/Personenkreis.lean`; Fragen 1 und 4 nennen Angehörige oder Lebensgefährten. |
| 3 | Lesart im Kopf, Satz `z7_auch_in_gesundheitseinrichtung`, Antwort von `frage_behandlung_auswaerts` eingeschränkt. |
| 4 | `ausschlussZ7` gibt bei nur § 9-Leistung `offen`; Lesart im Kopf, Antwort von `frage_kurzzeitpflege` entsprechend. |
| 5, 6 | `abs6_ersetzt_keinen_hauptwohnsitz` und `kern_reicht_fuer_18_bis_20` für jeden Tag des Zeitraums bewiesen. |
| 7 | Allsatz `asyl_subsidiaer_12_bis_17_nie`; der Befund nennt für den Hauptwohnsitz nur das Beispiel. |
| 8 | Abs 2 verlangt jetzt auch `tatsaechlichKtn`. |
| 9 | Kein Fehler des Inhalts: die erzeugten Dateien kommen mit dem Integrationscommit. |
