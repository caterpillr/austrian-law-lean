# Review (zweiter Durchgang): Gemeindehaushalt in NÖ, OÖ, Steiermark und Burgenland

Inoffiziell, keine Rechtsauskunft. Bericht eines frischen KI-Agenten (Claude), nur gelesen.

Die Korrekturen aus dem ersten Review (`reviews/2026-12-26-gemeindehaushalt-vier-laender.md`) halten. Grenzen, Fristen,
Übergangsdaten und die geprüften Zitate: ohne Befund. Frühere Fassungen nicht nachgeprüft.

## Funde

| Nr. | Klasse | Fund |
|---|---|---|
| 1 | 1 | NÖ § 90 Abs 1 Z 1: Die Baurechts-Ausnahme (Wohnungsförderungsgesetz) war nicht genannt. |
| 2 | 2 | Stmk § 78 Abs 2 Z 1: `ausgleich` beschrieb nur das negative Nettoergebnis, nicht lit a oder b. |
| 3 | 2 | Stmk § 78 Abs 2 Z 2: Die zusätzliche Mittelverwendung gilt je Voranschlagsstelle. |
| 4 | 2 | Stmk § 90 Abs 1 Z 6: Nur derivative Geschäfte mit Grundgeschäft sind genehmigungspflichtig, die übrigen verboten. |
| 5 | 2 | OÖ § 84 Abs 3: Der Befund ließ Zinsart und Endfälligkeit weg. |
| 6 | 2 | NÖ: „bis 10 % jedenfalls zulässig“ gilt nur in Euro, ohne Investitionen und ohne niedrigeren Satz. |
| 7 | 3 | NÖ § 90 Abs 7: vor dem Einlangen der Stellungnahme `offen` statt `nein`. |
| 8 | 3 | Bgld § 87 Abs 2 Z 6: Förderausnahme nur für Haftungen für Darlehen. |
| 9 bis 12 | 4 | Veralteter Satz unter „Nicht modelliert“, Fremdwährungshinweis, Frage ohne Land, `betrag` als Gesamtsumme. |

## Erledigung

1 und 9, 10: Kopf und Docstring von `Massnahme` (Ausnahme als Teil der Eingabe `befreit`), veralteter Satz gestrichen.
2, 3, 5, 6, 8, 11, 12: Docstrings, Befunde und Frage berichtigt. 4: Konstruktor `derivatMitGrundgeschaeft` mit Hinweis auf
§ 81a Abs 1. 7: `alsErteilt` gibt vor dem Einlangen `nein`.
