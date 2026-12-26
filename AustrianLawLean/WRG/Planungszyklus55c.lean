import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# §§ 55c bis 55f, 55h, 55i, 55o WRG: Gewässerbewirtschaftungsplan und Fristen

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 55c (`NOR40127554`), § 55d (`NOR40127555`), § 55e (`NOR40127556`), § 55f (`NOR40151490`), § 55h (`NOR40127558`), § 55i (`NOR40127583`), § 55o (`NOR40127561`).

Zitate:
* **§ 55c WRG:**
  * § 55c Abs 1 Satz 1: „Nationale Gewässerbewirtschaftungspläne sind generelle Planungen, die die für die Entwicklung der Lebens- und Wirtschaftsverhältnisse der Flussgebietseinheiten Donau, Rhein und Elbe (§ 55b Abs. 1) anzustrebende wasserwirtschaftliche Ordnung in möglichster Abstimmung der verschiedenen Interessen mit den nötigen Erläuterungen darstellen und deren Verwirklichung als im öffentlichen Interesse gelegen anerkannt ist.“
  * § 55c Abs 1 Satz 2: „Zur Erfüllung dieser wasserwirtschaftlichen Zielsetzungen, insbesondere zur Erreichung der in §§ 30a, c und d festgelegten Umweltziele, hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft – entsprechend dem Verfahren nach § 55h – mit Verordnung für jede Flussgebietseinheit einen Nationalen Gewässerbewirtschaftungsplan zu erlassen.“
  * § 55c Abs 1 Satz 3: „Der Nationale Gewässerbewirtschaftungsplan ist auf der Internetseite des Bundesministeriums für Land- und Forstwirtschaft, Umwelt- und Wasserwirtschaft zu veröffentlichen.“
  * § 55c Abs 1 Satz 4: „Die Veröffentlichung ist im Bundesgesetzblatt sowie im Amtsblatt zur Wiener Zeitung bekannt zu geben.“
  * § 55c Abs 1 Satz 5: „Der Nationale Gewässerbewirtschaftungsplan ist ferner im Wasserinformationssystem Austria und beim Landeshauptmann jener Länder, die vom Plan berührt sind, zur öffentlichen Einsicht aufzulegen.“
  * § 55c Abs 2 Satz 1: „Ein Nationaler Gewässerbewirtschaftungsplan hat die in Anhang B enthaltenen Vorgaben zu umfassen, insbesondere“
  * § 55c Abs 2 Z 1: „eine allgemeine Beschreibung der Merkmale der Flussgebietseinheit sowie eine Zusammenfassung der signifikanten Belastungen und anthropogenen Einwirkungen auf den Gewässerzustand (Bestandsaufnahme § 55d);“
  * § 55c Abs 2 Z 2: „eine Zusammenfassung der Überwachungsergebnisse (§§ 59e, f);“
  * § 55c Abs 2 Z 3: „die zur Erreichung der in den §§ 30a, c und d festgelegten Umweltziele allgemein verbindlichen für die Flussgebietseinheit auf Basis der Planungsräume erstellten Maßnahmenprogramme (§ 55f Abs. 1) zur Umsetzung der konkreten Vorgaben des § 55e;“
  * § 55c Abs 2 Z 4: „die zur konkreten Erreichung dieser Vorgaben geplanten (Umsetzungs)maßnahmen (zB Regionalprogramme gemäß § 55g, Einbringungsbeschränkungen und -verbote gemäß § 32a);“
  * § 55c Abs 2 Z 5: „die Angabe jener Fälle, für die eine Ausnahme von den Umweltzielen gemäß §§ 30a, c und d in Anspruch genommen wurde, samt Begründung.“
  * § 55c Abs 3 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft ist die zuständige Behörde für die entsprechende Koordination eines Nationalen Gewässerbewirtschaftungsplanes gegenüber dem Ausland.“
  * § 55c Abs 3 Satz 2: „Dies hat grundsätzlich im Wege der bi- oder multilateralen Gewässerschutzkommissionen zu erfolgen.“
  * § 55c Abs 4 Satz 1: „Die Erstellung der Nationalen Gewässerbewirtschaftungspläne hat in folgenden Teilschritten zu erfolgen:“
  * § 55c Abs 4 Z 1: „Erstellung eines Zeitplanes und eines Arbeitsprogrammes für die Aufstellung des Planes, einschließlich der zu treffenden Anhörungsmaßnahmen, spätestens drei Jahre vor Beginn des Zeitraums, auf den sich der jeweilige Nationale Gewässerbewirtschaftungsplan bezieht;“
  * § 55c Abs 4 Z 2: „vorläufiger Überblick über die für die internationale Flussgebietseinheit sowie den nationalen Teil der internationalen Flussgebietseinheit (gegliedert in Planungsräume) festgestellten wichtigsten Wasserbewirtschaftungsfragen, spätestens zwei Jahre vor Beginn des Zeitraums, auf den sich der jeweilige Nationale Gewässerbewirtschaftungsplan bezieht;“
  * § 55c Abs 4 Z 3: „Entwürfe des Nationalen Gewässerbewirtschaftungsplanes für die internationale Flussgebietseinheit sowie den nationalen Teil der internationalen Flussgebietseinheit (gegliedert in Planungsräume), spätestens ein Jahr vor Beginn des Zeitraums, auf den sich der jeweilige Nationale Gewässerbewirtschaftungsplan bezieht;“
  * § 55c Abs 4 Z 4: „Veröffentlichung des ersten Nationalen Gewässerbewirtschaftungsplanes spätestens spätestens bis zum Beginn des Zeitraums, auf den sich der jeweilige Nationale Gewässerbewirtschaftungsplan bezieht.“
  * § 55c Abs 5 Satz 1: „Ein Nationaler Gewässerbewirtschaftungsplan ist spätestens bis zum 22. Dezember 2015 und danach alle sechs Jahre zu überprüfen und zu aktualisieren.“
  * § 55c Abs 5 Satz 2: „Die Abs. 2 bis 4 gelten hierfür sinngemäß.“
* **§ 55d WRG:**
  * § 55d Abs 1 Satz 1: „Als Grundlage für den Nationalen Gewässerbewirtschaftungsplan haben der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft entsprechend seinen Aufgaben für die überregionale wasserwirtschaftliche Planung (§ 55 Abs. 3) und der Landeshauptmann entsprechend seinen Aufgaben für die regionale und lokale wasserwirtschaftliche Planung (§ 55 Abs. 2) die jeweils hiefür bedeutsamen natürlichen, wirtschaftlichen und sozioökonomischen Gegebenheiten, einschließlich der Auswirkungen von signifikanten anthropogenen Belastungen (§§ 59, 59a) und bisherigen Entwicklung zu erheben und unter Berücksichtigung der voraussehbaren Veränderungen in Bestandsaufnahmen festzuhalten.“
  * § 55d Abs 1 Satz 2: „Die Bestandsaufnahmen haben die in Anhang B Teil I Z 1 bis 6 genannten Informationen zu umfassen und sind insbesondere nach Vorliegen neuer Überwachungsergebnisse anzupassen bzw. auf dem letzten Stand zu halten.“
  * § 55d Abs 1 Satz 3: „Die Aufgabenverteilung richtet sich nach § 55h Abs. 1.“
  * § 55d Abs 2: „Die Ergebnisse der Bestandsaufnahme dienen als Grundlage für die Ausarbeitung bzw. die Weiterentwicklung der Überwachungsprogramme (§§ 59e, f) und für die Vorbereitung der Maßnahmenprogramme (§ 55f).“
  * § 55d Abs 3: „Die Erfassung aller für die wasserwirtschaftliche Planung erforderlichen Planungsgrundlagen erfolgt beim Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft im Wasserinformationssystem Austria (§ 59), in dem alle für die überregionale wasserwirtschaftliche Planung bedeutsamen Gegebenheiten verfügbar zu halten sind.“
* **§ 55e WRG:**
  * § 55e Abs 1 Satz 1: „Zur Verwirklichung der in §§ 30a, c und d festgelegten Ziele hat das Maßnahmenprogramm zumindest Vorgaben (grundlegende Maßnahmen) zu enthalten,“
  * § 55e Abs 1 Z 1 Satz 1: „die unter Bedachtnahme auf das Kostendeckungsprinzip für Wasserdienstleistungen (Wasserversorgung und Abwasserbeseitigung), einschließlich Umwelt- und Ressourcenkosten und unter Zugrundelegung des Verursacherprinzips bis 2010 auf Grundlage der wirtschaftlichen Analyse der Wassernutzungen“
  * § 55e Abs 1 Z 1 lit a: „adäquate Anreize für Wassernutzer für einen nachhaltigen und effizienten Umgang mit der Ressource Wasser bieten,“
  * § 55e Abs 1 Z 1 lit b: „adäquate Beiträge der wassernutzenden Sektoren Industrie, Haushalte und Landwirtschaft zur Kostendeckung der Wasserdienstleistung leisten;“
  * § 55e Abs 1 Z 1 Schlussteil: „dabei kann auf soziale, umweltspezifische und ökonomische Effekte der Kostendeckung ebenso wie auf geografische und klimatische Gegebenheiten von betroffenen Gebieten Bedacht genommen werden;“
  * § 55e Abs 1 Z 2: „zur Erreichung der Anforderungen für Wasserkörper, die für die Trinkwassergewinnung genutzt werden oder künftig genutzt werden sollen, insbesondere Vorgaben zum Schutz der Wasserqualität, um den bei der Gewinnung von Trinkwasser erforderlichen Umfang der Aufbereitung zu verringern;“
  * § 55e Abs 1 Z 3: „betreffend Begrenzungen der Entnahme von Oberflächenwasser und Grundwasser sowie der Aufstauung von Oberflächenwasser, sofern sie signifikante Auswirkungen auf den Wasserzustand haben;“
  * § 55e Abs 1 Z 4 Satz 1: „betreffend Begrenzungen von künstlichen Anreicherungen oder Auffüllungen von Grundwasserkörpern.“
  * § 55e Abs 1 Z 4 Satz 2: „Das verwendete Wasser kann aus Oberflächengewässern oder Grundwasser stammen, sofern deren Nutzung nicht die Verwirklichung der Umweltziele gemäß §§ 30a, c und d gefährdet, die für die betreffenden Oberflächenwasser- oder Grundwasserkörper oder den angereicherten oder vergrößerten Grundwasserkörper festgesetzt wurden;“
  * § 55e Abs 1 Z 5: „bei Einleitungen über Punktquellen, die Verschmutzungen verursachen können, das Erfordernis einer Emissionsbegrenzung für die betreffenden Schadstoffe einschließlich Begrenzungen nach dem kombinierten Ansatz (§ 30g) sowie, soweit gemeinschaftsrechtlich vorgegeben, Maßnahmen zur Beseitigung der Verschmutzung von Oberflächengewässern durch prioritäre Stoffe, die schrittweise Verringerung der Verschmutzung durch andere Stoffe oder ein Verbot der Einleitung von Schadstoffen in das Wasser;“
  * § 55e Abs 1 Z 6: „für diffuse Quellen, die Verschmutzungen verursachen können, Vorgaben (Maßnahmen) zur Verhinderung oder Begrenzung der Belastung durch Schadstoffe;“
  * § 55e Abs 1 Z 7: „die sicherstellen, dass die hydromorphologischen Bedingungen der Oberflächenwasserkörper so beschaffen sind, dass der erforderliche ökologische Zustand oder das gute ökologische Potential bei Oberflächenwasserkörpern, die als künstlich oder erheblich verändert eingestuft sind, erreicht werden kann;“
  * § 55e Abs 1 Z 8: „über das Verbot einer direkten Einbringung von Schadstoffen in das Grundwasser;“
  * § 55e Abs 1 Z 9 Satz 1: „zur Verringerung des Risikos für die Gewässer samt der für den ökologischen Zustand maßgeblichen Uferbereiche (aquatische Ökosysteme),“
  * § 55e Abs 1 Z 9 lit a: „um Freisetzungen von signifikanten Mengen an Schadstoffen aus technischen Anlagen zu verhindern, insbesondere Maßnahmen in Umsetzung der RL 96/82/EG,“
  * § 55e Abs 1 Z 9 lit b: „um den Folgen unerwarteter Verschmutzungen, wie etwa bei Überschwemmungen, vorzubeugen und/oder diese zu mindern, insbesondere mit Hilfe von Systemen zur frühzeitigen Entdeckung derartiger Vorkommnisse oder zur Frühwarnung,“
  * § 55e Abs 1 Z 9 lit c: „um im Falle von Unfällen, die nach vernünftiger Einschätzung nicht vorhersehbar waren, die Folgen zu vermindern;“
  * § 55e Abs 1 Z 10: „Maßnahmen zur Umsetzung gemeinschaftlicher Wasserschutzvorschriften, die die Richtlinie (EWG) Nr. 91/271 über die Behandlung von kommunalem Abwasser, ABl. Nr. L 135 vom 30. Mai 1991, S 40 und die Richtlinie (EWG) Nr. 91/676 über den Schutz der Gewässer vor Verunreinigung durch Nitrat aus landwirtschaftlichen Quellen, ABl. Nr. L 375 vom 31. Dezember 1991, S 1 erfordern, einschließlich der Maßnahmen gemäß den Rechtsvorschriften nach dem kombinierten Ansatz (§ 30g) sowie der Verweis auf wasserbezogene Maßnahmen nach bezughabenden Rechtsvorschriften (insbesondere Naturschutzgesetzen, Bäderhygienegesetz, Gewerbeordnung 1994, Mineralrohstoffgesetz, Abfallwirtschaftsgesetz 2002, UVP-Gesetz 2000, Bodenschutzgesetze, Bauordnungen bzw. Abwasserbeseitigungs- und Wasserversorgungsgesetze, Pflanzenschutzmittel- und Chemikaliengesetz), die in Umsetzung gemeinschaftsrechtlicher Vorgaben erlassen wurden.“
  * § 55e Abs 2 Satz 1: „Zur Verwirklichung der in §§ 30a, c und d festgelegten Ziele können im Maßnahmenprogramm zusätzlich jene ergänzenden Vorgaben (Maßnahmen) oder verstärkten Aktionen gemäß § 55f Abs. 8 vorgesehen werden, die zur Unterstützung, Absicherung oder Vorsorge für die Zielerreichung für erforderlich gehalten werden.“
  * § 55e Abs 2 Satz 2: „Ergänzende Vorgaben (Maßnahmen) wie Emissionsbegrenzungen, Verhaltenskodizes für die beste verfügbare Umweltpraxis, die Neuschaffung und Wiederherstellung von Feuchtgebieten, Entnahmebegrenzungen, Maßnahmen zur Begrenzung der Nachfrage, Förderung einer angepassten landwirtschaftlichen Produktion und Fortbildungsmaßnahmen ua. können durch rechtlich-administrative Instrumente (insbesondere Verordnungen, Bewilligungen), ökonomische Instrumente, ausgehandelte Umweltvereinbarungen umgesetzt werden.“
  * § 55e Abs 3 Satz 1: „Zur Unterstützung der konkreten Maßnahmenprogrammerstellung (§ 55f Abs. 1) kann der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft Kataloge für die in Abs. 1 und 2 genannten Maßnahmenbereiche näher ausformen und zur Verfügung stellen.“
  * § 55e Abs 3 Satz 2: „Diese können die beste verfügbare Umweltpraxis, den Stand der Technik zur Begrenzung bzw. zur Minderung solcher Auswirkungen einschließen.“
  * § 55e Abs 3 Satz 3: „Hinsichtlich der Angelegenheiten der gewerblichen Betriebe und der E-Wirtschaft ist das Einvernehmen mit dem Bundesminister für Wirtschaft, Familie und Jugend sowie hinsichtlich der Angelegenheiten der Wasserstraßen mit dem Bundesminister für Verkehr, Innovation und Technologie herzustellen.“
  * § 55e Abs 4 Satz 1: „Die von den Vorgaben“
  * § 55e Abs 4 Z 1: „gemäß Abs. 1 Z 3 und Z 4 erfassten Vorhaben unterliegen dem Erfordernis einer vorherigen Bewilligung oder Genehmigung auf der Grundlage oder in Mitanwendung der Bestimmungen dieses Bundesgesetzes insbesondere der §§ 9, 10, 32 Abs. 4, wobei die Begrenzungen regelmäßig zu überprüfen und gegebenenfalls zu aktualisieren sind;“
  * § 55e Abs 4 Z 2 Satz 1: „gemäß Abs. 1 Z 5, 6 und 7 erfassten Vorhaben unterliegen dem Erfordernis einer vorherigen Genehmigung auf der Grundlage oder in Mitanwendung der Bestimmungen dieses Bundesgesetzes, insbesondere der §§ 9, 10, 32 Abs. 4.“
  * § 55e Abs 4 Z 2 Satz 2: „Diese Begrenzungen werden regelmäßig überprüft und gegebenenfalls aktualisiert.“
* **§ 55f WRG:**
  * § 55f Abs 1 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat zur Erreichung wasserwirtschaftlicher Zielsetzungen, insbesondere der in den §§ 30a, c und d festgelegten Umweltziele zur konkreten Umsetzung des § 55e mit Verordnung – entsprechend dem Verfahren nach § 55h – Maßnahmenprogramme zu erlassen.“
  * § 55f Abs 1 Satz 2: „Diese haben auf Grundlage der Kataloge gemäß § 55e Abs. 3, soweit vorhanden, unter anderem die Anwendung des Standes der Technik oder der Besten verfügbaren Umweltpraxis zu unterstützen.“
  * § 55f Abs 2 Satz 1: „Maßnahmenprogramme haben die in Bezug auf die Wassernutzung kosteneffizientesten Vorgaben-(Maßnahmen-)Kombinationen gemäß § 55e auf der Grundlage von Schätzungen ihrer potentiellen Kosten zu enthalten, indem sie“
  * § 55f Abs 2 Z 1: „jedenfalls die in § 55e Abs. 1 angeführten … grundlegenden … Maßnahmen sowie“
  * § 55f Abs 2 Z 2: „gegebenenfalls … ergänzende … Maßnahmen (§ 55e Abs. 2) umfassen.“
  * § 55f Abs 3 Satz 1: „Vorgaben (Maßnahmen) sind räumlich auf das gesamte Bundesgebiet, auf einzelne oder mehrere Planungsräume sowie Teile derselben zu beziehen.“
  * § 55f Abs 3 Satz 2: „Bei der Auswahl der Maßnahmen ist anzugeben, ob es sich um eine grundlegende oder ergänzende Maßnahme handelt.“
  * § 55f Abs 4 Satz 1: „Maßnahmen können sich unmittelbar aus dem Gesetz ergeben oder sie sind auf Grundlage eines Gesetzes von der jeweils zuständigen Behörde mittels Bescheid oder Verordnung anzuordnen.“
  * § 55f Abs 4 Satz 2: „Sie haben“
  * § 55f Abs 4 Z 1: „sich unmittelbar auf dieses Bundesgesetz, das Umweltförderungsgesetz, das Wasserbautenförderungsgesetz und deren Verordnungen zu stützen;“
  * § 55f Abs 4 Z 2: „sich auf andere Gesetze, in denen wasserrechtliche Bestimmungen mitvollzogen werden, zu stützen (insbesondere GewO 1994, MinROG, AWG 2002, UVP-G 2000) oder“
  * § 55f Abs 4 Z 3: „auf Maßnahmen zu verweisen, die nach anderen bezughabenden Rechtsvorschriften gesetzt wurden, insbesondere solche, die Gemeinschaftsrecht umsetzen (insbesondere ChemikalienG, PflanzenschutzmittelG 1997, Naturschutzgesetze).“
  * § 55f Abs 5: „Grundlegende und ergänzende Maßnahmen sind durch die jeweils zuständigen Behörden spätestens bis 22. Dezember 2012 umzusetzen.“
  * § 55f Abs 6 Satz 1: „Die Durchführung von Maßnahmenprogrammen darf weder direkt noch indirekt zu einer erhöhten Verschmutzung der Oberflächengewässer einschließlich der Meeresgewässer (§ 30 Abs. 2 Z 4) führen.“
  * § 55f Abs 6 Satz 2: „Diese Anforderung gilt nicht, wenn sie eine stärkere Verschmutzung der Umwelt insgesamt bewirken würde.“
  * § 55f Abs 7 Satz 1: „Maßnahmenprogramme sind spätestens 2015 und danach alle sechs Jahre zu überprüfen und erforderlichenfalls zu aktualisieren.“
  * § 55f Abs 7 Satz 2: „Wenn sich auf Grund der Evaluierung der Maßnahmenprogramme die ergänzenden Maßnahmen auch weiterhin als erforderlich erweisen, sind sie im entsprechenden Ausmaß für den nächsten Planungszyklus als grundsätzliche Maßnahmen verbindlich zu setzen.“
  * § 55f Abs 7 Satz 3: „Neue oder im Rahmen eines aktualisierten Maßnahmenprogramms geänderte Maßnahmen sind innerhalb von drei Jahren, nachdem sie beschlossen wurden, in die Praxis umzusetzen.“
  * § 55f Abs 8 Satz 1: „Geht aus den Überwachungsdaten (§§ 59e, f) hervor, dass die in den §§ 30a, c und d festgelegten Ziele voraussichtlich zum geplanten Zeitpunkt nicht erreicht werden, sind die Überwachungsprogramme zu überprüfen und gegebenenfalls anzupassen (§ 59g lit. b) und hat die jeweils zuständige Behörde dafür zu sorgen, dass den Gründen hierfür nachgegangen wird.“
  * § 55f Abs 8 Satz 2: „Insbesondere sind“
  * § 55f Abs 8 Z 1: „die entsprechenden Zulassungen und Genehmigungen zu überprüfen und sofern keine Konsensüberschreitung vorliegt (§ 138) gegebenenfalls im nächsten Plan abzuändern (§ 21a);“
  * § 55f Abs 8 Z 2: „die zur Erreichung dieser Ziele erforderlichen Zusatzmaßnahmen spätestens im nächsten Maßnahmenprogramm festzulegen.“
  * § 55f Abs 8 Schlussteil Satz 1: „Wenn diese Gründe auf Umständen natürlicher Art oder höherer Gewalt beruhen, die außergewöhnlich sind oder nach vernünftiger Einschätzung nicht vorhersehbar waren, wie insbesondere starke Überschwemmungen oder lang anhaltende Dürren, kann die Behörde unter Darlegung der Gründe dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft melden, dass vorbehaltlich des § 30f Zusatzmaßnahmen in der Praxis nicht durchführbar sind.“
  * § 55f Abs 8 Schlussteil Satz 2: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat unter Zugrundelegung der ihm zur Verfügung stehenden Daten die dargelegten Gründe zu prüfen, erforderlichenfalls Ergänzungen zu veranlassen sowie die Daten im Wasserinformationssystem Austria (§ 59) vorzuhalten, um sie erforderlichenfalls in den Nationalen Gewässerbewirtschaftungsplan (§ 55c) aufzunehmen.“
* **§ 55h WRG:**
  * § 55h Abs 1 Satz 1: „Für die Durchführung der Ist-Bestandsanalyse hat“
  * § 55h Abs 1 Z 1: „der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft im Rahmen seiner Aufgaben gemäß § 55 Abs. 3 auf Basis der gemäß § 59 und § 59a vorliegenden Umweltdaten in einem ersten Schritt spätestens neun Monate vor Ablauf der Frist zur Erfüllung der Berichtspflichten gegenüber der Europäischen Kommission (§ 55o Abs. 3 Z 2) dem Landeshauptmann einen Entwurf der Ist-Bestandsanalyse zur Verfügung zu stellen;“
  * § 55h Abs 1 Z 2 Satz 1: „der Landeshauptmann entsprechend seinen Aufgaben gemäß § 55 Abs. 2 den ihm gemäß Z 1 übermittelten Entwurf anhand der ihm zur Verfügung stehenden Umweltdaten auf seine Plausibilität zu prüfen und erforderlichenfalls unter Anschluss der entsprechenden Unterlagen und Daten zu ergänzen und dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft binnen sechs Monaten ab Übermittlung zurückzustellen.“
  * § 55h Abs 1 Z 2 Satz 2: „Insbesondere hat der Landeshauptmann darzulegen“
  * § 55h Abs 1 Z 2 lit a: „bei welchen Oberflächenwasser- oder Grundwasserkörpern das Risiko besteht, die in den §§ 30 a, c und d angeführten Ziele nicht zu erreichen (Risikoanalyse),“
  * § 55h Abs 1 Z 2 lit b: „die künftigen Entwicklungen in seinem Teil des Planungsraumes in Form eines Trendszenarios,“
  * § 55h Abs 1 Z 2 lit c: „jene Fälle, in denen Vorhaben gemäß § 104a positiv beurteilt wurden, sowie die gemäß § 104a getroffenen Maßnahmen.“
  * § 55h Abs 1 Z 2 Schlussteil: „Diese Umweltdaten sind im Wasserinformationssystem Austria (§ 59) aufzunehmen und den Ländern für die Mitarbeit bei der Ausarbeitung der Maßnahmenprogramme (§ 55f) zugänglich zu machen.“
  * § 55h Abs 1 Schlussteil: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann mit Verordnung die nähere Ausgestaltung der Berichte, insbesondere hinsichtlich Art und Format der Daten und Modalitäten des Datenaustausches sowie Kriterien für die Abschätzung des Risikos der Zielverfehlung festlegen.“
  * § 55h Abs 2 Satz 1: „Nach Vorliegen der Überwachungsergebnisse ist entsprechend dem Verfahren des Abs. 1 unter Heranziehung aller nunmehr zur Verfügung stehenden Daten die Ist-Bestandsanalyse zu überprüfen und erforderlichenfalls zu überarbeiten (Abweichungsanalyse).“
  * § 55h Abs 2 Satz 2: „Dabei ist insbesondere festzulegen“
  * § 55h Abs 2 lit a: „welche Oberflächenwasserkörper als künstlich oder erheblich verändert einzustufen sind (§ 30b),“
  * § 55h Abs 2 lit b: „welche Oberflächenwasser- oder Grundwasserkörper die in den §§ 30a, c und d angeführten Umweltziele nicht erreichen werden und diese abzugrenzen,“
  * § 55h Abs 2 lit c: „inwieweit eine stufenweise Zielerreichung (§ 30e) in Anspruch genommen werden muss, einschließlich einer Begründung sowie in weiteren Nationalen Gewässerbewirtschaftungsplänen die Erforderlichkeit des Weiterbestandes bestehender Ausnahmen,“
  * § 55h Abs 2 lit d: „eine Zusammenfassung der wichtigen Wasserbewirtschaftungsfragen (lit. a bis c) spätestens zwei Jahre vor Beginn des Zeitraums, auf den sich der jeweilige Nationale Gewässerbewirtschaftungsplan bezieht,“
  * § 55h Abs 2 lit e: „jene Fälle, in denen Vorhaben gemäß § 104a positiv beurteilt wurden, sowie die gemäß § 104a getroffenen Maßnahmen.“
  * § 55h Abs 3: „Nach Vorliegen der Bestandsaufnahme (§ 55d) sind entsprechend dem Verfahren des Abs. 1 spätestens ein Jahr vor Beginn des Zeitraums, auf den sich der jeweilige Nationale Gewässerbewirtschaftungsplan bezieht Maßnahmenprogramme für Planungsräume zu erstellen.“
* **§ 55i WRG:**
  * § 55i Abs 1: „Für jede Flussgebietseinheit ist bis zum 22. Dezember 2011 eine vorläufige Bewertung des Hochwasserrisikos vorzunehmen.“
  * § 55i Abs 2 Satz 1: „Die vorläufige Bewertung des Hochwasserrisikos ist auf der Grundlage verfügbarer oder leicht abzuleitender Informationen, wie etwa Aufzeichnungen und Studien zu langfristigen Entwicklungen, insbesondere zu den Auswirkungen von Klimaänderungen auf das Auftreten von Hochwasser, durchzuführen, um eine Einschätzung der potenziellen Risiken vorzunehmen.“
  * § 55i Abs 2 Satz 2: „Sie hat zumindest Folgendes zu umfassen:“
  * § 55i Abs 2 Z 1: „in geeignetem Maßstab angelegte Karten der Flussgebietseinheit, aus denen die Grenzen der Einzugsgebiete und Teileinzugsgebiete sowie die Topografie und die Flächennutzung hervorgehen;“
  * § 55i Abs 2 Z 2: „eine Beschreibung vergangener Hochwasser, die signifikante nachteilige Auswirkungen auf die menschliche Gesundheit, die Umwelt, das Kulturerbe und wirtschaftliche Tätigkeiten hatten und bei denen die Wahrscheinlichkeit der Wiederkehr in ähnlicher Form weiterhin gegeben ist, einschließlich ihrer Ausdehnung und der Abflusswege sowie einer Bewertung ihrer nachteiligen Auswirkungen;“
  * § 55i Abs 2 Z 3: „eine Beschreibung der signifikanten Hochwasser der Vergangenheit, sofern signifikante nachteilige Folgen zukünftiger ähnlicher Ereignisse erwartet werden könnten;“
  * § 55i Abs 2 Z 4: „eine Bewertung der potenziellen nachteiligen Folgen künftiger Hochwasser auf die menschliche Gesundheit, die Umwelt, das Kulturerbe und wirtschaftliche Tätigkeiten unter möglichst umfassender Berücksichtigung von Faktoren wie der Topografie, der Lage von Wasserläufen und ihrer allgemeinen hydrologischen und geomorphologischen Merkmale, einschließlich der Überschwemmungsgebiete als natürliche Hochwasserrückhaltegebiete, der Wirksamkeit der bestehenden vom Menschen geschaffenen Hochwasserabwehrinfrastrukturen, der Lage bewohnter Gebiete, der Gebiete wirtschaftlicher Tätigkeit und langfristiger Entwicklungen, einschließlich der Auswirkungen des Klimawandels auf das Auftreten von Hochwasser.“
  * § 55i Abs 3 Satz 1: „Bei der Durchführung der vorläufigen Bewertung des Hochwasserrisikos ist das in § 55h Abs. 1 festgelegte Verfahren sinngemäß mit der Maßgabe anzuwenden, dass der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft spätestens zwölf Monate vor Ablauf der Frist zur Erfüllung der Berichtspflichten gegenüber der Europäischen Kommission (§ 55o Abs. 5 Z 1) dem Landeshauptmann einen Entwurf für die vorläufige Bewertung des Hochwasserrisikos zur Verfügung zu stellen hat.“
  * § 55i Abs 3 Satz 2: „Der Landeshauptmann hat den ihm übermittelten Entwurf anhand der ihm zur Verfügung stehenden Umweltdaten auf seine Plausibilität zu prüfen und erforderlichenfalls unter Anschluss der entsprechenden Unterlagen und Daten zu ergänzen und dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft binnen sechs Monaten ab Übermittlung zurückzustellen.“
  * § 55i Abs 3 Satz 3: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat den Austausch von für die vorläufige Bewertung relevanten Informationen mit den zuständigen Behörden der betroffenen Staaten sicherzustellen.“
  * § 55i Abs 4: „Die vorläufige Bewertung des Hochwasserrisikos ist bis zum 22. Dezember 2018 und danach alle sechs Jahre unter besonderer Berücksichtigung der voraussichtlichen Auswirkungen des Klimawandels auf das Auftreten von Hochwasser zu überprüfen und erforderlichenfalls zu aktualisieren.“
* **§ 55o WRG:**
  * § 55o Abs 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat dem Nationalrat in Abständen von nicht mehr als sechs Jahren beginnend mit 2009 über Entwicklungen in der Wasserwirtschaft in Form einer Kurzfassung des Nationalen Gewässerbewirtschaftungsplanes zu berichten.“
  * § 55o Abs 2: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat die Ergebnisse der Erhebung des Wasserkreislaufes und der Wassergüte in geeigneter Form, insbesondere als Berichte oder im Internet zu veröffentlichen (Hydrografisches Jahrbuch, Wassergüteerhebungsbericht).“
  * § 55o Abs 3 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat der Europäischen Kommission zusammenfassende Berichte zu liefern über“
  * § 55o Abs 3 Z 1: „die administrativen und geografischen Gegebenheiten der Flussgebietseinheit (zuständige Behörden, Grenzen der Flussgebietseinheit, Planungsräume, Hauptgewässer, ...) bis zum 22. Juni 2004 und im Weiteren alle sechs Jahre;“
  * § 55o Abs 3 Z 2: „die gemäß § 55d in Verbindung mit § 55h Abs. 1 und 2 durchgeführte Ist-Bestandsanalyse bis zum 22. März 2005 beziehungsweise für den zweiten Plan bis zum 22. März 2013 und im Weiteren alle sechs Jahre;“
  * § 55o Abs 3 Z 3: „die Fertigstellung der Überwachungsprogramme (§§ 59e, f) bis zum 22. März 2007 und im Weiteren alle sechs Jahre;“
  * § 55o Abs 3 Z 4: „den Vollzug der RL 91/676/EWG bis zum 30. Juni 2004 und im Weiteren alle vier Jahre sowie der RL 91/271/EWG bis zum 30. Juni 2005 und im Weiteren alle zwei Jahre.“
  * § 55o Abs 4: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat der Europäischen Kommission sowie allen anderen Staaten, soweit sie vom Nationalen Gewässerbewirtschaftungsplan betroffen sind, eine Ausfertigung des Nationalen Gewässerbewirtschaftungsplanes spätestens bis 22. März 2010 sowie aller aktualisierten Fassungen spätestens drei Monate nach deren Veröffentlichung zu übermitteln oder zugänglich zu machen.“
  * § 55o Abs 5 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat der Europäischen Kommission“
  * § 55o Abs 5 Z 1: „die vorläufige Bewertung des Hochwasserrisikos bis zum 22. März 2012, danach bis zum 22. März 2019 und im weiteren alle sechs Jahre,“
  * § 55o Abs 5 Z 2: „die Hochwassergefahrenkarten sowie die Hochwasserrisikokarten bis zum 22. März 2014 und im weiteren alle sechs Jahre sowie“
  * § 55o Abs 5 Z 3: „die Hochwasserrisikomanagementpläne bis zum 22. März 2016 und im weiteren alle sechs Jahre“
  * § 55o Abs 5 Schlussteil: „zur Verfügung zu stellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026. Justiz: `WRG §55c` bis `WRG §55f`, `WRG §55h`, `WRG §55i`, `WRG §55o`, je 0 Treffer. VwGH: `WRG 1959 §55c` (5 Treffer), `WRG 1959 §55f` (1), `WRG 1959 §55` (22, siehe `WRG.Planungsorgan55`). VfGH nicht abgefragt.

* **§ 55c Abs 4 Z 4, VwGH 2009/07/0038** (28. 1. 2010, `ECLI:AT:VWGH:2010:2009070038.X02`): »In § 55c Abs. 4 Z. 4 WRG 1959 ist - richtlinienkonform - normiert, dass die Veröffentlichung des ersten Nationalen Gewässerbewirtschaftungsplanes spätestens bis zum 22. Dezember 2009 zu erfolgen hat.« Der erste Planungszeitraum beginnt also 2009 (Annahme des Modells für die Folgezeiträume: am 22. Dezember).
* **§ 55c Abs 2, VwGH Ro 2014/07/0102** (22. 12. 2016, `ECLI:AT:VWGH:2016:RO2014070102.J01`): »Der Nationale Gewässerbewirtschaftungsplan (NGP) besteht aus deskriptiven (§ 55c Abs. 2 Z. 1, 2 und 5 WRG 1959) und normativen (§ 55c Abs. 2 Z. 3 und 4 WRG 1959) Teilen. An die deskriptiven Teile knüpfen sich unmittelbar keine rechtlichen Folgen. Sie sind jedoch für die Sachverhaltsfeststellung im wasserrechtlichen Bewilligungsverfahren von Bedeutung.« Zum Inhalt des Plans; das Modell rechnet den Inhalt nicht nach.
* **§§ 55c, 55f, VwGH Ro 2020/07/0004** (6. 5. 2024, `ECLI:AT:VWGH:2024:RO2020070004.J08`): »Ausgehend davon ist dann zu beurteilen, ob das beantragte Vorhaben in einem Widerspruch zu diesen Maßnahmen steht, etwa indem es solche be- oder verhindert bzw. deren Wirkungen mindert, insbesondere verzögert.« Zum Verbesserungsgebot bei Vorhaben (§ 104a, nicht Teil dieses Pakets).
* **§ 55c Abs 1, VwGH Ro 2020/07/0004** (6. 5. 2024, `ECLI:AT:VWGH:2024:RO2020070004.J03`): »Die gesetzlich normierten Umweltziele (für Oberflächengewässer insb. § 30a WRG 1959) sind überdies ganz allgemein als im öffentlichen Interesse gelegen anzusehen, sodass sie im Bewilligungsverfahren gemäß § 105 WRG 1959 zu berücksichtigen sind« Zur Anerkennung im öffentlichen Interesse (Abs 1 Satz 1), gerechnet wird sie nicht.
* **§ 55c Abs 2, VwGH Ro 2015/07/0044** (27. 4. 2017): derselbe Rechtssatz wie VwGH Ro 2014/07/0102 (oben).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚spätestens spätestens‘ (§ 55c Abs 4 Z 4):** Das Wort steht doppelt. BGBl I 2011/14 ersetzte in Z 4 die Wortfolge ‚bis zum 22. Dezember 2009‘ durch ‚spätestens bis zum Beginn des Zeitraums‘; das vorangehende ‚spätestens‘ blieb stehen. Ohne Folge für den Inhalt.
* **‚spätestens 2015‘ (§ 55f Abs 7):** Ein Jahr ohne Tag; das Modell nimmt den letzten Tag des Jahres als spätesten.

## Annahmen

* Ein Planungszeitraum beginnt am 22. Dezember (2009, 2015, dann alle sechs Jahre): Der Text nennt für die Aktualisierung den 22. Dezember 2015; dass er zugleich den Zeitraum beginnt, auf den sich der Plan bezieht, ist Annahme.
* Die Daten sind bloße Kalendertage; eine Verschiebung an freien Tagen wird nicht angenommen (Pflichten der Behörde, kein Fristenlauf gegen Einzelne).
* Ob Termine eingehalten wurden, prüft das Modell nicht.

## Befunde

* **Befund in Alltagssprache (`wrg_vorstufen_2027`):** Für den Planungszeitraum ab 22. Dezember 2027 sind der Zeitplan bis 22. Dezember 2024, der Überblick bis 22. Dezember 2025 und der Entwurf bis 22. Dezember 2026 fällig.
* **Befund in Alltagssprache (`wrg_naechste_termine_2026`):** Nach dem Stand vom 26. Dezember 2026 sind die nächsten Termine der Gewässerbewirtschaftungsplan 2027, die Hochwasserrisikomanagementpläne 2027, die Bewertung 2030 und die Karten 2031.

## Nicht modelliert

* Die Inhalte der Pläne und Programme (Aufzählungen, Umweltziele), die Aufträge an Ministerium und Landeshauptmann zu Bestandsaufnahme, Berichten und Abstimmung.

* @nicht-modelliert p55o/abs1: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55o/abs2: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55o/abs3/satz1: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55o/abs3/z1: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55o/abs3/z2: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55o/abs3/z3: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55o/abs3/z4: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55o/abs4: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55o/abs5/satz1: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55o/abs5/z1: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55o/abs5/z2: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55o/abs5/z3: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55o/abs5/s1: Berichts- und Koordinierungspflichten an die Europäische Kommission
* @nicht-modelliert p55f/abs1/satz1: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs1/satz2: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs2/satz1: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs2/z1: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs2/z2: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs3/satz1: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs3/satz2: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs4/satz1: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs4/satz2: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs4/z1: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs4/z2: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs4/z3: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs5: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs7/satz2: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs8/satz1: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs8/satz2: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs8/z1: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs8/z2: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs8/s1/satz1: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55f/abs8/s1/satz2: Aufstellung, Inhalt, Umsetzung und Überprüfung der Maßnahmenprogramme: Auftrag an Behörden ohne Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs1/satz1: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs1/z1: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs1/z2/satz1: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs1/z2/satz2: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs1/z2/lita: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs1/z2/litb: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs1/z2/litc: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs1/z2/s1: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs1/s1: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs2/satz1: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs2/satz2: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs2/lita: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs2/litb: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs2/litc: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55h/abs2/lite: Ist-Bestandsanalyse und Maßnahmenprogramme: Arbeits- und Verfahrensaufträge an Ministerium und Landeshauptmann, keine Rechtsfolge für Einzelne
* @nicht-modelliert p55i/abs1: Vorläufige Bewertung des Hochwasserrisikos: Auftrag und Inhaltsliste an das Ministerium
* @nicht-modelliert p55i/abs2/satz1: Vorläufige Bewertung des Hochwasserrisikos: Auftrag und Inhaltsliste an das Ministerium
* @nicht-modelliert p55i/abs2/satz2: Vorläufige Bewertung des Hochwasserrisikos: Auftrag und Inhaltsliste an das Ministerium
* @nicht-modelliert p55i/abs2/z1: Vorläufige Bewertung des Hochwasserrisikos: Auftrag und Inhaltsliste an das Ministerium
* @nicht-modelliert p55i/abs2/z2: Vorläufige Bewertung des Hochwasserrisikos: Auftrag und Inhaltsliste an das Ministerium
* @nicht-modelliert p55i/abs2/z3: Vorläufige Bewertung des Hochwasserrisikos: Auftrag und Inhaltsliste an das Ministerium
* @nicht-modelliert p55i/abs2/z4: Vorläufige Bewertung des Hochwasserrisikos: Auftrag und Inhaltsliste an das Ministerium
* @nicht-modelliert p55i/abs3/satz1: Vorläufige Bewertung des Hochwasserrisikos: Auftrag und Inhaltsliste an das Ministerium
* @nicht-modelliert p55i/abs3/satz2: Vorläufige Bewertung des Hochwasserrisikos: Auftrag und Inhaltsliste an das Ministerium
* @nicht-modelliert p55i/abs3/satz3: Vorläufige Bewertung des Hochwasserrisikos: Auftrag und Inhaltsliste an das Ministerium
* @nicht-modelliert p55c/abs1/satz1: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55c/abs1/satz2: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55c/abs1/satz3: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55c/abs1/satz4: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55c/abs1/satz5: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55c/abs2/satz1: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55c/abs2/z1: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55c/abs2/z2: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55c/abs2/z3: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55c/abs2/z4: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55c/abs2/z5: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55c/abs3/satz1: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55c/abs3/satz2: Inhalt, Erstellung und Aktualisierung des Nationalen Gewässerbewirtschaftungsplans: Inhaltsliste und Auftrag an das Bundesministerium
* @nicht-modelliert p55d/abs1/satz1: Inhalt des Registers bzw. Berichts im Plan, Auftrag an die Behörde
* @nicht-modelliert p55d/abs1/satz2: Inhalt des Registers bzw. Berichts im Plan, Auftrag an die Behörde
* @nicht-modelliert p55d/abs1/satz3: Inhalt des Registers bzw. Berichts im Plan, Auftrag an die Behörde
* @nicht-modelliert p55d/abs2: Inhalt des Registers bzw. Berichts im Plan, Auftrag an die Behörde
* @nicht-modelliert p55d/abs3: Inhalt des Registers bzw. Berichts im Plan, Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/satz1: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z1/satz1: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z1/lita: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z1/litb: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z1/s1: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z2: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z3: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z4/satz1: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z4/satz2: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z5: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z6: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z7: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z8: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z9/satz1: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z9/lita: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z9/litb: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z9/litc: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs1/z10: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs2/satz1: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs2/satz2: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs3/satz1: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs3/satz2: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs3/satz3: Inhalt der Maßnahmenprogramme (Aufzählung der Maßnahmen), Auftrag an die Behörde
* @nicht-modelliert p55e/abs4/satz1: Vorhaben, die die Vorgaben des Maßnahmenprogramms erfassen, brauchen eine Bewilligung oder Genehmigung nach §§ 9, 10, 32; welche Vorhaben erfasst sind, sagt erst das Programm, die Bewilligung rechnen die Module zu diesen Paragrafen
* @nicht-modelliert p55e/abs4/z1: Vorhaben, die die Vorgaben des Maßnahmenprogramms erfassen, brauchen eine Bewilligung oder Genehmigung nach §§ 9, 10, 32; welche Vorhaben erfasst sind, sagt erst das Programm, die Bewilligung rechnen die Module zu diesen Paragrafen
* @nicht-modelliert p55e/abs4/z2/satz1: Vorhaben, die die Vorgaben des Maßnahmenprogramms erfassen, brauchen eine Bewilligung oder Genehmigung nach §§ 9, 10, 32; welche Vorhaben erfasst sind, sagt erst das Programm, die Bewilligung rechnen die Module zu diesen Paragrafen
* @nicht-modelliert p55e/abs4/z2/satz2: Vorhaben, die die Vorgaben des Maßnahmenprogramms erfassen, brauchen eine Bewilligung oder Genehmigung nach §§ 9, 10, 32; welche Vorhaben erfasst sind, sagt erst das Programm, die Bewilligung rechnen die Module zu diesen Paragrafen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55c bis 55f, 55h, 55i, 55o WRG: Sechsjahreszyklus, Vorstufen, Verschlechterungsverbot, VwGH 2009/07/0038 | `wrg_vorstufen_2027`, `wrg_naechste_termine_2026`, `wrg_massnahmen_verschmutzung`

namespace AustrianLawLean.WRG.Planungszyklus55c

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die gemeinsame Funktion für die Sechsjahreszyklen: der `k`-te Termin nach dem ersten (`k = 0` ist der erste). -/
def sechsJahresTermin (erster : Datum) (k : Nat) : Datum := erster.plusJahre (6 * k)

/-- Der erste Termin ab `tag` (einschließlich). -/
def naechsterTermin (erster tag : Datum) : Datum :=
  let k := (tag.jahr - erster.jahr) / 6
  if Datum.le tag (sechsJahresTermin erster k) then sechsJahresTermin erster k else sechsJahresTermin erster (k + 1)

/-- § 55c Abs 5 WRG: Spätestens bis zu diesen Tagen ist der Nationale Gewässerbewirtschaftungsplan zu überprüfen und zu aktualisieren.
    @key p55c/abs5/satz1 -/
def ngpTermin (k : Nat) : Datum := sechsJahresTermin ⟨2015, 12, 22⟩ k

/-- § 55f Abs 7 Satz 1 WRG: Maßnahmenprogramme sind ‚spätestens 2015 und danach alle sechs Jahre‘ zu überprüfen; ohne Tag, angenommen der 31. Dezember.
    @key p55f/abs7/satz1 -/
def massnahmenpruefungTermin (k : Nat) : Datum := sechsJahresTermin ⟨2015, 12, 31⟩ k

/-- § 55i Abs 4 WRG: Überprüfung der vorläufigen Bewertung des Hochwasserrisikos.
    @key p55i/abs4 -/
def risikobewertungTermin (k : Nat) : Datum := sechsJahresTermin ⟨2018, 12, 22⟩ k

/-- Die Teilschritte der Planerstellung. -/
inductive Stufe where
  | zeitplan
  | ueberblick
  | entwurf
  | veroeffentlichung
  deriving DecidableEq, Repr

/-- Wie viele Jahre vor Beginn des Zeitraums die Stufe spätestens fällig ist. -/
def Stufe.jahreVorher : Stufe → Nat
  | .zeitplan => 3
  | .ueberblick => 2
  | .entwurf => 1
  | .veroeffentlichung => 0

/-- § 55c Abs 4 WRG: Bis wann die Stufe fällig ist, `beginn` der Beginn des Planungszeitraums. Die Abs 2 bis 4 gelten für die Aktualisierungen sinngemäß (Abs 5 Satz 2).
    Maßnahmenprogramme für Planungsräume sind spätestens ein Jahr vor Beginn zu erstellen (§ 55h Abs 3), eine Zusammenfassung der wichtigen Fragen zwei Jahre vorher (§ 55h Abs 2 lit d).
    @key p55c/abs4/satz1
    @key p55c/abs4/z1
    @key p55c/abs4/z2
    @key p55c/abs4/z3
    @key p55c/abs4/z4
    @key p55c/abs5/satz2
    @key p55h/abs2/litd
    @key p55h/abs3 -/
def vorstufeBis (beginn : Datum) (s : Stufe) : Datum := ⟨beginn.jahr - s.jahreVorher, beginn.monat, beginn.tag⟩

/-- § 55f Abs 7 Satz 3 WRG: Neue oder geänderte Maßnahmen sind innerhalb von drei Jahren, nachdem sie beschlossen wurden, umzusetzen.
    @key p55f/abs7/satz3 -/
def umsetzungBis (beschlossen : Datum) : Datum := beschlossen.plusJahre 3

/-- § 55f Abs 6 WRG: Ist die Durchführung des Maßnahmenprogramms mit dem Verschmutzungsverbot vereinbar? Sie darf nicht zu erhöhter Verschmutzung der Oberflächengewässer
    führen; das gilt nicht, wenn die Anforderung eine stärkere Verschmutzung der Umwelt insgesamt bewirken würde. `ja` sagt nur, dass Abs 6 nicht entgegensteht.
    @key p55f/abs6/satz1
    @key p55f/abs6/satz2 -/
def vereinbarMitAbs6 (fuehrtZuErhoehterVerschmutzung anforderungBewirkteStaerkereVerschmutzungInsgesamt : Wertung) : Wertung :=
  fuehrtZuErhoehterVerschmutzung.nicht.oder anforderungBewirkteStaerkereVerschmutzungInsgesamt

/-- Die Vorstufen für den Zeitraum ab 22. Dezember 2027. -/
theorem wrg_vorstufen_2027 :
    vorstufeBis (ngpTermin 2) .zeitplan = ⟨2024, 12, 22⟩ ∧ vorstufeBis (ngpTermin 2) .ueberblick = ⟨2025, 12, 22⟩ ∧
    vorstufeBis (ngpTermin 2) .entwurf = ⟨2026, 12, 22⟩ ∧ vorstufeBis (ngpTermin 2) .veroeffentlichung = ⟨2027, 12, 22⟩ := by
  decide

/-- Die nächsten Termine ab dem 26. Dezember 2026. -/
theorem wrg_naechste_termine_2026 :
    naechsterTermin ⟨2015, 12, 22⟩ ⟨2026, 12, 26⟩ = ⟨2027, 12, 22⟩ ∧ naechsterTermin ⟨2018, 12, 22⟩ ⟨2026, 12, 26⟩ = ⟨2030, 12, 22⟩ ∧
    naechsterTermin ⟨2019, 12, 22⟩ ⟨2026, 12, 26⟩ = ⟨2031, 12, 22⟩ ∧ naechsterTermin ⟨2021, 12, 22⟩ ⟨2026, 12, 26⟩ = ⟨2027, 12, 22⟩ := by
  decide

/-- Am Stichtag selbst ist er noch der nächste, am Tag danach der folgende. -/
theorem wrg_termin_grenze :
    naechsterTermin ⟨2015, 12, 22⟩ ⟨2027, 12, 22⟩ = ⟨2027, 12, 22⟩ ∧ naechsterTermin ⟨2015, 12, 22⟩ ⟨2027, 12, 23⟩ = ⟨2033, 12, 22⟩ ∧
    naechsterTermin ⟨2015, 12, 22⟩ ⟨2015, 1, 1⟩ = ⟨2015, 12, 22⟩ ∧ naechsterTermin ⟨2015, 12, 22⟩ ⟨2045, 1, 1⟩ = ⟨2045, 12, 22⟩ ∧ risikobewertungTermin 1 = ⟨2024, 12, 22⟩ ∧
    massnahmenpruefungTermin 1 = ⟨2021, 12, 31⟩ := by
  decide

/-- Drei Jahre ab Beschluss. -/
theorem wrg_umsetzung_drei_jahre :
    umsetzungBis ⟨2022, 4, 1⟩ = ⟨2025, 4, 1⟩ ∧ umsetzungBis ⟨2024, 2, 29⟩ = ⟨2027, 2, 28⟩ := by
  decide

/-- Erhöhte Verschmutzung ist verboten, außer die Anforderung würde insgesamt mehr verschmutzen. -/
theorem wrg_massnahmen_verschmutzung :
    vereinbarMitAbs6 .ja .nein = .nein ∧ vereinbarMitAbs6 .ja .ja = .ja ∧ vereinbarMitAbs6 .nein .nein = .ja ∧ vereinbarMitAbs6 .offen .ja = .ja ∧
    vereinbarMitAbs6 .offen .nein = .offen ∧ vereinbarMitAbs6 .ja .offen = .offen := by
  decide

end AustrianLawLean.WRG.Planungszyklus55c
