import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UG.Studienformen

/-!
# Befristete Übergangsregeln des § 143 UG

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 143 (`NOR40282514`); Fassung zum 15. September 2021 (`NOR40237387`) für den Beginn des Abs 92.

Zitate:
* **§ 143 UG:**
  * § 143 Abs 1: „Die Bestimmungen dieses Bundesgesetzes treten mit 1. Oktober 2002 in Kraft, soweit im Folgenden nicht anderes bestimmt ist.“
  * § 143 Abs 2 Satz 1: „Der II.“
  * § 143 Abs 2 Satz 2: „Teil dieses Bundesgesetzes tritt mit 1. Jänner 2004 in Kraft.“
  * § 143 Abs 3: „Die §§ 120 bis 122 treten mit dem auf die Kundmachung folgenden Tag in Kraft.“
  * § 143 Abs 4: „Die Bestimmungen des UOG 1993 mit Ausnahme der Verfassungsbestimmungen treten mit Ablauf des 31. Dezember 2003 außer Kraft.“
  * § 143 Abs 5: „Die Bestimmungen des KUOG mit Ausnahme der Verfassungsbestimmungen treten mit Ablauf des 31. Dezember 2003 außer Kraft.“
  * § 143 Abs 6: „Das Bundesgesetz über die Abgeltung von wissenschaftlichen und künstlerischen Tätigkeiten an Universitäten und Universitäten der Künste, BGBl. Nr. 463/1974, tritt, soweit nicht die §§ 132 Abs. 2 und 133 Abs. 3 anderes bestimmen, mit Ablauf des 31. Dezember 2003 außer Kraft.“
  * § 143 Abs 7: „Das Hochschul-Taxengesetz 1972, BGBl. Nr. 76/1972, tritt mit Ablauf des 31. Dezember 2003 außer Kraft.“
  * § 143 Abs 8: „§ 112 tritt mit 1. Oktober 2018 außer Kraft.“
  * § 143 Abs 9: „Die Bestimmungen des Universitäts-Studiengesetzes (UniStG) mit Ausnahme der Verfassungsbestimmungen treten mit Ablauf des 31. Dezember 2003 außer Kraft.“
  * § 143 Abs 10: „Das Inhaltsverzeichnis, § 13 Abs. 1 bis 3 und Abs. 8 bis 10, § 13a, § 31 Abs. 4, § 32 Abs. 1 erster Satz und Abs. 2, § 94 Abs. 1 und 3, § 122 Abs. 2 Z 5, 9, 10 und 11, § 135 Abs. 3 sowie § 141 Abs. 3 und 7 in der Fassung des Bundesgesetzes BGBl. I Nr. 96/2004 treten mit 1. Oktober 2004 in Kraft.“
  * § 143 Abs 11: „§ 124b in der Fassung BGBl. I Nr. 87/2007 tritt mit Ablauf des 30. Juni 2009 außer Kraft.“
  * § 143 Abs 12: „§ 61 Abs. 1 und Abs. 2, § 91 Abs. 1 und Abs. 2 sowie § 92 Abs. 1 Ziffer 4 bis 6, sowie § 141 Abs. 8 und 9 sowie § 143 Abs. 11 des Bundesgesetzes in der Fassung BGBl. I Nr. 134/2008 treten mit 1. Jänner 2009 in Kraft, §124b des Bundesgesetzes in der Fassung BGBl. I Nr. 134/2008 tritt mit 1. Juli 2009 in Kraft.“
  * § 143 Abs 12a: „Die Überschrift, das Inhaltsverzeichnis, die §§ 5, 9, 10, 11, 12, 13, 15, 16, 19, 20, 21, 22, 23, 23a, 23b, 24, 25, 29, 32, 42, 43, 45, 46, 49, 51, 54 Abs. 3, Abs. 3a, Abs. 5, Abs. 9, Abs. 9a, Abs. 10, Abs. 11 und Abs. 12, 56, 59, 60, 61, 63, 64, 65, 66, 67, 78, 79, 85, 86, 87, 91, 92, 98, 99, 100, 103, 107, 108a, 109, 119, 124, 124b, 125, 128, und 141 in der Fassung des Bundesgesetzes BGBl. I Nr. 81/2009 treten mit 1. Oktober 2009 in Kraft.“
  * § 143 Abs 13 Satz 1: „§ 64a in der Fassung des Bundesgesetzes BGBl. I Nr. 81/2009 tritt mit 1. Oktober 2010 in Kraft.“
  * § 143 Abs 13 Satz 2: „Verordnungen aufgrund des § 64a dürfen bereits vor dem 1. Oktober 2010 erlassen werden, sie dürfen aber frühestens mit 1. Oktober 2010 in Kraft treten.“
  * § 143 Abs 14 Satz 1: „Das Bundesgesetz über die Erlangung studienrichtungsbezogener Studienberechtigungen an Universitäten und Hochschulen künstlerischer Richtung (Studienberechtigungsgesetz – StudBerG), BGBl. Nr. 292/1985, tritt mit Ablauf des 30. September 2010 außer Kraft.“
  * § 143 Abs 14 Satz 2: „Es ist jedoch auf Bewerberinnen und Bewerber, die vor dem 1. Oktober 2010 bereits zur Studienberechtigungsprüfung zugelassen waren, bis zum Ablauf des 30. September 2012 weiterhin anzuwenden.“
  * § 143 Abs 15: „§ 54 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 81/2009 tritt mit 1. Oktober 2012 in Kraft.“
  * § 143 Abs 16: „Die Funktionsperiode der am 1. Oktober 2009 bestehenden Universitätsräte endet mit Ablauf des 28. Februar 2013.“
  * § 143 Abs 17 Satz 1: „Die Funktionsperiode der am 1. Jänner 2010 bestehenden Senate endet mit Ablauf des 30. September 2010. Diese Senate haben die Größe der neuen Senate gemäß § 25 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 81/2009 rechtzeitig vor Ablauf der Funktionsperiode festzulegen; kommt ein Beschluss nicht zustande, besteht der Senat aus 18 Mitgliedern.“
  * § 143 Abs 17 Satz 2: „Für die Wahlen zum Senat, die im Jahr 2009 stattfinden, sind die am 1. Jänner 2009 gültigen Bestimmungen weiterhin anzuwenden.“
  * § 143 Abs 17 Satz 3: „Für die Konstituierung von Senaten ab dem 1. Jänner 2010, ist § 25 in der Fassung des Bundesgesetzes BGBl. I Nr. 81/2009 anzuwenden.“
  * § 143 Abs 18: „Organe und Gremien, die am 1. Oktober 2009 konstituiert sind, gelten in Hinblick auf die sinngemäße Anwendung des Bundes-Gleichbehandlungsgesetzes als gesetzeskonform zusammengesetzt.“
  * § 143 Abs 19: „Auf Anträge auf Anerkennung von Diplom- und Masterarbeiten bzw. künstlerische Diplom- und Masterarbeiten, die vor dem 1. Jänner 2011 gestellt wurden, ist § 85 in der Fassung des Tages vor dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 81/2009 weiterhin anzuwenden.“
  * § 143 Abs 20: „Verfahren für die Wahl der Funktion der Rektorin oder des Rektors, die zum Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 81/2009 bereits durch Übermittlung der Ausschreibung an den Universitätsrat zur Stellungnahme eingeleitet wurden, sind nach den Bestimmungen für die Wahl der Rektorin oder des Rektors in der Fassung des Tages vor dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 81/2009 fortzuführen.“
  * § 143 Abs 21 Satz 1: „Bis zum 1. Oktober 2013 ist für jedes an der Universität eingerichtete Bachelorstudium im Curriculum ein Qualifikationsprofil zu erstellen und im Mitteilungsblatt zu verlautbaren.“
  * § 143 Abs 21 Satz 2: „Ist der Senat bei der Erlassung des Qualifikationsprofils säumig, hat der Universitätsrat von Amts wegen ein Qualifikationsprofil zu erstellen.“
  * § 143 Abs 21 Satz 3: „Ist der Universitätsrat säumig, hat die Bundesministerin oder der Bundesminister die Ersatzvornahme vorzunehmen.“
  * § 143 Abs 24 Satz 1: „§ 124b in der Fassung des Bundesgesetzes BGBl. I Nr. 81/2009 tritt mit 1. Juli 2009 in Kraft und mit Ablauf des 31. Dezember 2015 außer Kraft.“
  * § 143 Abs 24 Satz 2: „Die Bundesministerin oder der Bundesminister hat die Auswirkungen des § 124b auf die Anzahl der Studierenden zu evaluieren und dem Nationalrat spätestens im Dezember 2015 einen Bericht über das Ergebnis der Evaluierung vorzulegen.“
  * § 143 Abs 25: „§ 29 Abs. 5 letzter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 81/2009 ist nur auf jene Vereinbarungen über die Zusammenarbeit anzuwenden, die nach dem Inkrafttreten dieser Bestimmung abgeschlossen werden.“
  * § 143 Abs 26: „Personen, die am 30. September 2009 als Universitätsprofessorin oder Universitätsprofessor gemäß § 99 aufgenommen sind, haben das Recht, Anträge auf Verlängerung ihrer Bestellung zu stellen, wobei insgesamt eine Bestellungsdauer von bis zu fünf Jahren zulässig ist.“
  * § 143 Abs 27 Satz 1: „§ 60 Abs. 1b sowie § 66 Abs. 1 und 1a in der Fassung des Bundesgesetzes BGBl. I Nr. 13/2011 sind auf Studierende, die das Studium ab dem Wintersemester 2011/2012 beginnen, anzuwenden.“
  * § 143 Abs 29 Satz 1: „§ 12 Abs. 2, Abs. 3 erster Satz und Abs. 5 bis 9 in der Fassung des 2. Stabilitätsgesetzes 2012, BGBl. I Nr. 35/2012, treten mit 1. Jänner 2013 in Kraft, wobei die im Jahr 2012 stattfindenden Verhandlungen für die Leistungsvereinbarungen der Leistungsvereinbarungsperiode 2013 bis 2015 sowie deren Abschlüsse bereits in Hinblick auf die ab 1. Jänner 2013 geltenden Rechtslage erfolgen.“
  * § 143 Abs 29 Satz 2: „Die Verordnung gemäß § 12 Abs. 9 in der Fassung des 2. Stabilitätsgesetzes 2012 kann bereits vor dem 1. Jänner 2013 erlassen werden, sie darf aber frühestens mit 1. Jänner 2013 in Kraft treten.“
  * § 143 Abs 29a Satz 1: „§ 61 Abs. 1, 2 und 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2012 sind erstmalig für das Wintersemester 2012/2013 anzuwenden.“
  * § 143 Abs 29a Satz 2: „§ 90 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2012 ist auf Nostrifizierungsanträge anzuwenden, die nach dem 1. Mai 2012 gestellt werden.“
  * § 143 Abs 30 Satz 1: „Studienbeiträge gemäß § 91 Abs. 1 bis 3 in der Fassung BGBl. I Nr. 18/2013 sind ab dem Sommersemester 2013 zu entrichten.“
  * § 143 Abs 30 Satz 2: „Kommt es bis 1. Juni 2014 zu keiner Neuerung der Studienbeitragsregelung, so bleibt die vorliegende Fassung in Geltung.“
  * § 143 Abs 31 Satz 1: „§ 143 Abs. 22 und 28 treten mit Ablauf des 28. Februar 2013 außer Kraft.“
  * § 143 Abs 31 Satz 2: „§ 66 Abs. 1, Abs. 1a und Abs. 1b treten mit Ablauf des 31. Dezember 2015 außer Kraft.“
  * § 143 Abs 31 Satz 3: „Die Bundesministerin oder der Bundesminister hat die Auswirkungen der Studieneingangs- und Orientierungsphase in Zusammenarbeit mit den Universitäten zu evaluieren und dem Nationalrat spätestens im Dezember 2015 einen Bericht über das Ergebnis der Evaluierung vorzulegen.“
  * § 143 Abs 32 Satz 1: „§§ 12 und 13 sind unter Berücksichtigung der §§ 14a bis 14g in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2013 bis spätestens 31. März 2014 zu ändern.“
  * § 143 Abs 32 Satz 2: „Sollte bis zu diesem Zeitpunkt keine entsprechende Änderung der §§ 12 und 13 erfolgt sein, treten die §§ 14a bis 14g mit Ablauf des 31. März 2014 außer Kraft.“
  * § 143 Abs 33 Satz 1: „§§ 64 und 66 sind unter Berücksichtigung der §§ 14g und 14i in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2013 bis spätestens 31. März 2014 zu ändern.“
  * § 143 Abs 33 Satz 2: „Sollte bis zu diesem Zeitpunkt keine entsprechende Änderung der §§ 64 und 66 erfolgt sein, tritt § 14i mit Ablauf des 31. März 2014 außer Kraft.“
  * § 143 Abs 34 Satz 1: „§ 14h tritt mit 1. Jänner 2013 in Kraft und mit Ablauf des 31. Dezember 2015 außer Kraft.“
  * § 143 Abs 34 Satz 2: „Die Bundesministerin oder der Bundesminister hat die Auswirkungen der Zulassungsvoraussetzungen gemäß § 14h in Zusammenarbeit mit den Universitäten zu evaluieren und dem Nationalrat spätestens im Dezember 2015 einen Bericht über das Ergebnis der Evaluierung vorzulegen.“
  * § 143 Abs 34 Satz 3: „Schwerpunkt der Evaluierung ist die Zusammensetzung der Studienwerberinnen und -werber bzw. der Studierenden in sozialer und kultureller Hinsicht sowie nach Geschlecht und Staatsangehörigkeit.“
  * § 143 Abs 35: „§ 13 Abs. 9 und 10, § 13a Abs. 6, § 25 Abs. 1 Z 12, § 43 Abs. 7, § 45 Abs. 7, § 46 Abs. 1 und 2, § 79 Abs. 1, § 92 Abs. 8, § 103 Abs. 9 und § 125 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 79/2013 treten mit 1. Jänner 2014 in Kraft.“
  * § 143 Abs 35a: „§ 63 Abs. 1 Z 5a und Abs. 12 in der Fassung des Bundesgesetzes BGBl. I Nr. 124/2013 sind auf Studierende, die das Studium ab dem Wintersemester 2014/2015 beginnen, anzuwenden.“
  * § 143 Abs 36: „Kollegialorgane und Gremien, die am 1. März 2015 konstituiert sind, gelten bis zum Ende ihrer Funktionsperiode im Hinblick auf § 20a als gesetzeskonform zusammengesetzt.“
  * § 143 Abs 37 Satz 1: „Das Inhaltsverzeichnis, §§ 2 Z 13 und 14, 7 Abs. 1, 13 Abs. 2 Z 1, 13b samt Überschrift, 15 Abs. 4a, 19 Abs. 2 Z 2, 2a, der Einleitungsteil zu 21 Abs. 1, Abs. 1 Z 13, 4, 5, 11 und 16, die Überschrift zu 23b, 23b Abs. 1, 25 Abs. 4 Z 2, 26 Abs. 1, 29 Abs. 1 und 5, 35a samt Überschrift, 40 Abs. 1, der 8. Unterabschnitt des 2. Abschnitts des I. Teils, 46 Abs. 4, 51 Abs. 2 Z 3, 4, 5, 11, 12a und 13a, 52 Abs. 1 und 2, 54 Abs. 1 Z 10 und 11, 54 Abs. 3, 54 Abs. 9, 56, 57, 59 Abs. 2 Z 5, 60 Abs. 1b und 6, 61 Abs. 2 Z 3, Abs. 3 Z 5, 63 Abs. 1 Z 4, 64 Abs. 1 Z 6 bis 8, 64 Abs. 4, 5 und 6, 66 Abs. 1 bis 6, 67 Abs. 1 und 2, 68 Abs. 2, 70 Abs. 2, der 3a. Abschnitt des II.“
  * § 143 Abs 37 Satz 2: „Teils, 72, 73 Abs. 1, 74 Abs. 2 und 4, 75 Abs. 1 bis 3, 77 Abs. 1, 79 Abs. 5 und 6, 78 Abs. 8, die Überschrift zu 82, 82 Abs. 1 und 2, 84 Abs. 2, 85 samt Überschrift, 86, 87 Abs. 1, 90 Abs. 3, 98 Abs. 4, 99 Abs. 4, 109 Abs. 3 und 4, 115 samt Überschrift, 119 Abs. 6 Z 1, 123a, 123b Abs. 5 und 6, 125 Abs. 1, 135 Abs. 3 bis 6 sowie 143 Abs. 8, 12a, 23, 24, 29a, 35a, 37 bis 44 in der Fassung des Bundesgesetzes BGBl. I Nr. 131/2015 treten mit 1. Jänner 2016 in Kraft.“
  * § 143 Abs 37 Satz 3: „§ 99 Abs. 5 bis 7 treten mit 1. Oktober 2016 in Kraft.“
  * § 143 Abs 38: „§ 21 Abs. 4 und 5 in der Fassung des BGBl. I Nr. 131/2015 sind erst auf die Zusammensetzung der Universitätsräte für die mit 1. März 2018 beginnende Funktionsperiode anzuwenden.“
  * § 143 Abs 39: „§ 21 Abs. 11 in der Fassung des Bundesgesetzes BGBl. I Nr. 131/2015 ist ab Beginn der Funktionsperiode für die Universitätsräte am 1. März 2018 anzuwenden.“
  * § 143 Abs 40: „§ 13 Abs. 2 Z 1 lit. k, l und m, § 54 Abs. 6d und § 64 Abs. 6 treten mit Ablauf des 31. Dezember 2015 außer Kraft.“
  * § 143 Abs 41 Satz 1: „§ 66 in der Fassung des Bundesgesetzes BGBl. I Nr. 131/2015 tritt mit 1. Jänner 2016 in Kraft und mit Ablauf des 31. Dezember 2027 außer Kraft.“
  * § 143 Abs 41 Satz 2: „Die Bundesministerin oder der Bundesminister hat die Auswirkungen der Studieneingangs- und Orientierungsphase ab dem Jahr 2022 in Zusammenarbeit mit den Universitäten zu evaluieren und dem Nationalrat spätestens im Dezember 2026 einen Bericht über das Ergebnis der Evaluierung vorzulegen.“
  * § 143 Abs 42 Satz 1: „Der 3a. Abschnitt des II.“
  * § 143 Abs 42 Satz 2: „Teils samt Überschrift (§§ 71a bis 71d samt Überschriften) tritt mit 1. Jänner 2016 in Kraft und mit Ablauf des 31. Dezember 2027 außer Kraft.“
  * § 143 Abs 42 Satz 3: „Die Bundesministerin oder der Bundesminister hat die Auswirkungen der Zugangsregelungen ab dem Jahr 2022 in Zusammenarbeit mit den Universitäten zu evaluieren und dem Nationalrat spätestens im Dezember 2026 einen Bericht über das Ergebnis der Evaluierung vorzulegen.“
  * § 143 Abs 42 Satz 4: „Schwerpunkt der Evaluierung ist die Zusammensetzung der Studienwerberinnen und -werber bzw. der Studierenden sowie jener Personen, die sich für ein Aufnahme- oder Auswahlverfahren angemeldet haben, aber die nicht zur Prüfung erschienen sind, nach soziodemografischen Merkmalen wie zB Geschlecht, Bildungshintergrund der Eltern und Staatsangehörigkeit.“
  * § 143 Abs 42 Satz 5: „Es ist zulässig, von den Studienwerberinnen und -werbern bzw. Prüfungs-teilnehmerinnen und -teilnehmern deren Herkunft sowie die Herkunft und Bildungslaufbahn der Eltern im Sinne des § 18 Abs. 6 des Bildungsdokumentationsgesetzes 2020, BGBl. I Nr. 20/2021, zu erfassen und anonymisiert und aggregiert für statistische Zwecke und Evaluierungszwecke zu verarbeiten.“
  * § 143 Abs 43: „Für die Änderung der Curricula von Studien, die von § 14h in der Fassung des Bundesgesetzes BGBl I Nr. 52/ 2013 umfasst sind, ist bis zum 1. Oktober 2016 § 54 Abs. 5 letzter Satz nicht anzuwenden.“
  * § 143 Abs 44: „Änderungen der Curricula, die aufgrund von § 66 in der Fassung des Bundesgesetzes BGBl. I Nr. 131/2015 erforderlich sind, sind bis spätestens 30. Juni 2017 zu verlautbaren.“
  * § 143 Abs 45: „Die Verordnung der Bundesregierung über die Festsetzung einer Zahl an Studienplätzen für Studienanfängerinnen und Studienanfänger und über die Ermächtigung an Rektorate zur Festlegung eines qualitativen Aufnahmeverfahrens, BGBl. II Nr. 133/2010, tritt mit Ablauf des 31. Dezember 2015 außer Kraft.“
  * § 143 Abs 46: „§ 71b Abs. 7 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 8/2018 ist mit der Maßgabe anzuwenden, dass für die Zulassung zum Studium bis zum Wintersemester 2019/2020 die Zurverfügungstellung des Prüfungsstoffes auf der Homepage der Universität oder in anderer geeigneter Form erfolgen kann.“
  * § 143 Abs 47 Satz 1: „Die Bestimmungen des Bundesgesetzes BGBl. I Nr. 129/2017 treten mit 1. Oktober 2017 in Kraft.“
  * § 143 Abs 47 Satz 2: „Verordnungen auf Grund des Bundesgesetzes BGBl. I Nr. 129/2017 können bereits ab dem seiner Kundmachung folgenden Tag erlassen werden.“
  * § 143 Abs 47 Satz 3: „Diese Verordnungen sind frühestens gleichzeitig mit dem Inkrafttreten dieses Bundesgesetzes in Kraft zu setzen.“
  * § 143 Abs 47 Satz 4: „Änderungen von Curricula, Satzungen und anderen Verordnungen, die aufgrund des Bundesgesetzes BGBl. I Nr. 129/2017 erforderlich sind, sind bis spätestens 30. Juni 2019 zu verlautbaren.“
  * § 143 Abs 47 Satz 5: „Abschnitt 6a des Teil VIII in der Fassung des Bundesgesetzes BGBl. I Nr. 129/2017 tritt mit 1. August 2017 in Kraft.“
  * § 143 Abs 48: „Die Verleihung eines akademischen Bachelorgrades für den Abschluss eines Human- oder Zahnmedizinischen Bachelorstudiums ist ab dem 1. Juni 2017 zulässig.“
  * § 143 Abs 49 Satz 1: „Das Inhaltsverzeichnis, § 12, §§ 12a und 12b samt Überschriften, § 13 Abs. 2 Z 1 lit. b, c und g, § 13 Abs. 2 Z 2, § 13 Abs. 3, § 20 Abs. 6 Z 15, § 21 Abs. 1 Z 1, § 22 Abs. 1 Z 4, § 23 Abs. 1 Z 4, § 51 Abs. 2 Z 14d bis 14g, § 61 Abs. 4, § 63 Abs. 1 Z 4 bis 6, § 99a, § 107 Abs. 2 Z 2 und 3 sowie § 141 in der Fassung des Bundesgesetzes BGBl. I Nr. 8/2018 treten mit 1. Februar 2018 in Kraft.“
  * § 143 Abs 49 Satz 2: „Die §§ 12, 12a und 12b, § 13 Abs. 2 Z 1 lit. b, c und g, § 13 Abs. 2 Z 2, § 13 Abs. 3 sowie § 141 in der Fassung des Bundesgesetzes BGBl. I Nr. 8/2018 sind erstmals auf die Leistungsvereinbarungsperiode 2019 bis 2021 anzuwenden.“
  * § 143 Abs 49 Satz 3: „Auf die Finanzierung der Universitäten für die laufende Leistungsvereinbarungsperiode 2016 bis 2018 sind die §§ 12, 13 sowie 141 in der am 31. Jänner 2018 geltenden Fassung weiterhin anzuwenden.“
  * § 143 Abs 49 Satz 4: „§ 13 Abs. 4 tritt mit Ablauf des 31. Jänner 2018 außer Kraft.“
  * § 143 Abs 50 Satz 1: „§ 63a Abs. 9 sowie der 3a. Abschnitt des II.“
  * § 143 Abs 50 Satz 2: „Teils samt Überschrift (§§ 71a bis 71d samt Überschriften) in der Fassung des Bundesgesetzes BGBl. I Nr. 8/2018 treten mit 1. Mai 2018 in Kraft und sind erstmals für die Zulassung zum Studium für das Wintersemester 2019/2020 anzuwenden.“
  * § 143 Abs 50 Satz 3: „Für die Zulassungen für das Wintersemester 2018/2019 sowie für das Sommersemester 2019 sind § 63a Abs. 9 sowie der 3a. Abschnitt des II.“
  * § 143 Abs 50 Satz 4: „Teils samt Überschrift in der am 30. April 2018 geltenden Fassung weiterhin anzuwenden.“
  * § 143 Abs 51 Satz 1: „§ 141a sowie § 141b zweiter Satz treten mit Ablauf des 31. Jänner 2018 außer Kraft.“
  * § 143 Abs 51 Satz 2: „In § 141c entfällt die Absatzbezeichnung … (1) … und die Abs. 2 und 3 treten mit Ablauf des 31. Jänner 2018 außer Kraft.“
  * § 143 Abs 52: „§ 141 Abs. 7 und § 141b in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2018 treten mit 1. Februar 2018 in Kraft.“
  * § 143 Abs 53: „Das Inhaltsverzeichnis, § 1, § 13a Abs. 4, § 14 Abs. 6, § 16 Abs. 6, § 17 Abs. 2, § 21 Abs. 2, § 29 Abs. 4 Z 2, § 42 Abs. 4, § 43 Abs. 4, § 45 Abs. 2, § 60 Abs. 5, § 119 Abs. 3 sowie § 143 Abs. 42 in der Fassung des Datenschutz-Anpassungsgesetzes 2018 – Wissenschaft und Forschung, BGBl. I Nr. 31/2018, treten mit 25. Mai 2018 in Kraft.“
  * § 143 Abs 54: „§ 30a und § 108 Abs. 5 treten mit Ablauf des 24. Mai 2018 außer Kraft.“
  * § 143 Abs 55: „Die §§ 60 Abs. 6 und 63 Abs. 1 Z 3, Abs. 10, 10a und 10b in der Fassung des Bundesgesetzes BGBl. I Nr. 56/2018 sind auf Anträge für die Zulassung zu Studien ab dem Sommersemester 2019 anzuwenden.“
  * § 143 Abs 56 Satz 1: „§ 29 Abs. 6, § 35, § 35a Abs. 2 und 3 sowie § 35b in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2018 treten an dem Tag in Kraft, der der Kundmachung folgt.“
  * § 143 Abs 56 Satz 2: „§ 52 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2018 tritt mit 1. Oktober 2018 in Kraft.“
  * § 143 Abs 57 Satz 1: „§ 125 Abs. 12 in der Fassung des Bundesgesetzes BGBl. I Nr. 52/2018 tritt an dem Tag in Kraft, der der Kundmachung folgt.“
  * § 143 Abs 57 Satz 2: „Allfällige vor Inkrafttreten dieser Regelung durch den Bund geleistete und noch nicht refundierte sozialversicherungsrechtliche Überweisungsbeträge sind dem Bund durch die Universität zu ersetzen.“
  * § 143 Abs 58 Satz 1: „§ 6 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 3/2019 tritt mit 1. Jänner 2019 in Kraft.“
  * § 143 Abs 58 Satz 2: „Für die Universität für Weiterbildung Krems (Donau-Universität Krems) gemäß § 6 Abs. 1 Z 22 ist das Bundesgesetz über die Universität für Weiterbildung Krems (UWK-Gesetz – UWKG), BGBl. I Nr. 22/2004, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 31/2018, anzuwenden.“
  * § 143 Abs 59: „§ 141b in der Fassung des Bundesgesetzes BGBl. I Nr. 135/2021 tritt mit 1. März 2021 in Kraft.“
  * § 143 Abs 60: „§ 53, § 141 Abs. 2 und 3 sowie § 143 Abs. 42 in der Fassung des Bundesgesetzes BGBl. I Nr. 20/2021 treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft.“
  * § 143 Abs 61 Satz 1: „Die Änderungen des Inhaltsverzeichnisses mit Ausnahme der Einträge, die die Universität für Weiterbildung Krems betreffen, § 1, § 2 Z 3a und 9, § 3 Z 4 und 9, § 6 Abs. 1 Z 22 und Abs. 7, § 12 Abs. 8, § 13 Abs. 2 Z 1 lit. a, § 13a Abs. 4, § 14 Abs. 1 und 2, § 15 Abs. 7, § 16 Abs. 1 und 2, § 20 Abs. 3a und 5a, § 20b Abs. 2, § 20c, § 21 Abs. 1 Z 13, § 21 Abs. 6, § 22 Abs. 1 Z 12, 12a und 12b, § 23 Abs. 2, 3 und 5, § 23a Abs. 1, 4 und 5, § 23b, § 25 Abs. 1 Z 5a, 10 und 10a, Einleitungssatz zu § 25 Abs. 4, § 25 Abs. 4 Z 2, Schlussteil zu § 25 Abs. 4, § 29 Abs. 4 Z 2, § 32 Abs. 1, § 39 Abs. 4, § 40 Abs. 1, die Überschrift des 3. Abschnitts des I. Teils, § 42 Abs. 2, Abs. 6 Z 2, Abs. 8 und 8f, § 43 Abs. 9, § 45 Abs. 5, § 47 Abs. 1, die Überschrift des 2. Abschnitts des III.“
  * § 143 Abs 61 Satz 2: „Teils, § 96 samt Überschrift, § 98 Abs. 2 zweiter Satz, Abs. 4a bis 9, § 99 Abs. 5, § 99a Abs. 1 bis 3, § 107 Abs. 1, § 108 Abs. 3, § 110 Abs. 1 und 7a, § 116 Abs. 3, § 111, § 116a samt Überschrift, § 118, §§ 118a samt Überschrift und 118b, § 124 Abs. 5, § 126 Abs. 4, § 135 Abs. 1, 3 bis 5 und 8, § 141 Abs. 2 bis 4 und Abs. 6 sowie § 143 Abs. 47 und 60 treten mit 1. Oktober 2021 in Kraft.“
  * § 143 Abs 62 Satz 1: „§ 23 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2021 ist auf eine am 1. Oktober 2021 bereits laufende Funktionsperiode der Rektorin oder des Rektors der Universität anzuwenden.“
  * § 143 Abs 62 Satz 2: „Vor dem 1. Oktober 2021 abgeschlossene Funktionsperioden bleiben außer Betracht.“
  * § 143 Abs 63 Satz 1: „§ 25 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2021 ist auf eine am 1. Oktober 2021 bereits laufende Funktionsperiode des Senats der Universität anzuwenden.“
  * § 143 Abs 63 Satz 2: „Vor dem 1. Oktober 2021 abgeschlossene Funktionsperioden bleiben außer Betracht.“
  * § 143 Abs 64: „Die Einträge im Inhaltsverzeichnis, die die Universität für Weiterbildung Krems betreffen, die §§ 40b bis 40e samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2021 treten mit 1. Jänner 2022 in Kraft.“
  * § 143 Abs 65 Satz 1: „Das Bundesgesetz über die Universität für Weiterbildung Krems (UWK-Gesetz – UWKG), BGBl. I Nr. 22/2004, zuletzt geändert durch das Bundesgesetz BGBl. I Nr. 31/2018, tritt mit Ablauf des 31. Dezembers 2021 außer Kraft.“
  * § 143 Abs 65 Satz 2: „Wird in anderen Bundesgesetzen auf Bestimmungen verwiesen, an deren Stelle mit Inkrafttreten dieses Bundesgesetzes neue Bestimmungen wirksam werden, sind diese Verweisungen auf die entsprechenden neuen Bestimmungen zu beziehen.“
  * § 143 Abs 66: „Die gemäß UWKG mit Ablauf des 31. Dezembers 2021 durch dieses Bundesgesetz sowie durch den Organisationsplan und die Satzung der Universität für Weiterbildung Krems eingerichteten monokratischen Organe und Kollegialorgane bleiben weiterhin für die jeweilige Funktionsperiode eingerichtet.“
  * § 143 Abs 67: „Der an der Universität für Weiterbildung Krems mit Ablauf des 31. Dezembers 2021 geltende Entwicklungsplan, der Organisationsplan sowie die an der Universität für Weiterbildung Krems mit Ablauf des 31. Dezembers 2021 geltende Satzung und die Leistungsvereinbarung bleiben weiterhin in Geltung.“
  * § 143 Abs 68 Satz 1: „Die an der Universität für Weiterbildung Krems mit Ablauf des 31. Dezember 2021 eingerichteten Universitätslehrgänge und PhD-Studien bleiben weiterhin eingerichtet.“
  * § 143 Abs 68 Satz 2: „Auf diese Studien sind die jeweiligen Curricula in der am 31. Dezember 2021 geltenden Fassung weiterhin anzuwenden.“
  * § 143 Abs 69 (acht Jahre nach Einrichtung eines PhD-Studiums): „hat eine Evaluierung hinsichtlich § 40c Abs. 2 Z 6 stattzufinden.“
  * § 143 Abs 70 Satz 1: „Der Betriebsrat für das wissenschaftliche und künstlerische Universitätspersonal sowie der Betriebsrat für das allgemeine Universitätspersonal der Universität für Weiterbildung Krems sind nach den Bestimmungen der §§ 50 ff ArbVG bis längstens 31. Dezember 2022 zu wählen.“
  * § 143 Abs 70 Satz 2: „Die Funktionsperiode des zum Zeitpunkt des Inkrafttretens der Änderung dieses Bundesgesetzes BGBl. I Nr. 93/2021 gewählten Betriebsrats endet mit der Konstituierung der neugewählten Betriebsräte.“
  * § 143 Abs 71: „§ 108 Abs. 2 und 3 ist für die Universität für Weiterbildung Krems insofern ab dem 1. Jänner 2022 anzuwenden, als die Universität für Weiterbildung Krems ab dem 1. Jänner 2022 dem Dachverband der Universitäten angehört.“
  * § 143 Abs 72: „Arbeitnehmerinnen und Arbeitnehmer, die am 31. Dezember 2021 an der Universität für Weiterbildung Krems in einem vertraglichen Dienstverhältnis stehen, werden mit dem 1. Jänner 2022 Arbeitnehmerinnen oder Arbeitnehmer der Universität für Weiterbildung Krems gemäß § 6 Abs. 1 Z 22 in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2021.“
  * § 143 Abs 73: „Die Dienst- und Besoldungsordnung für das Personal des Universitätszentrums für Weiterbildung (Donau-Universität Krems) ist weiterhin anzuwenden.“
  * § 143 Abs 74 Satz 1: „§ 42 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2021 ist mit dem Beginn der nächsten Funktionsperiode des Senates erstmalig anwendbar.“
  * § 143 Abs 74 Satz 2: „§ 42 Abs. 2 vierter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2021 ist auf eine am 1. Oktober 2021 bereits laufende Funktionsperiode des Arbeitskreises für Gleichbehandlungsfragen anzuwenden.“
  * § 143 Abs 74 Satz 3: „Vor dem 1. Oktober 2021 abgeschlossene Funktionsperioden bleiben außer Betracht.“
  * § 143 Abs 75: „§ 43 Abs. 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2021 ist ab der auf den 1. Oktober 2021 folgenden Funktionsperiode der Schiedskommission anzuwenden.“
  * § 143 Abs 76 Satz 1: „Die studienrechtlichen Bestimmungen des Bundesgesetzes BGBl. I Nr. 93/2021, mit Ausnahme der §§ 76, 76a, 79 Abs. 2, 4 und 5, sind ab dem Studienjahr 2022/23 und die dafür durchzuführenden Aufnahme-, Eignungs- und Zulassungsverfahren und die Zulassungen für Studien für das Studienjahr 2022/23 anzuwenden.“
  * § 143 Abs 76 Satz 2: „Bis dahin sind die studienrechtlichen Bestimmungen in der Fassung des Tages vor dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 93/2021 anzuwenden.“
  * § 143 Abs 77 Satz 1: „Änderungen von Satzungen und anderen Verordnungen und Regelungen, die aufgrund der Änderung dieses Bundesgesetzes durch das Bundesgesetz BGBl. I Nr. 93/2021 erforderlich sind, sind bis spätestens 1. Oktober 2022 zu verlautbaren.“
  * § 143 Abs 77 Satz 2: „Erforderliche Änderungen von Curricula sind vor dem 1. Juli 2022 im Mitteilungsblatt zu veröffentlichen.“
  * § 143 Abs 78: „§ 59a, § 59b und § 68 Abs. 1 Z 2a in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2021 sind für jene Studierenden anzuwenden, die ab dem Wintersemester 2022/23 zu einem Bachelor- oder Diplomstudium zugelassen werden.“
  * § 143 Abs 79: „§ 64 Abs. 3 und 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2021 ist für Studierende anzuwenden, die ab dem Studienjahr 2022/2023 zum Master- bzw. zum Doktoratsstudium zugelassen werden.“
  * § 143 Abs 80: „Die §§ 76, 76a, 79 Abs. 2, 4 und 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2021 sind für Lehrveranstaltungen und Prüfungen ab dem Wintersemester 2021/22 anzuwenden.“
  * § 143 Abs 81: „Kollegialorgane und Gremien, die am 1. Oktober 2021 konstituiert sind, gelten bis zum Ende ihrer Funktionsperiode in Hinblick auf § 59 Abs. 5 als gesetzeskonform zusammengesetzt.“
  * § 143 Abs 82 Satz 1: „Die Bundesministerin oder der Bundesminister hat die Auswirkungen der Mindeststudienleistung sowie der Unterstützungsleistungen seitens der Universität gemäß den §§ 59a und 59b in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2021 in Zusammenarbeit mit den Universitäten begleitend zu evaluieren und dem Nationalrat spätestens im Dezember 2025 einen Bericht über das Ergebnis der Evaluierung vorzulegen.“
  * § 143 Abs 82 Satz 2: „Schwerpunkt der Evaluierung ist die Zusammensetzung der Studierenden in sozialer Hinsicht sowie nach Geschlecht und Staatsangehörigkeit.“
  * § 143 Abs 83 Satz 1: „§ 109 in der Fassung des Bundesgesetzes BGBl. I Nr. 93/2021 tritt mit 1. Oktober 2021 in Kraft und ist auf Arbeitsverhältnisse anzuwenden, die ab dem 1. Oktober 2021 abgeschlossen werden.“
  * § 143 Abs 83 Satz 2: „Bei der Feststellung der höchstzulässigen Gesamtdauer gemäß § 109 Abs. 9 sind auch Zeiten in Arbeitsverhältnissen zur Universität zu berücksichtigen, die vor dem 1. Oktober 2021 liegen, Zeiten gemäß § 109 Abs. 7 bleiben dabei unberücksichtigt.“
  * § 143 Abs 83 Satz 3: „Im Ausmaß von bis zu vier Jahren bleiben ebenso Zeiten vor dem 1. Oktober 2021 unberücksichtigt, die während eines Doktoratsstudiums an derselben Universität in einem Arbeitsverhältnis verbracht wurden, das in einem untrennbaren inhaltlichen Zusammenhang mit dem Doktoratsstudium stand.“
  * § 143 Abs 84: „Wird ein bestehendes Arbeitsverhältnis ab dem 1. Oktober 2021 ohne Änderung der Verwendung verlängert, ist § 109 in der Fassung des Bundesgesetzes BGBl. I Nr. 20/2021 weiterhin anzuwenden.“
  * § 143 Abs 85 Satz 1: „Wird ein Arbeitsverhältnis gemäß § 109 Abs. 6 ab dem 1. Oktober 2021 neu abgeschlossen, bleiben Zeiten, die vor dem 1. Oktober 2021 verbracht wurden, unberücksichtigt.“
  * § 143 Abs 85 Satz 2: „Wird ein Arbeitsverhältnis ab dem 1. Oktober 2021 überwiegend zur Durchführung von Drittmittelprojekten oder Forschungsprojekten abgeschlossen, bleiben Zeiten, die vor dem 1. Oktober 2021 in einem solchen Arbeitsverhältnis verbracht wurden, im Ausmaß von bis zu vier Jahren unberücksichtigt.“
  * § 143 Abs 86: „Das Inhaltsverzeichnis, § 3 Z 5, § 6 Abs. 7, § 20 Abs. 6 Z 14, § 22 Abs. 1 Z 9a, § 25 Abs. 1 Z 10, § 29 Abs. 4 Z 1 zweiter und dritter Satz, § 46 Abs. 6, § 51 Abs. 2 Z 10, 11, 14g, 23, 23a, 26 und 27, § 54 Abs. 3 und 6, § 56, § 63a Abs. 6, § 66 Abs. 3a und 3b, § 70 Abs. 1, § 71b Abs. 1, § 71b Abs. 7 Z 5, § 71c Abs. 4 und 5a, § 76 Abs. 3, die Überschrift zu § 87, § 87 Abs. 2, § 87a samt Überschrift, § 92 Abs. 2a sowie die Überschrift zu § 143 und § 143 Abs. 41, 42 und 77 in der Fassung des Bundesgesetzes BGBl. I Nr. 177/2021 treten mit 1. Oktober 2021 in Kraft.“
  * § 143 Abs 87: „Universitätslehrgänge gemäß § 56 in der Fassung vor dem 1. Oktober 2021, in denen die Verleihung eines Mastergrades gemäß § 87a Abs. 1 in der Fassung vor dem 1. Oktober 2021 vorgesehen ist, können bis zum 30. September 2023 eingerichtet werden.“
  * § 143 Abs 88 Satz 1: „Die Zulassung zu einem Universitätslehrgang gemäß Abs. 87 ist bis längstens 30. September 2023 zulässig.“
  * § 143 Abs 88 Satz 2: „Teilnehmerinnen und Teilnehmer, die bis zum 30. September 2023 zu Universitätslehrgängen zugelassen werden, haben den Universitätslehrgang ab dem 1. Oktober 2023 binnen der dreifachen Dauer der im Curriculum festgelegten Studienzeit oder binnen der allenfalls im Curriculum festgelegten Höchststudiendauer abzuschließen.“
  * § 143 Abs 88 Satz 3: „Für diese Teilnehmerinnen und Teilnehmer sind die Bestimmungen dieses Bundesgesetzes in der Fassung vor dem 1. Oktober 2021 weiterhin anzuwenden.“
  * § 143 Abs 89: „Die Zulassung zu einem Universitätslehrgang gemäß § 56 in der Fassung vor dem 1. Oktober 2021, der im Rahmen des Erasmus Mundus Joint Master Degree Programms finanziert wird, ist auch nach dem 30. September 2023 bis zum Ende der jeweils genehmigten Programmperiode zulässig.“
  * § 143 Abs 90: „Masterstudien für das Lehramt Sekundarstufe (Allgemeinbildung) in nur einem Unterrichtsfach gemäß § 54 Abs. 6 in der Fassung dieser Bestimmung vor dem Bundesgesetz BGBl. I Nr. 177/2021 dürfen nur nach Maßgabe des Bedarfs und nur bis zum 30. September 2021 eingerichtet werden.“
  * § 143 Abs 91 Satz 1: „Studierende, die bis zum 30. September 2029 zu einem Masterstudium gemäß Abs. 90 zugelassen werden, haben ab dem 1. Oktober 2029 dieses Masterstudium binnen der doppelten Dauer der im Curriculum festgelegten Studienzeit abzuschließen.“
  * § 143 Abs 91 Satz 2: „Für die Studienwerberinnen und -werber für dieses Studium sind die Bestimmungen dieses Bundesgesetzes in der Fassung vor dem Bundesgesetz BGBl. I Nr. 177/2021 weiterhin anzuwenden.“
  * § 143 Abs 91 Satz 3: „Eine Zulassung zu einem Masterstudium gemäß Abs. 90 der Fassung vor dem Bundesgesetz BGBl. I Nr. 177/2021 ist nach dem 30. September 2029 nicht mehr zulässig.“
  * § 143 Abs 92 Satz 1: „Die Rektorate der betreffenden Universitäten sind ermächtigt, in den in dieser Bestimmung genannten Studienfeldern jeweils die angegebene Anzahl an Studienplätzen für Studienanfängerinnen und -anfänger pro Studienjahr durch Verordnung festzulegen sowie die Zulassung zu den betreffenden Studien durch Verordnung entweder durch ein Aufnahmeverfahren vor der Zulassung oder durch die Auswahl der Studierenden bis längstens ein Semester nach der Zulassung zu regeln.“
  * § 143 Abs 92 Satz 2: „Universität Studienfeld Anzahl der Studienplätze für Studienanfängerinnen und -anfänger Universität Wien Bildende Kunst 300 Musik und darstellende Kunst 590 Muttersprache 520 Politikwissenschaft und Staatsbürgerkunde 620 Soziologie und Kulturwissenschaften 830 Chemie 250 Universität Graz Umweltschutz, allgemein 380 Universität für Bodenkultur Wien Natürliche Lebensräume und Wildtierschutz 280 Universität Linz Ausbildung von Lehrkräften in berufsbildenden Fächern 170 Vor der Festlegung des Aufnahme- oder Auswahlverfahrens durch das Rektorat ist dem Senat die Möglichkeit zur Stellungnahme innerhalb von sechs Wochen zu geben.“
  * § 143 Abs 92 Satz 3: „Die Festlegung durch das Rektorat hat bis spätestens 30. April zu erfolgen, um ab dem darauffolgenden Studienjahr wirksam zu werden.“
  * § 143 Abs 92 Satz 4: „Diese Bestimmung tritt mit Ablauf des 31. Dezember 2027 außer Kraft.“
  * § 143 Abs 93 Satz 1: „§ 12b Abs. 3 in der Fassung des Bundesgesetzes über den Forschungs-, Wissenschafts-, Innovations- und Technologieentwicklungsrat, BGBl. I Nr. 52/2023, tritt mit 1. Juli 2023 in Kraft.“
  * § 143 Abs 93 Satz 2: „Die Einträge im Inhaltsverzeichnis zum VII.“
  * § 143 Abs 93 Satz 3: „Teil und zu § 119, der VII.“
  * § 143 Abs 93 Satz 4: „Teil samt Überschrift sowie § 119 treten mit Ablauf des 30. Juni 2023 außer Kraft.“
  * § 143 Abs 94 Satz 1: „Für das Inkrafttreten der durch das Bundesgesetz BGBl. I Nr. 50/2024 geänderten oder eingefügten Bestimmungen und das Außerkrafttreten der durch dieses Bundesgesetz entfallenen Bestimmungen sowie für den Übergang zur neuen Rechtslage gilt Folgendes:“
  * § 143 Abs 94 Z 1: „§ 51 Abs. 2 Z 5b, § 58 Abs. 1 sowie § 66 Abs. 1 treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft;“
  * § 143 Abs 94 Z 2: „§ 51 Abs. 2 Z 5d und 5f, § 54 Abs. 3 siebenter Satz, § 54 Abs. 5, § 54b Abs. 1, 2 und 4, § 63a Abs. 3, § 72 Abs. 4 sowie § 91 Abs. 1 Z 3 und Z 4 treten mit 1. Oktober 2024 in Kraft; gleichzeitig treten die den § 54c betreffende Zeile im Inhaltsverzeichnis sowie § 54c samt Überschrift, § 63a Abs. 4 und § 91 Abs. 1 Z 5 außer Kraft;“
  * § 143 Abs 94 Z 3: „Auf Lehramtsstudien der Sekundarstufe (Allgemeinbildung) können § 54 Abs. 3 siebenter Satz, § 54 Abs. 5, § 54b Abs. 2 sowie § 54c und die Anlage zum HS-QSG mit Ausnahme des Punktes 1. in der Fassung vor dem Bundesgesetz BGBl. I Nr. 50/2024 bis spätestens 30. September 2026 weiterhin angewendet werden; Änderungen der Curricula, die aufgrund der Änderungen der genannten Bestimmungen in der Fassung des Bundesgesetzes BGBl. I Nr. 50/2024 erforderlich sind, können ab Kundmachung dieses Bundesgesetzes erlassen werden und sind bis 30. Juni 2026 zu erlassen.“
  * § 143 Abs 95 Satz 1: „Für das Inkrafttreten der durch das Bundesgesetz BGBl. I Nr. 50/2024 geänderten oder eingefügten Bestimmungen und das Außerkrafttreten der durch dieses Bundesgesetz entfallenen Bestimmungen sowie für den Übergang zur neuen Rechtslage gilt Folgendes:“
  * § 143 Abs 95 Z 1: „Das Inhaltsverzeichnis zu § 20d, § 64, § 71e sowie § 78, § 2 Z 3a, § 3 Z 12, § 6 Abs. 8, § 9, § 13 Abs. 7a, § 13b, § 14 Abs. 6a, § 15 Abs. 6, § 20d, § 21 Abs. 1 Z 2 und 4, § 23 Abs. 3, § 25 Abs. 8 Z 3, § 40c Abs. 2 Z 6, § 40d Abs. 1, § 42 Abs. 8f, § 43 Abs. 6, § 45 Abs. 1, § 50, § 51 Abs. 2 Z 5c sowie Z 37, § 54a Abs. 1, § 59a Abs. 1, § 60 Abs. 1 und 1b Z 2 und Abs. 3b, § 63 Abs. 9, § 64 samt Überschrift, § 65, § 65a Abs. 3, § 66 Abs. 3, § 68 Abs. 3, § 71c Abs. 6a, § 71e, § 73 Abs. 1 Z 2, § 78 Abs. 1, 3 und 4 Z 5, 6 und 8 samt Überschrift, § 79 Abs. 5, § 87 Abs. 2 Z 3 und 4, § 88 Abs. 1a, § 89 Abs. 1 und 2, § 107 Abs. 1, § 116 Abs. 1, § 118a Abs. 10 sowie § 135 Abs. 10 treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft;“
  * § 143 Abs 95 Z 2: „§ 51 Abs. 2 Z 23 und 23a, § 70 Abs. 1 Z 1, 2, 3 und 4, § 87 Abs. 2 Z 1 und Z 2 in der Fassung des BGBl. I Nr. 50/2024 treten mit 1. Juli 2024 in Kraft;“
  * § 143 Abs 95 Z 3: „§ 19 Abs. 2a, § 40d Abs. 2, § 51 Abs. 2 Z 31, 32 und 33 sowie § 78 Abs. 4 Z 2 und Abs. 6 treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt außer Kraft.“
  * § 143 Abs 95 Z 4: „§ 71c Abs. 1 in der Fassung des BGBl. I Nr. 50/2024 tritt mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt und § 71c Abs. 2 in der Fassung des BGBl. I Nr. 50/2024 tritt mit dem auf die Kundmachung des Bundesgesetzes BGBl. I Nr. 68/2025 folgenden Tag in Kraft.“
  * § 143 Abs 96 Satz 1: „Die Zulassung zu einem Universitätslehrgang gemäß § 70 Abs. 1 Z 3 letzter Satz in der Fassung des BGBI.“
  * § 143 Abs 96 Satz 2: „I Nr. 177/2021, ist bis längstens 30. September 2024 zulässig.“
  * § 143 Abs 96 Satz 3: „Teilnehmerinnen und Teilnehmer, die bis zum 30. September 2024 zu diesen Universitätslehrgängen zugelassen werden, haben den Universitätslehrgang ab 1. Oktober 2024 binnen der dreifachen Dauer der im Curriculum festgelegten Studienzeit oder binnen der allenfalls im Curriculum festgelegten Höchststudiendauer abzuschließen.“
  * § 143 Abs 96 Satz 4: „Für diese Teilnehmerinnen und Teilnehmer sind die Bestimmungen dieses Bundesgesetzes in der Fassung vor dem 1. Juli 2024 weiterhin anzuwenden.“
  * § 143 Abs 97 Satz 1: „Studierende, die ein Bachelor- oder Masterstudium für das Lehramt Sekundarstufe (Allgemeinbildung) gemäß der Rechtslage vor dem Bundesgesetz BGBl. I Nr. 50/2024 begonnen haben, sind berechtigt, dieses Studium“
  * § 143 Abs 97 Z 1: „nach den Bestimmungen der vor dem Bundesgesetz BGBl. I Nr. 50/2024 geltenden Rechtslage innerhalb einer angemessenen Frist gemäß Abs. 99 fortzusetzen oder“
  * § 143 Abs 97 Z 2: „nach den Bestimmungen der ab dem Bundesgesetz BGBl. I Nr. 50/2024 geltenden Rechtslage fortzuführen.“
  * § 143 Abs 98 Satz 1: „Wird das Bachelorstudium für das Lehramt Sekundarstufe (Allgemeinbildung) innerhalb der in Abs. 97 Z 1 genannten Frist beendet bzw. wurde dieses bereits beendet, ist das Masterstudium ab der Änderung bzw. Neuerlassung des Curriculums nach den Bestimmungen der ab dem Bundesgesetz BGBl. I Nr. 50/2024 geltenden Rechtslage zu betreiben.“
  * § 143 Abs 98 Satz 2: „Auf höchstmögliche Anerkennungen von Prüfungen und Studienleistungen aus dem Bachelorstudium ist Bedacht zu nehmen.“
  * § 143 Abs 99 Satz 1: „Die Fristen gemäß Abs. 97 Z 1 und Abs. 98 sind in den auf Basis des Bundesgesetzes BGBl. I Nr. 50/2024 zu erlassenden Curricula festzulegen und haben jedenfalls die vorgesehene Studiendauer zuzüglich zweier Semester und für Studierende, die die vorgesehene Studiendauer bereits erreicht haben, jedenfalls zwei weitere Semester, zu umfassen.“
  * § 143 Abs 99 Satz 2: „Wird das jeweilige Studium nicht innerhalb der Frist beendet, so findet Abs. 97 Z 2 Anwendung.“
  * § 143 Abs 100: „Bei einem Wechsel in das auf Basis des Bundesgesetzes BGBl. I Nr. 50/2024 erlassene Curriculum eines Bachelor- oder Masterstudiums für das Lehramt ist auf höchstmögliche Anerkennungsmöglichkeiten Bedacht zu nehmen.“
  * § 143 Abs 101 Satz 1: „Studierende, die vor dem Studienjahr 2024/25 ein Erweiterungsstudium gemäß § 54c begonnen haben, sind berechtigt, dieses Studium innerhalb einer angemessenen Frist zu abzuschließen.“
  * § 143 Abs 101 Satz 2: „Die Fristen gemäß diesem Absatz sind durch das Rektorat festzulegen und haben jedenfalls die vorgesehene Studiendauer zuzüglich zweier Semester und für Studierende, die die vorgesehene Studiendauer bereits erreicht haben, jedenfalls zwei weitere Semester, zu umfassen.“
  * § 143 Abs 102: „Die Bundesministerin oder der Bundesminister hat den Gesamtbetrag im Sinn des § 12 Abs. 2 und dessen Aufteilung auf Budgetsäulen für die Leistungsvereinbarungsperiode 2025 bis 2027 im Einvernehmen mit der Bundesministerin oder dem Bundesminister für Finanzen erneut festzusetzen und darüber das Einvernehmen gemäß § 60 BHG herzustellen.“
  * § 143 Abs 103: „§ 13 Abs. 6, § 13a Abs. 1, § 42 Abs. 8f, § 59 Abs. 1a, § 60 Abs. 5, § 87 Abs. 7, § 91 Abs. 6, § 92 Abs. 6, § 135 Abs. 8 Z 2, § 143 Abs. 102 sowie § 144 Z 2 bis 7 und 9 in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025, treten mit dem auf die Kundmachung folgenden Tag in Kraft.“
  * § 143 Abs 104 Satz 1: „Für das Inkrafttreten der durch das Bundesgesetz BGBl. I Nr. 28/2025 geänderten oder eingefügten Bestimmungen sowie für den Übergang zur neuen Rechtslage gilt Folgendes:“
  * § 143 Abs 104 Z 1: „§ 13 Abs. 7a, § 19 Abs. 2b, § 21 Abs. 1 Z 2, § 23 Abs. 2, § 78 Abs. 1 Z 2 lit. d, Abs. 4 Z 3 und 4 sowie § 87 Abs. 5a treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft;“
  * § 143 Abs 104 Z 2: „§ 60 Abs. 4 und § 62 Abs. 5 treten mit 1. September 2025 in Kraft.“
  * § 143 Abs 105 Satz 1: „Beim Abschluss von Arbeitsverträgen für Angehörige des wissenschaftlichen und künstlerischen Personals gemäß § 94 Abs. 2 im Zeitraum vom 1. Juli 2025 bis 30. September 2026 mit Personen, deren Mittelpunkt ihrer Forschungs- und Lehrtätigkeit in den vergangenen 24 Monaten vor Abschluss des Arbeitsvertrages in den Vereinigten Staaten von Amerika lag, kann die Rektorin oder der Rektor von der Anwendung der Bestimmungen des § 13b Abs. 3 Z 8, des § 98 Abs. 2 und des § 107 Abs. 1 absehen.“
  * § 143 Abs 105 Satz 2: „Der Abschluss von Arbeitsverträgen gemäß § 99a ist im genannten Zeitraum für die betreffende Personengruppe bis höchstens 10 vH der Stellen der Universitätsprofessorinnen und Universitätsprofessoren gemäß § 98 zulässig, auch wenn eine entsprechende Festlegung im Entwicklungsplan gemäß § 13b Abs. 3 Z 10 nicht erfolgt ist.“
  * § 143 Abs 106: „Das Inhaltsverzeichnis und § 48 samt Überschrift in der Fassung des Informationsfreiheits-Anpassungsgesetzes, BGBl. I Nr. 50/2025, treten mit 1. September 2025 in Kraft.“
  * § 143 Abs 107: „§ 40d Abs. 1, § 71c Abs. 3, 4 und 5 sowie § 143 Abs. 95 Z 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 68/2025 treten mit dem auf die Kundmachung folgenden Tag in Kraft.“
  * § 143 Abs 108: „Die Bundesministerin oder der Bundesminister hat den Gesamtbetrag im Sinn des Abs. 102 und dessen Aufteilung auf Budgetsäulen für die Leistungsvereinbarungsperiode 2025 bis 2027 im Einvernehmen mit der Bundesministerin oder dem Bundesminister für Finanzen erneut festzusetzen und darüber das Einvernehmen gemäß § 60 BHG herzustellen.“
  * § 143 Abs 109: „§ 143 Abs. 108 in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, tritt mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft.“
  * § 143 Abs 110: „Das Inhaltsverzeichnis, § 20 Abs. 6a, § 25 Abs. 8, § 40e Abs. 4, § 46 Abs. 4, § 51 Abs. 2 Z 8, § 59 Abs. 1 Z 13 und 14, § 109 Abs. 8 und die Überschrift zu § 143 in der Fassung des Bundesgesetzes BGBl. I Nr. 133/2026 treten mit dem auf die Kundmachung des genannten Bundesgesetzes folgenden Tag in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 143 in der Fassung vom 31. Dezember 2026, mit Abs 110 (BGBl. I Nr. 133/2026, ausgegeben am 28. Dezember 2026). Gerechnet sind nur die Regeln, die heute noch Folgen haben oder deren Frist an einem Tag läuft, den die Funktion nennt. Die übrigen Absätze stehen unter ‚Nicht modelliert‘ mit der Stelle, die sie rechnet, oder dem Grund.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Justiz (‚UG §143‘ und ‚UG 2002 §143‘), VwGH und VfGH (‚UniversitätsG 2002 §143‘). Die Treffer betreffen die Änderungen 2002 bis 2025 und keine der hier gerechneten Regeln. VwGH 2005/10/0219 (`ECLI:AT:VWGH:2008:2005100219.X01`) behandelt den Wegfall alter Berufungsbehörden 2004, VfGH G35/2013 (`ECLI:AT:VFGH:2013:G35.2013`) die Studienbeiträge 2013.

## Materialien

Zu Abs 97 bis 99 die Erläuterungen zur Regierungsvorlage 2504 BlgNR 27. GP (Novelle BGBl. I Nr. 50/2024, Z 83): Wer vor der Novelle begonnen hat, soll wahlweise nach altem oder neuem Recht fertigstellen; wer den alten Bachelor Sekundarstufe (Allgemeinbildung) abgeschlossen hat, studiert den Master nach neuem Recht. Zum schon nach altem Recht begonnenen Master sagen sie nichts.

## Spannungen

### Alter Lehramtsbachelor beendet, Master schon nach altem Recht begonnen

**Art:** Wortlaut

**Wortlaut:** § 143 Abs 97 berechtigt alle, die „ein Bachelor- oder Masterstudium“ für das Lehramt nach der alten Rechtslage „begonnen haben“, es innerhalb der Frist nach altem Recht fortzusetzen. Nach Abs 98 ist, wenn das Bachelorstudium schon beendet wurde, „das Masterstudium ab der Änderung bzw. Neuerlassung des Curriculums“ nach neuem Recht zu betreiben.

**Rechtsprechung:** Keine gefunden. Auch die Erläuterungen zur Regierungsvorlage (2504 BlgNR 27. GP) sagen dazu nichts.

**Modell:** `lehramtRechtslage` antwortet innerhalb der Frist offen, nach Ablauf der Frist mit dem neuen Recht (Abs 99 Satz 2).

## Befunde

**Annahmen:** Die Auswahl der Studierenden nach der Zulassung ‚bis längstens ein Semester nach der Zulassung‘ (Abs 92 Satz 1) ist nicht gerechnet, weil das Gesetz Beginn und Ende eines Semesters hier nicht datiert. ‚Binnen‘ Zeiträumen ab einem 1. Oktober: Der letzte sichere Tag ist der Vortag des gleichzahligen Tages, der gleichzahlige Tag selbst bleibt offen (§ 902 ABGB zählt den Ereignistag nicht mit, ‚ab dem‘ lässt beides lesen). Studienzeiten in Monaten.

## Nicht modelliert

* @nicht-modelliert 20002128/p143/abs1: Inkrafttreten am 1. Oktober 2002; keine Folge für heutige Fälle.
* @nicht-modelliert 20002128/p143/abs2/satz1: Der II. Teil gilt seit 1. Jänner 2004.
* @nicht-modelliert 20002128/p143/abs2/satz2: Der II. Teil gilt seit 1. Jänner 2004.
* @nicht-modelliert 20002128/p143/abs3: §§ 120 bis 122 seit dem Tag nach der Kundmachung.
* @nicht-modelliert 20002128/p143/abs4: Außerkrafttreten des UOG 1993 mit Ende 2003.
* @nicht-modelliert 20002128/p143/abs5: Außerkrafttreten des KUOG mit Ende 2003.
* @nicht-modelliert 20002128/p143/abs6: Außerkrafttreten des Abgeltungsgesetzes mit Ende 2003, mit den Ausnahmen in § 132 Abs 2 und § 133 Abs 3, beide abgelaufen.
* @nicht-modelliert 20002128/p143/abs7: Außerkrafttreten des Hochschul-Taxengesetzes mit Ende 2003.
* @nicht-modelliert 20002128/p143/abs8: § 112 seit 1. Oktober 2018 außer Kraft.
* @nicht-modelliert 20002128/p143/abs9: Außerkrafttreten des UniStG mit Ende 2003.
* @nicht-modelliert 20002128/p143/abs10: Inkrafttreten am 1. Oktober 2004, eingetreten; § 122 Abs 2 und § 135 werden in den Modulen dieses Pakets in dieser Fassung gerechnet.
* @nicht-modelliert 20002128/p143/abs11: § 124b alt mit 30. Juni 2009 außer Kraft.
* @nicht-modelliert 20002128/p143/abs12: Inkrafttreten 2009, eingetreten.
* @nicht-modelliert 20002128/p143/abs12a: Inkrafttreten am 1. Oktober 2009, eingetreten.
* @nicht-modelliert 20002128/p143/abs13/satz1: § 64a ab 1. Oktober 2010, eingetreten.
* @nicht-modelliert 20002128/p143/abs13/satz2: § 64a ab 1. Oktober 2010, eingetreten.
* @nicht-modelliert 20002128/p143/abs14/satz1: Studienberechtigungsgesetz: Übergang bis 30. September 2012, abgelaufen.
* @nicht-modelliert 20002128/p143/abs14/satz2: Studienberechtigungsgesetz: Übergang bis 30. September 2012, abgelaufen.
* @nicht-modelliert 20002128/p143/abs15: Inkrafttreten 2012, eingetreten.
* @nicht-modelliert 20002128/p143/abs16: Ende der Universitätsräte von 2009 mit 28. Februar 2013, eingetreten.
* @nicht-modelliert 20002128/p143/abs17/satz1: Senate von 2010 und Wahlen 2009, abgelaufen.
* @nicht-modelliert 20002128/p143/abs17/satz2: Senate von 2010 und Wahlen 2009, abgelaufen.
* @nicht-modelliert 20002128/p143/abs17/satz3: Senate von 2010 und Wahlen 2009, abgelaufen.
* @nicht-modelliert 20002128/p143/abs18: Fiktion für Organe vom 1. Oktober 2009, gilt bis zum Ende der damaligen Funktionsperiode; ob eine noch läuft, ist nicht
  geprüft.
* @nicht-modelliert 20002128/p143/abs19: Anerkennungsanträge vor 1. Jänner 2011, erledigt.
* @nicht-modelliert 20002128/p143/abs20: Rektorswahlen, die 2009 schon eingeleitet waren, erledigt.
* @nicht-modelliert 20002128/p143/abs21/satz1: Qualifikationsprofile bis 1. Oktober 2013, abgelaufen.
* @nicht-modelliert 20002128/p143/abs21/satz2: Qualifikationsprofile bis 1. Oktober 2013, abgelaufen.
* @nicht-modelliert 20002128/p143/abs21/satz3: Qualifikationsprofile bis 1. Oktober 2013, abgelaufen.
* @nicht-modelliert 20002128/p143/abs21/satz4: Qualifikationsprofile bis 1. Oktober 2013, abgelaufen.
* @nicht-modelliert 20002128/p143/abs24/satz1: § 124b mit Ende 2015 außer Kraft; Bericht erstattet.
* @nicht-modelliert 20002128/p143/abs24/satz2: § 124b mit Ende 2015 außer Kraft; Bericht erstattet.
* @nicht-modelliert 20002128/p143/abs25: Gilt nur für Vereinbarungen nach dem Inkrafttreten 2009; gerechnet wird dort in der heutigen Fassung.
* @nicht-modelliert 20002128/p143/abs26: Verlängerungsrecht der am 30. September 2009 nach § 99 Bestellten bis höchstens fünf Jahre Bestellungsdauer, abgelaufen.
* @nicht-modelliert 20002128/p143/abs27/satz1: Studierende ab Wintersemester 2011/12: Beginn lange vorbei.
* @nicht-modelliert 20002128/p143/abs27/satz2: Studierende ab Wintersemester 2011/12: Beginn lange vorbei.
* @nicht-modelliert 20002128/p143/abs29/satz1: § 12 seit 1. Jänner 2013.
* @nicht-modelliert 20002128/p143/abs29/satz2: § 12 seit 1. Jänner 2013.
* @nicht-modelliert 20002128/p143/abs29a/satz1: Anwendung ab Wintersemester 2012/13 und für Anträge nach dem 1. Mai 2012; eingetreten.
* @nicht-modelliert 20002128/p143/abs29a/satz2: Anwendung ab Wintersemester 2012/13 und für Anträge nach dem 1. Mai 2012; eingetreten.
* @nicht-modelliert 20002128/p143/abs30/satz1: Studienbeiträge ab Sommersemester 2013; eingetreten.
* @nicht-modelliert 20002128/p143/abs30/satz2: Studienbeiträge ab Sommersemester 2013; eingetreten.
* @nicht-modelliert 20002128/p143/abs31/satz1: Außerkrafttreten und Bericht bis 2015, abgelaufen.
* @nicht-modelliert 20002128/p143/abs31/satz2: Außerkrafttreten und Bericht bis 2015, abgelaufen.
* @nicht-modelliert 20002128/p143/abs31/satz3: Außerkrafttreten und Bericht bis 2015, abgelaufen.
* @nicht-modelliert 20002128/p143/abs32/satz1: Frist für den Gesetzgeber bis 31. März 2014, abgelaufen.
* @nicht-modelliert 20002128/p143/abs32/satz2: Frist für den Gesetzgeber bis 31. März 2014, abgelaufen.
* @nicht-modelliert 20002128/p143/abs33/satz1: Frist für den Gesetzgeber bis 31. März 2014, abgelaufen.
* @nicht-modelliert 20002128/p143/abs33/satz2: Frist für den Gesetzgeber bis 31. März 2014, abgelaufen.
* @nicht-modelliert 20002128/p143/abs34/satz1: § 14h von 2013 bis 2015 und Bericht, abgelaufen.
* @nicht-modelliert 20002128/p143/abs34/satz2: § 14h von 2013 bis 2015 und Bericht, abgelaufen.
* @nicht-modelliert 20002128/p143/abs34/satz3: § 14h von 2013 bis 2015 und Bericht, abgelaufen.
* @nicht-modelliert 20002128/p143/abs35: Inkrafttreten am 1. Jänner 2014; der Stichtag wird in `UG.BehoerdenVerfahren` und `UG.Habilitation` verwendet.
* @nicht-modelliert 20002128/p143/abs35a: Studierende ab Wintersemester 2014/15: eingetreten.
* @nicht-modelliert 20002128/p143/abs36: Fiktion für Organe vom 1. März 2015, gilt bis zum Ende der damaligen Funktionsperiode; ob eine noch läuft, ist nicht
  geprüft.
* @nicht-modelliert 20002128/p143/abs37/satz1: Inkrafttreten 2016, eingetreten.
* @nicht-modelliert 20002128/p143/abs37/satz2: Inkrafttreten 2016, eingetreten.
* @nicht-modelliert 20002128/p143/abs37/satz3: Inkrafttreten 2016, eingetreten.
* @nicht-modelliert 20002128/p143/abs38: Gerechnet in `UG.Universitaetsrat` (Unvereinbarkeit ab 1. März 2018).
* @nicht-modelliert 20002128/p143/abs39: § 21 Abs 11 ab 1. März 2018, eingetreten.
* @nicht-modelliert 20002128/p143/abs40: Außerkrafttreten mit Ende 2015.
* @nicht-modelliert 20002128/p143/abs41/satz1: § 66 in der Fassung BGBl. I Nr. 131/2015 tritt mit Ende 2027 außer Kraft: gerechnet in `UG.Beurlaubung` und
  `UG.Studium` (ab 2028 offen).
* @nicht-modelliert 20002128/p143/abs41/satz2: Evaluierungs- und Berichtspflicht bis Dezember 2026, eine Behördenpflicht.
* @nicht-modelliert 20002128/p143/abs42/satz1: Anfang des in zwei Sätze zerlegten Satzes über das Außerkrafttreten der §§ 71a bis 71d mit Ende 2027: gerechnet in `UG.Aufnahmeverfahren.gilt`.
* @nicht-modelliert 20002128/p143/abs42/satz2: §§ 71a bis 71d mit Ende 2027 außer Kraft: gerechnet in `UG.Aufnahmeverfahren.gilt`.
* @nicht-modelliert 20002128/p143/abs42/satz3: Evaluierungs- und Berichtspflicht, Behördensache.
* @nicht-modelliert 20002128/p143/abs42/satz4: Schwerpunkt der Evaluierung.
* @nicht-modelliert 20002128/p143/abs42/satz5: Erlaubnis zur Erhebung von Herkunftsdaten für die Evaluierung, anonymisiert und aggregiert; für Aufnahmeverfahren allgemein rechnet `UG.Budgetuebergang` § 141 Abs 2.
* @nicht-modelliert 20002128/p143/abs43: Übergang für Curricula bis 1. Oktober 2016, abgelaufen.
* @nicht-modelliert 20002128/p143/abs44: Verlautbarung bis 30. Juni 2017, abgelaufen.
* @nicht-modelliert 20002128/p143/abs45: Verordnung 2010 mit Ende 2015 außer Kraft.
* @nicht-modelliert 20002128/p143/abs46: Übergang bis Wintersemester 2019/20, abgelaufen.
* @nicht-modelliert 20002128/p143/abs47/satz1: Inkrafttreten 2017 und Frist bis 30. Juni 2019, abgelaufen.
* @nicht-modelliert 20002128/p143/abs47/satz2: Inkrafttreten 2017 und Frist bis 30. Juni 2019, abgelaufen.
* @nicht-modelliert 20002128/p143/abs47/satz3: Inkrafttreten 2017 und Frist bis 30. Juni 2019, abgelaufen.
* @nicht-modelliert 20002128/p143/abs47/satz4: Inkrafttreten 2017 und Frist bis 30. Juni 2019, abgelaufen.
* @nicht-modelliert 20002128/p143/abs47/satz5: Inkrafttreten 2017 und Frist bis 30. Juni 2019, abgelaufen.
* @nicht-modelliert 20002128/p143/abs48: Bachelorgrad in Human- und Zahnmedizin seit 1. Juni 2017 zulässig, ohne Voraussetzung.
* @nicht-modelliert 20002128/p143/abs49/satz1: Übergang der Finanzierung 2018, abgelaufen.
* @nicht-modelliert 20002128/p143/abs49/satz2: Übergang der Finanzierung 2018, abgelaufen.
* @nicht-modelliert 20002128/p143/abs49/satz3: Übergang der Finanzierung 2018, abgelaufen.
* @nicht-modelliert 20002128/p143/abs49/satz4: Übergang der Finanzierung 2018, abgelaufen.
* @nicht-modelliert 20002128/p143/abs50/satz1: Zulassung bis Sommersemester 2019, abgelaufen.
* @nicht-modelliert 20002128/p143/abs50/satz2: Zulassung bis Sommersemester 2019, abgelaufen.
* @nicht-modelliert 20002128/p143/abs50/satz3: Zulassung bis Sommersemester 2019, abgelaufen.
* @nicht-modelliert 20002128/p143/abs50/satz4: Zulassung bis Sommersemester 2019, abgelaufen.
* @nicht-modelliert 20002128/p143/abs51/satz1: Außerkrafttreten 2018.
* @nicht-modelliert 20002128/p143/abs51/satz2: Außerkrafttreten 2018.
* @nicht-modelliert 20002128/p143/abs52: Inkrafttreten 2018.
* @nicht-modelliert 20002128/p143/abs53: Inkrafttreten am 25. Mai 2018.
* @nicht-modelliert 20002128/p143/abs54: Außerkrafttreten 2018.
* @nicht-modelliert 20002128/p143/abs55: Anträge ab Sommersemester 2019: eingetreten.
* @nicht-modelliert 20002128/p143/abs56/satz1: Inkrafttreten 2018.
* @nicht-modelliert 20002128/p143/abs56/satz2: Inkrafttreten 2018.
* @nicht-modelliert 20002128/p143/abs57/satz1: Inkrafttreten 2018 und Ersatz früher geleisteter Beträge, abgewickelt.
* @nicht-modelliert 20002128/p143/abs57/satz2: Inkrafttreten 2018 und Ersatz früher geleisteter Beträge, abgewickelt.
* @nicht-modelliert 20002128/p143/abs58/satz1: UWKG bis Ende 2021, abgelöst.
* @nicht-modelliert 20002128/p143/abs58/satz2: UWKG bis Ende 2021, abgelöst.
* @nicht-modelliert 20002128/p143/abs59: Inkrafttreten am 1. März 2021.
* @nicht-modelliert 20002128/p143/abs60: Inkrafttreten 2021.
* @nicht-modelliert 20002128/p143/abs61/satz1: Inkrafttreten am 1. Oktober 2021; der Stichtag wird in den Modulen der früheren Pakete verwendet (etwa `UG.Senat`, `UG.Rektorat`, `UG.Aufsicht`).
* @nicht-modelliert 20002128/p143/abs61/satz2: Inkrafttreten am 1. Oktober 2021; der Stichtag wird in den Modulen der früheren Pakete verwendet (etwa `UG.Senat`, `UG.Rektorat`, `UG.Aufsicht`).
* @nicht-modelliert 20002128/p143/abs62/satz1: Bereits laufende Funktionsperioden der Rektorinnen und Rektoren: Eingabe in `UG.Rektorat.wiederwahlZulaessig` (nur die ab 1. Oktober 2021 nicht abgeschlossenen zählen).
* @nicht-modelliert 20002128/p143/abs62/satz2: Bereits laufende Funktionsperioden der Rektorinnen und Rektoren: Eingabe in `UG.Rektorat.wiederwahlZulaessig` (nur die ab 1. Oktober 2021 nicht abgeschlossenen zählen).
* @nicht-modelliert 20002128/p143/abs63/satz1: Bereits laufende Senatsperioden: Eingabe in `UG.Senat` (nur die ab 1. Oktober 2021 nicht abgeschlossenen zählen).
* @nicht-modelliert 20002128/p143/abs63/satz2: Bereits laufende Senatsperioden: Eingabe in `UG.Senat` (nur die ab 1. Oktober 2021 nicht abgeschlossenen zählen).
* @nicht-modelliert 20002128/p143/abs64: Krems: §§ 40b bis 40e seit 1. Jänner 2022.
* @nicht-modelliert 20002128/p143/abs65/satz1: UWKG außer Kraft; Verweisungsregel ohne Voraussetzung.
* @nicht-modelliert 20002128/p143/abs65/satz2: UWKG außer Kraft; Verweisungsregel ohne Voraussetzung.
* @nicht-modelliert 20002128/p143/abs66: Krems: die 2021 eingerichteten Organe bleiben für ihre jeweilige Funktionsperiode; ohne eigene Schwelle, ob noch eine
  läuft, ist nicht geprüft.
* @nicht-modelliert 20002128/p143/abs67: Krems: Fortgeltung der Pläne und der Satzung, ohne Voraussetzung.
* @nicht-modelliert 20002128/p143/abs68/satz1: Krems: Weiterbestand und Curricula der Studien von 2021, eine Regel ohne Voraussetzung.
* @nicht-modelliert 20002128/p143/abs68/satz2: Krems: Weiterbestand und Curricula der Studien von 2021, eine Regel ohne Voraussetzung.
* @nicht-modelliert 20002128/p143/abs69: Evaluierungspflicht.
* @nicht-modelliert 20002128/p143/abs70/satz1: Krems: Betriebsratswahlen bis Ende 2022, abgelaufen.
* @nicht-modelliert 20002128/p143/abs70/satz2: Krems: Betriebsratswahlen bis Ende 2022, abgelaufen.
* @nicht-modelliert 20002128/p143/abs71: Krems: Zugehörigkeit zum Dachverband ab 2022, Organisation.
* @nicht-modelliert 20002128/p143/abs72: Krems: Arbeitsverhältnisse seit 1. Jänner 2022 übergeleitet.
* @nicht-modelliert 20002128/p143/abs73: Krems: die Dienst- und Besoldungsordnung des früheren Universitätszentrums gilt weiter; ihr Inhalt ist nicht im RIS.
  Ob sie für jemanden von `UG.Dienstverhaeltnis` oder `UG.Befristung` abweicht, ist nicht geprüft.
* @nicht-modelliert 20002128/p143/abs74/satz1: Arbeitskreis und Senat: nur Perioden ab 1. Oktober 2021 nicht abgeschlossen; Eingabe in `UG.Gleichbehandlungsorgane`.
* @nicht-modelliert 20002128/p143/abs74/satz2: Arbeitskreis und Senat: nur Perioden ab 1. Oktober 2021 nicht abgeschlossen; Eingabe in `UG.Gleichbehandlungsorgane`.
* @nicht-modelliert 20002128/p143/abs74/satz3: Arbeitskreis und Senat: nur Perioden ab 1. Oktober 2021 nicht abgeschlossen; Eingabe in `UG.Gleichbehandlungsorgane`.
* @nicht-modelliert 20002128/p143/abs75: Schiedskommission: ab der folgenden Funktionsperiode; diese läuft längst.
* @nicht-modelliert 20002128/p143/abs76/satz1: Studienrecht ab Studienjahr 2022/23; der Stichtag wird in `UG.Pruefungsverfahren` verwendet.
* @nicht-modelliert 20002128/p143/abs76/satz2: Studienrecht ab Studienjahr 2022/23; der Stichtag wird in `UG.Pruefungsverfahren` verwendet.
* @nicht-modelliert 20002128/p143/abs77/satz1: Verlautbarungsfristen 2022, abgelaufen.
* @nicht-modelliert 20002128/p143/abs77/satz2: Verlautbarungsfristen 2022, abgelaufen.
* @nicht-modelliert 20002128/p143/abs78: Gerechnet in `UG.Beurlaubung` (§§ 59a, 59b bei Zulassung ab Wintersemester 2022/23).
* @nicht-modelliert 20002128/p143/abs79: Zulassung zum Master und Doktorat ab 2022/23: eingetreten.
* @nicht-modelliert 20002128/p143/abs80: §§ 76, 76a, 79 ab Wintersemester 2021/22; der Stichtag wird in `UG.Pruefungsverfahren` verwendet.
* @nicht-modelliert 20002128/p143/abs81: Fiktion für Organe vom 1. Oktober 2021, gilt bis zum Ende der damaligen Funktionsperiode; ob eine noch läuft, ist nicht
  geprüft.
* @nicht-modelliert 20002128/p143/abs82/satz1: Evaluierungspflicht bis Ende 2025.
* @nicht-modelliert 20002128/p143/abs82/satz2: Evaluierungspflicht bis Ende 2025.
* @nicht-modelliert 20002128/p143/abs83/satz1: Gerechnet in `UG.Befristung` (neue Verträge ab 1. Oktober 2021, Zählung der Zeiten).
* @nicht-modelliert 20002128/p143/abs83/satz2: Gerechnet in `UG.Befristung` (neue Verträge ab 1. Oktober 2021, Zählung der Zeiten).
* @nicht-modelliert 20002128/p143/abs83/satz3: Gerechnet in `UG.Befristung` (neue Verträge ab 1. Oktober 2021, Zählung der Zeiten).
* @nicht-modelliert 20002128/p143/abs84: Gerechnet in `UG.Befristung` (Verlängerung ohne Verwendungsänderung bleibt im alten Recht).
* @nicht-modelliert 20002128/p143/abs85/satz1: Gerechnet in `UG.Befristung` (Zeiten vor dem 1. Oktober 2021).
* @nicht-modelliert 20002128/p143/abs85/satz2: Gerechnet in `UG.Befristung` (Zeiten vor dem 1. Oktober 2021).
* @nicht-modelliert 20002128/p143/abs86: Inkrafttreten am 1. Oktober 2021.
* @nicht-modelliert 20002128/p143/abs88/satz3: Für diese Teilnehmenden gilt das frühere Recht; Verweis ohne eigene Schwelle.
* @nicht-modelliert 20002128/p143/abs90: Einrichtung solcher Masterstudien nur bis 30. September 2021, abgelaufen.
* @nicht-modelliert 20002128/p143/abs91/satz2: Studienwerberinnen und -werber bleiben im alten Recht; Verweis.
* @nicht-modelliert 20002128/p143/abs93/satz1: § 12b Abs 3 ab Juli 2023 und Außerkrafttreten des § 119, Inkrafttretensvorschrift.
* @nicht-modelliert 20002128/p143/abs93/satz2: § 12b Abs 3 ab Juli 2023 und Außerkrafttreten des § 119, Inkrafttretensvorschrift.
* @nicht-modelliert 20002128/p143/abs93/satz3: § 12b Abs 3 ab Juli 2023 und Außerkrafttreten des § 119, Inkrafttretensvorschrift.
* @nicht-modelliert 20002128/p143/abs93/satz4: § 12b Abs 3 ab Juli 2023 und Außerkrafttreten des § 119, Inkrafttretensvorschrift.
* @nicht-modelliert 20002128/p143/abs94/satz1: Einleitungssatz.
* @nicht-modelliert 20002128/p143/abs94/z1: Inkrafttreten mit Kundmachung.
* @nicht-modelliert 20002128/p143/abs94/z2: Inkrafttreten am 1. Oktober 2024.
* @nicht-modelliert 20002128/p143/abs94/z3: Übergangsbefugnis bis 30. September 2026, die alten Regeln auf Lehramtsstudien weiter anzuwenden; sie richtet sich an
  die Curricula. Wer vor der Novelle begonnen hat, für den rechnet `lehramtRechtslage` (Abs 97 bis 99).
* @nicht-modelliert 20002128/p143/abs95/satz1: Einleitungssatz.
* @nicht-modelliert 20002128/p143/abs95/z1: Inkrafttreten 2024; die Stichtage werden in `UG.Dienstverhaeltnis`, `UG.Studienformen`, `UG.Strafbestimmungen` und `UG.Gebarung` verwendet.
* @nicht-modelliert 20002128/p143/abs95/z2: Inkrafttreten 2024; die Stichtage werden in `UG.Dienstverhaeltnis`, `UG.Studienformen`, `UG.Strafbestimmungen` und `UG.Gebarung` verwendet.
* @nicht-modelliert 20002128/p143/abs95/z3: Inkrafttreten 2024; die Stichtage werden in `UG.Dienstverhaeltnis`, `UG.Studienformen`, `UG.Strafbestimmungen` und `UG.Gebarung` verwendet.
* @nicht-modelliert 20002128/p143/abs95/z4: Inkrafttreten 2024; die Stichtage werden in `UG.Dienstverhaeltnis`, `UG.Studienformen`, `UG.Strafbestimmungen` und `UG.Gebarung` verwendet.
* @nicht-modelliert 20002128/p143/abs96/satz1: Anfang des in zwei Sätze zerlegten Satzes; die Zulassungsfrist (Satz 2) rechnet `zulassungZuAltemLehrgang`.
* @nicht-modelliert 20002128/p143/abs96/satz4: Für diese Teilnehmenden gilt das frühere Recht; Verweis ohne eigene Schwelle.
* @nicht-modelliert 20002128/p143/abs98/satz2: Bedacht auf höchstmögliche Anerkennungen aus dem Bachelorstudium, ohne Maß.
* @nicht-modelliert 20002128/p143/abs100: Bedacht auf Anerkennungen, ohne Maß.
* @nicht-modelliert 20002128/p143/abs101/satz2: Mindestdauer der Frist des Rektorats (Studiendauer plus zwei Semester, sonst zwei Semester):
  `UG.Studienformen.auslauffristUebergang`.
* @nicht-modelliert 20002128/p143/abs102: Gesamtbetrag 2025 bis 2027 erneut festsetzen: Behördenpflicht ohne eigene Frist und ohne Betrag; `UG.Finanzierung.gesamtbetragFestgesetztRechtzeitig` rechnet nur die regelmäßige Frist des § 12 Abs 2 und ist darauf nicht angewendet.
* @nicht-modelliert 20002128/p143/abs103: Inkrafttreten am Tag nach der Kundmachung 2025.
* @nicht-modelliert 20002128/p143/abs104/satz1: Einleitung der Aufzählung zum Inkrafttreten der Novelle BGBl. I Nr. 28/2025.
* @nicht-modelliert 20002128/p143/abs104/z1: Inkrafttreten mit Kundmachung 2025; die Zwei-Monats-Frist des § 23 Abs 2 rechnet `UG.Rektorat`.
* @nicht-modelliert 20002128/p143/abs104/z2: § 60 Abs 4 und § 62 Abs 5 gelten seit 1. September 2025; beide betreffen den Studierendenausweis und sind in
  `UG.Zulassung` und `UG.Studienbeitrag` als nicht modelliert vermerkt.
* @nicht-modelliert 20002128/p143/abs105/satz1: Ausnahmen für Personen mit Forschungsmittelpunkt in den USA, 1. Juli 2025 bis 30. September 2026 (abgelaufen): gerechnet in `UG.Dienstverhaeltnis` und `UG.Berufung`.
* @nicht-modelliert 20002128/p143/abs105/satz2: Ausnahmen für Personen mit Forschungsmittelpunkt in den USA, 1. Juli 2025 bis 30. September 2026 (abgelaufen): gerechnet in `UG.Dienstverhaeltnis` und `UG.Berufung`.
* @nicht-modelliert 20002128/p143/abs106: § 48 seit 1. September 2025, gerechnet in `UG.BehoerdenVerfahren`.
* @nicht-modelliert 20002128/p143/abs107: Inkrafttreten am Tag nach der Kundmachung 2025.
* @nicht-modelliert 20002128/p143/abs108: Gesamtbetrag 2025 bis 2027 erneut festsetzen: Behördenpflicht ohne eigene Frist und ohne Betrag; `UG.Finanzierung.gesamtbetragFestgesetztRechtzeitig` rechnet nur die regelmäßige Frist des § 12 Abs 2 und ist darauf nicht angewendet.
* @nicht-modelliert 20002128/p143/abs109: Inkrafttreten mit Kundmachung.
* @nicht-modelliert 20002128/p143/abs110: Inkrafttreten am 29. Dezember 2026 (BGBl. I Nr. 133/2026, ausgegeben am 28. Dezember 2026); der Stichtag wird in `UG.Befristung`, `UG.Senat`, `UG.Studierende` und `UG.BehoerdenVerfahren` verwendet.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 143 UG: Abschlussfristen alter Universitätslehrgänge und Lehramts-Masterstudien, Studienplätze nach Abs 92, welches Recht für alte Lehramtsstudien gilt | `uni_uebergangsfristen_lehrgang`, `uni_uebergangsfristen_studienplaetze`, `uni_uebergangsfristen_lehramt`

set_option autoImplicit false

namespace AustrianLawLean.UG.Uebergangsfristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Alte Universitätslehrgänge (Abs 87 bis 89 und 96) -/

/-- Welche Übergangsregel: Lehrgänge mit Mastergrad alter Art (Abs 87 und 88) oder nach § 70 Abs 1 Z 3 letzter Satz alt
    (Abs 96). -/
inductive Lehrgangsregel where
  | abs88
  | abs96
  deriving DecidableEq, Repr

/-- Bis wann war die Zulassung möglich? -/
def zulassungsende : Lehrgangsregel → Datum
  | .abs88 => ⟨2023, 9, 30⟩
  | .abs96 => ⟨2024, 9, 30⟩

/-- § 143 Abs 87: Darf ein Universitätslehrgang alter Art (mit Mastergrad nach § 87a Abs 1 alt) am Tag `tag` noch
    eingerichtet werden? Nach dem 30. September 2023 nein. Bis dahin sagt die Frist nichts über die übrigen Voraussetzungen
    (`offen`).
    * @key 20002128/p143/abs87 -/
def einrichtungAlterLehrgang (tag : Datum) : Wertung := if tag.le ⟨2023, 9, 30⟩ then .offen else .nein

/-- § 143 Abs 88 Satz 1, Abs 89 und Abs 96 Satz 2: Ist die Zulassung zu einem Lehrgang alter Art am Tag `tag` noch möglich?
    Bis zum Zulassungsende der Regel (30. September 2023 nach Abs 88, 30. September 2024 nach Abs 96) sind die übrigen
    Voraussetzungen maßgeblich (`offen`), danach nein. Abs 89 nennt nur Lehrgänge nach § 56 alt: für einen über Erasmus
    Mundus finanzierten gemeinsamen Masterlehrgang nach Abs 88 bleibt es bis zum Ende seiner genehmigten Programmperiode bei
    `offen`.
    * @key 20002128/p143/abs88/satz1
    * @key 20002128/p143/abs89
    * @key 20002128/p143/abs96/satz2 -/
def zulassungZuAltemLehrgang (r : Lehrgangsregel) (erasmusMundus : Bool) (programmende tag : Datum) : Wertung :=
  if tag.le (zulassungsende r) then .offen
  else if r == .abs88 && erasmusMundus && tag.le programmende then .offen else .nein

/-- § 143 Abs 88 Satz 2 und 96 Satz 3: Ist der Abschluss am Tag `abschluss` rechtzeitig, wenn die Zulassung bis zum
    Zulassungsende erfolgt ist? Binnen der dreifachen Dauer der Studienzeit des Curriculums ab dem 1. Oktober danach, oder
    binnen der im Curriculum festgelegten Höchststudiendauer (`hoechstMonate`). Steht eine solche fest und gehen beide Grenzen
    auseinander, `offen` (‚oder‘ lässt beide lesen). Wer später zugelassen wurde, fällt nicht darunter (`offen`).
    * @key 20002128/p143/abs88/satz2
    * @key 20002128/p143/abs96/satz3 -/
def abschlussRechtzeitig (r : Lehrgangsregel) (zugelassen : Datum) (studienzeitMonate : Nat) (hoechstMonate : Option Nat)
    (abschluss : Datum) : Wertung :=
  if !zugelassen.le (zulassungsende r) || abschluss.lt zugelassen then .offen
  else
    let beginn := (zulassungsende r).folgetag
    let innerhalb := fun (m : Nat) =>
      if abschluss.lt (beginn.plusMonate m) then Wertung.ja
      else if abschluss == beginn.plusMonate m then .offen else .nein
    match hoechstMonate with
    | none => innerhalb (3 * studienzeitMonate)
    | some h => if innerhalb (3 * studienzeitMonate) == innerhalb h then innerhalb h else .offen

/-! ## Masterstudium Lehramt in nur einem Unterrichtsfach (Abs 91) -/

/-- § 143 Abs 91: Darf an diesem Tag noch zu einem solchen Masterstudium zugelassen werden? Bis 30. September 2029 sind die
    übrigen Zulassungsvoraussetzungen maßgeblich (`offen`), danach nein.
    * @key 20002128/p143/abs91/satz3 -/
def zulassungEinFachMaster (tag : Datum) : Wertung := if tag.le ⟨2029, 9, 30⟩ then .offen else .nein

/-- § 143 Abs 91 Satz 1: Ist der Abschluss rechtzeitig, wenn bis 30. September 2029 zugelassen wurde? Binnen der doppelten
    Studienzeit des Curriculums ab dem 1. Oktober 2029. Vor diesem Tag läuft die Frist nicht (`ja`).
    * @key 20002128/p143/abs91/satz1 -/
def abschlussEinFachMaster (zugelassen : Datum) (studienzeitMonate : Nat) (abschluss : Datum) : Wertung :=
  if !zugelassen.le ⟨2029, 9, 30⟩ || abschluss.lt zugelassen then .offen
  else
    let ende := Datum.plusMonate ⟨2029, 10, 1⟩ (2 * studienzeitMonate)
    if abschluss.lt ende then .ja else if abschluss == ende then .offen else .nein

/-! ## Studienplätze für einzelne Studienfelder (Abs 92) -/

/-- Die in Abs 92 genannten Studienfelder, je mit ihrer Universität. -/
inductive Feld where
  | wienBildendeKunst
  | wienMusikDarstellendeKunst
  | wienMuttersprache
  | wienPolitikwissenschaft
  | wienSoziologie
  | wienChemie
  | grazUmweltschutz
  | bokuNaturraeume
  | linzBerufsbildendeFaecher
  deriving DecidableEq, Repr

/-- § 143 Abs 92 Satz 2 und 4: Wie viele Studienplätze für Studienanfängerinnen und -anfänger pro Studienjahr kann die
    Verordnung des Rektorats festlegen? Abs 92 gilt seit 10. September 2021 (BGBl. I Nr. 177/2021, ausgegeben am 9.
    September 2021, ohne eigenen Termin) mit denselben Zahlen und tritt mit Ende 2027 außer Kraft. Außerhalb dieser Zeit
    `none`.
    * @key 20002128/p143/abs92/satz1
    * @key 20002128/p143/abs92/satz2
    * @key 20002128/p143/abs92/satz4 -/
def studienplaetzeAbs92 (tag : Datum) (f : Feld) : Option Nat :=
  if !tag.le ⟨2027, 12, 31⟩ || tag.lt ⟨2021, 9, 10⟩ then none
  else some (match f with
    | .wienBildendeKunst => 300
    | .wienMusikDarstellendeKunst => 590
    | .wienMuttersprache => 520
    | .wienPolitikwissenschaft => 620
    | .wienSoziologie => 830
    | .wienChemie => 250
    | .grazUmweltschutz => 380
    | .bokuNaturraeume => 280
    | .linzBerufsbildendeFaecher => 170)

/-- § 143 Abs 92: Wirkt die Festlegung des Rektorats ab dem Studienjahr `jahr` (1. Oktober)? Sie braucht eine Verordnung
    (Satz 1), davor hat der Senat sechs Wochen Gelegenheit zur Stellungnahme (Satz 2), und sie hat bis spätestens 30. April
    zu erfolgen (Satz 3). Ist sie verspätet, `nein`; rechtzeitig mit Verordnung und Gelegenheit, `ja`; sonst `offen`.
    * @key 20002128/p143/abs92/satz3 -/
def festlegungWirktAbStudienjahr (jahr : Nat) (durchVerordnung senatSechsWochenGelegenheit : Bool) (festlegung : Datum) :
    Wertung :=
  if decide (2027 < jahr) || decide (jahr < 2022) then .offen
  else match rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 30⟩ festlegung with
    | .nein => .nein
    | .ja => if durchVerordnung && senatSechsWochenGelegenheit then .ja else .offen
    | .offen => .offen

/-! ## Lehramt Sekundarstufe (Allgemeinbildung), Studienbeginn vor BGBl. I Nr. 50/2024 (Abs 97 bis 101) -/

/-- Wie weit das Lehramtsstudium beim Übergang ist. -/
inductive LehramtStand where
  /-- Bachelor nach altem Recht begonnen, noch nicht beendet. -/
  | bachelorBegonnen
  /-- Bachelor beendet (innerhalb der Frist oder schon vorher), Master noch nicht begonnen. -/
  | bachelorBeendetMasterNichtBegonnen
  /-- Master nach altem Recht begonnen; `nachBeendetemBachelor`, wenn davor ein Lehramtsbachelor beendet wurde. -/
  | masterBegonnen (nachBeendetemBachelor : Bool)
  /-- Studium erst nach der Novelle begonnen. -/
  | spaeterBegonnen

/-- Nach welchem Recht weiterstudiert wird. -/
inductive LehramtRecht where
  /-- Wahl zwischen alter und neuer Rechtslage. -/
  | wahlrecht
  | neuesRecht
  | offen
  deriving DecidableEq, Repr

/-- § 143 Abs 97 bis 99: Nach welchem Recht wird weiterstudiert, ab der Änderung oder Neuerlassung des Curriculums? Wer
    Bachelor oder Master nach altem Recht begonnen hat, darf innerhalb der Frist des Curriculums nach altem Recht fortsetzen
    oder wechseln (Abs 97). Wird das Studium nicht in der Frist beendet, gilt das neue Recht (Abs 99 Satz 2); eine zu kurze
    Frist (unter Studiendauer plus zwei Semestern, bei schon erreichter Studiendauer unter zwei Semestern, Abs 99 Satz 1) lässt
    das offen. Ist der Bachelor beendet und der Master noch nicht begonnen, gilt für den Master das neue Recht (Abs 98 Satz 1).
    Wer den Bachelor beendet und den Master schon nach altem Recht begonnen hat, fällt nach dem Wortlaut unter Abs 97 und Abs
    98 zugleich: `offen`.
    * @key 20002128/p143/abs97/satz1
    * @key 20002128/p143/abs97/z1
    * @key 20002128/p143/abs97/z2
    * @key 20002128/p143/abs98/satz1
    * @key 20002128/p143/abs99/satz1
    * @key 20002128/p143/abs99/satz2 -/
def lehramtRechtslage (stand : LehramtStand) (innerhalbFrist studiendauerErreicht : Bool)
    (gewaehrteSemester studiendauerSemester : Nat) : LehramtRecht :=
  let nachFrist : LehramtRecht :=
    if UG.Studienformen.auslauffristUebergang true studiendauerErreicht gewaehrteSemester studiendauerSemester == .nein
    then .offen else .neuesRecht
  match stand with
  | .spaeterBegonnen => .offen
  | .bachelorBeendetMasterNichtBegonnen => .neuesRecht
  | .bachelorBegonnen => if innerhalbFrist then .wahlrecht else nachFrist
  | .masterBegonnen bachelorBeendet =>
      if innerhalbFrist then (if bachelorBeendet then .offen else .wahlrecht) else nachFrist

/-- § 143 Abs 101: Darf ein vor dem Studienjahr 2024/25 (1. Oktober 2024) begonnenes Erweiterungsstudium nach § 54c noch
    abgeschlossen werden? Innerhalb der vom Rektorat festgelegten Frist ja. Danach oder bei späterem Beginn sagt der Satz
    nichts.
    * @key 20002128/p143/abs101/satz1 -/
def altesErweiterungsstudiumAbschliessbar (begonnen : Datum) (innerhalbFrist : Bool) : Wertung :=
  if begonnen.lt ⟨2024, 10, 1⟩ && innerhalbFrist then .ja else .offen

/-- **Alte Lehrgänge und Masterstudien.** -/
theorem uni_uebergangsfristen_lehrgang :
    einrichtungAlterLehrgang ⟨2023, 9, 30⟩ = .offen ∧ einrichtungAlterLehrgang ⟨2023, 10, 1⟩ = .nein ∧
    zulassungZuAltemLehrgang .abs88 false ⟨2027, 12, 31⟩ ⟨2023, 9, 30⟩ = .offen ∧
    zulassungZuAltemLehrgang .abs88 false ⟨2027, 12, 31⟩ ⟨2023, 10, 1⟩ = .nein ∧
    zulassungZuAltemLehrgang .abs88 true ⟨2027, 12, 31⟩ ⟨2027, 12, 31⟩ = .offen ∧
    zulassungZuAltemLehrgang .abs88 true ⟨2027, 12, 31⟩ ⟨2028, 1, 1⟩ = .nein ∧
    zulassungZuAltemLehrgang .abs96 false ⟨2027, 12, 31⟩ ⟨2024, 9, 30⟩ = .offen ∧
    zulassungZuAltemLehrgang .abs96 false ⟨2027, 12, 31⟩ ⟨2024, 10, 1⟩ = .nein ∧
    zulassungZuAltemLehrgang .abs96 true ⟨2027, 12, 31⟩ ⟨2025, 1, 1⟩ = .nein ∧
    abschlussRechtzeitig .abs88 ⟨2023, 9, 30⟩ 12 none ⟨2026, 9, 30⟩ = .ja ∧
    abschlussRechtzeitig .abs88 ⟨2023, 9, 30⟩ 12 none ⟨2026, 10, 1⟩ = .offen ∧
    abschlussRechtzeitig .abs88 ⟨2023, 9, 30⟩ 12 none ⟨2026, 10, 2⟩ = .nein ∧
    abschlussRechtzeitig .abs96 ⟨2024, 9, 30⟩ 12 none ⟨2027, 9, 30⟩ = .ja ∧
    abschlussRechtzeitig .abs96 ⟨2024, 10, 1⟩ 12 none ⟨2027, 9, 30⟩ = .offen ∧
    abschlussRechtzeitig .abs88 ⟨2023, 9, 30⟩ 12 (some 24) ⟨2025, 9, 30⟩ = .ja ∧
    abschlussRechtzeitig .abs88 ⟨2023, 9, 30⟩ 12 (some 24) ⟨2026, 3, 1⟩ = .offen ∧
    abschlussRechtzeitig .abs88 ⟨2023, 9, 30⟩ 12 (some 24) ⟨2027, 3, 1⟩ = .nein ∧
    abschlussRechtzeitig .abs88 ⟨2023, 9, 1⟩ 12 none ⟨2023, 8, 31⟩ = .offen ∧
    zulassungEinFachMaster ⟨2029, 9, 30⟩ = .offen ∧ zulassungEinFachMaster ⟨2029, 10, 1⟩ = .nein ∧
    abschlussEinFachMaster ⟨2029, 9, 30⟩ 24 ⟨2033, 9, 30⟩ = .ja ∧ abschlussEinFachMaster ⟨2029, 9, 30⟩ 24 ⟨2033, 10, 1⟩ = .offen ∧
    abschlussEinFachMaster ⟨2029, 9, 30⟩ 24 ⟨2033, 10, 2⟩ = .nein ∧ abschlussEinFachMaster ⟨2029, 10, 1⟩ 24 ⟨2033, 1, 1⟩ = .offen ∧
    abschlussEinFachMaster ⟨2029, 9, 1⟩ 24 ⟨2029, 8, 31⟩ = .offen := by decide +kernel

/-- **Studienplätze nach Abs 92.** -/
theorem uni_uebergangsfristen_studienplaetze :
    studienplaetzeAbs92 ⟨2027, 12, 31⟩ .wienBildendeKunst = some 300 ∧
    studienplaetzeAbs92 ⟨2027, 12, 31⟩ .wienMusikDarstellendeKunst = some 590 ∧
    studienplaetzeAbs92 ⟨2027, 1, 1⟩ .wienMuttersprache = some 520 ∧
    studienplaetzeAbs92 ⟨2027, 1, 1⟩ .wienPolitikwissenschaft = some 620 ∧
    studienplaetzeAbs92 ⟨2027, 1, 1⟩ .wienSoziologie = some 830 ∧ studienplaetzeAbs92 ⟨2027, 1, 1⟩ .wienChemie = some 250 ∧
    studienplaetzeAbs92 ⟨2027, 1, 1⟩ .grazUmweltschutz = some 380 ∧ studienplaetzeAbs92 ⟨2027, 1, 1⟩ .bokuNaturraeume = some 280 ∧
    studienplaetzeAbs92 ⟨2027, 1, 1⟩ .linzBerufsbildendeFaecher = some 170 ∧
    studienplaetzeAbs92 ⟨2028, 1, 1⟩ .wienChemie = none ∧ studienplaetzeAbs92 ⟨2021, 9, 9⟩ .wienChemie = none ∧
    studienplaetzeAbs92 ⟨2021, 9, 10⟩ .wienChemie = some 250 ∧
    festlegungWirktAbStudienjahr 2027 true true ⟨2027, 4, 30⟩ = .ja ∧
    festlegungWirktAbStudienjahr 2027 false true ⟨2027, 4, 30⟩ = .offen ∧
    festlegungWirktAbStudienjahr 2027 true false ⟨2027, 4, 30⟩ = .offen ∧
    festlegungWirktAbStudienjahr 2027 false false ⟨2027, 5, 1⟩ = .nein ∧
    festlegungWirktAbStudienjahr 2028 true true ⟨2028, 4, 1⟩ = .offen ∧
    festlegungWirktAbStudienjahr 2022 true true ⟨2022, 4, 30⟩ = .ja ∧
    festlegungWirktAbStudienjahr 2021 true true ⟨2021, 4, 30⟩ = .offen ∧
    festlegungWirktAbStudienjahr 2027 true true ⟨2027, 5, 1⟩ = .nein ∧
    festlegungWirktAbStudienjahr 2023 true true ⟨2023, 5, 2⟩ = .offen := by decide +kernel

/-- **Lehramt: welches Recht gilt, und alte Erweiterungsstudien.** -/
theorem uni_uebergangsfristen_lehramt :
    lehramtRechtslage .bachelorBegonnen true false 10 8 = .wahlrecht ∧
    lehramtRechtslage .bachelorBegonnen false false 10 8 = .neuesRecht ∧
    lehramtRechtslage .bachelorBegonnen false false 9 8 = .offen ∧
    lehramtRechtslage .bachelorBegonnen false true 2 8 = .neuesRecht ∧
    lehramtRechtslage .bachelorBegonnen false true 1 8 = .offen ∧
    lehramtRechtslage .bachelorBeendetMasterNichtBegonnen true false 10 8 = .neuesRecht ∧
    lehramtRechtslage (.masterBegonnen true) true false 6 4 = .offen ∧
    lehramtRechtslage (.masterBegonnen false) true false 6 4 = .wahlrecht ∧
    lehramtRechtslage (.masterBegonnen true) false false 6 4 = .neuesRecht ∧
    lehramtRechtslage .spaeterBegonnen true false 10 8 = .offen ∧
    altesErweiterungsstudiumAbschliessbar ⟨2024, 9, 30⟩ true = .ja ∧
    altesErweiterungsstudiumAbschliessbar ⟨2024, 10, 1⟩ true = .offen ∧
    altesErweiterungsstudiumAbschliessbar ⟨2023, 3, 1⟩ false = .offen := by decide +kernel

end AustrianLawLean.UG.Uebergangsfristen
