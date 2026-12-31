import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Fristberechnung125

/-!
# Behörden, Rechtsmittel, Kosten und Akteneinsicht (§§ 35 bis 43, 50 MSchG)

Wer im Patentamt entscheidet, welches Rechtsmittel es in welcher Frist gibt, wer die Kosten trägt und wer in die Akten sehen darf.

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 35 (`NOR40252859`), § 36 (`NOR40252860`), § 37 (`NOR40152727`), § 38 (`NOR40152728`), § 39 (`NOR40252861`), § 40 (`NOR40152749`), § 41 (`NOR40152730`), § 42 (`NOR40152731`), § 43 (`NOR40152750`), § 50 (`NOR40203786`). Dazu aus dem Patentgesetz 1970 (PatG, Gesetzesnummer `10002181`): § 139 (`NOR40152634`), § 140 (`NOR40152635`), § 141 (`NOR40152636`), § 142 (`NOR40152637`), § 143 (`NOR40152638`), § 122 (`NOR40059486`); aus der Zivilprozessordnung (ZPO, Gesetzesnummer `10001699`): § 126 (`NOR40138482`), § 222 (`NOR40124564`), § 521 (`NOR40105052`); aus dem Außerstreitgesetz (AußStrG, Gesetzesnummer `20003047`): § 23 (`NOR40124990`).

Zitate:
* **§ 35 MSchG:**
  * § 35 Abs 1 Satz 1: „Im Patentamt ist zur Beschlussfassung und zu den sonstigen Erledigungen in allen Angelegenheiten des Markenschutzes sowie des Schutzes der geografischen Angaben und Ursprungsbezeichnungen nach dem VII.“
  * § 35 Abs 1 Satz 2: „Abschnitt, soweit sie nicht dem Präsidenten oder der Nichtigkeitsabteilung vorbehalten sind, das nach der Geschäftsverteilung zuständige Mitglied der mit diesen Angelegenheiten betrauten Rechtsabteilung berufen.“
  * § 35 Abs 2: „Die §§ 58 bis 61 des Patentgesetzes 1970, BGBl. Nr. 259, sind sinngemäß anzuwenden.“
  * § 35 Abs 3 Satz 1: „Durch Verordnung der Präsidentin oder des Präsidenten können Bedienstete, die nicht Mitglieder des Patentamtes sind, zur Besorgung von der Art nach bestimmt zu bezeichnenden Angelegenheiten betreffend Anmeldungen und registrierte Marken ermächtigt werden, sofern dies wegen der Einfachheit der Erledigungen zweckmäßig ist und die Ausbildung der ermächtigten Bediensteten Gewähr für ordnungsgemäße Erledigungen bietet.“
  * § 35 Abs 3 Satz 2: „Zur Fassung von Beschlüssen über die Schutzfähigkeit von Marken und die Zulässigkeit von Waren- und Dienstleistungsverzeichnissen können diese Bediensteten nicht ermächtigt werden.“
  * § 35 Abs 3 Satz 3: „Sie sind an die Weisungen des nach der Geschäftsverteilung zuständigen Mitgliedes gebunden.“
  * § 35 Abs 3 Satz 4: „Dieses kann Erledigungen jederzeit sich vorbehalten oder an sich ziehen.“
  * § 35 Abs 4: „Die Beschlüsse der nach Abs. 3 ermächtigten Bediensteten können wie die des zuständigen Mitgliedes angefochten werden.“
  * § 35 Abs 5: „Im Übrigen sind, soweit im Folgenden nichts anderes bestimmt ist, auf das Verfahren die §§ 52 bis 56, 57b, § 62 Abs. 8, §§ 64, 66 bis 69, 79, 82 bis 86, 112 bis 115, 116 bis 126, 127 Abs. 1, 2, 4 und 5, § 128 erster Satz, §§ 128a bis 133 Abs. 2, §§ 134, 135, 137 und 165 des Patentgesetzes 1970 sinngemäß anzuwenden.“
  * § 35 Abs 6 Satz 1: „Die im § 17 Abs. 5, im § 28 Abs. 5 und im § 29 Abs. 2 vorgesehenen Veröffentlichungen erfolgen im Österreichischen Markenanzeiger.“
  * § 35 Abs 6 Satz 2: „Die Bewilligung der Wiedereinsetzung ist im Österreichischen Markenanzeiger zu verlautbaren, wenn dadurch das Markenrecht wiederhergestellt wird.“
* **§ 36 MSchG:**
  * § 36 Abs 1: „Mitglieder des Patentamtes sind unter den Voraussetzungen des § 76 Abs. 1 des Patentgesetzes 1970 von der Mitwirkung ausgeschlossen.“
  * § 36 Abs 2 Satz 1: „Mitglieder des Patentamtes sind von der Mitwirkung in der Nichtigkeitsabteilung ausgeschlossen“
  * § 36 Abs 2 Z 1: „im Verfahren über Anträge auf Löschung einer Marke gemäß § 30 oder auf nachträgliche Feststellung der Ungültigkeit einer Marke gemäß § 69a in Verbindung mit § 30, an deren Prüfung auf Ähnlichkeit oder an deren Prüfung in einem Widerspruchsverfahren, sofern es sich um dieselben betroffenen Marken handelt (§§ 29a bis 29c), sie mitgewirkt haben;“
  * § 36 Abs 2 Z 2: „im Verfahren über Anträge auf Löschung einer Marke gemäß § 33 oder auf nachträgliche Feststellung der Ungültigkeit einer Marke gemäß § 69a in Verbindung mit § 33, bei der sie an der Beschlussfassung über die Zulässigkeit der Registrierung mitgewirkt haben.“
  * § 36 Abs 3: „Die Bestimmungen des § 76 Abs. 2 und 3 des Patentgesetzes 1970 gelten sinngemäß.“
* **§ 37 MSchG:**
  * § 37 Abs 1: „Die Beschlüsse der Rechtsabteilung können durch Rekurs an das Oberlandesgericht Wien angefochten werden.“
  * § 37 Abs 2: „Gegen die einen Beschluss der Rechtsabteilung vorbereitenden Verfügungen des Referenten und Zwischenentscheidungen – Unterbrechungsbeschlüsse im Widerspruchsverfahren ausgenommen – ist kein Rechtsmittel zulässig.“
  * § 37 Abs 3: „Auf das Verfahren ist § 139 des Patentgesetzes 1970 sinngemäß anzuwenden.“
* **§ 38 MSchG:**
  * § 38 Satz 1: „Gegen einen im Rahmen des Rekursverfahrens ergangenen Beschluss des Rekursgerichts ist der Revisionsrekurs nach Maßgabe des § 62 AußStrG zulässig.“
  * § 38 Satz 2: „Auf das Verfahren ist § 140 Abs. 2 des Patentgesetzes 1970 sinngemäß anzuwenden.“
* **§ 39 MSchG:**
  * § 39 Abs 1 Satz 1: „Über Anträge auf Löschung einer registrierten Marke (§§ 30 bis 34 und 66 bis 66a), über Anträge auf Übertragung (§ 30a) sowie über Anträge auf nachträgliche Feststellung der Ungültigkeit einer Marke (§ 69a) entscheidet die Nichtigkeitsabteilung durch drei Mitglieder, von denen eines den Vorsitz führt.“
  * § 39 Abs 1 Satz 2: „Der Vorsitzende und ein weiteres Mitglied müssen rechtskundig sein.“
  * § 39 Abs 1a Satz 1: „Hinsichtlich der Einreden gemäß § 30 Abs. 3, 5 und 6 sowie § 30a Abs. 3 genügt die Glaubhaftmachung wie bei der Einrede nach § 29b Abs. 3.“
  * § 39 Abs 1a Satz 2: „Die Einreden gemäß § 30 Abs. 3, 5 und 6 sowie § 30a Abs. 3 sind ausdrücklich und bei sonstigem Ausschluss innerhalb der Frist zur Erstattung der Gegenschrift zu erheben.“
  * § 39 Abs 1a Satz 3: „Eine gesonderte Wiedereinsetzung zur Erhebung der Einreden findet nicht statt, sondern kann eine Wiedereinsetzung nur gemeinsam mit der Wiedereinsetzung in die Frist zur Erstattung der Gegenschrift erfolgen.“
  * § 39 Abs 1a Satz 4: „Wenn eine Einrede fristgerecht erhoben wird, ist diese dem Antragsteller zuzustellen und die Möglichkeit einer Stellungnahme vor der Ausschreibung der Verhandlung im Sinne des § 118 des Patentgesetzes 1970 einzuräumen.“
  * § 39 Abs 1a Satz 5: „Zur möglichst abschließenden Erörterung einer Einrede zwischen den Parteien im Vorverfahren (§ 116 des Patentgesetzes 1970), insbesondere wenn Nachweismittel zur Entgegnung einer Einrede vorgelegt worden sind, ist dem Antragsgegner im Vorverfahren Gelegenheit zur schriftlichen Äußerung zur Stellungnahme des Antragstellers zu geben.“
  * § 39 Abs 1a Satz 6: „§ 115 Abs. 2 des Patentgesetzes 1970 ist mit der Maßgabe anzuwenden, dass die Fristen zur Stellungnahme und Äußerung mindestens ein Monat dauern.“
  * § 39 Abs 2: „Abweichend von Abs. 1 erfolgen verfahrenseinstellende Entscheidungen ohne Erfordernis einer Entscheidung in der Sache selbst, Entscheidungen der Nichtigkeitsabteilung nach Abs. 3 sowie Beschlüsse über Ansprüche nach dem Gebührenanspruchsgesetz und Zurückweisungsbeschlüsse wegen Nichtzahlung von Antragsgebühren durch den Vorsitzenden.“
  * § 39 Abs 3 Satz 1: „Bringt der belangte Markeninhaber innerhalb der ihm gesetzten Frist keine Gegenschrift ein, so hat die Nichtigkeitsabteilung ohne weiteres Verfahren antragsgemäß die gänzliche oder teilweise Löschung oder Übertragung der Marke zu verfügen oder die gänzliche oder teilweise Ungültigkeit der Marke nachträglich festzustellen.“
  * § 39 Abs 3 Satz 2: „Bei einer Antragstellung gemäß § 30 Abs. 2a gilt dies ungeachtet der Registrierung der Antragsmarke im Entscheidungszeitpunkt.“
  * § 39 Abs 3 Satz 3: „Wenn in einem Verfahren sowohl die Löschung als auch die Übertragung einer Marke beantragt wird, so hat die Nichtigkeitsabteilung, sofern sich aus dem Antrag nichts Gegenteiliges ergibt, die Übertragung zu verfügen.“
* **§ 40 MSchG:**
  * § 40 Satz 1: „Die Endentscheidungen der Nichtigkeitsabteilung des Patentamtes können durch Berufung an das Oberlandesgericht Wien angefochten werden.“
  * § 40 Satz 2: „Auf das Verfahren ist § 141 Abs. 2 des Patentgesetzes 1970 sinngemäß anzuwenden.“
* **§ 41 MSchG:**
  * § 41 Abs 1 Satz 1: „Gegen eine vorbereitende Verfügung des Referenten ist kein Rechtsmittel zulässig.“
  * § 41 Abs 1 Satz 2: „Gegen die im Lauf des Vorverfahrens oder der Verhandlung gefassten Beschlüsse der Nichtigkeitsabteilung findet vorbehaltlich Abs. 2 ein abgesondertes Rechtsmittel nicht statt, sie können nur mit der Berufung angefochten werden, sofern sie auf die Endentscheidung einen Einfluss geübt haben.“
  * § 41 Abs 2 Satz 1: „Gegen Unterbrechungsbeschlüsse, Beschlüsse, mit denen eine Berufung zurückgewiesen wird, Beschlüsse gemäß § 130 Abs. 2 des Patentgesetzes 1970, sowie Beschlüsse über Ansprüche nach dem Gebührenanspruchsgesetz ist der Rekurs an das Oberlandesgericht Wien zulässig.“
  * § 41 Abs 2 Satz 2: „Beschlüsse des Berufungsgerichts können nach Maßgabe des § 519 ZPO beim Obersten Gerichtshof angefochten werden.“
  * § 41 Abs 3: „Auf das Rekursverfahren ist § 142 Abs. 3 des Patentgesetzes 1970 sinngemäß anzuwenden.“
* **§ 42 MSchG:**
  * § 42 Satz 1: „Gegen Urteile des Berufungsgerichts ist die Revision nach Maßgabe des § 502 ZPO, gegen einen Beschluss des Rekursgerichtes (§ 41 Abs. 2) der Revisionsrekurs nach Maßgabe des § 528 ZPO zulässig.“
  * § 42 Satz 2: „Auf die Verfahren ist § 143 Abs. 2 und 3 des Patentgesetzes 1970 sinngemäß anzuwenden.“
* **§ 43 MSchG:**
  * § 43 Abs 1: „Die §§ 144 (Verfahrenshilfe) und 145 Abs. 1 bis 3 (Zustellung, Vertretung, Eintritt in das Verfahren) des Patentgesetzes 1970 sind sinngemäß anzuwenden.“
  * § 43 Abs 2: „Für die Senatszusammensetzung beim Oberlandesgericht Wien in Rechtsmittelverfahren gegen eine Entscheidung der Rechtsabteilung oder der Nichtigkeitsabteilung ist § 146 Abs. 1 und 4 des Patentgesetzes 1970 sinngemäß anzuwenden.“
* **§ 50 MSchG:**
  * § 50 Abs 1 Satz 1: „Die an einem Verfahren Beteiligten sind berechtigt, in die das Verfahren betreffenden Geschäftsstücke Einsicht zu nehmen und Abschriften anzufertigen.“
  * § 50 Abs 1 Satz 2: „Anderen Personen steht dieses Recht mit Zustimmung der Beteiligten oder bei Glaubhaftmachung eines rechtlichen Interesses zu.“
  * § 50 Abs 2: „In Geschäftsstücke, die eine noch zu Recht bestehende Marke betreffen, kann jedermann Einsicht nehmen, von ihnen Abschriften anfertigen oder Kopien herstellen lassen.“
  * § 50 Abs 3: „Die Abschriften sind auf Antrag vom Patentamt zu beglaubigen.“
  * § 50 Abs 4 Satz 1: „Der Wortlaut oder die Darstellung der angemeldeten Marke und das Waren- und Dienstleistungsverzeichnis zum Anmeldezeitpunkt sind jedermann bekanntzugeben.“
  * § 50 Abs 4 Satz 2: „Auskünfte und amtliche Bestätigungen darüber, wann, von wem, gegebenenfalls durch welchen Vertreter eine Marke angemeldet wurde, welches Aktenzeichen die Anmeldung trägt, welche Priorität beansprucht wird, welches Aktenzeichen die prioritätsbegründende Anmeldung trägt, ob die Anmeldung noch in Behandlung steht sowie ob und wem das Recht aus ihr übertragen wurde, sind jedermann zu erteilen.“
  * § 50 Abs 5 Satz 1: „Von der Einsichtnahme sind Beratungsprotokolle und nur den inneren Geschäftsgang betreffende Aktenteile ausgenommen.“
  * § 50 Abs 5 Satz 2: „Auf Antrag können bei Vorliegen eines Geschäfts- oder Betriebsgeheimnisses oder eines sonstigen berücksichtigungswürdigen Grundes auch Aktenteile von der Einsicht ausgenommen werden, deren Offenlegung nicht zur Information der Öffentlichkeit erforderlich ist.“
  * § 50 Abs 6 Satz 1: „Soweit personenbezogene Daten im Markenregister oder in öffentlich zugänglichen elektronischen Informationsdiensten des Patentamts verarbeitet werden, bestehen nicht“
  * § 50 Abs 6 Z 1: „das Recht auf Auskunft gemäß Art. 15 Abs. 1 lit. c der Verordnung (EU) 2016/679 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten, zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG (Datenschutz-Grundverordnung), ABl. Nr. L 119 vom 04.05.2016 S. 1, in der Fassung der Berichtigung ABl. Nr. L 314 vom 22.11.2016 S. 72, (im Folgenden: DSGVO),“
  * § 50 Abs 6 Z 2: „die Mitteilungspflicht gemäß Art. 19 zweiter Satz DSGVO sowie“
  * § 50 Abs 6 Z 3: „das Recht auf Einschränkung der Verarbeitung gemäß Art. 18 und das Recht auf Widerspruch gemäß Art. 21 DSGVO, wobei die betroffenen Personen darüber in geeigneter Weise zu informieren sind.“
  * § 50 Abs 6 Schlussteil: „Das Recht auf Erhalt einer Kopie dieser Daten gemäß Art. 15 Abs. 3 DSGVO wird dadurch erfüllt, dass die betroffene Person Einsicht in das Markenregister oder in öffentlich zugängliche elektronische Informationsdienste des Patentamts nehmen kann.“
* **§ 142 Abs 2 PatG:** „Gegen Unterbrechungsbeschlüsse, Beschlüsse, mit denen eine Berufung zurückgewiesen wird, Beschlüsse gemäß § 130 Abs. 2 sowie Beschlüsse über Ansprüche nach dem Gebührenanspruchsgesetz ist der Rekurs an das Oberlandesgericht Wien zulässig.“ „Beschlüsse des Berufungsgerichts können nach Maßgabe des § 519 ZPO beim Obersten Gerichtshof angefochten werden.“
* **§ 142 Abs 3 PatG:** „Für das Rekursverfahren gelten die Bestimmungen der ZPO sinngemäß mit folgenden Besonderheiten:“
* **§ 521 Abs 1 ZPO:** „Die Rekursfrist beträgt 14 Tage.“ „Richtet sich der Rekurs gegen einen Endbeschluss oder einen Aufhebungsbeschluss nach § 519 Abs. 1 Z 2, so beträgt die Rekursfrist jedoch vier Wochen.“
* **§ 222 Abs 1 ZPO:** „Zwischen dem 15. Juli und dem 17. August sowie dem 24. Dezember und dem 6. Jänner werden die Notfristen im Berufungs- und Revisionsverfahren sowie im Rekurs- und Revisionsrekursverfahren gehemmt.“
* **§ 126 Abs 2 ZPO:** „Fällt das Ende einer Frist auf einen Samstag, Sonntag, Feiertag oder Karfreitag, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“
* **§ 23 Abs 1 AußStrG:** „Die Bestimmungen der Zivilprozessordnung über die Fristen, ausgenommen § 222 ZPO , sind sinngemäß anzuwenden.“
* **§ 122 Abs 1 PatG:** „Über den Ersatz der Verfahrens- und Vertretungskosten ist, vorbehaltlich des Abs. 2 und des § 117, in sinngemäßer Anwendung der §§ 40 bis 55 ZPO zu entscheiden.“
* **§ 139 Z 2 und 7 PatG:** „Die Rekursfrist und die Frist für die Rekursbeantwortung betragen zwei Monate; sie sind nicht verlängerbar.“ „Die Parteien haben die Kosten des Verfahrens selbst zu tragen.“
* **§ 141 Abs 2 Z 2 PatG:** „Die Berufungsfrist und die Frist für die Berufungsbeantwortung betragen zwei Monate; sie sind nicht verlängerbar.“
* **§ 143 Abs 2 Z 1 PatG:** „Die Revisionsfrist und die Frist für die Revisionsbeantwortung betragen zwei Monate; sie sind nicht verlängerbar.“
* **§ 140 Abs 2 Z 1 PatG:** „Die Revisionsrekursfrist und die Frist für die Revisionsrekursbeantwortung betragen zwei Monate; sie sind nicht verlängerbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Justiz, abgefragt am 31. Dezember 2026 (je Paragraph die ersten 10 Treffer). Die Rechtssätze sind im Wortlaut; Entscheidungen im Volltext
sind als solche genannt. Nicht abgefragt: VwGH und VfGH.
* **RS0135435:** »In markenrechtlichen Widerspruchsverfahren richtet sich die Unterbrechung zwar nach § 29b Abs 3 und 4 MSchG iVm § 190 ZPO, die Zulässigkeit des Rechtsmittels gegen einen Beschluss, mit dem eine Unterbrechung des Verfahrens verweigert oder eine Fortsetzung angeordnet wird, aber nicht nach § 192 Abs 2 ZPO, sondern nach § 37 MSchG iVm § 139 PatG (Rekurs) bzw § 38 MSchG iVm § 62 AußStrG iVm § 140 Abs 2 PatG (Revisionsrekurs).«
* **RS0115935:** »Die Löschung einer Marke kann nur von der Nichtigkeitsabteilung angeordnet werden. In die Entscheidungsbefugnis des Gerichts kann nur die Entscheidung über den wettbewerbsrechtlichen Anspruch auf Einwilligung des Markeninhabers in die Löschung seiner Marke fallen.«
* **RW0000832:** »Die Frist für einen Kostenrekurs beträgt auch im Nichtigkeitsverfahren 14 Tage.«
* **RW0001109:** »Kein Anwendungsfall des § 117 PatG (iVm § 35 Abs 5 MSchG) liegt vor, wenn der Inhaber der Marke, deren ex tunc wirkende Nichtigerklärung (das heißt deren Nichtigkerklärung mit Wirkung zum Beginn der Schutzdauer) beantragt worden ist, die Marke während des Nichtigkeitsverfahrens mit Wirkung ex nunc löschen lässt und die Nichtigkeitsabteilung sodann die ex tunc wirkende Löschung ausspricht. Ein Kostenersatz des Antragstellers käme in diesem Fall theoretisch nur in Betracht, wenn der Antragsgegner keine Veranlassung zum Antrag gegeben hätte (§ 45 ZPO).«
* **RW0000828:** »Langt während eines anhängigen Nichtigkeitsverfahrens ein Löschungsantrag und/oder eine Verzicht des Markeninhabers ein, so hat zunächst die Rechtsabteilung des Patentamts das angefochtene Zeichen zu löschen und in der Folge die Nichtigkeitsabteilung des Patentamts das Verfahren – im Regelfall unter Ausspruch der Kostenersatzpflicht des Markeninhabers – ohne Durchführung einer mündlichen Verhandlung einzustellen.«
* **RW0000900:** »Die zwölfmonatige Absolutfrist für die Wiedereinsetzung in die Frist zur Zahlung der Erneuerungsgebühr beginnt mit dem Ablauf der Nachfrist des § 24 Abs 2 PAG zu laufen.«

## Geltung

§§ 35 bis 43 gelten in der zitierten Fassung; § 39 ist auf Anträge vor dem 14. Jänner 2019 nur in der früheren Fassung anzuwenden (§ 77f Abs 1).
Die Fristen der §§ 139 bis 143 PatG stehen in der heutigen Fassung seit 2014; `rechtsmittelRechtzeitig` antwortet für ältere Zustellungen
offen. `rechtsmittel`, `rechtsmittelfrist` und `fristregel` haben keinen Tag und rechnen nur die heutige Fassung.

## Zweifel

* **Hemmung nach § 222 ZPO:** §§ 141 Abs 2, 142 Abs 3 und 143 Abs 2 PatG erklären die ZPO „sinngemäß“ für anwendbar und nennen die
  Fristen „nicht verlängerbar“. Dass § 222 ZPO gilt und diese Fristen Notfristen sind (§ 128 Abs 1 ZPO: gesetzliche Fristen, deren
  Verlängerung das Gesetz ausdrücklich untersagt), ist eine Lesart. Gesucht am 31. Dezember 2026 in Entscheidungstexten der Justiz:
  „222 ZPO“ mit „Nichtigkeitsabteilung“ (5 Treffer, keiner zur Hemmung), „141 PatG“ mit „222 ZPO“ (3 Treffer, nur Patentnummern),
  „Nichtigkeitsabteilung“ mit „Berufungsfrist“ und „Hemmung“ (keine). Darum ist zwischen dem Ende ohne und mit Hemmung alles offen.
  Verlassen Sie sich nicht auf die Hemmung.
* Vor der Rechtsabteilung gilt das Außerstreitgesetz: § 222 ZPO ist ausgenommen (§ 23 Abs 1 AußStrG), auch beim Revisionsrekurs.
* Die Zurückweisung der Berufung ist mit 14 Tagen gerechnet; dass sie ein „Endbeschluss“ (§ 521 Abs 1 ZPO, vier Wochen) wäre, wird
  nicht angenommen.

## Nicht modelliert

* @nicht-modelliert 10002180/p35/abs2: Verweis auf die Organisationsvorschriften des Patentgesetzes (§§ 58 bis 61)
* @nicht-modelliert 10002180/p35/abs3/satz1: Ermächtigung Bediensteter durch Verordnung: Behördenorganisation
* @nicht-modelliert 10002180/p35/abs3/satz2: Grenze dieser Ermächtigung: Behördenorganisation
* @nicht-modelliert 10002180/p35/abs3/satz3: Weisungsbindung: Behördenorganisation
* @nicht-modelliert 10002180/p35/abs3/satz4: Selbsteintritt: Behördenorganisation
* @nicht-modelliert 10002180/p35/abs4: Beschlüsse Ermächtigter sind wie die des Mitglieds anfechtbar; `Verfahren.rechtsmittel` unterscheidet nicht
* @nicht-modelliert 10002180/p35/abs6/satz1: Ort der Veröffentlichungen (Markenanzeiger)
* @nicht-modelliert 10002180/p35/abs6/satz2: Verlautbarung der Wiedereinsetzung im Markenanzeiger
* @nicht-modelliert 10002180/p36/abs1: Ausschließung von Patentamtsmitgliedern: Organisation der Behörde
* @nicht-modelliert 10002180/p36/abs2/satz1: Ausschließung in der Nichtigkeitsabteilung: Organisation der Behörde
* @nicht-modelliert 10002180/p36/abs2/z1: Ausschließung bei Vorbefassung: Organisation der Behörde
* @nicht-modelliert 10002180/p36/abs2/z2: Ausschließung bei Vorbefassung: Organisation der Behörde
* @nicht-modelliert 10002180/p36/abs3: Verfahren der Befangenheitsanzeige: Organisation der Behörde
* @nicht-modelliert 10002180/p39/abs1/satz2: Besetzung der Nichtigkeitsabteilung: Organisation der Behörde
* @nicht-modelliert 10002180/p39/abs1a/satz1: Beweismaß (Glaubhaftmachung); ob es erreicht ist, steckt in den Wertungen von `Loeschung.Antrag30`
* @nicht-modelliert 10002180/p39/abs1a/satz3: Wiedereinsetzung nur zusammen mit der Gegenschrift; die Wiedereinsetzung nach § 129 PatG ist nicht modelliert
* @nicht-modelliert 10002180/p39/abs1a/satz4: Zustellung der Einrede und Stellungnahme: Verfahrensablauf
* @nicht-modelliert 10002180/p39/abs1a/satz5: Äußerung im Vorverfahren: Verfahrensablauf
* @nicht-modelliert 10002180/p39/abs1a/satz6: Mindestdauer richterlich gesetzter Fristen (ein Monat); die gesetzte Frist ist nicht Eingabe
* @nicht-modelliert 10002180/p39/abs2: welche Entscheidungen der Vorsitzende allein trifft: Organisation der Behörde
* @nicht-modelliert 10002180/p43/abs1: Verfahrenshilfe, Zustellung und Vertretung nach dem Patentgesetz, eigene Voraussetzungen
* @nicht-modelliert 10002180/p43/abs2: Senatszusammensetzung beim Oberlandesgericht
* @nicht-modelliert 10002180/p50/abs3: Beglaubigung auf Antrag, ohne Voraussetzung
* @nicht-modelliert 10002180/p50/abs6/satz1: Ausschluss einzelner Rechte nach der Datenschutz-Grundverordnung, Datenschutzrecht
* @nicht-modelliert 10002180/p50/abs6/z1: Ausschluss des Auskunftsrechts über Empfänger, Datenschutzrecht
* @nicht-modelliert 10002180/p50/abs6/z2: Ausschluss der Mitteilungspflicht, Datenschutzrecht
* @nicht-modelliert 10002180/p50/abs6/z3: Ausschluss von Einschränkung und Widerspruch, Datenschutzrecht
* @nicht-modelliert 10002180/p50/abs6/s1: Erfüllung des Rechts auf Kopie durch Registereinsicht, Datenschutzrecht
* @nicht-modelliert 10002181/p122/abs2: Kostenersatz bei Zurücknahme des Antrags; `Verfahren.kosten` rechnet nur die Verteilung nach dem Erfolg
* @nicht-modelliert 10002181/p142/abs3/z1: Auslegung der Verweise in der Zivilprozessordnung: Verfahrensablauf
* @nicht-modelliert 10002181/p142/abs3/z2: Einbringungsstelle der Rekurse: Verfahrensablauf
* @nicht-modelliert 10002181/p142/abs3/z3/satz1: Verbesserung mangelhafter Rekurse: die gesetzte Frist ist keine Eingabe
* @nicht-modelliert 10002181/p142/abs3/z3/satz2: Wirkung der Verbesserung: die gesetzte Frist ist keine Eingabe
* @nicht-modelliert 10002181/p142/abs3/z4: Zustellung der Rekursentscheidung: Verfahrensablauf
* @nicht-modelliert 10002181/p139/t1: Verweis auf das Außerstreitgesetz für das Rekursverfahren, eigenes Gesetz
* @nicht-modelliert 10002181/p139/z1: Auslegung der Verweise im Außerstreitgesetz: Verfahrensablauf
* @nicht-modelliert 10002181/p139/z3: Neuerungsbeschränkung im Rekurs; ob Vorbringen neu ist, ist eine Frage des Einzelfalls
* @nicht-modelliert 10002181/p139/z4: Verbesserung und Zurückweisung mangelhafter Rekurse: die gesetzte Frist ist keine Eingabe
* @nicht-modelliert 10002181/p139/z5: Zuständigkeit für Beschlüsse nach § 50 AußStrG: Organisation der Behörde
* @nicht-modelliert 10002181/p139/z6: Vorlage der Akten: Verfahrensablauf
* @nicht-modelliert 10002181/p139/z8: Zustellung der Rekursentscheidung: Verfahrensablauf
* @nicht-modelliert 10002181/p140/abs2/satz1: Verweis auf das Außerstreitgesetz für den Revisionsrekurs, eigenes Gesetz
* @nicht-modelliert 10002181/p140/abs2/z2: Einbringungsstelle des Revisionsrekurses und seiner Beantwortung: Verfahrensablauf
* @nicht-modelliert 10002181/p141/abs2/satz1: Verweis auf die Zivilprozessordnung für das Berufungsverfahren, eigenes Gesetz
* @nicht-modelliert 10002181/p141/abs2/z1: Auslegung der Verweise in der Zivilprozessordnung: Verfahrensablauf
* @nicht-modelliert 10002181/p141/abs2/z3: Verbesserung mangelhafter Berufungen: die gesetzte Frist ist keine Eingabe
* @nicht-modelliert 10002181/p141/abs2/z4: Zustellung der Berufungsentscheidung: Verfahrensablauf
* @nicht-modelliert 10002181/p143/abs2/satz1: Verweis auf die Zivilprozessordnung für das Revisionsverfahren, eigenes Gesetz
* @nicht-modelliert 10002181/p143/abs2/z2: Einbringungsstelle der Revision und ihrer Beantwortung: Verfahrensablauf
* @nicht-modelliert 10002181/p143/abs3: Einbringungsstelle des Revisionsrekurses: Verfahrensablauf

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35 bis 43, 50 MSchG 1970, §§ 139 bis 143 PatG | `zustaendigkeit_und_rechtsmittel_beispiele`, `frist_ohne_hemmung_beispiele`, `frist_mit_hemmung_beispiele`, `frist_offen_beispiele`, `markenakten_einsicht_beispiele`

namespace AustrianLawLean.MarkSchG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.ZPO.Fristberechnung125 (hemmungsende)
open AustrianLawLean.AVG.Fristen (Tag)

/-- Womit man sich an das Patentamt wendet. -/
inductive Antragsart where
  | anmeldung
  | widerspruch
  /-- Löschung nach §§ 30 bis 34 und 66 bis 66a. -/
  | loeschung
  /-- Übertragung nach § 30a. -/
  | uebertragung
  /-- Nachträgliche Feststellung der Ungültigkeit, § 69a. -/
  | ungueltigkeit
  deriving DecidableEq, Repr

inductive Abteilung where
  /-- Das zuständige Mitglied der Rechtsabteilung (§ 35 Abs 1). -/
  | rechtsabteilung
  /-- Drei Mitglieder, zwei davon rechtskundig (§ 39 Abs 1). -/
  | nichtigkeitsabteilung
  deriving DecidableEq, Repr

/-- § 35 Abs 1 und § 39 Abs 1: Wer entscheidet?
    @key 10002180/p35/abs1/satz1
    @key 10002180/p35/abs1/satz2
    @key 10002180/p39/abs1/satz1 -/
def zustaendig : Antragsart → Abteilung
  | .anmeldung | .widerspruch => .rechtsabteilung
  | .loeschung | .uebertragung | .ungueltigkeit => .nichtigkeitsabteilung

/-- Die Entscheidungen, gegen die man sich wehren will. -/
inductive Entscheidung where
  | beschlussRechtsabteilung
  /-- Vorbereitende Verfügung oder Zwischenentscheidung im Verfahren der Rechtsabteilung. -/
  | zwischenschrittRechtsabteilung
  /-- Unterbrechungsbeschluss im Widerspruchsverfahren. -/
  | unterbrechungWiderspruch
  | endentscheidungNichtigkeit
  /-- Kostenentscheidung der Nichtigkeitsabteilung (allein angefochten). -/
  | kostenNichtigkeit
  | vorbereitendeVerfuegungNichtigkeit
  /-- Beschluss im Vorverfahren oder in der Verhandlung. -/
  | verfahrensbeschlussNichtigkeit
  /-- Unterbrechungsbeschluss, Zurückweisung der Berufung, Gebührenanspruchsgesetz (§ 142 Abs 2 PatG). -/
  | gesondertAnfechtbarNichtigkeit
  /-- Beschluss über die Wiedereinsetzung (§ 130 Abs 2 PatG). -/
  | wiedereinsetzungNichtigkeit
  /-- Beschluss des Oberlandesgerichts im Rekursverfahren gegen die Rechtsabteilung. -/
  | rekursentscheidungOLG
  /-- Urteil des Oberlandesgerichts als Berufungsgericht. -/
  | berufungsurteilOLG
  /-- Das Berufungsgericht hebt das Urteil auf und erklärt den Rekurs an den Obersten Gerichtshof für zulässig (§ 519 Abs 1 Z 2 ZPO). -/
  | aufhebungsbeschlussBerufungOLG
  deriving DecidableEq, Repr

inductive Rechtsmittel where
  | rekursAnOLG
  | berufungAnOLG
  | revisionsrekursAnOGH
  | revisionAnOGH
  | rekursAnOGH
  /-- Kein abgesondertes Rechtsmittel; nur mit der Berufung, soweit es die Endentscheidung beeinflusst hat. -/
  | nurMitBerufung
  | keines
  deriving DecidableEq, Repr

/-- §§ 37, 38, 40 bis 42: Welches Rechtsmittel? Beim Revisionsrekurs und bei der Revision hängt die Zulässigkeit noch an § 62 AußStrG,
    § 502 oder § 528 ZPO (nicht gerechnet).
    @key 10002180/p37/abs1
    @key 10002180/p37/abs2
    @key 10002180/p38/t1/satz1
    @key 10002180/p40/t1/satz1
    @key 10002180/p41/abs1/satz1
    @key 10002180/p41/abs1/satz2
    @key 10002180/p41/abs2/satz1
    @key 10002180/p41/abs2/satz2
    @key 10002180/p42/t1/satz1
    @key 10002181/p140/abs1
    @key 10002181/p141/abs1
    @key 10002181/p142/abs1/satz1
    @key 10002181/p142/abs1/satz2
    @key 10002181/p142/abs2/satz1
    @key 10002181/p142/abs2/satz2
    @key 10002181/p143/abs1 -/
def rechtsmittel : Entscheidung → Rechtsmittel
  | .beschlussRechtsabteilung | .unterbrechungWiderspruch => .rekursAnOLG
  | .zwischenschrittRechtsabteilung | .vorbereitendeVerfuegungNichtigkeit => .keines
  | .endentscheidungNichtigkeit => .berufungAnOLG
  | .kostenNichtigkeit | .gesondertAnfechtbarNichtigkeit | .wiedereinsetzungNichtigkeit => .rekursAnOLG
  | .verfahrensbeschlussNichtigkeit => .nurMitBerufung
  | .rekursentscheidungOLG => .revisionsrekursAnOGH
  | .berufungsurteilOLG => .revisionAnOGH
  | .aufhebungsbeschlussBerufungOLG => .rekursAnOGH

/-- Dauer einer Rechtsmittelfrist. -/
inductive Frist where
  | monate (n : Nat)
  | tage (n : Nat)
  deriving DecidableEq, Repr

/-- §§ 139 Z 2, 140 Abs 2 Z 1, 141 Abs 2 Z 2, 143 Abs 2 Z 1 PatG (sinngemäß, §§ 37 Abs 3, 38, 40, 42): zwei Monate, nicht verlängerbar.
    Rekurse im Nichtigkeitsverfahren richten sich nach der ZPO (§ 142 Abs 3 PatG, § 521 Abs 1 ZPO): 14 Tage (beim Kostenrekurs auch
    RW0000832), gegen einen Aufhebungsbeschluss nach § 519 Abs 1 Z 2 ZPO vier Wochen. Wo es kein gesondertes Rechtsmittel gibt, `none`.
    @key 10002180/p37/abs3
    @key 10002180/p38/t1/satz2
    @key 10002180/p40/t1/satz2
    @key 10002180/p41/abs3
    @key 10002180/p42/t1/satz2
    @key 10002181/p139/z2
    @key 10002181/p140/abs2/z1
    @key 10002181/p141/abs2/z2
    @key 10002181/p142/abs3/satz1
    @key 10002181/p143/abs2/z1 -/
def rechtsmittelfrist : Entscheidung → Option Frist
  | .beschlussRechtsabteilung | .unterbrechungWiderspruch | .endentscheidungNichtigkeit | .rekursentscheidungOLG
  | .berufungsurteilOLG => some (.monate 2)
  | .kostenNichtigkeit | .gesondertAnfechtbarNichtigkeit | .wiedereinsetzungNichtigkeit => some (.tage 14)
  | .aufhebungsbeschlussBerufungOLG => some (.tage 28)
  | .zwischenschrittRechtsabteilung | .vorbereitendeVerfuegungNichtigkeit | .verfahrensbeschlussNichtigkeit => none

/-- Wie das Ende einer Rechtsmittelfrist vom Sommer und vom Jahreswechsel abhängt. -/
inductive Fristregel where
  /-- Verfahren vor der Rechtsabteilung: Außerstreitgesetz, § 222 ZPO gilt nicht (§ 23 Abs 1 AußStrG). -/
  | ohneHemmungAusserstreit
  /-- Zivilprozessordnung, aber Wiedereinsetzung (§ 222 Abs 2 Z 9 ZPO). -/
  | ohneHemmungZpo
  /-- Zivilprozessordnung: § 222 ZPO hemmt Notfristen zwischen 15. Juli und 17. August sowie 24. Dezember und 6. Jänner. -/
  | mitHemmung
  deriving DecidableEq, Repr

/-- Welche Fristregel für die Rechtsmittelfrist gilt (§ 23 Abs 1 AußStrG, §§ 141 Abs 2, 142 Abs 3, 143 Abs 2 PatG, § 222 ZPO). -/
def fristregel : Entscheidung → Fristregel
  | .beschlussRechtsabteilung | .unterbrechungWiderspruch | .rekursentscheidungOLG => .ohneHemmungAusserstreit
  | .wiedereinsetzungNichtigkeit => .ohneHemmungZpo
  | _ => .mitHemmung

/-- Das Ende der Frist `f` nach der Zustellung am Tag `zugestellt`: am Samstag, Sonntag, Feiertag oder Karfreitag der nächste Werktag
    (§ 126 Abs 2 ZPO). Bei `.mitHemmung` zwei Lesarten: ohne und mit Hemmung. Das PatG sagt nicht ausdrücklich, dass § 222 ZPO gilt. -/
def fristende (r : Fristregel) (f : Frist) (zugestellt : Datum) : Ende :=
  let rechnerisch : Tag := match f with
    | .monate n => (zugestellt.plusMonate n).toTag
    | .tage n => zugestellt.toTag + n
  let k := argKalender .offen
  let ohne := Regel.zpo126.ende k rechnerisch
  match r with
  | .mitHemmung => Ende.aus ohne.frueh (Regel.zpo126.ende k (hemmungsende zugestellt.toTag rechnerisch)).spaet
  | _ => ohne

/-- Seit diesem Tag gelten die zitierten Fristen des PatG. -/
def neueRechtsmittelfristen : Datum := ⟨2014, 1, 1⟩

/-- Ist das Rechtsmittel rechtzeitig, wenn die Entscheidung am Tag `zugestellt` zugestellt wurde? Wo die Hemmung das Ergebnis ändert,
    offen: **Verlassen Sie sich nicht auf die Hemmung.** Offen auch: ohne Frist, vor der Zustellung, bei Zustellungen vor 2014 und wenn die
    Frist in die Unterbrechung im Frühjahr 2020 reichen könnte. -/
def rechtsmittelRechtzeitig (e : Entscheidung) (zugestellt eingebracht : Datum) : Wertung :=
  if Datum.lt eingebracht zugestellt || Datum.lt zugestellt neueRechtsmittelfristen then .offen
  else match rechtsmittelfrist e with
  | none => .offen
  | some f =>
    let ende := fristende (fristregel e) f zugestellt
    if Datum.lt zugestellt ⟨2020, 5, 1⟩ && decide (Datum.toTag ⟨2020, 3, 22⟩ ≤ ende.spaet) then .offen
    else ende.rechtzeitig eingebracht.toTag

/-- Wer die Kosten trägt. -/
inductive Kosten where
  | jedeSelbst
  | nachErfolg
  deriving DecidableEq, Repr

/-- Verfahrensart für die Kosten. -/
inductive Verfahrensart where
  | widerspruch
  | rekursGegenRechtsabteilung
  | nichtigkeit
  deriving DecidableEq, Repr

/-- § 29b Abs 7, §§ 139 Z 7 und 140 Abs 2 Z 3 PatG: Im Widerspruch und im Rekurs trägt jede Partei ihre Kosten selbst. Vor der
    Nichtigkeitsabteilung zahlt grundsätzlich die unterliegende Partei (§ 35 Abs 5 MSchG mit § 122 Abs 1 PatG, sinngemäß §§ 40 bis 55 ZPO;
    wer seinen Antrag zurücknimmt, ersetzt dem Gegner die Kosten, § 122 Abs 2; Ausnahme § 117).
    @key 10002180/p29b/abs7
    @key 10002180/p35/abs5
    @key 10002181/p139/z7
    @key 10002181/p122/abs1
    @key 10002181/p140/abs2/z3 -/
def kosten : Verfahrensart → Kosten
  | .widerspruch | .rekursGegenRechtsabteilung => .jedeSelbst
  | .nichtigkeit => .nachErfolg

/-! ## Einsicht (§ 50) -/

/-- Was jemand sehen will. -/
inductive Gegenstand where
  /-- Aktenstücke. -/
  | geschaeftsstueck
  /-- Beratungsprotokolle und interne Aktenteile. -/
  | internerTeil
  /-- Wortlaut oder Darstellung der Marke, Verzeichnis, Anmeldedaten und Übertragungen (Abs 4). -/
  | anmeldedaten
  deriving DecidableEq, Repr

/-- Wer Einsicht will und unter welchen Umständen. -/
structure Einsichtsfall where
  beteiligt : Bool
  /-- Die Akten betreffen eine noch zu Recht bestehende Marke (Abs 2). -/
  markeBesteht : Bool
  zustimmungDerBeteiligten : Wertung
  rechtlichesInteresse : Wertung
  /-- Abs 5 Satz 2: Auf Antrag wurde dieser Teil wegen eines Geschäfts- oder Betriebsgeheimnisses ausgenommen. -/
  ausgenommen : Wertung
  deriving DecidableEq, Repr

/-- § 50 Abs 1, 2, 4 und 5: Besteht nach § 50 Einsicht?
    @key 10002180/p50/abs1/satz1
    @key 10002180/p50/abs1/satz2
    @key 10002180/p50/abs2
    @key 10002180/p50/abs4/satz1
    @key 10002180/p50/abs4/satz2
    @key 10002180/p50/abs5/satz1
    @key 10002180/p50/abs5/satz2 -/
def einsichtNach50 (g : Gegenstand) (f : Einsichtsfall) : Wertung :=
  match g with
  | .internerTeil => .nein
  | .anmeldedaten => .ja
  | .geschaeftsstueck =>
    und (oder (ofBool (f.beteiligt || f.markeBesteht)) (oder f.zustimmungDerBeteiligten f.rechtlichesInteresse)) (nicht f.ausgenommen)

theorem zustaendigkeit_und_rechtsmittel_beispiele :
    zustaendig .anmeldung = .rechtsabteilung ∧ zustaendig .widerspruch = .rechtsabteilung ∧
    zustaendig .loeschung = .nichtigkeitsabteilung ∧ zustaendig .uebertragung = .nichtigkeitsabteilung ∧
    zustaendig .ungueltigkeit = .nichtigkeitsabteilung ∧
    rechtsmittel .beschlussRechtsabteilung = .rekursAnOLG ∧ rechtsmittel .unterbrechungWiderspruch = .rekursAnOLG ∧
    rechtsmittel .zwischenschrittRechtsabteilung = .keines ∧ rechtsmittel .vorbereitendeVerfuegungNichtigkeit = .keines ∧
    rechtsmittel .endentscheidungNichtigkeit = .berufungAnOLG ∧ rechtsmittel .kostenNichtigkeit = .rekursAnOLG ∧
    rechtsmittel .gesondertAnfechtbarNichtigkeit = .rekursAnOLG ∧ rechtsmittel .verfahrensbeschlussNichtigkeit = .nurMitBerufung ∧
    rechtsmittel .rekursentscheidungOLG = .revisionsrekursAnOGH ∧ rechtsmittel .berufungsurteilOLG = .revisionAnOGH ∧
    rechtsmittel .wiedereinsetzungNichtigkeit = .rekursAnOLG ∧ rechtsmittel .aufhebungsbeschlussBerufungOLG = .rekursAnOGH := by decide

theorem rechtsmittelfrist_beispiele :
    rechtsmittelfrist .beschlussRechtsabteilung = some (.monate 2) ∧ rechtsmittelfrist .unterbrechungWiderspruch = some (.monate 2) ∧
    rechtsmittelfrist .endentscheidungNichtigkeit = some (.monate 2) ∧ rechtsmittelfrist .rekursentscheidungOLG = some (.monate 2) ∧
    rechtsmittelfrist .berufungsurteilOLG = some (.monate 2) ∧ rechtsmittelfrist .kostenNichtigkeit = some (.tage 14) ∧
    rechtsmittelfrist .gesondertAnfechtbarNichtigkeit = some (.tage 14) ∧
    rechtsmittelfrist .wiedereinsetzungNichtigkeit = some (.tage 14) ∧
    rechtsmittelfrist .aufhebungsbeschlussBerufungOLG = some (.tage 28) ∧
    rechtsmittelfrist .zwischenschrittRechtsabteilung = none ∧ rechtsmittelfrist .vorbereitendeVerfuegungNichtigkeit = none ∧
    rechtsmittelfrist .verfahrensbeschlussNichtigkeit = none ∧
    fristregel .beschlussRechtsabteilung = .ohneHemmungAusserstreit ∧ fristregel .unterbrechungWiderspruch = .ohneHemmungAusserstreit ∧
    fristregel .rekursentscheidungOLG = .ohneHemmungAusserstreit ∧ fristregel .wiedereinsetzungNichtigkeit = .ohneHemmungZpo ∧
    fristregel .endentscheidungNichtigkeit = .mitHemmung ∧ fristregel .kostenNichtigkeit = .mitHemmung ∧
    fristregel .gesondertAnfechtbarNichtigkeit = .mitHemmung ∧ fristregel .berufungsurteilOLG = .mitHemmung ∧
    fristregel .aufhebungsbeschlussBerufungOLG = .mitHemmung := by decide

/-- Ohne Hemmung (Rechtsabteilung): zwei Monate ab dem 4. Jänner 2027 enden am 4. März; fällt das Ende auf einen Samstag (6. März 2027),
    am Montag. Auch mitten im Sommer: Zustellung am 1. Juli 2027, Ende am 1. September. -/
theorem frist_ohne_hemmung_beispiele :
    rechtsmittelRechtzeitig .beschlussRechtsabteilung ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ = .ja ∧
    rechtsmittelRechtzeitig .beschlussRechtsabteilung ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ = .nein ∧
    rechtsmittelRechtzeitig .beschlussRechtsabteilung ⟨2027, 1, 6⟩ ⟨2027, 3, 8⟩ = .ja ∧
    rechtsmittelRechtzeitig .beschlussRechtsabteilung ⟨2027, 1, 6⟩ ⟨2027, 3, 9⟩ = .nein ∧
    rechtsmittelRechtzeitig .beschlussRechtsabteilung ⟨2027, 7, 1⟩ ⟨2027, 9, 1⟩ = .ja ∧
    rechtsmittelRechtzeitig .beschlussRechtsabteilung ⟨2027, 7, 1⟩ ⟨2027, 9, 2⟩ = .nein ∧
    rechtsmittelRechtzeitig .wiedereinsetzungNichtigkeit ⟨2027, 7, 12⟩ ⟨2027, 7, 26⟩ = .ja ∧
    rechtsmittelRechtzeitig .wiedereinsetzungNichtigkeit ⟨2027, 7, 12⟩ ⟨2027, 7, 27⟩ = .nein := by decide +kernel

/-- Mit Hemmung. Sommer: Zustellung am 1. Juli 2027, ohne Hemmung Ende am 1. September, mit ihr am 5. Oktober: dazwischen offen. Winter:
    Zustellung am 16. Dezember 2026, ohne Hemmung Ende am 16. Februar 2027, mit ihr am 2. März. Beginn in der Hemmung: 14 Tage ab dem
    20. Juli 2027 enden ohne sie am 3. August, mit ihr am 31. August. Ohne Berührung: 14 Tage ab dem 1. März 2027 enden am 15. März. -/
theorem frist_mit_hemmung_beispiele :
    rechtsmittelRechtzeitig .endentscheidungNichtigkeit ⟨2027, 7, 1⟩ ⟨2027, 9, 1⟩ = .ja ∧
    rechtsmittelRechtzeitig .endentscheidungNichtigkeit ⟨2027, 7, 1⟩ ⟨2027, 9, 2⟩ = .offen ∧
    rechtsmittelRechtzeitig .endentscheidungNichtigkeit ⟨2027, 7, 1⟩ ⟨2027, 10, 5⟩ = .offen ∧
    rechtsmittelRechtzeitig .endentscheidungNichtigkeit ⟨2027, 7, 1⟩ ⟨2027, 10, 6⟩ = .nein ∧
    rechtsmittelRechtzeitig .endentscheidungNichtigkeit ⟨2026, 12, 16⟩ ⟨2027, 2, 16⟩ = .ja ∧
    rechtsmittelRechtzeitig .endentscheidungNichtigkeit ⟨2026, 12, 16⟩ ⟨2027, 2, 17⟩ = .offen ∧
    rechtsmittelRechtzeitig .endentscheidungNichtigkeit ⟨2026, 12, 16⟩ ⟨2027, 3, 2⟩ = .offen ∧
    rechtsmittelRechtzeitig .endentscheidungNichtigkeit ⟨2026, 12, 16⟩ ⟨2027, 3, 3⟩ = .nein ∧
    rechtsmittelRechtzeitig .kostenNichtigkeit ⟨2027, 7, 20⟩ ⟨2027, 8, 3⟩ = .ja ∧
    rechtsmittelRechtzeitig .kostenNichtigkeit ⟨2027, 7, 20⟩ ⟨2027, 8, 31⟩ = .offen ∧
    rechtsmittelRechtzeitig .kostenNichtigkeit ⟨2027, 7, 20⟩ ⟨2027, 9, 1⟩ = .nein ∧
    rechtsmittelRechtzeitig .kostenNichtigkeit ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    rechtsmittelRechtzeitig .kostenNichtigkeit ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    rechtsmittelRechtzeitig .aufhebungsbeschlussBerufungOLG ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .ja ∧
    rechtsmittelRechtzeitig .aufhebungsbeschlussBerufungOLG ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein := by decide +kernel

/-- Vor der Zustellung, vor 2014, ohne Frist und im Frühjahr 2020 offen. -/
theorem frist_offen_beispiele :
    rechtsmittelRechtzeitig .beschlussRechtsabteilung ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = .offen ∧
    rechtsmittelRechtzeitig .beschlussRechtsabteilung ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ = .ja ∧
    rechtsmittelRechtzeitig .verfahrensbeschlussNichtigkeit ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ = .offen ∧
    rechtsmittelRechtzeitig .beschlussRechtsabteilung ⟨2013, 12, 31⟩ ⟨2014, 1, 7⟩ = .offen ∧
    rechtsmittelRechtzeitig .beschlussRechtsabteilung ⟨2014, 1, 1⟩ ⟨2014, 1, 7⟩ = .ja ∧
    rechtsmittelRechtzeitig .kostenNichtigkeit ⟨2020, 3, 5⟩ ⟨2020, 3, 6⟩ = .ja ∧
    rechtsmittelRechtzeitig .kostenNichtigkeit ⟨2020, 3, 9⟩ ⟨2020, 3, 10⟩ = .offen ∧
    rechtsmittelRechtzeitig .kostenNichtigkeit ⟨2020, 4, 30⟩ ⟨2020, 5, 4⟩ = .offen ∧
    rechtsmittelRechtzeitig .kostenNichtigkeit ⟨2020, 5, 1⟩ ⟨2020, 5, 5⟩ = .ja ∧
    rechtsmittelRechtzeitig .kostenNichtigkeit ⟨2020, 5, 4⟩ ⟨2020, 5, 5⟩ = .ja ∧
    kosten .widerspruch = .jedeSelbst ∧ kosten .rekursGegenRechtsabteilung = .jedeSelbst ∧ kosten .nichtigkeit = .nachErfolg := by
  decide +kernel

private def fremd : Einsichtsfall where
  beteiligt := false
  markeBesteht := false
  zustimmungDerBeteiligten := .nein
  rechtlichesInteresse := .nein
  ausgenommen := .nein

theorem markenakten_einsicht_beispiele :
    einsichtNach50 .anmeldedaten fremd = .ja ∧ einsichtNach50 .internerTeil { fremd with beteiligt := true } = .nein ∧
    einsichtNach50 .geschaeftsstueck fremd = .nein ∧ einsichtNach50 .geschaeftsstueck { fremd with beteiligt := true } = .ja ∧
    einsichtNach50 .geschaeftsstueck { fremd with markeBesteht := true } = .ja ∧
    einsichtNach50 .geschaeftsstueck { fremd with zustimmungDerBeteiligten := .ja } = .ja ∧
    einsichtNach50 .geschaeftsstueck { fremd with rechtlichesInteresse := .ja } = .ja ∧
    einsichtNach50 .geschaeftsstueck { fremd with rechtlichesInteresse := .offen } = .offen ∧
    einsichtNach50 .geschaeftsstueck { fremd with beteiligt := true, ausgenommen := .ja } = .nein := by decide

end AustrianLawLean.MarkSchG.Verfahren
