import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Schluss- und Übergangsbestimmungen (§§ 29 bis 34 AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 29 (`NOR12113176`), § 30
(`NOR12095949`), § 31 (`NOR12095950`), § 32 (`NOR40269388`), § 32a (`NOR12113720`), § 32b (`NOR40081016`), § 33 (`NOR40243251`), § 34
(`NOR40269389`). Die Kundmachungstage zu § 34 Abs 29, 39 und 40 sind am BGBl. gelesen: BGBl. I Nr. 42/2016 (ausgegeben am 10. Juni
2016, Durchführungsrechtsakte in Kraft am 15. Juni 2016), BGBl. I Nr. 189/2023 (31. Dezember 2023) und BGBl. I Nr. 19/2025 (30. Mai
2025). Die Übergangsbestimmungen des § 32c stehen in `AZG.Normalarbeitszeit4` (Abs 10) und sind dort verzeichnet. Die Frist des
§ 17 Abs 4 nach § 34 Abs 38 rechnet `AZG.EinsatzUndKontrolle16`.

Zitate:
* **§ 29 AZG:**
  * § 29 Abs 1: „Soweit Kollektivverträge, Arbeitsordnungen oder Betriebsvereinbarungen für die Arbeitnehmer günstigere Bestimmungen vorsehen oder in Betrieben günstigere Regelungen bestehen, als sich nach den Bestimmungen dieses Bundesgesetzes ergibt, werden diese durch die Bestimmungen dieses Bundesgesetzes nicht berührt.“
  * § 29 Abs 2: „Im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes bestehende kollektivvertragliche Vereinbarungen in Angelegenheiten, in denen nach den Bestimmungen der §§ 3 Abs. 3 und 4, § 4 Abs. 7 und 9, § 5 Abs. 1 und 3, § 7 Abs. 2 und 3, § 10 Abs. 2, § 12 Abs. 1, § 14 Abs. 2, § 15 Abs. 3, § 16 Abs. 3 und 4 und § 18 Abs. 2 bis 4 dieses Bundesgesetzes abweichende Regelungen durch Kollektivvertrag zugelassen sind, gelten als solche Regelungen, insoweit sie den vorgenannten Bestimmungen entsprechen.“
* **§ 31 AZG:**
  * § 31: „Bescheide, die auf Grund von durch dieses Bundesgesetz außer Kraft gesetzten Arbeitszeitvorschriften erlassen wurden, verlieren spätestens mit dem Ablauf von drei Monaten nach dem Inkrafttreten dieses Bundesgesetzes ihre Wirksamkeit.“
* **§ 32b AZG:**
  * § 32b: „Kollektivverträge, die sich auf die Regelungen einzelner Arbeitsbedingungen beschränken und deren Wirkungsbereich sich fachlich auf die überwiegende Anzahl der Wirtschaftszweige und räumlich auf das ganze Bundesgebiet erstreckt, gelten nicht als Kollektivverträge im Sinne des § 5 Abs. 2 und 3, § 13b Abs. 2 und 3, § 13c Abs. 3, § 14 Abs. 4, § 14a Abs. 1 und 2, § 15a Abs. 5, § 16 Abs. 3 und 4 sowie § 18 Abs. 5.“
* **§ 33 AZG:**
  * § 33 Abs 1: „Dieses Bundesgesetz tritt, soweit im folgenden nicht anderes bestimmt wird, am 5. Jänner 1970 in Kraft.“
  * § 33 Abs 2: „Die Bestimmung des § 12 Abs. 3 betreffend die ununterbrochene Wochenruhe tritt mit der gemäß § 12 Abs. 4 zu erlassenden Verordnung in Kraft.“
  * § 33 Abs 3 Satz 1: „Mit der Vollziehung dieses Bundesgesetzes sind betraut:“
  * § 33 Abs 3 Z 1: „hinsichtlich § 26 Abs. 7 und § 27 Abs. 3 die Bundesministerin bzw. der Bundesminister für Finanzen;“
  * § 33 Abs 3 Z 2: „hinsichtlich des § 15f die Bundesministerin bzw. der Bundesminister für Justiz;“
  * § 33 Abs 3 Z 3: „hinsichtlich des § 15e Abs. 2 die Bundesregierung;“
  * § 33 Abs 3 Z 4: „im Übrigen die Bundesministerin bzw. der Bundesminister für Arbeit.“
  * § 33 Abs 4: „Die Bundesministerin bzw. der Bundesminister für Arbeit ist auch mit der Vollziehung der Verordnung (EG) Nr. 561/2006 und der Verordnung (EU) Nr. 165/2014 betraut.“
* **§ 34 AZG:**
  * § 34 Abs 1: „§ 11 in der Fassung des Bundesgesetzes BGBl. Nr. 473/1992 tritt mit 1. Jänner 1993 in Kraft.“
  * § 34 Abs 2: „Die §§ 19b, 19c, 19d, 20 Abs. 1 und 32a in der Fassung des Bundesgesetzes BGBl. Nr. 833/1992 treten mit 1. Jänner 1993 in Kraft.“
  * § 34 Abs 3: „§ 19c Abs. 5a in der Fassung des Bundesgesetzes BGBl. Nr. 335/1993 tritt mit 1. Juli 1993 in Kraft.“
  * § 34 Abs 4 Satz 1: „Die §§ 3 Abs. 1, 4 Abs. 1 bis 6, 8 und 9, 4a, 4b, 4c, 5, 5a, 6 Abs. 1 und 1a, 8 Abs. 5, 9, 12 Abs. 2a und 2b, 13, 14, 15, 15a bis 15e, 16, 17 Abs. 1, 2, 5, 6 und Überschrift, 18 Abs. 1 und 2, 19 Abs. 3, 20 Abs. 1 erster Halbsatz, 25, 26, 27 Abs. 2, 28, 32a, 32b, 32c und 33 Abs. 2, in der Fassung des Bundesgesetzes BGBl. Nr. 446/1994 treten mit 1. Juli 1994 in Kraft.“
  * § 34 Abs 4 Satz 2: „Mit diesem Tag tritt auch § 19 Abs. 4 außer Kraft.“
  * § 34 Abs 4 Satz 3: „Verordnungen gemäß § 15e können bereits vor diesem Zeitpunkt erlassen werden, sie treten jedoch frühestens gemeinsam mit § 15e in Kraft.“
  * § 34 Abs 5: „§ 24 in der Fassung des Bundesgesetzes BGBl. Nr. 446/1994 tritt mit 1. Jänner 1995 in Kraft.“
  * § 34 Abs 6: „§ 4 Abs. 8 und 9 in der Fassung des Bundesgesetzes BGBl. Nr. 417/1996 tritt mit 1. Juli 1996 in Kraft.“
  * § 34 Abs 7 Satz 1: „§ 1 Abs. 2 Z 9 und 10, § 9 Abs. 2 und 3, § 20 Abs. 1, § 23, § 27 Abs. 2, § 28 Abs. 1 Z 1, 2 und 7, § 29 Abs. 2 und § 32b in der Fassung des Bundesgesetzes BGBl. I Nr. 8/1997 treten mit 1. Jänner 1997 in Kraft.“
  * § 34 Abs 7 Satz 2: „§ 19 tritt mit Ablauf des 31. Dezember 1996 außer Kraft.“
  * § 34 Abs 8 Satz 1: „§ 1 Abs. 2 Z 2, 3 und 5, § 4, § 4a, § 5, § 5a Abs. 4, § 6 Abs. 1 und 1a, § 7 Abs. 2 bis 6, § 8 Abs. 2 und 4, § 9 Abs. 1 bis 3, § 10, § 11 Abs. 1 und 5, § 12 Abs. 1, 2 und 2b, § 14, § 14a, § 15, § 16, § 17 Abs. 4, § 18 Abs. 1, § 19b Abs. 3 und 4, §§ 19c bis 19g, § 20 Abs. 1, § 20a, § 20b, § 26 Abs. 1 und 7, § 27, § 28 Abs. 1, Abs. 1a Z 3 und 10, Abs. 1b Z 1, § 32a, § 32b und § 32c, in der Fassung des Bundesgesetzes BGBl. I Nr. 46/1997, treten mit 1. Mai 1997 in Kraft.“
  * § 34 Abs 8 Satz 2: „Mit diesem Zeitpunkt treten § 28 Abs. 1a Z 11 und § 32 außer Kraft.“
  * § 34 Abs 9: „§ 9 Abs. 4 und 5, in der Fassung des Bundesgesetzes BGBl. I Nr. 46/1997, treten mit 1. Jänner 1998 in Kraft.“
  * § 34 Abs 10: „§ 9 Abs. 2, 3 und 5, § 19a, § 20 Abs. 1, § 27 Abs. 4 und § 28 Abs. 1 Z 1 bis 8, in der Fassung des Bundesgesetzes BGBl. I Nr. 88/1999 treten mit 1. Jänner 2000 in Kraft.“
  * § 34 Abs 11: „§ 1 Abs. 2 Z 5 und § 19 in der Fassung des Bundesgesetzes BGBl. I Nr. 37/2000 treten mit 1. Juli 2000 in Kraft.“
  * § 34 Abs 12: „§ 28 Abs. 1 bis 1b in der Fassung des Bundesgesetzes BGBl. I Nr. 98/2001 tritt mit 1. Jänner 2002 in Kraft.“
  * § 34 Abs 13: „§ 1 Abs. 2 Z 5 lit. b in der Fassung des Bundesgesetzes BGBl. I Nr. 162/2001 tritt mit 1. Jänner 2002 in Kraft.“
  * § 34 Abs 14: „§ 12a, § 12b, § 12c, § 12d, § 14 Abs. 3, § 19a Abs. 5 und 8, § 20 Abs. 1, § 23, § 24, § 25 Abs. 1, § 28 Abs. 1 sowie § 32c Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 122/2002 treten mit 1. August 2002 in Kraft.“
  * § 34 Abs 15: „§ 18 Abs. 1, 4 und 5, § 18a, § 18b, § 18c, § 18d, § 20 Abs. 1, § 23, § 28 Abs. 1 Z 2, 3 und 4, sowie § 32 in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2004 treten mit 1. Mai 2004 in Kraft.“
  * § 34 Abs 16: „§ 19d Abs. 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 64/2004 tritt mit 1. Juli 2004 in Kraft.“
  * § 34 Abs 17 Satz 1: „§ 18e, § 28 Abs. 1c und 2 sowie § 32 Z 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 159/2004 treten mit 1. Jänner 2005 in Kraft.“
  * § 34 Abs 17 Satz 2: „Gleichzeitig tritt § 1 Abs. 2 Z 7 außer Kraft.“
  * § 34 Abs 18: „Die §§ 13, 15d, 17 Abs. 2, 5 und 6, 17a, 17b sowie 28 Abs. 1b und 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 175/2004 treten mit 5. Mai 2005 in Kraft.“
  * § 34 Abs 19 Satz 1: „Die §§ 6 Abs. 1, 9 Abs. 2, 3 und 5 Z 3, 13 Abs. 1, 13a Abs. 1, 13b, 13c, 14, 17a Abs. 1 und 3, 17c, 18 Abs. 1, 18e, 20, 23, 28 Abs. 5, 32 Z 1 und 6, 32b und 32c Abs. 4 und 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 138/2006 treten mit 1. Juli 2006 in Kraft.“
  * § 34 Abs 19 Satz 2: „Mit diesem Zeitpunkt tritt § 13 Abs. 4 außer Kraft.“
  * § 34 Abs 20 Satz 1: „Die §§ 13 Abs. 2 und 3, 13a Abs. 2 und 3, 14a, 15 bis 15f, 16 Abs. 1, 17 Abs. 6, 24 Z 3, 28 Abs. 1a bis 4 sowie § 33 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 138/2006 treten mit 11. April 2007 in Kraft.“
  * § 34 Abs 20 Satz 2: „Mit diesem Zeitpunkt tritt § 13 Abs. 5 außer Kraft.“
  * § 34 Abs 21 Satz 1: „§ 1a, § 4, § 4a Abs. 2 und 4, § 4b Abs. 4, § 5a Abs. 4, § 6 Abs. 1a, § 7 Abs. 4, 4a, 6 und 6a, § 9 Abs. 2, § 15f Z 3, § 18 Abs. 5, § 19d Abs. 1, 2, 3a bis 3f und 8, § 19f, § 26 Abs. 8 sowie § 28 in der Fassung des Bundesgesetzes BGBl. I Nr. 61/2007 treten mit 1. Jänner 2008 in Kraft.“
  * § 34 Abs 21 Satz 2: „§ 26 Abs. 8 ist nur auf Verfallsfristen anzuwenden, die ab diesem Zeitpunkt zu laufen beginnen würden.“
  * § 34 Abs 22 Satz 1: „§ 18 Abs. 1 Z 1, § 18a samt Überschrift, § 18e, Unterabschnitt 5a, § 20, § 23, § 24, § 32 sowie § 32c Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 124/2008 treten am 16. Juli 2008 in Kraft.“
  * § 34 Abs 22 Satz 2: „§ 28 Abs. 1 Z 3, Abs. 2 und Abs. 7 tritt mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 34 Abs 23: „§ 2 Abs. 3, § 13 Abs. 1 Z 2 und 6 und Abs. 2 bis 4, § 15e Abs. 1, § 17, § 28 Abs. 3a und 4 bis 6, § 32 Z 7 und 8 sowie § 32c Abs. 7, in der Fassung des Bundesgesetzes BGBl. I Nr. 149/2009, treten mit 1. Jänner 2010 in Kraft.“
  * § 34 Abs 24: „§ 33 Abs. 3 lit. f und g sowie Abs. 4 in der Fassung des 2. Stabilitätsgesetzes 2012, BGBl. I Nr. 35/2012, tritt mit 1. Juli 2012 in Kraft; gleichzeitig tritt § 33 Abs. 3 lit. a und b außer Kraft.“
  * § 34 Abs 25: „Die §§ 11 Abs. 4 und 12a Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 3/2013 treten mit 1. Jänner 2013 in Kraft.“
  * § 34 Abs 26: „§ 27 und § 33 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2013 treten mit 1. Jänner 2014 in Kraft.“
  * § 34 Abs 27 Satz 1: „§ 26 Abs. 3, 5, 5a, 8 und 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 94/2014 tritt mit 1. Jänner 2015 in Kraft.“
  * § 34 Abs 27 Satz 2: „Mit diesem Zeitpunkt entfällt § 11 Abs. 8 bis 10.“
  * § 34 Abs 28: „§ 13 Abs. 1 Z 4 und 5 sowie § 32c Abs. 9 treten mit 2. März 2015 in Kraft.“
  * § 34 Abs 29 Satz 1: „§ 13 Abs. 1 Z 2 sowie Abs. 3, § 15e Abs. 1, § 17 Abs. 1, § 17a Abs. 1 Z 2 und Abs. 2, § 24 Z 4, § 28 Abs. 5 Z 6 und 8 sowie § 33 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 94/2014 treten am Tag des Inkrafttretens der Durchführungsrechtsakte der Kommission der Europäischen Union gemäß Art. 4 Abs. 8, 6 Abs. 5, 11 Abs. 1, 12 Abs. 7, 14, 21 Abs. 3, 22 Abs. 5, 31 Abs. 5 sowie 39 Abs. 3 der Verordnung (EU) Nr. 165/2014 in Kraft, frühestens jedoch mit 2. März 2016. Gleiches gilt für das Außerkrafttreten von § 32c Abs. 9.“
  * § 34 Abs 29 Satz 2: „Der Bundesminister für Arbeit, Soziales und Konsumentenschutz hat den Zeitpunkt des Inkrafttretens der genannten Durchführungsrechtsakte im Bundesgesetzblatt I kundzumachen.“
  * § 34 Abs 30: „§ 12, § 15 Abs. 1a, § 15d, § 19d Abs. 2a, § 20 Abs. 1, § 20b Abs. 1 und 6, § 26 Abs. 2a, § 27 Abs. 3 sowie § 28 Abs. 1 und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 152/2015 treten mit 1. Jänner 2016 in Kraft.“
  * § 34 Abs 31 Satz 1: „§ 18e Abs. 1 Z 1 und 1a, Abs. 2 Z 1 und 2 sowie Abs. 3 und 4, § 24 Z 5 und § 28 Abs. 7 Z 2 in der Fassung BGBl. I Nr. 152/2015 treten mit 18. Februar 2016 in Kraft.“
  * § 34 Abs 31 Satz 2: „Gleichzeitig tritt § 18e Abs. 5 außer Kraft.“
  * § 34 Abs 32: „§ 9 Abs. 2, § 13c Abs. 5 und 6, § 18 Abs. 1 Z 4, § 18a Abs. 2, § 18b, § 20 Abs. 1, § 23, § 28 Abs. 1 Z 3, Abs. 2 Z 1, 3 und 7, Abs. 6 und Abs. 8 sowie § 32 Z 8 und 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 114/2016 treten mit 1. Jänner 2017 in Kraft.“
  * § 34 Abs 33: „§ 19d Abs. 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2017 tritt mit 1. Juli 2017 in Kraft.“
  * § 34 Abs 34 Satz 1: „§ 17c Abs. 1 in der Fassung des Deregulierungsgesetzes 2017, BGBl. I Nr. 40/2017, tritt mit 1. Juli 2017 in Kraft.“
  * § 34 Abs 34 Satz 2: „§ 24 samt Überschrift tritt mit Ablauf des 30. Juni 2017 außer Kraft.“
  * § 34 Abs 35 Satz 1: „§ 11 Abs. 6, § 20 Abs. 2, § 28 Abs. 2 Z 6 sowie § 32c Abs. 8 und 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 126/2017 treten mit 1. August 2017 in Kraft.“
  * § 34 Abs 35 Satz 2: „Mit diesem Zeitpunkt tritt § 11 Abs. 7 außer Kraft.“
  * § 34 Abs 36: „§ 9 Abs. 5 Z 4, die Überschrift zu § 19a, § 19a Abs. 1 bis 2d, Abs. 4 erster Satz, Abs. 5 erster Satz sowie Abs. 6 bis 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 127/2017 treten mit 1. Jänner 2018 in Kraft.“
  * § 34 Abs 37 Satz 1: „§ 1 Abs. 2 Z 7 und 8, § 4 Abs. 7, § 4b Abs. 4 und 5, § 7 Abs. 1, 5 und 6, § 8 Abs. 1 und 2, § 9 Abs. 1 bis 3, § 10 Abs. 4, § 12 Abs. 2a, § 18 Abs. 2, § 19a Abs. 8, § 19b Abs. 3 Z 3 und 5, § 20a Abs. 2, § 26 Abs. 2a, § 28 Abs. 1 Z 3 und Abs. 2 Z 1 sowie § 32c Abs. 10, in der Fassung des Bundesgesetzes BGBl. I Nr. 53/2018, treten mit 1. September 2018 in Kraft.“
  * § 34 Abs 37 Satz 2: „Mit diesem Zeitpunkt entfallen auch § 7 Abs. 2, 4 und 4a sowie § 20b Abs. 6.“
  * § 34 Abs 38 Satz 1: „§ 1 Abs. 2 Z 2, § 15c, § 15d Abs. 3, § 17, § 17a Abs. 1, § 17b, § 18e Abs. 3 Z 3, § 19a Abs. 8, § 19b Abs. 3, § 19f Abs. 1 Z 1, § 20 Abs. 1, § 28 Abs. 3 Z 9, § 28 Abs. 5 Z 4, 6, 8 und 9, § 28 Abs. 7 Z 3, § 32 Z 8, sowie § 33 Abs. 3 und 4 in der Fassung BGBl. I Nr. 58/2022, treten mit 1. Juni 2022, § 13 Abs. 1 Z 2 lit. a tritt mit 1. Juli 2026 in Kraft.“
  * § 34 Abs 38 Satz 2: „Die Frist in § 17 Abs. 4 beträgt bis zum Ablauf des 30. Dezember 2024 28 Tage.“
  * § 34 Abs 39: „§ 19d Abs. 2a und 2b in der Fassung des Bundesgesetzes BGBl. I Nr. 189/2023 tritt mit dem auf die Kundmachung folgenden Tag in Kraft.“
  * § 34 Abs 40: „§ 13 Abs. 4 und § 32 Z 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 19/2025 treten mit dem der Kundmachung folgenden Tag in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: Justiz unter ‚AZG §29‘ bis ‚AZG §34‘ (je 0 Treffer), dazu in den Entscheidungstexten ‚32b AZG‘
(0 Treffer) und ‚32c Abs 10 AZG‘ (1 Treffer). VwGH und VfGH wurden für diese Paragrafen nicht abgefragt.

* **OGH 8ObA77/18h** (`ECLI:AT:OGH0002:2019:008OBA00077.18H.1216.000`, 16. Dezember 2019): Die Beschränkung der täglichen Arbeitszeit
  des dort beurteilten Kollektivvertrags ist gegenüber einer Gleitzeit nach § 4b mit bis zu zwölf Stunden günstiger und wird nach
  § 32c Abs 10 durch die Novelle 2018 ‚nicht berührt‘; sie geht einer solchen Betriebsvereinbarung vor (Module
  `AZG.Normalarbeitszeit4`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 30 Abs 1 lässt Vorschriften außer Kraft treten, ‚soweit § 32 nicht anderes bestimmt‘. Der § 32, den er meinte (Weitergelten von
  Arbeitnehmerschutzvorschriften), trat am 1. Mai 1997 außer Kraft (§ 34 Abs 8); § 32 ist heute die Bezugnahme auf Richtlinien. Der
  Verweis ist überholt, für heutige Fälle folgt daraus nichts Neues.

**Befunde:**

* Günstigere Regelungen aus Kollektivvertrag, Arbeitsordnung, Betriebsvereinbarung oder Betrieb bleiben (`azg_guenstigkeit`).
* Generalkollektivverträge zählen nicht für die Ermächtigungen, die § 32b nennt (`azg_generalkv`).

**Annahmen:**

* Günstigkeit wird für eine einzelne Zahl gerechnet: bei Höchstgrenzen ist die kleinere günstiger, bei Mindestansprüchen die größere. Ein
  Vergleich zusammengehöriger Regelungsgruppen ist nicht gerechnet.
* Der Tag einer Inkrafttretensbestimmung ist der erste Tag der Geltung.

## Nicht modelliert

* @nicht-modelliert p30/abs1/satz1: Aufhebung widersprechender Vorschriften beim Inkrafttreten (Rechtsquellenbestand von 1970).
* @nicht-modelliert p30/abs1/satz2: Einleitung der Liste.
* @nicht-modelliert p30/abs1/z1: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z2: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z3: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z4: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z5: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z6: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z7: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z8: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z9: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z10: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z11: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z12: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z13: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z14: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs1/z15: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs2/satz1: Einleitung der Liste.
* @nicht-modelliert p30/abs2/z1: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs2/z2: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs2/z3: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs2/z4: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs2/z5: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs2/z6: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs2/z7: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs2/z8: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs2/z9: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p30/abs2/z10: aufgehobene Vorschrift (Katalog).
* @nicht-modelliert p32/t1/satz1: Bezugnahme auf umgesetzte Richtlinien (Katalog).
* @nicht-modelliert p32/z1: Richtlinie (Katalog).
* @nicht-modelliert p32/z2: Richtlinie (Katalog).
* @nicht-modelliert p32/z3: Richtlinie (Katalog).
* @nicht-modelliert p32/z4: Richtlinie (Katalog).
* @nicht-modelliert p32/z5: Richtlinie (Katalog).
* @nicht-modelliert p32/z6: Richtlinie (Katalog).
* @nicht-modelliert p32/z7: Richtlinie (Katalog).
* @nicht-modelliert p32/z8: Richtlinie (Katalog).
* @nicht-modelliert p32/z9: Richtlinie (Katalog).
* @nicht-modelliert p32a/t1: Verweisungen auf andere Bundesgesetze in der jeweils geltenden Fassung.
* @nicht-modelliert p33/abs2: Die Wochenruhe des § 12 Abs 3 gilt erst mit der Verordnung nach § 12 Abs 4 (`AZG.Ruhepausen11`).
* @nicht-modelliert p33/abs3/satz1: Vollziehung.
* @nicht-modelliert p33/abs3/z1: Vollziehung.
* @nicht-modelliert p33/abs3/z2: Vollziehung.
* @nicht-modelliert p33/abs3/z3: Vollziehung.
* @nicht-modelliert p33/abs3/z4: Vollziehung.
* @nicht-modelliert p33/abs4: Vollziehung.
* @nicht-modelliert p34/abs4/satz3: Vorzeitige Erlassung von Verordnungen nach § 15e.
* @nicht-modelliert p34/abs29/satz2: Pflicht zur Kundmachung des Zeitpunkts.
* @nicht-modelliert p34/abs29/satz3: Anmerkung zur Kundmachung BGBl. I Nr. 42/2016.
* @nicht-modelliert p34/abs38/satz2: 28 Tage bis 30. Dezember 2024; gerechnet in `AZG.EinsatzUndKontrolle16` (`mitzufuehrendeTage`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29 bis 34 AZG, OGH 8ObA77/18h | `azg_guenstigkeit`, `azg_generalkv`, `azg_inkrafttreten_grenzen`, `azg_inkrafttreten_ab_21`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Uebergang29

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ## §§ 29 und 31: Weitergelten -/

/-- Richtung, in der eine Zahl für Arbeitnehmerinnen und Arbeitnehmer günstiger ist. -/
inductive Art where
  | hoechstgrenze
  | mindestanspruch
  deriving DecidableEq, Repr

/-- § 29 Abs 1: Welche Zahl gilt neben dem Gesetz? Günstigere Bestimmungen in Kollektivvertrag, Arbeitsordnung, Betriebsvereinbarung oder
    Betrieb bleiben unberührt.
    @key p29/abs1 -/
def fortgeltend (art : Art) (gesetz : Nat) (regel : Option Nat) : Nat :=
  match regel with
  | none => gesetz
  | some r =>
    match art with
    | .hoechstgrenze => min gesetz r
    | .mindestanspruch => max gesetz r

/-- § 29 Abs 2: Gilt eine bei Inkrafttreten bestehende kollektivvertragliche Vereinbarung als abweichende Regelung? Nur in Angelegenheiten,
    in denen die genannten Bestimmungen den Kollektivvertrag ermächtigen, und soweit sie ihnen entspricht.
    @key p29/abs2 -/
def altVereinbarungGilt (bestandBeiInkrafttreten ermaechtigteAngelegenheit : Bool) (entspricht : Wertung) : Wertung :=
  if !bestandBeiInkrafttreten || !ermaechtigteAngelegenheit then .nein else entspricht

/-- Ende der drei Monate nach dem Inkrafttreten am 5. Jänner 1970. -/
def altBescheidEnde : Datum := ⟨1970, 4, 5⟩

/-- § 31: Ist ein Bescheid aufgrund aufgehobener Arbeitszeitvorschriften am `tag` noch wirksam? Spätestens drei Monate nach dem
    Inkrafttreten nicht mehr; davor kann er schon früher weggefallen sein.
    @key p31/t1 -/
def altBescheidWirksam (tag : Datum) : Wertung := if Datum.lt altBescheidEnde tag then .nein else .offen

/-! ## § 32b: Generalkollektivverträge -/

/-- Die Ermächtigungen, die § 32b nennt. -/
inductive Ermaechtigung where
  | p5Abs2 | p5Abs3 | p13bAbs2 | p13bAbs3 | p13cAbs3 | p14Abs4 | p14aAbs1 | p14aAbs2 | p15aAbs5 | p16Abs3 | p16Abs4 | p18Abs5
  | andere
  deriving DecidableEq, Repr

/-- § 32b: Zählt ein Kollektivvertrag für diese Ermächtigung **nicht** als Kollektivvertrag? Ja, wenn er sich auf einzelne
    Arbeitsbedingungen beschränkt, für die überwiegende Zahl der Wirtschaftszweige und das ganze Bundesgebiet gilt und die Ermächtigung
    genannt ist.
    @key p32b/t1 -/
def zaehltNicht (einzelneBedingungen ueberwiegendeZweige bundesweit : Bool) (e : Ermaechtigung) : Bool :=
  einzelneBedingungen && ueberwiegendeZweige && bundesweit && e != .andere

/-! ## §§ 33 und 34: Inkrafttreten -/

/-- § 33 Abs 1: Das Gesetz gilt seit 5. Jänner 1970, soweit nichts anderes bestimmt ist.
    @key p33/abs1 -/
def stammfassungAb : Datum := ⟨1970, 1, 5⟩

/-- § 34: erster Tag der Geltung je Absatz (bei mehreren Sätzen der des ersten; Außerkrafttretensvorschriften in `ausserKraft`).
    @key p34/abs1
    @key p34/abs2
    @key p34/abs3
    @key p34/abs4/satz1
    @key p34/abs5
    @key p34/abs6
    @key p34/abs7/satz1
    @key p34/abs8/satz1
    @key p34/abs9
    @key p34/abs10
    @key p34/abs11
    @key p34/abs12
    @key p34/abs13
    @key p34/abs14
    @key p34/abs15
    @key p34/abs16
    @key p34/abs17/satz1
    @key p34/abs18
    @key p34/abs19/satz1
    @key p34/abs20/satz1
    @key p34/abs21/satz1
    @key p34/abs22/satz1
    @key p34/abs23
    @key p34/abs24
    @key p34/abs25
    @key p34/abs26
    @key p34/abs27/satz1
    @key p34/abs28
    @key p34/abs29/satz1
    @key p34/abs30
    @key p34/abs31/satz1
    @key p34/abs32
    @key p34/abs33
    @key p34/abs34/satz1
    @key p34/abs35/satz1
    @key p34/abs36
    @key p34/abs37/satz1
    @key p34/abs38/satz1
    @key p34/abs39
    @key p34/abs40 -/
def inkraft : Nat → Option Datum
  | 1 | 2 => some ⟨1993, 1, 1⟩
  | 3 => some ⟨1993, 7, 1⟩
  | 4 => some ⟨1994, 7, 1⟩
  | 5 => some ⟨1995, 1, 1⟩
  | 6 => some ⟨1996, 7, 1⟩
  | 7 => some ⟨1997, 1, 1⟩
  | 8 => some ⟨1997, 5, 1⟩
  | 9 => some ⟨1998, 1, 1⟩
  | 10 => some ⟨2000, 1, 1⟩
  | 11 => some ⟨2000, 7, 1⟩
  | 12 | 13 => some ⟨2002, 1, 1⟩
  | 14 => some ⟨2002, 8, 1⟩
  | 15 => some ⟨2004, 5, 1⟩
  | 16 => some ⟨2004, 7, 1⟩
  | 17 => some ⟨2005, 1, 1⟩
  | 18 => some ⟨2005, 5, 5⟩
  | 19 => some ⟨2006, 7, 1⟩
  | 20 => some ⟨2007, 4, 11⟩
  | 21 => some ⟨2008, 1, 1⟩
  | 22 => some ⟨2008, 7, 16⟩
  | 23 => some ⟨2010, 1, 1⟩
  | 24 => some ⟨2012, 7, 1⟩
  | 25 => some ⟨2013, 1, 1⟩
  | 26 => some ⟨2014, 1, 1⟩
  | 27 => some ⟨2015, 1, 1⟩
  | 28 => some ⟨2015, 3, 2⟩
  | 29 => some ⟨2016, 6, 15⟩
  | 30 => some ⟨2016, 1, 1⟩
  | 31 => some ⟨2016, 2, 18⟩
  | 32 => some ⟨2017, 1, 1⟩
  | 33 | 34 => some ⟨2017, 7, 1⟩
  | 35 => some ⟨2017, 8, 1⟩
  | 36 => some ⟨2018, 1, 1⟩
  | 37 => some ⟨2018, 9, 1⟩
  | 38 => some ⟨2022, 6, 1⟩
  | 39 => some ⟨2024, 1, 1⟩
  | 40 => some ⟨2025, 5, 31⟩
  | _ => none

/-- § 34 Abs 22 Satz 2: § 28 Abs 1 Z 3, Abs 2 und 7 am Tag nach der Kundmachung (BGBl. I Nr. 124/2008 vom 11. August 2008).
    @key p34/abs22/satz2 -/
def abs22Satz2Ab : Datum := ⟨2008, 8, 12⟩

/-- § 34 Abs 38 Satz 1 zweiter Halbsatz: § 13 Abs 1 Z 2 lit a. -/
def abs38LitaAb : Datum := ⟨2026, 7, 1⟩

/-- Vorschriften, die mit einem Absatz außer Kraft traten: erster Tag, an dem sie nicht mehr galten. -/
def ausserKraft : Nat → Option Datum
  | 4 => some ⟨1994, 7, 1⟩
  | 7 => some ⟨1997, 1, 1⟩
  | 8 => some ⟨1997, 5, 1⟩
  | 17 => some ⟨2005, 1, 1⟩
  | 19 => some ⟨2006, 7, 1⟩
  | 20 => some ⟨2007, 4, 11⟩
  | 24 => some ⟨2012, 7, 1⟩
  | 27 => some ⟨2015, 1, 1⟩
  | 29 => some ⟨2016, 6, 15⟩
  | 31 => some ⟨2016, 2, 18⟩
  | 34 => some ⟨2017, 7, 1⟩
  | 35 => some ⟨2017, 8, 1⟩
  | 37 => some ⟨2018, 9, 1⟩
  | _ => none

/-- § 34 Abs 21 Satz 2: § 26 Abs 8 (Hemmung, heute Abs 9) gilt nur für Verfallsfristen, die ab dem 1. Jänner 2008 zu laufen beginnen.
    @key p34/abs21/satz2 -/
def hemmungUebergang (fristBeginn : Datum) : Bool := Datum.le ⟨2008, 1, 1⟩ fristBeginn

/-- Außerkrafttretenssätze des § 34 (§ 19 Abs 4, § 19, § 28 Abs 1a Z 11 und § 32, § 1 Abs 2 Z 7, §§ 13 Abs 4 und 5, § 11 Abs 8 bis 10,
    § 32c Abs 9 nach Abs 29, § 18e Abs 5, § 24, § 11 Abs 7, § 7 Abs 2, 4, 4a und § 20b Abs 6) stehen in `ausserKraft`.
    @key p34/abs4/satz2
    @key p34/abs7/satz2
    @key p34/abs8/satz2
    @key p34/abs17/satz2
    @key p34/abs19/satz2
    @key p34/abs20/satz2
    @key p34/abs27/satz2
    @key p34/abs31/satz2
    @key p34/abs34/satz2
    @key p34/abs35/satz2
    @key p34/abs37/satz2 -/
def schonAusserKraft (abs : Nat) (tag : Datum) : Bool :=
  match ausserKraft abs with
  | none => false
  | some d => Datum.le d tag

/-! ## Sätze -/

/-- Günstigere Zahl je nach Richtung; alte Vereinbarung nur soweit sie entspricht; alte Bescheide nach drei Monaten weg. -/
theorem azg_guenstigkeit :
    fortgeltend .hoechstgrenze 600 (some 480) = 480 ∧ fortgeltend .hoechstgrenze 600 (some 720) = 600 ∧
    fortgeltend .mindestanspruch 660 (some 720) = 720 ∧ fortgeltend .mindestanspruch 660 (some 600) = 660 ∧
    fortgeltend .hoechstgrenze 600 none = 600 ∧
    altVereinbarungGilt true true .ja = .ja ∧ altVereinbarungGilt true true .offen = .offen ∧
    altVereinbarungGilt false true .ja = .nein ∧ altVereinbarungGilt true false .ja = .nein ∧
    altBescheidWirksam ⟨1970, 4, 5⟩ = .offen ∧ altBescheidWirksam ⟨1970, 4, 6⟩ = .nein := by decide +kernel

/-- Generalkollektivvertrag nur bei allen drei Merkmalen und genannter Ermächtigung. -/
theorem azg_generalkv :
    zaehltNicht true true true .p5Abs2 = true ∧ zaehltNicht true true true .p18Abs5 = true ∧
    zaehltNicht true true true .andere = false ∧ zaehltNicht false true true .p5Abs2 = false ∧
    zaehltNicht true false true .p5Abs2 = false ∧ zaehltNicht true true false .p5Abs2 = false := by decide

/-- Inkrafttretenstage an den Grenzen. -/
theorem azg_inkrafttreten_grenzen :
    inkraft 1 = some ⟨1993, 1, 1⟩ ∧ inkraft 2 = some ⟨1993, 1, 1⟩ ∧ inkraft 3 = some ⟨1993, 7, 1⟩ ∧ inkraft 4 = some ⟨1994, 7, 1⟩ ∧
    inkraft 5 = some ⟨1995, 1, 1⟩ ∧ inkraft 6 = some ⟨1996, 7, 1⟩ ∧ inkraft 7 = some ⟨1997, 1, 1⟩ ∧ inkraft 8 = some ⟨1997, 5, 1⟩ ∧
    inkraft 9 = some ⟨1998, 1, 1⟩ ∧ inkraft 10 = some ⟨2000, 1, 1⟩ ∧ inkraft 11 = some ⟨2000, 7, 1⟩ ∧ inkraft 12 = some ⟨2002, 1, 1⟩ ∧
    inkraft 13 = some ⟨2002, 1, 1⟩ ∧ inkraft 14 = some ⟨2002, 8, 1⟩ ∧ inkraft 15 = some ⟨2004, 5, 1⟩ ∧ inkraft 16 = some ⟨2004, 7, 1⟩ ∧
    inkraft 17 = some ⟨2005, 1, 1⟩ ∧ inkraft 18 = some ⟨2005, 5, 5⟩ ∧ inkraft 19 = some ⟨2006, 7, 1⟩ ∧ inkraft 20 = some ⟨2007, 4, 11⟩ ∧
    stammfassungAb = ⟨1970, 1, 5⟩ := by decide +kernel

/-- Inkrafttretenstage ab Abs 21. -/
theorem azg_inkrafttreten_ab_21 :
    inkraft 21 = some ⟨2008, 1, 1⟩ ∧ inkraft 22 = some ⟨2008, 7, 16⟩ ∧ inkraft 23 = some ⟨2010, 1, 1⟩ ∧ inkraft 24 = some ⟨2012, 7, 1⟩ ∧
    inkraft 25 = some ⟨2013, 1, 1⟩ ∧ inkraft 26 = some ⟨2014, 1, 1⟩ ∧ inkraft 27 = some ⟨2015, 1, 1⟩ ∧ inkraft 28 = some ⟨2015, 3, 2⟩ ∧
    inkraft 29 = some ⟨2016, 6, 15⟩ ∧ inkraft 30 = some ⟨2016, 1, 1⟩ ∧ inkraft 31 = some ⟨2016, 2, 18⟩ ∧ inkraft 32 = some ⟨2017, 1, 1⟩ ∧
    inkraft 33 = some ⟨2017, 7, 1⟩ ∧ inkraft 34 = some ⟨2017, 7, 1⟩ ∧ inkraft 35 = some ⟨2017, 8, 1⟩ ∧ inkraft 36 = some ⟨2018, 1, 1⟩ ∧
    inkraft 37 = some ⟨2018, 9, 1⟩ ∧ inkraft 38 = some ⟨2022, 6, 1⟩ ∧ inkraft 39 = some ⟨2024, 1, 1⟩ ∧ inkraft 40 = some ⟨2025, 5, 31⟩ ∧
    inkraft 41 = none ∧ inkraft 0 = none ∧ abs22Satz2Ab = ⟨2008, 8, 12⟩ ∧
    abs38LitaAb = ⟨2026, 7, 1⟩ := by decide +kernel

/-- Außerkrafttreten: ab dem Tag nicht mehr. -/
theorem azg_ausserkraft_grenzen :
    schonAusserKraft 4 ⟨1994, 6, 30⟩ = false ∧ schonAusserKraft 4 ⟨1994, 7, 1⟩ = true ∧ schonAusserKraft 7 ⟨1996, 12, 31⟩ = false ∧
    schonAusserKraft 7 ⟨1997, 1, 1⟩ = true ∧ schonAusserKraft 8 ⟨1997, 5, 1⟩ = true ∧ schonAusserKraft 17 ⟨2005, 1, 1⟩ = true ∧
    schonAusserKraft 19 ⟨2006, 7, 1⟩ = true ∧ schonAusserKraft 20 ⟨2007, 4, 11⟩ = true ∧ schonAusserKraft 24 ⟨2012, 7, 1⟩ = true ∧
    schonAusserKraft 27 ⟨2015, 1, 1⟩ = true ∧ schonAusserKraft 29 ⟨2016, 6, 15⟩ = true ∧ schonAusserKraft 29 ⟨2016, 6, 14⟩ = false ∧
    schonAusserKraft 31 ⟨2016, 2, 18⟩ = true ∧ schonAusserKraft 34 ⟨2017, 6, 30⟩ = false ∧
    schonAusserKraft 34 ⟨2017, 7, 1⟩ = true ∧ schonAusserKraft 35 ⟨2017, 8, 1⟩ = true ∧ schonAusserKraft 37 ⟨2018, 9, 1⟩ = true ∧
    schonAusserKraft 8 ⟨1997, 4, 30⟩ = false ∧ schonAusserKraft 17 ⟨2004, 12, 31⟩ = false ∧
    schonAusserKraft 19 ⟨2006, 6, 30⟩ = false ∧ schonAusserKraft 20 ⟨2007, 4, 10⟩ = false ∧ schonAusserKraft 24 ⟨2012, 6, 30⟩ = false ∧
    schonAusserKraft 27 ⟨2014, 12, 31⟩ = false ∧ schonAusserKraft 31 ⟨2016, 2, 17⟩ = false ∧ schonAusserKraft 35 ⟨2017, 7, 31⟩ = false ∧
    schonAusserKraft 37 ⟨2018, 8, 31⟩ = false ∧ schonAusserKraft 1 ⟨2026, 1, 1⟩ = false ∧ hemmungUebergang ⟨2008, 1, 1⟩ = true ∧ hemmungUebergang ⟨2007, 12, 31⟩ = false := by
  decide +kernel

end AustrianLawLean.AZG.Uebergang29
