import AustrianLawLean.JGG.Geltung
import AustrianLawLean.StGB.AnmerkungsartikelUebergang

/-!
# Schluss-, Inkrafttretens- und Übergangsbestimmungen (§§ 61 bis 66 und Artikel JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 61 (`NOR40177421`), § 62 (`NOR40177422`), § 63 (`NOR40281180`), § 64 (`NOR40177424`), § 65 (`NOR40261203`), § 66 (`NOR40177425`), Art. 3 § 2 (`NOR40041481`), Art. 3 § 4 (`NOR40041483`), Art. 4 (`NOR12160288`), Art. 4 (`NOR40016965`), Art. 6 (`NOR40093045`), Art. 7 (`NOR40093672`).

Zitate:
* **§ 61 JGG 1988** (`NOR40177421`):
  * § 61 Satz 1: „Verweisungen in diesem Bundesgesetz auf andere Rechtsvorschriften des Bundes sind als Verweisungen auf die jeweils geltende Fassung zu verstehen.“
  * § 61 Satz 2: „Wird in anderen Bundesgesetzen auf Bestimmungen verwiesen, an deren Stelle mit dem Inkrafttreten dieses Bundesgesetzes neue Bestimmungen wirksam werden, so sind diese Verweisungen auf die entsprechenden neuen Bestimmungen zu beziehen.“
* **§ 62 JGG 1988** (`NOR40177422`):
  * § 62 Abs 1: „Dieses Bundesgesetz tritt mit 1. Jänner 1989 in Kraft, soweit im folgenden nichts anderes bestimmt wird.“
  * § 62 Abs 2: „Art. III tritt mit 1. Jänner 1990 in Kraft.“
  * § 62 Abs 3 Satz 1: „Mit Ablauf des 31. Dezember 1988 tritt mit den sich aus Abs. 4 bis 8 und § 64 ergebenden Einschränkungen das Bundesgesetz vom 26. Oktober 1961, BGBl. Nr. 278, über die Behandlung junger Rechtsbrecher (Jugendgerichtsgesetz 1961 – JGG 1961) in seiner geltenden Fassung außer Kraft.“
  * § 62 Abs 3 Satz 2: „Mit diesem Zeitpunkt tritt auch, soweit diese Rechtsvorschrift noch als Bundesgesetz in Geltung steht, die Verordnung vom 27. Feber 1855, RGBl. Nr. 39, außer Kraft.“
  * § 62 Abs 4 Satz 1: „Der dritte und vierte Abschnitt dieses Bundesgesetzes, die durch den Art. II geänderten Bestimmungen des Strafgesetzbuches und die durch Art. V Z 1 bis 4 geänderten Bestimmungen des Finanzstrafgesetzes sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil oder Erkenntnis in erster Instanz gefällt worden ist.“
  * § 62 Abs 4 Satz 2: „Nach Aufhebung eines Urteils oder Erkenntnisses infolge Nichtigkeitsbeschwerde, Berufung oder Wiederaufnahme des Strafverfahrens ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
  * § 62 Abs 5: „Die nachträgliche Straffestsetzung zu einer bedingten Verurteilung richtet sich nach den §§ 15 und 16 dieses Bundesgesetzes.“
  * § 62 Abs 6: „Soweit in einem Strafverfahren vor Inkrafttreten dieses Bundesgesetzes vormundschafts- oder pflegschaftsbehördliche oder jugendwohlfahrtsrechtliche Verfügungen getroffen werden, gelten für die Erhebung eines Rechtsmittels und das Verfahren hierüber die bisherigen Bestimmungen.“
  * § 62 Abs 7: „Die durch Art. III geänderten Bestimmungen des Tilgungsgesetzes 1972 sind auf Verurteilungen nicht anzuwenden, die vor dem 1. Jänner 1990 rechtskräftig werden.“
  * § 62 Abs 8 Satz 1: „Im Strafregister sind Verurteilungen nach den §§ 12 und 13 dieses Bundesgesetzes sowie alle sich auf solche Verurteilungen beziehenden Entschließungen, Entscheidungen und Mitteilungen bis zum 31. Dezember 1989 unter den Bezeichnungen der §§ 12 und 13 des Jugendgerichtsgesetzes 1961 ersichtlich zu machen.“
  * § 62 Abs 8 Satz 2: „Mit 1. Jänner 1990 sind alle Verurteilungen nach den §§ 12 und 13 des Jugendgerichtsgesetzes 1961 und den §§ 12 und 13 dieses Bundesgesetzes sowie alle sich auf solche Verurteilungen beziehenden Entschließungen, Entscheidungen und Mitteilungen unter den neuen Bezeichnungen der §§ 12 und 13 dieses Bundesgesetzes ersichtlich zu machen.“
* **§ 63 JGG 1988** (`NOR40281180`):
  * § 63 Abs 1: „§ 24 und seine Überschrift treten mit Ablauf des 31. Dezember 2004 außer Kraft.“
  * § 63 Abs 2: „Die §§ 32 Abs. 2 und 60 in der Fassung des Bundesgesetzes BGBl. I Nr. 164/2004, treten mit 1. März 2005 in Kraft.“
  * § 63 Abs 3: „Die §§ 55 Abs. 5, 56 Abs. 1 und 57 in der Fassung des Bundesgesetzes BGBl. I Nr. 102/2006 treten mit 1. Jänner 2007 in Kraft.“
  * § 63 Abs 4: „Die §§ 2 Abs. 2, 3, 4 Abs. 2, 5 Z 7, 6 bis 8, 27, 29, 32 bis 40, 43, 44, 45 Abs. 2, 48, 49 Abs. 2 und 50 in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2007, treten mit 1. Jänner 2008 in Kraft.“
  * § 63 Abs 5 Satz 1: „Die Bestimmungen des §§ 27 Abs. 1 Z 2 und 58 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2009, treten mit 1. Juni 2009 in Kraft.“
  * § 63 Abs 5 Satz 2: „Die Bestimmung des § 27 Abs. 1 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2009, ist auf Verfahren anzuwenden, in denen nach dem 1. Juni 2009 die Anklage eingebracht wurde.“
  * § 63 Abs 6: „Die Bestimmung des § 58 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 142/2009, tritt mit 1. Jänner 2010 in Kraft.“
  * § 63 Abs 7 Satz 1: „Die Aufhebung des § 25 durch das Budgetbegleitgesetz 2011, BGBl. I Nr. 111/2010, wird mit 1. Jänner 2011 wirksam; Verfahren, die bis zum Ablauf des 31. Dezember 2010 bei Gericht anhängig wurden, sind auf Grund der aufgehobenen Bestimmung bei diesem Gericht weiter zu führen.“
  * § 63 Abs 7 Satz 2: „Wenn nach Inkrafttreten dieses Bundesgesetzes ein Urteil auf Grund einer Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens aufgehoben wird, so ist das Verfahren vor dem nunmehr zuständigen Gericht durchzuführen.“
  * § 63 Abs 8: „Die Bestimmungen des §§ 32 Abs. 2, 36 Abs. 2, 58 Abs. 7 und 60 in der Fassung des Bundesgesetzes BGBl. I Nr. 2/2013 treten mit 1. Jänner 2013 in Kraft.“
  * § 63 Abs 9: „§ 32 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2014 tritt mit 1. Jänner 2015 in Kraft.“
  * § 63 Abs 10: „§§ 55 Abs. 5, 56 Abs. 1 und 57 in der Fassung des Bundesgesetzes BGBl. I Nr. 13/2015 treten mit 1. Juli 2015 in Kraft.“
  * § 63 Abs 11: „§ 46 Abs. 1 und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 154/2015 tritt mit 1. Juli 2012, die §§ 1 Z 5, 5 Z 6a und 11, § 7 Abs. 3, § 8 Abs. 1, 2 und 4, § 15 Abs. 1, die §§ 17a, 19, 27 Abs. 1, 28 Abs. 1, 33 Abs. 1, 2 und 3, § 35 Abs. 1a, 1b, 3a und 4, die §§ 35a, 37 Abs. 2, 42 Abs. 2, 43 Abs. 1, 44 Abs. 2, 46a Abs. 1 und 2, 47 Abs. 3 und 4, § 48 Z 1, 3 und 4, die §§ 49, 50 Abs. 1 und 2, § 52 und § 58 Abs. 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 154/2015 treten mit 1. Jänner 2016 in Kraft.“
  * § 63 Abs 12: „§ 19 Abs. 4 in der Fassung des Gewaltschutzgesetzes 2019, BGBl. I Nr. 105/2019, tritt mit 01.01.2020 in Kraft.“
  * § 63 Abs 13: „§ 1 Abs. 2, § 5 Z 12, §§ 30, 31a, 32a, die Überschrift zu § 36, § 36a samt Überschrift, § 37 Abs. 1, §§37a, 38 Abs. 1a, 2, 3 und 5 Z 1 und 2, Abs. 6, §§ 39, 43, 48 Z 1, 4 und 5, § 50 Abs. 3, §§ 54 und 55 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 20/2020 treten mit 1. Juni 2020 in Kraft.“
  * § 63 Abs 14: „§ 33 Abs. 6 und § 46a Abs. 2 und 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 223/2022, treten mit 1. Jänner 2023, § 5 Z 6b, § 17b, § 19 Abs. 2, § 32 Abs. 5, § 52, § 57 und § 57a in der Fassung des Bundesgesetzes BGBl. I Nr. 223/2022, treten mit 1. September 2023 in Kraft.“
  * § 63 Abs 15 Satz 1: „§ 17b, § 17c, § 19 Abs. 2, § 32 Abs. 5, § 35 Abs. 1b und § 46a Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 98/2023 treten mit 1. September 2023 in Kraft.“
  * § 63 Abs 15 Satz 2: „§ 17b und § 32 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 223/2022 treten nicht in Kraft.“
  * § 63 Abs 16 Satz 1: „Für im Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 98/2023 strafrechtlich Untergebrachte, bei denen nach § 5 Z 6b keine Anlasstat vorliegen würde, hat der Anstaltsleiter, im Fall der Unterbringung in einer öffentlichen Krankenanstalt (§ 158 Abs. 4, § 167a Abs. 1 StVG) deren Leiter – sofern die bedingte Entlassung nicht ohnehin schon zuvor erfolgt – bis zum 31. Dezember 2023 eine Fallkonferenz einzuberufen, für die im Übrigen § 17c sinngemäß gilt.“
  * § 63 Abs 16 Satz 2: „Sofern in der Folge die Voraussetzungen hierfür vorliegen, sind die betroffenen Untergebrachten bedingt zu entlassen.“
  * § 63 Abs 17: „Beschlüsse, die bis Ablauf des 31. August 2023 gefasst wurden und mit denen – gestützt auf § 5 Z 6b oder § 17b in der Fassung des Bundesgesetzes BGBl. I Nr. 223/2022 – eine Entlassung ausgesprochen wurde, sind ohne Wirkung.“
  * § 63 Abs 18: „§ 19 Abs. 2, § 35 Abs. 4 und § 38 Abs. 1a und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 34/2024 treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 63 Abs 19: „§ 44 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2024 tritt mit 1. Jänner 2025 in Kraft.“
  * § 63 Abs 20 Satz 1: „§ 33 Abs. 2 in der Fassung des Informationsfreiheits-Anpassungsgesetzes, BGBl. I Nr. 50/2025, tritt mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 63 Abs 20 Satz 2: „§ 17c Abs. 1 in der Fassung des Informationsfreiheits-Anpassungsgesetzes, BGBl. I Nr. 50/2025, tritt mit 1. September 2025 in Kraft.“
  * § 63 Abs 21: „§ 52 und § 58 Abs. 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 91/2026 treten mit 1. November 2026 in Kraft; § 33 Abs. 6 und § 45 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 91/2026 treten mit dem auf die Kundmachung folgenden Tag in Kraft.“
* **§ 64 JGG 1988** (`NOR40177424`):
  * § 64 Satz 1: „Änderungen der sachlichen Zuständigkeit und der Zusammensetzung der Gerichte durch dieses Bundesgesetz haben auf anhängige Strafverfahren keinen Einfluß.“
  * § 64 Satz 2: „Ist jedoch im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes eine Anklageschrift oder ein Strafantrag noch nicht eingebracht worden, so sind diese beim nunmehr zuständigen Gericht einzubringen.“
  * § 64 Satz 3: „Dieses Gericht ist auch zuständig, wenn nach Inkrafttreten dieses Bundesgesetzes ein Urteil infolge einer Nichtigkeitsbeschwerde, Berufung oder Wiederaufnahme des Strafverfahrens aufgehoben wird.“
* **§ 65 JGG 1988** (`NOR40261203`):
  * § 65 Abs 1: „Dieses Bundesgesetz dient der Umsetzung der Richtlinie (EU) 2016/800 über Verfahrensgarantien in Strafverfahren für Kinder, die Verdächtige oder beschuldigte Personen in Strafverfahren sind, ABl. Nr. L 132 vom 21.5.2016 S. 1.“
  * § 65 Abs 2: „Dieses Bundesgesetz dient der Umsetzung der Richtlinie 2013/48/EU über das Recht auf Zugang zu einem Rechtsbeistand in Strafverfahren und in Verfahren zur Vollstreckung des Europäischen Haftbefehls sowie über das Recht auf Benachrichtigung eines Dritten bei Freiheitsentzug und das Recht auf Kommunikation mit Dritten und mit Konsularbehörden während des Freiheitsentzugs, ABl. Nr. L 294 vom 06.11.2013 S. 1.“
* **§ 66 JGG 1988** (`NOR40177425`):
  * § 66: „Mit der Vollziehung dieses Bundesgesetzes ist der Bundesminister für Justiz betraut.“
* **Art. 3 § 2 JGG 1988** (`NOR40041481`):
  * Art 3 § 2 Abs 1: „Der Jugendgerichtshof Wien wird mit Ablauf des 30. Juni 2003 aufgelassen.“
  * Art 3 § 2 Abs 2: „Die am 30. Juni 2003 beim Jugendgerichtshof Wien in Ausübung der Gerichtsbarkeit zweiter Instanz anhängigen Pflegschaftssachen (§ 23 Z 2 lit. a JGG) sind vom Landesgericht für Zivilrechtssachen Wien weiterzuführen.“
  * Art 3 § 2 Abs 3: „Die am 30. Juni 2003 beim Jugendgerichtshof Wien in Ausübung der den Gerichtshöfen erster Instanz zustehenden Gerichtsbarkeit anhängigen Strafsachen (§§ 23 Z 2 lit. b und 25 JGG) sind vom Landesgericht für Strafsachen Wien weiterzuführen.“
  * Art 3 § 2 Abs 4: „Die am 30. Juni 2003 beim Jugendgerichtshof Wien in Ausübung der den Bezirksgerichten zustehenden Gerichtsbarkeit anhängigen Straf-, Jugendschutz- und Pflegschaftssachen (§§ 23 Z 1 und 25 JGG) sind von den jeweils örtlich zuständigen Bezirksgerichten weiterzuführen.“
  * Art 3 § 2 Abs 5 Satz 1: „Soweit Richter zum Zeitpunkt des In-Kraft-Tretens dieses Bundesgesetzes noch auf Planstellen des Jugendgerichtshofes (§ 65 Z 5 und 6 des Richterdienstgesetzes, BGBl. Nr. 305/1961) ernannt sind, ist innerhalb eines Monats ab In-Kraft-Treten dieses Bundesgesetzes ihre amtswegige Ernennung (Versetzung) auf Richterplanstellen des Landesgerichtes für Strafsachen Wien oder der für Strafsachen zuständigen Bezirksgerichte in der Bundeshauptstadt Wien zulässig.“
  * Art 3 § 2 Abs 5 Satz 2: „Der Bundesminister für Justiz hat vor einer Versetzung ein Gutachten des Personalsenates (Außensenat) des Oberlandesgerichtes Wien darüber einzuholen, zu welchem Gericht die Versetzung erfolgen soll.“
  * Art 3 § 2 Abs 6: „Die bisherigen Aufgaben des Jugendgerichtshofes Wien als Vollzugsgericht (§ 23 Z 3 JGG) kommen mit Wirksamkeit vom 1. Juli 2003 dem Landesgericht für Strafsachen Wien zu.“
  * Art 3 § 2 Abs 7: „Soweit durch die Abs. 2 bis 4 keine Änderung in der Person des Richters eintritt, sind Verhandlungen nicht neu durchzuführen.“
  * Art 3 § 2 Abs 8: „Die Abs. 2 bis 4 sind auch anzuwenden, wenn nach der rechtskräftigen Beendigung von Verfahren, die beim Jugendgerichtshof Wien anhängig waren, Verfahrenshandlungen, Entscheidungen oder Verfügungen - etwa auch in Folge eines Antrags auf Wiederaufnahme des Verfahrens - vorzunehmen sind oder vorgenommen werden.“
  * Art 3 § 2 Abs 9: „Schriftsätze, die in den in Abs. 2 bis 4 und 6 erwähnten Straf- und Pflegschaftssachen an den Jugendgerichtshof Wien gerichtet werden, gelten als beim nunmehr zuständigen Gericht angebracht.“
  * Art 3 § 2 Abs 10: „Das Aktenlager des Jugendgerichtshofes Wien wird dem Landesgericht für Strafsachen Wien zugewiesen.“
* **Art. 3 § 4 JGG 1988** (`NOR40041483`):
  * Art 3 § 4: „§ 29 JGG in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2003 ist auf vor dem 1. Juli 2003 anhängige Strafverfahren nur anzuwenden, wenn ein Strafantrag oder eine Anklageschrift eingebracht wird oder ein Urteil in Folge einer Nichtigkeitsbeschwerde, einer Berufung, eines Einspruches oder einer Wiederaufnahme des Strafverfahrens aufgehoben wird.“
* **Art. 4 JGG 1988** (`NOR12160288`):
  * Art 4 Satz 1: „(Anm.: Abs. 1 Inkrafttretensbestimmung) (Anm.: Abs. 2 bis 4 betrifft StPO)“
  * Art 4 Abs 5 Satz 1: „Die neu gefaßten §§ 194 StPO und 35 Abs. 3 JGG (Höchstdauer der Untersuchungshaft) sind auch in Fällen anzuwenden, in denen die Untersuchungshaft vor dem 1. Jänner 1994 verhängt wurde.“
  * Art 4 Abs 5 Satz 2: „Beschlüsse des Gerichtshofes zweiter Instanz über eine Verlängerung der Höchstdauer der Untersuchungshaft nach den bisherigen §§ 193 Abs. 4 StPO und 35 Abs. 3 JGG verlieren ihre Wirksamkeit.“
  * Art 4 Abs 5 Satz 3: „(Anm.: Abs. 6 bis 8 betrifft StPO)“
  * Art 4 Abs 9 Satz 1: „Verweisungen in diesem Bundesgesetz auf andere Rechtsvorschriften des Bundes sind als Verweisungen auf die jeweils geltende Fassung zu verstehen.“
  * Art 4 Abs 9 Satz 2: „Wird in anderen Bundesgesetzen auf Bestimmungen verwiesen, an deren Stelle mit dem Inkrafttreten dieses Bundesgesetzes neue Bestimmungen wirksam werden, so sind diese Verweisungen auf die entsprechenden neuen Bestimmungen zu beziehen.“
* **Art. 4 JGG 1988** (`NOR40016965`):
  * Art 4 Abs 1: „Die durch Art. II Z 3 (§ 41 Abs. 3 StGB) und 7 bis 12 (§§ 197, 232 Abs. 3, 233 Abs. 1, 237, 239, 241 StGB) geänderten Bestimmungen treten mit dem der Kundmachung folgenden Tag, die übrigen durch Art. I und II dieses Bundesgesetzes geänderten Bestimmungen mit 1. Juli 2001 in Kraft.“
  * Art 4 Abs 2 Satz 1: „Die durch dieses Bundesgesetz geänderten Bestimmungen über Strafdrohungen und die Strafbemessung sind in Strafsachen nicht anzuwenden, in denen vor ihrem In-Kraft-Treten das Urteil in erster Instanz gefällt worden ist.“
  * Art 4 Abs 2 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
  * Art 4 Abs 3 Satz 1: „Für Strafsachen junger Erwachsener (§ 46a Abs. 1 JGG in der Fassung des Art. I Z 9 dieses Bundesgesetzes), die vor dem 1. Juli 2001 anhängig geworden sind, bleibt das bisher zuständige Gericht auch nach dem 30. Juni 2001 weiterhin zuständig.“
  * Art 4 Abs 3 Satz 2: „Dies gilt auch für Verfahrenshandlungen, Entscheidungen und Verfügungen, die nach der rechtskräftigen Beendigung dieser Verfahren vorzunehmen sind oder vorgenommen werden, nicht aber für den Fall der Erneuerung des Strafverfahrens (§§ 292, 359, 362, 363a StPO).“
  * Art 4 Abs 3 Satz 3: „§ 28 JGG ist in diesen Strafsachen nicht anzuwenden.“
  * Art 4 Abs 4: „Bereits von dem der Kundmachung dieses Bundesgesetzes folgenden Tag an können organisatorische und personelle Maßnahmen im Zusammenhang mit den sich aus Art. I Z 9 (§ 46a Abs. 1 JGG) und Art. III Z 1 und 2 (§§ 26 Abs. 7 und 32 Abs. 6 des Gerichtsorganisationsgesetzes) ergebenden Änderungen der Zuständigkeit und der Geschäftsverteilung getroffen werden.“
* **Art. 6 JGG 1988** (`NOR40093045`):
  * Art 6 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 6 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruchs ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
* **Art. 7 JGG 1988** (`NOR40093672`):
  * Art 7 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 7 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 61 bis 66 wurde am 23. Dezember 2026 unter der Norm (Justiz) abgefragt: kein Treffer. Die Artikel wurden nicht abgefragt (das RIS führt Rechtsprechung dazu nicht unter ‚JGG 1988 Art. …‘); VwGH und VfGH: nicht abgefragt.

## Übergangsrecht in einer Tabelle

| Bestimmung | Ereignis, das zählt | Grenztag | Nach Aufhebung des Urteils |
|---|---|---|---|
| § 62 Abs 4 | Urteil erster Instanz | 1. Jänner 1989 | §§ 1, 61 StGB (Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme) |
| § 62 Abs 6 | Verfügung im Strafverfahren | 1. Jänner 1989 | — |
| § 62 Abs 7 | Rechtskraft der Verurteilung | 1. Jänner 1990 | — |
| § 63 Abs 5 Satz 2 | Einbringung der Anklage | nach dem 1. Juni 2009 | — |
| § 63 Abs 7 | Anhängigkeit bei Gericht | bis 31. Dezember 2010 | neues Gericht |
| § 63 Abs 17 | Beschluss | bis 31. August 2023 | — |
| § 64 | Einbringung der Anklage | 1. Jänner 1989 | neues Gericht |
| Art 3 § 2 | Anhängigkeit beim Jugendgerichtshof Wien | 30. Juni 2003 | — |
| Art 3 § 4 | anhängig | vor dem 1. Juli 2003 | § 29 neu |
| Art 4 Abs 5 (BGBl 526/1993) | Verhängung der Untersuchungshaft | 1. Jänner 1994 | — |
| Art 4 Abs 2 (BGBl I 19/2001) | Urteil erster Instanz | 1. Juli 2001 | §§ 1, 61 StGB (fünf Gründe) |
| Art 4 Abs 3 (BGBl I 19/2001) | Anhängigwerden | 1. Juli 2001 | nicht bei Erneuerung |
| Art 6 (BGBl I 93/2007) | Urteil erster Instanz | 1. Jänner 2008 | §§ 1, 61 StGB (fünf Gründe) |
| Art 7 (BGBl I 109/2007) | Urteil erster Instanz | im Artikel nicht genannt, Eingabe | §§ 1, 61 StGB (fünf Gründe) |

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 63 Abs 16 und 17 regeln nur einmalige Vorgänge (2023), bleiben aber in der geltenden Fassung.
* § 62 Abs 4 nennt drei Aufhebungsgründe, die späteren Artikel fünf (mit Erneuerung und Einspruch).

## Annahmen

* Die Tage, die der Text ‚mit dem der Kundmachung folgenden Tag‘ bestimmt, sind 34/2024: 18. April 2024 und 91/2026: 30. Oktober 2026 (nach den Inkrafttretensangaben des RIS). BGBl I 50/2025 wurde am 24. Juli 2025 kundgemacht (§ 63 Abs 20 Satz 1: 25. Juli 2025).
* Verfahrensgründe beim Günstigkeitsvergleich nach § 61 StGB sind nicht gerechnet.

## Nicht modelliert

* §§ 61, 65, 66 (Verweisungsregeln, Umsetzungshinweise, Vollziehung), die reinen Anmerkungen in den Artikeln, die Richterplanstellen und das Aktenlager (Art 3 § 2 Abs 5 und 10), die Registerbezeichnungen (§ 62 Abs 8).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 61 bis 66 und Art. 3 bis 7 JGG 1988, §§ 1, 61 StGB | `jggUebergang_urteil`, `jggUebergang_stichtage`

namespace AustrianLawLean.JGG.Uebergang

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.JGG.Geltung
open AustrianLawLean.StGB.UebergangStammfassung (Vorgehen Rechtsmittelerfolg Aussage uebergangUrteil)

/- @nicht-modelliert p61/t1/satz1: Verweisungsregel (jeweils geltende Fassung). -/
/- @nicht-modelliert p61/t1/satz2: Verweisungsregel für andere Bundesgesetze. -/
/- @nicht-modelliert p62/abs3/satz2: Außerkrafttreten einer Verordnung von 1855, soweit noch in Geltung; kein Prüfinhalt. -/
/- @nicht-modelliert p62/abs5: Verweis auf §§ 15 und 16 für die nachträgliche Straffestsetzung. -/
/- @nicht-modelliert p62/abs8/satz1: Bezeichnung im Strafregister bis 1989; Registerführung. -/
/- @nicht-modelliert p62/abs8/satz2: Umbezeichnung im Strafregister ab 1990; Registerführung. -/
/- @nicht-modelliert p65/abs1: Hinweis auf die Umsetzung der Richtlinie (EU) 2016/800. -/
/- @nicht-modelliert p65/abs2: Hinweis auf die Umsetzung der Richtlinie 2013/48/EU. -/
/- @nicht-modelliert p66/t1: Vollziehungsklausel. -/
/- @nicht-modelliert art3p2/abs1: Auflösung des Gerichts; kein Prüfinhalt, der Stichtag steht in den Abs 2 bis 4. -/
/- @nicht-modelliert art3p2/abs5/satz1: Richterplanstellen; Organisation. -/
/- @nicht-modelliert art3p2/abs5/satz2: Gutachten des Personalsenats; Organisation. -/
/- @nicht-modelliert art3p2/abs10: Aktenlager; Organisation. -/
/- @nicht-modelliert art4@NOR12160288/t1/satz1: Anmerkung des RIS zu den Abs 1 bis 4, die die StPO betreffen. -/
/- @nicht-modelliert art4@NOR12160288/abs5/satz3: Anmerkung des RIS zu den Abs 6 bis 8, die die StPO betreffen. -/
/- @nicht-modelliert art4@NOR12160288/abs9/satz1: Verweisungsregel. -/
/- @nicht-modelliert art4@NOR12160288/abs9/satz2: Verweisungsregel für andere Bundesgesetze. -/
/- @nicht-modelliert art4@NOR40016965/abs4: Organisatorische Vorbereitung. -/

/-! ## Stichtagstabellen (§§ 62, 63) -/

/-- Zeitliche Angaben der §§ 62 und 63 als Tabelle. -/
inductive Stichtag where
  | s62abs1 | s62abs2 | s62abs3
  | s63abs1 | s63abs2 | s63abs3 | s63abs4 | s63abs5 | s63abs6 | s63abs7 | s63abs8 | s63abs9 | s63abs10
  | s63abs11Para46 | s63abs11Uebrige | s63abs12 | s63abs13 | s63abs14Jaenner | s63abs14September | s63abs15 | s63abs15NieInKraft
  | s63abs18 | s63abs19 | s63abs20Satz1 | s63abs20Satz2 | s63abs21November | s63abs21Kundmachung
  deriving DecidableEq, Repr

/-- Tag der Wirksamkeit (bei Außerkrafttreten der Folgetag). `none`: es gibt keinen (§ 63 Abs 15 Satz 2: diese Bestimmungen treten nicht in Kraft).
    @key p62/abs1, p62/abs2, p62/abs3/satz1, p63/abs1, p63/abs2, p63/abs3, p63/abs4, p63/abs5/satz1, p63/abs6, p63/abs8, p63/abs9, p63/abs10, p63/abs11, p63/abs12, p63/abs13, p63/abs14, p63/abs15/satz1, p63/abs15/satz2, p63/abs18, p63/abs19, p63/abs20/satz1, p63/abs20/satz2, p63/abs21 -/
def wirksamAb : Stichtag → Option Datum
  | .s62abs1 => some (ab .stammfassung)
  | .s62abs2 => some ⟨1990, 1, 1⟩
  | .s62abs3 => some (ab .stammfassung)
  | .s63abs1 => some ⟨2005, 1, 1⟩
  | .s63abs2 => some ⟨2005, 3, 1⟩
  | .s63abs3 => some (ab .bgbl102_2006)
  | .s63abs4 => some (ab .bgbl93_2007)
  | .s63abs5 => some (ab .bgbl52_2009)
  | .s63abs6 => some (ab .bgbl142_2009)
  | .s63abs7 => some ⟨2011, 1, 1⟩
  | .s63abs8 => some (ab .bgbl2_2013)
  | .s63abs9 => some (ab .bgbl71_2014)
  | .s63abs10 => some (ab .bgbl13_2015)
  | .s63abs11Para46 => some (ab .bgbl154_2015_para46)
  | .s63abs11Uebrige => some (ab .bgbl154_2015)
  | .s63abs12 => some (ab .bgbl105_2019)
  | .s63abs13 => some (ab .bgbl20_2020)
  | .s63abs14Jaenner => some (ab .bgbl223_2022)
  | .s63abs14September => some (ab .massnahmen2023)
  | .s63abs15 => some (ab .massnahmen2023)
  | .s63abs15NieInKraft => none
  | .s63abs18 => some (ab .bgbl34_2024)
  | .s63abs19 => some (ab .bgbl157_2024)
  | .s63abs20Satz1 => some ⟨2025, 7, 25⟩
  | .s63abs20Satz2 => some (ab .bgbl50_2025)
  | .s63abs21November => some (ab .bgbl91_2026_november)
  | .s63abs21Kundmachung => some (ab .bgbl91_2026)

/-- **Satz (§§ 62, 63):** Die ganze Tabelle der Wirksamkeitstage. -/
theorem jggUebergang_stichtage :
    wirksamAb .s62abs3 = some ⟨1989, 1, 1⟩ ∧
    wirksamAb .s63abs1 = some ⟨2005, 1, 1⟩ ∧
    wirksamAb .s63abs2 = some ⟨2005, 3, 1⟩ ∧
    wirksamAb .s63abs3 = some ⟨2007, 1, 1⟩ ∧
    wirksamAb .s63abs4 = some ⟨2008, 1, 1⟩ ∧
    wirksamAb .s63abs5 = some ⟨2009, 6, 1⟩ ∧
    wirksamAb .s63abs6 = some ⟨2010, 1, 1⟩ ∧
    wirksamAb .s63abs7 = some ⟨2011, 1, 1⟩ ∧
    wirksamAb .s63abs8 = some ⟨2013, 1, 1⟩ ∧
    wirksamAb .s63abs9 = some ⟨2015, 1, 1⟩ ∧
    wirksamAb .s63abs10 = some ⟨2015, 7, 1⟩ ∧
    wirksamAb .s63abs12 = some ⟨2020, 1, 1⟩ ∧
    wirksamAb .s63abs13 = some ⟨2020, 6, 1⟩ ∧
    wirksamAb .s63abs14Jaenner = some ⟨2023, 1, 1⟩ ∧
    wirksamAb .s63abs14September = some ⟨2023, 9, 1⟩ ∧
    wirksamAb .s63abs15 = some ⟨2023, 9, 1⟩ ∧
    wirksamAb .s63abs18 = some ⟨2024, 4, 18⟩ ∧
    wirksamAb .s63abs19 = some ⟨2025, 1, 1⟩ ∧
    wirksamAb .s63abs20Satz2 = some ⟨2025, 9, 1⟩ ∧
    wirksamAb .s62abs1 = some ⟨1989, 1, 1⟩ ∧ wirksamAb .s62abs2 = some ⟨1990, 1, 1⟩ ∧ wirksamAb .s63abs11Para46 = some ⟨2012, 7, 1⟩ ∧
    wirksamAb .s63abs11Uebrige = some ⟨2016, 1, 1⟩ ∧ wirksamAb .s63abs15NieInKraft = none ∧ wirksamAb .s63abs20Satz1 = some ⟨2025, 7, 25⟩ ∧
    wirksamAb .s63abs21November = some ⟨2026, 11, 1⟩ ∧ wirksamAb .s63abs21Kundmachung = some ⟨2026, 10, 30⟩ := by
  decide

/-! ## § 62 Abs 4, Art 4 Abs 2 (2001), Art 6 und Art 7: Urteil erster Instanz -/

/-- § 62 Abs 4: Dritter und vierter Abschnitt und die genannten Änderungen sind in Strafsachen nicht anzuwenden, in denen das Urteil erster Instanz vor dem 1. Jänner 1989 gefällt wurde; nach Aufhebung durch Nichtigkeitsbeschwerde, Berufung oder Wiederaufnahme gilt §§ 1, 61 StGB.
    @key p62/abs4/satz1, p62/abs4/satz2 -/
def urteil62 (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  uebergangUrteil AustrianLawLean.StGB.AnmerkungsartikelUebergang.gruendeDrei (ab .stammfassung) urteil erfolg

/-- Art 4 Abs 1: Inkrafttreten je nach Teil (früher Teil: Folgetag der Kundmachung).
    @key art4@NOR40016965/abs1 -/
def inkraft19_2001JGG (kundmachung : Datum) (frueh : Bool) : Datum :=
  AustrianLawLean.StGB.AnmerkungsartikelUebergang.inkraft19_2001 kundmachung frueh

/-- Art 4 Abs 2 (BGBl I 19/2001): wie im StGB, für die geänderten Bestimmungen über Strafdrohungen und Strafbemessung; Stichtag ist das Inkrafttreten der jeweiligen Bestimmung (Abs 1: `frueh` für Art II Z 3 und 7 bis 12, sonst 1. Juli 2001).
    @key art4@NOR40016965/abs2/satz1, art4@NOR40016965/abs2/satz2 -/
def urteil19_2001 (kundmachung : Datum) (frueh : Bool) (strafdrohungOderBemessung : Wertung) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) :
    AustrianLawLean.StGB.AnmerkungsartikelUebergang.Folge :=
  AustrianLawLean.StGB.AnmerkungsartikelUebergang.art4_19_urteil (inkraft19_2001JGG kundmachung frueh) strafdrohungOderBemessung urteil erfolg

/-- Art 6 (BGBl I 93/2007): die geänderten Strafbestimmungen, Stichtag 1. Jänner 2008 (§ 63 Abs 4).
    @key art6/t1/satz1, art6/t1/satz2 -/
def urteil93_2007 (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  AustrianLawLean.StGB.AnmerkungsartikelUebergang.uebergangsregel (ab .bgbl93_2007) urteil erfolg

/-- Art 7 (BGBl I 109/2007): wie Art 6; der Tag des Inkrafttretens steht nicht im Artikel und ist Eingabe.
    @key art7/t1/satz1, art7/t1/satz2 -/
def urteil109_2007 (inkraft : Datum) (urteil : Option Datum) (erfolg : Option Rechtsmittelerfolg) : Option Vorgehen :=
  AustrianLawLean.StGB.AnmerkungsartikelUebergang.uebergangsregel inkraft urteil erfolg

/-- **Sätze (§ 62 Abs 4, Art 4 und 6):** Grenztage; Erneuerung zählt seit 2001, nicht schon 1989. -/
theorem jggUebergang_urteil :
    urteil62 (some ⟨1988, 12, 31⟩) none = some .nichtAnzuwenden ∧ urteil62 (some ⟨1989, 1, 1⟩) none = none ∧
    urteil62 (some ⟨1988, 12, 31⟩) (some .wiederaufnahme) = some .nachParagraphen1Und61 ∧
    urteil62 (some ⟨1988, 12, 31⟩) (some .erneuerung) = some .nichtAnzuwenden ∧
    urteil93_2007 (some ⟨2007, 12, 31⟩) (some .erneuerung) = some .nachParagraphen1Und61 ∧
    urteil93_2007 (some ⟨2007, 12, 31⟩) none = some .nichtAnzuwenden ∧ urteil93_2007 (some ⟨2008, 1, 1⟩) none = none ∧
    urteil19_2001 ⟨2001, 2, 1⟩ false .ja (some ⟨2001, 6, 30⟩) none = .vorgehen .nichtAnzuwenden ∧
    urteil19_2001 ⟨2001, 2, 1⟩ false .nein (some ⟨2001, 6, 30⟩) none = .keineAussage ∧
    urteil19_2001 ⟨2001, 2, 1⟩ false .ja (some ⟨2001, 7, 1⟩) none = .keineAussage ∧
    urteil19_2001 ⟨2001, 2, 1⟩ true .ja (some ⟨2001, 6, 30⟩) none = .keineAussage ∧
    urteil19_2001 ⟨2001, 2, 1⟩ true .ja (some ⟨2001, 2, 1⟩) none = .vorgehen .nichtAnzuwenden ∧
    urteil109_2007 ⟨2008, 1, 1⟩ (some ⟨2007, 12, 31⟩) none = some .nichtAnzuwenden := by
  decide

/-! ## Weitere Regeln des § 62 -/

/-- § 62 Abs 6: Für Rechtsmittel gegen eine vor Inkrafttreten in einem Strafverfahren getroffene vormundschafts-, pflegschafts- oder jugendwohlfahrtsrechtliche Verfügung gelten die bisherigen Bestimmungen.
    @key p62/abs6 -/
def bisherigeBestimmungenFuerRechtsmittel62 (verfuegung : Datum) : Bool := verfuegung.lt (ab .stammfassung)

/-- § 62 Abs 7: Sind die durch Art III geänderten Bestimmungen des Tilgungsgesetzes anzuwenden? Nicht auf Verurteilungen, die vor dem 1. Jänner 1990 rechtskräftig werden.
    @key p62/abs7 -/
def tilgungNeu62 (rechtskraft : Datum) : Bool := !rechtskraft.lt ⟨1990, 1, 1⟩

/-! ## Weitere Regeln des § 63 -/

/-- § 63 Abs 5 Satz 2: Ist § 27 Abs 1 Z 2 (Fassung 2009) anzuwenden? Auf Verfahren mit Anklage nach dem 1. Juni 2009.
    @key p63/abs5/satz2 -/
def neuerParagraph27Z2 (anklage : Datum) : Bool := (⟨2009, 6, 1⟩ : Datum).lt anklage

/-- Gericht, vor dem das Verfahren zu führen ist. -/
inductive Gericht64 where
  | bisheriges
  | nunmehrZustaendiges
  deriving DecidableEq, Repr

/-- § 63 Abs 7: Die Aufhebung des § 25 (seit 2011): Verfahren, die bis 31. Dezember 2010 anhängig wurden, bleiben bei diesem Gericht; wird nach dem Inkrafttreten ein Urteil aufgehoben, ist das nunmehr zuständige Gericht zuständig. `none` (der Absatz sagt nichts), wenn erst danach anhängig.
    @key p63/abs7/satz1, p63/abs7/satz2 -/
def gericht25 (anhaengigSeit : Datum) (urteilAufgehobenNach2010 : Bool) : Option Gericht64 :=
  if urteilAufgehobenNach2010 then some .nunmehrZustaendiges
  else if anhaengigSeit.lt ⟨2011, 1, 1⟩ then some .bisheriges else none

/-- § 63 Abs 16 Satz 1: Ist bis 31. Dezember 2023 eine Fallkonferenz einzuberufen? Für am 1. September 2023 Untergebrachte ohne Anlasstat nach § 5 Z 6b, wenn nicht schon zuvor bedingt entlassen.
    @key p63/abs16/satz1 -/
def fallkonferenzBis2023 (am1September2023Untergebracht keineAnlasstatNach5Z6b schonZuvorBedingtEntlassen : Bool) : Bool :=
  am1September2023Untergebracht && keineAnlasstatNach5Z6b && !schonZuvorBedingtEntlassen

/-- § 63 Abs 16 Satz 2: Sind die Betroffenen bedingt zu entlassen? Sofern die Voraussetzungen dafür vorliegen; ohne Betroffenheit sagt der Satz nichts (`offen`).
    @key p63/abs16/satz2 -/
def bedingtZuEntlassen63 (betroffen : Bool) (voraussetzungenLiegenVor : Wertung) : Wertung :=
  if betroffen then voraussetzungenLiegenVor else .offen

/-- § 63 Abs 17: Ist ein Beschluss ohne Wirkung? Bis 31. August 2023 gefasst, mit Entlassung, gestützt auf § 5 Z 6b oder § 17b in der Fassung 223/2022.
    @key p63/abs17 -/
def beschlussWirkungslos63 (beschluss : Datum) (entlassungAusgesprochen gestuetztAufDieseBestimmungen : Bool) : Bool :=
  beschluss.lt ⟨2023, 9, 1⟩ && entlassungAusgesprochen && gestuetztAufDieseBestimmungen

/-! ## § 64: Zuständigkeit und Besetzung beim Inkrafttreten -/

/-- § 64: Vor welchem Gericht? Ein Urteil, das nach dem Inkrafttreten aufgehoben wird: das neu zuständige; sonst bleibt es bei einer vor dem Inkrafttreten eingebrachten Anklage; ohne solche ist beim neu zuständigen Gericht einzubringen.
    @key p64/t1/satz1, p64/t1/satz2, p64/t1/satz3 -/
def gericht64 (anklageVorInkrafttretenEingebracht urteilNachInkrafttretenAufgehoben : Bool) : Gericht64 :=
  if urteilNachInkrafttretenAufgehoben then .nunmehrZustaendiges
  else if anklageVorInkrafttretenEingebracht then .bisheriges else .nunmehrZustaendiges

/-! ## Art 3 (BGBl I 30/2003): Auflösung des Jugendgerichtshofs Wien -/

/-- Art der am 30. Juni 2003 anhängigen Sache. -/
inductive Sache2003 where
  | pflegschaftZweiteInstanz
  | strafsacheGerichtshofErsterInstanz
  | bezirksgerichtlicheSache
  deriving DecidableEq, Repr

/-- Übernehmendes Gericht. -/
inductive Gericht2003 where
  | landesgerichtZivilrechtssachenWien
  | landesgerichtStrafsachenWien
  | oertlichZustaendigesBezirksgericht
  deriving DecidableEq, Repr

/-- Art 3 § 2 Abs 2 bis 4: Wer führt die am 30. Juni 2003 beim Jugendgerichtshof Wien anhängigen Sachen weiter?
    @key art3p2/abs2, art3p2/abs3, art3p2/abs4 -/
def weiterfuehrend2003 : Sache2003 → Gericht2003
  | .pflegschaftZweiteInstanz => .landesgerichtZivilrechtssachenWien
  | .strafsacheGerichtshofErsterInstanz => .landesgerichtStrafsachenWien
  | .bezirksgerichtlicheSache => .oertlichZustaendigesBezirksgericht

/-- Art 3 § 2 Abs 8: Wer ist bei Verfahrenshandlungen nach rechtskräftiger Beendigung (etwa auf Antrag auf Wiederaufnahme) zuständig? War das Verfahren beim Jugendgerichtshof Wien anhängig, das Gericht nach Abs 2 bis 4; sonst sagt der Absatz nichts (`none`).
    @key art3p2/abs8 -/
def auchNachBeendigung2003 (warBeimJugendgerichtshofAnhaengig : Bool) (s : Sache2003) : Option Gericht2003 :=
  if warBeimJugendgerichtshofAnhaengig then some (weiterfuehrend2003 s) else none

/-- Art 3 § 2 Abs 9: Gilt ein an den Jugendgerichtshof gerichteter Schriftsatz als beim neu zuständigen Gericht angebracht? In den Sachen der Abs 2 bis 4 und 6.
    @key art3p2/abs9 -/
def schriftsatzGiltAlsAngebracht2003 (ansJugendgerichtshof sacheDerAbs2bis4oder6 : Bool) : Bool :=
  ansJugendgerichtshof && sacheDerAbs2bis4oder6

/-- Art 3 § 2 Abs 6: Wer ist seit 1. Juli 2003 Vollzugsgericht an Stelle des Jugendgerichtshofs? Davor sagt der Absatz nichts.
    @key art3p2/abs6 -/
def vollzugsgericht2003 (tag : Datum) : Option Gericht2003 :=
  if tag.lt ⟨2003, 7, 1⟩ then none else some .landesgerichtStrafsachenWien

/-- Art 3 § 2 Abs 7: Sind Verhandlungen neu durchzuführen? Nicht, soweit die Richterin oder der Richter derselbe bleibt; sonst sagt der Absatz nichts.
    @key art3p2/abs7 -/
def neuDurchfuehren2003 (richterAendert : Bool) : Wertung := if richterAendert then .offen else .nein

/-- Art 3 § 4: Ist § 29 (Fassung 2003) auf ein vor dem 1. Juli 2003 anhängiges Verfahren anzuwenden? Nur bei Einbringung eines Strafantrags oder einer Anklageschrift oder bei Aufhebung eines Urteils; später anhängige nennt der Paragraph nicht (`offen`).
    @key art3p4/t1 -/
def paragraph29Neu2003 (anhaengigSeit : Datum) (anklageEingebracht urteilAufgehoben : Bool) : Wertung :=
  if anhaengigSeit.lt ⟨2003, 7, 1⟩ then Wertung.ofBool (anklageEingebracht || urteilAufgehoben) else .offen

/-! ## Art 4 (BGBl 526/1993): Untersuchungshaft -/

/-- Art 4 Abs 5 Satz 1: Sind die neuen §§ 194 StPO und 35 Abs 3 JGG anzuwenden? Ab dem 1. Jänner 1994, auch auf vorher verhängte Untersuchungshaft.
    @key art4@NOR12160288/abs5/satz1 -/
def neueHaftdauer1993 (tag : Datum) : Option Bool :=
  if tag.lt (ab .bgbl526_1993) then none else some true

/-- Art 4 Abs 5 Satz 2: Verliert ein Verlängerungsbeschluss des Gerichtshofs zweiter Instanz nach den bisherigen §§ 193 Abs 4 StPO und 35 Abs 3 JGG seine Wirksamkeit? Ja ab 1. Jänner 1994.
    @key art4@NOR12160288/abs5/satz2 -/
def alterVerlaengerungsbeschlussWirksam (tag : Datum) : Bool := tag.lt (ab .bgbl526_1993)

/-! ## Art 4 (BGBl I 19/2001): junge Erwachsene -/

/-- Art 4 Abs 3 Satz 1: Bleibt das bisher zuständige Gericht für Strafsachen junger Erwachsener zuständig? Wenn sie vor dem 1. Juli 2001 anhängig geworden sind.
    @key art4@NOR40016965/abs3/satz1 -/
def bisherigesGericht2001 (anhaengigSeit : Option Datum) (jungerErwachsener : Wertung) : Aussage :=
  AustrianLawLean.StGB.AnmerkungsartikelUebergang.bisherZustaendig anhaengigSeit jungerErwachsener

/-- Art 4 Abs 3 Satz 2: Gilt das auch für Verfahrenshandlungen nach rechtskräftiger Beendigung? Ja, außer bei Erneuerung des Strafverfahrens.
    @key art4@NOR40016965/abs3/satz2 -/
def auchNachEnde2001 (erneuerung : Bool) : Bool := !erneuerung

/-- Art 4 Abs 3 Satz 3: Ist § 28 JGG anzuwenden? In diesen Strafsachen nicht; sonst sagt der Satz nichts.
    @key art4@NOR40016965/abs3/satz3 -/
def paragraph28Anwendbar2001 (sacheDesAbs3 : Bool) : Wertung := if sacheDesAbs3 then .nein else .offen

/-- **Sätze (§§ 62 bis 64, Art 3 und 4):** Grenztage der Verfahrensregeln. -/
theorem jggUebergang_verfahren :
    bisherigeBestimmungenFuerRechtsmittel62 ⟨1988, 12, 31⟩ = true ∧ bisherigeBestimmungenFuerRechtsmittel62 ⟨1989, 1, 1⟩ = false ∧
    tilgungNeu62 ⟨1989, 12, 31⟩ = false ∧ tilgungNeu62 ⟨1990, 1, 1⟩ = true ∧
    neuerParagraph27Z2 ⟨2009, 6, 1⟩ = false ∧ neuerParagraph27Z2 ⟨2009, 6, 2⟩ = true ∧
    gericht25 ⟨2010, 12, 31⟩ false = some .bisheriges ∧ gericht25 ⟨2011, 1, 1⟩ false = none ∧ gericht25 ⟨2010, 1, 1⟩ true = some .nunmehrZustaendiges ∧
    fallkonferenzBis2023 true true false = true ∧ fallkonferenzBis2023 true false false = false ∧ fallkonferenzBis2023 true true true = false ∧
    fallkonferenzBis2023 false true false = false ∧ bedingtZuEntlassen63 true .ja = .ja ∧ bedingtZuEntlassen63 false .ja = .offen ∧
    beschlussWirkungslos63 ⟨2023, 8, 31⟩ true true = true ∧ beschlussWirkungslos63 ⟨2023, 9, 1⟩ true true = false ∧
    beschlussWirkungslos63 ⟨2023, 8, 31⟩ false true = false ∧ beschlussWirkungslos63 ⟨2023, 8, 31⟩ true false = false ∧
    gericht64 true false = .bisheriges ∧ gericht64 false false = .nunmehrZustaendiges ∧ gericht64 true true = .nunmehrZustaendiges := by
  decide

/-- **Sätze (Art 3 und 4):** Zuteilung, Vollzugsgericht, § 29, Untersuchungshaft und junge Erwachsene. -/
theorem jggUebergang_artikel :
    weiterfuehrend2003 .pflegschaftZweiteInstanz = .landesgerichtZivilrechtssachenWien ∧
    weiterfuehrend2003 .strafsacheGerichtshofErsterInstanz = .landesgerichtStrafsachenWien ∧
    weiterfuehrend2003 .bezirksgerichtlicheSache = .oertlichZustaendigesBezirksgericht ∧
    auchNachBeendigung2003 true .bezirksgerichtlicheSache = some .oertlichZustaendigesBezirksgericht ∧ auchNachBeendigung2003 false .bezirksgerichtlicheSache = none ∧
    schriftsatzGiltAlsAngebracht2003 true true = true ∧ schriftsatzGiltAlsAngebracht2003 true false = false ∧ schriftsatzGiltAlsAngebracht2003 false true = false ∧
    vollzugsgericht2003 ⟨2003, 6, 30⟩ = none ∧ vollzugsgericht2003 ⟨2003, 7, 1⟩ = some .landesgerichtStrafsachenWien ∧
    neuDurchfuehren2003 false = .nein ∧ neuDurchfuehren2003 true = .offen ∧
    paragraph29Neu2003 ⟨2003, 6, 30⟩ true false = .ja ∧ paragraph29Neu2003 ⟨2003, 6, 30⟩ false true = .ja ∧
    paragraph29Neu2003 ⟨2003, 6, 30⟩ false false = .nein ∧ paragraph29Neu2003 ⟨2003, 7, 1⟩ true true = .offen ∧
    paragraph28Anwendbar2001 true = .nein ∧ paragraph28Anwendbar2001 false = .offen := by
  decide

/-- **Sätze (Art 4):** Untersuchungshaft und junge Erwachsene. -/
theorem jggUebergang_art4 :
    neueHaftdauer1993 ⟨1994, 1, 1⟩ = some true ∧ neueHaftdauer1993 ⟨1993, 12, 31⟩ = none ∧
    alterVerlaengerungsbeschlussWirksam ⟨1993, 12, 31⟩ = true ∧ alterVerlaengerungsbeschlussWirksam ⟨1994, 1, 1⟩ = false ∧
    inkraft19_2001JGG ⟨2001, 2, 1⟩ false = ⟨2001, 7, 1⟩ ∧ inkraft19_2001JGG ⟨2001, 2, 1⟩ true = ⟨2001, 2, 2⟩ ∧
    bisherigesGericht2001 (some ⟨2001, 6, 30⟩) .ja = .gilt ∧ bisherigesGericht2001 (some ⟨2001, 7, 1⟩) .ja = .keineAussage ∧
    bisherigesGericht2001 none .ja = .offen ∧ auchNachEnde2001 false = true ∧ auchNachEnde2001 true = false := by
  decide +kernel

end AustrianLawLean.JGG.Uebergang
