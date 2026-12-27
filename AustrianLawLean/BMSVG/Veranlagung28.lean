import AustrianLawLean.BMSVG.Vorsorgekasse18
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Veranlagung, Risikomanagement und Aufsicht (§§ 26a, 28 bis 31, 39, 40, 42, 42a, 43, 44 BMSVG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 26a (`NOR40263101`), § 28 (`NOR40094112`), § 29 (`NOR40263088`), § 30 (`NOR40263089`), § 31 (`NOR40263090`), § 39 (`NOR40114707`), § 40 (`NOR40263091`), § 42 (`NOR40064754`), § 42a (`NOR40185911`), § 43 (`NOR40094125`), § 44 (`NOR40263092`).

Zitate:
* **§ 26a BMSVG:**
  * § 26a Abs 1 Satz 1: „Die BV-Kasse hat unbeschadet von § 39 Abs. 5 BWG ein wirksames Risikomanagement einzurichten, das der Größenordnung, der Art, dem Umfang und der Komplexität der Tätigkeiten der BV-Kasse angemessen ist.“
  * § 26a Abs 1 Satz 2: „Im Falle einer Auslagerung gilt das Risikomanagement als wesentliche bankbetriebliche Aufgabe gemäß § 25 Abs. 1 BWG.“
  * § 26a Abs 2 Satz 1: „Die BV-Kasse hat sicherzustellen, dass jene Personen, die das Risikomanagement ausüben oder an die das Risikomanagement ausgelagert wurde, fachlich qualifiziert und persönlich zuverlässig sind.“
  * § 26a Abs 2 Satz 2: „Die Erfüllung der Anforderungen ist anzunehmen, wenn“
  * § 26a Abs 2 Z 1: „kein Ausschließungsgrund im Sinne des § 13 Abs. 1 bis 3, 5 und 6 der Gewerbeordnung 1994 – GewO 1994, BGBl. Nr. 194/1994, vorliegt;“
  * § 26a Abs 2 Z 2: „die Personen über geordnete wirtschaftliche Verhältnisse verfügen und keine Tatsachen vorliegen, aus denen sich Zweifel an ihrer persönlichen und für die Ausübung ihrer Funktion erforderlichen Zuverlässigkeit, Aufrichtigkeit und Unvoreingenommenheit ergeben und“
  * § 26a Abs 2 Z 3: „die Personen über die Qualifikation, Kenntnisse und Erfahrungen verfügen, die für das Risikomanagement erforderlich sind.“
  * § 26a Abs 3 Satz 1: „Die BV-Kasse hat der FMA die Bestellung von in Abs. 2 genannten Personen unverzüglich nach der Bestellung samt allen Unterlagen, die für die Überprüfung der fachlichen Qualifikation und der persönlichen Zuverlässigkeit erforderlich sind, anzuzeigen.“
  * § 26a Abs 3 Satz 2: „Im Falle einer Wiederbestellung einer in Abs. 2 genannten Person kann die Übermittlung der Unterlagen gemäß Abs. 2 Z 2 und 3 unterbleiben.“
  * § 26a Abs 4 Satz 1: „Bestehen bei der Bestellung von in Abs. 2 genannten Personen begründete Zweifel an der fachlichen Qualifikation oder der persönlichen Zuverlässigkeit oder kommen die in Abs. 2 genannten Personen ihren Verpflichtungen nicht nach oder kommen nachträglich Ausschließungsgründe hervor, so hat die FMA der BV-Kasse unter Androhung einer Zwangsstrafe aufzutragen, binnen zwei Monaten eine andere geeignete Person zu bestellen.“
  * § 26a Abs 4 Satz 2: „Kommt die BV-Kasse diesem Auftrag nicht nach, so ist § 70 Abs. 4 Z 3 BWG anzuwenden.“
  * § 26a Abs 5 Satz 1: „Die BV-Kasse hat über jene Strategien, Prozesse und Meldeverfahren zu verfügen, die erforderlich sind, um die Risiken, denen die BV-Kasse und die Veranlagungsgemeinschaften ausgesetzt sein können, sowie ihre Interdependenzen zu erkennen, zu messen, zu überwachen und zu steuern.“
  * § 26a Abs 5 Satz 2: „Das Risikomanagement muss wirksam und gut in die Organisationsstruktur und die Entscheidungsprozesse der BV-Kasse integriert sein.“
  * § 26a Abs 6 Satz 1: „Das Risikomanagement hat in einer der Größenordnung, der Art, dem Umfang und der Komplexität der Tätigkeiten der BV-Kasse angemessenen Weise die Risiken, denen ihre Veranlagungsgemeinschaften ausgesetzt sein können, abzudecken.“
  * § 26a Abs 6 Satz 2: „Dabei sind auch Risiken im sonstigen Bereich der BV-Kasse und von Dritten gemäß § 25 BWG angemessen zu berücksichtigen.“
  * § 26a Abs 6 Satz 3: „Das Risikomanagement hat, sofern erforderlich, insbesondere folgende Bereiche zu umfassen:“
  * § 26a Abs 6 Z 1: „Risikoanalyse und Risikobewertung;“
  * § 26a Abs 6 Z 2: „Risikosteuerung und Risikoüberwachung;“
  * § 26a Abs 6 Z 3: „Aktiv-Passiv-Management;“
  * § 26a Abs 6 Z 4: „Vermögen der BV-Kasse sowie das der Veranlagungsgemeinschaft zugeordnete Vermögen, insbesondere Derivate, Verbriefungen und ähnliche Verpflichtungen;“
  * § 26a Abs 6 Z 5: „Liquiditäts- und Konzentrationsrisikomanagement;“
  * § 26a Abs 6 Z 6: „Management operativer Risiken;“
  * § 26a Abs 6 Z 7: „Risikominderungstechniken;“
  * § 26a Abs 6 Z 8: „Risikoübernahme und Rückstellungsbildung;“
  * § 26a Abs 6 Z 9: „ökologische, soziale und die Unternehmensführung betreffende Risiken im Zusammenhang mit der Veranlagung des der Veranlagungsgemeinschaft zugeordneten Vermögens.“
  * § 26a Abs 7 Satz 1: „Die BV-Kasse hat für das Risikomanagement entsprechend den Vorgaben der Abs. 5 und 6 schriftliche Leitlinien zu erstellen und zu implementieren.“
  * § 26a Abs 7 Satz 2: „Diese Leitlinien sind bei wesentlichen Änderungen anzupassen und mindestens alle drei Jahre zu überprüfen.“
  * § 26a Abs 7 Satz 3: „Die FMA kann durch Verordnung die Vorgaben gemäß Abs. 5 und 6 konkretisieren.“
  * § 26a Abs 8: „Die BV-Kasse hat bei der Erfüllung der Anforderungen gemäß Abs. 1 bis 7 auch Nachhaltigkeitsrisiken zu berücksichtigen.“
  * § 26a Abs 9 Satz 1: „Dem Vorstand der BV-Kasse ist vom Risikomanagement regelmäßig auf Einzelbasis und aggregierter Basis Bericht zu erstatten.“
  * § 26a Abs 9 Satz 2: „Das Risikomanagement hat dem Vorstand der BV-Kasse alle wesentlichen Feststellungen und Empfehlungen in seinem Verantwortungsbereich mitzuteilen und dieser hat zu entscheiden, welche Maßnahmen zu treffen sind.“
  * § 26a Abs 10 Satz 1: „Werden vom Vorstand der BV-Kasse nach einer Mitteilung gemäß Abs. 9 nicht binnen angemessener Frist geeignete Korrekturmaßnahmen gesetzt, hat das Risikomanagement den Vorstand und den Vorsitzenden des Aufsichtsrates der BV-Kasse zu informieren und der FMA schriftlich zu berichten, wenn die BV-Kasse einem erheblichen Risiko ausgesetzt ist, Bestimmungen“
  * § 26a Abs 10 Z 1: „dieses Bundesgesetzes oder“
  * § 26a Abs 10 Z 2: „einer auf Grund dieses Bundesgesetzes erlassenen Verordnung oder eines auf Grund dieses Bundesgesetzes erlassenen Bescheides oder“
  * § 26a Abs 10 Z 3: „des BWG“
  * § 26a Abs 10 Schlussteil Satz 1: „zu verletzen und wenn dies wesentliche Auswirkungen auf die Interessen der Anwartschaftsberechtigten haben könnte oder, wenn nach Ansicht des Risikomanagements die in Z 1 bis 3 genannten Bestimmungen verletzt werden.“
  * § 26a Abs 10 Schlussteil Satz 2: „§ 159 Abs. 4 des Börsegesetzes 2018 – BörseG 2018, BGBl. I Nr. 107/2017, ist bei Meldungen an die FMA anzuwenden.“
* **§ 28 BMSVG:**
  * § 28 Abs 1: „Die BV-Kasse hat für die Veranlagung der Abfertigungsbeiträge eine Veranlagungsgemeinschaft einzurichten.“
  * § 28 Abs 2 Satz 1: „Die Finanzmarktaufsichtsbehörde (FMA) kann frühestens drei Jahre nach In-Kraft-Treten dieses Bundesgesetzes und nach Anhörung der Oesterreichischen Nationalbank eine Verordnung erlassen, mit der“
  * § 28 Abs 2 Z 1: „die Bildung mehrerer Veranlagungsgemeinschaften durch jede BV-Kasse ermöglicht wird, wobei die zulässige Anzahl innerhalb einer Bandbreite von zwei bis vier Veranlagungsgemeinschaften festzusetzen ist, und“
  * § 28 Abs 2 Z 2 Satz 1: „Vorschriften hinsichtlich“
  * § 28 Abs 2 Z 2 lit a: „der Mindestgröße der Veranlagungsgemeinschaften,“
  * § 28 Abs 2 Z 2 lit b: „der Auswahl einer Veranlagungsgemeinschaft sowie“
  * § 28 Abs 2 Z 2 lit c: „des Wechsels zwischen den Veranlagungsgemeinschaften innerhalb einer BV-Kasse“
  * § 28 Abs 2 Z 2 Schlussteil: „erlassen werden.“
  * § 28 Abs 2 Schlussteil: „Verordnungen der FMA nach diesem Absatz bedürfen der Zustimmung des Bundesministers für Finanzen.“
  * § 28 Abs 3: „Für jede Veranlagungsgemeinschaft sind Veranlagungsbestimmungen (§ 29) zu erstellen.“
* **§ 29 BMSVG:**
  * § 29 Abs 1 Satz 1: „Die BV-Kasse hat Veranlagungsbestimmungen aufzustellen, die das Rechtsverhältnis der Anwartschaftsberechtigten zur BV-Kasse sowie zur Depotbank regeln.“
  * § 29 Abs 1 Satz 2: „Die Veranlagungsbestimmungen sowie deren Änderungen sind nach Zustimmung des Aufsichtsrates der BV-Kasse der Depotbank zur Zustimmung vorzulegen.“
  * § 29 Abs 1 Satz 3: „Die Veranlagungsbestimmungen sowie deren Änderungen bedürfen der Bewilligung der FMA.“
  * § 29 Abs 1 Satz 4: „Diese Bewilligung ist zu erteilen, wenn die Veranlagungsbestimmungen den berechtigten Interessen der Anwartschaftsberechtigten nicht widersprechen.“
  * § 29 Abs 2 Satz 1: „Die Veranlagungsbestimmungen haben außer den sonst in diesem Bundesgesetz vorgeschriebenen Angaben Bestimmungen darüber zu enthalten:“
  * § 29 Abs 2 Z 1: „nach welchen Grundsätzen die Wertpapiere ausgewählt werden, die für das der Veranlagungsgemeinschaft zugeordnete Vermögen erworben werden;“
  * § 29 Abs 2 Z 1a: „die allfällige Auswahl der Vermögenswerte nach ökologischen, sozialen und die Unternehmensführung betreffenden Kriterien;“
  * § 29 Abs 2 Z 2: „welcher Anteil des der Veranlagungsgemeinschaft zugeordneten Vermögens höchstens in Bankguthaben gehalten werden darf;“
  * § 29 Abs 2 Z 3: „ob und bejahendenfalls in welcher Höhe ein Mindestanteil des der Veranlagungsgemeinschaft zugeordneten Vermögens in Bankguthaben zu halten ist;“
  * § 29 Abs 2 Z 4: „welche Vergütung die Depotbank bei Abwicklung des der Veranlagungsgemeinschaft zugeordneten Vermögens erhält;“
  * § 29 Abs 2 Z 5: „die Höhe der Verwaltungskosten (§§ 26 und 70).“
  * § 29 Abs 3: „Legt die BV-Kasse Bedingungen für eine genauere Zuweisung der Erträgnisse fest (§ 33 Abs. 2), so sind diese Bedingungen in die Veranlagungsbestimmungen aufzunehmen.“
* **§ 30 BMSVG:**
  * § 30 Abs 1: „Die BV-Kasse hat die Betrieblichen Vorsorgekassengeschäfte im Interesse der Anwartschaftsberechtigten zu führen und hiebei insbesondere auf die Sicherheit, Rentabilität und auf den Bedarf an flüssigen Mitteln sowie auf eine angemessene Mischung und Streuung und auf ökologische, soziale und die Unternehmensführung betreffende Kriterien unter Berücksichtigung von mit der Veranlagung verbundenen Risiken Bedacht zu nehmen.“
  * § 30 Abs 2 Satz 1: „Die Veranlagung des einer Veranlagungsgemeinschaft zugeordneten Vermögens darf nur in folgenden Vermögensgegenständen erfolgen:“
  * § 30 Abs 2 Z 1: „Guthaben bei Kreditinstituten und Kassenbestände,“
  * § 30 Abs 2 Z 2: „Darlehen und Kredite, die bei Anwendung der Bestimmung des Art. 400 Abs. 1 der Verordnung (EU) Nr. 575/2013 einer Nullgewichtung unterliegen würden,“
  * § 30 Abs 2 Z 2a: „nicht-nachrangige Darlehen und Kredite bei Kreditinstituten, die bei Anwendung der Bestimmung des Art. 120 oder 121 der Verordnung (EU) Nr. 575/2013 einem Risikogewicht von 20 vH unterliegen würden;“
  * § 30 Abs 2 Z 3: „Forderungswertpapiere, für die kein Tilgungsbetrag geschuldet wird, der um mehr als 2 vH niedriger ist, als der Ausgabekurs,“
  * § 30 Abs 2 Z 4: „sonstige Forderungswertpapiere sowie Beteiligungswertpapiere,“
  * § 30 Abs 2 Z 5: „Anteilscheine von Investmentfonds gemäß § 3 Abs. 2 Z 30 Investmentfondsgesetz 2011 – InvFG 2011 (BGBl. I Nr. 77/2011);“
  * § 30 Abs 2 Z 5a: „Anteilscheine von AIF, die materiell einem Spezialfonds gemäß § 163 InvFG 2011 gleichwertig sind und von einem EU-AIFM verwaltet werden, der nicht als Kapitalanlagegesellschaft gemäß § 1 Abs. 1 Z 13 BWG in Verbindung mit § 6 Abs. 2 InvFG 2011 konzessioniert ist;“
  * § 30 Abs 2 Z 6 Satz 1: „Immobilienfonds gemäß § 1 des Immobilien-Investmentfondsgesetzes – ImmoInvFG, BGBl. I Nr. 80/2003 sowie offene Immobilienfonds, die von einem EU-AIFM verwaltet werden, sofern die Fondsbestimmungen des Fonds abgesehen von Liquiditätsbestimmungen nur die Veranlagung des Fondsvermögens“
  * § 30 Abs 2 Z 6 lit a: „in einem EWR-Vertragsstaat oder OECD-Mitgliedstaat gelegene ertragbringende Grundstücke und Gebäude als auch“
  * § 30 Abs 2 Z 6 lit b: „in Grundstücks-Gesellschaften mit Sitz in einem EWR-Vertragsstaat, die die materiellen Anforderungen des § 23 Abs. 1 Z 1 und 2 ImmoInvFG erfüllen,“
  * § 30 Abs 2 Z 6 Schlussteil: „vorsehen.“
  * § 30 Abs 2 Z 7: „AIF, die gemäß §§ 29, 30, 31, 38 oder 47 Alternative Investmentfonds Manager-Gesetz – AIFMG, BGBl. I Nr. 135/2013, in Österreich zum Vertrieb an professionelle Anleger oder gemäß Art. 31, 32, 36 oder 42 der Richtlinie 2011/61/EU über die Verwalter alternativer Investmentfonds und zur Änderung der Richtlinien 2003/41/EG und 2009/65/EG und der Verordnungen (EG) Nr. 1060/2009 und (EU) Nr. 1095/2010 ABl. Nr. L 174 vom 01.07.2011 S. 1, in der Fassung der Berichtigung ABl. Nr. L 155 vom 27.04.2012 S. 35, zum Vertrieb in einem anderen Mitgliedstaat zugelassen sind und nicht zusätzlich unter Abs. 2 Z 5a oder 6 fallen;“
  * § 30 Abs 2 Z 8: „sonstige AIF.“
  * § 30 Abs 3 Satz 1: „Die Veranlagungen des Abs. 2 dürfen nur unter den folgenden Voraussetzungen und Beschränkungen erfolgen:“
  * § 30 Abs 3 Z 1: „Vermögensgegenstände gemäß Abs. 2 Z 1 dürfen nur bis zu einer Höhe von 25 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens bei der gleichen Kreditinstitutsgruppe (§ 30 BWG) gehalten werden;“
  * § 30 Abs 3 Z 1a Satz 1: „Veranlagungen gemäß Abs. 2 Z 2a sind“
  * § 30 Abs 3 Z 1a lit a: „insgesamt mit höchstens 10 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens und“
  * § 30 Abs 3 Z 1a lit b: „für Veranlagungen desselben Ausstellers mit höchstens 2 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens“
  * § 30 Abs 3 Z 1a Schlussteil: „begrenzt;“
  * § 30 Abs 3 Z 2 Satz 1: „Wertpapiere gemäß Abs. 2 Z 3 und 4, ausgenommen Wertpapiere des Bundes, eines Bundeslandes, eines anderen EWR-Vertragsstaates oder einer sonstigen Regionalregierung eines anderen EWR-Vertragsstaates, müssen“
  * § 30 Abs 3 Z 2 lit a: „an einem geregelten Markt gemäß § 1 Z 2 BörseG 2018 notiert oder gehandelt werden oder“
  * § 30 Abs 3 Z 2 lit b: „an einem anderen geregelten Markt eines EWR-Vertragsstaats, der anerkannt, für das Publikum offen und dessen Funktionsweise ordnungsgemäß ist, gehandelt werden oder“
  * § 30 Abs 3 Z 2 lit c: „an einer Wertpapierbörse eines Drittlandes (§ 2 Z 8 BWG) amtlich notiert oder an einem anderen geregelten Markt eines Drittlandes, der anerkannt, für das Publikum offen und dessen Funktionsweise ordnungsgemäß ist, gehandelt werden, sofern die Wahl dieser Börse oder dieses Marktes in den Veranlagungsbestimmungen ausdrücklich vorgesehen ist und es sich nicht um ein Drittland mit hohem Risiko gemäß § 2 Z 16 Finanzmarkt-Geldwäschegesetz (FM-GwG), BGBl. I Nr. 118/2016, handelt und“
  * § 30 Abs 3 Z 2 Schlussteil: „dürfen im ersten Jahr seit Beginn ihrer Ausgabe erworben werden, wenn die Ausgabebedingungen die Verpflichtung enthalten, dass die Zulassung zur amtlichen Notierung oder zum Handel an einem der unter lit. a angeführten Märkte beantragt wird;“
  * § 30 Abs 3 Z 3: „abweichend von Z 2 dürfen Wertpapiere gemäß Abs. 2 Z 3 und 4, die von Unternehmen mit Sitz im Inland, in einem Mitgliedstaat oder sonstigen Vollmitgliedstaat der OECD begeben werden und deren Wert jederzeit oder zumindest in den in § 57 Abs. 3 InvFG 2011 vorgesehenen Zeitabständen genau bestimmt werden kann, bis höchstens 10 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens erworben werden;“
  * § 30 Abs 3 Z 4 Satz 1: „Veranlagungen gemäß Abs. 2 Z 5 und 5a“
  * § 30 Abs 3 Z 4 lit a: „müssen von einer Verwaltungsgesellschaft begeben werden, die ihren Sitz in einem EWR-Mitgliedstaat oder OECD-Mitgliedstaat hat,“
  * § 30 Abs 3 Z 4 lit b: „sind entsprechend der tatsächlichen Gestionierung auf die Veranlagungen gemäß Abs. 2 Z 1 bis 8 aufzuteilen,“
  * § 30 Abs 3 Z 4 lit c: „dürfen derivative Produkte gemäß § 73 InvFG 2011, die nicht zur Absicherung von Kursrisiken erworben wurden, bis zu 5 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens enthalten;“
  * § 30 Abs 3 Z 4 lit d: „dürfen Anteile an Organismen für gemeinsame Anlagen (OGA) gemäß § 71 Abs. 2 und 3 InvFG 2011 bis zu 30 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens enthalten;“
  * § 30 Abs 3 Z 4 lit e: „dürfen Veranlagungen gemäß § 166 Abs. 1 Z 3 InvFG 2011 bis zu 5 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens enthalten;“
  * § 30 Abs 3 Z 5: „Veranlagungen in Vermögenswerten gemäß Abs. 2 Z 4 sind mit höchstens 40 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens begrenzt;“
  * § 30 Abs 3 Z 6: „Veranlagungen in auf ausländische Währung lautenden Vermögenswerten gemäß Abs. 2 Z 1 bis 5 sind mit insgesamt höchstens 50 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens begrenzt; unbeschadet dieser Grenze sowie der Grenze gemäß Z 4 sind Veranlagungen in auf ausländische Währung lautenden Vermögenswerten gemäß Abs. 2 Z 4 mit höchstens 25 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens begrenzt;“
  * § 30 Abs 3 Z 7: „Veranlagungen gemäß Abs. 2 Z 7 sind mit höchstens 5 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens begrenzt;“
  * § 30 Abs 3 Z 7a: „Veranlagungen gemäß Abs. 2 Z 8 sind mit höchstens 1 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens begrenzt;“
  * § 30 Abs 3 Z 7b: „Veranlagungen gemäß Abs. 2 Z 7 und 8 dürfen gemeinsam nicht mehr als 5 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens betragen;“
  * § 30 Abs 3 Z 8 Satz 1: „für Veranlagungen gemäß Abs. 2 Z 3 und 4 sind folgende Beschränkungen anzuwenden:“
  * § 30 Abs 3 Z 8 lit a Satz 1: „Wertpapiere desselben Ausstellers dürfen nur bis zu 10 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens erworben werden, wobei der Gesamtwert der Wertpapiere von Emittenten, in deren Wertpapieren mehr als 5 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens angelegt sind, 40 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens nicht übersteigen darf.“
  * § 30 Abs 3 Z 8 lit a Satz 2: „Wertpapiere von zwei Wertpapierausstellern, von denen der eine am Grundkapital des anderen unmittelbar oder mittelbar mit mehr als 50 vH beteiligt ist, gelten als Wertpapiere desselben Ausstellers.“
  * § 30 Abs 3 Z 8 lit a Satz 3: „Optionsscheine sind dem Aussteller des Wertpapieres zuzurechnen, auf das die Option ausgeübt werden kann.“
  * § 30 Abs 3 Z 8 lit a Satz 4: „Wertpapiere eines EWR-Mitgliedstaates müssen nicht mit Wertpapieren von Emittenten, an deren Gesellschaftskapital der betreffende EWR-Mitgliedstaat mittelbar oder unmittelbar zu mehr als 50 vH beteiligt ist, zusammengerechnet werden;“
  * § 30 Abs 3 Z 8 lit b: „Wertpapiere, die von demselben Zentralstaat, der gemäß Teil 3 Titel II Kapitel 2 der Verordnung (EU) Nr. 575/2013 mit einem Risikogewicht von höchstens 20 vH zu versehen wäre, oder die vom Bund oder den Ländern oder von internationalen Organisationen öffentlich-rechtlichen Charakters, denen ein oder mehrere EWR-Mitgliedstaaten angehören, begeben oder garantiert werden, dürfen bis zu 35 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens erworben werden;“
  * § 30 Abs 3 Z 8 lit c Satz 1: „Schuldverschreibungen, die von einem Kreditinstitut, das seinen Sitz in einem EWR-Vertragsstaat hat und auf Grund gesetzlicher Vorschriften zum Schutz der Inhaber dieser Schuldverschreibungen einer besonderen öffentlichen Aufsicht unterliegt, vor dem 8. Juli 2022 ausgegeben wurden, wobei die Erlöse aus der Emission dieser Schuldverschreibungen in Vermögenswerten anzulegen sind, die während der gesamten Laufzeit der Schuldverschreibungen die sich daraus ergebenden Verbindlichkeiten ausreichend decken und vorrangig für die beim Ausfall des Emittenten fällig werdende Rückzahlung des Kapitals und der Zinsen bestimmt sind, und Schuldverschreibungen gemäß Art. 3 Nummer 1 der Richtlinie (EU) 2019/2162 über die Emission gedeckter Schuldverschreibungen und die öffentliche Aufsicht über gedeckte Schuldverschreibungen und zur Änderung der Richtlinien 2009/65/EG und 2014/59/EG, ABl. Nr. L 328 vom 18.12.2019, S. 29, dürfen bis zu 25 vH des Fondsvermögens erworben werden.“
  * § 30 Abs 3 Z 8 lit c Satz 2: „Übersteigt die Veranlagung in solchen Schuldverschreibungen desselben Emittenten 5 vH des Fondsvermögens, so darf der Gesamtwert solcher Schuldverschreibungen insgesamt 80 vH des Fondsvermögens nicht übersteigen.“
  * § 30 Abs 3 Z 8 lit d Satz 1: „die in lit. b und c genannten Wertpapiere bleiben bei der Anwendung der in lit. a vorgesehenen Grenze von 40 vH unberücksichtigt.“
  * § 30 Abs 3 Z 8 lit d Satz 2: „Die Grenzen der lit. a bis c dürfen nicht kumuliert werden;“
  * § 30 Abs 3 Z 8 lit e: „Stammaktien desselben Ausstellers dürfen nur bis zu 7,5 vH des Grundkapitals der ausstellenden Aktiengesellschaft erworben werden; Aktien desselben Ausstellers dürfen nur bis zu 10 vH des Grundkapitals der ausstellenden Aktiengesellschaft erworben werden; Schuldverschreibungen desselben Emittenten dürfen nur bis zu 10 vH des Gesamtemissionsvolumens des Emittenten erworben werden;“
  * § 30 Abs 3 Z 9: „Veranlagungen in Vermögenswerten gemäß Abs. 2 Z 6 sind mit höchstens 10 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens begrenzt.“
  * § 30 Abs 4: „Mit Ausnahme von Veranlagungen in Vermögenswerten des Bundes und der Länder, Guthaben bei Kreditinstituten mit Sitz in EWR-Mitgliedstaaten sowie in Schuldverschreibungen, die von einem Kreditinstitut mit Sitz in einem EWR-Mitgliedstaat ausgegeben wurden, das in Bezug auf diese Schuldverschreibungen einer besonderen staatlichen Aufsicht unterliegt, ist die Rückveranlagung bei Arbeitgebern, die Beiträge zur Veranlagungsgemeinschaft leisten, nur bei Veranlagungen gemäß Abs. 2 Z 5 und 5a zulässig.“
  * § 30 Abs 5: „Wird bei Veranlagungen gemäß Abs. 2 Z 3 und 4, die auf ausländische Währung lauten, durch Kurssicherungsgeschäfte das Währungsrisiko beseitigt, so können diese Veranlagungen den auf Euro lautenden Veranlagungen zugeordnet werden.“
  * § 30 Abs 6: „Die Höchstsätze des Abs. 3 Z 1 dürfen während des ersten Jahres ab Bildung einer Veranlagungsgemeinschaft und nach Beginn der Abwicklung des der Veranlagungsgemeinschaft zugeordneten Vermögens vorübergehend überschritten werden.“
  * § 30 Abs 7 Satz 1: „In den Veranlagungsbestimmungen können die Grenzen des Abs. 3 Z 7 bis 7b jeweils um 50 vH erhöht werden.“
  * § 30 Abs 7 Satz 2: „Diesfalls ist zusätzlich zu dem Erfordernis gemäß § 20 Abs. 2 ein Betrag in Höhe von mindestens 0,1 vH der Gesamtsumme der Abfertigungsanwartschaften dieser Rücklage zuzuführen, bis 1,5 vH der Gesamtsumme der Abfertigungsanwartschaften erreicht sind.“
  * § 30 Abs 8 Satz 1: „In den Veranlagungsbestimmungen kann vorgesehen werden, dass die BV-Kasse bis zu 5 vH des der Veranlagungsgemeinschaft zugeordneten Vermögens in derivative Produkte gemäß § 73 InvFG 2011, die nicht zur Absicherung von Kursrisiken erworben wurden, veranlagen darf.“
  * § 30 Abs 8 Satz 2: „Diesfalls ist zusätzlich zu dem Erfordernis gemäß § 20 Abs. 2 ein Betrag in Höhe von mindestens 0,1 vH der Gesamtsumme der Abfertigungsanwartschaften dieser Rücklage zuzuführen, bis 1,5 vH der Gesamtsumme der Abfertigungsanwartschaften erreicht sind.“
  * § 30 Abs 8 Satz 3: „Die Berechnung des Gesamtrisikos im Zusammenhang mit der Veranlagung in derivative Produkte hat nach dem Commitment-Ansatz gemäß § 90 InvFG 2011 zu erfolgen.“
  * § 30 Abs 9: „Sofern die BV-Kasse die Wahlrechte gemäß Abs. 7 und 8 in Anspruch nimmt, ist die Rücklage gemäß § 20 Abs. 2 solange zu dotieren, bis 2 vH der Gesamtsumme der Abfertigungsanwartschaften erreicht sind.“
  * § 30 Abs 10: „Sofern die BV-Kasse die Wahlrechte gemäß Abs. 7 und 8 nicht mehr in Anspruch nimmt, kann die Rücklage gemäß § 20 Abs. 2 planmäßig aufgelöst werden, bis 1 vH der Gesamtsumme der Abfertigungsanwartschaften erreicht ist.“
* **§ 31 BMSVG:**
  * § 31 Abs 1 Satz 1: „Die der Veranlagungsgemeinschaft zugeordneten Vermögenswerte sind mit folgenden Werten anzusetzen:“
  * § 31 Abs 1 Z 1: „auf einen festen Geldbetrag lautende Forderungen dürfen, soweit in Z 3 nichts anderes bestimmt ist, höchstens zum Nennwert angesetzt werden;“
  * § 31 Abs 1 Z 2: „Aktiva in fremder Währung sind mit dem Devisen-Mittelkurs anzusetzen;“
  * § 31 Abs 1 Z 3 Satz 1: „Forderungswertpapiere und Beteiligungswertpapiere sind“
  * § 31 Abs 1 Z 3 lit a: „mit dem jeweiligen Börsenkurs oder dem jeweiligen Preis am anerkannten Wertpapiermarkt anzusetzen oder“
  * § 31 Abs 1 Z 3 lit b: „mit dem Marktwert zu bewerten; existiert für einen Vermögenswert kein liquider Markt, so kann als Marktwert jener rechnerische Wert herangezogen werden, der sich aus der Zugrundelegung von Marktbedingungen ergibt;“
  * § 31 Abs 1 Z 3a Satz 1: „Abweichend von Z 3 sind direkt oder über Spezialfonds gemäß § 163 InvFG 2011 oder vergleichbare ausländische Spezialfonds im Sinne des § 30 Abs. 2 Z 5a, bei denen die BV-Kasse einziger Anteilinhaber ist, veranlagte“
  * § 31 Abs 1 Z 3a lit a: „Schuldverschreibungen des Bundes, eines Bundeslandes oder eines anderen Staates, der Vertragspartei des Abkommens über den Europäischen Wirtschaftsraum ist (Vertragsstaat), eines Gliedstaates eines anderen Vertragsstaates oder eines sonstigen Vollmitgliedstaates der Organisation für wirtschaftliche Zusammenarbeit und Entwicklung (OECD) und Wertpapiere, für deren Rückzahlung und Verzinsung der Bund, ein Bundesland, ein anderer Vertragsstaat, ein Gliedstaat eines anderen Vertragsstaates oder ein sonstiger Vollmitgliedstaat der OECD haftet, und die Veranlagung gemäß Teil 3 Titel II Kapitel 2 der Verordnung (EU) Nr. 575/2013 mit einem Risikogewicht von höchstens 20 vH zu versehen wäre,“
  * § 31 Abs 1 Z 3a lit b: „Schuldverschreibungen von Kreditinstituten, die gemäß Teil 3 Titel II Kapitel 2 der Verordnung (EU) Nr. 575/2013 mit einem Risikogewicht von höchstens 20 vH zu versehen wären, und Wertpapiere, für deren Rückzahlung und Verzinsung ein Kreditinstitut, das gemäß Teil 3 Titel II Kapitel 2 der Verordnung (EU) Nr. 575/2013 mit einem Risikogewicht von höchstens 20 vH zu versehen wäre, haftet,“
  * § 31 Abs 1 Z 3a lit c: „investment grade corporate bonds,“
  * § 31 Abs 1 Z 3a Schlussteil Satz 1: „mit einer festen Laufzeit, wenn sie auf Grund einer gesonderten Widmung dazu bestimmt sind bis zur Endfälligkeit gehalten zu werden, mit ihren fortgeführten Anschaffungskosten oder ihrem fortgeführten Tageswert zum Zeitpunkt der Widmung unter Verwendung der Effektivzinsmethode zu bewerten, wenn dies in den Veranlagungsbestimmungen für zulässig erklärt wurde.“
  * § 31 Abs 1 Z 3a Schlussteil Satz 2: „Die Möglichkeit einer Fälligkeitsverschiebung nach § 22 Pfandbriefgesetz – PfandBG, BGBl. I Nr. 199/2021, steht dem Vorliegen einer festen Laufzeit nicht entgegen.“
  * § 31 Abs 1 Z 3a Schlussteil Satz 3: „Für die direkt oder indirekt über Spezialfonds gewidmeten Wertpapiere ist anhand eines vorsichtigen Liquiditätsplans die Fähigkeit als Daueranlage darzulegen; es dürfen aber höchstens 25 vH gemäß lit. c und insgesamt höchstens 60 vH des einer Veranlagungsgemeinschaft zugeordneten Vermögens gewidmet werden.“
  * § 31 Abs 1 Z 3a Schlussteil Satz 4: „Die Fondsbestimmungen von Spezialfonds haben Regelungen über die gesonderte Widmung von bestimmten Schuldverschreibungen und über den laufenden Ausweis eines weiteren Rechenwertes unter Berücksichtigung der besonderen Bewertung zu enthalten.“
  * § 31 Abs 1 Z 3a Schlussteil Satz 5: „Diese Fondsbestimmungen sind der FMA bei Widmung vorzulegen.“
  * § 31 Abs 1 Z 3a Schlussteil Satz 6: „Über ein von der BV-Kasse als Daueranlage gewidmetes Wertpapier darf vor Endfälligkeit nur bei Vorliegen besonderer Umstände und mit Bewilligung der FMA verfügt werden.“
  * § 31 Abs 1 Z 3a Schlussteil Satz 7: „Verliert ein corporate bond den Status investment grade, so ist seine Widmung als Daueranlage aufzuheben und gemäß Z 3 zu bewerten.“
  * § 31 Abs 1 Z 3a Schlussteil Satz 8: „Eine Veräußerung von über Spezialfonds gesondert gewidmeten Schuldverschreibungen ist nur bei Rückgabe von Anteilscheinen durch die BV-Kasse, die nur bei Vorliegen besonderer Umstände und mit Bewilligung der FMA erfolgen darf, zulässig.“
  * § 31 Abs 1 Z 3a Schlussteil Satz 9: „Die FMA hat in der Verordnung gemäß § 39 Abs. 3 den Ausweis der durch die HTM-Bewertung entstehenden stillen Lasten und stillen Reserven vorzuschreiben;“
  * § 31 Abs 1 Z 4: „Anteilscheine von Investmentfonds gemäß § 3 Abs. 2 Z 30 InvFG 2011 sind mit dem Rückgabepreis im Sinne des § 55 Abs. 2 InvFG 2011 oder vergleichbarer Regelungen in den OECD-Mitgliedstaaten anzusetzen;“
  * § 31 Abs 1 Z 4a: „Anteile an einem AIF sind mit dem Nettoinventarwert gemäß § 17 AIFMG oder gemäß einer anderen nationalen Vorschrift zur Umsetzung des Art. 19 der Richtlinie 2011/61/EU oder gemäß einer dem § 17 AIFMG gleichwertigen nationalen Vorschrift anzusetzen;“
  * § 31 Abs 1 Z 5: „Anteilscheine von Immobilienfonds gemäß § 1 Abs. 1 und Immobilienspezialfonds gemäß § 1 Abs. 3 ImmoInvFG sowie von Immobilienfonds, die von einer Kapitalanlagegesellschaft mit Sitz im EWR verwaltet werden, sind mit dem Rückgabepreis im Sinne des § 11 Abs. 1 ImmoInvFG anzusetzen.“
  * § 31 Abs 2 Satz 1: „Bei Ermittlung des Gesamtwertes der den Veranlagungsgemeinschaften zugeordneten Vermögenswerte zum Abschlussstichtag sind erkennbare Risiken und drohende Verluste, die in dem Geschäftsjahr oder in einem früheren Geschäftsjahr entstanden sind, zu berücksichtigen, selbst wenn diese Umstände erst zwischen dem Abschlussstichtag und dem Tag der Aufstellung des Jahresabschlusses bekannt geworden sind.“
  * § 31 Abs 2 Satz 2: „Notwendige Wertberichtigungen sind bei der Bewertung der einzelnen Vermögensgegenstände selbst zu berücksichtigen.“
* **§ 39 BMSVG:**
  * § 39 Abs 1: „Ergänzend zu den in § 74 BWG vorgesehenen Meldungen haben die BV-Kassen binnen vier Wochen nach Ablauf eines jeden Kalendervierteljahres der FMA und der Oesterreichischen Nationalbank Quartalsausweise, mit denen die Einhaltung der §§ 20, 30 und 31 Abs. 1 Z 3a nachgewiesen wird, entsprechend der in der Verordnung gemäß Abs. 3 vorgesehenen Gliederung zu übermitteln.“
  * § 39 Abs 2: „Die Oesterreichische Nationalbank hat auf Grund der Quartalsausweise zur Einhaltung der Bestimmungen des § 20 der FMA gutachtliche Äußerungen zu erstatten.“
  * § 39 Abs 3 Satz 1: „Die FMA hat die Gliederung der Quartalsausweise durch Verordnung festzusetzen; bei Erlassung dieser Verordnung hat sie auf das volkswirtschaftliche Interesse an einem funktionsfähigen MV-Kassenwesen Bedacht zu nehmen.“
  * § 39 Abs 3 Satz 2: „Sie ist ermächtigt, durch Verordnung auf die Übermittlung nach Abs. 1 an sie zu verzichten.“
  * § 39 Abs 3 Satz 3: „Verordnungen der FMA nach diesem Absatz erfordern die Zustimmung des Bundesministers für Finanzen.“
  * § 39 Abs 4 Satz 1: „Die Meldungen nach Abs. 1 sind in standardisierter Form mittels elektronischer Übermittlung oder elektronischer Datenträger zu erstatten.“
  * § 39 Abs 4 Satz 2: „Die Übermittlung muss bestimmten, von der FMA nach Anhörung der Oesterreichischen Nationalbank bekannt zu gebenden Mindestanforderungen entsprechen.“
  * § 39 Abs 5: „Vor Erlassung von Verordnungen gemäß Abs. 3 ist die Oesterreichische Nationalbank anzuhören.“
* **§ 40 BMSVG:**
  * § 40 Abs 1: „Das Geschäftsjahr der BV-Kasse und der Veranlagungsgemeinschaften ist das Kalenderjahr.“
  * § 40 Abs 2 Satz 1: „Neben der Bilanz und der Gewinn- und Verlustrechnung der BV-Kasse, in der die Vermögensgegenstände, Schulden, Erträge und Aufwendungen der Veranlagungsgemeinschaft in zusammengefasster Form enthalten sind, ist für jede Veranlagungsgemeinschaft ein Rechenschaftsbericht aufzustellen.“
  * § 40 Abs 2 Satz 2: „Der Rechenschaftsbericht ist vom Bankprüfer der BV-Kasse zu prüfen.“
  * § 40 Abs 3 Satz 1: „Die Bilanz sowie die Gewinn- und Verlustrechnung der BV-Kasse sind entsprechend der Gliederung der in der Anlage 1 enthaltenen Formblätter aufzustellen.“
  * § 40 Abs 3 Satz 2: „Der Rechenschaftsbericht jeder Veranlagungsgemeinschaft ist entsprechend der Gliederung der in der Anlage 2 enthaltenen Formblätter aufzustellen.“
  * § 40 Abs 3 Satz 3: „Die FMA kann durch Verordnung die Formblätter ändern, sofern geänderte Rechnungslegungsvorschriften dies erfordern.“
  * § 40 Abs 4 Satz 1: „Der Bankprüfer hat diejenigen Teile des Prüfungsberichtes über den Jahresabschluss, die sich auf die Posten Aktiva, Pos.“
  * § 40 Abs 4 Satz 2: „D. und Passiva, Pos.“
  * § 40 Abs 4 Satz 3: „F. der Anlage 1, Formblatt A, sowie auf Pos.“
  * § 40 Abs 4 Satz 4: „A. der Anlage 1, Formblatt B, beziehen, gesondert bei den jeweiligen Veranlagungsgemeinschaften zu erläutern.“
  * § 40 Abs 4 Satz 5: „Eine gesonderte Erläuterung der die Veranlagungsgemeinschaften betreffenden Posten hat im Prüfungsbericht über die Bilanz und die Gewinn- und Verlustrechnung zu unterbleiben.“
  * § 40 Abs 5 Satz 1: „Sind nach dem abschließenden Ergebnis der Prüfung des Rechenschaftsberichtes der Veranlagungsgemeinschaft keine Einwendungen zu erheben, so hat der Bankprüfer dies durch folgenden Vermerk zu bestätigen: … Die Buchführung und der Abschluss entsprechen nach meiner/unserer pflichtgemäßen Prüfung den gesetzlichen Vorschriften.“
  * § 40 Abs 5 Satz 2: „Der Rechenschaftsbericht vermittelt unter Beachtung der Grundsätze ordnungsgemäßer Buchführung ein möglichst getreues Bild der Lage der Veranlagungsgemeinschaft.“
  * § 40 Abs 6: „Die geprüften Rechenschaftsberichte der Veranlagungsgemeinschaften und der Prüfungsbericht über die Rechenschaftsberichte der Veranlagungsgemeinschaften sind längstens innerhalb von sechs Monaten nach Abschluss des Geschäftsjahres der FMA vorzulegen.“
  * § 40 Abs 7: „Die Rechenschaftsberichte der Veranlagungsgemeinschaften sind bis spätestens 30. Juni des Folgejahres den Mitgliedern des Aufsichtsrates der BV-Kasse zu übermitteln sowie auf der Website der BV-Kasse zu veröffentlichen.“
* **§ 42 BMSVG:**
  * § 42 Satz 1: „Der Bundesminister für Finanzen hat einen Staatskommissär und dessen Stellvertreter für eine Funktionsperiode von längstens fünf Jahren zu bestellen; die Wiederbestellung ist zulässig.“
  * § 42 Satz 2: „Der Staatskommissär und dessen Stellvertreter handeln als Organe der FMA und sind in dieser Funktion ausschließlich deren Weisungen unterworfen.“
  * § 42 Satz 3: „§ 76 Abs. 2 bis 9 BWG ist anzuwenden.“
* **§ 42a BMSVG:**
  * § 42a: „Der FMA stehen zur Durchsetzung der Einhaltung der Vorschriften der Verordnung (EU) 2015/2365 über die Transparenz von Wertpapierfinanzierungsgeschäften und der Weiterverwendung sowie zur Änderung der Verordnung (EU) Nr. 648/2012, ABl. Nr. L 337 vom 23.12.2015 S. 1, durch Betriebliche Vorsorgekassen die Aufsichtsbefugnisse und –mittel aus dem BWG zur Verfügung.“
* **§ 43 BMSVG:**
  * § 43 Abs 1 Satz 1: „Die FMA hat den BV-Kassen, ausgenommen bei Aufsichtsmaßnahmen nach § 70 Abs. 2 BWG oder bei Überschuldung der BV-Kasse, für folgende Beträge Zinsen vorzuschreiben:“
  * § 43 Abs 1 Z 1: „2 vH der Unterschreitung der erforderlichen Eigenmittel gemäß § 20, gerechnet pro Jahr, für 30 Tage;“
  * § 43 Abs 1 Z 2: „5 vH der Überschreitung einer Veranlagungsgrenze gemäß § 30, gerechnet pro Jahr, für 30 Tage.“
  * § 43 Abs 2: „Die nach Abs. 1 zu zahlenden Zinsen sind an den Bund abzuführen und dürfen nicht dem der Veranlagungsgemeinschaft zugeordneten Vermögen angelastet werden.“
  * § 43 Abs 3 Satz 1: „Die BV-Kassen haben der FMA“
  * § 43 Abs 3 Z 1: „Unterschreitungen der erforderlichen Eigenmittel gemäß § 20 sowie“
  * § 43 Abs 3 Z 2: „Überschreitungen einer Veranlagungsgrenze gemäß § 30“
  * § 43 Abs 3 Schlussteil: „unverzüglich bekannt zu geben.“
* **§ 44 BMSVG:**
  * § 44 Satz 1: „Wer als Verantwortlicher (§ 9 Verwaltungsstrafgesetz 1991 – VStG, BGBl. Nr. 52/1991) einer BV-Kasse“
  * § 44 Z 1: „seinen Meldepflichten gegenüber der FMA und der Oesterreichischen Nationalbank gemäß § 39 nicht nachkommt oder“
  * § 44 Z 2: „die in § 31 Abs. 1 Z 3a festgelegten Grenzen verletzt oder“
  * § 44 Z 3: „gegen die nachhaltigkeitsbezogenen Offenlegungspflichten gemäß § 22a verstößt oder“
  * § 44 Z 4: „gegen die Vorschriften zum Risikomanagement gemäß § 26a verstößt oder“
  * § 44 Z 5: „gegen die Veranlagungsvorschriften gemäß § 30 Abs. 2 verstößt,“
  * § 44 Schlussteil: „begeht eine Verwaltungsübertretung und ist von der FMA mit Geldstrafe bis zu 60 000 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Übergangsregeln und Ausblick

* § 73 Abs 39: § 29 Abs 2, § 30 Abs 1 bis 4 und 7 bis 10, § 31 Abs 1, § 40 Abs 7, § 44 u. a. in der
  Fassung BGBl. I Nr. 119/2024 ab 1. Oktober 2024. Die Grenzen, die Rücklage und die Strafdrohung
  rechnet das Modell nur für diesen Tag und später.
* § 73 Abs 38: § 30 Abs 3 Z 8 lit c und § 31 Abs 1 Z 3a ab 8. Juli 2022.
* § 73 Abs 43: Ab 1. Jänner 2028 (BGBl. I Nr. 88/2026) sind §§ 28 bis 31 und 39 bis 45a neu; §§ 26a,
  42a bis 45a treten außer Kraft bzw. sind neu gefasst. Funktionen mit Datum geben ab dann `none`.
  Funktionen ohne Datum beschreiben die am 27. Dezember 2026 geltende Fassung; für frühere Zeiten und
  ab 2028 sagen sie nichts.
* § 70 (Staffel für Altfälle) ist Paket 4.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. OGH (Justiz), Rechtssätze: `BMSVG §26a`, `§28` bis `§31`, `§39`,
`§40`, `§42` bis `§44` je 0 Treffer. VwGH: nicht zu diesen Paragraphen abgefragt. VfGH: Normsuche
`BMSVG` 0 Treffer. Die FMA-Bescheide und das BWG-Verfahren wurden nicht gesucht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 30 Abs 7 Satz 2 und Abs 8 Satz 2 lassen die zusätzliche Zuführung bis 1,5 vH laufen, Abs 9 verlangt
  bei Inanspruchnahme der Wahlrechte „gemäß Abs. 7 und 8“ die Dotierung bis 2 vH. Bei nur einem
  Wahlrecht ist offen, welches Ziel gilt (`zielRuecklageBp`).
* § 30 Abs 7 und 8 verlangen je „zusätzlich“ mindestens 0,1 vH. Ob bei beiden Wahlrechten beides
  anfällt, sagt der Text nicht ausdrücklich; das Modell addiert sie (`gesamtZufuehrungCent`).
* § 44 Z 5 nennt nur „§ 30 Abs. 2“. Die Höchstsätze stehen in Abs 3; ihre Überschreitung nennt § 44
  nicht. Sie löst Zinsen nach § 43 aus.
* § 39 Abs 3 nennt noch das „MV-Kassenwesen“, den Namen vor der Umbenennung in „BV-Kassen“.

## Befunde

* **Wer die Höchstsätze überschreitet, zahlt Zinsen, die Strafe des § 44 nennt ihn nicht
  (`bmsvg_abs3_nicht_in_44`).** Ob andere Strafnormen greifen, ist nicht geprüft.
* **Anlagen nur in den genannten Gegenständen (`bmsvg_nur_katalog`).**

**Annahmen:** Beträge in Cent, Sätze in Basispunkten (100 = 1 vH). Grenzen sind eingehalten, wenn
`Betrag · 10000 ≤ Satz · Bezugsgröße`. Meldefristen rücken am freien Tag (`inFrist`). Die Zinsen, „gerechnet pro Jahr, für 30 Tage“ (§ 43), werden mit 365 und mit 360 Tagen angegeben, weil das Gesetz die
Tagzählung nicht nennt.

## Nicht modelliert

* @nicht-modelliert p26a/abs1/satz1: Pflicht zu einem „wirksamen“, angemessenen Risikomanagement; unbestimmt.
* @nicht-modelliert p26a/abs1/satz2: Einordnung der Auslagerung als wesentliche bankbetriebliche Aufgabe (§ 25 BWG).
* @nicht-modelliert p26a/abs2/satz1: Pflicht, qualifizierte Personen einzusetzen; die Vermutung des Satzes 2 rechnet `eignungVermutet`.
* @nicht-modelliert p26a/abs3/satz1: Anzeige der Bestellung „unverzüglich“ mit Unterlagen, ohne Zahl.
* @nicht-modelliert p26a/abs4/satz2: Verweis auf § 70 Abs 4 Z 3 BWG.
* @nicht-modelliert p26a/abs5/satz1: Strategien und Meldeverfahren, unbestimmt.
* @nicht-modelliert p26a/abs5/satz2: Integration in die Organisation, unbestimmt.
* @nicht-modelliert p26a/abs6/satz1: Abdeckung der Risiken in angemessener Weise.
* @nicht-modelliert p26a/abs6/satz2: Berücksichtigung sonstiger Risiken und Dritter.
* @nicht-modelliert p26a/abs6/satz3: Einleitung der Liste „sofern erforderlich, insbesondere“.
* @nicht-modelliert p26a/abs6/z1: Risikoanalyse und -bewertung, ohne Schwelle.
* @nicht-modelliert p26a/abs6/z2: Risikosteuerung und -überwachung, ohne Schwelle.
* @nicht-modelliert p26a/abs6/z3: Aktiv-Passiv-Management, ohne Schwelle.
* @nicht-modelliert p26a/abs6/z4: Vermögen der Kasse und der Gemeinschaft, ohne Schwelle.
* @nicht-modelliert p26a/abs6/z5: Liquiditäts- und Konzentrationsrisiko, ohne Schwelle.
* @nicht-modelliert p26a/abs6/z6: Operative Risiken, ohne Schwelle.
* @nicht-modelliert p26a/abs6/z7: Risikominderung, ohne Schwelle.
* @nicht-modelliert p26a/abs6/z8: Risikoübernahme und Rückstellungen, ohne Schwelle.
* @nicht-modelliert p26a/abs6/z9: ESG-Risiken, ohne Schwelle.
* @nicht-modelliert p26a/abs7/satz1: Pflicht zu schriftlichen Leitlinien, ohne Frist.
* @nicht-modelliert p26a/abs7/satz3: Verordnungsermächtigung der FMA.
* @nicht-modelliert p26a/abs8: Berücksichtigung von Nachhaltigkeitsrisiken, unbestimmt.
* @nicht-modelliert p26a/abs9/satz1: Regelmäßiger Bericht an den Vorstand, ohne Takt.
* @nicht-modelliert p26a/abs9/satz2: Mitteilung der Feststellungen; die Entscheidung trifft der Vorstand.
* @nicht-modelliert p26a/abs10/s1/satz2: Verweis auf § 159 Abs 4 BörseG 2018.
* @nicht-modelliert p29/abs1/satz1: Pflicht zu Veranlagungsbestimmungen, die das Rechtsverhältnis regeln.
* @nicht-modelliert p28/abs1: Einrichtung einer Veranlagungsgemeinschaft, Pflicht ohne Voraussetzung.
* @nicht-modelliert p28/abs2/satz1: Verordnungsermächtigung der FMA.
* @nicht-modelliert p28/abs2/z2/satz1: Einleitung der Liste des möglichen Verordnungsinhalts.
* @nicht-modelliert p28/abs2/z2/lita: Mindestgröße nur durch Verordnung; keine Zahl im Gesetz.
* @nicht-modelliert p28/abs2/z2/litb: Auswahl einer Gemeinschaft nur durch Verordnung.
* @nicht-modelliert p28/abs2/z2/litc: Wechsel zwischen Gemeinschaften nur durch Verordnung.
* @nicht-modelliert p28/abs2/z2/s1: Schlussworte der Liste, keine Regel.
* @nicht-modelliert p28/abs2/s1: Zustimmung des Finanzministers zur Verordnung.
* @nicht-modelliert p28/abs3: Veranlagungsbestimmungen je Gemeinschaft; Inhalt in § 29.
* @nicht-modelliert p30/abs1: Gebot der Sicherheit, Rentabilität und Streuung, ohne Schwelle.
* @nicht-modelliert p30/abs2/z6/satz1: Bedingungen an Immobilienfonds (Fondsbestimmungen), Prüfung des
  einzelnen Fonds; `zulaessigeAnlage` nennt nur die Art.
* @nicht-modelliert p30/abs2/z6/s1: Schlussworte der Liste zu den Immobilienfonds.
* @nicht-modelliert p30/abs2/z6/lita: Anlagegegenstand des Immobilienfonds (Grundstücke in EWR und OECD), Fondsprüfung.
* @nicht-modelliert p30/abs2/z6/litb: Grundstücksgesellschaften nach § 23 ImmoInvFG.
* @nicht-modelliert p30/abs3/z4/litb: Aufteilung nach tatsächlicher Gestionierung (Durchschau), ohne Regel zur Rechnung.
* @nicht-modelliert p30/abs3/z8/lita/satz3: Zurechnung der Optionsscheine zum Aussteller.
* @nicht-modelliert p30/abs3/z8/litd/satz2: „Die Grenzen der lit. a bis c dürfen nicht kumuliert werden“: welche
  Grenze bei einem Wertpapier mehrerer Arten gilt, sagt der Satz nicht.
* @nicht-modelliert p30/abs3/z8/s1: Schlussteil ohne eigenen Inhalt.
* @nicht-modelliert p30/abs8/satz3: Berechnung des Gesamtrisikos nach dem Commitment-Ansatz.
* @nicht-modelliert p31/abs1/satz1: Einleitung der Bewertungsansätze.
* @nicht-modelliert p31/abs1/z2: Umrechnung mit dem Devisen-Mittelkurs; Kurs und Rundung nicht geregelt.
* @nicht-modelliert p31/abs1/z3/satz1: Einleitung der zwei Ansätze für Wertpapiere.
* @nicht-modelliert p31/abs1/z3/lita: Börsenkurs oder Marktpreis, Ansatz ohne eigene Zahl.
* @nicht-modelliert p31/abs1/z3/litb: Marktwert, ersatzweise rechnerischer Wert.
* @nicht-modelliert p31/abs1/z3a/s1/satz4: Inhalt der Fondsbestimmungen von Spezialfonds.
* @nicht-modelliert p31/abs1/z3a/s1/satz5: Vorlage der Fondsbestimmungen an die FMA.
* @nicht-modelliert p31/abs1/z3a/s1/satz9: Ausweis stiller Lasten durch Verordnung.
* @nicht-modelliert p31/abs1/z4: Rückgabepreis nach § 55 InvFG.
* @nicht-modelliert p31/abs1/z4a: Nettoinventarwert nach AIFMG.
* @nicht-modelliert p31/abs1/z5: Rückgabepreis nach § 11 ImmoInvFG.
* @nicht-modelliert p31/abs2/satz2: Ort der Wertberichtigung (beim einzelnen Gegenstand).
* @nicht-modelliert p39/abs2: Gutachten der Nationalbank zu den Ausweisen.
* @nicht-modelliert p39/abs3/satz1: Verordnung der FMA über die Gliederung.
* @nicht-modelliert p39/abs3/satz2: Ermächtigung zum Verzicht durch Verordnung.
* @nicht-modelliert p39/abs3/satz3: Zustimmung des Finanzministers.
* @nicht-modelliert p39/abs4/satz1: Elektronische, standardisierte Form.
* @nicht-modelliert p39/abs4/satz2: Mindestanforderungen der FMA.
* @nicht-modelliert p39/abs5: Anhörung der Nationalbank.
* @nicht-modelliert p40/abs2/satz1: Aufstellung des Rechenschaftsberichts neben dem Jahresabschluss.
* @nicht-modelliert p40/abs2/satz2: Prüfung durch den Bankprüfer.
* @nicht-modelliert p40/abs3/satz1: Gliederung der Bilanz nach Anlage 1 (Paket 4).
* @nicht-modelliert p40/abs3/satz2: Gliederung des Rechenschaftsberichts nach Anlage 2 (Paket 4).
* @nicht-modelliert p40/abs3/satz3: Änderung der Formblätter durch Verordnung.
* @nicht-modelliert p40/abs4/satz1: Gesonderte Erläuterung im Prüfungsbericht (Beginn des in Sätze zerteilten Satzes).
* @nicht-modelliert p40/abs4/satz2: Bruchstück desselben Satzes (Aktiva und Passiva der Formblätter).
* @nicht-modelliert p40/abs4/satz3: Bruchstück desselben Satzes (Formblatt A).
* @nicht-modelliert p40/abs4/satz4: Ende desselben Satzes (Formblatt B).
* @nicht-modelliert p40/abs4/satz5: Keine gesonderte Erläuterung im Prüfungsbericht zum Jahresabschluss.
* @nicht-modelliert p40/abs5/satz2: Wortlaut des Vermerks.
* @nicht-modelliert p42/t1/satz2: Staatskommissär als Organ der FMA.
* @nicht-modelliert p42/t1/satz3: Verweis auf § 76 Abs 2 bis 9 BWG.
* @nicht-modelliert p42a/t1: Aufsichtsbefugnisse zur Verordnung (EU) 2015/2365.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26a, 28 bis 31, 39, 40, 42, 42a, 43, 44 BMSVG | `bmsvg_nur_katalog`, `bmsvg_abs3_nicht_in_44`, `bmsvg_erhoehung_um_die_haelfte`

namespace AustrianLawLean.BMSVG.Veranlagung28

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.BMSVG.Vorsorgekasse18 (zufuehrungCent)

/-- Beginn der Fassung BGBl. I Nr. 119/2024 (§ 73 Abs 39). -/
def fassung2024 : Datum := ⟨2024, 10, 1⟩

/-- Beginn der Neufassung (§ 73 Abs 43). -/
def neufassungAb : Datum := ⟨2028, 1, 1⟩

/-- Ob die hier gerechnete Fassung am Tag `t` gilt. -/
def fassungGilt (t : Datum) : Bool := Datum.le fassung2024 t && t.lt neufassungAb

/-! ### Risikomanagement (§ 26a) -/

/-- § 26a Abs 2 Satz 2: Die Eignung ist anzunehmen, wenn alle drei Voraussetzungen vorliegen. Sonst
    sagt der Satz nichts (`offen`).
    @key p26a/abs2/satz2
    @key p26a/abs2/z1
    @key p26a/abs2/z2
    @key p26a/abs2/z3 -/
def eignungVermutet (keinAusschlussgrund geordneteVerhaeltnisse qualifikation : Bool) : Wertung :=
  if keinAusschlussgrund && geordneteVerhaeltnisse && qualifikation then .ja else .offen

/-- § 26a Abs 3 Satz 2: Bei Wiederbestellung können die Unterlagen nach Abs 2 Z 2 und 3 unterbleiben.
    @key p26a/abs3/satz2 -/
def unterlagenEntbehrlich (wiederbestellung : Bool) (ziffer : Nat) : Wertung :=
  if ziffer = 2 ∨ ziffer = 3 then (if wiederbestellung then .ja else .offen) else .offen

/-- § 26a Abs 4 Satz 1: Die neue Person ist binnen zwei Monaten ab dem Auftrag zu bestellen.
    @key p26a/abs4/satz1 -/
def ersatzRechtzeitig (k : Fristkalender) (auftrag bestellt : Datum) : Wertung :=
  inFrist k (auftrag.plusMonate 2) bestellt

/-- § 26a Abs 7 Satz 2: Leitlinien bei wesentlichen Änderungen anpassen und mindestens alle drei
    Jahre prüfen.
    @key p26a/abs7/satz2 -/
def leitlinienAktuell (letztePruefung heute : Datum) (wesentlicheAenderungOhneAnpassung : Bool) : Bool :=
  !wesentlicheAenderungOhneAnpassung && Datum.le heute (letztePruefung.plusMonate 36)

/-- § 26a Abs 10: Bericht an Vorstand, Aufsichtsratsvorsitz und FMA, wenn keine geeigneten Maßnahmen
    binnen angemessener Frist folgen und entweder ein erhebliches Risiko eines Verstoßes mit möglichen
    wesentlichen Auswirkungen besteht oder nach Ansicht des Risikomanagements schon verstoßen wird.
    @key p26a/abs10/satz1
    @key p26a/abs10/z1
    @key p26a/abs10/z2
    @key p26a/abs10/z3
    @key p26a/abs10/s1/satz1 -/
def berichtsPflicht (keineKorrektur erheblichesRisiko wesentlicheAuswirkung verstossNachAnsicht : Bool) : Bool :=
  keineKorrektur && ((erheblichesRisiko && wesentlicheAuswirkung) || verstossNachAnsicht)

/-! ### Veranlagungsgemeinschaft und Veranlagungsbestimmungen (§§ 28, 29) -/

/-- § 28 Abs 2 Z 1: Lässt die Verordnung der FMA mehrere Gemeinschaften zu, dann zwischen zwei und
    vier.
    @key p28/abs2/z1 -/
def verordnungsZahlZulaessig (zahl : Nat) : Bool := decide (2 ≤ zahl ∧ zahl ≤ 4)

/-- § 29 Abs 1 Satz 2 und 3: Änderungen brauchen Aufsichtsrat, Depotbank und Bewilligung der FMA.
    Fehlt eine der drei Stufen, `nein`; liegen alle vor, `offen` (der Absatz verlangt sie, sagt aber
    nicht, dass die Bestimmungen damit wirksam sind).
    @key p29/abs1/satz2
    @key p29/abs1/satz3 -/
def bestimmungenWirksam (aufsichtsrat depotbank fma : Bool) : Wertung :=
  if aufsichtsrat && depotbank && fma then .offen else .nein

/-- § 29 Abs 1 Satz 4: Die FMA hat zu bewilligen, wenn die Interessen nicht verletzt sind.
    @key p29/abs1/satz4 -/
def bewilligungPflicht (widersprichtInteressen : Bool) : Wertung :=
  if widersprichtInteressen then .offen else .ja

/-- Die Angaben, die die Veranlagungsbestimmungen nach § 29 Abs 2 enthalten müssen. -/
inductive Angabe where
  | auswahlgrundsaetze
  | nachhaltigkeitskriterien
  | hoechstanteilBankguthaben
  | mindestanteilBankguthaben
  | verguetungDepotbank
  | verwaltungskosten
  deriving DecidableEq, Repr

/-- § 29 Abs 2: die Liste. Z 1a betrifft eine „allfällige“ Auswahl.
    @key p29/abs2/satz1
    @key p29/abs2/z1
    @key p29/abs2/z1a
    @key p29/abs2/z2
    @key p29/abs2/z3
    @key p29/abs2/z4
    @key p29/abs2/z5 -/
def fehlendeAngaben (waehltNachhaltig : Bool) (vorhanden : List Angabe) : List Angabe :=
  (([.auswahlgrundsaetze] ++ (if waehltNachhaltig then [.nachhaltigkeitskriterien] else []) ++
    [.hoechstanteilBankguthaben, .mindestanteilBankguthaben, .verguetungDepotbank, .verwaltungskosten] :
      List Angabe).filter (fun a => !vorhanden.contains a))

/-- § 29 Abs 3: Bedingungen für eine genauere Zuweisung gehören in die Bestimmungen.
    @key p29/abs3 -/
def zuweisungsbedingungenAufzunehmen (festgelegt : Bool) : Wertung := if festgelegt then .ja else .offen

/-! ### Zulässige Veranlagungen und Grenzen (§ 30) -/

/-- Die Anlagearten des § 30 Abs 2. -/
inductive Anlage where
  | z1 | z2 | z2a | z3 | z4 | z5 | z5a | z6 | z7 | z8 | sonstiges
  deriving DecidableEq, Repr

/-- § 30 Abs 2: Nur die genannten Gegenstände. Z 6 sind Immobilienfonds; die Bedingungen an ihre
    Fondsbestimmungen prüft die Funktion nicht (`true` heißt: die Art steht in der Liste).
    @key p30/abs2/satz1
    @key p30/abs2/z1
    @key p30/abs2/z2
    @key p30/abs2/z2a
    @key p30/abs2/z4
    @key p30/abs2/z5
    @key p30/abs2/z5a
    @key p30/abs2/z7
    @key p30/abs2/z8 -/
def zulaessigeAnlage (a : Anlage) : Bool := a != .sonstiges

/-- § 30 Abs 2 Z 3: Forderungswertpapiere, bei denen der Tilgungsbetrag nicht um mehr als 2 vH unter
    dem Ausgabekurs liegt.
    @key p30/abs2/z3 -/
def istZ3 (ausgabekursCent tilgungCent : Nat) : Bool := decide (ausgabekursCent * 98 ≤ tilgungCent * 100)

/-- Die Höchstsätze des § 30 Abs 3 und 8, die sich auf einen Anteil beziehen. -/
inductive Grenze where
  | guthabenJeInstitutsgruppe
  | darlehenKreditinstituteGesamt
  | darlehenJeAussteller
  | nichtNotiert
  | fondsDerivate
  | fondsOga
  | fondsZ3
  | sonstigeWertpapiere
  | fremdwaehrung
  | fremdwaehrungSonstigeWertpapiere
  | aifZ7
  | aifZ8
  | aifZusammen
  | oeffentlicheEmittenten
  | stammaktienDesGrundkapitals
  | aktienDesGrundkapitals
  | schuldverschreibungenDerEmission
  | immobilienfonds
  | derivate
  deriving DecidableEq, Repr

/-- § 30 Abs 3: Höchstsatz in Basispunkten der Bezugsgröße (Vermögen der Gemeinschaft, bei lit e
    Grundkapital oder Emissionsvolumen).
    @key p30/abs3/satz1
    @key p30/abs3/z1
    @key p30/abs3/z1a/satz1
    @key p30/abs3/z1a/lita
    @key p30/abs3/z1a/litb
    @key p30/abs3/z1a/s1
    @key p30/abs3/z3
    @key p30/abs3/z4/satz1
    @key p30/abs3/z4/litc
    @key p30/abs3/z4/litd
    @key p30/abs3/z4/lite
    @key p30/abs3/z5
    @key p30/abs3/z6
    @key p30/abs3/z7
    @key p30/abs3/z7a
    @key p30/abs3/z7b
    @key p30/abs3/z8/satz1
    @key p30/abs3/z8/litb
    @key p30/abs3/z8/lite
    @key p30/abs3/z9 -/
def grundSatzBp : Grenze → Nat
  | .guthabenJeInstitutsgruppe => 2500
  | .darlehenKreditinstituteGesamt => 1000
  | .darlehenJeAussteller => 200
  | .nichtNotiert => 1000
  | .fondsDerivate => 500
  | .fondsOga => 3000
  | .fondsZ3 => 500
  | .sonstigeWertpapiere => 4000
  | .fremdwaehrung => 5000
  | .fremdwaehrungSonstigeWertpapiere => 2500
  | .aifZ7 => 500
  | .aifZ8 => 100
  | .aifZusammen => 500
  | .oeffentlicheEmittenten => 3500
  | .stammaktienDesGrundkapitals => 750
  | .aktienDesGrundkapitals => 1000
  | .schuldverschreibungenDerEmission => 1000
  | .immobilienfonds => 1000
  | .derivate => 500

/-- Welche Grenzen § 30 Abs 7 erhöhen lässt (Abs 3 Z 7 bis 7b). -/
def erhoehbar : Grenze → Bool
  | .aifZ7 | .aifZ8 | .aifZusammen => true
  | _ => false

/-- § 30 Abs 7 Satz 1 und Abs 8 Satz 1: Satz am Tag `t`, mit den Wahlrechten aus den
    Veranlagungsbestimmungen. Derivate ohne Absicherungszweck gibt es nur mit dem Wahlrecht des Abs 8.
    Außerhalb der Fassung: `none`.
    @key p30/abs7/satz1
    @key p30/abs8/satz1 -/
def satzBp (t : Datum) (g : Grenze) (erhoeht derivateVorgesehen : Bool) : Option Nat :=
  if !fassungGilt t then none
  else if g = .derivate then some (if derivateVorgesehen then grundSatzBp g else 0)
  else some (if erhoeht && erhoehbar g then grundSatzBp g * 3 / 2 else grundSatzBp g)

/-- Ob ein Betrag innerhalb eines Satzes der Bezugsgröße bleibt. -/
def innerhalb (bp betragCent bezugCent : Nat) : Bool := decide (betragCent * 10000 ≤ bp * bezugCent)

/-- Ob die Grenze eingehalten ist. -/
def grenzeEingehalten (t : Datum) (g : Grenze) (erhoeht derivateVorgesehen : Bool)
    (betragCent bezugCent : Nat) : Option Bool :=
  (satzBp t g erhoeht derivateVorgesehen).map fun bp => innerhalb bp betragCent bezugCent

/-- Streuung über Aussteller: je Aussteller höchstens `einzelBp`, und die Beträge über 5 vH zusammen
    höchstens `summeBp`. -/
def streuung (einzelBp summeBp : Nat) (jeAussteller : List Nat) (vermoegenCent : Nat) : Bool :=
  jeAussteller.all (fun p => innerhalb einzelBp p vermoegenCent) &&
    innerhalb summeBp (jeAussteller.filter (fun p => !innerhalb 500 p vermoegenCent)).sum vermoegenCent

/-- § 30 Abs 3 Z 8 lit a Satz 1 und lit d Satz 1: 10 vH je Aussteller, die Aussteller über 5 vH
    zusammen höchstens 40 vH; Wertpapiere nach lit b und c bleiben bei den 40 vH außer Betracht.
    Die Liste enthält die übrigen Aussteller.
    @key p30/abs3/z8/lita/satz1
    @key p30/abs3/z8/litd/satz1 -/
def streuungWertpapiere (jeAussteller : List Nat) (vermoegenCent : Nat) : Bool :=
  streuung 1000 4000 jeAussteller vermoegenCent

/-- § 30 Abs 3 Z 8 lit c: gedeckte Schuldverschreibungen bis 25 vH, die Emittenten über 5 vH zusammen
    höchstens 80 vH.
    @key p30/abs3/z8/litc/satz1
    @key p30/abs3/z8/litc/satz2 -/
def streuungGedeckte (jeEmittent : List Nat) (vermoegenCent : Nat) : Bool :=
  streuung 2500 8000 jeEmittent vermoegenCent

/-- § 30 Abs 3 Z 8 lit a Satz 2: Bei mehr als 50 vH Beteiligung gelten zwei Aussteller als einer.
    @key p30/abs3/z8/lita/satz2 -/
def gleicherAussteller (beteiligungBp : Nat) : Bool := decide (5000 < beteiligungBp)

/-- § 30 Abs 3 Z 8 lit a Satz 4: Wertpapiere eines EWR-Mitgliedstaates müssen nicht mit Wertpapieren
    von Emittenten zusammengerechnet werden, an deren Kapital der Staat mit mehr als 50 vH beteiligt
    ist (`nein`: keine Pflicht). Bei geringerer Beteiligung sagt der Satz nichts (`offen`).
    @key p30/abs3/z8/lita/satz4 -/
def staatUndBeteiligterZusammenzurechnen (staatsanteilBp : Nat) : Wertung :=
  if 5000 < staatsanteilBp then .nein else .offen

/-- Wo ein Wertpapier gehandelt wird. -/
inductive Markt where
  | geregeltEwr
  | andererEwr
  | drittland (inBestimmungenVorgesehen hochrisiko : Bool)
  | keiner
  deriving DecidableEq, Repr

/-- § 30 Abs 3 Z 2: Wertpapiere nach Abs 2 Z 3 und 4 müssen an einem der genannten Märkte gehandelt
    werden; staatliche Wertpapiere sind ausgenommen. Im ersten Jahr genügt die Verpflichtung in den
    Ausgabebedingungen, die Zulassung zu beantragen.
    @key p30/abs3/z2/satz1
    @key p30/abs3/z2/lita
    @key p30/abs3/z2/litb
    @key p30/abs3/z2/litc
    @key p30/abs3/z2/s1 -/
def marktErfuellt (staatlich : Bool) (m : Markt) (imErstenJahr zulassungsantragZugesagt : Bool) : Bool :=
  staatlich ||
  (match m with
    | .geregeltEwr | .andererEwr => true
    | .drittland vorgesehen hochrisiko => vorgesehen && !hochrisiko
    | .keiner => false) ||
  (imErstenJahr && zulassungsantragZugesagt)

/-- § 30 Abs 3 Z 4 lit a: Verwaltungsgesellschaft mit Sitz in EWR oder OECD.
    @key p30/abs3/z4/lita -/
def fondsSitzZulaessig (ewr oecd : Bool) : Bool := ewr || oecd

/-- § 30 Abs 4: Rückveranlagung beim beitragszahlenden Arbeitgeber nur über Fonds (Z 5, 5a), außer bei
    Bund und Ländern, EWR-Bankguthaben und beaufsichtigten Schuldverschreibungen.
    @key p30/abs4 -/
def rueckveranlagungZulaessig (ausgenommenerWert : Bool) (a : Anlage) : Bool :=
  ausgenommenerWert || a == .z5 || a == .z5a

/-- § 30 Abs 5: Kursgesicherte Wertpapiere nach Z 3 und 4 „können“ den Euro-Veranlagungen zugeordnet
    werden. `true`: Der Absatz gibt die Möglichkeit; `false`: er gibt sie nicht (über andere Arten, etwa
    Guthaben in Euro, sagt er nichts).
    @key p30/abs5 -/
def zuordnungNachAbs5Moeglich (a : Anlage) (waehrungsrisikoBeseitigt : Bool) : Bool :=
  (a == .z3 || a == .z4) && waehrungsrisikoBeseitigt

/-- § 30 Abs 6: Nur die Höchstsätze des Abs 3 Z 1 dürfen vorübergehend überschritten werden, im ersten
    Jahr ab Bildung oder nach Beginn der Abwicklung; „vorübergehend“ ist unbestimmt.
    @key p30/abs6 -/
def ueberschreitungZulaessig (g : Grenze) (bildung heute : Datum) (abwicklungBegonnen : Bool) : Wertung :=
  if g = .guthabenJeInstitutsgruppe then
    if Datum.le heute (bildung.plusMonate 12) || abwicklungBegonnen then .offen else .nein
  else .nein

/-- § 30 Abs 7 Satz 2 und Abs 8 Satz 2: Zusätzliche Zuführung zur Rücklage des § 20 Abs 2 von
    mindestens 0,1 vH der Anwartschaften, bis 1,5 vH erreicht sind (je Wahlrecht gerechnet).
    @key p30/abs7/satz2
    @key p30/abs8/satz2 -/
def zusatzZufuehrungCent (summeAnwartschaften vorhandenCent : Nat) : Nat :=
  min ((summeAnwartschaften + 999) / 1000) ((summeAnwartschaften * 150 + 9999) / 10000 - vorhandenCent)

/-- § 30 Abs 9: Ziel der Rücklage in Basispunkten: ohne Wahlrecht 1 vH (§ 20 Abs 2), mit beiden 2 vH,
    mit nur einem offen (`none`).
    @key p30/abs9 -/
def zielRuecklageBp (erhoeht derivateVorgesehen : Bool) : Option Nat :=
  match erhoeht, derivateVorgesehen with
  | false, false => some 100
  | true, true => some 200
  | _, _ => none

/-- § 20 Abs 2 bis zum Ziel `zielBp`: mindestens 0,1 vH, höchstens was zum Ziel fehlt (auf Cent
    aufgerundet). Bei 1 vH ist es `Vorsorgekasse18.zufuehrungCent`. -/
def zufuehrungBisCent (zielBp summeAnwartschaften vorhandenCent : Nat) : Nat :=
  min ((summeAnwartschaften + 999) / 1000) ((summeAnwartschaften * zielBp + 9999) / 10000 - vorhandenCent)

/-- § 30 Abs 7 bis 9 mit § 20 Abs 2: Zuführung eines Jahres. Die Pflichtzuführung läuft bis zum Ziel
    des Abs 9 (1 vH oder 2 vH), dazu je Wahlrecht die zusätzliche nach Abs 7 Satz 2 bzw. Abs 8 Satz 2
    (bis 1,5 vH; Lesart: beide Wahlrechte lösen sie nacheinander aus). `none`: nur ein Wahlrecht,
    welches Ziel dann gilt, ist offen. -/
def gesamtZufuehrungCent (summeAnwartschaften vorhandenCent : Nat) (erhoeht derivateVorgesehen : Bool) :
    Option Nat :=
  (zielRuecklageBp erhoeht derivateVorgesehen).map fun ziel =>
    let pflicht := zufuehrungBisCent ziel summeAnwartschaften vorhandenCent
    let zusatz1 := if erhoeht then zusatzZufuehrungCent summeAnwartschaften (vorhandenCent + pflicht) else 0
    let zusatz2 := if derivateVorgesehen then
      zusatzZufuehrungCent summeAnwartschaften (vorhandenCent + pflicht + zusatz1) else 0
    pflicht + zusatz1 + zusatz2

/-- § 30 Abs 10: Sind die Wahlrechte nicht mehr in Anspruch genommen, darf die Rücklage planmäßig bis
    1 vH aufgelöst werden. Sonst sagt der Absatz nichts (`none`).
    @key p30/abs10 -/
def aufloesbarCent (wahlrechteNichtMehrGenutzt : Bool) (summeAnwartschaften vorhandenCent : Nat) :
    Option Nat :=
  if wahlrechteNichtMehrGenutzt then some (vorhandenCent - (summeAnwartschaften + 99) / 100) else none

/-! ### Bewertung (§ 31) -/

/-- § 31 Abs 1 Z 1: Geldforderungen höchstens zum Nennwert, „soweit in Z 3 nichts anderes bestimmt
    ist“.
    @key p31/abs1/z1 -/
def forderungsAnsatzCent (bewertungCent nennwertCent : Nat) : Nat := min bewertungCent nennwertCent

/-- Die Arten des § 31 Abs 1 Z 3a. -/
inductive Htm where
  | staatlich
  | bankschuldverschreibung
  | unternehmensanleihe
  deriving DecidableEq, Repr

/-- Wie die BV-Kasse das Papier hält (§ 31 Abs 1 Z 3a Einleitung). -/
inductive Weg31 where
  | direkt
  | spezialfonds (kasseEinzigerAnteilinhaber : Bool)
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Laufzeit: fest, fest mit möglicher Fälligkeitsverschiebung nach § 22 PfandBG, oder keine. -/
inductive Laufzeit where
  | fest
  | festMitVerschiebungPfandbg
  | ohne
  deriving DecidableEq, Repr

/-- § 31 Abs 1 Z 3a: Die verschiebbare Fälligkeit schadet der festen Laufzeit nicht; ohne feste
    Laufzeit hilft sie nicht. -/
def festeLaufzeit : Laufzeit → Bool
  | .fest | .festMitVerschiebungPfandbg => true
  | .ohne => false

/-- Was für die Bewertung bis zur Endfälligkeit vorliegen muss. `risikogewichtProzent` (nach der
    Verordnung (EU) Nr. 575/2013) zählt nur bei den Arten lit a und b, `investmentGrade` nur bei lit c. -/
structure HtmFall where
  art : Htm
  weg : Weg31
  risikogewichtProzent : Nat
  laufzeit : Laufzeit
  gewidmet : Bool
  bestimmungenErlauben : Bool
  investmentGrade : Bool
  liquiditaetsplanDargelegt : Bool
  deriving DecidableEq, Repr

/-- § 31 Abs 1 Z 3a: Bewertung bis zur Endfälligkeit nur bei direkter Veranlagung oder über einen
    Spezialfonds mit der BV-Kasse als einzigem Anteilinhaber, Risikogewicht höchstens 20 vH (lit a, b),
    investment grade (lit c), fester Laufzeit, gesonderter Widmung, Zulassung in den
    Veranlagungsbestimmungen und dargelegtem Liquiditätsplan.
    @key p31/abs1/z3a/satz1
    @key p31/abs1/z3a/lita
    @key p31/abs1/z3a/litb
    @key p31/abs1/z3a/litc
    @key p31/abs1/z3a/s1/satz1
    @key p31/abs1/z3a/s1/satz2
    @key p31/abs1/z3a/s1/satz3 -/
def htmZulaessig (f : HtmFall) : Bool :=
  (match f.weg with
    | .direkt => true
    | .spezialfonds allein => allein
    | .sonstiger => false) &&
  (match f.art with
    | .unternehmensanleihe => f.investmentGrade
    | .staatlich | .bankschuldverschreibung => decide (f.risikogewichtProzent ≤ 20)) &&
  festeLaufzeit f.laufzeit && f.gewidmet && f.bestimmungenErlauben && f.liquiditaetsplanDargelegt

/-- § 31 Abs 1 Z 3a Schlussteil Satz 3: höchstens 25 vH Unternehmensanleihen und 60 vH insgesamt
    widmen. `none` außerhalb der Fassung.
    @key p31/abs1/z3a/s1/satz3 -/
def widmungImRahmen (t : Datum) (anleihenCent gesamtCent vermoegenCent : Nat) : Option Bool :=
  if fassungGilt t then some (innerhalb 2500 anleihenCent vermoegenCent && innerhalb 6000 gesamtCent vermoegenCent)
  else none

/-- § 31 Abs 1 Z 3a Schlussteil Satz 6 und 8: Verfügung oder Anteilsrückgabe vor Endfälligkeit nur bei
    besonderen Umständen und mit Bewilligung der FMA: sonst `nein`, mit beidem `offen` (notwendige
    Bedingungen, „nur“).
    @key p31/abs1/z3a/s1/satz6
    @key p31/abs1/z3a/s1/satz8 -/
def vorzeitigVerfuegen (besondereUmstaende fmaBewilligt : Bool) : Wertung :=
  if besondereUmstaende && fmaBewilligt then .offen else .nein

/-- § 31 Abs 1 Z 3a Schlussteil Satz 7: Verliert eine Unternehmensanleihe den Status, endet die
    Widmung.
    @key p31/abs1/z3a/s1/satz7 -/
def widmungAufzuheben (art : Htm) (investmentGrade : Bool) : Bool :=
  art == .unternehmensanleihe && !investmentGrade

/-- § 31 Abs 2 Satz 1: Risiken, die bis zum Abschlussstichtag entstanden sind, sind auch zu
    berücksichtigen, wenn sie erst bis zur Aufstellung bekannt werden.
    @key p31/abs2/satz1 -/
def risikoZuBeruecksichtigen (entstanden stichtag bekannt aufstellung : Datum) : Wertung :=
  if stichtag.lt entstanden then .nein
  else if Datum.le bekannt aufstellung then .ja else .offen

/-! ### Meldungen, Rechnungslegung, Aufsicht (§§ 39, 40, 42) -/

/-- § 39 Abs 1: Quartalsausweise binnen vier Wochen nach Quartalsende.
    @key p39/abs1 -/
def quartalsausweisRechtzeitig (k : Fristkalender) (quartalsende abgegeben : Datum) : Wertung :=
  inFrist k (quartalsende.plusTage 28) abgegeben

/-- § 40 Abs 1: Das Geschäftsjahr ist das Kalenderjahr; der Abschlussstichtag der 31. Dezember.
    @key p40/abs1 -/
def abschlussstichtag (geschaeftsjahr : Nat) : Datum := ⟨geschaeftsjahr, 12, 31⟩

/-- Bis zum 30. Juni des Folgejahres (sechs Monate nach Abschluss). -/
def bisJahresmitte (k : Fristkalender) (geschaeftsjahr : Nat) (tag : Datum) : Wertung :=
  inFrist k ⟨geschaeftsjahr + 1, 6, 30⟩ tag

/-- § 40 Abs 6: Vorlage an die FMA binnen sechs Monaten.
    @key p40/abs6 -/
def vorlageFmaRechtzeitig (k : Fristkalender) (geschaeftsjahr : Nat) (vorgelegt : Datum) : Wertung :=
  bisJahresmitte k geschaeftsjahr vorgelegt

/-- § 40 Abs 7: Übermittlung an den Aufsichtsrat und Veröffentlichung bis 30. Juni.
    @key p40/abs7 -/
def veroeffentlichungRechtzeitig (k : Fristkalender) (geschaeftsjahr : Nat) (aufsichtsrat website : Datum) :
    Wertung :=
  (bisJahresmitte k geschaeftsjahr aufsichtsrat).und (bisJahresmitte k geschaeftsjahr website)

/-- § 40 Abs 5 Satz 1: Ohne Einwendungen ist der Vermerk zu erteilen.
    @key p40/abs5/satz1 -/
def vermerkPflicht (einwendungen : Bool) : Wertung := if einwendungen then .offen else .ja

/-- § 42 Satz 1: Funktionsperiode längstens fünf Jahre, Wiederbestellung zulässig.
    @key p42/t1/satz1 -/
def funktionsperiodeZulaessig (jahre : Nat) : Bool := decide (1 ≤ jahre ∧ jahre ≤ 5)

/-! ### Zinsen und Strafe (§§ 43, 44) -/

/-- Die zwei Anlässe des § 43. -/
inductive Zinsanlass where
  | eigenmittelUnterschritten
  | grenzeUeberschritten
  deriving DecidableEq, Repr

/-- § 43 Abs 1: Zinsen für 30 Tage auf den Betrag der Abweichung: 2 vH bzw. 5 vH pro Jahr, nach 365
    und nach 360 Tagen. Keine Zinsen bei Maßnahmen nach § 70 Abs 2 BWG oder Überschuldung. `none`
    außerhalb der Fassung oder wenn keine Zinsen vorzuschreiben sind.
    @key p43/abs1/satz1
    @key p43/abs1/z1
    @key p43/abs1/z2 -/
def zinsenCent (t : Datum) (a : Zinsanlass) (abweichungCent : Nat) (aufsichtsmassnahme ueberschuldet : Bool) :
    Option (Nat × Nat) :=
  if !fassungGilt t || aufsichtsmassnahme || ueberschuldet then none
  else
    let bp := match a with
      | .eigenmittelUnterschritten => 200
      | .grenzeUeberschritten => 500
    some (abweichungCent * bp * 30 / (10000 * 365), abweichungCent * bp * 30 / (10000 * 360))

/-- § 43 Abs 2: Die Zinsen gehen an den Bund und dürfen nicht das Veranlagungsvermögen belasten.
    @key p43/abs2 -/
def zinsenTraegtVermoegenZulaessig (ausVeranlagungsvermoegen : Bool) : Wertung :=
  if ausVeranlagungsvermoegen then .nein else .offen

/-- § 43 Abs 3: Beide Abweichungen sind unverzüglich bekannt zu geben.
    @key p43/abs3/satz1
    @key p43/abs3/z1
    @key p43/abs3/z2
    @key p43/abs3/s1 -/
def meldepflichtig (eigenmittelUnterschritten grenzeUeberschritten : Bool) : Bool :=
  eigenmittelUnterschritten || grenzeUeberschritten

/-- Was die Kasse verletzt. -/
inductive Verstoss where
  | meldepflicht39
  | htmGrenzen31
  | offenlegung22a
  | risikomanagement26a
  | veranlagungsarten30abs2
  | grenzen30abs3
  deriving DecidableEq, Repr

/-- Folge nach § 44. -/
inductive Folge where
  | strafbar (hoechstensCent : Nat)
  | nichtGenannt
  | nichtVerantwortlich
  deriving DecidableEq, Repr

/-- § 44: Geldstrafe bis 60 000 Euro für den Verantwortlichen bei den in Z 1 bis 5 genannten Verstößen;
    die Grenzen des § 30 Abs 3 sind nicht genannt (nur § 30 Abs 2). `none` außerhalb der Fassung.
    @key p44/t1/satz1
    @key p44/z1
    @key p44/z2
    @key p44/z3
    @key p44/z4
    @key p44/z5
    @key p44/s1 -/
def strafdrohung (tatzeit : Datum) (verantwortlich : Bool) (v : Verstoss) : Option Folge :=
  if !fassungGilt tatzeit then none
  else if !verantwortlich then some .nichtVerantwortlich
  else match v with
    | .grenzen30abs3 => some .nichtGenannt
    | _ => some (.strafbar 6000000)

/-! ## Sätze und Beispiele -/

/-- Zugelassen sind nur die genannten Gegenstände. -/
theorem bmsvg_nur_katalog (a : Anlage) : zulaessigeAnlage a = false ↔ a = .sonstiges := by
  cases a <;> decide

/-- Die Grenzen des § 30 Abs 3 nennt § 44 nicht, sie lösen aber Zinsen aus. -/
theorem bmsvg_abs3_nicht_in_44 :
    strafdrohung ⟨2026, 1, 1⟩ true .grenzen30abs3 = some .nichtGenannt ∧
    zinsenCent ⟨2026, 1, 1⟩ .grenzeUeberschritten 100000000 false false = some (410958, 416666) := by
  decide

/-- Die Erhöhung trifft nur die AIF-Grenzen: aus 5 vH werden 7,5 vH. -/
theorem bmsvg_erhoehung_um_die_haelfte :
    satzBp ⟨2026, 1, 1⟩ .aifZ7 true false = some 750 ∧ satzBp ⟨2026, 1, 1⟩ .aifZ8 true false = some 150 ∧
    satzBp ⟨2026, 1, 1⟩ .aifZusammen true false = some 750 ∧
    satzBp ⟨2026, 1, 1⟩ .aifZ7 false false = some 500 ∧
    satzBp ⟨2026, 1, 1⟩ .sonstigeWertpapiere true false = some 4000 := by decide

example :
    fassungGilt ⟨2024, 9, 30⟩ = false ∧ fassungGilt ⟨2024, 10, 1⟩ = true ∧
    fassungGilt ⟨2027, 12, 31⟩ = true ∧ fassungGilt ⟨2028, 1, 1⟩ = false ∧
    eignungVermutet true true true = .ja ∧ eignungVermutet false true true = .offen ∧
    eignungVermutet true false true = .offen ∧ eignungVermutet true true false = .offen ∧
    unterlagenEntbehrlich true 2 = .ja ∧ unterlagenEntbehrlich true 3 = .ja ∧
    unterlagenEntbehrlich true 1 = .offen ∧ unterlagenEntbehrlich false 2 = .offen := by decide

example :
    ersatzRechtzeitig argKalender ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = .ja ∧
    ersatzRechtzeitig argKalender ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = .nein ∧
    leitlinienAktuell ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ false = true ∧
    leitlinienAktuell ⟨2026, 1, 1⟩ ⟨2029, 1, 2⟩ false = false ∧
    leitlinienAktuell ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ true = false ∧
    berichtsPflicht true true true false = true ∧ berichtsPflicht true true false false = false ∧
    berichtsPflicht true false true false = false ∧ berichtsPflicht true false false true = true ∧
    berichtsPflicht false true true true = false := by decide +kernel

example :
    verordnungsZahlZulaessig 1 = false ∧ verordnungsZahlZulaessig 2 = true ∧
    verordnungsZahlZulaessig 4 = true ∧ verordnungsZahlZulaessig 5 = false ∧
    bestimmungenWirksam true true true = .offen ∧ bestimmungenWirksam false true true = .nein ∧
    bestimmungenWirksam true false true = .nein ∧ bestimmungenWirksam true true false = .nein ∧
    bewilligungPflicht false = .ja ∧ bewilligungPflicht true = .offen ∧
    fehlendeAngaben false [.auswahlgrundsaetze, .hoechstanteilBankguthaben, .mindestanteilBankguthaben,
      .verguetungDepotbank, .verwaltungskosten] = [] ∧
    fehlendeAngaben true [.auswahlgrundsaetze, .hoechstanteilBankguthaben, .mindestanteilBankguthaben,
      .verguetungDepotbank, .verwaltungskosten] = [.nachhaltigkeitskriterien] ∧
    (fehlendeAngaben false []).length = 5 ∧
    zuweisungsbedingungenAufzunehmen true = .ja ∧ zuweisungsbedingungenAufzunehmen false = .offen := by
  decide

example :
    zulaessigeAnlage .z6 = true ∧ zulaessigeAnlage .sonstiges = false ∧
    istZ3 10000 9800 = true ∧ istZ3 10000 9799 = false ∧ istZ3 10000 11000 = true ∧
    grundSatzBp .guthabenJeInstitutsgruppe = 2500 ∧ grundSatzBp .darlehenKreditinstituteGesamt = 1000 ∧
    grundSatzBp .darlehenJeAussteller = 200 ∧ grundSatzBp .nichtNotiert = 1000 ∧
    grundSatzBp .fondsDerivate = 500 ∧ grundSatzBp .fondsOga = 3000 ∧ grundSatzBp .fondsZ3 = 500 ∧
    grundSatzBp .fremdwaehrung = 5000 ∧ grundSatzBp .fremdwaehrungSonstigeWertpapiere = 2500 ∧
    grundSatzBp .oeffentlicheEmittenten = 3500 ∧ grundSatzBp .stammaktienDesGrundkapitals = 750 ∧
    grundSatzBp .aktienDesGrundkapitals = 1000 ∧ grundSatzBp .schuldverschreibungenDerEmission = 1000 ∧
    grundSatzBp .immobilienfonds = 1000 ∧ grundSatzBp .derivate = 500 := by decide

example :
    satzBp ⟨2024, 9, 30⟩ .aifZ7 false false = none ∧ satzBp ⟨2028, 1, 1⟩ .aifZ7 false false = none ∧
    satzBp ⟨2026, 1, 1⟩ .derivate false false = some 0 ∧ satzBp ⟨2026, 1, 1⟩ .derivate false true = some 500 ∧
    grenzeEingehalten ⟨2026, 1, 1⟩ .sonstigeWertpapiere false false 4000 10000 = some true ∧
    grenzeEingehalten ⟨2026, 1, 1⟩ .sonstigeWertpapiere false false 4001 10000 = some false ∧
    grenzeEingehalten ⟨2026, 1, 1⟩ .aifZusammen true false 750 10000 = some true ∧
    grenzeEingehalten ⟨2028, 1, 1⟩ .aifZusammen false false 0 10000 = none ∧
    streuungWertpapiere [1000, 1000, 1000, 1000] 10000 = true ∧
    streuungWertpapiere [1000, 1000, 1000, 1000, 501] 10000 = false ∧
    streuungWertpapiere [1000, 1000, 1000, 1000, 500] 10000 = true ∧
    streuungWertpapiere [1001] 10000 = false ∧
    streuungGedeckte [2500, 2500, 2500, 500] 10000 = true ∧
    streuungGedeckte [2500, 2500, 2500, 501] 10000 = false ∧ streuungGedeckte [2501] 10000 = false ∧
    gleicherAussteller 5000 = false ∧ gleicherAussteller 5001 = true := by decide

example :
    marktErfuellt true .keiner false false = true ∧ marktErfuellt false .geregeltEwr false false = true ∧
    marktErfuellt false .andererEwr false false = true ∧
    marktErfuellt false (.drittland true false) false false = true ∧
    marktErfuellt false (.drittland false false) false false = false ∧
    marktErfuellt false (.drittland true true) false false = false ∧
    marktErfuellt false .keiner true true = true ∧ marktErfuellt false .keiner true false = false ∧
    marktErfuellt false .keiner false true = false ∧
    fondsSitzZulaessig false true = true ∧ fondsSitzZulaessig true false = true ∧
    fondsSitzZulaessig false false = false ∧ rueckveranlagungZulaessig true .z4 = true ∧
    rueckveranlagungZulaessig false .z5 = true ∧ rueckveranlagungZulaessig false .z5a = true ∧
    rueckveranlagungZulaessig false .z4 = false ∧ zuordnungNachAbs5Moeglich .z3 true = true ∧
    zuordnungNachAbs5Moeglich .z4 true = true ∧ zuordnungNachAbs5Moeglich .z4 false = false ∧
    zuordnungNachAbs5Moeglich .z5 true = false ∧ zuordnungNachAbs5Moeglich .z1 false = false ∧
    staatUndBeteiligterZusammenzurechnen 5001 = .nein ∧
    staatUndBeteiligterZusammenzurechnen 5000 = .offen := by
  decide

example :
    ueberschreitungZulaessig .guthabenJeInstitutsgruppe ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ false = .offen ∧
    ueberschreitungZulaessig .guthabenJeInstitutsgruppe ⟨2026, 1, 1⟩ ⟨2027, 1, 2⟩ false = .nein ∧
    ueberschreitungZulaessig .guthabenJeInstitutsgruppe ⟨2026, 1, 1⟩ ⟨2030, 1, 1⟩ true = .offen ∧
    ueberschreitungZulaessig .aifZ7 ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ true = .nein ∧
    zusatzZufuehrungCent 100000 0 = 100 ∧ zusatzZufuehrungCent 100000 1450 = 50 ∧
    zusatzZufuehrungCent 100000 1500 = 0 ∧ zusatzZufuehrungCent 100001 0 = 101 ∧
    gesamtZufuehrungCent 100000 0 false false = some 100 ∧
    gesamtZufuehrungCent 100000 950 false false = some 50 ∧
    gesamtZufuehrungCent 100000 1000 false false = some 0 ∧
    gesamtZufuehrungCent 100000 0 true true = some 300 ∧
    gesamtZufuehrungCent 100000 1500 true true = some 100 ∧
    gesamtZufuehrungCent 100000 2000 true true = some 0 ∧
    gesamtZufuehrungCent 100000 1350 true true = some 150 ∧
    gesamtZufuehrungCent 100000 0 true false = none ∧ gesamtZufuehrungCent 100000 0 false true = none ∧
    zufuehrungBisCent 100 100000 950 = zufuehrungCent 100000 950 ∧
    zufuehrungBisCent 200 100001 0 = 101 ∧ zufuehrungBisCent 200 100001 1950 = 51 ∧
    zielRuecklageBp false false = some 100 ∧ zielRuecklageBp true true = some 200 ∧
    zielRuecklageBp true false = none ∧ zielRuecklageBp false true = none ∧
    aufloesbarCent true 100000 2000 = some 1000 ∧ aufloesbarCent true 100000 900 = some 0 ∧
    aufloesbarCent true 100001 2000 = some 999 ∧ aufloesbarCent false 100000 2000 = none := by decide

/-- Muster für die Beispiele: eine direkt gehaltene Staatsanleihe, die alles erfüllt. -/
def beispielStaatsanleihe : HtmFall :=
  ⟨.staatlich, .direkt, 20, .fest, true, true, false, true⟩

/-- Ohne feste Laufzeit hilft die PfandBG-Regel nicht; die verschiebbare Fälligkeit schadet nicht. -/
theorem bmsvg_htm_feste_laufzeit_noetig :
    htmZulaessig beispielStaatsanleihe = true ∧
    htmZulaessig { beispielStaatsanleihe with laufzeit := .ohne } = false ∧
    htmZulaessig { beispielStaatsanleihe with laufzeit := .festMitVerschiebungPfandbg } = true ∧
    htmZulaessig { beispielStaatsanleihe with risikogewichtProzent := 21 } = false ∧
    htmZulaessig { beispielStaatsanleihe with weg := .spezialfonds false } = false ∧
    htmZulaessig { beispielStaatsanleihe with liquiditaetsplanDargelegt := false } = false := by decide

example :
    forderungsAnsatzCent 120 100 = 100 ∧ forderungsAnsatzCent 80 100 = 80 ∧
    htmZulaessig { beispielStaatsanleihe with weg := .spezialfonds true } = true ∧
    htmZulaessig { beispielStaatsanleihe with weg := .sonstiger } = false ∧
    htmZulaessig { beispielStaatsanleihe with gewidmet := false } = false ∧
    htmZulaessig { beispielStaatsanleihe with bestimmungenErlauben := false } = false ∧
    htmZulaessig { beispielStaatsanleihe with art := .bankschuldverschreibung } = true ∧
    htmZulaessig { beispielStaatsanleihe with art := .bankschuldverschreibung, risikogewichtProzent := 21 } = false ∧
    htmZulaessig { beispielStaatsanleihe with art := .unternehmensanleihe } = false ∧
    htmZulaessig { beispielStaatsanleihe with
      art := .unternehmensanleihe
      investmentGrade := true
      risikogewichtProzent := 100 } = true ∧
    widmungImRahmen ⟨2026, 1, 1⟩ 2500 6000 10000 = some true ∧
    widmungImRahmen ⟨2026, 1, 1⟩ 2501 6000 10000 = some false ∧
    widmungImRahmen ⟨2026, 1, 1⟩ 2500 6001 10000 = some false ∧
    widmungImRahmen ⟨2024, 1, 1⟩ 0 0 10000 = none ∧
    vorzeitigVerfuegen true true = .offen ∧ vorzeitigVerfuegen true false = .nein ∧
    vorzeitigVerfuegen false true = .nein ∧ widmungAufzuheben .unternehmensanleihe false = true ∧
    widmungAufzuheben .unternehmensanleihe true = false ∧ widmungAufzuheben .staatlich false = false := by
  decide

example :
    risikoZuBeruecksichtigen ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    risikoZuBeruecksichtigen ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = .nein ∧
    risikoZuBeruecksichtigen ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .offen ∧
    quartalsausweisRechtzeitig argKalender ⟨2026, 3, 31⟩ ⟨2026, 4, 28⟩ = .ja ∧
    quartalsausweisRechtzeitig argKalender ⟨2026, 3, 31⟩ ⟨2026, 4, 29⟩ = .nein ∧
    abschlussstichtag 2026 = ⟨2026, 12, 31⟩ ∧
    vorlageFmaRechtzeitig argKalender 2025 ⟨2026, 6, 30⟩ = .ja ∧
    vorlageFmaRechtzeitig argKalender 2025 ⟨2026, 7, 1⟩ = .nein ∧
    veroeffentlichungRechtzeitig argKalender 2025 ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = .ja ∧
    veroeffentlichungRechtzeitig argKalender 2025 ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ = .nein ∧
    veroeffentlichungRechtzeitig argKalender 2025 ⟨2026, 7, 1⟩ ⟨2026, 6, 30⟩ = .nein ∧
    vermerkPflicht false = .ja ∧ vermerkPflicht true = .offen ∧
    funktionsperiodeZulaessig 5 = true ∧ funktionsperiodeZulaessig 6 = false ∧
    funktionsperiodeZulaessig 0 = false := by decide +kernel

example :
    zinsenCent ⟨2026, 1, 1⟩ .eigenmittelUnterschritten 100000000 false false = some (164383, 166666) ∧
    zinsenCent ⟨2026, 1, 1⟩ .eigenmittelUnterschritten 100 true false = none ∧
    zinsenCent ⟨2026, 1, 1⟩ .eigenmittelUnterschritten 100 false true = none ∧
    zinsenCent ⟨2028, 1, 1⟩ .eigenmittelUnterschritten 100 false false = none ∧
    zinsenTraegtVermoegenZulaessig true = .nein ∧ zinsenTraegtVermoegenZulaessig false = .offen ∧
    meldepflichtig false false = false ∧ meldepflichtig true false = true ∧ meldepflichtig false true = true ∧
    strafdrohung ⟨2024, 9, 30⟩ true .meldepflicht39 = none ∧
    strafdrohung ⟨2026, 1, 1⟩ false .meldepflicht39 = some .nichtVerantwortlich ∧
    strafdrohung ⟨2026, 1, 1⟩ true .meldepflicht39 = some (.strafbar 6000000) ∧
    strafdrohung ⟨2026, 1, 1⟩ true .htmGrenzen31 = some (.strafbar 6000000) ∧
    strafdrohung ⟨2026, 1, 1⟩ true .offenlegung22a = some (.strafbar 6000000) ∧
    strafdrohung ⟨2026, 1, 1⟩ true .risikomanagement26a = some (.strafbar 6000000) ∧
    strafdrohung ⟨2026, 1, 1⟩ true .veranlagungsarten30abs2 = some (.strafbar 6000000) := by decide

/-- Grenzfälle der Listen, Grenzen und Rundungen. -/
example :
    fehlendeAngaben false [] = [.auswahlgrundsaetze, .hoechstanteilBankguthaben,
      .mindestanteilBankguthaben, .verguetungDepotbank, .verwaltungskosten] ∧
    innerhalb 4000 40001 100000 = false ∧ innerhalb 4000 40000 100000 = true ∧
    grenzeEingehalten ⟨2026, 1, 1⟩ .derivate false true 500 10000 = some true ∧
    grenzeEingehalten ⟨2026, 1, 1⟩ .derivate false false 500 10000 = some false ∧
    streuungWertpapiere [800, 800, 800, 800, 801] 10000 = false ∧
    streuungGedeckte [2000, 2000, 2000, 2000] 10000 = true ∧
    zusatzZufuehrungCent 100000000 1499000 = 1000 ∧
    risikoZuBeruecksichtigen ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    funktionsperiodeZulaessig 1 = true := by decide +kernel

end AustrianLawLean.BMSVG.Veranlagung28
