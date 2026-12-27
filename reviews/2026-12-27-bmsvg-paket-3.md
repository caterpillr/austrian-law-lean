# BMSVG Paket 3 (§§ 45 bis 67: Strafen, Übertritt, Unabdingbarkeit, Selbständigenvorsorge)

Datum: 2026-12-27. Branch `bmsvg-3`. Ohne Vollbau und ohne Gate (Auftrag).

## Module

* neu: `BMSVG.Uebertritt47` (§§ 45, 45a, 47, 48), `BMSVG.Selbstaendigenvorsorge49` (§§ 49 bis 54, 59 bis 66),
  `BMSVG.SelbstaendigenAuszahlung55` (§§ 55 bis 58, 67), `Fragen.Selbstaendigenvorsorge` (6 Fragen).
* geändert: `Alltagsfristen.Uebersicht` (Zeilen `selbstKasseWaehlen`, `selbstBeitragWeiter`, `selbstFreiwillig`,
  nach dem Review `selbstErklaerung`, Satz `wirkt_selbstaendigenvorsorge`, vier Werte von `Beginn`), `verify/test_uebersicht_fristen.py`, `site/build.py`
  (nur `FRAGEN_GRUPPE`).
* Webseite: `site/fristen.md` (4 neue Zeilen, Todesfall-Zeile um § 55 ergänzt), `site/befunde.md` (3 Punkte).
* `stellen.py --streng`: 75/75 Absätze, 185/185 Sätze der drei Module zugeordnet, 0 Fehler, 0 Warnungen.
* Kein neuer Entscheidungsbaum. `DiagrammAbfertigung` handelt von Arbeitnehmern und sagt für Selbständige nichts
  Falsches (ein Blatt nennt die Kasse für Selbständige), daher unverändert.

## Geänderte veröffentlichte Ergebnisse und Signaturen

Keine auf `main` veröffentlichten Ergebnisse geändert, daher keine Zeile in `CORRECTIONS.md`. Alle Funktionen der drei
Module sind neu, ältere Funktionen sind unverändert. `Alltagsfristen.Uebersicht.Zeile` und `.Beginn` haben je vier
Konstruktoren mehr. Die Änderungen nach dem Review stehen in `2026-12-27-bmsvg-paket-3-review.md`, Abschnitt
„Erledigung“.

## Fassungen

* §§ 47, 48 rechnen ohne Datum der Vereinbarung; nur der Ratenplan gilt für Vereinbarungen ab 2008 (§ 73 Abs 7),
  davor `none`. § 47 Abs 5 und 6 in der Fassung seit 2013 (§ 73 Abs 18); inhaltlich standen sie vorher als Abs 6 und
  7, neu war der Wegfall des alten Abs 5 (Übertragungen nach Abs 3 nur bis 31. Dezember 2012).
* § 45a Abs 1: 2014 bis 2027. § 73 Abs 23 Satz 4 und 5 (Altpensionen) für Inanspruchnahme vor 2014; § 57 Abs 1 Satz 2
  seit 16. Dezember 2020; § 52 Abs 2 Satz 2 erst für Zahlungen ab Februar 2009.
* § 45 Abs 1: 3. Jänner 2018 bis 31. Dezember 2027, sonst `none`.
* Selbständigenvorsorge ab 2008; § 52 Abs 1a, Abs 2 Satz 3 und § 55 Abs 2 ab 2014; § 60 ab 1. Oktober 2024;
  Bankarbeitstage in § 57 ab 16. Dezember 2020; Ruhen der künstlerischen Tätigkeit ab 2011.
* Ab 1. Jänner 2028 (BGBl. I Nr. 88/2026) entfallen §§ 45, 45a, neu sind § 47 Abs 7, § 51 Z 4 und § 63 Z 4; nicht
  modelliert.
* Die übrigen Funktionen haben kein Datum; gelesen ist die am 27. Dezember 2026 geltende Fassung.

## Wortvergleich (tragende Wörter)

| Funktion | Stelle | Tragende Wörter |
|---|---|---|
| `uebertrittMoeglich` | § 47 Abs 1, 3 Z 1 | „in einer schriftlichen Vereinbarung“, „bestehende Arbeitsverhältnisse“ |
| `eingefroren` | § 47 Abs 2 | „zum Zeitpunkt des Stichtags fiktiv erworbenen Monatsentgelte“, „für den letzten Monat“ |
| `ratenplan`, `planZulaessig` | § 47 Abs 3 Z 2, 3 | „binnen längstens fünf Jahren“, „jährlich mindestens mit je einem Fünftel“, „6 vH per anno des noch aushaftenden“ |
| `restSofortFaellig` | § 47 Abs 3 Z 4 | „ausgenommen die in § 14 Abs. 2 genannten Fälle“ |
| `nachUebertritt` | § 47 Abs 6 | „Übertritts nach Abs. 1 und 3“ |
| `bleibendeMonatsentgelte` | § 48 Abs 2 | „insoweit außer Kraft“, „in ausdrücklicher Form berücksichtigt“, „nur in jenem Anteil“ |
| `fmaKostenTragen` | § 45a Abs 1 | „sind von BV-Kassen gemäß § 18 zu tragen“ |
| `beitragspflichtAltpension` | § 73 Abs 23 | „bis zum 31. Dezember 2014 schriftlich“, „mit Ende des Kalendermonats“ |
| `kontonummernMeldungErfuellt` | § 52 Abs 2 | „falls … bereits eine BV-Kasse ausgewählt wurde“ |
| `auftragAndereKassenZulaessig` | § 55 Abs 4 | „Darin kann … weiters beauftragen“ |
| `gehoertZumViertenTeil` | § 49 Abs 2 | „mit Ausnahme der … §§ 3 Abs. 1 Z 2, 14a oder 14b“ |
| `beitragspflicht` | § 52 Abs 1, 1a | „mit dem Tag vor der Inanspruchnahme“, „innerhalb eines Monats ab Verständigung“, „schriftlich“ |
| `grundlageCent` | § 52 Abs 3 | „ohne Nachbemessung“ |
| `zuweisungNoetig` | § 53 Abs 1 Satz 3 | „nicht spätestens nach sechs Monaten ab dem Beginn seiner Pflichtversicherung“ |
| `beitrittMoeglich` | § 64 Abs 1 | „bis zum 31. Dezember 2008“, „innerhalb eines Jahres nach dem erstmaligen Beginn“ |
| `aussetzenZulaessig` | § 64 Abs 2 | „bis zur Inanspruchnahme einer Eigenpension“ |
| `nachrichtRechtzeitig` | § 60 Abs 2 | „binnen drei Monaten, nachdem die Daten … zur Verfügung gestellt wurden“ |
| `zweiJahreUm`, `anspruch` | §§ 55, 67 | „nach mindestens zwei Jahren“, „drei Einzahlungsjahren (36 Beitragsmonate)“, „jedenfalls ab der Inanspruchnahme einer Eigenpension“, „die Voraussetzung nach der Z 1 oder Z 2 des Abs. 1“ |
| `verfuegungZulaessig` | § 58 Abs 1 | „nach der Wiederaufnahme … oder eine BV-Kasse seines neuen Arbeitgebers“, „nachweislich abgeschlossene“, „bereits Berechtigter“ |
| `weiterveranlagt` | § 58 Abs 2, 4 | „nicht binnen sechs Monaten“, „aus § 55 Abs. 1 und Abs. 2 Z 2“, „sofern … nicht vorher … verfügt hat“ |
| `hoeheCent` | § 56 | „Verfügung gemäß § 58 Abs. 1 Z 1, 3 und 4 oder Abs. 4“ |
| `faelligAm`, `zahlungBis` | § 57 Abs 1 | „am Ende des zweitfolgenden Kalendermonates“, „binnen fünf Bankarbeitstagen“, „frühestens mit dem Ablauf“ |

Wiederverwendet (wortgleiche Regeln): `AuszahlungFaellig15` (Tod, Aufschub, Ziele, Übertragung nach drei Jahren,
Auszahlung bei Pension, Erklärung, Einwendungen), `Abfertigung` (36 Monate, Beitrag), `KassenZuweisung27a`,
`KassenAuswahl9`, `Kontonachricht25`, `GeltungBegriffe2.anwartschaftCent`, `AngG.AbfertigungAlt`.

## Nicht modelliert

Je Stelle einzeln im Dateikopf begründet: § 45 Abs 2, § 45a (Verordnung und Höhe der Kosten), die Verfassungsbestimmungen
und Vollziehung (§§ 49, 62 Abs 5), Begriffsersetzungen (§§ 50 Abs 2, 62 Abs 4), Verfahrens- und Verweisregeln der
Einhebung (§§ 52 Abs 2, 64 Abs 5 bis 9), §§ 59, 60 Abs 1 und 5, 61, 65 Abs 1. Die Beitragsgrundlagen nach § 64
Abs 3 sind nur benannt, nicht gerechnet. Offen bleibt eine Untergrenze des Übertragungsbetrags (§ 47).

## Rechtsprechung

Abgefragt am 27. Dezember 2026 (OGH, VwGH, VfGH); Trefferzahlen und Suchformen in den Dateiköpfen. Verwertet: OGH
RS0123581 und 9ObA10/16k (Übertrittsvereinbarung vor 2003), VwGH Ra 2016/08/0059 (Einhebung durch die
Versicherungsanstalt), VfGH B2038/08 (Fristenlauf der Kassenwahl). Nach dem Review ergänzt: OGH 9ObA83/13s
(Schriftform) und OLG Wien 10Ra66/12t (kollektivvertraglicher Anspruch neben dem BMSVG, § 48), gefunden mit der
Textsuche in Entscheidungstexten. Zu §§ 55 bis 58 und 67 nichts gefunden. Die Materialien wurden nicht gelesen.

## Spannungen und Wortlautfragen

Keine Spannung mit `**Art:**` (kein Rechtssatz dazu). Wortlautfragen in den Modulköpfen: die zwei Jahre gelten in § 55
Abs 1 auch beim Erlöschen (Lesart); fünf Jahre ohne Beiträge ohne 36 Monate (Lesart); § 58 Abs 3 nennt das Erlöschen nicht; § 56 nennt Abs 3 und den Tod
nicht bei der Garantie; § 47 Abs 3 Z 3 (frühere größere Raten); § 53 Abs 1 bei Wahlpflicht ohne Vertrag.

## Fundstellen mit Fehlern

Keine Fundseite angelegt. Nur hier: § 60 Abs 5 „zu Verfügung“ (so schon im BGBl. I Nr. 102/2007, wie § 25 Abs 5).
Geprüft und nicht als Fehler gewertet: § 65 Abs 2 Z 7 (Verweis auf § 70, der selbst auf § 26 verweist), § 47 Abs 1
„AVB“, §§ 54 und 66 (gleicher Wortlaut in zwei Teilen). Nichts nach außen gemeldet.

## Fristen- und Beträge-Seiten

Fristen-Seite: sechs Monate Kassenwahl (§ 53, nur mit GSVG-Krankenversicherung), ein Monat Weiterzahlen neben der
Pension (§ 52 Abs 1a), ein Jahr freiwilliger Eintritt (§ 64), sechs Monate Erklärung nach Ruhen oder Ende (§ 58
Abs 2), jeweils mit Satz `wirkt_selbstaendigenvorsorge`; die drei Monate im Todesfall stehen in
der vorhandenen Zeile, um § 55 ergänzt. Beträge-Seite: nichts ergänzt, sie führt Euro-Beträge des Jahres und keine
Beitragssätze.

## Mutation

`tools/mutiere.py`, die drei Module, `-j 1`: 483 Mutanten, 465 gültig, 457 getötet, 8 überlebt, 18 ungültig. Keine
Definition ohne Killer. Der erste Lauf hatte 56 Überlebende (ungetestete Randtage und Grenzwerte); dafür sind je
Modul Randbeispiele dazugekommen. Die acht verbleibenden verhalten sich wie das Original:

* `zinsenCent` +98 statt +99: `rest * 6` hat nie den Rest 1 durch 100.
* `ratenplan` mit sechs statt fünf Jahren: nach fünf Raten ist der Rest 0.
* `abfuehrenBis` (2): der Tag wird danach auf den 10. gesetzt.
* `auskunftErfuellt`: `Wertung.und` ist vertauschbar.
* `beitrittMoeglich` (3): bei Beginn bis 2007 endet das Jahresfenster nicht nach dem 31. Dezember 2008.

Sätze ohne brechenden Mutanten: die, die nur wiederverwendete Funktionen anderer Module aufrufen (Tod, Aufschub,
Pension, Kontoweg, Ruhen, Kündigung, Anwartschaft, Erklärung), dazu `bmsvg_uebertritt_betrag_egal` (Unabhängigkeit
vom Betrag) und `bmsvg_vorlaeufige_grundlage_ohne_nachbemessung` (`grundlageCent` und `beitragCent` haben keinen
gültigen Mutanten).

Die Zahlen oben gelten für den Stand vor dem Review; die Mutation der danach geänderten Definitionen steht im
Reviewbericht unter „Erledigung“.

## Prüfungen

* `lake build --wfail` der vier neuen Module und von `Alltagsfristen.Uebersicht`: erfolgreich.
* `stellen.py --streng` (oben), `hinweise.py --nur-fehler` ganzes Repo: 0 Fehler, `zitate.py` je neuer Datei
  (mit RIS): OK, `spannung-namen.py`, `doppelte-saetze.py`, keine `__`, `sorry` oder `native_decide`.
* `check_sources.sh --ohne-tests`, `zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`,
  `hash_gate.py`, `kernlogik.py`, `test_uebersicht_fristen.py`: grün.
* Nicht gelaufen (Auftrag): Vollbau, Gate. Damit auch nicht: `verify/ApiIndex.lean` und die Prüfungen, die ihn
  brauchen (Satznamen und Links der Webseite).

## Gate

Volles Gate am 27. Dezember 2026 auf `09999d7a9`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
