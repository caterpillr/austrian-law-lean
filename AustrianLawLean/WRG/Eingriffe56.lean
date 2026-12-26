import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# §§ 56 bis 59i WRG: Pumpversuche, gewässerkundliche Daten und Verzeichnisse

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 56 (`NOR12141185`), § 57 (`NOR40044133`), § 58 (`NOR12141186`), § 59 (`NOR40127563`), § 59a (`NOR40151495`), § 59b (`NOR40044136`), § 59c (`NOR40127564`), § 59d (`NOR40044138`), § 59e (`NOR40080283`), § 59f (`NOR40080284`), § 59g (`NOR40080285`), § 59h (`NOR40044142`), § 59i (`NOR40127565`).

Zitate:
* **§ 56 WRG:**
  * § 56 Abs 1: „Vorübergehende Eingriffe in den Wasserhaushalt, wie zum Beispiel Pumpversuche oder wasserbauliche und wasserwirtschaftliche Versuche in der freien Natur, bedürfen einer Bewilligung der Wasserrechtsbehörde, wenn eine Beeinträchtigung öffentlicher Interessen oder eine Verletzung bestehender Rechte (§ 12) zu befürchten ist.“
  * § 56 Abs 2: „Im übrigen finden darauf alle Bestimmungen dieses Bundesgesetzes, die für Wasserbenutzungsanlagen gelten, einschließlich der Bestimmungen über die Zwangsrechte sinngemäß Anwendung.“
* **§ 57 WRG:**
  * § 57 Abs 1: „Wer neben den staatlichen gewässerkundlichen Einrichtungen selbst solche Einrichtungen aufstellen, verwenden, abändern oder entfernen will, hat diese Absicht, sofern sie nicht einer wasserrechtlichen Bewilligung nach § 38 unterliegt, dem Landeshauptmann anzuzeigen.“
  * § 57 Abs 2: „Für gewässerkundliche Einrichtungen können nach den Bestimmungen des achten Abschnittes dieses Bundesgesetzes Zwangsrechte eingeräumt werden.“
  * § 57 Abs 3: „Als gewässerkundliche Einrichtungen gelten alle Meßgeräte und Einrichtungen, die der ständigen Beobachtung von Niederschlägen, Verdunstung und Temperatur, von Wasserständen und Abflußvorgängen in stehenden und fließenden Gewässern, von Geschiebe- und Schwebstofführung, Eisbildung und Gewässerbeschaffenheit (§§ 30, 33d und 33f) sowie der sie beeinflussenden oder durch sie ausgelösten Nebenerscheinungen dienen.“
  * § 57 Abs 4 Satz 1: „Die Aufstellung, Ausstattung, Wartung und Verwendung gewässerkundlicher Einrichtungen, die Art der Beobachtung sowie die Bearbeitung und Mitteilung von Beobachtungsergebnissen hat in einer Weise zu erfolgen, daß außer dem jeweils im einzelnen beabsichtigten Zweck auch eine allgemeine Auswertungsmöglichkeit und Vergleichbarkeit gegeben ist.“
  * § 57 Abs 4 Satz 2: „Hierüber kann der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft durch Verordnung nähere Vorschriften erlassen, die auch die Anbringung von Hochwassermarken und die Meldung von Schäden an gewässerkundlichen Einrichtungen regeln können.“
* **§ 58 WRG:**
  * § 58 Abs 1 Satz 1: „Die Wasserberechtigten sind auf Verlangen des Landeshauptmannes in zumutbarem Umfange zu gewässerkundlichen Beobachtungen und Messungen oder zur Aufstellung, Instandhaltung und Bedienung gewässerkundlicher Einrichtungen sowie zur Bekanntgabe von Beobachtungs- und Meßergebnissen verpflichtet.“
  * § 58 Abs 1 Satz 2: „Auch kann die Verpflichtung zur Erstattung oder Weitergabe von Hochwassernachrichten auferlegt werden.“
  * § 58 Abs 2: „Ebenso können die Wasserberechtigten durch Bescheid verhalten werden, Beobachtungen, Messungen und sonstige Maßnahmen zu dulden und zu unterstützen, die zur Förderung Gewässerkunde auf ihren Grundstücken und Anlagen ausgeführt werden.“
  * § 58 Abs 3: „Soweit den Wasserberechtigten aus Verfügungen gemäß Abs. 2 besondere Aufwendungen oder Nachteile erwachsen, finden die Bestimmungen des § 72 Abs. 2 sinngemäß Anwendung.“
  * § 58 Abs 4 Satz 1: „Die Wasserberechtigten haben den behördlichen Organen Einsicht in vorhandenes gewässerkundliches Material zu gewähren.“
  * § 58 Abs 4 Satz 2: „Dieses Material darf nur dann veröffentlicht oder von Dritten verwendet werden, wenn die Wasserberechtigten keine begründeten Einwendungen dagegen geltend machen.“
* **§ 59 WRG:**
  * § 59 Abs 1 Satz 1: „Zur Erfassung der für die wasserwirtschaftliche Planung erforderlichen Planungsgrundlagen ist beim Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft ein nach Flusseinzugsgebieten, Planungsräumen und Sachgebieten gegliedertes Wasserinformationssystem Austria zu führen, in dem die für die wasserwirtschaftliche Planung bedeutsamen Gegebenheiten verfügbar zu halten sind.“
  * § 59 Abs 1 Satz 2: „Es dient als Übersicht über die maßgeblichen wasserwirtschaftlichen Verhältnisse im Bundesgebiet, insbesondere zur Erstellung der (internationalen) Bewirtschaftungspläne einschließlich der Maßnahmenprogramme sowie als Grundlage für die Erfüllung gemeinschaftsrechtlicher Berichtspflichten.“
  * § 59 Abs 1 Satz 3: „Im Wasserinformationssystem Austria sind der jeweils gültige Nationale Gewässerbewirtschaftungsplan sowie der Hochwasserrisikomanagementplan und die diesen Planungen ihm zugrunde liegenden Hintergrundinformationen verfügbar zu machen.“
  * § 59 Abs 2: „Es hat unter Bedachtnahme auf die wesentlichen Nutzungen und Entwicklungsmöglichkeiten zusammenhängende Angaben über die wasserwirtschaftlichen Grundlagen einschließlich der in Betracht kommenden klimatischen und geologischen Verhältnisse, über den Wasserhaushalt, die Beschaffenheit der Oberflächenwasser- und Grundwasserkörper, über Wassernutzungen, insbesondere Wasserentnahmen, die Wasserversorgung und Abwasserbeseitigung, die Wasserkraftnutzung sowie über wasserbauliche Maßnahmen und Maßnahmen zum Schutz vor Naturgefahren, über Hochwassergefahren und Hochwasserrisiken, über Auswirkungen auf den Zustand der Gewässer sowie über eine ökonomische Darstellung wesentlicher Wassernutzungen zu enthalten.“
  * § 59 Abs 3 Satz 1: „Das Wasserinformationssystem Austria dient der Erstellung von Karten, Tabellen und Texten, insbesondere für folgende Zwecke:“
  * § 59 Abs 3 Z 1: „Überwachung des Gewässerzustandes einschließlich der Datenbestände;“
  * § 59 Abs 3 Z 2: „Darstellung der Merkmale der Flussgebietseinheit, der Planungsräume;“
  * § 59 Abs 3 Z 3: „Überblick über signifikante Belastungen (§ 59a);“
  * § 59 Abs 3 Z 4: „Analyse der Auswirkungen menschlicher Tätigkeiten auf den Zustand der Oberflächengewässer und des Grundwassers auf Grundlage der bekannten signifikanten Belastungen einschließlich jener Fälle, in denen Vorhaben gemäß § 104a positiv beurteilt wurden, sowie die gemäß § 104a getroffenen Maßnahmen;“
  * § 59 Abs 3 Z 5: „wirtschaftliche Analyse der Wassernutzungen;“
  * § 59 Abs 3 Z 6: „Erstellung eines Kataloges möglicher Maßnahmen und deren Kosten (§ 55e Abs. 3) als Grundlage für die Erstellung kosteneffizienter Maßnahmenprogramme;“
  * § 59 Abs 3 Z 7: „vorläufige Bewertung des Hochwasserrisikos;“
  * § 59 Abs 3 Z 8: „Bestimmung der Gebiete mit potenziellem signifikantem Hochwasserrisiko;“
  * § 59 Abs 3 Z 9: „Hochwassergefahrenkarten und Hochwasserrisikokarten und“
  * § 59 Abs 3 Z 10: „Hochwasserrisikomanagementpläne.“
  * § 59 Abs 3 Schlussteil Satz 1: „Demgemäß ist das Wasserinformationssystem Austria entsprechend den Z 1 bis 10 zu strukturieren.“
  * § 59 Abs 3 Schlussteil Satz 2: „Eine weitere Untergliederung hat entsprechend den Vorgaben des Anhangs II der RL 2000/60/EG zu erfolgen.“
  * § 59 Abs 3 Schlussteil Satz 3: „Für die Zwecke des Abs. 1 kann der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft mit Verordnung die näheren Bestimmungen über die Einrichtung (Inhalte, Datenstruktur und Datenformate, Schnittstellendefinitionen, Datenverwendung) des Wasserinformationssystems Austria erlassen.“
  * § 59 Abs 4 Satz 1: „Der Zugang zu Daten des Wasserinformationssystems Austria steht jedermann nach Maßgabe des Umweltinformationsgesetzes (UIG) und des Datenschutzgesetzes 2000 (DSG 2000) frei.“
  * § 59 Abs 4 Satz 2: „Durch die Darstellung im Wasserinformationssystem Austria werden weder Pflichten noch Rechte begründet.“
  * § 59 Abs 4 Satz 3: „Durch Verwendung von Daten aus dem Wasserinformationssystem Austria dürfen schutzwürdige Interessen Betroffener nicht verletzt werden.“
  * § 59 Abs 5 Satz 1: „Die Führung des Wasserinformationssystems Austria obliegt dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft.“
  * § 59 Abs 5 Satz 2: „Er kann sich insbesondere bei der Einrichtung und beim Management des Wasserinformationssystems Austria eines Dienstleisters oder anderer geeigneter Stellen bedienen.“
  * § 59 Abs 6: „Für die Führung des Wasserinformationssystems Austria sind in erster Linie gesetzliche Regelwerke, Publikationen, die amtlichen Ergebnisse der Beobachtungen gemäß dem siebenten Abschnitt, das elektronische Register gemäß § 59a, Daten der wasserwirtschaftlichen Dienststellen beim Landeshauptmann, insbesondere der wasserwirtschaftlichen Planung, Daten der via donau, des Bundesamtes für Wasserwirtschaft und seiner Institute, der AGES, des Umweltbundesamtes sowie des forsttechnischen Dienstes der Wildbach- und Lawinenverbauung heranzuziehen und in fachgemäßer Weise zu verwerten.“
  * § 59 Abs 7 Satz 1: „Die mit der Abwicklung der Förderung gemäß UFG betrauten Stellen, andere Stellen, bei denen in Wahrnehmung von bundes- oder landesgesetzlich übertragenen Aufgaben oder in Vollziehung unmittelbar anwendbarer gemeinschaftsrechtlicher Vorschriften solche Daten angefallen sind, Unternehmungen von besonderer Bedeutung (Energieversorgungsunternehmen, Wasserversorgungsunternehmen, Industrien Betreiber von Infrastruktureinrichtungen und dergleichen) haben dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft über Ersuchen die für die Bestandsaufnahme und für die in Abs. 3 angeführten Zwecke erforderlichen Daten zur Verfügung zu stellen.“
  * § 59 Abs 7 Satz 2: „Eine derartige Verpflichtung besteht jedenfalls hinsichtlich jener Daten, die diese Stellen in Erfüllung gemeinschaftsrechtlicher Berichtspflichten bereitzuhalten haben.“
  * § 59 Abs 8 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat nach Anhörung der Landeshauptmänner bis zum 22. Dezember 2004 im Wasserinformationssystem Austria einen Datenverbund zum Austausch und zur gemeinsamen Nutzung von wasserwirtschaftlichen Daten, die nach diesem Bundesgesetz von Gebietskörperschaften oder Wassernutzern als Wasserberechtigte oder Anlageninhaber/betreiber kontinuierlich zu erfassen sind, unter bestmöglicher Nutzung bestehender Stellen einzurichten und zu betreiben.“
  * § 59 Abs 8 Satz 2: „Der Landeshauptmann hat Zugriff auf die von ihm übertragenen Daten sowie ein Recht auf Einsicht in die im Wasserinformationssystem Austria vorliegenden Daten, welche für die jeweiligen Arbeiten zur Erstellung der Nationalen Gewässerbewirtschaftungspläne und Maßnahmenprogramme in seinem Verwaltungsgebiet innerhalb eines Planungsraumes eine wesentliche Voraussetzung für die Wahrnehmung dieser Aufgaben darstellen.“
  * § 59 Abs 9 Satz 1: „Die Daten sind Teil des Wasserinformationssystems Austria, insbesondere des elektronischen Registers (§ 59a), wobei sich Art, Ausmaß und Format der Daten nach den Vorgaben für diese bestimmt.“
  * § 59 Abs 9 Satz 2: „Die in den Datenverbund eingebrachten Daten sind bei Änderungen kontinuierlich durch die Datenverantwortlichen nachzuführen.“
* **§ 59a WRG:**
  * § 59a Abs 1 Satz 1: „Soweit dies zur Erstellung der Nationalen Gewässerbewirtschaftungspläne und Maßnahmenprogramme sowie der Erfüllung gemeinschaftsrechtlicher Berichtspflichten, insbesondere der Richtlinien 2000/60/EG, 91/271/EWG, 91/676/EWG und der Richtlinie 2010/75/EU erforderlich ist, ist beim Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft im Wasserinformationssystem Austria ein Register zu erstellen, in dem alle wesentlichen Belastungen der Oberflächenwasser- und Grundwasserkörper und erforderlichenfalls deren Auswirkungen auf diese erfasst werden.“
  * § 59a Abs 1 Satz 2: „Das Register ist ein räumlich nach Planungsräumen abrufbares Verzeichnis über die Art und das Ausmaß von signifikanten anthropogenen Belastungen, denen Gewässer unterliegen können.“
  * § 59a Abs 1 Satz 3: „Das Register wird als elektronische Datenbank geführt.“
  * § 59a Abs 1 Satz 4: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann sich bei der Einrichtung und Führung des Registers eines Dienstleisters oder einer geeigneten Stelle bedienen.“
  * § 59a Abs 2 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat mit Verordnung nähere Vorschriften über Inhalt und Umfang des Registers festzulegen bezüglich“
  * § 59a Abs 2 Z 1: „der für die Aufnahme in das Register relevanten Schwellenwerte und Kriterien;“
  * § 59a Abs 2 Z 2: „der geografischen Daten von Belastungen wie zB Koordinaten von Entnahme- oder Einleitungsstellen an Gewässern, Längen von Pflichtwasser- oder Belastungsstrecken, Standorte von Kraftwerken, Wehren und dergleichen;“
  * § 59a Abs 2 Z 3: „wasserwirtschaftlicher Daten wie zB entnommene Wassermengen, Verwendungszweck, verbleibende Pflichtwassermengen, eingeleitete (Ab-)Wassermengen, installierte Produktionskapazitäten, Arten und Mengen eingesetzter Roh-, Arbeits- und Hilfsstoffe, Ausbaumengen von Kraftwerken, Art und Umfang der wasserbaulichen Maßnahmen und dergleichen;“
  * § 59a Abs 2 Z 4: „chemischer Daten wie zB Zusammensetzung des aus einem Gewässer entnommenen Wassers oder des in ein Gewässer eingeleiteten Abwassers an Hand der maßgeblichen Beschaffenheitsparameter gemäß dem zugrundeliegenden Bewilligungsbescheid, tatsächliche Jahresfrachten maßgeblicher Abwasserinhaltsstoffe;“
  * § 59a Abs 2 Z 5: „der Daten aus der Überwachung der von Belastungen und Auswirkungen betroffenen Gewässer mittels physikalischer, chemischer und biologischer Parameter.“
  * § 59a Abs 2 Schlussteil: „Hinsichtlich der Dateninhalte und des Datenumfanges für Daten aus dem Bereich der gewerblichen Betriebe und der E-Wirtschaft ist das Einvernehmen mit dem Bundesminister für Wirtschaft und Arbeit herzustellen.“
  * § 59a Abs 3 Satz 1: „Soweit dies zur Erstellung des Registers der Belastungen und Auswirkungen erforderlich ist, hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft auf alle bei Behörden vorhandenen wasserbezogenen Daten (insbesondere Wasserbuchdaten) zurückzugreifen.“
  * § 59a Abs 3 Satz 2: „Soweit erforderlich haben die Wasserberechtigten und Anlagenbetreiber der Behörde auf Verlangen Auskünfte über vorhandene Messergebnisse sowie über vorhandene Daten bezüglich Emissionen, Eingriffe in die Hydromorphologie und Immissionen gemäß Abs. 2 zu erteilen.“
  * § 59a Abs 4 Satz 1: „Zur Erfüllung der Verpflichtungen gemäß Abs. 1, die nicht auf Grund von Bescheiden oder von vorliegenden Angaben abgedeckt werden können, hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft mit Verordnung nähere Festlegungen über vom Wasserberechtigten oder Anlageninhaber bereitzustellende Daten bezüglich Emissionen, Eingriffen in die Hydromorphologie und allenfalls vorhandene Immissionsdaten zu treffen, insbesondere über“
  * § 59a Abs 4 Z 1: „Stoffe oder Parameter, für die Daten bezüglich Emissionen, Eingriffen in die Hydromorphologie und Immissionen bereitzustellen sind;“
  * § 59a Abs 4 Z 2: „Methodenvorschriften zur Ermittlung sowie über die Bewertung und Auswertung der Daten gemäß Z 1;“
  * § 59a Abs 4 Z 3: „Häufigkeiten der Datenerhebung gemäß Z 1;“
  * § 59a Abs 4 Z 4: „Wasserentnahmen;“
  * § 59a Abs 4 Z 5: „Datenformate;“
  * § 59a Abs 4 Z 6: „Termine und Fristen betreffend die Durchführung der Datenerhebungen und ihre Auswertungen.“
  * § 59a Abs 4 Schlussteil: „Die bereitzustellenden Daten bezüglich Emissionen, Eingriffen in die Hydromorphologie und Immissionen sind vom Wasserberechtigten oder Anlageninhaber in das Register auf elektronischem Wege oder in anderer geeigneter Weise einzuspeisen.“
  * § 59a Abs 5 Satz 1: „Bevor eine Verpflichtung des Wasserberechtigten oder Anlageninhabers gemäß Abs. 4 besteht, seine Daten an das Register zu übermitteln, hat“
  * § 59a Abs 5 Z 1: „der Landeshauptmann die wasserwirtschaftlichen Stammdaten gemäß § 124 in das Register zu übertragen;“
  * § 59a Abs 5 Z 2: „der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft diese Daten durch die in seinen Dienststellen verfügbaren Daten zu ergänzen.“
  * § 59a Abs 5 Schlussteil: „Diese Daten sind dem Wasserberechtigten in einem Formblatt zur Verfügung zu stellen.“
  * § 59a Abs 6 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat das Verfügungsrecht über alle im Register gespeicherten Daten.“
  * § 59a Abs 6 Satz 2: „Der Landeshauptmann hat Zugriff auf die von ihm übertragenen Daten sowie ein Recht auf Einsicht in die im Register vorliegenden Daten, welche für die jeweiligen Arbeiten zur Erstellung der Nationalen Gewässerbewirtschaftungspläne und Maßnahmenprogramme in seinem Verwaltungsgebiet innerhalb eines Planungsraumes eine wesentliche Voraussetzung für die Wahrnehmung dieser Aufgaben darstellen.“
* **§ 59b WRG:**
  * § 59b Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat bis spätestens 22. Dezember 2004 im Rahmen des Wasserinformationssystems Austria (§ 59), gegliedert nach Planungsräumen, ein Verzeichnis der Schutzgebiete zu erstellen, regelmäßig zu überarbeiten und zu aktualisieren (§ 59 Abs. 9).“
  * § 59b Satz 2: „Dieses Verzeichnis enthält“
  * § 59b Z 1: „Oberflächenwasser- und Grundwasserkörper, die für die Entnahme von Wasser für den menschlichen Gebrauch genutzt werden und die durchschnittlich mehr als 10 m 3 täglich liefern oder mehr als 50 Personen bedienen oder für eine solche künftige Nutzung bestimmt sind, sowie gemäß §§ 34, 35 als Wasserschutzgebiete ausgewiesene Gebiete;“
  * § 59b Z 2: „Gebiete, die auf Grund gemeinschaftsrechtlicher Vorschriften zum Schutz wirtschaftlich bedeutender aquatischer Arten ausgewiesen wurden;“
  * § 59b Z 3: „Gebiete, die auf Grund von landesgesetzlichen Bestimmungen in Umsetzung der Richtlinie (EWG) Nr. 92/43 zur Erhaltung der natürlichen Lebensräume sowie der wildlebenden Tiere und Pflanzen, ABl. Nr. L 206 vom 22. Juli 1992, S 7 und der Richtlinie (EWG) Nr. 79/409 über die Erhaltung der wildlebenden Vogelarten, ABl. Nr. L 103 vom 25. April 1979, S 1 ausgewiesen wurden, sofern die Erhaltung oder Verbesserung des Wasserzustandes einen wichtigen Faktor für diesen Schutz darstellt.“
  * § 59b Z 4: „nährstoffsensible Gebiete, sofern sie gemäß Richtlinie (EWG) Nr. 91/271 über die Behandlung von kommunalem Abwasser, ABl. Nr. L 135 vom 30. Mai 1991, S 40 als empfindliche Gebiete bzw. gemäß Richtlinie (EWG) Nr. 91/676 über den Schutz der Gewässer vor Verunreinigung durch Nitrat aus landwirtschaftlichen Quellen, ABl. Nr. L 375 vom 31. Dezember 1991, S 1 als gefährdete Gebiete ausgewiesen wurden;“
  * § 59b Z 5: „Gewässer, die im Rahmen des Bäderhygienegesetzes in Umsetzung der RL 76/160/EWG ausgewiesen wurden.“
* **§ 59c WRG:**
  * § 59c Abs 1 Satz 1: „Zur Erhebung des Zustandes von Gewässern ist ein Überwachungsnetz entsprechend den nachfolgenden Bestimmungen zu errichten.“
  * § 59c Abs 1 Satz 2: „Das Überwachungsnetz ist so auszulegen, dass sich daraus ein kohärenter und umfassender Überblick über“
  * § 59c Abs 1 Z 1: „den ökologischen und chemischen Zustand der Oberflächengewässer gewinnen lässt und die Oberflächenwasserkörper entsprechend Anhang C in fünf Klassen eingeteilt werden können;“
  * § 59c Abs 1 Z 2: „den mengenmäßigen und chemischen Zustand des Grundwassers gewinnen lässt.“
  * § 59c Abs 2 Satz 1: „Das Basisnetz für die Erhebung des Wasserkreislaufes ist so auszulegen, dass“
  * § 59c Abs 2 Z 1: „sich eine detaillierte Wasserbilanz ermitteln lässt und“
  * § 59c Abs 2 Z 2: „jedenfalls die Anforderungen an ein quantitatives Überwachungsnetz gemäß Abs. 1 abgedeckt werden können.“
  * § 59c Abs 3 Satz 1: „Die Erhebung des Wasserkreislaufes (Abs. 2) hat sich auf das Oberflächengewässer, das Grundwasser und die Quellen, den Niederschlag, die Verdunstung und die Feststoffe in den Gewässern hinsichtlich Verteilung nach Menge und Dauer, die Temperatur von Luft und Wasser, die Eisbildung in den Gewässern und im Hochgebirge sowie auf die den Wasserkreislauf beeinflussenden oder durch ihn ausgelösten Nebenerscheinungen zu beziehen.“
  * § 59c Abs 3 Satz 2: „Vorbehaltlich der in §§ 59e Abs. 2 und 3 sowie 59f Abs. 2 und 3 getroffenen Regelungen hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft durch Verordnung (Wasserkreislauferhebungsverordnung – WKEV):“
  * § 59c Abs 3 Z 1: „Art, Umfang und örtlichen Bereich der durchzuführenden Beobachtungen und Messungen zu bestimmen;“
  * § 59c Abs 3 Z 2: „sofern es im Interesse bestimmter wasserwirtschaftlicher Ziele oder zur Erprobung neuer Geräte oder Verfahren erforderlich ist, in bestimmten örtlichen Bereichen (Planungsräumen) Beobachtungen und Messungen mit weiteren staatlichen gewässerkundlichen Einrichtungen vorzuschreiben.“
  * § 59c Abs 4: „Soweit die Wasserkreislauferhebungsverordnung den Wirkungsbereich der via donau berührt, bedarf sie hinsichtlich der in Abs. 3 Z 1 und 2 genannten Kriterien des Einvernehmens mit dem Bundesminister für Verkehr, Industrie und Technologie.“
* **§ 59d WRG:**
  * § 59d Abs 1 Satz 1: „Für jeden Zeitraum, für den ein Nationaler Gewässerbewirtschaftungsplan (§ 55c) erlassen wird, ist auf der Grundlage der Analyse der Eigenschaften (§ 59) und der Belastungsregister (§§ 59, 59a) ein Programm für die überblicksweise Überwachung (§ 59e) und für die operative Überwachung (§ 59f) zu erstellen.“
  * § 59d Abs 1 Satz 2: „In den in § 59g genannten Fällen können Überwachungsprogramme zu Ermittlungszwecken erstellt werden.“
  * § 59d Abs 2 Satz 1: „Überwachungsprogramme für Oberflächengewässer haben jene Parameter, die für die Beschreibung jeder relevanten Qualitätskomponente eines Oberflächenwasserkörpers oder einer Gruppe von Oberflächenwasserkörpern kennzeichnend sind, zu umfassen.“
  * § 59d Abs 2 Satz 2: „Bei der Auswahl der Parameter für die biologischen Qualitätskomponenten ist das geeignete Klassifizierungsniveau zu ermitteln, das für das Erreichen einer angemessenen Zuverlässigkeit und Genauigkeit bei der Klassifizierung der Qualitätskomponenten erforderlich ist.“
  * § 59d Abs 2 Satz 3: „Es sind Schätzungen hinsichtlich des in den Überwachungsprogrammen vorgesehenen Grads der Zuverlässigkeit und Genauigkeit durchzuführen; diese sind in den Nationalen Gewässerbewirtschaftungsplan (§ 55c) aufzunehmen.“
  * § 59d Abs 3: „Überwachungsprogramme für Grundwasser haben jene Parameter zu umfassen, mit denen eine Beschreibung des mengenmäßigen und chemischen Zustandes der Grundwasserkörper oder der Gruppen von Grundwasserkörpern vorgenommen und das Vorhandensein langfristiger Trends anthropogener Einwirkungen festgestellt werden kann.“
* **§ 59e WRG:**
  * § 59e Abs 1 Satz 1: „Ziel der überblicksweisen Überwachung ist die Bereitstellung von Informationen betreffend“
  * § 59e Abs 1 Z 1: „Ergänzung und Validierung des Verfahrens zur Beurteilung der Auswirkungen von signifikanten anthropogenen Belastungen (§§ 59, 59a);“
  * § 59e Abs 1 Z 2: „wirksame und effiziente Gestaltung künftiger Überwachungsprogramme;“
  * § 59e Abs 1 Z 3: „Bewertung der langfristigen Veränderungen der natürlichen Gegebenheiten und“
  * § 59e Abs 1 Z 4: „Bewertung der langfristigen Veränderungen auf Grund ausgedehnter menschlicher Tätigkeiten.“
  * § 59e Abs 1 Schlussteil: „Die Ergebnisse der überblicksweisen Überwachung werden in Verbindung mit vorhandenen und gesammelten Informationen, insbesondere Daten zur Beurteilung der Auswirkungen von signifikanten anthropogenen Belastungen (Z 1), überprüft und verwendet, um die Überwachungsprogramme im Nationalen Gewässerbewirtschaftungsplan (§ 55c) zu überprüfen und erforderlichenfalls weiterzuentwickeln.“
  * § 59e Abs 2 Satz 1: „Für die überblicksweise Überwachung hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft mit Verordnung“
  * § 59e Abs 2 Z 1 Satz 1: „Messstellen an einer ausreichenden Zahl von Oberflächenwasserkörpern oder Gruppen von Oberflächenwasserkörpern einzurichten, die eine Bewertung des Gesamtzustandes der Oberflächengewässer in jedem Planungsraum der Flussgebietseinheit gewährleisten.“
  * § 59e Abs 2 Z 1 Satz 2: „Bei der Auswahl der betreffenden Oberflächenwasserkörper ist darauf zu achten, dass die Überwachung durchgeführt wird,“
  * § 59e Abs 2 Z 1 lit a: „an Stellen, an denen der Abfluss bezogen auf den gesamten Planungsraum beziehungsweise die Flussgebietseinheit bedeutend ist; dies schließt Stellen an großen Flüssen ein, an denen das Einzugsgebiet jedenfalls größer als 2 500 km 2 ist,“
  * § 59e Abs 2 Z 1 lit b: „an Stellen in bedeutenden stehenden Gewässern, soweit das Volumen des vorhandenen Wassers für die Flussgebietseinheit oder den Planungsraum, insbesondere größere Seen und Sammelbecken, kennzeichnend ist,“
  * § 59e Abs 2 Z 1 lit c: „an Stellen in bedeutenden Oberflächenwasserkörpern, die sich über die Grenzen eines Mitgliedstaates hinaus erstrecken sowie bedeutenden Oberflächenwasserkörpern, die der kontinuierlichen Dokumentation des Gewässerzustandes dienen,“
  * § 59e Abs 2 Z 1 lit d: „an Stellen, die entsprechend der Entscheidung 77/795/EWG über den Informationsaustausch ausgewiesen werden;“
  * § 59e Abs 2 Z 2 Satz 1: „Messstellen an allen Grundwasserkörpern sowie Gruppen von Grundwasserkörpern einzurichten, die eine Bewertung des Gesamtzustandes der Grundwasserkörper in jedem Planungsraum der Flussgebietseinheit gewährleisten.“
  * § 59e Abs 2 Z 2 Satz 2: „Bei der Auswahl der Messstellen und ihrer Anzahl ist insbesondere zu beachten, dass“
  * § 59e Abs 2 Z 2 lit a: „Grundwasser(teil)körper, für die entsprechend der Bestandsaufnahme (§ 55d) ein Risiko für die Verfehlung der Umweltziele besteht, sowie“
  * § 59e Abs 2 Z 2 lit b: „Grundwasserkörper, die an die Grenzen eines anderen Mitgliedstaates anschließen,“
  * § 59e Abs 2 Z 2 Schlussteil: „erfasst werden;“
  * § 59e Abs 2 Z 3 Satz 1: „für die Zwecke des Nationalen Gewässerbewirtschaftungsplanes (§ 55c) an jeder Überwachungsstelle für einen Zeitraum von zumindest einem Jahr für die überblicksweise Überwachung Parameter festzulegen.“
  * § 59e Abs 2 Z 3 Satz 2: „Das sind insbesondere“
  * § 59e Abs 2 Z 3 lit a: „für Oberflächenwasserkörper jene Parameter, die für alle biologischen Qualitätskomponenten kennzeichnend sind,“
  * § 59e Abs 2 Z 3 lit b: „für Oberflächenwasserkörper jene Parameter, die für alle hydromorphologischen Qualitätskomponenten kennzeichnend sind,“
  * § 59e Abs 2 Z 3 lit c: „für Oberflächenwasser- und Grundwasserkörper jene Parameter, die für alle allgemeinen physikalisch-chemischen Qualitätskomponenten kennzeichnend sind,“
  * § 59e Abs 2 Z 3 lit d: „für Oberflächenwasser- und Grundwasserkörper Schadstoffe der Liste prioritärer Stoffe, die eingeleitet werden, und“
  * § 59e Abs 2 Z 3 lit e: „für Oberflächenwasser- und Grundwasserkörper andere Schadstoffe, die in signifikanten Mengen eingeleitet werden.“
  * § 59e Abs 2 Z 3 Schlussteil Satz 1: „Die Vorgangsweise kann für Oberflächenwasserkörper dann entfallen, wenn die vorangegangene überblicksweise Überwachung ergeben hat, dass der betreffende Oberflächenwasserkörper einen guten Zustand erreicht hat und bei der Überprüfung der Auswirkungen menschlicher Tätigkeiten (§§ 59, 59a) keine Änderungen der Auswirkungen auf den Oberflächenwasserkörper nachgewiesen worden sind.“
  * § 59e Abs 2 Z 3 Schlussteil Satz 2: „In diesen Fällen ist im Rahmen jedes dritten Nationalen Gewässerbewirtschaftungsplanes (§ 55c) eine überblicksweise Überwachung durchzuführen.“
  * § 59e Abs 2 Z 4: „Der den Zeitraum der überblicksweisen Überwachung Frequenzen zur Überwachung der biologischen, der hydromorphologischen und der physikalisch-chemischen Parameter.“
  * § 59e Abs 3 Satz 1: „Verordnungen gemäß Abs. 2 können ferner enthalten:“
  * § 59e Abs 3 Z 1: „Methoden und Verfahren für die Probenahme und -analyse sowie die Auswertung der Ergebnisse;“
  * § 59e Abs 3 Z 2: „Angaben über die Errichtung und Ausstattung von Messstellen sowie von gewässerkundlichen Einrichtungen.“
* **§ 59f WRG:**
  * § 59f Abs 1 Satz 1: „Ziel der operativen Überwachung ist“
  * § 59f Abs 1 Z 1: „den Zustand jener Oberflächenwassser- und Grundwasserkörper zu bestimmen, bei denen festgestellt wird, dass sie entsprechend den Ergebnissen der Ist-Bestandsanalyse die für sie geltenden Umweltziele möglicherweise nicht erreichen und“
  * § 59f Abs 1 Z 2: „alle auf die Maßnahmenprogramme zurückgehenden Veränderungen am Zustand derartiger Oberflächenwasser- und Grundwasserkörper zu bewerten;“
  * § 59f Abs 1 Z 3: „Bestimmung des Gewässerzustandes im Hinblick auf bilaterale Verpflichtungen;“
  * § 59f Abs 1 Z 4: „kontinuierliche Dokumentation des Gewässerzustandes bedeutender Oberflächenwasserkörper;“
  * § 59f Abs 1 Z 5: „für Grundwasserkörper und Gruppen von Grundwasserkörpern das Vorhandensein langfristiger Trends anthropogener Einwirkungen festzustellen.“
  * § 59f Abs 1 Schlussteil: „Das operative Überwachungsprogramm kann während der Geltungsdauer des Nationalen Gewässerbewirtschaftungsplanes (§ 55c) geändert werden (zB Festlegung geringerer Überwachungsfrequenzen), wenn im Planungsprozess anhand von Ergebnissen und Informationen im Rahmen des Wasserinformationssystems Austria festgestellt wird, dass es sich um eine nicht signifikante Auswirkung handelt oder die relevante Belastung aufgehört hat.“
  * § 59f Abs 2 Satz 1: „Für die Durchführung der operativen Überwachung hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft mit Verordnung“
  * § 59f Abs 2 Z 1 Satz 1: „an Oberflächenwasserkörpern oder Gruppen von Oberflächenwasserkörpern Messstellen einzurichten,“
  * § 59f Abs 2 Z 1 lit a: „wenn auf Grund vorhandener und gesammelter Informationen, insbesondere Daten aus der Umweltüberwachung zur Überprüfung der Auswirkungen oder auf Grund der überblicksweisen Überwachung festgestellt wird, dass sie möglicherweise die für sie gemäß §§ 30a und d geltenden Umweltziele nicht erfüllen;“
  * § 59f Abs 2 Z 1 lit b: „wenn in diese Stoffe der Liste prioritärer Stoffe eingeleitet werden.“
  * § 59f Abs 2 Z 1 Schlussteil: „Bei der Auswahl der Überwachungsstellen ist folgendermaßen vorzugehen:“
  * § 59f Abs 2 Z 1 Strich 1 Satz 1: „Bei Oberflächenwasserkörpern, die durch eine signifikante Belastung aus Punktquellen gefährdet sind, ist für jeden Oberflächenwasserkörper eine ausreichende Zahl von Überwachungsstellen auszuwählen, um das Ausmaß und die Auswirkungen der Belastung aus Punktquellen bewerten zu können.“
  * § 59f Abs 2 Z 1 Strich 1 Satz 2: „Unterliegt ein Oberflächenwasserkörper einer Reihe von Belastungen aus Punktquellen, so können die Überwachungsstellen so gewählt werden, dass das Ausmaß und die Auswirkungen der Belastungen aus Punktquellen insgesamt bewertet werden können.“
  * § 59f Abs 2 Z 1 Strich 2 Satz 1: „Bei Oberflächenwasserkörpern, die durch eine signifikante Belastung aus diffusen Quellen gefährdet sind, wird für eine Auswahl aus den betreffenden Oberflächenwasserkörpern eine ausreichende Zahl von Überwachungsstellen gewählt, um das Ausmaß und die Auswirkungen der Belastung aus diffusen Quellen beurteilen zu können.“
  * § 59f Abs 2 Z 1 Strich 2 Satz 2: „Diese Oberflächenwasserkörper sind so auszuwählen, dass sie für die relative Gefahr von Belastungen aus diffusen Quellen und für die relative Gefahr des Nichterreichens eines guten Zustandes des Oberflächengewässers repräsentativ sind.“
  * § 59f Abs 2 Z 1 Strich 3 Satz 1: „Bei Oberflächenwasserkörpern, die durch eine signifikante hydromorphologische Belastung gefährdet sind, ist für eine Auswahl aus den betreffenden Obeflächenwasserkörpern eine ausreichende Zahl von Überwachungsstellen zu wählen, um das Ausmaß und die Auswirkungen der hydromorphologischen Belastung bewerten zu können.“
  * § 59f Abs 2 Z 1 Strich 3 Satz 2: „Die Auswahl dieser Oberflächenwasserkörper muss für die Gesamtauswirkungen der hydromorphologischen Belastung auf alle betreffenden Oberflächenwasserkörper kennzeichnend sein.“
  * § 59f Abs 2 Z 1 Strich 4: „Oberflächenwasserkörper, deren Zustand auf Grund bilateraler Verpflichtungen zu beobachten sind, sind in die operative Überwachung aufzunehmen;“
  * § 59f Abs 2 Z 2 Satz 1: „an Grundwasserkörpern beziehungsweise Gruppen von Grundwasserkörpern Messstellen einzurichten“
  * § 59f Abs 2 Z 2 Strich 1: „bei denen sowohl auf Grund der Beurteilung der Auswirkungen als auch der überblicksweisen Überwachung das Risiko besteht, dass die Umweltziele gemäß §§ 30c und d nicht erreicht werden,“
  * § 59f Abs 2 Z 2 Strich 2: „die eine Repräsentativität der an diesen Stellen gewonnenen Überwachungsdaten für die Qualität des jeweiligen Grundwasserkörpers oder der jeweiligen Gruppe von Grundwasserkörpern gewährleisten;“
  * § 59f Abs 2 Z 3 Satz 1: „jene Parameter (Qualitätskomponenten) auszuwählen, die für die Belastungen des Oberflächenwasser- oder Grundwasserkörpers bzw. Teilen von Oberflächenwasser- oder Grundwasserkörpern kennzeichnend sind, insbesondere“
  * § 59f Abs 2 Z 3 lit a: „für Oberflächenwasserkörper Parameter, die Indikatoren für die biologischen Qualitätskomponenten sind, die auf die Belastungen der Oberflächenwasserkörper am empfindlichsten reagieren;“
  * § 59f Abs 2 Z 3 lit b: „für Oberflächenwasserkörper Parameter, die Indikatoren für die hydromorphologische Qualitätskomponente sind, die auf die ermittelten Belastungen am empfindlichsten reagieren;“
  * § 59f Abs 2 Z 3 lit c: „für Oberflächenwasser- und Grundwasserkörper alle eingeleiteten prioritären Stoffe und alle anderen Schadstoffe, die in signifikanten Mengen eingeleitet werden;“
  * § 59f Abs 2 Z 4 Satz 1: „die für jeden Parameter erforderliche Überwachungsfrequenz so festzulegen, dass für eine zuverlässige Bewertung des Zustandes der relevanten Qualitätskomponente ausreichende Daten beschafft werden können.“
  * § 59f Abs 2 Z 4 Satz 2: „Die Frequenzen sind so zu wählen, dass ein annehmbarer Grad der Zuverlässigkeit und Genauigkeit erreicht wird, wobei auch der Schwankungsbreite bei den Parametern, die sowohl auf natürliche als auch auf anthropogene Ursachen zurückgehen, Rechnung zu tragen ist.“
  * § 59f Abs 2 Schlussteil Satz 1: „Die Zeitpunkte, zu denen die Überwachung durchgeführt wird, sind so zu wählen, dass die Auswirkungen jahreszeitlich bedingter Schwankungen auf die Ergebnisse so gering wie möglich sind und somit gesichert wird, dass Veränderungen des Oberflächenwasser- oder Grundwasserkörpers als Veränderungen infolge anthropogener Belastungen in den Ergebnissen ausgewiesen werden.“
  * § 59f Abs 2 Schlussteil Satz 2: „Erforderlichenfalls sind in verschiedenen Jahreszeiten des gleichen Jahres zusätzliche Überwachungen durchzuführen, um dieses Ziel zu erreichen.“
  * § 59f Abs 3 Satz 1: „Verordnungen gemäß Abs. 2 können ferner enthalten:“
  * § 59f Abs 3 Z 1: „Methoden und Verfahren für die Probenahme und -analyse;“
  * § 59f Abs 3 Z 2: „Angaben über die Errichtung und Ausstattung von Messstellen sowie von gewässerkundlichen Einrichtungen.“
* **§ 59g WRG:**
  * § 59g Satz 1: „Eine Überwachung zu Ermittlungszwecken ist erforderlichenfalls – als Aufgabe der Gewässeraufsicht – durchzuführen,“
  * § 59g Z 1: „falls die Gründe für Überschreitungen unbekannt sind;“
  * § 59g Z 2: „falls aus der überblicksweisen Überwachung hervorgeht, dass die gemäß §§ 30a, c und d für einen Oberflächenwasser- oder Grundwasserkörper festgesetzten Umweltziele voraussichtlich nicht erfüllt werden und noch keine operative Überwachung festgelegt worden ist, wobei das Ziel verfolgt wird, die Gründe für das Nichterreichen der Umweltziele in einem oder mehreren Oberflächenwasser- oder Grundwasserkörper(n) festzustellen;“
  * § 59g Z 3: „um das Ausmaß und die Auswirkungen unbeabsichtigter Verschmutzungen festzustellen;“
  * § 59g Z 4: „zur Informationsverdichtung für die Erstellung von Maßnahmenprogrammen;“
  * § 59g Z 5: „wenn aus einer Öffentlichkeitsbeteiligung nachvollziehbar belegt hervorgeht, dass für einen Oberflächenwasser- oder Grundwasserkörper ein begründetes Risiko besteht;“
  * § 59g Z 6: „wenn im Rahmen eines neuen Bewilligungsverfahrens hervorgeht, dass für den Oberflächenwasser- oder Grundwasserkörper das Risiko besteht, die Umweltziele (§§ 30a, c und d) nicht zu erreichen.“
* **§ 59h WRG:**
  * § 59h Satz 1: „Die Überwachungsprogramme (§§ 59c bis g) sind bis spätestens 22. Dezember 2006 von den in den §§ 59c bis g genannten Stellen umzusetzen.“
  * § 59h Satz 2: „Die Erhebung und Überwachung ist entsprechend dem in § 59i festgelegten Verfahren durchzuführen.“
* **§ 59i WRG:**
  * § 59i Abs 1 Satz 1: „Im Rahmen der Erhebung und Überwachung hat der Landeshauptmann“
  * § 59i Abs 1 lit a Satz 1: „soweit in Abs. 2 nicht etwas anderes vorgesehen ist, die Beobachtungen und Messungen (§ 59c, e und f) durchzuführen.“
  * § 59i Abs 1 lit a Satz 2: „Er hat die Daten so zu verarbeiten, dass sie als Grundlagen für wasserwirtschaftliche Planungen und die Vollziehung des Wasserrechtsgesetzes herangezogen werden können, und so rasch wie möglich dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft zu übermitteln,“
  * § 59i Abs 1 lit b: „ohne dass daraus jemandem ein Recht erwächst für die Verbreitung von hydrografischen Nachrichten insoweit zu sorgen, als dies für den Betrieb der Schifffahrt, die Wassernutzung, die Erfüllung internationaler Verpflichtungen und die Abwehr von Gefahren für Leben und Eigentum notwendig wird.“
  * § 59i Abs 2 Satz 1: „Im Rahmen der Erhebung und Überwachung hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft“
  * § 59i Abs 2 lit a Satz 1: „die Erhebung des Zustandes von Donau, March und Thaya (Grenzstrecke) sowie der sonstigen Grenzgewässer durchzuführen.“
  * § 59i Abs 2 lit a Satz 2: „Der Bundesminister bedient sich zur Steuerung dieser Erhebungen des Bundesamtes für Wasserwirtschaft.“
  * § 59i Abs 2 lit a Satz 3: „Soweit es im Interesse der Konsistenz des Datenmaterials oder aus Gründen der Wirtschaftlichkeit zweckmäßig erscheint, kann der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft den Landeshauptmann mit der Durchführung der Erhebungen an den sonstigen Grenzgewässern betrauen;“
  * § 59i Abs 2 lit b: „die übermittelten Daten zusammenfassend zu bearbeiten und entsprechend § 55o zusammenfassende Berichte zu erstellen;“
  * § 59i Abs 2 lit c: „Arbeitsprogramme für die Erhebung des Gewässerzustandes durch Festlegungen über den Parameterumfang, Frequenz der Beobachtungen, Ausschreibungsperioden und Bedingungen über Maßnahmen zur Qualitätssicherung zu erstellen;“
  * § 59i Abs 2 lit d: „Arbeitsprogramme für die Erhebung des Wasserkreislaufes durch Festlegungen über die Errichtung und Ausstattung von gewässerkundlichen Einrichtungen, über Maßnahmen zur Qualitätssicherung, den Umfang der Beobachtungselemente, die Frequenz der Beobachtungen und Messungen zu erstellen.“
  * § 59i Abs 3: „Personen, die gewässerkundliche Einrichtungen verwenden (§§ 57 Abs. 1, 58 Abs. 1), haben die von ihnen beobachteten und gemessenen Daten dem Landeshauptmann über Verlangen in geeigneter Weise bekannt zu geben.“
  * § 59i Abs 4 Satz 1: „Die via donau hat in ihrem Wirkungsbereich zum Zweck der Regulierung und Instandhaltung der Donau und des Baues und der Instandhaltung von Wasserstraßen Beobachtungen und Messungen durchzuführen.“
  * § 59i Abs 4 Satz 2: „Sie hat die Daten zu verarbeiten und so rasch wie möglich dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft zu übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026. Justiz: `WRG §56` 2 Treffer, `WRG §57` bis `WRG §59i` je 0 Treffer. VwGH: `WRG 1959 §56` (26 Treffer), `WRG 1959 §58` (2), `WRG 1959 §57`, `§59`, `§59i` je 0 Treffer. VfGH nicht abgefragt.

* **§ 56, OGH RS0038156** (`ECLI:AT:OGH0002:1964:RS0038156`): »Nichteinholung einer Bewilligung der Wasserrechtsbehörde nach §§ 9, 56 WRG 1959 ist eine Übertretung der zur Vermeidung von Wasserschäden bestehenden Schutzvorschriften und macht nach § 1311 ABGB haftbar.« Zur Haftung; nicht modelliert.
* **§ 56, OGH RS0082659** (`ECLI:AT:OGH0002:1964:RS0082659`): »Auch Wasseranlagen provisorischen Charakters oder vorgesehener kurzer Bestanddauer bedürfen einer Bewilligung nach § 56 WRG.«
* **§ 56 Abs 1, VwGH 94/07/0112** (15. 11. 1994, `ECLI:AT:VWGH:1994:1994070112.X02`): »Die Möglichkeit einer Verletzung bestehender Rechte nach § 12 WRG 1959 wurde in der Bestimmung des § 56 Abs 1 legcit gerade zur Voraussetzung der Bewilligungsbedürftigkeit solcher Vorhaben gemacht.« Ohne Befürchtung keine Bewilligung nach § 56.
* **§ 56, VwGH 99/07/0053** (10. 6. 1999, `ECLI:AT:VWGH:1999:1999070053.X01`): »Gegen die Vornahme eines Pumpversuches, der einer wasserrechtlichen Bewilligung überhaupt erst dann bedarf, wenn durch ihn eine Beeinträchtigung öffentlicher Interessen oder eine Verletzung bestehender Rechte befürchtet werden muss« Bestätigt die Bedingung.
* **§ 56, VwGH 2002/07/0169** (16. 10. 2003, `ECLI:AT:VWGH:2003:2002070169.X07`): »Der Zweck allein ist dafür bestimmend, ob eine Anlage oder Maßnahme als vorübergehender Eingriff in den Wasserhaushalt oder als bewilligungspflichtige Wasserbenutzungsanlage bzw. Maßnahme iSd §§ 9, 10 und 32 WRG 1959 zu beurteilen ist.« Ob ein Versuch vorliegt (Eingabe `versuchsZweck`).
* **§ 56, VwGH 95/03/0032** (20. 9. 1995, `ECLI:AT:VWGH:1995:1995030032.X05`): »Der Bau eines Eisenbahntunnels ist nicht einer wasserrechtlichen Bewilligung nach § 56 WRG unterworfen« Eine bloße Folgewirkung eines Baus ist kein Versuch.
* **§ 56, VwGH 1749/79** (4. 12. 1979, `ECLI:AT:VWGH:1979:1979001749.X01`): »Stollenbauten schlechthin sind nicht einer wasserrechtlichen Bewilligungspflicht nach § 56 WRG 1959 unterworfen.«
* **§ 56 Abs 2, VwGH 2006/07/0001** (24. 5. 2007, `ECLI:AT:VWGH:2007:2006070001.X04`): »Auf einen Pumpversuch sind nach § 56 Abs 2 WRG 1959 die Bestimmungen über Zwangsrechte anwendbar.« Zu den Zwangsrechten (§§ 60 ff, Paket 5); nicht modelliert.
* **§ 56, VwGH 2007/07/0069** (30. 10. 2008, `ECLI:AT:VWGH:2008:2007070069.X01`): »Eine erteilte wasserrechtliche Genehmigung zur Durchführung eines Pumpversuches erlischt mit Ablauf der Frist nach § 27 Abs 1 lit. c WRG 1959.« Siehe `WRG.Erloeschen28` und `WRG.Bewilligung`.
* **§ 56 (Strafe), VwGH 2008/07/0180** (30. 9. 2010, `ECLI:AT:VWGH:2010:2008070180.X01`): »Als strafbarer Täter iSd § 137 Abs. 1 Z 16 WRG 1959 kommt jede Person in Betracht, die einen nach § 56 bewilligungspflichtigen vorübergehenden Eingriff in den Wasserhaushalt vornimmt oder durch andere Personen vornehmen lässt« Strafen: `WRG.Strafen`.
* **§ 56 (Strafe), VwGH 92/07/0187** (29. 6. 1995, `ECLI:AT:VWGH:1995:1992070187.X01`): »kann ein Verstoß gegen eine Bewilligungspflicht vorsehende Verwaltungsvorschriften wie vorliegendenfalls jener des § 56 WRG verwaltungsstrafrechtlich nicht mehr dem Auftraggeber, sondern nur noch dem beauftragten Unternehmen zugerechnet werden.« Zur Zurechnung im Strafrecht; nicht modelliert.
* **§ 56 (Verfahren), VwGH 89/07/0020** (12. 12. 1989) und VwGH 94/07/0112 Rechtssatz X01: zu Verhandlung und Einwendungen, nicht modelliert.
* **§ 58 Abs 2, VwGH 1654/67** (27. 9. 1968, `ECLI:AT:VWGH:1968:1967001654.X09`): »Auf Grund der Bestimmung des § 58 Abs 2 WRG 1959 kann nur die Duldung amtlicher Maßnahmen der Gewässerkunde vorgeschrieben werden« Eingabe `amtlicheMassnahme` (bei nicht amtlicher Maßnahme `offen`); zur heutigen Fassung (seit 1. Oktober 1997) nicht geprüft, der Wortlaut ‚zur Förderung Gewässerkunde‘ nennt keine Amtlichkeit.
* **§ 58 Abs 2, VwGH 1654/67** (27. 9. 1968, `ECLI:AT:VWGH:1968:1967001654.X10`): »Eine Person die lediglich ihr Grundwasser nach Maßgabe des § 10 Abs 1 WRG 1959 benützt ist kein Wasserberechtigter im Sinne des § 58 Abs 2 legcit.« Eingabe `wasserberechtigt`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 59e Abs 2 Z 4:** Die geltende Fassung im RIS beginnt mit ‚Der den Zeitraum‘; BGBl I 2003/82 hat an derselben Stelle ‚für den Zeitraum‘ (damals lit d; BGBl I 2006/123 änderte nur die Gliederung). Eine Abweichung des RIS-Textes, nicht des BGBl. Ohne Rechtsfolge für Einzelne.
* **§ 57:** Die Anzeigepflicht nennt weder eine Frist noch eine Untersagung.
* **§ 58 Abs 2, Amtlichkeit:** Der Wortlaut nennt sie nicht, VwGH 1654/67 (zu einer früheren Fassung) verlangt sie; das Modell gibt ohne amtliche Maßnahme `offen`.

## Annahmen

* Ob etwas ein Versuch ist, ob eine Beeinträchtigung oder Verletzung zu befürchten ist, ob etwas zumutbar, erforderlich oder begründet ist, sind Wertungen.
* § 59a Abs 5 Schlussteil (Formblatt): ob die Übermittlung des Formblatts zur Voraussetzung der Datenpflicht gehört, sagt der Text nicht; fehlt es, gibt das Modell `offen`.
* § 72 Abs 2 sinngemäß (§ 58 Abs 3): Ob die Frist eine materielle oder eine verfahrensrechtliche ist, ist nicht geklärt; das Ende an einem Samstag, Sonntag oder Feiertag wird nach Art 5 EuFrÜb und nach § 33 Abs 2 AVG gerechnet, bei Abweichung `offen`. Hilft nur die Aufgabe zur Post oder berührt der Lauf die Zeit vom 22. März bis 30. April 2020, ebenfalls `offen`. Vor dem 1. Jänner 2000 ist das Ergebnis `offen`.
* § 59 Abs 4 Satz 1: Der Zugang zu den Daten steht jedermann nach Maßgabe des UIG und des Datenschutzgesetzes frei; diese Maßstäbe rechnet das Modul nicht.

## Befunde

* **Befund in Alltagssprache (`wrg_ersatz58_frist`):** Entstehen Ihnen durch Messungen auf Ihrem Grund besondere Kosten oder Nachteile, müssen Sie den Ersatz binnen drei Monaten ab Kenntnis bei der Wasserrechtsbehörde verlangen, sonst ist er verloren.
* **Befund in Alltagssprache (`wrg_pumpversuch_nur_bei_befuerchtung`):** Ein Pumpversuch braucht nur dann eine Bewilligung, wenn öffentliche Interessen oder bestehende Rechte in Gefahr sein könnten.

## Nicht modelliert

* Die Inhaltslisten und Aufträge zum Wasserinformationssystem, zum Register, zum Schutzgebietsverzeichnis und zur Überwachung.

* @nicht-modelliert p57/abs2: Zwangsrechte für gewässerkundliche Einrichtungen: Ob eines eingeräumt wird, entscheidet sich nach den Voraussetzungen des achten Abschnitts (§§ 60 ff, anderes Paket)
* @nicht-modelliert p57/abs4/satz2: Verordnungsermächtigung für nähere Vorschriften; die Verordnung ist nicht gelesen
* @nicht-modelliert p59/abs1/satz1: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs1/satz2: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs1/satz3: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs2: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/satz1: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/z1: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/z2: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/z3: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/z4: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/z5: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/z6: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/z7: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/z8: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/z9: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/z10: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/s1/satz1: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/s1/satz2: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs3/s1/satz3: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs4/satz1: Zugangsrecht für jedermann ‚nach Maßgabe‘ des Umweltinformationsgesetzes und des Datenschutzgesetzes; ob Zugang zu gewähren ist, ergibt sich aus diesen Gesetzen, die nicht gelesen sind
* @nicht-modelliert p59/abs4/satz3: Verbot, schutzwürdige Interessen Betroffener zu verletzen; welche Interessen schutzwürdig und wann sie verletzt sind, ergibt sich aus dem Datenschutzrecht, das nicht gelesen ist
* @nicht-modelliert p59/abs5/satz1: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs5/satz2: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs6: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs8/satz1: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs8/satz2: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs9/satz1: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59/abs9/satz2: Organisation und Inhalt des Wasserinformationssystems Austria
* @nicht-modelliert p59a/abs1/satz1: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs1/satz2: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs1/satz3: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs1/satz4: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs2/satz1: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs2/z1: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs2/z2: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs2/z3: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs2/z4: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs2/z5: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs2/s1: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs3/satz1: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs4/satz1: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs4/z1: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs4/z2: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs4/z3: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs4/z4: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs4/z5: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs4/z6: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs6/satz1: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59a/abs6/satz2: Organisation und Inhalt des Registers, Aufträge und Verordnungsermächtigungen
* @nicht-modelliert p59b/t1/satz1: Verzeichnis der Schutzgebiete: Inhalt und Auftrag an die Behörde
* @nicht-modelliert p59b/t1/satz2: Verzeichnis der Schutzgebiete: Inhalt und Auftrag an die Behörde
* @nicht-modelliert p59b/z2: Verzeichnis der Schutzgebiete: Inhalt und Auftrag an die Behörde
* @nicht-modelliert p59b/z3: Verzeichnis der Schutzgebiete: Inhalt und Auftrag an die Behörde
* @nicht-modelliert p59b/z4: Verzeichnis der Schutzgebiete: Inhalt und Auftrag an die Behörde
* @nicht-modelliert p59b/z5: Verzeichnis der Schutzgebiete: Inhalt und Auftrag an die Behörde
* @nicht-modelliert p59c/abs1/satz1: Überwachungsprogramm: Auftrag an die Behörden
* @nicht-modelliert p59c/abs1/satz2: Überwachungsprogramm: Auftrag an die Behörden
* @nicht-modelliert p59c/abs1/z1: Überwachungsprogramm: Auftrag an die Behörden
* @nicht-modelliert p59c/abs1/z2: Überwachungsprogramm: Auftrag an die Behörden
* @nicht-modelliert p59c/abs2/satz1: Überwachungsprogramm: Auftrag an die Behörden
* @nicht-modelliert p59c/abs2/z1: Überwachungsprogramm: Auftrag an die Behörden
* @nicht-modelliert p59c/abs2/z2: Überwachungsprogramm: Auftrag an die Behörden
* @nicht-modelliert p59c/abs3/satz1: Überwachungsprogramm: Auftrag an die Behörden
* @nicht-modelliert p59c/abs3/satz2: Überwachungsprogramm: Auftrag an die Behörden
* @nicht-modelliert p59c/abs3/z1: Überwachungsprogramm: Auftrag an die Behörden
* @nicht-modelliert p59c/abs3/z2: Überwachungsprogramm: Auftrag an die Behörden
* @nicht-modelliert p59c/abs4: Überwachungsprogramm: Auftrag an die Behörden
* @nicht-modelliert p56/abs2: Sinngemäße Anwendung aller Bestimmungen über Wasserbenutzungsanlagen einschließlich der Zwangsrechte (§§ 60 ff): ein offener Verweis auf andere Bestimmungen, deren Voraussetzungen dort gerechnet werden
* @nicht-modelliert p59/abs4/satz2: Verneint nur eine Wirkung der Darstellung (‚weder Pflichten noch Rechte‘); die Bewilligungspflicht am Wasser rechnet `WRG.BautenAmWasser38`
* @nicht-modelliert p59d/abs1/satz1: Inhalt der Überwachungsprogramme
* @nicht-modelliert p59d/abs1/satz2: Inhalt der Überwachungsprogramme
* @nicht-modelliert p59d/abs2/satz1: Inhalt der Überwachungsprogramme
* @nicht-modelliert p59d/abs2/satz2: Inhalt der Überwachungsprogramme
* @nicht-modelliert p59d/abs2/satz3: Inhalt der Überwachungsprogramme
* @nicht-modelliert p59d/abs3: Inhalt der Überwachungsprogramme
* @nicht-modelliert p59e/abs1/satz1: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs1/z1: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs1/z2: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs1/z3: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs1/z4: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs1/s1: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/satz1: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z1/satz1: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z1/satz2: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z1/lita: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z1/litb: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z1/litc: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z1/litd: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z2/satz1: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z2/satz2: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z2/lita: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z2/litb: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z2/s1: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z3/satz1: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z3/satz2: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z3/lita: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z3/litb: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z3/litc: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z3/litd: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z3/lite: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z3/s1/satz1: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z3/s1/satz2: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs2/z4: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs3/satz1: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs3/z1: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59e/abs3/z2: Überblicksweise Überwachung: Inhalt und Auftrag an die Behörden
* @nicht-modelliert p59f/abs1/satz1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs1/z1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs1/z2: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs1/z3: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs1/z4: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs1/z5: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs1/s1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/satz1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z1/satz1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z1/lita: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z1/litb: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z1/s1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z1/strich1/satz1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z1/strich1/satz2: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z1/strich2/satz1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z1/strich2/satz2: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z1/strich3/satz1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z1/strich3/satz2: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z1/strich4: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z2/satz1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z2/strich1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z2/strich2: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z3/satz1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z3/lita: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z3/litb: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z3/litc: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z4/satz1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/z4/satz2: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/s1/satz1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs2/s1/satz2: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs3/satz1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs3/z1: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59f/abs3/z2: Operative Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59g/t1/satz1: Überwachung zu Ermittlungszwecken: Auftrag an die Behörden
* @nicht-modelliert p59g/z1: Überwachung zu Ermittlungszwecken: Auftrag an die Behörden
* @nicht-modelliert p59g/z2: Überwachung zu Ermittlungszwecken: Auftrag an die Behörden
* @nicht-modelliert p59g/z3: Überwachung zu Ermittlungszwecken: Auftrag an die Behörden
* @nicht-modelliert p59g/z4: Überwachung zu Ermittlungszwecken: Auftrag an die Behörden
* @nicht-modelliert p59g/z5: Überwachung zu Ermittlungszwecken: Auftrag an die Behörden
* @nicht-modelliert p59g/z6: Überwachung zu Ermittlungszwecken: Auftrag an die Behörden
* @nicht-modelliert p59h/t1/satz1: Zusätzliche Überwachungsanforderungen: Auftrag an die Behörden
* @nicht-modelliert p59h/t1/satz2: Zusätzliche Überwachungsanforderungen: Auftrag an die Behörden
* @nicht-modelliert p59i/abs1/satz1: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59i/abs1/lita/satz1: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59i/abs1/lita/satz2: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59i/abs1/litb: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59i/abs2/satz1: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59i/abs2/lita/satz1: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59i/abs2/lita/satz2: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59i/abs2/lita/satz3: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59i/abs2/litb: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59i/abs2/litc: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59i/abs2/litd: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59i/abs4/satz1: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden
* @nicht-modelliert p59i/abs4/satz2: Einrichtung, Betrieb und Datenführung der Überwachung: Auftrag an die Behörden

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56 bis 59i WRG: Pumpversuch, Messeinrichtungen, Pflichten der Wasserberechtigten, Datenpflichten, Schutzgebiete, VwGH 94/07/0112, 2002/07/0169 | `wrg_pumpversuch_nur_bei_befuerchtung`, `wrg_anzeige57`, `wrg_ersatz58_frist`, `wrg_schutzgebiet_grenzen`

namespace AustrianLawLean.WRG.Eingriffe56

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-- Ergebnis zur Bewilligung nach § 56. -/
inductive Bewilligung56 where
  | noetig
  /-- Versuch, aber nichts zu befürchten: nach § 56 keine Bewilligung. -/
  | nichtNoetig
  /-- Kein vorübergehender Versuch: § 56 betrifft das Vorhaben nicht (andere Bestimmungen, etwa §§ 9, 10, 32, bleiben). -/
  | nichtNachSec56
  | offen
  deriving DecidableEq, Repr

/-- § 56 Abs 1 WRG: Vorübergehende Eingriffe (etwa Pumpversuche) brauchen eine Bewilligung, wenn eine Beeinträchtigung öffentlicher Interessen oder eine Verletzung bestehender
    Rechte zu befürchten ist. `versuchsZweck`: Ist es nach dem Zweck ein vorübergehender Eingriff (VwGH 2002/07/0169)?
    @key p56/abs1 -/
def bewilligung56 (versuchsZweck interessenBeeintraechtigungZuBefuerchten rechtsverletzungZuBefuerchten : Wertung) : Bewilligung56 :=
  let befuerchtung := interessenBeeintraechtigungZuBefuerchten.oder rechtsverletzungZuBefuerchten
  match versuchsZweck, befuerchtung with
  | .nein, _ => .nichtNachSec56
  | .ja, .ja => .noetig
  | _, .nein => .nichtNoetig
  | _, _ => .offen

/-- Ergebnis zur Anzeige nach § 57 Abs 1. -/
inductive Anzeige57 where
  | anLandeshauptmann
  /-- Die Einrichtung braucht eine Bewilligung nach § 38; statt der Anzeige. -/
  | bewilligungNach38
  /-- Keine Anzeigepflicht nach § 57 Abs 1. -/
  | nichtNachAbs1
  | offen
  deriving DecidableEq, Repr

/-- § 57 Abs 1 und 3 WRG: Wer neben den staatlichen selbst gewässerkundliche Einrichtungen aufstellen, verwenden, abändern oder entfernen will, hat das dem Landeshauptmann
    anzuzeigen, sofern keine Bewilligung nach § 38 nötig ist. `gewaesserkundlich`: dient die Einrichtung der ständigen Beobachtung (Abs 3)?
    @key p57/abs1
    @key p57/abs3 -/
def anzeige57 (vorhaben : Bool) (gewaesserkundlich braucht38 : Wertung) : Anzeige57 :=
  if !vorhaben then .nichtNachAbs1
  else match gewaesserkundlich, braucht38 with
    | .nein, _ => .nichtNachAbs1
    | .ja, .ja => .bewilligungNach38
    | .ja, .nein => .anLandeshauptmann
    | .offen, _ => .offen
    | .ja, .offen => .offen

/-- § 58 Abs 1 WRG: Müssen Wasserberechtigte beobachten, messen, Einrichtungen bedienen oder Ergebnisse bekanntgeben? Nur auf Verlangen des Landeshauptmanns und in zumutbarem Umfang.
    @key p58/abs1/satz1 -/
def mitwirkung58 (wasserberechtigt : Wertung) (verlangenDesLandeshauptmanns : Bool) (zumutbar : Wertung) : Wertung :=
  if !verlangenDesLandeshauptmanns then .nein else wasserberechtigt.und zumutbar

/-- § 58 Abs 2 WRG: Darf der Bescheid zum Dulden und Unterstützen verpflichten? Gegenüber Wasserberechtigten, für Maßnahmen ‚zur Förderung Gewässerkunde‘ ‚auf ihren Grundstücken und Anlagen‘.
    Nach VwGH 1654/67 nur für amtliche Maßnahmen; der Wortlaut nennt das nicht, bei nicht amtlicher Maßnahme ist das Ergebnis `offen`.
    @key p58/abs2 -/
def duldungBescheid (wasserberechtigt dientGewaesserkunde aufEigenemGrundOderAnlage amtlicheMassnahme : Wertung) : Wertung :=
  wasserberechtigt.und (dientGewaesserkunde.und (aufEigenemGrundOderAnlage.und (amtlicheMassnahme.oder .offen)))

/-- § 58 Abs 3 WRG: Soweit aus Verfügungen nach Abs 2 besondere Aufwendungen oder Nachteile erwachsen, gilt § 72 Abs 2 sinngemäß.
    @key p58/abs3 -/
def ersatzNach72Abs2 (ausVerfuegungNachAbs2 : Bool) (besondereAufwendungenOderNachteile : Wertung) : Wertung :=
  if ausVerfuegungNachAbs2 then besondereAufwendungenOderNachteile else .nein

/-- § 58 Abs 3 mit § 72 Abs 2 WRG: Ist der Ersatzanspruch rechtzeitig bei der Wasserrechtsbehörde geltend gemacht? Binnen drei Monaten nach dem Tag der Kenntnis vom Schaden, ‚bei sonstigem Verluste‘.
    `einlangen`: Tag des Einlangens, `aufgegeben`: Tag der Aufgabe zur Post. `offen`, wo die beiden Lesarten zum freien Tag auseinandergehen, nur der Postlauf hilft, der Lauf das Frühjahr 2020 berührt oder
    die Kenntnis vor 2000 liegt. Bei Einlangen vor der Kenntnis oder Aufgabe nach dem Einlangen keine Antwort.
    Dieselbe Frist nach § 72 Abs 2 rechnet das Paket zu §§ 70 bis 72; beide sind später zusammenzuführen.
    @key p58/abs3 -/
def ersatzFrist58 (kenntnis einlangen : Datum) (aufgegeben : Option Datum) : Option Wertung :=
  if Datum.lt einlangen kenntnis then none
  else if (aufgegeben.map (fun a => Datum.lt einlangen a)).getD false then none
  else if Datum.lt kenntnis ⟨2000, 1, 1⟩ then some .offen
  else
    let ende := kenntnis.plusMonate 3
    some (match rechtzeitigAvgOderArt5 ende einlangen with
      | .ja => .ja
      | .offen => .offen
      | .nein =>
          if Datum.le kenntnis ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende then .offen
          else if (aufgegeben.map (fun a => decide (rechtzeitigAvgOderArt5 ende a ≠ .nein))).getD false then .offen
          else .nein)

/-- § 58 Abs 1 Satz 2 WRG: Muss ein Wasserberechtigter Hochwassernachrichten erstatten oder weitergeben? Nur, wenn ihm die Verpflichtung auferlegt wurde.
    @key p58/abs1/satz2 -/
def hochwasserMeldepflicht58 (wasserberechtigt : Wertung) (auferlegt : Bool) : Wertung :=
  if auferlegt then wasserberechtigt else .nein

/-- § 58 Abs 4 Satz 1 WRG: Müssen Wasserberechtigte Einsicht geben? Den behördlichen Organen, in vorhandenes gewässerkundliches Material.
    @key p58/abs4/satz1 -/
def einsichtPflicht58 (wasserberechtigt : Wertung) (behoerdlichesOrgan materialVorhanden : Bool) : Wertung :=
  if behoerdlichesOrgan && materialVorhanden then wasserberechtigt else .nein

/-- Ergebnis zur Veröffentlichung oder Verwendung des Materials durch Dritte. -/
inductive Veroeffentlichung58 where
  /-- § 58 Abs 4 Satz 2 steht nicht entgegen; andere Schranken, etwa Datenschutz, sind nicht geprüft. -/
  | keinHindernisNachAbs4
  | unzulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 58 Abs 4 Satz 2 WRG: Das Material darf nur veröffentlicht oder von Dritten verwendet werden, wenn die Wasserberechtigten keine begründeten Einwendungen geltend machen.
    @key p58/abs4/satz2 -/
def veroeffentlichung58 (einwendungErhoben : Bool) (begruendet : Wertung) : Veroeffentlichung58 :=
  if einwendungErhoben then
    match begruendet with
    | .ja => .unzulaessig
    | .nein => .keinHindernisNachAbs4
    | .offen => .offen
  else .keinHindernisNachAbs4

/-- Ergebnis zur Verwendung gewässerkundlicher Einrichtungen nach § 57 Abs 4 Satz 1. -/
inductive Pflicht57 where
  | erfuellt
  | verletzt
  /-- Keine gewässerkundliche Einrichtung: Satz 1 gilt nicht. -/
  | nichtErfasst
  | offen
  deriving DecidableEq, Repr

/-- § 57 Abs 4 Satz 1 WRG: Aufstellung, Ausstattung, Wartung und Verwendung gewässerkundlicher Einrichtungen, Beobachtung, Bearbeitung und Mitteilung der Ergebnisse müssen neben dem eigenen Zweck
    eine allgemeine Auswertungsmöglichkeit und Vergleichbarkeit geben.
    @key p57/abs4/satz1 -/
def vergleichbarkeit57 (gewaesserkundlich auswertbar vergleichbar : Wertung) : Pflicht57 :=
  match gewaesserkundlich with
  | .nein => .nichtErfasst
  | .offen => .offen
  | .ja =>
      match auswertbar.und vergleichbar with
      | .ja => .erfuellt
      | .nein => .verletzt
      | .offen => .offen

/-- § 59i Abs 3 WRG: Wer gewässerkundliche Einrichtungen verwendet, hat die Daten auf Verlangen dem Landeshauptmann bekanntzugeben.
    @key p59i/abs3 -/
def datenBekanntgabe59i (verwendetEinrichtung : Wertung) (verlangen : Bool) : Wertung :=
  if verlangen then verwendetEinrichtung else .nein

/-- § 59 Abs 7 WRG: Müssen Förderstellen, Stellen mit übertragenen Aufgaben und Unternehmen von besonderer Bedeutung dem Ministerium auf Ersuchen Daten liefern? Die erforderlichen
    Daten, jedenfalls die für EU-Berichtspflichten bereitzuhaltenden.
    @key p59/abs7/satz1
    @key p59/abs7/satz2 -/
def datenpflicht59 (erfassteStelle : Wertung) (ersuchen : Bool) (erforderlich euBerichtsdaten : Wertung) : Wertung :=
  if ersuchen then erfassteStelle.und (erforderlich.oder euBerichtsdaten) else .nein

/-- § 59a Abs 3 Satz 2 WRG: Müssen Wasserberechtigte und Anlagenbetreiber der Behörde Auskunft über vorhandene Messergebnisse und Daten geben? Auf Verlangen, soweit erforderlich.
    @key p59a/abs3/satz2 -/
def auskunft59a (wasserberechtigtOderBetreiber : Wertung) (verlangen : Bool) (erforderlich : Wertung) : Wertung :=
  if verlangen then wasserberechtigtOderBetreiber.und erforderlich else .nein

/-- § 59a Abs 4 und 5 WRG: Muss man Daten selbst in das Register einspeisen? Nur, wenn die Verordnung es verlangt, und erst, nachdem der Landeshauptmann die Stammdaten übertragen und
    der Bundesminister ergänzt hat; die Daten sind in einem Formblatt zur Verfügung zu stellen.
    @key p59a/abs4/s1
    @key p59a/abs5/satz1
    @key p59a/abs5/z1
    @key p59a/abs5/z2
    @key p59a/abs5/s1 -/
def einspeisepflicht (verordnungVerlangt : Wertung) (stammdatenUebertragen vomMinisteriumErgaenzt formblattErhalten : Bool) : Wertung :=
  if !(stammdatenUebertragen && vomMinisteriumErgaenzt) then .nein
  else if formblattErhalten then verordnungVerlangt
  else verordnungVerlangt.und .offen

/-- § 59b Z 1 WRG: Gehört ein Wasserkörper oder Gebiet ins Verzeichnis der Schutzgebiete? Trinkwassergewinnung mit durchschnittlich mehr als 10 Kubikmeter (10 000 Liter) täglich oder
    für mehr als 50 Personen, eine dafür bestimmte künftige Nutzung oder ein Wasserschutzgebiet nach §§ 34, 35.
    @key p59b/z1 -/
def imVerzeichnisZ1 (fuerMenschlichenGebrauch : Bool) (literJeTag personen : Nat) (kuenftigBestimmt : Wertung) (schutzgebiet34oder35 : Bool) : Wertung :=
  if schutzgebiet34oder35 || (fuerMenschlichenGebrauch && (10000 < literJeTag || 50 < personen)) then .ja else kuenftigBestimmt

/-- Ein Versuch braucht eine Bewilligung nur bei Befürchtung. -/
theorem wrg_pumpversuch_nur_bei_befuerchtung :
    bewilligung56 .ja .ja .nein = .noetig ∧ bewilligung56 .ja .nein .ja = .noetig ∧ bewilligung56 .ja .nein .nein = .nichtNoetig ∧
    bewilligung56 .nein .ja .ja = .nichtNachSec56 ∧ bewilligung56 .offen .nein .nein = .nichtNoetig ∧ bewilligung56 .offen .ja .nein = .offen ∧
    bewilligung56 .ja .offen .nein = .offen := by
  decide

/-- Anzeige nur, wenn nicht § 38 die Bewilligung verlangt. -/
theorem wrg_anzeige57 :
    anzeige57 true .ja .nein = .anLandeshauptmann ∧ anzeige57 true .ja .ja = .bewilligungNach38 ∧ anzeige57 true .nein .nein = .nichtNachAbs1 ∧
    anzeige57 false .ja .nein = .nichtNachAbs1 ∧ anzeige57 true .ja .offen = .offen ∧ anzeige57 true .offen .nein = .offen := by
  decide

/-- Ohne Verlangen keine Mitwirkungspflicht, nicht zumutbar auch keine. -/
theorem wrg_mitwirkung58 :
    mitwirkung58 .ja true .ja = .ja ∧ mitwirkung58 .ja false .ja = .nein ∧ mitwirkung58 .ja true .nein = .nein ∧ mitwirkung58 .nein true .ja = .nein ∧
    mitwirkung58 .ja true .offen = .offen ∧ ersatzNach72Abs2 true .ja = .ja ∧ ersatzNach72Abs2 false .ja = .nein := by
  decide

/-- Dulden nur zur Gewässerkunde auf eigenem Grund; bei nicht amtlicher Maßnahme offen. -/
theorem wrg_duldung58_gewaesserkunde :
    duldungBescheid .ja .ja .ja .ja = .ja ∧ duldungBescheid .ja .nein .ja .ja = .nein ∧ duldungBescheid .ja .ja .nein .ja = .nein ∧
    duldungBescheid .nein .ja .ja .ja = .nein ∧ duldungBescheid .ja .ja .ja .nein = .offen ∧ duldungBescheid .ja .ja .ja .offen = .offen := by
  decide

/-- Meldepflicht nur, wenn auferlegt; Einsicht nur für behördliche Organe in vorhandenes Material. -/
theorem wrg_meldung_und_einsicht58 :
    hochwasserMeldepflicht58 .ja true = .ja ∧ hochwasserMeldepflicht58 .ja false = .nein ∧ hochwasserMeldepflicht58 .nein true = .nein ∧
    einsichtPflicht58 .ja true true = .ja ∧ einsichtPflicht58 .ja false true = .nein ∧ einsichtPflicht58 .ja true false = .nein ∧ einsichtPflicht58 .nein true true = .nein := by
  decide

/-- Gewässerkundliche Einrichtungen müssen auswertbare und vergleichbare Ergebnisse liefern. -/
theorem wrg_vergleichbarkeit57 :
    vergleichbarkeit57 .ja .ja .ja = .erfuellt ∧ vergleichbarkeit57 .ja .ja .nein = .verletzt ∧ vergleichbarkeit57 .ja .nein .ja = .verletzt ∧
    vergleichbarkeit57 .ja .ja .offen = .offen ∧ vergleichbarkeit57 .nein .nein .nein = .nichtErfasst ∧ vergleichbarkeit57 .offen .ja .ja = .offen := by
  decide

/-- Veröffentlicht werden darf nach Abs 4 nur ohne begründete Einwendungen. -/
theorem wrg_veroeffentlichung58 :
    veroeffentlichung58 false .offen = .keinHindernisNachAbs4 ∧ veroeffentlichung58 true .ja = .unzulaessig ∧ veroeffentlichung58 true .nein = .keinHindernisNachAbs4 ∧
    veroeffentlichung58 true .offen = .offen := by
  decide

/-- Drei Monate ab Kenntnis (Kenntnis 10. Februar 2026): 11. Mai 2026 (Montag) noch rechtzeitig, 12. Mai nicht; Postaufgabe vor dem Ende macht es offen. -/
theorem wrg_ersatz58_frist :
    ersatzFrist58 ⟨2026, 2, 10⟩ ⟨2026, 5, 11⟩ none = some .ja ∧ ersatzFrist58 ⟨2026, 2, 10⟩ ⟨2026, 5, 12⟩ none = some .nein ∧
    ersatzFrist58 ⟨2026, 2, 10⟩ ⟨2026, 5, 13⟩ (some ⟨2026, 5, 11⟩) = some .offen ∧ ersatzFrist58 ⟨2026, 2, 10⟩ ⟨2026, 5, 13⟩ (some ⟨2026, 5, 12⟩) = some .nein ∧
    ersatzFrist58 ⟨2026, 2, 10⟩ ⟨2026, 2, 10⟩ none = some .ja ∧ ersatzFrist58 ⟨2026, 2, 10⟩ ⟨2026, 2, 9⟩ none = none ∧
    ersatzFrist58 ⟨2026, 2, 10⟩ ⟨2026, 5, 12⟩ (some ⟨2026, 5, 13⟩) = none ∧ ersatzFrist58 ⟨1999, 12, 31⟩ ⟨2000, 1, 5⟩ none = some .offen ∧
    ersatzFrist58 ⟨2000, 1, 1⟩ ⟨2000, 1, 5⟩ none = some .ja ∧ ersatzFrist58 ⟨2026, 2, 10⟩ ⟨2026, 5, 11⟩ (some ⟨2026, 5, 11⟩) = some .ja ∧
    ersatzFrist58 ⟨2026, 9, 24⟩ ⟨2026, 12, 28⟩ none = some .offen := by
  decide +kernel

/-- Kenntnis vor dem 30. April 2020 mit Ende nach dem 21. März 2020: nach dem Ende offen. -/
theorem wrg_ersatz58_frist_2020 :
    ersatzFrist58 ⟨2020, 1, 10⟩ ⟨2020, 6, 1⟩ none = some .offen ∧ ersatzFrist58 ⟨2020, 4, 30⟩ ⟨2020, 9, 1⟩ none = some .offen ∧
    ersatzFrist58 ⟨2020, 5, 1⟩ ⟨2020, 9, 1⟩ none = some .nein ∧ ersatzFrist58 ⟨2019, 12, 22⟩ ⟨2020, 4, 1⟩ none = some .offen ∧
    ersatzFrist58 ⟨2019, 12, 20⟩ ⟨2020, 4, 1⟩ none = some .nein ∧ ersatzFrist58 ⟨2019, 12, 21⟩ ⟨2020, 4, 1⟩ none = some .nein := by
  decide +kernel

/-- Die Datenpflichten hängen an Ersuchen oder Verlangen; EU-Berichtsdaten sind jedenfalls zu liefern. -/
theorem wrg_datenpflichten :
    datenpflicht59 .ja true .nein .ja = .ja ∧ datenpflicht59 .ja true .nein .nein = .nein ∧ datenpflicht59 .ja false .ja .ja = .nein ∧
    datenpflicht59 .nein true .ja .ja = .nein ∧ auskunft59a .ja true .ja = .ja ∧ auskunft59a .ja false .ja = .nein ∧ auskunft59a .ja true .nein = .nein ∧
    datenBekanntgabe59i .ja true = .ja ∧ datenBekanntgabe59i .ja false = .nein := by
  decide

/-- Einspeisen erst nach der Vorleistung der Behörde. -/
theorem wrg_einspeisen_erst_nach_vorleistung :
    einspeisepflicht .ja true true true = .ja ∧ einspeisepflicht .ja false true true = .nein ∧ einspeisepflicht .ja true false true = .nein ∧
    einspeisepflicht .ja true true false = .offen ∧ einspeisepflicht .nein true true true = .nein ∧ einspeisepflicht .nein true true false = .nein := by
  decide

/-- Mehr als 10 Kubikmeter oder mehr als 50 Personen. -/
theorem wrg_schutzgebiet_grenzen :
    imVerzeichnisZ1 true 10000 50 .nein false = .nein ∧ imVerzeichnisZ1 true 10001 50 .nein false = .ja ∧ imVerzeichnisZ1 true 10000 51 .nein false = .ja ∧
    imVerzeichnisZ1 false 20000 100 .nein false = .nein ∧ imVerzeichnisZ1 false 0 0 .offen false = .offen ∧ imVerzeichnisZ1 false 0 0 .nein true = .ja := by
  decide

end AustrianLawLean.WRG.Eingriffe56
