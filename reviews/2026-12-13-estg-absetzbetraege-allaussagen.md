# Review: EStG § 33, Allaussagen zu Absetzbeträgen

Gemini nicht verfügbar (Kontingent); Prüfung durch einen unabhängigen Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`.
Gegenstand: `AustrianLawLean/EStG/AbsetzbetraegeAllaussagen.lean`, `AustrianLawLean/Fragen/Absetzbetraege.lean`. Kein Fund der Klasse 1; die Richtungen aller Sätze stimmen.

## Erledigung

| Nr | Klasse | Fund | Erledigung |
|---|---|---|---|
| 1 | 2 | Titel von `kindermehrbetrag_antiton` sagt das Gegenteil | Titel auf „wächst nie mit der Tarifsteuer“ geändert |
| 2 | 2 | „nie über 100 % Grenzbelastung“ verspricht mehr als bewiesen (Absetzbetrag allein) | Überschriften in Kopf, Docstring und `site/befunde.md` geändert; Annahme „ohne Tarifsteuer“ und Hinweis auf `erhoehter_vab_grenzbelastung_ueber_55` im Kopf |
| 3 | 2 | Kindermehrbetrag: „darüber null“, Voraussetzungen fehlen im Befund | „ab 700 Euro je Kind“, Voraussetzungen (Anspruch, Kind) im Kopf und in `site/befunde.md` |
| 4 | 2/3 | Pendlerfrage: Antwort nur zum Absetzbetrag | Antwort nennt Annahmen und das Ergebnis mit Tarifsteuer (554,40 Euro auf 987 Euro) und dass die Gesamtbelastung für alle Einkommen nicht bewiesen ist |
| 5 | 2/3 | Kindermehrbetrag-Frage: Voraussetzungen, „oder mehr“ nur per decide | Antwort nennt die Steuer nach Abs 1 und dass die Voraussetzungen nur Eingabe sind; „oder mehr“ jetzt ∀ mit `kindermehrbetrag_schranken` |
| 6 | 3 | „Zwölf erst ab“ nicht für alle g bewiesen | `uabErfuellteMonate_grenzen` um `g < 12 * m → … < 12` ergänzt, in der Frage verwendet; Annahmen der Antwort genannt |
| 7 | 3 | SV: nur Einzelgrenzen; Rundung | Im Kopf ausdrücklich: Summe mit AVAB-Erstattung nicht bewiesen; Rundung abwärts genannt; Beispiel für jeden Zweig |
| 8 | 3 | Beispiele PAB, SV | `example` für PAB (einfach, Grenzen) und SV (Deckel, negative Steuer, Steuer null, Rundung) ergänzt |
| 9 | 4 | Doppelverneinung bei `uabMonatEuro_mono`; VAB/PAB getrennt | Formulierungen geändert |
