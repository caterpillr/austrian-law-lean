# PR #1261 (§ 10 VOG, Antrag im 36. und 37. Monat): Review vor dem Merge

Gelesen: `VOG/Antrag.lean`, `VOG/AntragAllaussagen.lean`, `Fragen/VerbrechensopferAntrag.lean`, der Befund und die Zeile in `CORRECTIONS.md`; Aufrufer `Faelle/Konzertueberfall.lean` und `Fragen/Verbrechensopfer.lean`.

- **Fristwahrung:** Die drei Jahre enden im 36. Monat an dem Tag mit der Zahl des Ereignistages. Bis zum 35. Monat ist der Antrag sicher rechtzeitig, im 36. entscheidet der Tag. In den 37. Monat reicht die Frist nur, wenn ein freier Endtag rückt; das ist als Lesart ausgewiesen. Ab dem 38. ist sie sicher versäumt.
- **Ergebnis:** `fristOffen` steht nur dort, wo rechtzeitig und verspätet verschieden ausgehen, auch im Zusammenspiel von Abs 1 und Abs 1a.
- **Aufrufer:** Sie rechnen mit Monat 9, 40 und 48; keine Antwort ändert sich.

Keine Befunde, keine Änderung nötig.

## Gate

Volles Gate am 22. 12. 2026 auf a0e20921 (zusammen mit PR #1259): alle 18 Prüfungen grün, samt Negativkontrollen.
