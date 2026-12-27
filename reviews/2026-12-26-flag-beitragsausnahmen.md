# Review: Ausnahmen beim Dienstgeberbeitrag (§ 41 Abs 3, 4 und 6 FLAG 1967)

Geprüft: `AustrianLawLean/FLAG/BeitragsAusnahmen.lean`, der Kopf von `FLAG/Dienstgeberbeitrag.lean` und
`Fragen/Unternehmenssteuern.lean` (`frage_zwei_angestellte`), durch frische KI-Subagenten (Claude), Grundlage RIS-Text
(`NOR40279689`) und Rechtssätze des VwGH (‚FamLAG 1967 §41 Abs4‘: 17 Treffer, 10 gelesen).

| Klasse | Fund | Erledigung |
|---|---|---|
| 3 | Der Kopf nannte „0 Treffer“; unter der Schreibweise ‚FamLAG‘ gibt es Rechtssätze: lit e nur für unselbständig Beschäftigte (2001/13/0089, 2011/15/0128), lit b (2012/15/0122, Ro 2017/13/0006), lit a (Ro 2017/15/0042), lit c (2011/15/0158) | Abschnitt ‚Rechtsprechung‘, Eingabe `unselbstaendig`, Satz `selbstaendig_nicht_befreit` |
| 3 | `beitragCent` rechnete 2024 sicher mit 3,9 %, obwohl § 41 Abs 5a galt | vor 2025 `none` |
| 4 | Ein Satz über die Summe trug den Namen von `grundlageRoh` | heißt `anteile_append` |

Offen: `Dienstgeberbeitrag.satz` (bestehend) gibt für 2023 und 2024 3,9 % und kennt § 41 Abs 5a nicht.

Die weiteren Module des ursprünglichen Pakets (Freifahrten, Lehrlinge, Schulbücher, Härteausgleich) sind nicht Teil dieses
Beitrags: PR #1461 deckt sie ab.
