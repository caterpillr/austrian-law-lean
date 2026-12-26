# Semantische Prüfung: KatFG § 5 Abs 2b (Feuerwehr-Mittel ab 2024)

Geprüft: `KatFG/Feuerwehr2024.lean`, `Fragen/KatFGFeuerwehr.lean` gegen § 5 (`NOR40263051`, `NOR40216919`) und § 7 (`NOR40263052`), dazu `KatFG/Landesmittel.lean` und `KatFG/Verteilung.lean`. Nicht gebaut, keine RIS-Abfrage.

Klasse 1 (verdrehte Ungleichung, Rundung) und Klasse 2 (sachlicher Widerspruch zum Gesetz): kein Fund. Fehlbetrag, Grenze (genau 140 Millionen: 0; ein Cent darunter: 1), Jahr 2024 und die Zahlen der Sätze und Beispiele stimmen. Kein Widerspruch zu `Verteilung.lean`, keine doppelte Modellierung.

## Klasse 3 (überzogen oder unvollständig)

1. `AustrianLawLean/KatFG/Feuerwehr2024.lean:48-49`: § 5 Abs 4 wird ohne seine Ausnahme wiedergegeben. Die Mittel aus § 3 Z 4 lit a und b stehen nur „mit Ausnahme der Mittel zur Beseitigung und zur Vorbeugung von Hochwasser- und Lawinenschäden“ zur Verfügung. Der Kopf liest sich so, als stünden sie ganz bereit.
   Fix: die Ausnahme wörtlich anfügen.

## Klasse 4 (kleinere Unschärfen)

2. `AustrianLawLean/KatFG/Landesmittel.lean:57`: Unter „Nicht modelliert“ steht noch „die Aufstockung nach § 5 Abs 2b“.
   Fix: „… § 5 Abs 2 bis 4. Die Erhöhung nach § 5 Abs 2b ab 2024 steht in `KatFG.Feuerwehr2024`.“
3. `AustrianLawLean/KatFG/Feuerwehr2024.lean:34-36`: Die Bemessungszeiträume der Eingaben fehlen, auch die gekürzten Zitate lassen sie aus. Nach dem Text zählt die Feuerschutzsteuer auf Basis des Aufkommens von Oktober des Vorjahres bis September, der Anteil nach § 3 Z 2 auf Basis November des Vorjahres bis Oktober.
   Fix: beide Zeiträume unter „Modellannahmen“ nennen.
4. `AustrianLawLean/KatFG/Feuerwehr2024.lean:17`: § 7 enthält keine Inkrafttretensregel für den neuen Abs 2b (Abs 2k betrifft nur § 3 Z 1). Das bleibt ungesagt, obwohl `none` und „ab 2024“ allein am Wortlaut „Ab dem Jahr 2024“ hängen.
   Fix: „§ 7 (`NOR40263052`) nennt für diese Änderung keinen Tag des Inkrafttretens; maßgeblich ist im Modell ‚Ab dem Jahr 2024‘.“
5. `AustrianLawLean/Fragen/KatFGFeuerwehr.lean:25-26`: Die dritte Frage nennt kein Jahr. Die Antwort „Nein“ gilt nur ab 2024 (für 2023 gibt das Modell `none`).
   Fix: „Die Summe erreicht im Jahr 2024 genau 140 Millionen Euro …“.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Ausnahme des § 5 Abs 4 wörtlich angefügt. |
| 2 | `Landesmittel` verweist auf `KatFG.Feuerwehr2024`. |
| 3, 4 | Bemessungszeiträume und fehlende Inkrafttretensregel im Kopf genannt. |
| 5 | Dritte Frage nennt das Jahr 2024. |
