import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StGB.AnmerkungsartikelUebergang
import AustrianLawLean.StGB.Uebergang1987

/-!
# Übergang 2013/2014, Hausarrest 2013, Vollziehung und Übergangsartikel (§§ 181, 181a, 182 StVG, Art. 7 bis 115)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 181 (`NOR40281246`), § 181a (`NOR40156043`), § 181b (`NOR40180958`), § 182 (`NOR40281247`), Art. 7 (`NOR40050437`), Art. 7 (`NOR40095453`), Art. 10 (`NOR40033878`), Art. 12 (`NOR40023826`), Art. 17 § 6 (`NOR40156042`), Art. 20 (`NOR12160215`), Art. 33 (`NOR40007715`), Art. 34 (`NOR12160268`), Art. 115 (`NOR40203079`).

Zitate:
* **§ 181 StVG:**
  * § 181 Abs 1 Satz 1: „Dieses Bundesgesetz tritt, soweit im folgenden nichts anderes bestimmt ist, mit Ausnahme der §§ 8 Abs. 3, 18, 144 Abs. 2 und 145 mit 1. Jänner 1970 in Kraft.“
  * § 181 Abs 1 Satz 2: „Soweit aber § 43 die Bewegung im Freien auch an Sonn- und Feiertagen vorschreibt, tritt er für die Strafvollzugsanstalten erst mit 1. Jänner 1972, für die gerichtlichen Gefangenenhäuser erst mit 1. Jänner 1973 in Kraft.“
  * § 181 Abs 2: „Unbeschadet bestehender Einrichtungen treten die §§ 8 Abs. 3 und 18 mit 1. Jänner 1972, die §§ 144 Abs. 2 und 145 mit 1. Jänner 1975 in Kraft.“
  * § 181 Abs 3 Satz 1: „Die Änderungen und Ergänzungen dieses Bundesgesetzes durch das Strafvollzugsanpassungsgesetz treten mit dem 1. Jänner 1975 in Kraft.“
  * § 181 Abs 3 Satz 2: „Vorbereitungen zur Errichtung und zum Betrieb besonderer Anstalten für geistig abnorme Rechtsbrecher können jedoch schon mit der Kundmachung des Strafvollzugsanpassungsgesetzes getroffen werden.“
  * § 181 Abs 4: „Die §§ 2, 6 Abs. 1 und 2, 16, 18 Abs. 8, 22 Abs. 1, 24 Abs. 1 bis 3, 30 Abs. 2, 32, 32a, 34, 38 Abs. 2, 39, 40, 41 Abs. 3, 42 Abs. 2, 46 Abs. 3, 48 Abs. 1 und 2, 49 Abs. 3, 52 bis 55, 58, 59, 62, 63, 64 Abs. 1 und 2, 65a, 71 Abs. 3, 74 Abs. 1 und 3, 79 Abs. 2, 80 Abs. 1, 85 Abs. 1, 86, 87, 89 Abs. 2, 90 bis 90b, 91 Abs. 2 bis 5, 93, 94 Abs. 1, 3 und 4, 95 bis 96a, 99 Abs. 1 und 2, 99a, 100 Abs. 1, 103 Abs. 2, 3, 3a und 6, 107, 109 Z 3, 112 Abs. 1, 2 und 4, 113, 114, 116 Abs. 2 und 5 bis 7, 120 Abs. 2, 124 bis 127, 128 Abs. 1, 129, 132 Abs. 1, 2 und 4, 133, 135 Abs. 3 und 4, 144 Abs. 2, 147 Abs. 1 und 4, 150 Abs. 3, 150a, 152a Abs. 3, 153, 154 Abs. 2, 156a, 158 Abs. 4, 162 Abs. 2, 166, 167a, 169 und 182 in der Fassung des Bundesgesetzes BGBl. Nr. 799/1993 treten mit 1. Jänner 1994 in Kraft, § 42 Abs. 3 in der Fassung dieses Bundesgesetzes mit 1. Jänner 1996.“
  * § 181 Abs 5: „Die §§ 28, 29, 88, 120 Abs. 4, 136 bis 143, 155 und 172 bis 176 treten mit Ablauf des 31. Dezember 1993 außer Kraft.“
  * § 181 Abs 6: „Die §§ 13 Abs. 2, 14a, 96 Abs. 2, 101 Abs. 4 und 5, 102 Abs. 2, 104 Abs. 1 Z 5, 105 Abs. 2 und 3, 105a und 106 in der Fassung des Bundesgesetzes BGBl. Nr. 763/1996 treten mit 1. Jänner 1997 in Kraft.“
  * § 181 Abs 7: „§ 132 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 146/1999 tritt mit 1. September 1999 in Kraft.“
  * § 181 Abs 8: „Die §§ 15a bis 15c und 48 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 26/2000 treten mit 1. Juni 2000 in Kraft.“
  * § 181 Abs 9: „Die §§ 9 Abs. 1 und 2, 17 Abs. 5, 52 Abs. 1 und 2, 131 Abs. 1 und 153 sowie die Überschrift des Dritten und Vierten Abschnittes im Dritten Teil in der Fassung des Bundesgesetzes BGBl. I Nr. 138/2000 treten mit 1. Jänner 2001 in Kraft, die §§ 11 bis 14, 107 Abs. 4, 116 Abs. 1, 120 und 121 Abs. 1 bis 3a und 5 mit 1. Jänner 2002.“
  * § 181 Abs 10: „Die §§ 32a Abs. 2 erster Satz, 52 Abs. 1 und 2, 54a Abs. 2, 113 sowie § 180 Abs. 2 und 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 130/2001 treten mit 1. Jänner 2002 in Kraft.“
  * § 181 Abs 11: „Die §§ 38 Abs. 2, 71 Abs. 2, 90b Abs. 4, 126 Abs. 4, 167a Abs. 3 und 179a Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 134/2002 treten mit 1. Oktober 2002 in Kraft.“
  * § 181 Abs 12: „Die §§ 6 Abs. 1, 11h, 15c und 116 Abs. 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 15/2004 treten mit 1. Mai 2004 in Kraft.“
  * § 181 Abs 13: „Die §§ 32a Abs. 2, 54a Abs. 2 und 113 in der Fassung des Bundesgesetzes BGBl. I Nr. 136/2004 treten mit 1.Jänner 2005 in Kraft.“
  * § 181 Abs 14 Satz 1: „Die §§ 10 Abs. 1, 12, 13 Abs. 2, 14, 14a, 15b Abs. 1, 18 Abs. 6 und 8, 24 Abs. 3, 25 Abs. 1, 52 Abs. 3, 64 Abs. 2, 78 Abs. 2, 80 Abs. 2, 84 Abs. 1 und 3, 91 Abs. 3, 101 Abs. 2, 106 Abs. 3, 121 Abs. 5, 134 Abs. 1 und 6, 135 Abs. 2 und 161 in der Fassung des Bundesgesetzes BGBl. I Nr. 102/2006 treten mit 1. Jänner 2007 in Kraft.“
  * § 181 Abs 14 Satz 2: „Administrative Vorbereitungsmaßnahmen können bereits mit Kundmachung dieses Bundesgesetzes getroffen werden.“
  * § 181 Abs 15: „§ 101 sowie der Sechste und der Siebente Teil in der Fassung des Bundesgesetzes BGBl. I Nr. 113/2006 treten mit 1. Jänner 2007 in Kraft.“
  * § 181 Abs 16: „Die §§ 3 Abs. 1, 3 und 5, 3a, 7 Abs. 2, 9 Abs. 1 bis 3, 15, 16, 17, 32 Abs. 4, 65, 99 Abs. 5, 99a Abs. 3, 106 Abs. 1, 118 Abs. 1 bis 3, 121 Abs. 3, 126 Abs. 5, 131 Abs. 1, 133a, 147 Abs. 2, 152 Abs. 1 und 2, 152a Abs. 1 und 3, 162 Abs. 1, 179 Abs. 1 und 2 und 180 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 109/2007 treten mit 1. Jänner 2008 in Kraft.“
  * § 181 Abs 17: „Die Bestimmungen der §§ 152 Abs. 2 und 179a Abs. 1 und Abs. 2 in der Fassung des Bundesgesetzes, BGBl. I Nr. 40/2009 treten mit 1. Juni 2009 in Kraft.“
  * § 181 Abs 18: „Die Bestimmungen der §§ 3 Abs. 3, 10 Abs. 1a, 12 Abs. 2, 13 Abs. 2, 15c, 16, 22 Abs. 3, 24 Abs. 3, 25 Abs. 1, 32a Abs. 1 und 4, 37 Abs. 2, 39, 41 Abs. 1 und 3, 43, 54 Abs. 2, 99 Abs. 5 und 6, 101 Abs. 3, 103 Abs. 2, 107 Abs. 4, 108 Abs. 4, 110, 116 Abs. 4, 116a, 121 Abs. 4 und 5, 132 Abs. 1, 133a, 134 Abs. 3 und 6, 162 Abs. 1 und 3 sowie 166 in der Fassung des Bundesgesetzes, BGBl. I Nr. 52/2009 treten mit 18. Juni 2009 in Kraft.“
  * § 181 Abs 19: „Die §§ 3 Abs. 1 und 3, 3a Abs. 1 und 2, 12 Abs. 2, 13a, 15c, 17 Abs. 2, 41 Abs. 1, 90 Abs. 1 und 2, 91, 99 Abs. 5, 102a, 103 Abs. 3, 116 Abs. 3, 126 Abs. 5, 132 Abs. 2, 133a Abs. 5 und 6, 134 Abs. 4, 145 Abs. 2, 149 Abs. 5, 152a Abs. 2, 153, 166, 180 Abs. 2 und 180a Abs. 1 in der Fassung des Bundesgesetzes, BGBl. I Nr. 142/2009 treten mit 1. Jänner 2010 in Kraft, § 42 Abs. 4 letzter Satz mit 1. Jänner 2017.“
  * § 181 Abs 20: „§ 167a Abs. 2 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 18/2010 tritt mit 1. Juli 2010 in Kraft.“
  * § 181 Abs 21: „Die §§ 17 und 99 sowie 156b bis 156d in der Fassung des Bundesgesetzes, BGBl. I Nr. 64/2010 treten mit 1. September 2010 in Kraft.“
  * § 181 Abs 22: „§§ 54a Abs. 1 und 150 Abs. 3 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, treten mit 1. Jänner 2011 in Kraft.“
  * § 181 Abs 23 Satz 1: „§ 12 Abs. 2 und § 13 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 1/2012 treten mit 1. Juli 2012 in Kraft.“
  * § 181 Abs 23 Satz 2: „Gleichzeitig treten § 14 Abs. 4 und § 18 samt Überschrift außer Kraft.“
  * § 181 Abs 23 Satz 3: „Die am 31. Dezember 2011 gemäß § 18 Abs. 3 bestellten Vertrauenspersonen gelten als bis zum Ablauf des 30. Juni 2012 bestellt.“
  * § 181 Abs 24: „§ 132 Abs. 7 und § 180a Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 50/2012 treten mit 1. September 2012 in Kraft.“
  * § 181 Abs 25 Satz 1: „Die §§ 9 Abs. 4, 10 Abs. 2, 24 Abs. 3a, § 41 Abs. 4, 54 Abs. 2, 102b, 106a, 121 Abs. 5, 133a Abs. 1 und Abs. 3 bis 6, 147 Abs. 1,156c Abs. 1a, 156d Abs. 1 und Abs. 3 und 158 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 2/2013, treten mit 1. Jänner 2013 in Kraft.“
  * § 181 Abs 25 Satz 2: „§ 156c Abs. 1a in der Fassung des Bundesgesetzes BGBl. I Nr. 2/2013, gilt jedoch für Verurteilte nicht, die am 1. Jänner 2013 bereits im elektronisch überwachten Hausarrest angehalten werden.“
  * § 181 Abs 26 Satz 1: „Die §§ 10 Abs. 1a, 12 Abs. 2, 13 Abs. 2, 16 Abs. 3, 16a, 17, 18 samt Überschrift, 18a samt Überschrift, 18b, 107 Abs. 4, 116 Abs. 1, 120 Abs. 2 und 3, 121, 121a bis 121c samt Überschriften, 181a Abs. 1 bis 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 190/2013 treten mit 1. Jänner 2014 in Kraft.“
  * § 181 Abs 26 Satz 2: „§ 181a Abs. 9 in der Fassung dieses Bundesgesetzes tritt mit 1. November 2013 in Kraft.“
  * § 181 Abs 26 Satz 3: „Mit Ablauf des 31. Dezember 2013 treten die §§ 11a bis 11h außer Kraft.“
  * § 181 Abs 26 Satz 4: „Administrative Vorbereitungsmaßnahmen zur Einrichtung der Laienbeteiligung bei den Gerichten können bereits mit Kundmachung dieses Bundesgesetzes getroffen werden.“
  * § 181 Abs 27 Satz 1: „Die §§ 10 Abs. 1, 13, 14 Abs. 1, 14 Abs. 3, 14a Abs. 1, 14a Abs. 2, 15b Abs. 1, 15c Abs. 1, 16a Abs. 1, 24 Abs. 3, 25 Abs. 1, 52 Abs. 3, 64 Abs. 2, 78 Abs. 2, 80 Abs. 2, 84 Abs. 1 und 3, 101 Abs. 2 und 3, 106 Abs. 3, 116 Abs. 1, 121 Abs. 5, 134 Abs. 1 und 6, 135 Abs. 2 und 161 in der Fassung des Bundesgesetzes BGBl. I Nr. 13/2015 treten mit 1. Juli 2015 in Kraft.“
  * § 181 Abs 27 Satz 2: „§ 12 tritt mit Ablauf des 30. Juni 2015 außer Kraft.“
  * § 181 Abs 28: „§§ 106 Abs. 4 und 149 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 26/2016 treten mit 1. Juni 2016 in Kraft.“
  * § 181 Abs 29: „Die §§ 9 Abs. 5, 10 Abs. 1, 13, 14 Abs. 1 und 3, 14a Abs. 1, Abs. 2 Z 2 und Abs. 3, 15a, 15b samt Überschrift, 15c Abs. 1 und 5, 16a Abs. 1 Z 2 und 3, 18a Abs. 3, 24 Abs. 3, 52 Abs. 2, 69 Abs. 1, 78 Abs. 1 und 2, 80 Abs. 2, 84 Abs. 1 und 3, 97, 99 Abs. 5a, 101 Abs. 2 und 3, 106 Abs. 3, 116 Abs. 1, 121 Abs. 5, 121b Abs. 4, 134 Abs. 1 und 6, 135 Abs. 2, 156b Abs. 2 und 3, 161, 179a Abs. 1 und 3 sowie 182 samt Überschrift in der Fassung des Materien-Datenschutz-Anpassungsgesetzes 2018, BGBl. I Nr. 32/2018, treten mit 25. Mai 2018 in Kraft.“
  * § 181 Abs 30: „§ 144a und § 152 Abs. 2a in der Fassung des Bundesgesetzes BGBl. I Nr. 159/2021 treten mit 1. Jänner 2022 in Kraft.“
  * § 181 Abs 31: „§ 54 Abs. 2 und § 156b Abs. 3a und 3b in der Fassung des Bundesgesetzes BGBl. I Nr. 61/2022 treten mit 1. Mai 2022 in Kraft.“
  * § 181 Abs 32: „Die §§ 3 Abs. 2, 5 Abs. 3 Z 3, 6 Abs. 1, 152 Abs. 2a, 157a bis 157k samt Überschriften, die Überschrift des § 158, § 158 Abs. 1 und 2, die §§ 161, 162 Abs. 2 und 3, die Überschrift des Dritten Abschnitts des Vierten Teils, die §§ 164 Abs. 1, 167a Abs. 1 und 3 sowie 178a Abs. 1 und 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 223/2022 treten mit 1. März 2023 in Kraft.“
  * § 181 Abs 33 Satz 1: „Der Titel, § 3 Abs. 2, § 101a samt Überschrift, § 102b Abs. 2a und 3, § 103 Abs. 2 Z 5 und Abs. 3 und 4, § 105 Abs. 1 bis 3, § 156b Abs. 4, § 156c Abs. 1 Z 1 und 2 lit. d und Abs. 1a sowie § 156d Abs. 4 in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025 treten mit 1. September 2025 in Kraft.“
  * § 181 Abs 33 Satz 2: „Die §§ 18c und 18d samt Überschriften, § 144 Abs. 3 und 4, § 145 Abs. 1, § 148 Abs. 2 und 3, § 152a Abs. 1, § 152b samt Überschrift, § 153 sowie § 156 Abs. 2 in der Fassung des genannten Bundesgesetzes treten mit 1. Jänner 2026 in Kraft.“
  * § 181 Abs 34 Satz 1: „§ 17 Abs. 2 und § 52 Abs. 1 und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 43/2026 treten mit 1. Juli 2026 in Kraft.“
  * § 181 Abs 34 Satz 2: „§ 1 Z 5, § 3 Abs. 1 und 3, die Absatzbezeichnung des § 4 Abs. 1 und § 4 Abs. 2, § 6 Abs. 1 und 3, § 7 Abs. 1, § 9 Abs. 5, § 10 Abs. 1, § 13, § 14 Abs. 1 und 3, § 14a Abs. 1 bis 3, § 14b samt Überschrift, § 15, § 15a Abs. 2 und 3, § 15b Abs. 1 und 4a, § 15c Abs. 1 und 5, § 15d samt Überschrift, § 16 Abs. 2 Z 2, 8 und 10, § 16a Abs. 1, § 17 Abs. 1 Z 1, 3 und 4, § 17 Abs. 2 Z 2, § 18a Abs. 3, § 18b Abs. 3 und 4, § 18c Abs. 1, § 20a samt Überschrift, § 22 Abs. 3, § 24 Abs. 3, § 25 Abs. 1, § 26 Abs. 3, § 30 Abs. 1, § 42 Abs. 3,§ 69 Abs. 1, § 71a samt Überschrift, § 74 Abs. 2, § 75 Abs. 4, § 78 Abs. 1 und 2, § 80 Abs. 2, § 84 Abs. 1 und 3, § 86 samt Überschrift, § 90b Abs. 6, § 96a samt Überschrift, § 97, § 98 Abs. 1, § 99 Abs. 1 und 5a, § 99a Abs. 1, § 101 Abs. 2 und 3, § 101b samt Überschrift, § 102 Abs. 2, § 102a, § 103 Abs. 3, § 106 Abs. 1 bis 3 und 5, § 107 Abs. 1 Z 2a und Abs. 4, § 109 Z 3, § 112 Abs. 1, 2 und 4, § 114 Abs. 1 und 2, § 116 Abs. 1, 2 und 6, § 121 Abs. 5, § 121a Abs. 1 Z 2, § 121b Abs. 4, § 126 Abs. 2 Z 3 und 4 und Abs. 4, § 127 Abs. 2 und 2a, § 133a Abs. 1 Z 2 und Abs. 2, 3 und 5, § 133b, § 134 Abs. 1 und 6, § 135 Abs. 2, 4 und 5, § 146 Abs. 2, § 153, § 156b Abs. 2 und 3, § 167 Abs. 1, § 170, § 178, § 179a Abs. 1 und 3 sowie § 182 in der Fassung des Bundesgesetzes BGBl. I Nr. 91/2026 treten mit 1. November 2026 in Kraft.“
  * § 181 Abs 34 Satz 3: „Die §§ 18c Abs. 7, 101 Abs. 4 und 5 und 154 Abs. 1 sowie die Absatzbezeichnung des § 154 Abs. 2 treten mit Ablauf des 31. Oktober 2026 außer Kraft.“
* **§ 181a StVG:**
  * § 181a Abs 1: „Die Zuständigkeit zur Weiterführung der mit Ablauf des 31. Dezember 2013 bei den Vollzugskammern anhängigen Verfahren geht mit Ausnahme von Verfahren wegen gegen die Person des Anstaltsleiters gerichteter Ordnungswidrigkeiten (§ 116 Abs. 1) mit 1. Jänner 2014 auf das Vollzugsgericht (§ 16 Abs. 3) über; dies gilt auch für die bei der Vollzugsdirektion anhängigen Verfahren, in denen diese Behörde sachlich in Betracht kommende Oberbehörde ist.“
  * § 181a Abs 2: „Die Zuständigkeit zur Weiterführung der mit Ablauf des 31. Dezember 2013 bei den Vollzugskammern anhängigen Verfahren wegen gegen die Person des Anstaltsleiters gerichteter Ordnungswidrigkeiten (§ 116 Abs. 1) geht mit 1. Jänner 2014 auf die Vollzugsdirektion über.“
  * § 181a Abs 3: „Im Fall des Übergangs der Zuständigkeit nach Abs. 1 und 2 sind die Akten des Verfahrens an die mit 1. Jänner 2014 zuständige Behörde zu übermitteln.“
  * § 181a Abs 4: „Der Verwaltungsgerichtshof bleibt zur Weiterführung der mit Ablauf des 31. Dezember 2013 anhängigen Verfahren über Beschwerden nach diesem Bundesgesetz zuständig.“
  * § 181a Abs 5: „Ist der Bescheid einer Vollzugskammer oder einer Vollzugsbehörde, die mit Ende des 31. Dezember 2013 zur Erlassung dieses Bescheides zuständig ist, die mit 1. Jänner 2014 zur Erlassung dieses Bescheides jedoch nicht mehr zuständig ist, dessen Zustellung vor dem Ablauf des 31. Dezember 2013 veranlasst worden ist, bis zum Ablauf dieses Tages nicht gültig zugestellt worden, so gilt dieser Bescheid dennoch gegenüber allen Parteien, denen gegenüber die Zustellung veranlasst worden ist, als zugestellt.“
  * § 181a Abs 6 Satz 1: „Wird durch die Zustellung der Lauf einer Frist bestimmt, so beginnt diese Frist mit jenem Zeitpunkt zu laufen, in dem der Bescheid nach den Bestimmungen des Zustellgesetzes – ZustG, BGBl. Nr. 200/1982, als zugestellt gelten würde.“
  * § 181a Abs 6 Satz 2: „Der Vollzug des Bescheides ist bis zu diesem Zeitpunkt gehemmt.“
  * § 181a Abs 6 Satz 3: „Tritt der im ersten Satz genannte Fall nicht bis zum Ablauf des 30. Juni 2014 ein, tritt der Bescheid von Gesetzes wegen außer Kraft.“
  * § 181a Abs 7 Satz 1: „Ist ein Bescheid nach diesem Bundesgesetz, gegen den eine Beschwerde an die Vollzugskammer oder eine Berufung zulässig ist, vor Ablauf des 31. Dezember 2013 erlassen worden, läuft die Berufungs- oder Beschwerdefrist mit Ende des 31. Dezember 2013 noch und wurde gegen diesen Bescheid nicht bereits bis zum Ablauf des 31. Dezember 2013 Berufung oder Beschwerde erhoben, so kann gegen ihn vom 1. Jänner bis zum Ablauf des 15. Jänner 2014 Beschwerde an das nach den §§ 16 Abs. 3 und 16a Abs. 1 zuständige Gericht erhoben werden.“
  * § 181a Abs 7 Satz 2: „Eine gegen einen solchen Bescheid bis zum Ablauf des 31. Dezember 2013 erhobene Berufung gilt als rechtzeitig erhobene Beschwerde nach den §§ 16 Abs. 3 und 16a Abs. 1.“
  * § 181a Abs 8: „Ist ein Bescheid nach diesem Bundesgesetz, gegen den eine Beschwerde nach Art. 130 Abs. 1 lit. a B-VG in der bis zum Ablauf des 31. Dezember 2013 geltenden Fassung beim Verwaltungsgerichtshof zulässig ist, vor Ablauf des 31. Dezember 2013 erlassen worden, läuft die Beschwerdefrist mit Ende des 31. Dezember 2013 noch und wurde gegen diesen Bescheid nicht bereits bis zum Ablauf des 31. Dezember 2013 Beschwerde beim Verwaltungsgerichtshof erhoben, so kann gegen ihn vom 1. Jänner bis zum Ablauf des 12. Februar 2014 Beschwerde an das Oberlandesgericht Wien erhoben werden.“
  * § 181a Abs 9: „Jeder Bescheid, der nach Ablauf des 31. Oktober 2013 genehmigt wird, hat einen Hinweis auf die Rechtsfolgen des Abs. 7 und 8 zu enthalten.“
* **§ 181b StVG:**
  * § 181b: „§§ 106 Abs. 4 und 149 Abs. 5 in der Fassung des Bundesgesetzblattes BGBl. I Nr. 26/2016 dienen der Umsetzung der Richtlinie 2012/29/EU über Mindeststandards für die Rechte, die Unterstützung und den Schutz von Opfern von Straftaten sowie zur Ersetzung des Rahmenbeschlusses 2001/220/JI ABl. Nr. L 315 vom 14.11.2012 S 57.“
* **§ 182 StVG:**
  * § 182 Satz 1: „Mit der Vollziehung dieses Bundesgesetzes ist der Bundesminister für Justiz betraut.“
  * § 182 Satz 2: „Der Bundesminister für Justiz hat bei der Vollziehung der §§ 44 bis 55, 66 bis 84 und 164 bis 170 das Einvernehmen mit der Bundesministerin für Arbeit, Soziales, Gesundheit und Konsumentenschutz zu pflegen.“
* **Art. 20 StVG (BGBl. Nr. 605/1987):**
  * Art 20 Abs 1 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 20 Abs 1 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung oder Wiederaufnahme des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
  * Art 20 Abs 2 Satz 1: „Entfallen bei Personen, deren Unterbringung in einer Anstalt für gefährliche Rückfallstäter angeordnet worden ist, die Voraussetzungen dieser Unterbringung auf Grund des § 23 StGB in der Fassung des Art. I Z 4 dieses Bundesgesetzes, so hat dies während der Unterbringung das Vollzugsgericht (§§ 16, 162 … ), sonst das erkennende Gericht von Amts wegen oder auf Antrag des öffentlichen Anklägers oder des Verurteilten festzustellen.“
  * Art 20 Abs 2 Satz 2: „Das Vollzugsgericht hat diese Feststellung so rechtzeitig zu treffen, daß sie mit 1. März 1988 wirksam werden kann, das erkennende Gericht spätestens anläßlich der im § 24 Abs. 2 zweiter Satz StGB vorgesehenen Prüfung.“
  * Art 20 Abs 2 Satz 3: „§ 17 Abs. 3 bis 5 StVG ist anzuwenden.“
  * Art 20 Abs 3: „Entscheidungen über die bedingte Entlassung nach § 46 StGB in der Fassung des Art. I Z 9 dieses Bundesgesetzes können bereits von dem seiner Kundmachung folgenden Tag an getroffen werden, dürfen aber frühestens mit 1. März 1988 wirksam werden.“
  * Art 20 Abs 4 Satz 1: „Änderungen der sachlichen Zuständigkeit der Gerichte durch Bestimmungen dieses Bundesgesetzes haben auf anhängige Strafverfahren keinen Einfluß.“
  * Art 20 Abs 4 Satz 2: „Ist jedoch im Zeitpunkt des Inkrafttretens dieser Bestimmungen eine Anklageschrift oder ein Strafantrag noch nicht eingebracht worden, so sind diese beim nunmehr zuständigen Gericht einzubringen.“
  * Art 20 Abs 4 Satz 3: „Dieses Gericht ist auch zuständig, wenn nach Inkrafttreten der erwähnten Bestimmungen ein Urteil infolge einer Nichtigkeitsbeschwerde, Berufung oder Wiederaufnahme des Strafverfahrens oder infolge eines Einspruches aufgehoben wird.“
  * Art 20 Abs 5: „Artikel III des Strafvollzugsanpassungsgesetzes, BGBl. Nr. 424/1974, zuletzt geändert durch das Bundesgesetz BGBl. Nr. 554/1986, ist bis zum Inkrafttreten dieses Bundesgesetzes mit der Maßgabe anzuwenden, daß im Abs. 1 an die Stelle des Ausdruckes … 31. Dezember 1987 … der Ausdruck … 29. Feber 1988 … tritt.“
  * Art 20 Abs 6: „Eine nach früherem Recht bereits eingetretene Beschränkung der Auskunft aus dem Strafregister kann nur durch eine neue Verurteilung aufgehoben werden, die entweder selbst nicht der Beschränkung der Auskunft unterliegt oder im Zusammenhalt mit den früheren Verurteilungen Zahl und Ausmaß der Verurteilungen insgesamt so vermehrt, daß eine Beschränkung der Auskunft nicht mehr zulässig ist.“
  * Art 20 Abs 7 Satz 1: „Verordnungen auf Grund dieses Bundesgesetzes können bereits von dem seiner Kundmachung folgenden Tag an erlassen werden.“
  * Art 20 Abs 7 Satz 2: „Diese Verordnungen dürfen frühestens mit 1. März 1988, soweit sie sich aber auf die im Art. XIX Abs. 2 und 3 bezogenen Bestimmungen gründen, frühestens mit 1. Jänner 1989 und, soweit sie sich auf die im Art. XIX Abs. 4 bezogenen Bestimmungen gründen, frühestens mit 1. Jänner 1990 in Kraft treten.“
  * Art 20 Abs 8 Satz 1: „Verweisungen in diesem Bundesgesetz auf andere Rechtsvorschriften des Bundes sind als Verweisungen auf die jeweils geltende Fassung zu verstehen.“
  * Art 20 Abs 8 Satz 2: „Wird in anderen Bundesgesetzen auf Bestimmungen verwiesen, an deren Stelle mit dem Inkrafttreten dieses Bundesgesetzes neue Bestimmungen wirksam werden, so sind diese Verweisungen auf die entsprechenden neuen Bestimmungen zu beziehen.“
* **Art. 34 StVG (BGBl. Nr. 628/1991):**
  * Art 34 Abs 1 Satz 1: „Dieses Bundesgesetz tritt mit 1. März 1992 in Kraft.“
  * Art 34 Abs 1 Satz 2: „Es ist auf Exekutionsverfahren anzuwenden, in denen der Exekutionsantrag nach dem 29. Februar 1992 bei Gericht eingelangt ist.“
  * Art 34 Abs 2 Satz 1: „Für Leistungen, die am Tag des Inkrafttretens dieses Bundesgesetzes oder später fällig werden, gelten die neuen Vorschriften, auch wenn die Exekution bereits vor diesem Zeitpunkt beantragt wurde.“
  * Art 34 Abs 2 Satz 2: „Auf Antrag des betreibenden Gläubigers, des Verpflichteten oder des Drittschuldners hat das Exekutionsgericht die Exekutionsbewilligung entsprechend zu ändern.“
  * Art 34 Abs 3: „Abs. 2 ist auch bei jeder Änderung durch Verordnung nach § 292g EO anzuwenden … .“
  * Art 34 Abs 13: „Soweit in anderen Bundesgesetzen und Verordnungen auf Bestimmungen verwiesen wird, die durch dieses Bundesgesetz geändert oder aufgehoben werden, erhält die Verweisung ihren Inhalt aus den entsprechenden Bestimmungen dieses Bundesgesetzes.“
  * Art 34 Abs 14: „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
  * Art 34 Abs 15 Satz 1: „Verordnungen nach diesem Bundesgesetz können bereits ab dem auf seine Kundmachung folgenden Tag erlassen werden.“
  * Art 34 Abs 15 Satz 2: „Sie dürfen jedoch frühestens mit diesem Bundesgesetz in Kraft treten.“
* **Art. 33 StVG (BGBl. I Nr. 26/2000):**
  * Art 33 Abs 1 Satz 1: „Dieses Bundesgesetz tritt - soweit sich dies nicht bereits aus den einzelnen Artikeln ergibt - in Kraft:“
  * Art 33 Abs 1 Z 1: „hinsichtlich des Art. 7 (Gerichtsgebührengesetz): Z 1 bis 3 (§ 4 Abs. 2 und 4, Entfall des § 6a) und 5 bis 13 (§ 31; Anmerkung 9 zu Tarifpost 1, Anmerkung 6 zu Tarifpost 2, Anmerkung 6 zu Tarifpost 3; Tarifpost 6, 13 und 14) mit 1. Juni 2000, Z 4 (§ 21 Abs. 4) mit 1. Jänner 2001;“
  * Art 33 Abs 1 Z 2: „hinsichtlich des Art. 8 (Gerichtliches Einbringungsgesetz 1962) mit 1. Jänner 2001;“
  * Art 33 Abs 1 Z 3: „hinsichtlich der Art. 3 (Gerichtsorganisationsgesetz), 4 (Zivilprozessordnung), 5 (Strafprozessordnung 1975), 6 (Strafvollzugsgesetz), 11 (Finanzstrafgesetz), 27 (Altlastensanierungsgesetz), 28 (Umweltförderungsgesetz) und 29 (Telekommunikationsgesetz) mit 1. Juni 2000.“
  * Art 33 Abs 2: „§ 31a GGG ist für die mit Art. 7 dieses Bundesgesetzes sowie mit dem Bundesgesetz BGBl. I Nr. 106/1999 jeweils zahlenmäßig geänderten Gerichtsgebührenbeträge mit der Maßgabe anzuwenden, dass Ausgangsgrundlage für die Neufestsetzung der geänderten Gebührenbeträge die für August 1994 verlautbarte Indexzahl des vom Österreichischen Statistischen Zentralamt veröffentlichten Verbraucherpreisindex 1986 ist.“
  * Art 33 Abs 3: „Art. 7 Z 1 bis 3 und 5 bis 13 sind auf alle Schriften und Amtshandlungen anzuwenden, hinsichtlich deren der Anspruch auf die Gebühr nach dem 31. Mai 2000 begründet wird.“
  * Art 33 Abs 4 Satz 1: „Mit Ablauf des 31. Dezember 2000 werden die Einbringungsstellen bei den Oberlandesgerichten Linz, Graz und Innsbruck aufgelassen.“
  * Art 33 Abs 4 Satz 2: „Die Einbringungsstelle beim Oberlandesgericht Wien erhält mit Wirkung vom 1. Jänner 2001 die Bezeichnung … Einbringungsstelle … und ist mit diesem Tag auch für die Aufgaben der aufgelassenen Einbringungsstellen bei den anderen Oberlandesgerichten zuständig.“
  * Art 33 Abs 4 Satz 3: „Eintreibungen sowie Stundungs- und Nachlassverfahren, die im Zeitpunkt des Inkrafttretens des Art. 8 bei den Einbringungsstellen bei den Oberlandesgerichten Linz, Graz und Innsbruck anhängig sind, sind ab diesem Zeitpunkt von der Einbringungsstelle weiter zu führen.“
* **Art. 12 StVG (BGBl. I Nr. 130/2001):**
  * Art 12 Abs 1 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem In-Kraft-Treten das Urteil in erster Instanz gefällt worden ist.“
  * Art 12 Abs 1 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
* **Art. 10 StVG (BGBl. I Nr. 134/2002):**
  * Art 10 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem In-Kraft-Treten das Urteil in erster Instanz gefällt worden ist.“
  * Art 10 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
* **Art. 7 StVG (BGBl. I Nr. 15/2004):**
  * Art 7 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem In-Kraft-Treten das Urteil in erster Instanz gefällt worden ist.“
  * Art 7 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
* **Art. 7 StVG (BGBl. I Nr. 109/2007):**
  * Art 7 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 7 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
* **Art. 17 § 6 StVG (BGBl. I Nr. 190/2013):**
  * Art 17 § 6: „Die in diesem Bundesgesetz verwendeten personenbezogenen Ausdrücke betreffen, soweit dies inhaltlich in Betracht kommt, Frauen und Männer gleichermaßen.“
* **Art. 115 StVG (BGBl. I Nr. 32/2018):**
  * Art 115 Abs 1 Satz 1: „Art. 103, 104, 105, 106, 107, 108, 109, 112 und 114 dieses Bundesgesetzes dienen der Durchführung der Verordnung (EU) 2016/679 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten, zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG (Datenschutz-Grundverordnung), ABl. Nr. L 119 vom 4.5.2016 S. 1.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu den §§ 181 bis 182 abgefragt am 23. Dezember 2026 (RIS, Justiz): je 0 Treffer. Zu den Übergangsartikeln nicht abgefragt, weil die Abfrage die Artikel verschiedener Gesetze nicht unterscheidet.

## Spannungen

Keine.

## Befunde

* **Ein Satz, viele Artikel (`stvgUebergangsartikel`):** Die Art. 7 (BGBl. I Nr. 15/2004 und 109/2007), 10 und 12 Abs 1 ordnen wortgleich an, dass geänderte Strafbestimmungen nach einem früheren Urteil erster Instanz nicht gelten und nach Aufhebung die §§ 1, 61 StGB; Art. 20 Abs 1 nennt nur vier statt fünf Gründe (ohne Erneuerung).
* **Übergang 2014 (`stvgUebergang2014`):** Anhängige Verfahren gehen auf das Vollzugsgericht über, außer Ordnungswidrigkeiten gegen die Anstaltsleitung: diese gehen an die Vollzugsdirektion.
* **Stichtage:** Die Stände der Module der §§ 1 bis 158 sind gegen § 181 Abs 1 bis 34 verglichen; keine Abweichung gefunden.

**Annahmen:** Die Fristenden 15. Jänner und 12. Februar 2014 (beides Werktage, Mittwoch) werden nicht verschoben. Der Tag des Inkrafttretens der Artikel ist, wo der Artikel ihn nicht nennt, Eingabe.

## Nicht modelliert

* @nicht-modelliert p181/abs1/satz1: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs1/satz2: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs2: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs3/satz1: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs3/satz2: Ermächtigung zu Vorbereitungen (historisch)
* @nicht-modelliert p181/abs4: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs5: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs6: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs7: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs8: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs9: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs10: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs11: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs12: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs13: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs14/satz1: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs14/satz2: Ermächtigung zu Vorbereitungen (historisch)
* @nicht-modelliert p181/abs15: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs16: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs17: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs18: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs19: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs20: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs21: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs22: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs23/satz1: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs23/satz2: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs23/satz3: Fortbestellung der Vertrauenspersonen bis 30. Juni 2012 (historisch)
* @nicht-modelliert p181/abs24: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs25/satz1: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs26/satz1: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs26/satz2: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs26/satz3: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs26/satz4: Ermächtigung zu Vorbereitungen (historisch)
* @nicht-modelliert p181/abs27/satz1: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs27/satz2: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs28: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs29: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs30: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs31: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs32: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs33/satz1: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs33/satz2: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs34/satz1: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs34/satz2: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181/abs34/satz3: Inkrafttretens- oder Außerkrafttretensregel; die Stichtage stehen als Geltung in den Modulen
* @nicht-modelliert p181a/abs3: Aktenübermittlung als Folge des Zuständigkeitsübergangs, ohne eigene Voraussetzung
* @nicht-modelliert p181b/t1: Hinweis auf die Umsetzung der Richtlinie 2012/29/EU
* @nicht-modelliert p182/t1/satz1: Vollziehungsklausel
* @nicht-modelliert art115/abs1/satz1: Hinweis auf die Durchführung der Datenschutz-Grundverordnung (andere Gesetze)
* @nicht-modelliert art115/abs1/satz2: Hinweis auf die Durchführung der Datenschutz-Grundverordnung (andere Gesetze)
* @nicht-modelliert art17p6/t1: Sprachliche Gleichbehandlung
* @nicht-modelliert art12/abs2: betrifft Bestimmungen eines anderen Gesetzes (nicht des StVG)
* @nicht-modelliert art20/abs2/satz1: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art20/abs2/satz2: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art20/abs2/satz3: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art20/abs3: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art20/abs4/satz1: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art20/abs4/satz2: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art20/abs4/satz3: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art20/abs5: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art20/abs6: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art20/abs7/satz1: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art20/abs7/satz2: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art20/abs8/satz1: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art20/abs8/satz2: Übergangsregel zu den Änderungen des Strafgesetzbuchs durch BGBl. Nr. 605/1987; gleichlautend in `StGB.Uebergang1987` gerechnet
* @nicht-modelliert art33/abs1/satz1: Inkrafttreten und Übergang zu Gerichtsgebühren und Einbringungsstellen (andere Gesetze)
* @nicht-modelliert art33/abs1/z1: Inkrafttreten und Übergang zu Gerichtsgebühren und Einbringungsstellen (andere Gesetze)
* @nicht-modelliert art33/abs1/z2: Inkrafttreten und Übergang zu Gerichtsgebühren und Einbringungsstellen (andere Gesetze)
* @nicht-modelliert art33/abs1/z3: Inkrafttreten und Übergang zu Gerichtsgebühren und Einbringungsstellen (andere Gesetze)
* @nicht-modelliert art33/abs2: Inkrafttreten und Übergang zu Gerichtsgebühren und Einbringungsstellen (andere Gesetze)
* @nicht-modelliert art33/abs3: Inkrafttreten und Übergang zu Gerichtsgebühren und Einbringungsstellen (andere Gesetze)
* @nicht-modelliert art33/abs4/satz1: Inkrafttreten und Übergang zu Gerichtsgebühren und Einbringungsstellen (andere Gesetze)
* @nicht-modelliert art33/abs4/satz2: Inkrafttreten und Übergang zu Gerichtsgebühren und Einbringungsstellen (andere Gesetze)
* @nicht-modelliert art33/abs4/satz3: Inkrafttreten und Übergang zu Gerichtsgebühren und Einbringungsstellen (andere Gesetze)
* @nicht-modelliert art34/abs1/satz1: Inkrafttreten und Übergang zur Exekutionsordnung (andere Gesetze)
* @nicht-modelliert art34/abs1/satz2: Inkrafttreten und Übergang zur Exekutionsordnung (andere Gesetze)
* @nicht-modelliert art34/abs2/satz1: Inkrafttreten und Übergang zur Exekutionsordnung (andere Gesetze)
* @nicht-modelliert art34/abs2/satz2: Inkrafttreten und Übergang zur Exekutionsordnung (andere Gesetze)
* @nicht-modelliert art34/abs3: Inkrafttreten und Übergang zur Exekutionsordnung (andere Gesetze)
* @nicht-modelliert art34/abs4: Inkrafttreten und Übergang zur Exekutionsordnung (andere Gesetze)
* @nicht-modelliert art34/abs11: Inkrafttreten und Übergang zur Exekutionsordnung (andere Gesetze)
* @nicht-modelliert art34/abs13: Inkrafttreten und Übergang zur Exekutionsordnung (andere Gesetze)
* @nicht-modelliert art34/abs14: Inkrafttreten und Übergang zur Exekutionsordnung (andere Gesetze)
* @nicht-modelliert art34/abs15/satz1: Inkrafttreten und Übergang zur Exekutionsordnung (andere Gesetze)
* @nicht-modelliert art34/abs15/satz2: Inkrafttreten und Übergang zur Exekutionsordnung (andere Gesetze)
* @nicht-modelliert art34/abs16: Inkrafttreten und Übergang zur Exekutionsordnung (andere Gesetze)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 181, 181a, 182 StVG und Übergangsartikel (Vollzugsdirektion und Vollzugsgericht 2014, Einvernehmen, Urteil erster Instanz) | `stvgUebergang2014`, `stvgUebergangsartikel`

namespace AustrianLawLean.StVG.Uebergang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StGB.UebergangStammfassung (Rechtsmittelerfolg)
open AustrianLawLean.StGB.UebergangUrteilsregel (Schicksal)

/-! ## § 181 Abs 25 Satz 2 -/

/-- Inkrafttreten des § 156c Abs 1a (§ 181 Abs 25). -/
def hausarrest2013 : Datum := ⟨2013, 1, 1⟩

/-- § 181 Abs 25 Satz 2: § 156c Abs 1a gilt nicht für Verurteilte, die am 1. Jänner 2013 bereits im elektronisch überwachten Hausarrest angehalten wurden. Vor dem 1. Jänner 2013 gab es den Absatz nicht.
@key p181/abs25/satz2 -/
def paragraph156cAbs1aAnwendbar (tag : Datum) (am1Jaenner2013ImHausarrest : Bool) : Folge :=
  if Datum.lt tag hausarrest2013 then .ausgeschlossen
  else Folge.wenn (Wertung.ofBool (!am1Jaenner2013ImHausarrest))

/-! ## § 181a: Übergang mit 1. Jänner 2014 -/

/-- Wo das Verfahren am 31. Dezember 2013 anhängig war. -/
inductive Vorbehoerde where
  | vollzugskammer
  /-- Vollzugsdirektion als sachlich in Betracht kommende Oberbehörde. -/
  | vollzugsdirektionAlsOberbehoerde
  /-- Vollzugsdirektion in anderer Funktion. -/
  | vollzugsdirektionSonst
  | verwaltungsgerichtshof
  deriving DecidableEq, Repr

/-- Wohin das Verfahren geht. -/
inductive Nachfolger where
  | vollzugsgericht
  | vollzugsdirektion
  | verwaltungsgerichtshof
  deriving DecidableEq, Repr

/-- § 181a Abs 1, 2 und 4: Wer führt das Verfahren ab 1. Jänner 2014 weiter? `gegenAnstaltsleiter`: Verfahren wegen gegen die Person des Anstaltsleiters gerichteter Ordnungswidrigkeiten (§ 116 Abs 1).
    `none`: Die Vollzugsdirektion in anderer Funktion nennt § 181a nicht.
@key p181a/abs1
@key p181a/abs2
@key p181a/abs4 -/
def weiterfuehrung (b : Vorbehoerde) (gegenAnstaltsleiter : Bool) : Option Nachfolger :=
  match b with
  | .vollzugskammer => some (if gegenAnstaltsleiter then .vollzugsdirektion else .vollzugsgericht)
  | .vollzugsdirektionAlsOberbehoerde => some (if gegenAnstaltsleiter then .vollzugsdirektion else .vollzugsgericht)
  | .vollzugsdirektionSonst => none
  | .verwaltungsgerichtshof => some .verwaltungsgerichtshof

/-- Ende des 31. Dezember 2013. -/
def letzterTag2013 : Datum := ⟨2013, 12, 31⟩

/-- § 181a Abs 5: Der Bescheid gilt trotz fehlender Zustellung als zugestellt, wenn die Behörde am 31. Dezember 2013 zuständig war und am 1. Jänner 2014 nicht mehr, die Zustellung vorher veranlasst wurde und bis 31. Dezember 2013 nicht gültig war.
@key p181a/abs5 -/
def giltAlsZugestellt (zustaendigAm31 zustaendigAm1 : Bool) (veranlasst : Datum) (gueltigZugestelltBis31 : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (zustaendigAm31 && !zustaendigAm1 && Datum.le veranlasst letzterTag2013 && !gueltigZugestelltBis31))

/-- Letzter Tag, an dem der in Abs 6 Satz 1 genannte Fall eintreten kann. -/
def letzterTagZustellung : Datum := ⟨2014, 6, 30⟩

/-- § 181a Abs 6 Satz 1 und 2 (im Fall des Abs 5): Wird durch die Zustellung der Lauf einer Frist bestimmt, beginnt sie mit dem Tag, an dem der Bescheid nach dem Zustellgesetz als zugestellt gelten würde; bis dahin ist der Vollzug gehemmt.
    `giltNachAbs5`: Der Bescheid gilt nach Abs 5 als zugestellt; `fristDurchZustellung`: die Zustellung bestimmt den Lauf einer Frist; `zustellungNachZustG`: der Tag der Zustellung nach dem Zustellgesetz, falls er eingetreten ist. Ergebnis: Fristbeginn und Hemmung des Vollzugs; `none`: Abs 6 ist nicht anwendbar.
    Eine Zustellung nach dem 30. Juni 2014 setzt keine Frist mehr in Gang, weil der Bescheid dann außer Kraft ist (Satz 3).
@key p181a/abs6/satz1
@key p181a/abs6/satz2 -/
def fristbeginnUndHemmung (tag : Datum) (giltNachAbs5 : Folge) (fristDurchZustellung : Bool) (zustellungNachZustG : Option Datum) : Option (Option Datum × Bool) :=
  if giltNachAbs5 != .besteht || !fristDurchZustellung then none
  else some (match zustellungNachZustG with
    | some z => if Datum.le z tag && Datum.le z letzterTagZustellung then (some z, false) else (none, true)
    | none => (none, true))

/-- § 181a Abs 6 Satz 3: Tritt der im ersten Satz genannte Fall nicht bis zum Ablauf des 30. Juni 2014 ein, tritt der Bescheid von Gesetzes wegen außer Kraft. Ist Satz 1 nicht anwendbar, regelt Satz 3 nichts.
@key p181a/abs6/satz3 -/
def bescheidAusserKraft (tag : Datum) (giltNachAbs5 : Folge) (fristDurchZustellung : Bool) (zustellungNachZustG : Option Datum) : Folge :=
  if giltNachAbs5 != .besteht || !fristDurchZustellung then .nichtGeregelt
  else match zustellungNachZustG with
    | some z => if Datum.le z letzterTagZustellung then .ausgeschlossen else if Datum.lt letzterTagZustellung tag then .besteht else .nichtGeregelt
    | none => if Datum.lt letzterTagZustellung tag then .besteht else .nichtGeregelt

/-- Das Fenster einer Übergangsbeschwerde ab 1. Jänner 2014 bis `ende`. Ist die Regel nicht anwendbar (`anwendbar = false`) oder das Fenster noch nicht offen, regelt der Satz nichts; nach dem Fenster ist sie ausgeschlossen. -/
def beschwerdefenster (anwendbar : Bool) (ende tag : Datum) : Folge :=
  if !anwendbar || Datum.lt tag ⟨2014, 1, 1⟩ then .nichtGeregelt
  else if Datum.le tag ende then .besteht else .ausgeschlossen

/-- § 181a Abs 7 Satz 1: Beschwerde vom 1. bis 15. Jänner 2014 an das Vollzugsgericht. `zulaessig`: Beschwerde an die Vollzugskammer oder Berufung; `fristLaeuftNoch` und `schonErhoben` mit Ende 2013.
@key p181a/abs7/satz1 -/
def beschwerdeNachAbs7 (erlassen : Datum) (zulaessig fristLaeuftNoch schonErhoben : Bool) (tag : Datum) : Folge :=
  beschwerdefenster (Datum.le erlassen letzterTag2013 && zulaessig && fristLaeuftNoch && !schonErhoben) ⟨2014, 1, 15⟩ tag

/-- § 181a Abs 7 Satz 2: Eine bis Ende 2013 erhobene Berufung gilt als rechtzeitige Beschwerde.
@key p181a/abs7/satz2 -/
def berufungGiltAlsBeschwerde (erhoben : Datum) : Folge :=
  Folge.angeordnet (Wertung.ofBool (Datum.le erhoben letzterTag2013))

/-- § 181a Abs 8: Statt der Beschwerde an den Verwaltungsgerichtshof bis 12. Februar 2014 Beschwerde an das OLG Wien.
@key p181a/abs8 -/
def beschwerdeNachAbs8 (erlassen : Datum) (vwghZulaessig fristLaeuftNoch schonErhoben : Bool) (tag : Datum) : Folge :=
  beschwerdefenster (Datum.le erlassen letzterTag2013 && vwghZulaessig && fristLaeuftNoch && !schonErhoben) ⟨2014, 2, 12⟩ tag

/-- § 181a Abs 9: Bescheide, die nach dem 31. Oktober 2013 genehmigt werden, weisen auf die Rechtsfolgen der Abs 7 und 8 hin.
@key p181a/abs9 -/
def hinweisPflicht (genehmigt : Datum) : Folge := Folge.angeordnet (Wertung.ofBool (Datum.lt ⟨2013, 10, 31⟩ genehmigt))

/-! ## § 182 -/

/-- § 182 Satz 2: Bei welchen Paragraphen ist das Einvernehmen mit dem Sozialministerium zu pflegen? 44 bis 55, 66 bis 84 und 164 bis 170 (167a liegt dazwischen).
@key p182/t1/satz2 -/
def einvernehmen (paragraph : Nat) : Folge :=
  Folge.angeordnet (Wertung.ofBool (decide ((44 ≤ paragraph ∧ paragraph ≤ 55) ∨ (66 ≤ paragraph ∧ paragraph ≤ 84) ∨ (164 ≤ paragraph ∧ paragraph ≤ 170))))

/-! ## Übergangsartikel -/

/-- Art. 7 (BGBl. I Nr. 15/2004 und 109/2007), Art. 10 und Art. 12 Abs 1: Die geänderten Strafbestimmungen gelten nicht nach einem Urteil erster Instanz vor dem Inkrafttreten; nach Aufhebung aus fünf Gründen §§ 1, 61 StGB.
@key art7@NOR40050437/t1
@key art7@NOR40095453/t1
@key art10/t1
@key art12/abs1 -/
def urteilUebergang (inkraft : Datum) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option AustrianLawLean.StGB.UebergangStammfassung.Vorgehen :=
  AustrianLawLean.StGB.AnmerkungsartikelUebergang.uebergangsregel inkraft urteil erfolg

/-- Art. 20 Abs 1 (BGBl. Nr. 605/1987, Inkrafttreten 1. März 1988): dieselbe Regel mit vier Gründen ohne Erneuerung.
@key art20/abs1 -/
def urteilUebergang1987 (urteil : Option Datum) (schicksal : Option Schicksal) : Option AustrianLawLean.StGB.UebergangUrteilsregel.Vorgehen :=
  AustrianLawLean.StGB.Uebergang1987.urteilsregel AustrianLawLean.StGB.Uebergang1987.stichtag urteil schicksal

/-! ## Grenzfälle -/

/-- § 181 Abs 25 Satz 2. -/
theorem stvgHausarrest2013 :
    paragraph156cAbs1aAnwendbar ⟨2013, 1, 1⟩ false = .besteht ∧ paragraph156cAbs1aAnwendbar ⟨2013, 1, 1⟩ true = .ausgeschlossen
      ∧ paragraph156cAbs1aAnwendbar ⟨2012, 12, 31⟩ false = .ausgeschlossen := by decide

/-- § 181a Abs 1 bis 4. -/
theorem stvgUebergang2014 :
    weiterfuehrung .vollzugskammer false = some .vollzugsgericht ∧ weiterfuehrung .vollzugskammer true = some .vollzugsdirektion
      ∧ weiterfuehrung .vollzugsdirektionAlsOberbehoerde false = some .vollzugsgericht
      ∧ weiterfuehrung .vollzugsdirektionAlsOberbehoerde true = some .vollzugsdirektion
      ∧ weiterfuehrung .vollzugsdirektionSonst false = none ∧ weiterfuehrung .verwaltungsgerichtshof true = some .verwaltungsgerichtshof := by decide

/-- § 181a Abs 5 und 6. -/
theorem stvgZustellung2014 :
    giltAlsZugestellt true false ⟨2013, 12, 31⟩ false = .besteht ∧ giltAlsZugestellt true true ⟨2013, 12, 31⟩ false = .nichtGeregelt
      ∧ giltAlsZugestellt false false ⟨2013, 12, 31⟩ false = .nichtGeregelt ∧ giltAlsZugestellt true false ⟨2014, 1, 1⟩ false = .nichtGeregelt
      ∧ giltAlsZugestellt true false ⟨2013, 12, 31⟩ true = .nichtGeregelt
      ∧ fristbeginnUndHemmung ⟨2014, 2, 1⟩ .besteht true (some ⟨2014, 2, 1⟩) = some (some ⟨2014, 2, 1⟩, false)
      ∧ fristbeginnUndHemmung ⟨2014, 1, 31⟩ .besteht true (some ⟨2014, 2, 1⟩) = some (none, true)
      ∧ fristbeginnUndHemmung ⟨2014, 2, 1⟩ .besteht true none = some (none, true)
      ∧ fristbeginnUndHemmung ⟨2014, 7, 2⟩ .besteht true (some ⟨2014, 6, 30⟩) = some (some ⟨2014, 6, 30⟩, false)
      ∧ fristbeginnUndHemmung ⟨2014, 7, 2⟩ .besteht true (some ⟨2014, 7, 1⟩) = some (none, true)
      ∧ fristbeginnUndHemmung ⟨2014, 2, 1⟩ .nichtGeregelt true (some ⟨2014, 2, 1⟩) = none
      ∧ fristbeginnUndHemmung ⟨2014, 2, 1⟩ .besteht false (some ⟨2014, 2, 1⟩) = none
      ∧ bescheidAusserKraft ⟨2014, 7, 1⟩ .besteht true (some ⟨2014, 6, 30⟩) = .ausgeschlossen
      ∧ bescheidAusserKraft ⟨2014, 7, 1⟩ .besteht true (some ⟨2014, 7, 1⟩) = .besteht
      ∧ bescheidAusserKraft ⟨2014, 6, 30⟩ .besteht true (some ⟨2014, 7, 1⟩) = .nichtGeregelt
      ∧ bescheidAusserKraft ⟨2014, 7, 1⟩ .besteht true none = .besteht
      ∧ bescheidAusserKraft ⟨2014, 6, 30⟩ .besteht true none = .nichtGeregelt
      ∧ bescheidAusserKraft ⟨2014, 7, 1⟩ .nichtGeregelt true none = .nichtGeregelt
      ∧ bescheidAusserKraft ⟨2014, 7, 1⟩ .besteht false none = .nichtGeregelt := by decide

/-- § 181a Abs 7 bis 9: Grenztage. -/
theorem stvgBeschwerdefenster2014 :
    beschwerdeNachAbs7 ⟨2013, 12, 31⟩ true true false ⟨2014, 1, 1⟩ = .besteht ∧ beschwerdeNachAbs7 ⟨2013, 12, 31⟩ true true false ⟨2014, 1, 15⟩ = .besteht
      ∧ beschwerdeNachAbs7 ⟨2013, 12, 31⟩ true true false ⟨2014, 1, 16⟩ = .ausgeschlossen
      ∧ beschwerdeNachAbs7 ⟨2013, 12, 31⟩ true true false ⟨2013, 12, 31⟩ = .nichtGeregelt
      ∧ beschwerdeNachAbs7 ⟨2014, 1, 1⟩ true true false ⟨2014, 1, 2⟩ = .nichtGeregelt
      ∧ beschwerdeNachAbs7 ⟨2013, 12, 31⟩ false true false ⟨2014, 1, 2⟩ = .nichtGeregelt
      ∧ beschwerdeNachAbs7 ⟨2013, 12, 31⟩ true false false ⟨2014, 1, 2⟩ = .nichtGeregelt
      ∧ beschwerdeNachAbs7 ⟨2013, 12, 31⟩ true true true ⟨2014, 1, 2⟩ = .nichtGeregelt
      ∧ beschwerdeNachAbs8 ⟨2013, 12, 31⟩ true true false ⟨2014, 2, 12⟩ = .besteht ∧ beschwerdeNachAbs8 ⟨2013, 12, 31⟩ true true false ⟨2014, 2, 13⟩ = .ausgeschlossen
      ∧ beschwerdeNachAbs8 ⟨2013, 12, 31⟩ true true false ⟨2014, 1, 1⟩ = .besteht ∧ beschwerdeNachAbs8 ⟨2013, 12, 31⟩ true true false ⟨2013, 12, 31⟩ = .nichtGeregelt
      ∧ beschwerdeNachAbs8 ⟨2014, 1, 1⟩ true true false ⟨2014, 1, 2⟩ = .nichtGeregelt ∧ beschwerdeNachAbs8 ⟨2013, 12, 31⟩ false true false ⟨2014, 1, 2⟩ = .nichtGeregelt
      ∧ beschwerdeNachAbs8 ⟨2013, 12, 31⟩ true false false ⟨2014, 1, 2⟩ = .nichtGeregelt ∧ beschwerdeNachAbs8 ⟨2013, 12, 31⟩ true true true ⟨2014, 1, 2⟩ = .nichtGeregelt
      ∧ berufungGiltAlsBeschwerde ⟨2013, 12, 31⟩ = .besteht ∧ berufungGiltAlsBeschwerde ⟨2014, 1, 1⟩ = .nichtGeregelt
      ∧ hinweisPflicht ⟨2013, 11, 1⟩ = .besteht ∧ hinweisPflicht ⟨2013, 10, 31⟩ = .nichtGeregelt := by decide

/-- § 182 Satz 2: Die Grenzparagraphen. -/
theorem stvgEinvernehmen :
    einvernehmen 44 = .besteht ∧ einvernehmen 43 = .nichtGeregelt ∧ einvernehmen 55 = .besteht ∧ einvernehmen 56 = .nichtGeregelt
      ∧ einvernehmen 66 = .besteht ∧ einvernehmen 65 = .nichtGeregelt ∧ einvernehmen 84 = .besteht ∧ einvernehmen 85 = .nichtGeregelt
      ∧ einvernehmen 164 = .besteht ∧ einvernehmen 163 = .nichtGeregelt ∧ einvernehmen 167 = .besteht ∧ einvernehmen 170 = .besteht
      ∧ einvernehmen 171 = .nichtGeregelt := by decide

/-- Urteil erster Instanz: fünf Gründe, bei Art. 20 vier. -/
theorem stvgUebergangsartikel :
    urteilUebergang ⟨2004, 5, 1⟩ (some ⟨2004, 4, 30⟩) (some .erneuerung) = some .nachParagraphen1Und61
      ∧ urteilUebergang ⟨2004, 5, 1⟩ (some ⟨2004, 5, 1⟩) (some .erneuerung) = none
      ∧ urteilUebergang ⟨2004, 5, 1⟩ none none = none
      ∧ urteilUebergang1987 (some ⟨1988, 2, 29⟩) (some .bestehend) = some .nichtAnzuwenden := by decide

end AustrianLawLean.StVG.Uebergang
