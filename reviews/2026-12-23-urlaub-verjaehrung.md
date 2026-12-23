# Bericht: Verjährung des Urlaubs und der Kosten der Entbindung in Kalendertagen, 23. 12. 2026

Branch `urlaub-verjaehrung`. Fortsetzung von `reviews/2026-12-23-fristen-letzter-tag-2.md` für den Urlaub (UrlG, LAG, HeimarbG, mit AngG und BUAG) und § 235 Abs 2 ABGB. Kein Mensch hat die rechtliche Richtigkeit geprüft.

*Nachtrag: Hinweis des Arbeitgebers, ältere Fassungen und Karenz rechnen inzwischen anders, siehe `reviews/2026-12-23-pr1289-review.md`, Abschnitt ‚Erledigung‘.*

## Die Stellen

| Norm | Definition | Fehler | Jetzt |
|---|---|---|---|
| § 4 Abs 5 UrlG | `UrlG/Anspruch.verjaehrt`, jetzt `UrlG/Verjaehrung.verjaehrt` | volle Monate, bis zu einen Monat zu lang | Kalendertage, Tag der Klage |
| § 4 Abs 5 UrlG mit OGH RS0134421 | `AngG/Arbeitsvertrag.unionsrechtlicherUrlaubVerjaehrt` | dieselbe Rechnung | benützt `UrlG/Verjaehrung` |
| § 100 Abs 7 LAG, § 21 Abs 5 HeimarbG | `LAG/Urlaub.verjaehrt`, `HeimarbG/Urlaub.verjaehrt` | freier letzter Tag rückte nicht | benützen `UrlG/Verjaehrung`; die alte Rechnung heißt `rechnerischAbgelaufen` |
| § 235 Abs 2 ABGB | `ABGB/UnterhaltVerwandte.verjaehrt235` | freier letzter Tag rückte nicht | benützt `ABGB/VerjaehrungKlage` |

Alle rechnen mit `ABGB/VerjaehrungKlage.verjaehrtBeiKlage`. In den Urlaubsmodulen beantwortet nur noch `verjaehrt` die Frage, ob der Anspruch verjährt ist; `rechnerischAbgelaufen` und `abgelaufen…` meinen nur die Rechnung.

## Rechtslage

* **Echte Verjährung:** Die Klage unterbricht die Frist des § 4 Abs 5 UrlG (OGH 8 ObA 62/18b). Ein Krankenstand kann sie hemmen (RS0113021): als behauptete Hemmung nach dem Ende `offen`.
* **Freier letzter Tag (Lesart):** Er rückt wie bei anderen Verjährungsfristen (§ 903 Satz 3 ABGB, RS0017550; Samstag Art 5 EuFrÜb). Die Gegenlesart, dass der Urlaub zu verbrauchen und nicht einzuklagen ist, steht im Kopf von `UrlG/Verjaehrung`. Eine Entscheidung dazu ist nicht gefunden (Abfragen im Kopf).
* **Karenz:** Ob ihr Zeitraum in Tagen oder Monaten zählt, sagt das Gesetz nicht. Gerechnet wird beides, bei verschiedenem Ausgang `offen`.
* **Ältere Fassungen:** Bis 27. 3. 2012 verlängerte nur der Teil der Karenz über zehn Monate (`NOR40031556`, `NOR12097973`). Für Urlaubsjahre, die davor endeten, ist es zwischen den Fristen ohne und mit ganzer Karenz `offen`. Das LAG 2021 gilt seit 1. 7. 2021, eine Klage davor ist `offen`. § 21 Abs 5 HeimarbG (seit 1992) und § 235 Abs 2 ABGB (vorher § 168) lauten unverändert.
* **Frühjahr 2020:** Lief die Frist am 22. 3. 2020, ist sie um bis zu 40 Tage länger (§ 2 1. COVID-19-JuBG, Folgerung).

## Veröffentlichte Ergebnisse, die sich ändern

* `Fragen/Heimarbeit` und `Fragen/LandarbeitsG`: Urlaub aus einem Jahr bis 31. 12. 2026 ist erst am 3. 1. 2029 verjährt, nicht schon am 1. 1. 2029 (31. 12. 2028 Sonntag, Neujahr).
* `Fragen/Urlaubskarenz`: Die Antwort für den 1. 9. 2030 lautet „Nein“ statt „Offen“, weil der 31. 8. 2030 ein Samstag ist. Offen ist es vom 3. bis 30. 9., verjährt ab 1. 10. 2030.
* `Faelle/LandarbeitsG`: Die zehn Werktage aus 2024/25 zählen noch bis Montag, 1. 3. 2027.

## Prüfungen

* Bau der geänderten Module und aller Module, die sie direkt einbinden (`--wfail`, nach dem Einmischen von `main`): grün.
* Mutation der geänderten Definitionen: 63 gültige Mutanten, 62 getötet. Der letzte ist gleichwertig (`letzterTagTage ende 0` statt `letzterTagMonate ende 0`, derselbe Tag). Nicht mutiert: `LAG/UrlaubKarenz`, dort sind nur Namen geändert und `fristende` ruft jetzt `letzterTagTage` auf.
* `check_sources.sh --ohne-tests` und die Selbsttests `verify/test_*.py`: ohne Fehler.
* `zitate_gate.py`: endet örtlich mit einer Meldung zu `BVG/Gleichheit`, das dieser PR nicht ändert.
* Nicht gelaufen: Gate, voller Build, Link-Check der Webseite.
