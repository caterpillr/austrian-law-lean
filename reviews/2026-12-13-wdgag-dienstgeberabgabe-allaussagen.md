# Review: Wr. Dienstgeberabgabe, Allaussagen

Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen unabhängigen Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`, nur am Quelltext (nichts gebaut).
Geprüft: `AustrianLawLean/LandesAbg/DienstgeberabgabeAllaussagen.lean`, `AustrianLawLean/Fragen/DienstgeberabgabeAllgemein.lean`, gegen den Wortlaut im Kopf von `AustrianLawLean/LandesAbg/Dienstgeberabgabe.lean`.
Gesamturteil: kein Fund der Klasse 1; alle Grenzen (21801 Cent, 2.180,19 Euro, 55 Jahre, 600 Minuten) und alle Richtungen stimmen mit dem Wortlaut.

## Funde

| # | Klasse | Stelle | Fund |
|---|---|---|---|
| 1 | 2 | Docstring `angefangeneWochen_grenzen` | strikte Obergrenze `< 7·(t/7)+7` falsch (t = 15) |
| 2 | 2 | `frage_rueckerstattung` | „bei jedem Einkommen“ durch `rueckerstattung_entgelt_gdw` nicht gedeckt (Voraussetzung) |
| 3 | 3 | Kopf, `rueckerstattung_entgelt_gdw` | Hilfshypothese fehlt in Docstring und Kopf |
| 4 | 3 | Befund Rundung | Entscheidung bei Rundung nicht bewiesen unverändert |
| 5 | 4 | Docstring `rueckerstattung_entgelt_gdw` | „erreichen die Grenze nicht mehr“ missverständlich |
| 6 | 4 | Kopf, Absatz Höhe | „Befreiung“ übergeht „Beschäftigungsort nicht in Wien“ |
| 7 | 4 | mehrere Sätze | reine Auflösungen nicht als solche ausgewiesen |
| 8 | 4 | `frage_wochen` | Betrag für 22 Tage fehlt |

## Erledigung

| # | Was getan wurde |
|---|---|
| 1 | Docstring auf `t / 7 ≤ w ≤ t / 7 + 1` und `t % 7 = 0` berichtigt. |
| 2 | Antwort verweist auf `rueckerstattung_gdw` (beide Bedingungen), sagt, dass nur das Einkommen 2.180,19 Euro geprüft ist. |
| 3 | Docstring und Kopf nennen die Voraussetzung; neuer Satz `rueckerstattung_gdw` für beide Bedingungen zusammen. |
| 4 | Neuer Satz `rueckerstattung_exakt`: Entscheidung gleich der exakten Rechnung ohne Abrunden; Kopf sagt „weicht um weniger als einen Cent ab“. |
| 5 | Docstring umformuliert (Grenze erreicht, Bedingung scheitert). |
| 6 | Kopf nennt alle drei Gründe; `abgabe_gleich_null_gdw` als Auflösung der Definition ausgewiesen. Außerdem im Kopf „je Woche höchstens 2 Euro mehr“ statt irreführendem „nie um mehr“. |
| 7 | `rueckerstattung_gdw` und `abgabe_gleich_null_gdw` als Auflösung ausgewiesen; die übrigen Sätze sind Allaussagen mit eigenem Inhalt (Monotonie, Schranken, Additivität) und bleiben. |
| 8 | Antwort nennt 8 Euro. |
