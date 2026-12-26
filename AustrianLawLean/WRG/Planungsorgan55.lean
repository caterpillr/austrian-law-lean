import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# §§ 55 bis 55b WRG: Planung, Anzeige beim Planungsorgan, Parteistellung

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 55 (`NOR40152038`), § 55a (`NOR40044122`), § 55b (`NOR40080278`).

Zitate:
* **§ 55 WRG:**
  * § 55 Abs 1 Satz 1: „Die einzugsgebietsbezogene Planung umfasst“
  * § 55 Abs 1 Z 1 Satz 1: „die Schaffung eines Ordnungsrahmens für den Schutz der Oberflächengewässer und des Grundwassers mit dem Zweck,“
  * § 55 Abs 1 Z 1 lit a: „eine weitere Verschlechterung zu vermeiden sowie den Zustand der aquatischen Ökosysteme und der direkt von ihnen abhängenden Landökosysteme und Feuchtgebiete im Hinblick auf deren Wasserhaushalt zu schützen und zu verbessern,“
  * § 55 Abs 1 Z 1 lit b: „eine nachhaltige Wassernutzung auf der Grundlage eines langfristigen Schutzes der vorhandenen Ressourcen zu fördern,“
  * § 55 Abs 1 Z 1 lit c: „einen stärkeren Schutz und eine Verbesserung der aquatischen Umwelt, unter anderem durch spezifische Maßnahmen zur schrittweisen Reduzierung von Einleitungen, Emissionen und Verlusten von prioritären Stoffen und durch die Beendigung oder schrittweise Einstellung von Einleitungen, Emissionen und Verlusten von prioritären gefährlichen Stoffen anzustreben,“
  * § 55 Abs 1 Z 1 lit d: „eine schrittweise Reduzierung der Verschmutzung des Grundwassers sicherzustellen und seine weitere Verschmutzung zu verhindern und“
  * § 55 Abs 1 Z 1 lit e: „zur Minderung der Auswirkungen von Überschwemmungen und Dürren beizutragen, sowie“
  * § 55 Abs 1 Z 2 Satz 1: „die Bewertung und das Management von Hochwasserrisiken mit dem Ziel der Verringerung der hochwasserbedingten nachteiligen Folgen auf die menschliche Gesundheit, die Umwelt, das Kulturerbe und wirtschaftliche Tätigkeiten.“
  * § 55 Abs 1 Z 2 Satz 2: „Es gelten folgende Definitionen:“
  * § 55 Abs 1 Z 2 lit a Satz 1: „Hochwasser ist eine zeitlich beschränkte Überflutung von Land, das normalerweise nicht mit Wasser bedeckt ist, insbesondere durch Ströme, Flüsse, Bäche und Seen.“
  * § 55 Abs 1 Z 2 lit a Satz 2: „Davon ausgenommen sind Überflutungen aus Abwassersystemen.“
  * § 55 Abs 1 Z 2 lit b: „Hochwasserrisiko ist die Kombination der Wahrscheinlichkeit des Eintritts eines Hochwasserereignisses und der hochwasserbedingten potenziellen nachteiligen Folgen auf die menschliche Gesundheit, die Umwelt, das Kulturerbe und wirtschaftliche Tätigkeiten.“
  * § 55 Abs 2 Satz 1: „Dem Landeshauptmann als wasserwirtschaftlichem Planungsorgan obliegt“
  * § 55 Abs 2 lit a: „die Zusammenfassung und Koordinierung aller wasserwirtschaftlichen Planungsfragen im Lande,“
  * § 55 Abs 2 lit b: „die Überwachung der wasserwirtschaftlichen Entwicklung,“
  * § 55 Abs 2 lit c: „die Sammlung der für die wasserwirtschaftliche Planung bedeutsamen Daten,“
  * § 55 Abs 2 lit d: „die vorausschauende wasserwirtschaftliche Planung,“
  * § 55 Abs 2 lit e: „die Schaffung von Grundlagen für die Festlegung von Schutz- und Schongebieten (§§ 34, 35, 37), für Verordnungen gemäß § 33 Abs. 2, für Sanierungsprogramme gemäß § 33d, für Beobachtungs- und voraussichtliche Maßnahmengebiete gemäß § 33f sowie für Regionalprogramme gemäß § 55g Abs. 1 Z 1,“
  * § 55 Abs 2 lit f: „die Wahrnehmung wasserwirtschaftlicher Interessen gegenüber anderen Planungsträgern und Behörden,“
  * § 55 Abs 2 lit g: „die Beurteilung von Vorhaben auf Vereinbarkeit mit wasserwirtschaftlichen Planungen und Zielen, insbesondere zur Wahrung der Interessen an der Trink- und Nutzwasserversorgung im Lande.“
  * § 55 Abs 3 Satz 1: „Dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft obliegt insbesondere“
  * § 55 Abs 3 lit a: „die fachliche Koordinierung der Tätigkeit der wasserwirtschaftlichen Planungsorgane in den Ländern,“
  * § 55 Abs 3 lit b: „die Behandlung von wasserwirtschaftlichen Grundsatzfragen und von solchen, die für mehrere Länder von Bedeutung sind,“
  * § 55 Abs 3 lit c: „die Aufstellung von einheitlichen Grundsätzen für die wasserwirtschaftliche Planung (Abs. 2 lit. a bis e),“
  * § 55 Abs 3 lit d: „auf Grund der Bestandsaufnahmen die überörtliche zusammenfassende wasserwirtschaftliche Planung für eine den wasserwirtschaftlichen Planungsgrundsätzen entsprechende Ordnung der nationalen Teile der Flussgebietseinheiten oder ihrer Teile (Planungsräume) aufzustellen und der Entwicklung anzupassen.“
  * § 55 Abs 4: „Wer eine wasserrechtliche Bewilligung anstrebt, hat schon vor Befassung der Wasserrechtsbehörde sein Vorhaben unter Darlegung der Grundzüge dem wasserwirtschaftlichen Planungsorgan anzuzeigen.“
  * § 55 Abs 5 Satz 1: „Das wasserwirtschaftliche Planungsorgan ist in allen Verfahren nach diesem Bundesgesetz sowie nach dem Mineralrohstoffgesetz, dem Eisenbahnrecht, dem Schiffahrtsrecht, dem Gewerberecht, dem Rohrleitungsrecht, dem Forstrecht und dem Abfallrecht des Bundes, durch die wasserwirtschaftliche Interessen berührt werden, zu hören.“
  * § 55 Abs 5 Satz 2: „Es hat Parteistellung sowie Beschwerdelegitimation an das Verwaltungsgericht in Wahrnehmung seiner Aufgaben zur Wahrung wasserwirtschaftlicher Interessen gemäß Abs. 2 lit. a bis g, insbesondere unter Bedachtnahme auf die in einem Nationalen Gewässerbewirtschaftungsplan oder einem Hochwasserrisikomanagementplan festgelegten Vorgaben (Maßnahmen) in allen behördlichen Verfahren nach diesem Bundesgesetz sowie in allen behördlichen Verfahren, in denen wasserrechtliche Bestimmungen mitangewendet werden; dies gilt nicht für Verfahren, in denen der Landeshauptmann als Behörde zur Entscheidung berufen ist.“
  * § 55 Abs 5 Satz 3: „Im Rahmen seiner Parteistellung besteht für das wasserwirtschaftliche Planungsorgan auch die Möglichkeit gegen das Erkenntnis eines Verwaltungsgerichtes Revision an den Verwaltungsgerichtshof zu erheben.“
* **§ 55a WRG:**
  * § 55a Abs 1 Satz 1: „Die wasserwirtschaftliche Ordnung von Planungsräumen hat sich in die wasserwirtschaftliche Ordnung der gesamten Flussgebietseinheit einzufügen.“
  * § 55a Abs 1 Satz 2: „In der Ordnung der gesamten Flussgebietseinheit sind jedoch die Gegebenheiten und Erfordernisse seiner Planungsräume zu berücksichtigen.“
  * § 55a Abs 1 Satz 3: „Sofern Planungsräume Teile einer internationalen Flussgebietseinheit bilden, ist eine Abstimmung über das gesamte Gebiet anzustreben, wobei diese Abstimmung mit unmittelbar benachbarten Planungsräumen auf geeignete Weise erfolgen soll.“
  * § 55a Abs 2: „Für die wasserwirtschaftliche Ordnung bedeutsame Planungen und Maßnahmen der Gebietskörperschaften, anderer Staaten und anderer Planungsträger sind soweit möglich aufeinander abzustimmen.“
  * § 55a Abs 3: „Für die wasserwirtschaftliche Ordnung bedeutsame Maßnahmen sind alle Vorhaben auf dem nationalen Hoheitsgebiet einer internationalen Flussgebietseinheit, für deren Verwirklichung Grund und Boden in einem größeren Umfang benötigt werden, oder durch die – ohne Beanspruchung von Grund und Boden – die räumliche Struktur sowie die Entwicklung der Lebens- und Wirtschaftsverhältnisse maßgeblich beeinflusst werden.“
* **§ 55b WRG:**
  * § 55b Abs 1 Satz 1: „Die österreichischen Gewässer sind nach Flusseinzugsgebieten zu bewirtschaften, wobei“
  * § 55b Abs 1 Z 1: „die innerhalb des österreichischen Hoheitsgebietes liegenden, über die Donau ins Schwarze Meer abfließenden, nach Planungsräumen gegliederten Oberflächengewässer zum Einzugsgebiet der Donau gehören; sie bilden samt den ihnen zugeordneten Grundwässern zum Zweck der Bewirtschaftung im Sinne dieses Bundesgesetzes einen Teil der internationalen Flussgebietseinheit Donau;“
  * § 55b Abs 1 Z 2: „die innerhalb des österreichischen Hoheitsgebietes liegenden, über den Rhein in die Nordsee abfließenden, nach Planungsräumen gegliederten Oberflächengewässer zum Einzugsgebiet des Rhein gehören; sie bilden samt den ihnen zugeordneten Grundwässern zum Zweck der Bewirtschaftung im Sinne dieses Bundesgesetzes einen Teil der internationalen Flussgebietseinheit Rhein;“
  * § 55b Abs 1 Z 3: „die innerhalb des österreichischen Hoheitsgebietes liegenden, über die Elbe in die Nordsee abfließenden, nach Planungsräumen gegliederten Oberflächengewässer zum Einzugsgebiet der Elbe gehören; sie bilden samt den ihnen zugeordneten Grundwässern zum Zweck der Bewirtschaftung im Sinne dieses Bundesgesetzes einen Teil der internationalen Flussgebietseinheit Elbe.“
  * § 55b Abs 2 Satz 1: „Zu Bearbeitungs- und Koordinationszwecken werden Flusseinzugsgebiete in Planungsräume untergliedert.“
  * § 55b Abs 2 Satz 2: „Der Flussgebietseinheit Elbe zugeordnete Planungsräume können gemeinsam mit den nächstgelegenen Planungsräumen der Flussgebietseinheit Donau bearbeitet, koordiniert und dargestellt werden.“
  * § 55b Abs 3: „Die nationalen Anteile der internationalen Flussgebietseinheiten Donau, Rhein und Elbe sowie die zugeordneten Planungsräume werden in einer Karte (Anhang F) dargestellt.“
  * § 55b Abs 4 Satz 1: „Im Sinne dieses Bundesgesetzes ist“
  * § 55b Abs 4 Z 1: „ein Einzugsgebiet ein Gebiet, aus welchem über Ströme, Flüsse und möglicherweise Seen, der gesamte Oberflächenabfluss an einer einzigen Flussmündung, einem Ästuar oder Delta ins Meer gelangt;“
  * § 55b Abs 4 Z 2: „eine Flussgebietseinheit ein als Hauptteil für die Bewirtschaftung festgelegtes Landgebiet oder Meeresgebiet, das aus einem oder mehreren benachbarten Einzugsgebieten und den ihnen zugeordneten Grund- und Küstengewässern besteht;“
  * § 55b Abs 4 Z 3: „eine internationale Flussgebietseinheit gegeben, wenn ein Einzugsgebiet auf dem Hoheitsgebiet von mehr als einem Staat liegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026. Justiz: `WRG §55`, `WRG §55a`, `WRG §55b`, je 0 Treffer. VwGH: `WRG 1959 §55` (22 Treffer), `WRG 1959 §55 Abs4` (2), `WRG 1959 §55 Abs5` (8); dazu in den Entscheidungstexten `'Planungsorgan anzuzeigen'` (1 Treffer), `'wasserwirtschaftlichen Planungsorgan anzuzeigen'` (1) und `'§ 55 Abs 3 WRG' anzuzeigen` (2). LVwG: `'Planungsorgan anzuzeigen'` und `'wasserwirtschaftlichen Planungsorgan anzuzeigen'` je 0 Treffer, `'§ 55 Abs 4 WRG'` (21 Treffer; neun der geholten nennen Abs 4 bei der Parteistellung in gewerberechtlichen Verfahren, alte Zählung). Eine Entscheidung darüber, was das Fehlen der Anzeige nach dem heutigen Abs 4 bewirkt, ist unter diesen Treffern nicht gefunden worden. VfGH nicht abgefragt.

* **§ 55 Abs 5, VwGH Ro 2019/07/0006** (21. 10. 2021, `ECLI:AT:VWGH:2021:RO2019070006.J02`): »Das wasserwirtschaftliche Planungsorgan ist nach dem WRG 1959 nicht Träger subjektiver Rechte, sondern als Amtspartei zur Wahrung bestimmter öffentlicher Interessen eingerichtet.« Es ist Partei nur zur Wahrung der wasserwirtschaftlichen Interessen.
* **§ 55 Abs 5, VwGH Ro 2019/07/0006** (21. 10. 2021, `ECLI:AT:VWGH:2021:RO2019070006.J04`): »Wasserwirtschaftliche Interessen im Sinn des § 55 Abs. 5 WRG 1959 werden von einem Vorhaben berührt, wenn nicht von vornherein auszuschließen ist, dass im Fall der Projektverwirklichung auf Gewässer in quantitativer oder qualitativer Hinsicht eingewirkt werden kann.« Das ist der Maßstab für die Eingabe `interessenBeruehrt`.
* **§ 55 Abs 5, VwGH Ro 2019/07/0006** (21. 10. 2021, `ECLI:AT:VWGH:2021:RO2019070006.J01`): »Die Annahme, dem wasserwirtschaftlichen Planungsorgan komme in einem Fristverlängerungsverfahren nach § 112 Abs. 2 WRG 1959 keinesfalls Parteistellung zu, widerspricht bereits dem Wortlaut des § 55 Abs. 5 WRG 1959« Auch ein Fristverlängerungsverfahren ist ein Verfahren nach dem WRG.
* **§ 55 Abs 5, VwGH Ra 2025/07/0057** (12. 5. 2025, `ECLI:AT:VWGH:2025:RA2025070057.L03`): »Dem wasserwirtschaftlichen Planungsorgan, das nicht als Träger subjektiver Rechte, sondern als Amtspartei zur Wahrung bestimmter öffentlicher Interessen eingerichtet ist, kommt nach § 55 Abs. 5 iVm § 102 Abs. 1 lit. h WRG 1959 in einem Verfahren betreffend die Verlängerung der Bauvollendungsfrist Parteistellung zu« Bestätigt Ro 2019/07/0006.
* **§ 55 Abs 5, VwGH Ra 2021/07/0002** (6. 7. 2023, `ECLI:AT:VWGH:2023:RA2021070002.L07`): »Dem LH als wasserwirtschaftlichen Planungsorgan kommt - ungeachtet der ausdrücklich eingeräumten Revisionsbefugnis - keine Stellung als mitbeteiligte Partei iSd. § 21 Abs. 1 Z 4 VwGG zu« Die Revisionsbefugnis macht das Organ im Verfahren über die Revision eines anderen nicht zum Mitbeteiligten; nicht gerechnet.
* **§ 55 Abs 5 (frühere Zählung Abs 4), VwGH 2005/07/0124** (21. 2. 2008, `ECLI:AT:VWGH:2008:2005070124.X01`): »Die Parteistellung des wasserwirtschaftlichen Planungsorgans bestand daher nicht nur in Bezug auf § 55 Abs 1 lit g WRG 1959, sondern hinsichtlich aller Tatbestände des § 55 Abs 1 legcit.« Zum Stand vor 2014, als die Parteistellung in Abs 4 stand und das Verhältnis zu § 102 Abs 1 lit h strittig war; das Modell antwortet für Bescheide vor dem 1. Jänner 2014 nicht.
* **§ 55 Abs 5 (frühere Zählung Abs 4), VwGH 2005/07/0089** (6. 7. 2006, `ECLI:AT:VWGH:2006:2005070089.X05`): »Daraus ergibt sich, dass dem wasserwirtschaftlichen Planungsorgan durch § 104a Abs 3 WRG 1959 keine Befugnis zur Anfechtung erstinstanzlicher Bescheide eingeräumt wurde.« Zum alten Rechtsmittelzug (Verwaltungsinstanzen); seit 2014 gibt Satz 2 die Beschwerde an das Verwaltungsgericht.
* **§ 55 Abs 5, VwGH 2010/07/0123** (26. 1. 2012, `ECLI:AT:VWGH:2012:2010070123.X03`): »So haben in einem Verfahren zur Erlassung einer einstweiligen Verfügung nach § 122 legcit - wie sich aus dieser Bestimmung und aus § 55 legcit ergibt - Parteistellung nur der Adressat der einstweiligen Verfügung und das wasserwirtschaftliche Planungsorgan sowie, wenn das Verfahren auf Grund eines Antrags eingeleitet wurde, der Antragsteller.«
* **§ 55 Abs 2 bis 5, VwGH 2013/07/0055** (28. 4. 2016, `ECLI:AT:VWGH:2016:2013070055.X07`): »Die öffentlichen Interessen können daher nur vom wasserwirtschaftlichen Planungsorgan im Rahmen seiner Parteistellung nach § 102 Abs. 1 lit. h WRG 1959, nicht aber von den anderen Parteien des wasserrechtlichen Bewilligungsverfahrens an die Berufungsbehörde herangetragen werden.« Zur Rolle als Hüterin der öffentlichen Interessen (frühere Verfahrenslage, Berufung).
* **§ 55 Abs 5, VwGH Ra 2016/07/0099** (30. 5. 2017, `ECLI:AT:VWGH:2017:RA2016070099.L01`): »Weil das wasserwirtschaftliche Planungsorgan Partei des Verfahrens nach § 21a WRG 1959 war, war es nicht zulässig, dass das wasserwirtschaftliche Planungsorgan im selben Verfahren gleichzeitig auch als ASV auftritt.« Zur Befangenheit, nicht modelliert.

## Spannungen

### Eine negative Stellungnahme des Planungsorgans führt nur dann zur Versagung, wenn sie fehlende Voraussetzungen dartut
**Art:** Ergänzung

**Wortlaut:** § 55 Abs 5 Satz 1 WRG „Das wasserwirtschaftliche Planungsorgan ist in allen Verfahren nach diesem Bundesgesetz sowie nach dem Mineralrohstoffgesetz, dem Eisenbahnrecht, dem Schiffahrtsrecht, dem Gewerberecht, dem Rohrleitungsrecht, dem Forstrecht und dem Abfallrecht des Bundes, durch die wasserwirtschaftliche Interessen berührt werden, zu hören.“ (`NOR40152038`)

**Rechtsprechung:** VwGH 2006/07/0032, 6. 7. 2006 (`ECLI:AT:VWGH:2006:2006070032.X05`, ebenso 2007/07/0095): »Eine negative Stellungnahme des wasserwirtschaftlichen Planungsorgans kann nur dann zur Versagung der Bewilligung oder zur Abweisung des Wiederverleihungsantrages führen, wenn darin dargetan wird, dass die Voraussetzungen für die Genehmigung des Vorhabens bzw. die Wiederverleihungsvoraussetzungen nicht erfüllt sind, insbesondere, dass die Verwirklichung des Vorhabens öffentliche Interessen im Sinne des § 105 WRG 1959 beeinträchtigen würde.«

**Modell:** Das Modell rechnet nur, ob das Organ zu hören ist und ob es Partei ist, nicht das Gewicht seiner Stellungnahme. Für Antragsteller heißt das: Ein bloßes Nein des Organs genügt nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Fehlende Anzeige nach § 55 Abs 4:** Der Satz gebietet die Anzeige vor Befassung der Behörde, nennt aber keine Folge (weder Zurückweisung noch Verlust von Rechten); das Modell gibt die Verletzung der Pflicht aus und lässt die Folge offen (`versaeumt_folge_nicht_geregelt`).
* **Anzeige und Antrag am selben Tag:** ‚schon vor Befassung‘ ist mit Tagen allein nicht zu entscheiden; das Modell gibt `offen`.

## Annahmen

* Die Daten sind Kalendertage; die Anzeige ist am Tag ihres Einlangens beim Planungsorgan erstattet. Die Form der Anzeige (‚unter Darlegung der Grundzüge‘) prüft das Modell nicht.
* Die Anhörung nach Abs 5 Satz 1 wird ab dem 22. Dezember 2003 gerechnet (die im RIS zu diesem Tag gelesene Fassung sagt ‚zu hören‘, die zum 1. Jänner 1999 ‚in Kenntnis zu setzen‘); davor keine Antwort.
* Die Parteistellung nach Abs 5 wird für Bescheide ab dem 1. Jänner 2014 gerechnet (seit dann gilt die Fassung `NOR40152038`); davor keine Antwort.
* Ob ein Verfahren ‚wasserrechtliche Bestimmungen mitanwendet‘ und ob wasserwirtschaftliche Interessen berührt sind, sind Eingaben.

## Befunde

* **Befund in Alltagssprache (`anzeige_vor_antrag`):** Wer eine wasserrechtliche Bewilligung will, muss das Vorhaben vorher beim Planungsorgan anzeigen; was passiert, wenn man es nicht tut, sagt das Gesetz nicht.
* **Befund in Alltagssprache (`landeshauptmann_entscheidet_keine_partei`):** Entscheidet der Landeshauptmann selbst, hat das Planungsorgan in diesem Verfahren weder Parteistellung noch Beschwerderecht.

## Nicht modelliert

* Die Aufgabenkataloge der Abs 2 und 3, die Planungsgrundsätze des § 55a und die Begriffe des § 55b.

* @nicht-modelliert p55/abs1/satz1: Gegenstand der Planung (Aufzählung der Zwecke und Begriffe); Rechtsfolgen für Einzelne ordnet der Satz nicht an
* @nicht-modelliert p55/abs1/z1/satz1: Gegenstand der Planung (Aufzählung der Zwecke und Begriffe); Rechtsfolgen für Einzelne ordnet der Satz nicht an
* @nicht-modelliert p55/abs1/z1/lita: Gegenstand der Planung (Aufzählung der Zwecke und Begriffe); Rechtsfolgen für Einzelne ordnet der Satz nicht an
* @nicht-modelliert p55/abs1/z1/litb: Gegenstand der Planung (Aufzählung der Zwecke und Begriffe); Rechtsfolgen für Einzelne ordnet der Satz nicht an
* @nicht-modelliert p55/abs1/z1/litc: Gegenstand der Planung (Aufzählung der Zwecke und Begriffe); Rechtsfolgen für Einzelne ordnet der Satz nicht an
* @nicht-modelliert p55/abs1/z1/litd: Gegenstand der Planung (Aufzählung der Zwecke und Begriffe); Rechtsfolgen für Einzelne ordnet der Satz nicht an
* @nicht-modelliert p55/abs1/z1/lite: Gegenstand der Planung (Aufzählung der Zwecke und Begriffe); Rechtsfolgen für Einzelne ordnet der Satz nicht an
* @nicht-modelliert p55/abs1/z2/satz1: Gegenstand der Planung (Aufzählung der Zwecke und Begriffe); Rechtsfolgen für Einzelne ordnet der Satz nicht an
* @nicht-modelliert p55/abs1/z2/litb: Gegenstand der Planung (Aufzählung der Zwecke und Begriffe); Rechtsfolgen für Einzelne ordnet der Satz nicht an
* @nicht-modelliert p55/abs2/satz1: Aufgabenkatalog des wasserwirtschaftlichen Planungsorgans, Organisation
* @nicht-modelliert p55/abs2/lita: Aufgabenkatalog des wasserwirtschaftlichen Planungsorgans, Organisation
* @nicht-modelliert p55/abs2/litb: Aufgabenkatalog des wasserwirtschaftlichen Planungsorgans, Organisation
* @nicht-modelliert p55/abs2/litc: Aufgabenkatalog des wasserwirtschaftlichen Planungsorgans, Organisation
* @nicht-modelliert p55/abs2/litd: Aufgabenkatalog des wasserwirtschaftlichen Planungsorgans, Organisation
* @nicht-modelliert p55/abs2/lite: Aufgabenkatalog des wasserwirtschaftlichen Planungsorgans, Organisation
* @nicht-modelliert p55/abs2/litf: Aufgabenkatalog des wasserwirtschaftlichen Planungsorgans, Organisation
* @nicht-modelliert p55/abs2/litg: Aufgabenkatalog des wasserwirtschaftlichen Planungsorgans, Organisation
* @nicht-modelliert p55/abs3/satz1: Aufgabenkatalog des Planungsorgans, Organisation
* @nicht-modelliert p55/abs3/lita: Aufgabenkatalog des Planungsorgans, Organisation
* @nicht-modelliert p55/abs3/litb: Aufgabenkatalog des Planungsorgans, Organisation
* @nicht-modelliert p55/abs3/litc: Aufgabenkatalog des Planungsorgans, Organisation
* @nicht-modelliert p55/abs3/litd: Aufgabenkatalog des Planungsorgans, Organisation
* @nicht-modelliert p55a/abs1/satz1: Planungsgrundsätze an die Behörden ohne eigene Tatbestandsfolge
* @nicht-modelliert p55a/abs1/satz2: Planungsgrundsätze an die Behörden ohne eigene Tatbestandsfolge
* @nicht-modelliert p55a/abs1/satz3: Planungsgrundsätze an die Behörden ohne eigene Tatbestandsfolge
* @nicht-modelliert p55a/abs2: Planungsgrundsätze an die Behörden ohne eigene Tatbestandsfolge
* @nicht-modelliert p55a/abs3: Planungsgrundsätze an die Behörden ohne eigene Tatbestandsfolge
* @nicht-modelliert p55b/abs1/satz1: Begriffsbestimmung der Planungsräume und Flussgebietseinheiten
* @nicht-modelliert p55b/abs1/z1: Begriffsbestimmung der Planungsräume und Flussgebietseinheiten
* @nicht-modelliert p55b/abs1/z2: Begriffsbestimmung der Planungsräume und Flussgebietseinheiten
* @nicht-modelliert p55b/abs1/z3: Begriffsbestimmung der Planungsräume und Flussgebietseinheiten
* @nicht-modelliert p55b/abs2/satz1: Begriffsbestimmung der Planungsräume und Flussgebietseinheiten
* @nicht-modelliert p55b/abs2/satz2: Begriffsbestimmung der Planungsräume und Flussgebietseinheiten
* @nicht-modelliert p55b/abs3: Begriffsbestimmung der Planungsräume und Flussgebietseinheiten
* @nicht-modelliert p55b/abs4/satz1: Begriffsbestimmung der Planungsräume und Flussgebietseinheiten
* @nicht-modelliert p55b/abs4/z1: Begriffsbestimmung der Planungsräume und Flussgebietseinheiten
* @nicht-modelliert p55b/abs4/z2: Begriffsbestimmung der Planungsräume und Flussgebietseinheiten
* @nicht-modelliert p55b/abs4/z3: Begriffsbestimmung der Planungsräume und Flussgebietseinheiten

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55, 55a, 55b WRG: Hochwasser, Anzeige beim Planungsorgan, Parteistellung, VwGH Ro 2019/07/0006 | `anzeige_vor_antrag`, `versaeumt_folge_nicht_geregelt`, `landeshauptmann_entscheidet_keine_partei`

namespace AustrianLawLean.WRG.Planungsorgan55

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 55 Abs 1 Z 2 lit a WRG: Ist eine Überflutung ein Hochwasser? Zeitlich beschränkt, Land, das normalerweise nicht mit Wasser bedeckt ist, nicht aus Abwassersystemen.
    Die Gewässer, die der Satz nennt, sind Beispiele (‚insbesondere‘) und keine Voraussetzung.
    @key p55/abs1/z2/satz2
    @key p55/abs1/z2/lita/satz1
    @key p55/abs1/z2/lita/satz2 -/
def istHochwasser (zeitlichBeschraenkt normalerweiseNichtBedeckt ausAbwassersystem : Wertung) : Wertung :=
  zeitlichBeschraenkt.und (normalerweiseNichtBedeckt.und ausAbwassersystem.nicht)

/-- Stand der Anzeigepflicht nach § 55 Abs 4. -/
inductive Anzeigestand where
  /-- Es wird keine Bewilligung angestrebt: Abs 4 verpflichtet nicht. -/
  | keineBewilligungAngestrebt
  /-- Die Behörde ist noch nicht befasst, die Anzeige steht noch aus (sie muss vor der Befassung erfolgen). -/
  | nochAnzuzeigen
  /-- Angezeigt, vor der Befassung der Behörde (oder die Behörde ist noch nicht befasst). -/
  | rechtzeitig
  /-- Am selben Tag angezeigt wie die Behörde befasst: ob ‚vor‘, ist offen. -/
  | offen
  /-- Die Behörde wurde ohne vorherige Anzeige befasst: Die Pflicht ist verletzt, die Folge regelt das Gesetz nicht. -/
  | versaeumtFolgeNichtGeregelt
  deriving DecidableEq, Repr

/-- § 55 Abs 4 WRG: Wer eine wasserrechtliche Bewilligung anstrebt, hat das Vorhaben schon vor Befassung der Behörde dem Planungsorgan anzuzeigen. Der Satz macht für
    kein Vorhaben eine Ausnahme. `angezeigtAm` und `befasstAm` sind die Tage, `none` = (noch) nicht geschehen.
    @key p55/abs4 -/
def anzeige (bewilligungAngestrebt : Bool) (angezeigtAm befasstAm : Option Datum) : Anzeigestand :=
  if !bewilligungAngestrebt then .keineBewilligungAngestrebt
  else match angezeigtAm, befasstAm with
    | none, none => .nochAnzuzeigen
    | some _, none => .rechtzeitig
    | none, some _ => .versaeumtFolgeNichtGeregelt
    | some a, some b =>
        if Datum.lt a b then .rechtzeitig
        else if Datum.lt b a then .versaeumtFolgeNichtGeregelt
        else .offen

/-- Nach welchem Gesetz das Verfahren geführt wird, soweit § 55 Abs 5 Satz 1 es unterscheidet. -/
inductive Gesetz where
  /-- Wasserrechtsgesetz 1959. -/
  | wrg
  /-- Mineralrohstoffgesetz, Eisenbahn-, Schifffahrts-, Gewerbe-, Rohrleitungs-, Forst- oder Abfallrecht des Bundes. -/
  | aufgezaehlt
  /-- Ein anderes Gesetz. -/
  | anderes
  deriving DecidableEq, Repr

/-- Antwort zur Anhörung nach § 55 Abs 5 Satz 1. -/
inductive Anhoerung where
  | angeordnet
  | nichtNachSatz1
  | offen
  deriving DecidableEq, Repr

/-- § 55 Abs 5 Satz 1 WRG: Ist das Planungsorgan zu hören? In allen Verfahren nach dem WRG und den aufgezählten Gesetzen, durch die wasserwirtschaftliche Interessen berührt werden. `tag`: Tag des
    Verfahrens. Vor dem 22. Dezember 2003 (Stichtag der im RIS gelesenen Fassung) keine Antwort; die Fassung von 1999 verlangte nur, das Organ in Kenntnis zu setzen.
    @key p55/abs5/satz1 -/
def anhoerung (tag : Datum) (g : Gesetz) (interessenBeruehrt : Wertung) : Option Anhoerung :=
  if Datum.lt tag ⟨2003, 12, 22⟩ then none
  else some (match g with
    | .anderes => .nichtNachSatz1
    | _ =>
        match interessenBeruehrt with
        | .ja => .angeordnet
        | .nein => .nichtNachSatz1
        | .offen => .offen)

/-- Antwort zu Parteistellung, Beschwerde an das Verwaltungsgericht und Revision nach § 55 Abs 5 Satz 2 und 3. -/
inductive Parteistellung where
  /-- Parteistellung samt Beschwerde an das Verwaltungsgericht und Revision an den Verwaltungsgerichtshof. -/
  | parteiBeschwerdeRevision
  /-- Nach § 55 Abs 5 keine. -/
  | nichtNachAbs5
  | offen
  deriving DecidableEq, Repr

/-- § 55 Abs 5 Satz 2 und 3 WRG: Parteistellung des Planungsorgans, in allen behördlichen Verfahren nach dem WRG und in allen, in denen wasserrechtliche Bestimmungen
    mitangewendet werden, zur Wahrung wasserwirtschaftlicher Interessen; nicht, wenn der Landeshauptmann als Behörde zur Entscheidung berufen ist. `bescheidTag` ist der Tag
    der Entscheidung; vor dem 1. Jänner 2014 keine Antwort.
    @key p55/abs5/satz2
    @key p55/abs5/satz3 -/
def parteistellung (bescheidTag : Datum) (g : Gesetz) (wasserrechtMitangewendet interessenBeruehrt : Wertung) (landeshauptmannEntscheidet : Bool) :
    Option Parteistellung :=
  if Datum.lt bescheidTag ⟨2014, 1, 1⟩ then none
  else if landeshauptmannEntscheidet then some .nichtNachAbs5
  else
    let verfahren := if g = .wrg then Wertung.ja else wasserrechtMitangewendet
    some (match verfahren.und interessenBeruehrt with
      | .ja => .parteiBeschwerdeRevision
      | .nein => .nichtNachAbs5
      | .offen => .offen)

/-- Ein Hochwasser ist, was zeitlich beschränkt normalerweise trockenes Land überflutet und nicht aus dem Abwassersystem kommt. -/
theorem wrg_hochwasser_beispiele :
    istHochwasser .ja .ja .nein = .ja ∧ istHochwasser .ja .ja .ja = .nein ∧ istHochwasser .ja .nein .nein = .nein ∧ istHochwasser .nein .ja .nein = .nein ∧
    istHochwasser .ja .ja .offen = .offen := by
  decide

/-- Die Anzeige muss vor der Befassung der Behörde liegen; am selben Tag ist es offen. -/
theorem anzeige_vor_antrag :
    anzeige true (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 2⟩) = .rechtzeitig ∧ anzeige true (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) = .offen ∧
    anzeige true (some ⟨2026, 3, 1⟩) none = .rechtzeitig ∧ anzeige true none none = .nochAnzuzeigen ∧
    anzeige false none (some ⟨2026, 3, 2⟩) = .keineBewilligungAngestrebt := by
  decide

/-- Wer erst nach der Befassung oder gar nicht anzeigt, verletzt die Pflicht; das Gesetz nennt keine Folge. -/
theorem versaeumt_folge_nicht_geregelt :
    anzeige true (some ⟨2026, 3, 3⟩) (some ⟨2026, 3, 2⟩) = .versaeumtFolgeNichtGeregelt ∧ anzeige true none (some ⟨2026, 3, 2⟩) = .versaeumtFolgeNichtGeregelt := by
  decide

/-- Gehört wird das Planungsorgan in den aufgezählten Verfahren, wenn wasserwirtschaftliche Interessen berührt sind; vor dem 22. Dezember 2003 keine Antwort. -/
theorem wrg_anhoerung_beispiele :
    anhoerung ⟨2026, 3, 1⟩ .wrg .ja = some .angeordnet ∧ anhoerung ⟨2026, 3, 1⟩ .aufgezaehlt .ja = some .angeordnet ∧ anhoerung ⟨2026, 3, 1⟩ .aufgezaehlt .nein = some .nichtNachSatz1 ∧
    anhoerung ⟨2026, 3, 1⟩ .aufgezaehlt .offen = some .offen ∧ anhoerung ⟨2026, 3, 1⟩ .anderes .ja = some .nichtNachSatz1 ∧
    anhoerung ⟨2003, 12, 22⟩ .wrg .ja = some .angeordnet ∧ anhoerung ⟨2003, 12, 21⟩ .wrg .ja = none := by
  decide

/-- Der Landeshauptmann als Behörde schließt die Parteistellung aus, auch in WRG-Verfahren. -/
theorem landeshauptmann_entscheidet_keine_partei (g : Gesetz) (m i : Wertung) :
    parteistellung ⟨2026, 3, 1⟩ g m i true = some .nichtNachAbs5 := by
  cases g <;> cases m <;> cases i <;> decide

/-- Parteistellung: WRG-Verfahren oder mitangewendetes Wasserrecht, wenn Interessen berührt sind; vor 2014 keine Antwort. -/
theorem wrg_parteistellung_beispiele :
    parteistellung ⟨2026, 3, 1⟩ .wrg .nein .ja false = some .parteiBeschwerdeRevision ∧
    parteistellung ⟨2026, 3, 1⟩ .anderes .ja .ja false = some .parteiBeschwerdeRevision ∧
    parteistellung ⟨2026, 3, 1⟩ .aufgezaehlt .nein .ja false = some .nichtNachAbs5 ∧
    parteistellung ⟨2026, 3, 1⟩ .wrg .nein .nein false = some .nichtNachAbs5 ∧
    parteistellung ⟨2026, 3, 1⟩ .anderes .offen .ja false = some .offen ∧
    parteistellung ⟨2014, 1, 1⟩ .wrg .ja .ja false = some .parteiBeschwerdeRevision ∧
    parteistellung ⟨2013, 12, 31⟩ .wrg .ja .ja false = none := by
  decide

end AustrianLawLean.WRG.Planungsorgan55
