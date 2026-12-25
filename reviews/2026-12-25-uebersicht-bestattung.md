# Übersichtsseite „Todesfall: Bestattung und Friedhof“ (25. 12. 2026)

Seite `site/bestattung.md` → `bestattung.html`. Zahlen und Reihenfolgen bindet `AustrianLawLean/Bestattung/Uebersicht.lean`
an die Funktionen der Ländermodule; `verify/test_uebersicht_bestattung.py` vergleicht die Seite damit.

## Tabelle 1: Frist und wer entscheidet

| Land | Funktion | Paragraph | NOR |
|---|---|---|---|
| Burgenland | `BgldLBG.Fristen.erlaubt`, `BgldLBG.Grab.reihenfolge` | §§ 19, 20 | LBG40020402, LBG40020403 |
| Kärnten | `KtnBStG.Fristen.fruehestensZulaessig`, `KtnBStG.Bestimmung.reihenfolge` | §§ 13, 14 | LKT40013037, LKT40017354 |
| Niederösterreich | `NOeBestG.Fristen.bestattungsfristTage`, `NOeBestG.Grab.reihenfolge` | §§ 11, 12 | LNO40014724, LNO40014725 |
| Oberösterreich | `OoeLBG.Fristen.erlaubt`, `OoeLBG.Grab.festlegung` | §§ 15, 17 | LOO40024874, LOO40024876 |
| Salzburg | `SbgLBG.Fristen.erdbestattungLage`, `erdbestattungGesamtW`, `SbgLBG.Bestimmung.bestimmung` | §§ 15, 19 | LSB40020416, LSB12005880 |
| Steiermark | `StmkLBG.Fristen.rechtzeitig`, `StmkLBG.Angehoerige.rangfolge` | §§ 17, 23 | LST40000218, LST40035726 |
| Tirol | `TirGSDG.Bestattung.beerdigungW` | §§ 30, 32 | LTI40051850, LTI40051851 |
| Vorarlberg | `VbgBestG.Fristen.bestattungsfristStunden`, `VbgBestG.Bestimmung.reihenfolge` | §§ 3, 22 | LVB40005450, LVB40033028 |
| Wien | `WrLBG.Bestattung.fristEnde`, `massgeblich` | §§ 19, 28 | LWI40016401, LWI40012877 |

## Tabelle 2: Urne und Grab

| Land | Funktion | Paragraph | NOR |
|---|---|---|---|
| Burgenland | `BgldLBG.Aussen.beisetzungAussenW`, `BgldLBG.Grab.ruhefristAbgelaufen` | §§ 23, 27 | LBG40020406, LBG40020410 |
| Kärnten | `KtnBStG.Bestimmung.ortStehtNichtEntgegen` | §§ 17, 26 | LKT40009201, LKT40013044 |
| Niederösterreich | `NOeBestG.Bestimmung.urneBewilligungW`, `NOeBestG.Grab.ruhejahre` | §§ 17, 19 | LNO40014730, LNO40014732 |
| Oberösterreich | `OoeLBG.Grab.urneAussen`, `versenkenOderVerstreuenAussen` | §§ 21, 21a, 34 | LOO40024879, LOO40024880, LOO40010401 |
| Salzburg | `SbgLBG.Bestimmung.urneBewilligungW`, `SbgLBG.Grab.verlaengerungNoetig` | §§ 21, 29 | LSB40010907, LSB12005890 |
| Steiermark | `StmkLBG.Urne.urneBewilligungW`, `ascheAusbringenZulaessig` | §§ 24, 36 | LST40000225, LST40000237 |
| Tirol | `TirGSDG.Bestattung.urneAussenW`, `verstreuenZulaessig`, `ruhejahre` | §§ 33, 41a | LTI40051852, LTI40051857 |
| Vorarlberg | `VbgBestG.Bestimmung.urneAussenW` | §§ 25, 31 | LVB40005467, LVB40005471 |
| Wien | `WrLBG.Urne.bewilligungsfaehig`, `verwendungStehtNichtEntgegen` | §§ 25, 25a, 30 | LWI40016403, LWI40016404, LWI40016406 |

## Neu in Lean

Tirol (neues Kernmodul, §§ 30, 32, 33, 41a Gemeindesanitätsdienstgesetz); Bestimmungsrecht und Urne für Niederösterreich,
Salzburg, Kärnten, Vorarlberg; Urne außerhalb des Friedhofs für Steiermark und Burgenland. 4 Fragen.

## Auslegungen

* Spalte „Wer entscheidet“: In Niederösterreich (§ 12 Abs 3), Burgenland und Wien bezieht sich das Recht nach dem Wortlaut
  auf die Art; der Ort ist dort nicht mitgeregelt („nur die Art“).
* Kärnten, Urne daheim: Weil Asche nur in Bestattungsanlagen beigesetzt werden darf (§ 17 Abs 1) und Sonderbestattungsanlagen
  auch der Verwahrung dienen (§ 17 Abs 5), heißt die Zelle „nur in einer bewilligten Familienanlage“.
* Burgenland, Urne daheim: § 23 sagt nichts dazu, ob Verwahren zu Hause eine Beisetzung ist; die Zelle lässt es offen.
* Vorarlberg: In den drei Fällen des § 25 Abs 7 ist zu genehmigen, sonst offen (Ermessen).
* Tirol, § 32: „in der Regel“ sieben Tage; das Drei-Monats-Verbot steht im Modell ohne Ausnahme.
* Feiertage: Nur für die Wiener Fünf-Tage-Frist nennt das Gesetz die Verschiebung; für die anderen Fristen sagt die Seite,
  dass das nicht geklärt ist.

## Nicht erfasst

* Anzeige des Todesfalls, Überführung ins Ausland, Fehl- und Totgeburt: nur mit RIS-Link, ohne Modell.
* Freistellung für Arbeiter (§ 1154b ABGB) behandelt die Seite nicht.
* Friedhofsordnungen und Gebühren.

## Korrekturen

Keine. Die vorhandenen Ländermodule wurden zwischen 13. und 25. 12. 2026 gelesen; die Hashes aller Normen dieser Gesetze im
Stand stimmen mit dem Text vom 25. 12. 2026 überein.

## Prüfungen

Mutation (`tools/mutiere.py -j 1`, sieben neue Module): 75 gültige Mutanten, alle getötet. Seite: 14 Änderungen an Zellen,
Zahlen, Links, NOR, Modulpfad, Ländern und eine gelöschte Zeile, alle erkannt.
