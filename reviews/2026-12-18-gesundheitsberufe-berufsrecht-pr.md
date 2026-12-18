# Review: Gesundheitsberufe (HebG, MTD-Gesetz 2024, PThG 2024, Psychologengesetz 2013)

Gemini nicht verfügbar (Kontingent erschöpft); zwei frische Claude-Subagenten prüften unabhängig: (1) Gesetzestext gegen Modell nach der semantischen Prüfung, (2) nur die Lean-Aussagen.

Funde: Klasse 1: 0, Klasse 2: 0. Klasse 3: 1 (Review 1) und 3 (Review 2). Klasse 4: 6 und 6.

## Erledigung

* Täuschung bei berechtigter Person (Abs 7 PThG, Abs 4 PlG) als feste Lesart: im Docstring und im Befund jetzt ausdrücklich als Lesart genannt, mit Verweis auf den Wortlaut ohne Ausnahme.
* PlG Abs 3 (Nostrifizierung) ohne eigene ECTS-Prüfung: als Lesart ausgewiesen; Befundtitel `abs2_ohne_ects` auf Abs 2 beschränkt; Frage nennt die Annahme.
* Frage Psychotherapeutin: Annahme „keine weitere täuschende Bezeichnung“ ergänzt. Frage Logopädin: „hat … zu führen“. Frage Psychologin: Abs 2 genauer (Philosophie/Naturwissenschaften, Rigorosenordnung).
* `titelVerstoss`: Docstring verspricht nur noch, was `kein_titel_ohne_fuehrung` beweist. Feld `berechtigt`: bei ruhender Berechtigung `false`. PThG: Pflicht des Abs 1 unter „Nicht modelliert“. PlG `verstoss`: Vorbehalt des § 5 am Docstring.
* Nicht geändert: Beispiele „keine Übertretung“ in HebG und MTDG sind durch die Modellgrenze im Befund gedeckt; ein Beispiel mit offener Täuschung im PThG und ein `Exakt`-Satz sind Zugaben, die fehlen (HebG und MTDG haben bewusst keinen nichttrivialen Satz über den Strafrahmen hinaus: das Gesetz kennt dort keine Wertung).
