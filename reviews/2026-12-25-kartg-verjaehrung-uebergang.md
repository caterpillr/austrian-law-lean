# Bericht: KartG § 33, welche Fassung für welche Tat gilt, 25. 12. 2026

Branch `kartg-verjaehrung-vor-2006`. Kein Mensch hat die rechtliche Richtigkeit geprüft. Der PR behebt vier Fehler in `KartG/Verjaehrung.lean`, das schon veröffentlicht ist. Aufgefallen ist der erste beim Review von PR #1377, die anderen bei der Arbeit daran.

## Was sich ändert

| Fehler | Vorher | Nachher |
|---|---|---|
| Tat endete vor 2006 (§ 87 Abs 2) | Ende am 27. Februar 2004, Antrag im Mai 2008: rechtzeitig | keine Antwort (`none`), es gilt das KartG 1988 mit drei Jahren |
| Unterbrechung und Gerichtsverfahren vor dem 1. Mai 2017 (§ 86 Abs 5) | Ende am 1. April 2010, Handlungen 2014 und 2018: letzter Tag am 11. Mai 2020 | letzter Tag am 1. April 2015 |
| Hemmung nach Abs 2 (§ 86 Abs 12 Satz 3) | verlängerte auch Fristen, die vor dem 10. September 2021 abgelaufen waren | zählt nur, wenn die Tat an diesem Tag noch nicht verjährt war |
| Ermittlungshandlung vor dem Ende der Tat | verkürzte die Frist: Ende am 1. März 2021, Handlung am 1. Juli 2020, letzter Tag am 1. Juli 2025 | ändert nichts, letzter Tag am 1. März 2026 |

Der dritte und der vierte Fehler gehen über den Auftrag hinaus. Jeder Fehler hat eine eigene Zeile in `CORRECTIONS.md`.

Lief die Frist am 1. Mai 2017 noch, ist nicht geklärt, ob frühere Handlungen und Gerichtsverfahren zählen. `verjaehrungsEnde` nennt deshalb zwei mögliche letzte Tage, `pruefe` sagt dazwischen `offen`. Die Eingaben stehen jetzt in der Struktur `Fall`; Tage eines Gerichtsverfahrens sind nach vor und ab dem 1. Mai 2017 getrennt.

Das Beispiel mit den Handlungen 2014 und 2018 in `kartg_geldbusse_verjaehrung_fruehjahr_2020` (PR #1378) war falsch. Statt ihm steht dort eine Tat, die am 1. Juni 2012 endete, mit Handlungen am 15. Mai 2017 und 3. Mai 2021: letzter Tag am 11. Juli 2022, zehn Jahre und 40 Tage.

## Quellen

* § 33 bis 30. April 2017 (`NOR40065818`), ab 1. Mai 2017 (`NOR40192501`) und heute (`NOR40236039`); § 86 (`NOR40277140`) mit Abs 5 bis 7, 11 und 12. `NOR40065818` wurde neu aus dem RIS geholt, der `.ris-cache` muss vor dem Gate kopiert werden.
* Erläuterungen, 1522 der Beilagen XXV. GP, zu Z 5: »Einer Übergangsregel bedarf es nicht«. Taten, die am 30. April 2012 beendet waren, sind am 1. Mai 2017 verjährt. War die Tat da noch nicht beendet, unterbricht eine Handlung vom 1. Mai 2017 nach neuem Recht. Zu § 86 sagen sie für § 33 nichts weiter.
* Fünf Abfragen in den Entscheidungstexten der Justiz: keine Entscheidung zu einer am 1. Mai 2017 laufenden Frist. Suchworte und gelesene Entscheidungen stehen im Modulkopf.

## Der Rand am 1. Mai 2017

| Ende der Tat | Handlung | Letzter Tag |
|---|---|---|
| 30. April 2012 | 2014 und 2. Mai 2017 | 30. April 2017 |
| 1. Mai 2012 | keine | 1. Mai 2017 |
| 1. Mai 2012 | 1. Mai 2017 | 10. Juni 2022 |
| 1. Mai 2012 | 2. Mai 2017 | 1. Mai 2017 |
| 1. Mai 2012 | 30. April 2017 | 1. Mai 2017 oder 9. Juni 2022 (`offen`) |

Der 30. April 2017 war ein Sonntag. Das Modul verschiebt solche Fristenden nicht (Lesart, unverändert). Die Erläuterungen gehen auch davon aus, dass diese Taten am 1. Mai 2017 verjährt waren.

## Vergleich mit der alten Fassung

Alte und neue Rechnung nebeneinander, Ende der Tat jeden dritten Tag von 2004 bis 2022 (2 313 Fälle je Zeile):

| Eingabe | Anderes Ergebnis nur bei Ende der Tat |
|---|---|
| keine | vor 2006 |
| Handlung nach drei Jahren, mit und ohne zweite nach sieben | bis Ende April 2014 |
| 200 Tage Gericht ab Mai 2017 | bis 30. April 2012 |
| 400 Tage Hemmung | bis Ende Juli 2016 |
| Handlung 100 Tage vor dem Ende | immer (vierter Fehler) |

## Aufrufer und Webseite

Kein anderes Modul ruft die Funktionen auf. Keine Frage der Webseite rechnet mit § 33, auch `Faelle/Kartellrecht.lean` lässt die Verjährung ausdrücklich weg. `KartG.Uebergangsrecht` (`bussrecht`, `neueVerjaehrungGilt`) bleibt gleich und passt dazu.

## Prüfungen

* Build von `KartG.Verjaehrung`, `KartG.Uebergangsrecht` und `KartG.Geldbusse` auf main (a31e09b91): grün. Kein Gate, kein Vollbau, kein Linkcheck.
* `tools/stellen.py --streng`: 0 Fehler. `verify/check_sources.sh --ohne-tests`: OK. `verify/zitate_gate.py`: nichts zum KartG, auf dieser Maschine nur `BVG/Gleichheit.lean`.
* Mutation des ganzen Moduls: 75 Mutanten, 68 gültig, 63 getötet, 5 überlebt. Die fünf ändern kein Ergebnis: zweimal der Karfreitag, den `covidTage` mit `guenstig = false` nicht liest; zweimal ein Tag Hemmung bei Taten, die vor dem 1. Mai 2017 verjährt waren (Hemmung zählt dort nie); einmal Monat 0 statt 1 in `inKraft`, was derselbe Tag ist.
