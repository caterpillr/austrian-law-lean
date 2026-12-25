import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Baumeister99
import AustrianLawLean.GewO.Entziehung87
import AustrianLawLean.GewO.EntzugNachWegfall
import AustrianLawLean.GewO.Immobilien117
import AustrianLawLean.GewO.Sicherheitspersonal130
import AustrianLawLean.GewO.Vermoegensberatung136
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Sammlungsrecht

/-!
# Gewerbeordnung: Pflichten der Versicherungsvermittler (§§ 137b bis 138 GewO 1994)

Ausbildung und Schulung, die Haftpflichtversicherung (Haftungsabsicherung), das Arbeiten im Ausland und was ein Vermittler verlangen und entgegennehmen darf.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 137b (`NOR40212627`), § 137c (`NOR40212628`), § 137d (`NOR40212629`), § 137e (`NOR40212630`) und § 138 (`NOR40212631`) seit 28. Jänner 2019. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 137b GewO 1994:**
  * § 137b Abs 1 Satz 1: „Der Einzelunternehmer hat die dazu erforderliche fachliche Eignung gemäß den in der Anlage 9 dargelegten Mindestanforderungen zu erfüllen.“
  * § 137b Abs 1 Satz 2: „Bei Gesellschaften (§ 9 Abs. 1) dürfen im Leitungsorgan eines Unternehmens als Personen, die für die Versicherungsvermittlung maßgeblich verantwortlich sind, nur solche Personen eingesetzt werden, die den Anforderungen dieses Absatzes entsprechen.“
  * § 137b Abs 1 Satz 3: „Dies gilt auch für alle direkt bei der Versicherungsvermittlung mitwirkenden Beschäftigten.“
  * § 137b Abs 1 Satz 4: „Dies kann entweder durch den Befähigungsnachweis für die Gewerbe Versicherungsvermittlung oder Gewerbliche Vermögensberatung oder gemäß § 19 durch einschlägige Ausbildungsgänge oder durch adäquate Verwendungszeiten erfüllt werden.“
  * § 137b Abs 2: „Bezüglich der direkt bei der Versicherungsvermittlung mitwirkenden Beschäftigten genügt der Nachweis über interne Einschulungen im Hinblick auf die vertriebenen Produkte oder vergleichbare Ausbildungen.“
  * § 137b Abs 3 Satz 1: „Personen gemäß Abs. 1 und Abs. 2 haben den Anforderungen ständiger beruflicher Schulung und Weiterbildung gemäß der Anlage 9 zu genügen, um ein angemessenes Leistungsniveau aufrechtzuerhalten, das den von ihnen wahrgenommenen Aufgaben und dem jeweiligen Markt entspricht.“
  * § 137b Abs 3 Satz 2: „Hiefür haben diese Personen ab dem der Eintragung in das GISA nächstfolgenden Kalenderjahr mindestens 15 Stunden, im Fall der Versicherungsvermittlung in Nebentätigkeit mindestens fünf Stunden, beruflicher Schulung oder Weiterbildung pro Jahr zu absolvieren.“
  * § 137b Abs 3 Satz 3: „Der Nachweis über die Teilnahme an der Schulung ist am Standort des Gewerbes zumindest fünf Jahre zur jederzeitigen Einsichtnahme durch die Behörde bereitzuhalten.“
  * § 137b Abs 3a Satz 1: „Als Schulungen im genannten Sinn gelten einschlägige Lehrgänge.“
  * § 137b Abs 3a Satz 2: „Die zuständigen Fachorganisationen der Wirtschaftskammer Österreich haben Lehrpläne für den Schulungsinhalt zu erarbeiten.“
  * § 137b Abs 3a Satz 3: „Der Lehrplan hat für Personen gemäß Abs. 1 erster und zweiter Satz vorzusehen, dass zumindest die Hälfte der Weiterbildungsverpflichtung nur bei bestimmten unabhängigen Bildungsinstitutionen durchgeführt werden darf.“
  * § 137b Abs 3a Satz 4: „Der Lehrplan bedarf einer Bestätigung des Bundesministers für Digitalisierung und Wirtschaftsstandort.“
  * § 137b Abs 4 Satz 1: „Nähere Vorschriften über die fachliche Eignung bei nebengewerblicher Tätigkeit, bei Nebentätigkeit, bei eingeschränkter Tätigkeit und in den in Abs. 2 und 3 genannten Fällen können in einer Verordnung gemäß § 18 getroffen werden.“
  * § 137b Abs 4 Satz 2: „Der Inhalt der nachzuweisenden Befähigung hat dabei aus allgemeinem versicherungsspezifischem Grundwissen entsprechend der beabsichtigten Ausübungsform und spartenspezifischem Wissen im Hinblick auf die zulässigen Versicherungszweige entsprechend dem jeweiligen Nebengewerbe, der jeweiligen Nebentätigkeit oder der Gewerbeeinschränkung zu bestehen.“
  * § 137b Abs 5: „Die dem Leitungsorgan eines Unternehmens angehörenden Personen sowie alle direkt bei der Versicherungsvermittlung mitwirkenden Beschäftigten dürfen nicht nach § 13 Abs. 1 bis 4 von der Ausübung eines Gewerbes ausgeschlossen sein.“
  * § 137b Abs 6 Satz 1: „Die Behörde überprüft regelmäßig das Vorliegen der Anforderungen nach Abs. 1 bis 5.“
  * § 137b Abs 6 Satz 2: „Die zur Versicherungsvermittlung Berechtigten sind verpflichtet, die nötigen Aufzeichnungen zu führen und evident zu halten und die Überprüfung bei Bedarf zu ermöglichen.“
  * § 137b Abs 7 Satz 1: „In einem anderen Mitgliedstaat der EU oder in einem Vertragsstaat des EWR eingetragene Versicherungsvermittler dürfen die Tätigkeit der Versicherungsvermittlung im Rahmen der Niederlassungsfreiheit oder im Rahmen des freien Dienstleistungsverkehrs auch in Österreich ausüben.“
  * § 137b Abs 7 Satz 2: „Dies erfordert eine Verständigung durch die zuständigen Behörden des Herkunftsmitgliedstaates.“
  * § 137b Abs 7 Satz 3: „Sodann erfolgt die Eintragung im GISA (Versicherungs- und Kreditvermittlerregister).“
  * § 137b Abs 7 Satz 4: „Ein Verfahren gemäß dem VI.“
  * § 137b Abs 7 Satz 5: „Hauptstück entfällt, soweit nicht § 373a Abs. 1 Schlussteil hinsichtlich der Untersagung und § 373i2 sinngemäß anzuwenden sind.“
* **§ 137c GewO 1994:**
  * § 137c Abs 1 Satz 1: „Zur Erlangung einer Berechtigung zur Tätigkeit der Versicherungsvermittlung ist eine für das gesamte Gebiet der Gemeinschaft geltende Berufshaftpflichtversicherung oder eine andere, die Haftpflicht bei Verletzung beruflicher Sorgfaltspflichten abdeckende wirtschaftlich und rechtlich dazu mindestens gleichwertige umfassende Deckungsgarantie in Höhe von mindestens 1 250 000 Euro für jeden einzelnen Schadensfall und von 1 850 000 Euro für alle Schadensfälle eines Jahres nachzuweisen.“
  * § 137c Abs 1 Satz 2: „Die genannten Mindestversicherungssummen erhöhen oder vermindern sich entsprechend den technischen Regulierungsstandards gemäß Art. 10 Abs. 7 der Richtlinie (EU) 2016/97 über Versicherungsvertrieb (im Folgenden: … Versicherungsvertriebsrichtlinie … ), ABl. Nr. L 26 vom 02.02.2016 S. 19, in der Fassung der Berichtigung ABl. Nr. L 222 vom 17.08.2016 S. 114, und der Richtlinie (EU) 2018/411 zur Änderung der Richtlinie (EU) 2016/97 im Hinblick auf den Geltungsbeginn der Umsetzungsmaßnahmen der Mitgliedstaaten, ABl. L 76 vom 19.03.2018 S. 28.“
  * § 137c Abs 1 Satz 3: „Die Berufshaftpflichtversicherung muss bei einem Unternehmen erfolgen, das zum Geschäftsbetrieb in Österreich befugt ist.“
  * § 137c Abs 1 Satz 4: „Auf den Versicherungsvertrag muss österreichisches Recht anwendbar und der Gerichtsstand Österreich sein.“
  * § 137c Abs 1 Satz 5: „Für Versicherungsvermittler, die eine Berechtigung gemäß § 94 Z 76 besitzen, ist eine zeitliche Begrenzung der Nachdeckung des Versicherers für die Berufshaftpflichtversicherung unzulässig.“
  * § 137c Abs 1 Satz 6: „Das Weiterbestehen der Abdeckung der Mindestversicherungssummen auch für den Zeitraum der Nachdeckung ist der Behörde nachzuweisen.“
  * § 137c Abs 2 Satz 1: „Anstelle der Berufshaftpflichtversicherung oder Deckungsgarantie nach Abs. 1 gilt für Tätigkeiten der Versicherungsvermittlung, wenn die Versicherungsvermittlung nur für ein oder – wenn die Versicherungsprodukte nicht zueinander in Konkurrenz stehen – mehrere Versicherungsunternehmen ausgeübt wird, auch eine wirtschaftlich und rechtlich dazu mindestens gleichwertige von einem Versicherungsunternehmen oder Rückversicherungsunternehmen, in dessen Namen der Versicherungsvermittler handelt oder zu handeln befugt ist, abgegebene uneingeschränkte Haftungserklärung.“
  * § 137c Abs 2 Satz 2: „Mehrere Unternehmen, die eine Haftungserklärung abgegeben haben, haften dort, wo es keine direkte Zurechenbarkeit gibt, solidarisch.“
  * § 137c Abs 3 Satz 1: „Bei der Anmeldung des Gewerbes der Gewerblichen Vermögensberatung (§ 94 Z 75), soferne die Tätigkeit der Versicherungsvermittlung nicht durch den Gewerbeumfang ausgeschlossen ist, und des Gewerbes der Versicherungsvermittlung (§ 94 Z 76) ist zusätzlich zu den Erfordernissen gemäß § 339 Abs. 3 der Nachweis der Berufshaftpflichtversicherung oder einer sonstigen Haftungsabsicherung gemäß Abs. 1 oder 2 und soweit Kundengelder entgegengenommen werden sollen, der Nachweis getrennter Kundenkonten im Sinne des § 138 Abs. 2 zu erbringen.“
  * § 137c Abs 3 Satz 2: „Sind Versicherungsagententätigkeiten beabsichtigt, so ist auch jedes einzelne Agenturverhältnis einschließlich Versicherungszweig(en) anzugeben.“
  * § 137c Abs 3 Satz 3: „Mit der Gewerbeausübung darf der Anmelder erst ab dem Zeitpunkt der Eintragung in das GISA (Versicherungs- und Kreditvermittlerregister) beginnen.“
  * § 137c Abs 4 Satz 1: „Bei Leistungsfreiheit des Versicherers gegenüber dem Versicherungsnehmer aus der Berufshaftpflichtversicherung gelten betreffend die Meldung des Versicherers an die für den Versicherungs- örtlich zuständige Behörde und betreffend die Haftung des Versicherers in Ansehung eines Dritten die Bestimmungen des § 92 GewO 1994 und die Bestimmungen der §§ 158b bis 158i des VersVG, BGBl. Nr. 2/1959, in der geltenden Fassung.“
  * § 137c Abs 4 Satz 2: „Der § 92 GewO 1994 und die §§ 158b bis 158i des VersVG sind auch für Fälle einer sonstigen Haftungsabsicherung gemäß Abs. 1 oder 2 anzuwenden.“
  * § 137c Abs 4 Satz 3: „§ 158c Abs. 2 VersVG gilt mit der Maßgabe, dass der Umstand, der das Nichtbestehen oder die Beendigung des Versicherungsverhältnisses zur Folge hat, gegenüber dem Dritten erst nach Ablauf von zwei Monaten wirksam wird, nachdem der Versicherer diesen Umstand der Behörde angezeigt hat.“
  * § 137c Abs 5 Satz 1: „Bei Wegfall einer Berufshaftpflichtversicherung oder einer sonstigen Haftungsabsicherung im Sinne von Abs. 1 oder Abs. 2 hat die Behörde unverzüglich ein Gewerbeentziehungsverfahren einzuleiten und, wenn eine neuerliche Berufshaftpflichtversicherung oder Haftungsabsicherung nicht unverzüglich nachgewiesen wird, die Gewerbeberechtigung längstens binnen zwei Monaten zu entziehen.“
  * § 137c Abs 5 Satz 2: „§ 361 Abs. 2 ist in diesem Fall nicht anzuwenden.“
  * § 137c Abs 5 Satz 3: „Beschwerden gegen Entziehungsbescheide kommt keine aufschiebende Wirkung zu.“
  * § 137c Abs 5 Satz 4: „Die Einleitung des Gewerbeentziehungsverfahrens ist im GISA (Versicherungs- und Kreditvermittlerregister) zu vermerken.“
  * § 137c Abs 5 Satz 5: „Wenn eine Tätigkeit in einem anderen Vertragsstaat des EWR im GISA (Versicherungs- und Kreditvermittlerregister) vermerkt ist (§§ 365a Abs. 1 Z 13 und 365b Abs. 1 Z 10), unterrichtet die Behörde die zuständigen Behörden des anderen Vertragsstaates des EWR von der Streichung.“
  * § 137c Abs 6: „Bei Versicherungsvermittlern ist ein laufendes Entziehungsverfahren im GISA anzumerken.“
* **§ 137d GewO 1994:**
  * § 137d Abs 1 Satz 1: „Jeder in Österreich eingetragene Versicherungsvermittler, der die tatsächliche Absicht hat, erstmalig in einem oder mehreren anderen Mitgliedstaaten im Rahmen der Dienstleistungsfreiheit tätig zu werden, hat dies der Behörde unter Angabe der Mitgliedstaaten mitzuteilen.“
  * § 137d Abs 1 Satz 2: „Die Behörde hat die Eintragung der Daten im GISA vorzunehmen.“
  * § 137d Abs 2 Satz 1: „Innerhalb eines Monats nach der Mitteilung gemäß Abs. 1 hat die Behörde den zuständigen Behörden der Aufnahmemitgliedstaaten die Absicht des Versicherungsvermittlers sowie“
  * § 137d Abs 2 Z 1: „Name, Standort und GISA-Zahl des Vermittlers,“
  * § 137d Abs 2 Z 2: „Mitgliedstaat(en), in dem bzw. denen der Vermittler seine Tätigkeit auszuüben beabsichtigt,“
  * § 137d Abs 2 Z 3: „Vermittlerkategorie und gegebenenfalls Name des vertretenen Versicherungs- bzw. Rückversicherungsunternehmens, und“
  * § 137d Abs 2 Z 4: „die Versicherungszweige im Sinne der Anlage zu § 7 Abs. 4 VAG“
  * § 137d Abs 2 Schlussteil Satz 1: „bekannt zu geben.“
  * § 137d Abs 2 Schlussteil Satz 2: „Der Versicherungsvermittler darf nach Ablauf von einem Monat nach der Mitteilung seine Tätigkeit aufnehmen.“
  * § 137d Abs 2 Schlussteil Satz 3: „Die Behörde hat den Versicherungsvermittler hinsichtlich der einschlägigen nationalen Rechtsvorschriften zum Schutz des Allgemeininteresses, die im Aufnahmemitgliedstaat hinsichtlich der Versicherungsvermittlung anwendbar sind, auf die EIOPA (European Insurance and Occupational Pensions Authority, Verordnung (EU) 1094/2010 zur Errichtung einer Europäischen Aufsichtsbehörde (Europäische Aufsichtsbehörde für das Versicherungswesen und die betriebliche Altersversorgung), zur Änderung des Beschlusses Nr. 716/2009/EG und zur Aufhebung des Beschlusses 2009/79/EG der Kommission, ABl. Nr. L 331 vom 15.12.2010 S. 48) Webseite bzw. auf die zuständige Kontaktstelle hinzuweisen und hat ihn zu unterrichten, dass der Gewerbetreibende diese Vorschriften einhalten muss, um seine Geschäftstätigkeit im Aufnahmemitgliedstaat aufzunehmen.“
  * § 137d Abs 3 Satz 1: „Im Fall einer Änderung der gemäß Abs. 2 übermittelten Angaben hat der Versicherungsvermittler diese Änderung der Behörde mindestens einen Monat vor deren Eintritt mitzuteilen.“
  * § 137d Abs 3 Satz 2: „Die Behörde hat den zuständigen Behörden der Aufnahmemitgliedstaaten diese Änderungen unverzüglich, spätestens aber einen Monat nach dem Datum des Eingangs der Information bei der Behörde bekannt zu geben.“
  * § 137d Abs 4 Satz 1: „Der Bundesminister für Digitalisierung und Wirtschaftsstandort hat die einschlägigen nationalen Rechtsvorschriften zum Schutz des Allgemeininteresses, denen die Ausübung des Versicherungs- und Rückversicherungsvertriebs in Österreich unterliegt, einschließlich der Information, inwieweit Österreich strengere Vorschriften gemäß Art. 29 Abs. 3 der Richtlinie (EU) 2016/97 erlassen hat, im Internet zu veröffentlichen.“
  * § 137d Abs 4 Satz 2: „Der Bundesminister für Digitalisierung und Wirtschaftsstandort fungiert hinsichtlich der Bereitstellung der Informationen über die zuvor genannten Rechtsvorschriften als Kontaktstelle und koordiniert bei Bedarf die Bereitstellung von Informationen.“
  * § 137d Abs 5: „Der Bundesminister für Digitalisierung und Wirtschaftsstandort benennt der Europäischen Kommission alle Behörden, zu deren Wirkungsbereich die Anmeldung, Ausübung und Beendigung des Gewerbes der Versicherungsvermittlung sowie die Überwachung der Einhaltung der gewerberechtlichen Bestimmungen und der Sanktionierung von allfälligen Verletzungen gehören.“
* **§ 137e GewO 1994:**
  * § 137e Abs 1: „Jeder in Österreich eingetragene Versicherungsvermittler, der die tatsächliche Absicht hat, erstmalig in einem oder mehreren anderen Mitgliedstaaten im Rahmen der Niederlassungsfreiheit tätig zu werden, hat dies der Behörde seines Standortes unter Angabe der erforderlichen Daten nach Abs. 2 mitzuteilen.“
  * § 137e Abs 2 Satz 1: „Innerhalb eines Monats nach der Mitteilung gemäß Abs. 1 hat die Behörde, sofern nicht ein Entziehungsverfahren anhängig ist (§ 137c Abs. 6), den zuständigen Behörden der Aufnahmemitgliedstaaten die Absicht des Versicherungsvermittlers sowie“
  * § 137e Abs 2 Z 1: „Name, Standort und GISA-Zahl des Vermittlers;“
  * § 137e Abs 2 Z 2: „Mitgliedstaat, in dessen Hoheitsgebiet der Vermittler eine Zweigniederlassung oder eine ständige Präsenz einzurichten beabsichtigt,“
  * § 137e Abs 2 Z 3: „Vermittlerkategorie und gegebenenfalls Name des vertretenen Versicherungs- bzw. Rückversicherungsunternehmens,“
  * § 137e Abs 2 Z 4: „die Versicherungszweige im Sinne der Anlage zu § 7 Abs. 4 VAG,“
  * § 137e Abs 2 Z 5: „Anschrift, unter der im Aufnahmemitgliedstaat Unterlagen angefordert werden können, und“
  * § 137e Abs 2 Z 6: „Name der für die Leitung der Zweigniederlassung oder ständigen Präsenz verantwortlichen Person“
  * § 137e Abs 2 Schlussteil Satz 1: „bekannt zu geben.“
  * § 137e Abs 2 Schlussteil Satz 2: „Dieser darf nach Ablauf von einem Monat nach der Mitteilung seine Tätigkeit aufnehmen.“
  * § 137e Abs 2 Schlussteil Satz 3: „Die Behörde hat den Vermittler hinsichtlich der Rechtsvorschriften zum Schutz des Allgemeininteresses, die im Aufnahmemitgliedstaat anwendbar sind, auf die EIOPA Webseite beziehungsweise auf die zuständige Kontaktstelle hinzuweisen und hat ihn zu unterrichten, dass der Gewerbetreibende diese Vorschriften einhalten muss, um seine Geschäftstätigkeit im Aufnahmemitgliedstaat aufzunehmen.“
  * § 137e Abs 3: „Liegen die Voraussetzungen gemäß Abs. 2 nicht vor, hat die Behörde dies innerhalb eines Monats mit Bescheid festzustellen.“
  * § 137e Abs 4 Satz 1: „Im Fall einer Änderung der gemäß Abs. 2 übermittelten Angaben hat der Versicherungsvermittler der Behörde diese Änderung mindestens einen Monat vor deren Eintritt mitzuteilen.“
  * § 137e Abs 4 Satz 2: „Die Behörde hat den zuständigen Behörden der Aufnahmemitgliedstaaten diese Änderungen unverzüglich, spätestens aber einen Monat nach dem Datum des Eingangs der Information bei der Behörde bekannt zu geben.“
* **§ 138 GewO 1994:**
  * § 138 Abs 1 Satz 1: „Ein Honorar lediglich für eine Beratung darf nur verlangt werden, wenn dies vorweg im Einzelnen vereinbart worden ist.“
  * § 138 Abs 1 Satz 2: „Kommt es in derselben Sache zum Abschluss eines Versicherungsvertrages, so entfällt der Honoraranspruch in der Höhe der Provision.“
  * § 138 Abs 1 Satz 3: „Zur Berechnung im Streitfall ist im Zweifel eine ortsübliche Provision heranzuziehen.“
  * § 138 Abs 2 Satz 1: „Vom Versicherungskunden für den Versicherer oder vom Versicherer für den Versicherungskunden bestimmte Geldbeträge sind stets über streng getrennte, bei einem Kreditinstitut geführte Kundenkonten (offene Treuhandkonten, Anderkonten) weiterzuleiten.“
  * § 138 Abs 2 Satz 2: „Vom Versicherungsvermittler entgegengenommene Barbeträge sind unverzüglich auf diese Kundenkonten einzuzahlen.“
  * § 138 Abs 3 Satz 1: „Versicherungsvermittler sind auch zur Vermittlung von Bausparverträgen und von Leasingverträgen über bewegliche Sachen berechtigt.“
  * § 138 Abs 5 Satz 1: „Für die Endigung eines Nebengewerbes oder einer Nebentätigkeit der Versicherungsvermittlung (§ 137 Abs. 2) gelten unbeschadet des § 137c iVm § 87 die §§ 85 und 86 sinngemäß.“
  * § 138 Abs 5 Satz 2: „Darüberhinaus endet das Recht mit Enden der Haupttätigkeit.“
  * § 138 Abs 5 Satz 3: „Dies ist der Behörde anzuzeigen.“
  * § 138 Abs 6: „Jede Änderung der im GISA (Versicherungs- und Kreditvermittlerregister) geführten Daten ist der Behörde unverzüglich anzuzeigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 137b‘ 8, ‚§ 137c‘ 7, ‚§ 138‘ keine; Justiz ‚§ 138‘ keine.

* **VwGH Ro 2021/04/0021** und **Ro 2024/04/0013** (1. Februar und 20. Dezember 2024, § 137b Abs 1): ‚Leitungsorgan‘ sind die organschaftlichen Vertreter; ein gewerberechtlicher Geschäftsführer ist es als solcher nicht. Betrifft, wie die Eingabe `leitungMassgeblich` zuzuordnen ist.
* **VwGH 2008/04/0191** und **2008/04/0235** (26. November 2010, zur Fassung vor 2018): Beginn erst mit Eintragung. ECLI:AT:VWGH:2010:2008040235.X01 »darf der Anmelder mit der Gewerbeausübung erst ab dem Zeitpunkt der Eintragung in das Versicherungsvermittlerregister beginnen«.

**Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)**

* § 137d Abs 2 und § 137e Abs 2 erlauben den Beginn einen Monat ‚nach der Mitteilung‘, ohne zu sagen, ob die des Vermittlers oder die der Behörde gemeint ist. `auslandAufnahme` gibt ein Ergebnis nur, wenn beide übereinstimmen.

## Befunde

* **Honorar für die Beratung nur, wenn es vorher vereinbart wurde; bei Vertragsabschluss fällt die Provision davon weg (`honorar_und_geld`).**
* **Die Haftpflichtversicherung muss seit dem 9. Oktober 2024 mindestens 1 564 610 Euro je Fall und 2 315 610 Euro im Jahr decken (`mindestsummen_nach_stichtag`).** Die Zahlen im Gesetzestext sind die alten; das Unionsrecht passt sie an.
* **Geld für den Versicherer läuft über getrennte Konten; Bargeld ist sofort einzuzahlen (`honorar_und_geld`).**

## Annahmen

* Die angepassten Mindestsummen stammen aus den Delegierten Verordnungen (EU) 2019/1935 und (EU) 2024/896; die erste gilt ab 12. Juni 2020.
* Die Schulung von Vermögensberatern richtet sich nach § 136a Abs 6 (20 Stunden), nicht nach den 15 Stunden.

## Nicht modelliert

* @nicht-modelliert 10007517/p137b/abs3a/satz1: Begriffsbestimmung der Lehrgänge.
* @nicht-modelliert 10007517/p137b/abs3a/satz2: Aufgabe der Fachorganisationen.
* @nicht-modelliert 10007517/p137b/abs3a/satz4: Bestätigung durch die Ministerin oder den Minister.
* @nicht-modelliert 10007517/p137b/abs4: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p137b/abs6/satz1: Aufgabe der Behörde ohne Rechtsfolge.
* @nicht-modelliert 10007517/p137b/abs7/satz4: Verweis in das VI. Hauptstück.
* @nicht-modelliert 10007517/p137b/abs7/satz5: Verweis in das VI. Hauptstück.
* @nicht-modelliert 10007517/p137c/abs6: Vermerk im GISA.
* @nicht-modelliert 10007517/p137d/abs4: Ministeraufgabe.
* @nicht-modelliert 10007517/p137d/abs5: Ministeraufgabe.
* @nicht-modelliert 10007517/p138/abs3/satz2: betrifft den aufgehobenen Abs 4.
* @nicht-modelliert 10007517/p138/abs5/satz1: sinngemäße Geltung der §§ 85 und 86 (Paket 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 137b, 137c, 137d, 137e und 138 GewO | `eignung_und_einsatz`, `schulung_137b`, `schulung_wie_136a`, `mindestsummen_nach_stichtag`, `versicherung_genuegt_137c`, `haftungserklaerung`, `aufzeichnungen_und_institutionen`, `entzug_ueberall_gleich`

namespace AustrianLawLean.GewO.VersicherungsvermittlerPflichten137b

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Sammlungsrecht (monatsfristRueckwaerts)
open AustrianLawLean.GewO.Bestellungen54 (Erlaubnis)
open AustrianLawLean.GewO.Sicherheitspersonal130 (Berechtigung)
open AustrianLawLean.GewO.Vermoegensberatung136
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.EntzugNachWegfall (Entzug entzugBinnenZweiMonaten)

/-- Beginn der gelesenen Fassung der §§ 137b bis 138. -/
def fassung137b : Datum := ⟨2019, 1, 28⟩

/-! ## § 137b: Anforderungen -/

/-- Wer die Eignung braucht. -/
inductive Rolle137b where
  | einzelunternehmer
  /-- Im Leitungsorgan maßgeblich für die Versicherungsvermittlung verantwortlich. Leitungsorgan sind die organschaftlichen Vertreter; ein gewerberechtlicher Geschäftsführer ist es
      als solcher nicht (VwGH Ro 2021/04/0021, Ro 2024/04/0013). -/
  | leitungMassgeblich
  | direktMitwirkenderBeschaeftigter
  | anderer
  deriving DecidableEq, Repr

/-- Die Nachweise. -/
structure Nachweise137b where
  eignungNachAnlage9 : Wertung
  /-- Befähigungsnachweis Versicherungsvermittlung oder Vermögensberatung, Ausbildung nach § 19 oder Verwendungszeiten. -/
  befaehigungsnachweisOderAusbildung : Bool
  interneEinschulung : Bool
  deriving DecidableEq, Repr

/-- **§ 137b Abs 1 und 2:** Ist die fachliche Eignung nachgewiesen? Sie richtet sich nach Anlage 9; bei direkt mitwirkenden Beschäftigten genügt der Nachweis interner Einschulungen
    oder vergleichbarer Ausbildungen.
    * @key 10007517/p137b/abs1/satz1
    * @key 10007517/p137b/abs1/satz2
    * @key 10007517/p137b/abs1/satz3
    * @key 10007517/p137b/abs1/satz4
    * @key 10007517/p137b/abs2 -/
def fachlicheEignung (tag : Datum) (r : Rolle137b) (n : Nachweise137b) : Option Wertung :=
  seit fassung137b tag (
    match r with
    | .anderer => .offen
    | .direktMitwirkenderBeschaeftigter =>
      if n.interneEinschulung || n.befaehigungsnachweisOderAusbildung then .ja else n.eignungNachAnlage9
    | _ => if n.befaehigungsnachweisOderAusbildung then .ja else n.eignungNachAnlage9)

/-- Die Art der Tätigkeit für die Stundenzahl. -/
inductive Vermittlerart where
  | gewerbe
  | nebentaetigkeit
  /-- Gewerblicher Vermögensberater: § 136a Abs 6 ersetzt die Pflicht. -/
  | vermoegensberater
  deriving DecidableEq, Repr

/-- **§ 137b Abs 3 Satz 2:** Mindeststunden je Jahr. Für Vermögensberater gelten die 20 Stunden des § 136a Abs 6. -/
def mindeststunden (a : Vermittlerart) : Nat :=
  match a with | .gewerbe => 15 | .nebentaetigkeit => 5 | .vermoegensberater => 20

/-- **§ 137b Abs 3 Satz 1 und 2:** Die Schulung ab dem Kalenderjahr nach der Eintragung.
    * @key 10007517/p137b/abs3/satz1
    * @key 10007517/p137b/abs3/satz2 -/
def schulung137b (tag : Datum) (a : Vermittlerart) (eintragungsjahr jahr stunden : Nat) : Option Schulungsstand :=
  seit fassung137b tag (jahresschulung (mindeststunden a) eintragungsjahr jahr stunden)

/-- **§ 137b Abs 3a Satz 3:** Mindestens die Hälfte der Pflichtstunden bei bestimmten unabhängigen Bildungsinstitutionen. Der Satz betrifft Einzelunternehmer und die
    maßgeblich Verantwortlichen im Leitungsorgan (Abs 1 erster und zweiter Satz); für andere regelt er nichts.
    * @key 10007517/p137b/abs3a/satz3 -/
def haelfteBeiUnabhaengigen137b (tag : Datum) (r : Rolle137b) (pflichtstunden beiBestimmtenInstitutionen : Nat) : Option (Aussage Bool) :=
  seit fassung137b tag (
    match r with
    | .einzelunternehmer | .leitungMassgeblich => .gilt (decide (pflichtstunden ≤ 2 * beiBestimmtenInstitutionen))
    | _ => .nichtGeregelt)

/-- **§ 137b Abs 3 Satz 3:** Nachweis mindestens fünf Jahre bereithalten.
    * @key 10007517/p137b/abs3/satz3 -/
def schulungsnachweis137b (tag teilnahme : Datum) : Option Bool :=
  seit fassung137b tag (nachweisNochBereitzuhalten tag teilnahme)

/-- **§ 137b Abs 5:** Leitungsorgan und direkt mitwirkende Beschäftigte dürfen nicht nach § 13 Abs 1 bis 4 ausgeschlossen sein.
    * @key 10007517/p137b/abs5 -/
def einsetzbar137b (tag : Datum) (r : Rolle137b) (ausgeschlossenNach13 : Wertung) : Option Erlaubnis :=
  seit fassung137b tag (
    match r with
    | .anderer | .einzelunternehmer => .nichtGeregelt
    | _ => match ausgeschlossenNach13 with | .ja => .verboten | .nein => .gestattet | .offen => .offen)

/-- **§ 137b Abs 7 Satz 1 bis 3:** Ein im EU- oder EWR-Ausland eingetragener Vermittler darf in Österreich tätig sein. Das ‚erfordert eine Verständigung‘ durch die Behörden des
    Herkunftsstaats, ‚sodann‘ wird er eingetragen. Ohne Verständigung nicht; mit Verständigung ohne Eintragung offen.
    * @key 10007517/p137b/abs7/satz1
    * @key 10007517/p137b/abs7/satz2
    * @key 10007517/p137b/abs7/satz3 -/
def euVermittlerDarfTaetig (tag : Datum) (imAuslandEingetragen verstaendigungHerkunftsstaat gisaEintragung : Bool) : Option Erlaubnis :=
  seit fassung137b tag (
    if !imAuslandEingetragen then .nichtGeregelt
    else if !verstaendigungHerkunftsstaat then .verboten
    else if gisaEintragung then .gestattet else .offen)

/-! ## § 137c: Haftpflicht -/

/-- Seit wann die Delegierte Verordnung (EU) 2019/1935 gilt. -/
def beginn2019_1935 : Datum := ⟨2020, 6, 12⟩
/-- Seit wann die Delegierte Verordnung (EU) 2024/896 gilt. -/
def beginn2024_896 : Datum := ⟨2024, 10, 9⟩

/-- **§ 137c Abs 1 Satz 1 und 2:** Die Mindestsummen in Cent nach dem Stichtag: erst die des Gesetzes (1 250 000 und 1 850 000 Euro), ab 12. Juni 2020 die der Delegierten Verordnung
    (EU) 2019/1935, ab 9. Oktober 2024 die der Delegierten Verordnung (EU) 2024/896.
    * @key 10007517/p137c/abs1/satz1
    * @key 10007517/p137c/abs1/satz2 -/
def mindestsummen137c (tag : Datum) : Option Mindestsummen :=
  seit fassung137b tag (
    if Datum.lt tag beginn2019_1935 then ⟨125000000, 185000000⟩
    else if Datum.lt tag beginn2024_896 then ⟨130038000, 192456000⟩
    else ⟨156461000, 231561000⟩)

/-- Der Versicherungsvertrag. -/
structure Police137c where
  summeJeFall : Nat
  summeJeJahr : Nat
  gemeinschaftsweit : Bool
  versichererInOesterreichBefugt : Bool
  oesterreichischesRecht : Bool
  gerichtsstandOesterreich : Bool
  nachdeckungZeitlichBegrenzt : Bool
  nachdeckungsNachweis : Bool
  deriving DecidableEq, Repr

/-- **§ 137c Abs 1:** Genügt die Berufshaftpflichtversicherung? Deckung im gesamten Gemeinschaftsgebiet, die am Stichtag geltenden Mindestsummen, ein in Österreich befugtes Unternehmen,
    österreichisches Recht und Gerichtsstand, für Berechtigte nach § 94 Z 76 keine zeitliche Begrenzung der Nachdeckung und der Nachweis der Nachdeckung.
    * @key 10007517/p137c/abs1/satz1
    * @key 10007517/p137c/abs1/satz3
    * @key 10007517/p137c/abs1/satz4
    * @key 10007517/p137c/abs1/satz5
    * @key 10007517/p137c/abs1/satz6 -/
def versicherung137c (tag : Datum) (berechtigungNach94Z76 : Bool) (p : Police137c) : Option Bool :=
  (mindestsummen137c tag).map (fun m =>
    p.gemeinschaftsweit && p.versichererInOesterreichBefugt && p.oesterreichischesRecht && p.gerichtsstandOesterreich &&
    decide (m.jeFall ≤ p.summeJeFall) && decide (m.jeJahr ≤ p.summeJeJahr) &&
    !(berechtigungNach94Z76 && p.nachdeckungZeitlichBegrenzt) && p.nachdeckungsNachweis)

/-- Für welche Versicherer der Vermittler handelt. -/
inductive Versichererkreis where
  | nurEiner
  | mehrereNichtKonkurrierende
  | mehrereKonkurrierende
  deriving DecidableEq, Repr

/-- **§ 137c Abs 2 Satz 1:** Kann die Haftungserklärung eines Versicherers die Versicherung ersetzen? Nur bei einem oder mehreren nicht konkurrierenden Versicherern, uneingeschränkt, von
    einem Unternehmen, in dessen Namen der Vermittler handelt, und mindestens gleichwertig.
    * @key 10007517/p137c/abs2/satz1 -/
def haftungserklaerungGenuegt (tag : Datum) (k : Versichererkreis) (uneingeschraenkt vomVertretenen : Bool) (gleichwertig : Wertung) : Option Wertung :=
  seit fassung137b tag (
    Wertung.und (.ofBool (decide (k ≠ .mehrereKonkurrierende) && uneingeschraenkt && vomVertretenen)) gleichwertig)

/-- **§ 137c Abs 2 Satz 2:** Mehrere Unternehmen mit Haftungserklärung haften solidarisch, wo es keine direkte Zurechnung gibt. Gibt es eine, folgt daraus nichts.
    * @key 10007517/p137c/abs2/satz2 -/
def haftungSolidarisch (tag : Datum) (direkteZurechenbarkeit : Wertung) : Option Wertung :=
  seit fassung137b tag (match direkteZurechenbarkeit with | .nein => .ja | _ => .offen)

/-- **§ 137c Abs 3 Satz 1 und 2:** Anmeldung des Vermögensberaters (soweit er Versicherungen vermitteln darf) oder der Versicherungsvermittlung: Versicherungs- oder Haftungsnachweis, bei
    Kundengeldern getrennte Kundenkonten, bei Agenten jedes Agenturverhältnis samt Versicherungszweig.
    * @key 10007517/p137c/abs3/satz1
    * @key 10007517/p137c/abs3/satz2 -/
def anmeldungVermittlung (tag : Datum) (haftungNachgewiesen kundengelder kontenNachgewiesen agententaetigkeit jedesAgenturverhaeltnisAngegeben : Bool) : Option Bool :=
  seit fassung137b tag (
    haftungNachgewiesen && (!kundengelder || kontenNachgewiesen) && (!agententaetigkeit || jedesAgenturverhaeltnisAngegeben))

/-- **§ 137c Abs 3 Satz 3:** Beginn erst ab der Eintragung in das GISA.
    * @key 10007517/p137c/abs3/satz3 -/
def beginnVermittlung (tag : Datum) (eintragung : Option Datum) : Option Bool :=
  seit fassung137b tag (abEintragung tag eintragung)

/-- **§ 137c Abs 4:** § 92 GewO und §§ 158b bis 158i VersVG gelten (auch für sonstige Haftungsabsicherungen); der Umstand, der den Versicherungsschutz beendet, wirkt gegen Dritte erst zwei Monate
    nach der Anzeige an die Behörde (wie § 117 Abs 9, Paket 5).
    * @key 10007517/p137c/abs4/satz1
    * @key 10007517/p137c/abs4/satz2
    * @key 10007517/p137c/abs4/satz3 -/
def wirktGegenDritte (tag anzeigeBehoerde : Datum) : Option Bool :=
  seit fassung137b tag (Datum.lt (Datum.plusMonate anzeigeBehoerde 2) tag)

/-- **§ 137c Abs 5 Satz 1 bis 4:** Wegfall der Absicherung: unverzüglich Verfahren, § 361 Abs 2 gilt nicht, keine aufschiebende Wirkung, Entziehung längstens binnen zwei Monaten, wenn nicht
    unverzüglich neu nachgewiesen (Baustein aus `GewO/Vermoegensberatung136`).
    * @key 10007517/p137c/abs5/satz1
    * @key 10007517/p137c/abs5/satz2
    * @key 10007517/p137c/abs5/satz3
    * @key 10007517/p137c/abs5/satz4 -/
def entzugVermittlung (tag wegfall einleitung bescheid : Datum) (neueUnverzueglichNachgewiesen : Bool) : Option Entzug :=
  seit fassung137b tag (entzugBinnenZweiMonaten wegfall einleitung bescheid neueUnverzueglichNachgewiesen)

/-- **§ 137c Abs 5 Satz 5:** Bei einem im GISA vermerkten Auslandsstaat werden dessen Behörden von der Streichung unterrichtet.
    * @key 10007517/p137c/abs5/satz5 -/
def auslandUnterrichten (tag : Datum) (auslandstaetigkeitVermerkt streichung : Bool) : Option Bool :=
  seit fassung137b tag (auslandstaetigkeitVermerkt && streichung)

/-! ## §§ 137d und 137e: ins Ausland -/

/-- Wann ein österreichischer Vermittler im Ausland beginnen darf: ‚nach Ablauf von einem Monat nach der Mitteilung‘. Ob die Mitteilung des Vermittlers (Abs 1) oder die der
    Behörde an die Aufnahmestaaten gemeint ist, sagt der Satz nicht: Antworten beide gleich, gilt das, sonst `offen`; am letzten Tag des Monats ebenfalls. -/
def aufnahmeNachMitteilung (tag : Datum) (mitteilungVermittler mitteilungBehoerde : Option Datum) : Wertung :=
  let p (m : Option Datum) : Wertung := match m with
    | none => .nein
    | some d => let e := d.plusMonate 1
      if Datum.lt e tag then .ja else if Datum.lt tag e then .nein else .offen
  if p mitteilungVermittler = p mitteilungBehoerde then p mitteilungVermittler else .offen

/-- **§ 137d Abs 1 und § 137e Abs 1:** Wer erstmals tätig werden will, teilt das der Behörde mit (§ 137d: mit den Staaten, § 137e: mit den Daten des Abs 2).
    * @key 10007517/p137d/abs1/satz1
    * @key 10007517/p137d/abs1/satz2
    * @key 10007517/p137e/abs1 -/
def mitteilungspflichtVermittler (tag : Datum) (inOesterreichEingetragen erstmalsInAnderemStaat : Bool) : Option Bool :=
  seit fassung137b tag (inOesterreichEingetragen && erstmalsInAnderemStaat)

/-- Was die Behörde den Aufnahmestaaten zu nennen hat. -/
structure Weiterleitungsangaben where
  nameStandortGisa : Bool
  aufnahmestaaten : Bool
  kategorieUndUnternehmen : Bool
  versicherungszweige : Bool
  anschriftFuerUnterlagen : Bool
  leitungsperson : Bool
  deriving DecidableEq, Repr

/-- Der Weg. -/
inductive Freiheit137 where
  | dienstleistung
  | niederlassung
  deriving DecidableEq, Repr

/-- **§ 137d Abs 2 Z 1 bis 4 und § 137e Abs 2 Z 1 bis 6:** Sind die Angaben vollständig? Bei der Niederlassung kommen Anschrift und Leitungsperson dazu.
    * @key 10007517/p137d/abs2/z1
    * @key 10007517/p137d/abs2/z2
    * @key 10007517/p137d/abs2/z3
    * @key 10007517/p137d/abs2/z4
    * @key 10007517/p137e/abs2/z1
    * @key 10007517/p137e/abs2/z2
    * @key 10007517/p137e/abs2/z3
    * @key 10007517/p137e/abs2/z4
    * @key 10007517/p137e/abs2/z5
    * @key 10007517/p137e/abs2/z6 -/
def angabenWeiterleitung (tag : Datum) (f : Freiheit137) (a : Weiterleitungsangaben) : Option Bool :=
  seit fassung137b tag (
    a.nameStandortGisa && a.aufnahmestaaten && a.kategorieUndUnternehmen && a.versicherungszweige &&
    (decide (f = .dienstleistung) || (a.anschriftFuerUnterlagen && a.leitungsperson)))

/-- **§ 137d Abs 2 Satz 1 und § 137e Abs 2 Satz 1:** Die Behörde leitet innerhalb eines Monats weiter; bei der Niederlassung nur, wenn kein Entziehungsverfahren anhängig ist (§ 137c Abs 6).
    * @key 10007517/p137d/abs2/satz1
    * @key 10007517/p137d/abs2/s1/satz1
    * @key 10007517/p137e/abs2/satz1
    * @key 10007517/p137e/abs2/s1/satz1 -/
def behoerdeWeiterleitet (tag : Datum) (f : Freiheit137) (entziehungsverfahrenAnhaengig : Bool) (mitteilung weiterleitung : Datum) : Option Wertung :=
  seit fassung137b tag (
    if decide (f = .niederlassung) && entziehungsverfahrenAnhaengig then .offen
    else rechtzeitigMitOderOhneVerschiebung (mitteilung.plusMonate 1) weiterleitung)

/-- **§ 137d Abs 2 und § 137e Abs 2, Sätze 2 und 3:** Darf der Vermittler beginnen? Ein Monat nach der Mitteilung (`aufnahmeNachMitteilung`). Bei der Niederlassung mit anhängigem Entziehungs-
    verfahren wird nicht weitergeleitet; offen.
    * @key 10007517/p137d/abs2/s1/satz2
    * @key 10007517/p137d/abs2/s1/satz3
    * @key 10007517/p137e/abs2/s1/satz2
    * @key 10007517/p137e/abs2/s1/satz3 -/
def auslandAufnahme (tag : Datum) (f : Freiheit137) (entziehungsverfahrenAnhaengig : Bool) (mitteilungVermittler mitteilungBehoerde : Option Datum) : Option Wertung :=
  seit fassung137b tag (
    if decide (f = .niederlassung) && entziehungsverfahrenAnhaengig then .offen
    else aufnahmeNachMitteilung tag mitteilungVermittler mitteilungBehoerde)

/-- **§ 137e Abs 3:** Liegen die Voraussetzungen nach Abs 2 nicht vor, stellt die Behörde das binnen eines Monats mit Bescheid fest (Frist der Behörde).
    * @key 10007517/p137e/abs3 -/
def feststellungsbescheid137e (tag mitteilung bescheid : Datum) (voraussetzungenFehlen : Bool) : Option (Option Wertung) :=
  seit fassung137b tag (
    if voraussetzungenFehlen then some (rechtzeitigMitOderOhneVerschiebung (mitteilung.plusMonate 1) bescheid) else none)

/-- **§ 137d Abs 3 Satz 1 und § 137e Abs 4 Satz 1:** Änderungen meldet der Vermittler mindestens einen Monat vor deren Eintritt: zurückberechnete Frist gegenüber einer Behörde.
    * @key 10007517/p137d/abs3/satz1
    * @key 10007517/p137e/abs4/satz1 -/
def aenderungRechtzeitig (tag eintritt mitteilung : Datum) : Option Wertung :=
  seit fassung137b tag ((monatsfristRueckwaerts eintritt 1).rechtzeitig mitteilung.toTag)

/-- **§ 137d Abs 3 Satz 2 und § 137e Abs 4 Satz 2:** Die Behörde gibt Änderungen unverzüglich, spätestens einen Monat nach Eingang bekannt.
    * @key 10007517/p137d/abs3/satz2
    * @key 10007517/p137e/abs4/satz2 -/
def aenderungBekanntgabe (tag eingang bekanntgabe : Datum) : Option Wertung :=
  seit fassung137b tag (rechtzeitigMitOderOhneVerschiebung (eingang.plusMonate 1) bekanntgabe)

/-! ## § 138 -/

/-- **§ 138 Abs 1:** Wie viel Honorar für die Beratung darf verlangt werden (Cent)? Nur, was vorweg im Einzelnen vereinbart ist; kommt in derselben Sache ein Versicherungsvertrag zustande,
    entfällt der Anspruch in Höhe der Provision (im Zweifel der ortsüblichen). Nie weniger als null.
    * @key 10007517/p138/abs1/satz1
    * @key 10007517/p138/abs1/satz2
    * @key 10007517/p138/abs1/satz3 -/
def honorarAnspruch (tag : Datum) (vorwegImEinzelnenVereinbart : Bool) (honorarCent : Nat) (vertragInDerselbenSache : Bool) (provisionCent : Option Nat)
    (ortsueblicheProvisionCent : Nat) : Option Nat :=
  seit fassung137b tag (
    if !vorwegImEinzelnenVereinbart then 0
    else if vertragInDerselbenSache then honorarCent - provisionCent.getD ortsueblicheProvisionCent else honorarCent)

/-- Die Geldwege. -/
inductive Geld138 where
  /-- Vom Kunden für den Versicherer. -/
  | vomKundenFuerVersicherer
  /-- Vom Versicherer für den Kunden. -/
  | vomVersichererFuerKunden
  | bargeldEntgegengenommen
  | anderes
  deriving DecidableEq, Repr

/-- **§ 138 Abs 2:** Geld zwischen Kunde und Versicherer läuft über getrennte Kundenkonten bei einem Kreditinstitut; Bargeld ist unverzüglich dort einzuzahlen.
    * @key 10007517/p138/abs2/satz1
    * @key 10007517/p138/abs2/satz2 -/
def geldweg (tag : Datum) (g : Geld138) (ueberGetrennteKundenkontenBzwSofortEingezahlt : Bool) : Option Erlaubnis :=
  seit fassung137b tag (
    match g with
    | .anderes => .nichtGeregelt
    | _ => if ueberGetrennteKundenkontenBzwSofortEingezahlt then .gestattet else .verboten)

/-- **§ 137b Abs 6 Satz 2:** Die zur Versicherungsvermittlung Berechtigten führen die nötigen Aufzeichnungen, halten sie evident und ermöglichen bei Bedarf die Überprüfung.
    Für andere regelt der Satz nichts.
    * @key 10007517/p137b/abs6/satz2 -/
def aufzeichnungspflicht137b (tag : Datum) (berechtigt gefuehrt evidentGehalten bedarfNachUeberpruefung ueberpruefungErmoeglicht : Bool) : Option (Aussage Bool) :=
  seit fassung137b tag (
    if !berechtigt then .nichtGeregelt
    else .gilt (gefuehrt && evidentGehalten && (!bedarfNachUeberpruefung || ueberpruefungErmoeglicht)))

/-- Die Nebenrechte des § 138 Abs 3. -/
inductive Nebengeschaeft where
  | bausparvertrag
  | leasingBeweglicherSachen
  | andere
  deriving DecidableEq, Repr

/-- **§ 138 Abs 3 Satz 1:** Versicherungsvermittler dürfen auch Bauspar- und Leasingverträge über bewegliche Sachen vermitteln.
    * @key 10007517/p138/abs3/satz1 -/
def nebengeschaefte (tag : Datum) (n : Nebengeschaeft) : Option Berechtigung :=
  seit fassung137b tag (match n with | .andere => .ausDieserStelleNicht | _ => .nebenrecht)

/-- **§ 138 Abs 5 Satz 2 und 3:** Das Recht eines Nebengewerbes oder einer Nebentätigkeit endet mit der Haupttätigkeit, und das ist anzuzeigen. Die §§ 85 und 86 (Paket 4) gelten
    zusätzlich; endet die Haupttätigkeit nicht, sagt dieser Satz nichts.
    * @key 10007517/p138/abs5/satz2
    * @key 10007517/p138/abs5/satz3 -/
def nebenrechtEndet (tag : Datum) (haupttaetigkeitBeendet : Bool) : Option Wertung :=
  seit fassung137b tag (if haupttaetigkeitBeendet then .ja else .offen)

/-- **§ 138 Abs 6:** Jede Änderung der im GISA (Versicherungs- und Kreditvermittlerregister) geführten Daten ist der Behörde unverzüglich anzuzeigen; Änderungen anderer
    Daten erfasst der Satz nicht.
    * @key 10007517/p138/abs6 -/
def anzeigepflichtGisa (tag : Datum) (imRegisterGefuehrt geaendert : Bool) : Option Bool := seit fassung137b tag (imRegisterGefuehrt && geaendert)

/-! ## Sätze -/

def tag0 : Datum := ⟨2026, 12, 25⟩

theorem eignung_und_einsatz :
    fachlicheEignung tag0 .direktMitwirkenderBeschaeftigter ⟨.nein, false, true⟩ = some .ja ∧
    fachlicheEignung tag0 .einzelunternehmer ⟨.nein, false, true⟩ = some .nein ∧
    fachlicheEignung tag0 .leitungMassgeblich ⟨.offen, true, false⟩ = some .ja ∧
    fachlicheEignung tag0 .direktMitwirkenderBeschaeftigter ⟨.offen, false, false⟩ = some .offen ∧
    fachlicheEignung tag0 .anderer ⟨.ja, true, true⟩ = some .offen ∧
    einsetzbar137b tag0 .leitungMassgeblich .ja = some .verboten ∧ einsetzbar137b tag0 .direktMitwirkenderBeschaeftigter .nein = some .gestattet ∧
    einsetzbar137b tag0 .einzelunternehmer .ja = some .nichtGeregelt ∧ einsetzbar137b tag0 .anderer .ja = some .nichtGeregelt ∧
    euVermittlerDarfTaetig tag0 true false true = some .verboten ∧ euVermittlerDarfTaetig tag0 true true true = some .gestattet ∧
    euVermittlerDarfTaetig tag0 true true false = some .offen ∧ euVermittlerDarfTaetig tag0 false true true = some .nichtGeregelt := by decide

theorem schulung_137b :
    schulung137b tag0 .gewerbe 2026 2027 15 = some .erfuellt ∧ schulung137b tag0 .gewerbe 2026 2027 14 = some .nichtErfuellt ∧
    schulung137b tag0 .nebentaetigkeit 2026 2027 5 = some .erfuellt ∧ schulung137b tag0 .nebentaetigkeit 2026 2027 4 = some .nichtErfuellt ∧
    schulung137b tag0 .vermoegensberater 2026 2027 19 = some .nichtErfuellt ∧ schulung137b tag0 .gewerbe 2026 2026 0 = some .nochNichtVerlangt ∧
    schulungsnachweis137b ⟨2031, 3, 1⟩ ⟨2026, 3, 1⟩ = some true := by decide +kernel

/-- Vermögensberater: § 137b und § 136a Abs 6 geben dieselbe Antwort. -/
theorem schulung_wie_136a (ej j s : Nat) :
    schulung137b tag0 .vermoegensberater ej j s = schulungVermoegensberater tag0 ej j s none false := by
  have h1 : Datum.le fassung137b tag0 = true := by decide
  have h2 : Datum.le fassung136a tag0 = true := by decide
  simp [schulung137b, schulungVermoegensberater, seit, h1, h2, mindeststunden]

theorem mindestsummen_nach_stichtag :
    mindestsummen137c ⟨2020, 6, 11⟩ = some ⟨125000000, 185000000⟩ ∧ mindestsummen137c ⟨2020, 6, 12⟩ = some ⟨130038000, 192456000⟩ ∧
    mindestsummen137c ⟨2024, 10, 8⟩ = some ⟨130038000, 192456000⟩ ∧ mindestsummen137c ⟨2024, 10, 9⟩ = some ⟨156461000, 231561000⟩ ∧
    mindestsummen137c ⟨2019, 1, 27⟩ = none := by decide

def police : Police137c := ⟨156461000, 231561000, true, true, true, true, false, true⟩

theorem versicherung_genuegt_137c :
    versicherung137c tag0 true police = some true ∧ versicherung137c tag0 true { police with summeJeFall := 156460999 } = some false ∧
    versicherung137c tag0 true { police with summeJeJahr := 231560999 } = some false ∧
    versicherung137c tag0 true { police with gemeinschaftsweit := false } = some false ∧
    versicherung137c tag0 true { police with versichererInOesterreichBefugt := false } = some false ∧
    versicherung137c tag0 true { police with oesterreichischesRecht := false } = some false ∧
    versicherung137c tag0 true { police with gerichtsstandOesterreich := false } = some false ∧
    versicherung137c tag0 true { police with nachdeckungZeitlichBegrenzt := true } = some false ∧
    versicherung137c tag0 false { police with nachdeckungZeitlichBegrenzt := true } = some true ∧
    versicherung137c tag0 true { police with nachdeckungsNachweis := false } = some false := by decide

theorem haftungserklaerung :
    haftungserklaerungGenuegt tag0 .nurEiner true true .ja = some .ja ∧ haftungserklaerungGenuegt tag0 .mehrereNichtKonkurrierende true true .ja = some .ja ∧
    haftungserklaerungGenuegt tag0 .mehrereKonkurrierende true true .ja = some .nein ∧ haftungserklaerungGenuegt tag0 .nurEiner false true .ja = some .nein ∧
    haftungserklaerungGenuegt tag0 .nurEiner true false .ja = some .nein ∧ haftungserklaerungGenuegt tag0 .nurEiner true true .offen = some .offen ∧
    haftungSolidarisch tag0 .nein = some .ja ∧ haftungSolidarisch tag0 .ja = some .offen ∧
    anmeldungVermittlung tag0 true true false false false = some false ∧ anmeldungVermittlung tag0 true false false true false = some false ∧
    anmeldungVermittlung tag0 true true true true true = some true ∧ anmeldungVermittlung tag0 false false false false false = some false ∧
    beginnVermittlung tag0 none = some false ∧ beginnVermittlung tag0 (some ⟨2026, 12, 25⟩) = some true := by decide

theorem nachhaftung_und_entzug :
    wirktGegenDritte ⟨2027, 3, 10⟩ ⟨2027, 1, 10⟩ = some false ∧ wirktGegenDritte ⟨2027, 3, 11⟩ ⟨2027, 1, 10⟩ = some true ∧
    entzugVermittlung ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 4⟩ false = some (.entzugInDerFrist .ja) ∧
    entzugVermittlung ⟨2027, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 4⟩ true = some .offen ∧
    auslandUnterrichten tag0 true true = some true ∧ auslandUnterrichten tag0 false true = some false ∧ auslandUnterrichten tag0 true false = some false := by
  decide +kernel

/-- Mitteilung des Vermittlers am 4. Jänner 2027, der Behörde am 2. Februar: am 3. Februar erst nach der einen Lesart; am 3. März nach beiden. -/
theorem ausland_vermittler :
    mitteilungspflichtVermittler tag0 true true = some true ∧ mitteilungspflichtVermittler tag0 true false = some false ∧
    mitteilungspflichtVermittler tag0 false true = some false ∧
    auslandAufnahme ⟨2027, 2, 5⟩ .dienstleistung false (some ⟨2027, 1, 4⟩) (some ⟨2027, 2, 2⟩) = some .offen ∧
    auslandAufnahme ⟨2027, 3, 3⟩ .dienstleistung false (some ⟨2027, 1, 4⟩) (some ⟨2027, 2, 2⟩) = some .ja ∧
    auslandAufnahme ⟨2027, 1, 20⟩ .dienstleistung false (some ⟨2027, 1, 4⟩) (some ⟨2027, 2, 2⟩) = some .nein ∧
    auslandAufnahme ⟨2027, 3, 3⟩ .niederlassung true (some ⟨2027, 1, 4⟩) (some ⟨2027, 2, 2⟩) = some .offen ∧
    behoerdeWeiterleitet tag0 .niederlassung true ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ = some .offen ∧
    behoerdeWeiterleitet tag0 .dienstleistung true ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ = some .ja ∧
    behoerdeWeiterleitet tag0 .niederlassung false ⟨2027, 1, 4⟩ ⟨2027, 2, 5⟩ = some .nein ∧
    angabenWeiterleitung tag0 .dienstleistung ⟨true, true, true, true, false, false⟩ = some true ∧
    angabenWeiterleitung tag0 .niederlassung ⟨true, true, true, true, false, false⟩ = some false ∧
    angabenWeiterleitung tag0 .niederlassung ⟨true, true, true, true, true, true⟩ = some true ∧
    angabenWeiterleitung tag0 .dienstleistung ⟨false, true, true, true, true, true⟩ = some false ∧
    feststellungsbescheid137e tag0 ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ true = some (some .ja) ∧
    feststellungsbescheid137e tag0 ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ false = some none := by decide +kernel

theorem aenderungsfristen :
    aenderungRechtzeitig tag0 ⟨2027, 3, 1⟩ ⟨2027, 1, 20⟩ = some .ja ∧ aenderungRechtzeitig tag0 ⟨2027, 3, 1⟩ ⟨2027, 2, 15⟩ = some .nein ∧
    aenderungRechtzeitig tag0 ⟨2027, 3, 15⟩ ⟨2027, 2, 15⟩ = some .ja ∧ aenderungRechtzeitig tag0 ⟨2027, 3, 15⟩ ⟨2027, 2, 16⟩ = some .nein ∧
    aenderungBekanntgabe tag0 ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ = some .ja ∧ aenderungBekanntgabe tag0 ⟨2027, 1, 4⟩ ⟨2027, 2, 5⟩ = some .nein := by decide +kernel

theorem honorar_und_geld :
    honorarAnspruch tag0 false 20000 false none 0 = some 0 ∧ honorarAnspruch tag0 true 20000 false (some 5000) 0 = some 20000 ∧
    honorarAnspruch tag0 true 20000 true (some 5000) 9000 = some 15000 ∧ honorarAnspruch tag0 true 20000 true none 9000 = some 11000 ∧
    honorarAnspruch tag0 true 20000 true (some 30000) 0 = some 0 ∧
    geldweg tag0 .vomKundenFuerVersicherer false = some .verboten ∧ geldweg tag0 .vomVersichererFuerKunden true = some .gestattet ∧
    geldweg tag0 .bargeldEntgegengenommen false = some .verboten ∧ geldweg tag0 .anderes false = some .nichtGeregelt ∧
    nebengeschaefte tag0 .bausparvertrag = some .nebenrecht ∧ nebengeschaefte tag0 .leasingBeweglicherSachen = some .nebenrecht ∧
    nebengeschaefte tag0 .andere = some .ausDieserStelleNicht ∧ nebenrechtEndet tag0 true = some .ja ∧ nebenrechtEndet tag0 false = some .offen ∧
    anzeigepflichtGisa tag0 true true = some true ∧ anzeigepflichtGisa tag0 false true = some false ∧ anzeigepflichtGisa tag0 true false = some false := by decide

/-- Jede Bedingung der Aufzeichnungs- und der Fortbildungsregel allein. -/
theorem aufzeichnungen_und_institutionen :
    aufzeichnungspflicht137b tag0 true true true true true = some (.gilt true) ∧ aufzeichnungspflicht137b tag0 true true true false false = some (.gilt true) ∧
    aufzeichnungspflicht137b tag0 true false true false false = some (.gilt false) ∧ aufzeichnungspflicht137b tag0 true true false false false = some (.gilt false) ∧
    aufzeichnungspflicht137b tag0 true true true true false = some (.gilt false) ∧ aufzeichnungspflicht137b tag0 false true true true true = some .nichtGeregelt ∧
    haelfteBeiUnabhaengigen137b tag0 .einzelunternehmer 15 8 = some (.gilt true) ∧ haelfteBeiUnabhaengigen137b tag0 .leitungMassgeblich 15 7 = some (.gilt false) ∧
    haelfteBeiUnabhaengigen137b tag0 .leitungMassgeblich 20 10 = some (.gilt true) ∧
    haelfteBeiUnabhaengigen137b tag0 .direktMitwirkenderBeschaeftigter 15 0 = some .nichtGeregelt ∧ haelfteBeiUnabhaengigen137b tag0 .anderer 15 0 = some .nichtGeregelt := by decide

/-- Die Entziehung nach dem Wegfall ist überall gleich beantwortet: hier, bei den Vertretungsverhältnissen (§ 136a Abs 5), bei den Immobilientreuhändern (§ 117) und beim
    Baumeister (§ 99); die Ergebnistypen unterscheiden sich, die Werte nicht. -/
theorem entzug_ueberall_gleich (w e b : Datum) (neu : Bool) :
    entzugVermittlung tag0 w e b neu = some (entzugBinnenZweiMonaten w e b neu) ∧
    Vermoegensberatung136.vertreterEntzug tag0 w e b neu = some (entzugBinnenZweiMonaten w e b neu) ∧
    Immobilien117.entzug tag0 w e b neu = some (match entzugBinnenZweiMonaten w e b neu with | .offen => .offen | .entzugInDerFrist x => .entzugInDerFrist x) ∧
    Baumeister99.entzugInDerFrist tag0 w e b neu = some (match entzugBinnenZweiMonaten w e b neu with | .offen => .gilt .offen | .entzugInDerFrist x => .gilt x) := by
  cases neu <;> exact ⟨rfl, rfl, rfl, rfl⟩

theorem fassungsgrenzen_137b_138 :
    nebengeschaefte ⟨2019, 1, 27⟩ .andere = none ∧ (nebengeschaefte ⟨2019, 1, 28⟩ .andere).isSome = true := by decide

/-- Jede Funktion antwortet ab dem Beginn ihrer Fassung und am Tag davor nicht. -/
theorem grenztage_pflichten :
    (haftungserklaerungGenuegt ⟨2019, 1, 27⟩ .nurEiner true true .ja).isNone = true ∧ (haftungserklaerungGenuegt ⟨2019, 1, 28⟩ .nurEiner true true .ja).isSome = true ∧
    (haftungSolidarisch ⟨2019, 1, 27⟩ .nein).isNone = true ∧ (haftungSolidarisch ⟨2019, 1, 28⟩ .nein).isSome = true ∧
    (anmeldungVermittlung ⟨2019, 1, 27⟩ true true true true true).isNone = true ∧ (anmeldungVermittlung ⟨2019, 1, 28⟩ true true true true true).isSome = true ∧
    (beginnVermittlung ⟨2019, 1, 27⟩ none).isNone = true ∧ (beginnVermittlung ⟨2019, 1, 28⟩ none).isSome = true ∧
    (wirktGegenDritte ⟨2019, 1, 27⟩ ⟨2019, 1, 1⟩).isNone = true ∧ (wirktGegenDritte ⟨2019, 1, 28⟩ ⟨2019, 1, 1⟩).isSome = true ∧
    (entzugVermittlung ⟨2019, 1, 27⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 4⟩ false).isNone = true ∧ (entzugVermittlung ⟨2019, 1, 28⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 3, 4⟩ false).isSome = true ∧
    (auslandUnterrichten ⟨2019, 1, 27⟩ true true).isNone = true ∧ (auslandUnterrichten ⟨2019, 1, 28⟩ true true).isSome = true ∧
    (mitteilungspflichtVermittler ⟨2019, 1, 27⟩ true true).isNone = true ∧ (mitteilungspflichtVermittler ⟨2019, 1, 28⟩ true true).isSome = true ∧
    (angabenWeiterleitung ⟨2019, 1, 27⟩ .niederlassung ⟨true, true, true, true, true, true⟩).isNone = true ∧ (angabenWeiterleitung ⟨2019, 1, 28⟩ .niederlassung ⟨true, true, true, true, true, true⟩).isSome = true ∧
    (behoerdeWeiterleitet ⟨2019, 1, 27⟩ .dienstleistung false ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩).isNone = true ∧ (behoerdeWeiterleitet ⟨2019, 1, 28⟩ .dienstleistung false ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩).isSome = true ∧
    (auslandAufnahme ⟨2019, 1, 27⟩ .dienstleistung false none none).isNone = true ∧ (auslandAufnahme ⟨2019, 1, 28⟩ .dienstleistung false none none).isSome = true ∧
    (feststellungsbescheid137e ⟨2019, 1, 27⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ true).isNone = true ∧ (feststellungsbescheid137e ⟨2019, 1, 28⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ true).isSome = true ∧
    (aenderungRechtzeitig ⟨2019, 1, 27⟩ ⟨2027, 3, 1⟩ ⟨2027, 1, 20⟩).isNone = true ∧ (aenderungRechtzeitig ⟨2019, 1, 28⟩ ⟨2027, 3, 1⟩ ⟨2027, 1, 20⟩).isSome = true ∧
    (aenderungBekanntgabe ⟨2019, 1, 27⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩).isNone = true ∧ (aenderungBekanntgabe ⟨2019, 1, 28⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩).isSome = true ∧
    (honorarAnspruch ⟨2019, 1, 27⟩ false 0 false none 0).isNone = true ∧ (honorarAnspruch ⟨2019, 1, 28⟩ false 0 false none 0).isSome = true ∧
    (geldweg ⟨2019, 1, 27⟩ .anderes false).isNone = true ∧ (geldweg ⟨2019, 1, 28⟩ .anderes false).isSome = true ∧
    (nebenrechtEndet ⟨2019, 1, 27⟩ true).isNone = true ∧ (nebenrechtEndet ⟨2019, 1, 28⟩ true).isSome = true ∧
    (anzeigepflichtGisa ⟨2019, 1, 27⟩ true true).isNone = true ∧ (anzeigepflichtGisa ⟨2019, 1, 28⟩ true true).isSome = true ∧
    (haelfteBeiUnabhaengigen137b ⟨2019, 1, 27⟩ .einzelunternehmer 15 8).isNone = true ∧ (haelfteBeiUnabhaengigen137b ⟨2019, 1, 28⟩ .einzelunternehmer 15 8).isSome = true ∧
    (aufzeichnungspflicht137b ⟨2019, 1, 27⟩ true true true true true).isNone = true ∧ (aufzeichnungspflicht137b ⟨2019, 1, 28⟩ true true true true true).isSome = true := by decide +kernel

/-- Der letzte Tag des Monats; fehlende Mitteilungen; anhängiges Verfahren nur bei der Niederlassung. -/
theorem aufnahme_raender :
    auslandAufnahme ⟨2027, 2, 3⟩ .dienstleistung false (some ⟨2027, 1, 4⟩) (some ⟨2027, 1, 4⟩) = some .nein ∧
    auslandAufnahme ⟨2027, 2, 4⟩ .dienstleistung false (some ⟨2027, 1, 4⟩) (some ⟨2027, 1, 4⟩) = some .offen ∧
    auslandAufnahme ⟨2027, 2, 5⟩ .dienstleistung false (some ⟨2027, 1, 4⟩) (some ⟨2027, 1, 4⟩) = some .ja ∧
    auslandAufnahme tag0 .dienstleistung false none none = some .nein ∧
    auslandAufnahme ⟨2027, 3, 3⟩ .dienstleistung true (some ⟨2027, 1, 4⟩) (some ⟨2027, 1, 4⟩) = some .ja ∧
    auslandAufnahme ⟨2027, 3, 3⟩ .niederlassung false (some ⟨2027, 1, 4⟩) (some ⟨2027, 1, 4⟩) = some .ja ∧
    angabenWeiterleitung tag0 .niederlassung ⟨true, true, true, true, true, false⟩ = some false := by decide +kernel

/-- Ein Monat für den Feststellungsbescheid. -/
theorem bescheid_nach_einem_monat :
    feststellungsbescheid137e tag0 ⟨2027, 1, 4⟩ ⟨2027, 2, 5⟩ true = some (some .nein) := by decide +kernel

end AustrianLawLean.GewO.VersicherungsvermittlerPflichten137b
