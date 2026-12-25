import AustrianLawLean.GewO.Geldwaesche365m
import AustrianLawLean.FMGwG.Sorgfaltspflichten
import AustrianLawLean.Grundlagen.Datum

/-!
# Gewerbeordnung: Wann der Ausweis verlangt wird, was zu prüfen ist und wann vereinfacht oder verstärkt geprüft wird (§§ 365o bis 365s1 GewO 1994)

Wer unter die Geldwäsche-Regeln fällt, muss bei bestimmten Anlässen den Kunden und den wirtschaftlich Berechtigten feststellen und prüfen: vor einer Geschäftsbeziehung, bei größeren Zahlungen, bei Verdacht
(dann ohne jede Betragsgrenze). Kann er das nicht, darf er das Geschäft nicht machen und muss prüfen, ob er eine Verdachtsmeldung erstattet. Bei hohem Risiko muss er mehr tun, bei geringem Risiko darf er
weniger tun.

Die Anlässe des § 365o setzen voraus, dass der Betrieb nach § 365m1 Abs 2 verpflichtet ist (`AustrianLawLean.GewO.Geldwaesche365m`). Ein Handelsgewerbetreibender ist das nur, soweit er Zahlungen ab 10 000 Euro in
bar tätigt oder entgegennimmt; für einen Händler hat deshalb die Grenze von 15 000 Euro (Z 2) keine eigene Wirkung, weil dann schon die Bargrenze (Z 3 lit a) greift.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 365o (`NOR40224728`), § 365p (`NOR40224729`), § 365q (`NOR40224730`), § 365s1 (`NOR40224744`) seit
22. Juli 2020, § 365r (`NOR40272182`) und § 365s (`NOR40272183`) seit 1. November 2025.

Zitate:
* **§ 365o GewO 1994:**
  * § 365o Satz 1: „Die in diesem Abschnitt vorgeschriebenen Pflichten bestehen in den folgenden Fällen:“
  * § 365o Z 1: „bei Begründung einer Geschäftsbeziehung;“
  * § 365o Z 2: „bei Ausführung gelegentlicher Transaktionen in Höhe von 15 000 Euro oder mehr, und zwar unabhängig davon, ob die Transaktion in einem einzigen Vorgang oder in mehreren Vorgängen, zwischen denen eine Verbindung zu bestehen scheint, getätigt wird,“
  * § 365o Z 3 lit a: „im Falle von Handelsgewerbetreibenden einschließlich Versteigerern bei Abwicklung gelegentlicher Transaktionen in bar in Höhe von 10 000 Euro oder mehr, und zwar unabhängig davon, ob die Transaktion in einem einzigen Vorgang oder in mehreren Vorgängen, zwischen denen eine Verbindung zu bestehen scheint, getätigt wird;“
  * § 365o Z 3 lit b: „bei Handelsgewerbetreibenden, die mit Kunstwerken handeln oder beim Handel mit Kunstwerken als Vermittler tätig werden, auch Kunstgalerien und Auktionshäusern, sofern sich der Wert einer Transaktion oder einer Reihe verbundener Transaktionen auf 10 000 Euro oder mehr beläuft;“
  * § 365o Z 3 lit c: „bei Gewerbetreibenden, die Kunstwerke lagern, mit Kunstwerken handeln oder beim Handel mit Kunstwerken als Vermittler tätig werden, wenn dies durch Freihäfen ausgeführt wird, sofern sich der Wert einer Transaktion oder einer Reihe verbundener Transaktionen auf 10 000 Euro oder mehr beläuft.“
  * § 365o Z 4: „bei Verdacht oder bei berechtigtem Grund zu der Annahme, dass der Kunde einer terroristischen Vereinigung (§ 278b StGB) angehört oder dass der Kunde objektiv an Transaktionen mitwirkt, die der Geldwäscherei (§ 165 StGB – unter Einbeziehung von Vermögensbestandteilen, die aus einer strafbaren Handlung des Täters selbst herrühren) oder der Terrorismusfinanzierung (§ 278d StGB) dienen, ungeachtet etwaiger Ausnahmeregelungen, Befreiungen oder Schwellenwerte,“
  * § 365o Z 5: „bei Zweifeln an der Echtheit oder der Angemessenheit von Kundenidentifikationsdaten.“
* **§ 365p GewO 1994:**
  * § 365p Abs 1 Satz 1: „Die Sorgfaltspflichten gegenüber Kunden umfassen:“
  * § 365p Abs 1 Z 1 Satz 1: „Feststellung und Überprüfung der Kundenidentität bei“
  * § 365p Abs 1 Z 1 lit a: „natürlichen Personen auf der Grundlage eines amtlichen Lichtbildausweises; als amtlicher Lichtbildausweis in diesem Sinn gelten von einer staatlichen Behörde ausgestellte Dokumente, die mit einem nicht austauschbaren erkennbaren Kopfbild der betreffenden Person versehen sind und den Namen, das Geburtsdatum und die Unterschrift der Person sowie die ausstellende Behörde enthalten; bei Reisedokumenten von Fremden müssen die Unterschrift und das vollständige Geburtsdatum dann nicht im Reisedokument enthalten sein, wenn dies dem Recht des ausstellenden Staates entspricht; dies schließt auch, soweit verfügbar, elektronische Mittel für die Identitätsfeststellung sowie einschlägige Vertrauensdienste gemäß der Verordnung (EU) Nr. 910/2014 über elektronische Identifizierung und Vertrauensdienste für elektronische Transaktionen im Binnenmarkt und zur Aufhebung der Richtlinie 1999/93/EG, ABl. Nr. L 257 vom 28.8.2014 S. 73 und andere sichere Verfahren zur Identifizierung aus der Ferne oder auf elektronischem Weg im Sinne des § 6 Abs. 4 des Bundesgesetzes zur Verhinderung der Geldwäscherei und Terrorismusfinanzierung im Finanzmarkt (Finanzmarkt-Geldwäschegesetz – FM-GwG), BGBl. I Nr. 118/2016, in der jeweils geltenden Fassung, mit ein;“
  * § 365p Abs 1 Z 1 lit b: „juristischen Personen anhand von beweiskräftigen Urkunden, die gemäß dem am Sitz der juristischen Personen landesüblichen Rechtsstandard verfügbar sind; jedenfalls zu überprüfen sind der aufrechte Bestand, der Name, die Rechtsform, die Vertretungsbefugnis und der Sitz der juristischen Person;“
  * § 365p Abs 1 Z 2 Satz 1: „Feststellung der Identität des wirtschaftlichen Eigentümers und Ergreifung angemessener Maßnahmen zur Überprüfung seiner Identität, bis der Gewerbetreibende davon überzeugt ist, zu wissen, wer der wirtschaftliche Eigentümer ist; im Fall von juristischen Personen, Trusts, Gesellschaften, Stiftungen und ähnlichen Rechtsvereinbarungen schließt dies ein, dass angemessene Maßnahmen ergriffen werden, um die Eigentums- und Kontrollstruktur des Kunden zu verstehen; wenn der ermittelte wirtschaftliche Eigentümer ein Angehöriger der Führungsebene im Sinne des § 365n Z 10 ist, hat der Gewerbetreibende die erforderlichen angemessenen Maßnahmen zu treffen, um die Identität der natürlichen Person, die die Position als Angehöriger der Führungsebene innehat, zu überprüfen und Aufzeichnungen über die ergriffenen Maßnahmen sowie über etwaige während des Überprüfungsvorgangs aufgetretene Schwierigkeiten zu führen.“
  * § 365p Abs 1 Z 2 Satz 2: „Eine angemessene Maßnahme ist die Einsicht in das Register der wirtschaftlichen Eigentümer nach Maßgabe des § 11 WiEReG.“
  * § 365p Abs 1 Z 3: „die Bewertung und gegebenenfalls Einholung von Informationen über den Zweck und die angestrebte Art der Geschäftsbeziehung und“
  * § 365p Abs 1 Z 4: „die kontinuierliche Überwachung der Geschäftsbeziehung, einschließlich einer Überprüfung der im Verlauf der Geschäftsbeziehung abgewickelten Transaktionen, um sicherzustellen, dass diese mit den Kenntnissen über den Kunden, seine Geschäftstätigkeit und sein Risikoprofil, einschließlich erforderlichenfalls der Herkunft der Mittel, übereinstimmen; der Gewerbetreibende hat zu gewährleisten, dass die betreffenden Dokumente, Daten oder Informationen auf aktuellem Stand gehalten werden.“
  * § 365p Abs 1 Schlussteil: „Bei Durchführung der unter Z 1 und 2 genannten Maßnahmen hat sich der Gewerbetreibende zudem zu vergewissern, dass jede Person, die vorgibt, im Namen des Kunden zu handeln, dazu berechtigt ist; er hat die Identität dieser Person festzustellen und zu überprüfen.“
  * § 365p Abs 2: „Der Umfang der in Abs. 1 genannten Sorgfaltspflichten bestimmt sich nach den vom Gewerbetreibenden zu bewertenden Risiken, insbesondere nach dem Zweck der Geschäftsbeziehung, der Höhe der von einem Kunden eingezahlten Vermögenswerte oder dem Umfang der Transaktion sowie Regelmäßigkeit oder Dauer der Geschäftsbeziehung.“
  * § 365p Abs 3: „Die Angemessenheit der gesetzten Maßnahmen muss entsprechend dem ermittelten Risiko gegenüber der Behörde nachgewiesen werden können.“
  * § 365p Abs 4 Satz 1: „Für Lebensversicherungen oder andere Versicherungen mit Anlagezweck haben Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) neben den Sorgfaltspflichten gegenüber Kunden und wirtschaftlichen Eigentümern hinsichtlich der Begünstigten dieser Versicherungen die nachstehend genannten Sorgfaltspflichten zu erfüllen, sobald die Begünstigten ermittelt oder bestimmt sind:“
  * § 365p Abs 4 Z 1: „bei Begünstigten, die als namentlich genannte Person oder Rechtsvereinbarung identifiziert werden, hat der Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) den Namen dieser Person festzuhalten;“
  * § 365p Abs 4 Z 2: „bei Begünstigten, die nach Merkmalen oder nach Kategorie oder auf andere Weise bestimmt werden, hat der Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) ausreichende Informationen über diese Begünstigten einzuholen, um sicherzugehen, dass er zum Zeitpunkt der Auszahlung in der Lage sein wird, ihre Identität festzustellen.“
  * § 365p Abs 4 Schlussteil Satz 1: „In den in Z 1 und 2 genannten Fällen ist die Identität der Begünstigten zum Zeitpunkt der Auszahlung zu überprüfen.“
  * § 365p Abs 4 Schlussteil Satz 2: „Wird die Lebens- oder andere Versicherung mit Anlagezweck ganz oder teilweise an einen Dritten abgetreten, so haben die über diese Abtretung unterrichteten Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) die Identität des wirtschaftlichen Eigentümers zu dem Zeitpunkt festzustellen, in dem die Ansprüche aus der übertragenen Polizze an die natürliche oder juristische Person oder die Rechtsvereinbarung abgetreten werden.“
  * § 365p Abs 4a Satz 1: „Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) dürfen keine anonymen Konten, anonyme Sparbücher oder anonyme Schließfächer führen.“
  * § 365p Abs 4a Satz 2: „Auf Inhaber und Begünstigte bestehender anonymer Konten, anonymer Sparbücher oder anonymer Schließfächer sind die Sorgfaltspflichten gegenüber Kunden anzuwenden.“
  * § 365p Abs 5: „Werden die Begünstigten von Trusts oder von ähnlichen Rechtsvereinbarungen nach besonderen Merkmalen oder nach Kategorie bestimmt, so hat ein Gewerbetreibender ausreichende Informationen über den Begünstigten einzuholen, um sicherzugehen, dass er zum Zeitpunkt der Auszahlung oder zu dem Zeitpunkt, zu dem der Begünstigte seine erworbenen Rechte wahrnimmt, in der Lage sein wird, die Identität des Begünstigten festzustellen.“
  * § 365p Abs 6: „Die Gewerbetreibenden haben die Sorgfaltspflichten gemäß Abs. 1 bis Abs. 5 nicht nur in Bezug auf alle neuen Kunden, sondern zu geeigneter Zeit auch in Bezug auf die bestehende Kundschaft auf risikobasierter Grundlage zu erfüllen, oder auch dann, wenn sich bei einem Kunden maßgebliche Umstände ändern oder wenn der Gewerbetreibende rechtlich verpflichtet ist, den Kunden im Laufe des betreffenden Kalenderjahres zu kontaktieren, um etwaige einschlägige Informationen über den oder die wirtschaftlichen Eigentümer zu überprüfen, oder wenn der Verpflichtete gemäß der Richtlinie 2011/16/EU über die Zusammenarbeit der Verwaltungsbehörden im Bereich der Besteuerung und zur Aufhebung der Richtlinie 77/799/EWG, ABl. Nr. L 64, vom 11.3.2011 S. 1, dazu verpflichtet ist.“
  * § 365p Abs 7 Satz 1: „Sofern der Gewerbetreibende nicht in der Lage ist, Abs. 1 Z 1 bis 4 nachzukommen, ist er verpflichtet, keine Transaktion über ein Bankkonto abzuwickeln, keine Geschäftsbeziehung zu begründen, keine Transaktion abzuwickeln oder eine Geschäftsbeziehung zu beenden.“
  * § 365p Abs 7 Satz 2: „Weiters hat er die Notwendigkeit einer Verdachtsmeldung an die Geldwäschemeldestelle gemäß § 365t Abs. 1 Z 1 zu prüfen.“
* **§ 365q GewO 1994:**
  * § 365q Abs 1 Satz 1: „Die Überprüfung der Identität des Kunden und des wirtschaftlichen Eigentümers hat vor Begründung einer Geschäftsbeziehung oder Ausführung der Transaktion zu erfolgen.“
  * § 365q Abs 1 Satz 2: „Zu Beginn einer neuen Geschäftsbeziehung mit einem Rechtsträger gemäß § 1 WiEReG haben die Gewerbetreibenden den Nachweis der Registrierung oder einen Auszug aus dem Register gemäß § 9 oder § 10 WiEReG einzuholen.“
  * § 365q Abs 1 Satz 3: „Zu Beginn einer neuen Geschäftsbeziehung mit einer Gesellschaft, einem Trust, einer Stiftung, einer mit einer Stiftung vergleichbaren juristischen Person oder mit einer trustähnlichen Rechtsvereinbarung mit Sitz in einem anderen Mitgliedstaat der EU oder einem Vertragsstaat des EWR oder in einem Drittland, die mit einem Rechtsträger im Sinne des § 1 WiEReG vergleichbar sind, haben die Verpflichteten den Nachweis der Registrierung oder einen Auszug aus dem Register einzuholen, sofern dessen wirtschaftliche Eigentümer in einem den Anforderungen der Art. 30 oder 31 der Geldwäsche-RL entsprechenden Register registriert werden müssen.“
  * § 365q Abs 2 Satz 1: „Die Überprüfung der Identität des Kunden und des wirtschaftlichen Eigentümers darf entgegen Abs. 1 auch erst während der Begründung einer Geschäftsbeziehung abgeschlossen werden, wenn dies notwendig ist, um den normalen Geschäftsablauf nicht zu unterbrechen und nur ein geringes Risiko der Geldwäsche oder der Terrorismusfinanzierung besteht.“
  * § 365q Abs 2 Satz 2: „In diesem Fall haben die betreffenden Identifikationsverfahren möglichst bald nach dem ersten Kontakt abgeschlossen zu werden.“
* **§ 365r GewO 1994:**
  * § 365r Abs 1: „Stellt ein Gewerbetreibender aufgrund seiner Risikoanalyse (§ 365n1) fest, dass in bestimmten Bereichen nur ein geringes Risiko besteht, so darf der Gewerbetreibende vereinfachte Sorgfaltspflichten gegenüber Kunden anwenden.“
  * § 365r Abs 2: „Bevor der Gewerbetreibende vereinfachte Sorgfaltspflichten gegenüber Kunden anwendet, hat er sich zu vergewissern, dass die Geschäftsbeziehung oder die Transaktion tatsächlich mit einem geringeren Risiko verbunden ist.“
  * § 365r Abs 3: „Der Gewerbetreibende hat die Transaktionen und die Geschäftsbeziehungen in ausreichendem Umfang zu überwachen, um die Aufdeckung ungewöhnlicher oder verdächtiger Transaktionen zu ermöglichen.“
  * § 365r Abs 4 Satz 1: „Wenn der Gewerbetreibende die Risiken von Geldwäsche und Terrorismusfinanzierung für bestimmte Arten von Kunden, geografische Gebiete und für bestimmte Produkte, Dienstleistungen, Transaktionen oder Vertriebskanäle bewertet, hat er zumindest die in der Anlage 7 zu diesem Bundesgesetz dargelegten Faktoren für ein potenziell geringes Risiko zu berücksichtigen.“
  * § 365r Abs 4 Satz 2: „Entsprechende Unterlagen zur Risikoanalyse und deren Ergebnis sind mindestens fünf Jahre aufzubewahren.“
  * § 365r Abs 5 Satz 1: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft ist ermächtigt, aufgrund einer Risikoanalyse, die insbesondere auf Grundlage der gemäß § 365y Abs. 9 vorliegenden Daten erfolgt, durch Verordnung für bestimmte Arten von Kunden, geografische Gebiete und für bestimmte Produkte, Dienstleistungen, Transaktionen oder Vertriebskanäle vereinfachte Sorgfaltspflichten festzulegen.“
  * § 365r Abs 5 Satz 2: „Dabei sind zumindest die in Anlage 7 dargelegten Faktoren für ein potenziell geringes Risiko und von der EBA gegebene Leitlinien zu berücksichtigen.“
* **§ 365s GewO 1994:**
  * § 365s Abs 1 Satz 1: „Der Gewerbetreibende hat zusätzlich zu den in § 365p festgelegten Sorgfaltspflichten gegenüber Kunden“
  * § 365s Abs 1 Z 1: „über angemessene Risikomanagementsysteme einschließlich risikobasierter Verfahren zu verfügen, um feststellen zu können, ob es sich bei dem Kunden oder dem wirtschaftlichen Eigentümer des Kunden um eine politisch exponierte Person handelt,“
  * § 365s Abs 1 Z 2: „im Falle von Geschäftsbeziehungen zu politisch exponierten Personen die Zustimmung seiner Führungsebene einzuholen, bevor er Geschäftsbeziehungen zu diesen Personen aufnimmt oder fortführt,“
  * § 365s Abs 1 Z 3: „angemessene Maßnahmen zu ergreifen, um die Herkunft des Vermögens und der Gelder, die im Rahmen von Geschäftsbeziehungen oder Transaktionen mit diesen Personen eingesetzt werden, zu bestimmen und“
  * § 365s Abs 1 Z 4: „die Geschäftsbeziehung einer verstärkten fortlaufenden Überwachung zu unterziehen.“
  * § 365s Abs 2 Satz 1: „Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) haben angemessene Maßnahmen zu treffen, um zu bestimmen, ob es sich bei den Begünstigten einer Lebensversicherungs- oder anderen Versicherungspolizze mit Anlagezweck und, sofern erforderlich, bei dem wirtschaftlichen Eigentümer des Begünstigten um politisch exponierte Personen handelt.“
  * § 365s Abs 2 Satz 2: „Diese Maßnahmen sind spätestens zum Zeitpunkt der Auszahlung oder zum Zeitpunkt der vollständigen oder teilweisen Abtretung der Polizze zu treffen.“
  * § 365s Abs 2 Satz 3: „Falls höhere Risiken ermittelt wurden, haben die Gewerbetreibenden zusätzlich zu den in § 365p vorgesehenen Sorgfaltspflichten“
  * § 365s Abs 2 Z 1: „ihre Führungsebene vor Auszahlung der Versicherungserlöse zu unterrichten,“
  * § 365s Abs 2 Z 2: „die gesamte Geschäftsbeziehung zu dem Versicherungsnehmer einer verstärkten Überprüfung zu unterziehen.“
  * § 365s Abs 3: „Ist eine politisch exponierte Person nicht mehr mit einem wichtigen öffentlichen Amt in einem Mitgliedstaat oder Drittland oder mit einem wichtigen öffentlichen Amt bei einer internationalen Organisation betraut, so hat der Gewerbetreibende für mindestens zwölf Monate das von dieser Person weiterhin ausgehende Risiko zu berücksichtigen und so lange angemessene und risikoorientierte Maßnahmen zu treffen, bis davon auszugehen ist, dass diese Person kein Risiko mehr darstellt, das spezifisch für politisch exponierte Personen ist.“
  * § 365s Abs 4: „Die in Abs. 1 bis 3 genannten Maßnahmen gelten auch für Familienmitglieder oder Personen, die politisch exponierten Personen bekanntermaßen nahestehen.“
  * § 365s Abs 5 Satz 1: „In den in den Art. 18a bis 24 der Geldwäsche-RL genannten Fällen sowie in anderen Fällen mit erhöhten Risiken, die gemäß Abs. 6 festgelegt oder gemäß § 365n1 ermittelt wurden, hat der Gewerbetreibende verstärkte Sorgfaltspflichten gegenüber Kunden anzuwenden, um diese Risiken angemessen zu steuern und zu mindern.“
  * § 365s Abs 5 Satz 2: „Der Gewerbetreibende hat bei seiner Risikoanalyse zumindest die in der Anlage 8 zu diesem Bundesgesetz dargelegten Faktoren für ein potenziell erhöhtes Risiko sowie von der EBA gegebene Leitlinien zu berücksichtigen.“
  * § 365s Abs 5 Satz 3: „Entsprechende Unterlagen zur Risikoanalyse und deren Ergebnis sind vom Gewerbetreibenden zur jederzeitigen Einsichtnahme durch die Behörde aufzubewahren.“
  * § 365s Abs 6 Satz 1: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat aufgrund einer Risikoanalyse, die insbesondere auf Grundlage der gemäß § 365y Abs. 9 vorliegenden Daten erfolgt, für ein potenziell erhöhtes Risiko verstärkte Sorgfaltspflichten durch Verordnung festzulegen.“
  * § 365s Abs 6 Satz 2: „Dabei sind zumindest die in Anlage 8 zu diesem Bundesgesetz dargelegten Faktoren für ein potenziell erhöhtes Risiko sowie von der EBA gegebene Leitlinien zu berücksichtigen.“
  * § 365s Abs 7 Satz 1: „Der Gewerbetreibende hat Hintergrund und Zweck aller komplexen und ungewöhnlich großen Transaktionen und aller ungewöhnlichen Muster von Transaktionen ohne offensichtlichen wirtschaftlichen oder rechtmäßigen Zweck zu untersuchen, soweit dies im angemessenen Rahmen möglich ist.“
  * § 365s Abs 7 Satz 2: „Um zu bestimmen, ob diese Transaktionen oder Tätigkeiten verdächtig sind, verstärkt der Gewerbetreibende insbesondere den Umfang und die Art der Überwachung der Geschäftsbeziehung.“
  * § 365s Abs 8 Satz 1: „In Bezug auf Geschäftsbeziehungen oder Transaktionen, an denen gemäß Art. 9 Abs. 2 der Geldwäsche-RL ermittelte Drittländer mit hohem Risiko beteiligt sind, haben die Gewerbetreibenden die folgenden verstärkten Sorgfaltsmaßnahmen gegenüber Kunden anzuwenden:“
  * § 365s Abs 8 Z 1: „Einholung zusätzlicher Informationen über den Kunden und den/die wirtschaftlichen Eigentümer;“
  * § 365s Abs 8 Z 2: „Einholung zusätzlicher Informationen über die angestrebte Art der Geschäftsbeziehung;“
  * § 365s Abs 8 Z 3: „Einholung von Informationen über die Herkunft der Gelder und die Herkunft des Vermögens des Kunden und des wirtschaftlichen Eigentümers/der wirtschaftlichen Eigentümer;“
  * § 365s Abs 8 Z 4: „Einholung von Informationen über die Gründe für die geplanten oder durchgeführten Transaktionen;“
  * § 365s Abs 8 Z 5: „Einholung der Zustimmung der Führungsebene zur Schaffung oder Weiterführung der Geschäftsbeziehung;“
  * § 365s Abs 8 Z 6: „verstärkte Überwachung der Geschäftsbeziehung durch häufigere und zeitlich besser geplante Kontrollen sowie durch Auswahl von Transaktionsmustern, die einer weiteren Prüfung bedürfen.“
  * § 365s Abs 9 Satz 1: „Zusätzlich zu den in Abs. 8 vorgesehenen Maßnahmen kann der Bundesminister für Digitalisierung und Wirtschaftsstandort durch Verordnung festlegen, dass Gewerbetreibende auf natürliche oder juristische Personen, die Transaktionen durchführen, an denen gemäß Art. 9 Abs. 2 der Geldwäsche-RL ermittelte Drittländer mit hohem Risiko beteiligt sind, gegebenenfalls eine oder mehrere zusätzliche risikomindernde Maßnahmen anzuwenden haben.“
  * § 365s Abs 9 Satz 2: „Diese Maßnahmen haben aus einem oder mehreren der folgenden Elemente zu bestehen:“
  * § 365s Abs 9 Z 1: „der Anwendung zusätzlicher verstärkter Sorgfaltsmaßnahmen;“
  * § 365s Abs 9 Z 2: „der Einführung verstärkter einschlägiger Meldemechanismen oder einer systematischen Meldepflicht für Finanztransaktionen;“
  * § 365s Abs 9 Z 3: „der Beschränkung der geschäftlichen Beziehungen oder Transaktionen mit natürlichen oder juristischen Personen aus gemäß Art. 9 Abs. 2 der Geldwäsche-RL ermittelten Drittländern mit hohem Risiko.“
  * § 365s Abs 10 Satz 1: „Im Umgang mit gemäß Art. 9 Abs. 2 der Geldwäsche-RL ermittelten Drittländern mit hohem Risiko kann der Bundesminister für Digitalisierung und Wirtschaftsstandort durch Verordnung gegebenenfalls zusätzlich zu den in Abs. 8 genannten Maßnahmen und im Einklang mit den internationalen Pflichten der Union eine oder mehrere der folgenden Maßnahmen vorsehen:“
  * § 365s Abs 10 Z 1: „Verwehrung der Gründung von Tochtergesellschaften, Zweigniederlassungen oder Repräsentanzbüros von Gewerbetreibenden aus dem betreffenden Drittland oder anderweitige Berücksichtigung der Tatsache, dass der fragliche Gewerbetreibende aus einem Drittland stammt, das über keine angemessenen Systeme zur Bekämpfung der Geldwäsche oder der Terrorismusfinanzierung verfügt;“
  * § 365s Abs 10 Z 2: „Einführung des für Gewerbetreibende geltenden Verbots der Gründung von Zweigniederlassungen oder Repräsentanzbüros in dem betreffenden Drittland oder anderweitige Berücksichtigung der Tatsache, dass sich die betreffende Zweigniederlassung beziehungsweise das betreffende Repräsentanzbüro in einem Drittland befinden würde, das über keine angemessenen Systeme zur Bekämpfung der Geldwäsche oder der Terrorismusfinanzierung verfügt;“
  * § 365s Abs 10 Z 3: „Einführung der für Zweigniederlassungen und Tochtergesellschaften von in dem betreffenden Land niedergelassenen Verpflichteten geltenden Pflicht, sich einer verschärften aufsichtlichen Prüfung oder einem verschärften externen Audit zu unterziehen;“
  * § 365s Abs 10 Z 4: „Einführung verschärfter Anforderungen in Bezug auf das externe Audit von in dem betreffenden Land niedergelassenen Zweigniederlassungen und Tochtergesellschaften von Finanzgruppen;“
  * § 365s Abs 10 Z 5: „Einführung der für Versicherungsvermittler (§ 365m1 Abs. 2 Z 4) geltenden Pflicht, Korrespondenzbankbeziehungen zu Respondenzinstituten in dem betreffenden Land zu überprüfen und zu ändern oder erforderlichenfalls zu beenden.“
  * § 365s Abs 11: „Der Bundesminister für Digitalisierung und Wirtschaftsstandort hat beim Erlass der in Abs. 9 und Abs. 10 genannten Maßnahmen gegebenenfalls einschlägige Evaluierungen, Bewertungen oder Berichte internationaler Organisationen oder von Einrichtungen für die Festlegung von Standards mit Kompetenzen im Bereich der Verhinderung von Geldwäsche und der Bekämpfung der Terrorismusfinanzierung hinsichtlich der von einzelnen Drittländern ausgehenden Risiken zu berücksichtigen.“
  * § 365s Abs 12: „Der Bundesminister für Digitalisierung und Wirtschaftsstandort hat die Europäische Kommission vor dem Erlass der in Abs. 9 und Abs. 10 genannten Maßnahmen zu informieren.“
* **§ 365s1 GewO 1994:**
  * § 365s1 Abs 1 Satz 1: „Die Gewerbetreibenden können zur Erfüllung der in § 365p Abs. 1 Z 1 bis 4 genannten Sorgfaltspflichten gegenüber Kunden auf Dritte zurückgreifen, soweit ihnen nicht Hinweise vorliegen, die eine gleichwertige Erfüllung der genannten Pflichten bezweifeln lassen.“
  * § 365s1 Abs 1 Satz 2: „Die endgültige Verantwortung für die Erfüllung dieser Anforderungen verbleibt jedoch bei dem Gewerbetreibenden, der auf den Dritten zurückgreift.“
  * § 365s1 Abs 2 Satz 1: „Die Gewerbetreibenden haben bei dem Dritten, auf den sie zurückgreifen, die notwendigen Informationen zu den in § 365p Abs. 1 Z 1 bis 4 genannten Sorgfaltspflichten gegenüber Kunden unverzüglich einzuholen.“
  * § 365s1 Abs 2 Satz 2: „Sie haben weiters angemessene Schritte zu unternehmen, um zu gewährleisten, dass der Dritte ihnen unverzüglich auf ihr Ersuchen Kopien der bei der Erfüllung dieser Sorgfaltspflichten verwendeten Unterlagen sowie anderer maßgeblicher Unterlagen über die Identität des Kunden oder des wirtschaftlichen Eigentümers weiterleiten kann.“
  * § 365s1 Abs 2 Satz 3: „Dies umfasst auch elektronische Mittel für die Identitätsfeststellung und Vertrauensdienste gemäß der Verordnung (EU) Nr. 910/2014 sowie andere sichere Verfahren zur Identifizierung aus der Ferne oder auf elektronischem Weg nach Maßgabe des § 6 Abs. 4 FM-GwG.“
  * § 365s1 Abs 3: „Als Dritte im Sinne dieses Paragraphen gelten Kredit- und Finanzinstitute mit Sitz im Inland, sofern sie nicht ausschließlich über eine Berechtigung für die Durchführung des Wechselstubengeschäfts (§ 1 Abs. 1 Z 22 des Bankwesengesetzes – BWG, BGBl. Nr. 532/1993, in der jeweils geltenden Fassung) verfügen, die in Art. 2 Abs. 1 Z 3 lit. a und b der Geldwäsche-RL genannten Personen und Versicherungsvermittler gemäß § 365m1 Abs. 2 Z 4 GewO 1994 mit Sitz im Inland.“
  * § 365s1 Abs 4 Satz 1: „Als Dritte im Sinne dieses Paragraphen gelten auch Kredit- und Finanzinstitute gemäß Art. 3 Z 1 und 2 der Geldwäsche-RL, sofern sie nicht ausschließlich über eine Berechtigung für die Durchführung des Wechselstubengeschäfts verfügen, und die in Art. 2 Abs. 1 Z 3 lit. a und b der Geldwäsche-RL genannten Personen jeweils mit Sitz in einem anderen Mitgliedstaat und diesen entsprechende Verpflichtete mit Sitz in einem Drittland,“
  * § 365s1 Abs 4 Z 1: „deren Sorgfalts- und Aufbewahrungspflichten den in der Geldwäsche-RL festgelegten entsprechen und“
  * § 365s1 Abs 4 Z 2: „die einer Aufsicht in Bezug auf die Einhaltung dieser Anforderungen unterliegen, die dem 2. Abschnitt des Kapitel VI der Geldwäsche-RL entspricht.“
  * § 365s1 Abs 4 Schlussteil Satz 1: „Auf Dritte, die in Drittländern mit hohem Risiko niedergelassen sind, dürfen Gewerbetreibende nicht zurückgreifen.“
  * § 365s1 Abs 4 Schlussteil Satz 2: „Dies gilt nicht für Zweigstellen bzw. Zweigniederlassungen von Dritten mit Sitz im Inland oder einem anderen Mitgliedstaat und deren Tochterunternehmen, wenn sich diese Zweigstellen bzw. Zweigniederlassungen und Tochterunternehmen uneingeschränkt an die gruppenweit anzuwendenden Strategien und Verfahren halten.“
  * § 365s1 Abs 5: „§ 14 und § 15 FM-GwG gelten sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH zu § 365s1.

* **Kein Rückgriff für verstärkte Pflichten und Meldekanal** (VwGH Ra 2023/04/0269, ECLI:AT:VWGH:2025:RA2023040269.L01): »Die in § 365s1 Abs. 1 GewO 1994 vorgesehene Möglichkeit, auf Dritte, wie etwa Notare und
  Rechtsanwälte zurückzugreifen, bezieht sich weder auf die verstärkten Sorgfaltspflichten gegenüber Kunden iSd § 365s GewO 1994, wie etwa die Verpflichtung nach § 365s Abs. 1 Z 1 GewO 1994, noch auf die Pflicht
  gemäß § 365t Abs. 2 GewO 1994.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)**

* § 365r Abs 4 Satz 2 verlangt, die Unterlagen zur Risikoanalyse mindestens fünf Jahre aufzubewahren; das FM-GwG verlangt zehn Jahre, aber für andere Unterlagen und Verpflichtete.
* § 365s Abs 5 Satz 3 verlangt die Aufbewahrung ‚zur jederzeitigen Einsichtnahme‘ ohne Dauer.
* § 365s Abs 7 Satz 1 nennt ‚komplexen und ungewöhnlich großen Transaktionen‘; das Modell liest das ‚und‘ als ‚oder‘ (jedes Merkmal genügt), wie bei Art 18 Abs 2 der Richtlinie.

## Befunde

* **Bei Verdacht gelten die Pflichten eines verpflichteten Betriebs unabhängig von jeder Schwelle (`gewerbe_verdacht_ohne_schwelle`).**
* **Wer nur per Überweisung verkauft, ist als Händler nicht verpflichtet; die Grenze von 15 000 Euro hat für Händler neben der Bargrenze keine Wirkung (`haendler_nur_bei_bargeld`).**
* **Die Identität ist vor Beginn zu prüfen; die Ausnahme braucht beide Voraussetzungen (`identitaet_vor_beginn`).**
* **Kann nicht geprüft werden, darf der Gewerbetreibende nicht abschließen und muss die Verdachtsmeldung prüfen (`kein_geschaeft_ohne_pruefung`).**
* **Ein ehemaliger Amtsträger bleibt mindestens zwölf Monate lang politisch exponiert zu behandeln (`zwoelf_monate_nach_dem_amt`).**
* **Bei Drittländern mit hohem Risiko sind alle sechs Maßnahmen zu treffen (`hochrisikoland_alle_sechs`).**
* **Auf Dritte darf man nur für die allgemeinen Sorgfaltspflichten zurückgreifen, nicht für die verstärkten und nicht für den Meldekanal; die Verantwortung bleibt (`dritte_verantwortung_bleibt`).**

## Annahmen

* Ein Monat wird nach § 32 Abs 2 AVG gezählt; am Jahrestag des Amtsendes zählen die zwölf Monate noch.
* Fünf Jahre sind Mindestdauer; der Jahrestag ist eingeschlossen.

## Nicht modelliert

Die Verordnungsermächtigungen (§ 365r Abs 5, § 365s Abs 6, 9 bis 12) und die Faktorlisten der Anlagen 7 und 8 (spätere Pakete).

@nicht-modelliert 10007517/p365r/abs5/satz1: Verordnungsermächtigung
@nicht-modelliert 10007517/p365r/abs5/satz2: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs6/satz1: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs6/satz2: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs9/satz1: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs9/satz2: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs9/z1: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs9/z2: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs9/z3: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs10/satz1: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs10/z1: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs10/z2: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs10/z3: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs10/z4: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs10/z5: Verordnungsermächtigung
@nicht-modelliert 10007517/p365s/abs11: Pflichten des Ministers beim Verordnungserlass
@nicht-modelliert 10007517/p365s/abs12: Information der Europäischen Kommission durch den Minister
@nicht-modelliert 10007517/p365s1/abs2/satz3: Klarstellung zu elektronischen Mitteln der Identitätsfeststellung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 365o bis 365s1 GewO 1994 | `gewerbe_verdacht_ohne_schwelle`, `haendler_nur_bei_bargeld`, `identitaet_vor_beginn`, `kein_geschaeft_ohne_pruefung`, `begruenstigte_und_vereinfacht`, `zwoelf_monate_nach_dem_amt`, `hochrisikoland_alle_sechs`, `dritte_verantwortung_bleibt`

namespace AustrianLawLean.GewO.Sorgfalt365o

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

def fassung365o : Datum := ⟨2020, 7, 22⟩
def fassung365r : Datum := ⟨2025, 11, 1⟩

/-- 15 000 Euro in Cent. -/
def gelegentlichCent : Nat := 1500000
/-- 10 000 Euro in Cent. -/
def handelCent : Nat := 1000000

/-! ## § 365o: Die Anlässe -/

/-- Der Vorgang. -/
inductive Vorgang where
  | geschaeftsbeziehung
  /-- Gelegentliche Transaktion (bei verbundenen Vorgängen die Summe). -/
  | gelegentlich (summeCent : Nat)
  /-- Gelegentliche Bartransaktion eines Handelsgewerbetreibenden oder Versteigerers. -/
  | handelBar (summeCent : Nat)
  /-- Transaktion mit Kunstwerken (Z 3 lit b) oder durch Freihäfen (Z 3 lit c). -/
  | kunst (summeCent : Nat)
  /-- Sonst nichts. -/
  | keiner
  deriving DecidableEq, Repr

/-- Die Anlässe des § 365o. -/
inductive Anlass where
  | z1Geschaeftsbeziehung
  | z2Gelegentlich
  | z3Handel
  | z4Verdacht
  | z5Zweifel
  deriving DecidableEq, Repr

/-- Was für einen Betrieb aus § 365o folgt. -/
inductive Pflichtenlage where
  /-- Der Betrieb ist verpflichtet; diese Anlässe liegen vor (die Liste kann leer sein). -/
  | anlaesse (liste : List Anlass)
  /-- Offen, ob der Betrieb verpflichtet ist; wäre er es, lägen diese Anlässe vor. -/
  | verpflichtungOffen (liste : List Anlass)
  /-- Der Betrieb ist nicht verpflichtet: Der Abschnitt stellt keine Pflichten. -/
  | nichtVerpflichtet
  deriving DecidableEq, Repr

/-- **§ 365o:** Die Anlässe für einen Betrieb, der nach § 365m1 Abs 2 verpflichtet ist (`verpflichtet` aus `haendlerBar`, `makler`, `dienstErfasst` und so weiter). Z 2 gilt für jede gelegentliche Transaktion ab 15 000 Euro, auch die Bar- und Kunstfälle; Verdacht (Z 4) und Zweifel an Identifikationsdaten (Z 5) unabhängig von Schwellen.
    * @key 10007517/p365o/t1/satz1
    * @key 10007517/p365o/z1
    * @key 10007517/p365o/z2
    * @key 10007517/p365o/z3/lita
    * @key 10007517/p365o/z3/litb
    * @key 10007517/p365o/z3/litc
    * @key 10007517/p365o/z4
    * @key 10007517/p365o/z5 -/
def anlaesse (tag : Datum) (verpflichtet : Wertung) (v : Vorgang) (verdacht zweifel : Bool) : Option Pflichtenlage :=
  seit fassung365o tag (
    let liste : List Anlass := (match v with
      | .geschaeftsbeziehung => [.z1Geschaeftsbeziehung]
      | .gelegentlich s => if gelegentlichCent ≤ s then [.z2Gelegentlich] else []
      | .handelBar s | .kunst s => (if gelegentlichCent ≤ s then [.z2Gelegentlich] else []) ++ (if handelCent ≤ s then [.z3Handel] else [])
      | .keiner => [])
    ++ (if verdacht then [.z4Verdacht] else []) ++ (if zweifel then [.z5Zweifel] else [])
    match verpflichtet with
    | .ja => .anlaesse liste
    | .offen => .verpflichtungOffen liste
    | .nein => .nichtVerpflichtet)

/-! ## § 365p: Die Sorgfaltspflichten -/

/-- Die Bestandteile des § 365p Abs 1. -/
inductive Sorgfalt where
  | kundenidentitaet
  | wirtschaftlicherEigentuemer
  | zweckUndArt
  | laufendeUeberwachung
  | berechtigungUndIdentitaetDesVertreters
  deriving DecidableEq, Repr

/-- **§ 365p Abs 1:** Die Bestandteile; die Vertreterpflicht, wenn jemand im Namen des Kunden handelt.
    * @key 10007517/p365p/abs1/satz1
    * @key 10007517/p365p/abs1/z1/satz1
    * @key 10007517/p365p/abs1/z2/satz1
    * @key 10007517/p365p/abs1/z3
    * @key 10007517/p365p/abs1/z4
    * @key 10007517/p365p/abs1/s1 -/
def bestandteile (tag : Datum) (handeltImNamen : Bool) : Option (List Sorgfalt) :=
  seit fassung365o tag (
    [.kundenidentitaet, .wirtschaftlicherEigentuemer, .zweckUndArt, .laufendeUeberwachung] ++ (if handeltImNamen then [.berechtigungUndIdentitaetDesVertreters] else []))

/-- Die Angaben eines amtlichen Lichtbildausweises. -/
structure Ausweis where
  vonStaatlicherBehoerde : Bool
  nichtAustauschbaresKopfbild : Bool
  name : Bool
  geburtsdatum : Bool
  unterschrift : Bool
  ausstellendeBehoerde : Bool
  reisedokumentFremder : Bool
  /-- Der ausstellende Staat sieht Unterschrift oder volles Geburtsdatum nicht vor. -/
  staatVerlangtSieNicht : Bool

/-- **§ 365p Abs 1 Z 1 lit a:** Der amtliche Lichtbildausweis; bei Reisedokumenten von Fremden dürfen Unterschrift und volles Geburtsdatum fehlen, wenn das Recht des Staates so ist.
    * @key 10007517/p365p/abs1/z1/lita -/
def lichtbildausweis (tag : Datum) (a : Ausweis) : Option Bool :=
  seit fassung365o tag (
    let ohnePflicht := a.reisedokumentFremder && a.staatVerlangtSieNicht
    a.vonStaatlicherBehoerde && a.nichtAustauschbaresKopfbild && a.name && a.ausstellendeBehoerde && (ohnePflicht || (a.geburtsdatum && a.unterschrift)))

/-- Wie die Identität einer natürlichen Person geprüft wird. -/
inductive Identitaetsweg where
  | ausweis (a : Ausweis)
  /-- Ein elektronisches oder anderes sicheres Fernverfahren, soweit verfügbar (§ 6 Abs 4 FM-GwG). -/
  | elektronisch (verfuegbar persoenlicherKontakt : Bool) (v : AustrianLawLean.FMGwG.Sorgfaltspflichten.Verfahren)

/-- **§ 365p Abs 1 Z 1 lit a, zweiter Teil:** Neben dem amtlichen Lichtbildausweis sind, soweit verfügbar, die elektronischen und anderen sicheren Verfahren des § 6 Abs 4 FM-GwG zugelassen
    (Zulässigkeit nach `AustrianLawLean.FMGwG.Sorgfaltspflichten.pruefung`).
    * @key 10007517/p365p/abs1/z1/lita -/
def identitaetNatuerlich (tag : Datum) (w : Identitaetsweg) : Option AustrianLawLean.FMGwG.Sorgfaltspflichten.Zulaessigkeit :=
  (match w with
    | .ausweis a => (lichtbildausweis tag a).map (fun gueltig => if gueltig then .zulaessig else .nichtZulaessig)
    | .elektronisch verfuegbar kontakt v =>
      seit fassung365o tag (if verfuegbar then AustrianLawLean.FMGwG.Sorgfaltspflichten.pruefung kontakt v else .nichtZulaessig))

/-- Die bei juristischen Personen jedenfalls zu prüfenden Angaben. -/
inductive JuristischeAngabe where
  | aufrechterBestand | name | rechtsform | vertretungsbefugnis | sitz
  deriving DecidableEq, Repr

/-- **§ 365p Abs 1 Z 1 lit b:** Bei juristischen Personen jedenfalls diese Angaben.
    * @key 10007517/p365p/abs1/z1/litb -/
def angabenJuristisch (tag : Datum) : Option (List JuristischeAngabe) :=
  seit fassung365o tag [.aufrechterBestand, .name, .rechtsform, .vertretungsbefugnis, .sitz]

/-- **§ 365p Abs 1 Z 2 Satz 2:** Die Einsicht in das Register der wirtschaftlichen Eigentümer ist eine angemessene Maßnahme. Für andere sagt der Satz nichts.
    * @key 10007517/p365p/abs1/z2/satz2 -/
def registereinsichtAngemessen (tag : Datum) (registerEingesehen : Bool) : Option (Aussage Bool) :=
  seit fassung365o tag (if registerEingesehen then .gilt true else .nichtGeregelt)

/-- **§ 365p Abs 2 und 3:** Der Umfang richtet sich nach den Risiken (Zweck, Höhe, Umfang, Regelmäßigkeit, Dauer) und ist der Behörde nachzuweisen.
    * @key 10007517/p365p/abs2
    * @key 10007517/p365p/abs3 -/
def angemessenheitNachgewiesen (tag : Datum) (nachRisikoBemessen nachweisbar : Wertung) : Option Wertung :=
  seit fassung365o tag (Wertung.und nachRisikoBemessen nachweisbar)

/-- Wie der Begünstigte einer Versicherung bezeichnet ist. -/
inductive Beguenstigter where
  | namentlich
  | nachMerkmalenOderKategorie
  deriving DecidableEq, Repr

/-- Was der Versicherungsvermittler tut. -/
inductive BeguenstigtenPflicht where
  | nameFesthalten
  | informationenEinholen
  | identitaetBeiAuszahlungPruefen
  deriving DecidableEq, Repr

/-- **§ 365p Abs 4 und 5:** Begünstigte bei Lebens- und Anlageversicherungen (und Trusts, Abs 5): Name oder ausreichende Informationen; bei Auszahlung die Identität prüfen.
    * @key 10007517/p365p/abs4/satz1
    * @key 10007517/p365p/abs4/z1
    * @key 10007517/p365p/abs4/z2
    * @key 10007517/p365p/abs4/s1/satz1
    * @key 10007517/p365p/abs5 -/
def beguenstigtenpflichten (tag : Datum) (b : Beguenstigter) : Option (List BeguenstigtenPflicht) :=
  seit fassung365o tag (match b with
    | .namentlich => [.nameFesthalten, .identitaetBeiAuszahlungPruefen]
    | .nachMerkmalenOderKategorie => [.informationenEinholen, .identitaetBeiAuszahlungPruefen])

/-- **§ 365p Abs 4 Schlussteil Satz 2:** Bei Abtretung stellt der unterrichtete Vermittler die Identität des wirtschaftlichen Eigentümers zum Zeitpunkt der Abtretung fest.
    * @key 10007517/p365p/abs4/s1/satz2 -/
def beiAbtretungFeststellen (tag : Datum) (unterrichtetVonAbtretung : Bool) : Option (Aussage Bool) :=
  seit fassung365o tag (if unterrichtetVonAbtretung then .gilt true else .nichtGeregelt)

/-- Was für anonyme Konten, Sparbücher und Schließfächer gilt. -/
inductive AnonymFolge where
  /-- Satz 1: Das Führen ist verboten. -/
  | fuehrenVerboten
  /-- Satz 2: Auf Inhaber und Begünstigte bestehender sind die Sorgfaltspflichten anzuwenden. -/
  | sorgfaltspflichtenAnzuwenden
  deriving DecidableEq, Repr

/-- **§ 365p Abs 4a:** Versicherungsvermittler führen keine anonymen Konten, Sparbücher oder Schließfächer; auf bestehende sind die Sorgfaltspflichten anzuwenden.
    * @key 10007517/p365p/abs4a/satz1
    * @key 10007517/p365p/abs4a/satz2 -/
def anonymeFuehrung (tag : Datum) (schonBestehend : Bool) : Option (List AnonymFolge) :=
  seit fassung365o tag ([.fuehrenVerboten] ++ (if schonBestehend then [.sorgfaltspflichtenAnzuwenden] else []))

/-- Warum bestehende Kunden erneut zu prüfen sind. -/
inductive Anlass6 where
  | risikobasiertZuGeeigneterZeit | umstaendeGeaendert | kontaktpflichtImJahr | amtshilferichtlinie
  deriving DecidableEq, Repr

/-- **§ 365p Abs 6:** Die Pflichten auch für bestehende Kunden, bei diesen Anlässen.
    * @key 10007517/p365p/abs6 -/
def bestandskundenPruefen (tag : Datum) (anlaesse : List Anlass6) : Option (Aussage Bool) :=
  seit fassung365o tag (if anlaesse.isEmpty then .nichtGeregelt else .gilt true)

/-- Was unzulässig wird, wenn die Sorgfaltspflichten nicht erfüllt werden können. -/
inductive Verbot where
  | keineBanktransaktion | keineGeschaeftsbeziehungBegruenden | keineTransaktion | beziehungBeenden
  deriving DecidableEq, Repr

/-- **§ 365p Abs 7:** Kann Abs 1 Z 1 bis 4 nicht nachgekommen werden, sind diese Schritte geboten und die Verdachtsmeldung ist zu prüfen.
    * @key 10007517/p365p/abs7/satz1
    * @key 10007517/p365p/abs7/satz2 -/
def ohnePruefung (tag : Datum) (erfuellbar : Bool) : Option (List Verbot × Bool) :=
  seit fassung365o tag (
    if erfuellbar then ([], false)
    else ([.keineBanktransaktion, .keineGeschaeftsbeziehungBegruenden, .keineTransaktion, .beziehungBeenden], true))

/-! ## § 365q: Zeitpunkt -/

/-- Wann die Überprüfung abzuschließen ist. -/
inductive Zeitpunkt where
  | vorBeginnOderAusfuehrung
  /-- Ausnahme: während der Begründung, möglichst bald nach dem ersten Kontakt. -/
  | waehrendDerBegruendung
  | offen
  deriving DecidableEq, Repr

/-- **§ 365q Abs 1 Satz 1 und Abs 2:** Vor der Geschäftsbeziehung oder Transaktion; die Ausnahme (Abschluss während der Begründung) gibt es nur für die Geschäftsbeziehung, wenn sie für den Geschäftsablauf notwendig
    und das Risiko gering ist.
    * @key 10007517/p365q/abs1/satz1
    * @key 10007517/p365q/abs2/satz1
    * @key 10007517/p365q/abs2/satz2 -/
def zeitpunkt (tag : Datum) (geschaeftsbeziehung : Bool) (notwendigFuerAblauf geringesRisiko : Wertung) : Option Zeitpunkt :=
  seit fassung365o tag (if !geschaeftsbeziehung then .vorBeginnOderAusfuehrung else
    match Wertung.und notwendigFuerAblauf geringesRisiko with
    | .ja => .waehrendDerBegruendung
    | .nein => .vorBeginnOderAusfuehrung
    | .offen => .offen)

/-- **§ 365q Abs 1 Satz 2 und 3:** Zu Beginn mit einem WiEReG-Rechtsträger ist Registernachweis oder Auszug einzuholen; bei vergleichbaren ausländischen, wenn deren Eigentümer in einem solchen Register stehen müssen.
    * @key 10007517/p365q/abs1/satz2
    * @key 10007517/p365q/abs1/satz3 -/
def registerauszugEinholen (tag : Datum) (neueBeziehung inlandsRechtstraeger vergleichbarerAuslaendischer registerpflichtNachRichtlinie : Bool) : Option (Aussage Bool) :=
  seit fassung365o tag (
    if !neueBeziehung then .nichtGeregelt
    else .gilt (inlandsRechtstraeger || (vergleichbarerAuslaendischer && registerpflichtNachRichtlinie)))

/-! ## § 365r: Vereinfacht -/

/-- **§ 365r Abs 1 und 2:** Vereinfachte Pflichten dürfen angewandt werden, wenn die Risikoanalyse ein geringes Risiko feststellt und sich der Gewerbetreibende vorher davon vergewissert hat.
    * @key 10007517/p365r/abs1
    * @key 10007517/p365r/abs2 -/
def vereinfachtZulaessig (tag : Datum) (analyseGeringesRisiko vergewissert : Wertung) : Option Wertung :=
  seit fassung365r tag (Wertung.und analyseGeringesRisiko vergewissert)

/-- **§ 365r Abs 3 und 4 Satz 1:** Auch dann ist zu überwachen; die Faktoren der Anlage 7 sind zu berücksichtigen.
    * @key 10007517/p365r/abs3
    * @key 10007517/p365r/abs4/satz1 -/
def trotzVereinfachung (tag : Datum) (ueberwacht anlage7Beruecksichtigt : Wertung) : Option Wertung :=
  seit fassung365r tag (Wertung.und ueberwacht anlage7Beruecksichtigt)

/-- **§ 365r Abs 4 Satz 2:** Mindestens fünf Jahre aufzubewahren.
    * @key 10007517/p365r/abs4/satz2 -/
def unterlagenBis (tag : Datum) (erstellt : Datum) : Option Datum := seit fassung365r tag (Datum.plusJahre erstellt 5)

/-! ## § 365s: Verstärkt -/

/-- Die Maßnahmen gegenüber politisch exponierten Personen. -/
inductive PepMassnahme where
  | feststellungssystem | zustimmungFuehrungsebene | herkunftBestimmen | verstaerkteUeberwachung
  deriving DecidableEq, Repr

/-- Die Art des Bezugs zum wichtigen Amt. -/
inductive Bezug where
  | exponiertOderFamilieOderNahestehend
  | keiner
  deriving DecidableEq, Repr

/-- **§ 365s Abs 1 und 4:** System zur Feststellung immer; Zustimmung, Herkunft und Überwachung bei exponierten Personen, ihren Familien und Nahestehenden.
    * @key 10007517/p365s/abs1/satz1
    * @key 10007517/p365s/abs1/z1
    * @key 10007517/p365s/abs1/z2
    * @key 10007517/p365s/abs1/z3
    * @key 10007517/p365s/abs1/z4
    * @key 10007517/p365s/abs4 -/
def pepMassnahmen (tag : Datum) (b : Bezug) : Option (List PepMassnahme) :=
  seit fassung365r tag (match b with
    | .exponiertOderFamilieOderNahestehend => [.feststellungssystem, .zustimmungFuehrungsebene, .herkunftBestimmen, .verstaerkteUeberwachung]
    | .keiner => [.feststellungssystem])

/-- Die Pflichten bei Lebens- und Anlageversicherungen. -/
inductive Versicherungspflicht where
  | beguenstigteAufPepPruefen | fuehrungsebeneUnterrichten | beziehungVerstaerktPruefen
  deriving DecidableEq, Repr

/-- **§ 365s Abs 2:** Begünstigte auf politische Exponierung prüfen (bis zur Auszahlung oder Abtretung), bei höheren Risiken zusätzlich Führungsebene unterrichten und die Beziehung verstärkt prüfen.
    * @key 10007517/p365s/abs2/satz1
    * @key 10007517/p365s/abs2/satz2
    * @key 10007517/p365s/abs2/satz3
    * @key 10007517/p365s/abs2/z1
    * @key 10007517/p365s/abs2/z2 -/
def versicherungPflichten (tag : Datum) (hoeheresRisiko : Bool) : Option (List Versicherungspflicht) :=
  seit fassung365r tag (
    [.beguenstigteAufPepPruefen] ++ (if hoeheresRisiko then [.fuehrungsebeneUnterrichten, .beziehungVerstaerktPruefen] else []))

/-- **§ 365s Abs 3:** Nach dem Ausscheiden aus dem Amt mindestens zwölf Monate; danach, bis kein exponiertenspezifisches Risiko mehr anzunehmen ist.
    * @key 10007517/p365s/abs3 -/
def nachDemAmtBeruecksichtigen (tag : Datum) (amtsende heute : Datum) (nochRisiko : Wertung) : Option Wertung :=
  seit fassung365r tag (if Datum.le heute (Datum.plusMonate amtsende 12) then .ja else nochRisiko)

/-- **§ 365s Abs 5:** Verstärkte Sorgfalt in den Fällen der Art 18a bis 24 der Richtlinie und bei festgelegten oder ermittelten erhöhten Risiken; Faktoren der Anlage 8.
    * @key 10007517/p365s/abs5/satz1
    * @key 10007517/p365s/abs5/satz2 -/
def verstaerktePflicht (tag : Datum) (fallDerRichtlinie erhoehtesRisikoFestgelegtOderErmittelt : Wertung) : Option Wertung :=
  seit fassung365r tag (Wertung.oder fallDerRichtlinie erhoehtesRisikoFestgelegtOderErmittelt)

/-- **§ 365s Abs 5 Satz 3:** Die Unterlagen sind zur jederzeitigen Einsichtnahme durch die Behörde aufzubewahren.
    * @key 10007517/p365s/abs5/satz3 -/
def unterlagenErhoehtRisiko (tag : Datum) (verstaerktePflichtBesteht : Bool) : Option (Aussage Bool) :=
  seit fassung365r tag (if verstaerktePflichtBesteht then .gilt true else .nichtGeregelt)

/-- **§ 365s Abs 7:** Komplexe, ungewöhnlich große oder ungewöhnliche Transaktionsmuster ohne offensichtlichen Zweck sind zu untersuchen, „soweit dies im angemessenen Rahmen möglich ist“; dann die Überwachung verstärken.
    * @key 10007517/p365s/abs7/satz1
    * @key 10007517/p365s/abs7/satz2 -/
def zuUntersuchen (tag : Datum) (komplex ungewoehnlichGross ungewoehnlichesMusterOhneZweck imAngemessenenRahmenMoeglich : Wertung) : Option Wertung :=
  seit fassung365r tag (Wertung.und (Wertung.oder komplex (Wertung.oder ungewoehnlichGross ungewoehnlichesMusterOhneZweck)) imAngemessenenRahmenMoeglich)

/-- Die sechs Maßnahmen bei Drittländern mit hohem Risiko. -/
inductive Hochrisiko where
  | z1ZusatzinfoKunde | z2ZusatzinfoArt | z3Herkunft | z4Gruende | z5Zustimmung | z6Ueberwachung
  deriving DecidableEq, Repr

/-- **§ 365s Abs 8:** Alle sechs.
    * @key 10007517/p365s/abs8/satz1
    * @key 10007517/p365s/abs8/z1
    * @key 10007517/p365s/abs8/z2
    * @key 10007517/p365s/abs8/z3
    * @key 10007517/p365s/abs8/z4
    * @key 10007517/p365s/abs8/z5
    * @key 10007517/p365s/abs8/z6 -/
def hochrisikoMassnahmen (tag : Datum) (drittlandHohesRisikoBeteiligt : Bool) : Option (List Hochrisiko) :=
  seit fassung365r tag (if drittlandHohesRisikoBeteiligt then [.z1ZusatzinfoKunde, .z2ZusatzinfoArt, .z3Herkunft, .z4Gruende, .z5Zustimmung, .z6Ueberwachung] else [])

/-! ## § 365s1: Dritte -/

/-- Wofür zurückgegriffen werden soll. -/
inductive Rueckgriffpflicht where
  /-- Die Sorgfaltspflichten des § 365p Abs 1. -/
  | allgemeinP365p
  /-- Die verstärkten Sorgfaltspflichten des § 365s. -/
  | verstaerktP365s
  /-- Der Meldekanal des § 365t Abs 2. -/
  | meldekanalP365t
  deriving DecidableEq, Repr

/-- Wo und wer der Dritte ist. -/
inductive Dritter where
  /-- Inländisches Kredit- oder Finanzinstitut (nicht nur Wechselstube), freie Berufe nach der Richtlinie oder Versicherungsvermittler. -/
  | inlandsInstitutOderBerufOderVermittler
  /-- In anderem Mitgliedstaat oder Drittland: entsprechend beaufsichtigt, mit gleichwertigen Sorgfalts- und Aufbewahrungspflichten. -/
  | auslaendisch (pflichtenEntsprechend beaufsichtigt : Bool)
  /-- In einem Drittland mit hohem Risiko niedergelassen. -/
  | hochrisikoland (zweigstelleOderTochterEinesEuOderInlandsDritten gruppenstrategienEingehalten : Bool)
  | nurWechselstube
  /-- Ein Dritter derselben Gruppe mit Gruppenprogramm (§ 14 FM-GwG). -/
  | gruppenangehoerig (selbeGruppe regelnImEinklang aufsichtAufGruppenebene : Bool)
  /-- Auslagerung oder Vertretung, bei der der Dienstleister als Teil des Verpflichteten gilt (§ 15 FM-GwG). -/
  | auslagerungOderVertretung
  deriving DecidableEq, Repr

/-- **§ 365s1 Abs 1, 3 bis 5:** Darf auf den Dritten zurückgegriffen werden? Nur für die Pflichten des § 365p (VwGH Ra 2023/04/0269), nicht bei Zweifeln an der gleichwertigen Erfüllung; Drittländer mit hohem
    Risiko sind ausgeschlossen, außer Zweigstellen und Töchter von Dritten mit Sitz im Inland oder EU, die die Gruppenstrategien uneingeschränkt einhalten. §§ 14 und 15 FM-GwG gelten sinngemäß: Das
    Gruppenprogramm genügt nur mit allen drei Voraussetzungen (sonst sagt § 14 nichts), und bei Auslagerung oder Vertretung als Teil des Verpflichteten gelten die Regeln über Dritte nicht.
    * @key 10007517/p365s1/abs1/satz1
    * @key 10007517/p365s1/abs3
    * @key 10007517/p365s1/abs4/satz1
    * @key 10007517/p365s1/abs4/z1
    * @key 10007517/p365s1/abs4/z2
    * @key 10007517/p365s1/abs4/s1/satz1
    * @key 10007517/p365s1/abs4/s1/satz2
    * @key 10007517/p365s1/abs5 -/
def rueckgriff (tag : Datum) (pflicht : Rueckgriffpflicht) (zweifelAnGleichwertigkeit : Bool) (d : Dritter) : Option (Aussage Bool) :=
  seit fassung365o tag (
    let erlaubt : Bool := pflicht == .allgemeinP365p && !zweifelAnGleichwertigkeit
    match d with
    | .auslagerungOderVertretung => .nichtGeregelt
    | .gruppenangehoerig g r a => if g && r && a then .gilt erlaubt else .nichtGeregelt
    | .inlandsInstitutOderBerufOderVermittler => .gilt erlaubt
    | .auslaendisch p b => .gilt (erlaubt && p && b)
    | .hochrisikoland z g => .gilt (erlaubt && z && g)
    | .nurWechselstube => .gilt false)

/-- **§ 365s1 Abs 1 Satz 2 und Abs 2:** Die Verantwortung bleibt beim Gewerbetreibenden; Informationen sind unverzüglich einzuholen und Kopien sicherzustellen.
    * @key 10007517/p365s1/abs1/satz2
    * @key 10007517/p365s1/abs2/satz1
    * @key 10007517/p365s1/abs2/satz2 -/
def verantwortungBleibt (tag : Datum) (rueckgegriffen : Bool) : Option (Aussage Bool) :=
  seit fassung365o tag (if rueckgegriffen then .gilt true else .nichtGeregelt)

/-! ## Sätze -/

/-- **§ 365o:** Grenzen 10 000 und 15 000 Euro, Verdacht ohne Schwelle; nicht verpflichtet und offen sind eigene Ergebnisse. -/
theorem gewerbe_verdacht_ohne_schwelle :
    let t := fassung365o
    anlaesse t .ja (.gelegentlich 1499999) false false = some (.anlaesse []) ∧ anlaesse t .ja (.gelegentlich 1500000) false false = some (.anlaesse [.z2Gelegentlich]) ∧
    anlaesse t .ja (.handelBar 999999) false false = some (.anlaesse []) ∧ anlaesse t .ja (.handelBar 1000000) false false = some (.anlaesse [.z3Handel]) ∧
    anlaesse t .ja (.handelBar 1500000) false false = some (.anlaesse [.z2Gelegentlich, .z3Handel]) ∧ anlaesse t .ja (.kunst 1000000) false false = some (.anlaesse [.z3Handel]) ∧
    anlaesse t .ja .keiner true false = some (.anlaesse [.z4Verdacht]) ∧ anlaesse t .ja (.gelegentlich 100) true true = some (.anlaesse [.z4Verdacht, .z5Zweifel]) ∧
    anlaesse t .ja .geschaeftsbeziehung false false = some (.anlaesse [.z1Geschaeftsbeziehung]) ∧
    anlaesse t .nein .keiner true true = some .nichtVerpflichtet ∧ anlaesse t .offen .keiner true false = some (.verpflichtungOffen [.z4Verdacht]) ∧
    anlaesse ⟨2020, 7, 21⟩ .ja .keiner true true = none := by decide

/-- **§ 365m1 Abs 2 Z 1 lit a mit § 365o:** Der Händler bei 12 000 Euro bar ist verpflichtet, bei reiner Überweisung nicht; ab 15 000 Euro bar greift immer schon die Bargrenze. -/
theorem haendler_nur_bei_bargeld :
    let t := fassung365r
    (AustrianLawLean.GewO.Geldwaesche365m.haendlerBar t .bargeld [1200000] .nein).bind (fun w => anlaesse t w (.handelBar 1200000) false false) = some (.anlaesse [.z3Handel]) ∧
    (AustrianLawLean.GewO.Geldwaesche365m.haendlerBar t .unbar [2000000] .nein).bind (fun w => anlaesse t w (.gelegentlich 2000000) false false) = some .nichtVerpflichtet ∧
    (AustrianLawLean.GewO.Geldwaesche365m.haendlerBar t .bargeld [1600000] .nein).bind (fun w => anlaesse t w (.handelBar 1600000) false false) = some (.anlaesse [.z2Gelegentlich, .z3Handel]) := by decide

/-- **§ 365q:** Beide Voraussetzungen der Ausnahme, und nur bei der Geschäftsbeziehung. -/
theorem identitaet_vor_beginn :
    let t := fassung365o
    zeitpunkt t true .ja .ja = some .waehrendDerBegruendung ∧ zeitpunkt t true .ja .nein = some .vorBeginnOderAusfuehrung ∧
    zeitpunkt t true .nein .ja = some .vorBeginnOderAusfuehrung ∧ zeitpunkt t true .offen .ja = some .offen ∧
    zeitpunkt t false .ja .ja = some .vorBeginnOderAusfuehrung ∧
    registerauszugEinholen t true true false false = some (.gilt true) ∧ registerauszugEinholen t true false true true = some (.gilt true) ∧
    registerauszugEinholen t true false true false = some (.gilt false) ∧ registerauszugEinholen t false true false false = some .nichtGeregelt ∧
    zeitpunkt ⟨2020, 7, 21⟩ true .ja .ja = none := by decide

/-- **§ 365p Abs 7:** Ohne Erfüllung keine Geschäfte und Verdachtsmeldung prüfen. -/
theorem kein_geschaeft_ohne_pruefung :
    let t := fassung365o
    ohnePruefung t false = some ([.keineBanktransaktion, .keineGeschaeftsbeziehungBegruenden, .keineTransaktion, .beziehungBeenden], true) ∧
    ohnePruefung t true = some ([], false) ∧
    bestandteile t false = some [.kundenidentitaet, .wirtschaftlicherEigentuemer, .zweckUndArt, .laufendeUeberwachung] ∧
    bestandteile t true = some [.kundenidentitaet, .wirtschaftlicherEigentuemer, .zweckUndArt, .laufendeUeberwachung, .berechtigungUndIdentitaetDesVertreters] ∧
    lichtbildausweis t ⟨true, true, true, false, false, true, true, true⟩ = some true ∧
    lichtbildausweis t ⟨true, true, true, false, true, true, false, true⟩ = some false ∧
    lichtbildausweis t ⟨true, false, true, true, true, true, false, false⟩ = some false ∧
    identitaetNatuerlich t (.ausweis ⟨true, true, true, true, true, true, false, false⟩) = some .zulaessig ∧
    identitaetNatuerlich t (.ausweis ⟨true, false, true, true, true, true, false, false⟩) = some .nichtZulaessig ∧
    identitaetNatuerlich t (.elektronisch true false .onlineIdentifikation) = some .zulaessig ∧
    identitaetNatuerlich t (.elektronisch false false .onlineIdentifikation) = some .nichtZulaessig ∧
    identitaetNatuerlich t (.elektronisch true true .onlineIdentifikation) = some .nichtZulaessig ∧
    (angabenJuristisch t).map List.length = some 5 ∧ registereinsichtAngemessen t true = some (.gilt true) ∧
    registereinsichtAngemessen t false = some .nichtGeregelt ∧ angemessenheitNachgewiesen t .ja .nein = some .nein ∧
    ohnePruefung ⟨2020, 7, 21⟩ false = none := by decide

/-- Begünstigte, Abtretung, anonyme Konten, Bestandskunden und vereinfachte Pflichten mit fünf Jahren. -/
theorem begruenstigte_und_vereinfacht :
    let t := fassung365o
    let r := fassung365r
    beguenstigtenpflichten t .namentlich = some [.nameFesthalten, .identitaetBeiAuszahlungPruefen] ∧
    beguenstigtenpflichten t .nachMerkmalenOderKategorie = some [.informationenEinholen, .identitaetBeiAuszahlungPruefen] ∧
    beiAbtretungFeststellen t true = some (.gilt true) ∧ beiAbtretungFeststellen t false = some .nichtGeregelt ∧
    anonymeFuehrung t true = some [.fuehrenVerboten, .sorgfaltspflichtenAnzuwenden] ∧ anonymeFuehrung t false = some [.fuehrenVerboten] ∧
    bestandskundenPruefen t [] = some .nichtGeregelt ∧ bestandskundenPruefen t [.umstaendeGeaendert] = some (.gilt true) ∧
    vereinfachtZulaessig r .ja .nein = some .nein ∧ vereinfachtZulaessig r .ja .ja = some .ja ∧ vereinfachtZulaessig t .ja .ja = none ∧
    trotzVereinfachung r .ja .nein = some .nein ∧ unterlagenBis r ⟨2026, 3, 1⟩ = some ⟨2031, 3, 1⟩ := by decide

/-- **§ 365s Abs 1 bis 3:** Zwölf Monate samt Jahrestag, danach nach dem Risiko. -/
theorem zwoelf_monate_nach_dem_amt :
    let r := fassung365r
    let e : Datum := ⟨2026, 3, 1⟩
    nachDemAmtBeruecksichtigen r e ⟨2027, 3, 1⟩ .nein = some .ja ∧ nachDemAmtBeruecksichtigen r e ⟨2027, 3, 2⟩ .nein = some .nein ∧
    nachDemAmtBeruecksichtigen r e ⟨2027, 3, 2⟩ .offen = some .offen ∧
    pepMassnahmen r .keiner = some [.feststellungssystem] ∧ (pepMassnahmen r .exponiertOderFamilieOderNahestehend).map List.length = some 4 ∧
    versicherungPflichten r false = some [.beguenstigteAufPepPruefen] ∧ (versicherungPflichten r true).map List.length = some 3 ∧
    verstaerktePflicht r .nein .ja = some .ja ∧ unterlagenErhoehtRisiko r true = some (.gilt true) ∧
    unterlagenErhoehtRisiko r false = some .nichtGeregelt ∧ zuUntersuchen r .nein .nein .ja .ja = some .ja ∧
    zuUntersuchen r .nein .nein .ja .nein = some .nein ∧ zuUntersuchen r .nein .nein .nein .ja = some .nein ∧
    pepMassnahmen ⟨2025, 10, 31⟩ .keiner = none := by decide

/-- **§ 365s Abs 8:** Alle sechs. -/
theorem hochrisikoland_alle_sechs :
    let r := fassung365r
    (hochrisikoMassnahmen r true).map List.length = some 6 ∧ hochrisikoMassnahmen r false = some [] ∧
    hochrisikoMassnahmen ⟨2025, 10, 31⟩ true = none := by decide

/-- **§ 365s1:** Rückgriff und Verantwortung. -/
theorem dritte_verantwortung_bleibt :
    let t := fassung365o
    let a := Rueckgriffpflicht.allgemeinP365p
    rueckgriff t a false .inlandsInstitutOderBerufOderVermittler = some (.gilt true) ∧ rueckgriff t a true .inlandsInstitutOderBerufOderVermittler = some (.gilt false) ∧
    rueckgriff t .verstaerktP365s false .inlandsInstitutOderBerufOderVermittler = some (.gilt false) ∧ rueckgriff t .meldekanalP365t false .inlandsInstitutOderBerufOderVermittler = some (.gilt false) ∧
    rueckgriff t a false (.auslaendisch true true) = some (.gilt true) ∧ rueckgriff t a false (.auslaendisch true false) = some (.gilt false) ∧
    rueckgriff t a false (.auslaendisch false true) = some (.gilt false) ∧ rueckgriff t a false (.hochrisikoland true true) = some (.gilt true) ∧
    rueckgriff t a false (.hochrisikoland true false) = some (.gilt false) ∧ rueckgriff t a false (.hochrisikoland false true) = some (.gilt false) ∧
    rueckgriff t a false .nurWechselstube = some (.gilt false) ∧ rueckgriff t a false .auslagerungOderVertretung = some .nichtGeregelt ∧
    rueckgriff t a false (.gruppenangehoerig true true true) = some (.gilt true) ∧ rueckgriff t a true (.gruppenangehoerig true true true) = some (.gilt false) ∧
    rueckgriff t a false (.gruppenangehoerig false true true) = some .nichtGeregelt ∧ rueckgriff t a false (.gruppenangehoerig true false true) = some .nichtGeregelt ∧
    rueckgriff t a false (.gruppenangehoerig true true false) = some .nichtGeregelt ∧
    verantwortungBleibt t true = some (.gilt true) ∧ verantwortungBleibt t false = some .nichtGeregelt ∧ rueckgriff ⟨2020, 7, 21⟩ a false .nurWechselstube = none := by decide

set_option maxRecDepth 20000 in
/-- Beginn der Fassungen: §§ 365o bis 365q und 365s1 ab 22. Juli 2020, §§ 365r und 365s ab 1. November 2025. -/
theorem beginn_365o_bis_365s1 :
    (anlaesse ⟨2020, 7, 22⟩ .ja .keiner false false).isSome = true ∧ (anlaesse ⟨2020, 7, 21⟩ .ja .keiner false false).isSome = false ∧
    (zeitpunkt ⟨2020, 7, 22⟩ true .ja .ja).isSome = true ∧ (zeitpunkt ⟨2020, 7, 21⟩ true .ja .ja).isSome = false ∧
    (trotzVereinfachung ⟨2025, 11, 1⟩ .ja .ja).isSome = true ∧ (trotzVereinfachung ⟨2025, 10, 31⟩ .ja .ja).isSome = false ∧
    (unterlagenBis ⟨2025, 11, 1⟩ ⟨2027, 1, 1⟩).isSome = true ∧ (unterlagenBis ⟨2025, 10, 31⟩ ⟨2027, 1, 1⟩).isSome = false ∧
    (versicherungPflichten ⟨2025, 11, 1⟩ true).isSome = true ∧ (versicherungPflichten ⟨2025, 10, 31⟩ true).isSome = false ∧
    (nachDemAmtBeruecksichtigen ⟨2025, 11, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ .ja).isSome = true ∧ (nachDemAmtBeruecksichtigen ⟨2025, 10, 31⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ .ja).isSome = false ∧
    (verstaerktePflicht ⟨2025, 11, 1⟩ .ja .ja).isSome = true ∧ (verstaerktePflicht ⟨2025, 10, 31⟩ .ja .ja).isSome = false ∧
    (unterlagenErhoehtRisiko ⟨2025, 11, 1⟩ true).isSome = true ∧ (unterlagenErhoehtRisiko ⟨2025, 10, 31⟩ true).isSome = false ∧
    (zuUntersuchen ⟨2025, 11, 1⟩ .ja .ja .ja .ja).isSome = true ∧ (zuUntersuchen ⟨2025, 10, 31⟩ .ja .ja .ja .ja).isSome = false := by decide +kernel

end AustrianLawLean.GewO.Sorgfalt365o
