# Übersichtsseite „Todesfall: Bestattung und Friedhof“ (25. 12. 2026)

Seite `site/bestattung.md` → `bestattung.html`. Zahlen und Reihenfolgen bindet `AustrianLawLean/Bestattung/Uebersicht.lean`
an die Funktionen der Ländermodule; `verify/test_uebersicht_bestattung.py` vergleicht die Seite damit.

## Tabelle 1: Frist und wer entscheidet

| Land | Funktion | Paragraph | NOR |
|---|---|---|---|
| Burgenland | `BgldLBG.Fristen.erlaubt`, `BgldLBG.Grab.reihenfolge` | §§ 19, 20 | LBG40020402, LBG40020403 |
| Kärnten | `KtnBStG.Fristen.fruehestensZulaessig`, `KtnBStG.Bestimmung.reihenfolge` | §§ 13, 14 | LKT40013037, LKT40017354 |
| Niederösterreich | `NOeBestG.Fristen.bestattungsfristTage`, `NOeBestG.Grab.reihenfolge` | §§ 11, 12 | LNO40014724, LNO40014725 |
| Oberösterreich | `OoeLBG.Fristen.erlaubt`, `OoeLBG.Grab.festlegung`, `festlegungsberechtigt` | §§ 10, 15, 17 | LOO40024874, LOO40024876 |
| Salzburg | `SbgLBG.Fristen.erdbestattungLage`, `erdbestattungGesamtW`, `SbgLBG.Bestimmung.bestimmung` | §§ 15, 19 | LSB40020416, LSB12005880 |
| Steiermark | `StmkLBG.Fristen.rechtzeitig`, `StmkLBG.Angehoerige.rangfolge` | §§ 17, 23 | LST40000218, LST40035726 |
| Tirol | `TirGSDG.Bestattung.beerdigungW` | §§ 30, 32 | LTI40051850, LTI40051851 |
| Vorarlberg | `VbgBestG.Fristen.bestattungsfristStunden`, `VbgBestG.Bestimmung.reihenfolge` | §§ 3, 22 | LVB40005450, LVB40033028 |
| Wien | `WrLBG.Bestattung.fristEnde`, `massgeblich` | §§ 19, 28 | LWI40016401, LWI40012877 |

## Tabelle 2: Urne und Grab

| Land | Funktion | Paragraph | NOR |
|---|---|---|---|
| Burgenland | `BgldLBG.Aussen.aufbewahrungStehtNichtEntgegen`, `beisetzungAussenW`, `verstaendigt`, `BgldLBG.Grab.ruhefristAbgelaufen` | §§ 23, 24, 27 | LBG40020406, LBG40020407, LBG40020410 |
| Kärnten | `KtnBStG.Bestimmung.ortStehtNichtEntgegen`, `teilascheZulaessig`, `aeltestes` | §§ 17, 20, 23a, 26 | LKT40009201, LKT40013040, LKT40013042, LKT40013044 |
| Niederösterreich | `NOeBestG.Bestimmung.urneBewilligungW`, `willeGiltW`, `NOeBestG.Grab.ruhejahre` | §§ 12, 16, 17, 19 | LNO40014725, LNO40014729, LNO40014730, LNO40014732 |
| Oberösterreich | `OoeLBG.Grab.urneAussen`, `versenkenOderVerstreuenAussen` | §§ 21, 21a, 34 | LOO40024879, LOO40024880, LOO40010401 |
| Salzburg | `SbgLBG.Bestimmung.urneBewilligungW`, `verstreuenStehtNichtEntgegen`, `ausfolgungStehtNichtEntgegen`, `ruhejahreErdgrab` | §§ 21, 21a, 29; Verordnung § 2 | LSB40010907, LSB40010908, LSB12005890, LSB40006521 |
| Steiermark | `StmkLBG.Urne.urneBewilligungW`, `ascheAusbringenZulaessig` | §§ 24, 36 | LST40000225, LST40000237 |
| Tirol | `TirGSDG.Bestattung.urneAussenW`, `urneFristW`, `verstreuenZulaessig`, `teilascheZulaessig`, `ruhejahre` | §§ 32, 33, 41a, 47 | LTI40051852, LTI40051857 |
| Vorarlberg | `VbgBestG.Bestimmung.urneAussenW` | §§ 25, 31 | LVB40005467, LVB40005471 |
| Wien | `WrLBG.Urne.bewilligungsfaehig`, `verwendungStehtNichtEntgegen` | §§ 25, 25a, 30 | LWI40016403, LWI40016404, LWI40016406 |

## Neu in Lean

Tirol (neues Kernmodul, §§ 30, 32, 33, 41a Gemeindesanitätsdienstgesetz); Bestimmungsrecht und Urne für Niederösterreich,
Salzburg, Kärnten, Vorarlberg; Urne außerhalb des Friedhofs für Steiermark und Burgenland. 4 Fragen.

## Auslegungen

* Spalte „Wer entscheidet“: In Niederösterreich (§ 12 Abs 2), Burgenland und Wien bezieht sich das Recht nach dem Wortlaut
  auf die Art; der Ort ist dort nicht mitgeregelt („nur die Art“).
* Kärnten, Urne daheim: Weil Asche nur in Bestattungsanlagen beigesetzt werden darf (§ 17 Abs 1) und Sonderbestattungsanlagen
  auch der Verwahrung dienen (§ 17 Abs 5), heißt die Zelle „nur in einer bewilligten Familienanlage“.
* Burgenland, Urne daheim: Nach § 23 Abs 1 bleibt die Urne bis zur Beisetzung beim Bestattungsunternehmen; die Zelle sagt
  deshalb „Nein“.
* Vorarlberg: In den drei Fällen des § 25 Abs 7 ist zu genehmigen, sonst offen (Ermessen).
* Tirol, § 32: „in der Regel“ sieben Tage, Aschenurnen 14 Tage; „um mehr als drei Monate“ lesen wir als höchstens drei Monate
  nach dem Tod (die strengere Lesart, auf der Seite so bezeichnet).
* Urne und Rechtsprechung: RS0009719 und 9 Ob 38/23p betreffen Leichnam und Grab; die Anwendung auf die Urne ist unsere
  Analogie, eine Entscheidung zur Urne haben wir nicht gefunden.
* Feiertage: Nur für die Wiener Fünf-Tage-Frist nennt das Gesetz die Verschiebung; für die anderen Fristen sagt die Seite,
  dass das nicht geklärt ist.

## Nicht erfasst

* Anzeige des Todesfalls: nur mit RIS-Link, ohne Modell. Fehlgeburt und Urnen-Überführung stehen als Tabelle in der
  Übersicht, ohne Fachfunktion; die übrige Überführung und die Totgeburt nur mit RIS-Link.
* Friedhofsordnungen und Gebühren.

## Korrekturen

Keine. Die vorhandenen Ländermodule wurden zwischen 13. und 25. 12. 2026 gelesen; die Hashes aller Normen dieser Gesetze im
Stand stimmen mit dem Text vom 25. 12. 2026 überein.

## Nachtrag: Behebung der Review-Befunde

Die Befunde des Reviews und ihre Erledigung stehen in `reviews/2026-12-25-uebersicht-bestattung-review.md`.

## Prüfungen

Mutation (`tools/mutiere.py -j 1`, sieben neue Module): 75 gültige Mutanten, alle getötet. Seite: 14 Änderungen an Zellen,
Zahlen, Links, NOR, Modulpfad, Ländern und eine gelöschte Zeile, alle erkannt. Nach der Behebung siehe den Review-Bericht.

## Gate

Volles Gate am 25. Dezember 2026 auf `6ccb7ab9f`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
