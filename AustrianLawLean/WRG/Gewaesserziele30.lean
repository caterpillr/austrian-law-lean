import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wasserrechtsgesetz 1959: Wann sind Gewässer im Zielzustand? (§§ 30, 30a, 30c, 30d)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Wasserrechtsgesetz 1959 (WRG, BGBl. Nr. 215/1959, Gesetzesnummer `10010290`): § 30 (`NOR40044091`),
§ 30a (`NOR40127541`), § 30c (`NOR40127542`), § 30d (`NOR40127543`). §§ 30a, 30c und 30d gelten in dieser Fassung seit 31. März 2011; für früher liefert das Modell keine Antwort.

Zitate:
* **§ 30 WRG:**
  * § 30 Abs 1 Satz 1: „Alle Gewässer einschließlich des Grundwassers sind im Rahmen des öffentlichen Interesses und nach Maßgabe der folgenden Bestimmungen so reinzuhalten und zu schützen,“
  * § 30 Abs 1 Z 1: „dass die Gesundheit von Mensch und Tier nicht gefährdet werden kann,“
  * § 30 Abs 1 Z 2: „dass Beeinträchtigungen des Landschaftsbildes und sonstige fühlbare Schädigungen vermieden werden können,“
  * § 30 Abs 1 Z 3: „dass eine Verschlechterung vermieden sowie der Zustand der aquatischen Ökosysteme und der direkt von ihnen abhängenden Landökosysteme und Feuchtgebiete im Hinblick auf ihren Wasserhaushalt geschützt und verbessert werden,“
  * § 30 Abs 1 Z 4: „dass eine nachhaltige Wassernutzung auf der Grundlage eines langfristigen Schutzes der vorhandenen Ressourcen gefördert wird,“
  * § 30 Abs 1 Z 5: „dass eine Verbesserung der aquatischen Umwelt, ua. durch spezifische Maßnahmen zur schrittweisen Reduzierung von Einleitungen, Emissionen und Verlusten von gefährlichen Schadstoffen gewährleistet wird.“
  * § 30 Abs 1 Schlussteil Satz 1: „Insbesondere ist Grundwasser sowie Quellwasser so reinzuhalten, dass es als Trinkwasser verwendet werden kann.“
  * § 30 Abs 1 Schlussteil Satz 2: „Grundwasser ist weiters so zu schützen, dass eine schrittweise Reduzierung der Verschmutzung des Grundwassers und Verhinderung der weiteren Verschmutzung sichergestellt wird.“
  * § 30 Abs 1 Schlussteil Satz 3: „Oberflächengewässer sind so reinzuhalten, dass Tagwässer zum Gemeingebrauch sowie zu gewerblichen Zwecken benutzt und Fischwässer erhalten werden können.“
  * § 30 Abs 2 Satz 1: „Abs. 1 soll beitragen“
  * § 30 Abs 2 Z 1: „zu einer Minderung der Auswirkungen von Dürren und Überschwemmungen, insbesondere der Freihaltung von Überflutungsräumen;“
  * § 30 Abs 2 Z 2: „zu einer ausreichenden Versorgung (§ 13) mit Oberflächen- und Grundwasser guter Qualität, wie es für eine nachhaltige, ausgewogene und gerechte Wassernutzung erforderlich ist;“
  * § 30 Abs 2 Z 3: „zu einer wesentlichen Reduzierung der Grundwasserverschmutzung;“
  * § 30 Abs 2 Z 4: „zum Schutz der Hoheitsgewässer und Meeresgewässer im Rahmen internationaler Übereinkommen.“
  * § 30 Abs 3 Satz 1: „1. Unter Reinhaltung der Gewässer wird in diesem Bundesgesetz die Erhaltung der natürlichen Beschaffenheit des Wassers in physikalischer, chemischer und biologischer Hinsicht (Wassergüte), unter Verunreinigung jede Beeinträchtigung dieser Beschaffenheit und jede Minderung des Selbstreinigungsvermögens verstanden.“
  * § 30 Abs 3 Z 2: „Unter Schutz der Gewässer wird in diesem Bundesgesetz die Erhaltung der natürlichen Beschaffenheit von Oberflächengewässern einschließlich ihrer hydro-morphologischen Eigenschaften und der für den ökologischen Zustand maßgeblichen Uferbereiche sowie der Schutz des Grundwassers verstanden.“
  * § 30 Abs 3 Z 3: „Verschmutzung ist die durch menschliche Tätigkeiten direkt oder indirekt bewirkte Freisetzung von Stoffen oder Wärme in Wasser die der menschlichen Gesundheit oder der Qualität der aquatischen Ökosysteme oder der direkt von ihnen abhängigen Landökosysteme schaden können oder eine Beeinträchtigung oder Störung des Erholungswertes und anderer legitimer Nutzungen der Umwelt mit sich bringen“
* **§ 30a WRG:**
  * § 30a Abs 1 Satz 1: „Oberflächengewässer einschließlich erheblich veränderter und künstlicher Gewässer (§ 30b) sind derart zu schützen, zu verbessern und zu sanieren, dass – unbeschadet § 104a – eine Verschlechterung des jeweiligen Zustandes verhindert und – unbeschadet der §§ 30e und 30f – bis spätestens 22. Dezember 2015 der Zielzustand erreicht wird.“
  * § 30a Abs 1 Satz 2: „Der Zielzustand in einem Oberflächengewässer ist dann erreicht, wenn sich der Oberflächenwasserkörper zumindest in einem guten ökologischen und einem guten chemischen Zustand befindet.“
  * § 30a Abs 1 Satz 3: „Der Zielzustand in einem erheblich veränderten oder künstlichen Gewässer ist dann erreicht, wenn sich der Oberflächenwasserkörper zumindest in einem guten ökologischen Potential und einem guten chemischen Zustand befindet.“
  * § 30a Abs 2 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat mit Verordnung die gemäß Abs. 1 zu erreichenden Zielzustände sowie die im Hinblick auf das Verschlechterungsverbot maßgeblichen Zustände für Oberflächengewässer (Abs. 3) mittels charakteristischer Eigenschaften sowie Grenz- oder Richtwerten näher zu bezeichnen.“
  * § 30a Abs 2 Satz 2: „Er hat dabei insbesondere“
  * § 30a Abs 2 Z 1: „den guten ökologischen Zustand, das gute ökologische Potential sowie die jeweiligen Referenzzustände auf der Grundlage des Anhangs C sowie der Ergebnisse des Interkalibrationsverfahrens festzulegen;“
  * § 30a Abs 2 Z 2: „den guten chemischen Zustand sowie die chemischen Komponenten des guten ökologischen Zustandes für synthetische und nicht-synthetische Schadstoffe in Form von Umweltqualitätsnormen auf der Grundlage des Anhangs E festzulegen;“
  * § 30a Abs 2 Z 3: „im Hinblick auf die Abweichungsanalyse (§ 55d) die Kriterien, insbesondere für die Ermittlung und Beurteilung der Messergebnisse für das Entsprechungsregime sowie für eine stufenweise Ausweisung, unter anderem unter Berücksichtigung der natürlichen Bedingungen von Oberflächenwasserkörpern vorzugeben.“
  * § 30a Abs 2 Schlussteil Satz 1: „Dabei ist eine Differenzierung insbesondere nach Gewässertypen oder nach der Charakteristik der Einzugsgebiete im gebotenen Ausmaß zu treffen.“
  * § 30a Abs 2 Schlussteil Satz 2: „Bei der Festlegung der Umweltziele sind einheitliche Vorgaben für die Probenahme, die statistische Datenauswertung, Auswertungsmethoden und für Mindestanforderungen an die analytisch-chemischen Analyseverfahren zu treffen.“
  * § 30a Abs 3 Satz 1: „1. Oberflächengewässer sind alle an der Erdoberfläche stehenden und fließenden Gewässer.“
  * § 30a Abs 3 Z 2: „Ein Oberflächenwasserkörper ist ein einheitlicher und bedeutender Abschnitt eines Oberflächengewässers.“
  * § 30a Abs 3 Z 3: „Der Zustand des Oberflächengewässers ist die allgemeine Bezeichnung für den Zustand eines Oberflächenwasserkörpers auf der Grundlage des jeweils schlechteren Wertes für den ökologischen und den chemischen Zustand.“
  * § 30a Abs 3 Z 4: „Der ökologische Zustand ist die Qualität von Struktur und Funktionsfähigkeit aquatischer, in Verbindung mit Oberflächengewässern stehender Ökosysteme (Gewässer, samt der für den ökologischen Zustand maßgeblichen Uferbereiche) gemäß einer auf Anhang C basierenden Verordnung (Abs. 2 Z 1).“
  * § 30a Abs 3 Z 5: „Das ökologische Potential ist der ökologische Zustand eines erheblich veränderten oder künstlichen Oberflächenwasserkörpers, der den Kriterien einer auf Anhang C basierenden Verordnung entspricht.“
  * § 30a Abs 3 Z 6: „Schadstoff ist jeder Stoff, der zu einer Verschmutzung der Gewässer führen kann, insbesondere Stoffe des Anhangs E Abschnitt I.“
  * § 30a Abs 3 Z 7: „Gefährliche Stoffe sind Stoffe oder Gruppen von Stoffen, die toxisch, persistent und bioakkumulierbar sind und sonstige Stoffe und Gruppen von Stoffen, die in ähnlichem Maße Anlass zu Besorgnis geben.“
  * § 30a Abs 3 Z 8: „Prioritäre Stoffe sind Stoffe des Anhangs E Abschnitt II.“
  * § 30a Abs 3 Z 9: „Prioritäre gefährliche Stoffe sind Stoffe des Anhangs E Abschnitt III.“
* **§ 30c WRG:**
  * § 30c Abs 1 Satz 1: „Grundwasser ist derart zu schützen, zu verbessern und zu sanieren, dass – unbeschadet § 104a – eine Verschlechterung des jeweiligen Zustandes verhindert und – unbeschadet der §§ 30e und 30f – bis spätestens 22. Dezember 2015 der gute Zustand erreicht wird.“
  * § 30c Abs 1 Satz 2: „Der gute Zustand im Grundwasser ist dann erreicht, wenn sich der Grundwasserkörper zumindest in einem guten mengenmäßigen und einem guten chemischen Zustand befindet.“
  * § 30c Abs 2 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat mit Verordnung den gemäß Abs. 1 zu erreichenden Zustand sowie die im Hinblick auf das Verschlechterungsverbot maßgeblichen Kriterien zu bezeichnen.“
  * § 30c Abs 2 Satz 2: „Er hat insbesondere“
  * § 30c Abs 2 Z 1 Satz 1: „für Stoffe, durch die Grundwasser für Zwecke der Wasserversorgung (§ 30 Abs. 1) untauglich zu werden droht oder die das Grundwasser so nachhaltig beeinflussen können, dass die Wiederherstellung geordneter Grundwasserverhältnisse nur mit erheblichem Aufwand oder nur über einen längeren Zeitraum möglich ist, Schwellenwerte festzusetzen und dabei zu berücksichtigen, dass“
  * § 30c Abs 2 Z 1 lit a: „die Umweltziele für in Verbindung stehende Oberflächengewässer erreicht werden, insbesondere die ökologische oder chemische Qualität derartiger Gewässer nicht signifikant verringert wird,“
  * § 30c Abs 2 Z 1 lit b: „die Landökosysteme, die unmittelbar von dem Grundwasserkörper abhängen, nicht signifikant geschädigt werden und“
  * § 30c Abs 2 Z 1 lit c: „keine Anzeichen für das Zuströmen von Salzwässern oder andere Intrusionen gegeben sind;“
  * § 30c Abs 2 Z 2: „Kriterien für die Ermittlung und Beurteilung der Messergebnisse sowie gegebenenfalls Kriterien für eine stufenweise Ausweisung unter Berücksichtigung der natürlichen Bedingungen von Grundwasserkörpern und Teilen von Grundwasserkörpern als Beobachtungs- und voraussichtliche Maßnahmengebiete vorzugeben;“
  * § 30c Abs 2 Z 3: „Kriterien für die Ermittlung signifikanter und anhaltender steigender Trends sowie für die Festlegung der Ausgangspunkte für die Trendumkehr festzusetzen;“
  * § 30c Abs 2 Z 4 Satz 1: „Kriterien für die Bestimmung des guten mengenmäßigen Zustandes eines Grundwasserkörpers derart festzulegen, dass die mittleren jährlichen Entnahmen langfristig das vorhandene nutzbare Grundwasserdargebot (die verfügbare Grundwasserressource) nicht überschreiten.“
  * § 30c Abs 2 Z 4 Satz 2: „Dabei ist zu beachten, dass der Grundwasserspiegel keinen anthropogenen Veränderungen unterliegt, die zu einem Verfehlen der ökologischen Umweltziele für in Verbindung stehende Oberflächengewässer oder zu einer signifikanten Verringerung der Qualität dieser Oberflächengewässer oder zu einer signifikanten Schädigung von Landökosystemen, die unmittelbar von dem Grundwasserkörper abhängen, oder zum Zuströmen von Salzwässern oder zu anderen Intrusionen führen würden.“
  * § 30c Abs 2 Z 5: „Regelungen über die im Zusammenhang mit den Z 1 bis Z 4 bei der Überwachung zu beachtenden Verfahren und Methoden, über Referenzanalyseverfahren sowie über sonstige für die Aussagekraft von Überwachungsergebnissen maßgebliche Gesichtspunkte zu treffen.“
  * § 30c Abs 3 Satz 1: „1. Grundwasserkörper ist ein abgegrenztes Grundwasservolumen innerhalb eines oder mehrerer Grundwasserleiter.“
  * § 30c Abs 3 Z 2: „Grundwasserleiter sind unter der Erdoberfläche liegende Boden- oder Gesteinskörper oder andere geologische Formationen mit hinreichender Porosität und Permeabilität, sodass entweder ein nennenswerter Grundwasserstrom oder die Entnahme erheblicher Grundwassermengen möglich ist.“
* **§ 30d WRG:**
  * § 30d Abs 1 Satz 1: „In den nachstehenden Schutzgebieten sind allfällige für diese festgelegte Umweltziele, vorbehaltlich der und entsprechend den dort festgelegten Bestimmungen – unbeschadet der §§ 30e, 30f und 104a – bis 22. Dezember 2015 zu erreichen:“
  * § 30d Abs 1 Z 1: „In Gebieten mit Wasserentnahmen gemäß § 59b Abs. 1 Z 1 sowie“
  * § 30d Abs 1 Z 2: „in nährstoffsensiblen Gebieten, sofern solche gemäß § 55p in Umsetzung der Richtlinie (EWG) Nr. 91/271 über die Behandlung von kommunalem Abwasser, ABl. Nr. L 135 vom 30. Mai 1991, S 40 und der Richtlinie (EWG) Nr. 91/676 über den Schutz der Gewässer vor Verunreinigung durch Nitrat aus landwirtschaftlichen Quellen, ABl. Nr. L 375 vom 31. Dezember 1991, S 1 ausgewiesen wurden;“
  * § 30d Abs 1 Z 3: „in Gebieten, die zum Schutz wirtschaftlich bedeutsamer aquatischer Arten ausgewiesen wurden;“
  * § 30d Abs 1 Z 4: „in Gebieten, die gemäß § 2 Abs. 7 Bäderhygienegesetz, BGBl. Nr. 254/1976 idF BGBl. I Nr. 98/2001 als Badegewässer ausgewiesen wurden sowie“
  * § 30d Abs 1 Z 5: „in Gebieten, die auf Grund von landesgesetzlichen Bestimmungen in Umsetzung der Richtlinie (EWG) Nr. 92/43 zur Erhaltung der natürlichen Lebensräume sowie der wildlebenden Tiere und Pflanzen, ABl. Nr. L 206 vom 22. Juli 1992, S 7 und der Richtlinie (EWG) 79/409 über die Erhaltung der wildlebenden Vogelarten, ABl. Nr. L 103 vom 25. April 1979, S 1 ausgewiesen wurden, sofern die Erhaltung oder Verbesserung des Wasserzustandes ein wichtiger Faktor für diesen Schutz ist.“
  * § 30d Abs 2: „Sofern auf einen bestimmten Oberflächenwasserkörper oder Grundwasserkörper mehr als eines der gemäß den §§ 30a, c und d festgelegten Umweltziele anzuwenden ist, bleibt das weitreichendere Umweltziel unberührt und gilt weiterhin.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: Justiz `WRG §30` (9 Treffer, alle gelesen), `WRG §30a`, `§30c`, `§30d` (je 0); VwGH `WRG 1959 §30a` (die ersten zehn gelesen), VfGH nicht abgefragt.

* **§ 30a Abs 3 Z 3, VwGH Ro 2020/07/0004** (6. 5. 2024, `ECLI:AT:VWGH:2024:RO2020070004.J09`): »Zu beachten ist jedoch, dass die Bezugsgröße für den Rechtsbegriff des "Zustandes eines Oberflächengewässers" der gesamte Oberflächenwasserkörper ist.« Der Zustand wird also für den ganzen Wasserkörper bestimmt, nicht für die Stelle eines Vorhabens; die Eingaben des Modells meinen den Wasserkörper.
* **§ 30a Abs 1, VwGH Ro 2020/07/0004** (6. 5. 2024, `ECLI:AT:VWGH:2024:RO2020070004.J05`): »Voraussetzung für die Maßgeblichkeit des Verbesserungsgebotes ist, dass sich der betroffene Oberflächenwasserkörper nicht im Zielzustand befindet.« Zum Verbesserungsgebot bei Vorhaben; die Frage, ob ein Vorhaben die Zielerreichung gefährdet, ist nicht gerechnet.
* **§ 30a Abs 1, VwGH Ro 2020/07/0004** (`ECLI:AT:VWGH:2024:RO2020070004.J03`): »Demnach sind die Mitgliedstaaten vorbehaltlich der Gewährung einer Ausnahme (Art. 4 Abs. 7 Wasserrahmen-RL) verpflichtet, die Genehmigung für ein konkretes Vorhaben zu versagen, wenn es eine Verschlechterung des Zustands eines Oberflächenwasserkörpers verursachen kann« Der VwGH stützt sich auf EuGH 1. 7. 2015, C-461/13 (nur durch diesen Rechtssatz gelesen, nicht geladen). Das Modell rechnet keine Bewilligung nach § 104a.
* **§ 30a Abs 2 und 3 Z 2, VwGH Ro 2020/07/0004** (`ECLI:AT:VWGH:2024:RO2020070004.J02`): »Die Zustandsklasse des gesamten Oberflächenwasserkörpers entspricht vereinfacht dargestellt im Wesentlichen der schlechtesten der Einstufungen dieser einzelnen Qualitätskomponenten« Zu den Klassen der Verordnung; das Modell kennt nur ‚mindestens gut‘ oder nicht.
* **§ 30a Abs 3 Z 2, VwGH Ra 2023/07/0019** (23. 4. 2024, `ECLI:AT:VWGH:2024:RA2023070019.L01`): »Der Begriff des Wasserkörpers nach § 30a Abs. 3 Z. 2 WRG 1959 ist ein administrativer Hilfsbegriff für die Gewässerbewirtschaftung« Begriff, nicht gerechnet.
* **§ 30, OGH RS0108330** (`ECLI:AT:OGH0002:1997:RS0108330`): »Schutzzweck der Vorschriften der §§ 30 ff WRG ist die Reinhaltung und der Schutz der Gewässer einschließlich des Grundwassers.« Zum Schutzzweck.
* **§ 30, OGH RS0082475** (`ECLI:AT:OGH0002:1993:RS0082475`): »Dem Schutzprinzip des § 30 WRG ist demnach ausdrücklich auch das Grundwasser unterstellt.« Zum Schutzzweck.
* **§ 30 Abs 1, OGH RS0082483** (`ECLI:AT:OGH0002:1983:RS0082483`): »Während die Gesundheit von Mensch und Tier schlechthin nicht gefährdet werden darf, werden durch § 30 Abs 1 WRG Pflanzen nur insoweit geschützt, als "fühlbare" Schädigungen vermieden werden müssen.« Zu einer alten Fassung (1983); zur Auslegung der Z 1 und 2, nicht gerechnet.
* **§ 30, OGH RS0082473** (`ECLI:AT:OGH0002:1984:RS0082473`): »Die Vorschrift des § 30 WRG definiert nicht nur die zu schützende und zu erhaltende Wassergüte, sondern umschreibt auch den Schutzbereich der §§ 31 bis 34 WRG« Zum Verhältnis zu den folgenden Paragrafen (alte Fassung).
* **§ 30, OGH RS0027625** (`ECLI:AT:OGH0002:1984:RS0027625`): »die Bestimmungen der §§ 30 ff WRG sind ein Schutzgesetz im Sinne des § 1311 ABGB.« Schadenersatzrecht, hier nicht gerechnet; ebenso zur Haftung RS0027568 (siehe `WRG.Verunreinigung31`).
* Ohne Beitrag zu diesen Paragrafen: RS0046111 (Rechtsweg neben § 138 WRG), RS0115966 (Haftung ohne eingetretene Verunreinigung, siehe `WRG.Verunreinigung31`), RS0082480 (Düngung und Immissionsschutz, siehe `WRG.Einwirkungen32`).

## Annahmen

* Der Zustand hat in diesem Modell nur zwei Stufen, ‚mindestens gut‘ und ‚schlechter‘; die fachlichen Klassen der Verordnungen sind nicht gelesen. Der Zustand des Oberflächengewässers ist mindestens gut, wenn beide Werte es sind, weil er auf dem jeweils schlechteren beruht (§ 30a Abs 3 Z 3).
* Ob ein Wert gut ist, ist Eingabe (`Wertung`); die Werte stammen aus den Verordnungen nach § 30a Abs 2 und § 30c Abs 2.
* „zumindest in einem guten ökologischen Potential“ gilt für erheblich veränderte und künstliche Gewässer; für sie ist der Wert des ökologischen Zustands kein Ersatz (§ 30a Abs 1 Satz 3).

## Befunde

* **Zwei Maßstäbe (`wrg_natuerlich_braucht_oekologischen_zustand`, `wrg_veraendert_braucht_potential`):** Für ein natürliches Gewässer zählt der ökologische Zustand, für ein erheblich verändertes oder künstliches das ökologische Potential; der chemische Zustand zählt in beiden Fällen.
* **Der schlechtere Wert entscheidet (`wrg_ein_schlechter_wert_genuegt`):** Ist einer der beiden Werte schlechter als gut, ist der Zielzustand nicht erreicht.

## Nicht modelliert

* § 30 Abs 1 und 2 sind Ziele, keine Regeln mit Rechtsfolge.
* @nicht-modelliert p30/abs1/satz1: Programmsatz mit dem Vorbehalt des öffentlichen Interesses, ohne eigene Rechtsfolge
* @nicht-modelliert p30/abs1/z1: Ziel, fachliche Wertung
* @nicht-modelliert p30/abs1/z2: Ziel, fachliche Wertung
* @nicht-modelliert p30/abs1/z3: Ziel, gerechnet wird das Verschlechterungsverbot nur mit den §§ 30a, 30c und 30f
* @nicht-modelliert p30/abs1/z4: Ziel ohne prüfbare Voraussetzung
* @nicht-modelliert p30/abs1/z5: Ziel ohne prüfbare Voraussetzung
* @nicht-modelliert p30/abs1/s1/satz1: Zielvorgabe für Grundwasser und Quellen
* @nicht-modelliert p30/abs1/s1/satz2: Zielvorgabe für das Grundwasser
* @nicht-modelliert p30/abs1/s1/satz3: Zielvorgabe für Oberflächengewässer
* @nicht-modelliert p30/abs2/satz1: Einleitung zur Aufzählung der Beiträge
* @nicht-modelliert p30/abs2/z1: Beitrag, ohne Rechtsfolge
* @nicht-modelliert p30/abs2/z2: Beitrag, ohne Rechtsfolge
* @nicht-modelliert p30/abs2/z3: Beitrag, ohne Rechtsfolge
* @nicht-modelliert p30/abs2/z4: Beitrag, ohne Rechtsfolge
* @nicht-modelliert p30/abs3/satz1: Begriff der Reinhaltung; die Verunreinigung desselben Satzes steht in `istVerunreinigung`
* @nicht-modelliert p30/abs3/z2: Begriffsbestimmung Schutz der Gewässer
* @nicht-modelliert p30a/abs1/satz1: Ziel und Verschlechterungsverbot; die Frist rechnet `WRG.Zielausnahmen30b.zielfrist`
* @nicht-modelliert p30a/abs2/satz1: Verordnungsauftrag
* @nicht-modelliert p30a/abs2/satz2: Einleitung zum Verordnungsauftrag
* @nicht-modelliert p30a/abs2/z1: Verordnungsauftrag
* @nicht-modelliert p30a/abs2/z2: Verordnungsauftrag
* @nicht-modelliert p30a/abs2/z3: Verordnungsauftrag
* @nicht-modelliert p30a/abs2/s1/satz1: Verordnungsauftrag
* @nicht-modelliert p30a/abs2/s1/satz2: Verordnungsauftrag
* @nicht-modelliert p30a/abs3/satz1: Begriffsbestimmung Oberflächengewässer
* @nicht-modelliert p30a/abs3/z2: Begriffsbestimmung Oberflächenwasserkörper
* @nicht-modelliert p30a/abs3/z4: Begriffsbestimmung ökologischer Zustand, fachlich
* @nicht-modelliert p30a/abs3/z5: Begriffsbestimmung ökologisches Potential, fachlich
* @nicht-modelliert p30a/abs3/z6: Begriffsbestimmung Schadstoff
* @nicht-modelliert p30a/abs3/z7: Begriffsbestimmung gefährliche Stoffe
* @nicht-modelliert p30a/abs3/z8: Verweis auf Anhang E
* @nicht-modelliert p30a/abs3/z9: Verweis auf Anhang E
* @nicht-modelliert p30c/abs1/satz1: Ziel und Verschlechterungsverbot; die Frist rechnet `WRG.Zielausnahmen30b.zielfrist`
* @nicht-modelliert p30c/abs2/satz1: Verordnungsauftrag
* @nicht-modelliert p30c/abs2/satz2: Einleitung zum Verordnungsauftrag
* @nicht-modelliert p30c/abs2/z1/satz1: Verordnungsauftrag zu Schwellenwerten
* @nicht-modelliert p30c/abs2/z1/lita: Vorgabe für die Schwellenwerte der Verordnung
* @nicht-modelliert p30c/abs2/z1/litb: Vorgabe für die Schwellenwerte der Verordnung
* @nicht-modelliert p30c/abs2/z1/litc: Vorgabe für die Schwellenwerte der Verordnung
* @nicht-modelliert p30c/abs2/z2: Verordnungsauftrag
* @nicht-modelliert p30c/abs2/z3: Verordnungsauftrag
* @nicht-modelliert p30c/abs2/z4/satz1: Vorgabe für die Kriterien der Verordnung zum mengenmäßigen Zustand
* @nicht-modelliert p30c/abs2/z4/satz2: Vorgabe für die Kriterien der Verordnung
* @nicht-modelliert p30c/abs2/z5: Verordnungsauftrag zur Überwachung
* @nicht-modelliert p30c/abs3/satz1: Begriffsbestimmung Grundwasserkörper
* @nicht-modelliert p30c/abs3/z2: Begriffsbestimmung Grundwasserleiter
* @nicht-modelliert p30d/abs2: welches Umweltziel weiter reicht, ist fachliche Wertung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 30a, 30c, 30d WRG: Zielzustand von Oberflächengewässern und Grundwasser, Schutzgebiete, VwGH Ro 2020/07/0004 | `wrg_ein_schlechter_wert_genuegt`, `wrg_natuerlich_braucht_oekologischen_zustand`, `wrg_veraendert_braucht_potential`

namespace AustrianLawLean.WRG.Gewaesserziele30

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab diesem Tag gelten die gelesenen Fassungen der §§ 30a, 30c und 30d. -/
def stand : Datum := ⟨2011, 3, 31⟩

/-- § 30 Abs 3 Z 1 WRG: Verunreinigung ist „jede Beeinträchtigung“ der natürlichen Beschaffenheit „und jede Minderung des Selbstreinigungsvermögens“; eines von beidem genügt. -/
def istVerunreinigung (beschaffenheitBeeintraechtigt selbstreinigungGemindert : Wertung) : Wertung :=
  beschaffenheitBeeintraechtigt.oder selbstreinigungGemindert

/-- § 30 Abs 3 Z 3 WRG: Verschmutzung ist eine durch menschliche Tätigkeit bewirkte Freisetzung von Stoffen oder Wärme, die schaden kann oder eine Nutzung der Umwelt beeinträchtigt.
    @key p30/abs3/z3 -/
def istVerschmutzung (durchMenschen stoffeOderWaermeFreigesetzt : Bool) (kannSchaden beeintraechtigtNutzung : Wertung) : Wertung :=
  if durchMenschen && stoffeOderWaermeFreigesetzt then kannSchaden.oder beeintraechtigtNutzung else .nein

/-- Die Art des Oberflächengewässers. -/
inductive Gewaessertyp where
  | natuerlich
  /-- Erheblich verändert (eingestuft nach § 30b). -/
  | erheblichVeraendert
  | kuenstlich
  deriving DecidableEq, Repr

/-- § 30a Abs 1 und 3 Z 3 WRG: Zielzustand erreicht? Natürlich: ökologischer Zustand und chemischer Zustand mindestens gut; erheblich verändert oder künstlich: ökologisches Potential
    und chemischer Zustand mindestens gut. `none` vor dem Stand der Fassung.
    @key p30a/abs1/satz2
    @key p30a/abs1/satz3
    @key p30a/abs3/z3 -/
def zielzustandErreicht (tag : Datum) (typ : Gewaessertyp) (oekologischerZustandGut oekologischesPotentialGut chemischerZustandGut : Wertung) : Option Wertung :=
  if Datum.lt tag stand then none
  else
    let oeko := match typ with
      | .natuerlich => oekologischerZustandGut
      | .erheblichVeraendert => oekologischesPotentialGut
      | .kuenstlich => oekologischesPotentialGut
    some (oeko.und chemischerZustandGut)

/-- § 30c Abs 1 WRG: Guter Zustand im Grundwasser ist erreicht, wenn mengenmäßiger und chemischer Zustand mindestens gut sind.
    @key p30c/abs1/satz2 -/
def grundwasserZielErreicht (tag : Datum) (mengenmaessigGut chemischGut : Wertung) : Option Wertung :=
  if Datum.lt tag stand then none else some (mengenmaessigGut.und chemischGut)

/-- Die Schutzgebiete des § 30d Abs 1. -/
inductive Schutzgebiet where
  /-- Gebiete mit Wasserentnahmen nach § 59b Abs 1 Z 1 (Z 1). -/
  | wasserentnahme
  /-- Ausgewiesene nährstoffsensible Gebiete (Z 2). -/
  | naehrstoffsensibel
  /-- Zum Schutz wirtschaftlich bedeutsamer aquatischer Arten ausgewiesen (Z 3). -/
  | aquatischeArten
  /-- Ausgewiesene Badegewässer (Z 4). -/
  | badegewaesser
  /-- Natur- und Vogelschutzgebiet nach Landesrecht (Z 5); `wasserzustandWichtig`: ist die Erhaltung oder Verbesserung des Wasserzustandes ein wichtiger Faktor für den Schutz? -/
  | naturschutzgebiet (wasserzustandWichtig : Wertung)

/-- § 30d Abs 1 WRG: Fällt das Gebiet unter die Schutzgebiete, deren Umweltziele zu erreichen sind? Das Natur- und Vogelschutzgebiet nur, wenn der Wasserzustand ein wichtiger Faktor ist.
    @key p30d/abs1/satz1
    @key p30d/abs1/z1
    @key p30d/abs1/z2
    @key p30d/abs1/z3
    @key p30d/abs1/z4
    @key p30d/abs1/z5 -/
def zaehltNach30d (tag : Datum) (g : Schutzgebiet) : Option Wertung :=
  if Datum.lt tag stand then none
  else some (match g with
    | .wasserentnahme => .ja
    | .naehrstoffsensibel => .ja
    | .aquatischeArten => .ja
    | .badegewaesser => .ja
    | .naturschutzgebiet w => w)

/-- § 30a Abs 1: Ist der chemische oder der (maßgebende) ökologische Wert schlechter als gut, ist der Zielzustand nicht erreicht, was auch der andere Wert sagt. -/
theorem wrg_ein_schlechter_wert_genuegt (w : Wertung) :
    zielzustandErreicht stand .natuerlich .nein .ja w = some .nein ∧ zielzustandErreicht stand .natuerlich .ja w .nein = some .nein ∧
    zielzustandErreicht stand .kuenstlich w .nein .ja = some .nein := by cases w <;> decide

/-- Beim natürlichen Gewässer hilft ein gutes Potential nichts: maßgeblich ist der ökologische Zustand. -/
theorem wrg_natuerlich_braucht_oekologischen_zustand :
    zielzustandErreicht stand .natuerlich .nein .ja .ja = some .nein ∧ zielzustandErreicht stand .natuerlich .ja .nein .ja = some .ja ∧
    zielzustandErreicht stand .natuerlich .offen .ja .ja = some .offen := by decide

/-- Beim erheblich veränderten oder künstlichen Gewässer zählt das Potential. -/
theorem wrg_veraendert_braucht_potential :
    zielzustandErreicht stand .erheblichVeraendert .nein .ja .ja = some .ja ∧ zielzustandErreicht stand .kuenstlich .ja .nein .ja = some .nein ∧
    zielzustandErreicht ⟨2011, 3, 30⟩ .kuenstlich .ja .ja .ja = none := by decide

/-- Grundwasser braucht beide Werte; vor dem Stand gibt es keine Antwort. -/
theorem wrg_grundwasser_beide_werte :
    grundwasserZielErreicht stand .ja .ja = some .ja ∧ grundwasserZielErreicht stand .ja .nein = some .nein ∧
    grundwasserZielErreicht stand .nein .ja = some .nein ∧ grundwasserZielErreicht stand .offen .ja = some .offen ∧
    grundwasserZielErreicht ⟨2011, 3, 30⟩ .ja .ja = none := by decide

/-- § 30 Abs 3: Verunreinigung schon bei einem der beiden Merkmale; Verschmutzung braucht menschliche Tätigkeit und Freisetzung, dann genügt Schaden oder Beeinträchtigung. -/
theorem wrg_verunreinigung_und_verschmutzung :
    istVerunreinigung .nein .ja = .ja ∧ istVerunreinigung .nein .nein = .nein ∧ istVerschmutzung false true .ja .ja = .nein ∧
    istVerschmutzung true false .ja .ja = .nein ∧ istVerschmutzung true true .nein .ja = .ja ∧ istVerschmutzung true true .nein .nein = .nein := by decide

/-- § 30d Abs 1 Z 5: Ein Naturschutzgebiet zählt nur, wenn der Wasserzustand ein wichtiger Faktor ist; die übrigen Gebiete zählen ohne Zusatz. -/
theorem wrg_naturschutzgebiet_nur_wenn_wasser_wichtig :
    zaehltNach30d stand (.naturschutzgebiet .nein) = some .nein ∧ zaehltNach30d stand (.naturschutzgebiet .offen) = some .offen ∧
    zaehltNach30d stand .badegewaesser = some .ja ∧ zaehltNach30d stand .wasserentnahme = some .ja ∧ zaehltNach30d stand .naehrstoffsensibel = some .ja ∧ zaehltNach30d stand .aquatischeArten = some .ja ∧
    zaehltNach30d ⟨2011, 3, 30⟩ .badegewaesser = none := by decide

/-- Die Fassung gilt ab dem 31. März 2011, am Tag davor gibt es keine Antwort. -/
theorem wrg_ziel_fassungstag :
    zielzustandErreicht ⟨2011, 3, 31⟩ .natuerlich .ja .ja .ja ≠ none ∧ zielzustandErreicht ⟨2011, 3, 30⟩ .natuerlich .ja .ja .ja = none := by decide

end AustrianLawLean.WRG.Gewaesserziele30
