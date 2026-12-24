import AustrianLawLean.FMGwG.Sorgfaltspflichten
import AustrianLawLean.WiEReG.Eigentuemer
import AustrianLawLean.NO.Wirkungskreis

/-!
# Notare: Sorgfaltspflichten gegen Geldwäscherei (§§ 36a, 36b, 36d, 36e NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 36a (`NOR40263738`), § 36b (`NOR40221779`), § 36d (`NOR40221780`), § 36e (`NOR40190351`)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Wirtschaftliche Eigentümer Registergesetz (WiEReG, Gesetzesnummer `20009980`): § 11 (`NOR40281502`)

Zitate:
* **§ 36a NO:**
  * § 36a Abs 1 Satz 1: „Der Notar ist im Hinblick auf die hier besonders hohe Gefahr der Geldwäscherei (§ 165 StGB) oder Terrorismusfinanzierung (§ 278d StGB) verpflichtet, alle Geschäfte besonders sorgfältig zu prüfen, bei denen er im Namen und auf Rechnung seiner Partei Finanz- oder Immobilientransaktionen durchführt oder für seine Partei an deren Planung oder Durchführung mitwirkt und die Folgendes betreffen:“
  * § 36a Abs 1 Z 1: „den Kauf oder den Verkauf von Immobilien oder Unternehmen,“
  * § 36a Abs 1 Z 2: „die Verwaltung von Geld, Wertpapieren oder sonstigen Vermögenswerten, die Eröffnung oder Verwaltung von Bank-, Spar- oder Wertpapierkonten oder“
  * § 36a Abs 1 Z 3: „die Gründung, den Betrieb oder die Verwaltung von Trusts, Gesellschaften, Stiftungen oder ähnlichen Strukturen, einschließlich der Beschaffung der zur Gründung, zum Betrieb oder zur Verwaltung von Gesellschaften erforderlichen Mittel.“
  * § 36a Abs 2 Satz 1: „Der Notar hat angemessene und geeignete Strategien und Verfahren zur Erfüllung der ihm im Rahmen der Bekämpfung von Geldwäscherei (§ 165 StGB) und Terrorismusfinanzierung (§ 278d StGB) auferlegten Sorgfaltspflichten in Ansehung von Parteien, Verdachtsmeldungen, der Aufbewahrung von Aufzeichnungen, interner Kontrolle, Risikobewertung und Risikomanagement sowie zur Sicherstellung der Einhaltung der einschlägigen Vorschriften und der Kommunikation innerhalb seiner Kanzlei einzuführen und aufrechtzuerhalten, um Transaktionen, die mit Geldwäscherei (§ 165 StGB) oder Terrorismusfinanzierung (§ 278d StGB) zusammenhängen, vorzubeugen und diese zu verhindern.“
  * § 36a Abs 2 Satz 2: „Davon umfasst sind auch in einem angemessenen Verhältnis zu seiner konkreten Geschäftstätigkeit und Art und Größe seiner Kanzlei stehende Strategien, Kontrollen und Verfahren (einschließlich einer dahingehenden Mitarbeiterüberprüfung) zur wirksamen Minderung und Steuerung der auf Unionsebene, innerstaatlicher Ebene sowie bei sich selbst (Abs. 3) ermittelten Risiken von Geldwäscherei (§ 165 StGB) und Terrorismusfinanzierung (§ 278d StGB).“
  * § 36a Abs 2 Satz 3: „Die laufende Einhaltung der Strategien, Kontrollen und Verfahren ist zu überwachen; soweit erforderlich sind die getroffenen Maßnahmen zu verbessern.“
  * § 36a Abs 3 Satz 1: „Der Notar hat ferner eine Analyse und Bewertung des für ihn bestehenden Risikos der Inanspruchnahme seiner Tätigkeit zu Zwecken der Geldwäscherei (§ 165 StGB) und Terrorismusfinanzierung (§ 278d StGB) durchzuführen, wobei dies in einem angemessenen Verhältnis zu seiner konkreten Geschäftstätigkeit und Art und Größe seiner Kanzlei zu stehen hat.“
  * § 36a Abs 3 Satz 2: „Risikofaktoren, die sich bezogen auf seine Kunden, auf bestimmte Länder und geografische Gebiete oder auf bestimmte Produkte, Dienstleistungen, Transaktionen oder Vertriebskanäle ergeben, sind dabei besonders zu berücksichtigen.“
  * § 36a Abs 3 Satz 3: „Diese Risikobewertungen sind vom Notar aufzuzeichnen, auf aktuellem Stand zu halten und auf Anforderung der Notariatskammer zur Verfügung zu stellen.“
  * § 36a Abs 3 Satz 4: „Tatsachen, die der Notar unter den in § 36c Abs. 1 dritter Satz genannten Voraussetzungen erfahren hat, müssen nicht in die schriftlichen Risikobewertungen aufgenommen werden.“
  * § 36a Abs 4: „Um feststellen zu können, ob es sich bei einer Partei oder deren wirtschaftlichem Eigentümer um eine politisch exponierte Person, ein Familienmitglied einer politisch exponierten Person oder um eine einer politisch exponierten Person bekanntermaßen nahestehende Person (§ 36f Abs. 2 bis 4) handelt, hat der Notar ferner ein in einem angemessenen Verhältnis zu seiner konkreten Geschäftstätigkeit und Art und Größe seiner Kanzlei stehendes, risikobasierte Verfahren einschließendes Risikomanagementsystem einzuführen und aufrecht zu erhalten.“
  * § 36a Abs 5 Satz 1: „Der Notar hat darüber hinaus gezielte finanzielle Sanktionen im Zusammenhang mit Proliferationsfinanzierung zu beachten, die gemäß dem Beschluss (GASP) 2016/849 des Rates vom 27. Mai 2016 über restriktive Maßnahmen gegen die Demokratische Volksrepublik Korea und zur Aufhebung des Beschlusses 2013/183/GASP, ABl. Nr. L 141 vom 28.05.2016 S. 79, und dem Beschluss 2010/413/GASP des Rates vom 26. Juli 2010 über restriktive Maßnahmen gegen Iran und zur Aufhebung des Gemeinsamen Standpunkts 2007/140/GASP, ABl. Nr. L 195 vom 27.07.2010 S. 39, sowie gemäß der Verordnung (EU) 2017/1509 des Rates vom 30. August 2017 über restriktive Maßnahmen gegen die Demokratische Volksrepublik Korea und zur Aufhebung der Verordnung (EG) Nr. 329/2007, ABl. Nr. L 224 vom 31.08.2017, S. 1, und der Verordnung (EU) Nr. 267/2012 des Rates vom 23. März 2012 über restriktive Maßnahmen gegen Iran und zur Aufhebung der Verordnung (EU) Nr. 961/2010, ABl. Nr. L 88 vom 24.03.2012 S. 1, verhängt werden und sowohl das Einfrieren von Vermögenswerten als auch das Verbot, Gelder oder andere Vermögenswerte unmittelbar oder mittelbar zugunsten der Personen und Organisationen bereitzustellen, umfassen, die in Beschlüssen des Rates auf der Grundlage von Art. 29 des Vertrags über die Europäische Union auf der Grundlage von Art. 215 des Vertrags über die Arbeitsweise der Europäischen Union benannt wurden.“
  * § 36a Abs 5 Satz 2: „Zu diesem Zweck ist eine Risikoanalyse zu erstellen und es sind Strategien, Kontrollen und Verfahren einzurichten, um das Risiko der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung zu mindern und zu steuern.“
  * § 36a Abs 5 Satz 3: „Die Abs. 2 und 3 sind sinngemäß anzuwenden, wobei die danach vorzusehenden Instrumente Maßnahmen zur Erkennung von Risikofaktoren und potenziellen Anzeichen für die Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung oder potenziell risikogeneigten Konstellationen sowie ein entsprechendes Risikomanagementsystem zu umfassen haben.“
  * § 36a Abs 5 Satz 4: „Sinngemäß anzuwenden ist ferner § 49 Abs. 3.“
  * § 36a Abs 6 Satz 1: „Die in schriftlicher Form festzulegenden und laufend anzuwendenden Strategien, Kontrollen und Verfahren nach Abs. 5 haben ebenso wie die entsprechende Risikoanalyse in einem angemessenen Verhältnis zur konkreten Geschäftstätigkeit und Art und Größe der Kanzlei zu stehen.“
  * § 36a Abs 6 Satz 2: „Die Angestellten und sonstigen Mitarbeiter des Notars sind mit diesen Instrumenten durch geeignete und angemessene Maßnahmen vertraut zu machen (§ 117 Abs. 1).“
  * § 36a Abs 6 Satz 3: „Die Einhaltung der internen Vorschriften, die Teil der Strategien, Kontrollen und Verfahren sind, ist zu überwachen; soweit erforderlich sind die getroffenen Maßnahmen zu verbessern.“
* **§ 36b NO:**
  * § 36b Abs 1 Satz 1: „Bei Vorliegen eines der in § 36a Abs. 1 angeführten Geschäfte ist der Notar verpflichtet, die Identität seiner Partei und jene des wirtschaftlichen Eigentümers (§ 36d) festzustellen und zu prüfen:“
  * § 36b Abs 1 Z 1: „bei Anknüpfung eines auf gewisse Dauer angelegten Auftragsverhältnisses (Geschäftsbeziehung) vor Annahme des Auftrags,“
  * § 36b Abs 1 Z 2: „bei allen sonstigen Geschäften, bei denen die Auftragssumme (die Bemessungsgrundlage nach dem NTG) mindestens 15 000 Euro beträgt, und zwar unabhängig davon, ob das Geschäft in einem einzigen Vorgang oder in mehreren Vorgängen, zwischen denen eine Verbindung zu bestehen scheint, getätigt wird, vor Durchführung des Geschäfts; ist die Auftragssumme (die Höhe der Bemessungsgrundlage) zunächst nicht bekannt, so ist die Identität festzustellen, sobald absehbar ist oder fest steht, dass die Auftragssumme (die Höhe der Bemessungsgrundlage) voraussichtlich mindestens 15 000 Euro beträgt,“
  * § 36b Abs 1 Z 3: „wenn er weiß, den Verdacht oder berechtigten Grund zu der Annahme hat, dass das Geschäft der Geldwäscherei (§ 165 StGB) oder der Terrorismusfinanzierung (§ 278d StGB) dient oder“
  * § 36b Abs 1 Z 4: „wenn er Zweifel an der Echtheit oder Angemessenheit der erhaltenen Identitätsnachweise hat.“
  * § 36b Abs 2 Satz 1: „Die Identität der Partei ist durch persönliche Vorlage eines amtlichen Lichtbildausweises, durch einen amtlich dokumentierten, in gleicher Weise beweiskräftigen Vorgang oder auf der Grundlage von Dokumenten, Daten oder Informationen, die von einer glaubwürdigen und unabhängigen Quelle stammen, zu überprüfen.“
  * § 36b Abs 2 Satz 2: „Nach Maßgabe der verfügbaren technischen Voraussetzungen umfasst dies auch gesetzlich vorgesehene oder anerkannte sichere Verfahren und Mittel für die Identitätsfeststellung auf elektronischem Weg oder aus der Ferne sowie solche elektronische Identifizierungsmittel, die über ein von einem Mitgliedstaat der Europäischen Union gemäß Art. 9 Abs. 1 der Verordnung (EU) Nr. 910/2014 über elektronische Identifizierung und Vertrauensdienste für elektronische Transaktionen im Binnenmarkt und zur Aufhebung der Richtlinie 1999/93/EG, ABl. Nr. L 257 vom 28.08.2014 S. 73, in der Fassung der Berichtigung ABl. Nr. L 155 vom 14.06.2016 S. 44 (im Folgenden: eIDAS-VO), notifiziertes elektronisches Identifizierungssystem ausgestellt werden und dem Sicherheitsniveau … substanziell … oder … hoch … (Art. 8 Abs. 2 lit. b und c eIDAS-VO) entsprechen.“
  * § 36b Abs 2 Satz 3: „Als amtlicher Lichtbildausweis im Sinn des ersten Satzes gelten von einer staatlichen Behörde ausgestellte Dokumente, die mit einem nicht austauschbaren, erkennbaren Kopfbild der betreffenden Person versehen sind und den Namen, die Unterschrift und, soweit dies nach dem Recht des ausstellenden Staates vorgesehen ist, auch das Geburtsdatum der Person sowie die ausstellende Behörde enthalten.“
  * § 36b Abs 2 Satz 4: „Schreitet für die Partei ein Vertreter ein, so ist dessen Identität in gleicher Weise festzustellen.“
  * § 36b Abs 2 Satz 5: „Die Vertretungsbefugnis ist anhand geeigneter Bescheinigungen zu überprüfen.“
  * § 36b Abs 3: „Ist die Partei bei Anknüpfung der Geschäftsbeziehung oder Durchführung des Geschäfts nicht physisch anwesend (Ferngeschäft), so hat der Notar diesen Umstand bei der von ihm auf risikobasierter Grundlage vorzunehmenden Beurteilung (Abs. 8) angemessen zu berücksichtigen und erforderlichenfalls zusätzliche geeignete und beweiskräftige Maßnahmen zu ergreifen, um die Identität der Partei verlässlich festzustellen und zu prüfen.“
  * § 36b Abs 4 Satz 1: „Der Notar hat angemessene Maßnahmen zur Überprüfung der Identität des wirtschaftlichen Eigentümers zu setzen.“
  * § 36b Abs 4 Satz 2: „Im Fall von juristischen Personen, Trusts, Gesellschaften, Stiftungen und vergleichbar vereinbarten Strukturen schließt dies angemessene Maßnahmen ein, um die konkrete Eigentums- und Kontrollstruktur zu verstehen.“
  * § 36b Abs 4 Satz 3: „Eine angemessene Maßnahme ist die Einsicht in das Register der wirtschaftlichen Eigentümer nach Maßgabe des § 11 WiEReG.“
  * § 36b Abs 4 Satz 4: „Werden die Begünstigten von Trusts oder von vergleichbar vereinbarten Strukturen nach besonderen Merkmalen oder nach Kategorie bestimmt, so hat der Notar ausreichende Informationen einzuholen, um zu gewährleisten, dass ihm zum Zeitpunkt der Auszahlung oder zu dem Zeitpunkt, zu dem der Begünstigte seine erworbenen Rechte wahrnimmt, die Feststellung der Identität des Begünstigten möglich sein wird.“
  * § 36b Abs 4 Satz 5: „Der Nachweis der Identität des jeweiligen Auftraggebers hat bei natürlichen Personen durch Vorlage des Originals oder einer Kopie des amtlichen Lichtbildausweises des jeweiligen Auftraggebers zu erfolgen, bei juristischen Personen durch beweiskräftige Urkunden.“
  * § 36b Abs 4 Satz 6: „Über die von ihm getroffenen Maßnahmen zur Ermittlung des wirtschaftlichen Eigentümers im Sinn des § 2 Z 1 lit. a und b WiEReG hat der Notar Aufzeichnungen zu führen und aufzubewahren.“
  * § 36b Abs 4a Satz 1: „Bei Anknüpfung einer neuen Geschäftsbeziehung zu einem Rechtsträger im Sinn des § 1 Abs. 2 WiEReG ist im Rahmen der Feststellung der Identität des wirtschaftlichen Eigentümers ein Auszug aus dem Register der wirtschaftlichen Eigentümer (§ 7 Abs. 1 WiEReG) einzuholen.“
  * § 36b Abs 4a Satz 2: „Handelt es sich um einen solchen Rechtsträger mit Sitz in einem anderen Mitgliedstaat der Europäischen Union oder einem Drittland, in dem eine Verpflichtung zur Registrierung des wirtschaftlichen Eigentümers in einem den Anforderungen der Art. 30 und 31 der Richtlinie (EU) 2015/849 zur Verhinderung der Nutzung des Finanzsystems zum Zwecke der Geldwäsche und der Terrorismusfinanzierung, zur Änderung der Verordnung (EU) Nr. 648/2012 und zur Aufhebung der Richtlinie 2005/60/EG und der Richtlinie 2006/70/EG, ABl. Nr. L 141 vom 05.06.2015 S. 73, in der Fassung der Richtlinie (EU) 2018/843 zur Änderung der Richtlinie (EU) 2015/849 zur Verhinderung der Nutzung des Finanzsystems zum Zwecke der Geldwäsche und der Terrorismusfinanzierung und zur Änderung der Richtlinien 2009/138/EG und 2013/36/EU, ABl. Nr. L 156 vom 19.06.2018 S. 43, entsprechenden Register besteht und ein solches Register auch tatsächlich eingerichtet ist, so hat der Notar gegebenenfalls einen Nachweis der Registrierung oder einen Auszug aus diesem Register einzuholen; die Überprüfung der Identität des wirtschaftlichen Eigentümers kann auch erst während der Begründung der Geschäftsbeziehung abgeschlossen werden, wenn dies notwendig ist, um den normalen Geschäftsablauf nicht zu unterbrechen, und ein geringeres Risiko der Geldwäscherei oder Terrorismusfinanzierung besteht.“
  * § 36b Abs 4b: „Ist der ermittelte wirtschaftliche Eigentümer ein Angehöriger der obersten Führungsebene gemäß § 2 Z 1 lit. b WiEReG, so hat der Notar die erforderlichen angemessenen Maßnahmen zu ergreifen, um die Identität der natürlichen Person, die die Position als Angehöriger der Führungsebene innehat, zu überprüfen, und Aufzeichnungen über die ergriffenen Maßnahmen sowie über etwaige während des Überprüfungsvorgangs aufgetretene Schwierigkeiten zu führen und aufzubewahren.“
  * § 36b Abs 5 Satz 1: „Der Notar hat die nach Abs. 2 bis 4b zur Feststellung der Identität vorgelegten oder von ihm eingeholten Unterlagen soweit als möglich im Original aufzubewahren.“
  * § 36b Abs 5 Satz 2: „Bei amtlichen Lichtbildausweisen und anderen Unterlagen, deren Aufbewahrung im Original nicht möglich oder nicht tunlich ist, sind Kopien anzufertigen und aufzubewahren.“
  * § 36b Abs 5 Satz 3: „Entsprechendes gilt – soweit verfügbar – für Informationen, die bei der Feststellung und Prüfung der Identität unter Verwendung eines in Abs. 2 zweiter Satz genannten Verfahrens oder Identifizierungsmittels eingeholt wurden.“
  * § 36b Abs 6 Satz 1: „Der Notar hat den Zweck und die angestrebte Art der Geschäftsbeziehung oder des Geschäfts anhand der ihm zur Verfügung stehenden oder erforderlichenfalls einzuholenden Informationen aufgrund einer risikobasierten Beurteilung zu bewerten und die Geschäftsbeziehung laufend zu überwachen; die Informationen sind von ihm aufzubewahren.“
  * § 36b Abs 6 Satz 2: „Er hat Hintergrund und Zweck aller Geschäftsbeziehungen und Geschäfte, die komplex sind oder der Abwicklung ungewöhnlich großer oder aufgrund ihrer Konstruktion oder ihres Musters ungewöhnlicher Transaktionen dienen oder keinen offensichtlichen wirtschaftlichen oder rechtmäßigen Zweck haben, zu untersuchen, soweit dies im angemessenen Rahmen möglich ist; um zu bestimmen, ob solche Geschäftsbeziehungen und Geschäfte verdächtig sind, hat der Notar insbesondere den Umfang und die Art ihrer Überwachung zu verstärken.“
  * § 36b Abs 6 Satz 3: „Eine Verpflichtung zu einer solchen erhöhten Aufmerksamkeit des Notars besteht ferner jedenfalls dann, wenn an einer Geschäftsbeziehung oder einer Transaktion ein von der Europäischen Kommission in einem gemäß Art. 9 Abs. 2 der Richtlinie (EU) 2015/849 erlassenen delegierten Rechtsakt ermitteltes Drittland mit hohem Risiko oder eine natürliche oder juristische Person mit Wohnsitz oder Sitz in einem solchen Drittland beteiligt ist.“
  * § 36b Abs 6 Satz 4: „Gegenüber der Partei hat der Notar diesfalls jedenfalls die in § 9a Abs. 1 des Bundesgesetzes zur Verhinderung der Geldwäscherei und Terrorismusfinanzierung im Finanzmarkt (FM-GwG) angeführten verstärkten Sorgfaltsmaßnahmen sinngemäß anzuwenden.“
  * § 36b Abs 6 Satz 5: „Darüber hinaus kann die Bundesministerin für Justiz mit Verordnung im Einklang mit den internationalen Pflichten der Europäischen Union und unter Bedachtnahme auf § 9a Abs. 4 FM-GwG“
  * § 36b Abs 6 Z 1: „eine oder mehrere zusätzliche, von den Notaren einzuhaltende risikomindernde Maßnahmen hinsichtlich aller oder bestimmter Drittländer mit hohem Risiko vorsehen, die aus einem oder mehreren der in § 9a Abs. 2 Z 1 bis 3 FM-GwG genannten Elemente bestehen, oder“
  * § 36b Abs 6 Z 2: „gegebenenfalls in sinngemäßer Anwendung des § 9a Abs. 3 Z 1 bis 3 FM-GwG eine oder mehrere der dort genannten Maßnahmen für den Umgang mit allen oder bestimmten Drittländern mit hohem Risiko“
  * § 36b Abs 6 Schlussteil Satz 1: „anordnen.“
  * § 36b Abs 6 Schlussteil Satz 2: „Vor der Erlassung Erlass einer Verordnung nach Z 1 oder 2 hat die Bundesministerin für Justiz die Europäische Kommission zu unterrichten.“
  * § 36b Abs 6 Schlussteil Satz 3: „Die Überwachung schließt eine Überprüfung der im Verlauf der Geschäftsbeziehung abgewickelten Transaktionen mit ein, um sicherzustellen, dass diese mit den Kenntnissen des Notars über die Partei, deren Geschäftstätigkeit und Risikoprofil einschließlich erforderlichenfalls der Quelle der Mittel zusammenpassen.“
  * § 36b Abs 6 Schlussteil Satz 4: „Der Notar hat dafür zu sorgen, dass die jeweiligen Dokumente, Daten oder Informationen stets aktualisiert werden.“
  * § 36b Abs 6 Schlussteil Satz 5: „Die den Notar treffenden Sorgfaltspflichten gelten auch für alle bestehenden Geschäftsbeziehungen unabhängig davon, wann sie begründet worden sind.“
  * § 36b Abs 6a Satz 1: „Eine Anwendung der Sorgfaltspflichten auf risikobasierter Grundlage hat bei bestehenden Geschäftsbeziehungen insbesondere dann zu erfolgen, wenn der Notar“
  * § 36b Abs 6a Z 1: „Kenntnis von einer Änderung maßgeblicher Umstände bei der Partei erlangt oder er“
  * § 36b Abs 6a Z 2: „aufgrund anderer Rechtsvorschriften verpflichtet ist, die Partei im Laufe des betreffenden Kalenderjahres zu kontaktieren, um etwaige einschlägige Informationen über den oder die wirtschaftlichen Eigentümer zu überprüfen; eine entsprechende Verpflichtung zur Kontaktaufnahme kann sich dabei gegebenenfalls auch aus der Richtlinie 2011/16/EU über die Zusammenarbeit der Verwaltungsbehörden im Bereich der Besteuerung und zur Aufhebung der Richtlinie 77/799/EWG, ABl. Nr. L 64 vom 11.03.2011 S. 1, zuletzt geändert durch die Richtlinie (EU) 2018/822, ABl. Nr. L 139 vom 05.06.2018 S. 1, ergeben.“
  * § 36b Abs 7 Satz 1: „Ist der Notar nicht oder nicht mehr in der Lage, die Identität der Partei und jene des wirtschaftlichen Eigentümers festzustellen und zu prüfen oder Informationen über den Zweck und die angestrebte Art der Geschäftsbeziehung einzuholen, darf das Auftragsverhältnis nicht begründet und die Transaktion nicht durchgeführt werden; eine bereits bestehende Geschäftsbeziehung ist zu beenden.“
  * § 36b Abs 7 Satz 2: „Überdies ist eine Meldung an den Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) in Erwägung zu ziehen.“
  * § 36b Abs 7 Satz 3: „Dies gilt auch, wenn die Partei mutwillig einem berechtigten Auskunftsverlangen des Notars im Rahmen seiner Identifizierungsverpflichtung nicht nachkommt.“
  * § 36b Abs 7 Satz 4: „§ 36c Abs. 1 dritter Satz gilt sinngemäß.“
  * § 36b Abs 8 Satz 1: „Der Notar hat den Umfang der ihn nach den voranstehenden Absätzen treffenden Pflichten anhand einer von ihm vorzunehmenden risikobasierten Beurteilung zu bestimmen, wobei bei dieser Beurteilung und Bewertung der Risiken von Geldwäscherei (§ 165 StGB) und Terrorismusfinanzierung (§ 278d StGB) zumindest der Zweck des Geschäfts oder der Geschäftsbeziehung, die Höhe der von einem Kunden aufgewendeten Vermögenswerte oder der Umfang der ausgeführten Transaktionen sowie die Regelmäßigkeit oder die Dauer der Geschäftsbeziehung zu berücksichtigen sind; jedenfalls Bedacht zu nehmen hat der Notar dabei ferner auf die in den Anlagen II und III zum FM-GwG dargelegten Faktoren für ein potenziell geringeres oder höheres Risiko.“
  * § 36b Abs 8 Satz 2: „Die Angemessenheit dieser Maßnahmen hat der Notar der Notariatskammer über deren Aufforderung entsprechend darzulegen.“
  * § 36b Abs 8 Satz 3: „Tatsachen, die der Notar unter den in § 36c Abs. 1 dritter Satz genannten Voraussetzungen erfahren hat, sind davon nicht umfasst.“
  * § 36b Abs 9 Satz 1: „Soweit der Notar weiß, den Verdacht oder berechtigten Grund zu der Annahme hat, dass das Geschäft der Geldwäscherei (§ 165 StGB) oder der Terrorismusfinanzierung (§ 278d StGB) dient oder damit im Zusammenhang steht, und er gleichzeitig Grund zu der Annahme hat, dass die Partei durch die Durchführung der von ihm nach dieser Bestimmung zu setzenden Schritte Kenntnis von dem gegen sie bestehenden Verdacht erhalten würde, ist der Notar nicht verpflichtet, die in Entsprechung seiner Identifizierungs- und sonstigen Sorgfaltspflichten getroffenen Maßnahmen fortzusetzen und zu beenden.“
  * § 36b Abs 9 Satz 2: „Er hat aber unverzüglich eine Meldung an den Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) zu erstatten, soweit nicht die Voraussetzungen nach § 36c Abs. 1 dritter Satz erfüllt sind; § 36c Abs. 2 ist anzuwenden.“
  * § 36b Abs 10 Satz 1: „Mit Ausnahme der Verpflichtung zur laufenden Überwachung der Geschäftsbeziehung kann der Notar zur Erfüllung der ihn nach den voranstehenden Absätzen treffenden Pflichten auf Dritte zurückzugreifen, soweit ihm nicht Hinweise vorliegen, die eine gleichwertige Pflichtenerfüllung bezweifeln lassen.“
  * § 36b Abs 10 Satz 2: „Die endgültige Verantwortung für die Erfüllung dieser Anforderungen verbleibt jedoch beim Notar, der auf den Dritten zurückgreift.“
  * § 36b Abs 10 Satz 3: „Als Dritte können dabei nur“
  * § 36b Abs 10 Z 1: „Kredit- und Finanzinstitute mit Sitz im Inland, sofern sie nicht ausschließlich über eine Berechtigung für die Durchführung des Wechselstubengeschäfts (§ 1 Abs. 1 Z 22 BWG) verfügen, und Notare, Rechtsanwälte, Wirtschaftsprüfer, Steuerberater, Bilanzbuchhalter, Buchhalter und Personalverrechner mit Sitz im Inland, sowie“
  * § 36b Abs 10 Z 2 Satz 1: „Kredit- und Finanzinstitute gemäß Art. 3 Z 1 und 2 der Richtlinie (EU) 2015/849, sofern sie nicht ausschließlich über eine Berechtigung für die Durchführung des Wechselstubengeschäfts verfügen, und Notare, Rechtsanwälte, Wirtschaftsprüfer, Steuerberater, Bilanzbuchhalter, Buchhalter und Personalverrechner jeweils mit Sitz in einem anderen Mitgliedstaat sowie diesen entsprechende Verpflichtete mit Sitz in einem Drittland,“
  * § 36b Abs 10 Z 2 lit a: „deren Sorgfalts- und Aufbewahrungspflichten den in der Richtlinie (EU) 2015/849 festgelegten entsprechen und“
  * § 36b Abs 10 Z 2 lit b: „die einer Aufsicht in Bezug auf die Einhaltung dieser Pflichten unterliegen, die Art. 47 und 48 der Richtlinie (EU) 2015/849 entspricht,“
  * § 36b Abs 10 Schlussteil Satz 1: „herangezogen werden.“
  * § 36b Abs 10 Schlussteil Satz 2: „Auf Dritte, die in Drittländern mit hohem Risiko (Abs. 6 dritter Satz) niedergelassen sind, darf der Notar nicht zurückgreifen.“
  * § 36b Abs 11 Satz 1: „Der Notar hat bei dem Dritten die notwendigen Informationen zu den in Abs. 10 erster Satz genannten Sorgfaltspflichten unverzüglich einzuholen.“
  * § 36b Abs 11 Satz 2: „Er hat weiters angemessene Schritte zu unternehmen, um zu gewährleisten, dass der Dritte ihm unverzüglich auf sein Ersuchen Kopien der bei der Erfüllung dieser Sorgfaltspflichten verwendeten Unterlagen sowie anderer maßgeblicher Unterlagen über die Identität des Kunden oder des wirtschaftlichen Eigentümers weiterleiten kann, dies einschließlich von Informationen, die bei der Feststellung und Prüfung der Identität unter Verwendung eines in Abs. 2 zweiter Satz genannten Verfahrens oder Identifizierungsmittels eingeholt wurden.“
  * § 36b Abs 12: „Die Abs. 10 und 11 gelten nicht in Fällen der Beiziehung einer nicht die Voraussetzungen an Dritte nach Abs. 10 erfüllenden externen Hilfskraft durch den Notar, bei denen die Hilfskraft aufgrund der mit ihr getroffenen vertraglichen Vereinbarung unmittelbar in die Organisation oder die internen Abläufe der Notariatskanzlei eingebunden ist.“
* **§ 36d NO:**
  * § 36d: „Wirtschaftliche Eigentümer sind alle natürlichen Personen, in deren Eigentum oder unter deren Kontrolle die Partei letztlich steht oder in deren Auftrag sie handelt; der Begriff des wirtschaftlichen Eigentümers umfasst dabei zumindest den in § 2 Z 1 bis 3 WiEReG angeführten Personenkreis.“
* **§ 36e NO:**
  * § 36e Abs 1 Satz 1: „Ausgenommen in den Fällen des § 36b Abs. 1 Z 3 und Abs. 6 zweiter und dritter Satz entfallen die in § 36b angeführten Verpflichtungen des Notars, wenn sich aufgrund der von ihm vorzunehmenden Risikoanalyse einschließlich der dabei zu berücksichtigenden Risikofaktoren (§ 36a Abs. 3) und deren Bewertung insbesondere anhand der in der Anlage II zum FM-GwG dargelegten Faktoren für ein potenziell geringeres Risiko ergibt, dass bezogen auf ein konkretes Geschäft oder eine konkrete Geschäftsbeziehung nur ein geringeres Risiko der Geldwäscherei (§ 165 StGB) oder der Terrorismusfinanzierung (§ 278d StGB) besteht.“
  * § 36e Abs 1 Satz 2: „Dies kann insbesondere dann der Fall sein, wenn die Partei“
  * § 36e Abs 1 Z 1: „ein Kredit- oder Finanzinstitut, das in den Anwendungsbereich der Richtlinie (EU) 2015/849 fällt oder in einem Drittland ansässig ist, das dort gleichwertigen wie in der Richtlinie (EU) 2015/849 vorgesehenen Anforderungen und Pflichten unterworfen ist und einer Aufsicht in Bezug auf deren Einhaltung unterliegt,“
  * § 36e Abs 1 Z 2: „eine inländische Behörde oder“
  * § 36e Abs 1 Z 3 Satz 1: „eine sonstige Behörde oder öffentliche Einrichtung ist,“
  * § 36e Abs 1 Z 3 lit a: „die auf Grundlage des Vertrags über die Europäische Union, der Verträge zur Gründung der Europäischen Gemeinschaften oder des Sekundärrechts der Gemeinschaft mit öffentlichen Aufgaben betraut wurde und“
  * § 36e Abs 1 Z 3 lit b: „deren Identität öffentlich nachprüfbar und transparent ist und zweifelsfrei feststeht und“
  * § 36e Abs 1 Z 3 lit c: „deren Tätigkeiten und Rechnungslegungspraktiken transparent sind und“
  * § 36e Abs 1 Z 3 lit d: „die gegenüber einem Organ der Gemeinschaft oder den Behörden eines Mitgliedstaats rechenschaftspflichtig ist oder für die anderweitige Kontroll- und Gegenkontrollmechanismen zur Überprüfung ihrer Tätigkeit bestehen.“
  * § 36e Abs 2 Satz 1: „Vor der Anwendung vereinfachter Sorgfaltspflichten im Sinn von Abs. 1 hat sich der Notar durch geeignete Maßnahmen in angemessener Weise davon zu vergewissern, dass das konkrete Geschäft oder die konkrete Geschäftsbeziehung tatsächlich mit einem geringeren Risiko der Geldwäscherei (§ 165 StGB) oder der Terrorismusfinanzierung (§ 278d StGB) verbunden ist.“
  * § 36e Abs 2 Satz 2: „Ist dies nicht oder nicht hinreichend möglich, so dürfen die vereinfachten Sorgfaltspflichten nicht angewendet werden.“
  * § 36e Abs 3: „Auch in den Fällen, in denen berechtigterweise vereinfachte Sorgfaltspflichten angewendet wurden, hat der Notar die Transaktion und die Geschäftsbeziehung in ausreichendem Maß zu überwachen, um die Aufdeckung ungewöhnlicher oder verdächtiger Transaktionen zu ermöglichen.“

* **§ 11 WiEReG:**
  * § 11 Abs 1 Satz 1: „Verpflichtete dürfen sich bei der Anwendung ihrer Sorgfaltspflichten gegenüber Kunden nicht ausschließlich auf die im Register enthaltenen Angaben über die wirtschaftlichen Eigentümer eines Rechtsträgers verlassen, sondern haben bei der Erfüllung ihrer Sorgfaltspflichten nach einem risikobasierten Ansatz vorzugehen.“
  * § 11 Abs 1 Satz 2: „Der Auszug aus dem Register gemäß § 9 Abs. 4 und gemäß § 10 kann zur Feststellung der wirtschaftlichen Eigentümer, nicht aber zur Überprüfung der wirtschaftlichen Eigentümer herangezogen werden.“
  * § 11 Abs 2 Satz 1: „Die Überprüfung der Identität des wirtschaftlichen Eigentümers kann auf Basis eines vollständigen erweiterten Auszuges aus dem Register gemäß § 9 Abs. 5 erfolgen, sofern keine Faktoren für ein erhöhtes Risiko vorliegen und sich der Verpflichtete durch Rückfrage bei seinem Kunden vergewissert hat, dass keine von dem erweiterten Auszug abweichenden Kontrollverhältnisse oder Treuhandbeziehungen bestehen und er daher überzeugt ist zu wissen, wer der wirtschaftliche Eigentümer ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz unter ‚NO §36a‘ (1 Treffer), ‚§36b‘, ‚§36d‘, ‚§36e‘ (je 0). Nicht abgefragt: VwGH, VfGH.

* § 36a, OLG Wien als Disziplinargericht **RG0000146** (`ECLI:AT:OLG0639:2017:RG0000146`, 122Ds2/17y): »Keine Vergewisserung über Sprachkenntnis. Keine Strategien zur Bekämpfung von Geldwäscherei.« Leitsatz ohne Begründung, zweite Instanz; erging zu einer früheren Fassung.

## Spannungen

**Wortlautfragen:**
* § 36a Abs 1: ‚und die Folgendes betreffen‘ wird auf beide Alternativen (Durchführen und Mitwirken) bezogen (Lesart).
* § 36e Abs 1 lässt die Verpflichtungen ‚entfallen‘, Abs 2 spricht von ‚vereinfachten Sorgfaltspflichten‘; das Modell rechnet den Entfall nach Abs 1 und das Verbot nach Abs 2, die Überwachung nach Abs 3 bleibt.
* § 36b Abs 5 Satz 2: Ob ‚deren Aufbewahrung im Original nicht möglich oder nicht tunlich ist‘ auch die Lichtbildausweise einschränkt, lässt der Satzbau offen; das Modell liest es auf beide (Lesart).
* § 36b Abs 1 Z 2: Die Summe verbundener Vorgänge; ob die Verbindung nur scheint, ist Eingabe.
* Schreibfehler im RIS: § 36b Abs 6 ‚Vor der Erlassung Erlass‘; § 36b Abs 10 ‚zurückzugreifen‘; § 36a Abs 4 ‚risikobasierte Verfahren‘. Nur genannt.

## Befunde

* **Warum der Ausweis:** Bei einem Kauf oder Verkauf von Immobilien oder Unternehmen, bei Vermögensverwaltung oder Gesellschaftsgründung muss der Notar prüfen, wer Sie sind: bei Dauermandaten vor der Annahme, sonst ab 15 000 Euro vor der Durchführung, bei Verdacht und bei Zweifeln am Ausweis immer (`no_anlass_beispiele`).
* **Vereinfachung:** Bei geringem Risiko entfallen die Pflichten, nie aber bei Verdacht, ungewöhnlichen Geschäften oder Ländern mit hohem Risiko (`no_vereinfachung_beispiele`).

## Annahmen

* Die Auftragssumme ist die Bemessungsgrundlage nach dem NTG in Cent; die Verbindung mehrerer Vorgänge sagt der Aufrufer durch die Liste.
* Die Beurteilung als wirtschaftlicher Eigentümer nach § 2 Z 1 WiEReG übernimmt `WiEReG.Eigentuemer.istWirtschaftlicherEigentuemer`; die Z 2 und 3 sind Eingabe (`andereBeteiligung`).

## Nicht modelliert

* @nicht-modelliert 10001677/p36a/abs2/satz1: Strategien und Verfahren einzurichten, ohne Zahl, Frist oder Ausnahme.
* @nicht-modelliert 10001677/p36a/abs2/satz2: Umfang der Verfahren (Verhältnis zur Kanzlei), ohne Rechenregel.
* @nicht-modelliert 10001677/p36a/abs2/satz3: Überwachung der Verfahren, ohne Frist.
* @nicht-modelliert 10001677/p36a/abs3/satz1: Risikoanalyse ohne Ergebnisregel.
* @nicht-modelliert 10001677/p36a/abs3/satz2: Berücksichtigung von Risikofaktoren.
* @nicht-modelliert 10001677/p36a/abs3/satz3: Aufzeichnen und vorlegen, ohne Frist.
* @nicht-modelliert 10001677/p36a/abs4: Risikomanagementsystem für politisch exponierte Personen, ohne Rechenregel (die Prüfung selbst in `NO/PolitischExponiert.lean`).
* @nicht-modelliert 10001677/p36a/abs5/satz1: Beachtung von Sanktionsregelungen der Union (Verweis auf Rechtsakte, die nicht gelesen sind).
* @nicht-modelliert 10001677/p36a/abs5/satz2: Risikoanalyse und Verfahren dazu.
* @nicht-modelliert 10001677/p36a/abs5/satz3: sinngemäße Anwendung der Abs 2 und 3 auf diese Verfahren.
* @nicht-modelliert 10001677/p36a/abs5/satz4: Verweis auf § 49 Abs 3 (dort gerechnet, `NO/NotariatsurkundeForm.lean`).
* @nicht-modelliert 10001677/p36a/abs6/satz1: Verhältnismäßigkeit der Verfahren.
* @nicht-modelliert 10001677/p36a/abs6/satz2: Schulung der Mitarbeiter ohne Umfang oder Frist (§ 117 Abs 1).
* @nicht-modelliert 10001677/p36a/abs6/satz3: Überwachung.
* @nicht-modelliert 10001677/p36b/abs6/satz5: Verordnungsermächtigung.
* @nicht-modelliert 10001677/p36b/abs6/z1: Inhalt der Verordnungsermächtigung.
* @nicht-modelliert 10001677/p36b/abs6/z2: Inhalt der Verordnungsermächtigung.
* @nicht-modelliert 10001677/p36b/abs6/s1/satz1: Ermächtigungsschluss.
* @nicht-modelliert 10001677/p36b/abs6/s1/satz2: Unterrichtung der Kommission.
* @nicht-modelliert 10001677/p36b/abs8/satz1: Umfang der Pflichten risikobasiert, ohne Rechenregel.
* @nicht-modelliert 10001677/p36b/abs8/satz2: Darlegung auf Aufforderung.
* @nicht-modelliert 10001677/p36b/abs8/satz3: Ausnahme von der Darlegung nach Satz 2 für Tatsachen aus der Rechtsberatung und Vertretung (§ 36c Abs 1 Satz 3); die Darlegung ist nicht gerechnet.
* @nicht-modelliert 10001677/p36b/abs11/satz1: Einholen der Informationen beim Dritten, ohne Folge.
* @nicht-modelliert 10001677/p36b/abs11/satz2: angemessene Schritte zur Weiterleitung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36a, 36b, 36d, 36e NO (Geschäfte, Ausweis, Schwelle 15 000 Euro, wirtschaftlicher Eigentümer, Vereinfachung) | `no_anlass_beispiele`, `no_identifizierung_beispiele`, `no_dritte_beispiele`, `no_vereinfachung_beispiele`

namespace AustrianLawLean.NO.GeldwaescheSorgfalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)

/-! ## § 36a Abs 1: Die erfassten Geschäfte -/

/-- Was das Geschäft betrifft. -/
inductive Geschaeftsart36a where
  | immobilienOderUnternehmenKauf
  | vermoegensverwaltungOderKonten
  | gesellschaftenStiftungenTrusts
  | sonstiges
  deriving DecidableEq, Repr

/-- Wie der Notar beteiligt ist. -/
structure Geschaeft36a where
  /-- Er führt im Namen und auf Rechnung der Partei Finanz- oder Immobilientransaktionen durch. -/
  fuehrtTransaktionDurch : Bool
  /-- Er wirkt für die Partei an Planung oder Durchführung mit. -/
  wirktMit : Bool
  art : Geschaeftsart36a
  deriving DecidableEq, Repr

/-- **§ 36a Abs 1:** Ist es ein Geschäft, das besonders sorgfältig zu prüfen ist? `none` vor dem 1. Jänner 2025.
    * @key 10001677/p36a/abs1/satz1
    * @key 10001677/p36a/abs1/z1
    * @key 10001677/p36a/abs1/z2
    * @key 10001677/p36a/abs1/z3 -/
def erfasst36a (stichtag : Datum) (g : Geschaeft36a) : Option Bool :=
  abFassung ⟨2025, 1, 1⟩ stichtag ((g.fuehrtTransaktionDurch || g.wirktMit) && g.art != .sonstiges)

/-- **§ 36a Abs 3 Satz 4:** Tatsachen aus der Rechtsberatung oder Vertretung im Sinn des § 36c Abs 1 Satz 3 müssen nicht in die schriftlichen Risikobewertungen.
    * @key 10001677/p36a/abs3/satz4 -/
def inRisikobewertung36a (ausRechtsberatungOderVertretung : Bool) : Ausgang := if ausRechtsberatungOderVertretung then .ausgeschlossen else .nichtGeregelt

/-! ## § 36b Abs 1: Wann ist die Identität festzustellen? -/

/-- Zeitpunkt der Identifizierung. -/
inductive Anlass36b where
  | vorAnnahmeDesAuftrags
  | vorDurchfuehrung
  /-- Die Summe ist noch unbekannt: sobald feststeht oder absehbar ist, dass sie 15 000 Euro erreicht. -/
  | sobaldAbsehbar
  /-- Verdacht oder Zweifel am Ausweis: auch unter der Schwelle. Z 3 und Z 4 nennen keinen Zeitpunkt. -/
  | beiVerdachtOderZweifel
  deriving DecidableEq, Repr

/-- Die Umstände eines Geschäfts des § 36a Abs 1. -/
structure Auftrag36b where
  /-- Ein auf gewisse Dauer angelegtes Auftragsverhältnis. -/
  geschaeftsbeziehung : Bool
  /-- Die Bemessungsgrundlagen der zusammenhängenden Vorgänge in Cent; `none`, solange sie unbekannt sind. -/
  vorgaengeCent : Option (List Nat)
  /-- Voraussichtlich mindestens 15 000 Euro (nur solange unbekannt). -/
  absehbarUeberSchwelle : Bool
  /-- Kenntnis, Verdacht oder berechtigter Grund zur Annahme von Geldwäscherei oder Terrorismusfinanzierung. -/
  verdacht : Bool
  zweifelAmAusweis : Bool
  deriving DecidableEq, Repr

/-- **§ 36b Abs 1 Z 1 bis 4:** Alle Anlässe der Identitätsfeststellung. Leer heißt: Abs 1 verlangt sie (noch) nicht. Die Schwelle ist 15 000 Euro (mindestens). `none` vor dem 22. März 2020.
    * @key 10001677/p36b/abs1/satz1
    * @key 10001677/p36b/abs1/z1
    * @key 10001677/p36b/abs1/z2
    * @key 10001677/p36b/abs1/z3
    * @key 10001677/p36b/abs1/z4 -/
def anlaesse36b (stichtag : Datum) (a : Auftrag36b) : Option (List Anlass36b) :=
  abFassung ⟨2020, 3, 22⟩ stichtag <|
    (if a.geschaeftsbeziehung then [.vorAnnahmeDesAuftrags] else
      match a.vorgaengeCent with
      | some l => if FMGwG.Sorgfaltspflichten.schwelleCent ≤ FMGwG.Sorgfaltspflichten.verbundeneSummeCent l then [.vorDurchfuehrung] else []
      | none => if a.absehbarUeberSchwelle then [.sobaldAbsehbar] else []) ++
    (if a.verdacht || a.zweifelAmAusweis then [.beiVerdachtOderZweifel] else [])

theorem no_anlass_beispiele :
    erfasst36a ⟨2025, 1, 1⟩ ⟨true, false, .immobilienOderUnternehmenKauf⟩ = some true ∧ erfasst36a ⟨2024, 12, 31⟩ ⟨true, false, .immobilienOderUnternehmenKauf⟩ = none ∧
    erfasst36a ⟨2026, 12, 24⟩ ⟨false, true, .vermoegensverwaltungOderKonten⟩ = some true ∧ erfasst36a ⟨2026, 12, 24⟩ ⟨false, true, .gesellschaftenStiftungenTrusts⟩ = some true ∧
    erfasst36a ⟨2026, 12, 24⟩ ⟨false, false, .immobilienOderUnternehmenKauf⟩ = some false ∧ erfasst36a ⟨2026, 12, 24⟩ ⟨true, true, .sonstiges⟩ = some false ∧
    anlaesse36b ⟨2026, 12, 24⟩ ⟨true, some [100], false, false, false⟩ = some [.vorAnnahmeDesAuftrags] ∧
    anlaesse36b ⟨2026, 12, 24⟩ ⟨false, some [1500000], false, false, false⟩ = some [.vorDurchfuehrung] ∧
    anlaesse36b ⟨2026, 12, 24⟩ ⟨false, some [1499999], false, false, false⟩ = some [] ∧
    anlaesse36b ⟨2026, 12, 24⟩ ⟨false, some [1000000, 500000], false, false, false⟩ = some [.vorDurchfuehrung] ∧
    anlaesse36b ⟨2026, 12, 24⟩ ⟨false, none, true, false, false⟩ = some [.sobaldAbsehbar] ∧ anlaesse36b ⟨2026, 12, 24⟩ ⟨false, none, false, false, false⟩ = some [] ∧
    anlaesse36b ⟨2026, 12, 24⟩ ⟨false, some [1], false, true, false⟩ = some [.beiVerdachtOderZweifel] ∧
    anlaesse36b ⟨2026, 12, 24⟩ ⟨false, some [1], false, false, true⟩ = some [.beiVerdachtOderZweifel] ∧
    anlaesse36b ⟨2020, 3, 21⟩ ⟨true, none, false, false, false⟩ = none ∧ anlaesse36b ⟨2020, 3, 22⟩ ⟨true, none, false, false, false⟩ = some [.vorAnnahmeDesAuftrags] ∧
    inRisikobewertung36a true = .ausgeschlossen ∧ inRisikobewertung36a false = .nichtGeregelt := by decide

/-! ## § 36b Abs 2 bis 4b: Womit und wer? -/

/-- **§ 36b Abs 4a Satz 2, zweiter Halbsatz:** Darf die Überprüfung des wirtschaftlichen Eigentümers erst während der Begründung der Geschäftsbeziehung abgeschlossen werden? Nur wenn das nötig ist, um den normalen Geschäftsablauf nicht zu unterbrechen, **und** ein
    geringeres Risiko besteht. Der Halbsatz steht im Satz über ausländische Rechtsträger; ob er auch für inländische gilt, ist eine offene Lesart. Feststellung und Identität der Partei selbst bleiben bei ‚vor Annahme‘ (`anlaesse36b`).
    * @key 10001677/p36b/abs4a/satz2 -/
def pruefungErstWaehrendBegruendung36b (auslaendischerRechtstraeger : Bool) (notwendigFuerAblauf geringeresRisiko : Wertung) : Wertung :=
  let v := Wertung.und notwendigFuerAblauf geringeresRisiko
  if auslaendischerRechtstraeger then v else match v with | .nein => .nein | _ => .offen

/-- Wie die Identität der Partei geprüft wird. -/
inductive Pruefweg36b where
  | lichtbildausweisPersoenlich
  | amtlichDokumentierterVorgang
  | dokumenteAusUnabhaengigerQuelle
  /-- Satz 2: gesetzlich vorgesehenes oder anerkanntes sicheres Verfahren auf elektronischem Weg oder aus der Ferne, nach Maßgabe der verfügbaren technischen Voraussetzungen. -/
  | elektronischesVerfahren (gesetzlichVorgesehenOderAnerkannt technischVerfuegbar : Bool)
  /-- Satz 2: elektronisches Identifizierungsmittel eines von einem Mitgliedstaat notifizierten Systems (eIDAS) auf Sicherheitsniveau ‚substanziell‘ oder ‚hoch‘. -/
  | eidasMittel (notifiziert substanziellOderHoch technischVerfuegbar : Bool)
  | anderes
  deriving DecidableEq, Repr

/-- **§ 36b Abs 2 Satz 1:** Genügt der Weg?
    * @key 10001677/p36b/abs2/satz1
    * @key 10001677/p36b/abs2/satz2 -/
def pruefwegZulaessig36b : Pruefweg36b → Bool
  | .anderes => false
  | .elektronischesVerfahren g t => g && t
  | .eidasMittel n s t => n && s && t
  | _ => true

/-- Die Merkmale eines Dokuments. -/
structure Ausweis36b where
  vonStaatlicherBehoerde : Bool
  nichtAustauschbaresKopfbild : Bool
  name : Bool
  unterschrift : Bool
  /-- Geburtsdatum enthalten. -/
  geburtsdatum : Bool
  geburtsdatumNachAusstellerrechtVorgesehen : Bool
  ausstellendeBehoerde : Bool
  deriving DecidableEq, Repr

/-- **§ 36b Abs 2 Satz 3:** Ist es ein amtlicher Lichtbildausweis?
    * @key 10001677/p36b/abs2/satz3 -/
def lichtbildausweis36b (a : Ausweis36b) : Bool :=
  a.vonStaatlicherBehoerde && a.nichtAustauschbaresKopfbild && a.name && a.unterschrift && (!a.geburtsdatumNachAusstellerrechtVorgesehen || a.geburtsdatum) && a.ausstellendeBehoerde

/-- **§ 36b Abs 2 Satz 4 und 5:** Handelt ein Vertreter, ist auch er zu identifizieren und die Vertretungsbefugnis zu prüfen.
    * @key 10001677/p36b/abs2/satz4
    * @key 10001677/p36b/abs2/satz5 -/
def vertreterPflichten36b (vertreterSchreitetEin : Bool) : Ausgang := if vertreterSchreitetEin then .besteht else .nichtGeregelt

/-- **§ 36b Abs 3:** Beim Ferngeschäft ist der Umstand zu berücksichtigen; zusätzliche Maßnahmen nur ‚erforderlichenfalls‘.
    * @key 10001677/p36b/abs3 -/
def zusatzmassnahmenFern36b (nichtPhysischAnwesend : Bool) (erforderlich : Wertung) : Wertung := Wertung.und (Wertung.ofBool nichtPhysischAnwesend) erforderlich

/-- Die Art des Auftraggebers beim Nachweis. -/
inductive Auftraggeber36b where
  | natuerlichePerson (originalOderKopieLichtbildausweis : Bool)
  | juristischePerson (beweiskraeftigeUrkunden : Bool)
  deriving DecidableEq, Repr

/-- **§ 36b Abs 4 Satz 5:** Ist der Nachweis der Identität des Auftraggebers erbracht?
    * @key 10001677/p36b/abs4/satz5 -/
def auftraggeberNachgewiesen36b : Auftraggeber36b → Bool
  | .natuerlichePerson a => a
  | .juristischePerson u => u

/-- **§ 36b Abs 4 Satz 1 bis 3, Abs 4a:** Muss ein Registerauszug eingeholt werden? Bei einer neuen Geschäftsbeziehung zu einem Rechtsträger des § 1 Abs 2 WiEReG ja; ein ausländischer mit eingerichtetem Register: Nachweis oder Auszug
    ‚gegebenenfalls‘ (Wertung).
    * @key 10001677/p36b/abs4a/satz1
    * @key 10001677/p36b/abs4a/satz2 -/
def registerauszug36b (neueGeschaeftsbeziehung : Bool) (inlandsrechtstraeger auslandMitRegister : Bool) (auslandsNachweisGeboten : Wertung) : Wertung :=
  if neueGeschaeftsbeziehung && inlandsrechtstraeger then .ja
  else if neueGeschaeftsbeziehung && auslandMitRegister then auslandsNachweisGeboten
  else .nein

/-- Wie weit der Notar das Register der wirtschaftlichen Eigentümer nutzt. -/
inductive Registereinsicht36b where
  | keine
  /-- Auszug nach § 9 Abs 4 oder § 10 WiEReG: nur zur Feststellung, nicht zur Überprüfung. -/
  | auszug
  /-- Vollständiger erweiterter Auszug nach § 9 Abs 5 WiEReG (§ 11 Abs 2): ohne Faktoren für ein erhöhtes Risiko und mit Rückfrage beim Kunden, dass keine abweichenden Kontroll- oder Treuhandverhältnisse bestehen. -/
  | erweiterterAuszug (keineErhoehtenRisiken rueckfrageOhneAbweichung : Bool)
  deriving DecidableEq, Repr

/-- **§ 36b Abs 4 Satz 1 bis 3, § 11 Abs 1 und 2 WiEReG:** Maßnahmen zum wirtschaftlichen Eigentümer: Die Überprüfung braucht angemessene Maßnahmen (Satz 1); die Einsicht ins Register ist nur ‚nach Maßgabe des § 11 WiEReG‘ eine solche (Satz 3): Ein Auszug dient der
    Feststellung, nicht der Überprüfung (§ 11 Abs 1), und allein genügt er nie. Ohne weitere Maßnahmen reicht nur der erweiterte Auszug des § 11 Abs 2. `weitereMassnahmen`: Maßnahmen neben dem Register (dazu zählen Dokumente eines Compliance-Packages,
    § 11 Abs 2a). Bei juristischen Personen und Strukturen kommt das Verstehen der Eigentums- und Kontrollstruktur dazu (Satz 2).
    * @key 10001677/p36b/abs4/satz1
    * @key 10001677/p36b/abs4/satz2
    * @key 10001677/p36b/abs4/satz3 -/
def eigentuemerMassnahmenErfuellt36b (juristischeStruktur weitereMassnahmen : Bool) (register : Registereinsicht36b) (strukturVerstanden : Bool) : Ausgang :=
  let ueberprueft := weitereMassnahmen || match register with | .erweiterterAuszug r k => r && k | _ => false
  if !ueberprueft then .ausgeschlossen
  else if juristischeStruktur && !strukturVerstanden then .ausgeschlossen
  else .besteht

/-- **§ 36b Abs 4 Satz 4:** Bei Begünstigten nach Merkmalen oder Kategorie: genügen die Informationen, um zum Zeitpunkt der Auszahlung oder der Rechteausübung die Identität festzustellen?
    * @key 10001677/p36b/abs4/satz4 -/
def beguenstigteInformationen36b (begueKategorie informationenReichen : Bool) : Ausgang :=
  if !begueKategorie then .nichtGeregelt else if informationenReichen then .besteht else .ausgeschlossen

/-- **§ 36b Abs 4 Satz 6 und Abs 4b:** Sind die Aufzeichnungen geführt? Die Maßnahmen zur Ermittlung sind aufzuzeichnen; ist die oberste Führungsebene Eigentümerin, kommen die Maßnahmen zur Überprüfung der Person und die dabei aufgetretenen Schwierigkeiten dazu
    (Schwierigkeiten nur, wenn welche auftraten). Aufbewahren ist eine Zustandsfrage und steht hier nicht.
    * @key 10001677/p36b/abs4/satz6
    * @key 10001677/p36b/abs4b -/
def aufzeichnungenErfuellt36b (ermittlungAufgezeichnet fuehrungsebene ueberpruefungAufgezeichnet schwierigkeitenAufgetreten schwierigkeitenAufgezeichnet : Bool) : Bool :=
  ermittlungAufgezeichnet && (!fuehrungsebene || (ueberpruefungAufgezeichnet && (!schwierigkeitenAufgetreten || schwierigkeitenAufgezeichnet)))

/-- **§ 36b Abs 5:** Unterlagen soweit möglich im Original; wo das (auch bei amtlichen Lichtbildausweisen) nicht möglich oder nicht tunlich ist, Kopien. Informationen aus elektronischen Verfahren soweit verfügbar.
    * @key 10001677/p36b/abs5/satz1
    * @key 10001677/p36b/abs5/satz2
    * @key 10001677/p36b/abs5/satz3 -/
def kopieStattOriginal36b (originalMoeglich originalTunlich : Bool) : Bool := !originalMoeglich || !originalTunlich

theorem no_identifizierung_beispiele :
    pruefwegZulaessig36b .lichtbildausweisPersoenlich = true ∧ pruefwegZulaessig36b .amtlichDokumentierterVorgang = true ∧ pruefwegZulaessig36b .dokumenteAusUnabhaengigerQuelle = true ∧
    pruefwegZulaessig36b .anderes = false ∧ pruefwegZulaessig36b (.elektronischesVerfahren true true) = true ∧ pruefwegZulaessig36b (.elektronischesVerfahren false true) = false ∧
    pruefwegZulaessig36b (.elektronischesVerfahren true false) = false ∧ pruefwegZulaessig36b (.eidasMittel true true true) = true ∧ pruefwegZulaessig36b (.eidasMittel false true true) = false ∧
    pruefwegZulaessig36b (.eidasMittel true false true) = false ∧ pruefwegZulaessig36b (.eidasMittel true true false) = false ∧
    lichtbildausweis36b ⟨true, true, true, true, true, true, true⟩ = true ∧ lichtbildausweis36b ⟨true, true, true, true, false, false, true⟩ = true ∧
    lichtbildausweis36b ⟨true, true, true, true, false, true, true⟩ = false ∧ lichtbildausweis36b ⟨false, true, true, true, true, true, true⟩ = false ∧
    lichtbildausweis36b ⟨true, false, true, true, true, true, true⟩ = false ∧ lichtbildausweis36b ⟨true, true, false, true, true, true, true⟩ = false ∧
    lichtbildausweis36b ⟨true, true, true, false, true, true, true⟩ = false ∧ lichtbildausweis36b ⟨true, true, true, true, true, true, false⟩ = false ∧
    vertreterPflichten36b true = .besteht ∧ vertreterPflichten36b false = .nichtGeregelt ∧ zusatzmassnahmenFern36b true .ja = .ja ∧ zusatzmassnahmenFern36b false .ja = .nein ∧
    zusatzmassnahmenFern36b true .offen = .offen ∧ auftraggeberNachgewiesen36b (.natuerlichePerson true) = true ∧ auftraggeberNachgewiesen36b (.natuerlichePerson false) = false ∧
    auftraggeberNachgewiesen36b (.juristischePerson true) = true ∧ auftraggeberNachgewiesen36b (.juristischePerson false) = false ∧
    registerauszug36b true true false .nein = .ja ∧ registerauszug36b true false true .offen = .offen ∧ registerauszug36b true false true .ja = .ja ∧ registerauszug36b false true true .ja = .nein ∧
    registerauszug36b true false false .ja = .nein ∧
    eigentuemerMassnahmenErfuellt36b false true .keine false = .besteht ∧ eigentuemerMassnahmenErfuellt36b false false .auszug true = .ausgeschlossen ∧
    eigentuemerMassnahmenErfuellt36b false false (.erweiterterAuszug true true) false = .besteht ∧ eigentuemerMassnahmenErfuellt36b false false (.erweiterterAuszug false true) false = .ausgeschlossen ∧
    eigentuemerMassnahmenErfuellt36b false false (.erweiterterAuszug true false) false = .ausgeschlossen ∧ eigentuemerMassnahmenErfuellt36b false true .auszug false = .besteht ∧
    eigentuemerMassnahmenErfuellt36b false false .keine true = .ausgeschlossen ∧ eigentuemerMassnahmenErfuellt36b true true .keine false = .ausgeschlossen ∧
    eigentuemerMassnahmenErfuellt36b true true .keine true = .besteht ∧
    pruefungErstWaehrendBegruendung36b true .ja .ja = .ja ∧ pruefungErstWaehrendBegruendung36b true .nein .ja = .nein ∧ pruefungErstWaehrendBegruendung36b true .ja .nein = .nein ∧
    pruefungErstWaehrendBegruendung36b true .offen .ja = .offen ∧ pruefungErstWaehrendBegruendung36b false .ja .ja = .offen ∧ pruefungErstWaehrendBegruendung36b false .ja .nein = .nein ∧ beguenstigteInformationen36b false false = .nichtGeregelt ∧ beguenstigteInformationen36b true true = .besteht ∧
    beguenstigteInformationen36b true false = .ausgeschlossen ∧ aufzeichnungenErfuellt36b true false false false false = true ∧ aufzeichnungenErfuellt36b false false true true true = false ∧
    aufzeichnungenErfuellt36b true true true false false = true ∧ aufzeichnungenErfuellt36b true true false false false = false ∧ aufzeichnungenErfuellt36b true true true true false = false ∧
    aufzeichnungenErfuellt36b true true true true true = true ∧ kopieStattOriginal36b true true = false ∧ kopieStattOriginal36b false true = true ∧ kopieStattOriginal36b true false = true ∧ kopieStattOriginal36b false false = true := by decide

/-! ## § 36b Abs 6 bis 10: Überwachung, Abbruch, Dritte -/

/-- **§ 36b Abs 6 Satz 1:** Zweck und Art sind zu bewerten, die Geschäftsbeziehung laufend zu überwachen und die Informationen aufzubewahren; die Pflichten gelten auch für bestehende Beziehungen (Schlussteil Satz 5); Daten sind aktuell zu halten
    (Satz 4) und die Überwachung prüft die Transaktionen (Satz 3).
    * @key 10001677/p36b/abs6/satz1
    * @key 10001677/p36b/abs6/s1/satz3
    * @key 10001677/p36b/abs6/s1/satz4
    * @key 10001677/p36b/abs6/s1/satz5 -/
def ueberwachungErfuellt36b (zweckBewertet ueberwacht transaktionenGeprueft datenAktuell : Wertung) : Wertung :=
  Wertung.und (Wertung.und zweckBewertet ueberwacht) (Wertung.und transaktionenGeprueft datenAktuell)

/-- **§ 36b Abs 6 Satz 2:** Hintergrund und Zweck sind zu untersuchen, wenn das Geschäft komplex ist, ungewöhnlich große oder ungewöhnlich gebaute Transaktionen betrifft oder keinen offensichtlichen Zweck hat.
    * @key 10001677/p36b/abs6/satz2 -/
def untersuchungspflicht36b (komplex ungewoehnlich ohneOffensichtlichenZweck : Wertung) : Wertung := Wertung.oder (Wertung.oder komplex ungewoehnlich) ohneOffensichtlichenZweck

/-- **§ 36b Abs 6 Satz 3 und 4:** Ist ein Drittland mit hohem Risiko beteiligt, besteht die erhöhte Aufmerksamkeit jedenfalls und die Maßnahmen des § 9a Abs 1 FM-GwG gelten sinngemäß; sonst sagt Satz 3 nichts.
    * @key 10001677/p36b/abs6/satz3
    * @key 10001677/p36b/abs6/satz4 -/
def verstaerkteSorgfalt36b (drittlandHohesRisiko : Bool) : Ausgang := if drittlandHohesRisiko then .besteht else .nichtGeregelt

/-- **§ 36b Abs 6a:** Eine risikobasierte Anwendung auf bestehende Beziehungen ‚insbesondere‘ bei Änderung maßgeblicher Umstände oder wenn der Notar aus anderen Vorschriften im Jahr zur Kontaktaufnahme verpflichtet ist; sonst offen.
    * @key 10001677/p36b/abs6a/satz1
    * @key 10001677/p36b/abs6a/z1
    * @key 10001677/p36b/abs6a/z2 -/
def anwendungBestehende36b (aenderungBekannt kontaktPflicht : Bool) : Wertung := if aenderungBekannt || kontaktPflicht then .ja else .offen

/-- Die Folgen, wenn die Identifizierung nicht möglich ist. -/
structure Abbruch36b where
  auftragNichtBegruenden : Ausgang
  transaktionNichtDurchfuehren : Ausgang
  beziehungBeenden : Ausgang
  meldungErwaegen : Ausgang
  deriving DecidableEq, Repr

/-- **§ 36b Abs 7:** Ist die Identität oder der Zweck nicht feststellbar oder verweigert die Partei mutwillig die Auskunft, darf der Auftrag nicht begründet, die Transaktion nicht durchgeführt werden; eine bestehende Beziehung ist zu beenden und eine
    Meldung zu erwägen. Aus der Rechtsberatung oder Vertretung erfahrene Tatsachen nimmt § 36c Abs 1 Satz 3 davon aus (Satz 4).
    * @key 10001677/p36b/abs7/satz1
    * @key 10001677/p36b/abs7/satz2
    * @key 10001677/p36b/abs7/satz3
    * @key 10001677/p36b/abs7/satz4 -/
def abbruch36b (nichtFeststellbar mutwilligeVerweigerung ausnahmeRechtsberatung bestehendeBeziehung : Bool) : Abbruch36b :=
  if nichtFeststellbar || mutwilligeVerweigerung then
    ⟨.besteht, .besteht, if bestehendeBeziehung then .besteht else .nichtGeregelt, if ausnahmeRechtsberatung then .ausgeschlossen else .besteht⟩
  else ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩

/-- Die Pflichten nach Abs 9. -/
structure Unterbrechung36b where
  /-- Die Sorgfaltsmaßnahmen dürfen abgebrochen werden. -/
  duerfenAbgebrochenWerden : Ausgang
  meldungPflicht : Ausgang
  deriving DecidableEq, Repr

/-- **§ 36b Abs 9:** Bei Verdacht und der Sorge, die Partei würde durch die Schritte den Verdacht bemerken, muss der Notar sie nicht fortsetzen; er muss aber unverzüglich melden, außer die Ausnahme des § 36c Abs 1 Satz 3 greift.
    * @key 10001677/p36b/abs9/satz1
    * @key 10001677/p36b/abs9/satz2 -/
def unterbrechung36b (verdacht parteiWuerdeVerdachtBemerken ausnahmeRechtsberatung : Bool) : Unterbrechung36b :=
  if verdacht && parteiWuerdeVerdachtBemerken then ⟨.besteht, if ausnahmeRechtsberatung then .ausgeschlossen else .besteht⟩ else ⟨.nichtGeregelt, .nichtGeregelt⟩

/-- Der Dritte, auf den der Notar zurückgreift. -/
inductive Dritter36b where
  /-- Z 1: im Inland, Kreditinstitut, Finanzinstitut oder Beruf (Notar, Rechtsanwalt, Wirtschaftsprüfer, Steuerberater, Bilanzbuchhalter, Buchhalter, Personalverrechner); `nurWechselstube`: Institut nur mit Wechselstubenberechtigung. -/
  | inland (berufOderInstitut nurWechselstube : Bool)
  /-- Z 2: anderer Mitgliedstaat oder Drittland; `pflichtenEntsprechend` (lit a) und `beaufsichtigt` (lit b). -/
  | ausland (berufOderInstitut nurWechselstube pflichtenEntsprechend beaufsichtigt hohesRisiko : Bool)
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 36b Abs 10 Satz 3:** Erfüllt der Dritte selbst die Voraussetzungen (Art, Sitz, Pflichten und Aufsicht, kein Drittland mit hohem Risiko)?
    * @key 10001677/p36b/abs10/z1
    * @key 10001677/p36b/abs10/z2/satz1
    * @key 10001677/p36b/abs10/z2/lita
    * @key 10001677/p36b/abs10/z2/litb
    * @key 10001677/p36b/abs10/s1/satz1 -/
def erfuelltDrittenVoraussetzungen36b : Dritter36b → Bool
  | .inland b w => b && !w
  | .ausland b w p a r => b && !w && p && a && !r
  | .sonstiger => false

/-- **§ 36b Abs 10 und 12:** Darf der Notar auf den Dritten zurückgreifen? Nicht für die laufende Überwachung, nicht bei Zweifeln an gleichwertiger Pflichterfüllung, nicht in Drittländern mit hohem Risiko. Die Abs 10 und 11 gelten nicht (nicht geregelt) für eine
    externe Hilfskraft, die **die Voraussetzungen an Dritte nicht erfüllt** und vertraglich unmittelbar in die Organisation der Kanzlei eingebunden ist; erfüllt sie die Voraussetzungen, gilt Abs 10.
    * @key 10001677/p36b/abs10/satz1
    * @key 10001677/p36b/abs10/satz3
    * @key 10001677/p36b/abs10/s1/satz2
    * @key 10001677/p36b/abs12 -/
def rueckgriff36b (eingebundeneHilfskraft laufendeUeberwachung zweifelGleichwertigkeit : Bool) (d : Dritter36b) : Ausgang :=
  if eingebundeneHilfskraft && !erfuelltDrittenVoraussetzungen36b d then .nichtGeregelt
  else if laufendeUeberwachung || zweifelGleichwertigkeit then .ausgeschlossen
  else if erfuelltDrittenVoraussetzungen36b d then .besteht else .ausgeschlossen

/-- **§ 36b Abs 10 Satz 2:** Die endgültige Verantwortung bleibt beim Notar, auch wenn er auf Dritte zurückgreift.
    * @key 10001677/p36b/abs10/satz2 -/
def verantwortungBeimNotar36b (zurueckgegriffen : Bool) : Ausgang := if zurueckgegriffen then .besteht else .nichtGeregelt

theorem no_dritte_beispiele :
    rueckgriff36b false false false (.inland true false) = .besteht ∧ rueckgriff36b false false false (.inland true true) = .ausgeschlossen ∧
    rueckgriff36b false false false (.inland false false) = .ausgeschlossen ∧ rueckgriff36b false false false (.ausland true false true true false) = .besteht ∧
    rueckgriff36b false false false (.ausland false false true true false) = .ausgeschlossen ∧ rueckgriff36b false false false (.ausland true true true true false) = .ausgeschlossen ∧
    rueckgriff36b false false false (.ausland true false false true false) = .ausgeschlossen ∧ rueckgriff36b false false false (.ausland true false true false false) = .ausgeschlossen ∧
    rueckgriff36b false false false (.ausland true false true true true) = .ausgeschlossen ∧ rueckgriff36b false false false .sonstiger = .ausgeschlossen ∧
    rueckgriff36b false true false (.inland true false) = .ausgeschlossen ∧ rueckgriff36b false false true (.inland true false) = .ausgeschlossen ∧
    rueckgriff36b true true true .sonstiger = .nichtGeregelt ∧ rueckgriff36b true false false (.inland false false) = .nichtGeregelt ∧
    rueckgriff36b true false false (.inland true false) = .besteht ∧ rueckgriff36b true true false (.inland true false) = .ausgeschlossen ∧
    erfuelltDrittenVoraussetzungen36b (.inland true false) = true ∧ erfuelltDrittenVoraussetzungen36b .sonstiger = false ∧ verantwortungBeimNotar36b true = .besteht ∧ verantwortungBeimNotar36b false = .nichtGeregelt ∧
    abbruch36b true false false true = ⟨.besteht, .besteht, .besteht, .besteht⟩ ∧ abbruch36b false true true false = ⟨.besteht, .besteht, .nichtGeregelt, .ausgeschlossen⟩ ∧
    abbruch36b false false false true = ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩ ∧
    unterbrechung36b true true false = ⟨.besteht, .besteht⟩ ∧ unterbrechung36b true true true = ⟨.besteht, .ausgeschlossen⟩ ∧ unterbrechung36b false true false = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    unterbrechung36b true false false = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    ueberwachungErfuellt36b .ja .ja .ja .ja = .ja ∧ ueberwachungErfuellt36b .nein .ja .ja .ja = .nein ∧ ueberwachungErfuellt36b .ja .ja .offen .ja = .offen ∧
    ueberwachungErfuellt36b .ja .ja .ja .nein = .nein ∧ ueberwachungErfuellt36b .ja .nein .ja .ja = .nein ∧
    untersuchungspflicht36b .ja .nein .nein = .ja ∧ untersuchungspflicht36b .nein .ja .nein = .ja ∧ untersuchungspflicht36b .nein .nein .ja = .ja ∧ untersuchungspflicht36b .nein .nein .nein = .nein ∧
    verstaerkteSorgfalt36b true = .besteht ∧ verstaerkteSorgfalt36b false = .nichtGeregelt ∧ anwendungBestehende36b true false = .ja ∧ anwendungBestehende36b false true = .ja ∧
    anwendungBestehende36b false false = .offen := by decide

/-! ## §§ 36d, 36e -/

/-- Die Angaben zu § 2 Z 1 lit b WiEReG: die oberste Führungsebene gilt als Eigentümer, wenn nach lit a niemand ermittelt werden kann. -/
structure Fuehrungsebene36d where
  gehoertZurFuehrungsebene : Bool
  moeglichkeitenAusgeschoepft : Bool
  verdachtsmomente : Bool
  deriving DecidableEq, Repr

/-- **§ 36d:** Ist die natürliche Person `p` wirtschaftliche Eigentümerin der Partei? Zumindest, wer es nach § 2 Z 1 bis 3 WiEReG ist: nach lit a (Anteile, Kontrolle), nach lit b (oberste Führungsebene, wenn die Ermittlung nach lit a niemanden ergibt, die
    Möglichkeiten ausgeschöpft sind und keine Verdachtsmomente vorliegen), nach den Z 2 und 3 (Eingabe `andereBeteiligung`) oder in wessen Auftrag die Partei handelt. Sonst offen (‚zumindest‘).
    * @key 10001677/p36d/t1 -/
def wirtschaftlicherEigentuemer36d (gesamt : Nat) (es : List WiEReG.Eigentuemer.Eigner) (andereKontrolle : List Nat) (andereBeteiligung : Bool) (inAuftrag : Bool) (f : Fuehrungsebene36d) (p : Nat) : Wertung :=
  if WiEReG.Eigentuemer.istWirtschaftlicherEigentuemer gesamt es andereKontrolle p || andereBeteiligung || inAuftrag then .ja
  else if f.gehoertZurFuehrungsebene && f.moeglichkeitenAusgeschoepft && !f.verdachtsmomente && WiEReG.Eigentuemer.feststellung gesamt es andereKontrolle == .obersteFuehrungsebene then .ja
  else .offen

/-- Die Partei nach den Beispielen des § 36e Abs 1 Satz 2. -/
inductive Partei36e where
  /-- Z 1: Kredit- oder Finanzinstitut der Richtlinie oder gleichwertig beaufsichtigt im Drittland. -/
  | kreditOderFinanzinstitut (gleichwertigBeaufsichtigt : Bool)
  /-- Z 2. -/
  | inlaendischeBehoerde
  /-- Z 3 lit a bis d: betraut mit Aufgaben, Identität nachprüfbar, Tätigkeit transparent, Rechenschaft oder andere Kontrolle. -/
  | sonstigeBehoerde (betraut identitaetKlar transparent kontrolliert : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 36e Abs 1 Satz 2:** Beispiele, in denen ein geringeres Risiko vorliegen kann; für andere sagt ‚insbesondere‘ nichts.
    * @key 10001677/p36e/abs1/satz2
    * @key 10001677/p36e/abs1/z1
    * @key 10001677/p36e/abs1/z2
    * @key 10001677/p36e/abs1/z3/satz1
    * @key 10001677/p36e/abs1/z3/lita
    * @key 10001677/p36e/abs1/z3/litb
    * @key 10001677/p36e/abs1/z3/litc
    * @key 10001677/p36e/abs1/z3/litd -/
def beispielGeringesRisiko36e : Partei36e → Ausgang
  | .kreditOderFinanzinstitut g => if g then .besteht else .nichtGeregelt
  | .inlaendischeBehoerde => .besteht
  | .sonstigeBehoerde a i t k => if a && i && t && k then .besteht else .nichtGeregelt
  | .sonstige => .nichtGeregelt

/-- Die Lage vor der Vereinfachung. -/
structure Vereinfachung36e where
  /-- § 36b Abs 1 Z 3: Verdacht. -/
  verdacht : Bool
  /-- § 36b Abs 6 Satz 2: komplexes oder ungewöhnliches Geschäft. -/
  ungewoehnlich : Bool
  /-- § 36b Abs 6 Satz 3: Drittland mit hohem Risiko. -/
  drittlandHohesRisiko : Bool
  /-- Ergebnis der Risikoanalyse: nur geringeres Risiko. -/
  geringesRisiko : Wertung
  /-- Abs 2: Der Notar hat sich angemessen vergewissert. -/
  vergewissert : Wertung
  deriving DecidableEq, Repr

/-- **§ 36e Abs 1 Satz 1, Abs 2 und 3:** Entfallen die Pflichten des § 36b? Nie bei Verdacht, ungewöhnlichem Geschäft oder Drittland mit hohem Risiko; sonst nur bei festgestelltem geringem Risiko und Vergewisserung. Die Überwachung bleibt.
    * @key 10001677/p36e/abs1/satz1
    * @key 10001677/p36e/abs2/satz1
    * @key 10001677/p36e/abs2/satz2 -/
def pflichtenEntfallen36e (stichtag : Datum) (v : Vereinfachung36e) : Option Wertung :=
  abFassung ⟨2017, 6, 26⟩ stichtag <|
    if v.verdacht || v.ungewoehnlich || v.drittlandHohesRisiko then .nein else Wertung.und v.geringesRisiko v.vergewissert

/-- **§ 36e Abs 3:** Auch bei Vereinfachung ist zu überwachen.
    * @key 10001677/p36e/abs3 -/
def ueberwachungBleibt36e (vereinfacht : Bool) : Ausgang := if vereinfacht then .besteht else .nichtGeregelt

theorem no_vereinfachung_beispiele :
    pflichtenEntfallen36e ⟨2026, 12, 24⟩ ⟨false, false, false, .ja, .ja⟩ = some .ja ∧ pflichtenEntfallen36e ⟨2026, 12, 24⟩ ⟨true, false, false, .ja, .ja⟩ = some .nein ∧
    pflichtenEntfallen36e ⟨2026, 12, 24⟩ ⟨false, true, false, .ja, .ja⟩ = some .nein ∧ pflichtenEntfallen36e ⟨2026, 12, 24⟩ ⟨false, false, true, .ja, .ja⟩ = some .nein ∧
    pflichtenEntfallen36e ⟨2026, 12, 24⟩ ⟨false, false, false, .ja, .nein⟩ = some .nein ∧ pflichtenEntfallen36e ⟨2026, 12, 24⟩ ⟨false, false, false, .offen, .ja⟩ = some .offen ∧
    pflichtenEntfallen36e ⟨2017, 6, 25⟩ ⟨false, false, false, .ja, .ja⟩ = none ∧ pflichtenEntfallen36e ⟨2017, 6, 26⟩ ⟨false, false, false, .ja, .ja⟩ = some .ja ∧
    ueberwachungBleibt36e true = .besteht ∧ ueberwachungBleibt36e false = .nichtGeregelt ∧ beispielGeringesRisiko36e (.kreditOderFinanzinstitut true) = .besteht ∧
    beispielGeringesRisiko36e (.kreditOderFinanzinstitut false) = .nichtGeregelt ∧ beispielGeringesRisiko36e .inlaendischeBehoerde = .besteht ∧
    beispielGeringesRisiko36e (.sonstigeBehoerde true true true true) = .besteht ∧ beispielGeringesRisiko36e (.sonstigeBehoerde false true true true) = .nichtGeregelt ∧
    beispielGeringesRisiko36e (.sonstigeBehoerde true false true true) = .nichtGeregelt ∧ beispielGeringesRisiko36e (.sonstigeBehoerde true true false true) = .nichtGeregelt ∧
    beispielGeringesRisiko36e (.sonstigeBehoerde true true true false) = .nichtGeregelt ∧ beispielGeringesRisiko36e .sonstige = .nichtGeregelt ∧
    wirtschaftlicherEigentuemer36d 100 [.person 1 26] [] false false ⟨false, false, false⟩ 1 = .ja ∧ wirtschaftlicherEigentuemer36d 100 [.person 1 25] [] false false ⟨false, false, false⟩ 1 = .offen ∧
    wirtschaftlicherEigentuemer36d 100 [] [] true false ⟨false, false, false⟩ 1 = .ja ∧ wirtschaftlicherEigentuemer36d 100 [] [] false true ⟨false, false, false⟩ 1 = .ja ∧ wirtschaftlicherEigentuemer36d 100 [] [2] false false ⟨false, false, false⟩ 2 = .ja ∧
    wirtschaftlicherEigentuemer36d 100 [.person 1 25, .person 2 25, .person 3 25, .person 4 25] [] false false ⟨true, true, false⟩ 9 = .ja ∧
    wirtschaftlicherEigentuemer36d 100 [.person 1 25, .person 2 25, .person 3 25, .person 4 25] [] false false ⟨true, false, false⟩ 9 = .offen ∧
    wirtschaftlicherEigentuemer36d 100 [.person 1 25, .person 2 25, .person 3 25, .person 4 25] [] false false ⟨true, true, true⟩ 9 = .offen ∧
    wirtschaftlicherEigentuemer36d 100 [.person 1 25, .person 2 25, .person 3 25, .person 4 25] [] false false ⟨false, true, false⟩ 9 = .offen ∧
    wirtschaftlicherEigentuemer36d 100 [.person 1 26] [] false false ⟨true, true, false⟩ 9 = .offen := by decide

end AustrianLawLean.NO.GeldwaescheSorgfalt
