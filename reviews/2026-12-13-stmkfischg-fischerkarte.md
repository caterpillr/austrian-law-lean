# Review: StmkFischG (Gemini nicht verfügbar)

Gemini war ohne Kontingent; geprüft hat ein frischer Claude-Subagent nach `.agents/skills/semantische-pruefung/SKILL.md`
gegen die gespeicherten RIS-Texte. Geprüft: `AustrianLawLean/StmkFischG/Fischerkarte.lean`,
`AustrianLawLean/StmkFischG/Fangregeln.lean`, `AustrianLawLean/Fragen/FischereiSteiermark.lean`. Klasse 1 und 2: keine Funde.
Alle 18 Zeilen der Tabelle der Verordnung, Zitate, Grenzen (Alter 14, Mindestmaß, Schonzeit-Enden, Gastkarte) und die Fragen
stimmen mit den Quellen überein.

## Funde und Erledigung

| Nr | Klasse | Fund | Erledigung |
|---|---|---|---|
| 1 | 4 | Minderjährigen-Passage ist Satz 3, nicht Satz 4 von § 9 Abs 1 | Überall auf Satz 3 geändert |
| 2 | 3 | `unter14_begleitet_ohne_karte` überzieht „keine Übertretung“ (nur Alternative „ohne öffentliche Berechtigung“ der lit e modelliert) | Docstrings eingeschränkt, Alternative § 9b ausdrücklich als nicht modelliert genannt |
| 3 | 4 | Fundstelle „§ 9b Abs 1 Satz 4“ nicht geprüft | Fundstelle entfernt |
| 4 | 4 | „Sätze zur Befreiung sinngemäß erhalten“ nicht belegt; Änderung 2025 fehlte | Aussage gestrichen, Fassung 2000 als nicht nachgelesen genannt, 2025 ergänzt |
| 5 | 4 | Rechtssatz auf Ausbildung/Ausland übertragen, Zahlenbeispiel, Entfaltung | Als Analogie gekennzeichnet; Beweis als entfaltend ausgewiesen; Beispiel getrennt vom Rechtssatz |
| 6 | 4 | Ermäßigungsbefund nannte auch 33,60 Euro | Auf die Fischerkartenabgabe beschränkt |
| 7 | 4 | Lesart zu 2026 und Verordnungssuche nicht dokumentiert | Lesart „Abgabe 2026“ im Kopf; „keine Verordnung gelesen“ mit Verweis auf `LandesAbg.JagdFischerei` statt „gefunden“ |
| 8 | 4 | Datum und LGBl.-Nummer der Verordnung nicht in den Quellen des Reviewers | Stehen im RIS-Text von § 0 der Verordnung (LST40005557): „LGBl. Nr. 81/2000 … vom 11. Dezember 2000“; keine Änderung |
| 9 | 4 | Grenzbeispiele nur für Hecht und Bachforelle | Satz `tabelle_grenzen` für alle Arten (erster und letzter Schontag, Mindestmaß genau und einen Millimeter darunter) |
| 10 | 4 | `verfallAuszusprechen` ist Entfaltung; Spannung zu § 9 Abs 1 Satz 3 | Als ausgewiesen markiert; Wechselwirkung unter „Nicht modelliert“ |
