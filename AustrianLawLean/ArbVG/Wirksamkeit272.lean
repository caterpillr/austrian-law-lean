import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ArbVG.MitbestimmungUmgruendung258
import AustrianLawLean.ArbVG.MitbestimmungsRechte247
import AustrianLawLean.ArbVG.Aufsichtsratsentsendung110
import AustrianLawLean.ArbVG.Konzernvertretung88a
import AustrianLawLean.ArbVG.ZentralbetriebsratGeschaeft83
import AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4

/-!
# Wirksamkeitsbeginn, Vollziehung und Übergangsbestimmungen (§ 272 und Art. 1, 2, 3, 4, 79 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 272 (`NOR40277168`), Art. 1 (`NOR40062844`), Art. 2 (`NOR12161246`), Art. 3 (`NOR40253140`), Art. 4 (`NOR40277169`), Art. 79 (`NOR40113050`).
Gerechnet werden nur Regeln mit Stichtag, die heute noch wirken (Abs 6, 14, 24, 30, 31, 32/42, 33/34, 40) und der Beginn der Teile VI bis VIII.

Zitate:
* **§ 272 ArbVG:**
  * § 272 Abs 1 Satz 1: „§ 167 dieses Bundesgesetzes tritt mit Ablauf des Tages der Kundmachung, die übrigen Bestimmungen dieses Bundesgesetzes treten mit 1. Juli 1974 in Kraft.“
  * § 272 Abs 1 Satz 2: „§§ 23, 50 Abs. 3, 55 Abs. 4a, 69 Abs. 2 und Abs. 3, 80 Abs. 2, 81 Abs. 3, 88a Abs. 2 letzter Satz, 97 Abs. 1 Z 25, 125 Abs. 4 und 131b Abs. 4 dieses Bundesgesetzes in der Fassung des Bundesgesetzes BGBl. Nr. 833/1992 treten mit 1. Jänner 1993 in Kraft.“
  * § 272 Abs 1a: „Die §§ 97 Abs. 1 Z 6a und 105 Abs. 3 Z 2, in der Fassung des Bundesgesetzes BGBl. Nr. 473/1992 treten mit 1. Jänner 1993 in Kraft.“
  * § 272 Abs 1b: „§ 105 Abs. 3 Z 2 und § 109 Abs. 3 in der Fassung des Bundesgesetzes BGBl. Nr. 502/1993 treten mit 1. August 1993 in Kraft.“
  * § 272 Abs 2 Satz 1: „Mit der Vollziehung dieses Bundesgesetzes sind hinsichtlich“
  * § 272 Abs 2 Z 1: „§ 162 Abs. 1 Z 1 und § 164 Abs. 2 zweiter Satz der Bundesminister für Handel, Gewerbe und Industrie,“
  * § 272 Abs 2 Z 2: „§ 136 Abs. 2 zweiter und dritter Satz der Bundesminister für Justiz,“
  * § 272 Abs 2 Z 3: „§ 112 Abs. 4 in Verbindung mit § 161 Abs. 2 der Bundeskanzler im Einvernehmen mit dem Bundesminister für soziale Verwaltung,“
  * § 272 Abs 2 Z 4: „§ 112 Abs. 4 in Verbindung mit § 161 Abs. 3 der Bundesminister für Verkehr im Einvernehmen mit dem Bundesminister für soziale Verwaltung,“
  * § 272 Abs 2 Z 5: „§ 112 Abs. 4 in Verbindung mit § 161 Abs. 4 der Bundesminister für Handel, Gewerbe und Industrie im Einvernehmen mit dem Bundesminister für soziale Verwaltung,“
  * § 272 Abs 2 Z 6: „§ 134b Abs. 2 erster Satz der Bundesminister für soziale Verwaltung im Einvernehmen mit dem Bundesminister für Justiz,“
  * § 272 Abs 2 Z 7: „§ 134b Abs. 2 zweiter Satz der Bundesminister für Justiz,“
  * § 272 Abs 2 Z 8: „§ 136 Abs. 2 erster Satz der Bundesminister für Justiz im Einvernehmen mit dem Bundesminister für soziale Verwaltung,“
  * § 272 Abs 2 Z 9: „§ 148 Abs. 4 der Bundesminister für soziale Verwaltung im Einvernehmen mit dem Bundesminister für Finanzen,“
  * § 272 Abs 2 Z 10: „§ 144 Abs. 2, 3 und 4, § 145 Abs. 6, § 147 letzter Satz und § 148 Abs. 5 hinsichtlich der Aufgaben des Präsidenten des Gerichtshofes und der Kanzleibediensteten, der Bundesminister für Justiz,“
  * § 272 Abs 2 Z 11: „aller übrigen Bestimmungen der Bundesminister für soziale Verwaltung betraut.“
  * § 272 Abs 3 Satz 1: „Verordnungen auf Grund der Bestimmungen dieses Bundesgesetzes können bereits von dem seiner Kundmachung folgenden Tag an erlassen werden.“
  * § 272 Abs 3 Satz 2: „Diese Verordnungen dürfen frühestens mit dem im Abs. 1 bezeichneten Zeitpunkt in Kraft gesetzt werden.“
  * § 272 Abs 4 Satz 1: „§ 8 Z 2, § 29, § 31 Abs. 5, 6 und 7, § 32 Abs. 3, § 40 Abs. 4a, § 52 Abs. 1 erster Satz, § 62b Abs. 1 letzter Satz, § 62c, § 73 Abs. 1, § 74, § 82 Abs. 6, § 85 Abs. 1, §§ 88a und 88b, § 108 Abs. 2a und 4, § 109 Abs. 3, § 110 Abs. 6, 6a und 6b, § 113 Abs. 5, § 114 Abs. 2 und 3, § 117 Abs. 5, § 118 Abs. 6, § 123 Abs. 4, § 131f sowie § 170 in der Fassung des Bundesgesetzes BGBl. Nr. 460/1993 treten mit 1. Juli 1993 in Kraft.“
  * § 272 Abs 4 Satz 2: „§ 53 Abs. 1, § 108 Abs. 1 letzter Satz, § 109 Abs. 1 Z 1a und Abs. 1a, § 126 Abs. 5, § 132 Abs. 1 letzter Satz, Abs. 2 zweiter Satz und Abs. 4 letzter Satz, sowie § 160 Abs. 1 und Abs. 2 Z 3 treten gleichzeitig mit dem Abkommen über den Europäischen Wirtschaftsraum in Kraft.“
  * § 272 Abs 5 Satz 1: „§§ 92a, 105 Abs. 3 Z 1 lit. g, 113 Abs. 2 Z 5 und Abs. 4 Z 2 in der Fassung des Bundesgesetzes BGBl. Nr. 450/1994 treten mit 1. Jänner 1995 in Kraft.“
  * § 272 Abs 5 Satz 2: „§ 99a tritt mit Ablauf des 31. Dezember 1994 außer Kraft.“
  * § 272 Abs 6: „§ 146 Abs. 2a in der Fassung des Bundesgesetzes BGBl. Nr. 417/1996 tritt mit 1. August 1996 in Kraft und ist auf Verfahren vor der Schlichtungsstelle anzuwenden, deren Errichtung nach dem 31. Juli 1996 beantragt worden ist.“
  * § 272 Abs 7 Satz 1: „§ 1 Abs. 2 Z 1, § 21 Abs. 1 erster Satz, § 49 Abs. 1 erster Satz, § 62c Abs. 1, § 70 Z 4, § 105 Abs. 3 Z 1 lit. h, § 110 Abs. 6b, § 112 Abs. 4, § 129 Abs. 3 Z 3, § 141 Abs. 2 und 3, § 145 Abs. 2 und 5, § 160 Abs. 3 und § 169 in der Fassung des Bundesgesetzes BGBl. Nr. 601/1996 treten mit 1. Oktober 1996 in Kraft.“
  * § 272 Abs 7 Satz 2: „Die §§ 166 bis 168 treten mit Ablauf des 30. September 1996 außer Kraft.“
  * § 272 Abs 7 Satz 3: „§ 40 Abs. 4b, § 105 Abs. 3 Z 1 lit. j, § 113 Abs. 2 Z 6 und 7, Abs. 4 Z 4 und 5, Abs. 5 Z 5 und 6 sowie die Bestimmungen des V. Teiles in der Fassung des Bundesgesetzes BGBl. Nr. 601/1996 treten mit 22. September 1996 in Kraft.“
  * § 272 Abs 8: „§ 89 Z 3 erster Satz in der Fassung des Bundesgesetzes BGBl. Nr. 754/1996 tritt mit 1. Jänner 1997 in Kraft.“
  * § 272 Abs 9: „Die §§ 56 Abs. 3 und 105 Abs. 3 Z 1 lit. h in der Fassung des Bundesgesetzes BGBl. I Nr. 30/1998 treten mit 1. Jänner 1998 in Kraft.“
  * § 272 Abs 10: „Die §§ 171 Abs. 2 und 206 Abs. 7 und 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 14/2000 treten mit 15. Dezember 1999 in Kraft.“
  * § 272 Abs 11: „§ 110 Abs. 8 und § 133a in der Fassung des Bundesgesetzes BGBl. I Nr. 83/2001 treten mit 1. Jänner 2002 in Kraft.“
  * § 272 Abs 12: „§ 160 Abs. 1 und § 207 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 98/2001 treten mit 1. Jänner 2002 in Kraft.“
  * § 272 Abs 13: „§ 97 Abs. 1 Z 1b und Z 26 sowie § 113 Abs. 4 Z 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2002 treten mit 1. Juli 2002 in Kraft.“
  * § 272 Abs 14: „§ 105 Abs. 3 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2003 tritt mit 1. Jänner 2004 in Kraft und gilt für Arbeitnehmer, die nach dem 31. Dezember 2003 eingestellt wurden.“
  * § 272 Abs 15: „§ 33 in der Fassung des Bundesgesetzes BGBl. I Nr. 138/2003 tritt mit 1. Jänner 2004 in Kraft.“
  * § 272 Abs 16 Satz 1: „§ 40 Abs. 4c, § 110 Abs. 6, § 113 Abs. 2 Z 8 und 9, Abs. 4 Z 7 und 8, Abs. 5 Z 7 und 8 sowie die Bestimmungen des VI.“
  * § 272 Abs 16 Satz 2: „Teiles in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2004 treten mit 8. Oktober 2004 in Kraft.“
  * § 272 Abs 17: „Die §§ 31 Abs. 7 und 97 Abs. 1 Z 18b und Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 8/2005 treten mit 23. September 2005 in Kraft.“
  * § 272 Abs 18 Satz 1: „§ 40 Abs. 4d, § 110 Abs. 6, § 113 Abs. 2 Z 10 und 11, Abs. 4 Z 9 und 10, Abs. 5 Z 9 und 10, § 134 Abs. 1 Z 2 und 4 und Abs. 2 und 3, § 248 Abs. 1 erster Satz, die Bestimmungen des VII.“
  * § 272 Abs 18 Satz 2: „Teiles sowie § 258 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2006 treten mit 18. August 2006 in Kraft.“
  * § 272 Abs 18 Satz 3: „§ 134 Abs. 1 Z 3 tritt mit Ablauf des 17. August 2006 außer Kraft.“
  * § 272 Abs 18 Satz 4: „§ 108 Abs. 3 und 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2006 tritt mit 1. Jänner 2007 in Kraft.“
  * § 272 Abs 19 Satz 1: „§ 40 Abs. 4e, § 113 Abs. 2 Z 12, Abs. 4 Z 11, Abs. 5 Z 11, § 134 Abs. 1 Z 3, § 230 Abs. 2 Z 2 sowie die Bestimmungen des VIII.“
  * § 272 Abs 19 Satz 2: „Teiles in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2007 treten mit 15. Dezember 2007 in Kraft.“
  * § 272 Abs 20: „§§ 21 Abs. 1 und 27 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 74/2009 treten mit 1. August 2009 in Kraft.“
  * § 272 Abs 21: „§ 53 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 135/2009 tritt mit 1. Jänner 2010 in Kraft.“
  * § 272 Abs 22: „§ 176 Abs. 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2010 tritt mit 1. August 2010 in Kraft.“
  * § 272 Abs 23 Satz 1: „§§ 21 Abs. 2, 49 Abs. 3, 50 Abs. 2 erster Satz, 53 Abs. 1, 55 Abs. 5, 67 Abs. 1, 68 Abs. 4, 96 Abs. 1 Z 4, 97 Abs. 1 Z 16, 105, 107, 108 Abs. 2a zweiter und dritter Satz, 109 Abs. 1 erster Satz, 115 Abs. 3 erster Satz, 123 Abs. 3, 125 Abs. 3 erster Satz, 126 Abs. 4 und 5, 144 Abs. 2a und 146 Abs. 2a in der Fassung des Bundesgesetzes BGBl. I Nr. 101/2010 treten mit 1. Jänner 2011 in Kraft.“
  * § 272 Abs 23 Satz 2: „Die §§ 49 Abs. 1 letzter Satz, 52 Abs. 1 letzter Satz, 117 Abs. 4 und 124 Abs. 6 letzter Satz treten mit Ablauf des 31. Dezember 2010 außer Kraft.“
  * § 272 Abs 23 Satz 3: „§§ 172, 173 Abs. 2 bis 5, 174, 176 Abs. 6, 178, 180 Abs. 3a, 181 Abs. 5, 182, 186 Abs. 2, 188 Abs. 2, 189 Z 2 und 3 sowie Z 5 bis 7, 192, 194 Abs. 3 Z 1 und Abs. 4 erster Satz, 195, 199 Abs. 2 und 3, 201 bis 203a, 204 Abs. 2, 205, 206 Abs. 9 und 207 Abs. 1 und 2 sowie die Überschrift des 4. Hauptstückes in der Fassung des Bundesgesetzes BGBl. I Nr. 101/2010 treten mit 6. Juni 2011 in Kraft.“
  * § 272 Abs 23 Satz 4: „Die Überschrift des 4. Hauptstückes tritt mit Ablauf des 5. Juni 2011 außer Kraft.“
  * § 272 Abs 24: „Die Verlängerung der Frist für die Anfechtung von Kündigungen gemäß § 105 Abs. 4 und § 107 in der Fassung des Bundesgesetzes BGBl. I Nr. 101/2010 gilt für Kündigungen, die nach dem 31. Dezember 2010 zugehen.“
  * § 272 Abs 25: „§ 133 Abs. 1, Abs. 2 und 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2010 treten mit 1. Jänner 2011 in Kraft.“
  * § 272 Abs 26: „§ 22 Abs. 2 tritt mit 1. Juli 2011 außer Kraft.“
  * § 272 Abs 27: „§ 99 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 98/2012 tritt mit 1. Jänner 2013 in Kraft.“
  * § 272 Abs 28: „§ 114 Abs. 1 und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 67/2013 tritt mit 1. Juli 2013 in Kraft.“
  * § 272 Abs 29: „§§ 144 Abs. 2a, 146 Abs. 2 und 158 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2013 treten mit 1. Jänner 2014 in Kraft.“
  * § 272 Abs 30: „Die §§ 61 Abs. 1 erster Satz und Abs. 2a, 75 Abs. 2, 82 Abs. 1 erster Satz, 88 Abs. 2, 88b Abs. 5 erster Satz, 118 Abs. 1, 196 Abs. 1 erster Satz, 201 Abs. 1, 237 Abs. 1 erster Satz und 243 Abs. 1 Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 12/2017 treten mit 1. Jänner 2017 in Kraft und gelten für Organe der Arbeitnehmerschaft, deren Konstituierung nach dem 31. Dezember 2016 erfolgt.“
  * § 272 Abs 31: „§ 105 Abs. 3b letzter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 37/2017 gilt für Arbeitnehmer, die nach dem 30. Juni 2017 eingestellt werden.“
  * § 272 Abs 32: „§§ 110 Abs. 1, 2a bis 2d, 6 und 6b sowie § 247 Abs. 1a in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2017 treten mit 1. Jänner 2018 in Kraft und gelten für die Entsendungen von Arbeitnehmervertretern durch Organe der Arbeitnehmerschaft, deren Wahl nach dem 31. Dezember 2017 erfolgt.“
  * § 272 Abs 33 Satz 1: „§ 170 in der Fassung des Bundesgesetzes BGBl. I Nr. 16/2020 tritt mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 272 Abs 33 Satz 2: „Dauert die COVID-19 Krisensituation über den 30. April 2020 hinaus an, so hat die Bundesministerin für Arbeit, Familie und Jugend durch Verordnung den in § 170 Abs. 2 festgesetzten Endtermin 30. April 2020 zu verlängern, nicht jedoch über den 31. Dezember 2020 hinaus.“
  * § 272 Abs 34 Satz 1: „§ 170 Abs. 1 und § 264 Abs. 33 in der Fassung des Bundesgesetzes BGBl. I Nr. 23/2020 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 272 Abs 34 Satz 2: „Dauert die COVID-19 Krisensituation über den 31. Oktober 2020 hinaus an, so hat die Bundesministerin für Arbeit, Familie und Jugend durch Verordnung den in § 170 Abs. 1 festgesetzten Endtermin 31. Oktober 2020 zu verlängern, nicht jedoch über den 31. Dezember 2020 hinaus.“
  * § 272 Abs 35: „§§ 26 Abs. 1 bis 3, 27 Abs. 1 bis 3, 28 Abs. 1 bis 3, 49 Abs. 1, § 52 Abs. 1, 149, 158 Abs. 1 Z 4 und 5 sowie 164 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 170/2020 treten mit 1. Jänner 2021 in Kraft.“
  * § 272 Abs 36: „§ 97 Abs. 1 Z 27 in der Fassung des Bundesgesetzes BGBl. I Nr. 61/2021 tritt mit 1. April 2021 in Kraft.“
  * § 272 Abs 37: „§ 92a Abs. 3 und § 105 Abs. 3 Z 1 lit. g) in der Fassung des Bundesgesetzes BGBl. I Nr. 115/2022 treten mit 1. Juli 2022 in Kraft.“
  * § 272 Abs 38 Satz 1: „§ 113 Abs. 2 Z 13 und 14, Abs. 4 Z 12 und 13, Abs. 5 Z 12 und 13, § 218 Abs. 3a, die Überschrift des VIII.“
  * § 272 Abs 38 Satz 2: „Teiles, die Bezeichnung und Überschrift des 1. Hauptstückes des VIII.“
  * § 272 Abs 38 Satz 3: „Teiles, § 258 Abs. 1 Einleitungsteil, Abs. 1 Z 1 und Abs. 3, § 259 Abs. 1 und 2, § 261 Abs. 1 und 3, § 262 samt Überschrift, die Bestimmungen des 2. und 3.“
  * § 272 Abs 38 Satz 4: „Hauptstückes des VIII.“
  * § 272 Abs 38 Satz 5: „Teiles sowie die Paragraphenbezeichnungen der §§ 271 und 272 in der Fassung des Bundesgesetzes BGBl. I Nr. 60/2023 treten mit 1. August 2023 in Kraft.“
  * § 272 Abs 39: „§ 97 Abs. 1 Z 27 in der Fassung des Bundesgesetzes BGBl. I Nr. 110/2024 tritt mit 1. Jänner 2025 in Kraft.“
  * § 272 Abs 40 Satz 1: „§ 1 Abs. 1 und Abs. 2 Z 1 sowie § 18 Abs. 3a in der Fassung des Bundesgesetzes BGBl. I Nr. 75/2025 treten mit 1. Jänner 2026 in Kraft.“
  * § 272 Abs 40 Satz 2: „Die zum 1. Jänner 2026 bestehende Kollektivvertragsfähigkeit von gesetzlichen Interessenvertretungen und freiwilligen Berufsvereinigungen der Arbeitnehmer erstreckt sich in ihrem fachlichen und räumlichen Wirkungsbereich auch auf freie Dienstnehmer gemäß § 4 Abs. 4 ASVG.“
  * § 272 Abs 40 Satz 3: „Die zum 1. Jänner 2026 bestehende Kollektivvertragsfähigkeit von gesetzlichen Interessenvertretungen und freiwilligen Berufsvereinigungen der Arbeitgeber erstreckt sich in ihrem fachlichen und räumlichen Wirkungsbereich auch auf Dienstgeber freier Dienstnehmer gemäß § 4 Abs. 4 ASVG.“
  * § 272 Abs 40 Satz 4: „Die zum 1. Jänner 2026 bestehende Kollektivvertragsfähigkeit von juristischen Personen öffentlichen Rechts gemäß § 7, von Vereinen gemäß § 4 Abs. 3 sowie von Arbeitgebern, denen die Kollektivvertragsfähigkeit durch Gesetz verliehen wurde, erstreckt sich auch auf die zu ihnen bestehenden freien Dienstverhältnisse gemäß § 4 Abs. 4 ASVG.“
  * § 272 Abs 40 Satz 5: „Der Geltungsbereich der zum Zeitpunkt des Inkrafttretens geltenden Kollektivverträge bleibt unberührt, solange er nicht durch die Kollektivvertragsparteien abgeändert wird.“
  * § 272 Abs 41: „§ 108 Abs. 5 in der Fassung des Nachhaltigkeitsberichtsgesetzes, BGBl. I Nr. 6/2026, tritt mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft.“
  * § 272 Abs 42: „§ 110 Abs. 2a bis 2e, 6, 6b sowie § 247 Abs. 1a in der Fassung des Bundesgesetzes BGBl. I Nr. 25/2026 treten mit 30. Juni 2026 in Kraft und sind auf Entsendungen in den Aufsichtsrat anzuwenden, die nach dem 31. Dezember 2026 erfolgen.“
* **Art. 1 ArbVG (BGBl. I Nr. 8/2005):**
  * Art 1: „Durch dieses Bundesgesetz wird die Richtlinie 2003/41/EG des Europäischen Parlaments und des Rates vom 3. Juni 2003 über die Tätigkeiten und die Beaufsichtigung von Einrichtungen der betrieblichen Altersversorgung (ABl. Nr. L 235 vom 23. September 2003, S 10) in Österreichisches Recht umgesetzt.“
* **Art. 2 ArbVG (BGBl. Nr. 394/1986):**
  * Art 2 Satz 1: „In den §§ 46, 66, 67, 68, 71, 74, 76, 77, 78, 128, 131a und 131e des Arbeitsverfassungsgesetzes wird der Begriff … Obmann … durch den Begriff … Vorsitzender … ersetzt.“
  * Art 2 Satz 2: „Wird eine Frau in diese Funktion gewählt, so trägt sie die Bezeichnung … Vorsitzende … .“
* **Art. 3 ArbVG (BGBl. I Nr. 60/2023):**
  * Art 3: „Mit diesem Bundesgesetz wird die Richtlinie (EU) 2019/2121 zur Änderung der Richtlinie (EU) 2017/1132 in Bezug auf grenzüberschreitende Umwandlungen, Verschmelzungen und Spaltungen, ABl. Nr. L 321 vom 12.12.2019 S. 1, umgesetzt.“
* **Art. 4 ArbVG (BGBl. I Nr. 25/2026):**
  * Art 4 Abs 1: „Die Stelle zur Förderung, Analyse, Beobachtung und Unterstützung einer ausgewogenen Vertretung der Geschlechter in den Leitungsorganen börsenotierter Aktiengesellschaften ist das Bundesministerium für Frauen, Wissenschaft und Forschung.“
  * Art 4 Abs 2: „Mit diesem Bundesgesetz wird die Richtlinie (EU) 2022/2381 zur Gewährleistung einer ausgewogeneren Vertretung von Frauen und Männern unter den Direktoren börsenotierter Gesellschaften und über damit zusammenhängende Maßnahmen, ABl. Nr. L 315 vom 7.12.2022 S. 44, umgesetzt.“
* **Art. 79 ArbVG (BGBl. I Nr. 135/2009):**
  * Art 79 Abs 1: „Art. 2 (Änderung des Allgemeinen Bürgerlichen Gesetzbuchs), Art. 3 (Änderung des Ehegesetzes), Art. 4 (Änderung des Fortpflanzungsmedizingesetzes), Art. 6 (Änderung der Jurisdiktionsnorm), Art. 7 (Änderung des Strafgesetzbuches), Art. 27 (Änderung des Einkommensteuergesetzes 1988), Art. 28 (Änderung des Körperschaftsteuergesetzes 1988), Art. 29 (Änderung des Umsatzsteuergesetzes 1994), Art. 30 (Änderung des Bewertungsgesetzes 1955), Art. 31 (Änderung des Gebührengesetzes 1957), Art. 33 (Änderung der Bundesabgabenordnung), Art. 34 (Änderung des Alkoholsteuergesetzes), Art. 61 (Änderung des Ärztegesetzes 1998), Art. 62 (Änderung des Gehaltskassengesetzes 2002), Art. 63 (Änderung des Apothekengesetzes), Art. 72 (Änderung des Studienförderungsgesetzes), Art. 76 (Änderung des Entwicklungshelfergesetzes), Art. 77 (Änderung des Bundesgesetzes über Aufgaben und Organisation des auswärtigen Dienstes – Statut) und Art. 78 (Bundesgesetz über die Einräumung von Privilegien und Immunitäten an internationale Organisationen) treten mit 1. Jänner 2010 in Kraft.“
  * Art 79 Abs 2 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 79 Abs 2 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1 und 61 StGB vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026, Justiz, Rechtssätze mit der Suche ‚ArbVG §272‘ (0 Treffer). Zu Art. 1, 2, 3, 4 und 79 nicht abgefragt (Übergangsbestimmungen; das RIS führt Rechtsprechung dazu nicht unter „ArbVG Art. …“).

## Befunde

* **§ 272 Abs 34 verweist auf „§ 264 Abs. 33“.** Gemeint ist die Wirksamkeitsbestimmung, die damals § 264 war (BGBl. I Nr. 23/2020). BGBl. I
  Nr. 60/2023 hat den „bisherigen § 264“ in § 272 umbenannt, ohne diesen Verweis anzupassen; der heutige § 264 enthält Begriffsbestimmungen zur
  Umwandlung und hat vier Absätze. Beide Kundmachungen am 26. Dezember 2026 geprüft.

**Annahmen:**

* Die Stichtage sind die Daten, an die der Wortlaut anknüpft (Antrag, Einstellung, Zugang, Konstituierung, Entsendung).

## Nicht modelliert

* @nicht-modelliert p272/abs1/satz1: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs1/satz2: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs1a: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs1b: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs2/satz1: Vollzugsklausel (zuständige Bundesministerin oder Bundesminister)
* @nicht-modelliert p272/abs2/z1: Vollzugsklausel (zuständige Bundesministerin oder Bundesminister)
* @nicht-modelliert p272/abs2/z2: Vollzugsklausel (zuständige Bundesministerin oder Bundesminister)
* @nicht-modelliert p272/abs2/z3: Vollzugsklausel (zuständige Bundesministerin oder Bundesminister)
* @nicht-modelliert p272/abs2/z4: Vollzugsklausel (zuständige Bundesministerin oder Bundesminister)
* @nicht-modelliert p272/abs2/z5: Vollzugsklausel (zuständige Bundesministerin oder Bundesminister)
* @nicht-modelliert p272/abs2/z6: Vollzugsklausel (zuständige Bundesministerin oder Bundesminister)
* @nicht-modelliert p272/abs2/z7: Vollzugsklausel (zuständige Bundesministerin oder Bundesminister)
* @nicht-modelliert p272/abs2/z8: Vollzugsklausel (zuständige Bundesministerin oder Bundesminister)
* @nicht-modelliert p272/abs2/z9: Vollzugsklausel (zuständige Bundesministerin oder Bundesminister)
* @nicht-modelliert p272/abs2/z10: Vollzugsklausel (zuständige Bundesministerin oder Bundesminister)
* @nicht-modelliert p272/abs2/z11: Vollzugsklausel (zuständige Bundesministerin oder Bundesminister)
* @nicht-modelliert p272/abs3/satz1: Verordnungsermächtigung vor dem Inkrafttreten 1974
* @nicht-modelliert p272/abs3/satz2: Verordnungsermächtigung vor dem Inkrafttreten 1974
* @nicht-modelliert p272/abs4/satz1: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs4/satz2: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs5/satz1: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs5/satz2: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs7/satz1: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs7/satz2: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs7/satz3: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs8: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs9: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs10: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs11: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs12: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs13: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs15: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs17: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs20: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs21: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs22: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs23/satz1: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs23/satz2: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs23/satz3: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs23/satz4: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs25: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs26: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs27: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs28: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs29: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs35: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs36: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs37: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs39: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert p272/abs40/satz5: lässt den Geltungsbereich bestehender Kollektivverträge unberührt; dessen Inhalt wird nicht gerechnet
* @nicht-modelliert p272/abs41: Inkrafttreten oder Außerkrafttreten einzelner Fassungen ohne eigene Stichtagsregel für Personen oder Verfahren; die Module rechnen die geltende Fassung
* @nicht-modelliert art1/t1: Hinweis auf eine umgesetzte Richtlinie, keine eigene Rechtsfolge
* @nicht-modelliert art3/t1: Hinweis auf eine umgesetzte Richtlinie, keine eigene Rechtsfolge
* @nicht-modelliert art4/abs1: Benennung einer Stelle (Bundesministerium), keine Rechtsfolge für Betroffene
* @nicht-modelliert art4/abs2: Hinweis auf eine umgesetzte Richtlinie, keine eigene Rechtsfolge
* @nicht-modelliert art2/t1/satz1: Ersetzung der Bezeichnung „Obmann“ durch „Vorsitzender“, keine Rechtsfolge
* @nicht-modelliert art2/t1/satz2: Ersetzung der Bezeichnung „Obmann“ durch „Vorsitzender“, keine Rechtsfolge
* @nicht-modelliert art79/abs1: Inkrafttreten anderer Artikel desselben Bundesgesetzes; für das ArbVG gilt § 272 Abs 21
* @nicht-modelliert art79/abs2/satz1: Übergang für geänderte Strafbestimmungen (§§ 1 und 61 StGB); der Günstigkeitsvergleich wird nicht gerechnet
* @nicht-modelliert art79/abs2/satz2: Übergang für geänderte Strafbestimmungen (§§ 1 und 61 StGB); der Günstigkeitsvergleich wird nicht gerechnet

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 272, Art. 1, 2, 3, 4, 79 ArbVG | `arbvg_mb_272_teile`, `arbvg_mb_272_stichtage`, `arbvg_mb_272_fuenf_jahre`, `arbvg_mb_272_entsendungen`, `arbvg_mb_272_freie_dienstnehmer`

namespace AustrianLawLean.ArbVG.Wirksamkeit272

open AustrianLawLean.Grundlagen
open AustrianLawLean.ArbVG.MitbestimmungUmgruendung258 (arbvgMbFassung2023 arbvgMbTeil8Beginn)

/-! ## Ab wann gelten die Teile -/

/-- Die Teile über die Arbeitnehmerbeteiligung bei europäischen Vorhaben. -/
inductive TeilSe where
  /-- VI. Teil: Europäische Gesellschaft. -/
  | se
  /-- VII. Teil: Europäische Genossenschaft. -/
  | sce
  /-- VIII. Teil, Verschmelzung. -/
  | verschmelzung
  /-- VIII. Teil, Umwandlung und Spaltung. -/
  | umwandlungSpaltung
  deriving DecidableEq, Repr

/-- **§ 272 Abs 16, 18, 19 und 38:** Beginn der Geltung. Gerechnet wird nur der Tag, ab dem der jeweilige Teil gilt, nicht die
    übrigen in diesen Absätzen genannten Bestimmungen (bei Abs 16 etwa §§ 40 Abs 4c, 110 Abs 6, 113).
    @key 10008329/p272/abs16/satz1
    @key 10008329/p272/abs16/satz2
    @key 10008329/p272/abs18/satz1
    @key 10008329/p272/abs18/satz2
    @key 10008329/p272/abs19/satz1
    @key 10008329/p272/abs19/satz2
    @key 10008329/p272/abs38/satz1
    @key 10008329/p272/abs38/satz2
    @key 10008329/p272/abs38/satz3
    @key 10008329/p272/abs38/satz4
    @key 10008329/p272/abs38/satz5
    @nicht-modelliert 10008329/p272/abs18/satz3: Außerkrafttreten eines Teils des § 134 (17. August 2006)
    @nicht-modelliert 10008329/p272/abs18/satz4: Inkrafttreten des § 108 Abs 3 und 4 (1. Jänner 2007) -/
def arbvgMbTeilBeginn : TeilSe → Datum
  | .se => ⟨2004, 10, 8⟩
  | .sce => ⟨2006, 8, 18⟩
  | .verschmelzung => arbvgMbTeil8Beginn
  | .umwandlungSpaltung => arbvgMbFassung2023

/-- Galt der Teil an diesem Tag? -/
def arbvgMbTeilInKraft (t : TeilSe) (tag : Datum) : Bool := Datum.le (arbvgMbTeilBeginn t) tag

/-! ## Regeln mit Stichtagen, die heute noch wirken -/

/-- **§ 272 Abs 6:** § 146 Abs 2a in der Fassung BGBl. Nr. 417/1996 gilt für Verfahren vor der Schlichtungsstelle, deren Errichtung
    nach dem 31. Juli 1996 beantragt wurde.
    @key 10008329/p272/abs6 -/
def arbvgMb146Abs2a (antrag : Datum) : Bool := Datum.lt ⟨1996, 7, 31⟩ antrag

/-- **§ 272 Abs 14:** § 105 Abs 3 Z 2 in der Fassung BGBl. I Nr. 71/2003 gilt für nach dem 31. Dezember 2003 Eingestellte.
    @key 10008329/p272/abs14 -/
def arbvgMb105Abs3Z2Neu (einstellung : Datum) : Bool := Datum.lt ⟨2003, 12, 31⟩ einstellung

/-- **§ 272 Abs 24:** Die verlängerte Anfechtungsfrist (§§ 105 Abs 4, 107) gilt für Kündigungen, die nach dem 31. Dezember 2010
    zugehen.
    @key 10008329/p272/abs24 -/
def arbvgMbAnfechtungsfristNeu (zugang : Datum) : Bool := Datum.lt ⟨2010, 12, 31⟩ zugang

/-- **§ 272 Abs 31:** § 105 Abs 3b letzter Satz in der Fassung BGBl. I Nr. 37/2017 gilt für nach dem 30. Juni 2017 Eingestellte.
    @key 10008329/p272/abs31 -/
def arbvgMb105Abs3bNeu (einstellung : Datum) : Bool := Datum.lt ⟨2017, 6, 30⟩ einstellung

/-- Die zwei im Gesetz genannten Endtermine, die die Verordnung verlängern kann. -/
inductive CovidTermin where
  /-- § 272 Abs 33 Satz 2: Endtermin 30. April 2020 (§ 170 Abs 2). -/
  | abs33
  /-- § 272 Abs 34 Satz 2: Endtermin 31. Oktober 2020 (§ 170 Abs 1). -/
  | abs34
  deriving DecidableEq, Repr

/-- Der jeweilige Endtermin. -/
def arbvgMbCovidTermin : CovidTermin → Datum
  | .abs33 => ⟨2020, 4, 30⟩
  | .abs34 => ⟨2020, 10, 31⟩

/-- **§ 272 Abs 33 Satz 2 und Abs 34 Satz 2:** Zulässiger verlängerter Endtermin der Verordnung: nur, wenn die COVID-19-Krisensituation
    über den bisherigen Termin hinaus andauert; dann nach diesem Termin, höchstens 31. Dezember 2020.
    @key 10008329/p272/abs33/satz2
    @key 10008329/p272/abs34/satz2
    @nicht-modelliert 10008329/p272/abs33/satz1: Inkrafttreten der Fassung 2020 (abgelaufen)
    @nicht-modelliert 10008329/p272/abs34/satz1: Inkrafttreten der Fassung 2020; der Verweis auf § 264 Abs 33 trifft seit 2023 eine andere Bestimmung (siehe Befunde) -/
def arbvgMbCovidEndterminZulaessig (termin : CovidTermin) (krisensituationDauertAn : Bool) (neu : Datum) : Bool :=
  krisensituationDauertAn && Datum.lt (arbvgMbCovidTermin termin) neu && Datum.le neu ⟨2020, 12, 31⟩

/-! ## Sätze -/

/-- **Satz (Beginn der Teile):** VI. Teil ab 8. Oktober 2004, VII. ab 18. August 2006, VIII. Verschmelzung ab 15. Dezember 2007,
    Umwandlung und Spaltung ab 1. August 2023. -/
theorem arbvg_mb_272_teile :
    arbvgMbTeilInKraft .se ⟨2004, 10, 8⟩ = true ∧ arbvgMbTeilInKraft .se ⟨2004, 10, 7⟩ = false ∧
    arbvgMbTeilInKraft .sce ⟨2006, 8, 18⟩ = true ∧ arbvgMbTeilInKraft .sce ⟨2006, 8, 17⟩ = false ∧
    arbvgMbTeilInKraft .verschmelzung ⟨2007, 12, 15⟩ = true ∧ arbvgMbTeilInKraft .verschmelzung ⟨2007, 12, 14⟩ = false ∧
    arbvgMbTeilInKraft .umwandlungSpaltung ⟨2023, 8, 1⟩ = true ∧
    arbvgMbTeilInKraft .umwandlungSpaltung ⟨2023, 7, 31⟩ = false := by decide +kernel

/-- **Satz (Stichtage):** Jeweils am Stichtag selbst noch altes Recht, am Folgetag neues. -/
theorem arbvg_mb_272_stichtage :
    arbvgMb146Abs2a ⟨1996, 7, 31⟩ = false ∧ arbvgMb146Abs2a ⟨1996, 8, 1⟩ = true ∧
    arbvgMb105Abs3Z2Neu ⟨2003, 12, 31⟩ = false ∧ arbvgMb105Abs3Z2Neu ⟨2004, 1, 1⟩ = true ∧
    arbvgMbAnfechtungsfristNeu ⟨2010, 12, 31⟩ = false ∧ arbvgMbAnfechtungsfristNeu ⟨2011, 1, 1⟩ = true ∧
    arbvgMb105Abs3bNeu ⟨2017, 6, 30⟩ = false ∧ arbvgMb105Abs3bNeu ⟨2017, 7, 1⟩ = true ∧
    arbvgMbCovidEndterminZulaessig .abs33 true ⟨2020, 12, 31⟩ = true ∧
    arbvgMbCovidEndterminZulaessig .abs33 true ⟨2021, 1, 1⟩ = false ∧
    arbvgMbCovidEndterminZulaessig .abs33 true ⟨2020, 4, 30⟩ = false ∧
    arbvgMbCovidEndterminZulaessig .abs33 true ⟨2020, 5, 1⟩ = true ∧
    arbvgMbCovidEndterminZulaessig .abs33 false ⟨2020, 6, 30⟩ = false ∧
    arbvgMbCovidEndterminZulaessig .abs34 true ⟨2020, 10, 31⟩ = false ∧
    arbvgMbCovidEndterminZulaessig .abs34 true ⟨2020, 11, 1⟩ = true ∧
    arbvgMbCovidEndterminZulaessig .abs34 false ⟨2020, 11, 1⟩ = false := by decide +kernel

/-- **Satz (§ 272 Abs 30):** Fünf statt vier Jahre für Organe, die nach dem 31. Dezember 2016 konstituiert wurden, wie es die
    Konzernvertretung und die Rechnungsprüfer rechnen. Der Satz prüft zwei der in Abs 30 genannten Bestimmungen; die übrigen
    rechnen die Module der jeweiligen Organe. -/
theorem arbvg_mb_272_fuenf_jahre :
    AustrianLawLean.ArbVG.Konzernvertretung88a.kvDauerJahre ⟨2016, 12, 31⟩ = 4 ∧
    AustrianLawLean.ArbVG.Konzernvertretung88a.kvDauerJahre ⟨2017, 1, 1⟩ = 5 ∧
    AustrianLawLean.ArbVG.ZentralbetriebsratGeschaeft83.zbrPrueferDauerJahre ⟨2016, 12, 31⟩ = 4 ∧
    AustrianLawLean.ArbVG.ZentralbetriebsratGeschaeft83.zbrPrueferDauerJahre ⟨2017, 1, 1⟩ = 5 := by decide

/-- **Satz (§ 272 Abs 32 und 42):** Die neue Quotenfassung gilt für Entsendungen nach dem 31. Dezember 2026; davor nur bei Wahl
    nach dem 31. Dezember 2017. -/
theorem arbvg_mb_272_entsendungen :
    AustrianLawLean.ArbVG.Aufsichtsratsentsendung110.neueFassung ⟨2026, 12, 31⟩ = false ∧
    AustrianLawLean.ArbVG.Aufsichtsratsentsendung110.neueFassung ⟨2027, 1, 1⟩ = true ∧
    AustrianLawLean.ArbVG.MitbestimmungsRechte247.arbvgMbQuotenregime247 .aufsichtsrat ⟨2026, 8, 1⟩ ⟨2017, 12, 31⟩ = .keine ∧
    AustrianLawLean.ArbVG.MitbestimmungsRechte247.arbvgMbQuotenregime247 .aufsichtsrat ⟨2026, 8, 1⟩ ⟨2018, 1, 1⟩ = .alt := by
  decide +kernel

/-- **Satz (§ 272 Abs 40):** Freie Dienstnehmer ab 1. Jänner 2026, nicht davor, bei Bestand der Fähigkeit. -/
theorem arbvg_mb_272_freie_dienstnehmer (t : AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4.Traeger) :
    AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4.erstrecktAufFreie t true ⟨2026, 1, 1⟩ =
      AustrianLawLean.Grundlagen.Wertung.Wertung.ja ∧
    AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4.erstrecktAufFreie t true ⟨2025, 12, 31⟩ =
      AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  cases t <;> decide

end AustrianLawLean.ArbVG.Wirksamkeit272
