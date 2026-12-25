import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WGG.UebergangBestand

/-!
# Aktiengesellschaft: Inkrafttreten und Übergang (§ 262 AktG)

§ 262 regelt, ab wann die einzelnen Änderungen des Aktiengesetzes gelten und was für alte Sachverhalte weiter gilt. Eine **Novelle** ist ein Gesetz,
das ein bestehendes Gesetz ändert. Das Modul gibt für jede Novelle des § 262 den Tag des Inkrafttretens und des Außerkrafttretens (Tabellen
`Novelle262` und `Aufhebung262`) und rechnet die Übergangsregeln, die nicht schon in einem anderen Modul gerechnet sind.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 262 (`NOR40279674`). Kundmachung des BGBl. I Nr. 6/2026
am 18. Februar 2026 (Abs 47) und des BGBl. I Nr. 61/2026 am 29. Juli 2026 (Abs 49), laut RIS (Bundesgesetzblatt).

Zitate (die Sätze des § 262):
  * § 262 Abs 1: „Dieses Bundesgesetz tritt am 1. Jänner 1966 nach Maßgabe der folgenden Bestimmungen in Kraft.“
  * § 262 Abs 2 Satz 1: „Soweit die Satzung einer Aktiengesellschaft den Bestimmungen dieses Bundesgesetzes nicht entspricht, ist die Anpassung der Satzung zu beschließen und bis zum 31. Dezember 1966 zum Firmenbuch einzureichen.“
  * § 262 Abs 2 Satz 2: „Für den Beschluß genügt die einfache Mehrheit des bei der Beschlußfassung vertretenen Grundkapitals; § 145 Abs. 1 Satz 2 bleibt unberührt.“
  * § 262 Abs 5: „§ 65 Abs. 1 Z 4 bis 8, Abs. 1a, 1b, Abs. 2 bis 4, § 65a Abs. 1, § 66 Abs. 2, § 92 Abs. 4 und 5, § 95 Abs. 5 Z 10 und Z 11, Abs. 6 und 7, § 98 Abs. 3, § 153 Abs. 4 und 5, § 159 Abs. 2 bis 7, § 171 Abs. 1 und § 199 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 42/2001 treten mit 1. Mai 2001 in Kraft.“
  * § 262 Abs 6: „Sollen auf Grund bereits erteilter Ermächtigungen zum Rückkauf eigener Aktien nach dem 31. Dezember 2001 Optionen an Arbeitnehmer, leitende Angestellte und Organmitglieder eingeräumt werden, so sind die §§ 95 und 98 in der Fassung dieses Bundesgesetzes zu beachten.“
  * § 262 Abs 7: „§ 42 und § 255 in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2001 treten am 1. Jänner 2002 in Kraft; § 42 ist auf Gründungsprüfungen anzuwenden, über die der Bericht nach dem 31. Dezember 2002 erstattet wird.“
  * § 262 Abs 8: „§ 57 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 118/2002 tritt mit 1. August 2002 in Kraft.“
  * § 262 Abs 9: „§ 2 Abs. 2, § 18, § 25 Abs. 2, § 29 Abs. 1, § 35, § 56 Abs. 1 und 3, § 88 Abs. 1, § 92 Abs. 3 und 5, § 102 Abs. 3, § 105 Abs. 2, § 108 Abs. 1, § 225g Abs. 3 und § 225m Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 67/2004 treten am 8. Oktober 2004 in Kraft.“
  * § 262 Abs 10 Satz 1: „§ 79 Abs. 1, § 86, § 87 Abs. 1a und 5, § 90 Abs. 1, § 92 Abs. 4 und 4a, § 93 Abs. 1, § 95 Abs. 5 Z 12, § 96 Abs. 3, § 125 Abs. 1 und § 127 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 59/2005 treten mit 1. Jänner 2006 in Kraft.“
  * § 262 Abs 10 Satz 2: „§ 86 ist nur auf nach diesem Zeitpunkt gewählte oder entsandte Aufsichtsratsmitglieder anzuwenden.“
  * § 262 Abs 10 Satz 3: „§ 92 Abs. 4a ist anzuwenden, sobald nach dem 1. Jänner 2006 ein Aufsichtsratsmitglied gewählt wird.“
  * § 262 Abs 10 Satz 4: „Für die Zeit bis zu dieser Wahl ist § 92 Abs. 4 in der bis zum 31. Dezember 2005 geltenden Fassung anzuwenden.“
  * § 262 Abs 10 Satz 5: „§ 93 Abs. 1, § 96 Abs. 3, § 125 Abs. 1 und § 127 Abs. 3 gelten für den Konzernabschluss und den Konzernlagebericht von Geschäftsjahren, die nach dem 31. Dezember 2005 beginnen.“
  * § 262 Abs 11 Satz 1: „§ 4, § 25 Abs. 5, § 42, § 45 Abs. 1, § 51 Abs. 2 und 3, § 65 Abs. 2 und 5, § 66 Abs. 1 und 2, § 66a, § 75 Abs. 2, § 79 Abs. 1, § 86 Abs. 2 Z 2 und 3 und Abs. 3, § 90 Abs. 1, § 95 Abs. 5 Z 1 und 12, § 112 Abs. 3, § 114 Abs. 6, § 119 Abs. 2, § 120, § 121 Abs. 3, § 122 Abs. 1, § 127 Abs. 1, § 130 Abs. 2, § 186, § 191, § 192 Abs. 3 Z 2, § 199 Abs. 1, § 202 Abs. 1 Z 4, § 211 Abs. 2, 3 und 4, § 220 Abs. 3, § 220b Abs. 2 und 3, § 225e Abs. 2, § 225f Abs. 3, § 225g Abs. 7, § 227 Abs. 3, § 229, § 233 Abs. 3, § 234 Abs. 4, § 254 Abs. 4, 5 und 7, § 255 Abs. 1 Z 4, § 258 Abs. 1, § 259 Abs. 1 und 2 sowie § 260 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, treten mit 1. Jänner 2007 in Kraft.“
  * § 262 Abs 11 Satz 2: „§ 3 tritt mit Ablauf des 31. Dezember 2006 außer Kraft.“
  * § 262 Abs 12: „§§ 29, 210, 258 und 240 in der Fassung des Bundesgesetzes, BGBl. I Nr. 103/2006, treten mit 1. Juli 2006 in Kraft.“
  * § 262 Abs 13 Satz 1: „§§ 65, 102, 197, 225g, 225m, 234, 234a, 234b, 244, 253 in der Fassung des Bundesgesetzes BGBl. I Nr. 72/2007 treten mit 15. Dezember 2007 in Kraft.“
  * § 262 Abs 13 Satz 2: „§§ 234a und 234b in der Fassung des Bundesgesetzes BGBl. I Nr. 72/2007 sind auf Verschmelzungen anzuwenden, bei denen der Verschmelzungsbeschluss in der übertragenden Gesellschaft nach dem 15. Dezember 2007 gefasst wurde.“
  * § 262 Abs 13 Satz 3: „Für Änderungen des Gesellschaftsvertrags, mit denen das Recht auf angemessene Barabfindung ausgeschlossen oder eingeschränkt wird (§ 234b Abs. 4, § 253), gelten bis 31. Dezember 2008 die Beschlusserfordernisse für die Verschmelzung beziehungsweise die Umwandlung.“
  * § 262 Abs 13 Satz 4: „§§ 244, 253 in der Fassung des Bundesgesetzes BGBl. I Nr. 72/2007 sind auf Umwandlungen anzuwenden, bei denen der Umwandlungsbeschluss nach dem 15. Dezember 2007 gefasst wurde.“
  * § 262 Abs 14 Satz 1: „Die §§ 25, 92, 95, 96, 119, 125, 127, 211, 220b, 221a und 225f in der Fassung des Bundesgesetzes BGBl. I Nr. 70/2008 treten mit 1. Juni 2008 in Kraft.“
  * § 262 Abs 14 Satz 2: „§ 92 Abs. 4a ist auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2008 beginnen; bis dorthin ist § 92 Abs. 4a in der bisher geltenden Fassung anzuwenden.“
  * § 262 Abs 14 Satz 3: „§ 95 Abs. 5 Z 13 ist auf Verträge anzuwenden, die nach dem 31. Mai 2008 geschlossen werden.“
  * § 262 Abs 14 Satz 4: „Die §§ 96 Abs. 1 und 2, 127 Abs. 1 und 2, 211 Abs. 1, 221a Abs. 2 Z 2 gelten für Geschäftsjahre, die nach dem 31. Dezember 2008 beginnen.“
  * § 262 Abs 14 Satz 5: „Die §§ 25 Abs. 5, 220b Abs. 3 und 225f Abs. 3 sind anzuwenden, wenn die Bestellung nach dem 31. Mai 2008 erfolgt.“
  * § 262 Abs 15 Satz 1: „§ 2 Abs. 1, § 3, § 10 Abs. 6, § 10a, § 12, § 12a, § 13, § 16 Abs. 1, § 17, § 29 Abs. 4, § 33 Abs. 1 und 3, § 43, § 45 Abs. 1, § 49 Abs. 3, § 57 Abs. 1, § 58 Abs. 2 und 3, § 61, § 62, § 65 Abs. 1, § 67 Abs. 2 und 3, § 84 Abs. 4, § 86 Abs. 4, § 87, § 88 Abs. 1 und 4, § 92 Abs. 4 (Anm.: von Novelle nicht betroffen), § 95 Abs. 5, § 96 Abs. 1, 3 und 4, §§ 102 bis 136, § 145 Abs. 1 und 2, § 146 Abs. 2, § 149 Abs. 2, § 150 Abs. 1, § 153 Abs. 2, 4 und 6, § 155 Abs. 5, § 159 Abs. 2, 4 und 5, § 161 Abs. 1, § 162 Abs. 4, § 175 Abs. 2, § 179 Abs. 2, § 183, § 187 Abs. 2, § 188 Abs. 2, § 195 Abs. 1a und 4, § 196 Abs. 1 und 2, § 197 Abs. 5, § 199 Abs. 1, § 200 Abs. 1 und 3, § 206 Abs. 2, § 208, § 211 Abs. 2 und 3, § 220a, § 220b Abs. 5, § 220c, § 221 Abs. 3, § 221a Abs. 1, 2 und 6, § 224 Abs. 5, § 225c Abs. 3, § 225e Abs. 2, § 225g Abs. 2, § 225k Abs. 1, § 225m Abs. 2, § 228 Abs. 2, § 231 Abs. 1 und 3, § 244 Abs. 2 und 3, § 251 und § 258 Abs. 1 in der Fassung des Aktienrechts-Änderungsgesetzes 2009, BGBl. I Nr. 71/2009, treten mit 1. August 2009 in Kraft.“
  * § 262 Abs 15 Satz 2: „§ 30, § 221a Abs. 4, § 265, § 267, § 269, § 270 und § 272 treten mit Ablauf des 31. Juli 2009 außer Kraft.“
  * § 262 Abs 15 Satz 3: „Verweise in anderen Bundesgesetzen auf § 130 in der Fassung vor dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 71/2009 gelten als Verweise auf § 229 Abs. 4 bis 7 UGB.“
  * § 262 Abs 16: „Abweichend von Abs. 15 sind auf Hauptversammlungen, die vor dem 1. August 2009 einberufen werden, nicht § 3, § 10a, § 87, § 96 Abs. 1, 3 und 4, §§ 102 bis 136, § 150 Abs. 1, § 153 Abs. 4, § 159 Abs. 2 und 5, § 161 Abs. 1, § 183, § 188 Abs. 2, § 195 Abs. 1a und 4, § 196 Abs. 1 und 2, § 199 Abs. 1, § 200 Abs. 1 und 3, § 211 Abs. 2, § 220a, § 220b Abs. 5, § 220c, § 221a Abs. 2 und 6, § 225g Abs. 2, § 225m Abs. 2, und § 244 Abs. 2 und 3 in der Fassung des Aktienrechts-Änderungsgesetzes 2009, BGBl. I Nr. 71/2009, sondern die bisher für Hauptversammlungen geltenden Bestimmungen weiter anzuwenden.“
  * § 262 Abs 17: „Bis 31. Juli 2010 kann der Aufsichtsrat Änderungen der Satzung, die nur die Fassung betreffen, auch ohne Ermächtigung durch die Satzung oder die Hauptversammlung (§ 145 Abs. 1 zweiter Satz) vornehmen, soweit dies zur Anpassung der Satzung an das Aktienrechts-Änderungsgesetz 2009, BGBl. I Nr. 71/2009, erforderlich ist.“
  * § 262 Abs 18: „Beschlüsse, mit denen die Satzung an das Aktienrechts-Änderungsgesetz 2009, BGBl. I Nr. 71/2009, angepasst wird, dürfen bereits vor dessen Inkrafttreten zur Eintragung in das Firmenbuch angemeldet werden; sie dürfen jedoch nicht vor diesem Zeitpunkt wirksam werden.“
  * § 262 Abs 19 Satz 1: „Bis 31. Dezember 2016 kann in der Einberufung der Hauptversammlung festgelegt werden, dass die Gesellschaft Depotbestätigungen und Erklärungen gemäß § 114 Abs. 1 vierter Satz auch per Telefax entgegennimmt.“
  * § 262 Abs 19 Satz 2: „Eine solche Festlegung, die auch unabhängig von der Einberufung einer Hauptversammlung getroffen werden kann, gilt für den Zeitraum bis zur Einberufung der nächsten Hauptversammlung, sofern sie durchgehend auf der im Firmenbuch eingetragenen Internetseite der Gesellschaft zugänglich ist.“
  * § 262 Abs 20 Satz 1: „Bis 31. Dezember 2013 kann in der Einberufung der Hauptversammlung einer börsenotierten Gesellschaft festgelegt werden, dass die Gesellschaft Depotbestätigungen und Erklärungen gemäß § 114 Abs. 1 vierter Satz entgegen § 10a Abs. 3 zweiter Satz nicht über ein international verbreitetes, besonders gesichertes Kommunikationsnetz der Kreditinstitute entgegennimmt, dessen Teilnehmer eindeutig identifiziert werden können, sofern sie dafür einen anderen elektronischen Kommunikationsweg eröffnet.“
  * § 262 Abs 20 Satz 2: „Eine solche Festlegung, die auch unabhängig von der Einberufung einer Hauptversammlung getroffen werden kann, gilt für den Zeitraum bis zur Einberufung der nächsten Hauptversammlung, sofern sie durchgehend auf der im Firmenbuch eingetragenen Internetseite der Gesellschaft zugänglich ist.“
  * § 262 Abs 21 Satz 1: „Die §§ 43, 56 Abs. 2, 78 Abs. 2, 84 Abs. 4 und 5, 101 Abs. 1, 178 Abs. 1, 187 Abs. 2, 203 Abs. 1 Z 3 und 4, 204, 205 Abs. 1, 215 Abs. 2, 225m Abs. 6 und 226 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2010 treten mit 1. August 2010 in Kraft.“
  * § 262 Abs 21 Satz 2: „§ 215 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2010 ist anzuwenden, wenn das Insolvenzverfahren nach dem 30. Juni 2010 eröffnet oder wieder aufgenommen (§ 158 Abs. 2 IO) wurde.“
  * § 262 Abs 21 Satz 3: „§ 225m Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2010 ist, mit Ausnahme des vorletzten Satzes, auf Verfahren anzuwenden, in denen der Antrag auf Überprüfung des Umtauschverhältnisses nach dem 31. Juli 2010 bei Gericht eingelangt ist.“
  * § 262 Abs 21 Satz 4: „§ 225m Abs. 6 vorletzter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2010 ist anzuwenden, wenn das Gutachten gemäß § 225g Abs. 1 nach dem 31. Juli 2010 erstattet wurde.“
  * § 262 Abs 22: „§ 258 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, ist auf Verstöße gegen die in § 258 Abs. 1 genannten Pflichten anzuwenden, die nach dem 1. Jänner 2011 gesetzt werden.“
  * § 262 Abs 23 Satz 1: „§ 8a, § 9, § 10, § 13 Abs. 1 und 5, § 27 Abs. 2, § 33 Abs. 1, § 34 Abs. 4, § 50 Abs. 1, § 61 Abs. 1 und 2, § 67 Abs. 3, § 68, § 69, § 87 Abs. 6, § 105 Abs. 2 und 5, § 107 Abs. 3, § 108 Abs. 3 und 4, § 109 Abs. 2, § 110 Abs. 1, § 114 Abs. 3, § 118 Abs. 4, § 119 Abs. 3, § 126 Abs. 4, § 127 Abs. 4, § 128 Abs. 2, § 158, § 220c, § 221a Abs. 1, 1a, 4 und 5, § 223 Abs. 2, § 225 Abs. 1, § 232 Abs. 1, 1a, 2 und 3, § 233 Abs. 1 und 3, § 254 Abs. 4 sowie § 262 Abs. 19 und 20 in der Fassung des Gesellschaftsrechts-Änderungsgesetzes 2011, BGBl. I Nr. 53/2011, treten mit 1. August 2011 in Kraft.“
  * § 262 Abs 23 Satz 2: „§ 10a Abs. 1, § 108 Abs. 5, § 111 Abs. 2, § 112 Abs. 1 und § 128 Abs. 3 in der Fassung des Gesellschaftsrechts-Änderungsgesetzes 2011 treten mit 1. Jänner 2014 in Kraft.“
  * § 262 Abs 23 Satz 3: „§ 8 Abs. 6, § 61 Abs. 5 und § 62 Abs. 5 treten mit Ablauf des 31. Juli 2011 außer Kraft.“
  * § 262 Abs 23 Satz 4: „§ 112 Abs. 2 tritt mit Ablauf des 31. Dezember 2013 außer Kraft.“
  * § 262 Abs 24 Satz 1: „Auf Hauptversammlungen, deren Einberufung vor dem 1. August 2011 bekannt gemacht wurde, sowie auf Verschmelzungen, bei denen vor diesem Zeitpunkt die Bereitstellung der Unterlagen (§ 221a Abs. 2) erfolgte oder ein Verzicht darauf wirksam wurde, sind die bis dahin geltenden Bestimmungen weiter anzuwenden.“
  * § 262 Abs 24 Satz 2: „Soweit börsenotierte Gesellschaften zur Bekanntmachung von Informationen auf ihrer Internetseite verpflichtet sind, können sie dieser Verpflichtung bis 31. Juli 2012 auch ohne Eintragung ihrer Internetseite im Firmenbuch gemäß § 5 Z 4b FBG entsprechen.“
  * § 262 Abs 25: „Regelungen in der Satzung über die Ausgabe von Inhaberaktien, die vor dem 1. August 2011 beschlossen und vor dem 31. Dezember 2011 zur Eintragung in das Firmenbuch angemeldet wurden, berechtigen bis zum 31. Dezember 2013 auch dann zur Ausgabe von Inhaberaktien, wenn die Voraussetzungen des § 10 Abs. 1 in der Fassung des Gesellschaftsrechts-Änderungsgesetzes 2011 nicht erfüllt sind.“
  * § 262 Abs 26: „Die nach § 61 Abs. 1 Z 3 und 4 in der Fassung des Gesellschaftsrechts-Änderungsgesetzes 2011 erforderlichen zusätzlichen Angaben sind bis 1. Jänner 2013 im Aktienbuch einzutragen.“
  * § 262 Abs 27 Satz 1: „Am 1. August 2011 bestehende Aktiengesellschaften haben ihre Satzung bis zum 31. Dezember 2013 an die §§ 9 und 10 in der Fassung des Gesellschaftsrechts-Änderungsgesetzes 2011 anzupassen.“
  * § 262 Abs 27 Satz 2: „Dazu haben der Vorstand und der Aufsichtsrat für eine vor diesem Zeitpunkt stattfindende Hauptversammlung eine entsprechende Satzungsänderung vorzuschlagen; dies gilt sinngemäß für eine innerhalb eines Jahres stattfindende Hauptversammlung im Fall des Verlustes der Börsenotierung (§ 10 Abs. 3).“
  * § 262 Abs 28 Satz 1: „Ab 1. Jänner 2014 sind Gesellschaften mit Inhaberaktien zur Befolgung des § 10 Abs. 2 zweiter und dritter Satz verpflichtet.“
  * § 262 Abs 28 Satz 2: „Ab diesem Zeitpunkt gelten auf Inhaber lautende Aktien, die die Voraussetzungen des § 10 Abs. 1 und 2 nicht erfüllen, sowie Zwischenscheine als Namensaktien; auf Verlangen eines Aktionärs hat ihm die Gesellschaft im Austausch gegen seine Inhaberaktie oder seinen Zwischenschein eine Namensaktie auszustellen.“
  * § 262 Abs 29 Satz 1: „Soweit ausgegebene Inhaberaktien sowie Zwischenscheine aufgrund des Gesellschaftsrechts-Änderungsgesetzes 2011 oder wegen dieses Gesetzes beschlossener Änderungen der Satzung unzulässig geworden sind, können diese gemäß § 67 für kraftlos erklärt werden.“
  * § 262 Abs 31 Satz 1: „§ 78 Abs. 1, § 86 Abs. 4, § 87 Abs. 2a und § 92 Abs. 1a in der Fassung des 2. Stabilitätsgesetzes 2012, BGBl. I Nr. 35/2012, treten mit 1. Juli 2012 in Kraft.“
  * § 262 Abs 31 Satz 2: „Sie sind auf den Abschluss von Vergütungsvereinbarungen mit Vorstandsmitgliedern sowie auf die Wahl von Aufsichtsratsmitgliedern nach dem 31. August 2012 anzuwenden.“
  * § 262 Abs 32 Satz 1: „§ 61 Abs. 5 und § 258 Abs. 1 in der Fassung des Budgetbegleitgesetzes 2014, BGBl. I Nr. 40/2014, treten mit 1. Oktober 2014 in Kraft.“
  * § 262 Abs 32 Satz 2: „§ 61 Abs. 5 ist auf Dividendenansprüche aus Gewinnverwendungsbeschlüssen anzuwenden, die nach dem 30. September 2014 gefasst werden.“
  * § 262 Abs 32 Satz 3: „§ 258 Abs. 1 in der nunmehrigen Fassung ist auf Sachverhalte anzuwenden, die sich nach dem 30. September 2014 ereignen.“
  * § 262 Abs 33: „Ausgegebene Urkunden über Inhaberaktien oder Zwischenscheine, die aufgrund des Gesellschaftsrechts-Änderungsgesetzes 2011, BGBl. I Nr. 53/2011, oder wegen des genannten Bundesgesetzes beschlossener Änderungen der Satzung unzulässig geworden sind, gelten mit Ablauf des 30. September 2014 als gemäß § 67 für kraftlos erklärt.“
  * § 262 Abs 34 Satz 1: „§ 45 Abs. 1, § 51 Abs. 2 und 3, § 65 Abs. 2 und 5, § 66 Abs. 1 und 2, § 66a, § 79, § 86 Abs. 2 und 3, § 90 Abs. 1, § 95 Abs. 5, § 96 Abs. 2 und 3, § 118 Abs. 1, § 192 Abs. 3, § 211 Abs. 2 und § 258 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 treten mit 20. Juli 2015 in Kraft und sind erstmalig auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2015 beginnen.“
  * § 262 Abs 34 Satz 2: „Auf Geschäftsjahre, die vor dem 1. Jänner 2016 begonnen haben, sind die Bestimmungen in der Fassung vor dem Bundesgesetzes BGBl. I Nr. 22/2015 weiterhin anzuwenden.“
  * § 262 Abs 34 Satz 3: „§ 258 Abs. 1 ist auf Verstöße gegen die in § 258 Abs. 1 genannten Pflichten anzuwenden, die nach dem 19. Juli 2015 gesetzt werden oder fortdauern.“
  * § 262 Abs 35: „§ 84 in der Fassung des Bundesgesetzes BGBl. I Nr. 112/2015 tritt mit 1. Jänner 2016 in Kraft; § 255 tritt mit Ablauf des 31. Dezember 2015 außer Kraft.“
  * § 262 Abs 36: „§ 92 Abs. 4a in der Fassung des Bundesgesetzes BGBl. I Nr. 43/2016 tritt mit 17. Juni 2016 in Kraft; der zusätzliche Bericht (Z 2 erster Satz) ist erstmals über die Prüfung von Geschäftsjahren zu erstellen, die nach dem 16. Juni 2016 beginnen.“
  * § 262 Abs 37: „§ 96 Abs. 1 bis 3 und § 104 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 20/2017 treten mit 6. Dezember 2016 in Kraft und sind erstmalig auf Unterlagen für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2016 beginnen.“
  * § 262 Abs 38 Satz 1: „§ 86 Abs. 7 bis 9, § 108 Abs. 1 und 2 sowie § 110 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2017 treten mit 1. Jänner 2018 in Kraft.“
  * § 262 Abs 38 Satz 2: „§ 86 Abs. 7 bis 9 ist auf Wahlen und Entsendungen in den Aufsichtsrat anzuwenden, die nach dem 31. Dezember 2017 erfolgen.“
  * § 262 Abs 38 Satz 3: „Bestehende Aufsichtsratsmandate bleiben davon unberührt; das Mindestanteilsgebot ist bei einem Nachrücken von vor dem 1. Jänner 2018 gewählten oder entsandten Ersatzmitgliedern zu beachten.“
  * § 262 Abs 38 Satz 4: „§ 66a in der Fassung des Bundesgesetzes BGBl. I Nr. 105/2017 tritt mit 1. Jänner 2018 in Kraft.“
  * § 262 Abs 39: „§ 3, § 95 Abs. 5, § 107 Abs. 3, § 148 Abs. 2a, § 221a Abs. 4, § 225 Abs. 2a und § 240 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 107/2017 treten mit 3. Jänner 2018 in Kraft.“
  * § 262 Abs 40 Satz 1: „§ 10 und § 111 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 76/2018 treten mit 1. Jänner 2019 in Kraft.“
  * § 262 Abs 40 Satz 2: „§ 262 Abs. 30 tritt mit Ablauf des 31. Dezember 2018 außer Kraft.“
  * § 262 Abs 41 Satz 1: „§ 77 tritt mit Ablauf des 9. Juni 2019 außer Kraft.“
  * § 262 Abs 41 Satz 2: „Die §§ 78a bis 78e, § 95a, § 98a, § 104 Abs. 2a, § 108 Abs. 1 und 4 sowie § 128 Abs. 4 in der Fassung des Aktienrechts-Änderungsgesetzes 2019, BGBl. I Nr. 63/2019, treten mit 10. Juni 2019 in Kraft.“
  * § 262 Abs 41 Satz 3: „Die Vergütungspolitik gemäß §§ 78a und 78b ist erstmals der ordentlichen Hauptversammlung in dem Geschäftsjahr vorzulegen, das nach diesem Zeitpunkt zu laufen beginnt.“
  * § 262 Abs 41 Satz 4: „Der Vergütungsbericht gemäß §§ 78c bis 78e ist erstmals der ordentlichen Hauptversammlung im darauf folgenden Geschäftsjahr vorzulegen.“
  * § 262 Abs 41 Satz 5: „§ 95a ist auf Geschäfte mit nahestehenden Rechtsträgern anzuwenden, die nach dem 31. Juli 2019 abgeschlossen werden.“
  * § 262 Abs 41 Satz 6: „§ 128 Abs. 4 in der Fassung dieses Bundesgesetzes ist auf Hauptversammlungen anzuwenden, deren Einberufung nach dem 9. Juni 2019 bekannt gemacht wurde.“
  * § 262 Abs 41 Satz 7: „§ 258 Abs. 1 in der Fassung des Aktienrechts-Änderungsgesetzes 2019, BGBl. I Nr. 63/2019, tritt mit dem auf die Kundmachung dieses Bundesgesetzes folgenden Tag in Kraft.“
  * § 262 Abs 42 Satz 1: „§ 225f Abs. 5, § 225g Abs. 1, 4 und 6, § 225h Abs. 1, § 225i Abs. 1 und 3, § 225k, § 225l Abs. 1 und 2 und § 225m Abs. 2 Z 2 und Abs. 6 in der Fassung des Aktienrechts-Änderungsgesetzes 2019, BGBl. I Nr. 63/2019, treten mit 1. August 2019 in Kraft und sind auf Verfahren anzuwenden, in denen das Gericht den Beschluss gemäß § 225g Abs. 1 in der Fassung dieses Bundesgesetzes nach dem 31. Juli 2019 fasst.“
  * § 262 Abs 42 Satz 2: „Auf Verfahren, in denen das Gremium zur Überprüfung des Umtauschverhältnisses vor dem 1. August 2019 mit der Erstattung eines Gutachtens beauftragt wurde, sind die bisher geltenden Bestimmungen weiter anzuwenden.“
  * § 262 Abs 43 Satz 1: „§ 45 Abs. 1 in der Fassung der Gesamtreform des Exekutionsrechts – GREx, BGBl. I Nr. 86/2021 tritt mit 1. Juli 2021 in Kraft.“
  * § 262 Abs 43 Satz 2: „§ 62 Abs. 4 in der Fassung vor der der Gesamtreform des Exekutionsrechts – GREx, BGBl. I Nr. 86/2021 tritt mit Ablauf des 30. Juni 2021 außer Kraft.“
  * § 262 Abs 44: „§ 178 Abs. 1 und 2, § 225m Abs. 6, § 226 Abs. 1 sowie § 243 in der Fassung des Gesellschaftsrechtlichen Digitalisierungsgesetzes 2022, BGBl. I Nr. 186/2022, treten mit 1. Dezember 2022 in Kraft.“
  * § 262 Abs 45: „§ 95a Abs. 7 in der Fassung des Gesellschaftsrechtlichen Mobilitätsgesetzes, BGBl. I Nr. 78/2023, tritt mit 1. August 2023 in Kraft.“
  * § 262 Abs 46: „§ 75 Abs. 2a, 2b und 2c tritt mit 1. Jänner 2024 in Kraft und ist auf Verurteilungen anzuwenden, deren Rechtskraft nach dem 31. Dezember 2023 eingetreten ist.“
  * § 262 Abs 47: „§ 92 Abs. 4a, § 93 Abs. 1, § 96, § 104 Abs. 1 und § 108 Abs. 3 in der Fassung des Nachhaltigkeitsberichtsgesetzes, BGBl. I Nr. 6/2026, treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft.“
  * § 262 Abs 48 Satz 1: „§ 10a Abs. 1, § 86 Abs. 6a bis 8, § 108 Abs. 1 und 2 sowie § 110 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 25/2026 treten mit 30. Juni 2026 in Kraft.“
  * § 262 Abs 48 Satz 2: „§ 86 Abs. 6a, 7 und 8 ist auf Wahlen und Entsendungen in den Aufsichtsrat anzuwenden, die nach dem 31. Dezember 2026 erfolgen; bestehende Mandate bleiben davon unberührt.“
  * § 262 Abs 48 Satz 3: „Das Mindestanteilsgebot für den Aufsichtsrat ist bei einem Nachrücken von vor dem 1. Jänner 2027 gewählten oder entsandten Ersatzmitgliedern zu beachten, sofern deren Nachrücken nicht an das Ausscheiden eines bestimmten Mitglieds geknüpft ist.“
  * § 262 Abs 48 Satz 4: „§ 108 Abs. 1 und 2 sowie § 110 Abs. 2 sind auf Hauptversammlungen anzuwenden, die nach dem 31. Dezember 2026 stattfinden.“
  * § 262 Abs 49 Satz 1: „Die §§ 78f bis 78h samt Überschriften in der Fassung des ESAP-Justizgesetzes – ESAP-JuG, BGBl. I Nr. 61/2026, treten mit dem auf die Kundmachung folgenden Tag in Kraft und sind auf Informationen anzuwenden, die nach dem 9. Jänner 2030 zu veröffentlichen sind.“
  * § 262 Abs 49 Satz 2: „§ 78e Abs. 3 tritt mit Ablauf des 9. Jänner 2030 außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026), Justiz: ‚AktG §262‘ ein Rechtssatz; in Entscheidungstexten ‚§ 262 AktG‘ kein Treffer; Suche nach ‚Übergangsbestimmung
AktRÄG 2009‘ kein passender Rechtssatz.

* **OGH RS0122606** (6Ob20/07w, 13. September 2007, `ECLI:AT:OGH0002:2007:RS0122606`): »§ 262 Abs 10 Satz 1 und 2 AktG sind dahin auszulegen, dass ein
  am 1.1.2006 bestehendes Aufsichtsratsmandat einer Muttergesellschaft von § 90 Abs 1 AktG idF BGBl I 59/2005(und § 86 Abs 2 Z 2 AktG idF BGBl I
  59/2005) nicht erfasst ist.« Im Modell: `paragraf90_262_10`.

## Spannungen

### `paragraf90_262_10`: Text und Rechtsprechung

Abs 10 Satz 2 nennt nur § 86; der OGH erstreckt die Regel auf § 90 Abs 1 für bestehende Mandate.

### `paragraf86_262_10`: der 1. Jänner 2006

Satz 2 sagt ‚nach diesem Zeitpunkt‘; der 1. Jänner 2006 selbst ist nicht entschieden.

## Befunde

* **Anpassung 1966 (`abs2_262_grenzen`):** Nur eine widersprechende Satzung musste angepasst und bis 31. Dezember 1966 (einem Samstag) eingereicht werden.
* **Der Aufsichtsratsübergang 2005 (`stichtage_262_grenzen`):** § 86 gilt nur für Wahlen und Entsendungen nach dem 1. Jänner 2006.
* **Geschlechterquote (`abs36_49_262_grenzen`):** Ab 2027 ist sie für neue Wahlen zu beachten; bestehende Mandate bleiben, das Nachrücken eines
  Ersatzmitglieds, das nicht an ein bestimmtes Mitglied geknüpft ist, zählt.
* **Inhaberaktien 2011 (`inhaberaktien_262_grenzen`):** Alte Regelungen in der Satzung berechtigten noch bis Ende 2013.

**Annahmen:** (1) Fristen an freien Tagen vor 2000 nach der GmbH-Novelle 1980 (`WGG.UebergangBestand.fristBis`). (2) Am Grenztag, den der Wortlaut
nicht einem Zeitraum zuordnet, `offen`.

## Nicht modelliert

* @nicht-modelliert p262/abs42/satz1: Verfahren nach § 225g: gerechnet im Gremium-Modul zu § 225g.
* @nicht-modelliert p262/abs42/satz2: wie Satz 1.
* @nicht-modelliert p262/abs2/satz3: Anmerkung des RIS zur Aufhebung, kein Rechtssatz.
* @nicht-modelliert p262/abs29/satz2: Anmerkung des RIS zur Aufhebung des Abs 30, kein Rechtssatz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 262 AktG, OGH RS0122606 | `inKraft262_grenztage`, `nochInKraft262_grenztage`, `abs2_262_grenzen`, `inhaberaktien_262_grenzen`, `abs36_49_262_grenzen`

namespace AustrianLawLean.AktG.Inkrafttreten262

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Wann was in Kraft tritt und wann es außer Kraft tritt -/

/-- Die Inkrafttretensregeln des § 262 (ein Eintrag je Satz oder Absatz). -/
inductive Novelle262 where
  /-- das Gesetz selbst. -/
  | abs1
  /-- BGBl I 42/2001. -/
  | abs5
  /-- §§ 42 und 255, BGBl I 97/2001. -/
  | abs7
  /-- § 57 Abs 2, BGBl I 118/2002. -/
  | abs8
  /-- BGBl I 67/2004. -/
  | abs9
  /-- BGBl I 59/2005. -/
  | abs10
  /-- Handelsrechts-Änderungsgesetz, BGBl I 120/2005. -/
  | abs11
  /-- §§ 29, 210, 258, 240, BGBl I 103/2006. -/
  | abs12
  /-- BGBl I 72/2007. -/
  | abs13
  /-- BGBl I 70/2008. -/
  | abs14
  /-- Aktienrechts-Änderungsgesetz 2009, BGBl I 71/2009. -/
  | abs15
  /-- BGBl I 58/2010. -/
  | abs21
  /-- Gesellschaftsrechts-Änderungsgesetz 2011, BGBl I 53/2011. -/
  | abs23Satz1
  /-- §§ 10a Abs 1, 108 Abs 5, 111 Abs 2, 112 Abs 1, 128 Abs 3. -/
  | abs23Satz2
  /-- 2. Stabilitätsgesetz 2012, BGBl I 35/2012. -/
  | abs31
  /-- §§ 61 Abs 5, 258 Abs 1, Budgetbegleitgesetz 2014. -/
  | abs32
  /-- BGBl I 22/2015. -/
  | abs34
  /-- § 84, BGBl I 112/2015. -/
  | abs35
  /-- § 92 Abs 4a, BGBl I 43/2016. -/
  | abs36
  /-- §§ 96, 104 Abs 1, BGBl I 20/2017. -/
  | abs37
  /-- BGBl I 104/2017. -/
  | abs38Satz1
  /-- § 66a, BGBl I 105/2017. -/
  | abs38Satz4
  /-- BGBl I 107/2017. -/
  | abs39
  /-- §§ 10, 111 Abs 5, BGBl I 76/2018. -/
  | abs40
  /-- Aktienrechts-Änderungsgesetz 2019. -/
  | abs41
  /-- §§ 225f ff, Aktienrechts-Änderungsgesetz 2019. -/
  | abs42
  /-- § 45 Abs 1, BGBl I 86/2021. -/
  | abs43
  /-- BGBl I 186/2022. -/
  | abs44
  /-- § 95a Abs 7, BGBl I 78/2023. -/
  | abs45
  /-- § 75 Abs 2a bis 2c. -/
  | abs46
  /-- Nachhaltigkeitsberichtsgesetz, BGBl I 6/2026 (mit Ablauf des Tages der Kundmachung, 18. Februar 2026). -/
  | abs47
  /-- BGBl I 25/2026. -/
  | abs48
  /-- ESAP-Justizgesetz, BGBl I 61/2026 (Kundmachung am 29. Juli 2026). -/
  | abs49
  deriving DecidableEq, Repr

/-- Der Tag des Inkrafttretens laut § 262 (Abs 6, 16 bis 20, 24 bis 29 und 33 regeln keine Fassung; sie sind unten gerechnet oder in anderen Modulen).
    * @key p262/abs1
    * @key p262/abs5
    * @key p262/abs7
    * @key p262/abs8
    * @key p262/abs9
    * @key p262/abs10/satz1
    * @key p262/abs11/satz1
    * @key p262/abs12
    * @key p262/abs13/satz1
    * @key p262/abs14/satz1
    * @key p262/abs15/satz1
    * @key p262/abs21/satz1
    * @key p262/abs23/satz1
    * @key p262/abs23/satz2
    * @key p262/abs31/satz1
    * @key p262/abs32/satz1
    * @key p262/abs34/satz1
    * @key p262/abs35
    * @key p262/abs36
    * @key p262/abs37
    * @key p262/abs38/satz1
    * @key p262/abs38/satz4
    * @key p262/abs39
    * @key p262/abs40/satz1
    * @key p262/abs41/satz2
    * @key p262/abs42/satz1
    * @key p262/abs43/satz1
    * @key p262/abs44
    * @key p262/abs45
    * @key p262/abs46
    * @key p262/abs47
    * @key p262/abs48/satz1
    * @key p262/abs49/satz1
    -/
def inKraftAb262 : Novelle262 → Datum
  | .abs1 => ⟨1966, 1, 1⟩
  | .abs5 => ⟨2001, 5, 1⟩
  | .abs7 => ⟨2002, 1, 1⟩
  | .abs8 => ⟨2002, 8, 1⟩
  | .abs9 => ⟨2004, 10, 8⟩
  | .abs10 => ⟨2006, 1, 1⟩
  | .abs11 => ⟨2007, 1, 1⟩
  | .abs12 => ⟨2006, 7, 1⟩
  | .abs13 => ⟨2007, 12, 15⟩
  | .abs14 => ⟨2008, 6, 1⟩
  | .abs15 => ⟨2009, 8, 1⟩
  | .abs21 => ⟨2010, 8, 1⟩
  | .abs23Satz1 => ⟨2011, 8, 1⟩
  | .abs23Satz2 => ⟨2014, 1, 1⟩
  | .abs31 => ⟨2012, 7, 1⟩
  | .abs32 => ⟨2014, 10, 1⟩
  | .abs34 => ⟨2015, 7, 20⟩
  | .abs35 => ⟨2016, 1, 1⟩
  | .abs36 => ⟨2016, 6, 17⟩
  | .abs37 => ⟨2016, 12, 6⟩
  | .abs38Satz1 => ⟨2018, 1, 1⟩
  | .abs38Satz4 => ⟨2018, 1, 1⟩
  | .abs39 => ⟨2018, 1, 3⟩
  | .abs40 => ⟨2019, 1, 1⟩
  | .abs41 => ⟨2019, 6, 10⟩
  | .abs42 => ⟨2019, 8, 1⟩
  | .abs43 => ⟨2021, 7, 1⟩
  | .abs44 => ⟨2022, 12, 1⟩
  | .abs45 => ⟨2023, 8, 1⟩
  | .abs46 => ⟨2024, 1, 1⟩
  | .abs47 => ⟨2026, 2, 19⟩
  | .abs48 => ⟨2026, 6, 30⟩
  | .abs49 => ⟨2026, 7, 30⟩

/-- **Ist die Regel am Tag `tag` in Kraft?** Ab dem Tag des Inkrafttretens `besteht`, davor `ausgeschlossen`. In Kraft heißt noch nicht: auf jeden Sachverhalt
    anzuwenden (dazu die Übergangsregeln unten). -/
def inKraft262 (n : Novelle262) (tag : Datum) : Ausgang := if Datum.le (inKraftAb262 n) tag then .besteht else .ausgeschlossen

/-- Die Vorschriften, die § 262 außer Kraft setzt. -/
inductive Aufhebung262 where
  /-- § 3. -/
  | p3alt
  /-- §§ 30, 221a Abs 4, 265, 267, 269, 270, 272. -/
  | abs15Satz2
  /-- §§ 8 Abs 6, 61 Abs 5, 62 Abs 5. -/
  | abs23Satz3
  /-- § 112 Abs 2. -/
  | abs23Satz4
  /-- § 255. -/
  | p255
  /-- § 262 Abs 30. -/
  | abs30
  /-- § 77. -/
  | p77
  /-- § 62 Abs 4 in der früheren Fassung. -/
  | p62Abs4alt
  /-- § 78e Abs 3. -/
  | p78eAbs3
  deriving DecidableEq, Repr

/-- Der letzte Tag der Geltung (‚mit Ablauf des …‘).
    * @key p262/abs11/satz2
    * @key p262/abs15/satz2
    * @key p262/abs23/satz3
    * @key p262/abs23/satz4
    * @key p262/abs35
    * @key p262/abs40/satz2
    * @key p262/abs41/satz1
    * @key p262/abs43/satz2
    * @key p262/abs49/satz2
    -/
def letzterTag262 : Aufhebung262 → Datum
  | .p3alt => ⟨2006, 12, 31⟩
  | .abs15Satz2 => ⟨2009, 7, 31⟩
  | .abs23Satz3 => ⟨2011, 7, 31⟩
  | .abs23Satz4 => ⟨2013, 12, 31⟩
  | .p255 => ⟨2015, 12, 31⟩
  | .abs30 => ⟨2018, 12, 31⟩
  | .p77 => ⟨2019, 6, 9⟩
  | .p62Abs4alt => ⟨2021, 6, 30⟩
  | .p78eAbs3 => ⟨2030, 1, 9⟩

/-- **Gilt die aufgehobene Vorschrift am Tag `tag` noch?** Bis zum letzten Tag `besteht`, danach `ausgeschlossen`. -/
def nochInKraft262 (a : Aufhebung262) (tag : Datum) : Ausgang := if Datum.le tag (letzterTag262 a) then .besteht else .ausgeschlossen

/-! ## Abs 2: Anpassung der Satzung bis Ende 1966 -/

/-- **§ 262 Abs 2 Satz 1:** Muss die Anpassung beschlossen und zum Firmenbuch eingereicht werden? Nur soweit die Satzung dem Gesetz nicht entspricht.
    Sonst ‚nicht geregelt‘.
    * @key p262/abs2/satz1 -/
def anpassungNoetig262 (satzungEntsprichtNicht : Bool) : Ausgang := if satzungEntsprichtNicht then .besteht else .nichtGeregelt

/-- **§ 262 Abs 2 Satz 1:** Wurde rechtzeitig eingereicht (bis zum 31. Dezember 1966)? Bis dahin ja; danach entscheidet die Verschiebung eines freien
    Endtags (der 31. Dezember 1966 war ein Samstag), deshalb bis zum nächsten Werktag `offen`, danach nein. Vor 2000 gilt der Kalender der
    GmbH-Novelle 1980 (`WGG.UebergangBestand.fristBis`).
    * @key p262/abs2/satz1 -/
def einreichungRechtzeitig262 (tag : Datum) : Wertung := WGG.UebergangBestand.fristBis ⟨1967, 1, 1⟩ ⟨1966, 12, 31⟩ tag

/-- **§ 262 Abs 2 Satz 2 Halbsatz 1:** Genügt das Ja-Kapital für den Anpassungsbeschluss? ‚Die einfache Mehrheit des bei der Beschlußfassung vertretenen
    Grundkapitals‘: mehr als die Hälfte des vertretenen Kapitals (Enthaltungen zählen als nicht zugestimmt); ohne vertretenes Kapital nie. Halbsatz 2
    (§ 145 Abs 1 Satz 2 bleibt unberührt) lässt die Ermächtigung des Aufsichtsrats zu Fassungsänderungen bestehen; dafür siehe `Satzungsaenderung145`.
    * @key p262/abs2/satz2 -/
def anpassungsbeschlussMehrheit262 (jaKapital vertretenesKapital : Nat) : Bool := decide (vertretenesKapital < 2 * jaKapital)

/-! ## Abs 6, 7, 10 und 46: Stichtage, ab denen neue Regeln anzuwenden sind -/

/-- **§ 262 Abs 6:** Sind die §§ 95 und 98 in der Fassung dieses Gesetzes zu beachten? Wenn auf Grund bereits erteilter Rückkaufsermächtigungen Optionen
    an Arbeitnehmer, leitende Angestellte oder Organmitglieder nach dem 31. Dezember 2001 eingeräumt werden sollen. Sonst ‚nicht geregelt‘.
    * @key p262/abs6 -/
def optionen262_6 (ermaechtigungBereitsErteilt : Bool) (einraeumung : Datum) : Ausgang :=
  if ermaechtigungBereitsErteilt && Datum.lt ⟨2001, 12, 31⟩ einraeumung then .besteht else .nichtGeregelt

/-- **§ 262 Abs 7:** Ist § 42 auf eine Gründungsprüfung anzuwenden? Wenn der Bericht nach dem 31. Dezember 2002 erstattet wird; sonst ‚nicht geregelt‘.
    * @key p262/abs7 -/
def gruendungspruefung262_7 (berichtErstattet : Datum) : Ausgang :=
  if Datum.lt ⟨2002, 12, 31⟩ berichtErstattet then .besteht else .nichtGeregelt

/-- **§ 262 Abs 10 Satz 2:** § 86 (in der Fassung 2005) ist ‚nur‘ auf nach dem 1. Jänner 2006 gewählte oder entsandte Aufsichtsratsmitglieder anzuwenden:
    davor `ausgeschlossen`, danach `besteht`. Am 1. Jänner 2006 selbst lässt der Wortlaut ‚nach diesem Zeitpunkt‘ es `offen`.
    * @key p262/abs10/satz2 -/
def paragraf86_262_10 (wahlOderEntsendung : Datum) : Ausgang :=
  if Datum.lt ⟨2006, 1, 1⟩ wahlOderEntsendung then .besteht
  else if Datum.lt wahlOderEntsendung ⟨2006, 1, 1⟩ then .ausgeschlossen else .offen

/-- **OGH RS0122606 (6Ob20/07w) zu § 262 Abs 10 Satz 1 und 2:** Ist § 90 Abs 1 (in der Fassung 2005) auf ein Aufsichtsratsmandat in einer
    Muttergesellschaft anzuwenden, das am 1. Jänner 2006 bestand? Nein (`ausgeschlossen`), obwohl der Text nur § 86 nennt. Für später begründete Mandate
    sagt der Rechtssatz nichts (‚nicht geregelt‘). -/
def paragraf90_262_10 (mandatBestandAm1Jaenner2006 : Bool) : Ausgang :=
  if mandatBestandAm1Jaenner2006 then .ausgeschlossen else .nichtGeregelt

/-- Welche Fassung des § 92 Abs 4 und 4a für Geschäftsjahre und Wahlen ab 2006 gilt. -/
inductive Fassung92_262 where
  /-- § 92 Abs 4 in der bis zum 31. Dezember 2005 geltenden Fassung. -/
  | abs4Bisher
  /-- § 92 Abs 4a in der Fassung BGBl I 59/2005. -/
  | abs4a2005
  /-- Am Wahltag selbst nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 262 Abs 10 Satz 3 und 4:** § 92 Abs 4a ist anzuwenden, sobald nach dem 1. Jänner 2006 ein Aufsichtsratsmitglied gewählt wird; bis dahin § 92
    Abs 4 in der alten Fassung. `ersteWahlNach2006`: der Tag der ersten solchen Wahl (`none`: noch keine). Am Wahltag selbst `offen`. Vor 2006 `none`.
    * @key p262/abs10/satz3
    * @key p262/abs10/satz4 -/
def paragraf92_262_10 (tag : Datum) (ersteWahlNach2006 : Option Datum) : Option Fassung92_262 :=
  if Datum.lt tag ⟨2006, 1, 1⟩ then none
  else some (match ersteWahlNach2006 with
    | none => .abs4Bisher
    | some w =>
      if Datum.le w ⟨2006, 1, 1⟩ then .abs4Bisher
      else if Datum.lt tag w then .abs4Bisher else if Datum.lt w tag then .abs4a2005 else .offen)

/-- **§ 262 Abs 10 Satz 5:** Gelten § 93 Abs 1, § 96 Abs 3, § 125 Abs 1 und § 127 Abs 3 (2005) für den Konzernabschluss und Konzernlagebericht? Für
    Geschäftsjahre, die nach dem 31. Dezember 2005 beginnen. Sonst ‚nicht geregelt‘.
    * @key p262/abs10/satz5 -/
def konzernabschluss262_10 (geschaeftsjahrsbeginn : Datum) : Ausgang :=
  if Datum.lt ⟨2005, 12, 31⟩ geschaeftsjahrsbeginn then .besteht else .nichtGeregelt

/-- **§ 262 Abs 46:** Sind § 75 Abs 2a bis 2c auf eine Verurteilung anzuwenden? Wenn die Rechtskraft nach dem 31. Dezember 2023 eingetreten ist; sonst
    ‚nicht geregelt‘.
    * @key p262/abs46 -/
def verurteilung262_46 (rechtskraft : Datum) : Ausgang :=
  if Datum.lt ⟨2023, 12, 31⟩ rechtskraft then .besteht else .nichtGeregelt

/-! ## Abs 11 und 15: § 3 und § 130 -/

/-- Die Fassungen des § 3 über die Jahre. -/
inductive Paragraf3Stand262 where
  | bisEnde2006
  | ausserKraft
  | seitAugust2009
  deriving DecidableEq, Repr

/-- **§ 262 Abs 11 Satz 2 und Abs 15 Satz 1:** § 3 tritt mit Ablauf des 31. Dezember 2006 außer Kraft und mit 1. August 2009 neu in Kraft. -/
def paragraf3Stand262 (tag : Datum) : Paragraf3Stand262 :=
  if Datum.le tag (letzterTag262 .p3alt) then .bisEnde2006
  else if Datum.lt tag (inKraftAb262 .abs15) then .ausserKraft else .seitAugust2009

/-- **§ 262 Abs 15 Satz 3:** Gilt ein Verweis in einem anderen Bundesgesetz auf § 130 in der Fassung vor dem BGBl I 71/2009 als Verweis auf § 229 Abs 4
    bis 7 UGB? Ab dem 1. August 2009 (`besteht`); vorher und für andere Verweise ‚nicht geregelt‘.
    * @key p262/abs15/satz3 -/
def verweisAuf130_262 (tag : Datum) (inAnderemBundesgesetz verweistAufAlteFassung : Bool) : Ausgang :=
  if Datum.le (inKraftAb262 .abs15) tag && inAnderemBundesgesetz && verweistAufAlteFassung then .besteht else .nichtGeregelt

/-! ## Abs 18: Vorab-Anmeldung -/

/-- **§ 262 Abs 18 Halbsatz 1:** Darf ein Satzungsanpassungsbeschluss an das Aktienrechts-Änderungsgesetz 2009 schon vor dessen Inkrafttreten angemeldet
    werden? Für Anpassungsbeschlüsse ja; für andere sagt der Satz nichts.
    * @key p262/abs18 -/
def vorabAnmeldung262_18 (anpassungAnAktRAeG2009 : Bool) : Ausgang := if anpassungAnAktRAeG2009 then .besteht else .nichtGeregelt

/-- **§ 262 Abs 18 Halbsatz 2:** Darf der angemeldete Beschluss schon vor dem 1. August 2009 wirksam werden? Nein (`ausgeschlossen`); ab diesem Tag sagt
    der Satz nichts (‚nicht geregelt‘, die Wirksamkeit richtet sich nach den übrigen Regeln).
    * @key p262/abs18 -/
def wirksamVorInkrafttreten262_18 (anpassungAnAktRAeG2009 : Bool) (wirksamAm : Datum) : Ausgang :=
  if anpassungAnAktRAeG2009 && Datum.lt wirksamAm (inKraftAb262 .abs15) then .ausgeschlossen else .nichtGeregelt

/-! ## Abs 19, 20 und 24 Satz 2: befristete Erlaubnisse -/

/-- **§ 262 Abs 19 Satz 1:** Kann in der Einberufung am Tag `tag` festgelegt werden, dass Depotbestätigungen und Erklärungen nach § 114 Abs 1 Satz 4 auch
    per Telefax entgegengenommen werden? Bis 31. Dezember 2016; danach gibt Abs 19 diese Befugnis nicht mehr (‚nicht geregelt‘).
    * @key p262/abs19/satz1 -/
def telefax262_19 (tag : Datum) : Ausgang := if Datum.le tag ⟨2016, 12, 31⟩ then .besteht else .nichtGeregelt

/-- **§ 262 Abs 20 Satz 1:** Kann eine börsennotierte Gesellschaft festlegen, dass sie diese Erklärungen nicht über das gesicherte Kommunikationsnetz der
    Kreditinstitute entgegennimmt? Bis 31. Dezember 2013 und ‚sofern‘ sie einen anderen elektronischen Weg eröffnet. Fehlt dieser Weg, `ausgeschlossen`;
    sonst außerhalb der Voraussetzungen ‚nicht geregelt‘.
    * @key p262/abs20/satz1 -/
def andererWeg262_20 (tag : Datum) (boersennotiert andererElektronischerWegEroeffnet : Bool) : Ausgang :=
  if !boersennotiert || Datum.lt ⟨2013, 12, 31⟩ tag then .nichtGeregelt
  else if andererElektronischerWegEroeffnet then .besteht else .ausgeschlossen

/-- **§ 262 Abs 19 Satz 2 und Abs 20 Satz 2 (gleicher Wortlaut):** Gilt eine solche Festlegung am Tag `tag`? Ab dem Tag der Festlegung bis zur Einberufung
    der nächsten Hauptversammlung (`naechsteEinberufung`; `none`: noch keine), ‚sofern‘ sie durchgehend auf der eingetragenen Internetseite zugänglich ist.
    Vorher und nach der nächsten Einberufung oder ohne durchgehenden Zugang `ausgeschlossen`; am Tag der nächsten Einberufung selbst `offen`.
    * @key p262/abs19/satz2
    * @key p262/abs20/satz2 -/
def festlegungGilt262 (festgelegt : Datum) (naechsteEinberufung : Option Datum) (durchgehendZugaenglich : Bool) (tag : Datum) : Ausgang :=
  if !durchgehendZugaenglich || Datum.lt tag festgelegt then .ausgeschlossen
  else match naechsteEinberufung with
    | none => .besteht
    | some n => if Datum.lt tag n then .besteht else if Datum.lt n tag then .ausgeschlossen else .offen

/-- **§ 262 Abs 24 Satz 2:** Darf eine börsennotierte Gesellschaft ihre Informationspflicht auf der Internetseite auch ohne Eintragung der Seite im
    Firmenbuch erfüllen? Bis 31. Juli 2012; danach ‚nicht geregelt‘. Für andere Gesellschaften ‚nicht geregelt‘.
    * @key p262/abs24/satz2 -/
def internetseiteOhneEintragung262 (boersennotiert : Bool) (tag : Datum) : Ausgang :=
  if boersennotiert && Datum.le tag ⟨2012, 7, 31⟩ then .besteht else .nichtGeregelt

/-! ## Abs 21 und 24 Satz 1: altes oder neues Recht -/

/-- **§ 262 Abs 21 Satz 2:** Ist § 215 Abs 2 in der Fassung 2010 anzuwenden? Wenn das Insolvenzverfahren nach dem 30. Juni 2010 eröffnet oder wieder
    aufgenommen wurde; sonst ‚nicht geregelt‘.
    * @key p262/abs21/satz2 -/
def paragraf215_262 (eroeffnetOderWiederaufgenommen : Datum) : Ausgang :=
  if Datum.lt ⟨2010, 6, 30⟩ eroeffnetOderWiederaufgenommen then .besteht else .nichtGeregelt

/-- **§ 262 Abs 21 Satz 3:** Ist § 225m Abs 6 (2010, ohne den vorletzten Satz) anzuwenden? Wenn der Antrag auf Überprüfung des Umtauschverhältnisses
    nach dem 31. Juli 2010 bei Gericht eingelangt ist; sonst ‚nicht geregelt‘.
    * @key p262/abs21/satz3 -/
def paragraf225mAntrag262 (antragEingelangt : Datum) : Ausgang :=
  if Datum.lt ⟨2010, 7, 31⟩ antragEingelangt then .besteht else .nichtGeregelt

/-- **§ 262 Abs 21 Satz 4:** Ist der vorletzte Satz des § 225m Abs 6 (2010) anzuwenden? Wenn das Gutachten nach § 225g Abs 1 nach dem 31. Juli 2010
    erstattet wurde; sonst ‚nicht geregelt‘.
    * @key p262/abs21/satz4 -/
def paragraf225mGutachten262 (gutachtenErstattet : Datum) : Ausgang :=
  if Datum.lt ⟨2010, 7, 31⟩ gutachtenErstattet then .besteht else .nichtGeregelt

/-- **§ 262 Abs 24 Satz 1 (Hauptversammlung):** Sind die bis dahin geltenden Bestimmungen weiter anzuwenden? Wenn die Einberufung vor dem 1. August 2011
    bekannt gemacht wurde; sonst ‚nicht geregelt‘.
    * @key p262/abs24/satz1 -/
def altesRechtHV262_24 (einberufungBekanntgemacht : Datum) : Ausgang :=
  if Datum.lt einberufungBekanntgemacht ⟨2011, 8, 1⟩ then .besteht else .nichtGeregelt

/-- **§ 262 Abs 24 Satz 1 (Verschmelzung):** Sind die bis dahin geltenden Bestimmungen weiter anzuwenden? Wenn die Unterlagen (§ 221a Abs 2) vor dem
    1. August 2011 bereitgestellt wurden oder ein Verzicht darauf vorher wirksam wurde (`none`: nicht geschehen); sonst ‚nicht geregelt‘.
    * @key p262/abs24/satz1 -/
def altesRechtVerschmelzung262_24 (bereitstellung verzichtWirksam : Option Datum) : Ausgang :=
  let vorher (d : Option Datum) : Bool := match d with | some x => Datum.lt x ⟨2011, 8, 1⟩ | none => false
  if vorher bereitstellung || vorher verzichtWirksam then .besteht else .nichtGeregelt

/-! ## Abs 13: Verschmelzungen und Umwandlungen 2007 -/

/-- **§ 262 Abs 13 Satz 2 und 4:** Sind die neuen §§ 234a, 234b (Verschmelzung, Beschluss in der übertragenden Gesellschaft) bzw §§ 244, 253
    (Umwandlung) anzuwenden? Wenn der jeweilige Beschluss nach dem 15. Dezember 2007 gefasst wurde; sonst ‚nicht geregelt‘.
    * @key p262/abs13/satz2
    * @key p262/abs13/satz4 -/
def beschlussNach2007_262 (beschluss : Datum) : Ausgang :=
  if Datum.lt ⟨2007, 12, 15⟩ beschluss then .besteht else .nichtGeregelt

/-- **§ 262 Abs 13 Satz 3:** Gelten für eine Änderung des Gesellschaftsvertrags, die das Recht auf angemessene Barabfindung ausschließt oder einschränkt
    (§ 234b Abs 4, § 253), die Beschlusserfordernisse für die Verschmelzung bzw Umwandlung? Bis 31. Dezember 2008; danach ‚nicht geregelt‘.
    * @key p262/abs13/satz3 -/
def barabfindungsklausel262 (schliesstAusOderBeschraenkt : Bool) (tag : Datum) : Ausgang :=
  if schliesstAusOderBeschraenkt && Datum.le tag ⟨2008, 12, 31⟩ then .besteht else .nichtGeregelt

/-! ## Abs 14: Novelle 2008 -/

/-- **§ 262 Abs 14 Satz 2:** Für welche Geschäftsjahre gilt § 92 Abs 4a in der Fassung 2008? Für die, die nach dem 31. Dezember 2008 beginnen
    (`true`); bis dahin die bisher geltende Fassung (`false`). Ab der Geltung der Novelle am 1. Juni 2008, davor `none`.
    * @key p262/abs14/satz2 -/
def paragraf92Abs4a262_14 (geschaeftsjahrsbeginn : Datum) (tag : Datum) : Option Bool :=
  if Datum.lt tag (inKraftAb262 .abs14) then none else some (Datum.lt ⟨2008, 12, 31⟩ geschaeftsjahrsbeginn)

/-- **§ 262 Abs 14 Satz 4:** Gelten §§ 96 Abs 1 und 2, 127 Abs 1 und 2, 211 Abs 1, 221a Abs 2 Z 2 (2008) für das Geschäftsjahr? Für die, die nach dem
    31. Dezember 2008 beginnen; sonst ‚nicht geregelt‘.
    * @key p262/abs14/satz4 -/
def geschaeftsjahr262_14 (geschaeftsjahrsbeginn : Datum) : Ausgang :=
  if Datum.lt ⟨2008, 12, 31⟩ geschaeftsjahrsbeginn then .besteht else .nichtGeregelt

/-- **§ 262 Abs 14 Satz 5:** Sind §§ 25 Abs 5, 220b Abs 3 und 225f Abs 3 (2008) anzuwenden? Wenn die Bestellung nach dem 31. Mai 2008 erfolgt; sonst
    ‚nicht geregelt‘. Die Stichtagsregel für Verträge (Satz 3) steht in `vertrag262_14`.
    * @key p262/abs14/satz5 -/
def bestellung262_14 (bestellung : Datum) : Ausgang :=
  if Datum.lt ⟨2008, 5, 31⟩ bestellung then .besteht else .nichtGeregelt

/-- **§ 262 Abs 14 Satz 3:** Ist § 95 Abs 5 Z 13 (2008) auf einen Vertrag anzuwenden? Wenn er nach dem 31. Mai 2008 geschlossen wird; sonst ‚nicht
    geregelt‘. Die Zustimmungspflicht selbst rechnet `AufsichtsratAufgaben.leitendeStellung95` in der Fassung ab 2018.
    * @key p262/abs14/satz3 -/
def vertrag262_14 (abschluss : Datum) : Ausgang :=
  if Datum.lt ⟨2008, 5, 31⟩ abschluss then .besteht else .nichtGeregelt

/-- **§ 262 Abs 41 Satz 5:** Ist § 95a (2019) auf ein Geschäft mit einem nahestehenden Rechtsträger anzuwenden? Wenn es nach dem 31. Juli 2019
    abgeschlossen wird; sonst ‚nicht geregelt‘. `NahestehendeGeschaefte` rechnet § 95a erst in der Fassung ab 1. August 2023.
    * @key p262/abs41/satz5 -/
def geschaeft262_41 (abschluss : Datum) : Ausgang :=
  if Datum.lt ⟨2019, 7, 31⟩ abschluss then .besteht else .nichtGeregelt

/-! ## Abs 25 bis 29: Inhaberaktien -/

/-- **§ 262 Abs 25:** Berechtigt eine Satzungsregelung zur Ausgabe von Inhaberaktien, obwohl die Voraussetzungen des § 10 Abs 1 (2011) fehlen? Wenn sie vor
    dem 1. August 2011 beschlossen und vor dem 31. Dezember 2011 zur Eintragung angemeldet wurde, bis zum 31. Dezember 2013; sonst ‚nicht geregelt‘
    (danach gilt Abs 28, siehe `Inhaberaktien`).
    * @key p262/abs25 -/
def inhaberaktienUebergang262 (beschlossen angemeldet tag : Datum) : Ausgang :=
  if Datum.lt beschlossen ⟨2011, 8, 1⟩ && Datum.lt angemeldet ⟨2011, 12, 31⟩ && Datum.le tag ⟨2013, 12, 31⟩ then .besteht else .nichtGeregelt

/-- **§ 262 Abs 26:** Wurden die zusätzlichen Angaben nach § 61 Abs 1 Z 3 und 4 rechtzeitig im Aktienbuch eingetragen (bis 1. Jänner 2013)? Bis dahin ja.
    Der 1. Jänner ist ein Feiertag: Am 2. Jänner 2013 `offen` (die Verschiebung auf den nächsten Werktag ist nicht entschieden), danach nein.
    * @key p262/abs26 -/
def aktienbuchAngaben262_26 (tag : Datum) : Wertung := WGG.UebergangBestand.fristBis ⟨2013, 1, 2⟩ ⟨2013, 1, 1⟩ tag

/-- **§ 262 Abs 27 Satz 1:** Muss eine am 1. August 2011 bestehende AG ihre Satzung bis 31. Dezember 2013 an die §§ 9 und 10 (2011) anpassen? Ja
    (`besteht`), später gegründete sagt der Satz nicht (‚nicht geregelt‘).
    * @key p262/abs27/satz1 -/
def anpassungsPflicht262_27 (bestandAm1August2011 : Bool) : Ausgang := if bestandAm1August2011 then .besteht else .nichtGeregelt

/-- **§ 262 Abs 27 Satz 1:** Wurde die Anpassung bis zum 31. Dezember 2013 (ein Dienstag) vorgenommen?
    * @key p262/abs27/satz1 -/
def anpassungRechtzeitig262_27 (tag : Datum) : Bool := Datum.le tag ⟨2013, 12, 31⟩

/-- **§ 262 Abs 27 Satz 2 Halbsatz 1:** Müssen Vorstand und Aufsichtsrat der Hauptversammlung am Tag `hauptversammlung` eine Satzungsänderung vorschlagen?
    Wenn die Anpassungspflicht besteht, die Satzung noch nicht angepasst ist und die Versammlung ‚vor diesem Zeitpunkt‘ (31. Dezember 2013) stattfindet; am
    31. Dezember selbst `offen`.
    * @key p262/abs27/satz2 -/
def vorschlagspflicht262_27 (bestandAm1August2011 angepasst : Bool) (hauptversammlung : Datum) : Ausgang :=
  if !bestandAm1August2011 || angepasst then .nichtGeregelt
  else if Datum.lt hauptversammlung ⟨2013, 12, 31⟩ then .besteht
  else if Datum.lt ⟨2013, 12, 31⟩ hauptversammlung then .nichtGeregelt else .offen

/-- **§ 262 Abs 27 Satz 2 Halbsatz 2:** Gilt die Vorschlagspflicht sinngemäß für eine Hauptversammlung, die innerhalb eines Jahres nach dem Verlust der
    Börsennotierung (§ 10 Abs 3) stattfindet? Ja, bis zum Jahrestag; am Tag des Verlusts und davor `ausgeschlossen`, danach ‚nicht geregelt‘.
    * @key p262/abs27/satz2 -/
def vorschlagNachBoersenverlust262_27 (verlust hauptversammlung : Datum) : Ausgang :=
  if Datum.le hauptversammlung verlust then .ausgeschlossen
  else if Datum.le hauptversammlung (verlust.plusMonate 12) then .besteht else .nichtGeregelt

/-- **§ 262 Abs 29 Satz 1:** Können ausgegebene Inhaberaktien und Zwischenscheine nach § 67 für kraftlos erklärt werden? Wenn sie wegen der Novelle 2011 oder
    einer deshalb beschlossenen Satzungsänderung unzulässig geworden sind; sonst ‚nicht geregelt‘.
    * @key p262/abs29/satz1 -/
def kraftloserklaerung262_29 (unzulaessigGeworden wegenNovelle2011 : Bool) : Ausgang :=
  if unzulaessigGeworden && wegenNovelle2011 then .besteht else .nichtGeregelt

/-! ## Abs 36, 37, 38 und 48: Geschäftsjahre, Wahlen, Versammlungen -/

/-- **§ 262 Abs 36 Halbsatz 2:** Ist der zusätzliche Bericht nach § 92 Abs 4a Z 2 erster Satz zu erstellen? Erstmals über die Prüfung von Geschäftsjahren,
    die nach dem 16. Juni 2016 beginnen; davor `ausgeschlossen`.
    * @key p262/abs36 -/
def zusatzbericht262_36 (geschaeftsjahrsbeginn : Datum) : Ausgang :=
  if Datum.lt ⟨2016, 6, 16⟩ geschaeftsjahrsbeginn then .besteht else .ausgeschlossen

/-- **§ 262 Abs 37:** Sind §§ 96 Abs 1 bis 3 und 104 Abs 1 (2017) auf die Unterlagen eines Geschäftsjahrs anzuwenden? Erstmals für Geschäftsjahre, die nach
    dem 31. Dezember 2016 beginnen; davor `ausgeschlossen`.
    * @key p262/abs37 -/
def unterlagen262_37 (geschaeftsjahrsbeginn : Datum) : Ausgang :=
  if Datum.lt ⟨2016, 12, 31⟩ geschaeftsjahrsbeginn then .besteht else .ausgeschlossen

/-- **§ 262 Abs 38 Satz 2 und 3:** Ist das Mindestanteilsgebot der §§ 86 Abs 7 bis 9 (2017) zu beachten? Für Wahlen und Entsendungen nach dem 31. Dezember
    2017 `besteht`; bestehende Mandate bleiben unberührt. Beim Nachrücken eines vor dem 1. Jänner 2018 gewählten oder entsandten Ersatzmitglieds ist das
    Gebot zu beachten. Sonst `ausgeschlossen`.
    * @key p262/abs38/satz2
    * @key p262/abs38/satz3 -/
def anteilsgebot262_38 (wahlOderEntsendung : Datum) (nachrueckenErsatzmitglied : Bool) : Ausgang :=
  if Datum.lt ⟨2017, 12, 31⟩ wahlOderEntsendung then .besteht
  else if nachrueckenErsatzmitglied then .besteht else .ausgeschlossen

/-- **§ 262 Abs 48 Satz 2 und 3:** Ist § 86 Abs 6a, 7 und 8 (2026) auf eine Wahl oder Entsendung anzuwenden bzw das Mindestanteilsgebot beim Nachrücken zu
    beachten? Nach dem 31. Dezember 2026 `besteht`; bestehende Mandate bleiben unberührt. Für ein Nachrücken eines vor dem 1. Jänner 2027 gewählten
    oder entsandten Ersatzmitglieds `besteht`, ‚sofern‘ das Nachrücken nicht an das Ausscheiden eines bestimmten Mitglieds geknüpft ist; ist es geknüpft,
    greift die Regel nicht (‚nicht geregelt‘). Sonst `ausgeschlossen`.
    * @key p262/abs48/satz2
    * @key p262/abs48/satz3 -/
def anteilsgebot262_48 (wahlOderEntsendung : Datum) (nachrueckenErsatzmitglied anAusscheidenEinesBestimmtenGeknuepft : Bool) : Ausgang :=
  if Datum.lt ⟨2026, 12, 31⟩ wahlOderEntsendung then .besteht
  else if nachrueckenErsatzmitglied then (if anAusscheidenEinesBestimmtenGeknuepft then .nichtGeregelt else .besteht)
  else .ausgeschlossen

/-- **§ 262 Abs 49 Satz 1 Halbsatz 2:** Sind §§ 78f bis 78h auf eine Information anzuwenden? Wenn sie nach dem 9. Jänner 2030 zu veröffentlichen ist;
    sonst ‚nicht geregelt‘. Die Berechnung steht auch in `ZugangsportalVorstand` (dort `none`).
    * @key p262/abs49/satz1 -/
def esapInformation262 (zuVeroeffentlichen : Datum) : Ausgang :=
  if Datum.lt ⟨2030, 1, 9⟩ zuVeroeffentlichen then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- Jedes Inkrafttreten an beiden Grenztagen: am Tag selbst in Kraft, am Vortag nicht. -/
theorem inKraft262_grenztage :
    inKraft262 .abs1 ⟨1966, 1, 1⟩ = .besteht ∧ inKraft262 .abs1 ⟨1965, 12, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs5 ⟨2001, 5, 1⟩ = .besteht ∧ inKraft262 .abs5 ⟨2001, 4, 30⟩ = .ausgeschlossen ∧
    inKraft262 .abs7 ⟨2002, 1, 1⟩ = .besteht ∧ inKraft262 .abs7 ⟨2001, 12, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs8 ⟨2002, 8, 1⟩ = .besteht ∧ inKraft262 .abs8 ⟨2002, 7, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs9 ⟨2004, 10, 8⟩ = .besteht ∧ inKraft262 .abs9 ⟨2004, 10, 7⟩ = .ausgeschlossen := by decide

/-- Jedes Inkrafttreten an beiden Grenztagen: am Tag selbst in Kraft, am Vortag nicht. (Fortsetzung 2) -/
theorem inKraft262_grenztage_2 :
    inKraft262 .abs10 ⟨2006, 1, 1⟩ = .besteht ∧ inKraft262 .abs10 ⟨2005, 12, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs11 ⟨2007, 1, 1⟩ = .besteht ∧ inKraft262 .abs11 ⟨2006, 12, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs12 ⟨2006, 7, 1⟩ = .besteht ∧ inKraft262 .abs12 ⟨2006, 6, 30⟩ = .ausgeschlossen ∧
    inKraft262 .abs13 ⟨2007, 12, 15⟩ = .besteht ∧ inKraft262 .abs13 ⟨2007, 12, 14⟩ = .ausgeschlossen ∧
    inKraft262 .abs14 ⟨2008, 6, 1⟩ = .besteht ∧ inKraft262 .abs14 ⟨2008, 5, 31⟩ = .ausgeschlossen := by decide

/-- Jedes Inkrafttreten an beiden Grenztagen: am Tag selbst in Kraft, am Vortag nicht. (Fortsetzung 3) -/
theorem inKraft262_grenztage_3 :
    inKraft262 .abs15 ⟨2009, 8, 1⟩ = .besteht ∧ inKraft262 .abs15 ⟨2009, 7, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs21 ⟨2010, 8, 1⟩ = .besteht ∧ inKraft262 .abs21 ⟨2010, 7, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs23Satz1 ⟨2011, 8, 1⟩ = .besteht ∧ inKraft262 .abs23Satz1 ⟨2011, 7, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs23Satz2 ⟨2014, 1, 1⟩ = .besteht ∧ inKraft262 .abs23Satz2 ⟨2013, 12, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs31 ⟨2012, 7, 1⟩ = .besteht ∧ inKraft262 .abs31 ⟨2012, 6, 30⟩ = .ausgeschlossen := by decide

/-- Jedes Inkrafttreten an beiden Grenztagen: am Tag selbst in Kraft, am Vortag nicht. (Fortsetzung 4) -/
theorem inKraft262_grenztage_4 :
    inKraft262 .abs32 ⟨2014, 10, 1⟩ = .besteht ∧ inKraft262 .abs32 ⟨2014, 9, 30⟩ = .ausgeschlossen ∧
    inKraft262 .abs34 ⟨2015, 7, 20⟩ = .besteht ∧ inKraft262 .abs34 ⟨2015, 7, 19⟩ = .ausgeschlossen ∧
    inKraft262 .abs35 ⟨2016, 1, 1⟩ = .besteht ∧ inKraft262 .abs35 ⟨2015, 12, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs36 ⟨2016, 6, 17⟩ = .besteht ∧ inKraft262 .abs36 ⟨2016, 6, 16⟩ = .ausgeschlossen ∧
    inKraft262 .abs37 ⟨2016, 12, 6⟩ = .besteht ∧ inKraft262 .abs37 ⟨2016, 12, 5⟩ = .ausgeschlossen := by decide

/-- Jedes Inkrafttreten an beiden Grenztagen: am Tag selbst in Kraft, am Vortag nicht. (Fortsetzung 5) -/
theorem inKraft262_grenztage_5 :
    inKraft262 .abs38Satz1 ⟨2018, 1, 1⟩ = .besteht ∧ inKraft262 .abs38Satz1 ⟨2017, 12, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs38Satz4 ⟨2018, 1, 1⟩ = .besteht ∧ inKraft262 .abs38Satz4 ⟨2017, 12, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs39 ⟨2018, 1, 3⟩ = .besteht ∧ inKraft262 .abs39 ⟨2018, 1, 2⟩ = .ausgeschlossen ∧
    inKraft262 .abs40 ⟨2019, 1, 1⟩ = .besteht ∧ inKraft262 .abs40 ⟨2018, 12, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs41 ⟨2019, 6, 10⟩ = .besteht ∧ inKraft262 .abs41 ⟨2019, 6, 9⟩ = .ausgeschlossen := by decide

/-- Jedes Inkrafttreten an beiden Grenztagen: am Tag selbst in Kraft, am Vortag nicht. (Fortsetzung 6) -/
theorem inKraft262_grenztage_6 :
    inKraft262 .abs42 ⟨2019, 8, 1⟩ = .besteht ∧ inKraft262 .abs42 ⟨2019, 7, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs43 ⟨2021, 7, 1⟩ = .besteht ∧ inKraft262 .abs43 ⟨2021, 6, 30⟩ = .ausgeschlossen ∧
    inKraft262 .abs44 ⟨2022, 12, 1⟩ = .besteht ∧ inKraft262 .abs44 ⟨2022, 11, 30⟩ = .ausgeschlossen ∧
    inKraft262 .abs45 ⟨2023, 8, 1⟩ = .besteht ∧ inKraft262 .abs45 ⟨2023, 7, 31⟩ = .ausgeschlossen ∧
    inKraft262 .abs46 ⟨2024, 1, 1⟩ = .besteht ∧ inKraft262 .abs46 ⟨2023, 12, 31⟩ = .ausgeschlossen := by decide

/-- Jedes Inkrafttreten an beiden Grenztagen: am Tag selbst in Kraft, am Vortag nicht. (Fortsetzung 7) -/
theorem inKraft262_grenztage_7 :
    inKraft262 .abs47 ⟨2026, 2, 19⟩ = .besteht ∧ inKraft262 .abs47 ⟨2026, 2, 18⟩ = .ausgeschlossen ∧
    inKraft262 .abs48 ⟨2026, 6, 30⟩ = .besteht ∧ inKraft262 .abs48 ⟨2026, 6, 29⟩ = .ausgeschlossen ∧
    inKraft262 .abs49 ⟨2026, 7, 30⟩ = .besteht ∧ inKraft262 .abs49 ⟨2026, 7, 29⟩ = .ausgeschlossen := by decide

/-- Jede Aufhebung an beiden Grenztagen. -/
theorem nochInKraft262_grenztage :
    nochInKraft262 .p3alt ⟨2006, 12, 31⟩ = .besteht ∧ nochInKraft262 .p3alt ⟨2007, 1, 1⟩ = .ausgeschlossen ∧
    nochInKraft262 .abs15Satz2 ⟨2009, 7, 31⟩ = .besteht ∧ nochInKraft262 .abs15Satz2 ⟨2009, 8, 1⟩ = .ausgeschlossen ∧
    nochInKraft262 .abs23Satz3 ⟨2011, 7, 31⟩ = .besteht ∧ nochInKraft262 .abs23Satz3 ⟨2011, 8, 1⟩ = .ausgeschlossen ∧
    nochInKraft262 .abs23Satz4 ⟨2013, 12, 31⟩ = .besteht ∧ nochInKraft262 .abs23Satz4 ⟨2014, 1, 1⟩ = .ausgeschlossen ∧
    nochInKraft262 .p255 ⟨2015, 12, 31⟩ = .besteht ∧ nochInKraft262 .p255 ⟨2016, 1, 1⟩ = .ausgeschlossen := by decide

/-- Jede Aufhebung an beiden Grenztagen. (Fortsetzung 2) -/
theorem nochInKraft262_grenztage_2 :
    nochInKraft262 .abs30 ⟨2018, 12, 31⟩ = .besteht ∧ nochInKraft262 .abs30 ⟨2019, 1, 1⟩ = .ausgeschlossen ∧
    nochInKraft262 .p77 ⟨2019, 6, 9⟩ = .besteht ∧ nochInKraft262 .p77 ⟨2019, 6, 10⟩ = .ausgeschlossen ∧
    nochInKraft262 .p62Abs4alt ⟨2021, 6, 30⟩ = .besteht ∧ nochInKraft262 .p62Abs4alt ⟨2021, 7, 1⟩ = .ausgeschlossen ∧
    nochInKraft262 .p78eAbs3 ⟨2030, 1, 9⟩ = .besteht ∧ nochInKraft262 .p78eAbs3 ⟨2030, 1, 10⟩ = .ausgeschlossen := by decide

/-- Abs 2: Anpassung nur bei Widerspruch; Frist am 31. Dezember 1966 (ein Samstag) und die freien Tage danach; Mehrheit beim vertretenen Kapital. -/
theorem abs2_262_grenzen :
    anpassungNoetig262 true = .besteht ∧ anpassungNoetig262 false = .nichtGeregelt ∧
    einreichungRechtzeitig262 ⟨1966, 12, 31⟩ = .ja ∧ einreichungRechtzeitig262 ⟨1967, 1, 1⟩ = .offen ∧
    einreichungRechtzeitig262 ⟨1967, 1, 2⟩ = .offen ∧ einreichungRechtzeitig262 ⟨1967, 1, 3⟩ = .nein ∧
    anpassungsbeschlussMehrheit262 51 100 = true ∧ anpassungsbeschlussMehrheit262 50 100 = false ∧ anpassungsbeschlussMehrheit262 0 0 = false := by
  decide

/-- Abs 6, 7, 10 und 46: beide Grenztage. -/
theorem stichtage_262_grenzen :
    paragraf92_262_10 ⟨2006, 1, 3⟩ (some ⟨2006, 1, 2⟩) = some .abs4a2005 ∧
    optionen262_6 true ⟨2001, 12, 31⟩ = .nichtGeregelt ∧ optionen262_6 true ⟨2002, 1, 1⟩ = .besteht ∧ optionen262_6 false ⟨2002, 1, 1⟩ = .nichtGeregelt ∧
    gruendungspruefung262_7 ⟨2002, 12, 31⟩ = .nichtGeregelt ∧ gruendungspruefung262_7 ⟨2003, 1, 1⟩ = .besteht ∧
    paragraf86_262_10 ⟨2005, 12, 31⟩ = .ausgeschlossen ∧ paragraf86_262_10 ⟨2006, 1, 1⟩ = .offen ∧ paragraf86_262_10 ⟨2006, 1, 2⟩ = .besteht ∧
    paragraf90_262_10 true = .ausgeschlossen ∧ paragraf90_262_10 false = .nichtGeregelt ∧
    paragraf92_262_10 ⟨2005, 12, 31⟩ none = none ∧ paragraf92_262_10 ⟨2006, 1, 1⟩ none = some .abs4Bisher ∧
    paragraf92_262_10 ⟨2007, 1, 1⟩ (some ⟨2006, 1, 1⟩) = some .abs4Bisher ∧
    paragraf92_262_10 ⟨2006, 5, 9⟩ (some ⟨2006, 5, 10⟩) = some .abs4Bisher ∧
    paragraf92_262_10 ⟨2006, 5, 10⟩ (some ⟨2006, 5, 10⟩) = some .offen ∧
    paragraf92_262_10 ⟨2006, 5, 11⟩ (some ⟨2006, 5, 10⟩) = some .abs4a2005 ∧
    konzernabschluss262_10 ⟨2005, 12, 31⟩ = .nichtGeregelt ∧ konzernabschluss262_10 ⟨2006, 1, 1⟩ = .besteht ∧
    verurteilung262_46 ⟨2023, 12, 31⟩ = .nichtGeregelt ∧ verurteilung262_46 ⟨2024, 1, 1⟩ = .besteht := by decide

/-- § 3 über die Jahre und die Verweise auf § 130. -/
theorem abs11_15_262_grenzen :
    paragraf3Stand262 ⟨2006, 12, 31⟩ = .bisEnde2006 ∧ paragraf3Stand262 ⟨2007, 1, 1⟩ = .ausserKraft ∧
    paragraf3Stand262 ⟨2009, 7, 31⟩ = .ausserKraft ∧ paragraf3Stand262 ⟨2009, 8, 1⟩ = .seitAugust2009 ∧
    verweisAuf130_262 ⟨2009, 8, 1⟩ true true = .besteht ∧ verweisAuf130_262 ⟨2009, 7, 31⟩ true true = .nichtGeregelt ∧
    verweisAuf130_262 ⟨2009, 8, 1⟩ false true = .nichtGeregelt ∧ verweisAuf130_262 ⟨2009, 8, 1⟩ true false = .nichtGeregelt := by decide

/-- Abs 18: anmelden ja, wirksam vor dem 1. August 2009 nie. -/
theorem abs18_262_grenzen :
    vorabAnmeldung262_18 true = .besteht ∧ vorabAnmeldung262_18 false = .nichtGeregelt ∧
    wirksamVorInkrafttreten262_18 true ⟨2009, 7, 31⟩ = .ausgeschlossen ∧ wirksamVorInkrafttreten262_18 true ⟨2009, 8, 1⟩ = .nichtGeregelt ∧
    wirksamVorInkrafttreten262_18 false ⟨2009, 7, 31⟩ = .nichtGeregelt := by decide

/-- Abs 19, 20 und 24 Satz 2: befristete Erlaubnisse an beiden Grenztagen; Geltung der Festlegung bis zur nächsten Einberufung. -/
theorem befristet_262_grenzen :
    telefax262_19 ⟨2016, 12, 31⟩ = .besteht ∧ telefax262_19 ⟨2017, 1, 1⟩ = .nichtGeregelt ∧
    andererWeg262_20 ⟨2013, 12, 31⟩ true true = .besteht ∧ andererWeg262_20 ⟨2014, 1, 1⟩ true true = .nichtGeregelt ∧
    andererWeg262_20 ⟨2013, 12, 31⟩ true false = .ausgeschlossen ∧ andererWeg262_20 ⟨2013, 12, 31⟩ false true = .nichtGeregelt ∧
    festlegungGilt262 ⟨2012, 3, 1⟩ (some ⟨2013, 4, 2⟩) true ⟨2012, 2, 29⟩ = .ausgeschlossen ∧
    festlegungGilt262 ⟨2012, 3, 1⟩ (some ⟨2013, 4, 2⟩) true ⟨2012, 3, 1⟩ = .besteht ∧
    festlegungGilt262 ⟨2012, 3, 1⟩ (some ⟨2013, 4, 2⟩) true ⟨2013, 4, 1⟩ = .besteht ∧
    festlegungGilt262 ⟨2012, 3, 1⟩ (some ⟨2013, 4, 2⟩) true ⟨2013, 4, 2⟩ = .offen ∧
    festlegungGilt262 ⟨2012, 3, 1⟩ (some ⟨2013, 4, 2⟩) true ⟨2013, 4, 3⟩ = .ausgeschlossen ∧
    festlegungGilt262 ⟨2012, 3, 1⟩ none true ⟨2026, 1, 1⟩ = .besteht ∧
    festlegungGilt262 ⟨2012, 3, 1⟩ none false ⟨2012, 3, 2⟩ = .ausgeschlossen ∧
    internetseiteOhneEintragung262 true ⟨2012, 7, 31⟩ = .besteht ∧ internetseiteOhneEintragung262 true ⟨2012, 8, 1⟩ = .nichtGeregelt ∧
    internetseiteOhneEintragung262 false ⟨2012, 7, 31⟩ = .nichtGeregelt := by decide

/-- Abs 21 und 24 Satz 1: Insolvenz, Antrag, Gutachten, Hauptversammlung und Verschmelzung je an ihrem eigenen Tag. -/
theorem abs21_24_262_grenzen :
    paragraf215_262 ⟨2010, 6, 30⟩ = .nichtGeregelt ∧ paragraf215_262 ⟨2010, 7, 1⟩ = .besteht ∧
    paragraf225mAntrag262 ⟨2010, 7, 31⟩ = .nichtGeregelt ∧ paragraf225mAntrag262 ⟨2010, 8, 1⟩ = .besteht ∧
    paragraf225mGutachten262 ⟨2010, 7, 31⟩ = .nichtGeregelt ∧ paragraf225mGutachten262 ⟨2010, 8, 1⟩ = .besteht ∧
    altesRechtHV262_24 ⟨2011, 7, 31⟩ = .besteht ∧ altesRechtHV262_24 ⟨2011, 8, 1⟩ = .nichtGeregelt ∧
    altesRechtVerschmelzung262_24 (some ⟨2011, 7, 31⟩) none = .besteht ∧ altesRechtVerschmelzung262_24 none (some ⟨2011, 7, 31⟩) = .besteht ∧
    altesRechtVerschmelzung262_24 (some ⟨2011, 8, 1⟩) none = .nichtGeregelt ∧ altesRechtVerschmelzung262_24 none none = .nichtGeregelt := by decide

/-- Abs 13 und 14: Beschlusstag, Klauseln bis 2008, Geschäftsjahr und Bestellung. -/
theorem abs13_14_262_grenzen :
    vertrag262_14 ⟨2008, 5, 31⟩ = .nichtGeregelt ∧ vertrag262_14 ⟨2008, 6, 1⟩ = .besteht ∧
    geschaeft262_41 ⟨2019, 7, 31⟩ = .nichtGeregelt ∧ geschaeft262_41 ⟨2019, 8, 1⟩ = .besteht ∧
    beschlussNach2007_262 ⟨2007, 12, 15⟩ = .nichtGeregelt ∧ beschlussNach2007_262 ⟨2007, 12, 16⟩ = .besteht ∧
    barabfindungsklausel262 true ⟨2008, 12, 31⟩ = .besteht ∧ barabfindungsklausel262 true ⟨2009, 1, 1⟩ = .nichtGeregelt ∧
    barabfindungsklausel262 false ⟨2008, 12, 31⟩ = .nichtGeregelt ∧
    paragraf92Abs4a262_14 ⟨2008, 12, 31⟩ ⟨2008, 6, 1⟩ = some false ∧ paragraf92Abs4a262_14 ⟨2009, 1, 1⟩ ⟨2009, 1, 1⟩ = some true ∧
    paragraf92Abs4a262_14 ⟨2009, 1, 1⟩ ⟨2008, 5, 31⟩ = none ∧
    geschaeftsjahr262_14 ⟨2008, 12, 31⟩ = .nichtGeregelt ∧ geschaeftsjahr262_14 ⟨2009, 1, 1⟩ = .besteht ∧
    bestellung262_14 ⟨2008, 5, 31⟩ = .nichtGeregelt ∧ bestellung262_14 ⟨2008, 6, 1⟩ = .besteht := by decide

/-- Abs 25 bis 29: alle drei Grenztage der Inhaber-Übergangsregel, Aktienbuch (1. Jänner 2013 ein Feiertag), Anpassung, Vorschlag, Börsenverlust. -/
theorem inhaberaktien_262_grenzen :
    inhaberaktienUebergang262 ⟨2011, 7, 31⟩ ⟨2011, 12, 30⟩ ⟨2013, 12, 31⟩ = .besteht ∧
    inhaberaktienUebergang262 ⟨2011, 8, 1⟩ ⟨2011, 12, 30⟩ ⟨2013, 12, 31⟩ = .nichtGeregelt ∧
    inhaberaktienUebergang262 ⟨2011, 7, 31⟩ ⟨2011, 12, 31⟩ ⟨2013, 12, 31⟩ = .nichtGeregelt ∧
    inhaberaktienUebergang262 ⟨2011, 7, 31⟩ ⟨2011, 12, 30⟩ ⟨2014, 1, 1⟩ = .nichtGeregelt ∧
    aktienbuchAngaben262_26 ⟨2013, 1, 1⟩ = .ja ∧ aktienbuchAngaben262_26 ⟨2013, 1, 2⟩ = .offen ∧ aktienbuchAngaben262_26 ⟨2013, 1, 3⟩ = .nein ∧
    anpassungsPflicht262_27 true = .besteht ∧ anpassungsPflicht262_27 false = .nichtGeregelt ∧
    anpassungRechtzeitig262_27 ⟨2013, 12, 31⟩ = true ∧ anpassungRechtzeitig262_27 ⟨2014, 1, 1⟩ = false ∧
    vorschlagspflicht262_27 true false ⟨2013, 12, 30⟩ = .besteht ∧ vorschlagspflicht262_27 true false ⟨2013, 12, 31⟩ = .offen ∧
    vorschlagspflicht262_27 true false ⟨2014, 1, 1⟩ = .nichtGeregelt ∧ vorschlagspflicht262_27 true true ⟨2013, 1, 1⟩ = .nichtGeregelt ∧
    vorschlagspflicht262_27 false false ⟨2013, 1, 1⟩ = .nichtGeregelt ∧
    vorschlagNachBoersenverlust262_27 ⟨2012, 5, 10⟩ ⟨2012, 5, 10⟩ = .ausgeschlossen ∧
    vorschlagNachBoersenverlust262_27 ⟨2012, 5, 10⟩ ⟨2013, 5, 10⟩ = .besteht ∧
    vorschlagNachBoersenverlust262_27 ⟨2012, 5, 10⟩ ⟨2013, 5, 11⟩ = .nichtGeregelt ∧
    kraftloserklaerung262_29 true true = .besteht ∧ kraftloserklaerung262_29 true false = .nichtGeregelt ∧
    kraftloserklaerung262_29 false true = .nichtGeregelt := by decide

/-- Abs 36, 37, 38, 48 und 49: erstmalige Anwendung je Geschäftsjahr, Wahl und Versammlung; die Ausnahme des Nachrückens. -/
theorem abs36_49_262_grenzen :
    zusatzbericht262_36 ⟨2016, 6, 16⟩ = .ausgeschlossen ∧ zusatzbericht262_36 ⟨2016, 6, 17⟩ = .besteht ∧
    unterlagen262_37 ⟨2016, 12, 31⟩ = .ausgeschlossen ∧ unterlagen262_37 ⟨2017, 1, 1⟩ = .besteht ∧
    anteilsgebot262_38 ⟨2017, 12, 31⟩ false = .ausgeschlossen ∧ anteilsgebot262_38 ⟨2018, 1, 1⟩ false = .besteht ∧
    anteilsgebot262_38 ⟨2017, 12, 31⟩ true = .besteht ∧
    anteilsgebot262_48 ⟨2026, 12, 31⟩ false false = .ausgeschlossen ∧ anteilsgebot262_48 ⟨2027, 1, 1⟩ false false = .besteht ∧
    anteilsgebot262_48 ⟨2026, 12, 31⟩ true false = .besteht ∧ anteilsgebot262_48 ⟨2026, 12, 31⟩ true true = .nichtGeregelt ∧
    anteilsgebot262_48 ⟨2027, 1, 1⟩ true true = .besteht ∧
    esapInformation262 ⟨2030, 1, 9⟩ = .nichtGeregelt ∧ esapInformation262 ⟨2030, 1, 10⟩ = .besteht := by decide

end AustrianLawLean.AktG.Inkrafttreten262
