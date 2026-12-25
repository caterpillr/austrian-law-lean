import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.NO.PolitischExponiert
import AustrianLawLean.WiEReG.Eigentuemer

/-!
# Gewerbeordnung: Welche Betriebe auf Geldwäsche achten müssen und was diese Begriffe bedeuten (§§ 365m, 365m1, 365n, 365n1 GewO 1994)

Nicht jeder Gewerbetreibende muss Kunden auf Geldwäsche prüfen. Es trifft Händler bei Barzahlungen ab 10 000 Euro, den Kunsthandel, Immobilienmakler, manche Beratungs- und Büroservice-Dienste und viele
Versicherungsvermittler. Wer betroffen ist, muss die Risiken bewerten und interne Regeln und Kontrollen haben. ‚Politisch exponierte Person‘ heißt: jemand mit einem hohen öffentlichen Amt; auch die Familie und
enge Geschäftspartner zählen.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 365m (`NOR40266353`), § 365n (`NOR40266355`), § 365n1 (`NOR40266356`) seit 14. Dezember 2024,
§ 365m1 (`NOR40272181`) seit 1. November 2025. Die Verordnung (EU) 2024/1624 gilt erst ab 10. Juli 2027 und ist nicht Gegenstand dieses Moduls.

Zitate:
* **§ 365m GewO 1994:**
  * § 365m Satz 1: „Die §§ 365m1 bis 365z dienen der Umsetzung der Richtlinie (EU) 2015/849 zur Verhinderung der Nutzung des Finanzsystems zum Zwecke der Geldwäsche und der Terrorismusfinanzierung, zur Änderung der Verordnung (EU) Nr. 648/2012 und zur Aufhebung der Richtlinie 2005/60/EG und der Richtlinie 2006/70/EG, ABl. Nr. L 141 vom 05.06.2015 S. 73 in der Fassung der Richtlinie (EU) 2018/843 zur Änderung der Richtlinie (EU) 2015/849 zur Verhinderung der Nutzung des Finanzsystems zum Zwecke der Geldwäsche und der Terrorismusfinanzierung und zur Änderung der Richtlinien 2009/138/EG und 2013/36/EU, ABl. Nr. L 156 vom 19.06.2018 S. 43 ( … Geldwäsche-RL … ) sowie im Sinne der Erwägungsgründe der genannten Richtlinien auch der Empfehlungen der Arbeitsgruppe … Financial Action Task Force … (FATF) auf dem Gebiet der Bekämpfung der Geldwäsche und der Terrorismusfinanzierung.“
  * § 365m Satz 2: „Die Behörde hat die Einhaltung der Vorschriften dieses Bundesgesetzes durch Gewerbetreibende im Sinne des § 365m1 mit dem Ziel zu überwachen, die Nutzung des Finanzsystems zum Zwecke der Geldwäscherei und der Terrorismusfinanzierung sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung zu verhindern.“
* **§ 365m1 GewO 1994:**
  * § 365m1 Abs 1 Satz 1: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft ist ermächtigt, durch Verordnung“
  * § 365m1 Abs 1 Z 1: „diejenigen Regelungen zu erlassen, die notwendig sind, um allfällige weitere Durchführungsmaßnahmen der Europäischen Kommission insbesondere im Sinne der Art. 9 Abs. 2 und Art. 45 Abs. 7 der Geldwäsche-RL umzusetzen,“
  * § 365m1 Abs 1 Z 2: „in Übereinstimmung mit dem risikobasierten Ansatz den Geltungsbereich der Bestimmungen dieses Abschnittes ganz oder teilweise auf Berufe oder Unternehmenskategorien dieses Bundesgesetzes auszudehnen, die zwar keine Gewerbetreibenden gemäß Abs. 2 sind, jedoch diesem Bundesgesetz unterliegende Tätigkeiten ausüben, bei denen es besonders wahrscheinlich ist, dass diese für Zwecke der Geldwäsche oder der Terrorismusfinanzierung genutzt werden; der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat eine solche Ausdehnung der Europäischen Kommission mitzuteilen,“
  * § 365m1 Abs 1 Z 3: „Empfehlungen der Europäischen Kommission im Sinne des Art. 6 Abs. 4 der Geldwäsche-RL umzusetzen.“
  * § 365m1 Abs 2 Satz 1: „Die Bestimmungen dieses Abschnitts gelten für folgende Gewerbetreibende, und zwar sowohl für natürliche als auch für juristische Personen sowie eingetragene Personengesellschaften:“
  * § 365m1 Abs 2 Z 1 lit a: „Handelsgewerbetreibende einschließlich Versteigerer, soweit sie Zahlungen von mindestens 10 000 Euro in bar tätigen oder entgegennehmen, unabhängig davon, ob die Transaktion in einem einzigen Vorgang oder in mehreren Vorgängen, zwischen denen eine Verbindung besteht oder zu bestehen scheint, getätigt wird;“
  * § 365m1 Abs 2 Z 1 lit b: „Handelsgewerbetreibende, die mit Kunstwerken handeln oder beim Handel mit Kunstwerken als Vermittler tätig werden, auch Kunstgalerien und Auktionshäuser, sofern sich der Wert einer Transaktion oder einer Reihe verbundener Transaktionen auf 10 000 Euro oder mehr beläuft;“
  * § 365m1 Abs 2 Z 1 lit c: „Gewerbetreibende, die Kunstwerke lagern, mit Kunstwerken handeln oder beim Handel mit Kunstwerken als Vermittler tätig werden, wenn dies durch Freihäfen ausgeführt wird, sofern sich der Wert einer Transaktion oder einer Reihe verbundener Transaktionen auf 10 000 Euro oder mehr beläuft;“
  * § 365m1 Abs 2 Z 2: „Immobilienmakler, insbesondere im Hinblick sowohl auf Käufer als auch auf Verkäufer bzw. sowohl auf Mieter als auch auf Vermieter, aber nur in Bezug auf Transaktionen, bei denen sich die monatliche Miete auf 10 000 Euro oder mehr beläuft;“
  * § 365m1 Abs 2 Z 3 Satz 1: „Unternehmensberater einschließlich der Unternehmensorganisation oder hinsichtlich der im Folgenden unter lit. c genannten Tätigkeiten auch sonstige Gewerbetreibende, wie insbesondere Berechtigte hinsichtlich Büroarbeiten und Büroservice, bei der Erbringung folgender Dienstleistungen für Gesellschaften oder Treuhandschaften:“
  * § 365m1 Abs 2 Z 3 lit a: „Gründung von Gesellschaften oder anderen juristischen Personen oder“
  * § 365m1 Abs 2 Z 3 lit b: „Ausübung der Leitungs- oder Geschäftsführungsfunktion einer Gesellschaft, der Funktion eines Gesellschafters einer Personengesellschaft oder einer vergleichbaren Funktion bei einer anderen juristischen Person oder Bestellung einer anderen Person für die zuvor genannten Funktionen oder“
  * § 365m1 Abs 2 Z 3 lit c: „Bereitstellung eines Sitzes, einer Geschäfts-, Verwaltungs- oder Postadresse und anderer damit zusammenhängender Dienstleistungen für eine Gesellschaft, eine Personengesellschaft oder eine andere juristische Person oder rechtsgeschäftliche Vereinbarung oder“
  * § 365m1 Abs 2 Z 3 lit d: „Ausübung der Funktion eines Treuhänders einer Treuhandschaft oder einer ähnlichen rechtsgeschäftlichen Vereinbarung oder Bestellung einer anderen Person für die zuvor genannten Funktionen oder“
  * § 365m1 Abs 2 Z 3 lit e: „Ausübung der Funktion eines nominellen Anteilseigners für eine andere Person, bei der es sich nicht um eine auf einem geregelten Markt notierte Gesellschaft handelt, die dem Unionsrecht entsprechenden Offenlegungsanforderungen oder gleichwertigen internationalen Standards unterliegt, oder Bestellung einer anderen Person für die zuvor genannten Funktionen oder“
  * § 365m1 Abs 2 Z 4 Satz 1: „Versicherungsvermittler im Sinne des § 137 Abs. 2, wenn diese im Zusammenhang mit Lebensversicherungen und anderen Dienstleistungen mit Anlagezweck tätig werden; ausgenommen hievon sind Versicherungsvermittler in der Form Versicherungsagent, die weder Prämien noch für Kunden bestimmte Beträge in Empfang nehmen und“
  * § 365m1 Abs 2 Z 4 lit a: „keine Versicherungsprodukte vermitteln, die zueinander in Konkurrenz stehen, oder“
  * § 365m1 Abs 2 Z 4 lit b: „nebengewerblich (§ 376 Z 18 Abs. 11) oder in Nebentätigkeit (§ 137 Abs. 3) tätig werden..“
  * § 365m1 Abs 3 Satz 1: „Die Geldwäschemeldestelle nimmt Verdachtsmeldungen gemäß den §§ 365t bis 365z entgegen.“
  * § 365m1 Abs 3 Satz 2: „Für alle anderen nicht direkt der Geldwäschemeldestelle zugewiesenen behördlichen Aufgaben, insbesondere die laufende Überwachung und Sicherstellung der Einhaltung der Bestimmungen dieses Abschnitts durch die Gewerbetreibenden einschließlich der Sanktionierung von Verstößen gegen diese Bestimmungen, ist die Behörde (§ 333) zuständig.“
  * § 365m1 Abs 3 Satz 3: „Die Behörde hat die Einhaltung der Bestimmungen auf risikoorientierter Grundlage wirksam zu überwachen und die erforderlichen Maßnahmen zu treffen, um deren Einhaltung sicherzustellen.“
  * § 365m1 Abs 3 Satz 4: „Dabei kommen ihr alle zur Wahrnehmung ihrer Aufgaben angemessenen Befugnisse und Mittel zu, einschließlich der Möglichkeit, alle Auskünfte im Bezug auf die Überwachung der einschlägigen Vorschriften zu verlangen und Kontrollen und Prüfungen vor Ort durchzuführen (§ 338).“
  * § 365m1 Abs 4 Satz 1: „Hat ein Gewerbetreibender seinen Hauptsitz in einem anderen Mitgliedstaat der EU oder Vertragsstaat des EWR und im Bundesgebiet einen Standort oder weitere Betriebsstätten, so hat die Behörde mit den zuständigen Behörden des Mitgliedstaats, in dem der Verpflichtete seinen Hauptsitz hat, zusammenzuarbeiten, um eine wirksame Aufsicht zu gewährleisten.“
  * § 365m1 Abs 4 Satz 2: „Bei Versicherungsvermittlern (§ 365m1 Abs. 2 Z 4), die Teil einer Gruppe sind, gilt dies auch im Hinblick auf die Behörden eines anderen Mitgliedstaates der EU oder eines anderen Vertragsstaats des EWR, in dem das Mutterunternehmen niedergelassen ist.“
  * § 365m1 Abs 5 Satz 1: „Die Behörde hat bei der Aufsicht nach einem risikobasierten Ansatz vorzugehen und hat“
  * § 365m1 Abs 5 Z 1: „ein klares Verständnis der in Österreich vorhandenen Risiken von Geldwäsche und Terrorismusfinanzierung sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung zu entwickeln,“
  * § 365m1 Abs 5 Z 2: „sich hinsichtlich der Häufigkeit und Intensität von Prüfungen von Gewerbetreibenden vor Ort an deren Risikoprofil und den vorhandenen Risiken von Geldwäsche und Terrorismusfinanzierung sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung zu orientieren.“
  * § 365m1 Abs 5 Schlussteil: „Der Gewerbetreibende hat der Behörde vor Ort Zugang zu allen relevanten Informationen über die besonderen nationalen und internationalen Risiken im Zusammenhang mit seinen Kunden, Produkten und Dienstleistungen zu gewähren.“
  * § 365m1 Abs 6 Satz 1: „Die von den Europäischen Aufsichtsbehörden gemäß“
  * § 365m1 Abs 6 Z 1: „Art. 16 der Verordnung (EU) Nr. 1093/2010 zur Errichtung einer Europäischen Aufsichtsbehörde (Europäische Bankenaufsichtsbehörde), zur Änderung des Beschlusses Nr. 716/2009/EG und zur Aufhebung des Beschlusses 2009/78/EG der Kommission, ABl. Nr. L 331 vom 15.12.2010 S. 12, zuletzt geändert durch die Richtlinie 2015/2366, ABl. Nr. L 337 vom 23.12.2015 S. 35,“
  * § 365m1 Abs 6 Z 2: „Art. 16 der Verordnung (EU) Nr. 1094/2010 zur Errichtung einer Europäischen Aufsichtsbehörde (Europäische Aufsichtsbehörde für das Versicherungswesen und die betriebliche Altersversorgung), zur Änderung des Beschlusses Nr. 716/2009/EG und zur Aufhebung des Beschlusses 2009/79/EG der Kommission, ABl. Nr. L 331 vom 24.11.2010 S. 48, zuletzt geändert durch die Verordnung (EU) Nr. 258/2014, ABl. Nr. L 105 vom 08.04.2014 S. 1, und“
  * § 365m1 Abs 6 Z 3: „Art. 16 der Verordnung (EU) Nr. 1095/2010 zur Errichtung einer Europäischen Aufsichtsbehörde (Europäische Wertpapier- und Marktaufsichtsbehörde), zur Änderung des Beschlusses Nr. 716/2009/EG und zur Aufhebung des Beschlusses 2009/77/EG der Kommission, ABl. Nr. L 331 vom 13.12.2010 S. 84, zuletzt geändert durch die Verordnung (EU) Nr. 258/2014, ABl. Nr. L 105 vom 08.04.2014 S. 1,“
  * § 365m1 Abs 6 Schlussteil Satz 1: „herausgegebenen Leitlinien über Merkmale eines risikobasierten Ansatzes für die Aufsicht und die bei der Aufsicht nach einem risikobasierten Ansatz zu unternehmenden Schritte sind von der Behörde zu berücksichtigen.“
  * § 365m1 Abs 6 Schlussteil Satz 2: „Die Behörde hat der EBA alle Informationen zur Verfügung zu stellen, die zur Durchführung ihrer Aufgaben aufgrund der Geldwäsche-RL … erforderlich sind.“
  * § 365m1 Abs 7: „Die Behörde hat das Risikoprofil des Gewerbetreibenden im Hinblick auf Geldwäsche und Terrorismusfinanzierung sowie die Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung, einschließlich der Risiken der Nichteinhaltung einschlägiger Vorschriften, in regelmäßigen Abständen und bei Eintritt wichtiger Ereignisse oder Entwicklungen in der Geschäftsleitung und Geschäftstätigkeit zu bewerten.“
  * § 365m1 Abs 8: „Die Behörde hat die Eignung und Umsetzung der internen Strategien, Kontrollen und Verfahren des Gewerbetreibenden in angemessener Weise zu überprüfen.“
  * § 365m1 Abs 9: „Die Behörde hat über wirksame Mechanismen zu verfügen, die dazu ermutigen, Verstöße oder den Verdacht eines Verstoßes gegen die Bestimmungen dieses Abschnittes oder gegen auf der Grundlage dieses Abschnittes erlassene Verordnungen oder Bescheide anzuzeigen.“
  * § 365m1 Abs 10 Satz 1: „Die in Abs. 9 genannten Mechanismen umfassen zumindest Folgendes:“
  * § 365m1 Abs 10 Z 1: „spezielle Verfahren für die Entgegennahme der Meldung von Verstößen und diesbezüglicher Folgemaßnahmen;“
  * § 365m1 Abs 10 Z 2: „einen angemessenen Schutz für Beschäftigte der Verpflichteten, die Verstöße innerhalb des Verpflichteten melden;“
  * § 365m1 Abs 10 Z 3: „einen angemessenen Schutz für die beschuldigte Person;“
  * § 365m1 Abs 10 Z 4: „den Schutz personenbezogener Daten gemäß den Grundsätzen der Datenschutz-Grundverordnung und des Datenschutzgesetzes – DSG sowohl für die Person, die die Verstöße meldet, als auch für die natürliche Person, die mutmaßlich für einen Verstoß verantwortlich ist;“
  * § 365m1 Abs 10 Z 5: „klare Regeln, die die Geheimhaltung der Identität der Person, die die Verstöße anzeigt, gewährleisten, soweit nicht die Offenlegung der Identität im Rahmen eines staatsanwaltschaftlichen, gerichtlichen oder verwaltungsrechtlichen Verfahrens zwingend zu erfolgen hat;“
  * § 365m1 Abs 10 Z 6: „einen oder mehrere sichere Kommunikationskanäle für die in Abs. 9 vorgesehene Meldung, durch die sichergestellt wird, dass die Identität der Personen, die Informationen zur Verfügung stellen, nur der Behörde bekannt ist.“
  * § 365m1 Abs 11 Satz 1: „Der Gewerbetreibende hat über angemessene Verfahren zu verfügen, über die seine Angestellten oder Personen in einer vergleichbaren Position Verstöße intern über einen speziellen, unabhängigen und anonymen Kanal melden können und die in einem angemessenen Verhältnis zu Art und Größe des betreffenden Gewerbebetriebs stehen.“
  * § 365m1 Abs 11 Satz 2: „Die Verfahren nach diesem Absatz müssen den Anforderungen des Abs. 10 Z 2 bis 5 entsprechen.“
  * § 365m1 Abs 12: „Die Behörde hat die EBA über alle verwaltungsrechtlichen Sanktionen und Maßnahmen, die gegen Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) wegen schwerwiegenden, wiederholten oder systematischen Verstößen oder eine Kombination davon gegen die §§ 365p, 365q, 365r, 365s, 365t, 365u, 365y und 365z verhängt werden, sowie über alle diesbezüglichen Rechtsmittelverfahren und deren Ergebnisse zu informieren.“
  * § 365m1 Abs 13 Satz 1: „Dem Bargeld gleichgestellt ist E-Geld (§ 365n Z 8), sofern nicht in einer Verordnung gemäß Abs. 1 Z 1 anderes festgelegt wurde.“
* **§ 365n GewO 1994:**
  * § 365n Satz 1: „Im Sinne dieses Abschnitts bedeutet:“
  * § 365n Z 1: „Geldwäsche … der Straftatbestand gemäß § 165 StGB, BGBl. Nr. 60/1974 in der jeweils geltenden Fassung, unter Einbeziehung von Vermögensbestandteilen, die aus einer strafbaren Handlung des Täters selbst herrühren (Eigengeldwäsche);“
  * § 365n Z 2: „Terrorismusfinanzierung … die Leistung eines finanziellen Beitrages zur Unterstützung einer terroristischen Vereinigung gemäß § 278b StGB zur Begehung einer terroristischen Straftat gemäß § 278c StGB oder die Erfüllung des Straftatbestandes gemäß § 278d StGB;“
  * § 365n Z 3: „wirtschaftlicher Eigentümer … alle natürlichen Personen, in deren Eigentum oder unter deren Kontrolle der Kunde letztlich steht, sowie natürliche Personen, in deren Auftrag eine Transaktion oder Tätigkeit ausgeführt wird; der Begriff des wirtschaftlichen Eigentümers umfasst dabei zumindest den in § 2 Z 1 bis 3 WiEReG angeführten Personenkreis;“
  * § 365n Z 4 Satz 1: „politisch exponierte Person … eine natürliche Person, die wichtige öffentliche Ämter ausübt oder ausgeübt hat; hierzu zählen unter anderem:“
  * § 365n Z 4 lit a: „Staatschefs, Regierungschefs, Minister, stellvertretende Minister und Staatssekretäre;“
  * § 365n Z 4 lit b: „Parlamentsabgeordnete oder Mitglieder vergleichbarer Gesetzgebungsorgane;“
  * § 365n Z 4 lit c: „Mitglieder der Führungsgremien politischer Parteien;“
  * § 365n Z 4 lit d: „Mitglieder von obersten Gerichtshöfen, Verfassungsgerichtshöfen oder sonstigen hohen Gerichten, gegen deren Entscheidungen, von außergewöhnlichen Umständen abgesehen, kein Rechtsmittel mehr eingelegt werden kann;“
  * § 365n Z 4 lit e: „Mitglieder von Rechnungshöfen oder der Leitungsorgane von Zentralbanken;“
  * § 365n Z 4 lit f: „Botschafter, Geschäftsträger und hochrangige Offiziere der Streitkräfte;“
  * § 365n Z 4 lit g: „Mitglieder der Verwaltungs-, Leitungs- oder Aufsichtsorgane staatseigener Unternehmen;“
  * § 365n Z 4 lit h: „Direktoren, stellvertretende Direktoren und Mitglieder des Leitungsorgans oder eine vergleichbare Funktion bei einer internationalen Organisation;“
  * § 365n Z 4 Schlussteil: „keine der unter lit. a bis h genannten öffentlichen Funktionen umfasst Funktionsträger mittleren oder niedrigeren Ranges;“
  * § 365n Z 5 Satz 1: „Familienmitglieder … unter anderem“
  * § 365n Z 5 lit a: „der Ehepartner einer politisch exponierten Person oder eine dem Ehepartner einer politisch exponierten Person gleichgestellte Person,“
  * § 365n Z 5 lit b: „die Kinder einer politisch exponierten Person und deren Ehepartner oder den Ehepartnern gleichgestellte Personen,“
  * § 365n Z 5 lit c: „die Eltern einer politisch exponierten Person;“
  * § 365n Z 6 Satz 1: „bekanntermaßen nahestehende Personen“
  * § 365n Z 6 lit a: „natürliche Personen, die bekanntermaßen gemeinsam mit einer politisch exponierten Person wirtschaftliche Eigentümer von juristischen Personen oder Rechtsvereinbarungen sind oder sonstige enge Geschäftsbeziehungen zu einer politisch exponierten Person unterhalten;“
  * § 365n Z 6 lit b: „natürliche Personen, die alleiniger wirtschaftlicher Eigentümer einer juristischen Person oder einer Rechtsvereinbarung sind, welche bekanntermaßen de facto zugunsten einer politisch exponierten Person errichtet wurde;“
  * § 365n Z 7: „Geschäftsbeziehung … jede geschäftliche, berufliche oder kommerzielle Beziehung, die in Verbindung mit den gewerblichen Tätigkeiten der den Bestimmungen dieses Abschnitts unterliegenden Gewerbetreibenden unterhalten wird und bei der bei Zustandekommen des Kontakts davon ausgegangen wird, dass sie von einer gewissen Dauer sein wird;“
  * § 365n Z 8: „E-Geld … E-Geld-gemäß § 1 Abs. 1 des E-Geldgesetzes 2010, BGBl. I Nr. 107/2010;“
  * § 365n Z 9: „Geldwäschemeldestelle … die Geldwäschemeldestelle gemäß § 4 Abs. 2 Z 1 und 2 des Bundeskriminalamt-Gesetzes – BKA-G, BGBl. I Nr. 22/2002;“
  * § 365n Z 10: „Führungsebene … Führungskräfte oder Mitarbeiter mit ausreichendem Wissen über die Risiken, die für den Gewerbetreibenden in Bezug auf Geldwäsche und Terrorismusfinanzierung bestehen, und ausreichendem Dienstalter, um Entscheidungen mit Auswirkungen auf die Risikolage treffen zu können, wobei es sich nicht in jedem Fall um ein Mitglied des Leitungsorgans handeln muss;“
  * § 365n Z 11: „Gruppe … eine Gruppe von Unternehmen, die aus einem Mutterunternehmen, seinen Tochterunternehmen und den Unternehmen, an denen das Mutterunternehmen oder seine Tochterunternehmen eine Beteiligung halten, besteht, sowie Unternehmen, die untereinander durch eine Beziehung im Sinne von Art. 22 der Richtlinie 2013/34/EU über den Jahresabschluss, den konsolidierten Abschluss und damit verbundene Berichte von Unternehmen bestimmter Rechtsformen und zur Änderung der Richtlinie 2006/43/EG und zur Aufhebung der Richtlinien 78/660/EWG und 83/349/EWG, ABl. Nr. L 182 vom 29.06.2013 S. 19, zuletzt geändert durch die Richtlinie 2014/102/EU, ABl. Nr. L 334 vom 21.11.2014 S. 86, verbunden sind;“
  * § 365n Z 12: „gezielte finanzielle Sanktionen … sowohl das Einfrieren von Vermögenswerten als auch das Verbot, Gelder oder andere Vermögenswerte unmittelbar oder mittelbar zugunsten der Personen und Organisationen bereitzustellen, die in Beschlüssen des Rates auf der Grundlage von Art. 29 des Vertrags über die Europäische Union auf der Grundlage von Art. 215 des Vertrags über die Arbeitsweise der Europäischen Union benannt wurden;“
  * § 365n Z 13: „gezielte finanzielle Sanktionen im Zusammenhang mit Proliferationsfinanzierung … die unter Z 12 genannten gezielten finanziellen Sanktionen, die gemäß dem Beschluss (GASP) 2016/849 und dem Beschluss 2010/413/GASP sowie gemäß der Verordnung (EU) 2017/1509 über restriktive Maßnahmen gegen die Demokratische Volksrepublik Korea und zur Aufhebung der Verordnung (EG) Nr. 329/2007, ABl. Nr. L 224 vom 31. 8. 2017 S. 1 verhängt werden.“
* **§ 365n1 GewO 1994:**
  * § 365n1 Abs 1 Satz 1: „Der Gewerbetreibende hat angemessene Schritte zu unternehmen, um die für ihn bestehenden Risiken der Geldwäsche und Terrorismusfinanzierung sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung unter Berücksichtigung von Risikofaktoren, einschließlich in Bezug auf seine Kunden, Länder oder geografische Gebiete, Produkte, Dienstleistungen, Transaktionen oder Vertriebskanäle zu ermitteln und zu bewerten.“
  * § 365n1 Abs 1 Satz 2: „Diese Schritte haben in einem angemessenen Verhältnis zu Art und Größe des Unternehmens zu stehen.“
  * § 365n1 Abs 2 Satz 1: „Die in Abs. 1 genannten Risikobewertungen sind nachvollziehbar aufzuzeichnen, auf aktuellem Stand evident zu halten und der Behörde auf Anfrage in einem allgemein gebräuchlichen Format zur Verfügung zu stellen.“
  * § 365n1 Abs 2 Satz 2: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft ist ermächtigt, durch Verordnung jene Sektoren festzulegen, in denen einzelne aufgezeichnete Risikobewertungen nicht erforderlich sind, weil die in dem Sektor bestehenden konkreten Risiken klar erkennbar sind und sie verstanden werden.“
  * § 365n1 Abs 3 Satz 1: „Der Gewerbetreibende hat über Strategien, Kontrollen und Verfahren zur wirksamen Minderung und Steuerung der auf Unionsebene, auf mitgliedstaatlicher Ebene und bei sich selbst ermittelten Risiken von Geldwäsche und Terrorismusfinanzierung zu verfügen.“
  * § 365n1 Abs 3 Satz 2: „Der Gewerbetreibende hat zusätzlich zu der Pflicht, gezielte finanzielle Sanktionen anzuwenden, das Risiko der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung zu mindern und zu steuern.“
  * § 365n1 Abs 3 Satz 3: „Die laufende Einhaltung der internen Vorschriften, die Teil der Strategien, Kontrollen und Verfahren sind, durch die diesen unterworfenen Mitarbeiter, bedarf der Überwachung durch den zuständigen Beauftragten (Abs. 4 Z 1), wenn ein solcher nicht benannt ist, durch den Gewerbetreibenden.“
  * § 365n1 Abs 3 Satz 4: „Die Strategien, Kontrollen und Verfahren haben in einem angemessenen Verhältnis zu Art und Größe des Unternehmens zu stehen und sind durch die Führungsebene zu genehmigen; getroffene Maßnahmen sind bei Bedarf zu überwachen und zu verbessern.“
  * § 365n1 Abs 4 Satz 1: „Die in Abs. 3 genannten Strategien, Kontrollen und Verfahren umfassen“
  * § 365n1 Abs 4 Z 1: „die Ausarbeitung interner Grundsätze, Kontrollen und Verfahren, unter anderem in Bezug auf eine vorbildliche Risikomanagementpraxis, Sorgfaltspflichten gegenüber Kunden inklusive Maßnahmen in Bezug auf neue Produkte, Praktiken und Technologien, Verdachtsmeldungen, Aufbewahrung von Unterlagen, interne Kontrolle, Einhaltung der einschlägigen Vorschriften einschließlich der Benennung eines für die Einhaltung der einschlägigen Vorschriften zuständigen Beauftragten auf Führungsebene, wenn dies angesichts des Umfangs und der Art der Geschäftstätigkeit angemessen ist, und regelmäßige Überprüfung der Arbeitsausführungen durch Mitarbeiter sowie bei der Auswahl ihrer Beschäftigten Prüfung auf Zuverlässigkeit in Bezug auf deren Verbundenheit mit den rechtlichen Werten;“
  * § 365n1 Abs 4 Z 2: „eine unabhängige Prüfung, die die unter Z 1 genannten internen Strategien, Kontrollen und Verfahren testet, sofern dies im Hinblick auf Art und Umfang der Geschäftstätigkeit angemessen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH zu § 365m1 (0 Treffer). Die übrigen Paragrafen nicht abgefragt.

## Spannungen

### Beim Immobilienmakler nennt der Satz eine Mietschwelle, beim Kauf keine

**Art:** Unionsrecht

**Wortlaut:** § 365m1 Abs 2 Z 2: „Immobilienmakler, insbesondere im Hinblick sowohl auf Käufer als auch auf Verkäufer bzw. sowohl auf Mieter als auch auf Vermieter, aber nur in Bezug auf Transaktionen, bei denen sich die monatliche Miete auf 10 000 Euro oder mehr beläuft;“

**Modell:** Bei Kaufgeschäften rechnet `makler` ‚offen‘. Nach der Lesart der Richtlinie (‚auch in ihrer Tätigkeit bei der Vermietung von Immobilien, aber nur in Bezug auf Transaktionen, bei denen sich die monatliche Miete auf 10 000 EUR oder mehr beläuft‘, Art 2 Abs 1 Z 3 lit d der Richtlinie (EU) 2015/849
in der Fassung der Richtlinie (EU) 2018/843) gilt die Schwelle nur für die Vermietung (`maklerNachRichtlinie`); liest man ‚aber nur‘ auf alle Transaktionen, fällt der Kauf heraus (`maklerNachWortlaut`).

**Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)**

* Ein Händler ist nach § 365m1 Abs 2 Z 1 lit a ab 10 000 Euro in bar erfasst; § 365o Z 2 nennt für gelegentliche Transaktionen 15 000 Euro, Z 3 lit a für Händler wieder 10 000 Euro in bar.
* § 365m1 Abs 2 Z 4 lit b nennt ‚nebengewerblich (§ 376 Z 18 Abs. 11)‘ und endet mit zwei Punkten; der Verweis trifft die Übergangsregel für die Ausübung als Nebengewerbe.

## Befunde

* **Ein Händler ist ab 10 000 Euro in bar erfasst, auch wenn er den Betrag in verbundenen Teilzahlungen bekommt (`haendler_zehntausend_bar`).**
* **Ein Versicherungsagent ohne Prämienempfang fällt nur heraus, wenn zusätzlich keine konkurrierenden Produkte oder nur Nebentätigkeit vorliegen (`versicherungsvermittler_ausnahme`).**
* **Beim Makler sagt das Gesetz eine Schwelle nur zur Miete (`makler_kauf_offen`).**
* **Wer nach dem Registergesetz (WiEReG) wirtschaftlicher Eigentümer ist, ist es auch hier; wer es danach nicht ist, kann es aus einem anderen Grund sein (`wiereg_eigentuemer_zaehlt`).**
* **Unternehmensberater sind bei allen fünf Diensten erfasst, andere Gewerbetreibende nur bei der Bereitstellung eines Sitzes (`berater_und_buero`).**

## Annahmen

* Ob mehrere Zahlungen verbunden sind, ist Wertung; die Summe wird dann verglichen.
* Unternehmensberater sind die Berechtigten dieses Gewerbes; wer sonst die Dienste erbringt, ist ‚sonstiger Gewerbetreibender‘.
* Für die Ränge mittlerer und niedrigerer Funktionsträger folgt das Modul dem Schlussteil des § 365n Z 4 wie das Notarmodul (§ 36f NO); was sonst nicht in der Aufzählung steht, bleibt offen (‚unter anderem‘).

## Nicht modelliert

Die Verordnungsermächtigungen, die Aufsicht der Behörde (§ 365m1 Abs 3 Satz 3 und 4, Abs 4 bis 10 und 12) und die Definitionen durch Verweis auf andere Gesetze.

@nicht-modelliert 10007517/p365m/t1/satz1: Zweck der Umsetzung, keine Rechtsfolge
@nicht-modelliert 10007517/p365m/t1/satz2: Überwachungsziel der Behörde
@nicht-modelliert 10007517/p365m1/abs1/satz1: Verordnungsermächtigung
@nicht-modelliert 10007517/p365m1/abs1/z1: Verordnungsermächtigung
@nicht-modelliert 10007517/p365m1/abs1/z2: Verordnungsermächtigung
@nicht-modelliert 10007517/p365m1/abs1/z3: Verordnungsermächtigung
@nicht-modelliert 10007517/p365m1/abs2/satz1: Die Rechtsform ändert nichts: Der Abschnitt gilt für natürliche und juristische Personen und eingetragene Personengesellschaften gleich
@nicht-modelliert 10007517/p365m1/abs5/s1: Zugangspflicht zu allen relevanten Informationen über die Risiken ohne weitere Voraussetzung, nichts zu rechnen
@nicht-modelliert 10007517/p365m1/abs3/satz3: Aufsicht der Behörde ohne Folge für den Betrieb
@nicht-modelliert 10007517/p365m1/abs3/satz4: Befugnisse der Behörde, die § 338 regelt
@nicht-modelliert 10007517/p365m1/abs4/satz1: Zusammenarbeit zwischen Behörden der Mitgliedstaaten
@nicht-modelliert 10007517/p365m1/abs4/satz2: Zusammenarbeit zwischen Behörden der Mitgliedstaaten
@nicht-modelliert 10007517/p365m1/abs5/satz1: Aufsichtsansatz der Behörde
@nicht-modelliert 10007517/p365m1/abs5/z1: Aufsichtsansatz der Behörde
@nicht-modelliert 10007517/p365m1/abs5/z2: Aufsichtsansatz der Behörde
@nicht-modelliert 10007517/p365m1/abs6/satz1: Leitlinien, die die Behörde berücksichtigt
@nicht-modelliert 10007517/p365m1/abs6/z1: Leitlinien, die die Behörde berücksichtigt
@nicht-modelliert 10007517/p365m1/abs6/z2: Leitlinien, die die Behörde berücksichtigt
@nicht-modelliert 10007517/p365m1/abs6/z3: Leitlinien, die die Behörde berücksichtigt
@nicht-modelliert 10007517/p365m1/abs6/s1/satz1: Leitlinien, die die Behörde berücksichtigt
@nicht-modelliert 10007517/p365m1/abs6/s1/satz2: Information der EBA durch die Behörde
@nicht-modelliert 10007517/p365m1/abs7: Risikobewertung durch die Behörde
@nicht-modelliert 10007517/p365m1/abs8: Überprüfung durch die Behörde
@nicht-modelliert 10007517/p365m1/abs9: Meldemechanismen der Behörde
@nicht-modelliert 10007517/p365m1/abs10/satz1: Meldemechanismen der Behörde
@nicht-modelliert 10007517/p365m1/abs10/z1: Meldemechanismen der Behörde
@nicht-modelliert 10007517/p365m1/abs10/z2: Anforderungen, die auch Abs 11 Satz 2 für den Betrieb übernimmt
@nicht-modelliert 10007517/p365m1/abs10/z3: Anforderungen, die auch Abs 11 Satz 2 für den Betrieb übernimmt
@nicht-modelliert 10007517/p365m1/abs10/z4: Anforderungen, die auch Abs 11 Satz 2 für den Betrieb übernimmt
@nicht-modelliert 10007517/p365m1/abs10/z5: Anforderungen, die auch Abs 11 Satz 2 für den Betrieb übernimmt
@nicht-modelliert 10007517/p365m1/abs10/z6: Meldekanäle der Behörde
@nicht-modelliert 10007517/p365m1/abs12: Information der EBA durch die Behörde
@nicht-modelliert 10007517/p365m1/abs13/satz2: Anmerkung der RIS-Redaktion, kein Gesetzestext
@nicht-modelliert 10007517/p365m1/abs13/satz3: Anmerkung der RIS-Redaktion, kein Gesetzestext
@nicht-modelliert 10007517/p365n/z8: Verweis auf den Begriff des E-Geldgesetzes 2010
@nicht-modelliert 10007517/p365n/z9: Verweis auf die Meldestelle nach dem BKA-G
@nicht-modelliert 10007517/p365n1/abs2/satz2: Verordnungsermächtigung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 365m, 365m1, 365n, 365n1 GewO 1994 | `haendler_zehntausend_bar`, `makler_kauf_offen`, `berater_und_buero`, `versicherungsvermittler_ausnahme`, `geldwaesche_begriffe`, `wiereg_eigentuemer_zaehlt`, `risiko_und_verfahren`

namespace AustrianLawLean.GewO.Geldwaesche365m

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.NO.PolitischExponiert (Amt36f)

def fassung365m : Datum := ⟨2024, 12, 14⟩
def fassung365m1 : Datum := ⟨2025, 11, 1⟩

/-- Die Schwelle von 10 000 Euro, in Cent. -/
def schwelleCent : Nat := 1000000

/-! ## § 365m1 Abs 2 Z 1: Handel und Kunst -/

/-- Die Summe verbundener Vorgänge in Cent. -/
def verbundeneSummeCent (betraege : List Nat) : Nat := betraege.foldl (· + ·) 0

/-- Die Form der Zahlung. E-Geld steht dem Bargeld gleich (Abs 13 Satz 1). -/
inductive Zahlungsform where
  | bargeld
  | eGeld
  | unbar
  deriving DecidableEq, Repr

/-- **§ 365m1 Abs 13 Satz 1:** Bargeld und E-Geld, soweit keine Verordnung anderes festlegt.
    * @key 10007517/p365m1/abs13/satz1 -/
def alsBargeld : Zahlungsform → Bool
  | .bargeld | .eGeld => true
  | .unbar => false

/-- **§ 365m1 Abs 2 Z 1 lit a:** Handelsgewerbetreibende und Versteigerer bei Zahlungen von mindestens 10 000 Euro in bar, auch in mehreren verbundenen Vorgängen.
    * @key 10007517/p365m1/abs2/z1/lita -/
def haendlerBar (tag : Datum) (z : Zahlungsform) (betraege : List Nat) (verbunden : Wertung) : Option Wertung :=
  seit fassung365m1 tag (
    if !alsBargeld z then .nein
    else if betraege.any (fun b => schwelleCent ≤ b) then .ja
    else if schwelleCent ≤ verbundeneSummeCent betraege then verbunden
    else .nein)

/-- Die Kunsttätigkeit (lit b und c). -/
inductive Kunst where
  /-- Handel oder Vermittlung, auch Galerien und Auktionshäuser (lit b). -/
  | handelOderVermittlung
  /-- Lagern, Handeln oder Vermitteln durch Freihäfen (lit c). -/
  | ueberFreihafen
  /-- Lagern ohne Freihafen. -/
  | lagernOhneFreihafen
  deriving DecidableEq, Repr

/-- **§ 365m1 Abs 2 Z 1 lit b und c:** Kunsthandel und Freihäfen bei Transaktionen von 10 000 Euro oder mehr, unabhängig von der Zahlungsform.
    * @key 10007517/p365m1/abs2/z1/litb
    * @key 10007517/p365m1/abs2/z1/litc -/
def kunst (tag : Datum) (k : Kunst) (wertCent : Nat) : Option Bool :=
  seit fassung365m1 tag (match k with
    | .handelOderVermittlung | .ueberFreihafen => schwelleCent ≤ wertCent
    | .lagernOhneFreihafen => false)

/-! ## § 365m1 Abs 2 Z 2: Immobilienmakler -/

/-- Das vermittelte Geschäft. -/
inductive Maklergeschaeft where
  | miete (monatsmieteCent : Nat)
  | kauf
  deriving DecidableEq, Repr

/-- **§ 365m1 Abs 2 Z 2:** Makler, bei Miete ab 10 000 Euro im Monat. Beim Kauf offen (siehe Spannung).
    * @key 10007517/p365m1/abs2/z2 -/
def makler (tag : Datum) : Maklergeschaeft → Option Wertung
  | .miete m => seit fassung365m1 tag (Wertung.ofBool (schwelleCent ≤ m))
  | .kauf => seit fassung365m1 tag .offen

/-- Lesart nach der Richtlinie: die Schwelle gilt nur für die Vermietung. -/
def maklerNachRichtlinie : Maklergeschaeft → Bool
  | .miete m => schwelleCent ≤ m
  | .kauf => true

/-- Lesart nach dem Wortlaut ‚aber nur in Bezug auf Transaktionen, bei denen sich die monatliche Miete …‘: nur Transaktionen mit Miete. -/
def maklerNachWortlaut : Maklergeschaeft → Bool
  | .miete m => schwelleCent ≤ m
  | .kauf => false

/-! ## § 365m1 Abs 2 Z 3: Unternehmensberater und Büroservice -/

/-- Die fünf Dienste (lit a bis e) für Gesellschaften oder Treuhandschaften. -/
inductive Dienst where
  | gruendung
  | leitungOderBestellung
  | sitzOderAdresse
  | treuhaender
  | nominellerAnteilseigner
  deriving DecidableEq, Repr

/-- **§ 365m1 Abs 2 Z 3:** Unternehmensberater bei allen Diensten; sonstige Gewerbetreibende (Büroservice) nur beim Sitz (lit c).
    * @key 10007517/p365m1/abs2/z3/satz1
    * @key 10007517/p365m1/abs2/z3/lita
    * @key 10007517/p365m1/abs2/z3/litb
    * @key 10007517/p365m1/abs2/z3/litc
    * @key 10007517/p365m1/abs2/z3/litd
    * @key 10007517/p365m1/abs2/z3/lite -/
def dienstErfasst (tag : Datum) (unternehmensberater : Bool) (d : Dienst) : Option Bool :=
  seit fassung365m1 tag (unternehmensberater || d == .sitzOderAdresse)

/-! ## § 365m1 Abs 2 Z 4: Versicherungsvermittler -/

/-- Die Form des Versicherungsvermittlers. -/
structure Vermittler where
  /-- Tätigkeit zu Lebensversicherungen oder anderen Diensten mit Anlagezweck. -/
  lebensOderAnlagezweck : Bool
  agent : Bool
  /-- Nimmt Prämien oder für Kunden bestimmte Beträge in Empfang. -/
  empfaengtGelder : Bool
  /-- Vermittelt Produkte, die zueinander in Konkurrenz stehen. -/
  konkurrierendeProdukte : Bool
  /-- Nebengewerblich (§ 376 Z 18 Abs 11) oder in Nebentätigkeit (§ 137 Abs 3). -/
  nebentaetig : Bool

/-- **§ 365m1 Abs 2 Z 4:** Vermittler zu Lebens- oder Anlageversicherungen, außer Agenten, die keine Gelder empfangen und (keine konkurrierenden Produkte vermitteln oder nur nebenbei tätig sind).
    * @key 10007517/p365m1/abs2/z4/satz1
    * @key 10007517/p365m1/abs2/z4/lita
    * @key 10007517/p365m1/abs2/z4/litb -/
def vermittlerErfasst (tag : Datum) (v : Vermittler) : Option Bool :=
  seit fassung365m1 tag (v.lebensOderAnlagezweck && !(v.agent && !v.empfaengtGelder && (!v.konkurrierendeProdukte || v.nebentaetig)))

/-! ## § 365m1 Abs 3 und 11 -/

/-- Wer für eine Aufgabe zuständig ist. -/
inductive Stelle where
  | geldwaeschemeldestelle
  | gewerbebehoerde333
  deriving DecidableEq, Repr

/-- **§ 365m1 Abs 3 Satz 1 und 2:** Die Verdachtsmeldungen nimmt die Meldestelle entgegen, sonst ist die Gewerbebehörde (§ 333) zuständig.
    * @key 10007517/p365m1/abs3/satz1
    * @key 10007517/p365m1/abs3/satz2 -/
def zustaendig (tag : Datum) (verdachtsmeldung : Bool) : Option Stelle :=
  seit fassung365m1 tag (if verdachtsmeldung then .geldwaeschemeldestelle else .gewerbebehoerde333)

/-- Der interne Meldekanal des Betriebs. -/
structure Kanal where
  speziell : Bool
  unabhaengig : Bool
  anonym : Bool
  /-- Angemessen zu Art und Größe. -/
  angemessen : Wertung
  /-- Schutz der Meldenden, der Beschuldigten, der Daten und der Identität (Abs 10 Z 2 bis 5). -/
  anforderungenAbs10Z2bis5 : Wertung

/-- **§ 365m1 Abs 11:** Angestellte müssen intern, über einen speziellen, unabhängigen und anonymen Kanal melden können.
    * @key 10007517/p365m1/abs11/satz1
    * @key 10007517/p365m1/abs11/satz2 -/
def kanalGenuegt (tag : Datum) (k : Kanal) : Option Wertung :=
  seit fassung365m1 tag (
    Wertung.und (Wertung.ofBool (k.speziell && k.unabhaengig && k.anonym)) (Wertung.und k.angemessen k.anforderungenAbs10Z2bis5))

/-! ## § 365n: Begriffe -/

/-- **§ 365n Z 1 und 2:** Geldwäsche (§ 165 StGB samt Eigengeldwäsche) und Terrorismusfinanzierung (§§ 278b, 278c, 278d StGB): Die Tatbestände prüft das Strafrecht.
    * @key 10007517/p365n/t1/satz1
    * @key 10007517/p365n/z1
    * @key 10007517/p365n/z2 -/
def geldwaescheOderTerrorfinanzierung (tag : Datum) (tatbestand165 finanzbeitrag278bFuer278c tatbestand278d : Wertung) : Option Wertung :=
  seit fassung365m tag (Wertung.oder tatbestand165 (Wertung.oder finanzbeitrag278bFuer278c tatbestand278d))

/-- **§ 365n Z 3:** Wirtschaftlicher Eigentümer: natürliche Personen, die letztlich Eigentümer sind oder kontrollieren, oder in deren Auftrag gehandelt wird; jedenfalls auch die nach § 2 Z 1 bis 3 WiEReG.
    * @key 10007517/p365n/z3 -/
def wirtschaftlicherEigentuemer (tag : Datum) (natuerlichePerson : Bool) (eigentumOderKontrolle handeltInIhremAuftrag nachWiEReG : Wertung) : Option Wertung :=
  seit fassung365m tag (Wertung.und (Wertung.ofBool natuerlichePerson) (Wertung.oder eigentumOderKontrolle (Wertung.oder handeltInIhremAuftrag nachWiEReG)))

/-- **§ 365n Z 4:** Ist das Amt ein wichtiges öffentliches Amt? Mittlere und niedrigere Ränge nie; die Aufzählung ist ‚unter anderem‘.
    * @key 10007517/p365n/z4/satz1
    * @key 10007517/p365n/z4/lita
    * @key 10007517/p365n/z4/litb
    * @key 10007517/p365n/z4/litc
    * @key 10007517/p365n/z4/litd
    * @key 10007517/p365n/z4/lite
    * @key 10007517/p365n/z4/litf
    * @key 10007517/p365n/z4/litg
    * @key 10007517/p365n/z4/lith
    * @key 10007517/p365n/z4/s1 -/
def wichtigesAmt (tag : Datum) (mittlererOderNiedrigerRang : Bool) (a : Amt36f) : Option Wertung :=
  seit fassung365m tag (
    if mittlererOderNiedrigerRang then .nein else
    match a with
    | .regierung | .parlament | .parteifuehrung | .hoechstgericht | .rechnungshofZentralbank | .diplomat | .internationaleOrganisation => .ja
    | .offizier _ hochrangig generalleutnantOderHoeher => if hochrangig || generalleutnantOderHoeher then .ja else .offen
    | .staatsunternehmen bund land _ _ => if bund || land then .ja else .offen
    | .sonstiges => .offen)

/-- Die Beziehung zu einer politisch exponierten Person. Anders als § 36f NO nennt die GewO Lebensgefährten nicht. -/
inductive Beziehung where
  | ehepartnerOderGleichgestellt
  | lebensgefaehrte
  | kind
  | ehepartnerEinesKindes
  | elternteil
  | gemeinsameEigentuemerOderEngeGeschaefte
  | strohstruktur
  | andere
  deriving DecidableEq, Repr

/-- **§ 365n Z 5:** Familienmitglied? Ehepartner und Gleichgestellte, Kinder und deren Ehepartner und Gleichgestellte, Eltern; ‚unter anderem‘.
    * @key 10007517/p365n/z5/satz1
    * @key 10007517/p365n/z5/lita
    * @key 10007517/p365n/z5/litb
    * @key 10007517/p365n/z5/litc -/
def familienmitglied (tag : Datum) (b : Beziehung) : Option Wertung :=
  seit fassung365m tag (match b with
    | .ehepartnerOderGleichgestellt | .kind | .ehepartnerEinesKindes | .elternteil => .ja
    | _ => .offen)

/-- **§ 365n Z 6:** Bekanntermaßen nahestehend: gemeinsame wirtschaftliche Eigentümer oder enge Geschäftsbeziehung, oder alleiniger Eigentümer einer de facto für die exponierte Person errichteten Struktur.
    * @key 10007517/p365n/z6/satz1
    * @key 10007517/p365n/z6/lita
    * @key 10007517/p365n/z6/litb -/
def nahestehend (tag : Datum) (b : Beziehung) : Option Bool :=
  seit fassung365m tag (match b with
    | .gemeinsameEigentuemerOderEngeGeschaefte | .strohstruktur => true
    | _ => false)

/-- **§ 365n Z 7:** Geschäftsbeziehung: mit der Tätigkeit verbunden und beim Kontakt von gewisser Dauer erwartet.
    * @key 10007517/p365n/z7 -/
def geschaeftsbeziehung (tag : Datum) (mitTaetigkeitVerbunden dauerErwartet : Wertung) : Option Wertung :=
  seit fassung365m tag (Wertung.und mitTaetigkeitVerbunden dauerErwartet)

/-- **§ 365n Z 10:** Führungsebene: ausreichendes Wissen über die Risiken und ausreichendes Dienstalter; kein Leitungsorgan nötig.
    * @key 10007517/p365n/z10 -/
def fuehrungsebene (tag : Datum) (wissenUeberRisiken dienstalter : Wertung) : Option Wertung :=
  seit fassung365m tag (Wertung.und wissenUeberRisiken dienstalter)

/-- **§ 365n Z 11:** Gruppe: Mutter, Töchter, Beteiligungen, oder Verbindung nach Art 22 der Richtlinie 2013/34/EU.
    * @key 10007517/p365n/z11 -/
def gruppe (tag : Datum) (mutterTochterOderBeteiligung verbundenNachArt22 : Wertung) : Option Wertung :=
  seit fassung365m tag (Wertung.oder mutterTochterOderBeteiligung verbundenNachArt22)

/-- Die Sanktion, um die es geht. -/
inductive Sanktion where
  | einfrieren
  | bereitstellungsverbot
  | andere
  deriving DecidableEq, Repr

/-- **§ 365n Z 12 und 13:** Gezielte finanzielle Sanktion (Einfrieren oder Verbot der Bereitstellung zugunsten benannter Personen); im Zusammenhang mit Proliferation nur, wenn nach den Nordkorea- oder Iran-Beschlüssen verhängt.
    * @key 10007517/p365n/z12
    * @key 10007517/p365n/z13 -/
def gezielteSanktion (tag : Datum) (s : Sanktion) (benannteNachArt29und215 nachNordkoreaOderIranRecht : Bool) : Option (Bool × Bool) :=
  seit fassung365m tag (
    let z12 := s != .andere && benannteNachArt29und215
    (z12, z12 && nachNordkoreaOderIranRecht))

/-! ## § 365n1: Risiko und interne Verfahren -/

/-- Die Pflichten des § 365n1 Abs 1 bis 3. -/
inductive Pflicht where
  /-- Abs 1: Risiken ermitteln und bewerten. -/
  | risikenBewerten
  /-- Abs 2: aufzeichnen, aktuell halten, der Behörde auf Anfrage geben. -/
  | bewertungAufzeichnen
  /-- Abs 3: Strategien, Kontrollen und Verfahren. -/
  | strategienUndKontrollen
  /-- Abs 3 Satz 2: Risiko der Umgehung gezielter Sanktionen mindern. -/
  | sanktionsumgehungMindern
  /-- Abs 3 Satz 4: in angemessenem Verhältnis zu Art und Größe des Unternehmens. -/
  | verhaeltnismaessig
  /-- Abs 3 Satz 4: durch die Führungsebene genehmigen. -/
  | genehmigungDurchFuehrungsebene
  /-- Abs 3 Satz 4: getroffene Maßnahmen bei Bedarf überwachen und verbessern. -/
  | ueberwachenUndVerbessern
  deriving DecidableEq, Repr

/-- **§ 365n1 Abs 1 bis 3:** Die Pflichten, samt Verhältnismäßigkeit, Genehmigung durch die Führungsebene und Überwachung.
    * @key 10007517/p365n1/abs1/satz1
    * @key 10007517/p365n1/abs1/satz2
    * @key 10007517/p365n1/abs2/satz1
    * @key 10007517/p365n1/abs3/satz1
    * @key 10007517/p365n1/abs3/satz2
    * @key 10007517/p365n1/abs3/satz4 -/
def pflichtenN1 (tag : Datum) (erfasst : Bool) : Option (List Pflicht) :=
  seit fassung365m tag (if erfasst then
    [.risikenBewerten, .bewertungAufzeichnen, .strategienUndKontrollen, .sanktionsumgehungMindern, .verhaeltnismaessig, .genehmigungDurchFuehrungsebene, .ueberwachenUndVerbessern] else [])

/-- Wer die Einhaltung der internen Vorschriften überwacht. -/
inductive Ueberwacher where
  | beauftragter
  | gewerbetreibender
  deriving DecidableEq, Repr

/-- **§ 365n1 Abs 3 Satz 3:** Der Beauftragte, wenn keiner benannt ist der Gewerbetreibende.
    * @key 10007517/p365n1/abs3/satz3 -/
def ueberwacher (tag : Datum) (beauftragterBenannt : Bool) : Option Ueberwacher :=
  seit fassung365m tag (if beauftragterBenannt then .beauftragter else .gewerbetreibender)

/-- Die Bestandteile des § 365n1 Abs 4. -/
inductive Bestandteil where
  | grundsaetzeKontrollenVerfahren
  | risikomanagementpraxis
  | sorgfaltspflichtenAuchBeiNeuenProdukten
  | verdachtsmeldungen
  | aufbewahrungVonUnterlagen
  | interneKontrolle
  | einhaltungDerVorschriften
  | regelmaessigeUeberpruefungDerArbeit
  | zuverlaessigkeitspruefungDerBeschaeftigten
  /-- Nur bei Angemessenheit: Beauftragter auf Führungsebene. -/
  | beauftragterAufFuehrungsebene
  /-- Nur bei Angemessenheit (Z 2): unabhängige Prüfung. -/
  | unabhaengigePruefung
  deriving DecidableEq, Repr

/-- Was jedenfalls dazugehört und was von einer offenen Angemessenheit abhängt. -/
structure Umfang where
  jedenfalls : List Bestandteil
  offen : List Bestandteil
  deriving DecidableEq, Repr

/-- **§ 365n1 Abs 4:** Die Bestandteile; Beauftragter und unabhängige Prüfung nur, wenn es nach Art und Umfang angemessen ist.
    * @key 10007517/p365n1/abs4/satz1
    * @key 10007517/p365n1/abs4/z1
    * @key 10007517/p365n1/abs4/z2 -/
def bestandteileAbs4 (tag : Datum) (beauftragterAngemessen pruefungAngemessen : Wertung) : Option Umfang :=
  seit fassung365m tag (
    let bedingt : List (Wertung × Bestandteil) := [(beauftragterAngemessen, .beauftragterAufFuehrungsebene), (pruefungAngemessen, .unabhaengigePruefung)]
    ⟨[.grundsaetzeKontrollenVerfahren, .risikomanagementpraxis, .sorgfaltspflichtenAuchBeiNeuenProdukten, .verdachtsmeldungen, .aufbewahrungVonUnterlagen, .interneKontrolle,
        .einhaltungDerVorschriften, .regelmaessigeUeberpruefungDerArbeit, .zuverlaessigkeitspruefungDerBeschaeftigten]
        ++ (bedingt.filter (fun b => b.1 == .ja)).map (·.2),
      (bedingt.filter (fun b => b.1 == .offen)).map (·.2)⟩)

/-! ## Sätze -/

/-- 9 999,99 Euro und 10 000 Euro, in Cent; zwei verbundene Zahlungen. -/
theorem haendler_zehntausend_bar :
    let t := fassung365m1
    haendlerBar t .bargeld [999999] .nein = some .nein ∧ haendlerBar t .bargeld [1000000] .nein = some .ja ∧
    haendlerBar t .eGeld [1000000] .nein = some .ja ∧ haendlerBar t .unbar [5000000] .ja = some .nein ∧
    haendlerBar t .bargeld [600000, 400000] .ja = some .ja ∧ haendlerBar t .bargeld [600000, 399999] .ja = some .nein ∧
    haendlerBar t .bargeld [600000, 400000] .nein = some .nein ∧ haendlerBar t .bargeld [600000, 400000] .offen = some .offen ∧
    kunst t .handelOderVermittlung 999999 = some false ∧ kunst t .handelOderVermittlung 1000000 = some true ∧
    kunst t .ueberFreihafen 1000000 = some true ∧ kunst t .lagernOhneFreihafen 2000000 = some false ∧
    haendlerBar ⟨2025, 10, 31⟩ .bargeld [1000000] .nein = none ∧ verbundeneSummeCent [1, 2, 3] = 6 := by decide

/-- Miete beidseits der Grenze, Kauf offen, die beiden Lesarten weichen nur beim Kauf ab. -/
theorem makler_kauf_offen :
    let t := fassung365m1
    makler t (.miete 999999) = some .nein ∧ makler t (.miete 1000000) = some .ja ∧ makler t .kauf = some .offen ∧
    maklerNachRichtlinie .kauf = true ∧ maklerNachWortlaut .kauf = false ∧ maklerNachRichtlinie (.miete 999999) = false ∧
    maklerNachWortlaut (.miete 1000000) = true ∧ maklerNachRichtlinie (.miete 1000000) = true ∧ makler ⟨2025, 10, 31⟩ .kauf = none := by decide

/-- Unternehmensberater bei allen Diensten, andere nur beim Sitz. -/
theorem berater_und_buero :
    let t := fassung365m1
    dienstErfasst t true .gruendung = some true ∧ dienstErfasst t true .nominellerAnteilseigner = some true ∧
    dienstErfasst t false .sitzOderAdresse = some true ∧ dienstErfasst t false .gruendung = some false ∧
    dienstErfasst t false .treuhaender = some false ∧ dienstErfasst t false .leitungOderBestellung = some false ∧
    dienstErfasst ⟨2025, 10, 31⟩ true .gruendung = none := by decide

/-- Ein Agent ohne Gelder ist nur heraus, wenn zusätzlich kein Wettbewerb oder nur nebenbei. -/
theorem versicherungsvermittler_ausnahme :
    let t := fassung365m1
    let a : Vermittler := ⟨true, true, false, true, false⟩
    vermittlerErfasst t a = some true ∧ vermittlerErfasst t { a with konkurrierendeProdukte := false } = some false ∧
    vermittlerErfasst t { a with nebentaetig := true } = some false ∧
    vermittlerErfasst t { a with nebentaetig := true, empfaengtGelder := true } = some true ∧
    vermittlerErfasst t { a with agent := false, konkurrierendeProdukte := false } = some true ∧
    vermittlerErfasst t { a with lebensOderAnlagezweck := false } = some false ∧
    vermittlerErfasst ⟨2025, 10, 31⟩ a = none ∧
    zustaendig t true = some .geldwaeschemeldestelle ∧ zustaendig t false = some .gewerbebehoerde333 ∧
    kanalGenuegt t ⟨true, true, true, .ja, .ja⟩ = some .ja ∧ kanalGenuegt t ⟨true, true, false, .ja, .ja⟩ = some .nein ∧
    kanalGenuegt t ⟨true, true, true, .offen, .ja⟩ = some .offen := by decide

/-- Begriffe: Ämter, Familie, Nahestehende, Sanktionen. -/
theorem geldwaesche_begriffe :
    let t := fassung365m
    wichtigesAmt t false .regierung = some .ja ∧ wichtigesAmt t true .regierung = some .nein ∧
    wichtigesAmt t false (.offizier true true false) = some .ja ∧ wichtigesAmt t false (.offizier true false false) = some .offen ∧
    wichtigesAmt t false (.staatsunternehmen false true false 0) = some .ja ∧ wichtigesAmt t false .sonstiges = some .offen ∧ wichtigesAmt t false (.staatsunternehmen false false true 0) = some .offen ∧
    familienmitglied t .ehepartnerOderGleichgestellt = some .ja ∧ familienmitglied t .ehepartnerEinesKindes = some .ja ∧
    familienmitglied t .lebensgefaehrte = some .offen ∧ familienmitglied t .andere = some .offen ∧
    nahestehend t .strohstruktur = some true ∧ nahestehend t .kind = some false ∧
    wirtschaftlicherEigentuemer t true .nein .ja .nein = some .ja ∧ wirtschaftlicherEigentuemer t false .ja .ja .ja = some .nein ∧
    geldwaescheOderTerrorfinanzierung t .nein .nein .ja = some .ja ∧ geschaeftsbeziehung t .ja .nein = some .nein ∧
    fuehrungsebene t .ja .ja = some .ja ∧ fuehrungsebene t .ja .nein = some .nein ∧ gruppe t .nein .ja = some .ja ∧
    gezielteSanktion t .einfrieren true false = some (true, false) ∧ gezielteSanktion t .bereitstellungsverbot true true = some (true, true) ∧
    gezielteSanktion t .andere true true = some (false, false) ∧ gezielteSanktion t .einfrieren false true = some (false, false) ∧
    wichtigesAmt ⟨2024, 12, 13⟩ false .regierung = none := by decide

/-- **§ 365n Z 3:** Das Ergebnis des WiEReG-Moduls (`AustrianLawLean.WiEReG.Eigentuemer.istWirtschaftlicherEigentuemer`, Anteile bei Gesellschaften) genügt; fehlt es, entscheiden die übrigen Wege. -/
theorem wiereg_eigentuemer_zaehlt :
    let t := fassung365m
    let w := fun p => Wertung.ofBool (AustrianLawLean.WiEReG.Eigentuemer.istWirtschaftlicherEigentuemer 10000 [.person 1 3000, .person 2 7000, .person 3 0] [] p)
    wirtschaftlicherEigentuemer t true .nein .nein (w 1) = some .ja ∧ wirtschaftlicherEigentuemer t true .nein .nein (w 3) = some .nein ∧
    wirtschaftlicherEigentuemer t true .ja .nein (w 3) = some .ja := by decide

/-- Risiko, Überwacher, Bestandteile. -/
theorem risiko_und_verfahren :
    let t := fassung365m
    pflichtenN1 t false = some [] ∧
    pflichtenN1 t true = some [.risikenBewerten, .bewertungAufzeichnen, .strategienUndKontrollen, .sanktionsumgehungMindern, .verhaeltnismaessig, .genehmigungDurchFuehrungsebene, .ueberwachenUndVerbessern] ∧
    ueberwacher t true = some .beauftragter ∧ ueberwacher t false = some .gewerbetreibender ∧
    bestandteileAbs4 t .nein .nein = some ⟨[.grundsaetzeKontrollenVerfahren, .risikomanagementpraxis, .sorgfaltspflichtenAuchBeiNeuenProdukten, .verdachtsmeldungen, .aufbewahrungVonUnterlagen,
      .interneKontrolle, .einhaltungDerVorschriften, .regelmaessigeUeberpruefungDerArbeit, .zuverlaessigkeitspruefungDerBeschaeftigten], []⟩ ∧
    (bestandteileAbs4 t .ja .nein).map (fun u => (u.jedenfalls.length, u.jedenfalls.getLast?)) = some (10, some .beauftragterAufFuehrungsebene) ∧
    (bestandteileAbs4 t .nein .ja).map (fun u => (u.jedenfalls.length, u.jedenfalls.getLast?)) = some (10, some .unabhaengigePruefung) ∧
    (bestandteileAbs4 t .offen .ja).map (fun u => (u.jedenfalls.length, u.offen)) = some (10, [.beauftragterAufFuehrungsebene]) ∧
    (bestandteileAbs4 t .ja .offen).map (fun u => (u.jedenfalls.length, u.offen)) = some (10, [.unabhaengigePruefung]) ∧
    pflichtenN1 ⟨2024, 12, 13⟩ true = none := by decide

set_option maxRecDepth 20000 in
/-- Beginn der Fassungen der §§ 365m1, 365n und 365n1. -/
theorem beginn_365m_bis_365n1 :
    (kunst ⟨2025, 11, 1⟩ .handelOderVermittlung 1).isSome = true ∧ (kunst ⟨2025, 10, 31⟩ .handelOderVermittlung 1).isSome = false ∧
    (makler ⟨2025, 11, 1⟩ (.miete 1)).isSome = true ∧ (makler ⟨2025, 10, 31⟩ (.miete 1)).isSome = false ∧
    (zustaendig ⟨2025, 11, 1⟩ true).isSome = true ∧ (zustaendig ⟨2025, 10, 31⟩ true).isSome = false ∧
    (kanalGenuegt ⟨2025, 11, 1⟩ ⟨true, true, true, .ja, .ja⟩).isSome = true ∧ (kanalGenuegt ⟨2025, 10, 31⟩ ⟨true, true, true, .ja, .ja⟩).isSome = false ∧
    (wichtigesAmt ⟨2024, 12, 14⟩ false .regierung).isSome = true ∧ (wichtigesAmt ⟨2024, 12, 13⟩ false .regierung).isSome = false ∧
    (pflichtenN1 ⟨2024, 12, 14⟩ true).isSome = true ∧ (pflichtenN1 ⟨2024, 12, 13⟩ true).isSome = false := by decide +kernel

end AustrianLawLean.GewO.Geldwaesche365m
