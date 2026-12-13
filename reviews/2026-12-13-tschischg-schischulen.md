Gemini nicht verfügbar (Kontingent erschöpft); Review durch einen frischen Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`.

# Review: Tiroler Schischulgesetz 1995

Geprüft: `AustrianLawLean/TSchischG/Vorbehalt.lean`, `Betrieb.lean`, `Lehrkraefte.lean`, `Bewilligung.lean`, `AustrianLawLean/Fragen/Schischulen.lean`. Zitate, Dokumentnummern, alle Grenzen (15. 12./20. 3., Gruppe 12/15, Alter 16/17/18, 25 Wochen, fünf Jahre, 15. Mai, 300 000 Cent), `vorgesehen` zu § 9 Abs 1, „alle fünf Prüfungen“ in § 5 Abs 6 und das LVwG-Zitat ohne Fund.

## Erledigung

| Nr | Klasse | Fund | Erledigung |
|---|---|---|---|
| 1 | 3 | `tatbestandLitA` bei offener Einordnung und Tätigkeit im Rahmen einer Schischule: `offen` statt `nein` | behoben; Satz `im_rahmen_nie_uebertretung` |
| 2 | 3 | § 3 Abs 3 fehlt (Berg- und Schiführer, die unterrichten) | Wortlaut im Kopf, `befreitNachParagraph3` liefert `offen`, Satz `berg_und_schifuehrer_unterricht_offen`, unter „Nicht modelliert“ |
| 3 | 3 | Docstring und Befund zu `vorbehalt_braucht_entschiedene_freistellung` übertrieben | auf die für die Art maßgebliche Befreiung eingegrenzt |
| 4 | 3 | Folge der Lesart „Ausflugsverkehr nur für Unterricht“ nicht gekennzeichnet | Docstring von `tatbestandLitA`, `befreitNachParagraph3` und „Nicht modelliert“ nennen die Folge; keine Rechtsprechung |
| 5 | 3 | `verlaesslich` prüft nur die Regelfälle des Abs 4 | Befund umbenannt, „Nicht modelliert“ ergänzt |
| 6 | 3 | `deutsch_entscheidet` nur für einen Einzelfall | für alle vorgesehenen Qualifikationen, Fächer und Gelände verallgemeinert |
| 7 | 4 | Keine `Verfeinerbar`-Instanz für `Einordnung` | nicht umgesetzt (Regel nur für Neues mit Zwang zur Exaktheit; offener Punkt in PR.md) |
| 8 | 4 | Fragen: Begriffe und Annahmen | Fragen umformuliert (Gruppe von Gästen einer bewilligten Schischule, Fortbetriebsberechtigte mit Geschäftsführer-Bedingung, Annahmen zu Berg- und Schiführer und Ausflugsverkehr, satzungsmäßiger Zweck) |
| 9 | 4 | „gegen Entgelt“ steht nicht im Urteil | „selbständig und erwerbsmäßig“ |
| 10 | 4 | § 22 Snowboard-Bereich, Lehrgänge, Fortbildungspflicht der Anwärter | unter „Nicht modelliert“ ergänzt |
| 11 | 4 | Hinweise zu `Betrieb` | die Lesart zur Meldefrist steht im Docstring; kein weiterer Änderungsbedarf |
| 12 | 4 | Vereinfachungen in `Bewilligung` | unter „Nicht modelliert“ ausgewiesen |
