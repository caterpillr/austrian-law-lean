# Review: Wiener Veranstaltungsgesetz 2020 (neu)

Gemini nicht verfügbar (Kontingent erschöpft). Prüfung durch einen unabhängigen Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`,
nur lesend, Handrechnung. Geprüft: `AustrianLawLean/WrVG/Anmeldung.lean`, `Verfahren.lean`, `Spielapparate.lean`, `Zuverlaessigkeit.lean`,
`Betrieb.lean`, `AustrianLawLean/Fragen/Veranstaltungen.lean`, `AustrianLawLean/Faelle/Veranstaltung.lean`.

## Befunde und Erledigung

| Nr | Klasse | Fund | Erledigung |
|----|--------|------|------------|
| 1 | 1 | `Betrieb.sperrzeit`: `Tagesart` schloss „24. 12.“, „Freitag“ und „Feiertag“ gegenseitig aus; der 24. 12. 2027 (Freitag) lieferte 4 Uhr statt 3 Uhr bzw. 23 Uhr statt 23:30 Uhr | `Tagesart` ist jetzt eine Struktur unabhängiger Eigenschaften; Satz `beispiel_heiliger_abend_freitag`; Lesart „Tag des Beginns“ ausgewiesen (Nr 10) |
| 2 | 1 | `Anmeldung.anzeigepflichtW` war bei offener Ausnahme `offen`, obwohl beide Verfeinerungen `nein` ergeben (Ausnahme zweimal gezählt) | `anmeldeGrundW` ausgelagert, Ausnahme kommt nur einmal vor; Sätze `anzeigepflicht_feststehend_nein`, Beispiel `beispiel_anzeige_bei_offener_ausnahme`; Befund ergänzt |
| 3 | 3 | Z 5 verneinte nur `einfacherBau`, ohne Volksbelustigungsort | `einfacherBauImVolksbelustigungsort` (Ort und Wertung) in Z 5 und § 5 Z 4; Gegenbeispiel in `schaustellerei_ohne_einfachen_bau_anmeldepflichtig` |
| 4 | 3 | Überschneidung § 5 Z 2 (Zirkusbetriebe) und § 4 Abs 2 Z 7 | als Lesart im Kopf ausgewiesen; „nie beide“ als Definitionsfolge benannt |
| 5 | 2 | Befund nannte `anmeldepflicht_mono_besucher` (gibt es nicht), Aussage größer als der Satz | Name `schwelle_mono_besucher`, Aussage auf die Schwelle beschränkt |
| 6 | 2 | Ticket-Satz, Kopf und Frage behaupteten mehr als bewiesen (Einordnung der Tickets, Normenkette Abs 1, Glücksspiel) | Prosa abgeschwächt: Einordnung ist Eingabe, „Anwendung“, Annahme „kein Glücksspielapparat“; Frage „nach dem Rechtssatz“ |
| 7 | 3 | § 15 Abs 5 auf jede Betriebsstätte angewendet, abschließend gelesen | Lesart ausgewiesen |
| 8 | 3 | § 6 Abs 5 fehlte unter „Nicht modelliert“; Geschäftsführer prüft nur Z 1 und 2 | Abs 5 aufgenommen; `unzuverlaessigGeschaeftsfuehrerW` (ohne Z 3), im Fall verwendet |
| 9 | 3 | `imDreijahresfenster` ohne Untergrenze (Rechtskraft nach dem Stichtag zählte) | Bedingung `Rechtskraft ≤ Stichtag` ergänzt |
| 10 | 3 | Lesart „Tag des Beginns“ fehlte | ausgewiesen |
| 11 | 4 | Frist des § 17 gilt der Kenntnisnahme; Lesart Z 8 nur im Docstring | Docstring und Lesart im Kopf |
| 12 | 4 | Kleinigkeiten (Docstrings, Wortlaut Abs 1 Z 8, Annahmen in Fragen, Fall-Docstring Pyrotechnik) | alle behoben |

Der Subagent fand keine Fehler bei den Schwellen und Operatoren, § 4 Abs 2 Z 1 bis 10, den Strafrahmen (Stunden), den Rechtssätzen im Wortlaut,
den Fristen und dem Fall (19. 6. 2027 ist ein Samstag). Offene Punkte: keine.
