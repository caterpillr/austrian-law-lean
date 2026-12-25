import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Aufschub der Räumungsexekution, Ausmietungsschaden und Verfahren (§§ 35, 36, 37, 38, 39, 40 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): § 35 (`NOR12032525`), § 36 (`NOR12032526`), § 37 (`NOR40273696`), § 38 (`NOR12040722`), § 39 (`NOR40047046`), § 40 (`NOR12040790`).

Zitate:
* **§ 35 MRG:**
  * § 35 Abs 1 Satz 1: „Ist ein Mieter, dem rechtskräftig gekündigt worden ist, im Fall der zwangsweisen Räumung der Wohnung oder eines Wohnraumes der Obdachlosigkeit ausgesetzt, so ist auf seinen Antrag die Räumungsexekution aufzuschieben (§ 42 EO), wenn die Aufschiebung dem betreibenden Vermieter nach Lage der Verhältnisse zugemutet werden kann.“
  * § 35 Abs 1 Satz 2: „Die so bewilligte Verlängerung der Räumungsfrist soll drei Monate nicht übersteigen.“
  * § 35 Abs 1 Satz 3: „Bei besonders berücksichtigungswürdigen Umständen darf darüber hinaus ein weiterer Aufschub, jedoch höchstens zweimal und jeweils nicht länger als um drei Monate, bewilligt werden.“
  * § 35 Abs 1 Satz 4: „Wurde bereits im Urteil eine Verlängerung der Räumungsfrist nach § 34 Abs. 1 bewilligt, so darf eine weitere Verlängerung der Räumungsfrist nur bei Vorliegen besonders berücksichtigungswürdiger Umstände bewilligt werden, und es darf die Gesamtdauer der so bewilligten Räumungsaufschübe ein Jahr nicht übersteigen.“
  * § 35 Abs 1 Satz 5: „Während der Dauer eines Aufschubes gilt der § 34 Abs. 2.“
  * § 35 Abs 2: „Setzt der Mieter nach der Bewilligung des Aufschubes der Räumungsexekution einen neuen Kündigungsgrund, so ist auf Antrag des Vermieters nach Einvernehmung des Mieters (§ 56 EO) die Aufschiebung zu widerrufen und, wenn die ursprüngliche Räumungsfrist bereits abgelaufen ist, eine neue Räumungsfrist zu bestimmen, die auf das zur freiwilligen Räumung unbedingt erforderliche Maß zu beschränken ist.“
  * § 35 Abs 3: „Im Verfahren über die Aufschiebung der Räumungsexekution findet ein Kostenersatz zwischen den Parteien nicht statt.“
* **§ 36 MRG:**
  * § 36: „Der Vermieter, der aus Gründen des § 30 Abs. 2 Z 8, 9, 10, 11, 14, 15 oder 16, ebenso der Vermieter, der auf Grund einer Kündigung nach § 30 Abs. 2 Z 13 wegen des Eintritts eines bestimmten Bedarfes einen gerichtlichen Exekutionstitel auf Räumung des Mietgegenstandes erwirkt hat, der den Mietgegenstand aber nach dessen Räumung entweder gar nicht oder anderweitig verwertet, ohne durch eine mittlerweile eingetretene Änderung der Verhältnisse dazu veranlaßt zu sein, hat dem so ausgemieteten Mieter den durch die Ausmietung tatsächlich erlittenen Schaden zu ersetzen.“
* **§ 37 MRG:**
  * § 37 Abs 1 Satz 1: „Über die Anträge in den im folgenden genannten Angelegenheiten entscheidet das für Zivilrechtssachen zuständige Bezirksgericht, in dessen Sprengel das Miethaus gelegen ist:“
  * § 37 Abs 1 Z 1: „Anerkennung als Hauptmieter (§ 2 Abs. 3);“
  * § 37 Abs 1 Z 2: „Durchführung von Erhaltungs- oder Verbesserungsarbeiten (§§ 3, 4 und 6);“
  * § 37 Abs 1 Z 3: „Durchsetzung der Anbotspflicht (§ 5 Abs. 2);“
  * § 37 Abs 1 Z 4: „Durchsetzung des Anspruchs auf Wiederherstellung (§ 7);“
  * § 37 Abs 1 Z 5: „Duldung von Eingriffen in das Mietrecht zur Durchführung von Erhaltungs-, Verbesserungs-, Änderungs- und Errichtungsarbeiten einschließlich des Anspruches auf angemessene Entschädigung (§ 8 Abs. 2 und 3 und § 18c Abs. 2);“
  * § 37 Abs 1 Z 6: „Veränderung (Verbesserung) des Mietgegenstandes (§ 9) sowie Feststellung der Höhe und Ersatz von Aufwendungen auf eine Wohnung (§ 10);“
  * § 37 Abs 1 Z 7: „Wohnungstausch (§ 13);“
  * § 37 Abs 1 Z 8: „Angemessenheit des vereinbarten oder begehrten Hauptmietzinses (§§ 12a, 16, 43, 44, 45, 46, 46a, 46c), Untermietzinses (§ 26) und Anrechnung von Dienstleistungen auf den Hauptmietzins (§ 28);“
  * § 37 Abs 1 Z 8a: „Aufgliederung eines Pauschalmietzinses (§ 15 Abs. 4);“
  * § 37 Abs 1 Z 8b: „Höhe des rückforderbaren Kautionsbetrags (§ 16b Abs. 2);“
  * § 37 Abs 1 Z 9: „Verteilung der Gesamtkosten und Anteil eines Mietgegenstandes an den Gesamtkosten (§ 17);“
  * § 37 Abs 1 Z 10: „Erhöhung der Hauptmietzinse (§§ 18, 18a, 18b, 19) sowie Höhe und Zuordnung der Kosten von Baumaßnahmen gemäß § 18c (§ 18c Abs. 4);“
  * § 37 Abs 1 Z 11: „Legung der Abrechnungen (§ 20 Abs. 3 und 4, § 21 Abs. 5, § 24 Abs. 3, § 45 Abs. 2) Vorlage und Kopie des Energieausweises (§ 20 Abs. 5);“
  * § 37 Abs 1 Z 12: „Betriebskosten und laufende öffentliche Abgaben, Auslagen für die Verwaltung, Aufwendungen für die Hausbetreuung, besondere Aufwendungen (§§ 21 bis 24);“
  * § 37 Abs 1 Z 12a: „Entgelt für mitvermietete Einrichtungsgegenstände und sonstige Leistungen (§ 25);“
  * § 37 Abs 1 Z 13: „Angemessenheit des Erhaltungs- und Verbesserungsbeitrags und Rückzahlung sowie Bekanntgabe der Erhaltungs- und Verbesserungsarbeiten (§ 45);“
  * § 37 Abs 1 Z 14: „Rückzahlungen von verbotenen Leistungen und Entgelten (§ 27).“
  * § 37 Abs 2: „Liegen im Falle eines Wohnungstausches (Abs. 1 Z 7, § 13) die Miethäuser in den Sprengeln verschiedener Bezirksgerichte, so ist, sofern der Antrag gemeinsam bei einem der Bezirksgerichte gestellt wird, dieses, sonst das zuerst angerufene der beiden Bezirksgerichte zuständig.“
  * § 37 Abs 2a: „Gilt der Verteilungsschlüssel für die Gesamtkosten des Hauses (§ 17 Abs. 1) gemäß § 32 Abs. 1 zweiter Satz WEG 2002 auch für die Miteigentümer der Liegenschaft, so stehen jedem dieser Miteigentümer in den im Abs. 1 Z 9 angeführten Angelegenheiten die im Abs. 3 und 4 genannten Rechte und Pflichten in gleicher Weise wie einem Hauptmieter zu.“
  * § 37 Abs 3 Satz 1: „Für das Verfahren über die in Abs. 1 genannten Angelegenheiten gelten die allgemeinen Bestimmungen über das gerichtliche Verfahren in Rechtsangelegenheiten außer Streitsachen mit folgenden Besonderheiten:“
  * § 37 Abs 3 Z 1: „Kommt auf einer Seite mehr als sechs Personen Parteistellung zu, so kann im verfahrenseinleitenden Antrag die namentliche Nennung dieser Personen durch die allgemeine Bezeichnung ihrer Rechtsstellung und die Vorlage eines Verzeichnisses dieser Personen ersetzt werden.“
  * § 37 Abs 3 Z 2: „In einem Verfahren, das von einem oder mehreren Hauptmietern des Hauses gegen den oder die Vermieter eingeleitet wird, ist der verfahrenseinleitende Antrag auch jenen anderen Hauptmietern des Hauses zuzustellen, deren Interessen durch eine stattgebende Entscheidung darüber unmittelbar berührt werden könnten; diesen Hauptmietern ist Gelegenheit zur Teilnahme am Verfahren zu geben, wofür es genügt, wenn sie zu einem Zeitpunkt, zu dem dies noch zulässig ist, Sachvorbringen erstatten können.“
  * § 37 Abs 3 Z 3: „In einem Verfahren, das vom Vermieter gegen Hauptmieter des Hauses eingeleitet wird, kommt auch jenen anderen Hauptmietern des Hauses Parteistellung zu, deren Interessen durch eine stattgebende Entscheidung über den Antrag unmittelbar berührt werden könnten.“
  * § 37 Abs 3 Z 4 Satz 1: „Die Zustellung an die anderen, in ihren Interessen unmittelbar berührten Hauptmieter des Hauses nach Z 2 kann durch Anschlag an einer für alle Hausbewohner deutlich sichtbaren Stelle des Hauses (bei mehreren Stiegenhäusern an einer entsprechenden Mehrzahl solcher Stellen) vorgenommen werden.“
  * § 37 Abs 3 Z 4 Satz 2: „Der Anschlag darf frühestens nach 30 Tagen abgenommen werden.“
  * § 37 Abs 3 Z 4 Satz 3: „Die Zustellung des verfahrenseinleitenden Antrags gilt mit Ablauf dieser Frist als vollzogen, spätere Zustellungen hingegen schon mit dem Anschlag.“
  * § 37 Abs 3 Z 4 Satz 4: „Die Gültigkeit der Zustellung wird dadurch, dass der Anschlag noch vor Ablauf dieser Frist abgerissen oder beschädigt wurde, nicht berührt.“
  * § 37 Abs 3 Z 5: „Kommt in einem Verfahren nach Z 3 mehr als sechs Hauptmietern Parteistellung zu, so kann die Zustellung an diese Hauptmieter durch Anschlag nach Z 4 und damit verbundene individuelle Zustellung an einen dieser Hauptmieter, der vom Gericht zu bestimmen ist, vorgenommen werden.“
  * § 37 Abs 3 Z 6 Satz 1: „Mehreren Parteien, die durch einen gemeinsamen Antrag ein Verfahren eingeleitet haben, ist nur einmal zuzustellen, und zwar zu Handen des von ihnen namhaft gemachten Vertreters oder Zustellungsbevollmächtigten, sonst zu Handen der im Antrag zuerst genannten Partei.“
  * § 37 Abs 3 Z 6 Satz 2: „Überdies kann das Gericht für namentlich bestimmte Parteien, deren Interessen nicht offenbar widerstreiten, jederzeit auch von Amts wegen einen gemeinsamen Zustellungsbevollmächtigten bestellen; § 97 ZPO ist darauf entsprechend anzuwenden.“
  * § 37 Abs 3 Z 7: „Zustellungen an den oder die Vermieter können auch zu Handen des für das Haus bestellten Verwalters vorgenommen werden.“
  * § 37 Abs 3 Z 8: „Den für das Verfahren bestellten und dem Gericht ausgewiesenen Parteienvertretern ist jedenfalls zuzustellen.“
  * § 37 Abs 3 Z 9 Satz 1: „In erster und zweiter Instanz können die Parteien selbst vor Gericht handeln und sich durch jede Person vertreten lassen, die volljährig und geschäftsfähig ist und für die in keinem Bereich ein gerichtlicher Erwachsenenvertreter bestellt oder eine gewählte oder gesetzliche Erwachsenenvertretung oder Vorsorgevollmacht wirksam ist.“
  * § 37 Abs 3 Z 9 Satz 2: „In dritter Instanz müssen sich die Parteien entweder durch einen Rechtsanwalt oder Notar oder durch einen Interessenvertreter vertreten lassen.“
  * § 37 Abs 3 Z 9 Satz 3: „Interessenvertreter ist ein Funktionär oder Angestellter eines Vereins, zu dessen satzungsmäßigen Zwecken der Schutz und die Vertretung der Interessen der Vermieter oder der Mieter gehören und der sich regelmäßig mit der Beratung seiner Mitglieder in Mietangelegenheiten in mehr als zwei Bundesländern befasst; er ist zur Vertretung von Parteien in allen Instanzen befugt.“
  * § 37 Abs 3 Z 10: „Die Beweise sind in mündlicher Verhandlung vor dem erkennenden Gericht aufzunehmen, sofern nicht die Aufnahme eines Beweises durch einen ersuchten oder beauftragten Richter angeordnet wird.“
  * § 37 Abs 3 Z 11: „Jede Partei kann während des Verfahrens erster Instanz beantragen, dass ein im Verfahren strittiges Rechtsverhältnis oder Recht, von dessen Bestehen oder Nichtbestehen die Entscheidung über den Antrag ganz oder zum Teil abhängt, in dem über den Hauptantrag ergehenden Sachbeschluss (Z 13) oder in einem demselben vorausgehenden Zwischensachbeschluss festgestellt werde, sofern die Wirkung einer solchen Feststellungsentscheidung über jene der Entscheidung über den Hauptantrag hinausgeht und auch für die beantragte Feststellung das Verfahren nach § 37 zulässig ist.“
  * § 37 Abs 3 Z 12 Satz 1: „In den Fällen des § 25 Abs. 1 Z 1, 2 und 4 AußStrG wird das Verfahren nur unterbrochen, wenn der Unterbrechungsgrund bei einer Partei eintritt, der ungeachtet der Regelungen in Z 4 und 5 individuell zugestellt werden muss.“
  * § 37 Abs 3 Z 12 Satz 2: „Ein Verfahren kann, sofern dies zweckmäßig ist, mit einem anderen Verfahren nach Abs. 1, § 52 WEG 2002, § 22 WGG oder § 25 HeizKG verbunden werden.“
  * § 37 Abs 3 Z 13 Satz 1: „Die Entscheidung in der Sache ergeht mit Sachbeschluss.“
  * § 37 Abs 3 Z 13 Satz 2: „§ 44 AußStrG ist nicht anzuwenden.“
  * § 37 Abs 3 Z 14 Satz 1: „Im Rekursverfahren sind abweichend von § 49 AußStrG neu vorgebrachte Tatsachen und neu angebotene Beweismittel – außer zur Dartuung oder Widerlegung der geltend gemachten Rekursgründe – nicht zu berücksichtigen.“
  * § 37 Abs 3 Z 14 Satz 2: „§ 46 Abs. 3 und § 52 Abs. 2 letzter Halbsatz AußStrG sind nicht anzuwenden.“
  * § 37 Abs 3 Z 14 Satz 3: „§ 47 Abs. 1 AußStrG gilt mit der Maßgabe, dass auch die Vertretung durch einen Interessenvertreter eine mündliche Rekurserhebung ausschließt.“
  * § 37 Abs 3 Z 15 Satz 1: „Die Frist für den Rekurs gegen einen Sachbeschluss und für die Rekursbeantwortung hiezu beträgt abweichend von § 46 Abs. 1 und § 48 Abs. 2 AußStrG vier Wochen.“
  * § 37 Abs 3 Z 15 Satz 2: „Für die Zustellung eines Rekurses sind die Z 4 und 5 schon bei der Zustellung an mehr als zwei Hauptmieter anzuwenden.“
  * § 37 Abs 3 Z 16 Satz 1: „Für die Zulässigkeit des Revisionsrekurses gelten die §§ 62 bis 64 AußStrG mit der Maßgabe, dass die in Abs. 1 genannten Entscheidungsgegenstände rein vermögensrechtlicher Natur sind und dass die gemäß § 59 Abs. 2, § 62 Abs. 3 und 5 und § 63 Abs. 1 AußStrG maßgebliche Wertgrenze 10 000 Euro beträgt.“
  * § 37 Abs 3 Z 16 Satz 2: „Die Frist für den Revisionsrekurs oder die Zulassungsvorstellung gegen einen Sachbeschluss und für den Revisionsrekurs gegen einen Aufhebungsbeschluss (§ 64 AußStrG), mit dem ein Sachbeschluss aufgehoben wurde, sowie für die Revisionsrekursbeantwortung hiezu beträgt abweichend von § 63 Abs. 2, § 65 Abs. 1 und § 68 Abs. 1 AußStrG vier Wochen.“
  * § 37 Abs 3 Z 16 Satz 3: „Der Revisionsrekurs und die Revisionsrekursbeantwortung haben abweichend von § 65 Abs. 3 Z 5 und § 68 Abs. 1 AußStrG die Unterschrift eines Rechtsanwalts, eines Notars oder eines Interessenvertreters zu enthalten. Z 15 zweiter Satz gilt entsprechend.“
  * § 37 Abs 3 Z 17 Satz 1: „Die Verfahrenskosten einschließlich der Kosten der Vertretung durch einen Rechtsanwalt, Notar oder Interessenvertreter sind von den Parteien nach Billigkeit zu tragen, wofür zu berücksichtigen ist, in welchem Ausmaß die Parteien mit ihren Anträgen durchgedrungen sind, in wessen Interesse das Verfahren durchgeführt wurde, welcher nicht zweckentsprechende Verfahrensaufwand zumindest überwiegend durch das Verhalten einzelner Parteien verursacht wurde und ob eine Partei durch den Kostenersatz an eine Vielzahl von Verfahrensgegnern übermäßig belastet würde.“
  * § 37 Abs 3 Z 17 Satz 2: „Hat demnach eine durch einen Interessenvertreter vertretene Partei Anspruch auf Ersatz ihrer Vertretungskosten, so beträgt dieser 800 Euro für das Verfahren erster Instanz und jeweils 360 Euro für das Verfahren zweiter und dritter Instanz.“
  * § 37 Abs 3 Z 17 Satz 3: „Werden mehrere Parteien eines Verfahrens durch ein und denselben Interessenvertreter vertreten, so erhöht sich ihr gemeinschaftlicher Kostenersatzanspruch bei zwei gemeinsam vertretenen Personen um 10 vH, bei drei Personen um 15 vH, bei vier Personen um 20 vH und bei fünf oder mehr Personen um 25 vH.“
  * § 37 Abs 3 Z 18: „In den in Z 2 genannten Verfahren erstreckt sich die Rechtskraft von antragsstattgebenden Sachbeschlüssen über Feststellungsbegehren auf alle Hauptmieter, denen der verfahrenseinleitende Antrag nach Z 2 zugestellt wurde.“
  * § 37 Abs 3 Z 19: „Die Bestimmung des § 79 AußStrG ist nicht anzuwenden.“
  * § 37 Abs 3 Z 20 Satz 1: „Zur Sicherung von Ansprüchen, die gemäß Abs. 1 in einem Verfahren nach Abs. 3 geltend zu machen sind, kann das Gericht einstweilige Verfügungen nach der Exekutionsordnung erlassen.“
  * § 37 Abs 3 Z 20 Satz 2: „Soll die einstweilige Verfügung der Sicherung eines Anspruchs auf Durchführung von Erhaltungsarbeiten nach § 3 Abs. 3 Z 2 dienen, so kann ihre Bewilligung nicht von einer Sicherheitsleistung nach § 390 Abs. 2 der Exekutionsordnung abhängig gemacht werden.“
  * § 37 Abs 3 Z 20 Satz 3: „Wird ein Antrag auf Erlassung einer einstweiligen Verfügung bei Gericht gestellt, so kann ab diesem Zeitpunkt ein Verfahren vor der Gemeinde gemäß § 39 nicht mehr anhängig gemacht werden; für ein bereits vor der Gemeinde anhängiges Verfahren gilt § 40 Abs. 2 zweiter Satz sinngemäß.“
  * § 37 Abs 3 Z 20 Satz 4: „Der Antrag in der Hauptsache ist in diesen Fällen bei Gericht einzubringen.“
  * § 37 Abs 4: „Ergibt sich in einem Verfahren nach Abs. 1 ein Anspruch des antragstellenden Mieters auf Rückforderung oder Ersatz, so ist sein Gegner auch zur Zahlung des hienach zustehenden Betrages samt Zinsen binnen 14 Tagen bei Exekution zu verhalten.“
* **§ 38 MRG:**
  * § 38 Satz 1: „Das Gericht (die Gemeinde, § 39) hat vor der Entscheidung über einen Antrag auf“
  * § 38 Z 1: „Durchführung von Erhaltungs-, Verbesserungs- oder Wiederherstellungsarbeiten,“
  * § 38 Z 2: „Bewilligung eines erhöhten Hauptmietzinses oder“
  * § 38 Z 3 Satz 1: „Vornahme von Verbesserungen oder Änderungen am Mietgegenstand der für die Baulichkeit als Baubehörde zuständigen Gemeinde die Gelegenheit zu geben, binnen angemessener Frist zu den beantragten Arbeiten und den damit in Zusammenhang stehenden Fragen, wie im besonderen deren Notwendigkeit, Zweckmäßigkeit, Preisangemessenheit, Beeinträchtigung der äußeren Erscheinung des Hauses oder des Ausmaßes der Beeinträchtigung eines Mietgegenstandes, Stellung zu nehmen.“
  * § 38 Z 3 Satz 2: „Die Gemeinde kann auch einen Dritten zur Abgabe dieser Stellungnahme ermächtigen.“
* **§ 39 MRG:**
  * § 39 Abs 1: „Verfügt eine Gemeinde über einen in Mietangelegenheiten fachlich geschulten Beamten oder Angestellten und rechtfertigt die Anzahl der dort nach § 37 Abs. 1 anfallenden Verfahren die Betrauung der Gemeinde zum Zwecke der Entlastung des Gerichtes, so kann ein Verfahren nach § 37 Abs. 1 bei Gericht hinsichtlich der in der Gemeinde gelegenen Mietgegenstände nur eingeleitet werden, wenn die Sache vorher bei der Gemeinde anhängig gemacht worden ist.“
  * § 39 Abs 2: „Auf welche Gemeinden die im Abs. 1 genannten Voraussetzungen zutreffen, stellt der Bundesminister für Justiz gemeinsam mit dem Bundesminister für Inneres durch Kundmachung fest.“
  * § 39 Abs 3 Satz 1: „Die Gemeinde hat nach Vornahme der erforderlichen Ermittlungen, wenn der Versuch einer gütlichen Beilegung des Streites erfolglos geblieben ist, über den Antrag nach § 37 Abs. 1 zu entscheiden.“
  * § 39 Abs 3 Satz 2: „Auf das Verfahren sind die Regelungen der § 8 Abs. 1, § 10 Abs. 2, §§ 17, 25 bis 28, § 31 Abs. 1 bis 4 und §§ 32 bis 34 AußStrG sowie § 37 Abs. 2, Abs. 2a, Abs. 3 Z 1 bis 12 und 18 und Abs. 4 entsprechend anzuwenden; im Übrigen gilt für das Verfahren das Allgemeine Verwaltungsverfahrensgesetz 1991.“
  * § 39 Abs 4 Satz 1: „Die Entscheidung der Gemeinde kann durch kein Rechtsmittel angefochten werden.“
  * § 39 Abs 4 Satz 2: „Sie bildet, wenn die Frist zur Anrufung des Gerichtes nach § 40 Abs. 1 abgelaufen ist, einen Exekutionstitel im Sinn des § 1 der Exekutionsordnung.“
  * § 39 Abs 5: „Die im Verfahren vor der Gemeinde erforderlichen Schriften, die vor ihr abgeschlossenen Vergleiche sowie die von ihr ausgestellten Rechtskraftbestätigungen und Bescheinigungen gemäß § 40 Abs. 3 sind von den Stempel- und Rechtsgebühren befreit.“
* **§ 40 MRG:**
  * § 40 Abs 1 Satz 1: „Die Partei, die sich mit der Entscheidung der Gemeinde über den Antrag nach § 37 Abs. 1 nicht zufriedengibt, kann die Sache innerhalb von vier Wochen ab Zustellung der Entscheidung bei Gericht anhängig machen.“
  * § 40 Abs 1 Satz 2: „Durch die Anrufung des Gerichtes tritt die Entscheidung der Gemeinde außer Kraft.“
  * § 40 Abs 1 Satz 3: „Sie tritt jedoch wieder in Kraft, wenn der Antrag auf Entscheidung des Gerichtes zurückgezogen wird.“
  * § 40 Abs 1 Satz 4: „Die Entscheidung über einen Antrag auf Bewilligung der Wiedereinsetzung gegen den Ablauf der Anrufungsfrist obliegt dem Gericht; der Wiedereinsetzungsantrag ist unmittelbar bei Gericht einzubringen.“
  * § 40 Abs 2 Satz 1: „Das Gericht kann ferner von jeder Partei angerufen werden, wenn das Verfahren vor der Gemeinde nicht binnen drei Monaten zum Abschluß gelangt ist.“
  * § 40 Abs 2 Satz 2: „Sobald ein solches Begehren bei Gericht eingebracht wurde, hat die Gemeinde das Verfahren einzustellen.“
  * § 40 Abs 3 Satz 1: „Über den Tag, an dem das Verfahren bei der Gemeinde anhängig gemacht wurde, über den Inhalt der Entscheidung der Gemeinde oder, wenn es zu einer solchen nicht kommt, darüber, daß der Vergleichsversuch erfolglos geblieben ist, hat die Gemeinde der Partei auf Verlangen eine Bestätigung auszustellen.“
  * § 40 Abs 3 Satz 2: „Begehrt die Partei die Entscheidung des Gerichtes, so hat sie diesem die Bestätigung vorzulegen.“
  * § 40 Abs 3 Satz 3: „Die Gemeinde hat dem Gerichte auf Ersuchen die Akten zu übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 35 (9 Treffer), § 36 (0 Treffer), § 37 (470 Treffer), § 38 (1 Treffer), § 39 (23 Treffer), § 40 (28 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 35, OGH **RS0110190** (`ECLI:AT:OGH0002:1998:RS0110190`, 1Ob17/98a; 1998-06-09): »Ein Räumungsaufschub ist jedenfalls dann nicht zu bewilligen, wenn das Benützungsentgelt für die laufende Weiterbenützung des Bestandobjekts bis zur Räumung nicht geleistet wird.«
* § 39, OGH **RS0109931** (`ECLI:AT:OGH0002:1998:RS0109931`, 5Ob28/98y; 5Ob124/07g; 5Ob145/08x; 5Ob187/10a; 5Ob210/11k; 5Ob189/12y; 5Ob226/13s; 5Ob115/14v; 5Ob57/14i; 5Ob103/14d; 5Ob64/14v; 5Ob232/16b; 5Ob153/17m; 5Ob139/18d; 5Ob176/19x; 5Ob94/23v; 5Ob134/24b; 5Ob166/25k; 2026-03-12): »Der vor der Schlichtungsstelle vorgebrachte anspruchsbegründende Sachverhalt darf vor Gericht nicht erweitert werden.«

Auswahl: Je Paragraph wurden die ersten zehn Rechtssätze abgefragt (mehr Treffer gibt es bei § 35, § 37, § 39 und § 40; die
genaue Trefferzahl wurde nicht festgehalten). Die beiden oben stehenden sind in voller Länge gelesen; die übrigen wurden nur
im Anfang gelesen und gestrichen, weil sie Verfahrens-, Beweis- oder Einzelfragen des Außerstreitverfahrens betreffen, die das
Modell nicht abbildet. VwGH und VfGH wurden nicht abgefragt.

## Spannungen

**Wortlautfragen (nicht entschieden, das Modell folgt dem Wortlaut):**
* § 37 Abs 3 Z 4 Satz 3 lässt die Zustellung „mit Ablauf dieser Frist“ von 30 Tagen als vollzogen gelten; das Modell zählt 30 Tage
  ab dem Anschlag (`zustellungVollzogen`), ob der Anschlagstag mitzählt, sagt der Wortlaut nicht.
* Der Beginn der Zahlungsfrist von 14 Tagen in § 37 Abs 4 ist nicht genannt; das Modell nimmt ihn als Parameter
  (`zahlungsfristEnde`).
* **Fristende an einem freien Tag (§ 37 Abs 3 Z 15 und 16):** Rekurs, Revisionsrekurs, Zulassungsvorstellung und ihre Beantwortungen sind
  Fristen des Außerstreitverfahrens; nach § 23 Abs 1 AußStrG gilt die ZPO über Fristen (ausgenommen § 222) sinngemäß, also § 126 Abs 2
  ZPO: Ein Ende an Samstag, Sonntag, Feiertag oder Karfreitag rückt (`rechtsmittelfristEnde`; § 23 Abs 2 AußStrG: Notfristen).
* **§ 40 Abs 1 (Anrufung) und § 37 Abs 4 (Zahlung):** Bei beiden ist binnen der Frist zu handeln, aber der Wortlaut sagt nicht, ob sie
  verfahrensrechtlich (§ 126 Abs 2 ZPO) oder materiellrechtlich (§ 903 ABGB, Art 5 EuFrÜb) zu rechnen sind; die Wiedereinsetzung (§ 40
  Abs 1 Satz 4) spricht bei der Anrufung für das Erste, ist aber keine Entscheidung darüber. Beide Regeln rücken ein Ende an Samstag, Sonntag und
  Feiertag; sie gehen nur am Karfreitag auseinander (dort `offen`, solange seine Notifikation offen ist).
* § 35 Abs 1 Satz 2 ist eine Sollvorschrift („soll drei Monate nicht übersteigen“); `regelAufschubEingehalten` meldet nur, ob
  die Regel eingehalten ist, nicht, ob eine Überschreitung unzulässig wäre.
* § 40 Abs 2 Satz 1 („nicht binnen drei Monaten zum Abschluß gelangt“): das Modell lässt die Anrufung ab dem Tag nach dem
  Fristende zu (`anrufungWegenSaeumnis`).

## Befunde

* **Befund:** Rekurse gegen Sachbeschlüsse in Mietsachen, deren vier Wochen im Frühjahr 2020 noch liefen, hatten ab 1. Mai neu vier Wochen (`rechtsmittelfrist37_fruehjahr2020`).
* **Aufschub (§ 35):** Ohne drohende Obdachlosigkeit kein Aufschub (`aufschub_ohne_obdachlosigkeit_nein`); die Grenzen liegen bei
  drei Monaten, zwei weiteren Aufschüben und einem Jahr Gesamtdauer (`regel_aufschub_grenze`, `weiterer_aufschub_grenzen`,
  `nach_urteil_grenzen`); im Aufschubverfahren gibt es keinen Kostenersatz (`kostenersatz_faelle`).
* **Ausmietungsschaden (§ 36):** Die Gründe Z 8, 9, 10, 11, 14, 15, 16 und Z 13 mit Bedarfseintritt lösen die Pflicht aus
  (`ausmietung_grundfaelle`); war der Vermieter durch eine Änderung veranlasst, entfällt sie (`ausmietung_veranlasst`).
* **Zuständigkeit (§ 37):** alle 17 Angelegenheiten des Katalogs (`katalog_alle_genannten_ja`); die Grenzen sechs und zwei
  Personen (`personen_grenzen`); vier Wochen Rekursfrist mit Verschiebung (`rechtsmittelfrist_vier_wochen`); Kostenersatz 800 und 360 Euro mit
  Zuschlägen (`kostenersatz_betraege`, `zuschlag_stufen`, `zuschlag_nie_abnehmend`).
* **Gemeinde (§§ 38, 39, 40):** Gelegenheit zur Stellungnahme in drei Fällen (`stellungnahme_faelle`); kein Rechtsmittel gegen die
  Entscheidung der Gemeinde (`kein_rechtsmittel`); vier Wochen für die Anrufung (`anrufung_grenzen`), drei Monate bei Säumnis
  (`saeumnis_grenzen`).

**Annahmen:**

* Beträge in Cent; Fristen als Tageszahlen (vier Wochen als 28 Tage) oder nach der Monatsrechnung von `Grundlagen.Datum`; der Kalender
  (Feiertage, Karfreitag) ist Eingabe (`Grundlagen.Fristende.Fristkalender`).
* Besondere Umstände, Obdachlosigkeit und Zumutbarkeit sind Wertungen mit Voreinstellung `offen`.
* Vom Außerstreitverfahren (AußStrG) und von der Exekutionsordnung modelliert das Modul nur, was in § 37 selbst steht.

## Mutationstest

Nachlauf 25. Dezember 2026 (Fristen im Frühjahr 2020, nur die geänderten Definitionen, `-j 1`): `rechtsmittelfristEnde`: 8 Mutanten, 7 gültig, 7 getötet, 0 überlebt, 1 ungültig.

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 170 Mutanten, 163 gültig, 163 getötet, 7 ungültig. Ein gezielter Mutant an `zustaendigesGericht`
(ohne gültigen Mutanten) scheitert.

## Nicht modelliert


* @nicht-modelliert p35/abs1/satz5: Verweis auf § 34 Abs 2 (Fortgeltung der Rechte und Pflichten während des Aufschubs): bloßer Verweis ohne Zahl
* @nicht-modelliert p37/abs2a: Miteigentümer haben in den Angelegenheiten der Z 9 die Rechte und Pflichten eines Hauptmieters: Gleichstellung ohne Zahl, Frist oder Betrag
* @nicht-modelliert p37/abs3/satz1: Einleitungssatz: Es gelten die allgemeinen Bestimmungen des Außerstreitverfahrens mit den Besonderheiten der Z 1 bis 20; er enthält selbst keine Zahl
* @nicht-modelliert p37/abs3/z2: Zustellung des Antrags an andere Hauptmieter mit Gelegenheit zur Teilnahme: Verfahrensvorschrift ohne Zahl, Frist oder Betrag
* @nicht-modelliert p37/abs3/z3: Parteistellung anderer, unmittelbar berührter Hauptmieter: Verfahrensvorschrift ohne Zahl
* @nicht-modelliert p37/abs3/z4/satz1: Zulässigkeit der Zustellung durch Anschlag im Haus: Verfahrensvorschrift ohne Zahl; die Frist des Anschlags steht in Satz 2 und 3
* @nicht-modelliert p37/abs3/z4/satz4: Gültigkeit der Zustellung trotz vorzeitigen Abreißens oder Beschädigens des Anschlags: Verfahrensvorschrift ohne Zahl
* @nicht-modelliert p37/abs3/z6/satz1: Zustellung bei gemeinsamem Antrag an den Vertreter oder die zuerst genannte Partei: Verfahrensvorschrift ohne Zahl
* @nicht-modelliert p37/abs3/z6/satz2: gemeinsamer Zustellungsbevollmächtigter von Amts wegen samt Verweis auf § 97 ZPO: Verfahrensvorschrift ohne Zahl
* @nicht-modelliert p37/abs3/z7: Zustellung an den Verwalter des Hauses: Verfahrensvorschrift ohne Zahl
* @nicht-modelliert p37/abs3/z8: Zustellung an die ausgewiesenen Parteienvertreter: Verfahrensvorschrift ohne Zahl
* @nicht-modelliert p37/abs3/z10: Beweisaufnahme in mündlicher Verhandlung vor dem erkennenden Gericht: Verfahrensvorschrift ohne Zahl
* @nicht-modelliert p37/abs3/z11: Antrag auf Zwischenfeststellung eines strittigen Rechtsverhältnisses: Verfahrensvorschrift ohne Zahl, Frist oder Betrag
* @nicht-modelliert p37/abs3/z12/satz1: Verfahrensunterbrechung nur bei Eintritt des Grundes bei individuell zugestellten Parteien samt Verweis auf § 25 AußStrG: Verfahrensvorschrift ohne Zahl
* @nicht-modelliert p37/abs3/z12/satz2: Verbindung mit anderen Verfahren, sofern zweckmäßig: Ermessen ohne Zahl
* @nicht-modelliert p37/abs3/z13/satz1: Die Entscheidung in der Sache ergeht mit Sachbeschluss: Form der Entscheidung ohne Zahl
* @nicht-modelliert p37/abs3/z13/satz2: Ausschluss des § 44 AußStrG: bloßer Verweis auf ein anderes Gesetz
* @nicht-modelliert p37/abs3/z14/satz1: Neuerungsverbot im Rekursverfahren: Verfahrensvorschrift ohne Zahl, Frist oder Betrag
* @nicht-modelliert p37/abs3/z14/satz2: Ausschluss von § 46 Abs 3 und § 52 Abs 2 AußStrG: bloßer Verweis auf ein anderes Gesetz
* @nicht-modelliert p37/abs3/z14/satz3: mündliche Rekurserhebung bei Vertretung durch einen Interessenvertreter ausgeschlossen, samt Verweis auf § 47 AußStrG: Verfahrensvorschrift ohne Zahl
* @nicht-modelliert p37/abs3/z16/satz3: Unterschrift eines Rechtsanwalts, Notars oder Interessenvertreters auf dem Revisionsrekurs samt Verweis auf das AußStrG: Formvorschrift ohne Zahl
* @nicht-modelliert p37/abs3/z17/satz1: Kostentragung nach Billigkeit unter vier Gesichtspunkten: Ermessen ohne Zahl; die Beträge stehen in Satz 2 und 3
* @nicht-modelliert p37/abs3/z18: Rechtskrafterstreckung antragsstattgebender Sachbeschlüsse auf alle Hauptmieter, denen der Antrag zugestellt wurde: Wirkung der Rechtskraft ohne Zahl
* @nicht-modelliert p37/abs3/z19: Ausschluss des § 79 AußStrG: bloßer Verweis auf ein anderes Gesetz
* @nicht-modelliert p37/abs3/z20/satz1: Einstweilige Verfügungen nach der Exekutionsordnung zur Sicherung von Ansprüchen: Verweis auf die Exekutionsordnung ohne Zahl
* @nicht-modelliert p37/abs3/z20/satz2: Keine Sicherheitsleistung nach § 390 Abs 2 EO bei Sicherung eines Anspruchs auf Erhaltungsarbeiten: Verweis auf die Exekutionsordnung ohne Zahl
* @nicht-modelliert p37/abs3/z20/satz4: Der Antrag in der Hauptsache ist bei Gericht einzubringen: Zuständigkeit ohne Zahl
* @nicht-modelliert p38/z3/satz2: Die Gemeinde kann einen Dritten zur Stellungnahme ermächtigen: Befugnis ohne Zahl, Frist oder Betrag
* @nicht-modelliert p39/abs2: Feststellung der betrauten Gemeinden durch Kundmachung der Bundesminister: Verwaltungsakt ohne Rechenwert (die Betrauung ist die Eingabe `gemeindeBetraut`)
* @nicht-modelliert p39/abs3/satz1: Die Gemeinde entscheidet nach Ermittlungen und erfolglosem Vergleichsversuch: Verfahrensvorschrift ohne Zahl
* @nicht-modelliert p39/abs3/satz2: Verweis auf Bestimmungen des AußStrG, des § 37 und des AVG: bloßer Verweis auf andere Gesetze
* @nicht-modelliert p39/abs5: Befreiung von Stempel- und Rechtsgebühren: Befreiung ohne Betrag
* @nicht-modelliert p40/abs1/satz4: Wiedereinsetzung gegen den Ablauf der Anrufungsfrist beim Gericht: Verfahrenszuständigkeit ohne Zahl
* @nicht-modelliert p40/abs3/satz1: Bestätigung der Gemeinde über Anhängigkeit, Entscheidung oder erfolglosen Vergleich auf Verlangen: Pflicht ohne Zahl, Frist oder Betrag
* @nicht-modelliert p40/abs3/satz2: Vorlage der Bestätigung bei Gericht: Verfahrensvorschrift ohne Zahl
* @nicht-modelliert p40/abs3/satz3: Übermittlung der Akten an das Gericht auf Ersuchen: Verfahrensvorschrift ohne Zahl

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35, 36, 37, 38, 39, 40 MRG (Aufschub der Räumung, Ausmietungsschaden, Zuständigkeit und Verfahren, Gemeinde), OGH RS0110190, RS0109931 | `weiterer_aufschub_grenzen`, `ausmietung_grundfaelle`, `katalog_alle_genannten_ja`, `kostenersatz_betraege`, `rechtsmittelfrist_vier_wochen`, `exekutionstitel_faelle`, `saeumnis_grenzen`

namespace AustrianLawLean.MRG.Verfahren

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (unterbrochen unterbrochenBis)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)

/-! ## § 35: Aufschub der Räumungsexekution -/

/-- § 35 Abs 1 Satz 1: Der Aufschub der Räumungsexekution setzt drohende Obdachlosigkeit des rechtskräftig
    gekündigten Mieters voraus und dass dem betreibenden Vermieter die Aufschiebung nach Lage der Verhältnisse zugemutet
    werden kann. Beide sind Wertungen mit Voreinstellung `offen`.
    @key p35/abs1/satz1 -/
def aufschubZulaessig (obdachlosigkeitDroht zumutbar : Wertung) : Wertung := Wertung.und obdachlosigkeitDroht zumutbar

/-- § 35 Abs 1 Satz 2: Die bewilligte Verlängerung soll drei Monate nicht übersteigen (Sollvorschrift).
    @key p35/abs1/satz2 -/
def regelAufschubEingehalten (monate : Nat) : Bool := monate ≤ 3

/-- § 35 Abs 1 Satz 3: Ein weiterer Aufschub ist bei besonders berücksichtigungswürdigen Umständen höchstens zweimal und
    jeweils nicht länger als drei Monate zulässig. `weitereBisher` ist die Zahl der schon bewilligten weiteren Aufschübe.
    @key p35/abs1/satz3 -/
def weitererAufschub (weitereBisher monate : Nat) (besondersWuerdig : Wertung) : Wertung :=
  if 2 ≤ weitereBisher ∨ 3 < monate then .nein else besondersWuerdig

/-- § 35 Abs 1 Satz 4: War schon im Urteil eine Verlängerung nach § 34 Abs 1 bewilligt, ist eine weitere nur bei besonders
    berücksichtigungswürdigen Umständen zulässig, und die Gesamtdauer der Aufschübe darf ein Jahr nicht übersteigen.
    @key p35/abs1/satz4 -/
def weitererAufschubNachUrteil (gesamtMonate : Nat) (besondersWuerdig : Wertung) : Wertung :=
  if 12 < gesamtMonate then .nein else besondersWuerdig

/-- § 35 Abs 2: Auf Antrag des Vermieters nach Einvernehmung des Mieters ist die Aufschiebung zu widerrufen, wenn
    der Mieter nach der Bewilligung einen neuen Kündigungsgrund setzt. Die neue Räumungsfrist ist auf das zur freiwilligen
    Räumung unbedingt erforderliche Maß zu beschränken (eine Wertung ohne Zahl, hier nicht berechnet).
    @key p35/abs2 -/
def aufschubWiderrufen (neuerKuendigungsgrund antragVermieter mieterGehoert : Bool) : Bool :=
  neuerKuendigungsgrund && antragVermieter && mieterGehoert

/-- Art des Verfahrens (für den Kostenersatz nach § 35 Abs 3). -/
inductive Verfahrensart
  /-- Verfahren über die Aufschiebung der Räumungsexekution. -/
  | aufschubRaeumung
  /-- Jedes andere Verfahren. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 35 Abs 3: Im Aufschubverfahren findet kein Kostenersatz zwischen den Parteien statt. Für andere Verfahren sagt
    die Bestimmung nichts (`offen`). Die Antwort `ja` heißt: Kostenersatz findet statt.
    @key p35/abs3 -/
def kostenersatzZwischenParteien : Verfahrensart → Wertung
  | .aufschubRaeumung => .nein
  | .anderes => .offen

theorem aufschub_ohne_obdachlosigkeit_nein (z : Wertung) : aufschubZulaessig .nein z = .nein := by
  simp [aufschubZulaessig, Wertung.und]

theorem aufschub_alles_ja : aufschubZulaessig .ja .ja = .ja := rfl

theorem aufschub_offen : aufschubZulaessig .ja .offen = .offen := rfl

theorem regel_aufschub_grenze : regelAufschubEingehalten 3 = true ∧ regelAufschubEingehalten 4 = false := by decide

theorem weiterer_aufschub_grenzen (b : Wertung) :
    weitererAufschub 1 3 b = b ∧ weitererAufschub 2 3 b = .nein ∧ weitererAufschub 0 4 b = .nein ∧
    weitererAufschub 0 3 b = b := by
  simp [weitererAufschub]

theorem weiterer_aufschub_ohne_umstaende : weitererAufschub 0 3 .nein = .nein := rfl

theorem nach_urteil_grenzen (b : Wertung) :
    weitererAufschubNachUrteil 12 b = b ∧ weitererAufschubNachUrteil 13 b = .nein := by
  simp [weitererAufschubNachUrteil]

theorem aufschub_widerruf_braucht_alles :
    aufschubWiderrufen true true true = true ∧ aufschubWiderrufen false true true = false ∧
    aufschubWiderrufen true false true = false ∧ aufschubWiderrufen true true false = false := by decide

theorem kostenersatz_faelle :
    kostenersatzZwischenParteien .aufschubRaeumung = .nein ∧ kostenersatzZwischenParteien .anderes = .offen := by decide

/-! ## § 36: Ausmietungsschaden -/

/-- § 36: Ersatzpflicht des Vermieters, der aus den Gründen des § 30 Abs 2 Z 8, 9, 10, 11, 14, 15, 16 (oder Z 13 wegen
    Eintritts eines bestimmten Bedarfs) einen Räumungstitel erwirkt und den Mietgegenstand nach der Räumung nicht oder
    anderweitig verwertet, ohne durch eine Änderung der Verhältnisse dazu veranlasst zu sein. Sind die Voraussetzungen
    nicht beisammen, schweigt die Bestimmung (`offen`); war der Vermieter durch eine Änderung veranlasst (`ja`), besteht
    die Pflicht nicht (`nein`).
    @key p36/t1 -/
def ausmietungErsatzpflicht (grund : Nat) (bedarfEingetretenBeiZ13 titelErwirkt nichtOderAnderweitigVerwertet : Bool)
    (durchAenderungVeranlasst : Wertung) : Wertung :=
  let grundPasst := grund = 8 ∨ grund = 9 ∨ grund = 10 ∨ grund = 11 ∨ grund = 14 ∨ grund = 15 ∨ grund = 16 ∨
    (grund = 13 ∧ bedarfEingetretenBeiZ13 = true)
  if grundPasst ∧ titelErwirkt = true ∧ nichtOderAnderweitigVerwertet = true then Wertung.nicht durchAenderungVeranlasst
  else .offen

theorem ausmietung_grundfaelle :
    ausmietungErsatzpflicht 8 false true true .nein = .ja ∧ ausmietungErsatzpflicht 9 false true true .nein = .ja ∧
    ausmietungErsatzpflicht 10 false true true .nein = .ja ∧ ausmietungErsatzpflicht 11 false true true .nein = .ja ∧
    ausmietungErsatzpflicht 14 false true true .nein = .ja ∧ ausmietungErsatzpflicht 15 false true true .nein = .ja ∧
    ausmietungErsatzpflicht 16 false true true .nein = .ja ∧ ausmietungErsatzpflicht 13 true true true .nein = .ja ∧
    ausmietungErsatzpflicht 13 false true true .nein = .offen ∧ ausmietungErsatzpflicht 12 false true true .nein = .offen := by
  decide

theorem ausmietung_ohne_titel_oder_verwertung :
    ausmietungErsatzpflicht 8 false false true .nein = .offen ∧ ausmietungErsatzpflicht 8 false true false .nein = .offen := by
  decide

theorem ausmietung_veranlasst :
    ausmietungErsatzpflicht 8 false true true .ja = .nein ∧ ausmietungErsatzpflicht 8 false true true .offen = .offen := by
  decide

/-! ## § 37: Zuständigkeit und Verfahren -/

/-- Die Angelegenheiten des § 37 Abs 1 (je Ziffer eine). -/
inductive Angelegenheit
  /-- Z 1: Anerkennung als Hauptmieter (§ 2 Abs 3). -/
  | anerkennungHauptmieter
  /-- Z 2: Durchführung von Erhaltungs- oder Verbesserungsarbeiten (§§ 3, 4, 6). -/
  | erhaltungVerbesserung
  /-- Z 3: Durchsetzung der Anbotspflicht (§ 5 Abs 2). -/
  | anbotspflicht
  /-- Z 4: Wiederherstellung (§ 7). -/
  | wiederherstellung
  /-- Z 5: Duldung von Eingriffen samt Entschädigung (§ 8 Abs 2 und 3, § 18c Abs 2). -/
  | duldung
  /-- Z 6: Veränderung des Mietgegenstandes und Aufwendungen (§§ 9, 10). -/
  | veraenderung
  /-- Z 7: Wohnungstausch (§ 13). -/
  | wohnungstausch
  /-- Z 8: Angemessenheit von Haupt- und Untermietzins, Dienstleistungen (§§ 12a, 16, 26, 28, 43 bis 46c). -/
  | angemessenheitMietzins
  /-- Z 8a: Aufgliederung eines Pauschalmietzinses (§ 15 Abs 4). -/
  | aufgliederungPauschalmietzins
  /-- Z 8b: Höhe des rückforderbaren Kautionsbetrags (§ 16b Abs 2). -/
  | kaution
  /-- Z 9: Verteilung der Gesamtkosten (§ 17). -/
  | kostenverteilung
  /-- Z 10: Erhöhung der Hauptmietzinse (§§ 18, 18a, 18b, 19, 18c Abs 4). -/
  | erhoehungHauptmietzins
  /-- Z 11: Legung der Abrechnungen, Energieausweis. -/
  | abrechnung
  /-- Z 12: Betriebskosten, Abgaben, Verwaltung, Hausbetreuung (§§ 21 bis 24). -/
  | betriebskosten
  /-- Z 12a: Entgelt für Einrichtungsgegenstände und sonstige Leistungen (§ 25). -/
  | entgeltEinrichtung
  /-- Z 13: Erhaltungs- und Verbesserungsbeitrag (§ 45). -/
  | erhaltungsbeitrag
  /-- Z 14: Rückzahlung verbotener Leistungen (§ 27). -/
  | rueckzahlungVerboten
  /-- Jede andere Angelegenheit. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 37 Abs 1: Über die genannten Angelegenheiten entscheidet das Bezirksgericht, in dessen Sprengel das Miethaus liegt
    (`ja`: unter den Angelegenheiten des Katalogs). Für jede andere Angelegenheit trifft die Bestimmung keine Aussage
    (`offen`).
    @key p37/abs1/satz1 p37/abs1/z1 p37/abs1/z2 p37/abs1/z3 p37/abs1/z4 p37/abs1/z5 p37/abs1/z6 p37/abs1/z7
    @key p37/abs1/z8 p37/abs1/z8a p37/abs1/z8b p37/abs1/z9 p37/abs1/z10 p37/abs1/z11 p37/abs1/z12 p37/abs1/z12a
    @key p37/abs1/z13 p37/abs1/z14 -/
def imKatalog : Angelegenheit → Wertung
  | .sonstige => .offen
  | _ => .ja

/-- Gericht (§ 37 Abs 2). -/
inductive Gericht
  /-- Das erste Bezirksgericht. -/
  | erstes
  /-- Das zweite Bezirksgericht. -/
  | zweites
  deriving DecidableEq, Repr

/-- § 37 Abs 2: Liegen die Miethäuser beim Wohnungstausch in verschiedenen Sprengeln, ist bei gemeinsamem Antrag bei einem
    Gericht dieses zuständig, sonst das zuerst angerufene.
    @key p37/abs2 -/
def zustaendigesGericht (gemeinsamerAntragBei : Option Gericht) (zuerstAngerufen : Gericht) : Gericht :=
  gemeinsamerAntragBei.getD zuerstAngerufen

/-- § 37 Abs 3 Z 1: Bei mehr als sechs Personen auf einer Seite kann die namentliche Nennung durch die allgemeine
    Bezeichnung und ein Verzeichnis ersetzt werden.
    @key p37/abs3/z1 -/
def namentlicheNennungErsetzbar (personen : Nat) : Bool := 6 < personen

/-- § 37 Abs 3 Z 5: Bei mehr als sechs Hauptmietern kann die Zustellung durch Anschlag und individuelle Zustellung an
    einen vom Gericht bestimmten Hauptmieter erfolgen.
    @key p37/abs3/z5 -/
def anschlagMitEinzelzustellung (hauptmieter : Nat) : Bool := 6 < hauptmieter

/-- § 37 Abs 3 Z 15 Satz 2: Für die Zustellung eines Rekurses gilt Z 4 und 5 schon bei mehr als zwei Hauptmietern.
    @key p37/abs3/z15/satz2 -/
def anschlagBeiRekurs (hauptmieter : Nat) : Bool := 2 < hauptmieter

/-- § 37 Abs 3 Z 4 Satz 2 und 3: Der Anschlag darf frühestens nach 30 Tagen abgenommen werden. Die Zustellung des
    verfahrenseinleitenden Antrags gilt mit Ablauf dieser Frist als vollzogen, spätere Zustellungen schon mit dem Anschlag.
    @key p37/abs3/z4/satz2 p37/abs3/z4/satz3 -/
def zustellungVollzogen (verfahrenseinleitend : Bool) (anschlag : Datum) : Datum :=
  if verfahrenseinleitend then Datum.plusTage anschlag 30 else anschlag

/-- Vertreter vor Gericht (§ 37 Abs 3 Z 9). -/
inductive Vertreter
  /-- Rechtsanwalt. -/
  | rechtsanwalt
  /-- Notar. -/
  | notar
  /-- Interessenvertreter nach Z 9 Satz 3. -/
  | interessenvertreter
  /-- Jede andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Instanz des Verfahrens (§ 37 Abs 3 Z 9 und Z 17). -/
inductive Instanz
  /-- Erste Instanz. -/
  | erste
  /-- Zweite Instanz. -/
  | zweite
  /-- Dritte Instanz. -/
  | dritte
  deriving DecidableEq, Repr

/-- § 37 Abs 3 Z 9 Satz 1 und 2: In erster und zweiter Instanz kann sich die Partei durch jede volljährige und
    geschäftsfähige Person ohne Erwachsenenvertretung vertreten lassen, in dritter Instanz nur durch Rechtsanwalt, Notar
    oder Interessenvertreter. Der Interessenvertreter ist nach Satz 3 zweiter Halbsatz in allen Instanzen befugt.
    `some true`: ausdrücklich zulässig; `some false`: in dritter Instanz nicht zulässig; `none`: die Sätze sagen
    nichts (in erster und zweiter Instanz, wenn die Person nicht als volljährig und geschäftsfähig ohne
    Erwachsenenvertretung gilt und nicht Interessenvertreter ist, etwa ein Rechtsanwalt, der ohnehin jede Person
    sein kann).
    @key p37/abs3/z9/satz1 p37/abs3/z9/satz2 p37/abs3/z9/satz3 -/
def vertretungZulaessig (instanz : Instanz) (v : Vertreter) (volljaehrigGeschaeftsfaehigOhneVertretung : Bool) :
    Option Bool :=
  match instanz, v with
  | _, .interessenvertreter => some true
  | .dritte, .andere => some false
  | .dritte, _ => some true
  | _, _ => if volljaehrigGeschaeftsfaehigOhneVertretung then some true else none

/-- § 37 Abs 3 Z 9 Satz 3: Interessenvertreter ist ein Funktionär oder Angestellter eines Vereins, zu dessen satzungsmäßigen
    Zwecken der Schutz der Interessen der Vermieter oder der Mieter gehört und der sich regelmäßig mit Beratung in
    Mietangelegenheiten in mehr als zwei Bundesländern befasst.
    @key p37/abs3/z9/satz3 -/
def istInteressenvertreter (funktionaerOderAngestellter vereinszweckSchutz : Bool) (bundeslaender : Nat) : Bool :=
  funktionaerOderAngestellter && vereinszweckSchutz && 2 < bundeslaender

/-- § 37 Abs 3 Z 15 Satz 1 und Z 16 Satz 2: Die Frist für Rekurs, Rekursbeantwortung, Revisionsrekurs,
    Zulassungsvorstellung und Revisionsrekursbeantwortung beträgt vier Wochen (28 Tage nach der Zustellung). Fällt
    das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, ist der nächste Werktag der letzte Tag (§ 126
    Abs 2 ZPO, `Regel.zpo126`, sinngemäß nach § 23 Abs 1 AußStrG; § 222 ZPO ist dort ausgenommen).
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    @key p37/abs3/z15/satz1 p37/abs3/z16/satz2
    @key 20011087/p1/abs1 -/
def rechtsmittelfristEnde (k : Fristkalender) (zustellung : Datum) : Datum :=
  let ende : Datum → Nat := fun b => (Regel.zpo126.ende k (Datum.toTag (Datum.plusTage b 28))).frueh
  Datum.ofTag (ende (if unterbrochen zustellung.toTag (ende zustellung) then ⟨2020, 5, 1⟩ else zustellung))

/-- Für Zustellungen nach dem 30. April 2020 dieselbe Antwort wie die Fristberechnung des § 23 AußStrG (`AussStrG.Fristen.tagesfrist23`), auf die das MRG-Verfahren aufbaut (§ 37 Abs 3 MRG). -/
theorem rechtsmittelfrist_wie_ausstrg (k : Fristkalender) (z : Datum) (h : Datum.toTag (Datum.plusTage z 28) = Datum.toTag z + 28)
    (hn : unterbrochenBis < Datum.toTag z) :
    rechtsmittelfristEnde k z = Datum.ofTag (AussStrG.Fristen.tagesfrist23 k (Datum.toTag z) 28) := by
  have hf : Regel.zpo126.frei k true = Regel.zpo126.frei k false := by funext x; rfl
  have hv : Regel.zpo126.verschiebe k true = Regel.zpo126.verschiebe k false := by
    funext t; simp only [Regel.verschiebe, hf]
  have hu : ∀ e, unterbrochen (Datum.toTag z) e = false := fun e => by
    simp [unterbrochen, Nat.not_le.mpr hn]
  unfold rechtsmittelfristEnde
  simp only [hu]
  simp only [Bool.false_eq_true, ↓reduceIte]
  rw [h]
  simp only [AussStrG.Fristen.tagesfrist23, ZPO.Bevollmaechtigte34.tagesfristEnde, Regel.ende, hv]
  cases k.karfreitagNotifiziert <;> simp [Grundlagen.Fristende.Ende.aus, Grundlagen.Fristende.Ende.frueh]

/-- § 37 Abs 3 Z 16 Satz 1: Die maßgebliche Wertgrenze für den Revisionsrekurs beträgt 10 000 Euro (in Cent).
    @key p37/abs3/z16/satz1 -/
def wertgrenzeRevisionsrekurs : Nat := 1000000

/-- § 37 Abs 3 Z 17 Satz 3: Zuschlag in vH auf den Kostenersatz bei gemeinsamer Vertretung durch denselben
    Interessenvertreter: 10 bei zwei, 15 bei drei, 20 bei vier und 25 bei fünf oder mehr Personen.
    @key p37/abs3/z17/satz3 -/
def zuschlagProzent (personen : Nat) : Nat :=
  if personen ≤ 1 then 0 else if personen = 2 then 10 else if personen = 3 then 15 else if personen = 4 then 20 else 25

/-- § 37 Abs 3 Z 17 Satz 2: Der Kostenersatz für die Vertretung durch einen Interessenvertreter beträgt 800 Euro für die
    erste Instanz und je 360 Euro für die zweite und dritte (in Cent), bei gemeinsamer Vertretung mit Zuschlag nach Satz 3
    (abgerundet).
    @key p37/abs3/z17/satz2 -/
def vertretungskostenersatz (instanz : Instanz) (personen : Nat) : Nat :=
  (match instanz with
   | .erste => 80000
   | _ => 36000) * (100 + zuschlagProzent personen) / 100

/-- § 37 Abs 3 Z 20 Satz 3: Wird ein Antrag auf einstweilige Verfügung bei Gericht gestellt, kann ab diesem Zeitpunkt ein
    Verfahren vor der Gemeinde nicht mehr anhängig gemacht werden. Vorher schweigt die Bestimmung (`offen`).
    @key p37/abs3/z20/satz3 -/
def gemeindeverfahrenAnhaengigMachbar (antragEinstweiligeVerfuegungGestellt : Bool) : Wertung :=
  if antragEinstweiligeVerfuegungGestellt then .nein else .offen

/-- Das Ende einer Frist, bei der offen ist, ob sie nach § 126 Abs 2 ZPO (verfahrensrechtlich) oder nach § 903 ABGB und
    Art 5 EuFrÜb (materiellrechtlich, `Regel.zivilrecht`) zu rechnen ist: frühestes und spätestes Ende beider Regeln. Sie
    gehen nur am Karfreitag auseinander. -/
def endeZpoOderZivil (k : Fristkalender) (rechnerisch : Datum) : Ende :=
  let a := Regel.zpo126.ende k rechnerisch.toTag
  let b := Regel.zivilrecht.ende k rechnerisch.toTag
  Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- § 37 Abs 4: Der Gegner ist zur Zahlung des zustehenden Betrags samt Zinsen binnen 14 Tagen zu verhalten. Das Ende der
    Frist, ab der Entscheidung gerechnet (den Beginn nennt der Satz nicht, er ist ein Parameter). Binnen ihr ist zu
    zahlen, ein Ende an einem freien Tag rückt (`endeZpoOderZivil`: nur am Karfreitag offen).
    @key p37/abs4 -/
def zahlungsfristEnde (k : Fristkalender) (beginn : Datum) : Ende := endeZpoOderZivil k (Datum.plusTage beginn 14)

theorem katalog_alle_genannten_ja :
    imKatalog .anerkennungHauptmieter = .ja ∧ imKatalog .erhaltungVerbesserung = .ja ∧ imKatalog .anbotspflicht = .ja ∧
    imKatalog .wiederherstellung = .ja ∧ imKatalog .duldung = .ja ∧ imKatalog .veraenderung = .ja ∧
    imKatalog .wohnungstausch = .ja ∧ imKatalog .angemessenheitMietzins = .ja ∧
    imKatalog .aufgliederungPauschalmietzins = .ja ∧ imKatalog .kaution = .ja ∧ imKatalog .kostenverteilung = .ja ∧
    imKatalog .erhoehungHauptmietzins = .ja ∧ imKatalog .abrechnung = .ja ∧ imKatalog .betriebskosten = .ja ∧
    imKatalog .entgeltEinrichtung = .ja ∧ imKatalog .erhaltungsbeitrag = .ja ∧ imKatalog .rueckzahlungVerboten = .ja := by
  decide

theorem katalog_sonstige_offen : imKatalog .sonstige = .offen := rfl

theorem gericht_faelle :
    zustaendigesGericht (some .zweites) .erstes = .zweites ∧ zustaendigesGericht none .erstes = .erstes ∧
    zustaendigesGericht none .zweites = .zweites := by decide

theorem personen_grenzen :
    namentlicheNennungErsetzbar 6 = false ∧ namentlicheNennungErsetzbar 7 = true ∧
    anschlagMitEinzelzustellung 6 = false ∧ anschlagMitEinzelzustellung 7 = true ∧
    anschlagBeiRekurs 2 = false ∧ anschlagBeiRekurs 3 = true := by decide

theorem anschlag_frist :
    zustellungVollzogen true ⟨2026, 3, 1⟩ = ⟨2026, 3, 31⟩ ∧ zustellungVollzogen false ⟨2026, 3, 1⟩ = ⟨2026, 3, 1⟩ := by
  decide +kernel

theorem vertretung_faelle :
    vertretungZulaessig .erste .andere true = some true ∧ vertretungZulaessig .zweite .andere false = none ∧
    vertretungZulaessig .zweite .rechtsanwalt false = none ∧
    vertretungZulaessig .dritte .andere true = some false ∧ vertretungZulaessig .dritte .rechtsanwalt false = some true ∧
    vertretungZulaessig .dritte .notar false = some true ∧ vertretungZulaessig .dritte .interessenvertreter false = some true ∧
    vertretungZulaessig .erste .interessenvertreter false = some true ∧
    vertretungZulaessig .zweite .interessenvertreter false = some true := by decide

theorem interessenvertreter_grenzen :
    istInteressenvertreter true true 3 = true ∧ istInteressenvertreter true true 2 = false ∧
    istInteressenvertreter false true 3 = false ∧ istInteressenvertreter true false 3 = false := by decide

/-- Ende am Sonntag (29. 3. und 15. 3. 2026 → Montag), am Pfingstmontag (→ Dienstag), am Karfreitag (→ Dienstag nach
    Ostern) und an einem Werktag (Mittwoch, 1. 4. 2026, unverändert). -/
theorem rechtsmittelfrist_vier_wochen :
    rechtsmittelfristEnde kalender2026 ⟨2026, 3, 1⟩ = ⟨2026, 3, 30⟩ ∧
    rechtsmittelfristEnde kalender2026 ⟨2026, 2, 15⟩ = ⟨2026, 3, 16⟩ ∧
    rechtsmittelfristEnde kalender2026 ⟨2026, 4, 27⟩ = ⟨2026, 5, 26⟩ ∧
    rechtsmittelfristEnde kalender2026 ⟨2026, 3, 6⟩ = ⟨2026, 4, 7⟩ ∧
    rechtsmittelfristEnde kalender2026 ⟨2026, 3, 4⟩ = ⟨2026, 4, 1⟩ := by
  decide +kernel

theorem wertgrenze : wertgrenzeRevisionsrekurs = 1000000 := rfl

theorem zuschlag_stufen :
    zuschlagProzent 1 = 0 ∧ zuschlagProzent 2 = 10 ∧ zuschlagProzent 3 = 15 ∧ zuschlagProzent 4 = 20 ∧
    zuschlagProzent 5 = 25 ∧ zuschlagProzent 9 = 25 := by decide

theorem kostenersatz_betraege :
    vertretungskostenersatz .erste 1 = 80000 ∧ vertretungskostenersatz .zweite 1 = 36000 ∧
    vertretungskostenersatz .dritte 1 = 36000 ∧ vertretungskostenersatz .erste 2 = 88000 ∧
    vertretungskostenersatz .zweite 5 = 45000 := by decide

theorem zuschlag_nie_abnehmend (a b : Nat) (h : a ≤ b) : zuschlagProzent a ≤ zuschlagProzent b := by
  unfold zuschlagProzent
  repeat' (first | split | omega)

/-- § 37 Abs 3 Z 20 Satz 3 zweiter Halbsatz: Für ein bereits vor der Gemeinde anhängiges Verfahren gilt § 40 Abs 2
    zweiter Satz sinngemäß, die Gemeinde hat es also einzustellen, sobald ein Antrag auf einstweilige Verfügung bei
    Gericht gestellt ist. Sonst `none`.
    @key p37/abs3/z20/satz3 -/
def bereitsAnhaengigesVerfahrenEinzustellen (antragEinstweiligeVerfuegungGestellt bereitsBeiGemeindeAnhaengig : Bool) :
    Option Bool :=
  if antragEinstweiligeVerfuegungGestellt && bereitsBeiGemeindeAnhaengig then some true else none

theorem bereits_anhaengig_faelle :
    bereitsAnhaengigesVerfahrenEinzustellen true true = some true ∧
    bereitsAnhaengigesVerfahrenEinzustellen false true = none ∧
    bereitsAnhaengigesVerfahrenEinzustellen true false = none := by decide

theorem gemeindeverfahren_faelle :
    gemeindeverfahrenAnhaengigMachbar true = .nein ∧ gemeindeverfahrenAnhaengigMachbar false = .offen := by decide

/-- Ende am Sonntag (15. 3. → 16. 3. 2026), am Pfingstmontag (→ 26. 5.), an einem Werktag (18. 3. und 6. 3.) und am
    Karfreitag (offen zwischen 3. und 7. 4.). -/
theorem zahlungsfrist_vierzehn_tage :
    zahlungsfristEnde kalender2026 ⟨2026, 3, 1⟩ = .am (Datum.toTag ⟨2026, 3, 16⟩) ∧
    zahlungsfristEnde kalender2026 ⟨2026, 5, 11⟩ = .am (Datum.toTag ⟨2026, 5, 26⟩) ∧
    zahlungsfristEnde kalender2026 ⟨2026, 3, 4⟩ = .am (Datum.toTag ⟨2026, 3, 18⟩) ∧
    zahlungsfristEnde kalender2026 ⟨2026, 2, 20⟩ = .am (Datum.toTag ⟨2026, 3, 6⟩) ∧
    zahlungsfristEnde kalender2026 ⟨2026, 3, 20⟩ = .offen (Datum.toTag ⟨2026, 4, 3⟩) (Datum.toTag ⟨2026, 4, 7⟩) := by
  decide +kernel

/-! ## § 38: Gelegenheit zur Stellungnahme für die Gemeinde -/

/-- Art des Antrags (§ 38). -/
inductive Antragsart
  /-- Antrag auf Durchführung von Erhaltungs-, Verbesserungs- oder Wiederherstellungsarbeiten (Z 1). -/
  | arbeiten
  /-- Antrag auf Bewilligung eines erhöhten Hauptmietzinses (Z 2). -/
  | erhoehterHauptmietzins
  /-- Antrag auf Vornahme von Verbesserungen oder Änderungen am Mietgegenstand (Z 3). -/
  | verbesserungAenderung
  /-- Jeder andere Antrag. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 38 Satz 1 und Z 1 bis 3: Vor der Entscheidung über diese Anträge ist der Gemeinde (als Baubehörde) Gelegenheit zur
    Stellungnahme zu geben. Für andere Anträge sagt § 38 nichts (`offen`).
    @key p38/t1/satz1 p38/z1 p38/z2 p38/z3/satz1 -/
def gelegenheitZurStellungnahme : Antragsart → Wertung
  | .anderer => .offen
  | _ => .ja

theorem stellungnahme_faelle :
    gelegenheitZurStellungnahme .arbeiten = .ja ∧ gelegenheitZurStellungnahme .erhoehterHauptmietzins = .ja ∧
    gelegenheitZurStellungnahme .verbesserungAenderung = .ja ∧ gelegenheitZurStellungnahme .anderer = .offen := by decide

/-! ## § 39: Verfahren vor der Gemeinde -/

/-- § 39 Abs 1: Ist die Gemeinde betraut, kann ein Verfahren bei Gericht nur eingeleitet werden, wenn die Sache vorher bei
    der Gemeinde anhängig gemacht worden ist. Ohne Betrauung oder bei vorheriger Anhängigkeit sagt die Bestimmung nichts
    (`offen`).
    @key p39/abs1 -/
def gerichtsverfahrenEinleitbar (gemeindeBetraut vorherBeiGemeinde : Bool) : Wertung :=
  if gemeindeBetraut ∧ ¬ vorherBeiGemeinde then .nein else .offen

/-- § 39 Abs 4 Satz 1: Die Entscheidung der Gemeinde kann durch kein Rechtsmittel angefochten werden. Die Antwort `ja`
    hieße: anfechtbar.
    @key p39/abs4/satz1 -/
def rechtsmittelGegenGemeindeEntscheidung : Wertung := .nein

/-- § 39 Abs 4 Satz 2 und § 40 Abs 1 Satz 2: Die Entscheidung der Gemeinde ist ein Exekutionstitel, wenn die Frist zur
    Anrufung des Gerichts abgelaufen ist; durch die Anrufung des Gerichts tritt sie außer Kraft. Sonst `offen`.
    @key p39/abs4/satz2 -/
def exekutionstitelGemeinde (fristAbgelaufen gerichtAngerufen : Bool) : Wertung :=
  if gerichtAngerufen then .nein else if fristAbgelaufen then .ja else .offen

theorem gerichtsverfahren_faelle :
    gerichtsverfahrenEinleitbar true false = .nein ∧ gerichtsverfahrenEinleitbar true true = .offen ∧
    gerichtsverfahrenEinleitbar false false = .offen := by decide

theorem kein_rechtsmittel : rechtsmittelGegenGemeindeEntscheidung = .nein := rfl

theorem exekutionstitel_faelle :
    exekutionstitelGemeinde true false = .ja ∧ exekutionstitelGemeinde false false = .offen ∧
    exekutionstitelGemeinde true true = .nein ∧ exekutionstitelGemeinde false true = .nein := by decide

/-! ## § 40: Anrufung des Gerichts -/

/-- § 40 Abs 1 Satz 1: Das Gericht kann binnen vier Wochen ab Zustellung der Entscheidung der Gemeinde angerufen werden.
    Ein Ende an einem freien Tag rückt (`endeZpoOderZivil`); `offen` nur, wenn die Anrufung zwischen dem Karfreitag und
    dem gerückten Ende liegt.
    @key p40/abs1/satz1 -/
def anrufungRechtzeitig (k : Fristkalender) (zustellung anrufung : Datum) : Wertung :=
  (endeZpoOderZivil k (Datum.plusTage zustellung 28)).rechtzeitig anrufung.toTag

/-- § 40 Abs 1 Satz 2 und 3: Durch die Anrufung des Gerichts tritt die Entscheidung der Gemeinde außer Kraft; sie tritt
    wieder in Kraft, wenn der Antrag zurückgezogen wird.
    @key p40/abs1/satz2 p40/abs1/satz3 -/
def gemeindeEntscheidungInKraft (gerichtAngerufen zurueckgezogen : Bool) : Bool := !gerichtAngerufen || zurueckgezogen

/-- § 40 Abs 2 Satz 1: Das Gericht kann angerufen werden, wenn das Verfahren vor der Gemeinde nicht binnen drei Monaten
    abgeschlossen ist (frühestens am Tag nach dem Ende der Dreimonatsfrist).
    @key p40/abs2/satz1 -/
def anrufungWegenSaeumnis (anhaengig heute : Datum) (binnenDreiMonatenAbgeschlossen : Bool) : Bool :=
  !binnenDreiMonatenAbgeschlossen && Datum.lt (Datum.plusMonate anhaengig 3) heute

/-- § 40 Abs 2 Satz 2: Sobald das Begehren bei Gericht eingebracht ist, hat die Gemeinde das Verfahren einzustellen.
    @key p40/abs2/satz2 -/
def gemeindeMussEinstellen (begehrenBeiGerichtEingebracht : Bool) : Option Bool :=
  if begehrenBeiGerichtEingebracht then some true else none

/-- Entscheidet die Notifikation des Karfreitags (`kalender2026Mit`): gilt er als notifiziert, ist am 7. 4. 2026 noch rechtzeitig; sonst bleibt
    offen, weil § 126 Abs 2 ZPO (rückt) und Art 5 EuFrÜb (rückt nicht) auseinandergehen. -/
theorem anrufung_karfreitag_notifikation :
    anrufungRechtzeitig (Grundlagen.Fristende.kalender2026Mit .ja) ⟨2026, 3, 6⟩ ⟨2026, 4, 7⟩ = .ja ∧
    anrufungRechtzeitig (Grundlagen.Fristende.kalender2026Mit .nein) ⟨2026, 3, 6⟩ ⟨2026, 4, 7⟩ = .offen ∧
    anrufungRechtzeitig (Grundlagen.Fristende.kalender2026Mit .nein) ⟨2026, 3, 6⟩ ⟨2026, 4, 3⟩ = .ja := by
  decide +kernel

/-- Ende am Sonntag, 29. 3. 2026: der Montag, 30. 3., ist noch rechtzeitig. Pfingstmontag: bis 26. 5. An einem Werktag
    (1. 4.) kein Rücken. Karfreitag, 3. 4.: bis dahin ja, bis 7. 4. offen, danach nein. -/
theorem anrufung_grenzen :
    anrufungRechtzeitig kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = .ja ∧
    anrufungRechtzeitig kalender2026 ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .nein ∧
    anrufungRechtzeitig kalender2026 ⟨2026, 4, 27⟩ ⟨2026, 5, 26⟩ = .ja ∧
    anrufungRechtzeitig kalender2026 ⟨2026, 4, 27⟩ ⟨2026, 5, 27⟩ = .nein ∧
    anrufungRechtzeitig kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 4, 1⟩ = .ja ∧
    anrufungRechtzeitig kalender2026 ⟨2026, 3, 4⟩ ⟨2026, 4, 2⟩ = .nein ∧
    anrufungRechtzeitig kalender2026 ⟨2026, 3, 6⟩ ⟨2026, 4, 3⟩ = .ja ∧
    anrufungRechtzeitig kalender2026 ⟨2026, 3, 6⟩ ⟨2026, 4, 7⟩ = .offen ∧
    anrufungRechtzeitig kalender2026 ⟨2026, 3, 6⟩ ⟨2026, 4, 8⟩ = .nein := by
  decide +kernel

theorem in_kraft_faelle :
    gemeindeEntscheidungInKraft false false = true ∧ gemeindeEntscheidungInKraft true false = false ∧
    gemeindeEntscheidungInKraft true true = true := by decide

theorem saeumnis_grenzen :
    anrufungWegenSaeumnis ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ false = false ∧
    anrufungWegenSaeumnis ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ false = true ∧
    anrufungWegenSaeumnis ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ true = false := by decide +kernel

theorem gemeinde_einstellung_faelle : gemeindeMussEinstellen true = some true ∧ gemeindeMussEinstellen false = none := by decide

/-- **Frühjahr 2020:** Zustellung am 6. 3.: die vier Wochen enden am 3. 4., also noch offen: neu ab 1. 5. bis 29. 5. Zustellung am 21. 2.: 20. 3., abgelaufen. -/
theorem rechtsmittelfrist37_fruehjahr2020 :
    rechtsmittelfristEnde (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 3, 6⟩ = ⟨2020, 5, 29⟩ ∧
    rechtsmittelfristEnde (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 2, 21⟩ = ⟨2020, 3, 20⟩ ∧
    rechtsmittelfristEnde (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2020, 5, 1⟩ = ⟨2020, 5, 29⟩ := by decide +kernel
