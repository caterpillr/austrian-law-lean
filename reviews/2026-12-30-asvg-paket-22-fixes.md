# ASVG Paket 22: Nacharbeit zum Review

Zum Review `2026-12-30-asvg-paket-22-review.md`. Alle Funde wurden am Normtext nachgelesen, keiner abgelehnt.

| Fund | Erledigung |
|---|---|
| 1 Pension einer internationalen Organisation | `auslandsausschluss645` trennt Beschäftigung und Pension; beim Bestandsschutz wirkt nur die Beschäftigung (§ 645 Abs 4: „aufgrund eines Pensionsbezuges gilt nicht“). Beispielsätze angepasst. |
| 2 Monat in Frage 1 | Neu `fruehesterStichtag` (am Ersten Geborene: Geburtsmonat, sonst Folgemonat), in den Fragen 1 und 3 gerechnet. |
| 3 Schwerarbeit | `weg12` (Abs 12 und 14) und `weg13` (§ 617 Abs 13) mit „oder“, jeder mit eigener Zählung; Beispielsatz `schwerarbeit_zaehlt_auch_nach_617`. `voraussetzungen` und `beitragsmonate` entfallen. Andere Wege (Schwerarbeitspension § 4 Abs 3 APG) im Kopf als nicht gerechnet genannt. |
| 4 Pensionsart | `neuberechnung632` mit Eingabe `alterspension`, sonst `none`; Abs 7 Satz 2 im Docstring. |
| 5 Abschlag und Wegfall | `abschlag` nach § 5 Abs 2 APG („sonst um 0,35% für jeden Monat“), nur ab 1955 Geborene; 36 Monate = 12,6 %, 6 Monate = 2,1 %. Antworten, Altersgrenzen-Zeile, Befund und Modulkopf ergänzt. |
| 6 § 253b im Stand | `ausser_kraft` 2004-06-30 (RIS: Geltung bis 30.06.2004; § 607 Abs 2 Z 2), Hash mit `ris.py stand --hash-nachtragen --datum 2003-12-31` nachgetragen. |
| 7 Altersgrenzen-Zeile | Neu gefasst, Prüfsumme angepasst. |
| 8 Jahrgänge im Modulkopf | 2026 ab 1961, 2027 ab 1962. |
| 9 Fragen 2 und 3 | Nächster Schritt, Datum, Versicherungsmonat vor 2005, Zuverdienst; Frage 2 beweist jetzt `anspruch … = nein`. |
| Stichprobe „Nicht modelliert“ | Gründe zu § 617 Abs 3 und 8 und § 653 Abs 3 genauer gefasst. |

## Offen

- Dass für ab 1955 Geborene der Abschlag des § 5 Abs 2 APG gilt, folgt aus §§ 1 und 16 Abs 3 APG; weder Rechtsprechung noch Auskunft der Pensionsversicherungsanstalt dazu gelesen. Der Verweis des § 617 Abs 13 auf § 15 Abs 4 Z 1 APG zielt auf eine nicht gelesene ältere Fassung.
- `anspruch` rechnet weiterhin mit Geburt am Monatsersten.
- § 628 Abs 3 (alte Fassungen) nicht gelesen; § 15 APG: Hash im Stand nicht eigens nachgerechnet (`hash_gate` grün).

## Geprüft

Gezielter Bau mit `--wfail`; Mutation (`-j 1`): Langzeitversicherte617 146/146 getötet (`frauen_ab_1966_frueher` ohne brechenden Mutanten), Verlustdeckel607 69/74 (5 gleichwertig), Fortwirkend617 88/90 (2 gleichwertig); `check_sources.sh`, `zitate_gate.py`, `test_ris`, `test_gesetze`, `test_rechtsprechung`, `hash_gate`, `kernlogik`, alle `test_uebersicht_*`, `hinweise`, `stellen --streng` (269/269 Absätze, 603/603 Sätze), `vorpruefung` (1 Hinweis, `gebuehrend` ohne Übersichtsseite, wie zuvor).

## Nicht geprüft

Gate, Vollbau, Link-Prüfung; VwGH, VfGH.
