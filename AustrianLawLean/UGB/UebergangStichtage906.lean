import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergangsbestimmungen: Inkrafttreten und erstmalige Anwendung (§ 906 UGB)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 906 (`NOR40283047`; neu gegenüber `NOR40279624` ist
Abs 58 zum Buchführungsgrenzen-Anpassungsgesetz).

§ 906 sammelt in 58 Absätzen, wann welche Fassung in Kraft trat, außer Kraft trat und ab welchem Geschäftsjahr oder Ereignis sie anzuwenden ist. **Was heute noch wirkt:** die Gewinn- und Kontenregeln für vor 2015 errichtete Gesellschaften (Abs 27), das weiter geltende Recht für alte Verträge, Herstellungsvorgänge und Firmenwerte (Abs 25, 30, 35) und die Aufbewahrungs- und Übermittlungsregeln ab 2026 und 2028 (Abs 57). Die Zeilen zu Geschäftsjahren ab 1999 dienen vor allem dem Nachschlagen für alte Jahre. Er gilt selbst seit 30. Juli 2026 in der zitierten Fassung. ‚Bestimmungen‘ sind in der Datentabelle `tabelle` mit Absatz, Satz, Art (in Kraft, außer Kraft, anzuwenden), Anknüpfung, Tag und Gegenstand erfasst; `neufassungAnwendbar` beantwortet die Frage für einen Fall, `bisherigesRechtAnwendbar` die nach dem weiter geltenden alten Recht, `aufgehobenNochInGeltung` die nach einer aufgehobenen Bestimmung. Die nur noch für längst vergangene Geschäftsjahre bedeutsamen Sätze werden nicht gerechnet.

**Lesarten.** ‚In Kraft‘ heißt nicht ‚anzuwenden‘: Gibt es eine Zeile zur erstmaligen Anwendung, geht sie vor. ‚Geschäftsjahre, die nach dem 31. Dezember … beginnen‘ erfasst den Beginn am Folgetag, nicht am 31. Dezember selbst. Fehlt der maßgebende Tag, gibt es keine Antwort.

Zitate:
* **§ 906 UGB:**
  * § 906 Abs 1: „§ 17 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 158/1998 tritt mit 1. Jänner 1999 in Kraft.“
  * § 906 Abs 2: „Die durch das Bundesgesetz BGBl. I Nr. 61/2000 geänderten Schwellenwerte des § 221 Abs. 1 und 2 und des § 246 Abs. 1 sind erstmals auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 1999 beginnen.“
  * § 906 Abs 3: „Die §§ 10, 15 Abs. 2, 32 Abs. 1, 162 und 283 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2000 treten mit 1. Jänner 2002 in Kraft.“
  * § 906 Abs 4 Satz 1: „§ 223 Abs. 2 sowie § 277 Abs. 3, 4, 7 und 8 in der Fassung des Bundesgesetzes BGBl. I Nr. 41/2001 treten mit 1. Mai 2001 in Kraft.“
  * § 906 Abs 4 Satz 2: „Werden Einreichungen gemäß §§ 277 bis 281 für Geschäftsjahre, die spätestens am 31. Dezember 2002 enden, im Weg des elektronischen Rechtsverkehrs vorgenommen, so verlängert sich die Frist des § 277 Abs. 1 auf zwölf Monate.“
  * § 906 Abs 5: „§ 239 Abs. 1 Z 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 42/2001 tritt am 1. Mai 2001 in Kraft und ist auf danach endende Geschäftsjahre anzuwenden.“
  * § 906 Abs 6 Satz 1: „§ 271 Abs. 2 Z 9 und Abs. 4 Z 2 sowie § 275 Abs. 1 und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2001 treten am 1. Jänner 2002 in Kraft.“
  * § 906 Abs 6 Satz 2: „§ 271 Abs. 2 Z 9 und Abs. 4 Z 2 ist auf Prüfungen von Geschäftsjahren anzuwenden, die nach dem 31. Dezember 2005 beginnen und § 275 Abs. 1 und Abs. 2 auf Prüfungen von Geschäftsjahren, die nach dem 31. Dezember 2001 beginnen.“
  * § 906 Abs 6 Satz 3: „Auf die Prüfung von Geschäftsjahren, die nicht erst nach dem 31. Dezember 2005 beginnen, ist § 275 Abs. 2 mit der Maßgabe anzuwenden, dass im vierten Satz der Betrag von zwei Millionen Euro durch den Betrag von einer Million Euro zu ersetzen ist.“
  * § 906 Abs 6 Satz 4: „Sofern in den Bestimmungen über andere Prüfungen auf § 275 verwiesen wird, ist § 275 Abs. 1 und 2 in der Fassung des BGBl. I Nr. 97/2001 anzuwenden, wenn der Prüfungsbericht nach dem 31. Dezember 2002 erstattet wird; für Berichte, die bis zum 31. Dezember 2006 erstattet werden, gilt dies mit der Maßgabe, dass im vierten Satz des Abs. 2 der Betrag von zwei Millionen Euro durch den Betrag von einer Million Euro zu ersetzen ist.“
  * § 906 Abs 7: „§ 352 und die Aufhebung des § 353 in der Fassung des Bundesgesetzes BGBl. I Nr. 118/2002 treten mit 1. August 2002 in Kraft.“
  * § 906 Abs 8 Satz 1: „Rückstellungen im Sinne von § 198 Abs. 8 Z 4 lit. d für Verpflichtungen zur Rücknahme und Verwertungen von Altfahrzeugen gemäß § 5 der auf Grund von § 14 Abs. 1 des Abfallwirtschaftsgesetzes 2002, BGBl. I Nr. 102/2002, erlassenen Altfahrzeugeverordnung vom 6. November 2002, BGBl. II Nr. 407/2002, sind erstmals im Jahresabschluss für das nach dem 5. November 2002 endende Geschäftsjahr zu bilden.“
  * § 906 Abs 8 Satz 2: „Soweit sich diese Verpflichtungen auf Fahrzeuge beziehen, die vor dem 1. Juli 2002 in Verkehr gebracht wurden, darf der Unterschiedsbetrag zwischen der nach § 198 Abs. 8 Z 4 lit. d anzusetzenden Rückstellung und dem Betrag, der sich bei Ansammlung der Rückstellung in gleichmäßig bemessenen Jahresraten ergibt, als gesonderter Aktivposten, der in der Bilanz unter der Bezeichnung … Abgrenzungsposten gemäß § 906 Abs. 8 HGB … vor dem Anlagevermögen auszuweisen ist, in die Bilanz aufgenommen werden.“
  * § 906 Abs 8 Satz 3: „Dabei ist ein Ansammlungszeitraum zugrundezulegen, der mit dem nach dem 5. November 2002 endenden Geschäftsjahr beginnt und mit dem letzten vor dem 1. Jänner 2007 endenden Geschäftsjahr endet.“
  * § 906 Abs 8 Satz 4: „Durch den Ansatz des Aktivpostens darf der ausschüttbare Gewinn nicht erhöht werden.“
  * § 906 Abs 9 Satz 1: „§ 454 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2003 ist auf Investitionen anzuwenden, zu denen der gebundene Unternehmer zur Durchführung des Vertriebsbindungsvertrags nach In-Kraft-Treten dieser Bestimmung verpflichtet wird.“
  * § 906 Abs 9 Satz 2: „Bereits bestehende Ansprüche bleiben unberührt.“
  * § 906 Abs 10: „Die §§ 237a, 242 Abs. 2, 243 Abs. 2 Z 5, 266 Z 9 und 10, 267 Abs. 2 Z 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 118/2003 treten am 1. Jänner 2004 in Kraft und sind auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2003 beginnen.“
  * § 906 Abs 11 Satz 1: „Die §§ 221 Abs. 1 bis 3 und 7, 228 Abs. 3, 243, 245 Abs. 5, 245a, 246 Abs. 1 und 3, 247 Abs. 1, 250 Abs. 1, 265 Abs. 2 Z 1, 267 und 274 in der Fassung des Bundesgesetzes BGBl. I Nr. 161/2004 treten mit 1. Jänner 2005 in Kraft.“
  * § 906 Abs 11 Satz 2: „Sie sind für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2004 beginnen.“
  * § 906 Abs 11 Satz 3: „Für den Eintritt der Rechtsfolgen der §§ 221 Abs. 1 und 2, sowie 246 Abs. 1 sind die geänderten Größenmerkmale auch für Beobachtungszeiträume nach §§ 221 Abs. 4 und 246 Abs. 2 anzuwenden, die vor diesem Zeitpunkt liegen.“
  * § 906 Abs 11 Satz 4: „Die §§ 248 und 260 Abs. 3 treten mit 1. Jänner 2005 außer Kraft.“
  * § 906 Abs 12 Satz 1: „Art. 4 der Verordnung (EG) Nr. 1606/2002 betreffend die Anwendung internationaler Rechnungslegungsstandards, Abl. Nr. L 243 vom 11.9.2002 S.1, muss von Unternehmen, von denen lediglich Schuldtitel zum Handel an einem geregelten Markt im Sinne des § 1 Abs. 2 BörseG zugelassen sind, erst für Geschäftsjahre angewendet werden, die nach dem 31. Dezember 2006 beginnen.“
  * § 906 Abs 12 Satz 2: „Dasselbe gilt für Unternehmen, deren Wertpapiere zum öffentlichen Handel in einem Nichtmitgliedstaat der EU zugelassen sind und die zu diesem Zweck seit einem Geschäftsjahr, das vor dem 11. September 2002 begonnen hat, international anerkannte Rechnungslegungsstandards anwenden.“
  * § 906 Abs 12 Satz 3: „In diesen Fällen ist § 245a HGB in der Fassung des Bundesgesetzes BGBl. I Nr. 49/1999 weiterhin anwendbar.“
  * § 906 Abs 12 Satz 4: „In dieser Fassung ist § 245a auch auf nicht zu einem Konzernabschluss nach international anerkannten Rechnungslegungsgrundsätzen verpflichtete Mutterunternehmen bis zu Geschäftsjahren, die nach dem 31. Dezember 2006 beginnen, weiterhin anwendbar.“
  * § 906 Abs 13 Satz 1: „§ 268 Abs. 1, § 270 Abs. 1, 3 und 5, § 271, § 271a und § 275 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 59/2005 treten mit 1. Jänner 2006 in Kraft und sind auf die Bestellung zur Prüfung und auf die Prüfung von Geschäftsjahren anzuwenden, die nach dem 31. Dezember 2005 beginnen.“
  * § 906 Abs 13 Satz 2: „Sofern in Bestimmungen über andere Prüfungen auf § 275 verwiesen wird, ist § 275 in der Fassung des BGBl. I Nr. 59/2005 anzuwenden, wenn der Prüfungsbericht nach dem 31. Dezember 2005 erstattet wird.“
  * § 906 Abs 13 Satz 3: „§ 271 Abs. 2 Z 3 ist in Fällen, in denen ein Gesellschafter weniger als 20 von Hundert der Stimmrechte an einer Prüfungsgesellschaft besitzt, erst auf die Bestellung zur Prüfung von Geschäftsjahren anzuwenden, die nach dem 31. Dezember 2007 beginnen.“
  * § 906 Abs 14 Satz 1: „Die §§ 1 bis 24, 28 bis 40, 48 bis 58, 105 bis 180, … 185 bis 195, 198, 205, 207, 211 bis 215, 221, 225, 228, 229, 237, 241, 244, 265, 266, 268, 273, 283, 343 bis 349, 351 bis 357, 363 bis 365, 367 bis 374, 376 bis 379, 381, 383 bis 405, 407 bis 414, 416 bis 439, 440 bis 450, 486a, 739a und 793 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, treten mit 1. Jänner 2007 in Kraft.“
  * § 906 Abs 14 Satz 2: „Die §§ 25 bis 27, 32a, … 358 bis 362, 366, 375, 380, 382, 406, 415, 451 bis 453, 489 bis 510 und 679 bis 699 treten mit Ablauf des 31. Dezember 2006 außer Kraft.“
  * § 906 Abs 14 Satz 3: „Soweit im folgenden nichts anderes bestimmt ist, sind auf Sachverhalte, die sich vor diesem Zeitpunkt ereignet haben, die bisher geltenden Bestimmungen weiter anzuwenden.“
  * § 906 Abs 14 Satz 4: „Die §§ 270 Abs. 3, 271a Abs. 1 und 275 Abs. 2 in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, treten mit 1. Jänner 2006 in Kraft.“
  * § 906 Abs 15: „§ 243a und § 267 Abs. 3a treten mit 20. Mai 2006 in Kraft und sind auf Jahresabschlüsse (Konzernabschlüsse) für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2005 beginnen.“
  * § 906 Abs 16 Satz 1: „§ 32 und § 189 Abs. 1 Z 2 und Abs. 2 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 103/2006 treten am 1. Jänner 2007 in Kraft.“
  * § 906 Abs 16 Satz 2: „§§ 277, 281 und 283 in der Fassung des Bundesgesetzes BGBl. I Nr. 103/2006 treten am 1. Juli 2006 in Kraft; § 277 Abs. 6 erster bis dritter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 103/2006 gilt erstmals für Einreichungen für Geschäftsjahre, die am 31. Dezember 2007 enden.“
  * § 906 Abs 17: „§§ 221, 243a, 245, 246, 267 und 906 Abs. 12 in der Fassung des Bundesgesetzes BGBl. I Nr. 72/2007 treten am 15. Dezember 2007 in Kraft.“
  * § 906 Abs 18 Satz 1: „Die §§ 38, 221, 222, 237, 242, 243a, 243b, 245a, 246, 266, 267, 268, 269, 269a, 270, 271, 271a, 271b, 271c, 273, 274, 275, 277 und 451 in der Fassung des Bundesgesetzes BGBl. I Nr. 70/2008 treten mit 1. Juni 2008 in Kraft.“
  * § 906 Abs 18 Satz 2: „§ 38 Abs. 5a ist auf Unternehmensübergänge aufgrund eines nach dem 31. Mai 2008 vereinbarten oder beendeten Pacht-, Leih-, Fruchtnießungsvertrags und Vertrags über das Recht des Gebrauchs anzuwenden.“
  * § 906 Abs 18 Satz 3: „Auf davor aufgrund des Abschlusses oder der Beendigung eines Pacht-, Leih-, Fruchtnießungsvertrags und Vertrags über das Recht des Gebrauchs erfolgte Unternehmensübergänge sind die bisher geltenden Bestimmungen weiter anzuwenden.“
  * § 906 Abs 18 Satz 4: „§§ 221 Abs. 1 und 2 sowie 246 Abs. 1 sind auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2007 beginnen.“
  * § 906 Abs 18 Satz 5: „Für den Eintritt der Rechtsfolgen der §§ 221 Abs. 1 und 2, sowie 246 Abs. 1 sind die geänderten Größenmerkmale auch für Beobachtungszeiträume nach §§ 221 Abs. 4 und 246 Abs. 2 anzuwenden, die vor diesem Zeitpunkt liegen.“
  * § 906 Abs 18 Satz 6: „Die §§ 222, 237, 242, 243a, 243b, 245a, 266, 267 und 277 sind auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2008 beginnen.“
  * § 906 Abs 18 Satz 7: „Die §§ 268, 269, 269a, 270, 271, 271a, 271b, 273, 274 und 275 sind auf die Bestellung zur Prüfung und auf die Prüfung von Geschäftsjahren anzuwenden, die nach dem 31. Dezember 2008 beginnen; § 271 Abs. 2 Z 3 und Abs. 4 letzter Satz ist abweichend davon auf Abschlussprüfer, die sich nach § 4 Abs. 2 A-QSG in einem Abstand von jeweils sechs Jahren einer externen Qualitätsprüfung unterziehen müssen, für die Bestellung zum Abschlussprüfer für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2011 beginnen; dies gilt auch dann, wenn solche Abschlussprüfer erstmals zum Abschlussprüfer eines Unternehmens im Sinn von § 4 Abs. 1 Z 1 A-QSG bestellt werden.“
  * § 906 Abs 18 Satz 8: „Die §§ 271c und 451 sind auf nach dem 31. Mai 2008 geschlossene Verträge anzuwenden.“
  * § 906 Abs 18 Satz 9: „Auf davor geschlossene Verträge sind die bisher geltenden Bestimmungen weiter anzuwenden.“
  * § 906 Abs 19 Satz 1: „Die §§ 229 Abs. 4 bis 7, 243b Abs. 2, 244 Abs. 1 und 275 Abs. 1 in der Fassung des Aktienrechts-Änderungsgesetzes 2009, BGBl. I Nr. 71/2009, treten mit 1. August 2009 in Kraft.“
  * § 906 Abs 19 Satz 2: „§ 243b Abs. 2 ist auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2009 beginnen.“
  * § 906 Abs 20 Satz 1: „§ 189 Abs. 1 Z 2 und Abs. 2 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 140/2009 treten mit 1. Jänner 2010 in Kraft und sind in dieser Fassung auf Jahresabschlüsse für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2009 beginnen.“
  * § 906 Abs 20 Satz 2: „Für den Eintritt und den Entfall der Rechtsfolgen des § 189 Abs. 1 Z 2 sind die geänderten Werte auch für Beobachtungszeiträume nach § 189 Abs. 2 anzuwenden, die vor diesem Zeitpunkt liegen.“
  * § 906 Abs 21 Satz 1: „Die §§ 198 Abs. 3, 203 Abs. 5, 207, 210, 226 Abs. 1 und 2, 231 Abs. 2 Z 7 lit. a, 249 Abs. 2 und 261 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 140/2009 treten mit 1. Jänner 2010 in Kraft und sind auf Jahresabschlüsse (Konzernabschlüsse) für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2009 beginnen.“
  * § 906 Abs 21 Satz 2: „Für Aktivposten nach § 198 Abs. 3, die in Geschäftsjahren, die vor dem 1. Jänner 2010 begonnen haben, ausgewiesen worden sind, sind die §§ 198 Abs. 3, 210, 226 Abs. 1 und 2 und 231 Abs. 2 Z 7 lit. a in der bis dahin geltenden Fassung weiter anzuwenden.“
  * § 906 Abs 22 Satz 1: „Die §§ 34 Abs. 1 und Abs. 5, 38 Abs. 5, 131 Z 3 und 5, 136 Abs. 2, 141 Abs. und 3 … , 143 Abs. 1, 144 Abs. 1, 145 Abs. 1 und 2, 146 Abs. 3, 171 Abs. 2, 187 Abs. 1 und 2, die Überschrift vor § 188, § 188 Abs. 1 und 2 sowie §§ 370 Abs. 1, 888 und 889 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2010 treten mit 1. August 2010 in Kraft.“
  * § 906 Abs 22 Satz 2: „§ 144 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2010 ist anzuwenden, wenn das Insolvenzverfahren nach dem 30. Juni 2010 eröffnet oder wieder aufgenommen (§ 158 Abs. 2 IO) wurde.“
  * § 906 Abs 23 Satz 1: „§ 283 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, tritt mit 1. Jänner 2011 in Kraft.“
  * § 906 Abs 23 Satz 2: „§ 283 in der Fassung des genannten Bundesgesetzes ist auf Verstöße gegen die in § 283 Abs. 1 genannten Pflichten anzuwenden, die nach dem 1. Jänner 2011 gesetzt werden oder fortdauern.“
  * § 906 Abs 23 Satz 3: „Hat die Offenlegungsfrist vor dem 1. März 2011 geendet und ist die Offenlegung nicht bis zum 28. Februar 2011 erfolgt, so ist mit einer Zwangsstrafverfügung nach § 283 Abs. 2 in der Fassung des Budgetbegleitgesetzes 2011 gegen das offenlegungspflichtige Organ sowie die Gesellschaft vorzugehen.“
  * § 906 Abs 23 Satz 4: „Erst bei Unterbleiben der Offenlegung für jeweils weitere zwei Monate nach dem 28. Februar 2011 kommen die Bestimmungen des § 283 Abs. 4 und 5 jeweils in der Fassung des genannten Bundesgesetzes zur Anwendung.“
  * § 906 Abs 23 Satz 5: „In Ansehung von Säumnissen der jeweiligen Organe vor dem 1. Jänner 2011 ist § 283 in der bis dahin geltenden Fassung anzuwenden.“
  * § 906 Abs 24: „§ 241 Abs. 4 und § 243b Abs. 2 Z 2 und 3 in der Fassung des 2. Stabilitätsgesetzes 2012, BGBl. I Nr. 35/2012, treten mit 1. Juli 2012 in Kraft und sind auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2011 begonnen haben.“
  * § 906 Abs 25 Satz 1: „§ 5 und der Achte Abschnitt des Vierten Buches mit den §§ 455 bis 460 jeweils in der Fassung des Zahlungsverzugsgesetzes, BGBl. I Nr. 50/2013, die Änderung der Abschnittsbezeichnung vor § 454 durch dieses Bundesgesetz sowie die Aufhebung des § 352 durch dieses Bundesgesetz treten mit 16. März 2013 in Kraft.“
  * § 906 Abs 25 Satz 2: „Die genannten Bestimmungen sind in der Fassung des Zahlungsverzugsgesetzes auf Verträge anzuwenden, die ab dem 16. März 2013 geschlossen werden.“
  * § 906 Abs 25 Satz 3: „Auf Verträge, die vor dem 16. März 2013 geschlossen wurden, sind die bisherigen Bestimmungen weiter anzuwenden.“
  * § 906 Abs 26 Satz 1: „§ 38 Abs. 1, § 39, § 108, § 109, § 112, § 113 Abs. 1, § 116 Abs. 1 und 2, § 117 Abs. 1, § 118 Abs. 2, § 119, § 121, § 127, § 129 Abs. 2, § 131 Z 3 und Z 6, § 133 Abs. 1, § 135, § 140 Abs. 1, § 141 Abs. 1 und Abs. 2, § 160 Abs. 1, § 178, § 179 und § 454 Abs. 1 in der Fassung des GesbR-Reformgesetzes, BGBl. I Nr. 83/2014, treten mit 1. Jänner 2015 in Kraft.“
  * § 906 Abs 26 Satz 2: „§ 129 Abs. 3 und § 136 treten mit Ablauf des 31. Dezember 2014 außer Kraft.“
  * § 906 Abs 26 Satz 3: „Soweit im Folgenden nichts anderes bestimmt ist, sind auf Sachverhalte, die sich vor dem 1. Jänner 2015 ereignet haben, die Bestimmungen in ihrer Fassung vor dem GesbR-Reformgesetz weiter anzuwenden.“
  * § 906 Abs 27 Satz 1: „Unbeschadet des Vorrangs gesellschaftsvertraglicher Vereinbarungen (§ 108) gelten § 109, § 119 und § 121 in der Fassung des GesbR-Reformgesetzes, BGBl. I Nr. 83/2014, ab 1. Juli 2016 für Gesellschaften, die vor dem 1. Jänner 2015 errichtet wurden, wenn bis zum Ablauf des 30. Juni 2016 keiner der Gesellschafter gegenüber den übrigen Gesellschaftern erklärt, die Anwendung des zuvor geltenden Rechts beibehalten zu wollen.“
  * § 906 Abs 27 Satz 2: „Ab 1. Jänner 2022 gelten die § 109, § 119 und § 121 in der Fassung des GesbR-Reformgesetzes, BGBl. I Nr. 83/2014, unbeschadet des Vorrangs gesellschaftsvertraglicher Vereinbarungen (§ 108) jedenfalls auch für Gesellschaften, die vor dem 1. Jänner 2015 errichtet wurden.“
  * § 906 Abs 28 Satz 1: „§ 189 Abs. 1, 2 und 4, § 189a, § 196a, § 198 Abs.1 und 7 bis 10, § 201 Abs. 2 und 3, § 203 Abs. 3 bis 5, § 204 Abs. 1a und 2, § 206 Abs. 3, § 207, § 208 Abs. 2, § 209 Abs. 1, § 211, § 212 Abs. 1, § 216, § 221 Abs. 1 bis 5 und 7, § 222 Abs. 1 und 3, § 223 Abs. 3 und 4, § 224 Abs. 2 und 3, § 225 Abs. 3 bis 7, § 226 Abs. 1, 3 und 5, § 227, § 229 Abs. 1 bis 1b, 3, 4 und 6, § 231 Abs. 2 bis 5, § 232 Abs. 2 und 3, §§ 234 bis 238, § 239 Abs. 1 und 2, § 240 bis 242, § 243 Abs. 3, § 243a Abs. 2, § 243c, § 244 Abs. 1, 3, 4 und 7, § 245, § 245a Abs. 1, § 246 Abs. 1 und 3, § 249, § 250 Abs. 3, § 251 Abs. 1 und 2,§ 253 Abs. 1 und 2, § 254 Abs. 1 und 3, § 255 Abs. 2, § 256 Abs. 2, § 257 Abs. 2, § 258, § 259 Abs. 1, § 260 Abs. 2, § 261 Abs. 1 und 2, § 263 Abs. 1 und 2, § 264, § 265 Abs. 1 und 2, § 266, § 267 Abs. 3 und 3b, § 267a, § 267b, § 269, § 270 Abs. 3, § 274, § 277 Abs. 1 bis 3 und 6, § 278 Abs. 1, § 279, § 280, § 281, § 282 Abs. 2a, § 283, § 284 und § 285 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 treten mit 20. Juli 2015 in Kraft.“
  * § 906 Abs 28 Satz 2: „Sie sind, soweit im Folgenden nichts Abweichendes angeordnet wird, erstmalig auf Unterlagen der Rechnungslegung für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2015 beginnen.“
  * § 906 Abs 28 Satz 3: „§ 205, § 208 Abs. 3, § 226 Abs. 2, § 228, § 230, § 232 Abs. 1 und 4, § 233, § 244 Abs. 6, § 253 Abs. 3 und § 268 Abs. 3 treten mit 20. Juli 2015 außer Kraft.“
  * § 906 Abs 28 Satz 4: „Auf Unterlagen der Rechnungslegung für Geschäftsjahre, die vor dem 1. Jänner 2016 begonnen haben, sind die Bestimmungen in der Fassung vor dem Bundesgesetzes BGBl. I Nr. 22/2015 weiterhin anzuwenden.“
  * § 906 Abs 28 Satz 5: „Unternehmen nach § 243c oder § 267b können einen Bericht oder einen konsolidierten Bericht über Zahlungen an staatliche Stellen bereits für jene Geschäftsjahre erstellen, die nach dem 31. Dezember 2014 beginnen; in diesem Fall wenden sie § 243c oder § 267b in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 an.“
  * § 906 Abs 29: „Für den Eintritt der Rechtsfolgen des § 221 Abs. 1, 1a und 2 sowie des § 246 Abs. 1 sind die geänderten Größenmerkmale auch für Beobachtungszeiträume nach § 221 Abs. 4 und § 246 Abs. 2 anzuwenden, die vor dem 1. Jänner 2016 liegen.“
  * § 906 Abs 30 Satz 1: „Wurde ein Disagio nach § 198 Abs. 7 in der Fassung vor dem Bundesgesetz BGBl. I Nr. 22/2015 nicht als aktiver Rechnungsabgrenzungsposten bilanziert, so unterbleibt die Bildung eines aktiven Rechnungsabgrenzungsposten für diese Verbindlichkeit, bis diese nicht mehr ausgewiesen wird.“
  * § 906 Abs 30 Satz 2: „§ 203 Abs. 3 findet erstmals auf Herstellungsvorgänge Anwendung, die in Geschäftsjahren begonnen wurden, die nach dem 31. Dezember 2015 beginnen.“
  * § 906 Abs 30 Satz 3: „Auf Herstellungsvorgänge, die vor dem 1. Jänner 2016 begonnen wurden, ist § 203 Abs. 3 in der bisherigen Fassung anzuwenden.“
  * § 906 Abs 30 Satz 4: „§ 203 Abs. 5 und § 261 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 sind nur auf Geschäfts(Firmen)werte anzuwenden, die nach dem 31. Dezember 2015 gebildet werden.“
  * § 906 Abs 30 Satz 5: „Auf Geschäfts(Firmen)werte, die vor dem 1. Jänner 2016 gebildet wurden, sind diese Bestimmungen in der bisherigen Fassung anzuwenden.“
  * § 906 Abs 31: „Unversteuerte Rücklagen, die nach § 205 in der Fassung vor dem Bundesgesetz BGBl. I Nr. 22/2015 gebildet wurden, sind, soweit die darin enthaltenen passiven latenten Steuern nicht den Rückstellungen zuzuführen sind, im Geschäftsjahr, das nach dem 31. Dezember 2015 beginnt, unmittelbar in die Gewinnrücklagen einzustellen.“
  * § 906 Abs 32 Satz 1: „Ist bei einem Vermögensgegenstand eine Abschreibung gemäß § 204 Abs. 2 oder § 207 vorgenommen worden und wurde von der Zuschreibung aufgrund des § 208 Abs. 2 in der Fassung vor dem Bundesgesetz BGBl. I Nr. 22/2015 bisher abgesehen, so ist, wenn die Gründe für die Abschreibung nicht mehr bestehen, im Geschäftsjahr, das nach dem 31. Dezember 2015 beginnt, eine Zuschreibung vorzunehmen.“
  * § 906 Abs 32 Satz 2: „Wird nach § 124b Z 270 des Einkommensteuergesetzes 1988 steuerlich eine Zuschreibungsrücklage gebildet, kann der in dieser Rücklage erfasste Betrag in der Bilanz unter den passiven Rechnungsabgrenzungsposten gesondert ausgewiesen und entsprechend den Vorgaben des § 124b Z 270 des Einkommensteuergesetzes 1988 aufgelöst werden.“
  * § 906 Abs 33 Satz 1: „Soweit auf Grund der geänderten Bewertung von langfristigen Verpflichtungen, die die Bildung einer Rückstellung erforderlich machen, und auf Grund des Ansatzes von latenten Steuern aus der erstmaligen Anwendung des § 198 Abs. 9 und 10 und § 258 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 eine Zuführung zu den Rückstellungen erforderlich ist, ist dieser Betrag, beginnend mit dem Jahr der Zuführung, über längstens fünf Jahre gleichmäßig verteilt nachzuholen.“
  * § 906 Abs 33 Satz 2: „Der Unterschiedsbetrag ermittelt sich als Differenzbetrag zwischen dem bei der erstmaligen Anwendung zu Beginn des Geschäftsjahres sich ergebenden Betrag und dem im vorausgegangenen Abschluss ausgewiesenen Betrag.“
  * § 906 Abs 33 Satz 3: „Es ist zulässig, die gebotene Rückstellung in Abschlüssen für Geschäftsjahre, die nach dem 31. Dezember 2015 beginnen, voll in die Bilanz einzustellen.“
  * § 906 Abs 33 Satz 4: „In diesem Fall kann in der Bilanz unter den aktiven Rechnungsabgrenzungsposten der sich gegenüber der nach dem ersten Satz gebotenen Rückstellung in den einzelnen Jahren ergebende Unterschiedsbetrag gesondert ausgewiesen werden.“
  * § 906 Abs 33 Satz 5: „Latente Steuern aus der erstmaligen Anwendung des § 198 Abs. 10 Z 2 und § 254 in Verbindung mit § 258 sind nicht über die Gewinn- und Verlustrechnung nachzuerfassen.“
  * § 906 Abs 34 Satz 1: „Soweit die erstmalige Anwendung des § 211 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 eine Auflösung der Rückstellungen erforderlich macht oder auf Grund der erstmaligen Anwendung des § 198 Abs. 9 und 10 und § 258 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 der Ansatz aktiver latenter Steuern erforderlich ist, ist dieser Betrag, beginnend mit dem Jahr der erstmaligen Anwendung dieser Bestimmungen, über längstens fünf Jahre gleichmäßig zu verteilen.“
  * § 906 Abs 34 Satz 2: „Der Unterschiedsbetrag ermittelt sich als Differenzbetrag zwischen dem bei der erstmaligen Anwendung zu Beginn des Geschäftsjahres sich ergebenden Betrag und dem im vorausgangenen Abschluss ausgewiesenen Betrag.“
  * § 906 Abs 34 Satz 3: „Es ist zulässig, den gebotenen Betrag in Abschlüssen für Geschäftsjahre, die nach dem 31. Dezember 2015 beginnen, in vollem Umfang zu bilanzieren.“
  * § 906 Abs 34 Satz 4: „In diesem Fall kann eine Verteilung über längstens fünf Jahre erfolgen, indem der Unterschiedsbetrag zwischen dem vollen Umfang des Betrags und dem nach dem ersten Satz zumindest zu berücksichtigenden Betrag unter den passiven Rechnungsabgrenzungsposten gesondert ausgewiesen wird.“
  * § 906 Abs 34 Satz 5: „Latente Steuern aus der erstmaligen Anwendung des § 254 in Verbindung mit § 258 sind nicht über die Gewinn- und Verlustrechnung nachzuerfassen.“
  * § 906 Abs 35 Satz 1: „Gesellschaften, die in Konzernabschlüssen für Geschäftsjahre, die vor dem 1. Jänner 2016 begonnen haben, die Kapitalkonsolidierung nach § 254 Abs. 1 Z 1 in der Fassung vor dem Bundesgesetz BGBl. I Nr. 22/2015 durchgeführt haben, können diese Methode beibehalten; diesfalls ist § 254 Abs. 1, 2 und 3 in der bisherigen Fassung weiterhin anzuwenden.“
  * § 906 Abs 35 Satz 2: „Der Wechsel auf die Konsolidierungsmethode nach § 254 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 ist im Sinn des § 250 Abs. 3 dritter Satz gerechtfertigt; die Auswirkungen auf die Vermögens-, Finanz- und Ertragslage sind im Konzernanhang darzustellen.“
  * § 906 Abs 36 Satz 1: „Ändern sich bei der erstmaligen Anwendung der Bestimmungen nach dem Bundesgesetz BGBl. I Nr. 22/2015 die bisherige Form der Darstellung oder die bisher angewandten Bewertungsmethoden, so sind § 201 Abs. 2 Z 1 und § 223 Abs. 1 bei der erstmaligen Aufstellung eines Jahres- oder Konzernabschlusses nach den geänderten Vorschriften nicht anzuwenden.“
  * § 906 Abs 36 Satz 2: „Sind bei der erstmaligen Anwendung der Bestimmungen nach dem Bundesgesetz BGBl. I Nr. 22/2015 im Vergleich zum Jahresabschluss des Vorjahres Angaben einem anderen Posten zuzuordnen als bisher, so sind die Vorjahresbeträge (§ 223 Abs. 2) so zu berechnen, als wären die Bestimmungen nach der neuen Rechtslage schon im Vorjahr angewandt worden, soweit das im Einzelfall zur Herstellung der im § 222 Abs. 2 genannten Zielsetzung erforderlich und praktikabel ist.“
  * § 906 Abs 36 Satz 3: „Soweit die Beträge nicht vergleichbar sind, sind die entsprechenden Anhangangaben zu machen.“
  * § 906 Abs 37 Satz 1: „§§ 283, 284 und 285 sind auf Verstöße gegen die in § 283 Abs. 1 und § 284 genannten Pflichten anzuwenden, die nach dem 19. Juli 2015 gesetzt werden oder fortdauern.“
  * § 906 Abs 37 Satz 2: „Anträge auf Stundung und Nachlass können ab dem 20. Juli 2015 bei allen Zwangsstrafen gestellt werden; auf bereits anhängige Anträge auf Stundung und Nachlass ist § 285 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 sinngemäß anzuwenden.“
  * § 906 Abs 38 Satz 1: „§ 269, § 270 Abs. 3 und § 274 sind in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 auf die Abschlussprüfung von Geschäftsjahren anzuwenden, die nach dem 31. Dezember 2015 beginnen.“
  * § 906 Abs 38 Satz 2: „§ 268 Abs. 3 tritt mit 20. Juli 2015 außer Kraft; auf die Abschlussprüfung von Geschäftsjahren, die vor dem 1. Jänner 2016 begonnen haben, sind die Bestimmungen in der Fassung vor dem Bundesgesetzes BGBl. I Nr. 22/2015 weiterhin anzuwenden.“
  * § 906 Abs 39: „Durch die §§ 189 Abs. 1 Z 1 und 2, 189a, 195 Abs. 2, 196, 198, 201, 203 bis 211, 221 bis 227, 231 bis 269, 274 und 277 bis 284 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 wird die Richtlinie 2013/34/EU über den Jahresabschluss, den konsolidierten Abschluss und damit verbundene Berichte von Unternehmen bestimmter Rechtsformen und zur Änderung der Richtlinie 2006/43/EG des Europäischen Parlaments und des Rates und zur Aufhebung der Richtlinien 78/660/EWG und 83/349/EWG, ABl. Nr. L 182 vom 29.06.2013 S. 19, zuletzt geändert durch die Richtlinie 2014/102/EU, ABl. Nr. L 334 vom 21.11.2014 S. 86, umgesetzt.“
  * § 906 Abs 40: „§ 131 in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2015 tritt mit 1. Jänner 2015 in Kraft.“
  * § 906 Abs 41 Satz 1: „§ 235 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 163/2015 tritt mit 1. Jänner 2016 in Kraft.“
  * § 906 Abs 41 Satz 2: „§ 235 Abs. 1 Z 2 und 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 163/2015 sind auf nach dem 31. Mai 2015 beschlossene Umgründungsvorgänge anzuwenden und gelten für Ausschüttungsbeschlüsse nach dem 31. Dezember 2015. § 235 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 163/2015 ist auf nach dem 31. Mai 2015 stattfindende Übergänge des Gesellschaftsvermögens gemäß § 142 anzuwenden und gilt für Ausschüttungsbeschlüsse nach dem 31. Dezember 2015.“
  * § 906 Abs 42: „§ 189 Abs. 1 Z 2, § 221 Abs. 5, § 224 Abs. 3, § 229 Abs. 1 bis 1b, § 238 Abs. 1 Z 8, § 242 Abs. 2, § 244 Abs. 7, § 253 Abs. 2, § 254 Abs. 4, § 259 Abs. 1, § 266 Z 1 und 2, § 282 Abs. 2 und § 906 Abs. 33, 34 und 36 in der Fassung des Bundesgesetzes BGBl. I Nr. 43/2016 treten mit 20. Juli 2015 in Kraft; die Anwendbarkeit richtet sich nach Abs. 28.“
  * § 906 Abs 43 Satz 1: „§ 269 Abs. 1a, Abs. 2 und Abs. 5, § 270 Abs. 1, Abs. 1a, Abs. 3 und Abs. 7, § 270a, § 271 Abs. 1 und Abs. 2 mit Ausnahme der Z 3, § 271a Abs.1 erster Satz und Abs. 5 bis 7, § 271c, § 272 Abs. 4, § 273 Abs. 1 und § 275 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 43/2016 treten mit 17. Juni 2016 in Kraft.“
  * § 906 Abs 43 Satz 2: „§ 271 Abs. 2 Z 3 und Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 43/2016 treten mit 1. Oktober 2016 in Kraft.“
  * § 906 Abs 43 Satz 3: „§§ 269 Abs. 2, 271c und 275 Abs. 1 sind erstmals auf die Abschlussprüfung von Geschäftsjahren anzuwenden, die nach dem 16. Juni 2016 beginnen.“
  * § 906 Abs 43 Satz 4: „§ 271a Abs. 1 Z 4 in der Fassung des Bundesgesetzes BGBl. I 43/2016 ist erstmals auf die Abschlussprüfung von Geschäftsjahren anzuwenden, die nach dem 16. Juni 2016 beginnen; wurde vor dessen Anwendbarkeit die Prüfungstätigkeit für zumindest zwei Geschäftsjahre unterbrochen, so ist diese Unterbrechung einer dreijährigen gleichzuhalten.“
  * § 906 Abs 44 Satz 1: „§ 242 Abs. 4, § 243 Abs. 5, § 243b, § 243c, § 243d, § 244, § 267a, § 267b, § 267c, § 269 Abs. 3, § 273 Abs. 1, § 277 Abs. 1 und Abs. 4, § 280 Abs. 1 und § 282 Abs. 2a in der Fassung des Bundesgesetzes BGBl. I Nr. 20/2017 treten mit 6. Dezember 2016 in Kraft.“
  * § 906 Abs 44 Satz 2: „Sie sind erstmalig auf Unterlagen der Rechnungslegung für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2016 beginnen.“
  * § 906 Abs 45: „Durch § 243b, § 243c, § 267a, § 267b, § 269 Abs. 3, § 273 Abs. 1, § 277 Abs. 1 und 4, § 280 Abs. 1 und § 282 Abs. 2a in der Fassung des Bundesgesetzes BGBl. I Nr. 20/2017 wird die Richtlinie 2014/95/EU zur Änderung der Richtlinie 2013/34/EU im Hinblick auf die Angabe nichtfinanzieller und die Diversität betreffender Informationen durch bestimmte große Unternehmen und Gruppen, ABl. Nr. L 330 vom 22.10.2014, S. 1, umgesetzt.“
  * § 906 Abs 46: „§ 243a Abs. 1, § 243c Abs. 1, § 267 Abs. 3a und § 267b in der Fassung des Bundesgesetzes BGBl. I Nr. 107/2017 treten mit 3. Jänner 2018 in Kraft.“
  * § 906 Abs 47: „§ 243c Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 17/2018 tritt mit 3. Jänner 2018 in Kraft.“
  * § 906 Abs 48: „§ 32 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2018, tritt mit 1. August 2018 in Kraft.“
  * § 906 Abs 49 Satz 1: „§ 196a samt Überschrift, § 211 Abs. 1 und § 278 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 46/2019 treten mit 1. Juli 2019 in Kraft.“
  * § 906 Abs 49 Satz 2: „Sie sind erstmalig auf Unterlagen der Rechnungslegung für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2018 beginnen.“
  * § 906 Abs 50 Satz 1: „§ 242 Abs. 4 und § 243c Abs. 2 in der Fassung des Aktienrechts-Änderungsgesetzes 2019, BGBl. I Nr. 63/2019, treten mit 10. Juni 2019 in Kraft.“
  * § 906 Abs 50 Satz 2: „Die Angaben zu den Gesamtbezügen der einzelnen Vorstandsmitglieder und zu den Grundsätzen der Vergütungspolitik können erstmals im Corporate Governance-Bericht über jenes Geschäftsjahr unterbleiben, das nach dem 10. Juni 2019 beginnt.“
  * § 906 Abs 51 Satz 1: „§ 242 Abs. 4 und § 243c Abs. 2 in der Fassung des Aktienrechts-Änderungsgesetzes 2019, BGBl. I Nr. 63/2019, treten mit 10. Juni 2019 in Kraft.“
  * § 906 Abs 51 Satz 2: „Die Angaben zu den Gesamtbezügen der einzelnen Vorstandsmitglieder und zu den Grundsätzen der Vergütungspolitik können erstmals im Corporate Governance-Bericht über jenes Geschäftsjahr unterbleiben, das nach dem 10. Juni 2019 beginnt.“
  * § 906 Abs 52 Satz 1: „§ 31 Abs. 3, § 141 Abs. 2, § 145 Abs. 2, § 146 Abs. 2, 165 und § 184 Abs. 1 in der Fassung der Gesamtreform des Exekutionsrechts – GREx, BGBl. I Nr. 86/2021 treten mit 1. Juli 2021 in Kraft.“
  * § 906 Abs 52 Satz 2: „§ 135 tritt mit Ablauf des 30. Juni 2021 außer Kraft.“
  * § 906 Abs 53 Satz 1: „§ 10 Abs. 1, 1a und 1b, § 11 Abs. 3, § 15 Abs. 1 und 2, § 243d Abs. 8, § 245 Abs. 3, die Überschrift zu § 267b, § 267c Abs. 2, § 277 Abs. 2a und 4, § 280 Abs. 1 sowie § 280a in der Fassung des Gesellschaftsrechtlichen Digitalisierungsgesetzes 2022, BGBl. I Nr. 186/2022, treten mit 1. Dezember 2022 in Kraft.“
  * § 906 Abs 53 Satz 2: „§ 277 Abs. 7 tritt mit Ablauf des 30. November 2022 außer Kraft.“
  * § 906 Abs 53 Satz 3: „§ 277, § 280 Abs. 1 und § 280a in der Fassung des Gesellschaftsrechtlichen Digitalisierungsgesetzes 2022 sind erstmalig auf Unterlagen der Rechnungslegung für Geschäftsjahre anzuwenden, die nach dem 30. November 2022 beginnen.“
  * § 906 Abs 54: „§ 198 Abs. 10 Satz 3 Z 4 und § 238 Abs. 1 Z 3a treten mit 31. Dezember 2023 in Kraft und sind auf Geschäftsjahre anzuwenden, die am oder nach dem 30. November 2023 enden.“
  * § 906 Abs 55 Satz 1: „§ 32 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 133/2024 tritt mit 1. Jänner 2025 in Kraft.“
  * § 906 Abs 55 Satz 2: „§ 14 Abs. 1 vierter Satz tritt mit Ablauf des 31. Dezember 2024 außer Kraft.“
  * § 906 Abs 56 Satz 1: „§ 243c Abs. 2 sowie § 284 Abs. 1 und 2a in der Fassung des Bundesgesetzes BGBl. I Nr. 26/2026 treten mit 30. Juni 2026 in Kraft.“
  * § 906 Abs 56 Satz 2: „§ 243c Abs. 2 in der geänderten Fassung ist auf Corporate Governance-Berichte für Geschäftsjahre anzuwenden, die nach dem 29. Juni 2026 beginnen.“
  * § 906 Abs 57 Satz 1: „§ 190 Abs. 5, § 281a bis § 281c samt Überschriften und § 287 Abs. 1 in der Fassung des ESAP-Justizgesetzes – ESAP-JuG, BGBl. I Nr. 61/2026, treten mit dem auf die Kundmachung folgenden Tag in Kraft.“
  * § 906 Abs 57 Satz 2: „§ 190 Abs. 5 ist auch auf Unterlagen anzuwenden, bei denen am Tag des Inkrafttretens die Aufbewahrungsfrist (§ 212) noch nicht abgelaufen ist.“
  * § 906 Abs 57 Satz 3: „Die Verpflichtung zur Übermittlung von Unterlagen nach § 281a gilt ab dem 10. Jänner 2028 für Unterlagen, für die die gesetzlichen Vorschriften eine Einreichfrist vorsehen, die nach diesem Zeitpunkt endet.“
  * § 906 Abs 58 Satz 1: „§ 189 Abs. 1 Z 3 und Abs. 2 Z 2 in der Fassung des Buchführungsgrenzen-Anpassungsgesetzes – BuAnpG, BGBl. I Nr. 130/2026, tritt mit 1. Jänner 2027 in Kraft und ist auf Geschäftsjahre anzuwenden, die am oder nach dem 1. Jänner 2027 beginnen.“
  * § 906 Abs 58 Satz 2: „Für den Eintritt und den Entfall der Rechtsfolgen des § 189 Abs. 1 Z 3 sind die geänderten Werte auch für Beobachtungszeiträume nach § 189 Abs. 2 anzuwenden, die vor diesem Zeitpunkt liegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: ‚UGB §906‘ (Justiz) 7 Rechtssätze, ‚HGB §906‘ 0; Wortsuchen ‚UGB §906‘ Justiz 0 Entscheidungstexte, VwGH und VfGH je 1 (nicht ausgewertet). Die tragenden Rechtssätze:
* OGH 6Ob37/16h (RS0130895): die niedrigeren Zwangsstrafen für Kleinstkapitalgesellschaften »sind erst für Abschlüsse über Geschäftsjahre anzuwenden, die ab dem 1. 1. 2016 beginnen.« (Abs 28; so auch die Tabelle).
* OLG Wien 4R43/11i (RW0000500): § 283 idF Budgetbegleitgesetz 2011 gilt für Verstöße, die nach dem 1. Jänner 2011 fortdauern (Abs 23 Satz 2).
* OGH 6Ob176/11t (RS0127226): zu Abs 23 Satz 3 (einmaliger Übergang 2011, nicht gerechnet) und zum Anwendungsbereich des letzten Satzes (siehe ‚Spannungen‘).
* OLG Wien 30R104/21s (RW0001003): Nachlass einer Zwangsstrafe auch bei Verstößen allein vor dem 19. 7. 2015 (Abs 37).
* OGH 2Ob188/11b (RS0128744): gutgläubiger Erwerb nach HaRÄG (Abs 14).
* OLG Wien 4R316/11m (RW0000517) und 4R221/11s (RW0000504): Auslegung des Abs 23 bei Zwangsstrafen.

## Spannungen

### § 906 Abs 23: Altes Recht für Säumnisse vor 2011 meint nach dem OGH nur anhängige Verfahren
**Art:** Einschränkung

**Wortlaut:** § 906 Abs 23 Satz 5 „In Ansehung von Säumnissen der jeweiligen Organe vor dem 1. Jänner 2011 ist § 283 in der bis dahin geltenden Fassung anzuwenden.“ (`NOR40279624`)

**Rechtsprechung:** OGH 6Ob176/11t, RS0127226: »§ 906 Abs 23 letzter Satz UGB bezieht sich offensichtlich auf jene Altfälle, in denen bereits vor dem 1. 1. 2011 ein Zwangsstrafenverfahren anhängig war.«

**Modell:** `paragraf283AltAnwendbar` gibt ‚ja‘ nur bei einem damals anhängigen Verfahren, sonst offen; nach dem Wortlaut allein genügte die Säumnis vor 2011 (`paragraf283_alt_906`).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 906 Abs 14 zählt in Satz 1 und 2 Paragraphen auf; das RIS merkt an, dass § 183 und § 350 in den Aufzählungen fehlen.

## Befunde

* **Befund:** Für alte Verträge, Herstellungsvorgänge, Firmenwerte und Geschäftsjahre gilt das frühere Recht weiter (`altes_recht_906`).
* **Befund:** Ob eine neue Regel schon gilt, hängt meist am Beginn des Geschäftsjahres, nicht am Tag ihres Inkrafttretens (`inKraft_ist_nicht_anwendbar`, `ohne_angaben`).
* **Befund:** Bei Altgesellschaften (vor 2015 errichtet) gilt die neue Gewinn- und Kontenverteilung ab 1. Juli 2016, wenn niemand widersprochen hat, und spätestens seit 2022 (`gesbr_abs27`).
* **Befund:** Die neuen Aufbewahrungs- und Übermittlungsregeln knüpfen an den Ablauf von Fristen 2026 und 2028 an (`sonderregeln_906`).

**Annahmen:** Die Fallangaben (Tag, Geschäftsjahresbeginn und -ende, Ereignistag) sind Eingaben.

## Nicht modelliert

* @nicht-modelliert 10001702/p906/abs4/satz2: nur für Einreichungen zu Geschäftsjahren, die längst abgeschlossen sind.
* @nicht-modelliert 10001702/p906/abs6/satz3: nur für Geschäftsjahre, die nicht erst nach dem 31. Dezember 2005 beginnen.
* @nicht-modelliert 10001702/p906/abs8/satz2: Rückstellungen für Altfahrzeuge aus der Zeit vor Juli 2002, Ansammlung und Ausschüttungssperre nur für lange vergangene Geschäftsjahre.
* @nicht-modelliert 10001702/p906/abs8/satz3: Rückstellungen für Altfahrzeuge aus der Zeit vor Juli 2002, Ansammlung und Ausschüttungssperre nur für lange vergangene Geschäftsjahre.
* @nicht-modelliert 10001702/p906/abs8/satz4: Rückstellungen für Altfahrzeuge aus der Zeit vor Juli 2002, Ansammlung und Ausschüttungssperre nur für lange vergangene Geschäftsjahre.
* @nicht-modelliert 10001702/p906/abs9: § 454 für Investitionen ab dem damaligen Inkrafttreten, das der Text nicht nennt; bestehende Ansprüche bleiben.
* @nicht-modelliert 10001702/p906/abs9/satz1: § 454 für Investitionen ab dem damaligen Inkrafttreten, das der Text nicht nennt; bestehende Ansprüche bleiben.
* @nicht-modelliert 10001702/p906/abs9/satz2: § 454 für Investitionen ab dem damaligen Inkrafttreten, das der Text nicht nennt; bestehende Ansprüche bleiben.
* @nicht-modelliert 10001702/p906/abs11/satz3: einmalige Anwendung geänderter Schwellenwerte auf frühere Beobachtungszeiträume beim damaligen Übergang.
* @nicht-modelliert 10001702/p906/abs18/satz5: einmalige Anwendung geänderter Schwellenwerte auf frühere Beobachtungszeiträume beim damaligen Übergang.
* @nicht-modelliert 10001702/p906/abs20/satz2: einmalige Anwendung geänderter Schwellenwerte auf frühere Beobachtungszeiträume beim damaligen Übergang.
* @nicht-modelliert 10001702/p906/abs29: einmalige Anwendung geänderter Schwellenwerte auf frühere Beobachtungszeiträume beim damaligen Übergang.
* @nicht-modelliert 10001702/p906/abs12/satz2: Übergang zu den internationalen Rechnungslegungsstandards, nur für vergangene Geschäftsjahre.
* @nicht-modelliert 10001702/p906/abs12/satz3: Übergang zu den internationalen Rechnungslegungsstandards, nur für vergangene Geschäftsjahre.
* @nicht-modelliert 10001702/p906/abs12/satz4: Übergang zu den internationalen Rechnungslegungsstandards, nur für vergangene Geschäftsjahre.
* @nicht-modelliert 10001702/p906/abs23/satz3: einmaliger Zwangsstrafenübergang von Jänner und Februar 2011.
* @nicht-modelliert 10001702/p906/abs23/satz4: einmaliger Zwangsstrafenübergang von Jänner und Februar 2011.
* @nicht-modelliert 10001702/p906/abs31: einmalige Umstellung bei der ersten Anwendung des RÄG 2014 (Geschäftsjahre ab 2016).
* @nicht-modelliert 10001702/p906/abs32: einmalige Umstellung bei der ersten Anwendung des RÄG 2014 (Geschäftsjahre ab 2016).
* @nicht-modelliert 10001702/p906/abs32/satz1: einmalige Umstellung bei der ersten Anwendung des RÄG 2014 (Geschäftsjahre ab 2016).
* @nicht-modelliert 10001702/p906/abs32/satz2: einmalige Umstellung bei der ersten Anwendung des RÄG 2014 (Geschäftsjahre ab 2016).
* @nicht-modelliert 10001702/p906/abs33: Verteilung des Unterschiedsbetrags aus der ersten Anwendung des RÄG 2014 auf längstens fünf Jahre ab 2016, abgelaufen.
* @nicht-modelliert 10001702/p906/abs33/satz1: Verteilung des Unterschiedsbetrags aus der ersten Anwendung des RÄG 2014 auf längstens fünf Jahre ab 2016, abgelaufen.
* @nicht-modelliert 10001702/p906/abs33/satz2: Verteilung des Unterschiedsbetrags aus der ersten Anwendung des RÄG 2014 auf längstens fünf Jahre ab 2016, abgelaufen.
* @nicht-modelliert 10001702/p906/abs33/satz3: Verteilung des Unterschiedsbetrags aus der ersten Anwendung des RÄG 2014 auf längstens fünf Jahre ab 2016, abgelaufen.
* @nicht-modelliert 10001702/p906/abs33/satz4: Verteilung des Unterschiedsbetrags aus der ersten Anwendung des RÄG 2014 auf längstens fünf Jahre ab 2016, abgelaufen.
* @nicht-modelliert 10001702/p906/abs33/satz5: Verteilung des Unterschiedsbetrags aus der ersten Anwendung des RÄG 2014 auf längstens fünf Jahre ab 2016, abgelaufen.
* @nicht-modelliert 10001702/p906/abs34: Verteilung des Unterschiedsbetrags aus der ersten Anwendung des RÄG 2014 auf längstens fünf Jahre ab 2016, abgelaufen.
* @nicht-modelliert 10001702/p906/abs34/satz1: Verteilung des Unterschiedsbetrags aus der ersten Anwendung des RÄG 2014 auf längstens fünf Jahre ab 2016, abgelaufen.
* @nicht-modelliert 10001702/p906/abs34/satz2: Verteilung des Unterschiedsbetrags aus der ersten Anwendung des RÄG 2014 auf längstens fünf Jahre ab 2016, abgelaufen.
* @nicht-modelliert 10001702/p906/abs34/satz3: Verteilung des Unterschiedsbetrags aus der ersten Anwendung des RÄG 2014 auf längstens fünf Jahre ab 2016, abgelaufen.
* @nicht-modelliert 10001702/p906/abs34/satz4: Verteilung des Unterschiedsbetrags aus der ersten Anwendung des RÄG 2014 auf längstens fünf Jahre ab 2016, abgelaufen.
* @nicht-modelliert 10001702/p906/abs34/satz5: Verteilung des Unterschiedsbetrags aus der ersten Anwendung des RÄG 2014 auf längstens fünf Jahre ab 2016, abgelaufen.
* @nicht-modelliert 10001702/p906/abs35/satz2: Wechsel der Konsolidierungsmethode beim Übergang 2016.
* @nicht-modelliert 10001702/p906/abs36: Angaben zu den Vorjahresbeträgen bei der ersten Anwendung des RÄG 2014.
* @nicht-modelliert 10001702/p906/abs36/satz1: Angaben zu den Vorjahresbeträgen bei der ersten Anwendung des RÄG 2014.
* @nicht-modelliert 10001702/p906/abs36/satz2: Angaben zu den Vorjahresbeträgen bei der ersten Anwendung des RÄG 2014.
* @nicht-modelliert 10001702/p906/abs36/satz3: Angaben zu den Vorjahresbeträgen bei der ersten Anwendung des RÄG 2014.
* @nicht-modelliert 10001702/p906/abs39: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/p906/abs45: Umsetzungshinweis auf Unionsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 906 UGB (Übergang: Inkrafttreten und erstmalige Anwendung) | `ohne_angaben`, `inKraft_ist_nicht_anwendbar`, `altes_recht_906`, `ias_und_hoechstbetrag_906`, `paragraf283_alt_906`, `gesbr_abs27`, `sonderregeln_906`, `grenztage_906_1`, `grenztage_906_2`, `grenztage_906_3`, `grenztage_906_4`, `grenztage_906_5`, `grenztage_906_6`, `grenztage_906_7`, `grenztage_906_8`, `grenztage_906_9`, `grenztage_906_10`, `grenztage_906_11`, `grenztage_906_12`, `grenztage_906_13`, `grenztage_906_14`, `grenztage_906_15`, `grenztage_906_16`, `grenztage_906_17`, `buanpg_abs58`

namespace AustrianLawLean.UGB.UebergangStichtage906

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Datentabelle: Inkrafttreten, Außerkrafttreten, erstmalige Anwendung (§ 906) -/

/-- Was eine Zeile regelt. -/
inductive Art where
  | inKraft
  | ausserKraft
  | anwendung
  /-- Das bisherige Recht gilt für Sachverhalte vor dem Tag weiter. -/
  | bisherigesRecht
  deriving DecidableEq, Repr

/-- Woran die Zeile anknüpft. -/
inductive Anknuepfung where
  /-- Gilt ab diesem Tag. -/
  | stichtag
  /-- Letzter Tag der Geltung. -/
  | ausserKraftMitAblauf
  /-- Geschäftsjahre, die nach dem Tag beginnen. -/
  | gjBeginnNach
  | gjBeginnAb
  /-- Geschäftsjahre, die nach dem Tag enden. -/
  | gjEndeNach
  | gjEndeAb
  /-- Vertrag, Verstoß, Bericht oder sonstiger Sachverhalt nach dem Tag. -/
  | handlungNach
  | handlungAb
  /-- Geschäftsjahre, die vor dem Tag beginnen. -/
  | gjBeginnVor
  /-- Sachverhalt vor dem Tag. -/
  | handlungVor
  deriving DecidableEq, Repr

structure Zeile where
  abs : Nat
  satz : Nat
  teil : Nat
  art : Art
  anknuepfung : Anknuepfung
  datum : Datum
  norm : String
  deriving Repr

/-- Die Zeilen der Absätze 1 bis 58 in der Reihenfolge des Textes (die nur für längst vergangene Übergänge bedeutsamen Sätze fehlen, siehe ‚Nicht modelliert‘). -/
def tabelle : List Zeile := [
  ⟨1, 1, 0, .inKraft, .stichtag, ⟨1999, 1, 1⟩, "§ 17 Abs 2"⟩,
  ⟨2, 1, 0, .anwendung, .gjBeginnNach, ⟨1999, 12, 31⟩, "Schwellenwerte §§ 221, 246"⟩,
  ⟨3, 1, 0, .inKraft, .stichtag, ⟨2002, 1, 1⟩, "§§ 10, 15, 32, 162, 283"⟩,
  ⟨4, 1, 0, .inKraft, .stichtag, ⟨2001, 5, 1⟩, "§§ 223, 277"⟩,
  ⟨5, 1, 0, .inKraft, .stichtag, ⟨2001, 5, 1⟩, "§ 239 Abs 1 Z 5"⟩,
  ⟨5, 1, 0, .anwendung, .gjEndeNach, ⟨2001, 5, 1⟩, "§ 239 Abs 1 Z 5"⟩,
  ⟨6, 1, 0, .inKraft, .stichtag, ⟨2002, 1, 1⟩, "§§ 271, 275"⟩,
  ⟨6, 2, 1, .anwendung, .gjBeginnNach, ⟨2005, 12, 31⟩, "§ 271 Abs 2 Z 9, Abs 4 Z 2"⟩,
  ⟨6, 2, 2, .anwendung, .gjBeginnNach, ⟨2001, 12, 31⟩, "§ 275 Abs 1, 2"⟩,
  ⟨6, 4, 0, .anwendung, .handlungNach, ⟨2002, 12, 31⟩, "§ 275 in anderen Prüfungen"⟩,
  ⟨7, 1, 0, .inKraft, .stichtag, ⟨2002, 8, 1⟩, "§§ 352, 353"⟩,
  ⟨8, 1, 0, .anwendung, .gjEndeNach, ⟨2002, 11, 5⟩, "Rückstellung Altfahrzeuge"⟩,
  ⟨10, 1, 0, .inKraft, .stichtag, ⟨2004, 1, 1⟩, "§§ 237a, 242, 243, 266, 267"⟩,
  ⟨10, 1, 0, .anwendung, .gjBeginnNach, ⟨2003, 12, 31⟩, "§§ 237a, 242, 243, 266, 267"⟩,
  ⟨11, 1, 0, .inKraft, .stichtag, ⟨2005, 1, 1⟩, "BGBl I 161/2004"⟩,
  ⟨11, 2, 0, .anwendung, .gjBeginnNach, ⟨2004, 12, 31⟩, "BGBl I 161/2004"⟩,
  ⟨11, 4, 0, .ausserKraft, .ausserKraftMitAblauf, ⟨2004, 12, 31⟩, "§§ 248, 260 Abs 3"⟩,
  ⟨13, 1, 0, .inKraft, .stichtag, ⟨2006, 1, 1⟩, "§§ 268, 270, 271, 271a, 275"⟩,
  ⟨13, 1, 0, .anwendung, .gjBeginnNach, ⟨2005, 12, 31⟩, "§§ 268, 270, 271, 271a, 275"⟩,
  ⟨13, 2, 0, .anwendung, .handlungNach, ⟨2005, 12, 31⟩, "§ 275 in anderen Prüfungen"⟩,
  ⟨13, 3, 0, .anwendung, .gjBeginnNach, ⟨2007, 12, 31⟩, "§ 271 Abs 2 Z 3 unter 20 %"⟩,
  ⟨14, 1, 0, .inKraft, .stichtag, ⟨2007, 1, 1⟩, "HaRÄG"⟩,
  ⟨14, 2, 0, .ausserKraft, .ausserKraftMitAblauf, ⟨2006, 12, 31⟩, "HaRÄG Aufhebungen"⟩,
  ⟨14, 3, 0, .bisherigesRecht, .handlungVor, ⟨2007, 1, 1⟩, "bisheriges Recht für frühere Sachverhalte"⟩,
  ⟨14, 4, 0, .inKraft, .stichtag, ⟨2006, 1, 1⟩, "§§ 270, 271a, 275"⟩,
  ⟨15, 1, 0, .inKraft, .stichtag, ⟨2006, 5, 20⟩, "§§ 243a, 267 Abs 3a"⟩,
  ⟨15, 1, 0, .anwendung, .gjBeginnNach, ⟨2005, 12, 31⟩, "§§ 243a, 267 Abs 3a"⟩,
  ⟨16, 1, 0, .inKraft, .stichtag, ⟨2007, 1, 1⟩, "§§ 32, 189"⟩,
  ⟨16, 2, 1, .inKraft, .stichtag, ⟨2006, 7, 1⟩, "§§ 277, 281, 283"⟩,
  ⟨16, 2, 2, .anwendung, .gjEndeAb, ⟨2007, 12, 31⟩, "§ 277 Abs 6 Satz 1 bis 3"⟩,
  ⟨17, 1, 0, .inKraft, .stichtag, ⟨2007, 12, 15⟩, "BGBl I 72/2007"⟩,
  ⟨18, 1, 0, .inKraft, .stichtag, ⟨2008, 6, 1⟩, "URÄG 2008"⟩,
  ⟨18, 2, 0, .anwendung, .handlungNach, ⟨2008, 5, 31⟩, "§ 38 Abs 5a"⟩,
  ⟨18, 3, 0, .bisherigesRecht, .handlungVor, ⟨2008, 6, 1⟩, "Unternehmensübergänge durch Pacht, Leihe, Fruchtnießung"⟩,
  ⟨18, 4, 0, .anwendung, .gjBeginnNach, ⟨2007, 12, 31⟩, "§§ 221, 246"⟩,
  ⟨18, 6, 0, .anwendung, .gjBeginnNach, ⟨2008, 12, 31⟩, "§§ 222, 237, 242 u. a."⟩,
  ⟨18, 7, 1, .anwendung, .gjBeginnNach, ⟨2008, 12, 31⟩, "§§ 268 bis 275"⟩,
  ⟨18, 7, 2, .anwendung, .gjBeginnNach, ⟨2011, 12, 31⟩, "§ 271 Abs 2 Z 3, Abs 4, Prüfer mit Sechsjahresabstand"⟩,
  ⟨18, 8, 0, .anwendung, .handlungNach, ⟨2008, 5, 31⟩, "§§ 271c, 451 (Verträge)"⟩,
  ⟨18, 9, 0, .bisherigesRecht, .handlungVor, ⟨2008, 6, 1⟩, "Verträge zu §§ 271c, 451"⟩,
  ⟨19, 1, 0, .inKraft, .stichtag, ⟨2009, 8, 1⟩, "AktRÄG 2009"⟩,
  ⟨19, 2, 0, .anwendung, .gjBeginnNach, ⟨2009, 12, 31⟩, "§ 243b Abs 2"⟩,
  ⟨20, 1, 0, .inKraft, .stichtag, ⟨2010, 1, 1⟩, "§ 189"⟩,
  ⟨20, 1, 0, .anwendung, .gjBeginnNach, ⟨2009, 12, 31⟩, "§ 189"⟩,
  ⟨21, 1, 0, .inKraft, .stichtag, ⟨2010, 1, 1⟩, "BGBl I 140/2009"⟩,
  ⟨21, 1, 0, .anwendung, .gjBeginnNach, ⟨2009, 12, 31⟩, "BGBl I 140/2009"⟩,
  ⟨21, 2, 0, .anwendung, .gjBeginnAb, ⟨2010, 1, 1⟩, "Aktivposten § 198 Abs 3 (neues Recht für Posten, die erst ab dann ausgewiesen werden)"⟩,
  ⟨22, 1, 0, .inKraft, .stichtag, ⟨2010, 8, 1⟩, "IRÄG 2010, §§ 888, 889"⟩,
  ⟨22, 2, 0, .anwendung, .handlungNach, ⟨2010, 6, 30⟩, "§ 144 Abs 1 (Insolvenzeröffnung)"⟩,
  ⟨23, 1, 0, .inKraft, .stichtag, ⟨2011, 1, 1⟩, "§ 283"⟩,
  ⟨23, 2, 0, .anwendung, .handlungNach, ⟨2011, 1, 1⟩, "§ 283 (Verstöße)"⟩,
  ⟨24, 1, 0, .inKraft, .stichtag, ⟨2012, 7, 1⟩, "§§ 241, 243b"⟩,
  ⟨24, 1, 0, .anwendung, .gjBeginnNach, ⟨2011, 12, 31⟩, "§§ 241, 243b"⟩,
  ⟨25, 1, 0, .inKraft, .stichtag, ⟨2013, 3, 16⟩, "ZaVerzG"⟩,
  ⟨25, 2, 0, .anwendung, .handlungAb, ⟨2013, 3, 16⟩, "ZaVerzG (Verträge)"⟩,
  ⟨25, 3, 0, .bisherigesRecht, .handlungVor, ⟨2013, 3, 16⟩, "Verträge vor dem ZaVerzG"⟩,
  ⟨26, 1, 0, .inKraft, .stichtag, ⟨2015, 1, 1⟩, "GesbR-RG"⟩,
  ⟨26, 2, 0, .ausserKraft, .ausserKraftMitAblauf, ⟨2014, 12, 31⟩, "§§ 129 Abs 3, 136"⟩,
  ⟨26, 3, 0, .bisherigesRecht, .handlungVor, ⟨2015, 1, 1⟩, "bisheriges Recht für frühere Sachverhalte"⟩,
  ⟨28, 1, 0, .inKraft, .stichtag, ⟨2015, 7, 20⟩, "RÄG 2014"⟩,
  ⟨28, 2, 0, .anwendung, .gjBeginnNach, ⟨2015, 12, 31⟩, "RÄG 2014"⟩,
  ⟨28, 3, 0, .ausserKraft, .ausserKraftMitAblauf, ⟨2015, 7, 19⟩, "§§ 205, 208 u. a."⟩,
  ⟨28, 4, 0, .bisherigesRecht, .gjBeginnVor, ⟨2016, 1, 1⟩, "Fassung vor dem RÄG 2014"⟩,
  ⟨28, 5, 0, .anwendung, .gjBeginnNach, ⟨2014, 12, 31⟩, "§§ 243c, 267b freiwillig"⟩,
  ⟨30, 2, 0, .anwendung, .gjBeginnNach, ⟨2015, 12, 31⟩, "§ 203 Abs 3 (Herstellungsbeginn)"⟩,
  ⟨30, 3, 0, .bisherigesRecht, .handlungVor, ⟨2016, 1, 1⟩, "§ 203 Abs 3 alt (Herstellungsvorgang begonnen)"⟩,
  ⟨30, 4, 0, .anwendung, .handlungNach, ⟨2015, 12, 31⟩, "§§ 203 Abs 5, 261 (Bildung des Firmenwerts)"⟩,
  ⟨30, 5, 0, .bisherigesRecht, .handlungVor, ⟨2016, 1, 1⟩, "§§ 203 Abs 5, 261 alt (Firmenwert gebildet)"⟩,
  ⟨37, 1, 0, .anwendung, .handlungNach, ⟨2015, 7, 19⟩, "§§ 283 bis 285 (Verstöße)"⟩,
  ⟨37, 2, 0, .anwendung, .handlungAb, ⟨2015, 7, 20⟩, "Stundung und Nachlass"⟩,
  ⟨38, 1, 0, .anwendung, .gjBeginnNach, ⟨2015, 12, 31⟩, "§§ 269, 270, 274"⟩,
  ⟨38, 2, 0, .ausserKraft, .ausserKraftMitAblauf, ⟨2015, 7, 19⟩, "§ 268 Abs 3"⟩,
  ⟨40, 1, 0, .inKraft, .stichtag, ⟨2015, 1, 1⟩, "§ 131"⟩,
  ⟨41, 1, 0, .inKraft, .stichtag, ⟨2016, 1, 1⟩, "§ 235 Abs 1"⟩,
  ⟨42, 1, 0, .inKraft, .stichtag, ⟨2015, 7, 20⟩, "BGBl I 43/2016"⟩,
  ⟨42, 1, 0, .anwendung, .gjBeginnNach, ⟨2015, 12, 31⟩, "BGBl I 43/2016 (nach Abs 28)"⟩,
  ⟨43, 1, 0, .inKraft, .stichtag, ⟨2016, 6, 17⟩, "APRÄG 2016"⟩,
  ⟨43, 2, 0, .inKraft, .stichtag, ⟨2016, 10, 1⟩, "§ 271 Abs 2 Z 3, Abs 4"⟩,
  ⟨43, 3, 0, .anwendung, .gjBeginnNach, ⟨2016, 6, 16⟩, "§§ 269 Abs 2, 271c, 275 Abs 1"⟩,
  ⟨43, 4, 0, .anwendung, .gjBeginnNach, ⟨2016, 6, 16⟩, "§ 271a Abs 1 Z 4"⟩,
  ⟨44, 1, 0, .inKraft, .stichtag, ⟨2016, 12, 6⟩, "NaDiVeG"⟩,
  ⟨44, 2, 0, .anwendung, .gjBeginnNach, ⟨2016, 12, 31⟩, "NaDiVeG"⟩,
  ⟨46, 1, 0, .inKraft, .stichtag, ⟨2018, 1, 3⟩, "BGBl I 107/2017"⟩,
  ⟨47, 1, 0, .inKraft, .stichtag, ⟨2018, 1, 3⟩, "BGBl I 17/2018"⟩,
  ⟨48, 1, 0, .inKraft, .stichtag, ⟨2018, 8, 1⟩, "§ 32"⟩,
  ⟨49, 1, 0, .inKraft, .stichtag, ⟨2019, 7, 1⟩, "§§ 196a, 211, 278"⟩,
  ⟨49, 2, 0, .anwendung, .gjBeginnNach, ⟨2018, 12, 31⟩, "§§ 196a, 211, 278"⟩,
  ⟨50, 1, 0, .inKraft, .stichtag, ⟨2019, 6, 10⟩, "§§ 242, 243c"⟩,
  ⟨50, 2, 0, .anwendung, .gjBeginnNach, ⟨2019, 6, 10⟩, "Angaben dürfen unterbleiben"⟩,
  ⟨51, 1, 0, .inKraft, .stichtag, ⟨2019, 6, 10⟩, "§§ 242, 243c"⟩,
  ⟨51, 2, 0, .anwendung, .gjBeginnNach, ⟨2019, 6, 10⟩, "Angaben dürfen unterbleiben"⟩,
  ⟨52, 1, 0, .inKraft, .stichtag, ⟨2021, 7, 1⟩, "GREx"⟩,
  ⟨52, 2, 0, .ausserKraft, .ausserKraftMitAblauf, ⟨2021, 6, 30⟩, "§ 135"⟩,
  ⟨53, 1, 0, .inKraft, .stichtag, ⟨2022, 12, 1⟩, "GesDigG 2022"⟩,
  ⟨53, 2, 0, .ausserKraft, .ausserKraftMitAblauf, ⟨2022, 11, 30⟩, "§ 277 Abs 7"⟩,
  ⟨53, 3, 0, .anwendung, .gjBeginnNach, ⟨2022, 11, 30⟩, "§§ 277, 280, 280a"⟩,
  ⟨54, 1, 0, .inKraft, .stichtag, ⟨2023, 12, 31⟩, "§§ 198, 238"⟩,
  ⟨54, 1, 0, .anwendung, .gjEndeAb, ⟨2023, 11, 30⟩, "§§ 198, 238"⟩,
  ⟨55, 1, 0, .inKraft, .stichtag, ⟨2025, 1, 1⟩, "§ 32 Abs 1"⟩,
  ⟨55, 2, 0, .ausserKraft, .ausserKraftMitAblauf, ⟨2024, 12, 31⟩, "§ 14 Abs 1 Satz 4"⟩,
  ⟨56, 1, 0, .inKraft, .stichtag, ⟨2026, 6, 30⟩, "§§ 243c, 284"⟩,
  ⟨56, 2, 0, .anwendung, .gjBeginnNach, ⟨2026, 6, 29⟩, "§ 243c Abs 2"⟩,
  ⟨57, 1, 0, .inKraft, .stichtag, ⟨2026, 7, 30⟩, "ESAP-JuG"⟩,
  ⟨58, 1, 0, .inKraft, .stichtag, ⟨2027, 1, 1⟩, "§ 189 Abs 1 Z 3, Abs 2 Z 2 (BuAnpG)"⟩,
  ⟨58, 1, 0, .anwendung, .gjBeginnAb, ⟨2027, 1, 1⟩, "§ 189 Abs 1 Z 3, Abs 2 Z 2 (BuAnpG)"⟩
]

/-! ## Die Abfrage -/

/-- Die Angaben zum Fall; `none`: nicht bekannt. -/
structure Fall where
  tag : Option Datum
  gjBeginn : Option Datum
  gjEnde : Option Datum
  handlung : Option Datum
  deriving Repr

/-- Ein Fall ohne Angaben. -/
def leer : Fall := ⟨none, none, none, none⟩

inductive Anwendung where
  | ja
  | nein
  /-- Der für die Anknüpfung maßgebende Tag ist nicht angegeben. -/
  | angabeFehlt
  | nichtInTabelle
  /-- Die Zeile ordnet nicht an, was diese Abfrage fragt (außer Kraft oder altes Recht). -/
  | andereAbfrage
  deriving DecidableEq, Repr

def bewerte (w : Bool) : Anwendung := if w then .ja else .nein

/-- Die Anknüpfung einer Zeile am Fall. -/
def pruefe (z : Zeile) (f : Fall) : Anwendung :=
  let mit (o : Option Datum) (p : Datum → Bool) : Anwendung :=
    match o with
    | none => .angabeFehlt
    | some d => bewerte (p d)
  match z.anknuepfung with
  | .stichtag => mit f.tag fun d => Datum.le z.datum d
  | .ausserKraftMitAblauf => mit f.tag fun d => Datum.le d z.datum
  | .gjBeginnNach => mit f.gjBeginn fun d => Datum.lt z.datum d
  | .gjBeginnAb => mit f.gjBeginn fun d => Datum.le z.datum d
  | .gjEndeNach => mit f.gjEnde fun d => Datum.lt z.datum d
  | .gjEndeAb => mit f.gjEnde fun d => Datum.le z.datum d
  | .handlungNach => mit f.handlung fun d => Datum.lt z.datum d
  | .handlungAb => mit f.handlung fun d => Datum.le z.datum d
  | .gjBeginnVor => mit f.gjBeginn fun d => Datum.lt d z.datum
  | .handlungVor => mit f.handlung fun d => Datum.lt d z.datum

/-- Die Antwort einer bestimmten Zeile.

@key 10001702/p906/abs1
@key 10001702/p906/abs2
@key 10001702/p906/abs3
@key 10001702/p906/abs4/satz1
@key 10001702/p906/abs5
@key 10001702/p906/abs6/satz1
@key 10001702/p906/abs6/satz2
@key 10001702/p906/abs6/satz4
@key 10001702/p906/abs7
@key 10001702/p906/abs8/satz1
@key 10001702/p906/abs10
@key 10001702/p906/abs11/satz1
@key 10001702/p906/abs11/satz2
@key 10001702/p906/abs11/satz4
@key 10001702/p906/abs13/satz1
@key 10001702/p906/abs13/satz2
@key 10001702/p906/abs13/satz3
@key 10001702/p906/abs14/satz1
@key 10001702/p906/abs14/satz2
@key 10001702/p906/abs14/satz3
@key 10001702/p906/abs14/satz4
@key 10001702/p906/abs15
@key 10001702/p906/abs16/satz1
@key 10001702/p906/abs16/satz2
@key 10001702/p906/abs17
@key 10001702/p906/abs18/satz1
@key 10001702/p906/abs18/satz2
@key 10001702/p906/abs18/satz3
@key 10001702/p906/abs18/satz4
@key 10001702/p906/abs18/satz6
@key 10001702/p906/abs18/satz7
@key 10001702/p906/abs18/satz8
@key 10001702/p906/abs18/satz9
@key 10001702/p906/abs19/satz1
@key 10001702/p906/abs19/satz2
@key 10001702/p906/abs20/satz1
@key 10001702/p906/abs21/satz1
@key 10001702/p906/abs21/satz2
@key 10001702/p906/abs22/satz1
@key 10001702/p906/abs22/satz2
@key 10001702/p906/abs23/satz1
@key 10001702/p906/abs23/satz2
@key 10001702/p906/abs24
@key 10001702/p906/abs25/satz1
@key 10001702/p906/abs25/satz2
@key 10001702/p906/abs25/satz3
@key 10001702/p906/abs26/satz1
@key 10001702/p906/abs26/satz2
@key 10001702/p906/abs26/satz3
@key 10001702/p906/abs28/satz1
@key 10001702/p906/abs28/satz2
@key 10001702/p906/abs28/satz3
@key 10001702/p906/abs28/satz4
@key 10001702/p906/abs28/satz5
@key 10001702/p906/abs30/satz2
@key 10001702/p906/abs30/satz3
@key 10001702/p906/abs30/satz4
@key 10001702/p906/abs30/satz5
@key 10001702/p906/abs37/satz1
@key 10001702/p906/abs37/satz2
@key 10001702/p906/abs38/satz1
@key 10001702/p906/abs38/satz2
@key 10001702/p906/abs40
@key 10001702/p906/abs41/satz1
@key 10001702/p906/abs42
@key 10001702/p906/abs43/satz1
@key 10001702/p906/abs43/satz2
@key 10001702/p906/abs43/satz3
@key 10001702/p906/abs44/satz1
@key 10001702/p906/abs44/satz2
@key 10001702/p906/abs46
@key 10001702/p906/abs47
@key 10001702/p906/abs48
@key 10001702/p906/abs49/satz1
@key 10001702/p906/abs49/satz2
@key 10001702/p906/abs50/satz1
@key 10001702/p906/abs50/satz2
@key 10001702/p906/abs51/satz1
@key 10001702/p906/abs51/satz2
@key 10001702/p906/abs52/satz1
@key 10001702/p906/abs52/satz2
@key 10001702/p906/abs53/satz1
@key 10001702/p906/abs53/satz2
@key 10001702/p906/abs53/satz3
@key 10001702/p906/abs54
@key 10001702/p906/abs55/satz1
@key 10001702/p906/abs55/satz2
@key 10001702/p906/abs56/satz1
@key 10001702/p906/abs56/satz2
@key 10001702/p906/abs57/satz1 -/
def antwort (abs satz teil : Nat) (art : Art) (f : Fall) : Anwendung :=
  match tabelle.find? fun z => z.abs == abs && z.satz == satz && z.teil == teil && z.art == art with
  | some z => pruefe z f
  | none => .nichtInTabelle

/-- Ist die Neufassung anzuwenden? Gibt es eine Zeile zur erstmaligen Anwendung, entscheidet sie, sonst das Inkrafttreten. ‚In Kraft‘ heißt nicht, dass die erstmalige Anwendung schon eingetreten ist. Ordnet die Stelle nur ein Außerkrafttreten oder altes Recht an, ist das eine andere Frage. -/
def neufassungAnwendbar (abs satz teil : Nat) (f : Fall) : Anwendung :=
  let gibt (a : Art) : Bool := tabelle.any fun z => z.abs == abs && z.satz == satz && z.teil == teil && z.art == a
  if gibt .anwendung then antwort abs satz teil .anwendung f
  else if gibt .inKraft then antwort abs satz teil .inKraft f
  else if tabelle.any (fun z => z.abs == abs && z.satz == satz && z.teil == teil) then .andereAbfrage
  else .nichtInTabelle

/-- Gilt das bisherige Recht weiter (‚ja‘)? Fragt die Zeilen, die für Sachverhalte vor einem Tag das alte Recht anordnen. -/
def bisherigesRechtAnwendbar (abs satz : Nat) (f : Fall) : Anwendung := antwort abs satz 0 .bisherigesRecht f

/-- Ist die aufgehobene Bestimmung noch in Geltung (‚ja‘)? Fragt die Zeilen zum Außerkrafttreten. -/
def aufgehobenNochInGeltung (abs satz : Nat) (f : Fall) : Anwendung := antwort abs satz 0 .ausserKraft f

/-- § 906 Abs 12 Satz 1: Art 4 der IAS-Verordnung müssen Unternehmen, von denen lediglich Schuldtitel an einem geregelten Markt zugelassen sind, erst für nach dem 31. Dezember 2006 beginnende Geschäftsjahre anwenden; für andere sagt der Satz nichts.

@key 10001702/p906/abs12/satz1 -/
def iasArt4Anwendbar (lediglichSchuldtitelZugelassen : Wertung) (gjBeginn : Datum) : Wertung :=
  if lediglichSchuldtitelZugelassen = .ja then Wertung.ofBool (Datum.lt ⟨2006, 12, 31⟩ gjBeginn) else .offen

/-- § 906 Abs 6 Satz 4 zweiter Halbsatz: Bei Verweisen auf § 275 in anderen Prüfungen tritt für Berichte, die nach dem 31. Dezember 2002 und bis zum 31. Dezember 2006 erstattet werden, an die Stelle von zwei Millionen Euro eine Million Euro (in Cent). `none`: der Halbsatz ersetzt nichts.

@key 10001702/p906/abs6/satz4 -/
def hoechstbetragAndererPruefungCent (bericht : Datum) : Option Nat :=
  if Datum.lt ⟨2002, 12, 31⟩ bericht && Datum.le bericht ⟨2006, 12, 31⟩ then some 100000000 else none

/-- § 906 Abs 23 Satz 5: § 283 alt bei Säumnissen vor 2011. Nach RS0127226 sind nur Altfälle mit damals anhängigem Zwangsstrafenverfahren gemeint; ohne ein solches sagt das Modell nichts (nach dem Wortlaut allein genügte die Säumnis vor 2011).

@key 10001702/p906/abs23/satz5 -/
def paragraf283AltAnwendbar (saeumnis : Datum) (verfahrenDamalsAnhaengig : Wertung) : Wertung :=
  if Datum.lt saeumnis ⟨2011, 1, 1⟩ && verfahrenDamalsAnhaengig = .ja then .ja else .offen

/-! ## Sonderregeln, die heute noch wirken können -/

inductive GesbRFassung where
  /-- §§ 109, 119, 121 in der Fassung des GesbR-Reformgesetzes. -/
  | neu
  | bisher
  /-- Der Gesellschaftsvertrag regelt die Frage; er geht vor (§ 108). -/
  | gesellschaftsvertrag
  /-- Abs 27 erfasst nur vor dem 1. Jänner 2015 errichtete Gesellschaften. -/
  | nichtNachAbs27
  | offen
  deriving DecidableEq, Repr

/-- § 906 Abs 27: Gewinn- und Kontenregeln (§§ 109, 119, 121) für Altgesellschaften: ab 1. Juli 2016 neu, wenn bis zum Ablauf des 30. Juni 2016 niemand die Beibehaltung erklärt hat; ab 1. Jänner 2022 jedenfalls. Vertragliche Abreden gehen vor.

@key 10001702/p906/abs27/satz1
@key 10001702/p906/abs27/satz2 -/
def gesbrFassung (errichtet tag : Datum) (vertragRegelt : Wertung) (beibehaltungErklaertAm : Option Datum) : GesbRFassung :=
  if !Datum.lt errichtet ⟨2015, 1, 1⟩ then .nichtNachAbs27
  else match vertragRegelt with
    | .ja => .gesellschaftsvertrag
    | .offen => .offen
    | .nein =>
      if Datum.le ⟨2022, 1, 1⟩ tag then .neu
      else if Datum.lt tag ⟨2016, 7, 1⟩ then .bisher
      else match beibehaltungErklaertAm with
        | some e => if Datum.le e ⟨2016, 6, 30⟩ then .bisher else .neu
        | none => .neu

/-- § 906 Abs 30 Satz 1: Ein früher nicht aktiviertes Disagio wird auch nicht nachaktiviert, solange die Verbindlichkeit ausgewiesen wird.

@key 10001702/p906/abs30/satz1 -/
def disagioAktivierungUnterbleibt (damalsNichtAktiviert verbindlichkeitNochAusgewiesen : Wertung) : Wertung :=
  Wertung.und damalsNichtAktiviert verbindlichkeitNochAusgewiesen

/-- § 906 Abs 35 Satz 1: Die alte Kapitalkonsolidierung darf beibehalten, wer sie in vor 2016 begonnenen Geschäftsjahren angewandt hat; für andere sagt der Satz nichts.

@key 10001702/p906/abs35/satz1 -/
def alteKonsolidierungBeibehaltbar (angewandtInGeschaeftsjahrVor2016 : Wertung) : Wertung :=
  if angewandtInGeschaeftsjahrVor2016 = .ja then .ja else .offen

/-- § 906 Abs 41 Satz 2: Die neuen Regeln des § 235 Abs 1 (Z 2 und 3 bei Umgründungen, sonst Vermögensübergänge nach § 142) gelten für nach dem 31. Mai 2015 beschlossene bzw. stattfindende Vorgänge und Ausschüttungsbeschlüsse nach dem 31. Dezember 2015.

@key 10001702/p906/abs41/satz2 -/
def paragraf235Anwendbar (vorgang ausschuettungsbeschluss : Datum) : Bool :=
  Datum.lt ⟨2015, 5, 31⟩ vorgang && Datum.lt ⟨2015, 12, 31⟩ ausschuettungsbeschluss

/-- § 906 Abs 43 Satz 4: Eine vor der Anwendbarkeit erfolgte Unterbrechung der Prüfungstätigkeit für zumindest zwei Geschäftsjahre gilt wie eine dreijährige.

@key 10001702/p906/abs43/satz4 -/
def unterbrechungGleichDreijaehrig (geschaeftsjahreUnterbrochenVorAnwendbarkeit : Nat) : Wertung :=
  if 2 ≤ geschaeftsjahreUnterbrochenVorAnwendbarkeit then .ja else .offen

/-- § 906 Abs 57 Satz 2: § 190 Abs 5 gilt auch für Unterlagen, deren Aufbewahrungsfrist am Tag des Inkrafttretens (30. Juli 2026) noch nicht abgelaufen ist.

@key 10001702/p906/abs57/satz2 -/
def unterlagenErfasst190 (aufbewahrungsfristEnde : Datum) : Bool := Datum.le ⟨2026, 7, 30⟩ aufbewahrungsfristEnde

/-- § 906 Abs 57 Satz 3: Die Übermittlungspflicht nach § 281a gilt für Unterlagen, deren gesetzliche Einreichfrist nach dem 10. Jänner 2028 endet.

@key 10001702/p906/abs57/satz3 -/
def uebermittlung281aPflicht (einreichfristEnde : Datum) : Bool := Datum.lt ⟨2028, 1, 10⟩ einreichfristEnde

/-- § 906 Abs 58 Satz 2: Für den Eintritt und den Entfall der Rechtsfolgen des § 189 Abs 1 Z 3 gelten die neuen Werte auch für
    Beobachtungszeiträume vor dem 1. Jänner 2027, wenn das Geschäftsjahr, um dessen Rechtsfolgen es geht, am oder nach dem 1. Jänner
    2027 beginnt (Satz 1). Die Werte selbst (§ 189 in der neuen Fassung) rechnet `UGB.Rechnungslegung.pflicht`, nicht dieses Modul.

@key 10001702/p906/abs58/satz2 -/
def neueSchwellenwerteAuchFuerFruehereBeobachtung (beginnGeschaeftsjahr : Datum) : Bool :=
  Datum.le ⟨2027, 1, 1⟩ beginnGeschaeftsjahr

/-- **Befund (§ 906 Abs 58):** Die neuen Werte gelten für Geschäftsjahre, die am 1. Jänner 2027 oder später beginnen, nicht für das am
    31. Dezember 2026 begonnene.

@key 10001702/p906/abs58/satz1 -/
theorem buanpg_abs58 :
    antwort 58 1 0 .inKraft { leer with tag := some ⟨2026, 12, 31⟩ } = .nein ∧
    antwort 58 1 0 .inKraft { leer with tag := some ⟨2027, 1, 1⟩ } = .ja ∧
    antwort 58 1 0 .anwendung { leer with gjBeginn := some ⟨2026, 12, 31⟩ } = .nein ∧
    antwort 58 1 0 .anwendung { leer with gjBeginn := some ⟨2027, 1, 1⟩ } = .ja ∧
    neueSchwellenwerteAuchFuerFruehereBeobachtung ⟨2026, 12, 31⟩ = false ∧
    neueSchwellenwerteAuchFuerFruehereBeobachtung ⟨2027, 1, 1⟩ = true := by decide +kernel

/-! ## Sätze -/

/-- **Befund (§ 906):** Ein fehlender Tag führt zu keiner Antwort, eine unbekannte Zeile ebenfalls nicht. -/
theorem ohne_angaben :
    neufassungAnwendbar 2 1 0 leer = .angabeFehlt ∧ neufassungAnwendbar 99 1 0 leer = .nichtInTabelle ∧
      neufassungAnwendbar 2 99 0 leer = .nichtInTabelle ∧ bisherigesRechtAnwendbar 99 1 leer = .nichtInTabelle ∧
      neufassungAnwendbar 1 1 0 { leer with tag := some ⟨1999, 1, 1⟩ } = .ja ∧
      neufassungAnwendbar 26 2 0 { leer with tag := some ⟨2014, 12, 31⟩ } = .andereAbfrage ∧
      neufassungAnwendbar 26 3 0 { leer with handlung := some ⟨2014, 12, 31⟩ } = .andereAbfrage ∧
      aufgehobenNochInGeltung 26 2 { leer with tag := some ⟨2014, 12, 31⟩ } = .ja ∧
      aufgehobenNochInGeltung 26 2 { leer with tag := some ⟨2015, 1, 1⟩ } = .nein ∧
      neufassungAnwendbar 11 2 0 { leer with gjBeginn := some ⟨2005, 1, 1⟩ } = .ja ∧
      neufassungAnwendbar 11 2 0 { leer with gjBeginn := some ⟨2004, 12, 31⟩ } = .nein := by decide +kernel

/-- **Befund:** In Kraft ist nicht dasselbe wie anzuwenden: § 243b Abs 2 trat am 1. 8. 2009 in Kraft, ist aber erst auf nach 2009 beginnende Geschäftsjahre anzuwenden. -/
theorem inKraft_ist_nicht_anwendbar :
    antwort 19 1 0 .inKraft { leer with tag := some ⟨2009, 8, 1⟩, gjBeginn := some ⟨2009, 9, 1⟩ } = .ja ∧
      antwort 19 2 0 .anwendung { leer with tag := some ⟨2009, 8, 1⟩, gjBeginn := some ⟨2009, 9, 1⟩ } = .nein := by decide +kernel

/-- **Befund (§ 906 Abs 27):** Altgesellschaften wechseln am 1. 7. 2016, wenn niemand widersprochen hat, spätestens 2022. -/
theorem gesbr_abs27 :
    gesbrFassung ⟨2014, 12, 31⟩ ⟨2016, 6, 30⟩ .nein none = .bisher ∧
      gesbrFassung ⟨2014, 12, 31⟩ ⟨2016, 7, 1⟩ .nein none = .neu ∧
      gesbrFassung ⟨2014, 12, 31⟩ ⟨2016, 7, 1⟩ .nein (some ⟨2016, 6, 30⟩) = .bisher ∧
      gesbrFassung ⟨2014, 12, 31⟩ ⟨2016, 7, 1⟩ .nein (some ⟨2016, 7, 1⟩) = .neu ∧
      gesbrFassung ⟨2014, 12, 31⟩ ⟨2021, 12, 31⟩ .nein (some ⟨2016, 6, 30⟩) = .bisher ∧
      gesbrFassung ⟨2014, 12, 31⟩ ⟨2022, 1, 1⟩ .nein (some ⟨2016, 6, 30⟩) = .neu ∧
      gesbrFassung ⟨2014, 12, 31⟩ ⟨2022, 1, 1⟩ .ja none = .gesellschaftsvertrag ∧
      gesbrFassung ⟨2014, 12, 31⟩ ⟨2022, 1, 1⟩ .offen none = .offen ∧
      gesbrFassung ⟨2015, 1, 1⟩ ⟨2022, 1, 1⟩ .nein none = .nichtNachAbs27 := by decide +kernel

/-- **Befund (§ 906 Abs 30, 35, 41, 43, 57):** Die Sonderregeln mit ihren Grenzen. -/
theorem sonderregeln_906 :
    disagioAktivierungUnterbleibt .ja .ja = .ja ∧ disagioAktivierungUnterbleibt .ja .nein = .nein ∧
      alteKonsolidierungBeibehaltbar .ja = .ja ∧ alteKonsolidierungBeibehaltbar .nein = .offen ∧
      paragraf235Anwendbar ⟨2015, 6, 1⟩ ⟨2016, 1, 1⟩ = true ∧ paragraf235Anwendbar ⟨2015, 5, 31⟩ ⟨2016, 1, 1⟩ = false ∧
      paragraf235Anwendbar ⟨2015, 6, 1⟩ ⟨2015, 12, 31⟩ = false ∧
      unterbrechungGleichDreijaehrig 2 = .ja ∧ unterbrechungGleichDreijaehrig 1 = .offen ∧
      unterlagenErfasst190 ⟨2026, 7, 30⟩ = true ∧ unterlagenErfasst190 ⟨2026, 7, 29⟩ = false ∧
      uebermittlung281aPflicht ⟨2028, 1, 10⟩ = false ∧ uebermittlung281aPflicht ⟨2028, 1, 11⟩ = true := by decide +kernel

/-- Grenztage beider Seiten (Teil 1). -/
theorem grenztage_906_1 :
    antwort 1 1 0 .inKraft { leer with tag := some ⟨1998, 12, 31⟩ } = .nein ∧
    antwort 1 1 0 .inKraft { leer with tag := some ⟨1999, 1, 1⟩ } = .ja ∧
    antwort 2 1 0 .anwendung { leer with gjBeginn := some ⟨1999, 12, 31⟩ } = .nein ∧
    antwort 2 1 0 .anwendung { leer with gjBeginn := some ⟨2000, 1, 1⟩ } = .ja ∧
    antwort 3 1 0 .inKraft { leer with tag := some ⟨2001, 12, 31⟩ } = .nein ∧
    antwort 3 1 0 .inKraft { leer with tag := some ⟨2002, 1, 1⟩ } = .ja ∧
    antwort 4 1 0 .inKraft { leer with tag := some ⟨2001, 4, 30⟩ } = .nein ∧
    antwort 4 1 0 .inKraft { leer with tag := some ⟨2001, 5, 1⟩ } = .ja ∧
    antwort 5 1 0 .inKraft { leer with tag := some ⟨2001, 4, 30⟩ } = .nein ∧
    antwort 5 1 0 .inKraft { leer with tag := some ⟨2001, 5, 1⟩ } = .ja ∧
    antwort 5 1 0 .anwendung { leer with gjEnde := some ⟨2001, 5, 1⟩ } = .nein ∧
    antwort 5 1 0 .anwendung { leer with gjEnde := some ⟨2001, 5, 2⟩ } = .ja := by decide +kernel

/-- Grenztage beider Seiten (Teil 2). -/
theorem grenztage_906_2 :
    antwort 6 1 0 .inKraft { leer with tag := some ⟨2001, 12, 31⟩ } = .nein ∧
    antwort 6 1 0 .inKraft { leer with tag := some ⟨2002, 1, 1⟩ } = .ja ∧
    antwort 6 2 1 .anwendung { leer with gjBeginn := some ⟨2005, 12, 31⟩ } = .nein ∧
    antwort 6 2 1 .anwendung { leer with gjBeginn := some ⟨2006, 1, 1⟩ } = .ja ∧
    antwort 6 2 2 .anwendung { leer with gjBeginn := some ⟨2001, 12, 31⟩ } = .nein ∧
    antwort 6 2 2 .anwendung { leer with gjBeginn := some ⟨2002, 1, 1⟩ } = .ja ∧
    antwort 6 4 0 .anwendung { leer with handlung := some ⟨2002, 12, 31⟩ } = .nein ∧
    antwort 6 4 0 .anwendung { leer with handlung := some ⟨2003, 1, 1⟩ } = .ja ∧
    antwort 7 1 0 .inKraft { leer with tag := some ⟨2002, 7, 31⟩ } = .nein ∧
    antwort 7 1 0 .inKraft { leer with tag := some ⟨2002, 8, 1⟩ } = .ja ∧
    antwort 8 1 0 .anwendung { leer with gjEnde := some ⟨2002, 11, 5⟩ } = .nein ∧
    antwort 8 1 0 .anwendung { leer with gjEnde := some ⟨2002, 11, 6⟩ } = .ja := by decide +kernel

/-- Grenztage beider Seiten (Teil 3). -/
theorem grenztage_906_3 :
    antwort 10 1 0 .inKraft { leer with tag := some ⟨2003, 12, 31⟩ } = .nein ∧
    antwort 10 1 0 .inKraft { leer with tag := some ⟨2004, 1, 1⟩ } = .ja ∧
    antwort 10 1 0 .anwendung { leer with gjBeginn := some ⟨2003, 12, 31⟩ } = .nein ∧
    antwort 10 1 0 .anwendung { leer with gjBeginn := some ⟨2004, 1, 1⟩ } = .ja ∧
    antwort 11 1 0 .inKraft { leer with tag := some ⟨2004, 12, 31⟩ } = .nein ∧
    antwort 11 1 0 .inKraft { leer with tag := some ⟨2005, 1, 1⟩ } = .ja ∧
    antwort 11 2 0 .anwendung { leer with gjBeginn := some ⟨2004, 12, 31⟩ } = .nein ∧
    antwort 11 2 0 .anwendung { leer with gjBeginn := some ⟨2005, 1, 1⟩ } = .ja ∧
    antwort 11 4 0 .ausserKraft { leer with tag := some ⟨2004, 12, 31⟩ } = .ja ∧
    antwort 11 4 0 .ausserKraft { leer with tag := some ⟨2005, 1, 1⟩ } = .nein := by decide +kernel

/-- Grenztage beider Seiten (Teil 4). -/
theorem grenztage_906_4 :
    antwort 13 1 0 .inKraft { leer with tag := some ⟨2005, 12, 31⟩ } = .nein ∧
    antwort 13 1 0 .inKraft { leer with tag := some ⟨2006, 1, 1⟩ } = .ja ∧
    antwort 13 1 0 .anwendung { leer with gjBeginn := some ⟨2005, 12, 31⟩ } = .nein ∧
    antwort 13 1 0 .anwendung { leer with gjBeginn := some ⟨2006, 1, 1⟩ } = .ja ∧
    antwort 13 2 0 .anwendung { leer with handlung := some ⟨2005, 12, 31⟩ } = .nein ∧
    antwort 13 2 0 .anwendung { leer with handlung := some ⟨2006, 1, 1⟩ } = .ja ∧
    antwort 13 3 0 .anwendung { leer with gjBeginn := some ⟨2007, 12, 31⟩ } = .nein ∧
    antwort 13 3 0 .anwendung { leer with gjBeginn := some ⟨2008, 1, 1⟩ } = .ja ∧
    antwort 14 1 0 .inKraft { leer with tag := some ⟨2006, 12, 31⟩ } = .nein ∧
    antwort 14 1 0 .inKraft { leer with tag := some ⟨2007, 1, 1⟩ } = .ja ∧
    antwort 14 2 0 .ausserKraft { leer with tag := some ⟨2006, 12, 31⟩ } = .ja ∧
    antwort 14 2 0 .ausserKraft { leer with tag := some ⟨2007, 1, 1⟩ } = .nein := by decide +kernel

/-- Grenztage beider Seiten (Teil 5). -/
theorem grenztage_906_5 :
    bisherigesRechtAnwendbar 14 3 { leer with handlung := some ⟨2006, 12, 31⟩ } = .ja ∧
    bisherigesRechtAnwendbar 14 3 { leer with handlung := some ⟨2007, 1, 1⟩ } = .nein ∧
    antwort 14 4 0 .inKraft { leer with tag := some ⟨2005, 12, 31⟩ } = .nein ∧
    antwort 14 4 0 .inKraft { leer with tag := some ⟨2006, 1, 1⟩ } = .ja ∧
    antwort 15 1 0 .inKraft { leer with tag := some ⟨2006, 5, 19⟩ } = .nein ∧
    antwort 15 1 0 .inKraft { leer with tag := some ⟨2006, 5, 20⟩ } = .ja ∧
    antwort 15 1 0 .anwendung { leer with gjBeginn := some ⟨2005, 12, 31⟩ } = .nein ∧
    antwort 15 1 0 .anwendung { leer with gjBeginn := some ⟨2006, 1, 1⟩ } = .ja ∧
    antwort 16 1 0 .inKraft { leer with tag := some ⟨2006, 12, 31⟩ } = .nein ∧
    antwort 16 1 0 .inKraft { leer with tag := some ⟨2007, 1, 1⟩ } = .ja ∧
    antwort 16 2 1 .inKraft { leer with tag := some ⟨2006, 6, 30⟩ } = .nein ∧
    antwort 16 2 1 .inKraft { leer with tag := some ⟨2006, 7, 1⟩ } = .ja := by decide +kernel

/-- Grenztage beider Seiten (Teil 6). -/
theorem grenztage_906_6 :
    antwort 16 2 2 .anwendung { leer with gjEnde := some ⟨2007, 12, 30⟩ } = .nein ∧
    antwort 16 2 2 .anwendung { leer with gjEnde := some ⟨2007, 12, 31⟩ } = .ja ∧
    antwort 17 1 0 .inKraft { leer with tag := some ⟨2007, 12, 14⟩ } = .nein ∧
    antwort 17 1 0 .inKraft { leer with tag := some ⟨2007, 12, 15⟩ } = .ja ∧
    antwort 18 1 0 .inKraft { leer with tag := some ⟨2008, 5, 31⟩ } = .nein ∧
    antwort 18 1 0 .inKraft { leer with tag := some ⟨2008, 6, 1⟩ } = .ja ∧
    antwort 18 2 0 .anwendung { leer with handlung := some ⟨2008, 5, 31⟩ } = .nein ∧
    antwort 18 2 0 .anwendung { leer with handlung := some ⟨2008, 6, 1⟩ } = .ja ∧
    antwort 18 4 0 .anwendung { leer with gjBeginn := some ⟨2007, 12, 31⟩ } = .nein ∧
    antwort 18 4 0 .anwendung { leer with gjBeginn := some ⟨2008, 1, 1⟩ } = .ja ∧
    antwort 18 6 0 .anwendung { leer with gjBeginn := some ⟨2008, 12, 31⟩ } = .nein ∧
    antwort 18 6 0 .anwendung { leer with gjBeginn := some ⟨2009, 1, 1⟩ } = .ja := by decide +kernel

/-- Grenztage beider Seiten (Teil 7). -/
theorem grenztage_906_7 :
    antwort 18 7 1 .anwendung { leer with gjBeginn := some ⟨2008, 12, 31⟩ } = .nein ∧
    antwort 18 7 1 .anwendung { leer with gjBeginn := some ⟨2009, 1, 1⟩ } = .ja ∧
    antwort 18 7 2 .anwendung { leer with gjBeginn := some ⟨2011, 12, 31⟩ } = .nein ∧
    antwort 18 7 2 .anwendung { leer with gjBeginn := some ⟨2012, 1, 1⟩ } = .ja ∧
    antwort 18 8 0 .anwendung { leer with handlung := some ⟨2008, 5, 31⟩ } = .nein ∧
    antwort 18 8 0 .anwendung { leer with handlung := some ⟨2008, 6, 1⟩ } = .ja ∧
    antwort 19 1 0 .inKraft { leer with tag := some ⟨2009, 7, 31⟩ } = .nein ∧
    antwort 19 1 0 .inKraft { leer with tag := some ⟨2009, 8, 1⟩ } = .ja ∧
    antwort 19 2 0 .anwendung { leer with gjBeginn := some ⟨2009, 12, 31⟩ } = .nein ∧
    antwort 19 2 0 .anwendung { leer with gjBeginn := some ⟨2010, 1, 1⟩ } = .ja ∧
    antwort 20 1 0 .inKraft { leer with tag := some ⟨2009, 12, 31⟩ } = .nein ∧
    antwort 20 1 0 .inKraft { leer with tag := some ⟨2010, 1, 1⟩ } = .ja := by decide +kernel

/-- Grenztage beider Seiten (Teil 8). -/
theorem grenztage_906_8 :
    antwort 20 1 0 .anwendung { leer with gjBeginn := some ⟨2009, 12, 31⟩ } = .nein ∧
    antwort 20 1 0 .anwendung { leer with gjBeginn := some ⟨2010, 1, 1⟩ } = .ja ∧
    antwort 21 1 0 .inKraft { leer with tag := some ⟨2009, 12, 31⟩ } = .nein ∧
    antwort 21 1 0 .inKraft { leer with tag := some ⟨2010, 1, 1⟩ } = .ja ∧
    antwort 21 1 0 .anwendung { leer with gjBeginn := some ⟨2009, 12, 31⟩ } = .nein ∧
    antwort 21 1 0 .anwendung { leer with gjBeginn := some ⟨2010, 1, 1⟩ } = .ja ∧
    antwort 21 2 0 .anwendung { leer with gjBeginn := some ⟨2009, 12, 31⟩ } = .nein ∧
    antwort 21 2 0 .anwendung { leer with gjBeginn := some ⟨2010, 1, 1⟩ } = .ja ∧
    antwort 22 1 0 .inKraft { leer with tag := some ⟨2010, 7, 31⟩ } = .nein ∧
    antwort 22 1 0 .inKraft { leer with tag := some ⟨2010, 8, 1⟩ } = .ja ∧
    antwort 22 2 0 .anwendung { leer with handlung := some ⟨2010, 6, 30⟩ } = .nein ∧
    antwort 22 2 0 .anwendung { leer with handlung := some ⟨2010, 7, 1⟩ } = .ja := by decide +kernel

/-- Grenztage beider Seiten (Teil 9). -/
theorem grenztage_906_9 :
    antwort 23 1 0 .inKraft { leer with tag := some ⟨2010, 12, 31⟩ } = .nein ∧
    antwort 23 1 0 .inKraft { leer with tag := some ⟨2011, 1, 1⟩ } = .ja ∧
    antwort 23 2 0 .anwendung { leer with handlung := some ⟨2011, 1, 1⟩ } = .nein ∧
    antwort 23 2 0 .anwendung { leer with handlung := some ⟨2011, 1, 2⟩ } = .ja ∧
    antwort 24 1 0 .inKraft { leer with tag := some ⟨2012, 6, 30⟩ } = .nein ∧
    antwort 24 1 0 .inKraft { leer with tag := some ⟨2012, 7, 1⟩ } = .ja ∧
    antwort 24 1 0 .anwendung { leer with gjBeginn := some ⟨2011, 12, 31⟩ } = .nein ∧
    antwort 24 1 0 .anwendung { leer with gjBeginn := some ⟨2012, 1, 1⟩ } = .ja ∧
    antwort 25 1 0 .inKraft { leer with tag := some ⟨2013, 3, 15⟩ } = .nein ∧
    antwort 25 1 0 .inKraft { leer with tag := some ⟨2013, 3, 16⟩ } = .ja ∧
    antwort 25 2 0 .anwendung { leer with handlung := some ⟨2013, 3, 15⟩ } = .nein ∧
    antwort 25 2 0 .anwendung { leer with handlung := some ⟨2013, 3, 16⟩ } = .ja := by decide +kernel

/-- Grenztage beider Seiten (Teil 10). -/
theorem grenztage_906_10 :
    antwort 26 1 0 .inKraft { leer with tag := some ⟨2014, 12, 31⟩ } = .nein ∧
    antwort 26 1 0 .inKraft { leer with tag := some ⟨2015, 1, 1⟩ } = .ja ∧
    antwort 26 2 0 .ausserKraft { leer with tag := some ⟨2014, 12, 31⟩ } = .ja ∧
    antwort 26 2 0 .ausserKraft { leer with tag := some ⟨2015, 1, 1⟩ } = .nein ∧
    bisherigesRechtAnwendbar 26 3 { leer with handlung := some ⟨2014, 12, 31⟩ } = .ja ∧
    bisherigesRechtAnwendbar 26 3 { leer with handlung := some ⟨2015, 1, 1⟩ } = .nein ∧
    antwort 28 1 0 .inKraft { leer with tag := some ⟨2015, 7, 19⟩ } = .nein ∧
    antwort 28 1 0 .inKraft { leer with tag := some ⟨2015, 7, 20⟩ } = .ja ∧
    antwort 28 2 0 .anwendung { leer with gjBeginn := some ⟨2015, 12, 31⟩ } = .nein ∧
    antwort 28 2 0 .anwendung { leer with gjBeginn := some ⟨2016, 1, 1⟩ } = .ja ∧
    antwort 28 3 0 .ausserKraft { leer with tag := some ⟨2015, 7, 19⟩ } = .ja ∧
    antwort 28 3 0 .ausserKraft { leer with tag := some ⟨2015, 7, 20⟩ } = .nein := by decide +kernel

/-- Grenztage beider Seiten (Teil 11). -/
theorem grenztage_906_11 :
    antwort 28 5 0 .anwendung { leer with gjBeginn := some ⟨2014, 12, 31⟩ } = .nein ∧
    antwort 28 5 0 .anwendung { leer with gjBeginn := some ⟨2015, 1, 1⟩ } = .ja ∧
    antwort 30 2 0 .anwendung { leer with gjBeginn := some ⟨2015, 12, 31⟩ } = .nein ∧
    antwort 30 2 0 .anwendung { leer with gjBeginn := some ⟨2016, 1, 1⟩ } = .ja ∧
    antwort 30 4 0 .anwendung { leer with handlung := some ⟨2015, 12, 31⟩ } = .nein ∧
    antwort 30 4 0 .anwendung { leer with handlung := some ⟨2016, 1, 1⟩ } = .ja ∧
    antwort 37 1 0 .anwendung { leer with handlung := some ⟨2015, 7, 19⟩ } = .nein ∧
    antwort 37 1 0 .anwendung { leer with handlung := some ⟨2015, 7, 20⟩ } = .ja ∧
    antwort 37 2 0 .anwendung { leer with handlung := some ⟨2015, 7, 19⟩ } = .nein ∧
    antwort 37 2 0 .anwendung { leer with handlung := some ⟨2015, 7, 20⟩ } = .ja ∧
    antwort 38 1 0 .anwendung { leer with gjBeginn := some ⟨2015, 12, 31⟩ } = .nein ∧
    antwort 38 1 0 .anwendung { leer with gjBeginn := some ⟨2016, 1, 1⟩ } = .ja := by decide +kernel

/-- Grenztage beider Seiten (Teil 12). -/
theorem grenztage_906_12 :
    antwort 38 2 0 .ausserKraft { leer with tag := some ⟨2015, 7, 19⟩ } = .ja ∧
    antwort 38 2 0 .ausserKraft { leer with tag := some ⟨2015, 7, 20⟩ } = .nein ∧
    antwort 40 1 0 .inKraft { leer with tag := some ⟨2014, 12, 31⟩ } = .nein ∧
    antwort 40 1 0 .inKraft { leer with tag := some ⟨2015, 1, 1⟩ } = .ja ∧
    antwort 41 1 0 .inKraft { leer with tag := some ⟨2015, 12, 31⟩ } = .nein ∧
    antwort 41 1 0 .inKraft { leer with tag := some ⟨2016, 1, 1⟩ } = .ja ∧
    antwort 42 1 0 .inKraft { leer with tag := some ⟨2015, 7, 19⟩ } = .nein ∧
    antwort 42 1 0 .inKraft { leer with tag := some ⟨2015, 7, 20⟩ } = .ja ∧
    antwort 42 1 0 .anwendung { leer with gjBeginn := some ⟨2015, 12, 31⟩ } = .nein ∧
    antwort 42 1 0 .anwendung { leer with gjBeginn := some ⟨2016, 1, 1⟩ } = .ja ∧
    antwort 43 1 0 .inKraft { leer with tag := some ⟨2016, 6, 16⟩ } = .nein ∧
    antwort 43 1 0 .inKraft { leer with tag := some ⟨2016, 6, 17⟩ } = .ja := by decide +kernel

/-- Grenztage beider Seiten (Teil 13). -/
theorem grenztage_906_13 :
    antwort 43 2 0 .inKraft { leer with tag := some ⟨2016, 9, 30⟩ } = .nein ∧
    antwort 43 2 0 .inKraft { leer with tag := some ⟨2016, 10, 1⟩ } = .ja ∧
    antwort 43 3 0 .anwendung { leer with gjBeginn := some ⟨2016, 6, 16⟩ } = .nein ∧
    antwort 43 3 0 .anwendung { leer with gjBeginn := some ⟨2016, 6, 17⟩ } = .ja ∧
    antwort 43 4 0 .anwendung { leer with gjBeginn := some ⟨2016, 6, 16⟩ } = .nein ∧
    antwort 43 4 0 .anwendung { leer with gjBeginn := some ⟨2016, 6, 17⟩ } = .ja ∧
    antwort 44 1 0 .inKraft { leer with tag := some ⟨2016, 12, 5⟩ } = .nein ∧
    antwort 44 1 0 .inKraft { leer with tag := some ⟨2016, 12, 6⟩ } = .ja ∧
    antwort 44 2 0 .anwendung { leer with gjBeginn := some ⟨2016, 12, 31⟩ } = .nein ∧
    antwort 44 2 0 .anwendung { leer with gjBeginn := some ⟨2017, 1, 1⟩ } = .ja ∧
    antwort 46 1 0 .inKraft { leer with tag := some ⟨2018, 1, 2⟩ } = .nein ∧
    antwort 46 1 0 .inKraft { leer with tag := some ⟨2018, 1, 3⟩ } = .ja := by decide +kernel

/-- Grenztage beider Seiten (Teil 14). -/
theorem grenztage_906_14 :
    antwort 47 1 0 .inKraft { leer with tag := some ⟨2018, 1, 2⟩ } = .nein ∧
    antwort 47 1 0 .inKraft { leer with tag := some ⟨2018, 1, 3⟩ } = .ja ∧
    antwort 48 1 0 .inKraft { leer with tag := some ⟨2018, 7, 31⟩ } = .nein ∧
    antwort 48 1 0 .inKraft { leer with tag := some ⟨2018, 8, 1⟩ } = .ja ∧
    antwort 49 1 0 .inKraft { leer with tag := some ⟨2019, 6, 30⟩ } = .nein ∧
    antwort 49 1 0 .inKraft { leer with tag := some ⟨2019, 7, 1⟩ } = .ja ∧
    antwort 49 2 0 .anwendung { leer with gjBeginn := some ⟨2018, 12, 31⟩ } = .nein ∧
    antwort 49 2 0 .anwendung { leer with gjBeginn := some ⟨2019, 1, 1⟩ } = .ja ∧
    antwort 50 1 0 .inKraft { leer with tag := some ⟨2019, 6, 9⟩ } = .nein ∧
    antwort 50 1 0 .inKraft { leer with tag := some ⟨2019, 6, 10⟩ } = .ja ∧
    antwort 50 2 0 .anwendung { leer with gjBeginn := some ⟨2019, 6, 10⟩ } = .nein ∧
    antwort 50 2 0 .anwendung { leer with gjBeginn := some ⟨2019, 6, 11⟩ } = .ja := by decide +kernel

/-- Grenztage beider Seiten (Teil 15). -/
theorem grenztage_906_15 :
    antwort 51 1 0 .inKraft { leer with tag := some ⟨2019, 6, 9⟩ } = .nein ∧
    antwort 51 1 0 .inKraft { leer with tag := some ⟨2019, 6, 10⟩ } = .ja ∧
    antwort 51 2 0 .anwendung { leer with gjBeginn := some ⟨2019, 6, 10⟩ } = .nein ∧
    antwort 51 2 0 .anwendung { leer with gjBeginn := some ⟨2019, 6, 11⟩ } = .ja ∧
    antwort 52 1 0 .inKraft { leer with tag := some ⟨2021, 6, 30⟩ } = .nein ∧
    antwort 52 1 0 .inKraft { leer with tag := some ⟨2021, 7, 1⟩ } = .ja ∧
    antwort 52 2 0 .ausserKraft { leer with tag := some ⟨2021, 6, 30⟩ } = .ja ∧
    antwort 52 2 0 .ausserKraft { leer with tag := some ⟨2021, 7, 1⟩ } = .nein ∧
    antwort 53 1 0 .inKraft { leer with tag := some ⟨2022, 11, 30⟩ } = .nein ∧
    antwort 53 1 0 .inKraft { leer with tag := some ⟨2022, 12, 1⟩ } = .ja ∧
    antwort 53 2 0 .ausserKraft { leer with tag := some ⟨2022, 11, 30⟩ } = .ja ∧
    antwort 53 2 0 .ausserKraft { leer with tag := some ⟨2022, 12, 1⟩ } = .nein := by decide +kernel

/-- Grenztage beider Seiten (Teil 16). -/
theorem grenztage_906_16 :
    antwort 53 3 0 .anwendung { leer with gjBeginn := some ⟨2022, 11, 30⟩ } = .nein ∧
    antwort 53 3 0 .anwendung { leer with gjBeginn := some ⟨2022, 12, 1⟩ } = .ja ∧
    antwort 54 1 0 .inKraft { leer with tag := some ⟨2023, 12, 30⟩ } = .nein ∧
    antwort 54 1 0 .inKraft { leer with tag := some ⟨2023, 12, 31⟩ } = .ja ∧
    antwort 54 1 0 .anwendung { leer with gjEnde := some ⟨2023, 11, 29⟩ } = .nein ∧
    antwort 54 1 0 .anwendung { leer with gjEnde := some ⟨2023, 11, 30⟩ } = .ja ∧
    antwort 55 1 0 .inKraft { leer with tag := some ⟨2024, 12, 31⟩ } = .nein ∧
    antwort 55 1 0 .inKraft { leer with tag := some ⟨2025, 1, 1⟩ } = .ja ∧
    antwort 55 2 0 .ausserKraft { leer with tag := some ⟨2024, 12, 31⟩ } = .ja ∧
    antwort 55 2 0 .ausserKraft { leer with tag := some ⟨2025, 1, 1⟩ } = .nein ∧
    antwort 56 1 0 .inKraft { leer with tag := some ⟨2026, 6, 29⟩ } = .nein ∧
    antwort 56 1 0 .inKraft { leer with tag := some ⟨2026, 6, 30⟩ } = .ja := by decide +kernel

/-- Grenztage beider Seiten (Teil 17). -/
theorem grenztage_906_17 :
    antwort 56 2 0 .anwendung { leer with gjBeginn := some ⟨2026, 6, 29⟩ } = .nein ∧
    antwort 56 2 0 .anwendung { leer with gjBeginn := some ⟨2026, 6, 30⟩ } = .ja ∧
    antwort 57 1 0 .inKraft { leer with tag := some ⟨2026, 7, 29⟩ } = .nein ∧
    antwort 57 1 0 .inKraft { leer with tag := some ⟨2026, 7, 30⟩ } = .ja := by decide +kernel

/-- **Befund (§ 906 Abs 18, 25, 28, 30):** Für Sachverhalte vor dem Stichtag gilt das alte Recht weiter, am Stichtag selbst nicht mehr. -/
theorem altes_recht_906 :
    bisherigesRechtAnwendbar 18 3 { leer with handlung := some ⟨2008, 5, 31⟩ } = .ja ∧
    bisherigesRechtAnwendbar 18 3 { leer with handlung := some ⟨2008, 6, 1⟩ } = .nein ∧
    bisherigesRechtAnwendbar 18 9 { leer with handlung := some ⟨2008, 5, 31⟩ } = .ja ∧
    bisherigesRechtAnwendbar 18 9 { leer with handlung := some ⟨2008, 6, 1⟩ } = .nein ∧
    bisherigesRechtAnwendbar 25 3 { leer with handlung := some ⟨2013, 3, 15⟩ } = .ja ∧
    bisherigesRechtAnwendbar 25 3 { leer with handlung := some ⟨2013, 3, 16⟩ } = .nein ∧
    bisherigesRechtAnwendbar 28 4 { leer with gjBeginn := some ⟨2015, 12, 31⟩ } = .ja ∧
    bisherigesRechtAnwendbar 28 4 { leer with gjBeginn := some ⟨2016, 1, 1⟩ } = .nein ∧
    bisherigesRechtAnwendbar 30 3 { leer with handlung := some ⟨2015, 12, 31⟩ } = .ja ∧
    bisherigesRechtAnwendbar 30 3 { leer with handlung := some ⟨2016, 1, 1⟩ } = .nein ∧
    bisherigesRechtAnwendbar 30 5 { leer with handlung := some ⟨2015, 12, 31⟩ } = .ja ∧
    bisherigesRechtAnwendbar 30 5 { leer with handlung := some ⟨2016, 1, 1⟩ } = .nein ∧
    bisherigesRechtAnwendbar 28 4 leer = .angabeFehlt := by decide +kernel

/-- **Befund (§ 906 Abs 12, 6):** Die spätere Anwendung der IAS-Verordnung gilt nur für Unternehmen mit bloßen Schuldtiteln; die niedrigere Höchstsumme nur für Berichte von 2003 bis 2006. -/
theorem ias_und_hoechstbetrag_906 :
    iasArt4Anwendbar .ja ⟨2006, 12, 31⟩ = .nein ∧ iasArt4Anwendbar .ja ⟨2007, 1, 1⟩ = .ja ∧
    iasArt4Anwendbar .nein ⟨2005, 1, 1⟩ = .offen ∧ iasArt4Anwendbar .offen ⟨2007, 1, 1⟩ = .offen ∧
    hoechstbetragAndererPruefungCent ⟨2002, 12, 31⟩ = none ∧
    hoechstbetragAndererPruefungCent ⟨2003, 1, 1⟩ = some 100000000 ∧
    hoechstbetragAndererPruefungCent ⟨2006, 12, 31⟩ = some 100000000 ∧
    hoechstbetragAndererPruefungCent ⟨2007, 1, 1⟩ = none := by decide +kernel

/-- **Befund (§ 906 Abs 23, Rechtsprechungssatz, RS0127226, ECLI:AT:OGH0002:2011:RS0127226):** Altes Recht nur bei Säumnis vor 2011 und damals anhängigem Verfahren. -/
theorem paragraf283_alt_906 :
    paragraf283AltAnwendbar ⟨2010, 12, 31⟩ .ja = .ja ∧ paragraf283AltAnwendbar ⟨2010, 12, 31⟩ .nein = .offen ∧
    paragraf283AltAnwendbar ⟨2010, 12, 31⟩ .offen = .offen ∧ paragraf283AltAnwendbar ⟨2011, 1, 1⟩ .ja = .offen := by decide +kernel

end AustrianLawLean.UGB.UebergangStichtage906
