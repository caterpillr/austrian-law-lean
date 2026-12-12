---
titel: BSVG § 24 ab 1. 1. 2027: Die Teile in Abs 6 ergeben 17,00 Prozent, Abs 2 Z 1 nennt 17,4 Prozent
bestimmung: § 24 Abs 2 Z 1 und Abs 6 Bauern-Sozialversicherungsgesetz (BSVG), Fassung ab 1. Jänner 2027
art: Zahlen, die sich widersprechen (der Gesetzgeber hat es nach dem Modul schon bemerkt)
issue: 867
modul: AustrianLawLean/BSVG/Beitrag.lean
kurz: 9,36 plus 7,64 Prozent sind 17,00 Prozent, der Beitragsteil der versicherten Person beträgt ab 2027 aber 17,4 Prozent.
---

## Wortlaut vorher

Bis 31. Dezember 2026 (`NOR40219099`):

> § 24 Abs. 2 Z 1: „durch Leistungen der Pflichtversicherten in der Höhe folgender Prozentsätze der Beitragsgrundlage: […] – ab 1. Jänner 2015 17 %;“

> § 24 Abs. 6: „Abweichend von Abs. 2 ist für Personen, deren Alterspension sich wegen Aufschubes der Geltendmachung des Anspruches erhöht (§ 134a, § 5 Abs. 4 APG), für jeden für diese Erhöhung zu berücksichtigenden Monat die Hälfte des auf die pflichtversicherte Person entfallenden Beitragsteiles aus Mitteln der Pensionsversicherung zu zahlen.“

## Wortlaut nachher

Ab 1. Jänner 2027 (`NOR40280824`; die Fassung ist kundgemacht und noch nicht in Kraft, Abfrage vom 12. Dezember 2026):

> § 24 Abs. 2 Z 1: „Dieser Beitrag wird aufgebracht 1. durch Leistungen der Pflichtversicherten in der Höhe von **17,4 %** der Beitragsgrundlage, 2. durch eine Leistung aus dem Steueraufkommen der Pflichtversicherten in der Höhe von 5,4 % der Beitragsgrundlage.“

> § 24 Abs. 6: „Abweichend von Abs. 2 Z 1 ist für Personen, 1. deren Alterspension sich wegen Aufschubes der Geltendmachung des Anspruches erhöht (§ 134a, § 5 Abs. 4 APG), für jeden für diese Erhöhung zu berücksichtigenden Monat oder 2. die neben dem Bezug einer Pensionsleistung aus eigener Pensionsversicherung ab dem Monatsersten nach Erreichung des Regelpensionsalters eine die Pflichtversicherung nach diesem Bundesgesetz begründende Erwerbstätigkeit ausüben, der auf die pflichtversicherte Person entfallende Beitragsteil in der Höhe von **9,36%** der Beitragsgrundlage durch Leistungen der pflichtversicherten Person und in der Höhe von **7,64%** der Beitragsgrundlage aus Mitteln der Pensionsversicherung zu zahlen.“

## Was ungereimt ist

Die zwei Teile in Abs 6 zählen 9,36 + 7,64 = **17,00** Prozent. Der Beitragsteil der pflichtversicherten Person ist nach Abs 2 Z 1 aber ab 1. Jänner 2027 **17,4** Prozent. Die Teile in Abs 6 sind aus dem früheren Satz von 17 Prozent gerechnet und wurden bei der Erhöhung auf 17,4 Prozent nicht mitgezogen; bei einer Beitragsgrundlage von 4 000 Euro macht das 0,4 Prozentpunkte, also 16 Euro im Monat.

Stand: Der Nationalrat hat am 10. Dezember 2026 laut Parlamentsseite einen Gesetzesbeschluss gefasst (Initiativantrag 1166/A XXVIII. GP, Ausschussbericht 815 d.B.), der in Abs 6 „9,36%“ durch „9,58%“ und „7,64%“ durch „7,82%“ ersetzt; kundgemacht ist er am 12. Dezember 2026 nicht (RIS mit Stichtag 2. Jänner 2027: weiter 9,36 und 7,64 Prozent). Der Fund ist also vom Gesetzgeber selbst bemerkt, aber im geltenden Text noch nicht behoben.

## Aussage der Materialien

ErläutRV 592 d.B. XXVIII. GP („Arbeiten im Alter“), zu Art. 1 Z 1 und 3: „Es ist daher der Beitragsteil der Versicherten nach § 51 Abs. 3 Z 2 ASVG in Höhe von 10,25% ins Verhältnis zum gesamten Beitragssatz in der Pensionsversicherung nach § 51 Abs. 1 Z 3 ASVG in Höhe von 22,8% zu setzen. Genau im selben Verhältnis soll der Beitragssatz der selbständig Erwerbstätigen reduziert werden“; die Tabelle dort rechnet „§ 24 Abs. 2 Z 1 BSVG: 17% 7,64% 9,36%“. Initiativantrag 1166/A, Begründung: „In Summe ergibt dies den aktuell von dem:der Versicherten zu tragenden Beitragsanteil zur Pensionsversicherung von 17% der Beitragsgrundlage. Allerdings wurde der auf die versicherte Person entfallende Beitragsanteil zur Pensionsversicherung mit dem BBG 2027-2028 (BGBl. I Nr. 62/2026) ab 1. Jänner 2027 auf 17,4% der Beitragsgrundlage erhöht.“ (Wortlaut der Materialien aus dem Kopf des Moduls übernommen.)

## Was das Modell tut

`BSVG.Beitrag` folgt dem Wortlaut im RIS (9,36 und 7,64 Prozent, zusammen 17,00) und stellt den Beschluss daneben: `BSVG.Beitrag.pvPerson2027` gegen `BSVG.Beitrag.pvPerson2027Beschluss`. Der Satz `BSVG.Beitrag.aufschub2027_luecke_allgemein` zeigt für jede Beitragsgrundlage den Unterschied von 0,4 Prozentpunkten, `BSVG.Beitrag.beschluss_schliesst_luecke`, dass der Beschluss die Lücke schließt. Wird der Beschluss kundgemacht, ist `BSVG.Beitrag.pvPerson2027` zu ersetzen und die Spannung aufzulösen (Issue #867). Siehe die Spannung „BSVG ab 2027 …“ auf [Spannungen](../spannungen.html).
