import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WRG.Abwasser33b

/-!
# Antrag, Prüfung und öffentliche Interessen (§§ 103, 104, 104a, 105, 106 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 103 (`NOR40080287`), § 104 (`NOR40208953`), § 104a (`NOR40152042`), § 105 (`NOR40127571`), § 106 (`NOR12141223`).

Zitate:
* **§ 103 WRG:**
  * § 103 Abs 1 Satz 1: „Ein Antrag auf Erteilung einer wasserrechtlichen Bewilligung ist mit folgenden Unterlagen – falls sich aus der Natur des Projektes nicht verschiedene Unterlagen als entbehrlich erweisen“
  * § 103 Abs 1 Strich 1 Satz 1: „zu versehen:“
  * § 103 Abs 1 Strich 1 lit a: „Angaben über Art, Zweck, Umfang und Dauer des Vorhabens und das betroffene Gewässer;“
  * § 103 Abs 1 Strich 1 lit b: „grundbuchsmäßige Bezeichnung der durch Anlagen beanspruchten Liegenschaften unter Anführung des Eigentümers sowie Bekanntgabe der Wasser-, Fischerei- und Einforstungsberechtigten; Angaben darüber, ob bzw. in welcher Weise den Betroffenen Gelegenheit zur Kenntnisnahme von Vorhaben gegeben wurde, sowie über bereits vorliegende Vereinbarungen, sowie über Anträge an öffentliche Förderungsstellen nach dem Umweltförderungsgesetz oder Wasserbautenförderungsgesetz;“
  * § 103 Abs 1 Strich 1 lit c: „die Darstellung der vom Vorhaben zu erwartenden Vorteile oder der im Falle der Unterlassung zu besorgenden Nachteile;“
  * § 103 Abs 1 Strich 1 lit d: „Angaben über Gegenstand und Umfang der vorgesehenen Inanspruchnahme fremder Rechte und der angestrebten Zwangsrechte (§ 60) unter Namhaftmachung der Betroffenen;“
  * § 103 Abs 1 Strich 1 lit e: „die erforderlichen, von einem Fachkundigen entworfenen Pläne, Zeichnungen und erläuternden Bemerkungen unter Namhaftmachung des Verfassers;“
  * § 103 Abs 1 Strich 1 lit f: „bei Wasserbenutzungsanlagen Angaben über die beanspruchte Wassermenge je Sekunde, Tag und Jahr, über die erwarteten Auswirkungen auf Gewässer sowie über die zum Schutz der Gewässer vorgesehenen Maßnahmen;“
  * § 103 Abs 1 Strich 1 lit g: „bei Wasserkraftanlagen Angaben über Maschinenleistung, Jahresarbeitsvermögen und die vorgesehenen Restwassermengen;“
  * § 103 Abs 1 Strich 1 lit h: „bei Talsperren den Nachweis der Standsicherheit und der sicheren Abfuhr der Hochwässer;“
  * § 103 Abs 1 Strich 1 lit i: „bei Wasserversorgungsanlagen Gutachten über die Eignung des Wassers für den angestrebten Zweck, über allenfalls erforderliche Aufbereitungsmaßnahmen sowie aus der Projektierung und aus Erkundungsuntersuchungen für die Wasserversorgungsanlage ableitbare Grundlagen für die Abgrenzung des Schutzgebietes und für die erforderlichen Schutzmaßnahmen (§ 34) sowie Angaben über die Art der Beseitigung der anfallenden Abwässer;“
  * § 103 Abs 1 Strich 1 lit j: „bei Einbringungen in Gewässer Angaben über Menge, Art und Beschaffenheit der Abwässer, insbesondere über Fracht und Konzentration schädlicher Abwasserinhaltsstoffe, und über die zum Schutz der Gewässer vorgesehenen Maßnahmen;“
  * § 103 Abs 1 Strich 1 lit k: „bei genossenschaftlichen Vorhaben die Namen derjenigen, die der Genossenschaft beitreten sollen, unter Anführung der hiefür maßgeblichen Gesichtspunkte und Bemessungsgrundlagen;“
  * § 103 Abs 1 Strich 1 lit l: „bei Anlagen, bei denen wegen der Lagerung, Verwendung und Produktion von Stoffen, wegen der Betriebsweise der Ausstattung oder sonst die Gefahr von Störfällen besteht, Angaben über die zur Störfallvermeidung und zur Begrenzung oder Beseitigung der Auswirkungen von Störfällen vorgesehenen Maßnahmen;“
  * § 103 Abs 1 Strich 1 lit m: „Angaben darüber, welche Behörden sonst mit dem Vorhaben befaßt sind;“
  * § 103 Abs 1 Strich 1 lit n: „gegebenenfalls vorgesehene Überwachungs- und Betriebsprogramme;“
  * § 103 Abs 1 Strich 1 lit o: „Beschreibung möglicher bundesgrenzenüberschreitender Auswirkungen.“
  * § 103 Abs 2: „Nähere Bestimmungen über Inhalt und Ausstattung von Bewilligungsanträgen können mit Verordnung des Bundesministers für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft getroffen werden.“
* **§ 104 WRG:**
  * § 104 Abs 1 Satz 1: „Die Behörde hat bei Vorliegen eines den Bestimmungen des § 103 entsprechenden Antrages, unbeschadet § 104a, sofern aus der Natur des Vorhabens Auswirkungen auf öffentliche Rücksichten (§ 106) zu erwarten sind, vornehmlich insbesondere dahingehend zu prüfen,“
  * § 104 Abs 1 lit a: „ob und inwieweit durch das Vorhaben öffentliche Interessen (§ 105) berührt werden;“
  * § 104 Abs 1 lit b: „ob und inwieweit von dem Vorhaben Auswirkungen, insbesondere erhebliche negative Auswirkungen auf den Gewässerzustand im Sinne des Abs. 5 zu erwarten sind;“
  * § 104 Abs 1 lit c: „ob die Anlagen dem Stand der Technik entsprechen;“
  * § 104 Abs 1 lit d: „welche Maßnahmen zum Schutz der Gewässer, des Bodens und des Tier- und Pflanzenbestandes vorgesehen oder voraussichtlich erforderlich sind;“
  * § 104 Abs 1 lit e: „ob und inwieweit von dem Vorhaben Vorteile im allgemeinen Interesse zu erwarten sind;“
  * § 104 Abs 1 lit f: „ob sich ein allfälliger Widerspruch mit öffentlichen Interessen durch Auflagen (§ 105) oder Änderungen des Vorhabens beheben ließe;“
  * § 104 Abs 1 lit g: „ob und inwieweit geplante Wasserversorgungsanlagen für den angestrebten Zweck geeignet sind und welche Schutzmaßnahmen (§ 34) voraussichtlich erforderlich sind;“
  * § 104 Abs 1 lit h: „ob und inwieweit für eine einwandfreie Beseitigung anfallender Abwässer Vorsorge getroffen ist;“
  * § 104 Abs 1 lit i: „ob das Vorhaben mit einem anerkannten wasserwirtschaftlichen Rahmenplan (§ 53), mit einer Schutz- oder Schongebietsbestimmung (§§ 34, 35 und 37), mit einem Sanierungsprogramm (§ 33d), mit dem Nationalen Gewässerbewirtschaftungsplan, dem Hochwasserrisikomanagementplan, mit einem Regionalprogramm (§ 55g) oder sonstigen wichtigen wasserwirtschaftlichen Planungen in Widerspruch steht;“
  * § 104 Abs 1 lit j: „ob das Vorhaben zwischenstaatlichen Vereinbarungen widerspricht.“
  * § 104 Abs 2 Satz 1: „Der Untersuchung sind das wasserwirtschaftliche Planungsorgan, die sachlich in Betracht kommenden Sachverständigen und Stellen nach § 108 sowie die vom Vorhaben berührten Gemeinden beizuziehen.“
  * § 104 Abs 2 Satz 2: „Von der Befassung der in § 108 genannten Stellen sowie der Gemeinden kann abgesehen werden, wenn es sich um ein Vorhaben von minderer Bedeutung handelt oder das wasserwirtschaftliche Planungsorgan keine gewichtigen Bedenken geäußert hat oder die Beurteilung durch Sachverständige ausreichend erscheint.“
  * § 104 Abs 3: „Bei Bewilligung von Talsperren und Speichern, Flusskraftwerke ausgenommen, deren Höhe über Gründungssohle 15 m übersteigt oder durch die eine zusätzliche Wassermenge von mehr als 500 000“ m³ „zurückgehalten wird, ist ein Gutachten der Staubeckenkommission einzuholen.“
  * § 104 Abs 4 Satz 1: „Auf Antrag des Bewilligungswerbers hat die Wasserrechtsbehörde die Untersuchung vorerst darauf zu beschränken, ob gegen das Vorhaben grundsätzliche Bedenken bestehen.“
  * § 104 Abs 4 Satz 2: „Für eine derartige Untersuchung sind lediglich jene Unterlagen (§ 103) vorzulegen, die für eine grundsätzliche Beurteilung des Vorhabens unbedingt erforderlich sind.“
  * § 104 Abs 5 Satz 1: „Ein Vorhaben mit erheblichen negativen Auswirkungen auf den Gewässerzustand ist gegeben, wenn durch das Vorhaben Auswirkungen zu erwarten sind, die den Vorgaben des Art. 4 der Richtlinie 2000/60/EG oder der §§ 30a ff und § 104a WRG 1959, den jeweiligen Zustand der Gewässer zu erhalten oder den Zielzustand zu erreichen, entgegenstehen und“
  * § 104 Abs 5 Z 1: „bezogen auf eine biologische Qualitätskomponente des ökologischen Zielzustandes eines Oberflächenwasserkörpers (§ 30a) signifikant stärkere Störungen aufweisen oder“
  * § 104 Abs 5 Z 2: „zu einer in ihrer Intensität vergleichbaren Störung des chemischen Zielzustands eines Wasserkörpers oder des mengenmäßigen Zielzustandes eines Grundwasserkörpers führen.“
* **§ 104a WRG:**
  * § 104a Abs 1 Satz 1: „Vorhaben, bei denen“
  * § 104a Abs 1 Z 1 Satz 1: „durch Änderungen der hydromorphologischen Eigenschaften eines Oberflächenwasserkörpers oder durch Änderungen des Wasserspiegels von Grundwasserkörpern“
  * § 104a Abs 1 Z 1 lit a: „mit dem Nichterreichen eines guten Grundwasserzustandes, eines guten ökologischen Zustandes oder gegebenenfalls eines guten ökologischen Potentials oder“
  * § 104a Abs 1 Z 1 lit b: „mit einer Verschlechterung des Zustandes eines Oberflächenwasser- oder Grundwasserkörpers zu rechnen ist,“
  * § 104a Abs 1 Z 2: „durch Schadstoffeinträge mit einer Verschlechterung von einem sehr guten zu einem guten Zustand eines Oberflächenwasserkörpers in der Folge einer neuen nachhaltigen Entwicklungstätigkeit zu rechnen ist,“
  * § 104a Abs 1 Schlussteil: „sind jedenfalls Vorhaben, bei denen Auswirkungen auf öffentliche Rücksichten zu erwarten sind (§§ 104 Abs. 1, 106).“
  * § 104a Abs 2 Satz 1: „Eine Bewilligung für Vorhaben gemäß Abs. 1, die einer Bewilligung oder Genehmigung auf Grund oder in Mitanwendung wasserrechtlicher Bestimmungen bedürfen, kann nur erteilt werden, wenn die Prüfung öffentlicher Interessen (§§ 104, 105) ergeben hat, dass“
  * § 104a Abs 2 Z 1: „alle praktikablen Vorkehrungen getroffen wurden, um die negativen Auswirkungen auf den Zustand des Oberflächenwasser- oder Grundwasserkörpers zu mindern und“
  * § 104a Abs 2 Z 2: „die Gründe für die Änderungen von übergeordnetem öffentlichem Interesse sind und/oder, dass der Nutzen, den die Verwirklichung der in §§ 30a, c und d genannten Ziele für die Umwelt und die Gesellschaft hat, durch den Nutzen der neuen Änderungen für die menschliche Gesundheit, die Erhaltung der Sicherheit der Menschen oder die nachhaltige Entwicklung übertroffen wird und“
  * § 104a Abs 2 Z 3: „die nutzbringenden Ziele, denen diese Änderungen des Oberflächenwasser- oder Grundwasserkörpers dienen sollen, aus Gründen der technischen Durchführbarkeit oder auf Grund unverhältnismäßiger Kosten nicht durch andere Mittel, die eine wesentlich bessere Umweltoption darstellen, erreicht werden können.“
  * § 104a Abs 3 Satz 1: „Im Rahmen der Überprüfung der öffentlichen Interessen, insbesondere hinsichtlich der Vereinbarkeit des Vorhabens mit wasserwirtschaftlichen Planungen und Zielen, ist das wasserwirtschaftliche Planungsorgan nachweislich beizuziehen.“
  * § 104a Abs 3 Satz 2: „Gegen einen Bescheid, mit dem ein Abweichen vom Verschlechterungsverbot zugestanden wird, kann das wasserwirtschaftliche Planungsorgan im Rahmen seiner Parteistellung (§ 55 Abs. 5) wegen einer mit wasserwirtschaftlichen Interessen in Widerspruch stehenden Prüfung öffentlicher Interessen gemäß Abs. 2 Z 1 bis 3 Beschwerde an das Verwaltungsgericht erheben, sofern es dem Verfahren entweder nicht nachweislich beigezogen worden ist oder der Bescheid einer unter Bedachtnahme auf Abs. 2 abgegebenen begründeten negativen Stellungnahme des wasserwirtschaftlichen Planungsorgans widerspricht.“
  * § 104a Abs 3 Satz 3: „Im Rahmen seiner Parteistellung besteht für das wasserwirtschaftliche Planungsorgan auch die Möglichkeit gegen das Erkenntnis eines Verwaltungsgerichtes Revision an den Verwaltungsgerichtshof zu erheben.“
  * § 104a Abs 3 Satz 4: „Über Verlangen ist dem Bewilligungsinhaber bereits vor Ablauf der dreimonatigen Frist vom wasserwirtschaftlichen Planungsorgan mitzuteilen, ob Gründe für die Erhebung einer Beschwerde an den Verwaltungsgerichtshof vorliegen.“
  * § 104a Abs 4: „Die Gründe für ein Abweichen vom Verschlechterungsverbot sind im Nationalen Gewässerbewirtschaftungsplan (§ 55c) im Einzelnen darzulegen und die Ziele alle sechs Jahre zu überprüfen (§§ 133 Abs. 6, 135).“
* **§ 105 WRG:**
  * § 105 Abs 1 Satz 1: „Im öffentlichen Interesse kann ein Antrag auf Bewilligung eines Vorhabens insbesondere dann als unzulässig angesehen werden oder nur unter entsprechenden Auflagen und Nebenbestimmungen bewilligt werden, wenn:“
  * § 105 Abs 1 lit a: „eine Beeinträchtigung der Landesverteidigung oder eine Gefährdung der öffentlichen Sicherheit oder gesundheitsschädliche Folgen zu befürchten wären;“
  * § 105 Abs 1 lit b: „eine erhebliche Beeinträchtigung des Ablaufes der Hochwässer und des Eises oder der Schiff- oder Floßfahrt zu besorgen ist;“
  * § 105 Abs 1 lit c: „das beabsichtigte Unternehmen mit bestehenden oder in Aussicht genommenen Regulierungen von Gewässern nicht im Einklang steht;“
  * § 105 Abs 1 lit d: „ein schädlicher Einfluß auf den Lauf, die Höhe, das Gefälle oder die Ufer der natürlichen Gewässer herbeigeführt würde;“
  * § 105 Abs 1 lit e: „die Beschaffenheit des Wassers nachteilig beeinflußt würde;“
  * § 105 Abs 1 lit f: „eine wesentliche Behinderung des Gemeingebrauches, eine Gefährdung der notwendigen Wasserversorgung, der Landeskultur oder eine wesentliche Beeinträchtigung oder Gefährdung eines Denkmales von geschichtlicher, künstlerischer oder kultureller Bedeutung oder eines Naturdenkmales, der ästhetischen Wirkung eines Ortsbildes oder der Naturschönheit oder des Tier- und Pflanzenbestandes entstehen kann;“
  * § 105 Abs 1 lit g: „die beabsichtigte Wasseranlage, falls sie für ein industrielles Unternehmen bestimmt ist, einer landwirtschaftlichen Benutzung des Gewässers unüberwindliche Hindernisse bereiten würde und dieser Widerstreit der Interessen sich ohne Nachteil für das industrielle Unternehmen durch Bestimmung eines anderen Standortes an dem betreffenden Gewässer beheben ließe;“
  * § 105 Abs 1 lit h: „durch die Art der beabsichtigten Anlage eine Verschwendung des Wassers eintreten würde;“
  * § 105 Abs 1 lit i: „sich ergibt, daß ein Unternehmen zur Ausnutzung der motorischen Kraft eines öffentlichen Gewässers einer möglichst vollständigen wirtschaftlichen Ausnutzung der in Anspruch genommenen Wasserkraft nicht entspricht;“
  * § 105 Abs 1 lit k: „zum Nachteile des Inlandes Wasser ins Ausland abgeleitet werden soll;“
  * § 105 Abs 1 lit l: „das Vorhaben den Interessen der wasserwirtschaftlichen Planung an der Sicherung der Trink- und Nutzwasserversorgung widerspricht.“
  * § 105 Abs 1 lit m: „eine wesentliche Beeinträchtigung des ökologischen Zustandes der Gewässer zu besorgen ist;“
  * § 105 Abs 1 lit n: „sich eine wesentliche Beeinträchtigung der sich aus anderen gemeinschaftsrechtlichen Vorschriften resultierenden Zielsetzungen ergibt.“
  * § 105 Abs 2 Satz 1: „Die nach Abs. 1 vorzuschreibenden Auflagen haben erforderlichenfalls auch Maßnahmen betreffend die Lagerung und sonstige Behandlung von Abfällen, die beim Betrieb der Wasseranlage zu erwarten sind, sowie Maßnahmen für den Fall der Unterbrechung des Betriebes und für Störfälle zu umfassen, soweit nicht I. Hauptstück 8a. Abschnitt der Gewerbeordnung Anwendung finden.“
  * § 105 Abs 2 Satz 2: „Die Wasserrechtsbehörde kann weiters zulassen, daß bestimmte Auflagen erst ab einem dem Zeitaufwand der hiefür erforderlichen Maßnahmen entsprechend festzulegenden Zeitpunkt nach Inbetriebnahme der Anlage oder von Teilen der Anlage eingehalten werden müssen, wenn dagegen vom Standpunkt des Schutzes fremder Rechte oder der in Abs. 1 genannten öffentlichen Interessen keine Bedenken bestehen.“
* **§ 106 WRG:**
  * § 106 Satz 1: „Ergibt sich schon aus den nach § 104 durchzuführenden Erhebungen auf unzweifelhafte Weise, daß das Unternehmen aus öffentlichen Rücksichten unzulässig ist, so ist das Gesuch abzuweisen.“
  * § 106 Satz 2: „Andere gegen ein Unternehmen obwaltende Bedenken hat die Wasserrechtsbehörde dem Gesuchsteller zur allfälligen Aufklärung oder Abänderung des Entwurfes unter Festsetzung einer kalendermäßig zu bestimmenden angemessenen Frist mitzuteilen.“
  * § 106 Satz 3: „Mit fruchtlosem Ablauf dieser Frist gilt das Ansuchen als zurückgezogen.“
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 im RIS (Justiz und VwGH, Normsuche); gelesen:
* OGH **RS0082213** (`ECLI:AT:OGH0002:1972:RS0082213`): »Die Aufzählung der "öffentlichen Interessen" ist eine beispielsweise.«
* VwGH Ra 2022/07/0015 (`ECLI:AT:VWGH:2024:RA2022070015.L01`): Überschreitet die Verschlechterung eines Oberflächenwasserkörpers eine Güteklasse, gilt § 104a Abs 2; alle Voraussetzungen der Z 1 bis 3 müssen kumulativ vorliegen.
* VwGH Ra 2023/07/0019 (`ECLI:AT:VWGH:2024:RA2023070019.L06`): § 104a Abs 2 Z 2 enthält zwei Tatbestände, die durch »und/oder« verbunden sind; der VwGH versteht sie als Alternativen.
* VwGH Ra 2022/07/0164 (`ECLI:AT:VWGH:2024:RA2022070164.L05`): § 104a ist im Verfahren nach § 21a nicht anzuwenden.
* VwGH 2006/07/0123 (`ECLI:AT:VWGH:2008:2006070123.X12`) und Ra 2021/07/0003 (`ECLI:AT:VWGH:2022:RA2021070003.L05`): Abweisung nach § 106 nur bei unzweifelhafter Unzulässigkeit; nicht allein, weil eine lit des § 104 Abs 1 berührt ist.

## Spannungen

### planungsorganBeschwerde
**Art:** Gesetzgebungsrest in § 104a Abs 3 Satz 4
§ 104a Abs 3 Satz 4 spricht von der »dreimonatigen Frist« und einer Beschwerde an den Verwaltungsgerichtshof. Seit BGBl I 97/2013 führt der Weg zum Verwaltungsgericht (Frist nach § 7 Abs 4 VwGVG) und weiter zur Revision; eine dreimonatige Frist gibt es nicht mehr. Der Satz stammt aus der früheren Fassung. Fehlerseite in `site/fehler/`.

**Wortlautfragen ohne eigenen Rechtssatz:**
* § 104 Abs 1 Satz 1 sagt »vornehmlich insbesondere« und verweist mit »öffentliche Rücksichten (§ 106)« auf den Paragrafen der Abweisung.
* § 104 Abs 3 (Höhe 15 m, 500 000 m³, Flusskraftwerke ausgenommen) und § 100 Abs 1 lit d (30 m, 5 Millionen m³) sind verschiedene Schwellen: Die erste betrifft das Gutachten der Staubeckenkommission, die zweite die Zuständigkeit.
* § 105 Abs 1 zählt lit a bis n ohne lit j (im RIS und in der Fassung seit dem letzten Umbau so; die Fassung von 1959 wurde nicht geprüft).

## Annahmen

* Welche Auswirkungen erwartet werden und ob Vorkehrungen getroffen sind, gibt der Aufrufer als Wertung an; das Gutachten ersetzt das Modell nicht.
* Die Frist nach § 106 rechnet `WRG.Abwasser33b.fristHandlungCovidOffen`: `reaktionAm` ist der Tag der Aufgabe zur Post oder des Einlangens; fällt die Frist ins Frühjahr 2020, ist sie nach ihrem Ende `offen`.
* Die Einordnung in die Güteklassen und die Wasserrahmenrichtlinie (Art 4) ist Teil der Wertung, ob den Vorgaben entgegensteht.

## Befunde

* **Befund in Alltagssprache (`wrg_104a_alle_drei`):** Eine Ausnahme vom Verschlechterungsverbot braucht alle drei Voraussetzungen; sie begründet keinen Anspruch auf Bewilligung.
* **Befund in Alltagssprache (`wrg_105_nur_moeglich`):** Berührt ein Vorhaben ein öffentliches Interesse, folgt daraus nicht automatisch die Abweisung.
* **Befund in Alltagssprache (`wrg_106_fristfiktion`):** Ein Ansuchen gilt nur dann als zurückgezogen, wenn eine kalendermäßig bestimmte Frist gesetzt wurde und fruchtlos abgelaufen ist; eine verspätete Antwort ändert daran nichts.

## Nicht modelliert

Der Unterlagenkatalog des § 103 und die Prüfungspunkte des § 104 Abs 1 und die Gründe des § 104a Abs 4 (Darlegung im Gewässerbewirtschaftungsplan).

@nicht-modelliert 10010290/p103/abs1/satz1: Antragsunterlagen, Katalog ohne eigene Rechtsfolge
@nicht-modelliert 10010290/p103/abs1/strich1/satz1: Antragsunterlagen, Katalog
@nicht-modelliert 10010290/p103/abs1/strich1/lita: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/litb: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/litc: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/litd: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/lite: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/litf: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/litg: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/lith: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/liti: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/litj: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/litk: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/litl: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/litm: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/litn: Antragsunterlage
@nicht-modelliert 10010290/p103/abs1/strich1/lito: Antragsunterlage
@nicht-modelliert 10010290/p103/abs2: Verordnungsermächtigung
@nicht-modelliert 10010290/p104/abs1/satz1: Katalog der Prüfungspunkte im Verfahren (§ 104 Abs 1), ohne eigene Rechtsfolge
@nicht-modelliert 10010290/p104/abs1/lita: Prüfungspunkt
@nicht-modelliert 10010290/p104/abs1/litb: Prüfungspunkt
@nicht-modelliert 10010290/p104/abs1/litc: Prüfungspunkt
@nicht-modelliert 10010290/p104/abs1/litd: Prüfungspunkt
@nicht-modelliert 10010290/p104/abs1/lite: Prüfungspunkt
@nicht-modelliert 10010290/p104/abs1/litf: Prüfungspunkt
@nicht-modelliert 10010290/p104/abs1/litg: Prüfungspunkt
@nicht-modelliert 10010290/p104/abs1/lith: Prüfungspunkt
@nicht-modelliert 10010290/p104/abs1/liti: Prüfungspunkt
@nicht-modelliert 10010290/p104/abs1/litj: Prüfungspunkt
@nicht-modelliert 10010290/p104/abs2/satz1: Beiziehungen zur Untersuchung, reine Anordnung
@nicht-modelliert 10010290/p104/abs4/satz2: Unterlagen für die grundsätzliche Beurteilung
@nicht-modelliert 10010290/p104a/abs3/satz4: Gesetzgebungsrest mit Frist, die es nicht mehr gibt (Fehlerseite)
@nicht-modelliert 10010290/p104a/abs4: Darlegung im Nationalen Gewässerbewirtschaftungsplan
@nicht-modelliert 10010290/p104a/abs3/satz1: Pflicht zur Beiziehung ohne eigene Bedingung; ihre Verletzung geht in planungsorganBeschwerde als `nachweislichBeigezogen` ein
@nicht-modelliert 10010290/p105/abs1/lita: Ob das Interesse berührt ist, ist eine Wertung der Behörde; sie geht in folge105 als berührtes Interesse ein
@nicht-modelliert 10010290/p105/abs1/litb: Ob das Interesse berührt ist, ist eine Wertung der Behörde; sie geht in folge105 als berührtes Interesse ein
@nicht-modelliert 10010290/p105/abs1/litc: Ob das Interesse berührt ist, ist eine Wertung der Behörde; sie geht in folge105 als berührtes Interesse ein
@nicht-modelliert 10010290/p105/abs1/litd: Ob das Interesse berührt ist, ist eine Wertung der Behörde; sie geht in folge105 als berührtes Interesse ein
@nicht-modelliert 10010290/p105/abs1/lite: Ob das Interesse berührt ist, ist eine Wertung der Behörde; sie geht in folge105 als berührtes Interesse ein
@nicht-modelliert 10010290/p105/abs1/litf: Ob das Interesse berührt ist, ist eine Wertung der Behörde; sie geht in folge105 als berührtes Interesse ein
@nicht-modelliert 10010290/p105/abs1/lith: Ob das Interesse berührt ist, ist eine Wertung der Behörde; sie geht in folge105 als berührtes Interesse ein
@nicht-modelliert 10010290/p105/abs1/liti: Ob das Interesse berührt ist, ist eine Wertung der Behörde; sie geht in folge105 als berührtes Interesse ein
@nicht-modelliert 10010290/p105/abs1/litk: Ob das Interesse berührt ist, ist eine Wertung der Behörde; sie geht in folge105 als berührtes Interesse ein
@nicht-modelliert 10010290/p105/abs1/litl: Ob das Interesse berührt ist, ist eine Wertung der Behörde; sie geht in folge105 als berührtes Interesse ein
@nicht-modelliert 10010290/p105/abs1/litm: Ob das Interesse berührt ist, ist eine Wertung der Behörde; sie geht in folge105 als berührtes Interesse ein
@nicht-modelliert 10010290/p105/abs1/litn: Ob das Interesse berührt ist, ist eine Wertung der Behörde; sie geht in folge105 als berührtes Interesse ein

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 103 bis 106 WRG: Vorprüfung, Verschlechterungsverbot, öffentliche Interessen | `wrg_104a_alle_drei`, `wrg_105_nur_moeglich`, `wrg_106_fristfiktion`

set_option autoImplicit false

namespace AustrianLawLean.WRG.Bewilligungspruefung103

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.WRG.Abwasser33b (fristHandlungCovidOffen)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- **§ 104 Abs 2 Satz 2:** Von der Befassung der Stellen nach § 108 und der Gemeinden kann abgesehen werden bei minderer Bedeutung, ohne gewichtige Bedenken
    des Planungsorgans oder wenn die Sachverständigen reichen. `ja` heißt: darf abgesehen werden (Ermessen).
    @key p104/abs2/satz2 -/
def darfAbsehen (mindereBedeutung keineGewichtigenBedenken sachverstaendigeAusreichend : Wertung) : Wertung :=
  oder mindereBedeutung (oder keineGewichtigenBedenken sachverstaendigeAusreichend)

/-- **§ 104 Abs 3:** Gutachten der Staubeckenkommission bei Talsperren und Speichern, ausgenommen Flusskraftwerke, über 15 m Höhe über Gründungssohle oder
    mehr als 500 000 m³ zusätzlicher Wassermenge.
    @key p104/abs3 -/
def staubeckenGutachten (talsperreOderSpeicher flusskraftwerk : Wertung) (hoeheCm zusatzM3 : Nat) : Wertung :=
  und talsperreOderSpeicher (und (nicht flusskraftwerk) (ofBool (decide (1500 < hoeheCm) || decide (500000 < zusatzM3))))

/-- Umfang der Untersuchung nach § 104 Abs 4. -/
inductive Untersuchung104 where
  /-- Vorerst nur, ob grundsätzliche Bedenken bestehen. -/
  | nurGrundsaetzlich
  /-- Nicht nach diesem Absatz beschränkt. -/
  | nichtBeschraenkt
  | offen
  deriving DecidableEq, Repr

/-- **§ 104 Abs 4 Satz 1:** Auf Antrag des Bewilligungswerbers ist die Untersuchung vorerst auf die grundsätzlichen Bedenken zu beschränken.
    @key p104/abs4/satz1 -/
def untersuchungsumfang (antragBewilligungswerber : Wertung) : Untersuchung104 :=
  match antragBewilligungswerber with
  | .ja => .nurGrundsaetzlich
  | .nein => .nichtBeschraenkt
  | .offen => .offen

/-- **Satz (Beschränkung nur auf Antrag):** -/
theorem wrg_104_beschraenkung :
    untersuchungsumfang .ja = .nurGrundsaetzlich ∧ untersuchungsumfang .nein = .nichtBeschraenkt ∧ untersuchungsumfang .offen = .offen := by decide

/-- **Satz (Staubeckenkommission, Grenzen):** 15 m und 500 000 m³ genügen nicht; Flusskraftwerke sind ausgenommen. -/
theorem wrg_staubecken_grenzen :
    staubeckenGutachten .ja .nein 1500 500000 = .nein ∧ staubeckenGutachten .ja .nein 1501 0 = .ja ∧
    staubeckenGutachten .ja .nein 0 500001 = .ja ∧ staubeckenGutachten .ja .ja 9000 9000000 = .nein := by decide

/-- **§ 104 Abs 5:** Erhebliche negative Auswirkungen auf den Gewässerzustand: Die Auswirkungen stehen den Vorgaben des Art 4 RL 2000/60/EG oder §§ 30a ff,
    104a entgegen und sind bezogen auf eine biologische Qualitätskomponente signifikant stärker oder stören den chemischen oder mengenmäßigen Zielzustand
    vergleichbar stark.
    @key p104/abs5/satz1
    @key p104/abs5/z1
    @key p104/abs5/z2 -/
def erheblicheNegativeAuswirkung (vorgabenEntgegen biologischSignifikant chemischOderMengenVergleichbar : Wertung) : Wertung :=
  und vorgabenEntgegen (oder biologischSignifikant chemischOderMengenVergleichbar)

/-- Merkmale des § 104a Abs 1. -/
structure Vorhaben104a where
  /-- Z 1: Änderung der Hydromorphologie eines Oberflächenwasserkörpers oder des Wasserspiegels eines Grundwasserkörpers. -/
  hydromorphOderSpiegel : Wertung
  /-- Z 1 lit a: guter Zustand oder gutes Potential wird nicht erreicht. -/
  nichtErreichen : Wertung
  /-- Z 1 lit b: Verschlechterung des Zustandes. -/
  verschlechterung : Wertung
  /-- Z 2: Schadstoffeinträge verschlechtern einen Oberflächenwasserkörper von sehr gut auf gut. -/
  schadstoffSehrGutZuGut : Wertung
  /-- Z 2: Folge einer neuen nachhaltigen Entwicklungstätigkeit. -/
  neueEntwicklungstaetigkeit : Wertung

/-- **§ 104a Abs 1:** Fällt das Vorhaben unter das Verschlechterungsverbot? Solche Vorhaben sind „jedenfalls“ Vorhaben mit Auswirkungen auf öffentliche
    Rücksichten (§§ 104 Abs 1, 106).
    @key p104a/abs1/satz1
    @key p104a/abs1/z1/satz1
    @key p104a/abs1/z1/lita
    @key p104a/abs1/z1/litb
    @key p104a/abs1/z2
    @key p104a/abs1/s1 -/
def faelltUnter104a (v : Vorhaben104a) : Wertung :=
  oder (und v.hydromorphOderSpiegel (oder v.nichtErreichen v.verschlechterung)) (und v.schadstoffSehrGutZuGut v.neueEntwicklungstaetigkeit)

/-- **Satz (§ 104a Abs 1):** Beide Buchstaben der Z 1 genügen; die Z 2 braucht zusätzlich die neue nachhaltige Entwicklungstätigkeit. -/
theorem wrg_104a_tatbestand :
    faelltUnter104a ⟨.ja, .ja, .nein, .nein, .nein⟩ = .ja ∧ faelltUnter104a ⟨.ja, .nein, .ja, .nein, .nein⟩ = .ja ∧
    faelltUnter104a ⟨.nein, .ja, .ja, .nein, .nein⟩ = .nein ∧ faelltUnter104a ⟨.nein, .nein, .nein, .ja, .ja⟩ = .ja ∧
    faelltUnter104a ⟨.nein, .nein, .nein, .ja, .nein⟩ = .nein := by decide

/-- Ergebnis der Prüfung nach § 104a Abs 2. -/
inductive Ausnahme104a where
  /-- Das Vorhaben fällt nicht unter Abs 1: § 104a sagt nichts. -/
  | nichtUnter104a
  /-- Eine Voraussetzung fehlt: Die Bewilligung darf nicht erteilt werden. -/
  | versagt
  /-- Die Voraussetzungen liegen vor; ein Anspruch folgt daraus nicht („kann nur erteilt werden“). -/
  | nichtGesperrt
  | offen
  deriving DecidableEq, Repr

/-- **§ 104a Abs 2:** Alle praktikablen Vorkehrungen (Z 1), übergeordnetes öffentliches Interesse oder überwiegender Nutzen (Z 2, „und/oder“) und keine
    wesentlich bessere Umweltoption wegen Technik oder unverhältnismäßiger Kosten (Z 3).
    @key p104a/abs2/satz1
    @key p104a/abs2/z1
    @key p104a/abs2/z2
    @key p104a/abs2/z3 -/
def ausnahme104a (v : Vorhaben104a) (vorkehrungen uebergeordnetesInteresse nutzenUeberwiegt keineBessereOption : Wertung) : Ausnahme104a :=
  match faelltUnter104a v with
  | .nein => .nichtUnter104a
  | .offen => .offen
  | .ja =>
    match und vorkehrungen (und (oder uebergeordnetesInteresse nutzenUeberwiegt) keineBessereOption) with
    | .ja => .nichtGesperrt
    | .nein => .versagt
    | .offen => .offen

/-- **Satz (alle drei):** Fehlt eine der drei Ziffern, ist versagt; bei Z 2 genügt eine der beiden Alternativen. -/
theorem wrg_104a_alle_drei :
    ausnahme104a ⟨.ja, .nein, .ja, .nein, .nein⟩ .ja .ja .nein .ja = .nichtGesperrt ∧
    ausnahme104a ⟨.ja, .nein, .ja, .nein, .nein⟩ .ja .nein .ja .ja = .nichtGesperrt ∧
    ausnahme104a ⟨.ja, .nein, .ja, .nein, .nein⟩ .nein .ja .ja .ja = .versagt ∧
    ausnahme104a ⟨.ja, .nein, .ja, .nein, .nein⟩ .ja .nein .nein .ja = .versagt ∧
    ausnahme104a ⟨.ja, .nein, .ja, .nein, .nein⟩ .ja .ja .ja .nein = .versagt ∧
    ausnahme104a ⟨.nein, .nein, .nein, .nein, .nein⟩ .nein .nein .nein .nein = .nichtUnter104a := by decide

/-- **§ 104a Abs 3 Satz 2:** Das wasserwirtschaftliche Planungsorgan kann im Rahmen seiner Parteistellung (§ 55 Abs 5) gegen den Bescheid, der ein
    Abweichen zugesteht, Beschwerde erheben, wenn es nicht nachweislich beigezogen wurde oder der Bescheid seiner begründeten negativen Stellungnahme
    widerspricht.
    @key p104a/abs3/satz2 -/
def planungsorganBeschwerde (abweichenZugestanden parteistellung nachweislichBeigezogen widerspruchZurStellungnahme : Wertung) : Wertung :=
  und abweichenZugestanden (und parteistellung (oder (nicht nachweislichBeigezogen) widerspruchZurStellungnahme))

/-- **§ 104a Abs 3 Satz 3:** Revision an den Verwaltungsgerichtshof gegen das Erkenntnis eines Verwaltungsgerichts, im Rahmen der Parteistellung. `nein`
    heißt nur: nicht nach diesem Satz.
    @key p104a/abs3/satz3 -/
def planungsorganRevision (parteistellung erkenntnisEinesVerwaltungsgerichts : Wertung) : Wertung := und parteistellung erkenntnisEinesVerwaltungsgerichts

/-- **Satz (Revision):** Ohne Parteistellung oder ohne Erkenntnis keine Revision nach diesem Satz. -/
theorem wrg_planungsorgan_revision_104a :
    planungsorganRevision .ja .ja = .ja ∧ planungsorganRevision .nein .ja = .nein ∧ planungsorganRevision .ja .nein = .nein := by decide

/-- **Satz (Planungsorgan):** Beigezogen und ohne Widerspruch: keine Beschwerde nach diesem Satz. -/
theorem wrg_planungsorgan_beschwerde_104a :
    planungsorganBeschwerde .ja .ja .ja .nein = .nein ∧ planungsorganBeschwerde .ja .ja .nein .nein = .ja ∧
    planungsorganBeschwerde .ja .ja .ja .ja = .ja ∧ planungsorganBeschwerde .ja .nein .nein .ja = .nein := by decide

/-- Die Interessen, die § 105 Abs 1 aufzählt, ohne lit g (ihre Bedingungen rechnet `litGErfuellt`); lit j gibt es nicht. -/
inductive Interesse105 where
  | litA
  | litB
  | litC
  | litD
  | litE
  | litF
  | litH
  | litI
  | litK
  | litL
  | litM
  | litN
  deriving DecidableEq, Repr

/-- **§ 105 Abs 1 lit g:** Industrielle Wasseranlage, die einer landwirtschaftlichen Benutzung unüberwindliche Hindernisse bereitet, wobei sich der
    Widerstreit ohne Nachteil für das Unternehmen durch einen anderen Standort am Gewässer beheben ließe.
    @key p105/abs1/litg -/
def litGErfuellt (industriell unueberwindlichesHindernis andererStandortOhneNachteil : Wertung) : Wertung :=
  und industriell (und unueberwindlichesHindernis andererStandortOhneNachteil)

/-- Folge nach § 105 Abs 1. -/
inductive Folge105 where
  /-- Ein aufgezähltes Interesse ist berührt: Abweisung oder Auflagen sind möglich, nicht zwingend. -/
  | abweisungOderAuflagenMoeglich
  /-- Kein aufgezähltes Interesse: Andere öffentliche Interessen sind möglich (Aufzählung „insbesondere“). -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 105 Abs 1:** Die Aufzählung ist nicht abschließend; die Folge ist ein „kann“. `beruehrt`: die nach Wertung der Behörde berührten Interessen;
    `litg`: die Bedingungen der lit g (`litGErfuellt`).
    @key p105/abs1/satz1 -/
def folge105 (beruehrt : List Interesse105) (litg : Wertung) : Folge105 :=
  if !beruehrt.isEmpty then .abweisungOderAuflagenMoeglich
  else match litg with
    | .ja => .abweisungOderAuflagenMoeglich
    | _ => .offen

/-- **Satz (kein Automatismus):** Auch bei berührtem Interesse folgt höchstens die Möglichkeit; ohne aufgezähltes Interesse bleibt es offen; lit g nur mit
    allen drei Bedingungen. -/
theorem wrg_105_nur_moeglich :
    folge105 [.litE] .nein = .abweisungOderAuflagenMoeglich ∧ folge105 [] .nein = .offen ∧ folge105 [] .offen = .offen ∧
    folge105 [] (litGErfuellt .ja .ja .nein) = .offen ∧ folge105 [] (litGErfuellt .ja .ja .ja) = .abweisungOderAuflagenMoeglich := by decide

/-- **§ 105 Abs 2 Satz 1:** Auflagen zu Abfällen, Betriebsunterbrechung und Störfällen, soweit erforderlich und soweit nicht der 8a-Abschnitt der GewO gilt.
    @key p105/abs2/satz1 -/
def auflagenAbfallStoerfall (erforderlich gewo8aAnwendbar : Wertung) : Wertung := und erforderlich (nicht gewo8aAnwendbar)

/-- **§ 105 Abs 2 Satz 2:** Die Behörde kann zulassen, dass Auflagen erst nach Inbetriebnahme einzuhalten sind, wenn vom Standpunkt fremder Rechte und
    öffentlicher Interessen keine Bedenken bestehen. `ja`: darf zugelassen werden.
    @key p105/abs2/satz2 -/
def spaetereEinhaltungZulaessig (keineBedenkenFremdeRechte keineBedenkenOeffentlich : Wertung) : Wertung :=
  und keineBedenkenFremdeRechte keineBedenkenOeffentlich

/-- **Satz (Auflagen):** Mit GewO-8a-Regime keine Auflage nach Abs 2; spätere Einhaltung braucht beide Unbedenklichkeiten. -/
theorem wrg_105_auflagen :
    auflagenAbfallStoerfall .ja .nein = .ja ∧ auflagenAbfallStoerfall .ja .ja = .nein ∧
    spaetereEinhaltungZulaessig .ja .nein = .nein ∧ spaetereEinhaltungZulaessig .ja .ja = .ja := by decide

/-- Der nächste Schritt nach der Vorprüfung (§ 106). -/
inductive Schritt106 where
  /-- Unzweifelhaft unzulässig: Abweisung ohne Verhandlung. -/
  | abweisen
  /-- Andere Bedenken: Mitteilung mit kalendermäßig bestimmter Frist zur Aufklärung oder Abänderung. -/
  | fristZurAufklaerung
  | weiter
  | offen
  deriving DecidableEq, Repr

/-- **§ 106 Satz 1 und 2:** Abweisung nur bei unzweifelhafter Unzulässigkeit; sonstige Bedenken sind mit Frist mitzuteilen.
    @key p106/t1/satz1
    @key p106/t1/satz2 -/
def vorpruefung (unzweifelhaftUnzulaessig andereBedenken : Wertung) : Schritt106 :=
  match unzweifelhaftUnzulaessig, andereBedenken with
  | .ja, _ => .abweisen
  | .offen, _ => .offen
  | .nein, .ja => .fristZurAufklaerung
  | .nein, .nein => .weiter
  | .nein, .offen => .offen

/-- **Satz (Vorprüfung):** -/
theorem wrg_106_vorpruefung :
    vorpruefung .ja .nein = .abweisen ∧ vorpruefung .nein .ja = .fristZurAufklaerung ∧ vorpruefung .nein .nein = .weiter ∧
    vorpruefung .offen .ja = .offen := by decide

/-- **§ 106 Satz 3:** Mit fruchtlosem Ablauf der gesetzten Frist gilt das Ansuchen als zurückgezogen. Ohne kalendermäßig bestimmte Frist tritt nichts
    ein. `mitgeteilt`: Tag der Mitteilung, `reaktionAm`: Tag der Aufklärung oder Abänderung (Aufgabe zur Post, § 33 Abs 3 AVG), `heute`: Stichtag.
    Unmögliche Angaben (Reaktion nach `heute` oder vor der Mitteilung, Frist vor der Mitteilung, Mitteilung vor 2000) und das Frühjahr 2020: `offen`.
    @key p106/t1/satz3 -/
def giltAlsZurueckgezogen (mitgeteilt : Datum) (gesetzteFrist reaktionAm : Option Datum) (heute : Datum) : Wertung :=
  match gesetzteFrist with
  | none => .nein
  | some f =>
    if Datum.lt mitgeteilt ⟨2000, 1, 1⟩ || Datum.lt f mitgeteilt || (reaktionAm.map (fun r => Datum.lt r mitgeteilt || Datum.lt heute r)).getD false
    then .offen
    else
      let rechtzeitig := (reaktionAm.map (fristHandlungCovidOffen mitgeteilt f)).getD .nein
      und (nicht rechtzeitig) (nicht (fristHandlungCovidOffen mitgeteilt f heute))

/-- **Satz (Fristfiktion):** Ohne Frist keine Fiktion; am letzten Tag noch nicht; endet die Frist am Samstag, dem 7. März 2026, so läuft sie erst am Montag
    ab. Wer erst am Dienstag antwortet, hat zu spät geantwortet. -/
theorem wrg_106_fristfiktion :
    giltAlsZurueckgezogen ⟨2026, 2, 2⟩ none none ⟨2026, 4, 1⟩ = .nein ∧
    giltAlsZurueckgezogen ⟨2026, 2, 2⟩ (some ⟨2026, 3, 7⟩) none ⟨2026, 3, 9⟩ = .nein ∧
    giltAlsZurueckgezogen ⟨2026, 2, 2⟩ (some ⟨2026, 3, 7⟩) none ⟨2026, 3, 10⟩ = .ja ∧
    giltAlsZurueckgezogen ⟨2026, 2, 2⟩ (some ⟨2026, 3, 7⟩) (some ⟨2026, 3, 9⟩) ⟨2026, 3, 20⟩ = .nein ∧
    giltAlsZurueckgezogen ⟨2026, 2, 2⟩ (some ⟨2026, 3, 7⟩) (some ⟨2026, 3, 10⟩) ⟨2026, 3, 20⟩ = .ja := by decide +kernel

/-- **Satz (Fristfiktion, Grenzen):** Unmögliche Angaben, das Frühjahr 2020 und ein Fristende vor dem Jahr 2000 bleiben offen. -/
theorem wrg_106_fristfiktion_offen :
    giltAlsZurueckgezogen ⟨2026, 2, 2⟩ (some ⟨2026, 3, 7⟩) (some ⟨2026, 3, 10⟩) ⟨2026, 3, 9⟩ = .offen ∧
    giltAlsZurueckgezogen ⟨2026, 2, 2⟩ (some ⟨2026, 3, 7⟩) (some ⟨2026, 2, 1⟩) ⟨2026, 3, 20⟩ = .offen ∧
    giltAlsZurueckgezogen ⟨2026, 3, 8⟩ (some ⟨2026, 3, 7⟩) none ⟨2026, 3, 20⟩ = .offen ∧
    giltAlsZurueckgezogen ⟨1999, 2, 2⟩ (some ⟨2026, 3, 7⟩) none ⟨2026, 3, 20⟩ = .offen ∧
    giltAlsZurueckgezogen ⟨2020, 2, 1⟩ (some ⟨2020, 4, 1⟩) none ⟨2020, 4, 2⟩ = .offen ∧
    giltAlsZurueckgezogen ⟨2020, 2, 1⟩ (some ⟨2020, 4, 1⟩) none ⟨2020, 4, 1⟩ = .nein ∧
    giltAlsZurueckgezogen ⟨2000, 1, 1⟩ (some ⟨2000, 2, 1⟩) none ⟨2000, 3, 1⟩ = .ja ∧
    giltAlsZurueckgezogen ⟨1999, 12, 31⟩ (some ⟨2000, 2, 1⟩) none ⟨2000, 3, 1⟩ = .offen ∧
    giltAlsZurueckgezogen ⟨2026, 2, 2⟩ (some ⟨2026, 2, 2⟩) none ⟨2026, 3, 1⟩ = .ja ∧
    giltAlsZurueckgezogen ⟨2026, 2, 2⟩ (some ⟨2026, 3, 7⟩) (some ⟨2026, 2, 2⟩) ⟨2026, 3, 20⟩ = .nein ∧
    giltAlsZurueckgezogen ⟨2026, 2, 2⟩ (some ⟨2026, 3, 7⟩) (some ⟨2026, 3, 9⟩) ⟨2026, 3, 9⟩ = .nein := by decide +kernel

/-- **Satz (Vorprüfung, Tafeln):** Jeder der drei Gründe erlaubt das Absehen; erhebliche Auswirkungen brauchen das Entgegenstehen und eine der beiden Störungen. -/
theorem wrg_104_tafeln :
    darfAbsehen .ja .nein .nein = .ja ∧ darfAbsehen .nein .ja .nein = .ja ∧ darfAbsehen .nein .nein .ja = .ja ∧ darfAbsehen .nein .nein .nein = .nein ∧
    erheblicheNegativeAuswirkung .ja .ja .nein = .ja ∧ erheblicheNegativeAuswirkung .ja .nein .ja = .ja ∧
    erheblicheNegativeAuswirkung .nein .ja .ja = .nein ∧ erheblicheNegativeAuswirkung .ja .nein .nein = .nein := by decide

end AustrianLawLean.WRG.Bewilligungspruefung103
