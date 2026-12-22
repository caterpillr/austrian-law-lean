import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.VersaeumungWiedereinsetzung
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.ZPO.TagsatzungAnberaumung
import AustrianLawLean.ZPO.TagsatzungErstreckung
import AustrianLawLean.ZPO.Verhandlungsoeffentlichkeit171
import AustrianLawLean.ZPO.Verhandlungsprotokoll207
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.EO.Fristart78
import AustrianLawLean.EO.Antraege50

/-!
# Grundbuchsstand, Säumnis, Fristen und Verhandlung (§§ 55a, 56, 57, 58, 59, 59a EO)

Das Modul erfasst die amtswegige Erhebung des Grundbuchsstands (§ 55a), die Folgen des Nichterscheinens und der Fristversäumung mit der als Zustimmung geltenden Säumnis (§ 56), die Präklusion und die Verständigung von der Erstreckung (§ 57), die Unerstreckbarkeit der Fristen, den Ausschluss der Wiedereinsetzung und den Fristbeginn bei Zustimmung (§ 58), die nicht öffentliche Verhandlung und das Protokoll (§ 59) sowie die Verhandlung mit Wort- und Bildübertragung (§ 59a). Fristen rechnen über `Grundlagen.Fristende` und `Fristart78.ende78`; Säumnis, Wiedereinsetzung, Fristverlängerung, Öffentlichkeit, Protokoll und Videotagsatzung werden mit den ZPO-Modulen abgeglichen.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 55a (`NOR40034052`), § 56 (`NOR40237076`), § 57 (`NOR40233577`), § 58 (`NOR40237077`), § 59 (`NOR40237078`), § 59a (`NOR40254173`).

Zitate:
* **§ 55a EO:**
  * § 55a Satz 1: „Ist für eine Entscheidung des Gerichts die Kenntnis des Grundbuchsstands von Bedeutung, so hat es diesen von Amts wegen zu erheben.“
  * § 55a Satz 2: „Bei unverbücherten Liegenschaften und Superädifikaten ist in die Liegenschafts- und Bauwerkskartei Einsicht zu nehmen.“
* **§ 56 EO:**
  * § 56 Abs 1: „Wird nach den Vorschriften dieses Gesetzes eine mündliche Verhandlung anberaumt oder vom Gericht die Einvernehmung von Parteien oder sonstigen Beteiligten angeordnet, so steht das Nichterscheinen der zur Verhandlung oder zur Einvernehmung gehörig geladenen Personen der Aufnahme und Fortsetzung der Verhandlung und der gerichtlichen Beschlussfassung nicht entgegen.“
  * § 56 Abs 2 Satz 1: „Wenn der Verhandlung oder Einvernehmung ein Antrag einer Partei oder ein von Amts wegen in Aussicht genommenes Vorgehen des Gerichts zugrunde liegt, so sind, falls das Gesetz nichts anderes bestimmt, diejenigen Personen, die trotz gehöriger Ladung nicht erscheinen, als diesem Antrag oder diesem Vorgehen zustimmend zu behandeln.“
  * § 56 Abs 2 Satz 2: „Der wesentliche Inhalt des Antrags oder des von Amts wegen in Aussicht genommenen Vorgehens und die mit dem Nichterscheinen verbundenen Rechtsfolgen sind in der Ladung anzugeben.“
  * § 56 Abs 3: „Die vorstehenden Bestimmungen gelten auch für die Versäumung von Fristen, die für schriftliche Erklärungen oder Äußerungen der Parteien oder sonstigen Beteiligten gegeben werden.“
* **§ 57 EO:**
  * § 57 Abs 1 Satz 1: „Anträge, Erinnerungen und Einwendungen, zu deren Anbringung eine Tagsatzung bestimmt ist, können von den zur selben nicht erschienenen, gehörig geladenen Personen nachträglich nicht mehr vorgebracht werden.“
  * § 57 Abs 1 Satz 2: „Das Gleiche gilt von der Versäumung einer Tagsatzung, bei welcher ein Widerspruch erhoben werden konnte.“
  * § 57 Abs 2: „Von der Erstreckung einer zur mündlichen Verhandlung, zur Einvernehmung von Parteien oder sonstigen Beteiligten, zur Anbringung von Anträgen, Erinnerungen und Einwendungen oder zur Erhebung eines Widerspruches bestimmten Tagsatzung sind die trotz gehöriger Ladung zur ersten Tagsatzung nicht erschienenen Personen nicht zu verständigen.“
* **§ 58 EO:**
  * § 58 Abs 1: „Die im gegenwärtigen Gesetz bestimmten Fristen sind, wenn nicht bezüglich einzelner derselben etwas anderes angeordnet ist, unerstreckbar.“
  * § 58 Abs 2: „Eine Wiedereinsetzung in den vorigen Stand findet wegen Versäumens einer Frist oder einer Tagsatzung nicht statt; dies gilt jedoch nicht für die im Laufe eines Exekutionsverfahrens und aus Anlass desselben sich ergebenden Prozesses, die nach den Bestimmungen der ZPO zu verhandeln und zu entscheiden sind.“
  * § 58 Abs 3: „Beginnt eine Frist mit dem Einlangen eines Antrags bei Gericht und wird die mit dem Antrag verbundene Rechtsfolge auch bei einer Zustimmung zum Antrag des Antragsgegners vorgesehen, so beginnt in diesem Fall die Frist mit dem Einlangen der Zustimmung bei Gericht oder mangels einer solchen mit dem Ablauf der zur Äußerung festgelegten Frist.“
* **§ 59 EO:**
  * § 59 Abs 1: „Die mündliche Verhandlung im Exekutionsverfahren ist nicht öffentlich.“
  * § 59 Abs 2: „Bei jeder solchen mündlichen Verhandlung ist durch den Richter oder einen Schriftführer ein Protokoll aufzunehmen.“
  * § 59 Abs 3 Satz 1: „Dasselbe hat die Namen der bei der Tagsatzung anwesenden Parteien und sonstigen Beteiligten, ferner eine kurze Angabe über den Gang und Inhalt der Verhandlung, über die während der Tagsatzung gestellten, nicht vor Beschlussfassung wieder zurückgezogenen Anträge und endlich die vom Gericht verkündeten Entscheidungen und Verfügungen zu enthalten.“
  * § 59 Abs 3 Satz 2: „Den Anwesenden steht es frei, zur Wahrung ihrer Rechte die protokollarische Feststellung einzelner Punkte oder einzelner bei der Tagsatzung von ihnen selbst oder von anderen abgegebenen Erklärungen zu verlangen.“
  * § 59 Abs 4: „Das Protokoll ist, sofern nichts anderes im gegenwärtigen Gesetz angeordnet ist, nur vom Richter und dem der Tagsatzung beigezogenen Schriftführer zu unterschreiben.“
* **§ 59a EO:**
  * § 59a Satz 1: „Das Gericht kann mündliche Verhandlungen, Tagsatzungen und Einvernehmungen mit Ausnahme des Versteigerungstermins unter Verwendung geeigneter technischer Kommunikationsmittel zur Wort- und Bildübertragung durchführen, sofern die persönliche Anwesenheit der Parteien oder der zu vernehmenden Person für die Durchführung des Verfahrens und die Entscheidungsfindung nicht erforderlich ist, diese Vorgangsweise unter dem Gesichtspunkt der Verfahrensökonomie tunlich ist und die technischen Voraussetzungen vorhanden sind, um die Durchführung verfahrenskonform sicherzustellen.“
  * § 59a Satz 2: „Die Parteien können eine solche Vorgangsweise bei Gericht lediglich anregen.“
  * § 59a Satz 3: „Die Parteien und sonstige geladene Personen sind berechtigt, persönlich am Gericht anwesend zu sein, wenn sie dies mindestens drei Tage vor der mündlichen Verhandlung, Tagsatzung oder Einvernehmung schriftlich bekanntgeben“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 55a (6 Treffer, alle gelesen), § 56 (21 Treffer, nur die ersten zehn gelesen, die übrigen nicht gelesen), § 57 (1 Treffer, gelesen), § 58 (8 Treffer, alle gelesen), § 59 (2 Treffer, gelesen), § 59a (0 Treffer). VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 55a, OGH **RS0129430** (`ECLI:AT:OGH0002:2014:RS0129430`, 3Ob5/14b; 2014-02-19): »Hat das vom Grundbuchsgericht verschiedene Bewilligungsgericht auf ein sich aus dem Grundbuch ergebendes Bewilligungshindernis (hier: Belastungs‑ und Veräußerungsverbot) erkennbar nicht Bedacht genommen, hat das Grundbuchsgericht den Vollzug der bewilligten Eintragung abzulehnen.« Einordnung: Ergänzung zu § 55a: die Folge für das Grundbuchsgericht, wenn das Bewilligungsgericht den Grundbuchsstand übergangen hat; Sicht Rechtsprechung in `vollzugAblehnen55a`, siehe Spannung ‚Vollzug der Eintragung durch das Grundbuchsgericht‘.
* § 55a, OGH **RS0126778** (`ECLI:AT:OGH0002:2011:RS0126778`, 3Ob175/10x; 2011-04-13): »Der Betreibende muss zwar grundsätzlich bei einem Antrag auf Exekution zur Sicherstellung durch Zwangsverwaltung (§ 374 EO) behaupten und bescheinigen, dass der Sicherungszweck durch Pfandrechtsvormerkung nicht vollständig erreicht werden kann. Die Behauptung kann aber unterbleiben, wenn dem Gericht nach dem für die Exekution bedeutsamen Grundbuchsstand (§ 55a EO) der Umstand bekannt ist, dass eine Pfandrechtsvormerkung wegen eines eingetragenen Veräußerungs- und Belastungsverbots unzulässig wäre.« Einordnung: Anwendung des § 55a auf die Behauptungslast nach § 374; Sicht Rechtsprechung in `behauptung374_55a`, siehe Spannung ‚Behauptung nach § 374 bei bekanntem Grundbuchsstand‘; die Sicherungsmittel des § 374 stehen in `Sicherungsexekution374`.
* § 55a, LG Feldkirch **RFE0000183** (`ECLI:AT:LG00929:2008:RFE0000183`, 2R309/08v; 2008-12-03; Gericht zweiter Instanz, nicht bindend): »1. Auch wenn seit der Einführung des § 55a EO, der die amtswegige Berücksichtigung des Grundbuchsstandes anordnet, im Exekutionsverfahren in der Regel die Beibringung einer Grundbuchsabschrift nicht mehr erforderlich ist, kann die Notwendigkeit der Kenntnis des aktuellen Grundbuchstandes den Zuspruch der mit der Beschaffung einer Grundbuchsabfrage verbundenen Barauslagen rechtfertigen. 2. Die mit der automationsunterstützten Besorgung von Grundbuchsabschriften verbundene Mühewaltung eines Rechtsanwaltes stellt einen Vorgang dar, der von der Wertigkeit einer Besprechung im Fernsprechweg vergleichbar ist und daher nach TP 8 RAT zu entlohnen ist. Daraus folgt, dass solche Erhebungen (abgesehen von den damit verbundenen Barauslagen) durch den Einheitssatz nach § 23 RATG abgegolten sind.« Einordnung: Kosten der Grundbuchsabfrage, siehe Spannung ‚Kosten der Grundbuchsabfrage‘; nicht modelliert (Kostenrecht).
* § 55a, OLG Wien **RW0000434** (`ECLI:AT:OLG0009:2008:RW0000434`, 1R82/08y; 2008-07-07; Gericht zweiter Instanz, nicht bindend): »1. Grundsätzlich darf die Exekution zur Sicherstellung durch Zwangsverwaltung nur dann bewilligt werden, wenn der Sicherungszweck nicht schon durch ein exekutives Pfandrecht oder eine bücherliche Pfandrechtsvormerkung erreichbar ist. Ein rechtsgeschäftliches Pfandrecht schließt die Zwangsverwaltung durch Sicherstellung hingegen nicht aus. 2. Solange ein Eigentümer eines allfälligen Superädifikates sein Recht nicht mit Klage nach § 37 EO geltend macht, ist ein Bauwerk als Zubehör im Liegenschaftsexekutionsverfahren zu behandeln. 3. Die Kosten der Einholung eines Firmenbuchauszuges sind bei einer Exekution nach § 331 EO im Zusammenhang mit Ansprüchen des Verpflichteten gegen eine Gesellschaft zur Rechtsverwirklichung notwendig.« Einordnung: Punkte 1 und 2 betreffen § 374 und das Superädifikat als Zubehör, Punkt 3 die Kosten eines Firmenbuchauszugs; keine Aussage zu § 55a selbst, nicht modelliert.
* § 55a, LG für ZRS Graz **RGZ0000022** (`ECLI:AT:LG00638:2007:RGZ0000022`, 4R157/07y; 2007-05-24; Gericht zweiter Instanz, nicht bindend): »Kosten einer Grundbuchsabschrift stellen grundsätzlich keine zur Rechtsverwirklichung notwendigen Kosten mehr dar.« Einordnung: Kosten einer Grundbuchsabschrift, siehe Spannung ‚Kosten der Grundbuchsabfrage‘; nicht modelliert.
* § 55a, LG Leoben **RLE0000015** (`ECLI:AT:LG00609:2004:RLE0000015`, 32R147/04v; 2004-12-09; Gericht zweiter Instanz, nicht bindend): »§ 55a EO steht der Abgeltung von Kosten für die Beischaffung eines Grundbuchsauszugs nicht entgegen.« Einordnung: Kosten eines Grundbuchsauszugs, siehe Spannung ‚Kosten der Grundbuchsabfrage‘; nicht modelliert.
* § 56, OGH **RS0002114** (`ECLI:AT:OGH0002:1951:RS0002114`, 1Ob623/50; 1Ob643/52; 1Ob910/52; 8Ob134/62; 5Ob95/68; 8Ob128/68; 1Ob248/69; 5Ob153/72; 4Ob353/74; 4Ob301/86; 1Ob692/89; 4Ob78/95; 4Ob200/00s; 4Ob178/04m; 4Ob85/05m; 2Ob196/25z; 7Ob143/26v; 2026-09-17): »Eine einstweilige Verfügung ist nicht schon deshalb zu erlassen, weil gemäß § 56 EO die Zustimmung des Antragsgegners zu ihrer Erlassung anzunehmen ist.« Einordnung: Einschränkung der Säumnisfolge: die Zustimmung ersetzt die Prüfung der Voraussetzungen nicht, siehe Spannung ‚Zustimmung ist keine Stattgebung‘.
* § 56, OGH **RS0002078** (`ECLI:AT:OGH0002:1973:RS0002078`, 3Ob122/73; 3Ob92/89; 3Ob73/13a; 7Ob173/25d; 7Ob143/26v; 2026-09-17): »Die Säumnisfolge der anzunehmenden Zustimmung tritt nur bei ausdrücklicher Ankündigung dieser Rechtsfolge ein (ebenso Pollak System2, 498, Fasching II, 719/20).« Einordnung: Einschränkung des § 56 Abs 2 (Sicht Rechtsprechung in `zustimmung56`), siehe Spannung ‚Säumnisfolge nur bei Ankündigung‘.
* § 56, OGH **RS0002100** (`ECLI:AT:OGH0002:1937:RS0002100`, 2Ob787/37; 6Ob366/97k; 4Ob177/08w; 1Ob26/13z; 7Ob173/25d; 2025-10-22): »Der Gegner der gefährdeten Partei, der, zur Äußerung über den Antrag auf Erlassung der einstweiligen Verfügung aufgefordert, diese Äußerung nicht fristgerecht erstattet, ist von der Erhebung des Widerspruches gemäß § 397 Abs 1 EO ausgeschlossen.« Einordnung: Anwendung des § 56 Abs 3 im Provisorialverfahren mit der Folge des § 397 Abs 1; die Folge nach § 397 rechnet `Widerspruch397.widerspruchNach397`.
* § 56, OGH **RS0002096** (`ECLI:AT:OGH0002:1978:RS0002096`, 3Ob102/78; 4Ob301/86; 3Ob259/06v; 7Ob81/21v; 7Ob188/21d; 2021-11-24): »Die mit dem fruchtlosen Ablauf der Äußerungsfrist eingetretenen Säumnisfolgen werden durch eine verspätete Stellungnahme nicht aufgehoben. Andernfalls hätte die Erteilung einer Frist keine Bedeutung und würde es von der früheren oder späteren Erledigung des Aufschiebungsantrages abhängen, ob auf Einwendungen des Aufschiebungsgegners einzugehen ist.« Einordnung: Quelle: bestätigt, dass die Säumnis mit dem Fristablauf eintritt; `fristVersaeumt56` rechnet eine verspätete Äußerung als Versäumung (`fristVersaeumt56_feiertag`).
* § 56, OLG Wien **RW0000958** (`ECLI:AT:OLG0009:2019:RW0000958`, 133R52/19y; 2019-07-12; Gericht zweiter Instanz, nicht bindend): »Dem Gegner der gefährdeten Partei muss in einer Bescheinigungstagsatzung kein Fragerecht eröffnet werden. Das rechtliche Gehör ist gewahrt, wenn der Gegner zu den Ergebnissen des Bescheinigungsverfahrens Stellung nehmen kann.« Einordnung: Rechtliches Gehör in der Bescheinigungstagsatzung; keine Aussage zur Säumnisfolge, nicht modelliert.
* § 56, OGH **RS0001611** (`ECLI:AT:OGH0002:1992:RS0001611`, 3Ob119/92; 3Ob100/92; 3Ob125/93 (3Ob1123/93 -3Ob1126/93); 3Ob254/97t; 3Ob308/99m; 3Ob17/01y; 3Ob167/04m; 6Ob36/08z; 3Ob239/16t; 8Ob113/17a; 2018-03-23): »Durch den nach der angefochtenen Entscheidung und nach Erhebung des außerordentlichen Revisionsrekurses eingebrachten Einstellungsantrag, über den noch nicht entschieden wurde, ist die Beschwer noch nicht, auch nicht teilweise, weggefallen. Sieht man von Fällen ab, in denen eine andere Entscheidung als die Bewilligung denkunmöglich ist (so etwa im Fall eines von beiden Parteien gemeinsam gestellten Einstellungsantrages), so bewirkt ein Antrag, dessen Bewilligung bei einem Rechtsmittel zum Wegfall des Rechtsschutzinteresses führt, dies vor dem Eintritt der Rechtskraft der Entscheidung über den Antrag nur dann, wenn er vom Rechtsmittelwerber stammt und durch die Entscheidung über das Rechtsmittel die Erledigung des Antrages nicht ersetzt oder bindend beeinflusst werden kann.« Einordnung: Beschwer bei einem nachträglich gestellten Einstellungsantrag; Rechtsmittelrecht, nicht modelliert.
* § 56, OGH **RS0001069** (`ECLI:AT:OGH0002:1966:RS0001069`, 3Ob46/66; 3Ob19/71; 3Ob78/13m; 2013-05-15): »Ungeachtet der Tatsache, dass der nicht bei der Tagsatzung erschienene Gegner als dem Antrag zustimmend anzusehen ist, hat das Gericht bei der Entscheidung über einen Einstellungsantrag dessen gesetzliche Begründung zu prüfen (GlUNF 1039).« Einordnung: Einschränkung wie RS0002114 (Einstellungsantrag), siehe Spannung ‚Zustimmung ist keine Stattgebung‘.
* § 56, OGH **RS0002103** (`ECLI:AT:OGH0002:1989:RS0002103`, 4Ob81/89; 4Ob126/01k; 4Ob93/02h; 2002-04-22): »In der EO ist die Frage, ob im Provisorialverfahren nach Erstattung einer aufgetragenen Äußerung (§§ 56 Abs 3, 402 Abs 2 EO) die Einbringung weiterer Äußerungsschriftsätze (oder ein Schriftsatzwechsel) zulässig ist, nicht geregelt. Obwohl § 78 EO die Anwendung der allgemeinen Bestimmungen der ZPO über Klage, Klagebeantwortung und Streitverhandlung (§§ 226 bis 265 ZPO - in diesem Titel regelt § 258 ZPO auch die Frage des weiteren Schriftsatzwechsels nach der Klagebeantwortung -) nicht angeordnet hat, weil diese Bestimmungen nach ihrem Inhalt im Exekutionsverfahren weitgehend bedeutungslos sind, sind im Provisorialverfahren (§§ 378 ff EO) die Grundsätze der ZPO über die Unanfechtbarkeit der Zulassung oder Zurückweisung weiterer (Äußerungs-) Schriftsätze dennoch analog anzuwenden.« Einordnung: Weitere Äußerungsschriftsätze im Provisorialverfahren: analoge Anwendung der ZPO; nicht Gegenstand des § 56, nicht modelliert.
* § 56, OGH **RS0112958** (`ECLI:AT:OGH0002:1999:RS0112958`, 3Ob308/99m; 1999-12-22): »Die betreibende Partei ist wegen ihrer Nichtäußerung zum Einstellungsantrag nach § 40 EO als diesem zustimmend zu behandeln (§ 56 Abs 3 EO).« Einordnung: Quelle: Anwendung des § 56 Abs 3 auf den Einstellungsantrag nach § 40 (`zustimmung56`, Sicht Wortlaut).
* § 56, OGH **RS0002896** (`ECLI:AT:OGH0002:1975:RS0002896`, 1Ob127/75; 7Ob529/89; 3Ob94/99s; 1999-08-25): »Zum Verhältnis dieser Bestimmungen zueinander.« Einordnung: Der Rechtssatz hat keinen eigenen Inhalt; nicht eingeordnet.
* § 57, OGH **RS0002121** (`ECLI:AT:OGH0002:1986:RS0002121`, 3Ob83/86; 1986-09-17): »Umstände, die gemäß § 57 Abs 1 EO nicht mehr vorgebracht werden dürfen, stellen auch keinen zulässigen Rekursgrund dar.« Einordnung: Ergänzung zu § 57 Abs 1: die Präklusion wirkt auch im Rekurs (in `praeklusion57` als ‚nachträglich‘ mitgerechnet; Folgerung).
* § 58, OGH **RS0002122** (`ECLI:AT:OGH0002:1953:RS0002122`, 1Ob242/53; 7Ob198/63; 7Ob557/82; 4Ob302/83; 4Ob27/97t; 8Ob86/97y; 3Ob273/99i; 17Ob6/07t; 4Ob59/07s; 2Ob199/12x (2Ob200/12v; 2Ob201/12s); 7Ob84/24i; 2024-05-22): »Wenn das Erstgericht entgegen der Bestimmung der §§ 402, 65 und 58 EO gegen die Versäumung einer Rekursfrist im Exekutions- (Provisorial-) verfahren die Wiedereinsetzung in den vorigen Stand bewilligt hat, ist der Rekurs meritorisch zu erledigen.« Einordnung: Folge einer entgegen § 58 Abs 2 bewilligten Wiedereinsetzung im Rechtsmittelverfahren (meritorische Erledigung); nicht modelliert.
* § 58, OGH **RS0002135** (`ECLI:AT:OGH0002:1982:RS0002135`, 7Ob557/82; 4Ob302/83; 10Os45/84 (10Os46/84); 4Ob301/86; 4Ob340/87; 3Ob1/89; 4Ob22/90; 4Ob35/90; 3Ob54/90 (3Ob55/90; 3Ob56/90); 5Ob75/90; 3Ob1057/91; 4Ob50/94; 4Ob1076/94; 1Ob34/94; 4Ob1142/94; 4Ob20/95; 4Ob37/03z; 4Ob93/05p; 3Ob251/06t; 17Ob6/07t; 6Ob207/07w; 2Ob199/12x (2Ob200/12v; 2Ob201/12s); 3Ob10/14p; 5Ob88/20g; 7Ob84/24i; 2024-05-22): »Eine entgegen den Bestimmungen der §§ 402, 65 und 58 Abs 2 EO bewilligte Wiedereinsetzung in den vorigen Stand wegen Versäumung der Rekursfrist ist unwirksam und für die Rechtsmittelinstanz unbeachtlich.« Einordnung: Folge einer entgegen § 58 Abs 2 bewilligten Wiedereinsetzung (unwirksam); `wiedereinsetzung58` gibt `ausgeschlossen`, die Unwirksamkeit selbst ist nicht modelliert.
* § 58, OGH **RS0118764** (`ECLI:AT:OGH0002:2004:RS0118764`, 3Ob175/03m (3Ob214/03x); 2004-03-25): »Der Ausschluss der Wiedereinsetzung in den vorigen Stand nach § 58 Abs 2 EO gilt nicht im Vollstreckbarerklärungsverfahren nach §§ 79 ff EO, und zwar unabhängig davon, ob die EuGVVO, die LGVÜ/EuGVÜ oder sonst ein Vollstreckungsabkommen (in casu: Vertrag zwischen der Volksrepublik Jugoslawien und der Republik Österreich über die gegenseitige Anerkennung und Vollstreckung von Schiedssprüchen und Schiedsvergleichen in Handelssachen BGBl 1961/115) anzuwenden sind oder nicht.« Einordnung: Einschränkung des § 58 Abs 2 (Sicht Rechtsprechung in `wiedereinsetzung58`), siehe Spannung ‚Wiedereinsetzung im Vollstreckbarerklärungsverfahren‘.
* § 58, OGH **RS0108043** (`ECLI:AT:OGH0002:1997:RS0108043`, 3Ob87/97h; 3Ob208/97b; 1997-11-12): »Die Wiedereinsetzung gegen die Versäumung der Frist zum Widerspruch ist zulässig.« Einordnung: Nach den Normen des Rechtssatzes (§ 58 Abs 2, § 84 EO in der damaligen Fassung, LGVÜ) zum Widerspruch im Vollstreckbarerklärungsverfahren; frühere Fassung; wie RS0118764.
* § 58, LG Feldkirch **RFE0000024** (`ECLI:AT:0LG0929:1997:RFE0000024`, 2R80/97y; 1997-03-12; Gericht zweiter Instanz, nicht bindend): »"Ausweisen" im Sinne des § 231 Abs 2 EO bedeutet Einbringung der Klage beim zuständigen Exekutionsgericht.« Einordnung: Betrifft § 231 Abs 2 EO; keine Aussage zu § 58, nicht modelliert.
* § 58, LG Feldkirch **RFE0000023** (`ECLI:AT:0LG0929:1997:RFE0000023`, 2R80/97y; 1997-03-12; Gericht zweiter Instanz, nicht bindend): »Die Frist zur Einbringung einer Widerspruchsklage ist eine prozessuale Notfrist.« Einordnung: Die Frist zur Widerspruchsklage (§ 231) ist eine Notfrist der ZPO; betrifft nicht die Fristen des § 58 Abs 1, nicht modelliert.
* § 58, LG Feldkirch **RFE0000025** (`ECLI:AT:0LG0929:1997:RFE0000025`, 2R80/97y; 1997-03-12; Gericht zweiter Instanz, nicht bindend): »Bei Umbestellung des Verfahrenshelfers beginnt die Frist mit Zustellung des Bestellungsbeschlusses an den neu bestellten Verfahrenshelfer.« Einordnung: Beginn der Frist bei Umbestellung des Verfahrenshelfers (§ 231); nicht modelliert.
* § 58, OGH **RS0002128** (`ECLI:AT:OGH0002:1966:RS0002128`, 3Ob83/66; 1966-08-03): »Unterlassung einer Rechtsmittelbelehrung verlängert die Rekursfrist nicht.« Einordnung: Quelle zu § 58 Abs 1: die Rekursfrist wird nicht verlängert (`erstreckung58`; Folgerung).
* § 59, OGH **RS0123429** (`ECLI:AT:OGH0002:2008:RS0123429`, 8Ob49/08a; 2008-04-28): »Die Unterlassung der in § 87 Abs 3 KO angeordneten Einvernahme stellt ungeachtet der Tatsache, dass diese Vernehmung auch im Weg des § 173 Abs 3 KO (§ 59 EO) durchgeführt werden kann, eine Mangelhaftigkeit des Verfahrens dar.« Einordnung: Konkursverfahren (§ 173 KO); Einvernahme nach § 59 EO, keine Aussage zu § 59 selbst, nicht modelliert.
* § 59, OGH **RS0058571** (`ECLI:AT:OGH0002:1995:RS0058571`, 3Ob49/95; 1995-05-29): »In einem gerichtlichen Protokoll werden bestimmte Vorgänge beurkundet (vgl § 212 Abs 1 und § 215 Abs 1 ZPO sowie § 59 Abs 3 EO) und es liefert gemäß § 215 Abs 1 ZPO nur darüber vollen Beweis. Die Unterfertigung des Protokolls (und die Unterlassung eines Widerspruchs gemäß § 212 ZPO) durch die Parteien hat daher nur die Bedeutung, daß sich diese mit der Richtigkeit der Beurkundung einverstanden erklären. Dies gilt auch für das Exekutionsverfahren (hier: Protokollierung des vom Gericht in der Verteilungstagsatzung erstatteten Vorschlags für die Verteilung des Meistbots).« Einordnung: Beweiskraft des Protokolls und Bedeutung einer Unterfertigung durch die Parteien; stimmt mit `unterschrift59` überein (die Parteien unterschreiben nicht), die Beweiskraft ist nicht modelliert.

## Spannungen

### Säumnisfolge nur bei Ankündigung
**Art:** Einschränkung

**Wortlaut:** § 56 Abs 2 Satz 1 EO: „so sind, falls das Gesetz nichts anderes bestimmt, diejenigen Personen, die trotz gehöriger Ladung nicht erscheinen, als diesem Antrag oder diesem Vorgehen zustimmend zu behandeln.“ (NOR40237076)

**Rechtsprechung:** OGH RS0002078, 3Ob122/73 und weitere, zuletzt 2026-09-17: »Die Säumnisfolge der anzunehmenden Zustimmung tritt nur bei ausdrücklicher Ankündigung dieser Rechtsfolge ein«

**Modell:** Satz 2 verlangt die Angabe der Rechtsfolgen in der Ladung (`ankuendigung56`), nennt aber keine Folge, wenn sie fehlt. `zustimmung56` rechnet beide Sichten: nach dem Wortlaut tritt die Zustimmung auch ohne Ankündigung ein, nach der Rechtsprechung nicht; `zustimmungBeide56` gibt dann `offen` (`zustimmung56_sichten`). Mit Ankündigung stimmen die Sichten für alle Eingaben überein (`zustimmung56_angekuendigt`).

### Zustimmung ist keine Stattgebung
**Art:** Einschränkung

**Wortlaut:** § 56 Abs 2 Satz 1 EO: „als diesem Antrag oder diesem Vorgehen zustimmend zu behandeln.“ (NOR40237076)

**Rechtsprechung:** OGH RS0002114, 1Ob623/50 und weitere, zuletzt 2026-09-17: »Eine einstweilige Verfügung ist nicht schon deshalb zu erlassen, weil gemäß § 56 EO die Zustimmung des Antragsgegners zu ihrer Erlassung anzunehmen ist.« Ebenso OGH RS0001069, 3Ob46/66 und weitere, zuletzt 2013-05-15: »hat das Gericht bei der Entscheidung über einen Einstellungsantrag dessen gesetzliche Begründung zu prüfen«

**Modell:** `zustimmung56` liefert nur, ob die säumige Person als zustimmend gilt; die Entscheidung über den Antrag rechnet das Modul nicht, sie hängt an den Voraussetzungen der jeweiligen Bestimmung.

### Wiedereinsetzung im Vollstreckbarerklärungsverfahren
**Art:** Einschränkung

**Wortlaut:** § 58 Abs 2 EO: „Eine Wiedereinsetzung in den vorigen Stand findet wegen Versäumens einer Frist oder einer Tagsatzung nicht statt“ (NOR40237077)

**Rechtsprechung:** OGH RS0118764, 3Ob175/03m, 2004-03-25: »Der Ausschluss der Wiedereinsetzung in den vorigen Stand nach § 58 Abs 2 EO gilt nicht im Vollstreckbarerklärungsverfahren nach §§ 79 ff EO« Ebenso schon OGH RS0108043, 3Ob87/97h, 1997-11-12 (frühere Fassung): »Die Wiedereinsetzung gegen die Versäumung der Frist zum Widerspruch ist zulässig.«

**Modell:** `wiedereinsetzung58` rechnet für das Verfahren der Vollstreckbarerklärung beide Sichten: nach dem Wortlaut ausgeschlossen, nach der Rechtsprechung § 146 ZPO (`ZPO.VersaeumungWiedereinsetzung.wiedereinsetzungPflicht`); `wiedereinsetzungBeide58` gibt dann `offen` (`wiedereinsetzung58_sichten`).

### Vollzug der Eintragung durch das Grundbuchsgericht
**Art:** Ergänzung

**Wortlaut:** § 55a Satz 1 EO: „Ist für eine Entscheidung des Gerichts die Kenntnis des Grundbuchsstands von Bedeutung, so hat es diesen von Amts wegen zu erheben.“ (NOR40034052)

**Rechtsprechung:** OGH RS0129430, 3Ob5/14b, 2014-02-19: »Hat das vom Grundbuchsgericht verschiedene Bewilligungsgericht auf ein sich aus dem Grundbuch ergebendes Bewilligungshindernis (hier: Belastungs‑ und Veräußerungsverbot) erkennbar nicht Bedacht genommen, hat das Grundbuchsgericht den Vollzug der bewilligten Eintragung abzulehnen.«

**Modell:** § 55a sagt über den Vollzug durch das Grundbuchsgericht nichts. `vollzugAblehnen55a` rechnet beide Sichten: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung bei verschiedenen Gerichten und erkennbar übergangenem Hindernis `besteht`; `vollzugAblehnenBeide55a` gibt dann `offen` (`vollzugAblehnen55a_sichten`).

### Behauptung nach § 374 bei bekanntem Grundbuchsstand
**Art:** Ergänzung

**Wortlaut:** § 55a Satz 1 EO: „Ist für eine Entscheidung des Gerichts die Kenntnis des Grundbuchsstands von Bedeutung, so hat es diesen von Amts wegen zu erheben.“ (NOR40034052)

**Rechtsprechung:** OGH RS0126778, 3Ob175/10x, 2011-04-13: »Die Behauptung kann aber unterbleiben, wenn dem Gericht nach dem für die Exekution bedeutsamen Grundbuchsstand (§ 55a EO) der Umstand bekannt ist, dass eine Pfandrechtsvormerkung wegen eines eingetragenen Veräußerungs- und Belastungsverbots unzulässig wäre.«

**Modell:** § 55a sagt über die Behauptungslast nach § 374 nichts (§ 374 steht in `Sicherungsexekution374`). `behauptung374_55a` rechnet beide Sichten: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung grundsätzlich `besteht`, bei aus dem Grundbuch bekanntem Verbot `ausgeschlossen`; `behauptungBeide374_55a` gibt für alle Eingaben `offen` (`behauptung374_55a_sichten`, `behauptungBeide374_55a_offen`).

### Kosten der Grundbuchsabfrage
**Art:** Gerichte

**Wortlaut:** § 55a Satz 1 EO: „Ist für eine Entscheidung des Gerichts die Kenntnis des Grundbuchsstands von Bedeutung, so hat es diesen von Amts wegen zu erheben.“ (NOR40034052)

**Rechtsprechung:** LG für ZRS Graz RGZ0000022, 4R157/07y, 2007-05-24 (Gericht zweiter Instanz): »Kosten einer Grundbuchsabschrift stellen grundsätzlich keine zur Rechtsverwirklichung notwendigen Kosten mehr dar.« Dagegen LG Leoben RLE0000015, 32R147/04v, 2004-12-09 (Gericht zweiter Instanz): »§ 55a EO steht der Abgeltung von Kosten für die Beischaffung eines Grundbuchsauszugs nicht entgegen.« Vermittelnd LG Feldkirch RFE0000183, 2R309/08v, 2008-12-03 (Gericht zweiter Instanz): »kann die Notwendigkeit der Kenntnis des aktuellen Grundbuchstandes den Zuspruch der mit der Beschaffung einer Grundbuchsabfrage verbundenen Barauslagen rechtfertigen«

**Modell:** Das Modul rechnet keine Kosten; § 55a sagt zu ihnen nichts. Die uneinheitliche Rechtsprechung der Gerichte zweiter Instanz ist hier nur verzeichnet.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Bedeutung bei Satz 2 (§ 55a):** Satz 2 nennt keine eigene Voraussetzung. Ob die Bedeutung für eine Entscheidung (Satz 1) auch für die Einsicht in die Kartei gilt, ist eine Lesart (`Lesart55a`, `erhebungNach55a`): bedingt wie Satz 1 oder nach dem Wortlaut unbedingt. `erhebung55a` rechnet beide und gibt `offen`, wo sie abweichen (Bedeutung verneint oder offen, `erhebung55a_lesarten`); bei Bedeutung sind sie für alle Objekte und Quellen gleich (`erhebung55a_lesarten_gleich`). Für Superädifikate nennt § 55a nur die Kartei, für verbücherte Liegenschaften nur das Grundbuch; die jeweils andere Quelle ist ‚nicht geregelt‘.
* **Fristende an einem freien Tag (§ 56 Abs 3):** Das Ende einer vom Gericht gesetzten Äußerungsfrist verschiebt § 126 Abs 2 ZPO über § 78 EO (Verfahrensfrist, `Fristart78`; `fristEnde56`, `fristVersaeumt56_feiertag`), wie bei `ZPO.Bevollmaechtigte34.tagesfristEnde` (`fristEnde56_wie_34ZPO`).
* **Zustimmung nach Ablauf der Äußerungsfrist (§ 58 Abs 3):** Langt die Zustimmung erst nach dem frühesten Ende der Äußerungsfrist ein, sagt der Text nicht, ob noch die Zustimmung oder schon der Ablauf maßgebend ist: `offen` zwischen beiden (`beginn58`, `beginn58_beispiele`).
* **Zählweise der drei Tage (§ 59a Satz 3):** ‚mindestens drei Tage vor‘ kann den Abstand der Tage meinen (spätestens drei Tage vor dem Tag der Verhandlung) oder drei volle Tage dazwischen (spätestens vier Tage davor). Beides ist Lesart (`Zaehlung59a`, `bekanntgabeEnde59a`, `anwesenheitNach59a`); `anwesenheit59a` rechnet beide und gibt `offen`, wo sie abweichen. Ob ein freier Tag das Ende auf den vorangehenden Werktag vorverlegt, sagt der Text auch nicht: `offen` dazwischen (`anwesenheit59a_feiertag`). Der Satz endet in der RIS-Fassung ohne Schlusspunkt.
* **Voraussetzungen der Wort- und Bildübertragung (§ 59a Satz 1):** § 132a Abs 1 Satz 2 ZPO sagt ‚Voraussetzung ist‘, § 59a nur ‚sofern‘, ohne ‚nur‘. Ob die Voraussetzungen abschließend sind (fehlt eine, ist die Befugnis ausgeschlossen, wie in `ZPO.TagsatzungAnberaumung.videotagsatzungMoeglich`) oder nur hinreichend (fehlt eine, sagt Satz 1 nichts), ist eine Lesart (`Lesart59a`, `videoNach59a`). `video59a` rechnet beide und gibt bei fehlender Voraussetzung `offen` (`video59a_lesarten`). Nur in der Lesart ‚abschließend‘ stimmt § 59a ohne Widerspruch mit § 132a ZPO überein (`video59a_wie_132a`).

## Befunde

* **Fristrahmen wie in der ZPO (`fristEnde56_wie_34ZPO`):** Für alle Kalender, Zustelltage und Fristlängen ist das Ende der Äußerungsfrist des § 56 Abs 3 das von `ZPO.Bevollmaechtigte34.tagesfristEnde`.
* **Feiertag (`fristVersaeumt56_feiertag`):** Zustellung am 24. 11. 2026, 14 Tage: Der 8. 12. ist ein Feiertag, die Frist endet am 9. 12.; am 9. 12. nicht versäumt, ab 10. 12. versäumt; eine Äußerung am 15. 12. hebt die Säumnis nicht auf (RS0002096).
* **Ankündigung wie Androhung (`ankuendigung56_wie_145ZPO`):** Für jede Grundlage mit Antrag oder Vorgehen ist § 56 Abs 2 Satz 2 ein im Gesetz besonders bezeichneter Fall der Androhung nach § 145 ZPO (`ZPO.VersaeumungWiedereinsetzung.androhungErforderlich`).
* **Sichten zur Zustimmung (`zustimmung56_sichten`, `zustimmung56_angekuendigt`):** Ohne Ankündigung weichen Wortlaut und Rechtsprechung ab (`offen`), mit Ankündigung für alle Eingaben nicht.
* **Präklusion gegen Nachholung (`praeklusion57_gegen_145ZPO`):** Für alle Tage bis zum Schluss der Verhandlung erlaubt § 145 Abs 2 ZPO die Nachholung (`ZPO.VersaeumungWiedereinsetzung.nachholungMoeglich`), § 57 Abs 1 nicht.
* **Keine Verständigung (`verstaendigung57_gegen_139ZPO`):** Für jeden der vier Zwecke des § 57 Abs 2 sind die säumigen Personen nicht zu verständigen, nach § 139 ZPO (`ZPO.TagsatzungErstreckung.verstaendigungPflicht`) alle Geladenen.
* **Unerstreckbar wie eine Notfrist (`erstreckung58_gegen_128ZPO`):** Die gesetzliche Frist der EO rechnet wie eine Notfrist nach `ZPO.FristenFestsetzung.gerichtlicheVerlaengerung`, nicht wie eine gesetzliche Frist der ZPO.
* **Wiedereinsetzung (`wiedereinsetzung58_allgemein`, `wiedereinsetzung58_sichten`):** Für alle Anträge: im Exekutionsverfahren ausgeschlossen, im Prozess genau § 146 ZPO; bei der Vollstreckbarerklärung weichen die Sichten ab.
* **Fristbeginn (`beginn58_beispiele`):** Zustimmung vor dem frühesten Ende der Äußerungsfrist: ihr Tag; keine Zustimmung: das Ende der Äußerungsfrist (9. 12.); Zustimmung danach: `offen`.
* **Öffentlichkeit (`oeffentlich59_gegen_171ZPO`):** Die Verhandlung im Exekutionsverfahren ist nicht öffentlich, die vor dem erkennenden Gericht nach § 171 ZPO öffentlich.
* **Grundbuchsstand (`erhebung55a_lesarten`, `erhebung55a_lesarten_gleich`, `vollzugAblehnen55a_sichten`, `behauptungBeide374_55a_offen`):** Die Lesarten des Satzes 2 weichen nur ab, wenn die Bedeutung für eine Entscheidung verneint oder offen ist. Die Rechtssätze RS0129430 und RS0126778 gehen über § 55a hinaus; mit dem Wortlaut zusammen `offen`.
* **Protokoll (`protokoll59_wie_207ZPO`, `unterschrift59_gegen_212ZPO`):** Für Richter und Schriftführer dieselbe Protokollpflicht wie nach § 207 ZPO; die Unterschrift der Parteien, die die ZPO beim Vergleich verlangt, schließt § 59 Abs 4 aus (‚nur‘), ebenso die eines nicht beigezogenen Schriftführers.
* **Videoverhandlung (`video59a_wie_132a`, `video59a_lesarten`, `video59a_gegen_132a`):** In der Lesart ‚abschließend‘ ohne Widerspruch und bei nicht erforderlicher Anwesenheit für alle Wertungen gleich wie § 132a ZPO; fehlt eine Voraussetzung, schließt die ZPO aus, § 59a bleibt zwischen den Lesarten `offen`; ein rechtzeitiger Widerspruch schließt nur nach der ZPO aus; der Versteigerungstermin nur nach § 59a.
* **Rückwärtsfrist über den Feiertag (`anwesenheit59a_feiertag`):** Verhandlung am 11. 12. 2026: Bekanntgabe am 7. 12. rechtzeitig, am 8. 12. (Feiertag) `offen`, am 9. 12. nicht; Verhandlung am 14. 12.: am 10. 12. rechtzeitig, am 11. 12. `offen` (Zählweise).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht. § 59a gilt in dieser Fassung erst seit 14. Juli 2023 (§ 504 EO).
* Kodierung: Pflicht und Befugnis = `besteht`; ‚nicht‘, ‚nicht mehr‘, ‚unerstreckbar‘, ‚findet nicht statt‘, ‚nur vom‘, ‚mit Ausnahme‘ und ‚lediglich‘ = `ausgeschlossen`; der Text schweigt = ‚nicht geregelt‘. Lesarten (`Lesart55a`, `Lesart59a`, `Zaehlung59a`) sind Eingaben ohne Voreinstellung; die Funktionen ohne Lesart rechnen beide.
* Ladung, Erscheinen, Äußerung, Zustimmung, Ankündigung, Versteigerungstermin, Technik, schriftliche Bekanntgabe und Tage sind Tatsachen (Eingaben, Tage als `KalenderTag`); die Bedeutung des Grundbuchsstands, die Versäumung, die Tunlichkeit und die Erforderlichkeit der Anwesenheit sind Wertungen.
* Das Verfahren (Exekutionsverfahren oder Prozess nach der ZPO) ist Eingabe über `Antraege50.Verfahren50`; § 58 Abs 2 Halbsatz 2 und OGH RS0001878 tragen die Trennung.
* Der Zustelltag zählt bei § 56 Abs 3 nicht (§ 125 ZPO über § 78 EO).

## Mutationstest

`tools/mutiere.py` mit `-j 1` (ohne das Muster `musterProtokoll59`): 95 Mutanten, 83 gültig, 79 getötet, 4 überlebt, 12 ungültig. Die 4 Überlebenden sind gleichwertig: ‚<‘ statt ‚≤‘ zwischen Äußerungstag und Stichtag in `fristVersaeumt56` (bei Gleichheit rechnen beide Zweige denselben Tag); ein verneintes Ankündigungsmerkmal in der Wortlaut-Sicht von `zustimmungBeide56` (die Wortlaut-Sicht liest es nicht); vertauschte Argumente von `Zustaendigkeit5b.beide5b` in `wiedereinsetzungBeide58` und des Kleene-‚und‘ in `video59a` (in der damaligen Fassung, heute in `videoNach59a`; beide symmetrisch). Dieser erste Lauf ist der Endstand für die im Review nicht geänderten Definitionen.

Handmutanten des ersten Laufs (Kopien unter `~/scratch/eo/tmp-Saeumnis55a/`, nicht im Repo) für die Definitionen ohne gültigen Werkzeug-Mutanten und ohne Killer: `wiedereinsetzung58` (4 Zweige), `parteien59a` (feste Antwort statt `ZPO.TagsatzungAnberaumung.parteienRecht`) und `wiedereinsetzungBeide58` (Wortlaut-Sicht doppelt), getötet von `wiedereinsetzung58_allgemein`, `wiedereinsetzung58_sichten` und `parteien59a_beispiele`; die damaligen Handmutanten zu `behauptung374_55a` sind durch den Nachlauf ersetzt.

Nachlauf nach dem Review (Lesarten in § 55a Satz 2, § 59a Satz 1 und 3, Sichten zu RS0129430 und RS0126778, § 59 Abs 4), `tools/mutiere.py` mit `-j 1` nur für die geänderten und neuen Definitionen (`erhebungNach55a`, `erhebung55a`, `vollzugAblehnen55a`, `vollzugAblehnenBeide55a`, `behauptung374_55a`, `behauptungBeide374_55a`, `unterschrift59`, `videoNach59a`, `video59a`, `bekanntgabeEnde59a`, `anwesenheitNach59a`, `anwesenheit59a`): 37 Mutanten, 30 gültig, 25 getötet, 5 überlebt, 7 ungültig. Die 5 Überlebenden sind gleichwertig: vertauschte Argumente von `Zustaendigkeit5b.beide5b` in `erhebung55a` und `behauptungBeide374_55a` (symmetrisch); in `vollzugAblehnenBeide55a` vertauschte Wertungen in der Wortlaut-Sicht (sie liest sie nicht) und in der Rechtsprechungs-Sicht (Kleene-‚und‘, kommutativ); vertauschte Glieder des Kleene-‚und‘ in `videoNach59a`. Für `erhebungNach55a` und `behauptung374_55a` ohne gültigen Werkzeug-Mutanten 8 Handmutanten (je Zweig ein anderer Ausgang), alle getötet (`erhebung55a_beispiele`, `erhebung55a_lesarten`, `behauptung374_55a_sichten`, `behauptungBeide374_55a_offen`).

## Nicht modelliert

Nicht abgebildet sind die Kosten der Grundbuchsabfrage (siehe Spannung), die Entscheidung über den Antrag nach einer als Zustimmung geltenden Säumnis, der Widerspruch nach § 397, die Folgen einer entgegen § 58 Abs 2 bewilligten Wiedereinsetzung (RS0002135, RS0002122) und die Beweiskraft des Protokolls (RS0058571).

Alle Stellen der §§ 55a bis 59a sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 55a, 56, 57, 58, 59, 59a EO, OGH RS0002078, RS0118764, RS0129430 | `zustimmung56_sichten`, `fristEnde56_wie_34ZPO`, `fristVersaeumt56_feiertag`, `praeklusion57_gegen_145ZPO`, `wiedereinsetzung58_sichten`, `video59a_gegen_132a`, `anwesenheit59a_feiertag`

namespace AustrianLawLean.EO.Saeumnis55a

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel Fristfunktion argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b Unbeweglich5b)
open AustrianLawLean.EO.Fristart78 (Art78)
open AustrianLawLean.EO.Antraege50 (Verfahren50)

/-! ## Grundbuchsstand (§ 55a) -/

/-- Das Objekt, dessen Stand das Gericht kennen muss (§ 55a). -/
inductive Objekt55a where
  /-- Ein unbewegliches Gut nach `Zustaendigkeit5b.Unbeweglich5b`: eine verbücherte Liegenschaft (`buecherlich`) oder ein Superädifikat. -/
  | unbeweglich (u : Unbeweglich5b)
  /-- Eine unverbücherte Liegenschaft. -/
  | unverbuechert
  deriving DecidableEq, Repr

/-- Wo das Gericht den Stand erhebt. -/
inductive Quelle55a where
  /-- Im Grundbuch. -/
  | grundbuch
  /-- In der Liegenschafts- und Bauwerkskartei. -/
  | kartei
  deriving DecidableEq, Repr

/-- Wie § 55a Satz 2 zur Voraussetzung des Satzes 1 steht (Lesart, keine Voreinstellung). -/
inductive Lesart55a where
  /-- Die Voraussetzung des Satzes 1 (die Kenntnis ist für eine Entscheidung von Bedeutung) gilt auch für die Einsicht in die Kartei. -/
  | bedingt
  /-- Satz 2 nach seinem Wortlaut, ohne eigene Voraussetzung: die Einsicht ist in jedem Fall zu nehmen. -/
  | unbedingt
  deriving DecidableEq, Repr

/-- **§ 55a Satz 1 und 2 (eine Lesart):** Hat das Gericht den Stand von Amts wegen in dieser Quelle zu erheben? Bei einer verbücherten Liegenschaft im Grundbuch, wenn die Kenntnis ‚für eine Entscheidung des Gerichts … von Bedeutung‘ ist (Wertung, Satz 1). Bei unverbücherten Liegenschaften und Superädifikaten in der Liegenschafts- und Bauwerkskartei (Satz 2): nach `Lesart55a.bedingt` unter derselben Voraussetzung, nach `Lesart55a.unbedingt` stets (`besteht`). Die andere Quelle nennt § 55a für das Objekt nicht (‚nicht geregelt‘).
    * @key p55a/t1/satz1
    * @key p55a/t1/satz2 -/
def erhebungNach55a (l : Lesart55a) (bedeutung : Wertung) (o : Objekt55a) (q : Quelle55a) : Ausgang :=
  match o, q with
  | .unbeweglich (.buecherlich _ _), .grundbuch => folgeWenn bedeutung
  | .unbeweglich (.superaedifikat _), .kartei | .unverbuechert, .kartei =>
    match l with
    | .bedingt => folgeWenn bedeutung
    | .unbedingt => .besteht
  | _, _ => .nichtGeregelt

/-- **§ 55a Satz 1 und 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen` (`Zustaendigkeit5b.beide5b`).
    * @key p55a/t1/satz1
    * @key p55a/t1/satz2 -/
def erhebung55a (bedeutung : Wertung) (o : Objekt55a) (q : Quelle55a) : Ausgang :=
  beide5b (erhebungNach55a .bedingt bedeutung o q) (erhebungNach55a .unbedingt bedeutung o q)

/-- **§ 55a mit OGH RS0129430 (je Sicht):** Hat das Grundbuchsgericht den Vollzug der bewilligten Eintragung abzulehnen? Nach dem **Wortlaut** sagt § 55a über den Vollzug durch das Grundbuchsgericht nichts (‚nicht geregelt‘). Nach der **Rechtsprechung**: wenn ‚das vom Grundbuchsgericht verschiedene Bewilligungsgericht‘ (Gerichte als Zahlen) ‚auf ein sich aus dem Grundbuch ergebendes Bewilligungshindernis … erkennbar nicht Bedacht genommen‘ hat (zwei Wertungen), `besteht`; dasselbe Gericht oder sonst ‚nicht geregelt‘.
    * @key p55a/t1/satz1 -/
def vollzugAblehnen55a (s : Sicht5b) (bewilligungsgericht grundbuchsgericht : Nat) (hindernisAusGrundbuch nichtBedachtGenommen : Wertung) :
    Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung =>
    if bewilligungsgericht = grundbuchsgericht then .nichtGeregelt
    else folgeWenn (Wertung.und hindernisAusGrundbuch nichtBedachtGenommen)

/-- **§ 55a mit OGH RS0129430 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p55a/t1/satz1 -/
def vollzugAblehnenBeide55a (bewilligungsgericht grundbuchsgericht : Nat) (hindernisAusGrundbuch nichtBedachtGenommen : Wertung) : Ausgang :=
  beide5b (vollzugAblehnen55a .wortlaut bewilligungsgericht grundbuchsgericht hindernisAusGrundbuch nichtBedachtGenommen)
    (vollzugAblehnen55a .rechtsprechung bewilligungsgericht grundbuchsgericht hindernisAusGrundbuch nichtBedachtGenommen)

/-- **§ 55a mit OGH RS0126778 (je Sicht, Rechtsprechung zu § 374):** Muss der Betreibende im Antrag auf Exekution zur Sicherstellung durch Zwangsverwaltung behaupten, dass der Sicherungszweck durch Pfandrechtsvormerkung nicht vollständig erreicht werden kann? Nach dem **Wortlaut** sagt § 55a über diese Behauptung nichts (‚nicht geregelt‘; § 374 steht in `Sicherungsexekution374`). Nach der **Rechtsprechung** ‚grundsätzlich‘ ja (`besteht`); die Behauptung ‚kann aber unterbleiben‘, wenn dem Gericht nach dem Grundbuchsstand (§ 55a) bekannt ist, dass die Vormerkung wegen eines eingetragenen Veräußerungs- und Belastungsverbots unzulässig wäre (Wertung): dann `ausgeschlossen`.
    * @key p55a/t1/satz1 -/
def behauptung374_55a (s : Sicht5b) (verbotAusGrundbuchBekannt : Wertung) : Ausgang :=
  match s, verbotAusGrundbuchBekannt with
  | .wortlaut, _ => .nichtGeregelt
  | .rechtsprechung, .ja => .ausgeschlossen
  | .rechtsprechung, .nein => .besteht
  | .rechtsprechung, .offen => .offen

/-- **§ 55a mit OGH RS0126778 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p55a/t1/satz1 -/
def behauptungBeide374_55a (verbotAusGrundbuchBekannt : Wertung) : Ausgang :=
  beide5b (behauptung374_55a .wortlaut verbotAusGrundbuchBekannt) (behauptung374_55a .rechtsprechung verbotAusGrundbuchBekannt)

/-! ## Säumnis und Zustimmung (§ 56) -/

/-- **§ 56 Abs 3 (Ende einer Tagesfrist, je Art):** Ende einer Frist von `tage` Tagen ab der Zustellung; der Zustelltag zählt nicht (§ 125 ZPO über § 78 EO). Ob ein Ende an einem freien Tag rückt, sagt die Art `a` (`Fristart78.ende78`). Die vom Gericht für eine schriftliche Erklärung oder Äußerung gesetzte Frist des § 56 Abs 3 ist eine Verfahrensfrist (`Art78.verfahren`); andere Module rechnen mit dieser Funktion ihre eigenen Tagesfristen und wählen die Art selbst.
    * @key p56/abs3 -/
def fristEnde56 (a : Art78) (k : Fristkalender) (zustellung : KalenderTag) (tage : Nat) : Ende :=
  Fristart78.ende78 a k (zustellung.val.toTag + tage)

/-- **§ 56 Abs 3:** Ist die Frist zur Äußerung am Tag `tag` versäumt? Geäußert an oder vor `tag`: ob verspätet (OGH RS0002096: ‚Die mit dem fruchtlosen Ablauf der Äußerungsfrist eingetretenen Säumnisfolgen werden durch eine verspätete Stellungnahme nicht aufgehoben‘); sonst, ob die Frist am Tag `tag` abgelaufen ist. Die Art der Frist ist Eingabe wie bei `fristEnde56`; für § 56 Abs 3 `Art78.verfahren`. Frist von null Tagen oder Äußerung vor der Zustellung: `none`.
    * @key p56/abs3 -/
def fristVersaeumt56 (a : Art78) (k : Fristkalender) (zustellung : KalenderTag) (tage : Nat) (aeusserung : Option KalenderTag) (tag : KalenderTag) :
    Option Wertung :=
  let ende := fristEnde56 a k zustellung tage
  if tage = 0 then none
  else match aeusserung with
    | some g =>
      if g.val.toTag < zustellung.val.toTag then none
      else if g.val.toTag ≤ tag.val.toTag then some (Wertung.nicht (ende.rechtzeitig g.val.toTag))
      else some (Wertung.nicht (ende.rechtzeitig tag.val.toTag))
    | none => some (Wertung.nicht (ende.rechtzeitig tag.val.toTag))

/-- **§ 56 Abs 1 mit Abs 3:** Steht das Nichterscheinen oder die Versäumung der Frist (`versaeumt`, etwa `fristVersaeumt56`) der Aufnahme und Fortsetzung der Verhandlung und der Beschlussfassung entgegen? Bei einer zur Verhandlung oder Einvernehmung ‚gehörig geladenen‘ (bei der Frist: gehörig aufgeforderten) Person ‚nicht‘ (`ausgeschlossen`); ohne gehörige Ladung sagt Abs 1 nichts.
    * @key p56/abs1
    * @key p56/abs3 -/
def hindernis56 (gehoerigGeladen : Bool) (versaeumt : Wertung) : Ausgang :=
  if gehoerigGeladen then ausschlussWenn versaeumt else .nichtGeregelt

/-- Was der Verhandlung, Einvernehmung oder Frist zugrunde liegt (§ 56 Abs 2 Satz 1). -/
inductive Grundlage56 where
  /-- Ein Antrag einer Partei. -/
  | antragEinerPartei
  /-- Ein von Amts wegen in Aussicht genommenes Vorgehen des Gerichts. -/
  | amtswegigesVorgehen
  /-- Weder noch. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 56 Abs 2 Satz 2:** Sind der wesentliche Inhalt des Antrags oder Vorgehens und die Rechtsfolgen des Nichterscheinens in der Ladung (bei der Frist: in der Aufforderung) anzugeben? Liegt ein Antrag oder ein amtswegiges Vorgehen zugrunde: `besteht`; sonst ‚nicht geregelt‘. Die Folge einer fehlenden Angabe nennt Satz 2 nicht (siehe `zustimmung56`).
    * @key p56/abs2/satz2 -/
def ankuendigung56 (g : Grundlage56) : Ausgang := if g = .keine then .nichtGeregelt else .besteht

/-- **§ 56 Abs 2 Satz 1 mit Abs 3 (je Sicht):** Ist die säumige Person als dem Antrag oder Vorgehen zustimmend zu behandeln? Voraussetzungen: ein Antrag oder amtswegiges Vorgehen liegt zugrunde, die Person war gehörig geladen, sie hat versäumt (`versaeumt`, Wertung), und ‚das Gesetz‘ bestimmt ‚nichts anderes‘ (Tatsache); fehlt eine, ‚nicht geregelt‘. Nach dem **Wortlaut** tritt die Folge dann ein (`besteht`; Satz 2 nennt für die fehlende Angabe keine Folge). Nach der **Rechtsprechung** ‚tritt nur bei ausdrücklicher Ankündigung dieser Rechtsfolge ein‘ (OGH RS0002078, auch zu Abs 3): ohne Ankündigung `ausgeschlossen`. Die Zustimmung ersetzt nicht die Prüfung des Antrags (OGH RS0001069, RS0002114).
    * @key p56/abs2/satz1
    * @key p56/abs3 -/
def zustimmung56 (s : Sicht5b) (g : Grundlage56) (gehoerigGeladen : Bool) (versaeumt : Wertung) (gesetzAnderes angekuendigt : Bool) :
    Ausgang :=
  if g = .keine || !gehoerigGeladen || gesetzAnderes then .nichtGeregelt
  else match s with
    | .wortlaut => folgeWenn versaeumt
    | .rechtsprechung => if angekuendigt then folgeWenn versaeumt else .ausgeschlossen

/-- **§ 56 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p56/abs2/satz1 -/
def zustimmungBeide56 (g : Grundlage56) (gehoerigGeladen : Bool) (versaeumt : Wertung) (gesetzAnderes angekuendigt : Bool) : Ausgang :=
  beide5b (zustimmung56 .wortlaut g gehoerigGeladen versaeumt gesetzAnderes angekuendigt)
    (zustimmung56 .rechtsprechung g gehoerigGeladen versaeumt gesetzAnderes angekuendigt)

/-! ## Präklusion und Erstreckung (§ 57) -/

/-- Wozu die Tagsatzung bestimmt ist (§ 57). -/
inductive Zweck57 where
  /-- Zur mündlichen Verhandlung. -/
  | verhandlung
  /-- Zur Einvernehmung von Parteien oder sonstigen Beteiligten. -/
  | einvernehmung
  /-- Zur Anbringung von Anträgen, Erinnerungen und Einwendungen. -/
  | antraege
  /-- Zur Erhebung eines Widerspruches (oder eine Tagsatzung, bei der ein Widerspruch erhoben werden konnte). -/
  | widerspruch
  /-- Zu einem anderen Zweck. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 57 Abs 1:** Kann die Person die Anträge, Erinnerungen, Einwendungen (Satz 1) oder den Widerspruch (Satz 2) nachträglich noch vorbringen? Nicht (`ausgeschlossen`), wenn sie zur dafür bestimmten Tagsatzung gehörig geladen war und nicht erschienen ist; auch nicht als Rekursgrund (OGH RS0002121: ‚stellen auch keinen zulässigen Rekursgrund dar‘). Sonst sagt Abs 1 nichts.
    * @key p57/abs1/satz1
    * @key p57/abs1/satz2 -/
def praeklusion57 (z : Zweck57) (gehoerigGeladen erschienen : Bool) : Ausgang :=
  if (z = .antraege || z = .widerspruch) && gehoerigGeladen && !erschienen then .ausgeschlossen else .nichtGeregelt

/-- **§ 57 Abs 2:** Ist die Person von der Erstreckung der Tagsatzung zu verständigen? Bei einer Tagsatzung zur Verhandlung, Einvernehmung, Anbringung von Anträgen oder Erhebung eines Widerspruches sind die ‚trotz gehöriger Ladung zur ersten Tagsatzung nicht erschienenen Personen nicht zu verständigen‘ (`ausgeschlossen`); sonst sagt Abs 2 nichts.
    * @key p57/abs2 -/
def verstaendigung57 (z : Zweck57) (gehoerigGeladen erschienen : Bool) : Ausgang :=
  if z ≠ .anderes && gehoerigGeladen && !erschienen then .ausgeschlossen else .nichtGeregelt

/-! ## Fristen und Wiedereinsetzung (§ 58) -/

/-- **§ 58 Abs 1:** Kann die Frist erstreckt werden? Eine ‚im gegenwärtigen Gesetz bestimmte‘ Frist ist ‚unerstreckbar‘ (`ausgeschlossen`), ‚wenn nicht bezüglich einzelner derselben etwas anderes angeordnet ist‘ (Tatsache: dann ‚nicht geregelt‘). Richterliche und andere Fristen nennt Abs 1 nicht.
    * @key p58/abs1 -/
def erstreckung58 (imGesetzBestimmt andersAngeordnet : Bool) : Ausgang :=
  if imGesetzBestimmt && !andersAngeordnet then .ausgeschlossen else .nichtGeregelt

/-- Das Verfahren, in dem versäumt wurde (§ 58 Abs 2). -/
inductive Verfahren58 where
  /-- Das Exekutionsverfahren oder ein Prozess nach `Antraege50.Verfahren50`. -/
  | allgemein (v : Verfahren50)
  /-- Das Verfahren über die Vollstreckbarerklärung eines ausländischen Titels. -/
  | vollstreckbarerklaerung
  deriving DecidableEq, Repr

/-- **§ 58 Abs 2 (je Sicht):** Ist die Wiedereinsetzung in den vorigen Stand zu bewilligen? Im Exekutionsverfahren ‚findet‘ sie ‚nicht statt‘ (`ausgeschlossen`). In den Prozessen ‚die nach den Bestimmungen der ZPO zu verhandeln und zu entscheiden sind‘ gilt das nicht; dort rechnet § 146 ZPO (`ZPO.VersaeumungWiedereinsetzung.wiedereinsetzungPflicht`). Das Verfahren der Vollstreckbarerklärung ist nach dem **Wortlaut** Exekutionsverfahren (`ausgeschlossen`); nach der **Rechtsprechung** gilt der Ausschluss dort nicht (OGH RS0118764, RS0108043): § 146 ZPO.
    * @key p58/abs2 -/
def wiedereinsetzung58 (s : Sicht5b) (v : Verfahren58) (a : ZPO.VersaeumungWiedereinsetzung.Wiedereinsetzungsantrag) : Ausgang :=
  match v, s with
  | .allgemein .exekutionsverfahren, _ => .ausgeschlossen
  | .allgemein .prozess, _ => ZPO.VersaeumungWiedereinsetzung.wiedereinsetzungPflicht a
  | .vollstreckbarerklaerung, .wortlaut => .ausgeschlossen
  | .vollstreckbarerklaerung, .rechtsprechung => ZPO.VersaeumungWiedereinsetzung.wiedereinsetzungPflicht a

/-- **§ 58 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p58/abs2 -/
def wiedereinsetzungBeide58 (v : Verfahren58) (a : ZPO.VersaeumungWiedereinsetzung.Wiedereinsetzungsantrag) : Ausgang :=
  beide5b (wiedereinsetzung58 .wortlaut v a) (wiedereinsetzung58 .rechtsprechung v a)

/-- **§ 58 Abs 3:** Mit welchem Tag beginnt die Frist, die nach dem Gesetz mit dem Einlangen des Antrags (Tag `antrag`) beginnt? Sieht das Gesetz die Rechtsfolge des Antrags auch bei Zustimmung des Antragsgegners vor (`folgeAuchBeiZustimmung`), ‚mit dem Einlangen der Zustimmung‘, ‚mangels einer solchen mit dem Ablauf der zur Äußerung festgelegten Frist‘ (`aeusserungsfrist`, etwa `fristEnde56`); sonst bleibt es beim Einlangen des Antrags. Langt die Zustimmung erst nach dem frühesten Ende der Äußerungsfrist ein, sagt der Text nicht, ob noch sie oder schon der Ablauf maßgebend ist: `offen` zwischen beiden. Zustimmung vor dem Antrag: `none`.
    * @key p58/abs3 -/
def beginn58 (antrag : KalenderTag) (folgeAuchBeiZustimmung : Bool) (zustimmung : Option KalenderTag) (aeusserungsfrist : Ende) :
    Option Ende :=
  match zustimmung with
  | some z =>
    if z.val.toTag < antrag.val.toTag then none
    else if !folgeAuchBeiZustimmung then some (.am antrag.val.toTag)
    else some (Ende.aus (min z.val.toTag aeusserungsfrist.frueh) z.val.toTag)
  | none => if folgeAuchBeiZustimmung then some aeusserungsfrist else some (.am antrag.val.toTag)

/-! ## Verhandlung und Protokoll (§ 59) -/

/-- **§ 59 Abs 1:** Ist die mündliche Verhandlung öffentlich? ‚im Exekutionsverfahren … nicht öffentlich‘ (`ausgeschlossen`). In einem Prozess, der nach der ZPO zu verhandeln ist (§ 58 Abs 2), gilt § 171 ZPO (`ZPO.Verhandlungsoeffentlichkeit171.verhandlungOeffentlich`; Folgerung).
    * @key p59/abs1 -/
def oeffentlich59 (v : Verfahren50) (vorDemErkennendenGericht : Bool) : Ausgang :=
  match v with
  | .exekutionsverfahren => .ausgeschlossen
  | .prozess => ZPO.Verhandlungsoeffentlichkeit171.verhandlungOeffentlich vorDemErkennendenGericht

/-- Wer das Protokoll aufnimmt (§ 59 Abs 2). -/
inductive Aufnehmender59 where
  /-- Der Richter. -/
  | richter
  /-- Ein Schriftführer. -/
  | schriftfuehrer
  /-- Jemand anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 59 Abs 2:** Ist bei der mündlichen Verhandlung ein Protokoll durch diese Person aufzunehmen? ‚durch den Richter oder einen Schriftführer‘: `besteht`; andere nennt Abs 2 nicht; ohne mündliche Verhandlung sagt Abs 2 nichts.
    * @key p59/abs2 -/
def protokoll59 (muendlicheVerhandlung : Bool) (p : Aufnehmender59) : Ausgang :=
  if muendlicheVerhandlung && p ≠ .anderer then .besteht else .nichtGeregelt

/-- Ein Antrag, der während der Tagsatzung gestellt wurde (§ 59 Abs 3 Satz 1). -/
structure AntragImProtokoll59 where
  /-- Er wurde vor der Beschlussfassung wieder zurückgezogen. -/
  zurueckgezogen : Bool
  /-- Das Protokoll enthält eine Angabe über ihn. -/
  aufgenommen : Bool
  deriving DecidableEq, Repr

/-- Was ein Protokoll nach § 59 Abs 3 Satz 1 enthält. -/
structure Protokoll59 where
  /-- Die Namen der anwesenden Parteien und sonstigen Beteiligten. -/
  namenAnwesende : Bool
  /-- Eine kurze Angabe über Gang und Inhalt der Verhandlung. -/
  gangUndInhalt : Bool
  /-- Die während der Tagsatzung gestellten Anträge. -/
  antraege : List AntragImProtokoll59
  /-- Das Gericht hat Entscheidungen oder Verfügungen verkündet. -/
  verkuendet : Bool
  /-- Das Protokoll enthält die verkündeten Entscheidungen und Verfügungen. -/
  entscheidungenAufgenommen : Bool
  deriving DecidableEq, Repr

/-- Eine Angabe nach § 59 Abs 3 Satz 1. -/
inductive Angabe59 where
  /-- Die Namen der anwesenden Parteien und sonstigen Beteiligten. -/
  | namenAnwesende
  /-- Gang und Inhalt der Verhandlung. -/
  | gangUndInhalt
  /-- Ein nicht zurückgezogener Antrag. -/
  | antraege
  /-- Die verkündeten Entscheidungen und Verfügungen. -/
  | entscheidungen
  deriving DecidableEq, Repr

/-- **§ 59 Abs 3 Satz 1:** Welche Angaben fehlen dem Protokoll? Die Namen der Anwesenden, Gang und Inhalt, jeder ‚nicht vor Beschlussfassung wieder zurückgezogene‘ Antrag, die verkündeten Entscheidungen und Verfügungen (nur wenn welche verkündet wurden).
    * @key p59/abs3/satz1 -/
def fehlend59 (p : Protokoll59) : List Angabe59 :=
  (if p.namenAnwesende then [] else [.namenAnwesende]) ++
  (if p.gangUndInhalt then [] else [.gangUndInhalt]) ++
  (if p.antraege.any (fun a => !a.zurueckgezogen && !a.aufgenommen) then [.antraege] else []) ++
  (if p.verkuendet && !p.entscheidungenAufgenommen then [.entscheidungen] else [])

/-- **§ 59 Abs 3 Satz 2:** Kann die Person die protokollarische Feststellung einzelner Punkte oder Erklärungen verlangen? ‚Den Anwesenden steht es frei‘: `besteht`; Abwesende nennt Satz 2 nicht.
    * @key p59/abs3/satz2 -/
def feststellung59 (anwesend : Bool) : Ausgang := if anwesend then .besteht else .nichtGeregelt

/-- Wer unterschreiben könnte (§ 59 Abs 4). -/
inductive Unterzeichner59 where
  /-- Der Richter. -/
  | richter
  /-- Ein Schriftführer; `beigezogen`: der Tagsatzung beigezogen. -/
  | schriftfuehrer (beigezogen : Bool)
  /-- Eine Partei oder ein sonstiger Beteiligter. -/
  | partei
  deriving DecidableEq, Repr

/-- **§ 59 Abs 4:** Ist das Protokoll von dieser Person zu unterschreiben? ‚sofern nichts anderes … angeordnet ist‘ (Tatsache: dann ‚nicht geregelt‘), ‚nur vom Richter und dem der Tagsatzung beigezogenen Schriftführer‘: von ihnen `besteht`; von allen anderen nicht (`ausgeschlossen`, wegen ‚nur‘), auch nicht von einem Schriftführer, der der Tagsatzung nicht beigezogen war, und nicht von Parteien und Beteiligten.
    * @key p59/abs4 -/
def unterschrift59 (u : Unterzeichner59) (andersAngeordnet : Bool) : Ausgang :=
  if andersAngeordnet then .nichtGeregelt
  else match u with
    | .richter => .besteht
    | .schriftfuehrer true => .besteht
    | .schriftfuehrer false => .ausgeschlossen
    | .partei => .ausgeschlossen

/-! ## Verhandlung mit Wort- und Bildübertragung (§ 59a) -/

/-- Wie ‚sofern‘ in § 59a Satz 1 zu lesen ist (Lesart, keine Voreinstellung). -/
inductive Lesart59a where
  /-- Abschließende Voraussetzungen, wie § 132a Abs 1 Satz 2 ZPO (‚Voraussetzung ist‘): fehlt eine, ist die Befugnis ausgeschlossen. -/
  | abschliessend
  /-- Hinreichende Voraussetzungen (‚sofern‘ ohne ‚nur‘): fehlt eine, sagt Satz 1 nichts. -/
  | hinreichend
  deriving DecidableEq, Repr

/-- **§ 59a Satz 1 (eine Lesart):** Kann das Gericht die Verhandlung, Tagsatzung oder Einvernehmung mit Wort- und Bildübertragung durchführen? ‚mit Ausnahme des Versteigerungstermins‘ (Tatsache: `ausgeschlossen`); sonst ‚sofern‘ die persönliche Anwesenheit nicht erforderlich ist (Wertung), die Vorgangsweise tunlich ist (Wertung) und die technischen Voraussetzungen vorhanden sind (Tatsache), Kleene-‚und‘: dann Befugnis `besteht`. Fehlt eine Voraussetzung, nach `Lesart59a.abschliessend` `ausgeschlossen` (`ZPO.FristenFestsetzung.befugnis`), nach `Lesart59a.hinreichend` ‚nicht geregelt‘ (`folgeWenn`). Einen Widerspruch der Parteien kennt § 59a anders als § 132a ZPO nicht; die Parteien können die Vorgangsweise ‚lediglich anregen‘ (Satz 2, `parteien59a`).
    * @key p59a/t1/satz1 -/
def videoNach59a (l : Lesart59a) (versteigerungstermin : Bool) (anwesenheitErforderlich tunlich : Wertung) (technik : Bool) : Ausgang :=
  if versteigerungstermin then .ausgeschlossen
  else
    let voraussetzungen := Wertung.und (Wertung.nicht anwesenheitErforderlich) (Wertung.und tunlich (Wertung.ofBool technik))
    match l with
    | .abschliessend => ZPO.FristenFestsetzung.befugnis voraussetzungen
    | .hinreichend => folgeWenn voraussetzungen

/-- **§ 59a Satz 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen` (`Zustaendigkeit5b.beide5b`). Abgleich: `video59a_wie_132a`, `video59a_gegen_132a`.
    * @key p59a/t1/satz1 -/
def video59a (versteigerungstermin : Bool) (anwesenheitErforderlich tunlich : Wertung) (technik : Bool) : Ausgang :=
  beide5b (videoNach59a .abschliessend versteigerungstermin anwesenheitErforderlich tunlich technik)
    (videoNach59a .hinreichend versteigerungstermin anwesenheitErforderlich tunlich technik)

/-- **§ 59a Satz 2:** Können die Parteien die Vorgangsweise nach Satz 1 herbeiführen? Sie können sie ‚lediglich anregen‘, wie nach § 132a Abs 1 ZPO: gerechnet über `ZPO.TagsatzungAnberaumung.parteienRecht` (Anregung `besteht`, Antrag `ausgeschlossen`).
    * @key p59a/t1/satz2 -/
def parteien59a (h : ZPO.TagsatzungAnberaumung.Parteihandlung) : Ausgang := ZPO.TagsatzungAnberaumung.parteienRecht h

/-- Wie ‚mindestens drei Tage vor‘ in § 59a Satz 3 zu zählen ist (Lesart, keine Voreinstellung). -/
inductive Zaehlung59a where
  /-- Abstand von drei Tagen: spätestens am dritten Tag vor dem Tag der Verhandlung. -/
  | abstand
  /-- Drei volle Tage dazwischen: spätestens am vierten Tag vor dem Tag der Verhandlung. -/
  | volleTage
  deriving DecidableEq, Repr

/-- **§ 59a Satz 3 (Ende, Rückwärtsfrist, eine Zählweise):** Bis wann ist die persönliche Anwesenheit ‚mindestens drei Tage vor‘ der Verhandlung (Tag `verhandlung`) bekanntzugeben? Nach `Zaehlung59a.abstand` rechnerisch drei, nach `Zaehlung59a.volleTage` vier Tage vor dem Tag der Verhandlung; ob ein freier Tag das Ende auf den vorangehenden Werktag vorverlegt, sagt der Text nicht (`Fristfunktion.rueckwaerts`: `offen` dazwischen).
    * @key p59a/t1/satz3 -/
def bekanntgabeEnde59a (z : Zaehlung59a) (k : Fristkalender) (verhandlung : KalenderTag) : Ende :=
  let tage := match z with
    | .abstand => 3
    | .volleTage => 4
  Fristfunktion.rueckwaerts.ende k (verhandlung.val.toTag - tage)

/-- Wer persönlich anwesend sein will (§ 59a Satz 3). -/
inductive Person59a where
  /-- Eine Partei. -/
  | partei
  /-- Eine sonstige geladene Person. -/
  | geladen
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 59a Satz 3 (eine Zählweise):** Ist die Person berechtigt, persönlich am Gericht anwesend zu sein? Parteien und sonstige geladene Personen, ‚wenn sie dies mindestens drei Tage vor der mündlichen Verhandlung, Tagsatzung oder Einvernehmung schriftlich bekanntgeben‘ (Tag der Bekanntgabe, `bekanntgabeEnde59a`): rechtzeitig `besteht`, im offenen Rahmen `offen`; sonst, nicht schriftlich, ohne Bekanntgabe oder für andere Personen ‚nicht geregelt‘.
    * @key p59a/t1/satz3 -/
def anwesenheitNach59a (z : Zaehlung59a) (k : Fristkalender) (p : Person59a) (verhandlung : KalenderTag) (bekanntgabe : Option KalenderTag)
    (schriftlich : Bool) : Ausgang :=
  match p, bekanntgabe with
  | .andere, _ => .nichtGeregelt
  | _, none => .nichtGeregelt
  | _, some b => if schriftlich then folgeWenn ((bekanntgabeEnde59a z k verhandlung).rechtzeitig b.val.toTag) else .nichtGeregelt

/-- **§ 59a Satz 3 (beide Zählweisen):** gleich, dann dieser Ausgang; sonst `offen` (`Zustaendigkeit5b.beide5b`).
    * @key p59a/t1/satz3 -/
def anwesenheit59a (k : Fristkalender) (p : Person59a) (verhandlung : KalenderTag) (bekanntgabe : Option KalenderTag) (schriftlich : Bool) :
    Ausgang :=
  beide5b (anwesenheitNach59a .abstand k p verhandlung bekanntgabe schriftlich)
    (anwesenheitNach59a .volleTage k p verhandlung bekanntgabe schriftlich)

/-! ## Sätze -/

/-- **§ 55a (beide Lesarten des Satzes 2):** Verbücherte Liegenschaft im Grundbuch, Superädifikat und unverbücherte Liegenschaft in der Kartei; die jeweils andere Quelle nennt § 55a nicht; bei einer verbücherten Liegenschaft ohne Bedeutung für eine Entscheidung keine Pflicht, offene Bedeutung bleibt offen. -/
theorem erhebung55a_beispiele :
    erhebung55a .ja (.unbeweglich (.buecherlich 1 2)) .grundbuch = .besteht ∧
    erhebung55a .ja (.unbeweglich (.buecherlich 1 2)) .kartei = .nichtGeregelt ∧
    erhebung55a .ja (.unbeweglich (.superaedifikat 2)) .kartei = .besteht ∧
    erhebung55a .ja (.unbeweglich (.superaedifikat 2)) .grundbuch = .nichtGeregelt ∧
    erhebung55a .ja .unverbuechert .kartei = .besteht ∧
    erhebung55a .ja .unverbuechert .grundbuch = .nichtGeregelt ∧
    erhebung55a .nein (.unbeweglich (.buecherlich 1 2)) .grundbuch = .nichtGeregelt ∧
    erhebung55a .offen (.unbeweglich (.buecherlich 1 2)) .grundbuch = .offen := by decide

/-- **§ 55a Satz 2, Lesarten:** Ohne Bedeutung für eine Entscheidung ist die Kartei nach `Lesart55a.bedingt` nicht einzusehen (‚nicht geregelt‘), nach dem Wortlaut ohne eigene Voraussetzung (`Lesart55a.unbedingt`) schon; beide zusammen `offen`, ebenso bei offener Bedeutung. Satz 1 (Grundbuch) hängt nicht von der Lesart ab. -/
theorem erhebung55a_lesarten :
    erhebungNach55a .bedingt .nein .unverbuechert .kartei = .nichtGeregelt ∧
    erhebungNach55a .unbedingt .nein .unverbuechert .kartei = .besteht ∧
    erhebung55a .nein .unverbuechert .kartei = .offen ∧
    erhebungNach55a .bedingt .nein (.unbeweglich (.superaedifikat 2)) .kartei = .nichtGeregelt ∧
    erhebungNach55a .unbedingt .nein (.unbeweglich (.superaedifikat 2)) .kartei = .besteht ∧
    erhebung55a .nein (.unbeweglich (.superaedifikat 2)) .kartei = .offen ∧
    erhebungNach55a .bedingt .offen .unverbuechert .kartei = .offen ∧
    erhebungNach55a .unbedingt .offen .unverbuechert .kartei = .besteht ∧
    erhebung55a .offen .unverbuechert .kartei = .offen ∧
    erhebungNach55a .unbedingt .nein (.unbeweglich (.buecherlich 1 2)) .grundbuch = .nichtGeregelt ∧
    erhebungNach55a .unbedingt .offen (.unbeweglich (.buecherlich 1 2)) .grundbuch = .offen ∧
    erhebungNach55a .unbedingt .ja (.unbeweglich (.buecherlich 1 2)) .kartei = .nichtGeregelt := by decide

/-- **§ 55a, Lesarten gleich bei Bedeutung (für alle Objekte und Quellen):** Ist die Kenntnis für eine Entscheidung von Bedeutung, ergeben beide Lesarten des Satzes 2 dasselbe. -/
theorem erhebung55a_lesarten_gleich (o : Objekt55a) (q : Quelle55a) :
    erhebungNach55a .bedingt .ja o q = erhebungNach55a .unbedingt .ja o q := by
  cases o with
  | unbeweglich u => cases u <;> cases q <;> rfl
  | unverbuechert => cases q <;> rfl

/-- **§ 55a mit OGH RS0129430 (je Sicht):** Nach der Rechtsprechung Ablehnung des Vollzugs nur bei verschiedenen Gerichten und erkennbar übergangenem Hindernis; nach dem Wortlaut sagt § 55a dazu nichts; beide zusammen dann `offen`. -/
theorem vollzugAblehnen55a_sichten :
    vollzugAblehnen55a .rechtsprechung 1 2 .ja .ja = .besteht ∧ vollzugAblehnen55a .wortlaut 1 2 .ja .ja = .nichtGeregelt ∧
    vollzugAblehnenBeide55a 1 2 .ja .ja = .offen ∧ vollzugAblehnenBeide55a 2 2 .ja .ja = .nichtGeregelt ∧
    vollzugAblehnen55a .rechtsprechung 2 2 .ja .ja = .nichtGeregelt ∧
    vollzugAblehnen55a .rechtsprechung 1 2 .ja .nein = .nichtGeregelt ∧ vollzugAblehnen55a .rechtsprechung 1 2 .nein .ja = .nichtGeregelt ∧
    vollzugAblehnenBeide55a 1 2 .nein .ja = .nichtGeregelt ∧
    vollzugAblehnen55a .rechtsprechung 1 2 .offen .ja = .offen ∧ vollzugAblehnenBeide55a 1 2 .offen .ja = .offen := by decide

/-- **§ 55a mit OGH RS0126778 (je Sicht):** Nach der Rechtsprechung entfällt die Behauptung nach § 374, wenn das Verbot aus dem Grundbuch bekannt ist, sonst ist sie grundsätzlich zu erheben; nach dem Wortlaut des § 55a ‚nicht geregelt‘. -/
theorem behauptung374_55a_sichten :
    behauptung374_55a .rechtsprechung .ja = .ausgeschlossen ∧ behauptung374_55a .rechtsprechung .nein = .besteht ∧
    behauptung374_55a .rechtsprechung .offen = .offen ∧
    behauptung374_55a .wortlaut .ja = .nichtGeregelt ∧ behauptung374_55a .wortlaut .nein = .nichtGeregelt := by decide

/-- **§ 55a mit OGH RS0126778 (beide Sichten, für alle Wertungen):** Wortlaut und Rechtsprechung weichen immer ab; beide zusammen `offen`. -/
theorem behauptungBeide374_55a_offen (w : Wertung) : behauptungBeide374_55a w = .offen := by
  cases w <;> rfl

/-- **§ 56 Abs 3 wie `ZPO.Bevollmaechtigte34.tagesfristEnde` (für alle Kalender, Zustelltage und Fristen):** Die Frist zur Äußerung endet wie eine Tagesfrist der ZPO; an einem freien Tag am nächsten Werktag (§ 126 Abs 2 ZPO). -/
theorem fristEnde56_wie_34ZPO (k : Fristkalender) (z : KalenderTag) (n : Nat) :
    fristEnde56 .verfahren k z n = .am (ZPO.Bevollmaechtigte34.tagesfristEnde k z.val.toTag n) :=
  ZPO.Bevollmaechtigte34.tagesfristEnde_ist_zpo126_ende k z.val.toTag n

/-- **§ 56 Abs 3, Fristende an einem Feiertag:** Zustellung am 24. November 2026, Frist 14 Tage: rechnerisches Ende am 8. Dezember (Feiertag), nach § 126 Abs 2 ZPO am 9. Dezember. Eine Äußerung am 9. Dezember ist rechtzeitig, die Versäumung steht erst ab dem 10. Dezember fest. Eine Äußerung am 15. Dezember ist verspätet und hebt die Säumnis nicht auf (OGH RS0002096); vor der Zustellung oder bei einer Frist von null Tagen: `none`. -/
theorem fristVersaeumt56_feiertag :
    fristEnde56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 = .am (tagNr 2026 12 9) ∧
    fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 8) = some .nein ∧
    fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 9) = some .nein ∧
    fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 10) = some .ja ∧
    fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 12 7)) (kt 2026 12 20) = some .nein ∧
    fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 12 9)) (kt 2026 12 20) = some .nein ∧
    fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 12 15)) (kt 2026 12 20) = some .ja ∧
    fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 12 15)) (kt 2026 12 9) = some .nein ∧
    fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 11 24)) (kt 2026 12 20) = some .nein ∧
    fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 (some (kt 2026 11 23)) (kt 2026 12 20) = none ∧
    fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 11 24) 0 none (kt 2026 12 20) = none := by decide +kernel

/-- **§ 56 Abs 3, Ende am Karfreitag:** Zustellung am 20. 3. 2026, 14 Tage: rechnerisches Ende am Karfreitag, 3. 4. 2026. Die Äußerungsfrist als Verfahrensfrist endet am Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist wäre am 7. 4. `offen`. Hier zählt die Art. -/
theorem fristVersaeumt56_karfreitag :
    fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 3 20) 14 none (kt 2026 4 7) = some .nein ∧
    fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 3 20) 14 none (kt 2026 4 8) = some .ja ∧
    fristVersaeumt56 .materiell (argKalender .offen) (kt 2026 3 20) 14 none (kt 2026 4 7) = some .offen := by
  decide +kernel

/-- **§ 56 Abs 1 und 3:** Versäumt die gehörig geladene oder aufgeforderte Person, hindert das den Fortgang nicht; ohne gehörige Ladung sagt Abs 1 nichts. -/
theorem hindernis56_beispiele :
    ((fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 10)).map (hindernis56 true)) = some .ausgeschlossen ∧
    ((fristVersaeumt56 .verfahren (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 9)).map (hindernis56 true)) = some .nichtGeregelt ∧
    hindernis56 true .nein = .nichtGeregelt ∧ hindernis56 false .ja = .nichtGeregelt := by decide +kernel

/-- **§ 56 Abs 2 mit § 145 ZPO (für alle Grundlagen mit Antrag oder Vorgehen):** Die Ankündigung des § 56 Abs 2 Satz 2 ist ein im Gesetz besonders bezeichneter Fall der Androhung (`ZPO.VersaeumungWiedereinsetzung.androhungErforderlich`); ohne Grundlage sagt Satz 2 nichts. -/
theorem ankuendigung56_wie_145ZPO (g : Grundlage56) (h : g ≠ .keine) :
    ankuendigung56 g = ZPO.VersaeumungWiedereinsetzung.androhungErforderlich true := by
  cases g <;> simp_all [ankuendigung56, ZPO.VersaeumungWiedereinsetzung.androhungErforderlich]

/-- **§ 56 Abs 2, Sichten gleich bei Ankündigung (für alle Eingaben):** Ist die Rechtsfolge angekündigt, ergeben Wortlaut und Rechtsprechung (OGH RS0002078) dasselbe. -/
theorem zustimmung56_angekuendigt (g : Grundlage56) (gg : Bool) (v : Wertung) (ga : Bool) :
    zustimmung56 .wortlaut g gg v ga true = zustimmung56 .rechtsprechung g gg v ga true := by
  simp [zustimmung56]

/-- **§ 56 Abs 2, Sichten ohne Ankündigung:** Nach dem Wortlaut gilt die säumige Person als zustimmend, nach OGH RS0002078 nicht; beide zusammen `offen`. Ohne Grundlage, ohne gehörige Ladung oder bei anderer gesetzlicher Bestimmung sagt § 56 nichts. -/
theorem zustimmung56_sichten :
    zustimmung56 .wortlaut .antragEinerPartei true .ja false false = .besteht ∧
    zustimmung56 .rechtsprechung .antragEinerPartei true .ja false false = .ausgeschlossen ∧
    zustimmungBeide56 .antragEinerPartei true .ja false false = .offen ∧
    zustimmungBeide56 .amtswegigesVorgehen true .ja false true = .besteht ∧
    zustimmungBeide56 .antragEinerPartei true .nein false true = .nichtGeregelt ∧
    zustimmungBeide56 .antragEinerPartei true .offen false true = .offen ∧
    zustimmungBeide56 .keine true .ja false true = .nichtGeregelt ∧
    zustimmungBeide56 .antragEinerPartei false .ja false true = .nichtGeregelt ∧
    zustimmungBeide56 .antragEinerPartei true .ja true true = .nichtGeregelt ∧
    ankuendigung56 .antragEinerPartei = .besteht ∧ ankuendigung56 .keine = .nichtGeregelt := by decide

/-- **§ 57 Abs 1:** Präklusion nur für Anträge, Erinnerungen, Einwendungen und Widerspruch bei gehöriger Ladung und Nichterscheinen. -/
theorem praeklusion57_beispiele :
    praeklusion57 .antraege true false = .ausgeschlossen ∧ praeklusion57 .widerspruch true false = .ausgeschlossen ∧
    praeklusion57 .antraege true true = .nichtGeregelt ∧ praeklusion57 .antraege false false = .nichtGeregelt ∧
    praeklusion57 .verhandlung true false = .nichtGeregelt ∧ praeklusion57 .einvernehmung true false = .nichtGeregelt := by decide

/-- **Abweichung von § 145 Abs 2 ZPO (für alle Tage bis zum Verhandlungsschluss):** Wo die ZPO die Nachholung einer bei der Tagsatzung versäumten Handlung bis zum Schluss der Verhandlung über den Antrag zulässt, schließt § 57 Abs 1 das nachträgliche Vorbringen aus. -/
theorem praeklusion57_gegen_145ZPO (schluss handlung : Tag) (h : handlung ≤ schluss) :
    ZPO.VersaeumungWiedereinsetzung.nachholungMoeglich .nurAufAntrag .tagsatzung schluss schluss handlung ≠ praeklusion57 .antraege true false := by
  simp [ZPO.VersaeumungWiedereinsetzung.nachholungMoeglich, h, praeklusion57]

/-- **§ 57 Abs 2:** Keine Verständigung der Säumigen bei den vier genannten Zwecken. -/
theorem verstaendigung57_beispiele :
    verstaendigung57 .verhandlung true false = .ausgeschlossen ∧ verstaendigung57 .einvernehmung true false = .ausgeschlossen ∧
    verstaendigung57 .antraege true false = .ausgeschlossen ∧ verstaendigung57 .widerspruch true false = .ausgeschlossen ∧
    verstaendigung57 .anderes true false = .nichtGeregelt ∧ verstaendigung57 .verhandlung true true = .nichtGeregelt ∧
    verstaendigung57 .verhandlung false false = .nichtGeregelt := by decide

/-- **Abweichung von § 139 ZPO (für alle genannten Zwecke):** Nach der ZPO sind alle Geladenen von der Erstreckung zu verständigen (`ZPO.TagsatzungErstreckung.verstaendigungPflicht`), nach § 57 Abs 2 die säumigen nicht. -/
theorem verstaendigung57_gegen_139ZPO (z : Zweck57) (h : z ≠ .anderes) :
    verstaendigung57 z true false ≠ ZPO.TagsatzungErstreckung.verstaendigungPflicht true := by
  cases z <;> simp_all [verstaendigung57, ZPO.TagsatzungErstreckung.verstaendigungPflicht]

/-- **§ 58 Abs 1 gegen § 128 ZPO:** Die gesetzliche Frist der EO ist unerstreckbar wie eine Notfrist, anders als eine gesetzliche Frist der ZPO (`ZPO.FristenFestsetzung.gerichtlicheVerlaengerung`); mit anderer Anordnung und für andere Fristen sagt Abs 1 nichts. -/
theorem erstreckung58_gegen_128ZPO :
    erstreckung58 true false ≠ ZPO.FristenFestsetzung.gerichtlicheVerlaengerung .gesetzlich ∧
    erstreckung58 true false = ZPO.FristenFestsetzung.gerichtlicheVerlaengerung .notfrist ∧
    erstreckung58 true true = .nichtGeregelt ∧ erstreckung58 false false = .nichtGeregelt := by decide

/-- **§ 58 Abs 2 (für alle Anträge):** Im Exekutionsverfahren keine Wiedereinsetzung, im Prozess nach der ZPO gilt § 146 ZPO; beide Sichten sind dort gleich. -/
theorem wiedereinsetzung58_allgemein (a : ZPO.VersaeumungWiedereinsetzung.Wiedereinsetzungsantrag) :
    wiedereinsetzungBeide58 (.allgemein .exekutionsverfahren) a = .ausgeschlossen ∧
    wiedereinsetzungBeide58 (.allgemein .prozess) a = ZPO.VersaeumungWiedereinsetzung.wiedereinsetzungPflicht a := by
  simp [wiedereinsetzungBeide58, wiedereinsetzung58, beide5b]

/-- **§ 58 Abs 2, Vollstreckbarerklärung:** Nach dem Wortlaut ausgeschlossen, nach OGH RS0118764 und RS0108043 nach § 146 ZPO; zusammen `offen`, außer § 146 Abs 2 ZPO schließt ohnehin aus. -/
theorem wiedereinsetzung58_sichten :
    wiedereinsetzung58 .wortlaut .vollstreckbarerklaerung ZPO.VersaeumungWiedereinsetzung.musterAntrag = .ausgeschlossen ∧
    wiedereinsetzung58 .rechtsprechung .vollstreckbarerklaerung ZPO.VersaeumungWiedereinsetzung.musterAntrag = .besteht ∧
    wiedereinsetzungBeide58 .vollstreckbarerklaerung ZPO.VersaeumungWiedereinsetzung.musterAntrag = .offen ∧
    wiedereinsetzungBeide58 .vollstreckbarerklaerung
      { ZPO.VersaeumungWiedereinsetzung.musterAntrag with ausschliesslichAufBereitsUnzureichendeUmstaendeGestuetzt := true } = .ausgeschlossen := by
  decide

/-- **§ 58 Abs 3:** Antrag am 1. Dezember 2026, Äußerungsfrist wie in `fristVersaeumt56_feiertag` (Ende am 9. Dezember). Zustimmung am 4. Dezember: Beginn an diesem Tag; ohne Zustimmung: Ablauf der Äußerungsfrist; Zustimmung am 9. Dezember: Beginn am 9. Dezember; Zustimmung erst am 15. Dezember: offen zwischen Ablauf und Zustimmung; ohne Folge auch bei Zustimmung: Einlangen des Antrags; Zustimmung am Tag des Antrags: dieser Tag; Zustimmung vor dem Antrag: `none`. -/
theorem beginn58_beispiele :
    beginn58 (kt 2026 12 1) true (some (kt 2026 12 4)) (fristEnde56 .verfahren (argKalender .offen) (kt 2026 11 24) 14) = some (.am (tagNr 2026 12 4)) ∧
    beginn58 (kt 2026 12 1) true none (fristEnde56 .verfahren (argKalender .offen) (kt 2026 11 24) 14) = some (.am (tagNr 2026 12 9)) ∧
    beginn58 (kt 2026 12 1) true (some (kt 2026 12 9)) (fristEnde56 .verfahren (argKalender .offen) (kt 2026 11 24) 14) = some (.am (tagNr 2026 12 9)) ∧
    beginn58 (kt 2026 12 1) true (some (kt 2026 12 15)) (fristEnde56 .verfahren (argKalender .offen) (kt 2026 11 24) 14) = some (.offen (tagNr 2026 12 9) (tagNr 2026 12 15)) ∧
    beginn58 (kt 2026 12 1) false (some (kt 2026 12 4)) (fristEnde56 .verfahren (argKalender .offen) (kt 2026 11 24) 14) = some (.am (tagNr 2026 12 1)) ∧
    beginn58 (kt 2026 12 1) false none (fristEnde56 .verfahren (argKalender .offen) (kt 2026 11 24) 14) = some (.am (tagNr 2026 12 1)) ∧
    beginn58 (kt 2026 12 1) true (some (kt 2026 12 1)) (fristEnde56 .verfahren (argKalender .offen) (kt 2026 11 24) 14) = some (.am (tagNr 2026 12 1)) ∧
    beginn58 (kt 2026 12 1) true (some (kt 2026 11 30)) (fristEnde56 .verfahren (argKalender .offen) (kt 2026 11 24) 14) = none := by decide +kernel

/-- **§ 59 Abs 1 gegen § 171 ZPO:** Die Verhandlung im Exekutionsverfahren ist nicht öffentlich, die vor dem erkennenden Gericht nach der ZPO öffentlich; im Prozess nach der ZPO gilt § 171 ZPO. -/
theorem oeffentlich59_gegen_171ZPO :
    oeffentlich59 .exekutionsverfahren true ≠ ZPO.Verhandlungsoeffentlichkeit171.verhandlungOeffentlich true ∧
    oeffentlich59 .prozess true = .besteht ∧ oeffentlich59 .prozess false = .nichtGeregelt := by decide

/-- **§ 59 Abs 2 wie § 207 Abs 1 ZPO (für Richter und Schriftführer):** Bei mündlicher Verhandlung ist ein Protokoll aufzunehmen (`ZPO.Verhandlungsprotokoll207.protokollPflicht`). -/
theorem protokoll59_wie_207ZPO (a : Aufnehmender59) (h : a ≠ .anderer) :
    protokoll59 true a = ZPO.Verhandlungsprotokoll207.protokollPflicht true := by
  cases a <;> simp_all [protokoll59, ZPO.Verhandlungsprotokoll207.protokollPflicht]

/-- Ein vollständiges Protokoll mit einem zurückgezogenen und einem aufgenommenen Antrag. -/
def musterProtokoll59 : Protokoll59 :=
  { namenAnwesende := true, gangUndInhalt := true, antraege := [⟨true, false⟩, ⟨false, true⟩], verkuendet := true, entscheidungenAufgenommen := true }

/-- **§ 59 Abs 2 bis 4:** Andere Aufnehmende nennt Abs 2 nicht; zurückgezogene Anträge brauchen keine Angabe; ohne Verkündung keine Entscheidungen; Feststellung nur für Anwesende. -/
theorem protokoll59_beispiele :
    protokoll59 true .anderer = .nichtGeregelt ∧ protokoll59 false .richter = .nichtGeregelt ∧
    fehlend59 musterProtokoll59 = [] ∧
    fehlend59 { musterProtokoll59 with antraege := [⟨false, false⟩] } = [.antraege] ∧
    fehlend59 { musterProtokoll59 with verkuendet := false, entscheidungenAufgenommen := false } = [] ∧
    fehlend59 { musterProtokoll59 with entscheidungenAufgenommen := false } = [.entscheidungen] ∧
    fehlend59 { musterProtokoll59 with namenAnwesende := false, gangUndInhalt := false } = [.namenAnwesende, .gangUndInhalt] ∧
    feststellung59 true = .besteht ∧ feststellung59 false = .nichtGeregelt := by decide

/-- **§ 59 Abs 4 gegen § 212 ZPO:** Wie nach der ZPO unterschreibt der Richter; der Partei, die nach der ZPO beim Vergleich unterschreibt, schließt § 59 Abs 4 die Unterschrift aus (‚nur‘), ebenso dem nicht beigezogenen Schriftführer, sofern nichts anderes angeordnet ist. -/
theorem unterschrift59_gegen_212ZPO :
    unterschrift59 .richter false = ZPO.Verhandlungsprotokoll207.unterschriftErforderlich .leitenderRichter true false ∧
    unterschrift59 .partei false ≠ ZPO.Verhandlungsprotokoll207.unterschriftErforderlich .parteiOderVertreter true false ∧
    unterschrift59 (.schriftfuehrer true) false = .besteht ∧ unterschrift59 (.schriftfuehrer false) false = .ausgeschlossen ∧
    unterschrift59 .partei true = .nichtGeregelt ∧ unterschrift59 (.schriftfuehrer false) true = .nichtGeregelt := by decide

/-- **§ 59a Satz 1 in der Lesart ‚abschließend‘ wie § 132a Abs 1 ZPO ohne Widerspruch (für alle Wertungen und Fristen):** Ist die Anwesenheit nicht erforderlich und widerspricht niemand, ergibt § 59a in `Lesart59a.abschliessend` dasselbe wie `ZPO.TagsatzungAnberaumung.videotagsatzungMoeglich`. Diese Lesart trägt § 132a Abs 1 Satz 2 ZPO (‚Voraussetzung ist‘), § 59a sagt nur ‚sofern‘ (`video59a_lesarten`). -/
theorem video59a_wie_132a (tunlich : Wertung) (technik : Bool) (fristende : Tag) :
    videoNach59a .abschliessend false .nein tunlich technik =
      ZPO.TagsatzungAnberaumung.videotagsatzungMoeglich
        { tunlich := tunlich, technikVorhanden := technik, widerspruchAm := none, widerspruchsfristEnde := fristende,
          ausdruecklicheZustimmung := false } := by
  cases tunlich <;> cases technik <;> rfl

/-- **§ 59a Satz 1, Lesarten:** Fehlt eine Voraussetzung (Vorgangsweise nicht tunlich, Anwesenheit erforderlich, keine Technik), ist die Befugnis in der Lesart ‚abschließend‘ ausgeschlossen, in der Lesart ‚hinreichend‘ ‚nicht geregelt‘; beide zusammen `offen`. Liegen alle vor, `besteht`; beim Versteigerungstermin in beiden Lesarten `ausgeschlossen`. -/
theorem video59a_lesarten :
    videoNach59a .abschliessend false .nein .nein true = .ausgeschlossen ∧
    videoNach59a .hinreichend false .nein .nein true = .nichtGeregelt ∧
    video59a false .nein .nein true = .offen ∧
    videoNach59a .abschliessend false .ja .ja true = .ausgeschlossen ∧
    videoNach59a .hinreichend false .ja .ja true = .nichtGeregelt ∧
    videoNach59a .hinreichend false .nein .ja false = .nichtGeregelt ∧
    videoNach59a .hinreichend false .nein .ja true = .besteht ∧
    videoNach59a .hinreichend false .offen .ja true = .offen ∧
    videoNach59a .hinreichend true .nein .ja true = .ausgeschlossen ∧
    videoNach59a .abschliessend true .nein .ja true = .ausgeschlossen := by decide

/-- **Abweichung von § 132a ZPO:** Ein rechtzeitiger Widerspruch schließt nach der ZPO aus, nach § 59a nicht; der Versteigerungstermin schließt nur nach § 59a aus. Fehlt eine Voraussetzung, schließt die ZPO aus (‚Voraussetzung ist‘), § 59a bleibt in seinen beiden Lesarten `offen`. -/
theorem video59a_gegen_132a :
    video59a false .nein .ja true = .besteht ∧
    ZPO.TagsatzungAnberaumung.videotagsatzungMoeglich
        { tunlich := .ja, technikVorhanden := true, widerspruchAm := some (tagNr 2026 12 1), widerspruchsfristEnde := tagNr 2026 12 2,
          ausdruecklicheZustimmung := false } = .ausgeschlossen ∧
    video59a true .nein .ja true = .ausgeschlossen ∧
    ZPO.TagsatzungAnberaumung.videotagsatzungMoeglich
        { tunlich := .nein, technikVorhanden := true, widerspruchAm := none, widerspruchsfristEnde := tagNr 2026 12 2,
          ausdruecklicheZustimmung := false } = .ausgeschlossen ∧
    video59a false .nein .nein true = .offen ∧
    video59a false .ja .ja true = .offen ∧ video59a false .offen .ja true = .offen ∧ video59a false .nein .ja false = .offen := by decide

/-- **§ 59a Satz 2:** Die Parteien können die Vorgangsweise anregen, aber nicht beantragen. -/
theorem parteien59a_beispiele : parteien59a .anregung = .besteht ∧ parteien59a .antrag = .ausgeschlossen := by decide

/-- **§ 59a Satz 3, Rückwärtsfrist über einen Feiertag (beide Zählweisen):** Verhandlung am Freitag, 11. Dezember 2026: drei Tage davor ist der 8. Dezember (Feiertag), offen zwischen dem vorangehenden Werktag 7. Dezember und dem 8. Dezember; mit drei vollen Tagen dazwischen der Montag, 7. Dezember. Bekanntgabe am 7.: berechtigt; am 8.: offen (nach dem Abstand offen, mit vollen Tagen verspätet); am 9.: nicht. Verhandlung am Montag, 14. Dezember: Ende am Freitag, 11. Dezember, mit vollen Tagen am Donnerstag, 10. Dezember; Bekanntgabe am 10. berechtigt, am 11. offen. -/
theorem anwesenheit59a_feiertag :
    bekanntgabeEnde59a .abstand (argKalender .offen) (kt 2026 12 11) = .offen (tagNr 2026 12 7) (tagNr 2026 12 8) ∧
    bekanntgabeEnde59a .volleTage (argKalender .offen) (kt 2026 12 11) = .am (tagNr 2026 12 7) ∧
    bekanntgabeEnde59a .abstand (argKalender .offen) (kt 2026 12 14) = .am (tagNr 2026 12 11) ∧
    bekanntgabeEnde59a .volleTage (argKalender .offen) (kt 2026 12 14) = .am (tagNr 2026 12 10) ∧
    anwesenheit59a (argKalender .offen) .partei (kt 2026 12 11) (some (kt 2026 12 7)) true = .besteht ∧
    anwesenheitNach59a .abstand (argKalender .offen) .geladen (kt 2026 12 11) (some (kt 2026 12 8)) true = .offen ∧
    anwesenheitNach59a .volleTage (argKalender .offen) .geladen (kt 2026 12 11) (some (kt 2026 12 8)) true = .nichtGeregelt ∧
    anwesenheit59a (argKalender .offen) .geladen (kt 2026 12 11) (some (kt 2026 12 8)) true = .offen ∧
    anwesenheit59a (argKalender .offen) .partei (kt 2026 12 11) (some (kt 2026 12 9)) true = .nichtGeregelt ∧
    anwesenheit59a (argKalender .offen) .partei (kt 2026 12 14) (some (kt 2026 12 10)) true = .besteht ∧
    anwesenheitNach59a .abstand (argKalender .offen) .partei (kt 2026 12 14) (some (kt 2026 12 11)) true = .besteht ∧
    anwesenheitNach59a .volleTage (argKalender .offen) .partei (kt 2026 12 14) (some (kt 2026 12 11)) true = .nichtGeregelt ∧
    anwesenheit59a (argKalender .offen) .partei (kt 2026 12 14) (some (kt 2026 12 11)) true = .offen ∧
    anwesenheit59a (argKalender .offen) .partei (kt 2026 12 11) (some (kt 2026 12 7)) false = .nichtGeregelt ∧
    anwesenheit59a (argKalender .offen) .partei (kt 2026 12 11) none true = .nichtGeregelt ∧
    anwesenheit59a (argKalender .offen) .andere (kt 2026 12 11) (some (kt 2026 12 7)) true = .nichtGeregelt := by decide +kernel

end AustrianLawLean.EO.Saeumnis55a
