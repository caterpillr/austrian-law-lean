---
titel: NeuFöG § 1 Z 7 verweist auf „§ 122 Abs. 7 und 8“ WKG, die Absätze sind seit 2019 verschoben
bestimmung: § 1 Z 7 Neugründungs-Förderungsgesetz (NeuFöG) und § 122 Abs 7 bis 9 Wirtschaftskammergesetz 1998 (WKG)
art: Verweis auf die falschen Absätze (Neuzählung im Zielgesetz nicht mitgenommen)
issue: keines
modul: AustrianLawLean/WKG/Neugruendung.lean
kurz: Entfallen soll die Kammerumlage 2 nach „§ 122 Abs. 7 und 8“; das sind seit 2019 die Überweisung und die Landeskammerumlage, die der Bundeskammer steht in Abs 9.
---

## Wortlaut vorher

Fassung vom 31. Dezember 2018 (§ 122 WKG: `NOR40152463`; NeuFöG § 1: `NOR40130996`):

> § 1 Z 7 NeuFöG: „… sowie die in diesem Zeitraum für beschäftigte Arbeitnehmer anfallende Kammerumlage nach § 122 Abs. 7 und 8 des Wirtschaftskammergesetzes 1998 nach Maßgabe folgender Bestimmungen: …“

§ 122 Abs 7 WKG war damals die Umlage der Landeskammern („Die Landeskammern können zur Bedeckung ihrer Aufwendungen festlegen, dass die Kammermitglieder eine weitere Umlage zu entrichten haben“), Abs 8 die der Bundeskammer: Der Verweis traf beide Umlagen 2.

## Wortlaut nachher

Seit 1. Jänner 2019 (§ 122 WKG: `NOR40193339`; NeuFöG § 1 **unverändert**: `NOR40130996`, derselbe Wortlaut „§ 122 Abs. 7 und 8“, auch noch in der Fassung ab 1. Jänner 2027 und 2028):

> § 122 Abs. 7 WKG: „Die Umlage gemäß Abs. 1, 2 und 3 ist von den Abgabenbehörden des Bundes an die Bundeskammer zu überweisen. […]“ Abs. 8: „Die Landeskammern können zur Bedeckung ihrer Aufwendungen festlegen, dass die Kammermitglieder eine weitere Umlage zu entrichten haben. […]“ Abs. 9: „Die Bundeskammer kann zur Bedeckung ihrer Aufwendungen eine Umlage nach Abs. 7 festlegen. […]“

## Was ungereimt ist

Nach der heutigen Zählung trifft „§ 122 Abs. 7 und 8“ die Überweisung der Umlage 1 (Abs 7) und die Umlage 2 der Landeskammern (Abs 8); die Umlage 2 der **Bundeskammer** (Abs 9) wäre vom Wortlaut nicht erfasst. Gemeint war nach der Zählung, in der der Verweis entstanden ist, die Umlage 2 beider Körperschaften. Auch die Rechtsprechung, die „§ 122 Abs. 7 und 8 WKG“ nennt (VwGH Ra 2021/13/0097 vom 17. Jänner 2023, Rechtssatz L04; VwGH 2009/15/0169), betrifft Zeiträume vor 2019 und sagt nichts über die heutige Zählung. Die Umlage 1 (Abs 1) ist in keiner Lesart erfasst. Es liegt also ein Verweis vor, der seit 2019 ein anderes Ziel trifft als bei seiner Entstehung; einen Hinweis auf eine Anpassung gibt es nicht.

(Eine verwandte Stelle im Zielgesetz selbst: [WKG § 122 Abs 9](fehler/wkg-122-abs-9.html).)

## Aussage der Materialien

Nicht durchgesehen; in den Lean-Modulen steht dazu nichts.

## Was das Modell tut

`WKG.Neugruendung` liest den Verweis als die **Umlage 2 beider Körperschaften** (heute Abs 8 und 9; Lesart nach der früheren Zählung) und nennt den Unterschied zum Wortlaut als Spannung („Veralteter Verweis ‚§ 122 Abs. 7 und 8 WKG‘“) im Kopf des Moduls. Die Umlage 1 bleibt nach dem Wortlaut zu zahlen. Ein Issue gibt es noch nicht.
