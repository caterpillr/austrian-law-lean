Gemini nicht verfügbar; Review durch Claude-Subagent (nach `.agents/skills/semantische-pruefung/SKILL.md`).

# Review: Hochschulgesetz 2005 (Pädagogische Hochschulen)

Geprüft: `AustrianLawLean/HG/Fristen.lean`, `HG/Zulassung.lean`, `HG/Erloeschen.lean`, `HG/Anerkennung.lean`,
`Fragen/PaedagogischeHochschule.lean`, `Faelle/Mindeststudienleistung.lean`. Zitate zu §§ 44, 51, 55, 56, 59, 63a wortgleich
zum RIS; Zahlen, Grenzen und Wochentage nachgerechnet; kein Fund der Klasse 1 an Zahlen oder Grenzen.

## Funde und Erledigung

| Nr | Fund (Datei, Deklaration) | Klasse | Erledigung |
|---|---|---|---|
| 1 | `Faelle/Mindeststudienleistung.lean`: 2. 11. 2026 „einen Tag nach“ dem 31. 10. (Samstag/Sonntag) | 2 | Datum auf Mittwoch, 4. 11. 2026 gelegt, Prosa korrigiert |
| 2 | Verschiebung nach § 33 Abs 2 AVG bei den Stichtagen der §§ 51, 55, 63a ungeklärt (Fall und `frage_fortsetzung_zu_spaet` auf der Kante) | 3 | Lesart „Stichtage ohne Verschiebung“ in `HG/Erloeschen.lean`; Beispiele auf 4. 11. 2026; Hinweis in Frage und Fall |
| 3 | `Erloeschen.lean`: § 25 Abs 1 HG (AVG anzuwenden) fehlt | 2 | § 25 Abs 1 wörtlich in der Lesart zitiert, Formulierung „nicht ausdrücklich“ |
| 4 | `gruende`: anhängiger Antrag nach § 43a Abs 4 und `offen` aus Z 2a gehen verloren | 1/3 | In „Nicht modelliert“ ausdrücklich aufgenommen (Aufrufer setzt Z 7 erst nach Entscheidung ein); Typ unverändert |
| 5 | Befund „keine Mitteilung“ zu stark | 2 | „das Gesetz ordnet keine schriftliche Mitteilung an (bei Z 8 Bescheid)“; Fall angepasst |
| 6 | `neuzulassung` Z 3: Hochschule nicht berücksichtigt; Frage zu weit | 1/2 | Frage auf „an derselben Pädagogischen Hochschule“ beschränkt; Annahme in „Nicht modelliert“ |
| 7 | `eignung_verneint_nein` zu schwach, Docstring falsch | 2 | Satz ohne die Hypothesen über Reife und Deutsch bewiesen; Docstring berichtigt |
| 8 | `pauschal_zusaetzlich` nur Konstantenrechnung, Summe 180 | 2/3 | Umbenannt `beispiel_pauschal_zusaetzlich`, Summe gestrichen; „fachlich geeignet/facheinschlägig“ in „Nicht modelliert“ |
| 9 | Befund „nie vor 59 Tagen“ nicht durch einen Satz belegt | 2 | Befund auf „nicht vor dem rechnerischen Ende“ geändert, 59 bis 62 Tage mit Verweis |
| 10 | Befund „rechnen gleich“ zu weit | 2 | Auf die Entscheidungsfunktion beschränkt; Frist, Anerkennungszählung, Übergangsrecht UG als nicht verglichen genannt (auch `site/befunde.md`) |
| 11 | `erloeschenMindest` ohne Nachfrist; Frage 3 | 3 | Frage und Docstring nennen die abgelaufene Nachfrist |
| 12 | Fall: Schlussfrage ohne § 63a Abs 1 Satz 2 | 2/3 | Frage ergänzt: für die Mindeststudienleistung ohnehin ohne Wirkung |
| 13 | Beispiele je Grund (Z 5 bis 9, `reifeErlangt`) | 4 | Nicht erledigt: Negativsätze und Beispiele zu Z 3, 7, 9 genügen; Datum der Ausnahme nach Antragstag als Annahme belassen |
| 14 | Abs 7 im Ausschluss nach Abs 4 Z 5 nicht in „Nicht modelliert“ | 4 | Aufgenommen |
