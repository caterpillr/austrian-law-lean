import AustrianLawLean.WRG.Planungszyklus55c
import AustrianLawLean.WRG.BautenAmWasser38
import AustrianLawLean.Grundlagen.Fristende

/-!
# §§ 55j bis 55n WRG: Hochwasserkarten, Hochwasserpläne und Beteiligung

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 55j (`NOR40151491`), § 55k (`NOR40151492`), § 55l (`NOR40127586`), § 55m (`NOR40127559`), § 55n (`NOR40151493`).

Zitate:
* **§ 55j WRG:**
  * § 55j Abs 1: „Auf der Grundlage der vorläufigen Bewertung des Hochwasserrisikos gemäß § 55i sind für jede Flussgebietseinheit diejenigen Gebiete zu bestimmen, bei denen davon auszugehen ist, dass ein potenzielles signifikantes Hochwasserrisiko besteht oder für wahrscheinlich gehalten werden kann.“
  * § 55j Abs 2 Satz 1: „Ein potenzielles signifikantes Hochwasserrisiko liegt vor, wenn“
  * § 55j Abs 2 Z 1 Satz 1: „im betreffenden Gebiet“
  * § 55j Abs 2 Z 1 lit a: „Nutzungen für Siedlungs- und Wirtschaftszwecke und sonstige höherwertige Nutzungen,“
  * § 55j Abs 2 Z 1 lit b: „infrastrukturelle Einrichtungen von überregionaler, nationaler oder internationaler Bedeutung,“
  * § 55j Abs 2 Z 1 lit c: „Anlagen, die in Anhang I der Richtlinie 2010/75/EU genannte industrielle Tätigkeiten durchführen,“
  * § 55j Abs 2 Z 1 lit d: „Schutzgebiete gemäß § 59b Z 1, Z 3 und Z 5 oder“
  * § 55j Abs 2 Z 1 lit e: „Kulturerbegüter von nationaler oder internationaler Bedeutung“
  * § 55j Abs 2 Z 1 Schlussteil: „bestehen oder in Zukunft aufgrund konkreter Widmungen oder für die wasserwirtschaftliche Ordnung bedeutender konkreter Planungen anderer Planungsträger (§ 55a Abs. 2) entstehen könnten und“
  * § 55j Abs 2 Z 2 Satz 1: „in diesem Gebiet aufgrund“
  * § 55j Abs 2 Z 2 lit a: „der Häufigkeit oder der Intensität der Gefährdung durch Hochwasser und“
  * § 55j Abs 2 Z 2 lit b: „der besonderen Siedlungs- oder Nutzungsdichte oder der besonderen Bedeutung der Nutzung“
  * § 55j Abs 2 Z 2 Schlussteil: „signifikante nachteilige Auswirkungen auf die menschliche Gesundheit, die Umwelt, das Kulturerbe und wirtschaftliche Tätigkeiten zu erwarten sind.“
  * § 55j Abs 3: „Bei der Bestimmung der Gebiete mit potenziellem signifikantem Hochwasserrisiko ist das in § 55i Abs. 3 festgelegte Verfahren anzuwenden, wobei eine Koordination gegenüber dem Ausland im Sinne des § 55c Abs. 3 sicherzustellen ist.“
* **§ 55k WRG:**
  * § 55k Abs 1 Satz 1: „Für die nach § 55j bestimmten Gebiete mit potenziellem signifikantem Hochwasserrisiko sind auf der Ebene der Flussgebietseinheiten Hochwassergefahrenkarten und Hochwasserrisikokarten in dem Maßstab, der hierfür am besten geeignet ist, bis zum 22. Dezember 2013 zu erstellen.“
  * § 55k Abs 1 Satz 2: „Zusätzlich können auch außerhalb dieser Gebiete in dem Maßstab, der hierfür am besten geeignet ist, Hochwassergefahrenkarten erstellt werden, die als Grundlage für nachfolgende Bewertungen von Hochwasserrückhaltegebieten hinsichtlich ihrer Wirksamkeit für nicht-bauliche Maßnahmen in den Hochwasserrisikomanagementplänen dienen oder eine hinweisende Funktion auf potenzielle Hochwasserabflussgebiete haben.“
  * § 55k Abs 2 Satz 1: „Die Hochwassergefahrenkarten haben jene Gebiete zu erfassen, die nach folgenden Szenarien unter Berücksichtigung der für die Charakteristik des jeweiligen Einzugsgebietes typischen Feststoffprozesse wie Geschiebe- und Wildholzführung sowie der gewässermorphologischen Prozesse überflutet werden könnten:“
  * § 55k Abs 2 Z 1: „Hochwasser niedriger Wahrscheinlichkeit mit einem voraussichtlichen Wiederkehrintervall von 300 Jahren oder Szenarien für Extremereignisse;“
  * § 55k Abs 2 Z 2: „Hochwasser mittlerer Wahrscheinlichkeit mit einem voraussichtlichen Wiederkehrintervall von zumindest 100 Jahren;“
  * § 55k Abs 2 Z 3: „Hochwasser hoher Wahrscheinlichkeit mit einem voraussichtlichen Wiederkehrintervall von 30 Jahren.“
  * § 55k Abs 3 Satz 1: „Die Hochwassergefahrenkarten haben jeweils für die Gebiete nach Abs. 2 Angaben zu enthalten“
  * § 55k Abs 3 Z 1: „zum Ausmaß der Überflutung;“
  * § 55k Abs 3 Z 2: „zur Wassertiefe bzw. gegebenenfalls zum Wasserstand;“
  * § 55k Abs 3 Z 3: „gegebenenfalls zur Fließgeschwindigkeit oder zum relevanten Wasserabfluss.“
  * § 55k Abs 4 Satz 1: „In den Hochwasserrisikokarten sind potenzielle hochwasserbedingte nachteilige Auswirkungen nach den in Abs. 2 beschriebenen Szenarien zu verzeichnen.“
  * § 55k Abs 4 Satz 2: „Diese sind anzugeben als“
  * § 55k Abs 4 Z 1: „ungefähre Anzahl der potenziell betroffenen Einwohner;“
  * § 55k Abs 4 Z 2: „Art der wirtschaftlichen Tätigkeiten in dem potenziell betroffenen Gebiet;“
  * § 55k Abs 4 Z 3: „Anlagen, die in Anhang I der Richtlinie 2010/75/EU genannte industrielle Tätigkeiten durchführen, und potenziell betroffene Schutzgebiete gemäß § 59b Z 1, 3 und 5;“
  * § 55k Abs 4 Z 4: „Gebiete, in denen Hochwasser mit hohem Feststoffgehalt oder murartige Hochwasserereignisse auftreten können;“
  * § 55k Abs 4 Z 5: „Informationen über andere als in Z 3 genannte bedeutende Verschmutzungsquellen.“
  * § 55k Abs 5 Satz 1: „Bei der Erstellung der Hochwassergefahrenkarten und Hochwasserrisikokarten ist das in § 55h Abs. 1 festgelegte Verfahren sinngemäß mit der Maßgabe anzuwenden, dass der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft spätestens zwölf Monate vor Ablauf der Frist zur Erfüllung der Berichtspflichten gegenüber der Europäischen Kommission (§ 55o Abs. 5 Z 2) dem Landeshauptmann Kartenentwürfe zur Verfügung zu stellen hat.“
  * § 55k Abs 5 Satz 2: „Der Landeshauptmann hat den ihm übermittelten Entwurf anhand der ihm zur Verfügung stehenden Umweltdaten auf seine Plausibilität zu prüfen und erforderlichenfalls unter Anschluss der entsprechenden Unterlagen und Daten zu ergänzen und dem Bundesminister für Land- und Forstwirtschaft Umwelt und Wasserwirtschaft binnen sechs Monaten ab Übermittlung zurückzustellen.“
  * § 55k Abs 5 Satz 3: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat im Laufe der Erstellung der Hochwassergefahrenkarten und Hochwasserrisikokarten für jene Gebiete mit potenziellem signifikantem Risiko, die mit anderen Mitgliedstaaten geteilt werden, mit den zuständigen Behörden dieser Mitgliedstaaten Informationen auszutauschen.“
  * § 55k Abs 6: „Die Hochwassergefahrenkarten und Hochwasserrisikokarten sind bis zum 22. Dezember 2019 und danach alle sechs Jahre unter besonderer Berücksichtigung der voraussichtlichen Auswirkungen des Klimawandels auf das Auftreten von Hochwasser zu überprüfen und erforderlichenfalls zu aktualisieren.“
  * § 55k Abs 7: „Die Erstellung und die periodischen Überarbeitungen der Hochwassergefahrenkarten und Hochwasserrisikokarten sind mit den Überprüfungen der Ist-Bestandsanalyse (§ 55d) abzustimmen und können in diese einbezogen werden.“
* **§ 55l WRG:**
  * § 55l Abs 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat mit Verordnung auf der Grundlage der gemäß § 55k erstellten Hochwassergefahrenkarten und Hochwasserrisikokarten auf der Ebene der Flussgebietseinheiten für die Gebiete mit potenziellem signifikantem Hochwasserrisiko (§ 55j) bis zum 22. Dezember 2015 koordinierte Hochwasserrisikomanagementpläne zu erstellen und zu veröffentlichen.“
  * § 55l Abs 2 Satz 1: „Dabei sind für die Gebiete mit potenziellem signifikantem Hochwasserrisiko angemessene Ziele für das Hochwasserrisikomanagement festzulegen, wobei der Schwerpunkt“
  * § 55l Abs 2 Z 1: „auf der Verringerung potenzieller hochwasserbedingter nachteiliger Folgen für die menschliche Gesundheit, die Umwelt, das Kulturerbe und wirtschaftliche Tätigkeiten und“
  * § 55l Abs 2 Z 2: „sofern angebracht, auf nichtbaulichen Maßnahmen der Hochwasservorsorge, insbesondere der Sicherung von Hochwasserabflussgebieten und für den Hochwasserrückhalt geeigneten Gebieten, und“
  * § 55l Abs 2 Z 3: „auf einer Verminderung der Hochwasserwahrscheinlichkeit“
  * § 55l Abs 2 Schlussteil: „zu liegen hat.“
  * § 55l Abs 3 Satz 1: „Zur Erreichung der gemäß Abs. 2 festgelegten Ziele haben die Hochwasserrisikomanagementpläne Maßnahmen zu enthalten.“
  * § 55l Abs 3 Satz 2: „Maßnahmen, die aufgrund ihres Umfangs und ihrer Wirkung das Hochwasserrisiko in anderen Staaten im selben Einzugsgebiet oder Teileinzugsgebiet erheblich erhöhen, dürfen nur dann vorgesehen werden, wenn sie mit dem betroffenen Staat koordiniert wurden und im Rahmen des Abs. 6 zwischen den betroffenen Staaten eine einvernehmliche Lösung gefunden wurde.“
  * § 55l Abs 4 Satz 1: „Die Hochwasserrisikomanagementpläne haben alle Aspekte des Hochwasserrisikomanagements zu erfassen, wobei der Schwerpunkt auf Vermeidung, Schutz und Vorsorge, einschließlich Hochwasser-vorhersagen und Frühwarnsystemen, liegt und die besonderen Merkmale des betreffenden Einzugsgebietes bzw. Teileinzugsgebietes berücksichtigt werden.“
  * § 55l Abs 4 Satz 2: „Die Unterstützung nachhaltiger Flächennutzungsmethoden, die Verbesserung des Wasserrückhalts und kontrollierte Überflutungen bestimmter Gebiete im Falle eines Hochwasserereignisses können ebenfalls in die Hochwasserrisikomanagementpläne einbezogen werden.“
  * § 55l Abs 4 Satz 3: „Sie haben die in Teil II des Anhangs B beschriebenen Bestandteile zu umfassen und relevante Aspekte zu berücksichtigen, wie etwa Kosten und Nutzen, Ausdehnung der Überschwemmung und Hochwasserabflusswege und Gebiete mit dem Potenzial zum Rückhalt von Hochwasser, wie zB natürliche Überschwemmungsgebiete, die umweltbezogenen Ziele der §§ 30a, 30c und 30d, Bodennutzung und Wasserwirtschaft, Raumordnung, Flächennutzung, Naturschutz, Schifffahrt und Hafeninfrastruktur.“
  * § 55l Abs 5 Satz 1: „Bei der Erstellung der Hochwasserrisikomanagementpläne ist das in § 55h Abs. 1 festgelegte Verfahren sinngemäß mit der Maßgabe anzuwenden, dass der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft dem Landeshauptmann spätestens zwei Jahre vor Ablauf der Frist zur Erfüllung der Berichtspflichten gegenüber der Europäischen Kommission (§ 55o Abs. 5 Z 3) einen Entwurf zu übermitteln hat.“
  * § 55l Abs 5 Satz 2: „Der Landeshauptmann hat den ihm übermittelten Entwurf anhand der ihm zur Verfügung stehenden Umweltdaten auf seine Plausibilität zu prüfen und erforderlichenfalls unter Anschluss der entsprechenden Unterlagen und Daten zu ergänzen und dem Bundesminister für Land- und Forstwirtschaft Umwelt und Wasserwirtschaft binnen sechs Monaten ab Übermittlung zurückzustellen.“
  * § 55l Abs 5 Satz 3: „Entsprechend diesem Verfahren ist bis zum 22. Dezember 2014 ein Entwurf zu erstellen, der der Beteiligung der Öffentlichkeit (§ 55m Abs. 1b) zu unterziehen ist.“
  * § 55l Abs 6 Satz 1: „In internationalen Flusseinzugsgebieten hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft eine Koordinierung mit dem Ausland im Wege der bi- oder multilateralen Gewässerkommissionen sicherzustellen mit dem Ziel, einen einzigen internationalen Hochwasserrisikomanagementplan oder mehrere auf der Ebene des internationalen Flusseinzugsgebietes koordinierte Hochwasserrisikomanagementpläne zu erstellen.“
  * § 55l Abs 6 Satz 2: „Gelingt dies nicht, so hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft auf eine möglichst weitgehende Koordinierung des die inländischen Teile des internationalen Flusseinzugsgebiets erfassenden Hochwasserrisikomanagementplans auf der Ebene des internationalen Flusseinzugsgebiets hinzuwirken.“
  * § 55l Abs 6 Satz 3: „Sofern dies in einem gemeinsamen Teileinzugsgebiet von beiden Staaten für angemessen erachtet wird, können die koordinierten Hochwasserrisikomanagementpläne durch detailliertere und auf der Ebene der internationalen Teileinzugsgebiete abgestimmte Hochwasserrisikomanagementpläne ergänzt werden.“
  * § 55l Abs 7: „Die Hochwasserrisikomanagementpläne, einschließlich der in Teil II des Anhangs B beschriebenen Bestandteile, sind bis zum 22. Dezember 2021 und danach alle sechs Jahre unter besonderer Berücksichtigung der voraussichtlichen Auswirkungen des Klimawandels auf das Auftreten von Hochwasser zu überprüfen und erforderlichenfalls zu aktualisieren.“
  * § 55l Abs 8: „Die Erstellung und die periodischen Überarbeitungen der Hochwasserrisikomanagementpläne sind mit den in § 55c Abs. 5 vorgesehenen Überprüfungen der Nationalen Gewässerbewirtschaftungspläne für die Einzugsgebiete zu koordinieren und können in diese einbezogen werden.“
* **§ 55m WRG:**
  * § 55m Abs 1 Satz 1: „Zum Zweck der aktiven Beteiligung aller interessierter Stellen, insbesondere bei der Aufstellung, Überprüfung und Aktualisierung der Nationalen Gewässerbewirtschaftungspläne für die jeweiligen Flusseinzugsgebiete beziehungsweise Planungsräume, sind die in Abs. 4 Z 1 bis 3 angeführten Unterlagen spätestens zu den in diesen Ziffern angeführten Terminen einerseits den bekannten berührten Stellen, das sind insbesondere die in § 108 genannten betroffenen Amtsstellen, zur Stellungnahme zu übermitteln und andererseits im Wasserinformationssystem Austria sowie beim Landeshauptmann jenes Landes, das hiervon berührt wird, zur öffentlichen Einsicht und Stellungnahme aufzulegen beziehungsweise im Internet zur Verfügung zu stellen.“
  * § 55m Abs 1 Satz 2: „Die Tatsache der Auflage ist im Amtsblatt zur Wiener Zeitung oder im Anzeigenteil einer allgemein verbreiteten Tageszeitung, in amtlichen Publikationen sowie im Internet mit dem Hinweis auf die schriftliche Stellungnahmemöglichkeit für jedermann unter Angabe der jeweiligen Fristen zu veröffentlichen.“
  * § 55m Abs 1 Satz 3: „Eingegangene Stellungnahmen werden im Internet veröffentlicht.“
  * § 55m Abs 1a: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat die vorläufige Bewertung des Hochwasserrisikos, die Hochwassergefahrenkarten, die Hochwasserrisikokarten und die Hochwasserrisikomanagementpläne im Wasserinformationssystem Austria (§ 59) zu veröffentlichen.“
  * § 55m Abs 1b: „Die aktive Einbeziehung aller interessierten Stellen bei der Erstellung, Überprüfung und Aktualisierung der Hochwasserrisikomanagementpläne hat in sinngemäßer Anwendung der Abs. 1 bis 7 zu erfolgen und ist mit der Vorgangsweise für Nationale Gewässerbewirtschaftungspläne zu koordinieren.“
  * § 55m Abs 2 Satz 1: „Die Möglichkeit zur Stellungnahme besteht innerhalb einer Frist von sechs Monaten ab Veröffentlichung und hat in schriftlicher Form zu erfolgen.“
  * § 55m Abs 2 Satz 2: „Stellungnahmen, Ergebnisse von grenzüberschreitenden Konsultationen (Abs. 6) sowie die Planungsgrundlagen einschließlich des Umweltberichtes sind bei der Ausarbeitung und vor der Erlassung des Planes zu berücksichtigen.“
  * § 55m Abs 3: „Auf Antrag ist auch Zugang zu jenen Hintergrunddokumenten und Hintergrundinformationen zu gewähren, die als Grundlage für die Erstellung des Nationalen Gewässerbewirtschaftungsplanentwurfes herangezogen wurden.“
  * § 55m Abs 4 Satz 1: „Entsprechend Abs. 1 sind folgende Unterlagen zu veröffentlichen:“
  * § 55m Abs 4 Z 1: „Zeitplan und Arbeitsprogramm für die Aufstellung des Nationalen Gewässerbewirtschaftungsplanes (§ 55c) spätestens drei Jahre vor Beginn des Zeitraumes (22. Dezember 2004 für den ersten Plan), auf den sich der Nationale Gewässerbewirtschaftungsplan (§ 55c) bezieht, einschließlich einer Erklärung über die zu treffenden Anhörungsmaßnahmen;“
  * § 55m Abs 4 Z 2: „ein vorläufiger Überblick über die für die Flussgebietseinheit (Planungsraum) festgestellten wichtigen Wasserbewirtschaftungsfragen, spätestens zwei Jahre vor Beginn des Zeitraumes (22. Dezember 2006 für den ersten Plan), auf den sich der jeweilige Nationale Gewässerbewirtschaftungsplan (§ 55c) bezieht;“
  * § 55m Abs 4 Z 3: „Entwürfe des Nationalen Gewässerbewirtschaftungsplanes (§ 55c) für die Flussgebietseinheit beziehungsweise den Planungsraum, spätestens ein Jahr vor Beginn des Zeitraumes (22. Dezember 2008 für den ersten Plan), auf den sich der jeweilige Nationale Gewässerbewirtschaftungsplan (§ 55c) bezieht.“
  * § 55m Abs 5 Satz 1: „Den Entwürfen des Nationalen Gewässerbewirtschaftungsplanes (§ 55c) ist, soweit der Plan diese Informationen nicht ohnedies enthält, ein Umweltbericht sowie eine Darstellung der Durchführung grenzüberschreitender Konsultationen (Abs. 6) anzuschließen.“
  * § 55m Abs 5 Satz 2: „Der Umweltbericht hat die voraussichtlichen erheblichen Auswirkungen, die die Durchführung des Planes auf die Umwelt hat, sowie vernünftige Alternativen, die die Ziele und den geografischen Anwendungsbereich des Planes berücksichtigen, darzustellen und zu bewerten.“
  * § 55m Abs 5 Satz 3: „Er hat unter Berücksichtigung des Detaillierungsgrades, der Stellung im Entscheidungsprozess und unter Heranziehung aller verfügbaren relevanten Informationen über Umweltauswirkungen insbesondere folgende Informationen zu enthalten:“
  * § 55m Abs 5 Z 1: „Kurzdarstellung des Inhaltes und der wichtigsten Ziele sowie der Beziehung zu anderen relevanten Plänen und Programmen;“
  * § 55m Abs 5 Z 2: „relevante Aspekte des IST-Zustandes und dessen voraussichtliche Entwicklung bei Nichtdurchführung des Planes;“
  * § 55m Abs 5 Z 3: „die Umweltmerkmale der Gebiete, die voraussichtlich erheblich beeinflusst werden;“
  * § 55m Abs 5 Z 4: „alle derzeit für den Plan relevanten Umweltprobleme, insbesondere ausgewiesene Schutzgebiete gemäß § 59b;“
  * § 55m Abs 5 Z 5: „internationale und nationale Umwelt(schutz)ziele, die für den Plan von Bedeutung sind sowie deren Berücksichtigung bei der Planausarbeitung;“
  * § 55m Abs 5 Z 6: „voraussichtliche erhebliche Umweltauswirkungen, einschließlich Auswirkungen auf die in § 105 genannten Aspekte und deren Wechselbeziehung;“
  * § 55m Abs 5 Z 7: „geplante Maßnahmen, um gegebenenfalls mit der Planung verbundene erhebliche negative Umweltauswirkungen zu verhindern, zu minimieren oder soweit wie möglich auszugleichen;“
  * § 55m Abs 5 Z 8: „eine Kurzdarstellung der Alternativenprüfung, insbesondere der Gründe für die Wahl der geprüften Alternativen, eine Darstellung des Verfahrens sowie gegebenenfalls damit verbundener Schwierigkeiten bei der Informationszusammenstellung;“
  * § 55m Abs 5 Z 9: „eine Beschreibung geplanter Überwachungsmaßnahmen für die Programme;“
  * § 55m Abs 5 Z 10: „eine nichttechnische Zusammenfassung der in den Ziffern 1 bis 9 beschriebenen Informationen.“
  * § 55m Abs 6 Satz 1: „Entsprechend § 55c Abs. 3 sind Entwürfe für Nationale Gewässerbewirtschaftungspläne (§ 55c), soweit sie voraussichtlich erhebliche Auswirkungen auf die Umwelt eines anderen Mitgliedstaates haben können, mit diesem Staat zu koordinieren (Abs. 4 Z 3).“
  * § 55m Abs 6 Satz 2: „Hierfür ist eine Kopie des relevanten Planentwurfes einschließlich des entsprechenden Umweltberichtes vor seiner endgültigen Erlassung dem voraussichtlich erheblich betroffenen Mitgliedstaat zu übermitteln.“
  * § 55m Abs 6 Satz 3: „Eine Übermittlung hat auch auf Ersuchen eines voraussichtlich erheblich betroffenen Mitgliedstaates zu erfolgen.“
  * § 55m Abs 6 Satz 4: „Nach Erhalt der Unterlagen teilt der voraussichtlich erheblich betroffene Mitgliedstaat mit, ob er vor der endgültigen Erlassung des Planes (weitergehende) Konsultationen über die mit der Durchführung des Planes verbundenen voraussichtlich grenzüberschreitenden Auswirkungen und deren Hintanhaltung aufnehmen möchte.“
  * § 55m Abs 7 Satz 1: „Derartige Konsultationen sind grundsätzlich im Wege bestehender Gewässerschutzkommissionen durchzuführen.“
  * § 55m Abs 7 Satz 2: „Dabei sind Einzelheiten, insbesondere die Einbeziehung betroffener Behörden, eine angemessene Stellungnahmemöglichkeit der vom Plan voraussichtlich betroffenen Öffentlichkeit sowie angemessene Fristen für die Dauer des Konsultationsverfahrens zu vereinbaren.“
  * § 55m Abs 7 Satz 3: „Werden im Rahmen der Planerstellung in einem Staat gemäß Abs. 6 letzter Satz von diesem Staat Unterlagen über Umweltauswirkungen in Österreich übermittelt, so sind diese nach den Bestimmungen über die Auflagefrist dieses Staates entsprechend Abs. 1 zur Stellungnahme aufzulegen.“
  * § 55m Abs 7 Satz 4: „Eingelangte Stellungnahmen und auf Ersuchen des anderen Staates auch Informationen über die möglicherweise betroffene Umwelt sind dem Plan erstellenden Staat zu übermitteln.“
  * § 55m Abs 8: „Die Verpflichtungen der Absätze 6 und 7 gelten gegenüber allen Mitgliedstaaten der Europäischen Union sowie jenen Staaten, die eine Verpflichtung zur Umsetzung der Richtlinien 2001/42/EG sowie 2000/60/EG eingegangen sind und diese erfüllt haben.“
* **§ 55n WRG:**
  * § 55n Abs 1 Satz 1: „Abgesehen von Nationalen Gewässerbewirtschaftungsplänen ist bei der Erstellung und Ausarbeitung von wasserwirtschaftlichen Plänen – insbesondere solchen, durch die der Rahmen für künftige Genehmigungen von Vorhaben, die einer Umweltverträglichkeitsprüfung unterliegen, gesetzt wird oder bei denen angesichts ihrer voraussichtlichen Auswirkungen eine Prüfung in Umsetzung der Artikel 6 und 7 der Richtlinie (EWG) Nr. 92/43, ABl. Nr. L 206/7, für erforderlich erachtet wird – die voraussichtlich erhebliche Umweltauswirkungen haben (Abs. 4) ein Umweltbericht entsprechend den Vorgaben des § 55m Abs. 5 auszuarbeiten.“
  * § 55n Abs 1 Satz 2: „Dabei sind hinsichtlich Festlegung des Umfanges und Detaillierungsgrades des Berichtes die gemäß § 108 genannten betroffenen Amtsstellen zu hören.“
  * § 55n Abs 2: „Derartige Planentwürfe einschließlich des Umweltberichtes sind insbesondere den in § 108 genannten betroffenen Amtsstellen sowie der Öffentlichkeit zugänglich zu machen.“
  * § 55n Abs 3 Satz 1: „Das Öffentlichkeitsbeteiligungsverfahren ist über mindestens sechs Wochen entsprechend dem in § 55m vorgesehenen Verfahren (ausgenommen Abs. 4 Z 1 und 2) durchzuführen.“
  * § 55n Abs 3 Satz 2: „Pläne sind zu veröffentlichen und im Fall von grenzüberschreitenden Konsultationen den jeweiligen betroffenen Staaten zugänglich zu machen.“
  * § 55n Abs 3 Satz 3: „Dabei sind eine nichttechnische Zusammenfassung der in den Plan einbezogenen Umwelterwägungen sowie eine Zusammenfassung hinsichtlich der Berücksichtigung der gemäß § 55m Abs. 2 abgegebenen Stellungnahmen, der Ergebnisse grenzüberschreitender Konsultationen, wesentlicher Planungsgrundlagen einschließlich des Umweltberichtes sowie die Planauswahlgründe anzuschließen.“
  * § 55n Abs 4 Satz 1: „Neue wasserwirtschaftliche Planungen gemäß § 55g sind bereits im Rahmen der Erstellung des Nationalen Gewässerbewirtschaftungsplanes dahingehend zu prüfen, ob sie voraussichtlich erhebliche Umweltauswirkungen haben.“
  * § 55n Abs 4 Satz 2: „Dabei sind folgende Kriterien zu berücksichtigen:“
  * § 55n Abs 4 Z 1: „das Ausmaß, in dem der Plan oder das Programm für Projekte und andere Tätigkeiten in Bezug auf Standort, Art, Größe und Betriebsbedingungen oder durch die Inanspruchnahme von Ressourcen einen Rahmen setzt;“
  * § 55n Abs 4 Z 2: „der kumulative Charakter der Auswirkungen;“
  * § 55n Abs 4 Z 3: „der grenzüberschreitende Charakter der Auswirkungen;“
  * § 55n Abs 4 Z 4: „die Risken für die menschliche Gesundheit oder die Umwelt;“
  * § 55n Abs 4 Z 5: „der Umfang und die räumliche Ausdehnung der Auswirkungen (geographisches Gebiet und Anzahl der voraussichtlich betroffenen Personen) sowie deren Wahrscheinlichkeit, Dauer, Häufigkeit und Umkehrbarkeit;“
  * § 55n Abs 4 Z 6 Satz 1: „die Bedeutung und die Sensibilität des voraussichtlich betroffenen Gebietes auf Grund folgender Faktoren:“
  * § 55n Abs 4 Z 6 lit a: „besondere natürliche Merkmale oder kulturelles Erbe,“
  * § 55n Abs 4 Z 6 lit b: „Überschreitung der Umweltziele oder der Grenzwerte,“
  * § 55n Abs 4 Z 6 lit c: „intensive Bodennutzung;“
  * § 55n Abs 4 Z 7: „die Auswirkung auf Gebiete oder Landschaften, deren Status als national, gemeinschaftlich oder international geschützt anerkannt ist;“
  * § 55n Abs 4 Z 8: „Bedeutung des Plans für die Einbeziehung der Umwelterwägungen, insbesondere im Hinblick auf die Förderung der nachhaltigen Entwicklung.“
  * § 55n Abs 4 Schlussteil: „Eine Zusammenfassung der Schlussfolgerung der Kriterienprüfung, einschließlich der Gründe für die Entscheidung keine Umweltprüfung gemäß Abs. 1 durchzuführen, sind dem Nationalen Gewässerbewirtschaftungsplan (§ 55c) anzuschließen.“
  * § 55n Abs 5: „Bis zur Erstellung des ersten Nationalen Gewässerbewirtschaftungsplanes ist die Prüfung entsprechend den Anforderungen des Abs. 4 durch die Planungsbehörde sinngemäß durchzuführen und sind die Ergebnisse der Überprüfung in geeigneter Form der Öffentlichkeit zugänglich zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026. Justiz: `WRG §55j` bis `WRG §55n`, je 0 Treffer. VwGH: Suchworte `'Hochwassergefahrenkarten'` 0 Treffer, `'Hochwasserrisikomanagementplan'` 1 Treffer. LVwG: `'Hochwassergefahrenkarte'` 1 Treffer (LVwG Tirol, LVwG-2020/37/1113-36, Text nicht gelesen). VfGH nicht abgefragt.

* **§ 55l (Umsetzung durch Verbände), VwGH Ro 2021/07/0007** (30. 6. 2022, `ECLI:AT:VWGH:2022:RO2021070007.J02`): »Liegt bereits eine freiwillige Vereinbarung der Beteiligten einer Wassergenossenschaft oder eines Wasserverbandes über die Umsetzung von in einem Hochwasserrisikomanagementplan vorgesehenen Maßnahmen vor, hat die Wasserrechtsbehörde im Verfahren über die Gründung der Genossenschaft oder des Verbands, insbesondere in Hinblick auf Zweck, Umfang und Art des Verbands- oder Genossenschaftsvorhabens, von den Maßnahmen des Hochwasserrisikomanagementplans auszugehen.« Zu §§ 73 ff (Paket 5), nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Termine des ersten Plans (§ 55m Abs 4):** Z 1 nennt ‚drei Jahre vor Beginn‘ und zugleich den 22. Dezember 2004, Z 2 ‚zwei Jahre vor Beginn‘ und den 22. Dezember 2006. Bei Beginn am 22. Dezember 2009 (VwGH 2009/07/0038) wären es 2006 und 2007 (`wrg_erster_plan_klammern`). Schon in BGBl I 2003/82 so; für heute ohne Folge.
* **Frist für Stellungnahmen (§ 55m Abs 2):** Ob sie bei Ende an einem freien Tag auf den nächsten Werktag rückt und ob die Aufgabe bei der Post genügt, sagt der Text nicht; das Modell gibt dann `offen`.

## Annahmen

* Die Stellungnahmefrist läuft sechs Monate ab dem Veröffentlichungstag (gleiche Zahl im sechsten Folgemonat, sonst Monatsletzter). Rückt das Ende an einem freien Tag, gilt § 33 Abs 2 AVG als eine Lesart; die andere lässt es stehen.
* Die Fassungen: § 55m seit 31. März 2011 (davor keine Antwort). § 55n seit 1. Juli 2004 (§ 145a Abs 6 Satz 1), davor keine Antwort zu Beteiligung und Umweltbericht; für Programme nach §§ 33d, 33f und 54 gelten § 55n Abs 1 bis 5 sinngemäß (Satz 2). Der Zeitraum vom 22. März bis 30. April 2020: Das Verwaltungsrechtliche COVID-19-Begleitgesetz unterbrach Fristen ‚in anhängigen behördlichen Verfahren‘ (§ 1 Abs 1) und hemmte Fristen für verfahrenseinleitende Anträge, Entscheidungs- und Verjährungsfristen (§ 2 Abs 1); eine Stellungnahme im Verordnungsverfahren nennt es nicht. Weil das Modell das nicht entschieden annimmt, gibt es dort nach dem rechnerischen Ende `offen`.
* Die Wertungen ‚signifikant‘, ‚besondere‘ Siedlungs- oder Nutzungsdichte und ‚Häufigkeit oder Intensität‘ sind Eingaben. Die Legaldefinition des § 55j Abs 2 wird als abschließend gelesen.
* Die Szenarien sind Modelle über Jährlichkeiten; das Modell sagt nicht, wo ein Grundstück liegt.

## Befunde

* **Befund in Alltagssprache (`wrg_hochwasser_hoch_ist_hqdreissig`):** Die Stufe mit 30 Jahren in der Gefahrenkarte hat dieselbe Jährlichkeit wie das Hochwasserabflussgebiet, in dem § 38 eine Bewilligung verlangt.
* **Befund in Alltagssprache (`risikogebiet_braucht_beides`):** Ein Risikogebiet setzt eine gefährdete Nutzung UND eine aus Häufigkeit oder Intensität und aus Dichte oder Bedeutung erwartbare erhebliche Folge voraus.

## Nicht modelliert

* Der Inhalt der Karten und Pläne (Angaben, Ziele, Schwerpunkte), die Zusammenarbeit mit anderen Staaten, die Kriterien der Umweltprüfung.

* @nicht-modelliert p55l/abs1: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs2/satz1: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs2/z1: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs2/z2: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs2/z3: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs2/s1: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs3/satz1: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs4/satz1: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs4/satz2: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs4/satz3: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs5/satz1: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs5/satz2: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs5/satz3: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs6/satz1: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs6/satz2: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs6/satz3: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55l/abs8: Inhalt und Koordinierung der Hochwasserrisikomanagementpläne: Auftrag an das Ministerium
* @nicht-modelliert p55m/abs1/satz1: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs1/satz2: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs1/satz3: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs1a: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs2/satz2: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs4/satz1: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs4/z1: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs4/z2: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs4/z3: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs5/satz2: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs5/satz3: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs5/z1: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs5/z2: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs5/z3: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs5/z4: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs5/z5: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs5/z6: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs5/z7: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs5/z8: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs5/z9: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs5/z10: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs6/satz1: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs6/satz2: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs6/satz3: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs6/satz4: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs7/satz1: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs7/satz2: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs7/satz3: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs7/satz4: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55m/abs8: Veröffentlichung und Verfahrensauftrag an die Behörde; der Anspruch auf Hintergrunddokumente hängt nur am Antrag
* @nicht-modelliert p55n/abs1/satz2: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs2: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs3/satz2: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs3/satz3: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/satz1: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/satz2: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/z1: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/z2: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/z3: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/z4: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/z5: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/z6/satz1: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/z6/lita: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/z6/litb: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/z6/litc: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/z7: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/z8: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs4/s1: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55n/abs5: Inhalt und Verfahren der Umweltprüfung, Auftrag an die Behörde
* @nicht-modelliert p55j/abs1: Bestimmung der Risikogebiete: Auftrag an das Ministerium
* @nicht-modelliert p55j/abs3: Bestimmung der Risikogebiete: Auftrag an das Ministerium
* @nicht-modelliert p55k/abs3/satz1: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs3/z1: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs3/z2: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs3/z3: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs4/satz1: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs4/satz2: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs4/z1: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs4/z2: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs4/z3: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs4/z4: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs4/z5: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs5/satz1: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs5/satz2: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs5/satz3: Angaben, die die Karten enthalten müssen (Inhaltsliste)
* @nicht-modelliert p55k/abs7: Angaben, die die Karten enthalten müssen (Inhaltsliste)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55j bis 55n WRG: Risikogebiet, Szenarien, Karten, Stellungnahme, Umweltprüfung, VwGH Ro 2021/07/0007 | `risikogebiet_braucht_beides`, `wrg_hochwasser_hoch_ist_hqdreissig`, `wrg_stellungnahme_grenzen`

namespace AustrianLawLean.WRG.Hochwasserkarten55j

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung fristendeAvg33)
open AustrianLawLean.WRG.Planungszyklus55c (sechsJahresTermin vorstufeBis)

/-- § 55j Abs 2 WRG: Liegt ein potenzielles signifikantes Hochwasserrisiko vor? Z 1: eine der fünf Nutzungen oder Güter (lit a bis e) besteht oder kann aufgrund konkreter
    Widmungen oder Planungen entstehen. Z 2: aufgrund der Häufigkeit oder Intensität der Gefährdung UND der besonderen Dichte oder Bedeutung sind signifikante nachteilige
    Auswirkungen zu erwarten.
    @key p55j/abs2/satz1
    @key p55j/abs2/z1/satz1
    @key p55j/abs2/z1/lita
    @key p55j/abs2/z1/litb
    @key p55j/abs2/z1/litc
    @key p55j/abs2/z1/litd
    @key p55j/abs2/z1/lite
    @key p55j/abs2/z1/s1
    @key p55j/abs2/z2/satz1
    @key p55j/abs2/z2/lita
    @key p55j/abs2/z2/litb
    @key p55j/abs2/z2/s1 -/
def risikoNachAbs2 (siedlungWirtschaft infrastruktur industrieanlage schutzgebiet kulturerbe haeufigkeitIntensitaet dichteBedeutung auswirkungenZuErwarten : Wertung) : Wertung :=
  let z1 := siedlungWirtschaft.oder (infrastruktur.oder (industrieanlage.oder (schutzgebiet.oder kulturerbe)))
  z1.und (haeufigkeitIntensitaet.und (dichteBedeutung.und auswirkungenZuErwarten))

/-- Die drei Szenarien der Gefahrenkarten (§ 55k Abs 2). -/
inductive Szenario where
  /-- Niedrige Wahrscheinlichkeit: 300 Jahre oder Extremereignisse. -/
  | niedrig
  /-- Mittlere Wahrscheinlichkeit: zumindest 100 Jahre. -/
  | mittel
  /-- Hohe Wahrscheinlichkeit: 30 Jahre. -/
  | hoch
  deriving DecidableEq, Repr

/-- § 55k Abs 2 WRG: Passt das Wiederkehrintervall (in Jahren) zum Szenario? `extrem` steht für ein Extremereignis statt eines Intervalls.
    @key p55k/abs2/satz1
    @key p55k/abs2/z1
    @key p55k/abs2/z2
    @key p55k/abs2/z3 -/
def intervallPasst (s : Szenario) (jahre : Nat) (extrem : Bool) : Bool :=
  match s with
  | .niedrig => extrem || jahre == 300
  | .mittel => 100 ≤ jahre
  | .hoch => jahre == 30

/-- Ob nach § 55k Abs 1 eine Gefahren- und eine Risikokarte zu erstellen sind. -/
inductive Karten where
  | gefahrenUndRisikokarte
  /-- Keine Pflicht nach Satz 1; Gefahrenkarten dürfen zusätzlich erstellt werden (Satz 2). -/
  | hoechstensZusaetzlich
  | offen
  deriving DecidableEq, Repr

/-- § 55k Abs 1 WRG: Für die nach § 55j bestimmten Gebiete sind Gefahren- und Risikokarten zu erstellen, außerhalb können Gefahrenkarten erstellt werden.
    @key p55k/abs1/satz1
    @key p55k/abs1/satz2 -/
def kartenpflicht (alsRisikogebietBestimmt : Wertung) : Karten :=
  match alsRisikogebietBestimmt with
  | .ja => .gefahrenUndRisikokarte
  | .nein => .hoechstensZusaetzlich
  | .offen => .offen

/-- § 55k Abs 6 WRG: Überprüfung der Gefahren- und Risikokarten.
    @key p55k/abs6 -/
def gefahrenkartenTermin (k : Nat) : Datum := sechsJahresTermin ⟨2019, 12, 22⟩ k

/-- § 55l Abs 7 WRG: Überprüfung der Hochwasserrisikomanagementpläne.
    @key p55l/abs7 -/
def risikoplanTermin (k : Nat) : Datum := sechsJahresTermin ⟨2021, 12, 22⟩ k

/-- Ergebnis zu einer Maßnahme eines Hochwasserplans mit Wirkung im Ausland. -/
inductive Auslandsmassnahme where
  | darfNichtVorgesehenWerden
  /-- § 55l Abs 3 Satz 2 steht nicht entgegen. -/
  | keinHindernisNachAbs3
  | offen
  deriving DecidableEq, Repr

/-- § 55l Abs 3 Satz 2 WRG: Maßnahmen, die das Hochwasserrisiko in anderen Staaten im selben Einzugsgebiet erheblich erhöhen, dürfen nur vorgesehen werden, wenn sie mit dem
    betroffenen Staat koordiniert wurden und eine einvernehmliche Lösung gefunden wurde.
    @key p55l/abs3/satz2 -/
def massnahmeImAusland (erhoehtRisikoErheblich : Wertung) (koordiniert einvernehmlicheLoesung : Bool) : Auslandsmassnahme :=
  if koordiniert && einvernehmlicheLoesung then .keinHindernisNachAbs3
  else match erhoehtRisikoErheblich with
    | .ja => .darfNichtVorgesehenWerden
    | .nein => .keinHindernisNachAbs3
    | .offen => .offen

/-- Überschneidet der Fristlauf den Zeitraum vom 22. März bis 30. April 2020? -/
def imFruehjahr2020 (veroeffentlichung ende : Datum) : Bool :=
  Datum.le veroeffentlichung ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- § 55m Abs 2 Satz 1 WRG: Ist die Stellungnahme innerhalb der sechs Monate ab Veröffentlichung? Schriftlich. `einlangen` ist der Tag des Einlangens, `aufgegeben` der Tag
    der Postaufgabe (oder `none`). Die Antwort ist `offen`, wo ein Ende an einem freien Tag, die Postaufgabe oder der Frühjahrszeitraum 2020 den Ausschlag gäbe. Gilt nach
    Abs 1b auch für die Hochwasserrisikomanagementpläne. Vor dem 31. März 2011, bei Einlangen vor der Veröffentlichung oder Postaufgabe nach dem Einlangen keine Antwort.
    @key p55m/abs1b
    @key p55m/abs2/satz1 -/
def stellungnahme (veroeffentlichung einlangen : Datum) (aufgegeben : Option Datum) (schriftlich : Bool) : Option Wertung :=
  if Datum.lt veroeffentlichung ⟨2011, 3, 31⟩ then none
  else if Datum.lt einlangen veroeffentlichung then none
  else if (aufgegeben.map (fun a => Datum.lt einlangen a)).getD false then none
  else if !schriftlich then some .nein
  else
    let ende := veroeffentlichung.plusMonate 6
    some (match rechtzeitigMitOderOhneVerschiebung ende einlangen with
      | .ja => .ja
      | .offen => .offen
      | .nein =>
          if imFruehjahr2020 veroeffentlichung ende then .offen
          else match aufgegeben with
            | some a => if Datum.le a (fristendeAvg33 ende) then .offen else .nein
            | none => .nein)

/-- § 55m Abs 3 WRG: Ist Zugang zu Hintergrunddokumenten zu gewähren? Auf Antrag, zu jenen, die als Grundlage für den Entwurf des Nationalen Gewässerbewirtschaftungsplans herangezogen wurden.
    @key p55m/abs3 -/
def zugangHintergrund55m (antrag : Bool) (grundlageDesEntwurfs : Wertung) : Wertung :=
  if antrag then grundlageDesEntwurfs else .nein

/-- § 55n Abs 3 Satz 1 WRG: Dauert das Beteiligungsverfahren zu einem anderen wasserwirtschaftlichen Plan mindestens sechs Wochen? Bei 41 Tagen Abstand hängt es an der Zählweise.
    § 55n gilt seit 1. Juli 2004 (§ 145a Abs 6 Satz 1); für Programme nach §§ 33d, 33f und 54 ist er sinngemäß anzuwenden (Satz 2). Davor keine Antwort.
    @key p55n/abs3/satz1 -/
def sechsWochenBeteiligung (beginn ende : Datum) : Option Wertung :=
  if Datum.lt beginn ⟨2004, 7, 1⟩ then none
  else some (if beginn.toTag + 42 ≤ ende.toTag then .ja
    else if ende.toTag < beginn.toTag + 41 then .nein
    else .offen)

/-- Ob ein Umweltbericht auszuarbeiten oder anzuschließen ist. -/
inductive Umweltbericht where
  | noetig
  | imPlanEnthalten
  | nichtNachDiesenBestimmungen
  | offen
  deriving DecidableEq, Repr

/-- §§ 55m Abs 5 und 55n Abs 1 WRG: Den Entwürfen des Nationalen Gewässerbewirtschaftungsplans ist ein Umweltbericht anzuschließen, soweit der Plan die Angaben nicht enthält;
    bei anderen wasserwirtschaftlichen Plänen ist er bei voraussichtlich erheblichen Umweltauswirkungen auszuarbeiten; das gilt sinngemäß für Programme nach §§ 33d, 33f und 54 (§ 145a Abs 6 Satz 2).
    `tag`: Tag der Planerstellung; vor dem 1. Juli 2004 (§ 145a Abs 6 Satz 1) keine Antwort.
    @key p55m/abs5/satz1
    @key p55n/abs1/satz1 -/
def umweltbericht (tag : Datum) (nationalerPlan : Bool) (planEnthaeltAngaben erheblicheAuswirkungen : Wertung) : Option Umweltbericht :=
  if Datum.lt tag ⟨2004, 7, 1⟩ then none
  else some (if nationalerPlan then
      match planEnthaeltAngaben with
      | .ja => .imPlanEnthalten
      | .nein => .noetig
      | .offen => .offen
    else
      match erheblicheAuswirkungen with
      | .ja => .noetig
      | .nein => .nichtNachDiesenBestimmungen
      | .offen => .offen)

/-- Ein Risikogebiet braucht eine Nutzung nach Z 1 und die Folgen nach Z 2. -/
theorem risikogebiet_braucht_beides :
    risikoNachAbs2 .ja .nein .nein .nein .nein .ja .ja .ja = .ja ∧ risikoNachAbs2 .nein .nein .nein .nein .nein .ja .ja .ja = .nein ∧
    risikoNachAbs2 .ja .nein .nein .nein .nein .nein .ja .ja = .nein ∧ risikoNachAbs2 .ja .nein .nein .nein .nein .ja .nein .ja = .nein ∧
    risikoNachAbs2 .ja .nein .nein .nein .nein .ja .ja .nein = .nein ∧ risikoNachAbs2 .nein .nein .nein .nein .ja .ja .ja .ja = .ja ∧
    risikoNachAbs2 .offen .nein .nein .nein .nein .ja .ja .ja = .offen := by
  decide

/-- Die Stufe mit 30 Jahren hat dieselbe Jährlichkeit wie das Hochwasserabflussgebiet des § 38 Abs 3. -/
theorem wrg_hochwasser_hoch_ist_hqdreissig :
    intervallPasst .hoch 30 false = true ∧ intervallPasst .hoch 31 false = false ∧
    AustrianLawLean.WRG.BautenAmWasser38.imHochwasserabflussgebiet 30 = true ∧ AustrianLawLean.WRG.BautenAmWasser38.imHochwasserabflussgebiet 31 = false := by
  decide

/-- Mittel heißt mindestens 100 Jahre, niedrig 300 Jahre oder ein Extremereignis. -/
theorem wrg_szenarien_grenzen :
    intervallPasst .mittel 99 false = false ∧ intervallPasst .mittel 100 false = true ∧ intervallPasst .mittel 150 false = true ∧
    intervallPasst .niedrig 300 false = true ∧ intervallPasst .niedrig 299 false = false ∧ intervallPasst .niedrig 500 true = true := by
  decide

/-- Pflichtkarten nur für bestimmte Risikogebiete; außerhalb bleiben Gefahrenkarten möglich. -/
theorem wrg_kartenpflicht :
    kartenpflicht .ja = .gefahrenUndRisikokarte ∧ kartenpflicht .nein = .hoechstensZusaetzlich ∧ kartenpflicht .offen = .offen := by decide

/-- Die Karten und Pläne folgen demselben Sechsjahreszyklus. -/
theorem wrg_kartentermine :
    gefahrenkartenTermin 0 = ⟨2019, 12, 22⟩ ∧ gefahrenkartenTermin 2 = ⟨2031, 12, 22⟩ ∧ risikoplanTermin 1 = ⟨2027, 12, 22⟩ := by decide

/-- Ohne Koordinierung oder ohne Lösung bleibt eine Maßnahme mit erheblicher Risikoerhöhung im Ausland ausgeschlossen. -/
theorem wrg_massnahme_ausland :
    massnahmeImAusland .ja true true = .keinHindernisNachAbs3 ∧ massnahmeImAusland .ja true false = .darfNichtVorgesehenWerden ∧
    massnahmeImAusland .ja false true = .darfNichtVorgesehenWerden ∧ massnahmeImAusland .nein false false = .keinHindernisNachAbs3 ∧
    massnahmeImAusland .offen true false = .offen := by
  decide

/-- Sechs Monate: Veröffentlicht am 15. Jänner 2027 (Freitag), Ende 15. Juli 2027 (Donnerstag). Schriftform ist nötig, die Postaufgabe macht ein spätes Einlangen offen. -/
theorem wrg_stellungnahme_grenzen :
    stellungnahme ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ none true = some .ja ∧ stellungnahme ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ none true = some .nein ∧
    stellungnahme ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ (some ⟨2027, 7, 15⟩) true = some .offen ∧
    stellungnahme ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ (some ⟨2027, 7, 16⟩) true = some .nein ∧
    stellungnahme ⟨2027, 1, 15⟩ ⟨2027, 7, 1⟩ none false = some .nein ∧ stellungnahme ⟨2011, 3, 30⟩ ⟨2011, 5, 1⟩ none true = none ∧
    stellungnahme ⟨2011, 3, 31⟩ ⟨2011, 5, 1⟩ none true = some .ja := by
  decide

/-- Endet die Frist am Samstag (1. Mai 2027, ein Feiertag), ist bis Montag, 3. Mai, offen. -/
theorem wrg_stellungnahme_freier_tag :
    stellungnahme ⟨2026, 11, 1⟩ ⟨2027, 5, 1⟩ none true = some .ja ∧ stellungnahme ⟨2026, 11, 1⟩ ⟨2027, 5, 3⟩ none true = some .offen ∧
    stellungnahme ⟨2026, 11, 1⟩ ⟨2027, 5, 4⟩ none true = some .nein := by
  decide

/-- Im Frühjahr 2020 gibt das Modell nach dem Ende offen, davor ja. -/
theorem wrg_stellungnahme_2020 :
    stellungnahme ⟨2019, 12, 22⟩ ⟨2020, 6, 1⟩ none true = some .ja ∧ stellungnahme ⟨2019, 12, 22⟩ ⟨2020, 7, 1⟩ none true = some .offen ∧
    stellungnahme ⟨2019, 9, 1⟩ ⟨2020, 4, 1⟩ none true = some .nein ∧
    stellungnahme ⟨2020, 4, 30⟩ ⟨2020, 11, 15⟩ none true = some .offen ∧ stellungnahme ⟨2020, 5, 1⟩ ⟨2020, 11, 15⟩ none true = some .nein ∧
    stellungnahme ⟨2019, 9, 22⟩ ⟨2020, 4, 10⟩ none true = some .offen ∧ stellungnahme ⟨2019, 9, 21⟩ ⟨2020, 4, 10⟩ none true = some .nein := by
  decide

/-- Sechs Wochen: 42 Tage Abstand genügen, 40 nicht, bei 41 offen; vor dem 1. Juli 2004 keine Antwort. -/
theorem wrg_sechs_wochen :
    sechsWochenBeteiligung ⟨2027, 1, 1⟩ ⟨2027, 2, 12⟩ = some .ja ∧ sechsWochenBeteiligung ⟨2027, 1, 1⟩ ⟨2027, 2, 11⟩ = some .offen ∧
    sechsWochenBeteiligung ⟨2027, 1, 1⟩ ⟨2027, 2, 10⟩ = some .nein ∧ sechsWochenBeteiligung ⟨2004, 7, 1⟩ ⟨2004, 8, 12⟩ = some .ja ∧
    sechsWochenBeteiligung ⟨2004, 6, 30⟩ ⟨2004, 9, 1⟩ = none := by
  decide

/-- Umweltbericht beim Nationalen Plan, soweit nicht im Plan; sonst nur bei erheblichen Auswirkungen; vor dem 1. Juli 2004 keine Antwort. -/
theorem wrg_umweltbericht_beispiele :
    umweltbericht ⟨2026, 1, 1⟩ true .nein .nein = some .noetig ∧ umweltbericht ⟨2026, 1, 1⟩ true .ja .ja = some .imPlanEnthalten ∧
    umweltbericht ⟨2026, 1, 1⟩ false .nein .ja = some .noetig ∧ umweltbericht ⟨2026, 1, 1⟩ false .nein .nein = some .nichtNachDiesenBestimmungen ∧
    umweltbericht ⟨2026, 1, 1⟩ false .ja .offen = some .offen ∧ umweltbericht ⟨2004, 7, 1⟩ true .nein .nein = some .noetig ∧
    umweltbericht ⟨2004, 6, 30⟩ true .nein .nein = none := by
  decide

/-- Zugang zu den Hintergrunddokumenten nur auf Antrag und nur zu den herangezogenen. -/
theorem wrg_zugang_hintergrund55m :
    zugangHintergrund55m true .ja = .ja ∧ zugangHintergrund55m false .ja = .nein ∧ zugangHintergrund55m true .nein = .nein ∧ zugangHintergrund55m true .offen = .offen := by
  decide

/-- Ein Einlangen vor der Veröffentlichung oder eine Postaufgabe nach dem Einlangen gibt es nicht. -/
theorem wrg_stellungnahme_unmoeglich :
    stellungnahme ⟨2027, 1, 15⟩ ⟨2026, 1, 1⟩ none true = none ∧ stellungnahme ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ none true = none ∧
    stellungnahme ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ none true = some .ja ∧ stellungnahme ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 2⟩) true = none ∧
    stellungnahme ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) true = some .ja := by
  decide

/-- § 55m Abs 4: Bei Beginn am 22. Dezember 2009 liegen die Klammerdaten von Z 1 und Z 2 nicht bei drei und zwei Jahren davor. -/
theorem wrg_erster_plan_klammern :
    vorstufeBis ⟨2009, 12, 22⟩ .zeitplan = ⟨2006, 12, 22⟩ ∧ vorstufeBis ⟨2009, 12, 22⟩ .ueberblick = ⟨2007, 12, 22⟩ ∧
    vorstufeBis ⟨2009, 12, 22⟩ .entwurf = ⟨2008, 12, 22⟩ := by
  decide

end AustrianLawLean.WRG.Hochwasserkarten55j
