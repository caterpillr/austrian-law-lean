import AustrianLawLean.EO.Forderungen289
import AustrianLawLean.EO.Bewilligungsverfahren54b

/-!
# Unpfändbarer Freibetrag, Unterhaltsexekution und Exekution wegen künftiger wiederkehrender Leistungen (§§ 291a bis 291c EO)

Wie der unpfändbare Freibetrag aus Grundbeträgen und Steigerungsbeträgen entsteht (§ 291a), was bei einer Exekution wegen Unterhalt verbleibt und wie der Unterschiedsbetrag verteilt wird (§ 291b), und wann wegen künftig fällig werdender Leistungen Exekution geführt, eingestellt und mit dem alten Rang neu bewilligt wird (§ 291c). Das ältere Modul `Existenzminimum` rechnet § 291a schon (ohne Stellenschlüssel), mit fest gewählten Rundungen; dieses Modul rechnet § 291a mit den Rundungen als Lesarten und zeigt, dass eine Lesart genau `Existenzminimum.freibetrag` ergibt (`freibetrag291a_bruecke`). § 291b rechnet es über `Existenzminimum.freibetrag`, `Unterhaltsexekution.freibetrag291b`, `Unterhaltsexekution.unterschiedsbetrag` und `Unterhaltsexekution.verteile`, die Art der Exekution mit `Forderungen289.Exekution290a`, die Rundung mit `Forderungen289.Cent290c`, die Einvernahme über `Bewilligungsverfahren54b.form55`, die Sichten über `Zustaendigkeit5b.beide5b`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 291a (`NOR40233792`), § 291b (`NOR40234151`), § 291c (`NOR40234152`).

Zitierte Normen außerhalb der Fassung: EO § 55 Abs 1 (`NOR40237075`, in `Bewilligungsverfahren54b`, über `form55`), § 290a (`NOR40234147`, in `Forderungen289`, über `Exekution290a`), § 290b (`NOR40041590`, nur im Zitat, Tatsache), § 291 (`NOR40041591`, in `Existenzminimum`, über `berechnungsgrundlage`), § 292b (`NOR40233794`, in `Zusammenrechnung292`, nur im Text); § 293 Abs 1 lit a sublit bb ASVG (`NOR40270820`, nur im Zitat: der Richtsatz ist Eingabe), § 1042 ABGB (`NOR12018771`, nur im Zitat, Tatsache); § 103 Abs 2 ASVG, § 206 IO, KO und § 6 Abs 3 LPfG nur in Rechtssätzen (Tatsache).

Frühere Fassungen (Geltung nach RIS): § 291a gilt in der geltenden Fassung seit 1. 7. 2021. § 291c lautete am 23. 4. 1997 (`NOR12021223`) wie heute in alter Schreibung.

Zitate:
* **§ 291a EO:**
  * § 291a Abs 1: „Beschränkt pfändbare Forderungen, bei denen der sich nach § 291 ergebende Betrag (Berechnungsgrundlage) bei monatlicher Leistung den Ausgleichszulagenrichtsatz für alleinstehende Personen (§ 293 Abs. 1 lit. a sublit. bb ASVG) nicht übersteigt, haben dem Verpflichteten zur Gänze zu verbleiben (allgemeiner Grundbetrag).“
  * § 291a Abs 2 Satz 1: „Der Betrag nach Abs. 1 erhöht sich“
  * § 291a Abs 2 Z 1: „um ein Sechstel, wenn der Verpflichtete keine Leistungen nach § 290b erhält (erhöhter allgemeiner Grundbetrag),“
  * § 291a Abs 2 Z 2: „um 20% für jede Person, der der Verpflichtete gesetzlichen Unterhalt gewährt (Unterhaltsgrundbetrag); höchstens jedoch für fünf Personen.“
  * § 291a Abs 3 Satz 1: „Übersteigt die Berechnungsgrundlage den sich aus Abs. 1 und 2 ergebenden Betrag, so verbleiben dem Verpflichteten neben diesem Betrag“
  * § 291a Abs 3 Z 1: „30% des Mehrbetrags (allgemeiner Steigerungsbetrag) und“
  * § 291a Abs 3 Z 2: „10% des Mehrbetrags für jede Person, der der Verpflichtete gesetzlichen Unterhalt gewährt; höchstens jedoch für fünf Personen (Unterhaltssteigerungsbetrag).“
  * § 291a Abs 3 Schlussteil: „Der Teil der Berechnungsgrundlage, der das Vierfache des Ausgleichszulagenrichtsatzes (Höchstberechnungsgrundlage) übersteigt, ist jedenfalls zur Gänze pfändbar.“
  * § 291a Abs 4: „Bei täglicher Leistung ist für die Ermittlung des unpfändbaren Freibetrags nach den vorhergehenden Absätzen der 30. Teil des Ausgleichszulagenrichtsatzes, bei wöchentlicher Leistung das Siebenfache des täglichen Betrags heranzuziehen.“
  * § 291a Abs 5: „Die Grundbeträge sind auf volle Euro abzurunden; der Betrag nach Abs. 3 letzter Satz ist nach § 291 Abs. 2 zu runden.“
* **§ 291b EO:**
  * § 291b Abs 1 Satz 1: „Bei einer Exekution wegen“
  * § 291b Abs 1 Z 1: „eines gesetzlichen Unterhaltsanspruchs,“
  * § 291b Abs 1 Z 2: „eines gesetzlichen Unterhaltsanspruchs, der auf Dritte übergegangen ist,“
  * § 291b Abs 1 Z 3: „eines Anspruchs auf Ersatz von Aufwendungen, die der Verpflichtete auf Grund einer gesetzlichen Unterhaltspflicht selbst hätte machen müssen (§ 1042 ABGB), sowie wegen“
  * § 291b Abs 1 Z 4: „der Prozess- und Exekutionskosten samt allen Zinsen, die durch die Durchsetzung eines Anspruchs nach Z 1 bis 3 entstanden sind,“
  * § 291b Abs 1 Schlussteil: „gilt Abs. 2.“
  * § 291b Abs 2: „Dem Verpflichteten haben 75% des unpfändbaren Freibetrags nach § 291a zu verbleiben, wobei dem Verpflichteten für jene Personen, die Exekution wegen einer Forderung nach Abs. 1 führen, ein Unterhaltsgrund- und ein Unterhaltssteigerungsbetrag nicht gebührt.“
  * § 291b Abs 3 Satz 1: „Aus dem Betrag, der sich aus dem Unterschied zwischen den unpfändbaren Freibeträgen bei einer Exekution wegen einer Forderung nach Abs. 1 einerseits und wegen einer sonstigen Forderung andererseits ergibt, sind vorweg die laufenden gesetzlichen Unterhaltsansprüche unabhängig von dem für sie begründeten Pfandrang verhältnismäßig nach der Höhe der laufenden monatlichen Unterhaltsleistung zu befriedigen.“
  * § 291b Abs 3 Satz 2: „Aus dem Rest des Unterschiedsbetrags sind die übrigen in Abs. 1 genannten Forderungen zu befriedigen.“
  * § 291b Abs 4: „Gläubigern, die Exekution wegen einer Forderung nach Abs. 1 führen, stehen Zahlungen aus dem nach § 291a pfändbaren Betrag, aus dem Forderungen nach Abs. 1 und sonstige Forderungen rangmäßig zu befriedigen sind, nur zu, soweit ihre Forderungen aus dem in Abs. 3 genannten Unterschiedsbetrag nicht gedeckt werden.“
* **§ 291c EO:**
  * § 291c Abs 1 Satz 1: „Die Exekution wegen Forderungen auf wiederkehrende Leistungen, die künftig fällig werden, ist nur bei Forderungen“
  * § 291c Abs 1 Z 1: „nach § 291b Abs. 1 oder“
  * § 291c Abs 1 Z 2: „auf wiederkehrende Leistungen, die aus Anlass einer Verletzung am Körper oder an der Gesundheit dem Verletzten oder wegen Tötung seinen Hinterbliebenen zu entrichten sind,“
  * § 291c Abs 1 Schlussteil: „zulässig, wenn überdies die Exekution zugleich für bereits fällige Ansprüche dieser Art bewilligt wird.“
  * § 291c Abs 2 Satz 1: „Die Exekution nach Abs. 1 ist auf Antrag des Verpflichteten einzustellen, wenn er“
  * § 291c Abs 2 Z 1: „alle fälligen Forderungen gezahlt hat und“
  * § 291c Abs 2 Z 2 Satz 1: „bescheinigt, dass er künftig seiner Zahlungspflicht nachkommen wird.“
  * § 291c Abs 2 Z 2 Satz 2: „Das ist insbesondere dann anzunehmen, wenn er die Forderungen für die kommenden zwei Monate“
  * § 291c Abs 2 Z 2 lit a: „entweder auch schon gezahlt oder“
  * § 291c Abs 2 Z 2 lit b Satz 1: „zugunsten des Gläubigers gerichtlich erlegt hat.“
  * § 291c Abs 2 Z 2 lit b Satz 2: „Vor der Entscheidung ist der betreibende Gläubiger einzuvernehmen (§ 55 Abs. 1).“
  * § 291c Abs 3: „Auf Antrag des betreibenden Gläubigers hat das Gericht bei einer neuerlichen Bewilligung der Exekution auszusprechen, dass das Pfandrecht den ursprünglich begründeten Pfandrang, dessen Datum das Gericht anzugeben hat, erhält.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 291a (14 Treffer), § 291b (14 Treffer), § 291c (11 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 291a, OGH **RS0125931** (`ECLI:AT:OGH0002:2010:RS0125931`, 1Ob160/09z; 9Ob47/09s; 6Ob81/10w; 9Ob61/15h; 4Ob4/17t; 8Ob75/17p; 9Ob41/18x; 3Ob123/21s; 1Ob84/23v; 5Ob187/23w; 1Ob106/26h; 4Ob79/26k; 2026-09-15): »Bei der Unterhaltsbemessung ist in allen Insolvenzfällen regelmäßig von der im Einzelfall ermittelten Unterhaltsbemessungsgrundlage auszugehen. Auf die Deckung in der Differenz zwischen dem Existenzminimum gemäß § 291a EO und dem Unterhaltsexistenzminimum gemäß § 291b EO kommt es nicht an. Die Belastbarkeit des Unterhaltspflichtigen richtet sich nach dem Unterhaltsexistenzminimum gemäß § 291b EO, das ausnahmsweise in den Grenzen des § 292b EO unterschritten werden kann.« Einordnung: Unterhaltsbemessung in der Insolvenz; nicht einschlägig.
* § 291a, OGH **RS0110621** (`ECLI:AT:OGH0002:1998:RS0110621`, 10ObS245/98x; 10ObS392/98i; 10ObS123/01p; 10ObS252/01h; 10ObS152/01b; 10ObS215/01t; 10ObS131/01i; 10ObS375/01x; 10ObS10/02x; 10ObS233/02s; 10ObS251/03i; 10ObS16/04g; 10ObS54/11f; 10ObS128/12i; 10ObS22/14d; 10ObS82/14b; 10ObS48/17g; 10ObS128/17x; 10ObS59/22g; 2023-01-17): »§ 103 Abs 2 ASVG ist eine dem eigentlichen Exekutionsrecht vorrangige speziellere Norm. Eine Aufrechnung in den pfändungsfreien Teil ist rechtlich zulässig; es bleibt dem alleinigen Ermessen des Sozialversicherungsträgers überlassen, die Höhe der Abzugsrate auf relativ niedrigem Niveau festzulegen (SSV-NF 7/100 = SZ 66/134).« Einordnung: Aufrechnung des Sozialversicherungsträgers nach § 103 Abs 2 ASVG in den pfändungsfreien Teil; nicht modelliert (Tatsache).
* § 291a, OGH **RS0013502** (`ECLI:AT:OGH0002:1993:RS0013502`, 3Ob204/93; 3Ob205/00v; 3Ob206/00s; 10ObS48/17g; 3Ob63/19i; 2019-06-26): »Bezüge, die das Existenzminimum nach § 291a EO idF der EO-Novelle 1991 nicht übersteigen, bleiben in der Rechtszuständigkeit des Gemeinschuldners und sind dem Zugriff der Gläubiger gesetzlicher Unterhaltsansprüche im Rahmen des § 291b Abs 2 EO iVm § 292a EO und § 292b EO ausgesetzt.« Einordnung: Zu § 291a idF der EO-Novelle 1991 (frühere Fassung), Insolvenz: Bezüge bis zum Existenzminimum bleiben beim Schuldner; nicht modelliert.
* § 291a, OGH **RS0125930** (`ECLI:AT:OGH0002:2010:RS0125930`, 1Ob160/09z; 9Ob47/09s; 2Ob19/10y; 7Ob100/13a; 8Ob147/18b; 7Ob246/18d; 2019-04-24): »Der Umstand, dass dem Unterhaltspflichtigen sein Erwerbseinkommen aufgrund der Eröffnung des Konkurses über sein Vermögen oder daran anschließender insolvenzrechtlicher Konsequenzen (Abschöpfungsverfahren, Zahlungsplan, Zwangsausgleich) nicht zur Gänze zur Verfügung steht, führt für sich allein nicht zu einer Verminderung seiner Unterhaltspflicht.« Einordnung: Unterhaltsbemessung bei Insolvenz; nicht einschlägig.
* § 291a, OGH **RS0128751** (`ECLI:AT:OGH0002:2013:RS0128751`, 3Ob206/12h; 2013-01-23): »Zur Hereinbringung fälligen Unterhaltsrückstands kann auf den Differenzbetrag zwischen den Existenzminima nach § 291a EO und § 291b EO trotz der Exekutionssperre des § 206 Abs 1 IO Exekution geführt werden.« Einordnung: Exekution auf den Unterschied der Existenzminima trotz § 206 Abs 1 IO; Insolvenz nicht modelliert; der Unterschied ist `Unterhaltsexekution.unterschiedsbetrag` (`verteilung291b`).
* § 291a, OGH **RS0005038** (`ECLI:AT:OGH0002:1993:RS0005038`, 3Ob117/92; 3Ob191/10z; 2011-06-08): »Die Bewilligung einer Lohnpfändungsexekution unter Bezugnahme auf die vom Bundesminister für Justiz im Verordnungsweg kundgemachten Tabellen für die Berechnung der unpfändbaren Freibeträge stellt gegenüber einer unbeschränkten Exekution durch Pfändung und Überweisung ein Minus dar. Enthält der Antrag auf Pfändung und Überweisung von Forderungen keine Bezugnahme auf die Tabelle und keinen Hinweis auf die sich nach § 290 a EO ergebenden Pfändungsbeschränkungen, so ist die Exekution daher nicht zu versagen, sondern unter Bezugnahme auf die Tabelle zu bewilligen, weil die beschränkte Pfändbarkeit nach § 290 a EO von Amts wegen zu beachten ist.« Einordnung: Quelle: Die beschränkte Pfändbarkeit ist von Amts wegen zu beachten; `freibetragNach291a` setzt keinen Antrag voraus. Die Tabellen sind nicht modelliert.
* § 291a, OGH **RS0121675** (`ECLI:AT:OGH0002:2007:RS0121675`, 2Ob192/06h; 3Ob19/07a; 8Ob148/06g; 2Ob155/07v; 3Ob138/08b; 9Ob74/07h; 10Ob60/09k; 10Ob46/09a; 2Ob130/09w; 10Ob3/10d; 1Ob160/09z; 2010-05-05): »Im Abschöpfungsverfahren mit Restschuldbefreiung (§§ 199 ff KO) sind die vom unterhaltspflichtigen Schuldner dem Treuhänder abgetretenen Forderungen aus einem Arbeitsverhältnis (Abschöpfungsbeträge) von der Unterhaltsbemessungsgrundlage ebenso abzuziehen wie die aufgrund eines gerichtlich bestätigten Zahlungsplans geleisteten Schuldenzahlungen. Dem Unterhaltsberechtigten steht aber jedenfalls ein monatlicher Unterhalt in der Höhe zu, wie er sich aufgrund einer Berechnung nach der sogenannten Differenzmethode nach der Differenz der Existenzminima nach den §§ 291a und 291b Abs 2 EO ergibt, auch wenn eine Unterhaltsberechnung nach der sogenannten Prozentsatzmethode wegen der grundsätzlichen Abzugsfähigkeit der Abschöpfungsbeträge einen geringeren Unterhaltsbeitrag ergäbe.« Einordnung: Unterhaltsbemessung im Abschöpfungsverfahren (Differenzmethode); nicht einschlägig.
* § 291a, OGH **RS0119114** (`ECLI:AT:OGH0002:2004:RS0119114`, 8Ob50/04t; 1Ob186/05t; 7Ob289/05h; 7Ob298/05g; 6Ob52/06z; 7Ob291/05b; 2Ob192/06h; 3Ob19/07a; 2Ob155/07v; 3Ob122/08z; 10Ob60/09k; 6Ob187/09g; 1Ob160/09z; 2010-05-05): »Erzielt der Gemeinschuldner eigenes Einkommen aus unselbständiger Erwerbstätigkeit, so ist die Tilgung von Unterhaltsschulden nur aus der jeweiligen Differenz der Existenzminima nach § 291b Abs 2 EO und § 291a EO möglich, also aus jener Einkommensportion, die dem Zugriff der Unterhaltsgläubiger vorbehalten ist.« Einordnung: Insolvenz: Unterhaltsschulden nur aus dem Unterschied der Existenzminima; entspricht `verteilung291b`, Insolvenz nicht modelliert.
* § 291a, LG Eisenstadt **RES0000014** (`ECLI:AT:LG00309:2003:RES0000014`, 20R111/03b; 2003-09-30): »1. Die Eröffnung eines Schuldenregulierungsverfahrens hat unterbrechende Wirkung auf ein außerstreitiges Unterhaltsverfahren, soweit es sich um Forderungen für die Zeit vor (einschließlich des Monats der) Konkurseröffnung handelt. 2. Kostenrückersatzansprüche für Drittpflege für die Zeit vor (einschließlich des Monats der) Konkurseröffnung sind Konkursforderungen, über die im Pflegschaftsverfahren nicht abgesprochen werden kann. Ansprüche für die Zeit nach Konkurseröffnung können hingegen im Außerstreitverfahren anhängig gemacht und fortgesetzt werden. 3. Auch bei einem Schuldenregulierungsverfahren ist im allgemeinen von einer unveränderten Bemessungsgrundlage auszugehen.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz (LG Eisenstadt): Unterbrechung des Unterhaltsverfahrens durch das Schuldenregulierungsverfahren; nicht einschlägig.
* § 291a, OGH **RS0117508** (`ECLI:AT:OGH0002:2003:RS0117508`, 3Ob318/02i; 2003-03-26): »Auf Antrag nach §292 Abs2 EO ist nur der Drittschuldner zu bezeichnen, der den unpfändbaren Grundbetrag zu gewähren hat (Abs3 leg cit). Die Verpflichtung des Exekutionsgerichts, den von einem Drittschuldner "in Abzug zu bringenden Betrag zu berechnen", kann daraus nicht abgeleitet werden. Der Drittschuldner, der nicht den unpfändbaren Grundbetrag zu gewähren hat, kann-jedenfalls so lange jenes Einkommen, bei dem dies der Fall ist, dafür ausreicht-den pfändungsfreien Betrag nach §291a Abs3 EO ohne weiteres ermitteln.« Einordnung: Quelle: Der Drittschuldner ohne die Grundbeträge rechnet die Steigerungsbeträge nach Abs 3 (`freibetragNach291a`; die Rechnung bei Zusammenrechnung steht in `Zusammenrechnung292.nebenFreibetrag292`).
* § 291b, OGH **RS0047455** (`ECLI:AT:OGH0002:1993:RS0047455`, 10Ob505/93; 4Ob556/94; 3Ob528/95; 3Ob1574/95; 7Ob2337/96v; 3Ob250/97d; 1Ob115/98p; 2Ob258/98z; 2Ob122/99a; 6Ob233/00h; 3Ob4/03i; 6Ob284/02m; 5Ob48/04a; 5Ob134/05z; 3Ob257/05y; 6Ob52/06z; 6Ob184/06m; 2Ob187/05x; 1Ob42/07v; 6Ob35/09d; 3Ob10/09f; 7Ob163/09k; 1Ob160/09z; 2Ob82/12s; 9Ob72/15a; 9Ob61/15h; 4Ob4/17t; 8Ob75/17p; 8Ob30/16v; 10Ob26/18y; 9Ob41/18x; 10Ob105/18s; 8Ob16/19i; 3Ob123/21s; 6Ob32/22g; 10Ob63/22w; 1Ob84/23v; 5Ob187/23w; 4Ob79/26k; 2026-09-15): »Die Bestimmungen der Exekutionsordnung können als Orientierungshilfe bei der Ermittlung der Belastungsgrenze im Rahmen der Unterhaltsbemessung dienen. Die Grenze des § 291b EO kann jedoch in Hinblick auf § 292b EO nicht als Untergrenze der Belastung des Unterhaltsschuldners bei der Unterhaltsbemessung herangezogen werden. Die Unterhaltsbemessung kann vielmehr darüber hinausgehen, doch ist zu berücksichtigen, dass der Unterhaltspflichtige nicht so weit belastet wird, dass er in seiner wirtschaftlichen Existenz gefährdet wäre.« Einordnung: Unterhaltsbemessung; nicht einschlägig.
* § 291b, OGH **RS0125931** (`ECLI:AT:OGH0002:2010:RS0125931`, 1Ob160/09z; 9Ob47/09s; 6Ob81/10w; 9Ob61/15h; 4Ob4/17t; 8Ob75/17p; 9Ob41/18x; 3Ob123/21s; 1Ob84/23v; 5Ob187/23w; 1Ob106/26h; 4Ob79/26k; 2026-09-15): »Bei der Unterhaltsbemessung ist in allen Insolvenzfällen regelmäßig von der im Einzelfall ermittelten Unterhaltsbemessungsgrundlage auszugehen. Auf die Deckung in der Differenz zwischen dem Existenzminimum gemäß § 291a EO und dem Unterhaltsexistenzminimum gemäß § 291b EO kommt es nicht an. Die Belastbarkeit des Unterhaltspflichtigen richtet sich nach dem Unterhaltsexistenzminimum gemäß § 291b EO, das ausnahmsweise in den Grenzen des § 292b EO unterschritten werden kann.« Einordnung: Unterhaltsbemessung in der Insolvenz; nicht einschlägig.
* § 291b, OGH **RS0121124** (`ECLI:AT:OGH0002:2006:RS0121124`, 6Ob184/06m; 10Ob105/18s; 3Ob123/21s; 4Ob79/26k; 2026-09-15): »Im Rahmen der vom Gericht zu treffenden Ermessensentscheidung ist auch zu berücksichtigen, ob der Verpflichtete allein lebt oder nicht, mindert doch, wenn sein Ehepartner oder Lebensgefährte sich an den regelmäßigen Fixkosten beteiligt, dies die eigene finanzielle Belastung des Unterhaltspflichtigen doch deutlich. Die Differenzierung zwischen allein und im gemeinsamen Haushalt mit einem Ehepartner oder Lebensgefährten wohnenden Unterhaltsschuldnern ist auch im Gesetz selbst angelegt (§ 293 Abs 1 lit a ASVG).« Einordnung: Ermessen bei der Herabsetzung nach § 292b (`Zusammenrechnung292`); hier nicht einschlägig.
* § 291b, OGH **RS0013458** (`ECLI:AT:OGH0002:1993:RS0013458`, 8Ob605/93; 4Ob556/94; 9Ob507/95; 1Ob590/95; 1Ob2233/96f; 10Ob83/00d; 3Ob4/03i; 5Ob48/04a; 1Ob229/04i; 3Ob257/05y; 6Ob184/06m; 4Ob155/06g; 4Ob53/06g; 6Ob200/07s; 3Ob122/08z; 6Ob35/09d; 7Ob163/09k; 1Ob160/09z; 2Ob82/12s; 9Ob72/15a; 4Ob4/17t; 10Ob105/18s; 5Ob187/23w; 3Ob163/25d; 1Ob106/26h; 4Ob79/26k; 2026-09-15): »Der für Exekutionen wegen Unterhaltsansprüchen zu belassende Mindestbetrag lässt sich nunmehr direkt aus dem Gesetz (§ 291b EO) ermitteln. Das heißt aber nicht, dass er in jedem Fall eine äußerste starre Untergrenze bildet. Bei Nichtzulangen des nach Abzug des nach § 291b EO verbleibenden Existenzminimums für die Befriedigung der laufenden Unterhaltsansprüche müssen sich nicht nur alle Unterhaltsberechtigten einen anteiligen Abzug gefallen lassen, sondern haben sich der Unterhaltsschuldner und die Unterhaltsberechtigten den Fehlbetrag angemessen zu teilen. Eine genaue Berechnung scheidet jedoch aus, es ist vielmehr im Einzelfall eine nach den gegebenen Umständen noch am ehesten tragbare Regelung zu treffen.« Einordnung: Unterhaltsbemessung: Der Betrag nach § 291b ist keine starre Untergrenze; das Unterschreiten in der Exekution regelt § 292b (`Zusammenrechnung292.herabsetzung292b`). Nicht modelliert.
* § 291b, OGH **RS0115221** (`ECLI:AT:OGH0002:2001:RS0115221`, 3Ob205/00v; 3Ob206/00s; 3Ob107/05i; 3Ob122/08z; 3Ob206/12h; 3Ob63/19i; 10Ob50/24m; 2024-11-19): »Die Exekutionsführung des Unterhaltsgläubigers zur Hereinbringung eines Rückstandes an gesetzlichem Unterhalt auf das konkursfreie Vermögen des Unterhaltsschuldners ist zulässig.« Einordnung: Exekution auf konkursfreies Vermögen; Insolvenz, nicht modelliert.
* § 291b, OGH **RS0108515** (`ECLI:AT:OGH0002:1997:RS0108515`, 3Ob2376/96z; 3Ob63/19i; 2019-06-26): »Wurde der Einkommensbezug vor Konkurseröffnung zugunsten von Unterhaltsansprüchen gepfändet, so bleibt die Exekution für die vom Konkurs nicht erfassten Unterhaltsansprüche, das sind die ab Konkurseröffnung entstehenden gesetzlichen Unterhaltsansprüche, für die der Schuldner nicht als Erbe des Unterhaltspflichtigen haftet (§ 1 Abs 3 KO), wirksam, soweit sie sich auf den nur für Unterhaltsforderungen pfändbaren Teil des Arbeitseinkommens (§ 291 b Abs 2 EO) bezieht.« Einordnung: Wirksamkeit der Pfändung für Unterhalt nach Konkurseröffnung auf den Teil nach § 291b Abs 2; Insolvenz, nicht modelliert.
* § 291b, OGH **RS0125930** (`ECLI:AT:OGH0002:2010:RS0125930`, 1Ob160/09z; 9Ob47/09s; 2Ob19/10y; 7Ob100/13a; 8Ob147/18b; 7Ob246/18d; 2019-04-24): »Der Umstand, dass dem Unterhaltspflichtigen sein Erwerbseinkommen aufgrund der Eröffnung des Konkurses über sein Vermögen oder daran anschließender insolvenzrechtlicher Konsequenzen (Abschöpfungsverfahren, Zahlungsplan, Zwangsausgleich) nicht zur Gänze zur Verfügung steht, führt für sich allein nicht zu einer Verminderung seiner Unterhaltspflicht.« Einordnung: Unterhaltsbemessung bei Insolvenz; nicht einschlägig.
* § 291b, OGH **RS0131660** (`ECLI:AT:OGH0002:2017:RS0131660`, 3Ob70/17s; 2017-08-30): »Beim Recht des Hinterbliebenen auf Ersatz des entgangenen Unterhalts handelt es sich um einen Schadenersatz- und keinen Unterhaltsanspruch, der weder in der Insolvenz des Schädigers für die nach Insolvenzeröffnung fällig werdenden monatlichen Renten noch bei Anwendung des § 291b EO als gesetzlicher Unterhaltsanspruch zu behandeln ist.« Einordnung: Quelle: Der Ersatz des entgangenen Unterhalts ist kein gesetzlicher Unterhaltsanspruch (`gilt291b`, `exekution291b_beispiele`).
* § 291b, OGH **RS0128751** (`ECLI:AT:OGH0002:2013:RS0128751`, 3Ob206/12h; 2013-01-23): »Zur Hereinbringung fälligen Unterhaltsrückstands kann auf den Differenzbetrag zwischen den Existenzminima nach § 291a EO und § 291b EO trotz der Exekutionssperre des § 206 Abs 1 IO Exekution geführt werden.« Einordnung: Wie zu § 291a.
* § 291b, OGH **RS0121675** (`ECLI:AT:OGH0002:2007:RS0121675`, 2Ob192/06h; 3Ob19/07a; 8Ob148/06g; 2Ob155/07v; 3Ob138/08b; 9Ob74/07h; 10Ob60/09k; 10Ob46/09a; 2Ob130/09w; 10Ob3/10d; 1Ob160/09z; 2010-05-05): »Im Abschöpfungsverfahren mit Restschuldbefreiung (§§ 199 ff KO) sind die vom unterhaltspflichtigen Schuldner dem Treuhänder abgetretenen Forderungen aus einem Arbeitsverhältnis (Abschöpfungsbeträge) von der Unterhaltsbemessungsgrundlage ebenso abzuziehen wie die aufgrund eines gerichtlich bestätigten Zahlungsplans geleisteten Schuldenzahlungen. Dem Unterhaltsberechtigten steht aber jedenfalls ein monatlicher Unterhalt in der Höhe zu, wie er sich aufgrund einer Berechnung nach der sogenannten Differenzmethode nach der Differenz der Existenzminima nach den §§ 291a und 291b Abs 2 EO ergibt, auch wenn eine Unterhaltsberechnung nach der sogenannten Prozentsatzmethode wegen der grundsätzlichen Abzugsfähigkeit der Abschöpfungsbeträge einen geringeren Unterhaltsbeitrag ergäbe.« Einordnung: Wie zu § 291a; nicht einschlägig.
* § 291c, OGH **RS0106181** (`ECLI:AT:OGH0002:1996:RS0106181`, 3Ob2356/96h; 3Ob292/05w; 3Ob16/25m; 2025-05-28): »Hat der Verpflichtete die Unterhaltsforderungen für die kommenden zwei Monate bezahlt, so ist zwingend als bescheinigt anzunehmen, dass er künftig seiner Zahlungspflicht nachkommen wird.« Einordnung: Quelle: Zwei bezahlte Monate sind zwingend als Bescheinigung anzunehmen (`bescheinigt291c` gibt `ja`).
* § 291c, OGH **RS0066467** (`ECLI:AT:OGH0002:1953:RS0066467`, 2Ob810/52; 3Ob119/67; 3Ob126/71; 3Ob112/72; 3Ob7/73; 3Ob91/75; 3Ob23/76; 3Ob131/78; 3Ob100/83; 3Ob85/86; 3Ob93/86; 3Ob75/90; 3Ob229/03b; 3Ob182/12d; 2012-11-14): »Die Berechtigung des Exekutionsantrages im Zeitpunkte seiner Überreichung genügt, um der betreibenden Partei die Vorteile des § 6 Abs 3 LPfG zu verschaffen; dies auch dann, wenn die bereits fällig gewesenen Unterhaltsbeträge zwar noch vor Erledigung des Exekutionsantrages, aber jedenfalls erst nach seiner Anbringung beglichen worden sind.« Einordnung: Zu § 6 Abs 3 LPfG (frühere Rechtslage), zuletzt 2012 bestätigt: Es genügt der Rückstand bei Überreichung des Antrags. Widerspricht RS0118767: Lesart `Zeitpunkt291c.antrag`.
* § 291c, OGH **RS0066451** (`ECLI:AT:OGH0002:1968:RS0066451`, 3Ob95/68 (3Ob96/68, 3Ob97/68); 3Ob75/90; 3Ob229/03b; 3Ob292/05w; 3Ob182/12d; 2012-11-14): »Besteht kein Unterhaltsrückstand, so ist eine Exekution zur Hereinbringung zukünftiger Unterhaltsansprüche unzulässig.« Einordnung: Quelle: Ohne Rückstand ist die Exekution wegen künftigen Unterhalts unzulässig (`zulaessig291c_nur`).
* § 291c, OGH **RS0118767** (`ECLI:AT:OGH0002:2004:RS0118767`, 3Ob229/03b; 3Ob292/05w; 2006-03-29): »Eine Exekution wegen wiederkehrender Leistungen nach § 291c Abs 1 EO ist nur zu bewilligen, wenn im Zeitpunkt der Beschlussfassung über den Exekutionsantrag ein bereits fälliger Anspruch im Sinne § 291c Abs 1 Z 1 oder 2 EO noch ungetilgt aushaftet.« Einordnung: Lesart `Zeitpunkt291c.beschlussfassung`: Der fällige Anspruch muss bei der Beschlussfassung ungetilgt sein (`zulaessig291c_beispiele`).
* § 291c, OGH **RS0120996** (`ECLI:AT:OGH0002:2006:RS0120996`, 3Ob292/05w; 2006-03-29): »Der verpflichtete Unterhaltsschuldner kann den Wegfall der Vollstreckbarkeit des einer Exekution gemäß §291c Abs1 EO zur Hereinbringung laufenden Unterhalts zugrunde liegenden Titels jedenfalls dann mit Impugnationsklage (§36 EO) geltend machen, wenn er das Vorliegen der materiellen Voraussetzungen für eine Einstellung nach §291c Abs 2 EO behauptet, jedoch die dafür maßgebenden Tatsachen (Zahlung der fälligen Forderungen, Zahlung beziehungsweise Erlag für die kommenden zwei Monate) strittig sind. In einem solchen Fall ändert eine Exekutionseinstellung gemäß §36 Abs3EO nach einer aus diesem Grund erfolgreichen Impugnationsklage indes nichts daran, dass der betreibende Unterhaltsgläubiger im Fall einer neuerlichen Exekutionsführung gemäß §291c Abs1 EO einen Antrag gemäß §291c Abs3 EO stellen kann.« Einordnung: Quelle: Der Rangausspruch nach Abs 3 ist auch nach einer Einstellung auf Impugnationsklage möglich (Tatsache ‚neuerlich‘ in `rang291c`); die Impugnationsklage ist nicht modelliert.
* § 291c, OGH **RS0066460** (`ECLI:AT:OGH0002:1986:RS0066460`, 3Ob85/86; 3Ob93/86; 3Ob75/90; 3Ob229/03b; 2004-02-25): »Ist die gegen den betriebenen Unterhaltsrückstand nach § 35 EO erhobene Einwendung, daß dieser im Zeitpunkt der Beschlußfassung über den Exekutionsantrag durch Zahlung aufgehoben war, begründet, dann ist die Exekution nicht bloß hinsichtlich dieses Unterhaltsrückstandes einzuschränken, sondern auch hinsichtlich der künftig fällig werdenden Ansprüche einzustellen.« Einordnung: Einwendung nach § 35: War der Rückstand bei der Beschlussfassung getilgt, ist auch wegen der künftigen Ansprüche einzustellen; stützt die Lesart `beschlussfassung`; Verfahren nicht modelliert.
* § 291c, OGH **RS0116952** (`ECLI:AT:OGH0002:2002:RS0116952`, 3Ob43/02y; 2002-09-19): »§293 Abs3 EO stellt kein Hindernis dar, dass der Unterhaltsberechtigte im Exekutionsverfahren des betreibenden Unterhaltsschuldners (in casu: wegen einer Prozesskostenforderung) mit einem pfändungsfreien (§290a Abs1 Z10 iVm §§291b, 291c EO) Anspruch auf gesetzliche rückständige Unterhaltsleistungen einseitig aufrechnet.« Einordnung: Aufrechnung mit pfändungsfreiem Unterhalt (§ 293 Abs 3, Teil B); nicht modelliert.
* § 291c, OGH **RS0113987** (`ECLI:AT:OGH0002:2000:RS0113987`, 3Ob261/99z; 2000-06-20): »Aus § 291c Abs 2 EO ergibt sich für die Forderungsexekution zur Hereinbringung des laufenden Unterhalts, dass Teilzahlungen in keinem Fall zur teilweisen Einstellung der Exekution bezüglich aller in Zukunft fällig werdenden Beträge führen können. Als die speziellere Norm geht § 291c Abs 2 eben § 35 Abs 4 und § 40 Abs 1 je in Verbindung mit § 41 Abs 1 EO vor. Einer Klage gemäß § 35 EO kann daher ein Erfolg nur beschieden sein, soweit damit in der Vergangenheit liegende Zahlungen geltend gemacht werden, wobei hiefür der Schluss der mündlichen Verhandlung erster Instanz maßgebend ist.« Einordnung: Quelle: Teilzahlungen führen nie zur teilweisen Einstellung; Abs 2 Z 1 verlangt alle fälligen Forderungen (`einstellung291c`).
* § 291c, OGH **RS0110680** (`ECLI:AT:OGH0002:1998:RS0110680`, 3Ob100/97w; 1998-09-16): »Der Einwand, schon auf Grund des Exekutionstitels ergebe sich, daß er sich nicht um Ansprüche nach § 291 c Abs 1 EO handle, kann nur mit Rekurs aber nicht mit Oppositionsklage geltend gemacht werden.« Einordnung: Rechtsmittel (Rekurs statt Oppositionsklage); nicht modelliert.
* § 291c, OGH **RS0107763** (`ECLI:AT:OGH0002:1997:RS0107763`, 3Ob2423/96m; 1997-04-23): »Die Ausnahme des § 291 c EO idF der EO-Nov 1991 gilt nach der eindeutigen Gesetzessystematik nur für die Forderungsexekution. Auf eine Exekution durch Zwangsverwaltung einer mit Wohnungseigentum verbundenen Liegenschaftsanteil ist sie nicht analog anzuwenden.« Einordnung: Schränkt § 291c Abs 1 ein (siehe Spannungen): `zulaessigNach291c`. § 291c lautete am 23. 4. 1997 (`NOR12021223`) wie heute in alter Schreibung.

## Spannungen

### Nur bei der Forderungsexekution
**Art:** Einschränkung

**Wortlaut:** § 291c Abs 1 Satz 1 EO (`NOR40234152`): „Die Exekution wegen Forderungen auf wiederkehrende Leistungen, die künftig fällig werden, ist nur bei Forderungen“

**Rechtsprechung:** OGH RS0107763, 3Ob2423/96m, 1997-04-23: »Die Ausnahme des § 291 c EO idF der EO-Nov 1991 gilt nach der eindeutigen Gesetzessystematik nur für die Forderungsexekution. Auf eine Exekution durch Zwangsverwaltung einer mit Wohnungseigentum verbundenen Liegenschaftsanteil ist sie nicht analog anzuwenden.«

**Modell:** `zulaessigNach291c` lässt nach dem Wortlaut die Exekution wegen künftiger Leistungen bei jeder Exekutionsart zu, nach der Rechtsprechung nur bei der Forderungsexekution; `zulaessig291c` gibt bei einer anderen Exekutionsart offen (`zulaessig291c_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Die Grundbeträge sind auf volle Euro abzurunden‘ (§ 291a Abs 5):** der Unterhaltsgrundbetrag je Person oder gesamt: Lesart `Rundung291a`; gesamt ist er nie kleiner und höchstens 4 Euro größer (`grundbetrag291a_rundung`, `freibetrag291a_beispiele`).
* **‚der 30. Teil des Ausgleichszulagenrichtsatzes‘ (§ 291a Abs 4):** zuerst auf Cent gerundet oder genau gerechnet: Lesart `Tagesteil291a`; bei wöchentlicher Leistung können die Grundbeträge um einen Euro auseinanderliegen (`freibetrag291a_beispiele`).
* **‚75% des unpfändbaren Freibetrags‘ (§ 291b Abs 2):** ein halber Cent ab- oder aufgerundet: Lesart `Forderungen289.Cent290c` (`freibetrag291b_bruecke`).
* **Bezugszeitpunkt des fälligen Anspruchs (§ 291c Abs 1 Schlussteil):** Antrag oder Beschlussfassung; zwei Rechtssätze widersprechen einander (OGH RS0066467, RS0118767): Lesart `Zeitpunkt291c`.
* **‚entweder auch schon gezahlt oder … erlegt‘ (§ 291c Abs 2 Z 2):** ob ein gezahlter und ein erlegter Monat zusammen genügen, sagt der Text nicht: ‚offen‘ (`einstellung291c_beispiele`).

## Befunde

Das Modul `Freibetrag291a` bildet §§ 291a bis 291c EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 291a mit `Existenzminimum` (`freibetrag291a_bruecke`):** Für alle Eingaben rechnet `freibetragNach291a` in den Lesarten `jePerson` und `aufCent` auf jeder Berechnungsgrundlage nach § 291 wie `Existenzminimum.freibetrag`; die beiden Steigerungsbeträge getrennt abzurunden ändert nichts.
* **§ 291a Abs 1 und 3 (`freibetrag291a_grenzen`):** Für alle Eingaben und Lesarten übersteigt der Freibetrag nie die Berechnungsgrundlage und nie die Höchstberechnungsgrundlage; bis zum Betrag aus Abs 1 und 2 bleibt alles frei.
* **§ 291a Abs 5 (`grundbetrag291a_rundung`):** Für alle Eingaben liegen die beiden Rundungen des Unterhaltsgrundbetrags höchstens 4 Euro auseinander.
* **§ 291b Abs 2 mit `Unterhaltsexekution` (`freibetrag291b_bruecke`):** Für alle Eingaben ist der abgerundete Freibetrag der von `Unterhaltsexekution.freibetrag291b`, der aufgerundete höchstens einen Cent mehr.
* **§ 291b Abs 3 (`verteilung291b_grenzen`):** Für alle Eingaben wird nie mehr als der Unterschiedsbetrag verteilt; der laufende Unterhalt erhält vorweg, was er hergibt.
* **§ 291c Abs 1 (`zulaessig291c_nur`):** Für alle Eingaben ist die Exekution wegen künftiger Leistungen bei anderen Forderungen und ohne ungetilgten fälligen Anspruch ausgeschlossen.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = ‚besteht‘; ‚nur‘ und ‚erst‘ = notwendige Bedingung; ‚auf Antrag‘ = notwendige Bedingung (wie in `Zusammenrechnung292`); Schweigen = ‚nicht geregelt‘.
* Beträge in Cent; der Richtsatz ist Eingabe (wie in `Existenzminimum`). Die Rundungen nach § 291a Abs 4 und 5 sind hier Lesarten (`Rundung291a`, `Tagesteil291a`; Unterschied bis 4 Euro im Monat, `grundbetrag291a_rundung`). § 291b (`freibetragNach291b`, `verteilung291b`) und die Folgemodule rechnen dagegen über `Existenzminimum.freibetrag` mit der dort fest gewählten Rundung (Abschnitt ‚Annahmen (Rundung …)‘ in `Existenzminimum`: je Person, 30. Teil auf Cent, also die Lesarten `jePerson` und `aufCent`); an Cent-Grenzen kann das Ergebnis von dieser Wahl abhängen. Die Art des Anspruchs, Zahlungen, Erlag, Anträge, die Exekutionsart und die neuerliche Bewilligung sind Tatsachen; die sonstige Bescheinigung ist Wertung.
* Unmögliche Eingaben ergeben `none`: mehr führende als Unterhaltsberechtigte (`freibetragNach291b`, `verteilung291b`), ein gedeckter Teil über der Forderung (`zahlung291b`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Freibetrag291a`. Erster Lauf: 140 Mutanten, 128 gültig, 123 getötet, 5 überlebt, 12 ungültig (Fehler in einer Definition). Zwei Überlebende waren echt: die Grenzen in `verteilung291b` (alle Berechtigten führen) und in `zahlung291b` (Forderung ganz gedeckt); seither prüft sie `verteilung291b_beispiele`. Zweiter Lauf: 140 Mutanten, 128 gültig, 125 getötet, 3 überlebt, 12 ungültig. Die drei Überlebenden sind gleichwertig: Aufrunden mit 98 statt 99 in `freibetragNach291b` (der Betrag ist ein Vielfaches von 25, der Rest nach Division durch 100 nie 1), verneinte Forderungsexekution in der Sicht des Wortlauts von `zulaessig291c` (der Wortlaut fragt nicht danach) und vertauschte Argumente von `Wertung.und` in `einstellung291c` (symmetrisch). Alle Definitionen haben einen Killer; ohne brechenden Mutanten sind nur die privaten Hilfssätze `steigerung_getrennt291a` und `mul_div_schranke291a`.

## Nicht modelliert

* Die Tabellen des Bundesministeriums für Justiz (OGH RS0005038), das Insolvenzverfahren und die Unterhaltsbemessung; Impugnations- und Oppositionsklage (§§ 35, 36) und die Aufrechnung (§ 293, Teil B).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 291a, 291b, 291c EO, OGH RS0107763, RS0118767, RS0066467, RS0106181, RS0131660 | `freibetrag291a_bruecke`, `freibetrag291a_grenzen`, `grundbetrag291a_rundung`, `freibetrag291b_bruecke`, `verteilung291b_grenzen`, `zulaessig291c_nur`

namespace AustrianLawLean.EO.Freibetrag291a

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Existenzminimum (Zeitraum berechnungsgrundlage freibetrag personen abrunden)
open AustrianLawLean.EO.Unterhaltsexekution (freibetrag291b unterschiedsbetrag Verteilung verteile)
open AustrianLawLean.EO.Forderungen289 (Exekution290a Cent290c)
open AustrianLawLean.EO.Bewilligungsverfahren54b (Form55 form55)

/-! ## Unpfändbarer Freibetrag (§ 291a) -/

/-- Wie ‚Die Grundbeträge sind auf volle Euro abzurunden‘ (§ 291a Abs 5) beim Unterhaltsgrundbetrag für mehrere Personen zu lesen ist (Wortlautfrage, keine Voreinstellung). -/
inductive Rundung291a where
  /-- Je Person auf volle Euro abgerundet (wie `Existenzminimum.unterhaltsgrundbetrag`). -/
  | jePerson
  /-- Der Unterhaltsgrundbetrag für alle Personen zusammen auf volle Euro abgerundet. -/
  | gesamt
  deriving DecidableEq, Repr

/-- Wie ‚der 30. Teil des Ausgleichszulagenrichtsatzes‘ und ‚das Siebenfache des täglichen Betrags‘ (§ 291a Abs 4) zu lesen sind (Wortlautfrage, keine Voreinstellung). -/
inductive Tagesteil291a where
  /-- Der 30. Teil wird zuerst auf Cent abgerundet, die Woche ist das Siebenfache davon (wie `Existenzminimum.Zeitraum.basis`). -/
  | aufCent
  /-- Mit dem genauen 30. Teil gerechnet; abgerundet wird erst der Grundbetrag (Abs 5). -/
  | genau
  deriving DecidableEq, Repr

/-- **§ 291a Abs 4:** Der Richtsatz des Auszahlungszeitraums (Cent) als Bruch (Zähler, Nenner): bei monatlicher Leistung der Richtsatz, bei täglicher der 30. Teil, bei wöchentlicher das Siebenfache des täglichen Betrags, je Lesart `Tagesteil291a`.
    * @key p291a/abs4 -/
def basis291a (lt : Tagesteil291a) (z : Zeitraum) (r : Nat) : Nat × Nat :=
  match lt, z with
  | .aufCent, _ => (z.basis r, 1)
  | .genau, .monat => (r, 1)
  | .genau, .woche => (7 * r, 30)
  | .genau, .tag => (r, 30)

/-- **§ 291a Abs 1, Abs 2 Z 1 und Abs 5:** Der allgemeine Grundbetrag (Cent): der Richtsatz des Zeitraums, um ein Sechstel erhöht, wenn der Verpflichtete keine Leistungen nach § 290b erhält (Tatsache, umgekehrt eingegeben: ob er sie erhält); auf volle Euro abgerundet.
    * @key p291a/abs1
    * @key p291a/abs2/satz1
    * @key p291a/abs2/z1
    * @key p291a/abs5 -/
def allgemein291a (lt : Tagesteil291a) (z : Zeitraum) (r : Nat) (sonderzahlungen : Bool) : Nat :=
  let b := basis291a lt z r
  abrunden 100 (if sonderzahlungen then b.1 / b.2 else 7 * b.1 / (6 * b.2))

/-- **§ 291a Abs 2 Z 2 und Abs 5:** Der Unterhaltsgrundbetrag (Cent): 20 Prozent des Richtsatzes des Zeitraums für jede Person, der der Verpflichtete gesetzlichen Unterhalt gewährt, höchstens für fünf; auf volle Euro abgerundet je Lesart `Rundung291a`.
    * @key p291a/abs2/z2
    * @key p291a/abs5 -/
def unterhalt291a (lr : Rundung291a) (lt : Tagesteil291a) (z : Zeitraum) (r n : Nat) : Nat :=
  let b := basis291a lt z r
  match lr with
  | .jePerson => personen n * abrunden 100 (b.1 / (5 * b.2))
  | .gesamt => abrunden 100 (personen n * b.1 / (5 * b.2))

/-- **§ 291a Abs 1 und 2:** Der Betrag aus Abs 1 und 2 (Cent): allgemeiner Grundbetrag und Unterhaltsgrundbetrag.
    * @key p291a/abs2/satz1 -/
def grundbetrag291a (lr : Rundung291a) (lt : Tagesteil291a) (z : Zeitraum) (r : Nat) (sonderzahlungen : Bool) (n : Nat) :
    Nat :=
  allgemein291a lt z r sonderzahlungen + unterhalt291a lr lt z r n

/-- **§ 291a Abs 3 Schlussteil und Abs 5:** Die Höchstberechnungsgrundlage (Cent): das Vierfache des Richtsatzes des Zeitraums, nach § 291 Abs 2 abgerundet (Monat 20 Euro, Woche 5 Euro, Tag 1 Euro).
    * @key p291a/abs3/s1
    * @key p291a/abs5 -/
def hoechst291a (lt : Tagesteil291a) (z : Zeitraum) (r : Nat) : Nat :=
  let b := basis291a lt z r
  abrunden z.schritt (4 * b.1 / b.2)

/-- **§ 291a Abs 1 bis 5:** Der unpfändbare Freibetrag (Cent) bei der Berechnungsgrundlage (Cent): bis zum Betrag aus Abs 1 und 2 alles (Abs 1: ‚zur Gänze‘); übersteigt die Berechnungsgrundlage ihn, daneben 30 Prozent des Mehrbetrags (Abs 3 Z 1) und 10 Prozent für jede unterhaltsberechtigte Person, höchstens für fünf (Z 2), je auf Cent abgerundet; der Teil über der Höchstberechnungsgrundlage ist ‚jedenfalls zur Gänze pfändbar‘ (Schlussteil).
    * @key p291a/abs1
    * @key p291a/abs3/satz1
    * @key p291a/abs3/z1
    * @key p291a/abs3/z2
    * @key p291a/abs3/s1 -/
def freibetragNach291a (lr : Rundung291a) (lt : Tagesteil291a) (z : Zeitraum) (r : Nat) (sonderzahlungen : Bool)
    (n bg : Nat) : Nat :=
  let g := grundbetrag291a lr lt z r sonderzahlungen n
  let e := min bg (hoechst291a lt z r)
  if e ≤ g then e else g + (e - g) * 30 / 100 + (e - g) * (10 * personen n) / 100

/-! ## Exekution wegen Unterhalt (§ 291b) -/

/-- Wegen welches Anspruchs Exekution geführt wird (§ 291b Abs 1). -/
inductive Anspruch291b where
  /-- Z 1: ein gesetzlicher Unterhaltsanspruch. -/
  | unterhalt
  /-- Z 2: ein gesetzlicher Unterhaltsanspruch, der auf Dritte übergegangen ist. -/
  | uebergegangen
  /-- Z 3: Ersatz von Aufwendungen, die der Verpflichtete auf Grund einer gesetzlichen Unterhaltspflicht selbst hätte machen müssen (§ 1042 ABGB). -/
  | ersatz1042
  /-- Z 4: Prozess- und Exekutionskosten samt Zinsen; ob sie durch die Durchsetzung eines Anspruchs nach Z 1 bis 3 entstanden sind (Tatsache). -/
  | kosten (ausZ1bis3 : Bool)
  /-- Ersatz des entgangenen Unterhalts eines Hinterbliebenen (Schadenersatz; OGH RS0131660). -/
  | entgangenerUnterhalt
  /-- Eine sonstige Forderung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 291b Abs 1:** Gilt Abs 2? Bei Z 1 bis 4 ja; der Ersatz des entgangenen Unterhalts ist kein gesetzlicher Unterhaltsanspruch (OGH RS0131660); bei sonstigen Forderungen nicht.
    * @key p291b/abs1/satz1
    * @key p291b/abs1/z1
    * @key p291b/abs1/z2
    * @key p291b/abs1/z3
    * @key p291b/abs1/z4
    * @key p291b/abs1/s1 -/
def gilt291b : Anspruch291b → Bool
  | .unterhalt | .uebergegangen | .ersatz1042 => true
  | .kosten b => b
  | .entgangenerUnterhalt | .sonstige => false

/-- **§ 291b Abs 1 mit § 290a Abs 1 Satz 1:** Nach welchem Maß gepfändet wird (`Forderungen289.Exekution290a`): bei einem Anspruch nach Abs 1 nach § 291b mit der Zahl der Unterhaltsberechtigten, die selbst Exekution führen; sonst nach § 291a.
    * @key p291b/abs1/s1 -/
def exekution291b (a : Anspruch291b) (fuehrende : Nat) : Exekution290a :=
  if gilt291b a then .unterhalt fuehrende else .gewoehnlich

/-- **§ 291b Abs 2:** Der Freibetrag (Cent) bei einer Exekution nach Abs 1: 75 Prozent des Freibetrags nach § 291a (über `Existenzminimum.freibetrag`), ohne Unterhaltsgrund- und Unterhaltssteigerungsbetrag für die Personen, die selbst Exekution führen; ein halber Cent je Lesart `Forderungen289.Cent290c` ab- oder aufgerundet. Mehr führende als Berechtigte: `none`. Die Grundbeträge rundet `Existenzminimum.freibetrag` fest (Lesarten `jePerson` und `aufCent`; den Unterschied zeigt `grundbetrag291a_rundung`).
    * @key p291b/abs2 -/
def freibetragNach291b (lc : Cent290c) (z : Zeitraum) (r : Nat) (s : Bool) (n k bg : Nat) : Option Nat :=
  if k ≤ n then
    let x := freibetrag z r s (n - k) bg * 75
    some (match lc with
      | .abwaerts => x / 100
      | .aufwaerts => (x + 99) / 100)
  else none

/-- **§ 291b Abs 3:** Die Verteilung des Unterschiedsbetrags (Cent; `Unterhaltsexekution.unterschiedsbetrag`): vorweg die laufenden gesetzlichen Unterhaltsansprüche (Summe in Cent) unabhängig vom Pfandrang, aus dem Rest die übrigen Forderungen nach Abs 1 (Summe in Cent), über `Unterhaltsexekution.verteile`; die verhältnismäßige Aufteilung unter den laufenden Ansprüchen über `Unterhaltsexekution.anteilLaufend`. Mehr führende als Berechtigte: `none`.
    * @key p291b/abs3/satz1
    * @key p291b/abs3/satz2 -/
def verteilung291b (z : Zeitraum) (r : Nat) (s : Bool) (n k bg laufend uebrige : Nat) : Option Verteilung :=
  if k ≤ n then some (verteile (unterschiedsbetrag z r s n k bg) laufend uebrige) else none

/-- **§ 291b Abs 4:** Darf ein Gläubiger einer Forderung nach Abs 1 (Cent) einen Betrag (Cent) aus dem nach § 291a pfändbaren Betrag erhalten? ‚nur …, soweit‘ seine Forderung nicht aus dem Unterschiedsbetrag gedeckt wird (gedeckter Teil in Cent): darüber `ausgeschlossen`, bis dahin ‚nicht geregelt‘ (der Rang entscheidet). Ein gedeckter Teil über der Forderung ist unmöglich: `none`.
    * @key p291b/abs4 -/
def zahlung291b (forderung gedeckt betrag : Nat) : Option Ausgang :=
  if gedeckt ≤ forderung then some (notwendigeBedingung (Wertung.ofBool (betrag ≤ forderung - gedeckt))) else none

/-! ## Exekution wegen künftig fällig werdender Leistungen (§ 291c) -/

/-- Auf welche wiederkehrenden Leistungen die Forderung gerichtet ist (§ 291c Abs 1). -/
inductive Forderung291c where
  /-- Z 1: eine Forderung nach § 291b Abs 1. -/
  | z1
  /-- Z 2: Leistungen aus Anlass einer Verletzung am Körper oder an der Gesundheit oder wegen Tötung. -/
  | z2
  /-- Eine andere Forderung. -/
  | andere
  deriving DecidableEq, Repr

/-- Zu welchem Zeitpunkt ein fälliger Anspruch noch ungetilgt sein muss (Rechtssätze, die einander widersprechen; keine Voreinstellung). -/
inductive Zeitpunkt291c where
  /-- Bei der Beschlussfassung über den Exekutionsantrag (OGH RS0118767). -/
  | beschlussfassung
  /-- Bei der Überreichung des Exekutionsantrags (OGH RS0066467, zu § 6 Abs 3 LPfG). -/
  | antrag
  deriving DecidableEq, Repr

/-- **§ 291c Abs 1 (je Sicht):** Ist die Exekution wegen künftig fällig werdender wiederkehrender Leistungen zulässig? ‚nur‘ bei Forderungen nach Z 1 oder Z 2 und wenn ‚zugleich‘ für bereits fällige Ansprüche dieser Art bewilligt wird: Dafür muss ein fälliger Anspruch zum Zeitpunkt der Lesart ungetilgt sein (Tatsachen). Notwendige Bedingung: fehlt etwas, `ausgeschlossen`, sonst ‚nicht geregelt‘. Nach der Rechtsprechung gilt die Ausnahme nur für die Forderungsexekution (OGH RS0107763): bei einer anderen Exekutionsart `ausgeschlossen`.
    * @key p291c/abs1/satz1
    * @key p291c/abs1/z1
    * @key p291c/abs1/z2
    * @key p291c/abs1/s1 -/
def zulaessigNach291c (s : Sicht5b) (lz : Zeitpunkt291c) (f : Forderung291c) (ungetilgtBeiAntrag ungetilgtBeiBeschluss
    forderungsexekution : Bool) : Ausgang :=
  let art := f != .andere
  let faellig := match lz with
    | .beschlussfassung => ungetilgtBeiBeschluss
    | .antrag => ungetilgtBeiAntrag
  let exekutionsart := match s with
    | .wortlaut => true
    | .rechtsprechung => forderungsexekution
  notwendigeBedingung (Wertung.ofBool (art && faellig && exekutionsart))

/-- **§ 291c Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p291c/abs1/satz1
    * @key p291c/abs1/s1 -/
def zulaessig291c (lz : Zeitpunkt291c) (f : Forderung291c) (ungetilgtBeiAntrag ungetilgtBeiBeschluss
    forderungsexekution : Bool) : Ausgang :=
  beide5b (zulaessigNach291c .wortlaut lz f ungetilgtBeiAntrag ungetilgtBeiBeschluss forderungsexekution)
    (zulaessigNach291c .rechtsprechung lz f ungetilgtBeiAntrag ungetilgtBeiBeschluss forderungsexekution)

/-- **§ 291c Abs 2 Z 2 Satz 2, lit a und b:** Hat der Verpflichtete bescheinigt, dass er künftig zahlen wird? Hat er die Forderungen für die kommenden zwei Monate schon gezahlt oder gerichtlich erlegt (Zahl der Monate je Art), ist es ‚anzunehmen‘ (`ja`, OGH RS0106181: zwingend); ob ein gezahlter und ein erlegter Monat zusammen genügen, sagt der Wortlaut (‚entweder … oder‘) nicht: `offen`, außer die sonstige Bescheinigung (Wertung) trägt schon; sonst die sonstige Bescheinigung.
    * @key p291c/abs2/z2/satz1
    * @key p291c/abs2/z2/satz2
    * @key p291c/abs2/z2/lita
    * @key p291c/abs2/z2/litb/satz1 -/
def bescheinigt291c (gezahlteMonate erlegteMonate : Nat) (sonst : Wertung) : Wertung :=
  if 2 ≤ gezahlteMonate || 2 ≤ erlegteMonate then .ja
  else if 2 ≤ gezahlteMonate + erlegteMonate then Wertung.oder .offen sonst
  else sonst

/-- **§ 291c Abs 2 Satz 1, Z 1 und Z 2:** Ist die Exekution nach Abs 1 einzustellen? Auf Antrag des Verpflichteten (ohne ihn `ausgeschlossen`, wie ‚auf Antrag‘ in §§ 292 ff), wenn er alle fälligen Forderungen gezahlt hat (Tatsache; Teilzahlungen genügen nicht, OGH RS0113987) und bescheinigt, künftig zu zahlen (`bescheinigt291c`).
    * @key p291c/abs2/satz1
    * @key p291c/abs2/z1
    * @key p291c/abs2/z2/satz1 -/
def einstellung291c (antragVerpflichteter alleFaelligenGezahlt : Bool) (gezahlteMonate erlegteMonate : Nat)
    (sonst : Wertung) : Ausgang :=
  if antragVerpflichteter then
    folgeWenn (Wertung.und (Wertung.ofBool alleFaelligenGezahlt) (bescheinigt291c gezahlteMonate erlegteMonate sonst))
  else .ausgeschlossen

/-- **§ 291c Abs 2 Z 2 lit b Satz 2 mit § 55 Abs 1:** Vor der Entscheidung über einen Antrag des Verpflichteten (Tatsache) ist der betreibende Gläubiger einzuvernehmen (erstes Glied); die Form der vom Gesetz angeordneten Einvernehmung genügt nach `Bewilligungsverfahren54b.form55` (zweites Glied). Ohne Antrag sagt die Stelle nichts.
    * @key p291c/abs2/z2/litb/satz2 -/
def einvernahme291c (antragVerpflichteter : Bool) (f : Form55) : Ausgang × Ausgang :=
  if antragVerpflichteter then (.besteht, form55 true f) else (.nichtGeregelt, .nichtGeregelt)

/-- **§ 291c Abs 3:** Hat das Gericht bei einer neuerlichen Bewilligung (Tatsache: nach einer Einstellung der Exekution nach Abs 1, auch nach einer Impugnationsklage, OGH RS0120996) auszusprechen, dass das Pfandrecht den ursprünglichen Rang (dessen Datum anzugeben ist) erhält? Auf Antrag des betreibenden Gläubigers (ohne ihn `ausgeschlossen`).
    * @key p291c/abs3 -/
def rang291c (antragGlaeubiger neuerlich : Bool) : Ausgang :=
  if antragGlaeubiger then (if neuerlich then .besteht else .nichtGeregelt) else .ausgeschlossen

/-! ## Sätze -/

/-- Hilfssatz: In den Lesarten `jePerson` und `aufCent` ist der Betrag aus Abs 1 und 2 der von `Existenzminimum.grundbetrag`. -/
private theorem grundbetrag291a_eq (z : Zeitraum) (r : Nat) (s : Bool) (n : Nat) :
    grundbetrag291a .jePerson .aufCent z r s n = Existenzminimum.grundbetrag (z.basis r) s n := by
  simp only [grundbetrag291a, allgemein291a, unterhalt291a, basis291a, Existenzminimum.grundbetrag,
    Existenzminimum.allgemeinerGrundbetrag, Existenzminimum.unterhaltsgrundbetrag, Nat.div_one, Nat.mul_one]
  cases s
  · simp only [Bool.false_eq_true, ↓reduceIte]
    have : 7 * z.basis r / 6 = z.basis r + z.basis r / 6 := by omega
    rw [this]
  · rfl

/-- Hilfssatz: getrennt auf Cent abgerundete Steigerungsbeträge eines ganzen Eurobetrags sind der gemeinsame. -/
private theorem steigerung_getrennt291a (y p : Nat) :
    100 * y * 30 / 100 + 100 * y * (10 * p) / 100 = 100 * y * (30 + 10 * p) / 100 := by
  rw [Nat.mul_assoc, Nat.mul_assoc, Nat.mul_assoc, Nat.mul_div_cancel_left _ (by decide : 0 < 100),
    Nat.mul_div_cancel_left _ (by decide : 0 < 100), Nat.mul_div_cancel_left _ (by decide : 0 < 100), Nat.mul_add]

/-- **§ 291a mit `Existenzminimum` (für alle Eingaben):** In den Lesarten `jePerson` und `aufCent` rechnet `freibetragNach291a` auf jeder Berechnungsgrundlage nach § 291 genau wie `Existenzminimum.freibetrag`; das getrennte Abrunden der beiden Steigerungsbeträge ändert nichts, weil der Mehrbetrag ein ganzer Eurobetrag ist. -/
theorem freibetrag291a_bruecke (z : Zeitraum) (r : Nat) (s : Bool) (n gesamt abzuege : Nat) :
    freibetragNach291a .jePerson .aufCent z r s n (berechnungsgrundlage z gesamt abzuege) =
      freibetrag z r s n (berechnungsgrundlage z gesamt abzuege) := by
  have hH : hoechst291a .aufCent z r = Existenzminimum.hoechstgrundlage z.schritt (z.basis r) := by
    simp only [hoechst291a, basis291a, Nat.div_one, Existenzminimum.hoechstgrundlage]
  have hs : 100 ∣ z.schritt := by cases z <;> decide
  have d1 := Existenzminimum.grundbetrag_ganze_euro (z.basis r) s n
  have d2 : 100 ∣ min (berechnungsgrundlage z gesamt abzuege) (Existenzminimum.hoechstgrundlage z.schritt (z.basis r)) :=
    Existenzminimum.min_ganze_euro (Existenzminimum.berechnungsgrundlage_ganze_euro z gesamt abzuege)
      (Existenzminimum.abrunden_ganze_euro hs _)
  simp only [freibetragNach291a, freibetrag, Existenzminimum.freibetragAus, grundbetrag291a_eq, hH,
    Existenzminimum.steigerungssatz]
  generalize Existenzminimum.grundbetrag (z.basis r) s n = g at *
  generalize min (berechnungsgrundlage z gesamt abzuege) (Existenzminimum.hoechstgrundlage z.schritt (z.basis r)) = e at *
  split
  · rfl
  · obtain ⟨y, hy⟩ := Nat.dvd_sub d2 d1
    rw [hy, Nat.add_assoc, steigerung_getrennt291a]

/-- **§ 291a Abs 1 und Abs 3 Schlussteil (für alle Eingaben und Lesarten):** Der Freibetrag übersteigt nie die Berechnungsgrundlage und nie die Höchstberechnungsgrundlage (der Teil darüber ist zur Gänze pfändbar); bis zum Betrag aus Abs 1 und 2 verbleibt die Berechnungsgrundlage (bis zur Höchstberechnungsgrundlage) zur Gänze. -/
theorem freibetrag291a_grenzen (lr : Rundung291a) (lt : Tagesteil291a) (z : Zeitraum) (r : Nat) (s : Bool) (n bg : Nat) :
    freibetragNach291a lr lt z r s n bg ≤ min bg (hoechst291a lt z r) ∧
    (min bg (hoechst291a lt z r) ≤ grundbetrag291a lr lt z r s n →
      freibetragNach291a lr lt z r s n bg = min bg (hoechst291a lt z r)) := by
  simp only [freibetragNach291a]
  generalize grundbetrag291a lr lt z r s n = g
  generalize min bg (hoechst291a lt z r) = e
  have hp : personen n ≤ 5 := Nat.min_le_right n 5
  have hk : (e - g) * (10 * personen n) / 100 ≤ (e - g) * 50 / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
  refine ⟨?_, fun h => by simp [h]⟩
  split <;> omega

/-- Hilfssatz: Das Vielfache eines abgerundeten Quotienten liegt höchstens um weniger als das Vielfache unter dem abgerundeten Quotienten des Vielfachen. -/
private theorem mul_div_schranke291a (p x d : Nat) (hp : 0 < p) :
    p * (x / d) ≤ p * x / d ∧ p * x / d ≤ p * (x / d) + (p - 1) := by
  refine ⟨Nat.mul_div_le_mul_div_assoc p x d, ?_⟩
  rcases Nat.eq_zero_or_pos d with hd | hd
  · subst hd; simp
  · have e1 : p * x = d * (p * (x / d)) + p * (x % d) := by
      conv => lhs; rw [← Nat.div_add_mod x d]
      rw [Nat.mul_add, Nat.mul_left_comm]
    rw [e1, Nat.mul_add_div hd]
    have h3 : p * (x % d) < p * d := Nat.mul_lt_mul_of_pos_left (Nat.mod_lt x hd) hp
    have : p * (x % d) / d < p := (Nat.div_lt_iff_lt_mul hd).2 h3
    omega

/-- **§ 291a Abs 5 (Lesart der Rundung, für alle Eingaben):** Gesamt abgerundet ist der Unterhaltsgrundbetrag nie kleiner als je Person abgerundet und höchstens um 4 Euro größer (weniger als ein Euro je Person, höchstens fünf Personen). -/
theorem grundbetrag291a_rundung (lt : Tagesteil291a) (z : Zeitraum) (r : Nat) (s : Bool) (n : Nat) :
    grundbetrag291a .jePerson lt z r s n ≤ grundbetrag291a .gesamt lt z r s n ∧
    grundbetrag291a .gesamt lt z r s n ≤ grundbetrag291a .jePerson lt z r s n + 400 := by
  have hp : personen n ≤ 5 := Nat.min_le_right n 5
  simp only [grundbetrag291a, unterhalt291a, abrunden]
  generalize (basis291a lt z r).1 = x
  generalize 5 * (basis291a lt z r).2 = d
  generalize personen n = p at *
  generalize allgemein291a lt z r s = a
  rcases Nat.eq_zero_or_pos p with h0 | h0
  · subst h0; simp
  · have h := mul_div_schranke291a p x d h0
    generalize x / d = q at *
    generalize p * x / d = t at *
    rcases (by omega : p = 1 ∨ p = 2 ∨ p = 3 ∨ p = 4 ∨ p = 5) with h | h | h | h | h <;> subst h <;> omega

/-- **§ 291a (Beispiele, Richtsatz 2026, mit Sonderzahlungen):** Monat, zwei Unterhaltsberechtigte: Betrag aus Abs 1 und 2 je Person 1 830 Euro, gesamt 1 831 Euro; Freibetrag bei 2 400 Euro 2 115 Euro wie in `Existenzminimum`, gesamt 2 115,50 Euro. Ohne Unterhaltspflichten ist ein Bezug von 1 300 Euro zur Gänze unpfändbar; Höchstberechnungsgrundlage 5 220 Euro. Woche, ohne Sonderzahlungen, Richtsatz 1 300,41 Euro: allgemeiner Grundbetrag mit dem Cent-Tagesteil 353 Euro, mit dem genauen 354 Euro. -/
theorem freibetrag291a_beispiele :
    grundbetrag291a .jePerson .aufCent .monat Existenzminimum.richtsatz2026 true 2 = 183000 ∧
    grundbetrag291a .gesamt .aufCent .monat Existenzminimum.richtsatz2026 true 2 = 183100 ∧
    freibetragNach291a .jePerson .aufCent .monat Existenzminimum.richtsatz2026 true 2 240000 = 211500 ∧
    freibetragNach291a .gesamt .aufCent .monat Existenzminimum.richtsatz2026 true 2 240000 = 211550 ∧
    freibetragNach291a .jePerson .genau .monat Existenzminimum.richtsatz2026 true 0 130000 = 130000 ∧
    hoechst291a .aufCent .monat Existenzminimum.richtsatz2026 = 522000 ∧
    allgemein291a .aufCent .woche 130041 false = 35300 ∧
    allgemein291a .genau .woche 130041 false = 35400 ∧
    allgemein291a .genau .tag Existenzminimum.richtsatz2026 true = 4300 := by
  decide

/-- **§ 291b Abs 1 (Beispiele):** Unterhalt, übergegangener Unterhalt, Ersatz nach § 1042 ABGB und Kosten ihrer Durchsetzung: nach § 291b (bei einem führenden Berechtigten `Exekution290a.unterhalt 1`); andere Kosten, der Ersatz des entgangenen Unterhalts und sonstige Forderungen: nach § 291a. -/
theorem exekution291b_beispiele :
    exekution291b .unterhalt 1 = .unterhalt 1 ∧ exekution291b .uebergegangen 0 = .unterhalt 0 ∧
    exekution291b .ersatz1042 0 = .unterhalt 0 ∧ exekution291b (.kosten true) 1 = .unterhalt 1 ∧
    exekution291b (.kosten false) 1 = .gewoehnlich ∧ exekution291b .entgangenerUnterhalt 1 = .gewoehnlich ∧
    exekution291b .sonstige 1 = .gewoehnlich := by
  decide

/-- **§ 291b Abs 2 mit `Unterhaltsexekution` (für alle Eingaben):** Abgerundet ist der Freibetrag der von `Unterhaltsexekution.freibetrag291b`; aufgerundet höchstens einen Cent mehr; `none` genau bei mehr führenden als Berechtigten. -/
theorem freibetrag291b_bruecke (z : Zeitraum) (r : Nat) (s : Bool) (n k bg : Nat) (h : k ≤ n) :
    freibetragNach291b .abwaerts z r s n k bg = some (freibetrag291b z r s n k bg) ∧
    ∃ x, freibetragNach291b .aufwaerts z r s n k bg = some x ∧
      freibetrag291b z r s n k bg ≤ x ∧ x ≤ freibetrag291b z r s n k bg + 1 := by
  simp only [freibetragNach291b, h, ↓reduceIte, freibetrag291b]
  exact ⟨trivial, _, rfl, by omega, by omega⟩

/-- **§ 291b Abs 2 (Beispiele, Richtsatz 2026, mit Sonderzahlungen):** Monat, 2 400 Euro, zwei Berechtigte, einer führt: 75 Prozent von 1 901,40 Euro sind 1 426,05 Euro, in beiden Rundungen. Tag, 50 Euro, ein Berechtigter, der führt: Freibetrag 45,10 Euro, 75 Prozent sind 33,825 Euro, abgerundet 33,82 Euro, aufgerundet 33,83 Euro. Mehr führende als Berechtigte: `none`. -/
theorem freibetrag291b_beispiele :
    freibetragNach291b .abwaerts .monat Existenzminimum.richtsatz2026 true 2 1 240000 = some 142605 ∧
    freibetragNach291b .aufwaerts .monat Existenzminimum.richtsatz2026 true 2 1 240000 = some 142605 ∧
    freibetrag .tag Existenzminimum.richtsatz2026 true 0 5000 = 4510 ∧
    freibetragNach291b .abwaerts .tag Existenzminimum.richtsatz2026 true 1 1 5000 = some 3382 ∧
    freibetragNach291b .aufwaerts .tag Existenzminimum.richtsatz2026 true 1 1 5000 = some 3383 ∧
    freibetragNach291b .abwaerts .monat Existenzminimum.richtsatz2026 true 1 2 240000 = none := by
  decide

/-- **§ 291b Abs 3 (für alle Eingaben):** Es wird nie mehr verteilt als der Unterschiedsbetrag; die laufenden Unterhaltsansprüche erhalten vorweg, was er bis zu ihrer Summe hergibt. -/
theorem verteilung291b_grenzen (z : Zeitraum) (r : Nat) (s : Bool) (n k bg laufend uebrige : Nat) (v : Verteilung)
    (h : verteilung291b z r s n k bg laufend uebrige = some v) :
    v.laufend + v.uebrige ≤ unterschiedsbetrag z r s n k bg ∧
    v.laufend = min (unterschiedsbetrag z r s n k bg) laufend := by
  unfold verteilung291b at h
  split at h
  · simp only [Option.some.injEq] at h
    subst h
    exact ⟨(Unterhaltsexekution.verteilung_summe_hoechstens_unterschied _ _ _).1, rfl⟩
  · simp at h

/-- **§ 291b Abs 3 und 4 (Beispiele, Richtsatz 2026, Monat, 2 400 Euro, mit Sonderzahlungen, zwei Berechtigte, einer führt):** Unterschiedsbetrag 689,55 Euro (pfändbar 973,95 statt 285 Euro); laufender Unterhalt 500 Euro vorweg, Rückstände 300 Euro erhalten 189,55 Euro. Ein Gläubiger mit 300 Euro, davon 189,55 Euro gedeckt: aus dem pfändbaren Betrag höchstens 110,45 Euro; ganz gedeckt: nichts. Ein Berechtigter, der selbst führt: Unterschiedsbetrag 674,70 Euro, die Rückstände erhalten 174,70 Euro. -/
theorem verteilung291b_beispiele :
    unterschiedsbetrag .monat Existenzminimum.richtsatz2026 true 2 1 240000 = 68895 ∧
    verteilung291b .monat Existenzminimum.richtsatz2026 true 2 1 240000 50000 30000 = some ⟨50000, 18895⟩ ∧
    verteilung291b .monat Existenzminimum.richtsatz2026 true 1 2 240000 50000 30000 = none ∧
    zahlung291b 30000 18895 11105 = some .nichtGeregelt ∧
    zahlung291b 30000 18895 11106 = some .ausgeschlossen ∧
    zahlung291b 30000 30001 0 = none ∧
    verteilung291b .monat Existenzminimum.richtsatz2026 true 1 1 240000 50000 30000 = some ⟨50000, 17470⟩ ∧
    zahlung291b 30000 30000 0 = some .nichtGeregelt ∧ zahlung291b 30000 30000 1 = some .ausgeschlossen := by
  decide +kernel

/-- **§ 291c Abs 1 (für alle Eingaben):** Wegen einer anderen Forderung ist die Exekution wegen künftiger Leistungen stets ausgeschlossen; ebenso ohne einen fälligen ungetilgten Anspruch zum Zeitpunkt der Lesart. -/
theorem zulaessig291c_nur (lz : Zeitpunkt291c) (f : Forderung291c) (a b fe : Bool) :
    zulaessig291c lz .andere a b fe = .ausgeschlossen ∧
    zulaessig291c .beschlussfassung f a false fe = .ausgeschlossen ∧
    zulaessig291c .antrag f false b fe = .ausgeschlossen := by
  cases lz <;> cases f <;> cases a <;> cases b <;> cases fe <;> decide

/-- **§ 291c Abs 1 (Beispiele):** Unterhalt mit Rückstand bei der Beschlussfassung, Forderungsexekution: nicht ausgeschlossen. Rückstand nur bei der Antragstellung, nach Antrag getilgt: bei der Beschlussfassung ausgeschlossen (OGH RS0118767), nach der Überreichung nicht (OGH RS0066467). Zwangsverwaltung: nach dem Wortlaut nicht ausgeschlossen, nach der Rechtsprechung ausgeschlossen (OGH RS0107763), zusammen offen. -/
theorem zulaessig291c_beispiele :
    zulaessig291c .beschlussfassung .z1 true true true = .nichtGeregelt ∧
    zulaessig291c .beschlussfassung .z2 true true true = .nichtGeregelt ∧
    zulaessig291c .beschlussfassung .z1 true false true = .ausgeschlossen ∧
    zulaessig291c .antrag .z1 true false true = .nichtGeregelt ∧
    zulaessig291c .beschlussfassung .z1 true true false = .offen ∧
    zulaessigNach291c .wortlaut .beschlussfassung .z1 true true false = .nichtGeregelt ∧
    zulaessigNach291c .rechtsprechung .beschlussfassung .z1 true true false = .ausgeschlossen := by
  decide

/-- **§ 291c Abs 2 und 3 (Beispiele):** Alles Fällige gezahlt und die kommenden zwei Monate gezahlt: auf Antrag einzustellen (OGH RS0106181); zwei Monate erlegt: ebenso; ein Monat gezahlt und einer erlegt: offen; nur ein Monat: die sonstige Bescheinigung entscheidet; Rückstand offen (Teilzahlung): nichts; ohne Antrag ausgeschlossen. Einvernahme des Gläubigers bei Antrag, schriftlich genügt. Rang auf Antrag des Gläubigers bei neuerlicher Bewilligung. -/
theorem einstellung291c_beispiele :
    einstellung291c true true 2 0 .nein = .besteht ∧ einstellung291c true true 0 2 .nein = .besteht ∧
    einstellung291c true true 1 1 .nein = .offen ∧ einstellung291c true true 1 1 .ja = .besteht ∧
    einstellung291c true true 1 0 .nein = .nichtGeregelt ∧ einstellung291c true true 1 0 .ja = .besteht ∧
    einstellung291c true false 2 0 .ja = .nichtGeregelt ∧ einstellung291c false true 2 0 .ja = .ausgeschlossen ∧
    einvernahme291c true .schriftlich = (.besteht, .besteht) ∧
    einvernahme291c false .schriftlich = (.nichtGeregelt, .nichtGeregelt) ∧
    rang291c true true = .besteht ∧ rang291c true false = .nichtGeregelt ∧ rang291c false true = .ausgeschlossen := by
  decide

end AustrianLawLean.EO.Freibetrag291a
