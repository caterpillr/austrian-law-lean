# Bericht: KartG, Fristen im Frühjahr 2020 (§§ 11, 14 und 33), 25. 12. 2026

Branch `kartg-fruehjahr-2020`. Kein Mensch hat die rechtliche Richtigkeit geprüft. Der PR behebt zwei Fehler in veröffentlichten Modulen, die beim Review von KartG Paket 2 (PR #1373) aufgefallen sind: Das 1. COVID-19-Justiz-Begleitgesetz (1. COVID-19-JuBG) fehlte dort.

## Was sich ändert

| Modul | Vorher | Nachher |
|---|---|---|
| `KartG/Pruefverfahren.lean`, Antragsfrist (§ 11) | Anmeldung am 2. März 2020: Ende am 30. März 2020 | Ende am 29. Mai 2020 (vier Wochen ab 1. Mai, § 6 Satz 1) |
| `KartG/Pruefverfahren.lean`, Entscheidungsfrist (§ 14) | Prüfungsantrag am 2. März 2020: Ende am 3. August 2020 | Ende am 1. Oktober 2020 (fünf Monate ab 1. Mai, § 6 Satz 2) |
| `KartG/Verjaehrung.lean` (§ 33) | Verletzung endet am 1. März 2020: letzter Tag am 1. März 2025 | letzter Tag am 10. April 2025 (40 Tage zählen nicht mit, § 2) |

Beides steht in `CORRECTIONS.md`.

`KartG/Fruehjahr2020.lean` ist neu und enthält nur `beginntNeu` und `ersterMai2020`, unverändert aus `KartG/Gerichtsverfahren.lean`. `fristNachVerbesserung` (§ 43 Abs 2) rechnet § 6 nicht mehr selbst, sondern ruft `entscheidungsfristEnde` auf; `kartg_verbesserung_frist` ist unverändert und gilt weiter.

Die Beispiele in `Verjaehrung.lean` mit Ende am 1. März 2020 beginnen jetzt am 1. März 2021, damit sie die gewöhnliche Rechnung zeigen. Das Frühjahr 2020 hat ein eigenes Beispiel (`kartg_geldbusse_verjaehrung_fruehjahr_2020`).

## Vergleich mit der alten Fassung

Alte und neue Funktionen nebeneinander gerechnet, ein Fall je Tag und Ereignis:

| Funktion | Fälle | Unterschiede nur bei Beginn |
|---|---|---|
| `entscheidungsfristEnde`, 2018 bis 2022 | 12 775 | 21. September 2019 bis 30. April 2020 |
| `pruefungsfristEnde`, 2018 bis 2022 | 102 200 | 16. Dezember 2019 bis 29. April 2020 (die frühen Tage: Gebühr 40 Tage später entrichtet) |
| `verjaehrungsEnde`, 2008 bis 2022 | 43 824 | 22. März 2010 bis 29. April 2020, höchstens 40 Tage |

Antragsfrist und Verjährung werden dabei nie kürzer.

## Lesarten

* Eine Frist nach § 11 oder § 14, die am 22. März 2020 schon abgelaufen war, lebt nicht wieder auf. § 6 sagt das nicht ausdrücklich.
* Ein Begehren um Verlängerung vor dem 1. Mai 2020 wirkt weiter.
* Wurde die Pauschalgebühr erst nach dem 1. Mai 2020 entrichtet, beginnt die Frist erst dann.
* § 2 gilt auch für die Grenze von zehn Jahren in § 33. Der Bericht des Budgetausschusses (112 der Beilagen XXVII. GP) nennt „Verjährungsfristen“ als Beispiel, unterscheidet aber nicht zwischen den beiden Grenzen.
* Die zwei Monate des Kartellobergerichts (§ 14 Abs 2) nennt § 6 nicht; sie bleiben, wie sie waren.

## Quellen

Neu aus dem RIS geholt: die Fassungen der §§ 11, 14 und 33 KartG, die im April 2020 galten (`NOR40146404`, `NOR40146405`, `NOR40192501`). §§ 1, 2, 6 und 12 des 1. COVID-19-JuBG stehen schon in `stand/`. Den Ausschussbericht habe ich auf der Website des Parlaments gelesen. Der `.ris-cache` muss vor dem Gate kopiert werden.

## Prüfungen

* Build der geänderten und aller abhängigen Module: grün. Kein Gate, kein Vollbau.
* `tools/stellen.py --streng`: 0 Fehler. `verify/check_sources.sh --ohne-tests`: OK. `verify/zitate_gate.py`: keine neuen Fehlzitate im KartG.
* Mutation der geänderten Funktionen: Es überleben nur fünf Mutanten, die nichts ändern können (dreimal `1` statt `0` unter `max 4`, zweimal der Karfreitag, den `covidTage` mit `guenstig = false` nicht liest). Für `fristNachVerbesserung` gibt es keinen gültigen Mutanten mehr, die Funktion ist nur noch ein Aufruf.
