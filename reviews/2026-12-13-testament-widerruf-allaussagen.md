# Review: ABGB Testament, Allaussagen (TestamentWiderruf, Fragen/Testament)

Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen frischen Claude-Subagenten nach
`.agents/skills/semantische-pruefung/SKILL.md`. Geprüft: Abschnitt „Allaussagen“ in
`AustrianLawLean/ABGB/TestamentWiderruf.lean` und zwei Fragen in `AustrianLawLean/Fragen/Testament.lean`.

Ergebnis: kein Fund der Klasse 1 oder 2; alle `gdw`-Sätze geben die Definitionen richtig wieder.

## Erledigung

| Nr | Klasse | Fund | Erledigung |
|---|---|---|---|
| 1 | 3 | `aufhebung_keine_gdw`: Docstring ließ erkennbaren Fortbestand allein genügen | Docstring: nur bei späterem Testament; Hinweis auf § 714 |
| 2 | 3 | `fruehere_notariell_wie_schriftlich`: „nur die übrige nicht“ nicht mitbewiesen | Verweis auf `fruehere_lebt_auf_gdw` |
| 3 | 3 | `frage_eine_von_zwei_urkunden`: „Offen“ bei Bool-Ausgang | „Im Zweifel nein (Regelfall des Modells)“ |
| 4 | 4 | `widerruf_vermutet_gdw`: Bedingungen von Z 2 unvollständig genannt | Bedingungen aller Ziffern ausgeschrieben |
| 5 | 4 | `fruehere_lebt_auf_gdw`: Voraussetzung (spätere zerstört) und „im Zweifel“ fehlten | im Docstring ergänzt |
| 6 | 4 | `fruehere_nach_nottestament_ab_drei_monaten`: „ab dem dritten Monat“ | „nach drei vollen Monaten“ |
| 7 | 4 | Beispiel „Zusammensetzung“ verband nichts | als zwei unabhängige Aussagen bezeichnet |
| 8 | 4 | drittes `example` wiederholte einen bestehenden Satz | ersetzt durch Beispiele für `.ganz` (beide Fälle) |
| 9 | 4 | `frage_zweites_testament_zerrissen`: Testierfähigkeit als Lesart kennzeichnen, notarieller Teil nicht bewiesen, Tempus | Annahme gekennzeichnet, Beweisumfang genannt, „lebt“ |
| 10 | 4 | Befund im Dateikopf unvollständig | drei weitere Sätze genannt |
