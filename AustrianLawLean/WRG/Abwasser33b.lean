import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Abwasser: Emissionsgrenzen und Sanierung alter Anlagen (§§ 33b bis 33d WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 33b (`NOR40151485`), § 33c (`NOR40191815`), § 33d (`NOR40191816`). § 33b gilt in dieser Fassung seit 19. Juni 2013, die §§ 33c und 33d seit 26. April 2017.

Zitate:
* **§ 33b WRG:**
  * § 33b Abs 1 Satz 1: „Bei der Bewilligung von Abwassereinleitungen in Gewässer oder in eine bewilligte Kanalisation hat die Behörde jedenfalls die nach dem Stand der Technik möglichen Auflagen zur Begrenzung von Frachten und Konzentrationen schädlicher Abwasserinhaltsstoffe vorzuschreiben.“
  * § 33b Abs 1 Satz 2: „Bei Abwassereinleitungen in eine bewilligte Kanalisation kann dabei die Wirkung bzw. Berücksichtigung der Reinigungsleistung einer Abwasserreinigungsanlage bei der Festsetzung der Emissionsgrenzwerte der betreffenden Anlage berücksichtigt werden, sofern ein insgesamt gleichwertiges Umweltschutzniveau sichergestellt wird und es nicht zu einer höheren Belastung der Umwelt kommt.“
  * § 33b Abs 2 Satz 1: „Die Einleitung gefährlicher Abwasserinhaltsstoffe darf nur so weit bewilligt werden, als nach dem Stand der Technik die Vermeidung nicht möglich ist und die wasserwirtschaftlichen Verhältnisse, insbesondere bestehende Nutzungen und die bereits vorhandene Belastung, eine Einleitung zulassen.“
  * § 33b Abs 2 Satz 2: „Gefährliche Abwasserinhaltsstoffe, deren Einleitung auf Grund der Bestimmung des § 33b seit 1. Juli 1990 befristet bewilligt worden ist, gelten auf die Dauer des Gesamtkonsenses als bewilligt.“
  * § 33b Abs 2 Satz 3: „Anläßlich der Vorlage des Überprüfungsbefundes im Sinne des § 134 Abs. 2 hat der Wasserberechtigte darzulegen, ob die Einleitung gefährlicher Abwasserinhaltsstoffe nach dem Stand der Technik weiterhin nicht vermeidbar ist.“
  * § 33b Abs 3 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat durch Verordnung unter Bedachtnahme auf die wasserwirtschaftlichen Verhältnisse, auf den Stand der Abwasserreinigungstechnik sowie unter Bedachtnahme auf die Möglichkeiten zur Verringerung des Abwasseranfalls Emissionswerte in Form von Grenzwerten oder Mittelwerten für Konzentrationen oder spezifische Frachten festzulegen.“
  * § 33b Abs 3 Satz 2: „Die Emissionswerte für bestehende (§ 33c) und neu zu bewilligende Anlagen sind, soweit es nach dem Stand der Abwasserreinigungstechnik oder nach dem Stand der Vermeidungstechnik erforderlich ist, getrennt festzulegen.“
  * § 33b Abs 3 Satz 3: „Eine derartige Verordnung bedarf hinsichtlich des zugrundezulegenden Standes der Technik zur Abwasserreinigung und der Möglichkeiten zur Verringerung des Abwasseranfalls des Einvernehmens mit dem Bundesminister für wirtschaftliche Angelegenheiten und dem Bundesminister für Umwelt, Jugend und Familie.“
  * § 33b Abs 4: „Die Auswahl schädlicher und gefährlicher Abwasserinhaltsstoffe sowie die Festlegung von Emissionswerten (Abs. 3) hat insbesondere unter Bedachtnahme auf Art, Herkunft und spezifische Besonderheiten der Abwässer sowie der zu ihrer Reinigung dienenden Anlagen zu erfolgen.“
  * § 33b Abs 5: „Zugleich mit der Festlegung der Emissionswerte (Abs. 3 und 4) sind die erforderlichen Regelungen über die bei der Überwachung zu beachtenden Verfahren und Methoden, über Referenzanalyseverfahren sowie über sonstige für die Aussagekraft von Überwachungsergebnissen maßgebliche Gesichtspunkte zu treffen.“
  * § 33b Abs 6 Satz 1: „Bestehen Verordnungen zur Emissionsbegrenzung nach Abs. 3, so dürfen strengere als die darin getroffenen Emissionsbeschränkungen durch Vorschreibung von Auflagen nur dann getroffen werden, wenn dies auf Grund der Vorbelastung der Gewässer oder auf Grund von Regelungen nach den §§ 33 Abs. 2, 33d, 34, 35 oder 55g Abs. 1 Z 1 notwendig ist.“
  * § 33b Abs 6 Satz 2: „Für eine Anlage, bei der eine der in Anhang I der Richtlinie 2010/75/EU genannten industriellen Tätigkeiten durchgeführt wird, sind strengere Regelungen auch dann vorzuschreiben, wenn eine Entscheidung der Europäischen Kommission über eine Schlussfolgerung zu den besten verfügbaren Techniken (BVT – Schlussfolgerung) strengere Emissionswerte enthält, diese aber noch nicht in einer Verordnung umgesetzt wurden.“
  * § 33b Abs 7: „Die Abs. 1, 3, 4 und 5 sind auch auf wesentliche Eigenschaften von Abwässern wie pH-Wert, Farbe, Geruch, Anteil an absetzbaren Stoffen, Temperatur, Toxizität usw. sinngemäß anzuwenden, sofern dies zur Erreichung des Reinhaltezieles erforderlich ist.“
  * § 33b Abs 8: „Das Erreichen der nach den vorstehenden Bestimmungen vorgeschriebenen Emissionswerte durch Verdünnung des Abwassers ist unzulässig.“
  * § 33b Abs 9: „Zur Sicherung einer ausreichenden Abwasserreinigung können Vorschreibungen nach Abs. 1 und 2 auch für Abwasserteilströme getroffen werden.“
  * § 33b Abs 10 Satz 1: „Ist im Einzelfall auf Grund besonderer Umstände mit wirtschaftlich zumutbarem Aufwand das Einhalten von nach Abs. 3 verordneten Emissionswerten technisch nicht möglich, darf eine Bewilligung der Abwassereinleitung mit weniger strengen Regelungen dann erteilt werden, wenn“
  * § 33b Abs 10 lit a: „das öffentliche Interesse an der die Einleitung erfordernden Maßnahme jenes an der Gewässerreinhaltung überwiegt, oder wenn“
  * § 33b Abs 10 lit b: „die Überschreitung der Emissionswerte im Hinblick auf die gegebenen wasserwirtschaftlichen Verhältnisse vorübergehend hingenommen werden kann.“
  * § 33b Abs 10 Satz 1: „Dem Antrag sind die zu seiner Prüfung erforderlichen Unterlagen, insbesondere jene nach § 103 anzuschließen.“
  * § 33b Abs 10 Satz 2: „Eine solche Ausnahmebewilligung ist kurz zu befristen und mit den gebotenen Emissionsbeschränkungen zu versehen.“
  * § 33b Abs 10 Satz 3: „Es besteht die Möglichkeit zur Erhebung einer Amtsbeschwerde (§ 116).“
  * § 33b Abs 10 Satz 4: „Wird für eine Anlage, bei der eine der in Anhang I der Richtlinie 2010/75/EU genannte industrielle Tätigkeit durchgeführt wird, ein weniger strenger Emissionsgrenzwert als in einer BVT-Schlussfolgerung zugestanden, ist diese Information sowie die Gründe für die Ausnahme von der zuständigen Behörde der Öffentlichkeit auch über das Internet zugänglich zu machen.“
  * § 33b Abs 11 Satz 1: „1. Schädliche Abwasserinhaltsstoffe sind im Abwasser enthaltene Schadstoffe (§ 30a Abs. 3 Z 6).“
  * § 33b Abs 11 Z 2: „Gefährliche Abwasserinhaltsstoffe sind im Abwasser enthaltene gefährliche Stoffe (§ 30a Abs. 3 Z 7).“
  * § 33b Abs 11 Z 3: „Grenzwerte sind verbindliche Werte, ausgedrückt in Form von Konzentrationen, spezifischen Frachten oder sonstigen, die Wasserqualität beschreibenden Parametern.“
  * § 33b Abs 11 Z 4: „Mittelwerte sind das arithmetische Mittel aus den in einem bestimmten Zeitraum gemessenen Werten.“
  * § 33b Abs 11 Z 5: „Konzentrationen sind die Menge des jeweiligen Abwasserinhaltsstoffes je Menge Abwasser bzw. Wasser.“
  * § 33b Abs 11 Z 6: „Spezifische Frachten sind die Menge des jeweiligen Abwasserinhaltsstoffes je Menge der im Produktionsprozess eingesetzten Menge des Stoffes oder je Menge des erzeugten Produktes.“
  * § 33b Abs 11 Z 7: „Frachten sind die Menge der Abwasserinhaltsstoffe je Zeiteinheit.“
* **§ 33c WRG:**
  * § 33c Abs 1 Satz 1: „Bei der Festlegung von Emissionswerten durch Verordnung nach § 33b Abs. 3 und 4 hat der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft zehn Jahre nicht überschreitende Fristen für die erstmalige generelle Anpassung bestehender Anlagen sowie für die Anpassung von in Abs. 6 Z 1 genannten Anlagen zu bestimmen.“
  * § 33c Abs 1 Satz 2: „Der Wasserberechtigte hat innerhalb von zwei Jahren nach Inkrafttreten der Verordnung oder gegebenenfalls einer Verordnung des Landeshauptmannes gem. § 55g Abs. 1 Z 2 der Wasserrechtsbehörde hinsichtlich der sanierungspflichtigen Anlagen oder Anlagenteile ein Sanierungsprojekt zur wasserrechtlichen Bewilligung vorzulegen oder die Anlage mit Ablauf der in einer Verordnung festgelegten Sanierungsfrist stillzulegen.“
  * § 33c Abs 2 Satz 1: „Die Wasserrechtsbehörde hat die in der Verordnung festgelegten Sanierungsfristen unter Berücksichtigung der technischen Durchführbarkeit und nach Maßgabe der wasserwirtschaftlichen Verhältnisse insgesamt oder hinsichtlich einzelner Parameter zu verkürzen, wenn“
  * § 33c Abs 2 lit a: „die Emission das Dreifache der in der Verordnung festgelegten Emissionswerte überschreitet oder“
  * § 33c Abs 2 lit b: „die Sanierung ohne erheblichen technischen oder wirtschaftlichen Aufwand möglich ist.“
  * § 33c Abs 3 Satz 1: „Über Antrag des Wasserberechtigten ist die Sanierungsfrist unbeschadet des Abs. 3 um höchstens fünf Jahre zu verlängern, wenn unter Berücksichtigung der gegebenen wasserwirtschaftlichen Verhältnisse der Aufwand für die sofortige Sanierung im Hinblick auf den dadurch für die Reinhaltung der Gewässer erzielbaren Erfolg unverhältnismäßig wäre; dem Antrag sind die zu seiner Prüfung erforderlichen Unterlagen, insbesondere jene nach § 103 anzuschließen.“
  * § 33c Abs 3 Satz 2: „Wird der Antrag rechtzeitig gestellt, dann ist der Ablauf der Sanierungsfrist bis zur rechtskräftigen Entscheidung über den Verlängerungsantrag gehemmt.“
  * § 33c Abs 3 Satz 3: „Wird gegen die Abweisung des Verlängerungsantrages der Verwaltungsgerichtshof oder der Verfassungsgerichtshof angerufen, wird der Ablauf der Sanierungsfrist bis zur Entscheidung dieses Gerichtes verlängert.“
  * § 33c Abs 4 Satz 1: „Die Fristen nach Abs. 1 bis 4 sind über Antrag des Wasserberechtigten zu verlängern, wenn ihm die Einhaltung der Frist ohne sein Verschulden unmöglich war oder er bereits wesentliche Schritte zur Anpassung unternommen hat; der Antrag ist entsprechend zu begründen.“
  * § 33c Abs 4 Satz 2: „Wird der Antrag rechtzeitig gestellt, dann ist der Ablauf der Sanierungsfrist bis zur rechtskräftigen Entscheidung über den Verlängerungsantrag gehemmt.“
  * § 33c Abs 4 Satz 3: „Wird gegen die Abweisung des Verlängerungsantrages der Verwaltungsgerichtshof oder der Verfassungsgerichtshof angerufen, wird der Ablauf der Sanierungsfrist bis zur Entscheidung dieses Gerichtes verlängert.“
  * § 33c Abs 5: „Bei fruchtlosem Ablauf der nach Abs. 1 bis 5 bestimmten Fristen findet § 27 Abs. 4 mit der Maßgabe Anwendung, daß eine mehrmalige Mahnung nicht erforderlich ist.“
  * § 33c Abs 6 Satz 1: „Unbeschadet § 21a sind für bestehende Anlagen, für die bereits einmal eine generelle Anpassungspflicht nach § 33c ausgelöst wurde, weitere Sanierungen im Falle einer neuerlichen Verordnung gemäß § 33b Abs. 3 und 4 nur vorzunehmen, wenn“
  * § 33c Abs 6 Z 1: „es sich um Anlagen handelt, die eine in Anhang I der Richtlinie 2010/75/EU genannte industrielle Tätigkeiten durchführen, oder“
  * § 33c Abs 6 Z 2 Satz 1: „es sich um Anlagen eines Wasserverbandes handelt,“
  * § 33c Abs 6 Z 2 lit a: „in denen Abwasser behandelt wird, das unter die Richtlinie 91/271/EG fällt,“
  * § 33c Abs 6 Z 2 lit b: „in die zumindest ein Verbandsmitglied einleitet, das eine in Anhang I der Richtlinie 2010/75/EU genannte industrielle Tätigkeit durchführt und“
  * § 33c Abs 6 Z 2 lit c: „die daher gemeinsam mit dem kommunalen Abwasser, einen überwiegenden Anteil an industriellem Abwasser reinigen und einleiten, oder“
  * § 33c Abs 6 Z 3: „eine Verordnung gemäß § 55g Abs. 1 Z 2 dies vorsieht.“
  * § 33c Abs 7: „Eine Sanierungspflicht besteht dann nicht, wenn die Abwassereinleitung im wesentlichen dem Stand der Abwasserreinigungstechnik entspricht und der mit der Sanierung verbundene Aufwand außer Verhältnis zu dem angestrebten Erfolg steht sowie die wasserwirtschaftlichen Verhältnisse und die Bedachtnahme auf die öffentlichen Interessen dies zulassen.“
* **§ 33d WRG:**
  * § 33d Abs 1: „Der Landeshauptmann hat, sofern der Zielzustand innerhalb der vom Gewässerbewirtschaftungsplan vorgesehenen Zeiträume nicht nach anderen Bestimmungen dieses Bundesgesetzes, wie etwa durch Abänderung von Bewilligungen in Verfahren gem. § 21a zweckmäßiger erreichbar ist, für Oberflächenwasserkörper oder Teile von Oberflächenwasserkörpern (Sanierungsgebiet), die einen schlechteren als in einer Verordnung nach § 30a festgelegten guten Zustand aufweisen, entsprechend den im Nationalen Gewässerbewirtschaftungsplan festgelegten Prioritäten zur stufenweisen Zielerreichung mit Verordnung ein Sanierungsprogramm (Abs. 2) zu erstellen.“
  * § 33d Abs 2 Satz 1: „Ein Programm zur Verbesserung des Zustandes von Oberflächenwasserkörpern oder Teilen von Oberflächenwasserkörpern hat in den wesentlichen Grundzügen Sanierungsziele, Schwerpunkte, Reihenfolge und Art der zu treffenden Sanierungsmaßnahmen derart festzulegen, dass unter Wahrung des Grundsatzes der Verhältnismäßigkeit (§ 21a Abs. 3) eine Verbesserung der hydromorphologischen Bedingungen, eine Verringerung und eine wirksame Reinigung der Abwässer, eine Verringerung des Schadstoffeintrages aus anderen Quellen und durch sonstige Maßnahmen die Zielzustände (§ 30a) erreicht werden.“
  * § 33d Abs 2 Satz 2: „Erforderlichenfalls können auch Teilsanierungsziele zur stufenweisen Zielerreichung festgelegt werden.“
  * § 33d Abs 2 Satz 3: „Für rechtmäßig bestehende Wasserbenutzungsanlagen, Schutz- und Regulierungswasserbauten oder sonstige Wasseranlagen sind nach Maßgabe der Prioritäten zur stufenweisen Zielerreichung angemessene Sanierungsfristen festzulegen.“
  * § 33d Abs 2 Satz 4: „Die Ziele des Sanierungsprogrammes sind, als Teile des anzustrebenden Zielzustandes, bei allen wasserwirtschaftlichen Maßnahmen als öffentliches Interesse (§ 105) und als Gesichtspunkte für die Handhabung der Bestimmungen dieses Bundesgesetzes zu beachten.“
  * § 33d Abs 3 Satz 1: „Werden in einem Sanierungsprogramm (Abs. 2) Sanierungsfristen für bestehende Anlagen festgelegt, hat der Wasserberechtigte spätestens zwei Jahre nach Inkrafttreten des Sanierungsprogramms der Behörde hinsichtlich der im Sanierungsgebiet liegenden sanierungspflichtigen Anlagen oder Anlagenteile ein den Vorgaben des Programms entsprechendes Sanierungsprojekt zur wasserrechtlichen Bewilligung vorzulegen oder die Anlage mit Ablauf der in der Verordnung festgelegten Sanierungsfrist stillzulegen.“
  * § 33d Abs 3 Satz 2: „Bei fruchtlosem Ablauf der Frist findet § 27 Abs. 4 mit der Maßgabe Anwendung, dass eine mehrmalige Mahnung nicht erforderlich ist.“
  * § 33d Abs 4 Satz 1: „Über Antrag des Wasserberechtigten ist die Sanierungsfrist sowie erforderlichenfalls die Projektvorlagefrist um längstens drei Jahre zu verlängern, wenn der Wasserberechtigte nachweist, dass unter Berücksichtigung der gegebenen wasserwirtschaftlichen Verhältnisse der Aufwand für die sofortige Sanierung im Hinblick auf den für den Schutz der Gewässer erzielbaren Erfolg unverhältnismäßig wäre (zB mit Projektierungsarbeiten bereits begonnen wurde, die technische Durchführbarkeit sich aufgrund der Notwendigkeit der Planung und Durchführung nicht standardisierter Maßnahmen schwierig gestaltet).“
  * § 33d Abs 4 Satz 2: „Dem Antrag sind die zu seiner Prüfung erforderlichen Unterlagen, insbesondere jene nach § 103 anzuschließen.“
  * § 33d Abs 4 Satz 3: „Über Antrag des Wasserberechtigten sind die Sanierungsfrist sowie erforderlichenfalls die Projektvorlagefrist unter den obengenannten Voraussetzungen einmalig um weitere drei Jahre zu verlängern.“
  * § 33d Abs 4 Satz 4: „Eine Verlängerung der Sanierungsfrist im letzten Planungszyklus darf nicht über den 22. Dezember 2027 hinaus erfolgen, die Verlängerung der Projektvorlagefrist nicht über den 22. Dezember 2025.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH Norm „WRG 1959 §33b“ mit Suchwort „Verdünnung“ (0 Treffer), „WRG 1959 §33c“ (5, alle gesehen), „WRG 1959 §33d“ (9, alle gesehen), jeweils nur Rechtssätze; OGH/Justiz Norm „WRG §33b“, „§33c“, „§33d“ je 0 Treffer. VfGH und LVwG zu diesen Paragraphen nicht abgefragt. § 33b ohne Suchwort beim VwGH nicht abgefragt. Abgerufen am 26. Dezember 2026 (RIS OGD).
* **VwGH 98/07/0048 (14. 12. 2000), § 33c (AT:VWGH:2000:1998070048.X04):** »Die in § 33c WRG festgeschriebene Sanierung von Altanlagen lässt § 21a WRG unberührt.« Das Modell führt die Sanierung nach § 33c neben § 21a, nicht an dessen Stelle.
* **VwGH 92/07/0122 (20. 7. 1995), § 33c (AT:VWGH:1995:1992070122.X01):** »Aus einem bloßen Entwurf einer branchenspezifischen Abwasseremissionsverordnung können unmittelbare Rechtsfolgen nicht abgeleitet werden.« Das Modell rechnet Fristen nur ab dem Inkrafttreten einer Verordnung.
* **VwGH 2001/07/0025 (22. 2. 2001), § 33c (AT:VWGH:2001:2001070025.X02):** »Das WRG enthielt - und enthält - keine Bestimmung, die eine Verlängerung einer Frist zur Erfüllung eines Auftrages nach § 33 Abs. 2 legcit ermöglicht.« Ältere Fassung (Aufträge nach § 33 Abs 2 aF); für §§ 33c und 33g in der geltenden Fassung nicht modelliert.
* **VwGH Ra 2022/07/0043 (23. 11. 2023), § 33d Abs 4 (AT:VWGH:2023:RA2022070043.L03):** »Die Auslegung, die zwei in § 33d Abs. 4 WRG 1959 normierten Möglichkeiten der Verlängerung der Sanierungsfrist um jeweils drei Jahre zu addieren und sohin von einem höchst zulässigen Verlängerungszeitraum von sechs Jahren auszugehen, stößt an die Grenzen des Wortlautes des § 33d Abs. 4 WRG 1959.« Eine einzelne Verlängerung überschreitet drei Jahre nicht; so auch `verlaengerung33d`.
* **VwGH Ra 2022/07/0043 (23. 11. 2023), § 33d Abs 4 (AT:VWGH:2023:RA2022070043.L04):** »Die Verlängerungen der Sanierungsfrist regelt § 33d Abs. 4 WRG 1959 als lex specialis. Die (hier in § 1 Abs. 2 Stmk Fließgewässer SanierungsprogrammV 2012 normierte) Sanierungsfrist kann im Weg über § 112 WRG 1959 weder verkürzt noch verlängert werden,« Die Frist nach § 33d lässt sich nicht über § 112 ändern; § 112 ist hier nicht modelliert.
* **VwGH Ra 2021/07/0002 (6. 7. 2023), § 33d Abs 4 (AT:VWGH:2023:RA2021070002.L01):** »Aus dem WRG 1959 ergibt sich nicht, dass die Verlängerung der Sanierungs- oder Projektvorlagefrist nach § 33d Abs. 4 WRG 1959 die Rechtsstellung eines Dritten - wie hier dem wasserwirtschaftlichen Planungsorgan - berühren könnte, sodass ihm keine Parteistellung in diesem Verfahren zukommt« Parteistellung Dritter beim Verlängerungsantrag nicht modelliert.

## Annahmen

* Ob ein Wasserkörper schlechter als der verordnete gute Zustand ist (§ 33d Abs 1), ist Eingabe; den Zielzustand und die Zustandsbewertung behandelt `WRG.Gewaesserziele30`.
* Die Fristen des § 33c und § 33d sind Zeiträume ab dem Inkrafttreten der Verordnung bzw. des Programms. Ob sie Verfahrensfristen (§ 33 AVG) oder materiellrechtliche Fristen (§ 903 ABGB, Art 5 EuFrÜb) sind, ist nicht entschieden: Das Ende an einem Tag, an dem beide Regeln verschieden ausgehen, ist `offen` (`fristHandlungCovidOffen`).
* Berührt eine Frist den Zeitraum vom 22. März bis 30. April 2020 (COVID-19-VwBG) und ist sie sonst abgelaufen, ist sie `offen`: Ob das COVID-19-VwBG sie verlängert, ist nicht geprüft.
* § 33c wird erst für Verordnungen ab dem 26. April 2017 gerechnet; frühere Fassungen sind nicht gelesen. § 145a Abs 4 sagt, dass § 33c für Sachverhalte, auf die er am 23. Dezember 2012 anzuwenden war, weiterhin anzuwenden ist (nicht gerechnet).

## Befunde

* **Befund in Alltagssprache (`wrg_verduennung_hilft_nicht`):** Ein Grenzwert ist nicht eingehalten, wenn er nur durch Verdünnen des Abwassers erreicht wird.
* **Befund in Alltagssprache (`wrg_verkuerzung_grenze`):** Die Sanierungsfrist muss die Behörde bei mehr als dem Dreifachen der Grenzwerte verkürzen; genau das Dreifache reicht dafür nicht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 33c Abs 3 sagt, die Frist sei ‚unbeschadet des Abs. 3‘ zu verlängern, verweist also auf sich selbst. § 33c Abs 4 verlängert ‚die Fristen nach Abs. 1 bis 4‘ und Abs 5 nennt ‚die nach Abs. 1 bis 5 bestimmten Fristen‘, obwohl Abs 4 und 5 selbst keine Frist bestimmen. Das Modell führt die Verlängerung nach Abs 4 für jede nach Abs 1 bis 3 bestimmte Frist. Am authentischen Text bestätigt: BGBl. I Nr. 82/2003 Z 18 strich den früheren Abs 1 und rückte die Absätze nach vorn, ohne die Verweise nachzuziehen (Fehlerseite `site/fehler/wrg-33c-verweise-abs.md`).

## Nicht modelliert

* @nicht-modelliert p33b/abs3/satz1: Verordnungsauftrag an den Bundesminister; die Emissionswerte stehen in Verordnungen, die nicht gelesen sind
* @nicht-modelliert p33b/abs3/satz2: Vorgabe für den Inhalt der Verordnung
* @nicht-modelliert p33b/abs3/satz3: Einvernehmen beim Verordnungserlass, Organisationsnorm
* @nicht-modelliert p33b/abs4: Vorgabe für die Auswahl der Stoffe und Werte in der Verordnung
* @nicht-modelliert p33b/abs5: Vorgabe für die Überwachungsregeln in der Verordnung
* @nicht-modelliert p33b/abs7: sinngemäße Anwendung auf Eigenschaften wie pH-Wert, die allein von der Wertung der Erforderlichkeit abhängt
* @nicht-modelliert p33b/abs9: Befugnis, auch für Teilströme vorzuschreiben, ohne eigene Voraussetzung außer dem Zweck
* @nicht-modelliert p33b/abs10/satz3: Amtsbeschwerde (§ 116), Verfahrensrecht
* @nicht-modelliert p33b/abs11/satz1: Begriffsbestimmung (Verweis auf § 30a)
* @nicht-modelliert p33b/abs11/z2: Begriffsbestimmung (Verweis auf § 30a)
* @nicht-modelliert p33b/abs11/z3: Begriffsbestimmung Grenzwert
* @nicht-modelliert p33b/abs11/z5: Begriffsbestimmung Konzentration
* @nicht-modelliert p33b/abs11/z6: Begriffsbestimmung spezifische Fracht
* @nicht-modelliert p33b/abs11/z7: Begriffsbestimmung Fracht
* @nicht-modelliert p33d/abs2/satz1: Inhalt des Sanierungsprogramms (Verordnung), Planungsziele
* @nicht-modelliert p33d/abs2/satz2: Befugnis zu Teilzielen in der Verordnung
* @nicht-modelliert p33d/abs2/satz3: Vorgabe angemessener Fristen in der Verordnung, Wertung
* @nicht-modelliert p33d/abs2/satz4: Ziele des Programms als öffentliches Interesse, Auslegungsgesichtspunkt
* @nicht-modelliert p33d/abs4/satz2: Unterlagen zum Antrag, Verfahrensvorschrift (§ 103)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33b bis 33d WRG: Emissionsgrenzen für Abwasser, Sanierung alter Anlagen und Fristen | `wrg_verduennung_hilft_nicht`, `wrg_verkuerzung_grenze`, `wrg_frist33c_grenzen`

namespace AustrianLawLean.WRG.Abwasser33b

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-! ## Fristen mit Handlung -/

/-- Reicht die Zeit von `beginn` bis `ende` in den Zeitraum vom 22. März bis 30. April 2020? -/
def fruehjahr2020Beruehrt (beginn ende : Datum) : Bool := Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- Die Grenze des Modells steckt im Namen: Berührt die Frist das Frühjahr 2020 und ist sie rechnerisch abgelaufen, ist sie `offen`, auch wenn die Handlung Jahre später liegt (COVID-19-VwBG nicht geprüft).
    Ist eine Handlung am Tag `tag` noch in der Frist, die mit `beginn` anfängt und rechnerisch am `ende` endet? Bis zum Ende ja. Danach offen, wenn die Frist das Frühjahr 2020 berührt, sonst nach § 33 AVG oder Art 5 EuFrÜb (offen, wenn sie auseinandergehen). -/
def fristHandlungCovidOffen (beginn ende tag : Datum) : Wertung :=
  if Datum.le tag ende then .ja
  else if fruehjahr2020Beruehrt beginn ende then .offen
  else rechtzeitigAvgOderArt5 ende tag

/-! ## § 33b: Grenzen für Abwasser -/

/-- Ob eine Bewilligung der Abwassereinleitung in Gewässer oder bewilligte Kanalisation Auflagen zum Stand der Technik braucht (Abs 1 Satz 1): für solche Einleitungen ja, sonst nicht geregelt.
    @key p33b/abs1/satz1 -/
def auflagenNachStandDerTechnik (einleitungInGewaesserOderBewilligteKanalisation : Bool) : Wertung :=
  if einleitungInGewaesserOderBewilligteKanalisation then .ja else .offen

/-- Ergebnis zur Berücksichtigung der Reinigungsleistung. -/
inductive Reinigung where
  | beruecksichtigbar
  /-- Die Bedingung des Satzes fehlt. -/
  | bedingungFehlt
  /-- Keine bewilligte Kanalisation: nicht nach diesem Satz; andere Gründe regelt er nicht. -/
  | nichtNachDiesemSatz
  | offen
  deriving DecidableEq, Repr

/-- Ob die Reinigungsleistung der Kläranlage bei Einleitung in die Kanalisation berücksichtigt werden darf (Abs 1 Satz 2): gleichwertiges Schutzniveau und keine höhere Belastung.
    @key p33b/abs1/satz2 -/
def reinigungsleistungBeruecksichtigbar (bewilligteKanalisation : Bool) (gleichwertig keineHoehereBelastung : Wertung) : Reinigung :=
  if !bewilligteKanalisation then .nichtNachDiesemSatz
  else match gleichwertig.und keineHoehereBelastung with
    | .ja => .beruecksichtigbar
    | .nein => .bedingungFehlt
    | .offen => .offen

/-- Ob eine Einleitung gefährlicher Abwasserinhaltsstoffe nach Abs 2 nicht schon ausgeschlossen ist (notwendige Bedingungen: Vermeidung nicht möglich und wasserwirtschaftliche Verhältnisse lassen sie zu).
    @key p33b/abs2/satz1 -/
def gefaehrlicheEinleitungNichtAusgeschlossen (vermeidungNichtMoeglich verhaeltnisseLassenZu : Wertung) : Wertung :=
  vermeidungNichtMoeglich.und verhaeltnisseLassenZu

/-- Wie lange eine vor langer Zeit befristet bewilligte Einleitung gefährlicher Stoffe gilt. -/
inductive Dauer where
  /-- Auf die Dauer des Gesamtkonsenses. -/
  | gesamtkonsens
  /-- Abs 2 Satz 2 sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Abs 2 Satz 2: befristet bewilligt auf Grund des § 33b seit 1. Juli 1990.
    @key p33b/abs2/satz2 -/
def dauerDerAltbewilligung (gefaehrlich aufGrund33bBefristet : Bool) (bewilligtAm : Datum) : Dauer :=
  if gefaehrlich && aufGrund33bBefristet && Datum.le ⟨1990, 7, 1⟩ bewilligtAm then .gesamtkonsens else .nichtGeregelt

/-- Ob der Wasserberechtigte beim Überprüfungsbefund (§ 134 Abs 2) darlegen muss, dass die Vermeidung gefährlicher Stoffe weiterhin nicht möglich ist.
    @key p33b/abs2/satz3 -/
def darlegungNoetig (befundVorgelegt leitetGefaehrlicheStoffeEin : Bool) : Bool := befundVorgelegt && leitetGefaehrlicheStoffeEin

/-- Ergebnis zu strengeren Emissionsbeschränkungen als in der Verordnung. -/
inductive Strenger where
  /-- Strengere Regeln sind vorzuschreiben (Abs 6 Satz 2). -/
  | vorzuschreiben
  /-- Abs 6 schließt strengere Auflagen nicht aus. -/
  | nichtAusgeschlossen
  /-- Strengere Auflagen sind unzulässig. -/
  | ausgeschlossen
  /-- Es gibt keine Verordnung nach Abs 3: Abs 6 regelt den Fall nicht. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 33b Abs 6: Strengere Werte als in der Verordnung nur wegen der Vorbelastung oder wegen Regelungen nach §§ 33 Abs 2, 33d, 34, 35, 55g Abs 1 Z 1; bei Industrieanlagen nach der Richtlinie 2010/75/EU auch wegen einer strengeren, noch nicht umgesetzten BVT-Schlussfolgerung.
    @key p33b/abs6/satz1
    @key p33b/abs6/satz2 -/
def strengereBeschraenkung (verordnungBesteht : Bool) (vorbelastung regelung : Wertung) (industrieanlage bvtStrengerNichtUmgesetzt : Bool) : Strenger :=
  if industrieanlage && bvtStrengerNichtUmgesetzt then .vorzuschreiben
  else if !verordnungBesteht then .nichtGeregelt
  else match vorbelastung.oder regelung with
    | .ja => .nichtAusgeschlossen
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- Ergebnis zum Einhalten eines Emissionswerts. -/
inductive Einhaltung where
  | eingehalten
  | ueberschritten
  /-- Der Wert wird nur durch Verdünnung erreicht (unzulässig). -/
  | durchVerduennung
  deriving DecidableEq, Repr

/-- § 33b Abs 8: Ein Grenzwert ist nicht eingehalten, wenn er nur durch Verdünnung erreicht wird. Gerechnet wird in einer gemeinsamen Einheit.
    @key p33b/abs8 -/
def grenzwert (messwert hoechstens : Nat) (durchVerduennungErreicht : Bool) : Einhaltung :=
  if hoechstens < messwert then .ueberschritten else if durchVerduennungErreicht then .durchVerduennung else .eingehalten

/-- § 33b Abs 11 Z 4: Ein Mittelwert ist das arithmetische Mittel der in einem Zeitraum gemessenen Werte; ohne Werte gibt es keines.
    @key p33b/abs11/z4 -/
def mittelwertEingehalten (werte : List Nat) (hoechstens : Nat) : Wertung :=
  if werte.isEmpty then .offen else Wertung.ofBool (decide (werte.sum ≤ hoechstens * werte.length))

/-- § 33b Abs 10 Satz 1: Die Ausnahme von verordneten Werten darf erteilt werden, wenn das Einhalten mit zumutbarem Aufwand wegen besonderer Umstände technisch nicht möglich ist und das öffentliche Interesse an der Maßnahme überwiegt (lit a) oder die Überschreitung vorübergehend hingenommen werden kann (lit b).
    @key p33b/abs10/lita
    @key p33b/abs10/litb
    @key p33b/abs10/satz1 -/
def ausnahmeVoraussetzungen (technischNichtMoeglich interesseUeberwiegt voruebergehendHinnehmbar : Wertung) : Wertung :=
  technischNichtMoeglich.und (interesseUeberwiegt.oder voruebergehendHinnehmbar)

/-- § 33b Abs 10 Satz 2: Die Ausnahme ist kurz zu befristen und mit den gebotenen Emissionsbeschränkungen zu versehen.
    @key p33b/abs10/satz2 -/
def ausnahmeBescheidOrdnungsgemaess (befristetKurz beschraenkungenVorgeschrieben : Wertung) : Wertung :=
  befristetKurz.und beschraenkungenVorgeschrieben

/-- § 33b Abs 10 Satz 4: Bei einer Industrieanlage mit weniger strengem Grenzwert als nach der BVT-Schlussfolgerung sind Information und Gründe auch im Internet zugänglich zu machen.
    @key p33b/abs10/satz4 -/
def imInternetZuVeroeffentlichen (industrieanlage wenigerStrengAlsBvt : Bool) : Bool := industrieanlage && wenigerStrengAlsBvt

/-! ## § 33c: Sanierung -/

/-- § 33c Abs 1 Satz 1: Die Sanierungsfristen der Verordnung dürfen zehn Jahre nicht überschreiten.
    @key p33c/abs1/satz1 -/
def verordnungsfristZulaessig (jahre : Nat) : Bool := decide (jahre ≤ 10)

/-- Die Grundfrist ohne eine Verlängerung nach § 33c Abs 3 oder 4: Ein `nein` sagt nicht, dass die Vorlage verspätet ist, wenn die Frist verlängert wurde.
    § 33c Abs 1 Satz 2: Das Sanierungsprojekt muss binnen zwei Jahren nach dem Inkrafttreten der Verordnung (auch des Landeshauptmannes nach § 55g Abs 1 Z 2) vorgelegt werden, sonst ist die Anlage mit Ablauf der Sanierungsfrist stillzulegen. Für Verordnungen vor dem 26. April 2017 rechnet das Modell nicht.
    @key p33c/abs1/satz2 -/
def projektInGrundfrist (inkrafttreten vorlage : Datum) : Wertung :=
  if Datum.lt inkrafttreten ⟨2017, 4, 26⟩ then .offen
  else fristHandlungCovidOffen inkrafttreten (inkrafttreten.plusJahre 2) vorlage

/-- § 33c Abs 2: Die Behörde hat die Fristen zu verkürzen, wenn die Emission das Dreifache der verordneten Werte überschreitet oder die Sanierung ohne erheblichen Aufwand möglich ist.
    @key p33c/abs2/satz1
    @key p33c/abs2/lita
    @key p33c/abs2/litb -/
def verkuerzungGeboten (emission verordneterWert : Nat) (ohneErheblichenAufwand : Wertung) : Wertung :=
  (Wertung.ofBool (decide (3 * verordneterWert < emission))).oder ohneErheblichenAufwand

/-- Ergebnis zum Antrag nach § 33c Abs 3. -/
inductive Verlaengerung where
  | zuVerlaengern
  | ueberHoechstmass
  /-- Nach dieser Bestimmung nicht; andere Verlängerungen bleiben. -/
  | nichtNachDiesemAbsatz
  | offen
  deriving DecidableEq, Repr

/-- § 33c Abs 3 Satz 1: Über Antrag ist um höchstens fünf Jahre zu verlängern, wenn der Aufwand für die sofortige Sanierung unverhältnismäßig wäre.
    @key p33c/abs3/satz1 -/
def verlaengerungAbs3 (antrag : Bool) (unverhaeltnismaessig : Wertung) (jahre : Nat) : Verlaengerung :=
  if 5 < jahre then .ueberHoechstmass
  else if !antrag then .nichtNachDiesemAbsatz
  else match unverhaeltnismaessig with
    | .ja => .zuVerlaengern
    | .nein => .nichtNachDiesemAbsatz
    | .offen => .offen

/-- § 33c Abs 4 Satz 1: Verlängerung, wenn die Frist ohne Verschulden nicht einzuhalten war oder schon wesentliche Schritte unternommen sind.
    Fehlt die Begründung des Antrags, ist offen, was folgt: Der Text verlangt sie, nennt aber keine Folge (ein Verbesserungsauftrag liegt nahe, nicht geprüft).
    @key p33c/abs4/satz1 -/
def verlaengerungAbs4 (antragBegruendet : Bool) (ohneVerschuldenUnmoeglich wesentlicheSchritte : Wertung) : Wertung :=
  match ohneVerschuldenUnmoeglich.oder wesentlicheSchritte with
  | .nein => .nein
  | g => if antragBegruendet then g else .offen

/-- Was mit dem Ablauf der Sanierungsfrist geschieht. -/
inductive Fristlauf where
  /-- Gehemmt bis zur rechtskräftigen Entscheidung über den Verlängerungsantrag. -/
  | gehemmt
  /-- Verlängert bis zur Entscheidung des VwGH oder VfGH. -/
  | bisZumGerichtsurteil
  | laeuft
  | offen
  deriving DecidableEq, Repr

/-- § 33c Abs 3 Satz 2 und 3 und Abs 4 Satz 2 und 3: rechtzeitiger Antrag hemmt bis zur rechtskräftigen Entscheidung; wird gegen die Abweisung der VwGH oder VfGH angerufen, verlängert sich der Ablauf bis zu dessen Entscheidung.
    War der Antrag nicht rechtzeitig, ist das offen.
    @key p33c/abs3/satz2
    @key p33c/abs3/satz3
    @key p33c/abs4/satz2
    @key p33c/abs4/satz3 -/
def ablaufDerFrist (antragRechtzeitig : Wertung) (rechtskraeftigEntschieden abgewiesenUndGerichtAngerufen gerichtHatEntschieden : Bool) : Fristlauf :=
  if abgewiesenUndGerichtAngerufen && !gerichtHatEntschieden then
    -- Satz 2 verlangt den rechtzeitigen Antrag; ob Satz 3 ihn voraussetzt, sagt der Text nicht.
    (if antragRechtzeitig = .ja then .bisZumGerichtsurteil else .offen)
  else if rechtskraeftigEntschieden then .laeuft
  else match antragRechtzeitig with
    | .ja => .gehemmt
    | .nein => .laeuft
    | .offen => .offen

/-- § 33c Abs 5 und § 33d Abs 3 Satz 2: Bei fruchtlosem Fristablauf gilt § 27 Abs 4, ohne mehrmalige Mahnung. Mit mindestens einer Mahnung unter Hinweis auf die Rechtsfolgen ist zu entziehen; ohne jede Mahnung sagt der Text nichts.
    @key p33c/abs5
    @key p33d/abs3/satz2 -/
def entziehungNachFristablauf (fristFruchtlosAbgelaufen : Wertung) (mahnungen : Nat) (hinweisAufRechtsfolgen : Bool) : Wertung :=
  if fristFruchtlosAbgelaufen = .nein then .nein
  else if decide (0 < mahnungen) && hinweisAufRechtsfolgen then fristFruchtlosAbgelaufen
  else .offen

/-- § 33c Abs 6: Weitere Sanierungen nach einer neuen Verordnung nur für Industrieanlagen (Z 1), für Verbandsanlagen mit Abwasser nach der Richtlinie 91/271/EG, einem Mitglied mit Industrietätigkeit und überwiegend industriellem Abwasser (Z 2 lit a bis c) oder wenn eine Verordnung nach § 55g Abs 1 Z 2 es vorsieht (Z 3). `false` heißt: keine weitere Sanierung (notwendige Bedingung).
    @key p33c/abs6/satz1
    @key p33c/abs6/z1
    @key p33c/abs6/z2/satz1
    @key p33c/abs6/z2/lita
    @key p33c/abs6/z2/litb
    @key p33c/abs6/z2/litc
    @key p33c/abs6/z3 -/
def weitereSanierungNichtAusgeschlossen (industrieanlage verbandsanlage abwasserNachKommunalrichtlinie industriellesMitglied ueberwiegendIndustriell verordnung55gSiehtVor : Bool) : Bool :=
  industrieanlage || (verbandsanlage && abwasserNachKommunalrichtlinie && industriellesMitglied && ueberwiegendIndustriell) || verordnung55gSiehtVor

/-- § 33c Abs 7: Keine Sanierungspflicht, wenn die Einleitung im Wesentlichen dem Stand der Technik entspricht, der Aufwand außer Verhältnis steht und die Verhältnisse und öffentlichen Interessen es zulassen.
    @key p33c/abs7 -/
def sanierungspflichtEntfaellt (imWesentlichenStandDerTechnik aufwandAusserVerhaeltnis verhaeltnisseLassenZu : Wertung) : Wertung :=
  imWesentlichenStandDerTechnik.und (aufwandAusserVerhaeltnis.und verhaeltnisseLassenZu)

/-! ## § 33d: Sanierungsprogramm für Gewässer -/

/-- § 33d Abs 1: Der Landeshauptmann hat ein Programm zu erlassen, wenn der Zustand schlechter als der verordnete gute Zustand ist und er nicht zweckmäßiger anders (etwa nach § 21a) erreichbar ist.
    @key p33d/abs1 -/
def sanierungsprogrammGeboten (schlechterAlsGuterZustand andersZweckmaessiger : Wertung) : Wertung :=
  schlechterAlsGuterZustand.und andersZweckmaessiger.nicht

/-- Die Grundfrist ohne eine Verlängerung nach § 33d Abs 4 (siehe `verlaengerung33d`).
    § 33d Abs 3 Satz 1: Projekt spätestens zwei Jahre nach dem Inkrafttreten des Programms (wenn es Sanierungsfristen festlegt). Vor dem 26. April 2017 rechnet das Modell nicht.
    @key p33d/abs3/satz1 -/
def programmProjektInGrundfrist (inkrafttreten vorlage : Datum) : Wertung :=
  if Datum.lt inkrafttreten ⟨2017, 4, 26⟩ then .offen
  else fristHandlungCovidOffen inkrafttreten (inkrafttreten.plusJahre 2) vorlage

/-- § 33d Abs 4 Satz 4: späteste Sanierungsfrist im letzten Planungszyklus. -/
def letztesSanierungsende : Datum := ⟨2027, 12, 22⟩

/-- § 33d Abs 4 Satz 4: späteste Projektvorlagefrist im letzten Planungszyklus. -/
def letztesProjektende : Datum := ⟨2025, 12, 22⟩

/-- Die Art der Frist, die nach § 33d Abs 4 verlängert wird. -/
inductive Fristart where
  | sanierung
  | projektvorlage
  deriving DecidableEq, Repr

/-- Ergebnis zur Verlängerung nach § 33d Abs 4. -/
inductive Verlaengerung33d where
  | zuVerlaengern
  | ausgeschlossen
  /-- Nach diesem Absatz fehlt der Grund. -/
  | nichtNachDiesemAbsatz
  | offen
  deriving DecidableEq, Repr

/-- § 33d Abs 4: erste Verlängerung um längstens drei Jahre bei nachgewiesener Unverhältnismäßigkeit, einmalig weitere drei; `nummer` ist 1 oder 2. Im letzten Planungszyklus nicht über die Höchstdaten hinaus.
    @key p33d/abs4/satz1
    @key p33d/abs4/satz3
    @key p33d/abs4/satz4 -/
def verlaengerung33d (art : Fristart) (antrag : Bool) (nummer jahre : Nat) (nachweisUnverhaeltnis letzterZyklus : Wertung) (neuesEnde : Datum) : Verlaengerung33d :=
  let hoechst := match art with | .sanierung => letztesSanierungsende | .projektvorlage => letztesProjektende
  if decide (2 < nummer) || decide (3 < jahre) || (letzterZyklus = .ja && Datum.lt hoechst neuesEnde) then .ausgeschlossen
  else if !antrag || nummer = 0 then .nichtNachDiesemAbsatz
  else match nachweisUnverhaeltnis with
    | .nein => .nichtNachDiesemAbsatz
    | .offen => .offen
    | .ja => if letzterZyklus = .offen && Datum.lt hoechst neuesEnde then .offen else .zuVerlaengern

/-! ## Sätze -/

/-- Verdünnen macht einen Grenzwert nicht erreicht. -/
theorem wrg_verduennung_hilft_nicht (w h : Nat) : grenzwert w h true ≠ .eingehalten := by
  unfold grenzwert
  split <;> simp

/-- Grenzfälle zu Abs 8 und Abs 11 Z 4: genau am Wert eingehalten, eins darüber nicht; das Mittel zählt, nicht jeder Messwert. -/
theorem wrg_emissionswerte_grenzen :
    grenzwert 100 100 false = .eingehalten ∧ grenzwert 101 100 false = .ueberschritten ∧ grenzwert 100 100 true = .durchVerduennung ∧
    mittelwertEingehalten [80, 120] 100 = .ja ∧ mittelwertEingehalten [80, 121] 100 = .nein ∧ mittelwertEingehalten [] 100 = .offen := by
  decide

/-- Strengere Werte: ohne Verordnung nicht geregelt, mit Verordnung nur mit Grund, bei der Industrieanlage mit strengerer BVT-Schlussfolgerung geboten. -/
theorem wrg_strengere_werte_faelle :
    strengereBeschraenkung false .ja .ja false false = .nichtGeregelt ∧ strengereBeschraenkung true .nein .nein false false = .ausgeschlossen ∧
    strengereBeschraenkung true .ja .nein false false = .nichtAusgeschlossen ∧ strengereBeschraenkung true .nein .offen false false = .offen ∧
    strengereBeschraenkung false .nein .nein true true = .vorzuschreiben ∧ strengereBeschraenkung true .nein .nein true false = .ausgeschlossen ∧
    strengereBeschraenkung true .nein .nein false true = .ausgeschlossen := by decide

/-- Die Ausnahme braucht die Unmöglichkeit und einen der beiden Gründe. -/
theorem wrg_ausnahme_faelle :
    ausnahmeVoraussetzungen .ja .ja .nein = .ja ∧ ausnahmeVoraussetzungen .ja .nein .ja = .ja ∧ ausnahmeVoraussetzungen .ja .nein .nein = .nein ∧
    ausnahmeVoraussetzungen .nein .ja .ja = .nein ∧ gefaehrlicheEinleitungNichtAusgeschlossen .ja .nein = .nein ∧
    ausnahmeBescheidOrdnungsgemaess .ja .nein = .nein ∧ reinigungsleistungBeruecksichtigbar false .ja .ja = .nichtNachDiesemSatz ∧
    reinigungsleistungBeruecksichtigbar true .ja .ja = .beruecksichtigbar ∧ reinigungsleistungBeruecksichtigbar true .offen .ja = .offen ∧ auflagenNachStandDerTechnik true = .ja ∧ auflagenNachStandDerTechnik false = .offen := by
  decide

/-- Alte Bewilligungen und Berichtspflichten. -/
theorem wrg_altbewilligung_faelle :
    dauerDerAltbewilligung true true ⟨1990, 7, 1⟩ = .gesamtkonsens ∧ dauerDerAltbewilligung true true ⟨1990, 6, 30⟩ = .nichtGeregelt ∧
    dauerDerAltbewilligung false true ⟨1991, 1, 1⟩ = .nichtGeregelt ∧ darlegungNoetig true true = true ∧ darlegungNoetig true false = false ∧
    imInternetZuVeroeffentlichen true true = true ∧ imInternetZuVeroeffentlichen true false = false := by decide

/-- Verkürzung erst beim Überschreiten des Dreifachen. -/
theorem wrg_verkuerzung_grenze :
    verkuerzungGeboten 300 100 .nein = .nein ∧ verkuerzungGeboten 301 100 .nein = .ja ∧ verkuerzungGeboten 100 100 .ja = .ja ∧
    verkuerzungGeboten 100 100 .offen = .offen := by decide

/-- Zwei Jahre für das Projekt: am letzten Tag rechtzeitig, danach nicht; über das Frühjahr 2020 offen; für ältere Verordnungen rechnet das Modell nicht. -/
theorem wrg_frist33c_grenzen :
    projektInGrundfrist ⟨2023, 3, 6⟩ ⟨2025, 3, 6⟩ = .ja ∧ projektInGrundfrist ⟨2023, 3, 6⟩ ⟨2025, 3, 7⟩ = .nein ∧
    projektInGrundfrist ⟨2018, 4, 6⟩ ⟨2020, 4, 7⟩ = .offen ∧ projektInGrundfrist ⟨2016, 3, 6⟩ ⟨2017, 3, 6⟩ = .offen ∧
    programmProjektInGrundfrist ⟨2023, 3, 6⟩ ⟨2025, 3, 7⟩ = .nein ∧ verordnungsfristZulaessig 10 = true ∧ verordnungsfristZulaessig 11 = false := by
  decide +kernel

/-- Fristende an einem Samstag (8. März 2025): am Montag darauf noch rechtzeitig. -/
theorem wrg_frist33c_wochenende :
    projektInGrundfrist ⟨2023, 3, 8⟩ ⟨2025, 3, 10⟩ = .ja ∧ projektInGrundfrist ⟨2023, 3, 8⟩ ⟨2025, 3, 11⟩ = .nein := by decide +kernel

/-- Verlängerung nach Abs 3 und 4: höchstens fünf Jahre; Abs 4 braucht Begründung und einen der zwei Gründe. -/
theorem wrg_verlaengerung33c_faelle :
    verlaengerungAbs3 true .ja 5 = .zuVerlaengern ∧ verlaengerungAbs3 true .ja 6 = .ueberHoechstmass ∧ verlaengerungAbs3 false .ja 5 = .nichtNachDiesemAbsatz ∧
    verlaengerungAbs3 true .nein 5 = .nichtNachDiesemAbsatz ∧ verlaengerungAbs3 true .offen 5 = .offen ∧ verlaengerungAbs4 true .ja .nein = .ja ∧
    verlaengerungAbs4 true .nein .ja = .ja ∧ verlaengerungAbs4 false .ja .ja = .offen ∧ verlaengerungAbs4 false .nein .nein = .nein ∧ verlaengerungAbs4 true .offen .nein = .offen := by decide

/-- Hemmung und Verlängerung des Fristablaufs. -/
theorem wrg_fristlauf_faelle :
    ablaufDerFrist .ja false false false = .gehemmt ∧ ablaufDerFrist .ja true false false = .laeuft ∧ ablaufDerFrist .nein false false false = .laeuft ∧
    ablaufDerFrist .offen false false false = .offen ∧ ablaufDerFrist .ja true true false = .bisZumGerichtsurteil ∧
    ablaufDerFrist .nein true true true = .laeuft ∧
    ablaufDerFrist .nein true true false = .offen ∧ ablaufDerFrist .offen true true false = .offen := by decide

/-- Entziehung ohne mehrmalige Mahnung: eine Mahnung genügt, ganz ohne Mahnung ist offen. -/
theorem wrg_entziehung_faelle :
    entziehungNachFristablauf .ja 1 true = .ja ∧ entziehungNachFristablauf .ja 0 true = .offen ∧ entziehungNachFristablauf .ja 1 false = .offen ∧
    entziehungNachFristablauf .nein 3 true = .nein ∧ entziehungNachFristablauf .offen 1 true = .offen := by decide

/-- Weitere Sanierungen: jede der drei Ziffern, bei der zweiten alle drei Buchstaben. -/
theorem wrg_weitere_sanierung_faelle :
    weitereSanierungNichtAusgeschlossen true false false false false false = true ∧ weitereSanierungNichtAusgeschlossen false true true true true false = true ∧
    weitereSanierungNichtAusgeschlossen false true false true true false = false ∧ weitereSanierungNichtAusgeschlossen false true true false true false = false ∧
    weitereSanierungNichtAusgeschlossen false true true true false false = false ∧ weitereSanierungNichtAusgeschlossen false false true true true false = false ∧
    weitereSanierungNichtAusgeschlossen false false false false false true = true ∧ sanierungspflichtEntfaellt .ja .ja .ja = .ja ∧
    sanierungspflichtEntfaellt .ja .nein .ja = .nein ∧ sanierungsprogrammGeboten .ja .nein = .ja ∧ sanierungsprogrammGeboten .ja .ja = .nein := by decide

/-- § 33d Abs 4: drei Jahre je Verlängerung, höchstens zwei; die Höchstdaten im letzten Zyklus. -/
theorem wrg_verlaengerung33d_grenzen :
    verlaengerung33d .sanierung true 1 3 .ja .nein ⟨2030, 1, 1⟩ = .zuVerlaengern ∧ verlaengerung33d .sanierung true 1 4 .ja .nein ⟨2030, 1, 1⟩ = .ausgeschlossen ∧
    verlaengerung33d .sanierung true 2 3 .ja .nein ⟨2030, 1, 1⟩ = .zuVerlaengern ∧ verlaengerung33d .sanierung true 3 3 .ja .nein ⟨2030, 1, 1⟩ = .ausgeschlossen ∧
    verlaengerung33d .sanierung true 1 3 .ja .ja ⟨2027, 12, 22⟩ = .zuVerlaengern ∧ verlaengerung33d .sanierung true 1 3 .ja .ja ⟨2027, 12, 23⟩ = .ausgeschlossen ∧
    verlaengerung33d .projektvorlage true 1 3 .ja .ja ⟨2025, 12, 23⟩ = .ausgeschlossen ∧ verlaengerung33d .projektvorlage true 1 3 .ja .ja ⟨2025, 12, 22⟩ = .zuVerlaengern ∧
    verlaengerung33d .sanierung true 1 3 .ja .offen ⟨2028, 1, 1⟩ = .offen ∧ verlaengerung33d .sanierung false 1 3 .ja .nein ⟨2030, 1, 1⟩ = .nichtNachDiesemAbsatz ∧
    verlaengerung33d .sanierung true 1 3 .offen .nein ⟨2030, 1, 1⟩ = .offen ∧ verlaengerung33d .sanierung true 0 3 .ja .nein ⟨2030, 1, 1⟩ = .nichtNachDiesemAbsatz := by
  decide

/-- Grenzen des Zeitraums Frühjahr 2020 und der Handlung am letzten Tag darin. -/
theorem wrg_fruehjahr2020_grenzen :
    fruehjahr2020Beruehrt ⟨2020, 4, 30⟩ ⟨2020, 5, 5⟩ = true ∧ fruehjahr2020Beruehrt ⟨2020, 5, 1⟩ ⟨2020, 6, 1⟩ = false ∧
    fruehjahr2020Beruehrt ⟨2020, 1, 1⟩ ⟨2020, 3, 22⟩ = true ∧ fruehjahr2020Beruehrt ⟨2020, 1, 1⟩ ⟨2020, 3, 21⟩ = false ∧
    fristHandlungCovidOffen ⟨2020, 3, 1⟩ ⟨2020, 4, 1⟩ ⟨2020, 4, 1⟩ = .ja ∧ reinigungsleistungBeruecksichtigbar true .ja .nein = .bedingungFehlt := by decide +kernel

/-- Die Projektfristen gelten für Verordnungen ab dem 26. April 2017; am Stichtag zählen zwei Jahre. -/
theorem wrg_frist33c_stichtag :
    projektInGrundfrist ⟨2017, 4, 26⟩ ⟨2019, 4, 26⟩ = .ja ∧ projektInGrundfrist ⟨2017, 4, 25⟩ ⟨2018, 1, 1⟩ = .offen ∧
    programmProjektInGrundfrist ⟨2017, 4, 26⟩ ⟨2019, 4, 26⟩ = .ja ∧ programmProjektInGrundfrist ⟨2017, 4, 25⟩ ⟨2018, 1, 1⟩ = .offen ∧
    programmProjektInGrundfrist ⟨2023, 3, 6⟩ ⟨2025, 3, 6⟩ = .ja := by decide +kernel

/-- § 33d Abs 4: ohne Nachweis keine Verlängerung; genau am Höchstdatum ist sie noch möglich. -/
theorem wrg_verlaengerung33d_hoechstdatum :
    verlaengerung33d .sanierung true 1 3 .nein .nein ⟨2030, 1, 1⟩ = .nichtNachDiesemAbsatz ∧
    verlaengerung33d .sanierung true 1 3 .ja .offen ⟨2027, 12, 22⟩ = .zuVerlaengern := by decide

end AustrianLawLean.WRG.Abwasser33b
