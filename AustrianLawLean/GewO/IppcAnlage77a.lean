import AustrianLawLean.GewO.Genehmigungspflicht74
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: große Industrieanlagen mit besonderem Umweltrecht (§§ 71c, 77a, 77b, 81a bis 81d, 82a und 83a GewO 1994)

Eine ‚IPPC-Anlage‘ ist eine große Industrieanlage, für die besonderes Umweltrecht aus der EU gilt (etwa nach den ‚BVT-Schlussfolgerungen‘, das sind Beschlüsse der EU über die besten verfügbaren Techniken). Dieses
Modul rechnet, was der Bescheid enthalten muss, Emissionsgrenzwerte, Änderungen, Anpassung an neue Techniken, Inspektionen, Unfälle und die Auflassung.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 71c (`NOR40152957`) seit 12. Juli 2013, § 77a (`NOR40273277`) seit 24. Dezember 2025, § 77b (`NOR40152958`) seit 12. Juli 2013, § 81a (`NOR40152933`), § 81b (`NOR40152934`), § 81c (`NOR40152935`), § 81d (`NOR40152936`), § 82a (`NOR40152959`) und § 83a (`NOR40152960`) alle seit 12. Juli 2013.
Vor dem jeweiligen Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 71c GewO** (`NOR40152957`):
  * § 71c Abs 1 Satz 1: „Die in den BVT-Merkblättern enthaltenen BVT-Schlussfolgerungen sind als Referenzdokumente für die Genehmigung, die wesentliche Änderung und die Anpassung (§ 81b) von IPPC-Anlagen mit dem Tag der Veröffentlichung im Amtsblatt der Europäischen Union anzuwenden.“
  * § 71c Abs 1 Satz 2: „Bis zum Vorliegen von BVT-Schlussfolgerungen im Sinne des ersten Satzes gelten – mit Ausnahme der Festlegung von Emissionsgrenzwerten gemäß § 77b Abs. 2 und 3 – Schlussfolgerungen zum Stand der Technik aus BVT-Merkblättern, die von der Europäischen Kommission vor dem 6. Jänner 2011 angenommen worden sind, als Referenzdokumente für die Genehmigung oder die wesentliche Änderung von IPPC-Anlagen.“
  * § 71c Abs 2: „Der Bundesminister für Wirtschaft, Familie und Jugend veröffentlicht die Fundstellen der für IPPC-Anlagen relevanten BVT-Schlussfolgerungen und BVT-Merkblätter auf der Homepage des Bundesministeriums für Wirtschaft, Familie und Jugend.“
* **§ 77a GewO** (`NOR40273277`):
  * § 77a Abs 1 Satz 1: „Im Genehmigungsbescheid, in dem auf die eingelangten Stellungnahmen (§ 356a Abs. 2 und 4) Bedacht zu nehmen ist, ist über § 77 hinaus sicherzustellen, dass IPPC-Anlagen so errichtet, betrieben und aufgelassen werden, dass:“
  * § 77a Abs 1 Z 1: „alle geeigneten Vorsorgemaßnahmen gegen Umweltverschmutzungen, insbesondere durch den Einsatz von dem Stand der Technik entsprechenden technologischen Verfahren, Einrichtungen und Betriebsweisen sowie durch die effiziente Verwendung von Energie, getroffen werden;“
  * § 77a Abs 1 Z 2: „die notwendigen Maßnahmen ergriffen werden, um Unfälle zu verhindern und deren Folgen zu begrenzen;“
  * § 77a Abs 1 Z 3: „die erforderlichen Maßnahmen getroffen werden, um bei der Auflassung der IPPC-Anlage die Gefahr einer Umweltverschmutzung zu vermeiden und um einen zufrieden stellenden Zustand des IPPC-Anlagengeländes im Sinne des § 83a wiederherzustellen.“
  * § 77a Abs 2 Satz 1: „Soweit nicht bereits nach Abs. 1 geboten, hat der Genehmigungsbescheid für IPPC-Anlagen zu enthalten:“
  * § 77a Abs 2 Z 1: „jedenfalls dem Stand der Technik entsprechende Emissionsgrenzwerte für in der Anlage 4 zu diesem Bundesgesetz genannte Schadstoffe sowie für sonstige Schadstoffe, sofern sie von der IPPC-Anlage in relevanter Menge emittiert werden können, wobei die mögliche Verlagerung der Verschmutzung von einem Medium (Wasser, Luft, Boden) in ein anderes zu berücksichtigen ist, um zu einem hohen Schutzniveau für die Umwelt insgesamt beizutragen; gegebenenfalls dürfen andere dem Stand der Technik entsprechende technische Maßnahmen vorgesehen werden, die zu einem gleichwertigen Ergebnis führen, hierbei sind die technische Beschaffenheit der betreffenden IPPC-Anlage, ihr geographischer Standort und die jeweiligen örtlichen Umweltbedingungen zu berücksichtigen;“
  * § 77a Abs 2 Z 2: „Anforderungen an die Überwachung der Emissionen (einschließlich Messmethodik, Messhäufigkeit und Bewertungsverfahren sowie in den Fällen des § 77b Abs. 2 Z 2 der Vorgabe, dass die Ergebnisse der Überwachung der Emissionen für die gleichen Zeiträume und Referenzbedingungen verfügbar sein müssen wie für die mit den besten verfügbaren Techniken assoziierten Emissionswerte); die Überwachungsauflagen sind gegebenenfalls auf die in den BVT-Schlussfolgerungen beschriebenen Überwachungsanforderungen zu stützen;“
  * § 77a Abs 2 Z 3 Satz 1: „die Verpflichtung des Anlageninhabers, der Behörde regelmäßig, mindestens jedoch einmal jährlich, folgende Unterlagen zu übermitteln:“
  * § 77a Abs 2 Z 3 lit a: „Informationen auf der Grundlage der Ergebnisse der Emissionsüberwachung (Z 2) und sonstige erforderliche Daten, die der Behörde die Überprüfung der Einhaltung des konsensgemäßen Zustands ermöglichen und“
  * § 77a Abs 2 Z 3 lit b: „in den Fällen des § 77b Abs. 2 Z 2 eine Zusammenfassung der Ergebnisse der Emissionsüberwachung, die einen Vergleich mit den mit den besten verfügbaren Techniken assoziierten Emissionswerten ermöglicht;“
  * § 77a Abs 2 Z 4: „angemessene Auflagen zum Schutz des Bodens und des Grundwassers sowie angemessene Anforderungen an die regelmäßige Wartung und die Überwachung der Maßnahmen zur Vermeidung der Verschmutzung des Bodens und des Grundwassers;“
  * § 77a Abs 2 Z 5: „angemessene Anforderungen betreffend die wiederkehrende Überwachung des Bodens und des Grundwassers auf die relevanten gefährlichen Stoffe (§ 71b Z 6), die wahrscheinlich vor Ort anzutreffen sind, unter Berücksichtigung möglicher Boden- und Grundwasserverschmutzungen auf dem Gelände der IPPC-Anlage; die wiederkehrende Überwachung muss mindestens alle fünf Jahre für das Grundwasser und mindestens alle zehn Jahre für den Boden durchgeführt werden, es sei denn, diese Überwachung erfolgt anhand einer systematischen Beurteilung des Verschmutzungsrisikos;“
  * § 77a Abs 2 Z 6: „Maßnahmen für andere als normale Betriebsbedingungen.“
  * § 77a Abs 3: „Wird dem Genehmigungsbescheid ein Stand der Technik zugrunde gelegt, der in keiner der einschlägigen BVT-Schlussfolgerungen beschrieben ist, muss gewährleistet sein, dass die angewandte Technologie und die Art und Weise, wie die IPPC-Anlage geplant, gebaut, gewartet, betrieben und aufgelassen wird, unter Berücksichtigung der in der Anlage 6 zu diesem Bundesgesetz angeführten Kriterien bestimmt wird und dass die Anforderungen des § 77b erfüllt werden.“
  * § 77a Abs 4: „Enthalten die einschlägigen BVT-Schlussfolgerungen keine mit den besten verfügbaren Techniken assoziierten Emissionswerte, so muss gewährleistet sein, dass die gemäß Abs. 3 festgelegte Technik ein Umweltschutzniveau erreicht, das dem in den einschlägigen BVT-Schlussfolgerungen beschriebenen Stand der Technik gleichwertig ist.“
  * § 77a Abs 5: „Liegen für eine Tätigkeit oder einen Produktionsprozess in einer IPPC-Anlage keine BVT-Schlussfolgerungen vor oder decken diese Schlussfolgerungen nicht alle möglichen Umweltauswirkungen der Tätigkeit oder des Prozesses ab, so hat die Behörde nach Konsultation des Genehmigungswerbers die erforderlichen Auflagen auf der Grundlage des Standes der Technik unter Berücksichtigung der in der Anlage 6 zu diesem Bundesgesetz angeführten Kriterien vorzuschreiben.“
  * § 77a Abs 6: „Im Genehmigungsbescheid für IPPC-Anlagen sind über den Stand der Technik hinausgehende bestimmte, geeignete Auflagen vorzuschreiben, wenn und soweit dies zur Verhinderung des Überschreitens eines unionsrechtlich festgelegten Immissionsgrenzwertes erforderlich ist.“
  * § 77a Abs 7 Satz 1: „Die Behörde hat in einer in der betroffenen Gemeinde verbreiteten periodisch erscheinenden Zeitung und im Internet bekannt zu geben, dass die Entscheidung über die Genehmigung einer IPPC-Anlage innerhalb eines bestimmten, mindestens sechs Wochen betragenden, Zeitraums bei der Behörde während der Amtsstunden zur Einsichtnahme aufliegt.“
  * § 77a Abs 7 Satz 2: „Diese Bekanntgabe hat auch Angaben über das Verfahren zur Beteiligung der Öffentlichkeit zu enthalten.“
  * § 77a Abs 7 Satz 3: „Der Inhalt der Entscheidung ist der Öffentlichkeit jedenfalls auch im Internet (Weblink) zugänglich zu machen; dies gilt auch für Bescheide gemäß § 81b.“
  * § 77a Abs 7 Satz 4: „Betriebs- und Geschäftsgeheimnisse sind zu wahren.“
  * § 77a Abs 8 Satz 1: „Mit Ablauf von zwei Wochen nach der Bekanntgabe gemäß Abs. 7 gilt der Bescheid betreffend die Genehmigung einer IPPC-Anlage auch gegenüber jenen Personen als zugestellt, die sich am Verfahren nicht oder nicht rechtzeitig (§ 42 AVG) beteiligt und deshalb keine Parteistellung erlangt haben.“
  * § 77a Abs 8 Satz 2: „Ab dem Tag der Kundmachung im Internet ist solchen Personen, die glaubhaft machen, dass ihnen ein Beschwerderecht zukommt, Einsicht in den Verwaltungsakt zu gewähren.“
  * § 77a Abs 9: „Werden in einer Beschwerde gegen den Bescheid betreffend die Genehmigung einer IPPC-Anlage von einer gemäß § 19 Abs. 7 des Umweltverträglichkeitsprüfungsgesetzes 2000 – UVP-G 2000, BGBl. Nr. 697/1993, in der jeweils geltenden Fassung, anerkannten Umweltorganisation, die sich an dem Verfahren als Partei beteiligt hat, Einwendungen oder Gründe erstmals vorgebracht, sind diese nicht zulässig, wenn ihr erstmaliges Vorbringen im Rechtsmittelverfahren missbräuchlich oder unredlich ist.“
* **§ 77b GewO** (`NOR40152958`):
  * § 77b Abs 1 Satz 1: „Die Emissionsgrenzwerte für Schadstoffe im Sinne des § 77a Abs. 2 Z 1 gelten an dem Punkt, an dem die Emissionen die IPPC-Anlagenteile verlassen, wobei eine etwaige Verdünnung vor diesem Punkt bei der Festsetzung der Grenzwerte nicht berücksichtigt wird.“
  * § 77b Abs 1 Satz 2: „Die emittierte Schadstofffracht ist das zu minimierende Kriterium.“
  * § 77b Abs 1 Satz 3: „Die wasserrechtlichen Vorschriften bleiben unberührt.“
  * § 77b Abs 2 Satz 1: „Hinsichtlich der Emissionsgrenzwerte im Sinne des § 77a Abs. 2 muss durch eine der folgenden Maßnahmen sichergestellt werden, dass die Emissionen unter normalen Betriebsbedingungen die mit den besten verfügbaren Techniken assoziierten Emissionswerte der BVT-Schlussfolgerungen gemäß § 71c Abs. 1 nicht überschreiten:“
  * § 77b Abs 2 Z 1: „Festlegung von Emissionsgrenzwerten, die die mit den besten verfügbaren Techniken assoziierten Emissionswerte nicht überschreiten; diese Emissionsgrenzwerte werden für die gleichen oder kürzeren Zeiträume und unter denselben Referenzbedingungen ausgedrückt wie die mit den besten verfügbaren Techniken assoziierten Emissionswerte; oder“
  * § 77b Abs 2 Z 2: „Festlegung von Emissionsgrenzwerten, die in Bezug auf Werte, Zeiträume und Referenzbedingungen von den in der Z 1 angeführten Emissionsgrenzwerten abweichen; in diesem Fall hat die Behörde mindestens jährlich die Ergebnisse der Emissionsüberwachung zu bewerten, um sicherzustellen, dass die Emissionen unter normalen Betriebsbedingungen die mit den besten verfügbaren Techniken assoziierten Emissionswerte nicht überschritten haben.“
  * § 77b Abs 3 Satz 1: „Abweichend von Abs. 2 darf die Behörde unbeschadet des § 77a Abs. 6 in besonderen Fällen weniger strenge Emissionsgrenzwerte festlegen, wenn eine Bewertung ergibt, dass die Erreichung der mit den besten verfügbaren Techniken assoziierten Emissionswerte entsprechend der Beschreibung in den BVT-Schlussfolgerungen wegen des geografischen Standorts und der lokalen Umweltbedingungen der IPPC-Anlage oder der technischen Merkmale der IPPC-Anlage gemessen am Umweltnutzen zu unverhältnismäßig höheren Kosten führen würde.“
  * § 77b Abs 3 Satz 2: „Jedenfalls ist sicherzustellen, dass keine erheblichen Umweltverschmutzungen verursacht werden und ein hohes Schutzniveau für die Umwelt insgesamt erreicht wird.“
  * § 77b Abs 3 Satz 3: „Im Genehmigungsbescheid sind die Ergebnisse der Bewertung festzuhalten und die Vorschreibung weniger strenger Emissionsgrenzwerte im Sinne des ersten Satzes und die entsprechenden Auflagen zu begründen.“
  * § 77b Abs 4: „Die Behörde darf für einen Gesamtzeitraum von höchstens neun Monaten vorübergehende Abweichungen von den Auflagen im Sinne der Absätze 2 und 3 sowie von den gemäß § 77a Abs. 1 Z 1 zu treffenden Vorsorgemaßnahmen für die Erprobung und Anwendung von Zukunftstechniken genehmigen, sofern nach dem festgelegten Zeitraum die Anwendung der betreffenden Technik beendet wird oder im Rahmen der Tätigkeit mindestens die mit den besten verfügbaren Techniken assoziierten Emissionswerte erreicht werden.“
* **§ 81a GewO** (`NOR40152933`):
  * § 81a Satz 1: „Für die Änderung einer IPPC-Anlage gilt Folgendes:“
  * § 81a Z 1: „die wesentliche Änderung (das ist eine Änderung, die erhebliche nachteilige Auswirkungen auf den Menschen oder die Umwelt haben kann) bedarf einer Genehmigung im Sinne der §§ 77a und 77b; die Änderungsgenehmigung hat auch die bereits genehmigte Betriebsanlage so weit zu umfassen, als es wegen der Änderung zur Wahrung der im § 77a Abs. 1 umschriebenen Interessen gegenüber der bereits genehmigten Betriebsanlage erforderlich ist; als wesentliche Änderung gilt jedenfalls eine Änderung, die für sich genommen den in der Anlage 3 zu diesem Bundesgesetz jeweils festgelegten Schwellenwert erreicht, sofern ein solcher in der Anlage 3 zu diesem Bundesgesetz festgelegt ist;“
  * § 81a Z 2: „eine Änderung des Betriebs (das ist die Änderung der Beschaffenheit oder der Funktionsweise oder eine Erweiterung der Betriebsanlage, die Auswirkungen ausschließlich auf die Umwelt haben kann) ist der Behörde vom Betriebsanlageninhaber vier Wochen vorher anzuzeigen; die Behörde hat diese Anzeige, erforderlichenfalls unter Erteilung von bestimmten, geeigneten Aufträgen zur Erfüllung der in den §§ 77a und 77b und in den nach § 356b Abs. 1 mit anzuwendenden Verwaltungsvorschriften festgelegten Anforderungen, mit Bescheid zur Kenntnis zu nehmen; dieser Bescheid bildet einen Bestandteil des Genehmigungsbescheids;“
  * § 81a Z 3: „auf eine weder unter Z 1 noch unter Z 2 fallende Änderung ist § 81 anzuwenden, sofern dessen Voraussetzungen zutreffen.“
* **§ 81b GewO** (`NOR40152934`):
  * § 81b Abs 1 Satz 1: „Innerhalb eines Jahres nach der Veröffentlichung von BVT-Schlussfolgerungen zur Haupttätigkeit einer IPPC-Anlage hat der Anlageninhaber der Behörde mitzuteilen, ob sich der seine IPPC-Anlage betreffende Stand der Technik geändert hat; die Mitteilung hat gegebenenfalls den Antrag auf Festlegung weniger strenger Emissionsgrenzwerte im Sinne des § 77b Abs. 3 zu enthalten.“
  * § 81b Abs 1 Satz 2: „Gegebenenfalls sind umgehend die zur Anpassung an den Stand der Technik erforderlichen Anpassungsmaßnahmen zu treffen.“
  * § 81b Abs 1 Satz 3: „Die Mitteilung und die Anpassungsmaßnahmen haben auch jenen die IPPC-Anlage betreffenden BVT-Schlussfolgerungen Rechnung zu tragen, deren Erlassung oder Aktualisierung seit der Genehmigung oder seit der letzten Anpassung der IPPC-Anlage veröffentlicht wurden.“
  * § 81b Abs 1 Satz 4: „§ 81a bleibt unberührt.“
  * § 81b Abs 2: „Auf Aufforderung der Behörde hat der Betriebsanlageninhaber alle für die Überprüfung der Genehmigungsauflagen erforderlichen Informationen, insbesondere Ergebnisse der Emissionsüberwachung und sonstige Daten, die einen Vergleich des Betriebs der Anlage mit dem Stand der Technik gemäß der geltenden BVT-Schlussfolgerungen und mit den mit den besten verfügbaren Techniken assoziierten Emissionswerten ermöglichen, zu übermitteln.“
  * § 81b Abs 3 Satz 1: „Ergibt die Überprüfung der Behörde, dass der Anlageninhaber Maßnahmen im Sinne des ersten Absatzes nicht ausreichend getroffen hat, oder ist dies im Hinblick auf eine Vorschreibung von Emissionsgrenzwerten im Sinne des § 77b erforderlich, so hat die Behörde entsprechende Maßnahmen mit Bescheid anzuordnen.“
  * § 81b Abs 3 Satz 2: „§ 81a ist auf die Durchführung solcher behördlich angeordneter Maßnahmen nicht anzuwenden.“
  * § 81b Abs 3 Satz 3: „Auf Antrag im Sinne des Abs. 1 erster Satz zweiter Teilsatz dürfen unter den Voraussetzungen des § 77b Abs. 3 weniger strenge Emissionsgrenzwerte festgelegt werden; diese müssen bei der nächsten Anpassung im Sinne dieser Bestimmungen neu beurteilt werden.“
  * § 81b Abs 3 Satz 4: „Für die Überprüfung der IPPC-Anlage hat die Behörde die im Zuge der Überwachung oder der Umweltinspektionen (§ 82a) erlangten Informationen heranzuziehen.“
  * § 81b Abs 4: „Durch die Maßnahmen im Sinne der Absätze 1 und 3 muss sichergestellt sein, dass die IPPC-Anlage innerhalb von vier Jahren nach der Veröffentlichung der BVT-Schlussfolgerungen zur Haupttätigkeit der IPPC-Anlage den Anforderungen im Sinne der Absätze 1 und 3 entspricht.“
  * § 81b Abs 5 Satz 1: „Wenn die Behörde bei der Anpassung der Genehmigungsauflagen im Sinne dieser Bestimmungen in begründeten Fällen feststellt, dass mehr als vier Jahre ab Veröffentlichung von BVT-Schlussfolgerungen zur Einführung neuer bester verfügbarer Techniken notwendig sind, kann sie in den Genehmigungsauflagen im Einklang mit den Bestimmungen des § 77b Abs. 3 einen längeren Zeitraum festlegen.“
  * § 81b Abs 5 Satz 2: „Dabei ist auf die Ziele und Grundsätze gemäß § 77a Abs. 1 Bedacht zu nehmen.“
  * § 81b Abs 6 Satz 1: „Die Behörde hat jedenfalls auch dann den Konsens der IPPC-Anlage zu überprüfen und erforderlichenfalls entsprechende Anpassungsmaßnahmen im Sinne des Abs. 3 mit Bescheid anzuordnen, wenn“
  * § 81b Abs 6 Z 1: „die Betriebssicherheit die Anwendung anderer Techniken erfordert,“
  * § 81b Abs 6 Z 2: „dies zur Verhinderung des Überschreitens eines neuen oder geänderten unionsrechtlich festgelegten Immissionsgrenzwertes im Sinne des § 77a Abs. 6 erforderlich ist;“
  * § 81b Abs 6 Z 3: „die IPPC-Anlage von keinen BVT-Schlussfolgerungen erfasst ist und Entwicklungen des Standes der Technik eine erhebliche Verminderung der Emissionen ermöglichen.“
  * § 81b Abs 7: „Würden die gemäß Abs. 3 bis 6 vorzuschreibenden Maßnahmen eine IPPC-Anlage in ihrem Wesen verändern, so hat die Behörde § 79 Abs. 3 sinngemäß anzuwenden.“
  * § 81b Abs 8 Satz 1: „Ist die durch die Anlage verursachte Umweltverschmutzung (§ 71b Z 10) so stark, dass neue Emissionsgrenzwerte festgelegt werden müssen, so hat die Behörde den Inhaber einer IPPC-Anlage mit Bescheid zur Vorlage eines Konzepts zur Durchführung von Anpassungsmaßnahmen im Sinne des Abs. 1 innerhalb einer angemessenen Frist aufzufordern; die Vorlage dieses Konzepts gilt als Antrag auf Genehmigung einer wesentlichen Änderung gemäß § 81a Z 1.“
  * § 81b Abs 8 Satz 2: „Im Änderungsgenehmigungsbescheid hat die Behörde jedenfalls eine angemessene Frist zur Durchführung der Anpassungsmaßnahmen festzulegen.“
* **§ 81c GewO** (`NOR40152935`):
  * § 81c Satz 1: „Der Inhaber einer IPPC-Anlage hat die Behörde unverzüglich über einen nicht unter den Abschnitt 8a fallenden Unfall mit erheblichen Auswirkungen auf die Umwelt oder Vorfall mit erheblichen Auswirkungen auf die Umwelt zu unterrichten.“
  * § 81c Satz 2: „Er hat unverzüglich Maßnahmen zur Begrenzung der Umweltauswirkungen und zur Vermeidung weiterer möglicher Unfälle oder Vorfälle zu ergreifen.“
  * § 81c Satz 3: „Die Behörde hat erforderlichenfalls darüber hinausgehende geeignete Maßnahmen zur Begrenzung der Umweltauswirkungen und zur Vermeidung weiterer möglicher Unfälle oder Vorfälle mit Bescheid anzuordnen.“
* **§ 81d GewO** (`NOR40152936`):
  * § 81d Abs 1 Satz 1: „Der Inhaber einer IPPC-Anlage hat die Behörde bei Nichteinhaltung des Genehmigungskonsenses unverzüglich zu informieren und unverzüglich die erforderlichen Maßnahmen zu ergreifen, um sicherzustellen, dass die Einhaltung der Anforderungen so schnell wie möglich wieder hergestellt wird.“
  * § 81d Abs 1 Satz 2: „Die Behörde hat gegebenenfalls weitere zur Wiederherstellung der Einhaltung des Genehmigungskonsenses erforderliche Maßnahmen mit Bescheid aufzutragen.“
  * § 81d Abs 2: „Gemäß Abs. 1 angezeigte Mängel oder Abweichungen, für die in der Information Vorschläge zur unverzüglichen Behebung der Mängel oder zur unverzüglichen Beseitigung der Abweichungen vom konsensgemäßen Zustand enthalten sind, bilden keine Verwaltungsübertretungen im Sinne des § 366 Abs. 1 Z 3 oder gemäß § 367 Z 25, sofern die Voraussetzungen für eine Maßnahme gemäß § 360 Abs. 4 nicht vorliegen und die Behebung oder die Beseitigung der Behörde unverzüglich nachgewiesen werden.“
* **§ 82a GewO** (`NOR40152959`):
  * § 82a Abs 1: „IPPC-Anlagen müssen regelmäßigen Umweltinspektionen im Sinne der Absätze 2 bis 5 unterzogen werden; hinsichtlich der Beiziehung von Sachverständigen finden die §§ 52 bis 53a AVG Anwendung.“
  * § 82a Abs 2 Satz 1: „Auf Grundlage eines gemäß § 63a Abs. 2 und 3 AWG 2002 erstellten oder aktualisierten Inspektionsplans hat der Landeshauptmann regelmäßig Programme für routinemäßige Umweltinspektionen zu erstellen, in denen auch die Häufigkeit der Vor-Ort-Besichtigungen für die verschiedenen Arten von IPPC-Anlagen angegeben ist.“
  * § 82a Abs 2 Satz 2: „Der Zeitraum zwischen zwei Vor-Ort-Besichtigungen hat sich nach einer systematischen Beurteilung der mit der IPPC-Anlage verbundenen Umweltrisiken zu richten und darf ein Jahr bei IPPC-Anlagen der höchsten Risikostufe und drei Jahre bei IPPC-Anlagen der niedrigsten Risikostufe nicht überschreiten.“
  * § 82a Abs 2 Satz 3: „Wird bei einer Inspektion festgestellt, dass eine IPPC-Anlage in schwerwiegender Weise gegen den Genehmigungskonsens verstößt, so muss innerhalb der nächsten sechs Monate nach dieser Inspektion eine zusätzliche Vor-Ort-Besichtigung erfolgen.“
  * § 82a Abs 3 Satz 1: „Die systematische Beurteilung der Umweltrisiken hat sich mindestens auf folgende Kriterien zu stützen:“
  * § 82a Abs 3 Z 1: „mögliche und tatsächliche Auswirkungen der betreffenden IPPC-Anlagen auf die menschliche Gesundheit und auf die Umwelt unter Berücksichtigung der Emissionswerte und -typen, der Empfindlichkeit der örtlichen Umgebung und des Unfallrisikos;“
  * § 82a Abs 3 Z 2: „bisherige Einhaltung des Genehmigungskonsenses;“
  * § 82a Abs 4: „Nicht routinemäßige Umweltinspektionen müssen durchgeführt werden, um bei Beschwerden wegen ernsthaften Umweltbeeinträchtigungen, bei ernsthaften umweltbezogenen Unfällen und Vorfällen und bei Verstößen gegen die einschlägigen Rechtsvorschriften sobald wie möglich und gegebenenfalls vor Erteilung einer Genehmigung, einer Änderungsgenehmigung oder der Anpassung einer IPPC-Anlage im Sinne des § 81b Untersuchungen vorzunehmen.“
  * § 82a Abs 5 Satz 1: „Nach jeder Vor-Ort-Besichtigung hat die Behörde einen Bericht mit relevanten Feststellungen bezüglich der Einhaltung des Genehmigungskonsenses durch die betreffende IPPC-Anlage und Schlussfolgerungen zur etwaigen Notwendigkeit weiterer Maßnahmen zu erstellen.“
  * § 82a Abs 5 Satz 2: „Innerhalb von zwei Monaten nach der Vor-Ort-Besichtigung muss der Bericht dem IPPC-Anlageninhaber zur Stellungnahme übermittelt werden; innerhalb von vier Monaten nach der Vor-Ort-Besichtigung hat die Behörde den Bericht im Internet bekannt zu geben; diese Bekanntgabe hat jedenfalls eine Zusammenfassung des Berichts zu enthalten sowie den Hinweis, wo weiterführende Informationen zu erhalten sind.“
  * § 82a Abs 5 Satz 3: „Betriebs- und Geschäftsgeheimnisse sind zu wahren.“
  * § 82a Abs 5 Satz 4: „Die Behörde muss sicherstellen, dass der IPPC-Anlageninhaber die in dem Bericht angeführten Maßnahmen binnen angemessener Frist ergreift.“
* **§ 83a GewO** (`NOR40152960`):
  * § 83a Abs 1 Satz 1: „Im Fall der Auflassung einer IPPC-Anlage hat die Anzeige des Anlageninhabers gemäß § 83 Abs. 2 Folgendes zu enthalten:“
  * § 83a Abs 1 Z 1 Satz 1: „Bei Vorliegen eines Berichts über den Ausgangszustand gemäß § 353a Abs. 3 eine Bewertung des Standes der Boden- und Grundwasserverschmutzung durch relevante gefährliche Stoffe, die durch die IPPC-Anlage verwendet, erzeugt oder freigesetzt werden.“
  * § 83a Abs 1 Z 1 Satz 2: „Wurden durch die IPPC-Anlage erhebliche Boden- und Grundwasserverschmutzungen mit relevanten gefährlichen Stoffen (§ 71b Z 6) im Vergleich zu dem im Bericht über den Ausgangszustand angegebenen Zustand verursacht, eine Darstellung der erforderlichen Maßnahmen zur Beseitigung dieser Verschmutzung, um das Gelände in jenen Zustand zurückzuführen.“
  * § 83a Abs 1 Z 2 Satz 1: „Liegt ein Bericht über den Ausgangszustand gemäß § 353a Abs. 3 nicht vor, weil die Anpassung im Sinne des § 81b noch nicht erfolgt ist oder keine Verpflichtung zur Erstellung besteht, eine Bewertung, ob die Verschmutzung von Boden und Grundwasser auf dem Gelände eine ernsthafte Gefährdung der menschlichen Gesundheit oder der Umwelt als Folge der genehmigten Tätigkeiten darstellt.“
  * § 83a Abs 1 Z 2 Satz 2: „Bei Vorhandensein einer Gefährdung eine Darstellung der erforderlichen Maßnahmen zur Beseitigung, Verhütung, Eindämmung oder Verringerung relevanter gefährlicher Stoffe, damit das Gelände unter Berücksichtigung seiner derzeitigen oder genehmigten künftigen Nutzung keine solche Gefährdung mehr darstellt.“
  * § 83a Abs 2 Satz 1: „Werden vom Inhaber einer IPPC-Anlage bei endgültiger Einstellung der Tätigkeiten die gemäß Abs. 1 Z 1 erforderliche Bewertung oder allfällig notwendige Maßnahmen nicht angezeigt oder durchgeführt, hat die zuständige Behörde bei durch die Tätigkeiten verursachten erheblichen Boden- und Grundwasserverschmutzungen mit relevanten gefährlichen Stoffen im Vergleich zu dem im Bericht über den Ausgangszustand angegebenen Zustand die erforderlichen Maßnahmen zur Beseitigung dieser Verschmutzung mit Bescheid aufzutragen, um das Gelände in jenen Zustand zurückzuführen.“
  * § 83a Abs 2 Satz 2: „Dabei kann die technische Durchführbarkeit solcher Maßnahmen berücksichtigt werden.“
  * § 83a Abs 3: „Werden vom Inhaber einer IPPC-Anlage bei endgültiger Einstellung der Tätigkeiten die gemäß Abs. 1 Z 2 erforderliche Bewertung oder allfällig notwendige Maßnahmen nicht angezeigt oder durchgeführt, hat die zuständige Behörde bei einer durch die Tätigkeiten verursachten ernsthaften Gefährdung der menschlichen Gesundheit oder der Umwelt die erforderlichen Maßnahmen zur Beseitigung, Verhütung, Eindämmung oder Verringerung relevanter gefährlicher Stoffe mit Bescheid aufzutragen, damit das Gelände unter Berücksichtigung seiner derzeitigen oder genehmigten künftigen Nutzung keine solche Gefährdung mehr darstellt.“
  * § 83a Abs 4: „Die Behörde hat die bei der Auflassung einer IPPC-Anlage getroffenen Maßnahmen im Internet bekannt zu geben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Für die §§ 71c, 77a, 77b, 81a bis 81d, 82a und 83a wurde keine Rechtsprechung abgefragt.

## Spannungen

**Wortlautfragen:**

* § 82a Abs 2 nennt Höchstabstände für die höchste (ein Jahr) und die niedrigste Risikostufe (drei Jahre); für dazwischenliegende Stufen nennt er keinen eigenen Höchstwert. Das Modell gibt dort zwischen einem und drei Jahren ‚offen‘.
* § 77a Abs 9 schließt neues Vorbringen der Umweltorganisation nur bei Missbrauch oder Unredlichkeit aus (EuGH-Rechtsprechung zur Präklusion nicht selbst gelesen).
* § 77a Abs 8 lässt die Zustellfiktion ‚mit Ablauf von zwei Wochen‘ eintreten; fällt das Ende auf einen freien Tag, bleibt der Tag offen.

## Befunde

* **Wesentliche Änderung braucht eine Genehmigung, eine bloße Betriebsänderung eine Anzeige vier Wochen vorher (`wesentlich_oder_anzeige`).**
* **Die Anpassung an neue Techniken hat vier Jahre Zeit; die Mitteilung ein Jahr (`vier_jahre_anpassung`).**
* **Erprobung von Zukunftstechniken höchstens neun Monate (`neun_monate`).**

## Annahmen

* ‚Erhebliche nachteilige Auswirkungen‘, ‚angemessen‘, ‚erforderlich‘, ‚ernsthaft‘ sind Wertungen.
* Die vier Wochen vorher sind eine zurückberechnete Frist: am freien Tag offen.

## Nicht modelliert

* Die Anlagen 3, 4 und 6 zur Gewerbeordnung (Schadstoffe, Schwellenwerte, Kriterien): Eingaben.
* @nicht-modelliert 10007517/p71c/abs2: Veröffentlichung der Fundstellen auf der Homepage des Ministeriums; Behördenpflicht ohne Rechtsfolge.
* @nicht-modelliert 10007517/p77b/abs1/satz3: Vorbehalt, dass das Wasserrecht unberührt bleibt; rechnet nichts.
* @nicht-modelliert 10007517/p81b/abs1/satz4: Vorbehalt zu § 81a.
* @nicht-modelliert 10007517/p77a/abs7/satz3: Pflicht, den Inhalt der Entscheidung auch im Internet zugänglich zu machen; ohne Bedingung, nichts zu rechnen.
* @nicht-modelliert 10007517/p77a/abs7/satz4: Vorbehalt, dass Betriebs- und Geschäftsgeheimnisse gewahrt bleiben; welche Angaben das sind, rechnet nichts.
* @nicht-modelliert 10007517/p77b/abs1/satz2: Ziel (die emittierte Fracht ist zu minimieren), ohne Schwelle; nichts zu rechnen.
* @nicht-modelliert 10007517/p81b/abs3/satz4: Arbeitsauftrag an die Behörde, Informationen aus Überwachung und Inspektionen heranzuziehen.
* @nicht-modelliert 10007517/p82a/abs5/satz3: Vorbehalt der Betriebs- und Geschäftsgeheimnisse.
* @nicht-modelliert 10007517/p82a/abs2/satz1: Planungspflicht des Landeshauptmanns (Inspektionsprogramm) ohne Rechtsfolge für die Anlage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 71c, 77a, 77b, 81a, 81b, 81c, 81d, 82a, 83a GewO | `wesentlich_oder_anzeige`, `vier_jahre_anpassung`, `neun_monate`

namespace AustrianLawLean.GewO.IppcAnlage77a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung Fristfunktion argKalender)

/-- Beginn der gelesenen Fassungen der §§ 71c, 77b, 81a bis 81d, 82a und 83a (BGBl. I Nr. 125/2013). -/
def fassung2013 : Datum := ⟨2013, 7, 12⟩
/-- Beginn der gelesenen Fassung des § 77a. -/
def fassung77a : Datum := ⟨2025, 12, 24⟩

/-! ## § 71c: BVT-Schlussfolgerungen und ältere Merkblätter -/

/-- Was die Behörde vornimmt. -/
inductive Zweck where
  | genehmigung
  | wesentlicheAenderung
  | anpassung81b
  /-- Festlegung von Emissionsgrenzwerten nach § 77b Abs 2 und 3. -/
  | emissionsgrenzwerte
  deriving DecidableEq, Repr

/-- **§ 71c Abs 1 Satz 1:** BVT-Schlussfolgerungen sind für Genehmigung, wesentliche Änderung und Anpassung von IPPC-Anlagen ab dem Tag der Veröffentlichung im Amtsblatt anzuwenden.
    * @key 10007517/p71c/abs1/satz1 -/
def bvtSchlussfolgerungenAnzuwenden (tag veroeffentlicht : Datum) : Option Bool :=
  seit fassung2013 tag (Datum.le veroeffentlicht tag)

/-- **§ 71c Abs 1 Satz 2:** Solange keine Schlussfolgerungen vorliegen, gelten die vor dem 6. Jänner 2011 von der Kommission angenommenen BVT-Merkblätter für Genehmigung oder wesentliche Änderung, nicht für die
    Festlegung von Emissionsgrenzwerten nach § 77b Abs 2 und 3.
    * @key 10007517/p71c/abs1/satz2 -/
def merkblattAlsReferenz (tag merkblattAngenommen : Datum) (schlussfolgerungenLiegenVor : Bool) (z : Zweck) : Option Bool :=
  seit fassung2013 tag
    (!schlussfolgerungenLiegenVor && Datum.lt merkblattAngenommen ⟨2011, 1, 6⟩ &&
      (match z with
       | .genehmigung | .wesentlicheAenderung => true
       | .anpassung81b | .emissionsgrenzwerte => false))

/-! ## § 77a: der Genehmigungsbescheid -/

/-- Was § 77a Abs 1 sicherzustellen verlangt. -/
structure Vorsorge where
  vorsorgeGegenVerschmutzung : Wertung
  unfallverhuetung : Wertung
  auflassungsvorsorge : Wertung

/-- **§ 77a Abs 1:** Alle drei Ziele müssen sichergestellt sein.
    * @key 10007517/p77a/abs1/satz1
    * @key 10007517/p77a/abs1/z1
    * @key 10007517/p77a/abs1/z2
    * @key 10007517/p77a/abs1/z3 -/
def zieleSichergestellt (tag : Datum) (v : Vorsorge) : Option Wertung :=
  seit fassung77a tag (Wertung.und v.vorsorgeGegenVerschmutzung (Wertung.und v.unfallverhuetung v.auflassungsvorsorge))

/-- Was der Bescheid nach Abs 2 enthält. -/
structure Bescheidinhalt where
  /-- Z 1: Emissionsgrenzwerte (oder gleichwertige Maßnahmen). -/
  emissionsgrenzwerte : Bool
  /-- Z 2: Anforderungen an die Überwachung. -/
  ueberwachung : Bool
  /-- Z 3: Berichtspflicht mindestens einmal jährlich. -/
  berichtMindestensJaehrlich : Bool
  /-- Z 4: Auflagen zum Schutz von Boden und Grundwasser samt Wartung. -/
  bodenUndGrundwasser : Bool
  /-- Z 5: Überwachungsabstand des Grundwassers in Jahren. -/
  grundwasserAbstandJahre : Nat
  /-- Z 5: Überwachungsabstand des Bodens in Jahren. -/
  bodenAbstandJahre : Nat
  /-- Z 5: statt fester Abstände eine systematische Beurteilung des Verschmutzungsrisikos. -/
  systematischeRisikobeurteilung : Bool
  /-- Z 6: Maßnahmen für andere als normale Betriebsbedingungen. -/
  andereBetriebsbedingungen : Bool

/-- **§ 77a Abs 2 Z 5:** Die Wiederholungsabstände höchstens fünf (Grundwasser) und zehn Jahre (Boden), außer die Überwachung beruht auf einer systematischen Risikobeurteilung.
    * @key 10007517/p77a/abs2/z5 -/
def abstaendeZulaessig (b : Bescheidinhalt) : Bool :=
  b.systematischeRisikobeurteilung || (decide (b.grundwasserAbstandJahre ≤ 5) && decide (b.bodenAbstandJahre ≤ 10))

/-- **§ 77a Abs 2:** Enthält der Bescheid jeden Punkt (soweit nicht schon nach Abs 1 geboten)?
    * @key 10007517/p77a/abs2/satz1
    * @key 10007517/p77a/abs2/z1
    * @key 10007517/p77a/abs2/z2
    * @key 10007517/p77a/abs2/z3
    * @key 10007517/p77a/abs2/z4
    * @key 10007517/p77a/abs2/z6 -/
def bescheidVollstaendig (tag : Datum) (b : Bescheidinhalt) : Option Bool :=
  seit fassung77a tag
    (b.emissionsgrenzwerte && b.ueberwachung && b.berichtMindestensJaehrlich && b.bodenUndGrundwasser && abstaendeZulaessig b && b.andereBetriebsbedingungen)

/-- **§ 77a Abs 3 und 4:** Beruht der Bescheid auf einem Stand der Technik, den keine Schlussfolgerung beschreibt, muss die Technik nach den Kriterien der Anlage 6 bestimmt werden und die Anforderungen des § 77b erfüllen;
    für diese ‚gemäß Abs. 3 festgelegte Technik‘ muss zusätzlich das Schutzniveau gleichwertig sein, wenn die Schlussfolgerungen keine Emissionswerte nennen. Zu einer beschriebenen Technik sagen beide Absätze nichts.
    * @key 10007517/p77a/abs3
    * @key 10007517/p77a/abs4 -/
def andereTechnikZulaessig (tag : Datum) (schlussfolgerungNenntTechnik schlussfolgerungNenntEmissionswerte : Bool) (nachAnlage6Bestimmt erfuellt77b gleichwertig : Wertung) : Option Wertung :=
  seit fassung77a tag
    (if schlussfolgerungNenntTechnik then .ja
     else Wertung.und (Wertung.und nachAnlage6Bestimmt erfuellt77b) (if schlussfolgerungNenntEmissionswerte then .ja else gleichwertig))

/-- **§ 77a Abs 5:** Fehlen Schlussfolgerungen oder decken sie nicht alle Umweltwirkungen ab, hat die Behörde Auflagen nach dem Stand der Technik vorzuschreiben. Diese Pflicht hängt nicht an der Konsultation.
    * @key 10007517/p77a/abs5 -/
def auflagenNachStandDerTechnik (tag : Datum) (schlussfolgerungenDeckenAb : Bool) : Option Bool :=
  seit fassung77a tag (!schlussfolgerungenDeckenAb)

/-- **§ 77a Abs 5, Art des Vorgehens:** Die Auflagen sind ‚nach Konsultation des Genehmigungswerbers‘ vorzuschreiben. Wo der Absatz nicht greift, gibt es nichts zu konsultieren. -/
def konsultationEingehalten (tag : Datum) (schlussfolgerungenDeckenAb antragstellerKonsultiert : Bool) : Option Bool :=
  seit fassung77a tag (schlussfolgerungenDeckenAb || antragstellerKonsultiert)

/-- **§ 77a Abs 6:** Weitergehende Auflagen sind vorzuschreiben, wenn und soweit sie nötig sind, um einen unionsrechtlichen Immissionsgrenzwert nicht zu überschreiten.
    * @key 10007517/p77a/abs6 -/
def mehrAlsStandDerTechnik (tag : Datum) (unionsrechtlicherImmissionsgrenzwertBesteht : Bool) (zurVerhinderungDerUeberschreitungErforderlich : Wertung) : Option Wertung :=
  seit fassung77a tag (Wertung.und (Wertung.ofBool unionsrechtlicherImmissionsgrenzwertBesteht) zurVerhinderungDerUeberschreitungErforderlich)

/-! ## § 77a Abs 7 bis 9: Öffentlichkeit und Rechtsmittel -/

/-- **§ 77a Abs 7 Satz 1 und 2:** Bekanntgabe in einer verbreiteten periodischen Zeitung und im Internet, mit einem Auflagezeitraum von mindestens sechs Wochen und Angaben zur Öffentlichkeitsbeteiligung.
    * @key 10007517/p77a/abs7/satz1
    * @key 10007517/p77a/abs7/satz2 -/
def bekanntgabeOrdnungsgemaess (tag : Datum) (zeitung internet angabenZurBeteiligung : Bool) (auflageTage : Nat) : Option Bool :=
  seit fassung77a tag (zeitung && internet && angabenZurBeteiligung && decide (42 ≤ auflageTage))

/-- **§ 77a Abs 8 Satz 1:** Zwei Wochen nach der Bekanntgabe gilt der Bescheid auch Personen als zugestellt, die sich nicht oder nicht rechtzeitig beteiligt und darum keine Parteistellung erlangt haben.
    * @key 10007517/p77a/abs8/satz1 -/
def zustellfiktion (tag bekanntgabe : Datum) (beteiligtUndPartei : Bool) : Option Wertung :=
  seit fassung77a tag
    (if beteiligtUndPartei then .nein
     else Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage bekanntgabe 14) tag))

/-- **§ 77a Abs 8 Satz 2:** Ab der Kundmachung im Internet ist Personen Akteneinsicht zu gewähren, die glaubhaft machen, ein Beschwerderecht zu haben.
    * @key 10007517/p77a/abs8/satz2 -/
def akteneinsicht (tag kundmachungImInternet : Datum) (beschwerderechtGlaubhaft : Wertung) : Option Wertung :=
  seit fassung77a tag (Wertung.und (Wertung.ofBool (Datum.le kundmachungImInternet tag)) beschwerderechtGlaubhaft)

/-- **§ 77a Abs 9:** Erstmals in der Beschwerde vorgebrachte Einwendungen einer am Verfahren als Partei beteiligten anerkannten Umweltorganisation sind unzulässig, wenn das erstmalige Vorbringen missbräuchlich
    oder unredlich ist. Zu anderen Beschwerdeführern und früherem Vorbringen sagt der Absatz nichts (etwa die Präklusion nach § 42 AVG bleibt möglich).
    * @key 10007517/p77a/abs9 -/
def vorbringenZulaessig (tag : Datum) (anerkannteOrganisationAlsPartei erstmalsInDerBeschwerde : Bool) (missbraeuchlichOderUnredlich : Wertung) : Option Wertung :=
  seit fassung77a tag
    (if anerkannteOrganisationAlsPartei && erstmalsInDerBeschwerde then Wertung.nicht missbraeuchlichOderUnredlich else .offen)

/-! ## § 77b: Emissionsgrenzwerte -/

/-- **§ 77b Abs 1 Satz 1:** Die Grenzwerte gelten an dem Punkt, an dem die Emissionen die Anlagenteile verlassen; eine Verdünnung davor zählt nicht.
    * @key 10007517/p77b/abs1/satz1 -/
def grenzwertGiltAmAustritt (tag : Datum) (messpunktIstAustritt verduennungBeruecksichtigt : Bool) : Option Bool :=
  seit fassung2013 tag (messpunktIstAustritt && !verduennungBeruecksichtigt)

/-- Die Wahl der Grenzwerte nach Abs 2. -/
inductive Grenzwertwahl where
  /-- Z 1: die assoziierten Emissionswerte werden nicht überschritten, gleiche oder kürzere Zeiträume und Referenzbedingungen. -/
  | nachBvtAssoziiert (nichtUeberschritten gleicheOderKuerzereZeitraeume gleicheReferenz : Bool)
  /-- Z 2: abweichende Werte, Zeiträume, Referenzbedingungen; dann jährliche Bewertung. -/
  | abweichend (mindestensJaehrlicheBewertung : Bool) (tatsaechlichNichtUeberschritten : Wertung)
  deriving DecidableEq, Repr

/-- **§ 77b Abs 2:** Unter normalen Betriebsbedingungen dürfen die assoziierten Emissionswerte nicht überschritten werden; eine der beiden Maßnahmen stellt das sicher.
    * @key 10007517/p77b/abs2/satz1
    * @key 10007517/p77b/abs2/z1
    * @key 10007517/p77b/abs2/z2 -/
def emissionswerteEingehalten (tag : Datum) (w : Grenzwertwahl) : Option Wertung :=
  seit fassung2013 tag
    (match w with
     | .nachBvtAssoziiert n z r => Wertung.ofBool (n && z && r)
     | .abweichend j g => Wertung.und (Wertung.ofBool j) g)

/-- **§ 77b Abs 3:** Weniger strenge Grenzwerte nur, wenn die Werte wegen Standort, Umwelt oder Technik unverhältnismäßig hohe Kosten brächten, keine erheblichen Verschmutzungen entstehen, ein hohes Schutzniveau besteht
    und die Ergebnisse im Bescheid festgehalten und begründet werden.
    * @key 10007517/p77b/abs3/satz1
    * @key 10007517/p77b/abs3/satz2
    * @key 10007517/p77b/abs3/satz3 -/
def wenigerStrengZulaessig (tag : Datum) (unverhaeltnismaessigeKosten erheblicheVerschmutzung hohesSchutzniveau : Wertung) (imBescheidBegruendet : Bool) : Option Wertung :=
  seit fassung2013 tag
    (Wertung.und unverhaeltnismaessigeKosten (Wertung.und (Wertung.nicht erheblicheVerschmutzung)
      (Wertung.und hohesSchutzniveau (Wertung.ofBool imBescheidBegruendet))))

/-- **§ 77b Abs 4:** Abweichungen zur Erprobung von Zukunftstechniken: insgesamt höchstens neun Monate, und danach wird die Technik beendet oder die Emissionswerte werden erreicht.
    * @key 10007517/p77b/abs4 -/
def erprobungZulaessig (tag : Datum) (gesamtMonate : Nat) (nachherBeendetOderWerteErreicht : Bool) : Option Bool :=
  seit fassung2013 tag (decide (gesamtMonate ≤ 9) && nachherBeendetOderWerteErreicht)

/-! ## § 81a: Änderung einer IPPC-Anlage -/

/-- Das Verfahren für eine Änderung. -/
inductive Verfahren where
  /-- Z 1: Genehmigung nach §§ 77a und 77b. -/
  | aenderungsgenehmigung
  /-- Z 2: Anzeige vier Wochen vorher. -/
  | anzeigeVierWochenVorher
  /-- Z 3: § 81 ist anzuwenden (sofern dessen Voraussetzungen zutreffen). -/
  | paragraph81
  | offen
  deriving DecidableEq, Repr

/-- **§ 81a:** Eine wesentliche Änderung (erhebliche nachteilige Wirkung auf Mensch oder Umwelt, jedenfalls bei Erreichen des Schwellenwerts der Anlage 3) braucht die Genehmigung; eine Änderung des Betriebs, die nur
    die Umwelt berühren kann, die Anzeige; alles Übrige § 81.
    * @key 10007517/p81a/t1/satz1
    * @key 10007517/p81a/z1
    * @key 10007517/p81a/z2
    * @key 10007517/p81a/z3 -/
def verfahrenFuerAenderung (tag : Datum) (erheblicheNachteiligeWirkung : Wertung) (erreichtSchwellenwertAnlage3 nurUmweltwirkungMoeglich : Bool) : Option Verfahren :=
  seit fassung2013 tag
    (if erreichtSchwellenwertAnlage3 then .aenderungsgenehmigung
     else match erheblicheNachteiligeWirkung with
       | .ja => .aenderungsgenehmigung
       | .nein => if nurUmweltwirkungMoeglich then .anzeigeVierWochenVorher else .paragraph81
       | .offen => .offen)

/-- **§ 81a Z 2:** Die Anzeige muss vier Wochen vor der Änderung eingelangt sein; bei freiem Tag am rechnerischen Ende bleibt es offen. -/
def anzeigeRechtzeitig81a (tag anzeige aenderung : Datum) : Option Wertung :=
  seit fassung2013 tag
    ((Fristfunktion.ende .rueckwaertsBehoerde argKalender (aenderung.toTag - 28)).rechtzeitig anzeige.toTag)

/-! ## § 81b: Anpassung an neue BVT-Schlussfolgerungen -/

/-- **§ 81b Abs 1 Satz 1 und 3:** Ein Jahr nach der Veröffentlichung von Schlussfolgerungen zur Haupttätigkeit: Mitteilung, ob sich der Stand der Technik geändert hat.
    * @key 10007517/p81b/abs1/satz1
    * @key 10007517/p81b/abs1/satz3 -/
def mitteilungRechtzeitig (tag veroeffentlicht mitteilung : Datum) : Option Wertung :=
  seit fassung2013 tag (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre veroeffentlicht 1) mitteilung)

/-- **§ 81b Abs 1 Satz 2:** Gegebenenfalls sind umgehend Anpassungsmaßnahmen zu treffen.
    * @key 10007517/p81b/abs1/satz2 -/
def anpassungUmgehend (tag : Datum) (standDerTechnikGeaendert anpassungErforderlich : Wertung) : Option Wertung :=
  seit fassung2013 tag (Wertung.und standDerTechnikGeaendert anpassungErforderlich)

/-- **§ 81b Abs 2:** Auf Aufforderung sind die Informationen für die Überprüfung zu übermitteln.
    * @key 10007517/p81b/abs2 -/
def informationenZuUebermitteln (tag : Datum) (aufgefordert erforderlichFuerUeberpruefung : Bool) : Option Bool :=
  seit fassung2013 tag (aufgefordert && erforderlichFuerUeberpruefung)

/-- **§ 81b Abs 3 Satz 1:** Hat der Inhaber nicht genug getan oder ist es wegen der Grenzwerte nötig, ordnet die Behörde Maßnahmen an.
    * @key 10007517/p81b/abs3/satz1 -/
def massnahmenAnzuordnen (tag : Datum) (nichtAusreichendGetroffen fuerGrenzwerteErforderlich : Wertung) : Option Wertung :=
  seit fassung2013 tag (Wertung.oder nichtAusreichendGetroffen fuerGrenzwerteErforderlich)

/-- **§ 81b Abs 3 Satz 2:** § 81a gilt nicht für die angeordneten Maßnahmen; sonst gilt die Antwort nach § 81a.
    * @key 10007517/p81b/abs3/satz2 -/
def verfahrenFuerDurchfuehrung (tag : Datum) (behoerdlichAngeordnet : Bool) (nach81a : Verfahren) : Option (Option Verfahren) :=
  seit fassung2013 tag (if behoerdlichAngeordnet then none else some nach81a)

/-- **§ 81b Abs 3 Satz 3:** Auf Antrag dürfen weniger strenge Grenzwerte unter den Voraussetzungen des § 77b Abs 3 festgelegt werden; bei der nächsten Anpassung neu zu beurteilen.
    * @key 10007517/p81b/abs3/satz3 -/
def wenigerStrengBeiAnpassung (tag : Datum) (antragInDerMitteilung : Bool) (voraussetzungen77bAbs3 : Wertung) : Option Wertung :=
  seit fassung2013 tag (Wertung.und (Wertung.ofBool antragInDerMitteilung) voraussetzungen77bAbs3)

/-- **§ 81b Abs 4:** Binnen vier Jahren nach der Veröffentlichung muss die Anlage entsprechen (Abs 5: in begründeten Fällen länger). -/
def anpassungsfristEnde (veroeffentlicht : Datum) : Datum := Datum.plusJahre veroeffentlicht 4

/-- **§ 81b Abs 4 und 5:** Ist die Anpassung am Tag `tag` rechtzeitig? Die Behörde kann in begründeten Fällen eine längere Frist festlegen (dann zählt sie).
    * @key 10007517/p81b/abs4
    * @key 10007517/p81b/abs5/satz1 -/
def anpassungRechtzeitig (tag veroeffentlicht fertig : Datum) (laengereFristFestgelegt : Option Datum) : Option Wertung :=
  seit fassung2013 tag
    (match laengereFristFestgelegt with
     | some l => rechtzeitigMitOderOhneVerschiebung l fertig
     | none => rechtzeitigMitOderOhneVerschiebung (anpassungsfristEnde veroeffentlicht) fertig)

/-- **§ 81b Abs 5:** Einen längeren Zeitraum kann die Behörde nur in begründeten Fällen festlegen, wenn mehr als vier Jahre notwendig sind, im Einklang mit § 77b Abs 3 und unter Bedachtnahme auf die Ziele
    des § 77a Abs 1.
    * @key 10007517/p81b/abs5/satz2 -/
def laengereFristZulaessig (tag : Datum) (begruendet mehrAlsVierJahreNotwendig einklangMit77bAbs3 aufZieleDes77aBedachtgenommen : Wertung) : Option Wertung :=
  seit fassung2013 tag
    (Wertung.und begruendet (Wertung.und mehrAlsVierJahreNotwendig (Wertung.und einklangMit77bAbs3 aufZieleDes77aBedachtgenommen)))

/-- Die Anlässe des Abs 6. -/
structure Anlaesse81b where
  betriebssicherheitVerlangtAndereTechniken : Wertung
  neuerOderGeaenderterImmissionsgrenzwert : Wertung
  keineSchlussfolgerungenAberNeueTechnikMindertErheblich : Wertung

/-- **§ 81b Abs 6:** Die Behörde überprüft jedenfalls auch dann und ordnet erforderlichenfalls an.
    * @key 10007517/p81b/abs6/satz1
    * @key 10007517/p81b/abs6/z1
    * @key 10007517/p81b/abs6/z2
    * @key 10007517/p81b/abs6/z3 -/
def ueberpruefungsAnlass (tag : Datum) (a : Anlaesse81b) : Option Wertung :=
  seit fassung2013 tag (Wertung.oder a.betriebssicherheitVerlangtAndereTechniken
    (Wertung.oder a.neuerOderGeaenderterImmissionsgrenzwert a.keineSchlussfolgerungenAberNeueTechnikMindertErheblich))

/-- **§ 81b Abs 7:** Würden die Maßnahmen die Anlage im Wesen verändern, ist § 79 Abs 3 sinngemäß anzuwenden (Sanierungskonzept).
    * @key 10007517/p81b/abs7 -/
def sanierungskonzeptStattMassnahmen (tag : Datum) (massnahmenNoetig anlageImWesenVeraendert : Wertung) : Option Wertung :=
  seit fassung2013 tag (Wertung.und massnahmenNoetig anlageImWesenVeraendert)

/-- **§ 81b Abs 8:** Ist die Verschmutzung so stark, dass neue Grenzwerte festgelegt werden müssen, fordert die Behörde ein Konzept; dessen Vorlage gilt als Antrag auf wesentliche Änderung; der Bescheid legt eine
    angemessene Frist fest.
    * @key 10007517/p81b/abs8/satz1
    * @key 10007517/p81b/abs8/satz2 -/
def konzeptVorlageGiltAlsAntrag (tag : Datum) (neueGrenzwerteNoetig konzeptVorgelegt : Bool) : Option Bool :=
  seit fassung2013 tag (neueGrenzwerteNoetig && konzeptVorgelegt)

/-! ## §§ 81c und 81d: Unfälle und Nichteinhaltung -/

/-- **§ 81c Satz 1 und 2:** Über einen nicht unter Abschnitt 8a fallenden Unfall oder Vorfall mit erheblichen Umweltauswirkungen unverzüglich unterrichten und Maßnahmen ergreifen.
    * @key 10007517/p81c/t1/satz1
    * @key 10007517/p81c/t1/satz2 -/
def unfallMeldepflicht (tag : Datum) (unterAbschnitt8a : Bool) (erheblicheUmweltauswirkung : Wertung) : Option Wertung :=
  seit fassung2013 tag (if unterAbschnitt8a then .nein else erheblicheUmweltauswirkung)

/-- **§ 81c Satz 3:** Die Behörde ordnet erforderlichenfalls weitergehende Maßnahmen an.
    * @key 10007517/p81c/t1/satz3 -/
def weitereMassnahmenAnzuordnen (tag : Datum) (weitergehendeErforderlich : Wertung) (unfallMeldepflichtig : Wertung) : Option Wertung :=
  seit fassung2013 tag (Wertung.und unfallMeldepflichtig weitergehendeErforderlich)

/-- **§ 81d Abs 1:** Bei Nichteinhaltung des Genehmigungsstands sofort informieren und Maßnahmen ergreifen; die Behörde trägt gegebenenfalls weitere auf.
    * @key 10007517/p81d/abs1/satz1
    * @key 10007517/p81d/abs1/satz2 -/
def informationBeiNichteinhaltung (tag : Datum) (ippcAnlage : Bool) (konsensNichtEingehalten : Wertung) : Option Wertung :=
  seit fassung2013 tag (Wertung.und (Wertung.ofBool ippcAnlage) konsensNichtEingehalten)

/-- **§ 81d Abs 2:** Die angezeigten Mängel sind keine Verwaltungsübertretung nach § 366 Abs 1 Z 3 oder § 367 Z 25, wenn Vorschläge zur unverzüglichen Behebung enthalten sind, die Voraussetzungen für eine Maßnahme
    nach § 360 Abs 4 nicht vorliegen und die Behebung unverzüglich nachgewiesen wird.
    * @key 10007517/p81d/abs2 -/
def straffreiNach81d (tag : Datum) (nachAbs1Angezeigt mitVorschlaegen : Bool) (voraussetzungen360Abs4 : Wertung) (behebungUnverzueglichNachgewiesen : Wertung) : Option Wertung :=
  seit fassung2013 tag
    (Wertung.und (Wertung.ofBool (nachAbs1Angezeigt && mitVorschlaegen))
      (Wertung.und (Wertung.nicht voraussetzungen360Abs4) behebungUnverzueglichNachgewiesen))

/-! ## § 82a: Umweltinspektionen -/

/-- **§ 82a Abs 1:** IPPC-Anlagen sind regelmäßig zu inspizieren (eine aufgelassene nicht mehr, Lesart); für Sachverständige gelten §§ 52 bis 53a AVG.
    * @key 10007517/p82a/abs1 -/
def inspektionspflichtig (tag : Datum) (istIppcAnlage aufgelassen : Bool) : Option Bool :=
  seit fassung2013 tag (istIppcAnlage && !aufgelassen)

/-- Die Risikostufe der Anlage. -/
inductive Risikostufe where
  | hoechste
  | mittlere
  | niedrigste
  deriving DecidableEq, Repr

/-- **§ 82a Abs 2 Satz 2:** Ist ein Abstand von `monate` Monaten zwischen zwei Besichtigungen zulässig? Höchstens ein Jahr bei höchstem, drei bei niedrigstem Risiko; dazwischen nennt der Text nur die Grenzen.
    * @key 10007517/p82a/abs2/satz2 -/
def besichtigungsabstandZulaessig (tag : Datum) (stufe : Risikostufe) (monate : Nat) : Option Wertung :=
  seit fassung2013 tag
    (match stufe with
     | .hoechste => Wertung.ofBool (decide (monate ≤ 12))
     | .niedrigste => Wertung.ofBool (decide (monate ≤ 36))
     | .mittlere => if monate ≤ 12 then .ja else if monate ≤ 36 then .offen else .nein)

/-- **§ 82a Abs 2 Satz 3:** Nach einem schwerwiegenden Verstoß folgt innerhalb von sechs Monaten eine zusätzliche Besichtigung.
    * @key 10007517/p82a/abs2/satz3 -/
def zusatzbesichtigungRechtzeitig (tag inspektion besichtigung : Datum) : Option Wertung :=
  seit fassung2013 tag (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate inspektion 6) besichtigung)

/-- Die Kriterien der Risikobeurteilung nach Abs 3. -/
structure Risikokriterien where
  auswirkungenBeruecksichtigt : Bool
  bisherigeEinhaltungBeruecksichtigt : Bool
  teilnahmeAnUmweltbetriebspruefungBeruecksichtigt : Bool

/-- **§ 82a Abs 3:** Die Beurteilung stützt sich mindestens auf diese drei Kriterien.
    * @key 10007517/p82a/abs3/satz1
    * @key 10007517/p82a/abs3/z1
    * @key 10007517/p82a/abs3/z2
    * @key 10007517/p82a/abs3/z3 -/
def beurteilungVollstaendig (tag : Datum) (k : Risikokriterien) : Option Bool :=
  seit fassung2013 tag (k.auswirkungenBeruecksichtigt && k.bisherigeEinhaltungBeruecksichtigt && k.teilnahmeAnUmweltbetriebspruefungBeruecksichtigt)

/-- **§ 82a Abs 4:** Nicht routinemäßige Inspektionen bei Beschwerden wegen ernsthafter Umweltbeeinträchtigungen, bei ernsthaften Unfällen und Vorfällen und bei Verstößen.
    * @key 10007517/p82a/abs4 -/
def sonderinspektionNoetig (tag : Datum) (beschwerdeErnsthaft ernsthafterUnfallOderVorfall verstoss : Bool) : Option Bool :=
  seit fassung2013 tag (beschwerdeErnsthaft || ernsthafterUnfallOderVorfall || verstoss)

/-- **§ 82a Abs 5 Satz 1 und 2:** Nach jeder Besichtigung ein Bericht; an den Inhaber binnen zwei, im Internet binnen vier Monaten, mit Zusammenfassung und Hinweis auf weitere Informationen.
    * @key 10007517/p82a/abs5/satz1
    * @key 10007517/p82a/abs5/satz2 -/
def berichtRechtzeitig (tag besichtigung andenInhaber imInternet : Datum) (zusammenfassungUndHinweis : Bool) : Option Wertung :=
  seit fassung2013 tag
    (Wertung.und (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate besichtigung 2) andenInhaber)
      (Wertung.und (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate besichtigung 4) imInternet) (Wertung.ofBool zusammenfassungUndHinweis)))

/-- **§ 82a Abs 5 Satz 4:** Die Behörde stellt sicher, dass die Maßnahmen des Berichts in angemessener Frist ergriffen werden.
    * @key 10007517/p82a/abs5/satz4 -/
def massnahmenInAngemessenerFrist (tag : Datum) (ergriffen : Bool) (fristAngemessen : Wertung) : Option Wertung :=
  seit fassung2013 tag (Wertung.und (Wertung.ofBool ergriffen) fristAngemessen)

/-! ## § 83a: Auflassung einer IPPC-Anlage -/

/-- Was die Anzeige nach § 83 Abs 2 enthalten muss. -/
structure Auflassungsanzeige where
  /-- Die Bewertung des Standes der Boden- und Grundwasserverschmutzung bzw. der Gefährdung. -/
  bewertung : Bool
  /-- Die Maßnahmen zur Beseitigung bzw. Verringerung. -/
  massnahmenDargestellt : Bool

/-- **§ 83a Abs 1:** Mit Bericht über den Ausgangszustand: Bewertung, und bei erheblicher Verschmutzung die Maßnahmen; ohne Bericht: Bewertung, ob eine ernsthafte Gefährdung besteht, und bei Gefährdung die Maßnahmen.
    * @key 10007517/p83a/abs1/satz1
    * @key 10007517/p83a/abs1/z1/satz1
    * @key 10007517/p83a/abs1/z1/satz2
    * @key 10007517/p83a/abs1/z2/satz1
    * @key 10007517/p83a/abs1/z2/satz2 -/
def auflassungsanzeigeVollstaendig (tag : Datum) (a : Auflassungsanzeige) (verschmutzungOderGefaehrdung : Wertung) : Option Wertung :=
  seit fassung2013 tag
    (Wertung.und (Wertung.ofBool a.bewertung) (if a.massnahmenDargestellt then .ja else Wertung.nicht verschmutzungOderGefaehrdung))

/-- **§ 83a Abs 2 und 3:** Fehlen Bewertung oder Maßnahmen, trägt die Behörde bei erheblicher Verschmutzung bzw. ernsthafter Gefährdung Maßnahmen auf (bei Abs 2 kann die technische Durchführbarkeit berücksichtigt werden).
    * @key 10007517/p83a/abs2/satz1
    * @key 10007517/p83a/abs2/satz2
    * @key 10007517/p83a/abs3 -/
def massnahmenAufzutragen (tag : Datum) (nichtAngezeigtOderDurchgefuehrt : Bool) (erheblicheVerschmutzungOderErnsteGefaehrdung : Wertung) : Option Wertung :=
  seit fassung2013 tag (Wertung.und (Wertung.ofBool nichtAngezeigtOderDurchgefuehrt) erheblicheVerschmutzungOderErnsteGefaehrdung)

/-- **§ 83a Abs 4:** Die bei der Auflassung getroffenen Maßnahmen sind im Internet bekannt zu geben.
    * @key 10007517/p83a/abs4 -/
def massnahmenImInternet (tag : Datum) (ippcAnlage massnahmenGetroffen : Bool) : Option Bool :=
  seit fassung2013 tag (ippcAnlage && massnahmenGetroffen)

/-! ## Sätze -/

/-- Erheblich nachteilig oder Schwellenwert: Genehmigung; sonst Anzeige bei Umweltwirkung allein, sonst § 81. -/
theorem wesentlich_oder_anzeige :
    verfahrenFuerAenderung ⟨2026, 1, 1⟩ .ja false true = some .aenderungsgenehmigung ∧
    verfahrenFuerAenderung ⟨2026, 1, 1⟩ .nein true false = some .aenderungsgenehmigung ∧
    verfahrenFuerAenderung ⟨2026, 1, 1⟩ .nein false true = some .anzeigeVierWochenVorher ∧
    verfahrenFuerAenderung ⟨2026, 1, 1⟩ .nein false false = some .paragraph81 := by decide

/-- Veröffentlichung am 2. März 2022: Anpassung bis 2. März 2026 rechtzeitig, am 5. März 2026 nicht. -/
theorem vier_jahre_anpassung :
    anpassungRechtzeitig ⟨2026, 3, 1⟩ ⟨2022, 3, 2⟩ ⟨2026, 3, 2⟩ none = some .ja ∧
    anpassungRechtzeitig ⟨2026, 3, 1⟩ ⟨2022, 3, 2⟩ ⟨2026, 3, 5⟩ none = some .nein := by decide

/-- Neun Monate Erprobung gehen, zehn nicht. -/
theorem neun_monate : erprobungZulaessig ⟨2026, 1, 1⟩ 9 true = some true ∧ erprobungZulaessig ⟨2026, 1, 1⟩ 10 true = some false := by
  decide

/-- Die Zustellfiktion: am 14. Tag noch nicht, danach schon. -/
theorem zustellfiktion_nach_zwei_wochen :
    zustellfiktion ⟨2026, 3, 16⟩ ⟨2026, 3, 2⟩ false = some .nein ∧
    zustellfiktion ⟨2026, 3, 17⟩ ⟨2026, 3, 2⟩ false = some .ja ∧
    zustellfiktion ⟨2026, 3, 17⟩ ⟨2026, 3, 2⟩ true = some .nein := by decide

/-- Sechs Wochen Auflage sind das Mindeste. -/
theorem sechs_wochen_auflage :
    bekanntgabeOrdnungsgemaess ⟨2026, 1, 1⟩ true true true 42 = some true ∧
    bekanntgabeOrdnungsgemaess ⟨2026, 1, 1⟩ true true true 41 = some false := by decide

/-- Ohne Konsultation sind die Auflagen trotzdem vorzuschreiben; die Konsultation ist die Art des Vorgehens. -/
theorem auflagen_auch_ohne_konsultation :
    auflagenNachStandDerTechnik ⟨2026, 12, 25⟩ false = some true ∧
    konsultationEingehalten ⟨2026, 12, 25⟩ false false = some false := by decide

/-! ## Grenzfälle: jede Bedingung einzeln, beide Seiten der Schwellen -/

set_option maxRecDepth 4000 in
theorem grenze_bvt :
    let t : Datum := ⟨2013, 7, 12⟩
    let v : Datum := ⟨2013, 7, 11⟩
    let a : Datum := ⟨2011, 1, 5⟩
    bvtSchlussfolgerungenAnzuwenden t t = some true ∧
    bvtSchlussfolgerungenAnzuwenden t ⟨2013, 7, 13⟩ = some false ∧
    bvtSchlussfolgerungenAnzuwenden v v = none ∧
    merkblattAlsReferenz t a false .genehmigung = some true ∧
    merkblattAlsReferenz t a false .wesentlicheAenderung = some true ∧
    merkblattAlsReferenz t a false .anpassung81b = some false ∧
    merkblattAlsReferenz t a false .emissionsgrenzwerte = some false ∧
    merkblattAlsReferenz t a true .genehmigung = some false ∧
    merkblattAlsReferenz t ⟨2011, 1, 6⟩ false .genehmigung = some false ∧
    merkblattAlsReferenz v a false .genehmigung = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_bescheid :
    let t : Datum := ⟨2025, 12, 24⟩
    let v : Datum := ⟨2025, 12, 23⟩
    let b : Bescheidinhalt := ⟨true, true, true, true, 5, 10, false, true⟩
    zieleSichergestellt t ⟨.ja, .ja, .ja⟩ = some .ja ∧
    zieleSichergestellt t ⟨.nein, .ja, .ja⟩ = some .nein ∧
    zieleSichergestellt t ⟨.ja, .nein, .ja⟩ = some .nein ∧
    zieleSichergestellt t ⟨.ja, .ja, .nein⟩ = some .nein ∧
    zieleSichergestellt v ⟨.ja, .ja, .ja⟩ = none ∧
    abstaendeZulaessig b = true ∧
    abstaendeZulaessig { b with grundwasserAbstandJahre := 6 } = false ∧
    abstaendeZulaessig { b with bodenAbstandJahre := 11 } = false ∧
    abstaendeZulaessig { b with grundwasserAbstandJahre := 6, systematischeRisikobeurteilung := true } = true ∧
    bescheidVollstaendig t b = some true ∧
    bescheidVollstaendig t { b with emissionsgrenzwerte := false } = some false ∧
    bescheidVollstaendig t { b with ueberwachung := false } = some false ∧
    bescheidVollstaendig t { b with berichtMindestensJaehrlich := false } = some false ∧
    bescheidVollstaendig t { b with bodenUndGrundwasser := false } = some false ∧
    bescheidVollstaendig t { b with bodenAbstandJahre := 11 } = some false ∧
    bescheidVollstaendig t { b with andereBetriebsbedingungen := false } = some false ∧
    bescheidVollstaendig v b = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_technik :
    let t : Datum := ⟨2025, 12, 24⟩
    let v : Datum := ⟨2025, 12, 23⟩
    andereTechnikZulaessig t true true .nein .nein .nein = some .ja ∧
    andereTechnikZulaessig t false true .ja .ja .nein = some .ja ∧
    andereTechnikZulaessig t false true .nein .ja .ja = some .nein ∧
    andereTechnikZulaessig t false true .ja .nein .ja = some .nein ∧
    andereTechnikZulaessig t true false .ja .ja .nein = some .ja ∧
    andereTechnikZulaessig t false false .ja .ja .ja = some .ja ∧
    andereTechnikZulaessig t false false .ja .ja .nein = some .nein ∧
    andereTechnikZulaessig v true true .ja .ja .ja = none ∧
    auflagenNachStandDerTechnik t false = some true ∧
    auflagenNachStandDerTechnik t true = some false ∧
    auflagenNachStandDerTechnik v false = none ∧
    konsultationEingehalten t false false = some false ∧
    konsultationEingehalten t false true = some true ∧
    konsultationEingehalten t true false = some true ∧
    konsultationEingehalten v false true = none ∧
    mehrAlsStandDerTechnik t true .ja = some .ja ∧
    mehrAlsStandDerTechnik t false .ja = some .nein ∧
    mehrAlsStandDerTechnik t true .nein = some .nein ∧
    mehrAlsStandDerTechnik v true .ja = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_oeffentlichkeit :
    let t : Datum := ⟨2025, 12, 24⟩
    let v : Datum := ⟨2025, 12, 23⟩
    bekanntgabeOrdnungsgemaess t false true true 42 = some false ∧
    bekanntgabeOrdnungsgemaess t true false true 42 = some false ∧
    bekanntgabeOrdnungsgemaess t true true false 42 = some false ∧
    bekanntgabeOrdnungsgemaess v true true true 42 = none ∧
    zustellfiktion v ⟨2025, 1, 1⟩ false = none ∧
    akteneinsicht t t .ja = some .ja ∧
    akteneinsicht t ⟨2025, 12, 25⟩ .ja = some .nein ∧
    akteneinsicht t t .nein = some .nein ∧
    akteneinsicht v v .ja = none ∧
    vorbringenZulaessig t true true .nein = some .ja ∧
    vorbringenZulaessig t true true .ja = some .nein ∧
    vorbringenZulaessig t false true .ja = some .offen ∧
    vorbringenZulaessig t true false .ja = some .offen ∧
    vorbringenZulaessig v true true .nein = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_emissionswerte :
    let t : Datum := ⟨2013, 7, 12⟩
    let v : Datum := ⟨2013, 7, 11⟩
    grenzwertGiltAmAustritt t true false = some true ∧
    grenzwertGiltAmAustritt t false false = some false ∧
    grenzwertGiltAmAustritt t true true = some false ∧
    grenzwertGiltAmAustritt v true false = none ∧
    emissionswerteEingehalten t (.nachBvtAssoziiert true true true) = some .ja ∧
    emissionswerteEingehalten t (.nachBvtAssoziiert false true true) = some .nein ∧
    emissionswerteEingehalten t (.nachBvtAssoziiert true false true) = some .nein ∧
    emissionswerteEingehalten t (.nachBvtAssoziiert true true false) = some .nein ∧
    emissionswerteEingehalten t (.abweichend true .ja) = some .ja ∧
    emissionswerteEingehalten t (.abweichend false .ja) = some .nein ∧
    emissionswerteEingehalten t (.abweichend true .nein) = some .nein ∧
    emissionswerteEingehalten v (.abweichend true .ja) = none ∧
    wenigerStrengZulaessig t .ja .nein .ja true = some .ja ∧
    wenigerStrengZulaessig t .nein .nein .ja true = some .nein ∧
    wenigerStrengZulaessig t .ja .ja .ja true = some .nein ∧
    wenigerStrengZulaessig t .ja .nein .nein true = some .nein ∧
    wenigerStrengZulaessig t .ja .nein .ja false = some .nein ∧
    wenigerStrengZulaessig v .ja .nein .ja true = none ∧
    erprobungZulaessig t 9 false = some false ∧
    erprobungZulaessig v 9 true = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_aenderung81a :
    let t : Datum := ⟨2013, 7, 12⟩
    let v : Datum := ⟨2013, 7, 11⟩
    verfahrenFuerAenderung t .offen false false = some .offen ∧
    verfahrenFuerAenderung v .ja false false = none ∧
    anzeigeRechtzeitig81a t ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧
    anzeigeRechtzeitig81a t ⟨2026, 3, 4⟩ ⟨2026, 3, 30⟩ = some .nein ∧
    anzeigeRechtzeitig81a v ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_anpassung :
    let t : Datum := ⟨2013, 7, 12⟩
    let v : Datum := ⟨2013, 7, 11⟩
    let a : Datum := ⟨2022, 3, 2⟩
    mitteilungRechtzeitig t a ⟨2023, 3, 2⟩ = some .ja ∧
    mitteilungRechtzeitig t a ⟨2023, 3, 3⟩ = some .nein ∧
    mitteilungRechtzeitig v a a = none ∧
    anpassungUmgehend t .ja .ja = some .ja ∧
    anpassungUmgehend t .nein .ja = some .nein ∧
    anpassungUmgehend t .ja .nein = some .nein ∧
    anpassungUmgehend v .ja .ja = none ∧
    informationenZuUebermitteln t true true = some true ∧
    informationenZuUebermitteln t false true = some false ∧
    informationenZuUebermitteln t true false = some false ∧
    informationenZuUebermitteln v true true = none ∧
    massnahmenAnzuordnen t .ja .nein = some .ja ∧
    massnahmenAnzuordnen t .nein .ja = some .ja ∧
    massnahmenAnzuordnen t .nein .nein = some .nein ∧
    massnahmenAnzuordnen v .ja .ja = none ∧
    verfahrenFuerDurchfuehrung t true .paragraph81 = some none ∧
    verfahrenFuerDurchfuehrung t false .paragraph81 = some (some .paragraph81) ∧
    verfahrenFuerDurchfuehrung v false .paragraph81 = none ∧
    wenigerStrengBeiAnpassung t true .ja = some .ja ∧
    wenigerStrengBeiAnpassung t false .ja = some .nein ∧
    wenigerStrengBeiAnpassung t true .nein = some .nein ∧
    wenigerStrengBeiAnpassung v true .ja = none ∧
    anpassungRechtzeitig t a ⟨2028, 3, 2⟩ (some ⟨2028, 3, 2⟩) = some .ja ∧
    anpassungRechtzeitig t a ⟨2028, 3, 3⟩ (some ⟨2028, 3, 2⟩) = some .nein ∧
    anpassungRechtzeitig v a a none = none ∧
    laengereFristZulaessig t .ja .ja .ja .ja = some .ja ∧
    laengereFristZulaessig t .nein .ja .ja .ja = some .nein ∧
    laengereFristZulaessig t .ja .nein .ja .ja = some .nein ∧
    laengereFristZulaessig t .ja .ja .nein .ja = some .nein ∧
    laengereFristZulaessig t .ja .ja .ja .nein = some .nein ∧
    laengereFristZulaessig v .ja .ja .ja .ja = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_anlaesse_unfall :
    let t : Datum := ⟨2013, 7, 12⟩
    let v : Datum := ⟨2013, 7, 11⟩
    ueberpruefungsAnlass t ⟨.ja, .nein, .nein⟩ = some .ja ∧
    ueberpruefungsAnlass t ⟨.nein, .ja, .nein⟩ = some .ja ∧
    ueberpruefungsAnlass t ⟨.nein, .nein, .ja⟩ = some .ja ∧
    ueberpruefungsAnlass t ⟨.nein, .nein, .nein⟩ = some .nein ∧
    ueberpruefungsAnlass v ⟨.ja, .ja, .ja⟩ = none ∧
    sanierungskonzeptStattMassnahmen t .ja .ja = some .ja ∧
    sanierungskonzeptStattMassnahmen t .nein .ja = some .nein ∧
    sanierungskonzeptStattMassnahmen t .ja .nein = some .nein ∧
    sanierungskonzeptStattMassnahmen v .ja .ja = none ∧
    konzeptVorlageGiltAlsAntrag t true true = some true ∧
    konzeptVorlageGiltAlsAntrag t false true = some false ∧
    konzeptVorlageGiltAlsAntrag t true false = some false ∧
    konzeptVorlageGiltAlsAntrag v true true = none ∧
    unfallMeldepflicht t false .ja = some .ja ∧
    unfallMeldepflicht t true .ja = some .nein ∧
    unfallMeldepflicht t false .nein = some .nein ∧
    unfallMeldepflicht v false .ja = none ∧
    weitereMassnahmenAnzuordnen t .ja .ja = some .ja ∧
    weitereMassnahmenAnzuordnen t .nein .ja = some .nein ∧
    weitereMassnahmenAnzuordnen t .ja .nein = some .nein ∧
    weitereMassnahmenAnzuordnen v .ja .ja = none ∧
    informationBeiNichteinhaltung t true .ja = some .ja ∧
    informationBeiNichteinhaltung t false .ja = some .nein ∧
    informationBeiNichteinhaltung t true .nein = some .nein ∧
    informationBeiNichteinhaltung v true .ja = none ∧
    straffreiNach81d t true true .nein .ja = some .ja ∧
    straffreiNach81d t false true .nein .ja = some .nein ∧
    straffreiNach81d t true false .nein .ja = some .nein ∧
    straffreiNach81d t true true .ja .ja = some .nein ∧
    straffreiNach81d t true true .nein .nein = some .nein ∧
    straffreiNach81d v true true .nein .ja = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_inspektion :
    let t : Datum := ⟨2013, 7, 12⟩
    let v : Datum := ⟨2013, 7, 11⟩
    let i : Datum := ⟨2026, 3, 2⟩
    inspektionspflichtig t true false = some true ∧
    inspektionspflichtig t false false = some false ∧
    inspektionspflichtig t true true = some false ∧
    inspektionspflichtig v true false = none ∧
    besichtigungsabstandZulaessig t .hoechste 12 = some .ja ∧
    besichtigungsabstandZulaessig t .hoechste 13 = some .nein ∧
    besichtigungsabstandZulaessig t .niedrigste 36 = some .ja ∧
    besichtigungsabstandZulaessig t .niedrigste 37 = some .nein ∧
    besichtigungsabstandZulaessig t .mittlere 12 = some .ja ∧
    besichtigungsabstandZulaessig t .mittlere 13 = some .offen ∧
    besichtigungsabstandZulaessig t .mittlere 36 = some .offen ∧
    besichtigungsabstandZulaessig t .mittlere 37 = some .nein ∧
    besichtigungsabstandZulaessig v .hoechste 1 = none ∧
    zusatzbesichtigungRechtzeitig t i ⟨2026, 9, 2⟩ = some .ja ∧
    zusatzbesichtigungRechtzeitig t i ⟨2026, 9, 3⟩ = some .nein ∧
    zusatzbesichtigungRechtzeitig v i i = none ∧
    beurteilungVollstaendig t ⟨true, true, true⟩ = some true ∧
    beurteilungVollstaendig t ⟨false, true, true⟩ = some false ∧
    beurteilungVollstaendig t ⟨true, false, true⟩ = some false ∧
    beurteilungVollstaendig t ⟨true, true, false⟩ = some false ∧
    beurteilungVollstaendig v ⟨true, true, true⟩ = none ∧
    sonderinspektionNoetig t true false false = some true ∧
    sonderinspektionNoetig t false true false = some true ∧
    sonderinspektionNoetig t false false true = some true ∧
    sonderinspektionNoetig t false false false = some false ∧
    sonderinspektionNoetig v true true true = none := by decide

set_option maxRecDepth 4000 in
theorem grenze_bericht_auflassung :
    let t : Datum := ⟨2013, 7, 12⟩
    let v : Datum := ⟨2013, 7, 11⟩
    let b : Datum := ⟨2026, 3, 2⟩
    berichtRechtzeitig t b ⟨2026, 5, 2⟩ ⟨2026, 7, 2⟩ true = some .ja ∧
    berichtRechtzeitig t b ⟨2026, 5, 5⟩ ⟨2026, 7, 2⟩ true = some .nein ∧
    berichtRechtzeitig t b ⟨2026, 5, 2⟩ ⟨2026, 7, 3⟩ true = some .nein ∧
    berichtRechtzeitig t b ⟨2026, 5, 2⟩ ⟨2026, 7, 2⟩ false = some .nein ∧
    berichtRechtzeitig v b b b true = none ∧
    massnahmenInAngemessenerFrist t true .ja = some .ja ∧
    massnahmenInAngemessenerFrist t false .ja = some .nein ∧
    massnahmenInAngemessenerFrist t true .nein = some .nein ∧
    massnahmenInAngemessenerFrist v true .ja = none ∧
    auflassungsanzeigeVollstaendig t ⟨true, true⟩ .ja = some .ja ∧
    auflassungsanzeigeVollstaendig t ⟨false, true⟩ .nein = some .nein ∧
    auflassungsanzeigeVollstaendig t ⟨true, false⟩ .nein = some .ja ∧
    auflassungsanzeigeVollstaendig t ⟨true, false⟩ .ja = some .nein ∧
    auflassungsanzeigeVollstaendig v ⟨true, true⟩ .ja = none ∧
    massnahmenAufzutragen t true .ja = some .ja ∧
    massnahmenAufzutragen t false .ja = some .nein ∧
    massnahmenAufzutragen t true .nein = some .nein ∧
    massnahmenAufzutragen v true .ja = none ∧
    massnahmenImInternet t true true = some true ∧
    massnahmenImInternet t false true = some false ∧
    massnahmenImInternet t true false = some false ∧
    massnahmenImInternet v true true = none := by decide

theorem grenze_anzeige_vier_wochen :
    anzeigeRechtzeitig81a ⟨2026, 1, 7⟩ ⟨2026, 3, 3⟩ ⟨2026, 3, 30⟩ = some .nein := by decide

end AustrianLawLean.GewO.IppcAnlage77a
