import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Datum

/-!
# Inkrafttreten und Übergangsbestimmungen des AlVG (§ 79 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (Gesetzesnummer `10008407`): Art. 7 § 79 (`NOR40280226`).

Zitate:
* **Art. 7 § 79 AlVG:**
  * Art 7 § 79 Abs 1: „§ 14 Abs. 7, § 18 Abs. 8, § 31a Abs. 10 bis 12, § 40a erster Satz und § 60 Abs. 2 lit. b in der Fassung des Bundesgesetzes BGBl. Nr. 833/1992 treten mit 1. Jänner 1993 in Kraft.“
  * Art 7 § 79 Abs 2: „§ 35 in der Fassung des Bundesgesetzes BGBl. Nr. 18/1993 tritt mit 1. Jänner 1993 in Kraft.“
  * Art 7 § 79 Abs 3 Satz 1: „§ 48 Abs. 1 in der Fassung des Bundesgesetzes BGBl. Nr. 257/1993 tritt mit 1. Juli 1993 in Kraft.“
  * Art 7 § 79 Abs 3 Satz 2: „Auf zu diesem Zeitpunkt anhängige Verfahren ist er jedoch noch nicht anzuwenden.“
  * Art 7 § 79 Abs 4 Satz 1: „Der mit Bundesgesetz BGBl. Nr. 799/1993 eingefügte § 66a tritt mit 1. Jänner 1994 in Kraft.“
  * Art 7 § 79 Abs 4 Satz 2: „Verordnungen auf G rund dieses Bundesgesetzes können bereits von dem seiner Kundmachung folgenden Tag an erlassen werden; sie dürfen jedoch erst mit 1. Jänner 1994 in Kraft treten.“
  * Art 7 § 79 Abs 5: „§ 9 Abs. 1, § 10 Abs. 1, § 18 Abs. 5 und 6, § 25 Abs. 2 bis 7, § 36 Abs. 3 lit. B sublit. b, c und e sowie § 76 Abs. 3 in der Fassung des Bundesgesetzes BGBl. Nr. 502/1993 treten mit 1. August 1993 in Kraft.“
  * Art 7 § 79 Abs 6: „Verordnungen auf Grund des Bundesgesetzes BGBl. Nr. 502/1993 können bereits von dem seiner Kundmachung folgenden Tag an erlassen werden; sie dürfen jedoch erst mit dem im Abs. 5 bezeichneten Zeitpunkt in Kraft treten.“
  * Art 7 § 79 Abs 7 Satz 1: „§ 12 Abs. 3 lit. g und h, Abs. 4, Abs. 6 lit. c, § 12 Abs. 9 bis 11, § 16 Abs. 1 lit. a, § 20 Abs. 4 erster Satz, § 21 Abs. 3, Abs. 4 Z 1 lit. a und b, § 25 Abs. 1 letzter Satz, § 26 Abs. 3 lit. e, Abs. 4 lit. d, § 27 Abs. 1 bis 4, § 32, § 32a und § 36 Abs. 3 lit. A sublit. f und lit. B sublit. d erster Satz in der Fassung des Bundesgesetzes BGBl. Nr. 817/1993 treten mit 1. Jänner 1994 in Kraft.“
  * Art 7 § 79 Abs 7 Satz 2: „Die Änderung der Höhe des Familienzuschlages im § 20 Abs. 4 erster Satz und der Lohnklasse im § 21 Abs. 3 gilt für alle Neuansprüche, die ab 1. Jänner 1994 geltend gemacht werden.“
  * Art 7 § 79 Abs 7 Satz 3: „Für die übrigen Fälle ist der Familienzuschlag von 22,60 S täglich und die Lohnklassentabelle gemäß § 21 Abs. 3 in der Fassung der Bundesgesetze BGBl. Nr. 364/1989 und 412/1990 sowie der Verordnungen BGBl. Nr. 717/1990, 594/1991 und 753/1992 weiter anzuwenden.“
  * Art 7 § 79 Abs 8: „§ 1 Abs. 1 und 2 in der Fassung des Bundesgesetzes BGBl. Nr. 817/1993 tritt mit 1. Jänner 1995 in Kraft.“
  * Art 7 § 79 Abs 9: „§§ 60, 64, 64a sowie 65 in der Fassung des Bundesgesetzes BGBl. Nr. 25/1994 treten mit 1. Jänner 1994 in Kraft.“
  * Art 7 § 79 Abs 10 Satz 1: „Die §§ 8 Abs. 2 und 3, 9 Abs. 1 und 5, 10 Abs. 1 und 2, 12 Abs. 4 und 10, 14 Abs. 1 Z 2 … , 15 Abs. 1 Z 1 lit. b, 16 Abs. 3, 18 Abs. 6 und 8 lit. d, 21 Abs. 6, 25 Abs. 4, 6 und 7, 32a Abs. 1 und 2, 36 Abs. 2 und 3, 40a, 41 Abs. 5, 42 Abs. 4, 44 Abs. 1 Z 1 und Abs. 2, 45, 46, 47 Abs. 2, 48 Abs. 1 und 2, 49 Abs. 1 und 2, 50, 51 Abs. 2 und 3 … , 53 Abs. 1, 55 Abs. 1, 56, 57, 67, 69, 72 Abs. 1 und 76 in der Fassung des Bundesgesetzes BGBl. Nr. 314/1994 treten mit 1. Juli 1994 in Kraft.“
  * Art 7 § 79 Abs 14: „§ 40 Abs. 2 in der Fassung des Bundesgesetzes BGBl. Nr. 450/1994 tritt mit 1. Juli 1994 in Kraft und ist auf Neuansprüche ab 1. Juli 1994 anzuwenden.“
  * Art 7 § 79 Abs 15: „§ 51 Abs. 1 in der Fassung des Bundesgesetzes BGBl. Nr. 450/1994 tritt mit 1. Juli 1994 in Kraft.“
  * Art 7 § 79 Abs 16: „§ 66a Abs. 5 in der Fassung des Bundesgesetzes BGBl. Nr. 314/1994 tritt mit 1. Jänner 1995 in Kraft.“
  * Art 7 § 79 Abs 17: „§ 18 Abs. 7 und 9 in der Fassung des Bundesgesetzes BGBl. Nr. 133/1995 treten mit dem auf die Kundmachung folgenden Tag in Kraft.“
  * Art 7 § 79 Abs 18: „§ 1, § 3 Abs. 3, § 6 Abs. 1, § 16 Abs. 3, § 17 Abs. 1, § 21 Abs. 4, § 25 Abs. 1, § 42 Abs. 1 und § 46 Abs. 5 in der Fassung des Bundesgesetzes BGBl. Nr. 297/1995 treten mit 1. Mai 1995 in Kraft.“
  * Art 7 § 79 Abs 19 Satz 1: „§ 12, § 14 Abs. 2, § 20 Abs. 2 und 5, § 21 Abs. 3, § 26 Abs. 3 und 4, § 36, § 36a, § 36b, § 36c und § 39 Abs. 3 und 5 … in der Fassung des Bundesgesetzes BGBl. Nr. 297/1995 treten mit 1. Mai 1995 in Kraft und gelten für Ansprüche, deren Anfallstag nach dem 30. April 1995 liegt; wobei § 14 Abs. 2 im Zusammenhang mit § 26 erst auf Fälle anzuwenden ist, deren Anfallstag nach dem 31. Dezember 1995 liegt.“
  * Art 7 § 79 Abs 19 Satz 2: „Für die übrigen Fälle gelten diese Bestimmungen weiterhin in der Fassung des Bundesgesetzes BGBl. Nr. 133/1995 und der Verordnung BGBl. Nr. 977/1994.“
  * Art 7 § 79 Abs 19 Satz 3: „§ 12, § 26 Abs. 3 und 4, § 36, § 36a, § 36b und § 36c sind jedoch ab 1. Jänner 1996 auf alle Fälle anzuwenden.“
  * Art 7 § 79 Abs 20 Satz 1: „§ 26 Abs. 2, § 27, § 31a, § 31b und § 32 treten mit 1. Jänner 1996 in Kraft und gelten für Ansprüche, deren Anfallstag nach dem 31. Dezember 1995 liegt.“
  * Art 7 § 79 Abs 20 Satz 2: „Für die übrigen Fälle gelten diese Bestimmungen weiterhin in der Fassung des Bundesgesetzes BGBl. Nr. 133/1995.“
  * Art 7 § 79 Abs 21: „Verordnungen auf Grund dieses Bundesgesetzes in der Fassung des Bundesgesetzes BGBl. Nr. 297/1995 können bereits von dem seiner Kundmachung folgenden Tag an erlassen werden; sie dürfen jedoch erst mit Inkrafttreten der jeweiligen Gesetzesbestimmungen in Kraft treten.“
  * Art 7 § 79 Abs 22: „§ 21 Abs. 4 Z 1 lit. a und b in der Fassung des Bundesgesetzes BGBl. Nr. 153/1996 tritt mit 1. Jänner 1996 in Kraft.“
  * Art 7 § 79 Abs 23: „§ 36 Abs. 3 lit. B, § 71 und § 72 Abs. 1 in der Fassung des Bundesgesetzes BGBl. Nr. 153/1996 treten mit 1. April 1996 in Kraft.“
  * Art 7 § 79 Abs 24: „§ 26 Abs. 1 Z 2 und Z 3 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 tritt mit 1. Jänner 1996 in Kraft.“
  * Art 7 § 79 Abs 25 Satz 1: „§ 7 Abs. 1 bis 3 Z 1 und Abs. 5, § 10 Abs. 1, § 12 Abs. 3 bis 6, § 15, § 18 Abs. 5, § 19 Abs. 1, § 20 Abs. 5, § 23, § 25 Abs. 2, § 26 Abs. 3 lit. e, § 33 Abs. 4, § 36a Abs. 2, § 37, § 39, § 40a, § 43a, § 44 Abs. 1 Z 1, § 49 Abs. 2 und § 50 Abs. 1 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 treten mit 1. Mai 1996 in Kraft.“
  * Art 7 § 79 Abs 25 Satz 2: „§ 23 ist auf alle Fälle der Bevorschussung von Leistungen aus der Pensionsversicherung anzuwenden, die nach dem 30. April 1996 beim Pensionsversicherungsträger beantragt werden.“
  * Art 7 § 79 Abs 26: „§ 26 Abs. 1 Z 1 und Abs. 3, § 26a Abs. 1 Z 3 lit. a, § 27, § 28, § 31, § 31a und § 31b in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 treten mit 1. Juli 1996 in Kraft und gelten für Geburten nach dem 30. Juni 1996. Für die übrigen Fälle gelten diese Bestimmungen weiterhin in der Fassung des Bundesgesetzes BGBl. Nr. 297/1995.“
  * Art 7 § 79 Abs 27 Satz 1: „§ 36 Abs. 1 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 tritt mit 1. Mai 1996 in Kraft und mit 31. Dezember 1997 außer Kraft.“
  * Art 7 § 79 Abs 27 Satz 2: „Damit treten die früheren Bestimmungen wieder in Kraft.“
  * Art 7 § 79 Abs 28: „§ 7 Abs. 3 Z 2 und Abs. 4, § 20 Abs. 2 und § 36 Abs. 6 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 treten mit 1. Mai 1996 in Kraft und gelten für Ansprüche, deren Anfallstag nach dem 30. April 1996 liegt.“
  * Art 7 § 79 Abs 29 Satz 1: „§ 21 Abs. 1 und 2 und § 46 Abs. 4 in der Fassung des Bundesgesetzes BGBl. Nr. 201/1996 treten mit 1. Juli 1996 in Kraft.“
  * Art 7 § 79 Abs 31: „§ 21 Abs. 10 tritt mit Ablauf des 30. April 1996 außer Kraft.“
  * Art 7 § 79 Abs 32: „§ 36 Abs. 3 lit. B sublit. c in der Fassung des Bundesgesetzes BGBl. Nr. 411/1996 tritt mit 1. April 1996 in Kraft.“
  * Art 7 § 79 Abs 33: „§ 12 Abs. 3 lit. g, § 21 Abs. 1, § 25 Abs. 2, § 36 Abs. 3 lit. A und 6, § 42 Abs. 1, § 43, § 49 Abs. 2 und § 81 Abs. 2 in der Fassung des Bundesgesetzes BGBl. Nr. 411/1996 treten mit 1. Mai 1996 in Kraft.“
  * Art 7 § 79 Abs 34: „§ 36a Abs. 3 und 5 und § 36b Abs. 2 in der Fassung des Bundesgesetzes BGBl. Nr. 411/1996 treten mit 1. August 1996 in Kraft.“
  * Art 7 § 79 Abs 35: „§ 36a Abs. 2 in der Fassung des Bundesgesetzes BGBl. Nr. 417/1996 tritt mit 1. Juli 1996 in Kraft.“
  * Art 7 § 79 Abs 36: „§ 1 Abs. 2 lit. e in der Fassung des Bundesgesetzes BGBl. Nr. 600/1996 tritt mit 1. Jänner 1997 in Kraft.“
  * Art 7 § 79 Abs 37: „§ 81 Abs. 3 in der Fassung des Bundesgesetzes BGBl. Nr. 600/1996 tritt mit 1. Mai 1995 in Kraft.“
  * Art 7 § 79 Abs 38: „§ 51 Abs. 4 in der Fassung des Bundesgesetzes BGBl. Nr. 764/1996 tritt mit 1. Jänner 1997 in Kraft.“
  * Art 7 § 79 Abs 39 Satz 1: „Die §§ 6, 12 Abs. 7, 14 Abs. 7 bis 9, 15 Abs. 1, 16 Abs. 1, 18 Abs. 8, 19 Abs. 3, 20 Abs. 2, 23, 25 Abs. 8, 33 Abs. 1 und 4, 34 Abs. 4, 36 Abs. 6, 36a Abs. 1, 36c Abs. 6, 39, 41, 44, 47 Abs. 1, 51, 54 und 58 in der Fassung des Bundesgesetzes BGBl. I Nr. 47/1997 treten mit 1. Juli 1997 in Kraft.“
  * Art 7 § 79 Abs 39 Satz 2: „Für Ansprüche auf Grund von Geburten vor dem 1. Juli 1997 ist dieses Bundesgesetz weiterhin in der am 30. Juni 1997 geltenden Fassung anzuwenden.“
  * Art 7 § 79 Abs 39 Satz 3: „Bei Mehrlingsgeburten ist § 20 Abs. 5 für Zeiträume nach dem 31. Dezember 1997 jedoch nicht mehr anzuwenden.“
  * Art 7 § 79 Abs 39 Satz 4: „§ 31a Abs. 1 in der am 30. Juni 1997 geltenden Fassung ist mit der Maßgabe anzuwenden, daß an die Stelle des Ausdruckes … Anwartschaft … der Ausdruck … Voraussetzungen … tritt.“
  * Art 7 § 79 Abs 39 Satz 5: „§ 26 Abs. 3 lit. e in der am 30. Juni 1997 geltenden Fassung ist auf nach dem 31. Dezember 1997 liegende Zeiträume nicht mehr anzuwenden.“
  * Art 7 § 79 Abs 39 Satz 6: „Statt dessen sind § 2 Abs. 3 bis 5 und § 45 Abs. 3 KGG in der Fassung des Bundesgesetzes BGBl. I Nr. 6/1998 mit der Maßgabe anzuwenden, daß an die Stelle des Karenzgeldes das Karenzurlaubsgeld tritt.“
  * Art 7 § 79 Abs 39 Satz 7: „§ 43 Abs. 2 KGG in der Fassung des Bundesgesetzes BGBl. I Nr. 6/1998 ist mit der Maßgabe anzuwenden, daß an die Stelle des Karenzgeldes das Karenzurlaubsgeld tritt und der Antrag auch bei der zuständigen regionalen Geschäftsstelle des Arbeitsmarktservice gestellt werden kann.“
  * Art 7 § 79 Abs 40 Satz 1: „§ 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 78/1997 tritt mit 1. Jänner 1998 in Kraft und gilt für Zuerkennungen ab 1. Jänner 1998. Für die übrigen Fälle ist diese Bestimmung weiterhin in der am 31. Dezember 1997 geltenden Fassung anzuwenden.“
  * Art 7 § 79 Abs 40 Satz 2: „Die §§ 33 Abs. 2 und 34 in der Fassung des Bundesgesetzes BGBl. I Nr. 78/1997 treten mit 1. April 1998 in Kraft und gelten für Fälle, deren Arbeitslosengeld- oder Karenz(urlaubs)geldanspruch frühestens mit Ablauf des 31. März 1998 erschöpft war.“
  * Art 7 § 79 Abs 40 Satz 3: „Für die übrigen Fälle sind diese Bestimmungen weiterhin in der am 31. März 1998 geltenden Fassung anzuwenden.“
  * Art 7 § 79 Abs 40 Satz 4: „§ 51 Abs. 4 in der Fassung des Bundesgesetzes BGBl. Nr. 764/1996 tritt mit 1. Juli 1997 in Kraft.“
  * Art 7 § 79 Abs 41: „§ 1 Abs. 1, 2 und 4, § 6 Abs. 1, § 12 Abs. 3 und 6, § 14 Abs. 8, § 15 Abs. 1 Z 1 lit. f und Abs. 2 Z 1, § 20 Abs. 2, § 21 Abs. 1 und 2, § 26, § 27, § 28, § 36 Abs. 1 und Abs. 3 lit. A, § 40a, § 41 Abs. 1, § 44 Abs. 1, § 46 Abs. 1 und 4 sowie § 50 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 139/1997 treten mit 1. Jänner 1998 in Kraft.“
  * Art 7 § 79 Abs 42 Satz 1: „Die §§ 12 Abs. 7, 16 Abs. 1 und 2, 18 Abs. 5, 28, 33 Abs. 5, 36 Abs. 3 lit. A und Abs. 6, 36a Abs. 1 und Abs. 5, 43a und 57 in der Fassung des Bundesgesetzes BGBl. I Nr. 6/1998 treten mit 1. Jänner 1998 in Kraft.“
  * Art 7 § 79 Abs 42 Satz 2: „§ 12 Abs. 3 lit. g und § 21a in der Fassung des Bundesgesetzes BGBl. I Nr. 6/1998 treten mit 1. Jänner 1998 in Kraft und sind auf Zeiträume nach dem 31. Dezember 1997 anzuwenden.“
  * Art 7 § 79 Abs 42 Satz 3: „§ 36 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 6/1998 tritt mit 1. Jänner 1998 in Kraft und gilt für die Auszahlung von Notstandshilfe für Zeiträume nach dem 31. Dezember 1997.“
  * Art 7 § 79 Abs 43: „§ 18 Abs. 7 und Abs. 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 126/1997 tritt mit 1. Jänner 1998 in Kraft.“
  * Art 7 § 79 Abs 44: „Die §§ 14 Abs. 4 lit. b, 15 Abs. 1 Z 1 lit. e und 16 Abs. 1 lit. h in der Fassung des Bundesgesetzes BGBl. I Nr. 30/1998 treten mit 1. Jänner 1998 in Kraft.“
  * Art 7 § 79 Abs 45: „§ 18 Abs. 10 in der Fassung des Bundesgesetzes BGBl. I Nr. 148/1998 tritt mit 1. August 1998 in Kraft.“
  * Art 7 § 79 Abs 46: „§ 1 Abs. 1, § 12, § 15, § 16 Abs. 1, § 18 Abs. 7, 8 und 9, § 19 Abs. 1, § 21 Abs. 1 und 10, § 23, § 25 Abs. 1, § 26 Abs. 4, § 33 Abs. 4, § 36a, § 36b und § 37 in der Fassung des Bundesgesetzes BGBl. I Nr. 148/1998 treten mit 1. Oktober 1998 in Kraft.“
  * Art 7 § 79 Abs 47 Satz 1: „§ 34 in der Fassung des Bundesgesetzes BGBl. I Nr. 167/1998 tritt mit 1. April 1998 in Kraft und gilt bei erstmaliger Zuerkennung von Notstandshilfe nach Erschöpfung des Anspruches auf Arbeitslosengeld, Karenz(urlaubs)geld oder Notstandshilfe gemäß § 34 Abs. 4 in der Fassung vor dem 1. April 1998. § 33 Abs. 2 lit. a in der Fassung vor dem 1. April 1998 ist in diesen Fällen nicht anzuwenden.“
  * Art 7 § 79 Abs 47 Satz 2: „Wurde die Gewährung von Notstandshilfe auf Grund des Abs. 40 versagt, hat auf Antrag eine neuerliche Beurteilung zu erfolgen.“
  * Art 7 § 79 Abs 48: „§ 18 und § 27 in der Fassung des Bundesgesetzes BGBl. I Nr. 15/2000 treten mit 1. Jänner 2000 in Kraft.“
  * Art 7 § 79 Abs 49: „§ 39 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 153/1999 tritt mit 1. Jänner 1999 in Kraft.“
  * Art 7 § 79 Abs 50: „Die §§ 18 Abs. 8 Z 2, 33 Abs. 5 und 39 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 153/1999 treten mit 1. Jänner 2000 in Kraft und gelten für Ansprüche auf Grund von Geburten nach dem 31. Dezember 1999.“
  * Art 7 § 79 Abs 51: „§ 1 Abs. 1 lit. j, § 25 und § 56 in der Fassung des Bundesgesetzes BGBl. I Nr. 179/1999 treten mit 1. Juli 1999 in Kraft.“
  * Art 7 § 79 Abs 52: „§ 7 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 179/1999 tritt mit 1. August 1999 in Kraft und gilt für Geltendmachungen nach dem 31. Juli 1999.“
  * Art 7 § 79 Abs 53: „§ 6, § 21 Abs. 1 und 8, § 26 Abs. 5 bis 8, § 27, § 28, § 40 Abs. 1, § 44 Abs. 1 und § 50 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 179/1999 treten mit 1. Jänner 2000 in Kraft.“
  * Art 7 § 79 Abs 54: „§ 16 Abs. 1 und 4, § 42 Abs. 1 und § 43a Abs. 1 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 44/2000 treten mit 1. Jänner 2001 in Kraft.“
  * Art 7 § 79 Abs 55: „§ 18 Abs. 2 lit. c in der Fassung des Bundesgesetzes BGBl. I Nr. 44/2000 tritt mit 1. Juli 2000 in Kraft und gilt auch für Personen, die am 30. Juni 2000 im Bezug von Arbeitslosengeld gemäß § 18 Abs. 2 lit. b stehen oder deren Anspruch auf eine solche Leistung an diesem Tag gemäß § 16 Abs. 1 ruht.“
  * Art 7 § 79 Abs 56: „§ 23 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 92/2000 tritt mit 1. Juli 2000 in Kraft; auf vor diesem Tag zuerkannte oder beantragte Vorschüsse ist § 23 in der Fassung des Bundesgesetzes BGBl. I Nr. 47/1997 weiterhin anzuwenden.“
  * Art 7 § 79 Abs 57 Satz 1: „Die §§ 26a und 27 in der Fassung des Bundesgesetzes BGBl. I Nr. 92/2000 treten mit 1. Oktober 2000 in Kraft und gelten für Vereinbarungen, deren Laufzeit nach dem 30. September 2000 beginnt.“
  * Art 7 § 79 Abs 57 Satz 2: „Für die übrigen Fälle gelten die §§ 26 und 27 in der Fassung vor diesem Bundesgesetz.“
  * Art 7 § 79 Abs 58: „Die §§ 16 Abs. 1, 18 Abs. 4, 34 und 36 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 92/2000 treten mit 1. Oktober 2000 in Kraft.“
  * Art 7 § 79 Abs 59: „Die §§ 14 Abs. 4, 15 Abs. 1 und 5 sowie 21 in der Fassung des Bundesgesetzes BGBl. I Nr. 92/2000 treten mit 1. Oktober 2000 in Kraft und gelten für Neuansprüche ab 1. Oktober 2000, wobei Zeiten, für die ein Sicherungsbeitrag gemäß § 5d AMPFG in der Fassung des Bundesgesetzes BGBl. I Nr. 148/1998 entrichtet wurde, nur dann auf die Anwartschaft anzurechnen sind, wenn sie nicht bereits gemäß § 15 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 148/1998 zur Rahmenfristerstreckung herangezogen wurden.“
  * Art 7 § 79 Abs 60: „§ 23 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 92/2000 tritt mit 1. Jänner 2001 in Kraft; für Vorschüsse auf eine Leistung gemäß § 23 Abs. 1 Z 1 mit einem Pensionsstichtag vor dem 1. Jänner 2001 gilt jedoch weiterhin die bisherige Obergrenze, wenn diese höher als die neue Obergrenze ist.“
  * Art 7 § 79 Abs 61: „Die §§ 15 Abs. 3 Z 4, 16 Abs. 5, 20 Abs. 4 und 5, 36 Abs. 1, 3 und 5 sowie 49 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2000 treten mit 1. Jänner 2001 in Kraft.“
  * Art 7 § 79 Abs 62 Satz 1: „Die §§ 11, 12 Abs. 4, 14 Abs. 1 und 2, 19 Abs. 1 und 2, 20 Abs. 1, 21 und 26 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2000 treten mit 1. Jänner 2001 in Kraft und gelten für neue Ansprüche auf Arbeitslosengeld oder Weiterbildungsgeld und Zuerkennungen von Notstandshilfe, die nach Ablauf des 31. Dezember 2000 anfallen.“
  * Art 7 § 79 Abs 62 Satz 2: „§ 21 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2000 gilt überdies bei Geltendmachung eines Anspruches auf Fortbezug von Arbeitslosengeld gemäß § 19 nach einem Unterbrechungs- oder Ruhenszeitraum von mehr als 62 Tagen ab 1. Jänner 2002.“
  * Art 7 § 79 Abs 63: „Die §§ 71, 72 und 73 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2000 treten mit 1. Jänner 2001 in Kraft und sind auf Sachverhalte anzuwenden, die sich nach Ablauf des 31. Dezember 2000 ereignen.“
  * Art 7 § 79 Abs 64: „Die §§ 18 Abs. 7 lit. b und Abs. 9 sowie 36a Abs. 2 und 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 47/2001 treten mit 1. Jänner 2001 in Kraft.“
  * Art 7 § 79 Abs 65: „Die §§ 6, 7, 9, 12, 14, 15, 18, 21, 33, 36, 42, 52 und 69 in der Fassung des Bundesgesetzes BGBl. I Nr. 103/2001 treten mit 1. Jänner 2002 in Kraft.“
  * Art 7 § 79 Abs 66: „Die §§ 36 Abs. 6 und 52 in der Fassung des Konjunkturbelebungsgesetzes 2002, BGBl. I Nr. 68, treten rückwirkend mit 1. Jänner 2002 in Kraft.“
  * Art 7 § 79 Abs 67: „Die §§ 1 Abs. 2, 15 Abs. 8, 22, 26, 26a und 36 Abs. 8 in der Fassung des Konjunkturbelebungsgesetzes 2002, BGBl. I Nr. 68, treten mit 1. Juli 2002 in Kraft.“
  * Art 7 § 79 Abs 68: „Die §§ 15 Abs. 1, 21 Abs. 1 sowie 29 bis 32 samt Überschriften in der Fassung des Bundesgesetzes BGBl. I Nr. 89/2002 treten mit 1. Juli 2002 in Kraft.“
  * Art 7 § 79 Abs 69: „§ 14 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2003 tritt rückwirkend mit 1. Juli 2002 in Kraft.“
  * Art 7 § 79 Abs 70: „Die §§ 7 Abs. 3 Z 2, 12 Abs. 7, 14 Abs. 5, 15, 21 Abs. 1, 36 Abs. 4, 51 Abs. 2 und 69 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2003 treten mit 1. Juli 2003 in Kraft.“
  * Art 7 § 79 Abs 71: „§ 18 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2003 tritt mit 1. Juli 2003 in Kraft und gilt für alle Fälle, in denen der Eintritt in eine Maßnahme nach dem 30. Juni 2003 erfolgt ist.“
  * Art 7 § 79 Abs 72: „Die §§ 1 Abs. 2 lit. e, 6, 24, 39 und 40 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2003 sowie § 39a in der Fassung der Bundesgesetze BGBl. I Nr. 71/2003 und BGBl. I Nr. 128/2003 treten mit 1. Jänner 2004 in Kraft.“
  * Art 7 § 79 Abs 73 Satz 1: „§ 27 in der Fassung der Bundesgesetze BGBl. I Nr. 71/2003 und BGBl. I Nr. 128/2003 tritt mit 1. Jänner 2004 in Kraft und gilt für Ansprüche auf Altersteilzeitgeld auf Grund von Vereinbarungen, deren Laufzeit nach dem 31. Dezember 2003 beginnt.“
  * Art 7 § 79 Abs 73 Satz 2: „Für Ansprüche auf Altersteilzeitgeld, die vor dem Ablauf des 31. Dezember 2003 erfolgreich geltend gemacht wurden, gilt § 27 in der bisher anzuwendenden Fassung weiter.“
  * Art 7 § 79 Abs 74: „§ 12, § 16 Abs. 1 und § 36a Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 128/2003 treten mit 1. Jänner 2004 in Kraft.“
  * Art 7 § 79 Abs 75: „§ 7 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 28/2004 tritt mit 1. Mai 2004 in Kraft und gilt für Geltendmachungen nach dem 30. April 2004.“
  * Art 7 § 79 Abs 76: „Die §§ 15 Abs. 1 Z 2 und Abs. 3 Z 4, 22 Abs. 3, 23 Abs. 3, 25 mit Ausnahme des Abs. 2, 33 Abs. 1 und 4, 39a Abs. 1 und 66a Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2004 treten mit 1. August 2004 in Kraft.“
  * Art 7 § 79 Abs 77 Satz 1: „Die §§ 12 Abs. 3, 21a und 25 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2004 treten mit 1. August 2004 in Kraft und gelten für die Beurteilung von Sachverhalten, die sich nach Ablauf des 31. Juli 2004 ereignet haben.“
  * Art 7 § 79 Abs 77 Satz 2: „Auf Sachverhalte, die sich vor dem 1. August 2004 ereignet haben, sind diese Bestimmungen in der bis zum Ablauf des 31. Juli 2004 geltenden Fassung weiter anzuwenden.“
  * Art 7 § 79 Abs 78 Satz 1: „Die §§ 9, 10, 11, 14 Abs. 4, 17, 26 Abs. 1 Z 1, 40 Abs. 3, 43a Abs. 1, 45, 46 und 71 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2004 treten mit 1. Jänner 2005 in Kraft und gelten für die Beurteilung von Sachverhalten, die sich nach Ablauf des 31. Dezember 2004 ereignet haben.“
  * Art 7 § 79 Abs 78 Satz 2: „Auf Sachverhalte, die sich vor dem 1. Jänner 2005 ereignet haben, sind diese Bestimmungen in der bis zum Ablauf des 31. Dezember 2004 geltenden Fassung weiter anzuwenden.“
  * Art 7 § 79 Abs 79: „Die §§ 3 Abs. 3, 40 Abs. 2, § 42 Abs. 1 und 2 und 43a Abs. 1 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 136/2004 treten mit 1. Jänner 2005 in Kraft.“
  * Art 7 § 79 Abs 80: „§ 1 Abs. 1 lit. g in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2004 tritt mit 1. Jänner 2004 in Kraft.“
  * Art 7 § 79 Abs 81: „Die §§ 6, 16 Abs. 1, 22 Abs. 1, 23 Abs. 1 Z 2, 27 Abs. 2, 29 Abs. 2 und 5, 32 Abs. 1 und 4, 36 Abs. 2 und 8, 82 Abs. 4 und 5 sowie 83 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2004 treten mit 1. Jänner 2005 in Kraft.“
  * Art 7 § 79 Abs 82: „§ 26 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2004 tritt mit 1. Jänner 2005 in Kraft und gilt für Geltendmachungen nach dem 31. Dezember 2004. § 34 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2004 tritt mit 1. Jänner 2005 in Kraft und gilt für Geltendmachungen von Personen, auf die § 8 Abs. 1 Z 2 lit. b ASVG in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2004 anzuwenden ist, nach dem 31. Dezember 2004. Für die übrigen Fälle gelten diese Bestimmungen weiterhin in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2004.“
  * Art 7 § 79 Abs 83: „§ 32 Abs. 6 und § 42 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 156/2004 treten mit 1. Jänner 2005 in Kraft.“
  * Art 7 § 79 Abs 84: „§ 51 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2005 tritt mit 1. Juli 2005 in Kraft.“
  * Art 7 § 79 Abs 85: „§ 7 Abs. 3 Z 2 und Abs. 6 sowie § 22 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 102/2005 treten mit 1. August 2005 in Kraft.“
  * Art 7 § 79 Abs 86: „§ 21 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 114/2005 tritt mit 1. Jänner 2006 in Kraft.“
  * Art 7 § 79 Abs 87: „§ 15 Abs. 3 Z 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 132/2005 tritt mit 1. Jänner 2006 in Kraft.“
  * Art 7 § 79 Abs 88: „§ 32 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 36/2006 tritt mit 1. Jänner 2006 in Kraft.“
  * Art 7 § 79 Abs 89: „§ 15 Abs. 3, § 40 Abs. 3 und § 41 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 131/2006 treten mit 1. Juli 2006 in Kraft.“
  * Art 7 § 79 Abs 90 Satz 1: „§ 15 Abs. 3 Z 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2007 tritt rückwirkend mit 1. Juli 2006 in Kraft.“
  * Art 7 § 79 Abs 90 Satz 2: „§ 23 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2007 tritt rückwirkend mit 1. Jänner 2005 in Kraft.“
  * Art 7 § 79 Abs 91 Satz 1: „§ 1 Abs. 2 lit. e und Abs. 8, § 7 Abs. 7, § 9 Abs. 1, 2, 7 und 8, § 10 Abs. 1 Z 1, § 12 mit Ausnahme des Abs. 1, § 14 Abs. 1, § 17 Abs. 3 und § 66a Abs. 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2007 treten mit 1. Jänner 2008 in Kraft.“
  * Art 7 § 79 Abs 91 Satz 2: „Auf vor dem 1. Jänner 2008 geltend gemachte Ansprüche ist § 14 Abs. 1 in der bis zum Ablauf des 31. Dezember 2007 geltenden Fassung weiter anzuwenden.“
  * Art 7 § 79 Abs 92: „§ 1 Abs. 1 lit. e und h, § 20, § 25 Abs. 2 und § 41 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2007 treten mit 1. Jänner 2008 in Kraft und gelten für Sachverhalte, die nach Ablauf des 31. Dezember 2007 eintreten.“
  * Art 7 § 79 Abs 93: „§ 26 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2007 tritt mit 1. Jänner 2008 in Kraft und gilt hinsichtlich der Höhe des Weiterbildungsgeldes auch für laufende Bezüge, hinsichtlich der geänderten Anspruchsvoraussetzungen jedoch nur für Geltendmachungen nach dem 31. Dezember 2007.“
  * Art 7 § 79 Abs 94 Satz 1: „§ 3, § 4, § 11, § 12 Abs. 1, § 14 Abs. 4 lit. a, § 15 Abs. 1, 2, 5 und 8 und § 21 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2007 sowie § 19 Abs. 1 und § 37 in der Fassung der Bundesgesetze BGBl. I Nr. 104/2007 und BGBl. I Nr. 82/2008 treten mit 1. Jänner 2009 in Kraft und gelten für nach dem Ablauf des 31. Dezember 2008 geltend gemachte Ansprüche.“
  * Art 7 § 79 Abs 94 Satz 2: „Auf vor dem 1. Jänner 2009 geltend gemachte Ansprüche sind diese Bestimmungen in der bis zum Ablauf des 31. Dezember 2008 geltenden Fassung weiter anzuwenden.“
  * Art 7 § 79 Abs 95 Satz 1: „Es treten in Kraft:“
  * Art 7 § 79 Abs 95 Z 1: „mit 1. Jänner 2008 die §§ 32 Abs. 1 in der Fassung der Z 1 und Abs. 6 sowie 42 Abs. 1 in der Fassung der Z 1 und Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 101/2007;“
  * Art 7 § 79 Abs 95 Z 2: „mit 1. Jänner 2009 § 32 Abs. 6 und § 42 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2008.“
  * Art 7 § 79 Abs 96: „§ 7 Abs. 8, § 12 Abs. 4, § 16 Abs. 2, § 20 Abs. 3, § 24 Abs. 2 und § 46 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2008 treten mit 1. Juli 2008 in Kraft.“
  * Art 7 § 79 Abs 97: „§ 36 Abs. 3 lit. B lit. d in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2008 tritt mit 1. Juli 2008 in Kraft und gilt für nach Ablauf des 30. Juni 2008 geltend gemachte Ansprüche.“
  * Art 7 § 79 Abs 98: „§ 14 Abs. 8 und § 33 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2008 treten mit 1. Jänner 2009 in Kraft und gelten für nach Ablauf des 31. Dezember 2008 geltend gemachte Ansprüche.“
  * Art 7 § 79 Abs 99: „§ 18 Abs. 6 bis 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 12/2009 tritt mit 1. Februar 2009 in Kraft.“
  * Art 7 § 79 Abs 100: „§ 18 Abs. 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 90/2009 tritt rückwirkend mit 1. Juni 2009 in Kraft.“
  * Art 7 § 79 Abs 101: „§ 6 Abs. 2 Z 4, § 34 samt Überschrift, § 39a, § 41 Abs. 4, § 42 Abs. 6 und § 43 in der Fassung des Bundesgesetzes BGBl. I Nr. 90/2009 treten mit 1. August 2009 in Kraft.“
  * Art 7 § 79 Abs 102: „§ 21 Abs. 1 und § 27 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 90/2009 treten mit 1. September 2009 in Kraft.“
  * Art 7 § 79 Abs 103 Satz 1: „§ 27 Abs. 2, 4 und 5 sowie § 82 in der Fassung des Bundesgesetzes BGBl. I Nr. 90/2009 treten mit 1. September 2009 in Kraft und gelten für Ansprüche auf Altersteilzeitgeld auf Grund von Vereinbarungen, deren Laufzeit nach dem 31. August 2009 beginnt.“
  * Art 7 § 79 Abs 103 Satz 2: „Für Ansprüche auf Altersteilzeitgeld, die auf Grund von Vereinbarungen, deren Laufzeit vor dem 1. September 2009 begonnen hat, vor dem Ablauf des 31. August 2009 geltend gemacht wurden, gilt § 27 mit Ausnahme des Abs. 3 in der bisher anzuwendenden Fassung weiter, hinsichtlich der Zahlungsweise und der Anpassung an Lohnerhöhungen jedoch mit der Maßgabe, dass diese ab 1. Jänner 2010 entsprechend den im § 27 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 90/2009 vorgesehenen Regelungen zu erfolgen hat.“
  * Art 7 § 79 Abs 104: „§ 17 und § 46 Abs. 1 und Abs. 5 bis 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 5/2010 treten mit 1. Juli 2010 in Kraft.“
  * Art 7 § 79 Abs 105: „§ 12 Abs. 3 lit. d und Abs. 6 lit. d, § 20 Abs. 5, § 34 sowie § 36 Abs. 2 und Abs. 3 lit. B in der Fassung des Bundesgesetzes BGBl. I Nr. 135/2009 treten mit 1. Jänner 2010 in Kraft.“
  * Art 7 § 79 Abs 106 Satz 1: „§ 17 Abs. 1 und § 46 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 63/2010 treten mit 1. August 2010 in Kraft.“
  * Art 7 § 79 Abs 106 Satz 2: „§ 34 in der Fassung des Bundesgesetzes BGBl. I Nr. 63/2010 tritt hinsichtlich der Nichtbeseitigung eines Anspruches auf Wochengeld rückwirkend mit 1. August 2009 und hinsichtlich der übrigen Regelungen mit 1. August 2010 in Kraft und gilt für Personen, auf die § 8 Abs. 1 Z 2 lit. b ASVG in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2004 anzuwenden ist, hinsichtlich des Anspruches auf Krankenversicherung und Pensionsversicherung sowie hinsichtlich der übrigen Personen nur für nach dem Ablauf des 31. Dezember 2010 geltend gemachte Ansprüche auf Krankenversicherung.“
  * Art 7 § 79 Abs 107: „§ 35 und § 36 Abs. 1, 2 und 3 lit. B lit. a in der Fassung des Bundesgesetzes BGBl. I Nr. 63/2010 treten mit 1. September 2010 in Kraft.“
  * Art 7 § 79 Abs 108: „§ 12 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 64/2010 tritt mit 1. September 2010 in Kraft.“
  * Art 7 § 79 Abs 109: „§ 8 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 62/2010 tritt rückwirkend mit 1. Juli 2010 in Kraft.“
  * Art 7 § 79 Abs 110 Satz 1: „§ 18 Abs. 2 lit. c und § 21 Abs. 1 in der Fassung des Budgetbegleitgesetzes 2011,BGBl.“
  * Art 7 § 79 Abs 110 Satz 2: „I Nr. 111/2010, treten mit 1. Jänner 2011 in Kraft.“
  * Art 7 § 79 Abs 111: „§ 26 Abs. 7 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, tritt mit 1. Jänner 2011 in Kraft und gilt für Zeiträume des Bezuges von Weiterbildungsgeld nach Ablauf des 31. Dezember 2010.“
  * Art 7 § 79 Abs 112: „§ 27 Abs. 2 und 4 sowie § 82 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, treten mit 1. Jänner 2011 in Kraft und gelten für Ansprüche auf Altersteilzeitgeld, die zur Gänze für Zeiträume nach Ablauf des 31. Dezember 2010 zuerkannt werden.“
  * Art 7 § 79 Abs 113: „§ 41 Abs. 1 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, tritt mit 1. Jänner 2011 in Kraft und gilt für die Berechnung von Ansprüchen auf Wochengeld, die nach Ablauf des 31. Dezember 2010 zuerkannt werden.“
  * Art 7 § 79 Abs 114: „§ 7 Abs. 3 und 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 25/2011 tritt mit 1. Mai 2011 in Kraft.“
  * Art 7 § 79 Abs 115: „§ 22 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 25/2011 tritt mit 1. Juli 2011 in Kraft.“
  * Art 7 § 79 Abs 116: „§ 12 Abs. 6, § 15 Abs. 9 und § 16 Abs. 1 lit. b in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2011 treten mit 1. Juli 2011 in Kraft.“
  * Art 7 § 79 Abs 117: „§ 34 Abs. 3 und 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 122/2011 tritt mit 1. Jänner 2011 in Kraft.“
  * Art 7 § 79 Abs 118: „§ 26 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 122/2011 tritt mit 1. Juli 2011 in Kraft.“
  * Art 7 § 79 Abs 119: „§ 44 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 122/2011 tritt mit 1. Jänner 2012 in Kraft.“
  * Art 7 § 79 Abs 120: „§ 1 Abs. 2, § 7 Abs. 5 und § 15 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 17/2012 tritt mit 1. Juni 2012 in Kraft.“
  * Art 7 § 79 Abs 121: „§ 8 Abs. 4, § 22 Abs. 2 und 3, § 39 und § 45 Abs. 3 in der Fassung des 2. Stabilitätsgesetzes 2012, BGBl. I Nr. 35/2012, treten mit 1. Jänner 2013 in Kraft.“
  * Art 7 § 79 Abs 122: „§ 27 Abs. 2, 3, und 5 in der Fassung des 2. Stabilitätsgesetzes 2012, BGBl. I Nr. 35/2012, treten mit 1. Jänner 2013 in Kraft und gelten für Ansprüche auf Altersteilzeitgeld, die zur Gänze für Zeiträume nach Ablauf des 31. Dezember 2012 zuerkannt werden.“
  * Art 7 § 79 Abs 123: „§ 23 und § 39a Abs. 4 in der Fassung des 2. Stabilitätsgesetzes 2012, BGBl. I Nr. 35/2012, treten mit 1. Jänner 2013 in Kraft und gelten für Vorschussleistungen auf Grund der Beantragung von im § 23 Abs. 1 genannten Leistungen nach dem 31. Dezember 2012.“
  * Art 7 § 79 Abs 124: „§ 1 Abs. 2 lit. e in der Fassung des 2. Stabilitätsgesetzes 2012, BGBl. I Nr. 35/2012, tritt mit 1. Jänner 2013 in Kraft und gilt für Personen, die nach dem 31. Dezember 1952 geboren sind.“
  * Art 7 § 79 Abs 125: „§ 20 Abs. 6, § 36 Abs. 7, § 41 Abs. 1 und § 42 Abs. 1 in der Fassung des 2. Stabilitätsgesetzes 2012 BGBl. I Nr. 35/2012 treten mit 1. Jänner 2013 in Kraft und gelten hinsichtlich der Teilnahme an Maßnahmen, die nach dem 31. Dezember 2012 beginnen.“
  * Art 7 § 79 Abs 126: „§ 36 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 98/2012 tritt mit 1. Jänner 2013 in Kraft.“
  * Art 7 § 79 Abs 127: „§ 22 Abs. 2 sowie § 23 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 3/2013 treten mit 1. Jänner 2013 in Kraft und gelten für Vorschussleistungen auf Grund der Beantragung von im § 23 Abs. 1 genannten Leistungen nach dem 31. Dezember 2012.“
  * Art 7 § 79 Abs 128: „§ 36 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 3/2013 tritt mit 1. Juli 2013 in Kraft.“
  * Art 7 § 79 Abs 129 Satz 1: „§ 1 Abs. 1, § 7 Abs. 4, § 8, § 10 Abs. 4, § 14 Abs. 4, § 15 Abs. 1 Z 4 und Abs. 3 Z 1, § 16 Abs. 1, Abschnitt 3b (§ 39b samt Überschrift) sowie die Überschriften vor § 41 und vor § 42 und § 83 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 3/2013 treten mit 1. Jänner 2014 in Kraft.“
  * Art 7 § 79 Abs 129 Satz 2: „§ 6 Abs. 1 und 2, § 40, § 40a und § 41 Abs. 1 erster Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 3/2013 treten auf Grund des im Abs. 130 bestimmten Inkrafttretens der Änderung dieser Bestimmungen durch das Bundesgesetz BGBl. I Nr. 67/2013 nicht in Kraft.“
  * Art 7 § 79 Abs 130: „Die §§ 6 Abs. 1 und 2, 40, 40a und 41 Abs. 1 erster Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 67/2013 treten hinsichtlich des Umschulungsgeldes mit 1. Jänner 2014 und hinsichtlich der übrigen Regelungen mit 1. Juli 2013 in Kraft.“
  * Art 7 § 79 Abs 131: „Die §§ 7 Abs. 3 Z 2, 14 Abs. 7, 15 Abs. 1 Z 6, 16 Abs. 1 lit. j, 21 Abs. 1 siebenter Satz, 36a Abs. 3, 40, 40a, 41 Abs. 1 zweiter Satz, 50 Abs. 1 letzter Satz und § 83 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 67/2013 treten mit 1. Juli 2013 in Kraft.“
  * Art 7 § 79 Abs 132: „Die §§ 26 Abs. 1 und 26a samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 67/2013 treten mit 1. Juli 2013 in Kraft und gelten für Ansprüche auf Weiterbildungsgeld und Bildungsteilzeitgeld für Zeiträume nach dem 30. Juni 2013. Für Ansprüche auf Weiterbildungsgeld, die bereits vor dem Ablauf des 30. Juni 2013 begonnen haben, gelten die am 30. Juni 2013 geltenden Regelungen auch nach dem 30. Juni 2013 weiter.“
  * Art 7 § 79 Abs 133: „Die §§ 48 Abs. 1, 56 samt Überschrift und 69 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2013 treten mit 1. Jänner 2014 in Kraft.“
  * Art 7 § 79 Abs 134: „Die §§ 32 Abs. 6 und 42 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 81/2013 treten rückwirkend mit 1. Jänner 2013 in Kraft.“
  * Art 7 § 79 Abs 135: „§ 26 Abs. 1 Z 4 sowie § 26a Abs. 1 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 138/2013 treten mit 1. Juli 2013 in Kraft.“
  * Art 7 § 79 Abs 136: „Die §§ 15 Abs. 1 Z 11 und 12, 16 Abs. 1 lit. i sowie 21 Abs. 1 Z 3 und 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 138/2013 treten mit 1. Jänner 2014 in Kraft; § 6 sowie Abschnitt 2a samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 138/2013 treten mit 1. Jänner 2014 in Kraft und gelten für Ansprüche auf Grund von Vereinbarungen im Sinne der §§ 14a bis 14c AVRAG, die nach Ablauf des 31. Dezember 2013 wirksam werden; für Ansprüche auf Grund von Vereinbarungen im Sinne der §§ 14a und 14b AVRAG, die vor dem 1. Jänner 2014 wirksam werden, gelten § 6 sowie Abschnitt 2a samt Überschrift in der bisherigen Fassung weiter.“
  * Art 7 § 79 Abs 137: „§ 16 Abs. 1 lit. p und q in der Fassung des Bundesgesetzes BGBl. I Nr. 137/2013 tritt mit 1. Jänner 2015 in Kraft.“
  * Art 7 § 79 Abs 138: „§ 23 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 139/2013 tritt rückwirkend mit 1. Jänner 2013 in Kraft.“
  * Art 7 § 79 Abs 139: „Die Überschrift zum Abschnitt 2a sowie § 29 Abs. 1 und § 32 Abs. 2 in der Fassung des Budgetbegleitgesetzes 2014, BGBl. I Nr. 40/2014, treten rückwirkend mit 1. Jänner 2014 in Kraft.“
  * Art 7 § 79 Abs 140: „§ 1 Abs. 2 lit. b in der Fassung des Bundesgesetzes BGBl. I Nr. 68/2014 tritt rückwirkend mit 1. Jänner 1999 in Kraft.“
  * Art 7 § 79 Abs 141: „§ 23 Abs. 6 und 8, § 30 Abs. 1, § 31 Abs. 1, § 81 und § 83 in der Fassung des Bundesgesetzes BGBl. I Nr. 68/2014 treten rückwirkend mit 1. Jänner 2014 in Kraft.“
  * Art 7 § 79 Abs 142: „§ 16 Abs. 1 lit. l und Abs. 4 sowie § 81 Abs. 13 in der Fassung des Bundesgesetzes BGBl. I Nr. 68/2014 treten mit 1. Juli 2014 in Kraft.“
  * Art 7 § 79 Abs 143: „§ 18 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 68/2014 tritt mit 1. Jänner 2015 in Kraft.“
  * Art 7 § 79 Abs 144: „§ 12 Abs. 1 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 94/2014 tritt rückwirkend mit 1. Jänner 2014 in Kraft.“
  * Art 7 § 79 Abs 145: „§ 14 Abs. 4 lit. b und § 18 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 94/2014 treten mit 1. Jänner 2015 in Kraft.“
  * Art 7 § 79 Abs 146: „§ 12 Abs. 6 lit. b in der Fassung des Bundesgesetzes BGBl. I Nr. 79/2015 tritt mit 1. Jänner 2017 in Kraft.“
  * Art 7 § 79 Abs 147: „Die Überschrift vor § 21 sowie § 21 Abs. 1 und Abs. 2 in der Fassung des Meldepflicht-Änderungsgesetzes, BGBl. I Nr. 79/2015, des Steuerreformgesetzes 2015/2016, BGBl. I Nr. 118/2015, und des Bundesgesetzes BGBl. I Nr. 100/2018 treten mit 1. Juli 2020 in Kraft und gelten für die Geltendmachung von Ansprüchen nach Ablauf des 30. Juni 2020. Liegen keine monatlichen Beitragsgrundlagen, sondern nur Jahresbeitragsgrundlagen vor, so ist § 21 Abs. 1 und Abs. 2 weiterhin in der vor diesen Änderungen geltenden Fassung anzuwenden.“
  * Art 7 § 79 Abs 148 Satz 1: „§ 1 Abs. 1, § 6 Abs. 1 Z 6a, § 23 Abs. 3, § 25 Abs. 1, § 27 Abs. 3 und 8, § 27a, § 47 Abs. 2, § 49 Abs. 1, § 51 Abs. 2 und 3, § 55 Abs. 2, § 70 Abs. 2, § 78 und § 84 in der Fassung des Bundesgesetzes BGBl. I Nr. 106/2015 treten mit 1. Jänner 2016 in Kraft.“
  * Art 7 § 79 Abs 148 Satz 2: „Für § 70 Abs. 2 (Z 13 dieses Bundesgesetzes) gilt dies mit der Maßgabe, dass der zu ersetzende Ausdruck statt … §§ 76 und 78 des AVG 1950 … richtig … §§ 76 bis 78 des AVG 1950 … lautet.“
  * Art 7 § 79 Abs 149: „§ 15 Abs. 10 in der Fassung des Bundesgesetzes BGBl. I Nr. 118/2015 tritt mit 1. Jänner 2016 in Kraft.“
  * Art 7 § 79 Abs 150: „§ 1 Abs. 1 lit. b in der Fassung des Steuerreformgesetzes 2015/2016, BGBl. I Nr. 118/2015, tritt mit 1. Jänner 2016 in Kraft und gilt für Lehrlinge auf Grund von Lehrverträgen, deren Laufzeit nach Ablauf des 31. Dezember 2015 begonnen hat.“
  * Art 7 § 79 Abs 151: „§ 1 Abs. 2 lit. f und g sowie § 15 Abs. 1 Z 12 und 13 in der Fassung des Bundesgesetzes BGBl. I Nr. 144/2015 treten mit 1. Jänner 2016 in Kraft.“
  * Art 7 § 79 Abs 152: „§ 16 Abs. 1 lit. o in der Fassung des Bundesgesetzes BGBl. I Nr. 162/2015 tritt mit 1. Jänner 2016 in Kraft.“
  * Art 7 § 79 Abs 153: „§ 26 Abs. 3 und § 26a Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 162/2015 treten mit 1. Jänner 2016 in Kraft und gelten für Anträge auf Weiterbildungsgeld und auf Bildungsteilzeitgeld, die nach Ablauf des 31. Dezember 2015 gestellt werden.“
  * Art 7 § 79 Abs 154: „§ 15 Abs. 3 Z 6 und § 26 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 53/2016 treten mit 1. März 2017 in Kraft.“
  * Art 7 § 79 Abs 155: „Die §§ 21 Abs. 2b sowie 39b Abs. 1 und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 29/2017 treten mit 1. Jänner 2017 in Kraft.“
  * Art 7 § 79 Abs 156: „§ 21 Abs. 2a, § 26a Abs. 6, § 27 Abs. 2a und § 27a Abs. 2a in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2017 treten mit 1. Juli 2017 in Kraft.“
  * Art 7 § 79 Abs 157: „§ 69 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 31/2017 tritt mit 1. Jänner 2017 in Kraft.“
  * Art 7 § 79 Abs 158: „§ 39b Abs. 1 erster Satz und Abs. 2 erster Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 38/2017 tritt rückwirkend mit 1. Jänner 2017 in Kraft.“
  * Art 7 § 79 Abs 159: „§ 24 Abs. 2 und § 25 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 38/2017 treten mit 1. Mai 2017 in Kraft und gelten, soweit Anträge auf Berichtigung oder Nachzahlung betroffen sind, für nach Ablauf des 30. April 2017 gestellte Anträge; auf vor dem 1. Mai 2017 gestellte Anträge sind § 24 Abs. 2 und § 25 Abs. 6 weiterhin in der Fassung vor dem Bundesgesetz BGBl. I Nr. 38/2017 anzuwenden.“
  * Art 7 § 79 Abs 160: „§ 47 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 38/2017 tritt mit 1. Mai 2017 in Kraft und gilt für Ansprüche, die nach Ablauf des 30. April 2017 mit Bescheid oder Mitteilung erledigt werden; auf vor dem 1. Mai 2017 mit Bescheid oder Mitteilung erledigte Ansprüche ist § 47 Abs. 1 weiterhin in der Fassung vor dem Bundesgesetz BGBl. I Nr. 38/2017 anzuwenden.“
  * Art 7 § 79 Abs 161: „§ 6 Abs. 2, § 36 Abs. 1, Abs. 2, Abs. 3, Abs. 5 und Abs. 6, § 42 sowie § 43 in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2017 treten mit 1. Juli 2018 in Kraft und gelten für Zeiträume nach dem 31. Juni 2018. Für Zeiträume vor dem 1. Juli 2018 gelten § 6 Abs. 2, § 36 Abs. 1, Abs. 2, Abs. 3 und Abs. 5 bis 8, § 42 sowie § 43 in der Fassung vor dem Bundesgesetz BGBl. I Nr. 157/2017 weiter.“
  * Art 7 § 79 Abs 162: „§ 27 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2018 tritt mit 1. Jänner 2019 in Kraft.“
  * Art 7 § 79 Abs 163: „§§ 3 Abs. 8, 14 Abs. 3, 15 Abs. 6, 16 Abs. 5, 42 Abs. 4, 43a Abs. 1, 46 Abs. 4, 54, 66a Abs. 4, 5 und 6 zweiter Satz, 69 Abs. 1 zweiter Satz (hinsichtlich der Änderung durch Z 13) und Abs. 4, 78 sowie 80 Abs. 15 in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2018 treten mit 8. Jänner 2018 in Kraft.“
  * Art 7 § 79 Abs 164: „§§ 3 Abs. 2, Abs. 3, Abs. 5 bis 7 und Abs. 8 letzter Satz, 23 Abs. 7, 29 Abs. 5, 31 Abs. 3, 32 Abs. 5, 36 Abs. 3, 40 Abs. 1 und Abs. 2, 44 Abs. 2, 51 Abs. 4, 66a Abs. 6 erster Satz sowie § 69 Abs. 1 zweiter Satz (hinsichtlich der Änderung durch Z 6) und letzter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2018 treten mit 1. Jänner 2020 in Kraft.“
  * Art 7 § 79 Abs 165: „§ 82 Abs. 5 in der Fassung des BGBl. I Nr. 16/2020 tritt mit 15. März 2020 in Kraft.“
  * Art 7 § 79 Abs 166: „§ 7 Abs. 5, § 12 Abs. 2a, § 16 Abs. 1 lit. c, § 81 Abs. 15 und § 82 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 28/2020 treten rückwirkend mit 16. März 2020 in Kraft.“
  * Art 7 § 79 Abs 167: „Artikel IV und § 66 samt Überschriften in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2020 treten mit 1. September 2020 in Kraft.“
  * Art 7 § 79 Abs 168: „§ 81 Abs. 16 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2020 tritt rückwirkend mit 16. März 2020 in Kraft und mit 31. Dezember 2024 außer Kraft.“
  * Art 7 § 79 Abs 169: „§ 20 Abs. 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 108/2020 tritt mit 1. Oktober 2020 in Kraft und mit 31. Dezember 2023 außer Kraft.“
  * Art 7 § 79 Abs 170: „§ 12 Abs. 2a, § 41 Abs. 5, § 66 und § 82 Abs. 5 in der Fassung des Bundesgesetzblattes BGBl. I Nr. 130/2020 treten mit 1. Oktober 2020 in Kraft.“
  * Art 7 § 79 Abs 171 Satz 1: „§ 12 Abs. 2a und § 82 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 41/2021 treten mit 1. Jänner 2021 in Kraft und mit Ende Juni 2021 außer Kraft.“
  * Art 7 § 79 Abs 171 Satz 2: „§ 81 Abs. 17 in der Fassung des Bundesgesetzes BGBl. I Nr. 41/2021 tritt mit 1. Jänner 2021 in Kraft und mit Ende März 2021 außer Kraft.“
  * Art 7 § 79 Abs 171 Satz 3: „§ 81 Abs. 17 ist auf die Bezüge der Notstandshilfe für die Monate Jänner, Februar und März 2021 anzuwenden.“
  * Art 7 § 79 Abs 171 Satz 4: „§ 67 ist auf die Bezüge der Monate Februar und März 2021 nicht anzuwenden.“
  * Art 7 § 79 Abs 172 Satz 1: „§ 81 Abs. 17 in der Fassung des Bundesgesetzes BGBl. I Nr. 83/2021 tritt mit 1. April 2021 in Kraft und mit Ende Juni 2021 außer Kraft.“
  * Art 7 § 79 Abs 172 Satz 2: „§ 81 Abs. 17 in der Fassung des BGBl. I Nr. 83/2021 ist auf die Bezüge der Notstandshilfe für die Monate April bis Juni 2021 anzuwenden.“
  * Art 7 § 79 Abs 172 Satz 3: „§ 67 ist auf die Bezüge der Monate April bis Juni 2021 nicht anzuwenden.“
  * Art 7 § 79 Abs 173: „§ 12 Abs. 2a und § 82 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 117/2021 treten mit 1. Juli 2021 in Kraft und mit Ende Dezember 2021 außer Kraft.“
  * Art 7 § 79 Abs 174 Satz 1: „§ 81 Abs. 17 in der Fassung des Bundesgesetzes BGBl. I Nr. 121/2021 tritt mit 1. Juli 2021 in Kraft und mit Ende September 2021 außer Kraft.“
  * Art 7 § 79 Abs 174 Satz 2: „§ 81 Abs. 17 in der Fassung des Bundesgesetzes BGBl. I Nr. 121/2021 ist auf die Bezüge der Notstandshilfe für die Monate Juli bis September 2021 anzuwenden.“
  * Art 7 § 79 Abs 174 Satz 3: „§ 67 ist auf die Bezüge der Monate Juli bis September 2021 nicht anzuwenden.“
  * Art 7 § 79 Abs 175: „§ 20 Abs. 7 und § 36c Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 158/2021 treten mit 1. Oktober 2021 in Kraft.“
  * Art 7 § 79 Abs 176: „§ 12 Abs. 2a, § 20 Abs. 7, § 41 Abs. 6, § 66 Abs. 3 und § 82 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 216/2021 treten mit 1. Jänner 2022 in Kraft.“
  * Art 7 § 79 Abs 177: „§ 66 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 17/2022 tritt mit 1. März 2022 in Kraft.“
  * Art 7 § 79 Abs 178: „§ 66 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2022 tritt mit 1. September 2022 in Kraft.“
  * Art 7 § 79 Abs 179 Satz 1: „§ 39b Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 174/2022 tritt mit 1. Oktober 2022 in Kraft.“
  * Art 7 § 79 Abs 179 Satz 2: „Die Erhöhung hat erstmalig mit 1. Jänner 2023 zu erfolgen.“
  * Art 7 § 79 Abs 180 Satz 1: „§ 20 Abs. 7 und § 82 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 11/2023 treten mit 1. Jänner 2023 in Kraft.“
  * Art 7 § 79 Abs 180 Satz 2: „§ 67 ist für die Nachverrechnung des Bildungsbonus (§ 20 Abs. 7) nicht anzuwenden.“
  * Art 7 § 79 Abs 181: „§ 20 Abs. 6, § 27 Abs. 2 bis 5 und § 82 Abs. 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 118/2023 treten mit 1. Jänner 2024 in Kraft.“
  * Art 7 § 79 Abs 182: „§ 8 Abs. 5 und § 81 Abs. 17 in der Fassung des Bundesgesetzes BGBl. I Nr. 174/2023 treten mit 1. Jänner 2024 in Kraft.“
  * Art 7 § 79 Abs 183: „§ 27 Abs. 2 Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 189/2023 tritt mit 1. Juli 2024 in Kraft.“
  * Art 7 § 79 Abs 184 Satz 1: „§ 17 sowie § 46 und § 46a jeweils samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 66/2024 treten mit 1. Juli 2025 in Kraft.“
  * Art 7 § 79 Abs 184 Satz 2: „§ 1 Abs. 2, § 12 Abs. 3, § 18 Abs. 7 Z 3, § 19 Abs. 1 sowie § 55 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 66/2024 treten mit 1. Juli 2024 in Kraft.“
  * Art 7 § 79 Abs 185: „§ 81 Abs. 18 in der Fassung des Bundesgesetzes BGBl. I Nr. 7/2025 tritt rückwirkend mit 1. Jänner 2024 in Kraft.“
  * Art 7 § 79 Abs 186: „§ 81 Abs. 19 in der Fassung des Bundesgesetzes BGBl. I Nr. 7/2025 tritt mit 1. April 2025 in Kraft.“
  * Art 7 § 79 Abs 187 Satz 1: „§ 1 Abs. 2 lit. d, Abs. 4 und 5, § 1a samt Überschrift, § 4 Abs. 1, § 5, § 12 Abs. 1, 2, 3 lit. g, 6, 9 und 10, § 36a Abs. 1, § 39b Abs. 6, § 42 Abs. 2 und § 81 Abs. 20 in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025, treten mit 1. Jänner 2026 in Kraft; gleichzeitig treten § 1 Abs. 1 lit. f sowie § 12 Abs. 2a und Abs. 3 lit. h außer Kraft.“
  * Art 7 § 79 Abs 187 Satz 2: „§ 42 Abs. 1 und 5 in der Fassung des genannten Bundesgesetzes tritt mit 1. Jänner 2027 in Kraft.“
  * Art 7 § 79 Abs 189 Satz 1: „§ 21 Abs. 1 Z 7 und 8, § 27 Abs. 2, 4 und 5, § 28 sowie § 82 Abs. 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 47/2025 treten mit 1. Jänner 2026 in Kraft.“
  * Art 7 § 79 Abs 189 Satz 2: „§ 27 Abs. 2, 4 und 5 gilt für kontinuierliche Altersteilzeitvereinbarungen, deren Laufzeit nach Ablauf des 31. Dezember 2025 begonnen hat.“
  * Art 7 § 79 Abs 189 Satz 3: „§ 28 Abs. 2 gilt für Altersteilzeitvereinbarungen, deren Laufzeit vor Ablauf des 31. Dezember 2025 begonnen hat, mit der Maßgabe, dass Altersteilzeitgeld nur gebührt, wenn Altersteilzeitgeld ausschließende Beschäftigungen bei anderen Arbeitgebern bis zum 30. Juni 2026 beendet werden.“
  * Art 7 § 79 Abs 189 Satz 4: „§ 28 Abs. 2 letzter Satz ist auf Altersteilzeitvereinbarungen anzuwenden, deren Laufzeit nach Ablauf des 31. Dezember 2025 begonnen hat.“
  * Art 7 § 79 Abs 190: „§ 46 Abs. 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 47/2025 tritt mit 1. Juli 2025 in Kraft.“
  * Art 7 § 79 Abs 191: „§ 20 Abs. 6 in der Fassung des BGBl. I Nr. 78/2025 tritt mit 1. Jänner 2026 in Kraft.“
  * Art 7 § 79 Abs 192: „§ 12 Abs. 2 Z 3 bis 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 118/2025 tritt mit 1. Jänner 2026 in Kraft.“
  * Art 7 § 79 Abs 193 Satz 1: „§ 1 Abs. 2 lit. e, § 3 Abs. 1, § 22 Abs. 1 und 3, § 39b Abs. 6 und § 70 Abs. 3 in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, treten mit 1. Jänner 2027 in Kraft.“
  * Art 7 § 79 Abs 193 Satz 2: „§ 25 Abs. 2 in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026 tritt mit 1. September 2026 in Kraft und gilt für Sachverhalte, die sich nach Ablauf des 31. August 2026 ereignet haben.“
  * Art 7 § 79 Abs 194 Satz 1: „§ 27 Abs. 2 Z 3 lit. a und Abs. 5 in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, tritt mit 1. November 2026 in Kraft und gilt für Altersteilzeitvereinbarungen, deren Laufzeit nach Ablauf des 31. Oktober 2026 beginnt.“
  * Art 7 § 79 Abs 194 Satz 2: „Besteht der Anspruch auf Altersteilzeitgeld erst nach Beginn der Laufzeit, so richtet sich die Berechnung des Lohnausgleiches und der Aufwandsersatz nach dem Zeitpunkt des Anspruchsbeginns.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „AlVG §79“ und „AlVG Art79“, mit Text, erste zehn Treffer, abgerufen am 16. Dezember 2026: je 0 Treffer. VwGH, Abfrage „AlVG 1977 §79“: 48 Treffer, die ersten zehn gelesen (Rechtssätze zu den Abs 73, 75, 94, 147 und 161); die übrigen 38 Treffer nicht abgerufen. Der VfGH wurde nicht abgefragt.
* VwGH Ra 2024/08/0081 (ECLI:AT:VWGH:2024:RA2024080081.L02) zu Abs 147: Die Übergangsbestimmung soll »nur dem administrativen Problem begegnen, dass auf Grund der Erfüllung eines Rahmenfristerstreckungstatbestands« trotz aufrechter Anwartschaft keine Beitragsgrundlagen aus der Zeit nach dem 1. Jänner 2019 vorhanden sind. Nach dem Rechtssatz ist, sobald neuerlich eine arbeitslosenversicherungspflichtige Beschäftigung aufgenommen wird, »der Rückgriff auf weiter zurückliegende Beitragsgrundlagen unter Anwendung der alten Rechtslage nicht nötig«. Das Modell führt für Abs 147 nur den Stichtag und die Fassungswahl (`fassung21`); die Frage, wann nur Jahresbeitragsgrundlagen „vorliegen“, bleibt dem Text und diesem Rechtssatz überlassen.
* VwGH Ra 2020/08/0187 (ECLI:AT:VWGH:2022:RA2020080187.L01) zu Abs 161: Bei der Beurteilung von Notstandshilfe vor dem 1. Juli 2018 sind »die bis zu diesem Stichtag in Geltung stehenden Bestimmungen des AlVG 1977- unverändert - anzuwenden«. Die Tabelle führt dazu den Stichtag 1. Juli 2018.
* VwGH Ra 2021/08/0149 (ECLI:AT:VWGH:2023:RA2021080149.L02) zu Abs 161: Für »vor dem 1. Juli 2018 verwirklichte Zeiträume gemäß § 79 Abs. 161 zweiter Satz AlVG 1977« ist weiterhin die alte Rechtslage anzuwenden. Das Gericht liest also den zweiten Satz mit dem Stichtag 1. Juli 2018.
* VwGH Ra 2018/08/0193 (ECLI:AT:VWGH:2018:RA2018080193.L02) zu Abs 161: gelesen; der Rechtssatz betrifft den Inhalt des § 36 Abs 5 in der Fassung vor BGBl. I Nr. 157/2017 und fügt der Stichtagsregel nichts hinzu.
* VwGH 2009/08/0213 (ECLI:AT:VWGH:2011:2009080213.X01) zu Abs 94: Die Wiedermeldung »nach §46 Abs. 5 AlVG stellt weder eine« Geltendmachung des Anspruchs im Sinn des § 79 Abs 94 dar. Die Tabelle bildet nur den Stichtag ab (Geltendmachung nach Ablauf des 31. Dezember 2008); was als Geltendmachung zählt, bleibt außerhalb des Modells.
* VwGH 2005/08/0105 (ECLI:AT:VWGH:2006:2005080105.X01) zu Abs 73: Ein Anspruch nach der bis 2003 geltenden Fassung des § 27 »besteht bei allen Altersteilzeitvereinbarungen, die vor dem 1. Jänner 2004 wirksam geworden sind«, allerdings nur, wenn der Anspruch »auch schon vor dem Ablauf des 31. Dezember 2003 geltend gemacht worden sein muss«. Das Modell (`atzAltesRechtErhalten`) folgt dem Text von Satz 2 (die rechtzeitige Geltendmachung genügt allein); die zusätzliche Forderung des Rechtssatzes, die Vereinbarung sei vor 2004 wirksam geworden, bleibt als Eingabe der Verbindung zu § 82 Abs 1 außerhalb, und ein Fall zwischen den Sätzen ist `offen`.
* VwGH 2005/08/0105 (ECLI:AT:VWGH:2006:2005080105.X02) zu Abs 73: Die Frist ist »eine materiellrechtliche Frist«, eine Einrechnung des Postenlaufs kommt deshalb nicht in Betracht. Das Modell rechnet die Frist daher ohne Postlaufeinrechnung und ohne Verschiebung (der letzte Tag, der 31. Dezember 2003, ist ein Mittwoch). Anders als bei den Antragsfristen der Abs 14 und § 75 (siehe `Uebergang1990`, `Uebergang74bis78`), die als Wertung mit `offen` zwischen den Lesarten geführt werden, ist die Verschiebung hier durch den Rechtssatz entschieden.
* VwGH 2007/08/0078 (ECLI:AT:VWGH:2007:2007080078.X01) zu Abs 73: Der Rechtssatz sieht im Stichtag keine Verletzung des Vertrauensschutzes, weil »ausreichend Zeit bestanden hat, sich auf die neue Rechtslage einzurichten«; das Modell nimmt den Stichtag unverändert.
* VwGH 2007/08/0078 (ECLI:AT:VWGH:2007:2007080078.X02) zu § 82 Abs 1 und Abs 73: Die Übergangsregelung des § 82 Abs 1 »setzt einen Anspruch auf Altersteilzeitgeld nach § 27 in der Fassung des BGBl. I Nr. 92/2000 voraus«. Gelesen und im Modul zu § 82 (`AustrianLawLean.AlVG.Altersteilzeit82`) angewandt.
* Gelesen und nicht übernommen: VwGH 2005/08/0019 (ECLI:AT:VWGH:2005:2005080019.X01), betrifft § 7 Abs 6 und die Beschäftigungsbewilligung, nur nebenbei § 79 Abs 75.

## Spannungen

**Keine Spannung zwischen Rechtssätzen festgestellt.** Wortlautfragen ohne eigenen Rechtssatz (nicht entschieden):
* **„31. Juni 2018“ (Abs 161 Satz 1):** Der Text nennt »Zeiträume nach dem 31. Juni 2018«, einen Tag, den es nicht gibt (`datum_31_juni_ungueltig`). Das Modell nimmt als Stichtag den 1. Juli 2018; dafür sprechen der Inkrafttretenstag desselben Satzes (1. Juli 2018), der folgende Satz (»Für Zeiträume vor dem 1. Juli 2018«) und VwGH Ra 2021/08/0149.
* **„nach dem 31. Juni 2018“, zweite Lesart (Abs 161 Satz 1):** Wer den nicht vorhandenen 31. Juni als Überlauf auf den 1. Juli liest, erhielte „nach dem 1. Juli“, also die Geltung erst ab 2. Juli 2018; zwischen beiden Lesarten läge der 1. Juli 2018 als ein Tag, an dem die Lesart über das neue Recht entschiede. Das Modell nimmt den 1. Juli (Inkrafttretenstag desselben Satzes, Satz 2, VwGH Ra 2021/08/0149 zu Satz 2); die andere Lesart ist nicht modelliert und nicht entschieden.
* **Abs 73 Satz 1 gegen Satz 2:** Satz 1 lässt § 27 neu für Vereinbarungen mit Laufzeit nach dem 31. Dezember 2003 gelten, Satz 2 lässt für vor Ablauf des 31. Dezember 2003 erfolgreich geltend gemachte Ansprüche die bisherige Fassung weitergelten. Für eine Laufzeit ab 1. Jänner 2004 mit Geltendmachung bis 31. Dezember 2003 widersprechen sich beide Sätze wörtlich; das Modell lässt den Fall `offen` (`atzAltesRechtErhalten`), und die Zeile `abs73/satz1` steht deshalb nicht in `gleichfoermig` (`neuesRechtAnwendbar` liefert dafür `none`).
* **Stichtag und Anknüpfungspunkt:** Je nach Absatz knüpft die Anwendungsregel an die Geltendmachung, den Anfall, die Zuerkennung, die Geburt, den Beginn der Laufzeit oder an einen Zeitraum an. Die Tabelle führt nur den Stichtag; der Anknüpfungspunkt steht im Text der Stelle und wird nicht modelliert. Deshalb liefert `neuesRechtAnwendbar` nur für nachgewiesen gleichförmige Zeilen (`gleichfoermig`: das neue Recht gilt ab dem einzigen Stichtag) ein Ergebnis, sonst `none`.
* **Grenze „bis zum 30. Juni 2026“ (Abs 189 Satz 3):** Ob die Beendigung am 30. Juni 2026 selbst noch rechtzeitig ist, sagt der Text nicht ausdrücklich; das Modell nimmt den 30. Juni als noch rechtzeitig (»bis zum«).
* **Verhältnis von Abs 194 Satz 1 und Satz 2:** Satz 1 verlangt für die Neuregelung Vereinbarungen, deren Laufzeit nach dem 31. Oktober 2026 beginnt; Satz 2 knüpft Lohnausgleich und Aufwandsersatz bei späterem Anspruchsbeginn an den Anspruchsbeginn. Ob Satz 2 die Laufzeitgrenze des Satzes 1 verschiebt, sagt der Text nicht; das Modell lässt diesen Fall `offen` (`neueBerechnung194`).
* **Abs 3 Satz 2: „zu diesem Zeitpunkt anhängige Verfahren“:** Ob am 1. Juli 1993 selbst begonnene oder beendete Verfahren „anhängig“ sind, sagt der Text nicht; `abs48NochNichtAnzuwenden` lässt diese Randfälle `offen`.
* **Abs 39 Satz 6 „Statt dessen“:** Satz 6 ordnet die Anwendung der KGG-Bestimmungen „statt dessen“ an, also anstelle des in Satz 5 für Zeiträume nach dem 31. Dezember 1997 nicht mehr anzuwendenden § 26 Abs 3 lit e; das Modell bildet diese Verbindung in `kggStattLitE` ab, nicht aber, was die lit e vor 1998 geregelt hat.
* **Mehrere Stichtage in einem Satz:** Bei Abs 19 Satz 1, 103 Satz 2, 106 Satz 2 und 130 stehen mehrere Tage im selben Satz; die Tabelle führt sie als `weitere` Tage beziehungsweise als weitere Stichtage der Anwendung, ohne zu sagen, auf welche Teilbestimmung sich jeder bezieht.

## Befunde

* **Inkrafttreten (`termine_beispiele`, `ausserKraft_beispiele`):** Eine Bestimmung gilt ab dem genannten Tag (am Vortag noch nicht); bei Außerkrafttreten „mit“ einem genannten Tag gilt sie nach der Annahme (2) an diesem Tag noch, am nächsten nicht mehr (zum Beispiel Abs 169, Bildungsbonus bis 31. Dezember 2023).
* **Anwendungsregeln (`stichtag_beispiele`, `ungleichfoermig_beispiele`):** Bei gleichförmigen Zeilen gilt das neue Recht ab dem Stichtag, davor das alte (zum Beispiel Abs 161: 30. Juni 2018 alt, 1. Juli 2018 neu); bei den übrigen Zeilen (zum Beispiel Abs 40 Satz 3, Abs 124) sagt die Funktion nichts (`none`).
* **Weitere Regeln (`abs48NochNichtAnzuwenden`, `neuerlicheBeurteilung47`, `abs39Ersetzung`):** Abs 3 Satz 2 (anhängige Verfahren am 1. Juli 1993), Abs 47 Satz 2 (neuerliche Beurteilung auf Antrag), Abs 39 Satz 4, 6, 7 (Ersetzungen und Antragstellung).
* **Tabelle Zeile für Zeile (`termine_zeilenweise`):** Jede Zeile führt genau die im RIS-Text gelesenen Tage, als JJJJMMTT.
* **Aktuelle Stichtagsregeln:** Abs 147 (`fassung21`), Abs 189 Satz 3 (`atzAbs28Ausgeschlossen`), Abs 194 (`neueBerechnung194`), Abs 180 und 171, 172, 174 (§ 67, `paragraf67Ausgenommen`), Abs 73 (`atzAltesRechtErhalten`), Abs 17, 4, 6 und 21 (Kundmachung).

* **„mit 31. Dezember … außer Kraft“ (zum Beispiel Abs 27 Satz 1, Abs 168, Abs 169):** Der Text sagt nicht „mit Ablauf des“; wörtlich könnte der 31. Dezember schon der erste Tag ohne die Bestimmung sein. Das Modell nimmt den genannten Tag als letzten Geltungstag; dafür spricht Abs 27 Satz 2, wonach damit die früheren Bestimmungen wieder in Kraft treten (Abs 27: Satz 1 bis 31. 12. 1997, die früheren Bestimmungen ab 1. 1. 1998 ohne Lücke).

**Annahmen:** (1) Die Tabelle gibt die Tage so wieder, wie der Text sie nennt; „mit Ende Juni 2021“ ist der 30. Juni 2021. (2) Bei „mit D. M. J. außer Kraft“ ist der genannte Tag der letzte Geltungstag (siehe Spannungen). (3) Jede Zeile gehört zu genau einer Stelle; hat ein Absatz mehrere Sätze mit eigenem Tag, hat jeder Satz eine eigene Zeile. (4) Bei Zeilen ohne Außerkrafttreten ist `letzterTag = none`. (5) Die inhaltlichen Normen, auf die die Absätze verweisen (zum Beispiel § 27 oder § 21 in einer bestimmten Fassung), sind hier nicht modelliert; maßgeblich ist das jeweilige Modul. (6) `d` ist ein Datum ohne Gültigkeitsprüfung; die Tabelle enthält nur gültige Tage.

## Mutationstest

`tools/mutiere.py`, 2547 Mutanten, 2079 gültig, 2067 getötet, 12 überlebt, 468 ungültig; danach Ergänzung von `zeitraum_beispiele` und `paragraf67_stellen_vorhanden`. Gemeldet wurden ein Satz ohne brechenden Mutanten (`datum_31_juni_ungueltig`) und drei Definitionen ohne gültigen Mutanten (`d`, `inkraftNachKundmachung`, `verordnungFruehestensErlassbar`); dazu Handmutanten (mit `lake env lean` geprüft, alle getötet):
* `d` mit Klemmung des Tages auf das Monatsende (`min t (Datum.tageImMonat j m)`): bricht `datum_31_juni_ungueltig` (und `termine_zeilenweise`); `d` mit Tag plus 1: bricht `termine_zeilenweise`.
* `inkraftNachKundmachung` und `verordnungFruehestensErlassbar` mit `Datum.vortag` statt `Datum.folgetag`: brechen `kundmachung_beispiele`.
Die Tabelle `termine` (rund 2000 Mutanten) ist durch `termine_zeilenweise` gebunden; kein Mutant der Tabelle überlebt. Überlebende, alle äquivalent:
* `atzAltesRechtErhalten` (4), `fassung21` (1), `atzAbs28Gebuehrt` (3, die Definition heißt jetzt `atzAbs28Ausgeschlossen`) und `neueBerechnung194` (2): Datumsliterale mit einem Tag oder Monat außerhalb des Kalenders (`d 2004 0 1`, `d 2003 12 32`, `d 2026 6 31`, `d 2026 11 0` und ähnlich). Zwischen dem gültigen Tag und dem mutierten Wert liegt kein gültiges Datum, die Vergleiche (`Datum.lt`, `Datum.le`) liefern für alle gültigen Eingaben dasselbe Ergebnis.
* `imZeitraum` (`| _, _ => false` durch `true`) und `paragraf67Ausgenommen` (`| none => false` durch `true`) überlebten zunächst; die Ergänzungen töten den ersten (Zeile ohne Außerkrafttreten) und machen den zweiten unerreichbar (die drei Stellen stehen in der Tabelle, `paragraf67_stellen_vorhanden`; äquivalent).

Nach der Überarbeitung (Prüfung des Pakets) lief `tools/mutiere.py` für die neuen oder geänderten Definitionen (`gleichfoermig`, `neuesRechtAnwendbar`, `atzAltesRechtErhalten`, `atzAbs28Ausgeschlossen`, `abs48NochNichtAnzuwenden`, `abs39Ersetzung`, `antragBeiRegionalerGeschaeftsstelle`, `neuerlicheBeurteilung47`) mit `--def`: 107 Mutanten, 102 gültig, 92 getötet, 10 überlebt, 5 ungültig; keine Definition ohne Killer. Die 10 Überlebenden sind äquivalent: Datumsliterale mit einem Tag oder Monat außerhalb des Kalenders (`d 2003 13 31`, `d 2003 12 32`, `d 2004 0 1`, `d 2004 1 0`, `d 1993 6 31`, `d 1993 7 0`, `d 2026 0 1`, `d 2026 1 0` und ähnlich; zwischen dem gültigen und dem mutierten Wert liegt kein gültiges Datum) und das Vertauschen der Argumente von `Wertung.und` in `abs48NochNichtAnzuwenden` (kommutativ). Die Sätze ohne brechenden Mutanten dieses Laufs betreffen nur die nicht mutierten Definitionen (Tabelle, Hilfsfunktionen). Handmutanten (mit `lake env lean` geprüft, alle getötet): eine Zeile mit zwei Stichtagen (`abs19/satz1`) oder `abs124` in die Liste `gleichfoermig` aufgenommen, `abs7/satz2` aus ihr entfernt, ein Tippfehler im Schlüssel (`abs193/satz2x`): brechen `gleichfoermig_in_tabelle` oder `ungleichfoermig_beispiele`; die Bedingung `gleichfoermig.contains` durch `true` ersetzt und `Datum.le` durch `Datum.lt` in `neuesRechtAnwendbar`: brechen `ungleichfoermig_beispiele` und `stichtag_beispiele`.

Nach der Zweitlesung lief `tools/mutiere.py` erneut für `gleichfoermig`, `atzAltesRechtErhalten` und `kggStattLitE` (`--def`): 41 Mutanten, 41 gültig, 33 getötet, 8 überlebt; keine Definition ohne Killer. Die 8 Überlebenden sind äquivalent: Datumsliterale mit einem Tag oder Monat außerhalb des Kalenders (`d 2003 13 31`, `d 2003 12 32`, `d 2004 0 1`, `d 2004 1 0`, `d 1997 12 32` und ähnlich; zwischen dem gültigen und dem mutierten Wert liegt kein gültiges Datum). Die Liste `gleichfoermig` hat jetzt 36 Einträge (ohne `abs73/satz1` und `abs189/satz2`); `ungleichfoermig_beispiele` bindet beide Ausschlüsse.
## Nicht modelliert

* @nicht-modelliert art7p79/abs10/satz2: Anmerkung des RIS (Abs 11 bis 13 aufgehoben), kein geltender Normtext.
* @nicht-modelliert art7p79/abs29/satz2: Anmerkung des RIS (Abs 30 aufgehoben), kein geltender Normtext.
* @nicht-modelliert art7p79/abs187/satz3: Anmerkung des RIS (Abs 188 nicht vergeben), kein geltender Normtext.
* @nicht-modelliert art7p79/abs95/satz1: Einleitung zu Z 1 und Z 2, die Tage stehen in den Ziffern.
* @nicht-modelliert art7p79/abs110/satz1: Satz ist durch einen Zeilenumbruch in der Fundstelle vom folgenden Satz getrennt; das Inkrafttretensdatum (1. Jänner 2011) steht im folgenden Satz und ist dort erfasst.
* @nicht-modelliert art7p79/abs129/satz2: Anordnung, dass die genannten Änderungen wegen Abs 130 nicht in Kraft treten; kein Datum, keine Rechenregel.
* @nicht-modelliert art7p79/abs148/satz2: Richtigstellung eines Zitats (Redaktionsversehen: statt der §§ 76 und 78 AVG die §§ 76 bis 78 AVG) für § 70 Abs 2; Textkorrektur ohne Datum und ohne Rechenregel.
* @nicht-modelliert art7p79/abs195: Inkrafttreten der Änderungen an § 21 (BGBl. I Nr. 137/2026) zum 1. Jänner 2026 und 2027.
* Abs 17, Abs 4 Satz 2, Abs 6 und Abs 21 stehen als Funktionen (`inkraftNachKundmachung`, `verordnungFruehestensErlassbar`), weil der Tag der Kundmachung nicht im Text steht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 79 AlVG (Inkrafttreten und Stichtage, Tabelle), VwGH Ra 2024/08/0081, Ra 2020/08/0187, 2005/08/0105 | `termine_zeilenweise`, `termine_beispiele`, `ausserKraft_beispiele`, `stichtag_beispiele`, `datum_31_juni_ungueltig`, `kundmachung_beispiele`

namespace AustrianLawLean.AlVG.Inkrafttreten79

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Abkürzung für ein Datum aus Jahr, Monat und Tag. -/
def d (j m t : Nat) : Datum := ⟨j, m, t⟩

/-- Ein Eintrag zu einer Stelle von § 79. -/
structure Termin where
  /-- Der Schlüssel der Stelle in § 79 ohne Präfix, zum Beispiel `abs1`. -/
  stelle : String
  /-- Der erste Tag der Wirkung (`none`: der Satz nennt kein Inkrafttretensdatum). -/
  inkraft : Option Datum
  /-- Weitere Inkrafttretenstage im selben Satz (für Teile der Bestimmung). -/
  weitere : List Datum
  /-- Der letzte Tag, an dem die Bestimmung noch gilt (`none`: kein Außerkrafttreten). -/
  letzterTag : Option Datum
  /-- Die Stichtage der Anwendungsregel (der erste Eintrag ist der Hauptstichtag). Nur bei den Zeilen der Liste `gleichfoermig` gilt ab diesem Tag das neue, davor das alte Recht; bei den übrigen Zeilen bezeichnet der Tag zum Beispiel die weitergeltende Fassung, das Ende einer Geltung oder ein Geburtsdatum. -/
  anwendung : List Datum
  deriving DecidableEq, Repr

/-- Die Tabelle der Termine und Stichtage von § 79 AlVG.
    @key art7p79/abs1
    @key art7p79/abs2
    @key art7p79/abs3/satz1
    @key art7p79/abs4/satz1
    @key art7p79/abs5
    @key art7p79/abs7/satz1
    @key art7p79/abs7/satz2
    @key art7p79/abs7/satz3
    @key art7p79/abs8
    @key art7p79/abs9
    @key art7p79/abs10/satz1
    @key art7p79/abs14
    @key art7p79/abs15
    @key art7p79/abs16
    @key art7p79/abs18
    @key art7p79/abs19/satz1
    @key art7p79/abs19/satz2
    @key art7p79/abs19/satz3
    @key art7p79/abs20/satz1
    @key art7p79/abs20/satz2
    @key art7p79/abs22
    @key art7p79/abs23
    @key art7p79/abs24
    @key art7p79/abs25/satz1
    @key art7p79/abs25/satz2
    @key art7p79/abs26
    @key art7p79/abs27/satz1
    @key art7p79/abs27/satz2
    @key art7p79/abs28
    @key art7p79/abs29/satz1
    @key art7p79/abs31
    @key art7p79/abs32
    @key art7p79/abs33
    @key art7p79/abs34
    @key art7p79/abs35
    @key art7p79/abs36
    @key art7p79/abs37
    @key art7p79/abs38
    @key art7p79/abs39/satz1
    @key art7p79/abs39/satz2
    @key art7p79/abs39/satz3
    @key art7p79/abs39/satz5
    @key art7p79/abs40/satz1
    @key art7p79/abs40/satz2
    @key art7p79/abs40/satz3
    @key art7p79/abs40/satz4
    @key art7p79/abs41
    @key art7p79/abs42/satz1
    @key art7p79/abs42/satz2
    @key art7p79/abs42/satz3
    @key art7p79/abs43
    @key art7p79/abs44
    @key art7p79/abs45
    @key art7p79/abs46
    @key art7p79/abs47/satz1
    @key art7p79/abs48
    @key art7p79/abs49
    @key art7p79/abs50
    @key art7p79/abs51
    @key art7p79/abs52
    @key art7p79/abs53
    @key art7p79/abs54
    @key art7p79/abs55
    @key art7p79/abs56
    @key art7p79/abs57/satz1
    @key art7p79/abs57/satz2
    @key art7p79/abs58
    @key art7p79/abs59
    @key art7p79/abs60
    @key art7p79/abs61
    @key art7p79/abs62/satz1
    @key art7p79/abs62/satz2
    @key art7p79/abs63
    @key art7p79/abs64
    @key art7p79/abs65
    @key art7p79/abs66
    @key art7p79/abs67
    @key art7p79/abs68
    @key art7p79/abs69
    @key art7p79/abs70
    @key art7p79/abs71
    @key art7p79/abs72
    @key art7p79/abs73/satz1
    @key art7p79/abs73/satz2
    @key art7p79/abs74
    @key art7p79/abs75
    @key art7p79/abs76
    @key art7p79/abs77/satz1
    @key art7p79/abs77/satz2
    @key art7p79/abs78/satz1
    @key art7p79/abs78/satz2
    @key art7p79/abs79
    @key art7p79/abs80
    @key art7p79/abs81
    @key art7p79/abs82
    @key art7p79/abs83
    @key art7p79/abs84
    @key art7p79/abs85
    @key art7p79/abs86
    @key art7p79/abs87
    @key art7p79/abs88
    @key art7p79/abs89
    @key art7p79/abs90/satz1
    @key art7p79/abs90/satz2
    @key art7p79/abs91/satz1
    @key art7p79/abs91/satz2
    @key art7p79/abs92
    @key art7p79/abs93
    @key art7p79/abs94/satz1
    @key art7p79/abs94/satz2
    @key art7p79/abs95/z1
    @key art7p79/abs95/z2
    @key art7p79/abs96
    @key art7p79/abs97
    @key art7p79/abs98
    @key art7p79/abs99
    @key art7p79/abs100
    @key art7p79/abs101
    @key art7p79/abs102
    @key art7p79/abs103/satz1
    @key art7p79/abs103/satz2
    @key art7p79/abs104
    @key art7p79/abs105
    @key art7p79/abs106/satz1
    @key art7p79/abs106/satz2
    @key art7p79/abs107
    @key art7p79/abs108
    @key art7p79/abs109
    @key art7p79/abs110/satz2
    @key art7p79/abs111
    @key art7p79/abs112
    @key art7p79/abs113
    @key art7p79/abs114
    @key art7p79/abs115
    @key art7p79/abs116
    @key art7p79/abs117
    @key art7p79/abs118
    @key art7p79/abs119
    @key art7p79/abs120
    @key art7p79/abs121
    @key art7p79/abs122
    @key art7p79/abs123
    @key art7p79/abs124
    @key art7p79/abs125
    @key art7p79/abs126
    @key art7p79/abs127
    @key art7p79/abs128
    @key art7p79/abs129/satz1
    @key art7p79/abs130
    @key art7p79/abs131
    @key art7p79/abs132
    @key art7p79/abs133
    @key art7p79/abs134
    @key art7p79/abs135
    @key art7p79/abs136
    @key art7p79/abs137
    @key art7p79/abs138
    @key art7p79/abs139
    @key art7p79/abs140
    @key art7p79/abs141
    @key art7p79/abs142
    @key art7p79/abs143
    @key art7p79/abs144
    @key art7p79/abs145
    @key art7p79/abs146
    @key art7p79/abs147
    @key art7p79/abs148/satz1
    @key art7p79/abs149
    @key art7p79/abs150
    @key art7p79/abs151
    @key art7p79/abs152
    @key art7p79/abs153
    @key art7p79/abs154
    @key art7p79/abs155
    @key art7p79/abs156
    @key art7p79/abs157
    @key art7p79/abs158
    @key art7p79/abs159
    @key art7p79/abs160
    @key art7p79/abs161
    @key art7p79/abs162
    @key art7p79/abs163
    @key art7p79/abs164
    @key art7p79/abs165
    @key art7p79/abs166
    @key art7p79/abs167
    @key art7p79/abs168
    @key art7p79/abs169
    @key art7p79/abs170
    @key art7p79/abs171/satz1
    @key art7p79/abs171/satz2
    @key art7p79/abs171/satz3
    @key art7p79/abs171/satz4
    @key art7p79/abs172/satz1
    @key art7p79/abs172/satz2
    @key art7p79/abs172/satz3
    @key art7p79/abs173
    @key art7p79/abs174/satz1
    @key art7p79/abs174/satz2
    @key art7p79/abs174/satz3
    @key art7p79/abs175
    @key art7p79/abs176
    @key art7p79/abs177
    @key art7p79/abs178
    @key art7p79/abs179/satz1
    @key art7p79/abs179/satz2
    @key art7p79/abs180/satz1
    @key art7p79/abs181
    @key art7p79/abs182
    @key art7p79/abs183
    @key art7p79/abs184/satz1
    @key art7p79/abs184/satz2
    @key art7p79/abs185
    @key art7p79/abs186
    @key art7p79/abs187/satz1
    @key art7p79/abs187/satz2
    @key art7p79/abs189/satz1
    @key art7p79/abs189/satz2
    @key art7p79/abs189/satz3
    @key art7p79/abs189/satz4
    @key art7p79/abs190
    @key art7p79/abs191
    @key art7p79/abs192
    @key art7p79/abs193/satz1
    @key art7p79/abs193/satz2
    @key art7p79/abs194/satz1 -/
def termine : List Termin :=
  [ ⟨"abs1", some (d 1993 1 1), [], none, []⟩,
    ⟨"abs2", some (d 1993 1 1), [], none, []⟩,
    ⟨"abs3/satz1", some (d 1993 7 1), [], none, []⟩,
    ⟨"abs4/satz1", some (d 1994 1 1), [], none, []⟩,
    ⟨"abs5", some (d 1993 8 1), [], none, []⟩,
    ⟨"abs7/satz1", some (d 1994 1 1), [], none, []⟩,
    ⟨"abs7/satz2", none, [], none, [(d 1994 1 1)]⟩,
    ⟨"abs7/satz3", none, [], none, [(d 1994 1 1)]⟩,
    ⟨"abs8", some (d 1995 1 1), [], none, []⟩,
    ⟨"abs9", some (d 1994 1 1), [], none, []⟩,
    ⟨"abs10/satz1", some (d 1994 7 1), [], none, []⟩,
    ⟨"abs14", some (d 1994 7 1), [], none, [(d 1994 7 1)]⟩,
    ⟨"abs15", some (d 1994 7 1), [], none, []⟩,
    ⟨"abs16", some (d 1995 1 1), [], none, []⟩,
    ⟨"abs18", some (d 1995 5 1), [], none, []⟩,
    ⟨"abs19/satz1", some (d 1995 5 1), [], none, [(d 1995 5 1), (d 1996 1 1)]⟩,
    ⟨"abs19/satz2", none, [], none, [(d 1995 5 1)]⟩,
    ⟨"abs19/satz3", none, [], none, [(d 1996 1 1)]⟩,
    ⟨"abs20/satz1", some (d 1996 1 1), [], none, [(d 1996 1 1)]⟩,
    ⟨"abs20/satz2", none, [], none, [(d 1996 1 1)]⟩,
    ⟨"abs22", some (d 1996 1 1), [], none, []⟩,
    ⟨"abs23", some (d 1996 4 1), [], none, []⟩,
    ⟨"abs24", some (d 1996 1 1), [], none, []⟩,
    ⟨"abs25/satz1", some (d 1996 5 1), [], none, []⟩,
    ⟨"abs25/satz2", none, [], none, [(d 1996 5 1)]⟩,
    ⟨"abs26", some (d 1996 7 1), [], none, [(d 1996 7 1)]⟩,
    ⟨"abs27/satz1", some (d 1996 5 1), [], some (d 1997 12 31), []⟩,
    ⟨"abs27/satz2", some (d 1998 1 1), [], none, []⟩,
    ⟨"abs28", some (d 1996 5 1), [], none, [(d 1996 5 1)]⟩,
    ⟨"abs29/satz1", some (d 1996 7 1), [], none, []⟩,
    ⟨"abs31", none, [], some (d 1996 4 30), []⟩,
    ⟨"abs32", some (d 1996 4 1), [], none, []⟩,
    ⟨"abs33", some (d 1996 5 1), [], none, []⟩,
    ⟨"abs34", some (d 1996 8 1), [], none, []⟩,
    ⟨"abs35", some (d 1996 7 1), [], none, []⟩,
    ⟨"abs36", some (d 1997 1 1), [], none, []⟩,
    ⟨"abs37", some (d 1995 5 1), [], none, []⟩,
    ⟨"abs38", some (d 1997 1 1), [], none, []⟩,
    ⟨"abs39/satz1", some (d 1997 7 1), [], none, []⟩,
    ⟨"abs39/satz2", none, [], none, [(d 1997 7 1)]⟩,
    ⟨"abs39/satz3", none, [], none, [(d 1998 1 1)]⟩,
    ⟨"abs39/satz5", none, [], none, [(d 1998 1 1)]⟩,
    ⟨"abs40/satz1", some (d 1998 1 1), [], none, [(d 1998 1 1)]⟩,
    ⟨"abs40/satz2", some (d 1998 4 1), [], none, [(d 1998 3 31)]⟩,
    ⟨"abs40/satz3", none, [], none, [(d 1998 3 31)]⟩,
    ⟨"abs40/satz4", some (d 1997 7 1), [], none, []⟩,
    ⟨"abs41", some (d 1998 1 1), [], none, []⟩,
    ⟨"abs42/satz1", some (d 1998 1 1), [], none, []⟩,
    ⟨"abs42/satz2", some (d 1998 1 1), [], none, [(d 1998 1 1)]⟩,
    ⟨"abs42/satz3", some (d 1998 1 1), [], none, [(d 1998 1 1)]⟩,
    ⟨"abs43", some (d 1998 1 1), [], none, []⟩,
    ⟨"abs44", some (d 1998 1 1), [], none, []⟩,
    ⟨"abs45", some (d 1998 8 1), [], none, []⟩,
    ⟨"abs46", some (d 1998 10 1), [], none, []⟩,
    ⟨"abs47/satz1", some (d 1998 4 1), [], none, [(d 1998 4 1)]⟩,
    ⟨"abs48", some (d 2000 1 1), [], none, []⟩,
    ⟨"abs49", some (d 1999 1 1), [], none, []⟩,
    ⟨"abs50", some (d 2000 1 1), [], none, [(d 2000 1 1)]⟩,
    ⟨"abs51", some (d 1999 7 1), [], none, []⟩,
    ⟨"abs52", some (d 1999 8 1), [], none, [(d 1999 8 1)]⟩,
    ⟨"abs53", some (d 2000 1 1), [], none, []⟩,
    ⟨"abs54", some (d 2001 1 1), [], none, []⟩,
    ⟨"abs55", some (d 2000 7 1), [], none, []⟩,
    ⟨"abs56", some (d 2000 7 1), [], none, []⟩,
    ⟨"abs57/satz1", some (d 2000 10 1), [], none, [(d 2000 10 1)]⟩,
    ⟨"abs57/satz2", none, [], none, [(d 2000 10 1)]⟩,
    ⟨"abs58", some (d 2000 10 1), [], none, []⟩,
    ⟨"abs59", some (d 2000 10 1), [], none, [(d 2000 10 1)]⟩,
    ⟨"abs60", some (d 2001 1 1), [], none, [(d 2001 1 1)]⟩,
    ⟨"abs61", some (d 2001 1 1), [], none, []⟩,
    ⟨"abs62/satz1", some (d 2001 1 1), [], none, [(d 2001 1 1)]⟩,
    ⟨"abs62/satz2", none, [], none, [(d 2002 1 1)]⟩,
    ⟨"abs63", some (d 2001 1 1), [], none, [(d 2001 1 1)]⟩,
    ⟨"abs64", some (d 2001 1 1), [], none, []⟩,
    ⟨"abs65", some (d 2002 1 1), [], none, []⟩,
    ⟨"abs66", some (d 2002 1 1), [], none, []⟩,
    ⟨"abs67", some (d 2002 7 1), [], none, []⟩,
    ⟨"abs68", some (d 2002 7 1), [], none, []⟩,
    ⟨"abs69", some (d 2002 7 1), [], none, []⟩,
    ⟨"abs70", some (d 2003 7 1), [], none, []⟩,
    ⟨"abs71", some (d 2003 7 1), [], none, [(d 2003 7 1)]⟩,
    ⟨"abs72", some (d 2004 1 1), [], none, []⟩,
    ⟨"abs73/satz1", some (d 2004 1 1), [], none, [(d 2004 1 1)]⟩,
    ⟨"abs73/satz2", none, [], none, [(d 2004 1 1)]⟩,
    ⟨"abs74", some (d 2004 1 1), [], none, []⟩,
    ⟨"abs75", some (d 2004 5 1), [], none, [(d 2004 5 1)]⟩,
    ⟨"abs76", some (d 2004 8 1), [], none, []⟩,
    ⟨"abs77/satz1", some (d 2004 8 1), [], none, [(d 2004 8 1)]⟩,
    ⟨"abs77/satz2", none, [], none, [(d 2004 8 1)]⟩,
    ⟨"abs78/satz1", some (d 2005 1 1), [], none, [(d 2005 1 1)]⟩,
    ⟨"abs78/satz2", none, [], none, [(d 2005 1 1)]⟩,
    ⟨"abs79", some (d 2005 1 1), [], none, []⟩,
    ⟨"abs80", some (d 2004 1 1), [], none, []⟩,
    ⟨"abs81", some (d 2005 1 1), [], none, []⟩,
    ⟨"abs82", some (d 2005 1 1), [], none, [(d 2005 1 1)]⟩,
    ⟨"abs83", some (d 2005 1 1), [], none, []⟩,
    ⟨"abs84", some (d 2005 7 1), [], none, []⟩,
    ⟨"abs85", some (d 2005 8 1), [], none, []⟩,
    ⟨"abs86", some (d 2006 1 1), [], none, []⟩,
    ⟨"abs87", some (d 2006 1 1), [], none, []⟩,
    ⟨"abs88", some (d 2006 1 1), [], none, []⟩,
    ⟨"abs89", some (d 2006 7 1), [], none, []⟩,
    ⟨"abs90/satz1", some (d 2006 7 1), [], none, []⟩,
    ⟨"abs90/satz2", some (d 2005 1 1), [], none, []⟩,
    ⟨"abs91/satz1", some (d 2008 1 1), [], none, []⟩,
    ⟨"abs91/satz2", none, [], none, [(d 2008 1 1)]⟩,
    ⟨"abs92", some (d 2008 1 1), [], none, [(d 2008 1 1)]⟩,
    ⟨"abs93", some (d 2008 1 1), [], none, [(d 2008 1 1)]⟩,
    ⟨"abs94/satz1", some (d 2009 1 1), [], none, [(d 2009 1 1)]⟩,
    ⟨"abs94/satz2", none, [], none, [(d 2009 1 1)]⟩,
    ⟨"abs95/z1", some (d 2008 1 1), [], none, []⟩,
    ⟨"abs95/z2", some (d 2009 1 1), [], none, []⟩,
    ⟨"abs96", some (d 2008 7 1), [], none, []⟩,
    ⟨"abs97", some (d 2008 7 1), [], none, [(d 2008 7 1)]⟩,
    ⟨"abs98", some (d 2009 1 1), [], none, [(d 2009 1 1)]⟩,
    ⟨"abs99", some (d 2009 2 1), [], none, []⟩,
    ⟨"abs100", some (d 2009 6 1), [], none, []⟩,
    ⟨"abs101", some (d 2009 8 1), [], none, []⟩,
    ⟨"abs102", some (d 2009 9 1), [], none, []⟩,
    ⟨"abs103/satz1", some (d 2009 9 1), [], none, [(d 2009 9 1)]⟩,
    ⟨"abs103/satz2", none, [], none, [(d 2009 9 1), (d 2010 1 1)]⟩,
    ⟨"abs104", some (d 2010 7 1), [], none, []⟩,
    ⟨"abs105", some (d 2010 1 1), [], none, []⟩,
    ⟨"abs106/satz1", some (d 2010 8 1), [], none, []⟩,
    ⟨"abs106/satz2", some (d 2010 8 1), [(d 2009 8 1)], none, [(d 2011 1 1)]⟩,
    ⟨"abs107", some (d 2010 9 1), [], none, []⟩,
    ⟨"abs108", some (d 2010 9 1), [], none, []⟩,
    ⟨"abs109", some (d 2010 7 1), [], none, []⟩,
    ⟨"abs110/satz2", some (d 2011 1 1), [], none, []⟩,
    ⟨"abs111", some (d 2011 1 1), [], none, [(d 2011 1 1)]⟩,
    ⟨"abs112", some (d 2011 1 1), [], none, [(d 2011 1 1)]⟩,
    ⟨"abs113", some (d 2011 1 1), [], none, [(d 2011 1 1)]⟩,
    ⟨"abs114", some (d 2011 5 1), [], none, []⟩,
    ⟨"abs115", some (d 2011 7 1), [], none, []⟩,
    ⟨"abs116", some (d 2011 7 1), [], none, []⟩,
    ⟨"abs117", some (d 2011 1 1), [], none, []⟩,
    ⟨"abs118", some (d 2011 7 1), [], none, []⟩,
    ⟨"abs119", some (d 2012 1 1), [], none, []⟩,
    ⟨"abs120", some (d 2012 6 1), [], none, []⟩,
    ⟨"abs121", some (d 2013 1 1), [], none, []⟩,
    ⟨"abs122", some (d 2013 1 1), [], none, [(d 2013 1 1)]⟩,
    ⟨"abs123", some (d 2013 1 1), [], none, [(d 2013 1 1)]⟩,
    ⟨"abs124", some (d 2013 1 1), [], none, [(d 1953 1 1)]⟩,
    ⟨"abs125", some (d 2013 1 1), [], none, [(d 2013 1 1)]⟩,
    ⟨"abs126", some (d 2013 1 1), [], none, []⟩,
    ⟨"abs127", some (d 2013 1 1), [], none, [(d 2013 1 1)]⟩,
    ⟨"abs128", some (d 2013 7 1), [], none, []⟩,
    ⟨"abs129/satz1", some (d 2014 1 1), [], none, []⟩,
    ⟨"abs130", some (d 2013 7 1), [(d 2014 1 1)], none, []⟩,
    ⟨"abs131", some (d 2013 7 1), [], none, []⟩,
    ⟨"abs132", some (d 2013 7 1), [], none, [(d 2013 7 1)]⟩,
    ⟨"abs133", some (d 2014 1 1), [], none, []⟩,
    ⟨"abs134", some (d 2013 1 1), [], none, []⟩,
    ⟨"abs135", some (d 2013 7 1), [], none, []⟩,
    ⟨"abs136", some (d 2014 1 1), [], none, [(d 2014 1 1)]⟩,
    ⟨"abs137", some (d 2015 1 1), [], none, []⟩,
    ⟨"abs138", some (d 2013 1 1), [], none, []⟩,
    ⟨"abs139", some (d 2014 1 1), [], none, []⟩,
    ⟨"abs140", some (d 1999 1 1), [], none, []⟩,
    ⟨"abs141", some (d 2014 1 1), [], none, []⟩,
    ⟨"abs142", some (d 2014 7 1), [], none, []⟩,
    ⟨"abs143", some (d 2015 1 1), [], none, []⟩,
    ⟨"abs144", some (d 2014 1 1), [], none, []⟩,
    ⟨"abs145", some (d 2015 1 1), [], none, []⟩,
    ⟨"abs146", some (d 2017 1 1), [], none, []⟩,
    ⟨"abs147", some (d 2020 7 1), [], none, [(d 2020 7 1)]⟩,
    ⟨"abs148/satz1", some (d 2016 1 1), [], none, []⟩,
    ⟨"abs149", some (d 2016 1 1), [], none, []⟩,
    ⟨"abs150", some (d 2016 1 1), [], none, [(d 2016 1 1)]⟩,
    ⟨"abs151", some (d 2016 1 1), [], none, []⟩,
    ⟨"abs152", some (d 2016 1 1), [], none, []⟩,
    ⟨"abs153", some (d 2016 1 1), [], none, [(d 2016 1 1)]⟩,
    ⟨"abs154", some (d 2017 3 1), [], none, []⟩,
    ⟨"abs155", some (d 2017 1 1), [], none, []⟩,
    ⟨"abs156", some (d 2017 7 1), [], none, []⟩,
    ⟨"abs157", some (d 2017 1 1), [], none, []⟩,
    ⟨"abs158", some (d 2017 1 1), [], none, []⟩,
    ⟨"abs159", some (d 2017 5 1), [], none, [(d 2017 5 1)]⟩,
    ⟨"abs160", some (d 2017 5 1), [], none, [(d 2017 5 1)]⟩,
    ⟨"abs161", some (d 2018 7 1), [], none, [(d 2018 7 1)]⟩,
    ⟨"abs162", some (d 2019 1 1), [], none, []⟩,
    ⟨"abs163", some (d 2018 1 8), [], none, []⟩,
    ⟨"abs164", some (d 2020 1 1), [], none, []⟩,
    ⟨"abs165", some (d 2020 3 15), [], none, []⟩,
    ⟨"abs166", some (d 2020 3 16), [], none, []⟩,
    ⟨"abs167", some (d 2020 9 1), [], none, []⟩,
    ⟨"abs168", some (d 2020 3 16), [], some (d 2024 12 31), []⟩,
    ⟨"abs169", some (d 2020 10 1), [], some (d 2023 12 31), []⟩,
    ⟨"abs170", some (d 2020 10 1), [], none, []⟩,
    ⟨"abs171/satz1", some (d 2021 1 1), [], some (d 2021 6 30), []⟩,
    ⟨"abs171/satz2", some (d 2021 1 1), [], some (d 2021 3 31), []⟩,
    ⟨"abs171/satz3", some (d 2021 1 1), [], some (d 2021 3 31), []⟩,
    ⟨"abs171/satz4", some (d 2021 2 1), [], some (d 2021 3 31), []⟩,
    ⟨"abs172/satz1", some (d 2021 4 1), [], some (d 2021 6 30), []⟩,
    ⟨"abs172/satz2", some (d 2021 4 1), [], some (d 2021 6 30), []⟩,
    ⟨"abs172/satz3", some (d 2021 4 1), [], some (d 2021 6 30), []⟩,
    ⟨"abs173", some (d 2021 7 1), [], some (d 2021 12 31), []⟩,
    ⟨"abs174/satz1", some (d 2021 7 1), [], some (d 2021 9 30), []⟩,
    ⟨"abs174/satz2", some (d 2021 7 1), [], some (d 2021 9 30), []⟩,
    ⟨"abs174/satz3", some (d 2021 7 1), [], some (d 2021 9 30), []⟩,
    ⟨"abs175", some (d 2021 10 1), [], none, []⟩,
    ⟨"abs176", some (d 2022 1 1), [], none, []⟩,
    ⟨"abs177", some (d 2022 3 1), [], none, []⟩,
    ⟨"abs178", some (d 2022 9 1), [], none, []⟩,
    ⟨"abs179/satz1", some (d 2022 10 1), [], none, []⟩,
    ⟨"abs179/satz2", some (d 2023 1 1), [], none, []⟩,
    ⟨"abs180/satz1", some (d 2023 1 1), [], none, []⟩,
    ⟨"abs181", some (d 2024 1 1), [], none, []⟩,
    ⟨"abs182", some (d 2024 1 1), [], none, []⟩,
    ⟨"abs183", some (d 2024 7 1), [], none, []⟩,
    ⟨"abs184/satz1", some (d 2025 7 1), [], none, []⟩,
    ⟨"abs184/satz2", some (d 2024 7 1), [], none, []⟩,
    ⟨"abs185", some (d 2024 1 1), [], none, []⟩,
    ⟨"abs186", some (d 2025 4 1), [], none, []⟩,
    ⟨"abs187/satz1", some (d 2026 1 1), [], some (d 2025 12 31), []⟩,
    ⟨"abs187/satz2", some (d 2027 1 1), [], none, []⟩,
    ⟨"abs189/satz1", some (d 2026 1 1), [], none, []⟩,
    ⟨"abs189/satz2", none, [], none, [(d 2026 1 1)]⟩,
    ⟨"abs189/satz3", none, [], none, [(d 2026 1 1)]⟩,
    ⟨"abs189/satz4", none, [], none, [(d 2026 1 1)]⟩,
    ⟨"abs190", some (d 2025 7 1), [], none, []⟩,
    ⟨"abs191", some (d 2026 1 1), [], none, []⟩,
    ⟨"abs192", some (d 2026 1 1), [], none, []⟩,
    ⟨"abs193/satz1", some (d 2027 1 1), [], none, []⟩,
    ⟨"abs193/satz2", some (d 2026 9 1), [], none, [(d 2026 9 1)]⟩,
    ⟨"abs194/satz1", some (d 2026 11 1), [], none, [(d 2026 11 1)]⟩ ]

/-- Der Eintrag zu einer Stelle, falls die Tabelle ihn führt. -/
def termin (stelle : String) : Option Termin := termine.find? (fun t => t.stelle == stelle)

/-- Ist die Bestimmung am Tag in Kraft getreten? `none`: der Eintrag nennt kein Inkrafttretensdatum. -/
def inKraftGetreten (t : Termin) (tag : Datum) : Option Bool := t.inkraft.map (fun e => Datum.le e tag)

/-- Ist die Bestimmung am Tag schon außer Kraft getreten (der letzte Geltungstag liegt davor)? `none`: kein Außerkrafttreten. -/
def ausserKraftGetreten (t : Termin) (tag : Datum) : Option Bool := t.letzterTag.map (fun l => Datum.lt l tag)

/-- Die Zeilen, die nachgewiesen gleichförmig sind: genau ein Stichtag, an dem für den Sachverhalt (Geltendmachung, Anfall, Geburt, Laufzeitbeginn, Zeitraum und so weiter, je nach Zeile) das neue Recht ab dem
    Stichtag gilt und davor das alte. Nicht aufgenommen sind Zeilen, deren Stichtag die weiterhin geltende Fassung für die übrigen Fälle bezeichnet (zum Beispiel Abs 40 Satz 3, Abs 7 Satz 3), das Ende einer
    Geltung (Abs 39 Satz 3 und 5), ein Geburtsdatum der Personen (Abs 124), mehrere Stichtage (Abs 19, 103), Zeilen mit Ausnahmen im selben Satz (Abs 73 Satz 1 wegen Satz 2) und Zeilen, die nur für eine Art der Vereinbarung gelten (Abs 189 Satz 2: nur kontinuierliche Altersteilzeitvereinbarungen). -/
def gleichfoermig : List String :=
  [ "abs7/satz2", "abs14", "abs20/satz1", "abs25/satz2", "abs26", "abs28", "abs40/satz1", "abs42/satz2", "abs42/satz3", "abs50", "abs52", "abs57/satz1", "abs59",
    "abs62/satz1", "abs63", "abs71", "abs75", "abs77/satz1", "abs78/satz1", "abs92", "abs97", "abs98", "abs103/satz1", "abs111", "abs112", "abs113",
    "abs122", "abs123", "abs125", "abs127", "abs150", "abs153", "abs161", "abs189/satz4", "abs193/satz2", "abs194/satz1" ]

/-- Gilt für einen Sachverhalt am Tag das neue Recht (Hauptstichtag)? `none`: die Zeile ist nicht als gleichförmig nachgewiesen (`gleichfoermig`) oder hat keine Anwendungsregel. -/
def neuesRechtAnwendbar (t : Termin) (sachverhalt : Datum) : Option Bool :=
  if gleichfoermig.contains t.stelle then t.anwendung.head?.map (fun g => Datum.le g sachverhalt) else none

/-- **Satz (Schutz der Gleichförmigkeit):** Jede Zeile der Liste steht in der Tabelle und hat genau einen Stichtag; die Liste hat 36 Einträge (so fällt jede Änderung der Liste auf). -/
theorem gleichfoermig_in_tabelle :
    gleichfoermig.all (fun s => match termin s with | some t => t.anwendung.length == 1 | none => false) = true ∧ gleichfoermig.length = 36 := by
  decide +kernel

/-- Liegt der Tag im Zeitraum von `inkraft` bis `letzterTag` des Eintrags? -/
def imZeitraum (t : Termin) (tag : Datum) : Bool :=
  match t.inkraft, t.letzterTag with
  | some e, some l => Datum.le e tag && Datum.le tag l
  | _, _ => false

/-- **Satz (Zeitraum, beidseitig):** Eine Zeile mit beiden Tagen (Abs 171 Satz 4: 1. 2. bis 31. 3. 2021) trifft den ersten und den letzten Tag, nicht den Vortag und nicht den Folgetag; eine Zeile ohne Außerkrafttreten
    (Abs 1) trifft nie. -/
theorem zeitraum_beispiele :
    (termin "abs171/satz4").map (fun t => (imZeitraum t (d 2021 1 31), imZeitraum t (d 2021 2 1), imZeitraum t (d 2021 3 31), imZeitraum t (d 2021 4 1))) =
      some (false, true, true, false) ∧
    (termin "abs1").map (fun t => imZeitraum t (d 1995 1 1)) = some false := by
  decide +kernel

/-- Datum als JJJJMMTT, für die Tabellenprüfung. -/
def nr (x : Datum) : Nat := x.jahr * 10000 + x.monat * 100 + x.tag

/-- **Satz (Tabelle Zeile für Zeile, Datum als JJJJMMTT):** Jede Zeile der Tabelle führt genau die im RIS-Text gelesenen Tage; so bindet jedes Datum der Tabelle. -/
theorem termine_zeilenweise :
    termine.map (fun t => (t.stelle, t.inkraft.map nr, t.weitere.map nr, t.letzterTag.map nr, t.anwendung.map nr)) =
  [ ("abs1", some 19930101, [], none, []),
    ("abs2", some 19930101, [], none, []),
    ("abs3/satz1", some 19930701, [], none, []),
    ("abs4/satz1", some 19940101, [], none, []),
    ("abs5", some 19930801, [], none, []),
    ("abs7/satz1", some 19940101, [], none, []),
    ("abs7/satz2", none, [], none, [19940101]),
    ("abs7/satz3", none, [], none, [19940101]),
    ("abs8", some 19950101, [], none, []),
    ("abs9", some 19940101, [], none, []),
    ("abs10/satz1", some 19940701, [], none, []),
    ("abs14", some 19940701, [], none, [19940701]),
    ("abs15", some 19940701, [], none, []),
    ("abs16", some 19950101, [], none, []),
    ("abs18", some 19950501, [], none, []),
    ("abs19/satz1", some 19950501, [], none, [19950501, 19960101]),
    ("abs19/satz2", none, [], none, [19950501]),
    ("abs19/satz3", none, [], none, [19960101]),
    ("abs20/satz1", some 19960101, [], none, [19960101]),
    ("abs20/satz2", none, [], none, [19960101]),
    ("abs22", some 19960101, [], none, []),
    ("abs23", some 19960401, [], none, []),
    ("abs24", some 19960101, [], none, []),
    ("abs25/satz1", some 19960501, [], none, []),
    ("abs25/satz2", none, [], none, [19960501]),
    ("abs26", some 19960701, [], none, [19960701]),
    ("abs27/satz1", some 19960501, [], some 19971231, []),
    ("abs27/satz2", some 19980101, [], none, []),
    ("abs28", some 19960501, [], none, [19960501]),
    ("abs29/satz1", some 19960701, [], none, []),
    ("abs31", none, [], some 19960430, []),
    ("abs32", some 19960401, [], none, []),
    ("abs33", some 19960501, [], none, []),
    ("abs34", some 19960801, [], none, []),
    ("abs35", some 19960701, [], none, []),
    ("abs36", some 19970101, [], none, []),
    ("abs37", some 19950501, [], none, []),
    ("abs38", some 19970101, [], none, []),
    ("abs39/satz1", some 19970701, [], none, []),
    ("abs39/satz2", none, [], none, [19970701]),
    ("abs39/satz3", none, [], none, [19980101]),
    ("abs39/satz5", none, [], none, [19980101]),
    ("abs40/satz1", some 19980101, [], none, [19980101]),
    ("abs40/satz2", some 19980401, [], none, [19980331]),
    ("abs40/satz3", none, [], none, [19980331]),
    ("abs40/satz4", some 19970701, [], none, []),
    ("abs41", some 19980101, [], none, []),
    ("abs42/satz1", some 19980101, [], none, []),
    ("abs42/satz2", some 19980101, [], none, [19980101]),
    ("abs42/satz3", some 19980101, [], none, [19980101]),
    ("abs43", some 19980101, [], none, []),
    ("abs44", some 19980101, [], none, []),
    ("abs45", some 19980801, [], none, []),
    ("abs46", some 19981001, [], none, []),
    ("abs47/satz1", some 19980401, [], none, [19980401]),
    ("abs48", some 20000101, [], none, []),
    ("abs49", some 19990101, [], none, []),
    ("abs50", some 20000101, [], none, [20000101]),
    ("abs51", some 19990701, [], none, []),
    ("abs52", some 19990801, [], none, [19990801]),
    ("abs53", some 20000101, [], none, []),
    ("abs54", some 20010101, [], none, []),
    ("abs55", some 20000701, [], none, []),
    ("abs56", some 20000701, [], none, []),
    ("abs57/satz1", some 20001001, [], none, [20001001]),
    ("abs57/satz2", none, [], none, [20001001]),
    ("abs58", some 20001001, [], none, []),
    ("abs59", some 20001001, [], none, [20001001]),
    ("abs60", some 20010101, [], none, [20010101]),
    ("abs61", some 20010101, [], none, []),
    ("abs62/satz1", some 20010101, [], none, [20010101]),
    ("abs62/satz2", none, [], none, [20020101]),
    ("abs63", some 20010101, [], none, [20010101]),
    ("abs64", some 20010101, [], none, []),
    ("abs65", some 20020101, [], none, []),
    ("abs66", some 20020101, [], none, []),
    ("abs67", some 20020701, [], none, []),
    ("abs68", some 20020701, [], none, []),
    ("abs69", some 20020701, [], none, []),
    ("abs70", some 20030701, [], none, []),
    ("abs71", some 20030701, [], none, [20030701]),
    ("abs72", some 20040101, [], none, []),
    ("abs73/satz1", some 20040101, [], none, [20040101]),
    ("abs73/satz2", none, [], none, [20040101]),
    ("abs74", some 20040101, [], none, []),
    ("abs75", some 20040501, [], none, [20040501]),
    ("abs76", some 20040801, [], none, []),
    ("abs77/satz1", some 20040801, [], none, [20040801]),
    ("abs77/satz2", none, [], none, [20040801]),
    ("abs78/satz1", some 20050101, [], none, [20050101]),
    ("abs78/satz2", none, [], none, [20050101]),
    ("abs79", some 20050101, [], none, []),
    ("abs80", some 20040101, [], none, []),
    ("abs81", some 20050101, [], none, []),
    ("abs82", some 20050101, [], none, [20050101]),
    ("abs83", some 20050101, [], none, []),
    ("abs84", some 20050701, [], none, []),
    ("abs85", some 20050801, [], none, []),
    ("abs86", some 20060101, [], none, []),
    ("abs87", some 20060101, [], none, []),
    ("abs88", some 20060101, [], none, []),
    ("abs89", some 20060701, [], none, []),
    ("abs90/satz1", some 20060701, [], none, []),
    ("abs90/satz2", some 20050101, [], none, []),
    ("abs91/satz1", some 20080101, [], none, []),
    ("abs91/satz2", none, [], none, [20080101]),
    ("abs92", some 20080101, [], none, [20080101]),
    ("abs93", some 20080101, [], none, [20080101]),
    ("abs94/satz1", some 20090101, [], none, [20090101]),
    ("abs94/satz2", none, [], none, [20090101]),
    ("abs95/z1", some 20080101, [], none, []),
    ("abs95/z2", some 20090101, [], none, []),
    ("abs96", some 20080701, [], none, []),
    ("abs97", some 20080701, [], none, [20080701]),
    ("abs98", some 20090101, [], none, [20090101]),
    ("abs99", some 20090201, [], none, []),
    ("abs100", some 20090601, [], none, []),
    ("abs101", some 20090801, [], none, []),
    ("abs102", some 20090901, [], none, []),
    ("abs103/satz1", some 20090901, [], none, [20090901]),
    ("abs103/satz2", none, [], none, [20090901, 20100101]),
    ("abs104", some 20100701, [], none, []),
    ("abs105", some 20100101, [], none, []),
    ("abs106/satz1", some 20100801, [], none, []),
    ("abs106/satz2", some 20100801, [20090801], none, [20110101]),
    ("abs107", some 20100901, [], none, []),
    ("abs108", some 20100901, [], none, []),
    ("abs109", some 20100701, [], none, []),
    ("abs110/satz2", some 20110101, [], none, []),
    ("abs111", some 20110101, [], none, [20110101]),
    ("abs112", some 20110101, [], none, [20110101]),
    ("abs113", some 20110101, [], none, [20110101]),
    ("abs114", some 20110501, [], none, []),
    ("abs115", some 20110701, [], none, []),
    ("abs116", some 20110701, [], none, []),
    ("abs117", some 20110101, [], none, []),
    ("abs118", some 20110701, [], none, []),
    ("abs119", some 20120101, [], none, []),
    ("abs120", some 20120601, [], none, []),
    ("abs121", some 20130101, [], none, []),
    ("abs122", some 20130101, [], none, [20130101]),
    ("abs123", some 20130101, [], none, [20130101]),
    ("abs124", some 20130101, [], none, [19530101]),
    ("abs125", some 20130101, [], none, [20130101]),
    ("abs126", some 20130101, [], none, []),
    ("abs127", some 20130101, [], none, [20130101]),
    ("abs128", some 20130701, [], none, []),
    ("abs129/satz1", some 20140101, [], none, []),
    ("abs130", some 20130701, [20140101], none, []),
    ("abs131", some 20130701, [], none, []),
    ("abs132", some 20130701, [], none, [20130701]),
    ("abs133", some 20140101, [], none, []),
    ("abs134", some 20130101, [], none, []),
    ("abs135", some 20130701, [], none, []),
    ("abs136", some 20140101, [], none, [20140101]),
    ("abs137", some 20150101, [], none, []),
    ("abs138", some 20130101, [], none, []),
    ("abs139", some 20140101, [], none, []),
    ("abs140", some 19990101, [], none, []),
    ("abs141", some 20140101, [], none, []),
    ("abs142", some 20140701, [], none, []),
    ("abs143", some 20150101, [], none, []),
    ("abs144", some 20140101, [], none, []),
    ("abs145", some 20150101, [], none, []),
    ("abs146", some 20170101, [], none, []),
    ("abs147", some 20200701, [], none, [20200701]),
    ("abs148/satz1", some 20160101, [], none, []),
    ("abs149", some 20160101, [], none, []),
    ("abs150", some 20160101, [], none, [20160101]),
    ("abs151", some 20160101, [], none, []),
    ("abs152", some 20160101, [], none, []),
    ("abs153", some 20160101, [], none, [20160101]),
    ("abs154", some 20170301, [], none, []),
    ("abs155", some 20170101, [], none, []),
    ("abs156", some 20170701, [], none, []),
    ("abs157", some 20170101, [], none, []),
    ("abs158", some 20170101, [], none, []),
    ("abs159", some 20170501, [], none, [20170501]),
    ("abs160", some 20170501, [], none, [20170501]),
    ("abs161", some 20180701, [], none, [20180701]),
    ("abs162", some 20190101, [], none, []),
    ("abs163", some 20180108, [], none, []),
    ("abs164", some 20200101, [], none, []),
    ("abs165", some 20200315, [], none, []),
    ("abs166", some 20200316, [], none, []),
    ("abs167", some 20200901, [], none, []),
    ("abs168", some 20200316, [], some 20241231, []),
    ("abs169", some 20201001, [], some 20231231, []),
    ("abs170", some 20201001, [], none, []),
    ("abs171/satz1", some 20210101, [], some 20210630, []),
    ("abs171/satz2", some 20210101, [], some 20210331, []),
    ("abs171/satz3", some 20210101, [], some 20210331, []),
    ("abs171/satz4", some 20210201, [], some 20210331, []),
    ("abs172/satz1", some 20210401, [], some 20210630, []),
    ("abs172/satz2", some 20210401, [], some 20210630, []),
    ("abs172/satz3", some 20210401, [], some 20210630, []),
    ("abs173", some 20210701, [], some 20211231, []),
    ("abs174/satz1", some 20210701, [], some 20210930, []),
    ("abs174/satz2", some 20210701, [], some 20210930, []),
    ("abs174/satz3", some 20210701, [], some 20210930, []),
    ("abs175", some 20211001, [], none, []),
    ("abs176", some 20220101, [], none, []),
    ("abs177", some 20220301, [], none, []),
    ("abs178", some 20220901, [], none, []),
    ("abs179/satz1", some 20221001, [], none, []),
    ("abs179/satz2", some 20230101, [], none, []),
    ("abs180/satz1", some 20230101, [], none, []),
    ("abs181", some 20240101, [], none, []),
    ("abs182", some 20240101, [], none, []),
    ("abs183", some 20240701, [], none, []),
    ("abs184/satz1", some 20250701, [], none, []),
    ("abs184/satz2", some 20240701, [], none, []),
    ("abs185", some 20240101, [], none, []),
    ("abs186", some 20250401, [], none, []),
    ("abs187/satz1", some 20260101, [], some 20251231, []),
    ("abs187/satz2", some 20270101, [], none, []),
    ("abs189/satz1", some 20260101, [], none, []),
    ("abs189/satz2", none, [], none, [20260101]),
    ("abs189/satz3", none, [], none, [20260101]),
    ("abs189/satz4", none, [], none, [20260101]),
    ("abs190", some 20250701, [], none, []),
    ("abs191", some 20260101, [], none, []),
    ("abs192", some 20260101, [], none, []),
    ("abs193/satz1", some 20270101, [], none, []),
    ("abs193/satz2", some 20260901, [], none, [20260901]),
    ("abs194/satz1", some 20261101, [], none, [20261101]) ] := by
  decide +kernel

/-- **Satz (Beispiele, beidseitig):** Abs 1: am 31. 12. 1992 noch nicht, am 1. 1. 1993 in Kraft. Abs 27 Satz 1: 1. 5. 1996 bis 31. 12. 1997 (Abs 27 Satz 2: ab 1. 1. 1998
    treten die früheren Bestimmungen wieder in Kraft). Abs 169: ab 1. 10. 2020 in Kraft. -/
theorem termine_beispiele :
    (termin "abs1").map (fun t => (inKraftGetreten t (d 1992 12 31), inKraftGetreten t (d 1993 1 1))) = some (some false, some true) ∧
    (termin "abs27/satz1").map (fun t => (inKraftGetreten t (d 1996 4 30), inKraftGetreten t (d 1996 5 1))) = some (some false, some true) ∧
    (termin "abs27/satz2").map (fun t => (inKraftGetreten t (d 1997 12 31), inKraftGetreten t (d 1998 1 1))) = some (some false, some true) ∧
    (termin "abs169").map (fun t => (inKraftGetreten t (d 2020 9 30), inKraftGetreten t (d 2020 10 1))) = some (some false, some true) := by
  decide +kernel

/-- **Satz (Beispiele Außerkrafttreten, beidseitig):** Abs 169: Bildungsbonus bis 31. 12. 2023 (Annahme 2); am 31. 12. 2023 noch nicht außer Kraft, am 1. 1. 2024 schon.
    Abs 27 Satz 1: bis 31. 12. 1997. Abs 171 Satz 1 (mit Ende Juni 2021): am 30. 6. 2021 noch nicht, am 1. 7. 2021 schon; Abs 31: mit Ablauf des 30. 4. 1996. -/
theorem ausserKraft_beispiele :
    (termin "abs169").map (fun t => (ausserKraftGetreten t (d 2023 12 31), ausserKraftGetreten t (d 2024 1 1))) = some (some false, some true) ∧
    (termin "abs27/satz1").map (fun t => (ausserKraftGetreten t (d 1997 12 31), ausserKraftGetreten t (d 1998 1 1))) = some (some false, some true) ∧
    (termin "abs171/satz1").map (fun t => (ausserKraftGetreten t (d 2021 6 30), ausserKraftGetreten t (d 2021 7 1))) = some (some false, some true) ∧
    (termin "abs31").map (fun t => (ausserKraftGetreten t (d 1996 4 30), ausserKraftGetreten t (d 1996 5 1))) = some (some false, some true) := by
  decide +kernel

/-- **Satz (Beispiele Stichtag, beidseitig):** Abs 161: Zeiträume bis 30. 6. 2018 altes, ab 1. 7. 2018 neues Recht. Abs 63 (Sachverhalte nach Ablauf des 31. 12. 2000): 31. 12. 2000 alt, 1. 1. 2001 neu.
    Abs 78 Satz 1 (nach Ablauf des 31. 12. 2004), Abs 194 Satz 1 (Laufzeit nach Ablauf des 31. 10. 2026). -/
theorem stichtag_beispiele :
    (termin "abs161").map (fun t => (neuesRechtAnwendbar t (d 2018 6 30), neuesRechtAnwendbar t (d 2018 7 1))) = some (some false, some true) ∧
    (termin "abs63").map (fun t => (neuesRechtAnwendbar t (d 2000 12 31), neuesRechtAnwendbar t (d 2001 1 1))) = some (some false, some true) ∧
    (termin "abs78/satz1").map (fun t => (neuesRechtAnwendbar t (d 2004 12 31), neuesRechtAnwendbar t (d 2005 1 1))) = some (some false, some true) ∧
    (termin "abs194/satz1").map (fun t => (neuesRechtAnwendbar t (d 2026 10 31), neuesRechtAnwendbar t (d 2026 11 1))) = some (some false, some true) := by
  decide +kernel

/-- **Satz (ungleichförmige Zeilen, keine Aussage):** Abs 40 Satz 3 (Stichtag ist die weitergeltende Fassung für die übrigen Fälle), Abs 124 (Stichtag ist ein Geburtsdatum), Abs 7 Satz 3 und Abs 39 Satz 3
    liefern an jedem Tag `none`; eine Zeile ohne Anwendungsregel (Abs 1) ebenso. -/
theorem ungleichfoermig_beispiele :
    (termin "abs40/satz3").map (fun t => (neuesRechtAnwendbar t (d 1998 3 30), neuesRechtAnwendbar t (d 1998 3 31))) = some (none, none) ∧
    (termin "abs124").map (fun t => neuesRechtAnwendbar t (d 1953 1 1)) = some none ∧
    (termin "abs7/satz3").map (fun t => neuesRechtAnwendbar t (d 1994 1 1)) = some none ∧
    (termin "abs39/satz3").map (fun t => neuesRechtAnwendbar t (d 1998 1 1)) = some none ∧
    (termin "abs1").map (fun t => neuesRechtAnwendbar t (d 1993 1 1)) = some none ∧
    (termin "abs73/satz1").map (fun t => neuesRechtAnwendbar t (d 2004 1 1)) = some none ∧
    (termin "abs189/satz2").map (fun t => neuesRechtAnwendbar t (d 2026 1 1)) = some none := by
  decide +kernel

/-- **Satz (Abs 161: der Tag „31. Juni 2018“ existiert nicht):** Der im Text genannte Tag ist kein gültiges Datum; das Modell nimmt den 1. Juli 2018 als Stichtag (siehe Spannungen). -/
theorem datum_31_juni_ungueltig : (d 2018 6 31).gueltig = false ∧ (d 2018 7 1).gueltig = true := by
  decide

/-! ## Regeln zum Tag der Kundmachung -/

/-- Abs 17: Die Bestimmungen treten mit dem auf die Kundmachung folgenden Tag in Kraft: der Folgetag des Kundmachungstags.
    @key art7p79/abs17 -/
def inkraftNachKundmachung (kundmachung : Datum) : Datum := Datum.folgetag kundmachung

/-- Abs 4 Satz 2, Abs 6 und Abs 21: Verordnungen können bereits von dem der Kundmachung folgenden Tag an erlassen werden; sie dürfen aber erst mit dem Inkrafttreten
    der Gesetzesbestimmung in Kraft treten. `verordnungFruehestensErlassbar` ist der erste Tag, an dem sie erlassen werden dürfen.
    @key art7p79/abs4/satz2
    @key art7p79/abs6
    @key art7p79/abs21 -/
def verordnungFruehestensErlassbar (kundmachung : Datum) : Datum := Datum.folgetag kundmachung

/-- Darf die Verordnung zum Tag in Kraft treten? Nicht vor dem Inkrafttreten der Gesetzesbestimmung (`inkraftGesetz`). -/
def verordnungInKraftZulaessig (inkraftGesetz verordnungInKraft : Datum) : Bool := Datum.le inkraftGesetz verordnungInKraft

/-- **Satz (Beispiele, beidseitig):** Kundmachung am 31. 12. 1992: Folgetag 1. 1. 1993; Verordnung darf ab 1. 1. 1994 nur in Kraft treten, wenn das Gesetz dann in Kraft ist
    (am 31. 12. 1993 nein, am 1. 1. 1994 ja). -/
theorem kundmachung_beispiele :
    inkraftNachKundmachung (d 1992 12 31) = d 1993 1 1 ∧ verordnungFruehestensErlassbar (d 1993 5 31) = d 1993 6 1 ∧
    verordnungInKraftZulaessig (d 1994 1 1) (d 1993 12 31) = false ∧ verordnungInKraftZulaessig (d 1994 1 1) (d 1994 1 1) = true := by
  decide

/-! ## Abs 73: Altersteilzeitgeld nach der bis 2003 geltenden Fassung -/

/-- Abs 73 Satz 1 und 2 AlVG: Der Anspruch auf Altersteilzeitgeld richtet sich nach der bisherigen Fassung des § 27, wenn er vor dem Ablauf des 31. Dezember 2003 erfolgreich geltend gemacht wurde
    (Satz 2). Satz 1 knüpft das neue Recht an den Laufzeitbeginn der Vereinbarung nach dem 31. Dezember 2003. Ergebnis: `ja`: bisherige Fassung (Geltendmachung bis 31. 12. 2003 bei Laufzeitbeginn bis 31. 12. 2003,
    materiellrechtliche Frist ohne Verschiebung und ohne Einrechnung des Postlaufs, VwGH 2005/08/0105); `nein`: Laufzeit nach dem 31. Dezember 2003 und später geltend gemacht, also neues Recht; `offen`: Laufzeit
    bis 31. 12. 2003 und erst später geltend gemacht (der Text sagt dazu nichts) und Laufzeit ab 1. 1. 2004 bei Geltendmachung bis 31. 12. 2003 (Satz 1 und Satz 2 widersprechen einander, siehe Spannungen).
    @key art7p79/abs73/satz1
    @key art7p79/abs73/satz2 -/
def atzAltesRechtErhalten (laufzeitBeginn geltendGemacht : Datum) : Wertung :=
  if Datum.le geltendGemacht (d 2003 12 31) then (if Datum.le (d 2004 1 1) laufzeitBeginn then .offen else .ja)
  else if Datum.le (d 2004 1 1) laufzeitBeginn then .nein
  else .offen

/-- **Satz (Beispiele, beidseitig):** Geltendmachung am 31. 12. 2003 bei Laufzeit bis 31. 12. 2003: altes Recht, bei Laufzeitbeginn 1. 1. 2004 offen; am 1. 1. 2004 und Laufzeit 1. 1. 2004: neues Recht; am 1. 1. 2004 bei Laufzeit am 31. 12. 2003
    oder früher (zum Beispiel 1. 12. 2003): offen. -/
theorem atz_altes_recht_beispiele :
    atzAltesRechtErhalten (d 2003 12 31) (d 2003 12 31) = .ja ∧ atzAltesRechtErhalten (d 2003 12 31) (d 2004 1 1) = .offen ∧
    atzAltesRechtErhalten (d 2004 1 1) (d 2003 12 31) = .offen ∧ atzAltesRechtErhalten (d 2003 12 31) (d 2003 12 30) = .ja ∧ atzAltesRechtErhalten (d 2004 1 1) (d 2004 1 1) = .nein ∧
    atzAltesRechtErhalten (d 2003 12 1) (d 2004 1 15) = .offen := by
  decide

/-! ## Abs 3 Satz 2, Abs 39 Satz 4, 6, 7 und Abs 47 Satz 2 -/

/-- Abs 3 Satz 2 AlVG: Auf zum Zeitpunkt des Inkrafttretens (1. Juli 1993) anhängige Verfahren ist § 48 Abs 1 idF BGBl. Nr. 257/1993 noch nicht anzuwenden. `eingeleitet`: Tag, an dem das Verfahren anhängig
    wurde; `beendet`: Tag der Beendigung (`none`: nicht beendet). `ja`: noch nicht anzuwenden (am 30. 6. 1993 oder früher eingeleitet und am 2. 7. 1993 oder später oder nicht beendet); `nein`: nicht anhängig am
    1. Juli 1993; `offen`: Einleitung oder Beendigung am 1. 7. 1993 selbst (siehe Spannungen).
    @key art7p79/abs3/satz2 -/
def abs48NochNichtAnzuwenden (eingeleitet : Datum) (beendet : Option Datum) : Wertung :=
  let anfang : Wertung := if Datum.le eingeleitet (d 1993 6 30) then .ja else if Datum.le eingeleitet (d 1993 7 1) then .offen else .nein
  let ende : Wertung :=
    match beendet with
    | none => .ja
    | some e => if Datum.le (d 1993 7 2) e then .ja else if Datum.le (d 1993 7 1) e then .offen else .nein
  Wertung.und anfang ende

/-- **Satz (Beispiele, beidseitig):** Eingeleitet am 30. 6. 1993 und nicht beendet: noch nicht anzuwenden; beendet am 30. 6. 1993: nein; beendet am 1. 7. 1993 oder eingeleitet am 1. 7. 1993: offen; eingeleitet am
    2. 7. 1993: nein; beendet am 2. 7. 1993: ja. -/
theorem abs48_beispiele :
    abs48NochNichtAnzuwenden (d 1993 6 30) none = .ja ∧ abs48NochNichtAnzuwenden (d 1993 6 1) (some (d 1993 6 30)) = .nein ∧
    abs48NochNichtAnzuwenden (d 1993 6 1) (some (d 1993 7 1)) = .offen ∧ abs48NochNichtAnzuwenden (d 1993 7 1) none = .offen ∧
    abs48NochNichtAnzuwenden (d 1993 7 2) none = .nein ∧ abs48NochNichtAnzuwenden (d 1993 6 1) (some (d 1993 7 2)) = .ja := by
  decide

/-- Die Stellen, an denen Abs 39 Satz 4, 6 und 7 Ausdrücke ersetzen. -/
inductive Norm39 where
  /-- § 31a Abs 1 in der am 30. Juni 1997 geltenden Fassung (Satz 4). -/
  | paragraf31aAbs1
  /-- § 2 Abs 3 bis 5 und § 45 Abs 3 KGG in der Fassung BGBl. I Nr. 6/1998 (Satz 6). -/
  | kggParagraf2und45
  /-- § 43 Abs 2 KGG in der Fassung BGBl. I Nr. 6/1998 (Satz 7). -/
  | kggParagraf43Abs2
  deriving DecidableEq, Repr

/-- Abs 39 Satz 4, 6 und 7 AlVG: An die Stelle des Ausdrucks „Anwartschaft“ tritt in § 31a Abs 1 der Ausdruck „Voraussetzungen“ (Satz 4); an die Stelle des Karenzgeldes tritt in den genannten Bestimmungen des
    KGG das Karenzurlaubsgeld (Satz 6 und 7). Das Ergebnis ist der Ausdruck, der an die Stelle des Ausdrucks `wort` tritt (`none`: die Bestimmung ersetzt diesen Ausdruck nicht).
    @key art7p79/abs39/satz4
    @key art7p79/abs39/satz6
    @key art7p79/abs39/satz7 -/
def abs39Ersetzung (n : Norm39) (wort : String) : Option String :=
  match n, wort with
  | .paragraf31aAbs1, "Anwartschaft" => some "Voraussetzungen"
  | .kggParagraf2und45, "Karenzgeld" => some "Karenzurlaubsgeld"
  | .kggParagraf43Abs2, "Karenzgeld" => some "Karenzurlaubsgeld"
  | _, _ => none

/-- Abs 39 Satz 7 AlVG: Der Antrag nach § 43 Abs 2 KGG kann auch bei der zuständigen regionalen Geschäftsstelle des Arbeitsmarktservice gestellt werden. `some true`: die Stelle ist zugelassen (nur für § 43 Abs 2
    KGG); `none`: die Bestimmung sagt nichts. -/
def antragBeiRegionalerGeschaeftsstelle (n : Norm39) : Option Bool :=
  match n with
  | .kggParagraf43Abs2 => some true
  | _ => none

/-- **Satz (Beispiele, alle Fälle):** Die drei Ersetzungen; ein anderer Ausdruck oder eine andere Bestimmung ergibt `none`; nur Satz 7 lässt die regionale Geschäftsstelle zu. -/
theorem abs39_beispiele :
    abs39Ersetzung .paragraf31aAbs1 "Anwartschaft" = some "Voraussetzungen" ∧ abs39Ersetzung .kggParagraf2und45 "Karenzgeld" = some "Karenzurlaubsgeld" ∧
    abs39Ersetzung .kggParagraf43Abs2 "Karenzgeld" = some "Karenzurlaubsgeld" ∧ abs39Ersetzung .paragraf31aAbs1 "Karenzgeld" = none ∧
    abs39Ersetzung .kggParagraf2und45 "Anwartschaft" = none ∧
    antragBeiRegionalerGeschaeftsstelle .kggParagraf43Abs2 = some true ∧ antragBeiRegionalerGeschaeftsstelle .kggParagraf2und45 = none ∧
    antragBeiRegionalerGeschaeftsstelle .paragraf31aAbs1 = none := by
  decide

/-- Abs 39 Satz 5 und 6 AlVG: § 26 Abs 3 lit e (Fassung vom 30. Juni 1997) ist auf Zeiträume nach dem 31. Dezember 1997 nicht mehr anzuwenden (Satz 5); „statt dessen“ sind § 2 Abs 3 bis 5 und § 45 Abs 3 KGG
    in der Fassung BGBl. I Nr. 6/1998 anzuwenden (Satz 6, mit den Ersetzungen von `abs39Ersetzung`). `some true`: für den Zeitraum (ein Tag darin) gilt statt der lit e das KGG; `none`: bis 31. 12. 1997 sagt Satz 6
    nichts (dort gilt die lit e noch). -/
def kggStattLitE (zeitraumTag : Datum) : Option Bool := if Datum.lt (d 1997 12 31) zeitraumTag then some true else none

/-- **Satz (Beispiele, beidseitig):** Zeitraum am 31. 12. 1997: `none` (lit e gilt noch); am 1. 1. 1998: das KGG statt lit e. -/
theorem kgg_statt_lit_e_beispiele : kggStattLitE (d 1997 12 31) = none ∧ kggStattLitE (d 1998 1 1) = some true := by
  decide

/-- Abs 47 Satz 2 AlVG: Wurde die Gewährung von Notstandshilfe auf Grund des Abs 40 versagt, hat auf Antrag eine neuerliche Beurteilung zu erfolgen. `some true`: die neuerliche Beurteilung ist
    vorzunehmen (Versagung nach Abs 40 und Antrag); `none`: der Satz verpflichtet nicht (ohne Antrag oder ohne solche Versagung sagt er nichts; eine Frist nennt er nicht).
    @key art7p79/abs47/satz2 -/
def neuerlicheBeurteilung47 (versagtNachAbs40 antrag : Bool) : Option Bool :=
  if versagtNachAbs40 && antrag then some true else none

/-- **Satz (Beispiele, alle Fälle):** Nur mit Versagung nach Abs 40 und Antrag ist die neuerliche Beurteilung vorzunehmen. -/
theorem abs47_beispiele :
    neuerlicheBeurteilung47 true true = some true ∧ neuerlicheBeurteilung47 true false = none ∧
    neuerlicheBeurteilung47 false true = none ∧ neuerlicheBeurteilung47 false false = none := by
  decide

/-! ## Abs 147: § 21 AlVG, Beitragsgrundlagen -/

/-- Die anzuwendende Fassung. -/
inductive Fassung where
  /-- Die neue Fassung. -/
  | neu
  /-- Die bisherige Fassung. -/
  | alt
  deriving DecidableEq, Repr

/-- Abs 147 AlVG: Die neue Fassung des § 21 Abs 1 und 2 gilt für die Geltendmachung nach Ablauf des 30. Juni 2020; liegen keine monatlichen Beitragsgrundlagen, sondern nur
    Jahresbeitragsgrundlagen vor, bleibt die bisherige Fassung anzuwenden. -/
def fassung21 (geltendmachung : Datum) (nurJahresbeitragsgrundlagen : Bool) : Fassung :=
  if Datum.le (d 2020 7 1) geltendmachung && !nurJahresbeitragsgrundlagen then .neu else .alt

/-- **Satz (Beispiele, beidseitig):** Geltendmachung am 30. 6. 2020: alt; am 1. 7. 2020: neu; am 1. 7. 2020 mit nur Jahresbeitragsgrundlagen: alt. -/
theorem fassung21_beispiele :
    fassung21 (d 2020 6 30) false = .alt ∧ fassung21 (d 2020 7 1) false = .neu ∧ fassung21 (d 2020 7 1) true = .alt := by
  decide

/-! ## Abs 171, 172, 174, 180: Ausnahmen von § 67 AlVG -/

/-- Abs 171 Satz 4, Abs 172 Satz 3, Abs 174 Satz 3 und Abs 180 Satz 2: § 67 ist auf die Bezüge der Monate Februar und März 2021, April bis Juni 2021 und Juli bis September 2021 und für die Nachverrechnung
    des Bildungsbonus nicht anzuwenden: wahr, wenn der Bezugsmonat (ein Tag in dem Monat) in einem der Zeiträume liegt oder die Nachverrechnung betroffen ist.
    @key art7p79/abs180/satz2 -/
def paragraf67Ausgenommen (bezugstag : Datum) (nachverrechnungBildungsbonus : Bool) : Bool :=
  nachverrechnungBildungsbonus ||
    ["abs171/satz4", "abs172/satz3", "abs174/satz3"].any (fun s => match termin s with
      | some t => imZeitraum t bezugstag
      | none => false)

/-- **Satz (Stellen vorhanden):** Die drei Zeilen, auf die `paragraf67Ausgenommen` zugreift, stehen in der Tabelle. -/
theorem paragraf67_stellen_vorhanden :
    ["abs171/satz4", "abs172/satz3", "abs174/satz3"].all (fun s => (termin s).isSome) = true := by
  decide +kernel

/-- **Satz (Beispiele, beidseitig):** Der 31. 1. 2021 liegt vor dem Zeitraum, der 1. 2. 2021 darin; der 30. 9. 2021 ist der letzte Tag, der 1. 10. 2021 liegt dahinter;
    bei der Nachverrechnung des Bildungsbonus ist § 67 immer ausgenommen. -/
theorem paragraf67_beispiele :
    paragraf67Ausgenommen (d 2021 1 31) false = false ∧ paragraf67Ausgenommen (d 2021 2 1) false = true ∧
    paragraf67Ausgenommen (d 2021 3 31) false = true ∧ paragraf67Ausgenommen (d 2021 4 1) false = true ∧
    paragraf67Ausgenommen (d 2021 9 30) false = true ∧ paragraf67Ausgenommen (d 2021 10 1) false = false ∧
    paragraf67Ausgenommen (d 2022 5 1) true = true := by
  decide +kernel

/-! ## Abs 189 und 194: Altersteilzeitgeld ab 2026 -/

/-- Abs 189 Satz 3 AlVG: § 28 Abs 2 gilt für Altersteilzeitvereinbarungen, deren Laufzeit vor Ablauf des 31. Dezember 2025 begonnen hat, mit der Maßgabe, dass Altersteilzeitgeld nur gebührt,
    wenn Altersteilzeitgeld ausschließende Beschäftigungen bei anderen Arbeitgebern bis zum 30. Juni 2026 beendet werden. Das ist eine Ausschlussregel („nur …, wenn“): `some true`: der Anspruch ist
    ausgeschlossen (Laufzeit vor 2026, ausschließende Beschäftigung besteht und ist nicht bis 30. Juni 2026 beendet); `none`: der Satz schließt nicht aus und spricht den Anspruch auch nicht zu (er ergibt sich
    aus anderen Voraussetzungen), oder die Laufzeit begann ab 1. 1. 2026, wofür Satz 3 nicht gilt. `ausschliessendeBeschaeftigung`: es besteht eine solche Beschäftigung; `beendetAm`: der Tag der Beendigung
    (`none`: nicht beendet).
    @key art7p79/abs189/satz3 -/
def atzAbs28Ausgeschlossen (laufzeitBeginn : Datum) (ausschliessendeBeschaeftigung : Bool) (beendetAm : Option Datum) : Option Bool :=
  if Datum.le (d 2026 1 1) laufzeitBeginn then none
  else if ausschliessendeBeschaeftigung && !(match beendetAm with | some e => Datum.le e (d 2026 6 30) | none => false) then some true
  else none

/-- **Satz (Beispiele, beidseitig):** Laufzeit am 31. 12. 2025: Beendigung am 30. 6. 2026 rechtzeitig (nicht ausgeschlossen), am 1. 7. 2026 oder ohne Beendigung ausgeschlossen, ohne ausschließende Beschäftigung
    kein Ausschluss; Laufzeit ab 1. 1. 2026: Satz 3 gilt nicht. -/
theorem atz_abs28_beispiele :
    atzAbs28Ausgeschlossen (d 2025 12 31) true (some (d 2026 6 30)) = none ∧ atzAbs28Ausgeschlossen (d 2025 12 31) true (some (d 2026 7 1)) = some true ∧
    atzAbs28Ausgeschlossen (d 2025 12 31) true none = some true ∧ atzAbs28Ausgeschlossen (d 2025 12 31) false none = none ∧
    atzAbs28Ausgeschlossen (d 2026 1 1) true none = none := by
  decide

/-- Abs 194 AlVG: Die Neuregelung des § 27 Abs 2 Z 3 lit a und Abs 5 gilt für Altersteilzeitvereinbarungen, deren Laufzeit nach Ablauf des 31. Oktober 2026 beginnt (Satz 1); besteht der
    Anspruch erst nach Beginn der Laufzeit, richten sich Lohnausgleich und Aufwandsersatz nach dem Anspruchsbeginn (Satz 2). `ja`: Laufzeit ab 1. 11. 2026; `nein`: Laufzeit und
    Anspruchsbeginn davor; `offen`: Laufzeit davor, Anspruchsbeginn ab 1. 11. 2026 (Verhältnis der Sätze, siehe Spannungen).
    @key art7p79/abs194/satz2 -/
def neueBerechnung194 (laufzeitBeginn anspruchsBeginn : Datum) : Wertung :=
  if Datum.le (d 2026 11 1) laufzeitBeginn then .ja
  else if Datum.le (d 2026 11 1) anspruchsBeginn then .offen
  else .nein

/-- **Satz (Beispiele, beidseitig):** Laufzeit am 31. 10. 2026 mit Anspruch bis 31. 10. 2026: nein; mit Anspruchsbeginn 1. 11. 2026: offen; Laufzeit am 1. 11. 2026: ja. -/
theorem neue_berechnung_beispiele :
    neueBerechnung194 (d 2026 10 31) (d 2026 10 31) = .nein ∧ neueBerechnung194 (d 2026 10 31) (d 2026 11 1) = .offen ∧
    neueBerechnung194 (d 2026 11 1) (d 2026 11 1) = .ja := by
  decide

end AustrianLawLean.AlVG.Inkrafttreten79
