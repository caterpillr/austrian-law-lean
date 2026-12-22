import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MRG.Mietzins

/-!
# Antrag, Hauptmietzinsabrechnung, Verwaltung, Hausbetreuung, Entgelt und Untermietzins (§§ 19, 20, 22, 23, 25, 26 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): § 19 (`NOR12032509`), § 20 (`NOR40105101`), § 22 (`NOR12037218`), § 23 (`NOR40008323`), § 25 (`NOR12032515`), § 26 (`NOR40008324`).

Zitate:
* **§ 19 MRG:**
  * § 19 Abs 1 Satz 1: „Die Einhebung eines erhöhten Hauptmietzinses ist nur auf Grund einer Entscheidung des Gerichtes (der Gemeinde, § 39) zulässig.“
  * § 19 Abs 1 Satz 2: „Zur Antragstellung sind der Vermieter, die Gemeinde, in deren Sprengel das Haus gelegen ist, im eigenen Wirkungsbereich oder der nach § 6 Abs. 2 bestellte Verwalter berechtigt.“
  * § 19 Abs 1 Satz 3: „Dem Antrag sind beizulegen:“
  * § 19 Abs 1 Z 1: „ein Kostenvoranschlag über die unmittelbar heranstehende Erhaltungsarbeit in dreifacher Ausfertigung;“
  * § 19 Abs 1 Z 2: „die Hauptmietzinsabrechnung über die der Antragstellung unmittelbar vorausgegangenen zehn Kalenderjahre;“
  * § 19 Abs 1 Z 3: „eine Aufstellung, die alle vermieteten, vermietbaren oder vom Vermieter benützten Mietgegenstände des Hauses enthält, wobei im besonderen von jedem Mietgegenstand die topographische Bezeichnung (Türnummer), die Nutzfläche, die Ausstattungskategorie bei Wohnungen, die Höhe des monatlichen Hauptmietzinses, die Höhe des nach § 18 Abs. 1 Z 6 anrechenbaren monatlichen Betrages, der Vor- und Zuname des Mieters (Benützers) anzuführen sind;“
  * § 19 Abs 1 Z 4: „eine Berechnung des Deckungsfehlbetrags und des monatlichen Deckungserfordernisses;“
  * § 19 Abs 1 Z 5: „ein Finanzierungsplan einschließlich allfälliger Kreditzusagen.“
  * § 19 Abs 2 Satz 1: „Selbst wenn der Antrag auf Bewilligung der Einhebung eines erhöhten Hauptmietzinses nicht im Zuge eines Verfahrens zur Durchführung von Erhaltungsarbeiten gestellt worden ist (§ 6 Abs. 3), ist mit der Bewilligung der Einhebung eines erhöhten Hauptmietzinses der Auftrag zur Vornahme der der Entscheidung zugrunde liegenden Erhaltungsarbeit binnen einer angemessenen, ein Jahr nicht übersteigenden Frist (§ 6 Abs. 1) zu erteilen.“
  * § 19 Abs 2 Satz 2: „Stellt sich nach dem Ablauf der festgesetzten Frist heraus, daß die aufgetragenen Arbeiten nicht durchführbar sind, so ist auf Antrag eines Mieters die Bewilligung der Einhebung eines erhöhten Hauptmietzinses zu widerrufen und der Vermieter zu verpflichten, die von den Mietern des Hauses auf Grund der widerrufenen Entscheidung entrichteten erhöhten Hauptmietzinse zuzüglich einer angemessenen Verzinsung binnen 14 Tagen bei Exekution zurückzuerstatten.“
  * § 19 Abs 3: „Hat das Gericht (die Gemeinde, § 39) die Überprüfung der von den Mietern gegen die Hauptmietzinsabrechnung der vorausgegangenen zehn Kalenderjahre erhobenen Einwendungen vorbehalten (§ 18 Abs. 3) oder stellt sich während oder nach der Durchführung der aufgetragenen Erhaltungsarbeit heraus, daß sich die veranschlagten Kosten geändert haben und daß daher die zur Finanzierung des Deckungserfordernisses bewilligte Einhebung eines erhöhten Hauptmietzinses zur Deckung eines erhöhten Aufwands nicht ausreicht oder überhöht ist, so ist auf Antrag des Vermieters, des nach § 6 Abs. 2 bestellten Verwalters oder eines Hauptmieters der zur Tilgung des Deckungserfordernisses notwendige erhöhte Hauptmietzins neu zu berechnen und für die restliche Dauer des Verteilungszeitraums dementsprechend zu erhöhen oder zu senken.“
* **§ 20 MRG:**
  * § 20 Abs 1 Satz 1: „Der Vermieter hat in übersichtlicher Form eine Abrechnung über die Einnahmen und Ausgaben eines jeden Kalenderjahres zu legen.“
  * § 20 Abs 1 Z 1 Satz 1: „Die Abrechnung hat als Einnahmen auszuweisen:“
  * § 20 Abs 1 Z 1 lit a: „die dem Vermieter für die vermieteten Mietgegenstände des Hauses als Hauptmietzins (erhöhter Hauptmietzins) entrichteten Beträge;“
  * § 20 Abs 1 Z 1 lit b Satz 1: „für Objekte des Hauses, die der Vermieter benützt je Quadratmeter der Nutzfläche und Monat:“
  * § 20 Abs 1 Z 1 lit b lit aa: „den jeweiligen Richtwert (§§ 3, 5 und 6 RichtWG), wenn es sich um eine Wohnung der Ausstattungskategorie A oder um eine Geschäftsräumlichkeit handelt; sofern aber bei Geschäftsräumlichkeiten erwiesen wird, daß dieser Betrag den für die Geschäftsräumlichkeit nach § 16 Abs. 1 angemessenen monatliche Hauptmietzins übersteigt, der nach § 16 Abs. 1 angemessene Hauptmietzins,“
  * § 20 Abs 1 Z 1 lit b lit bb: „75 vH des jeweiligen Richtwerts, wenn es sich um eine Wohnung der Ausstattungskategorie B handelt,“
  * § 20 Abs 1 Z 1 lit b lit cc: „50 vH des jeweiligen Richtwerts, wenn es sich um eine Wohnung der Ausstattungskategorie C handelt und“
  * § 20 Abs 1 Z 1 lit b lit dd: „0,66 Euro … valorisiert entsprechend der Regelung des § 16 Abs. 6, wenn es sich um eine Wohnung der Ausstattungskategorie D handelt;“
  * § 20 Abs 1 Z 1 lit c: „für Objekte des Hauses, die ein Wohnungseigentümer benützt oder vermietet, die Kategoriebeträge gemäß § 15a Abs. 3 je Quadratmeter der Nutzfläche und Monat;“
  * § 20 Abs 1 Z 1 lit d: „für die Objekte des Hauses, die der Vermieter trotz ihrer Vermietbarkeit mehr als sechs Monate leerstehen ließ, das Eineinhalbfache des jeweils nach lit. b anzusetzenden Betrages je Quadratmeter der Nutzfläche und Monat; die sechsmonatige Frist erhöht sich um ein Jahr, wenn der Vermieter zur Anhebung des Standards eines Mietgegenstands nützliche Verbesserungen (§§ 4 oder 5 Abs. 1) durchführen ließ;“
  * § 20 Abs 1 Z 1 lit e: „25 vH der vom Vermieter aus der Vermietung oder Überlassung von Dach- oder Fassadenflächen des Hauses zu Werbezwecken erzielten Einnahmen;“
  * § 20 Abs 1 Z 1 lit f: „die Zuschüsse, die dem Vermieter aus Anlaß der Durchführung einer Erhaltungs- oder nützlichen Verbesserungsarbeit gewährt wurden;“
  * § 20 Abs 1 Z 1 lit g: „die im § 27 Abs. 4 genannten Beträge.“
  * § 20 Abs 1 Z 2 Satz 1: „In der Abrechnung dürfen als Ausgaben ausgewiesen werden:“
  * § 20 Abs 1 Z 2 lit a: „die Beträge, die aufgewendet wurden, um die durch Rechnungen und Zahlungsbelege (Quittungen) belegten Kosten der zur ordnungsgemäßen Erhaltung (§ 3) oder nützlichen Verbesserung (§§ 4, 5) des Hauses durchgeführten Arbeiten zu decken;“
  * § 20 Abs 1 Z 2 lit b: „20 vH von den durch Rechnungen und Zahlungsbelege (Quittungen) belegten Kosten der Arbeiten, die der Vermieter in Kalenderjahren, in denen von den Hauptmietern des Hauses kein gemäß § 18 Abs. 2 oder 3 erhöhter Hauptmietzins eingehoben wird, zur ordnungsgemäßen Erhaltung (§ 3) oder nützlichen Verbesserung (§§ 4, 5) des Hauses aufgewendet hat;“
  * § 20 Abs 1 Z 2 lit c: „die Beträge, die vom Vermieter für die mit dem Eigentum des Hauses verbundene Vermögensteuer samt Zuschlägen entrichtet wurden;“
  * § 20 Abs 1 Z 2 lit d: „die zur Tilgung und Verzinsung eines Förderungsdarlehens des Bundes, eines Landes oder eines öffentlich-rechtlichen Fonds oder eines von diesem geförderten Darlehens (Kredites) erforderlichen Beträge, soweit sich das Darlehen (der Kredit) nicht ausschließlich auf vom Vermieter benützte oder trotz ihrer Vermietbarkeit leerstehende Objekte beziehen;“
  * § 20 Abs 1 Z 2 lit e: „die in § 10 Abs. 6 dritter Satz genannten Beträge;“
  * § 20 Abs 1 Z 2 lit f: „die Beträge, die der Vermieter für die Erstellung eines Energieausweises nach § 2 Z 3 EAVG für das gesamte Gebäude aufgewendet hat;“
  * § 20 Abs 1 Z 2 lit g: „sofern der Vermieter in dem Kalenderjahr keine nach §§ 18 ff. erhöhten Hauptmietzinse vereinnahmt hat, vom Überschuss der Einnahmen (Z 1) über die Ausgaben (lit. a bis f) 35 vH bei Einkommensteuerpflicht oder 25 vH bei Körperschaftsteuerpflicht des Vermieters.“
  * § 20 Abs 2: „Der Unterschiedsbetrag, der sich aus der Gegenüberstellung der so ausgewiesenen Einnahmen und Ausgaben eines Kalenderjahres errechnet, ist die Mietzinsreserve oder der Mietzinsabgang des Kalenderjahres.“
  * § 20 Abs 3 Satz 1: „Der Vermieter ist verpflichtet, spätestens zum 30. Juni eines jeden Kalenderjahres die Abrechnung über das vorausgegangene Kalenderjahr an einer geeigneten Stelle im Haus zur Einsicht durch die Hauptmieter aufzulegen und den Hauptmietern in geeigneter Weise Einsicht in die Belege – bei Belegen auf Datenträgern Einsicht in Ausdrucke der Belege – zu gewähren.“
  * § 20 Abs 3 Satz 2: „Auf Verlangen eines Hauptmieters sind von der Abrechnung und (oder) den Belegen auf seine Kosten Abschriften (Ablichtungen, weitere Ausdrucke) anfertigen zu lassen.“
  * § 20 Abs 4 Satz 1: „Kommt der Vermieter der in den Abs. 1 und 3 ausgesprochenen Verpflichtung zur Abrechnung und Einsichtgewährung nicht nach, so ist er auf Antrag eines Hauptmieters vom Gericht (der Gemeinde, § 39) dazu zu verhalten.“
  * § 20 Abs 4 Satz 2: „Weigert er sich auch bei der mündlichen Verhandlung vor Gericht (der Gemeinde), die Mietzinsabrechnung zu legen oder die Einsicht in die Belege zu gewähren, oder erscheint er zur Verhandlung nicht, so hat das Gericht (die Gemeinde) auf Antrag eines Hauptmieters dem Vermieter unter Androhung einer Ordnungsstrafe bis zu 2 000 Euro aufzutragen, binnen einer angemessenen, 14 Tage nicht übersteigenden Frist die Abrechnung zu legen und (oder) die Einsicht in die Belege zu gewähren.“
  * § 20 Abs 4 Satz 3: „Die Ordnungsstrafe ist zu verhängen, wenn dem Auftrag ungerechtfertigterweise nicht entsprochen wird; sie kann auch wiederholt verhängt werden.“
  * § 20 Abs 5 Satz 1: „Wenn der Vermieter die Kosten für die Erstellung eines Energieausweises unter den Ausgaben nach Abs. 1 Z 2 verrechnet, hat er jedem Hauptmieter auf dessen Verlangen Einsicht in den Energieausweis zu gewähren und ihm gegen Ersatz der Kopierkosten eine Ablichtung desselben zur Verfügung zu stellen.“
  * § 20 Abs 5 Satz 2: „(___________________________ Anm. 1: gemäß BGBl. II Nr. 295/2008 ab 1.9.2008: 0,77 Euro gemäß BGBl. II Nr. 218/2011 ab 1.8.2011: 0,81 Euro gemäß BGBl. II Nr. 62/2014 ab 1.4.2014: 0,86 Euro gemäß BGBl. II Nr. 10/2018 ab 1.2.2018: 0,90 Euro gemäß BGBl. II Nr. 138/2022 ab 1.4.2022: 0,95 Euro gemäß BGBl. II Nr. 209/2022 ab 1.6.2022: 1,00 Euro gemäß BGBl. II Nr. 363/2022 ab 1.11.2022: 1,06 Euro gemäß BGBl. II Nr. 170/2023 ab 1.7.2023: 1,12 Euro)“
* **§ 22 MRG:**
  * § 22: „Zur Deckung der Auslagen für die Verwaltung des Hauses einschließlich der Auslagen für Drucksorten, Buchungsgebühren u. dgl. darf der Vermieter je Kalenderjahr und Quadratmeter der Nutzfläche des Hauses den nach § 15a Abs. 3 Z 1 jeweils geltenden Betrag anrechnen, der auf zwölf gleiche Monatsbeträge zu verteilen ist.“
* **§ 23 MRG:**
  * § 23 Abs 1: „Die Hausbetreuung umfaßt die Reinhaltung und Wartung jener Räume des Hauses, die von allen oder mehreren Hausbewohnern benützt werden können, solcher Flächen und Anlagen der Liegenschaft und der in die Betreuungspflicht des Liegenschaftseigentümers fallenden Gehsteige einschließlich der Schneeräumung sowie die Beaufsichtigung des Hauses und der Liegenschaft.“
  * § 23 Abs 2 Satz 1: „Aufwendungen für die Hausbetreuung sind, soweit diese“
  * § 23 Abs 2 lit a: „durch einen Dienstnehmer des Vermieters erfolgt, das diesem gebührende angemessene Entgelt zuzüglich des Dienstgeberanteils des Sozialversicherungsbeitrags und der sonstigen durch Gesetz bestimmten Belastungen oder Abgaben sowie die Kosten der erforderlichen Gerätschaften und Materialien,“
  * § 23 Abs 2 lit b: „durch einen vom Vermieter bestellten Werkunternehmer erfolgt, der angemessene Werklohn,“
  * § 23 Abs 2 lit c: „durch den Vermieter selbst erfolgt, der Betrag nach lit. a.“
* **§ 25 MRG:**
  * § 25: „Stellt der Vermieter dem Hauptmieter eines Mietgegenstandes Einrichtungsgegenstände bei oder verpflichtet er sich auch zu anderen Leistungen, so darf hiefür nur ein angemessenes Entgelt vereinbart werden.“
* **§ 26 MRG:**
  * § 26 Abs 1 Satz 1: „Wird der Mietgegenstand zur Gänze untervermietet, darf der Untermietzins, abgesehen von der Überwälzung der Mietzinsbestandteile gemäß § 15 Abs. 1 Z 2 bis 4 und der Umsatzsteuer, den vom Untervermieter zulässigerweise zu entrichtenden Hauptmietzins um nicht mehr als 50 vH übersteigen.“
  * § 26 Abs 1 Satz 2: „Darüber hinaus sind jedoch bei der Bestimmung des vom Untermieter zulässigerweise zu entrichtenden Mietzinses die vom Untervermieter getätigten Aufwendungen zur Verbesserung des Mietgegenstandes angemessen zu berücksichtigen, soweit sie für den Untermieter von objektivem Nutzen sind.“
  * § 26 Abs 1 Satz 3: „§ 25 gilt für das Verhältnis zwischen Untervermieter und Untermieter sinngemäß.“
  * § 26 Abs 2: „Bei nur teilweiser Untervermietung des Mietgegenstandes darf der Untermietzins einen dem untervermieteten Teil entsprechenden angemessenen Betrag im Sinne des Abs. 1 nicht übersteigen.“
  * § 26 Abs 3: „Im Fall eines befristeten Untermietvertrags (§ 29 Abs. 1 Z 3) vermindert sich der nach Abs. 1 und 2 höchstzulässige Untermietzins - mit Ausnahme der überwälzten Mietzinsbestandteile gemäß § 15 Abs. 1 Z 2 und 3 - um 25 vH. Wird der befristete Untermietvertrag in einen Mietvertrag auf unbestimmte Zeit umgewandelt, so gilt die Verminderung des höchstzulässigen Untermietzinses ab dem Zeitpunkt der Umwandlung nicht mehr, sofern sie im Untermietvertrag ziffernmäßig durch Gegenüberstellung des für ein unbefristetes Mietverhältnis zulässigen und des tatsächlich vereinbarten Untermietzinses schriftlich ausgewiesen wurde.“
  * § 26 Abs 4 Satz 1: „Vereinbarungen über den Untermietzins sind insoweit unwirksam, als der vereinbarte Untermietzins den nach Abs. 1 bis 3 zulässigen Höchstbetrag überschreitet.“
  * § 26 Abs 4 Satz 2: „Die Unwirksamkeit ist binnen drei Jahren gerichtlich (bei der Gemeinde, § 39) geltend zu machen.“
  * § 26 Abs 4 Satz 3: „Bei befristeten Untermietverträgen endet diese Frist frühestens sechs Monate nach Auflösung des Mietverhältnisses oder nach seiner Umwandlung in ein unbefristetes Mietverhältnis; die Verjährungsfrist beträgt in diesem Fall zehn Jahre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 19 (44 Treffer), § 20 (39 Treffer), § 22 (9 Treffer), § 23 (45 Treffer), § 25 (8 Treffer), § 26 (39 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 19, OGH **RS0069302** (`ECLI:AT:OGH0002:1986:RS0069302`, 6Ob614/85; 3Ob556/95 (3Ob557/95); 5Ob184/98i; 7Ob300/98p; 5Ob183/25k; 2026-03-12): »Unter den dort genannten öffentlichen Mitteln sind nur Mittel der Wohnbauförderung zu verstehen (Übernahme der Rechtsprechung zu § 1 Abs 3 Z 1 MG).«
* § 22, OGH **RS0070214** (`ECLI:AT:OGH0002:1993:RS0070214`, 5Ob35/93; 5Ob9/98d; 6Ob162/24b; 2025-08-13): »Durch die Regelung des § 22 MRG wird dem Vermieter ein Pauschalbetrag für seine Verwaltungsauslagen aller Art als Betriebskostenpost zuerkannt, und zwar ohne Rücksicht darauf, ob ein Verwalter bestellt ist und ohne Rücksicht auf die tatsächliche Höhe dieser Auslagen. Für eine Überwälzung vergleichbarer Aufwendungen zusätzlich zu dem in dieser Gesetzesstelle normierten Betrag bleibt kein Raum.«
* § 22, OGH **RS0070206** (`ECLI:AT:OGH0002:1995:RS0070206`, 5Ob95/95; 1995-09-21): »Im pauschalen Kostenersatz gemäß § 22 MRG sind auch die gewöhnlichen Kosten der Neuvermietung und Weitervermietung enthalten. Darüber hinausgehende Aufwandersatzansprüche bedürften einer besonderen Rechtfertigung; es müßte sich um ein Entgelt für Leistungen des Verwalters handeln, die den Rahmen der üblichen Verwaltertätigkeit sprengen. Fehlt eine solche Gegenleistung, ist die Vereinbarung eines gesonderten Aufwandersatzes durch § 27 Abs 1 Z 1 MRG verboten und eine dennoch geleistete Zahlung gemäß § 27 Abs 3 MRG in Verbindung mit § 37 Abs 1 Z 14 MRG rückforderbar; das gleiche gilt für die gemeinnützige Bauvereinigung.«
* § 23, OGH **RS0124813** (`ECLI:AT:OGH0002:2009:RS0124813`, 5Ob270/08d; 5Ob72/09p; 5Ob157/10i; 5Ob168/13m; 5Ob138/17f; 5Ob120/22s; 2022-11-24): »Die Überwälzbarkeit der Aufwendungen für die Hausbetreuung auf die Mieter als Betriebskosten ist doppelt begrenzt: Einerseits dürfen nur die „angemessenen" Kosten überwälzt werden, wie dies § 21 Abs 1 Z 8 und § 23 Abs 2 lit a und b MRG vorschreiben, andererseits dürfen nur solche einem Dienstnehmer des Vermieters gebührende Entgelte und Kosten überwälzt werden, die für die Hausbetreuung im Sinn der bisherigen Definition eines Hausbesorgers erbracht werden (so schon 5 Ob 193/07d).«
* § 25, OGH **RS0117864** (`ECLI:AT:OGH0002:2003:RS0117864`, 5Ob263/02s; 7Ob42/07p; 9Ob55/07i; 7Ob189/17w; 5Ob79/19g; 2019-07-31): »Die Berechnung des angemessenen Entgelts nach § 25 MRG hat nach der im Zeitpunkt des Vertragsabschlusses gegebenen restlichen Nutzungsdauer zuzüglich eines angemessenen Gewinns zu erfolgen. Der so errechnete Betrag kann monatlich während der gesamten Vertragsdauer und nicht nur während des Zeitraums der Restnutzungsdauer verlangt werden (so bereits MietSlg 44.396).«
* § 25, OGH **RS0117877** (`ECLI:AT:OGH0002:2003:RS0117877`, 5Ob296/02v; 7Ob42/07p; 5Ob122/14y; 2014-07-25): »§ 25 MRG erlaubt die Vereinbarung eines zum Hauptmietzins hinzuzuschlagenden angemessenen Entgelts, wenn der Vermieter dem Hauptmieter Einrichtungsgegenstände zur Verfügung stellt. Das verträgt sich nicht mit einem automatischen Zuschlag zum Richtwertmietzins für eben diese Leistung.«
* § 26, OGH **RS0083814** (`ECLI:AT:OGH0002:1996:RS0083814`, 5Ob149/95; 5Ob2056/96f; 5Ob6/96; 5Ob172/99a; 5Ob73/08h; 5Ob166/10p; 6Ob240/22w; 5Ob105/24p; 5Ob19/25t; 5Ob78/25v; 2025-12-18): »Die in § 16 Abs 8 Satz 2 nF MRG getroffene Anordnung, dass die Unwirksamkeit einer Mietzinsvereinbarung binnen drei Jahren bei Gericht beziehungsweise bei der Gemeinde geltend zu machen ist, ist im Grunde nichts anderes als eine Sanierung teilnichtiger, das erlaubte Zinsausmaß überschreitender Mietzinsvereinbarungen durch Fristablauf (vgl. auch 5 Ob 19/93). Wenn der Gesetzgeber mit der Übergangsregelung in Art II Abschnitt II Z 5 Satz 2 des 3. WÄG die Absicht verfolgte, eine solche Sanierung zu verhindern, muss also auch die Aufrechterhaltung der Möglichkeit einer Geltendmachung der Rechtsunwirksamkeit in seinem Sinn sein.«
* § 26, OGH **RS0115603** (`ECLI:AT:OGH0002:2001:RS0115603`, 5Ob128/01m; 1Ob196/02h; 5Ob9/03i; 5Ob121/08t; 5Ob85/14g; 8Ob32/23y; 2023-05-24): »Grundlage der Ermittlung des zulässigen Untermietzinses nach § 26 MRG ist seit jeher "der vom Hauptmieter zu entrichtende Mietzins". Diese Bestimmung ist einerseits eine Schutzbestimmung für den Untermieter, andererseits für den Vermieter, weil damit eine Bereicherung des Hauptmieters durch ein unverhältnismäßig hohes Übersteigen des von diesem zu bezahlenden Hauptmietzinses durch Untermietentgelte verhindert werden soll (5 Ob 171/99d). Die Zulässigkeit der Höhe dieses Betrages wird im Zeitpunkt des Mietvertragsabschlusses geprüft.«

Auswahl: Je Paragraph wurden die ersten zehn Rechtssätze abgefragt (mehr Treffer gibt es bei § 20, § 22, § 23, § 25 und § 26;
die genaue Trefferzahl wurde nicht festgehalten). Die oben stehenden sind in voller Länge gelesen und eingeordnet; die
übrigen wurden nur im Anfang gelesen und gestrichen, weil sie Verfahrens-, Beweis- oder Einzelfragen betreffen, die das Modell
nicht abbildet. VwGH und VfGH wurden nicht abgefragt.

## Spannungen

**Wortlautfragen (nicht entschieden, das Modell folgt dem Wortlaut):**
* § 26 Abs 3 Satz 1 nimmt von der Minderung um 25 vH nur die überwälzten Bestandteile nach § 15 Abs 1 Z 2 und 3 aus. Nach dem
  Wortlaut werden also auch die Bestandteile nach Z 4 und die Umsatzsteuer gemindert (`hoechstBefristet`); ob das gewollt
  ist, wurde nicht geprüft.
* § 19 Abs 2 Satz 2 nennt keinen Beginn für die Frist von 14 Tagen zur Rückerstattung; das Modell nimmt ihn als Parameter
  (`rueckerstattungRechtzeitig`). Ebenso fehlt in § 26 Abs 4 Satz 2 der Beginn der Dreijahresfrist (`fristEnde`).
* § 26 Abs 3 Satz 2 sagt, wann die Minderung nach Umwandlung entfällt (ziffernmäßiger Ausweis); was ohne Ausweis gilt, sagt der
  Satz nicht (`minderungGilt` liefert `offen`).

## Befunde

* **Antrag (§ 19):** Ohne Entscheidung ist die Einhebung unzulässig, mit Entscheidung bleibt sie `offen`
  (`ohne_entscheidung_keine_einhebung`); die Neuberechnung geht erhöhend oder senkend, je nach Vergleich
  (`richtung_mehr`, `richtung_weniger`, `richtung_gleich`); die Frist des Auftrags hat die Grenze bei zwölf Monaten
  (`auftragsfrist_grenzfaelle`), die Beilagen sind nur vollständig, wenn alle fünf Stücke da sind
  (`beilagen_grenzfaelle`).
* **Abrechnung (§ 20):** Die Richtwertanteile (100, 75, 50 vH, Kategorie D als Betrag) stehen in `ansatz_a` bis `ansatz_d`; bei
  Geschäftsräumlichkeiten gilt der angemessene Betrag nur, wenn er niedriger ist (`ansatz_geschaeft_nie_ueber_richtwert`); die
  Leerstandsgrenze liegt bei sechs, mit Verbesserungen bei 18 Monaten (`leerstand_grenzfaelle`); der Gewinnabzug entfällt bei
  erhöhten Hauptmietzinsen oder ohne Überschuss (`abzug_grenzfaelle`); die Reserve hat ein Vorzeichen (`reserve_vorzeichen`);
  die Abrechnung ist bis 30. Juni fällig (`abrechnung_grenzfaelle`); die Ordnungsstrafe ist bis 2 000 Euro zulässig
  (`ordnungsstrafe_grenze`); die Stufen der Kategorie D stehen in `kategorieD_stufen`.
* **Pauschale und Hausbetreuung (§§ 22, 23):** Die zwölf Monatsbeträge ergeben nie mehr als den Jahresbetrag
  (`verwaltung_monate_decken_jahr_nicht_ueber`, `verwaltung_rest_unter_zwoelf`); der Vermieter selbst wird wie ein
  Dienstnehmer behandelt (`selbst_wie_dienstnehmer`), der Werkunternehmer nur mit dem Werklohn
  (`werkunternehmer_nur_werklohn`).
* **Entgelt und Untermietzins (§§ 25, 26):** Teilvermietung nie über dem Ganzen (`teilweise_nie_mehr_als_ganz`);
  befristet nie über unbefristet (`befristet_nie_mehr`); Minderung nach Umwandlung (`minderung_faelle`); die Frist endet
  bei befristeten Verträgen frühestens sechs Monate nach Auflösung (`frist_befristet_spaeter`).

**Annahmen:**

* Beträge in Cent, Nutzflächen in Quadratzentimetern (`verwaltungJahr`), Prozentsätze abgerundet auf den Cent.
* Die Angemessenheit (Entgelt, Frist, Werklohn) ist eine Wertung oder ein Parameter mit Voreinstellung `offen`.
* Der Anwendungsbereich (§ 1 MRG, Vollanwendung) ist hier nicht geprüft; er liegt in `MRG.Anwendungsbereich`.

## Nicht modelliert


* @nicht-modelliert p20/abs1/satz1: Pflicht zur Abrechnung in übersichtlicher Form: die Übersichtlichkeit ist ein Maßstab ohne Zahl, Frist oder Betrag
* @nicht-modelliert p20/abs1/z1/lita: Einnahmen aus Hauptmietzinsen: tatsächlich entrichtete Beträge, nur eine Summe ohne Rechenregel
* @nicht-modelliert p20/abs1/z1/litc: Kategoriebeträge nach § 15a Abs 3 je Quadratmeter für Wohnungseigentümer: Verweis auf die Beträge, die in `MRG.Mietzins` stehen
* @nicht-modelliert p20/abs1/z1/litf: Zuschüsse aus Anlass einer Erhaltungs- oder Verbesserungsarbeit: tatsächlich gewährte Beträge, nur eine Summe
* @nicht-modelliert p20/abs1/z1/litg: die in § 27 Abs 4 genannten Beträge: bloßer Verweis auf die Einnahmen, die dort geregelt sind (`MRG.Abloese`)
* @nicht-modelliert p20/abs1/z2/satz1: Einleitung der Ausgabenliste: sagt, dass die Posten lit a bis g ausgewiesen werden dürfen, und enthält selbst keine Zahl; die Posten stehen in den Litera
* @nicht-modelliert p20/abs1/z2/lita: belegte Kosten der Erhaltung oder Verbesserung: tatsächlich belegte Beträge, nur eine Summe
* @nicht-modelliert p20/abs1/z2/litc: Vermögensteuer samt Zuschlägen: tatsächlich entrichtete Beträge, nur eine Summe
* @nicht-modelliert p20/abs1/z2/litd: Tilgung und Verzinsung eines Förderungsdarlehens: erforderliche Beträge ohne Rechenregel im Text
* @nicht-modelliert p20/abs1/z2/lite: die in § 10 Abs 6 dritter Satz genannten Beträge: bloßer Verweis
* @nicht-modelliert p20/abs1/z2/litf: Kosten eines Energieausweises für das gesamte Gebäude: tatsächlich aufgewendete Beträge, nur eine Summe
* @nicht-modelliert p20/abs3/satz2: Abschriften auf Kosten des Hauptmieters: bloße Zuweisung der Kosten ohne Betrag oder Frist
* @nicht-modelliert p20/abs4/satz1: Verfahren auf Antrag eines Hauptmieters, den Vermieter zur Abrechnung zu verhalten: Zuständigkeit und Verfahren, die in `MRG.Verfahren` stehen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 20, 22, 23, 25, 26 MRG (Antrag, Hauptmietzinsabrechnung, Verwaltung, Hausbetreuung, Entgelt, Untermietzins), OGH RS0083814, RS0115603, RS0117864 | `beilagen_grenzfaelle`, `kategorieD_stufen`, `leerstand_grenzfaelle`, `abzug_grenzfaelle`, `verwaltung_monate_decken_jahr_nicht_ueber`, `befristet_nie_mehr`, `frist_befristet_spaeter`

namespace AustrianLawLean.MRG.AbrechnungUntermietzins

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.MRG.Mietzins (Kategorie)

/-! ## § 19: Antrag auf erhöhten Hauptmietzins -/

/-- Wer einen Antrag stellen kann (zur Unterscheidung in § 19). -/
inductive Antragsteller
  /-- Der Vermieter. -/
  | vermieter
  /-- Die Gemeinde, in deren Sprengel das Haus liegt, im eigenen Wirkungsbereich. -/
  | gemeinde
  /-- Der nach § 6 Abs 2 bestellte Verwalter. -/
  | verwalterNachParagraph6
  /-- Ein Hauptmieter. -/
  | hauptmieter
  deriving DecidableEq, Repr

/-- § 19 Abs 1 Satz 1: Ohne Entscheidung des Gerichts (der Gemeinde) ist die Einhebung eines erhöhten
    Hauptmietzinses unzulässig; mit einer Entscheidung folgt daraus allein noch keine Zulässigkeit (`offen`).
    @key p19/abs1/satz1 -/
def einhebungZulaessig (entscheidungLiegtVor : Bool) : Wertung :=
  if entscheidungLiegtVor then .offen else .nein

/-- § 19 Abs 1 Satz 2: Antragsberechtigt sind Vermieter, Gemeinde und der nach § 6 Abs 2 bestellte Verwalter.
    Beim Hauptmieter schweigt Abs 1 (`offen`); Abs 3 gibt ihm nur das Antragsrecht auf Neuberechnung.
    @key p19/abs1/satz2 -/
def antragsberechtigt : Antragsteller → Wertung
  | .vermieter => .ja
  | .gemeinde => .ja
  | .verwalterNachParagraph6 => .ja
  | .hauptmieter => .offen

/-- Die beizulegenden Unterlagen nach § 19 Abs 1 Z 1 bis 5. -/
structure Beilagen where
  /-- Z 1: Zahl der Ausfertigungen des Kostenvoranschlags. -/
  kostenvoranschlagAusfertigungen : Nat
  /-- Z 2: Zahl der unmittelbar vorausgegangenen Kalenderjahre, für die die Abrechnung beiliegt. -/
  abrechnungsjahre : Nat
  /-- Z 3: Aufstellung aller Mietgegenstände mit den geforderten Angaben liegt bei. -/
  aufstellungLiegtBei : Bool
  /-- Z 4: Berechnung des Deckungsfehlbetrags und des monatlichen Deckungserfordernisses liegt bei. -/
  berechnungLiegtBei : Bool
  /-- Z 5: Finanzierungsplan samt Kreditzusagen liegt bei. -/
  finanzierungsplanLiegtBei : Bool

/-- § 19 Abs 1 Satz 3 und Z 1 bis 5: Der Antrag ist vollständig belegt, wenn der Kostenvoranschlag dreifach, die
    Abrechnung für zehn Jahre und die drei übrigen Unterlagen beiliegen. Was bei Fehlen folgt, sagt § 19 nicht.
    @key p19/abs1/satz3 p19/abs1/z1 p19/abs1/z2 p19/abs1/z3 p19/abs1/z4 p19/abs1/z5 -/
def beilagenVollstaendig (b : Beilagen) : Bool :=
  3 ≤ b.kostenvoranschlagAusfertigungen && b.abrechnungsjahre == 10 && b.aufstellungLiegtBei &&
    b.berechnungLiegtBei && b.finanzierungsplanLiegtBei

/-- § 19 Abs 2 Satz 1: Die Frist für den Auftrag zur Erhaltungsarbeit ist angemessen und übersteigt ein Jahr
    nicht. Über zwölf Monate: nein; sonst entscheidet die Angemessenheit (eine Wertung).
    @key p19/abs2/satz1 -/
def auftragsfristZulaessig (monate : Nat) (angemessen : Wertung) : Wertung :=
  if 12 < monate then .nein else angemessen

/-- § 19 Abs 2 Satz 2: Die Bewilligung ist auf Antrag eines Mieters zu widerrufen, wenn die Frist abgelaufen
    und die Arbeit nicht durchführbar ist.
    @key p19/abs2/satz2 -/
def bewilligungZuWiderrufen (fristAbgelaufen nichtDurchfuehrbar mieterAntrag : Bool) : Bool :=
  fristAbgelaufen && nichtDurchfuehrbar && mieterAntrag

/-- § 19 Abs 2 Satz 2: Die Rückerstattung hat binnen 14 Tagen zu erfolgen. Der Beginn der Frist nennt der Satz
    nicht; er ist ein Parameter (in der Regel die Entscheidung über den Widerruf).
    @key p19/abs2/satz2 -/
def rueckerstattungRechtzeitig (fristbeginn erstattet : Datum) : Bool :=
  Datum.le erstattet (Datum.plusTage fristbeginn 14)

/-- § 19 Abs 3: Wer die Neuberechnung beantragen kann: Vermieter, bestellter Verwalter, Hauptmieter. Die
    Gemeinde ist nicht genannt (`offen`).
    @key p19/abs3 -/
def neuberechnungAntragsberechtigt : Antragsteller → Wertung
  | .vermieter => .ja
  | .verwalterNachParagraph6 => .ja
  | .hauptmieter => .ja
  | .gemeinde => .offen

/-- Richtung der Neuberechnung nach § 19 Abs 3. -/
inductive Richtung
  /-- Der erhöhte Hauptmietzins wird erhöht. -/
  | erhoehen
  /-- Der erhöhte Hauptmietzins wird gesenkt. -/
  | senken
  /-- Der bewilligte Betrag stimmt. -/
  | unveraendert
  deriving DecidableEq, Repr

/-- § 19 Abs 3: Der zur Tilgung des Deckungserfordernisses notwendige erhöhte Hauptmietzins wird für die
    restliche Dauer des Verteilungszeitraums erhöht oder gesenkt, je nachdem, ob der neu berechnete Betrag
    über oder unter dem bewilligten liegt.
    @key p19/abs3 -/
def richtungNeuberechnung (bewilligt neuBerechnet : Nat) : Richtung :=
  if bewilligt < neuBerechnet then .erhoehen
  else if neuBerechnet < bewilligt then .senken
  else .unveraendert

theorem richtung_gleich (n : Nat) : richtungNeuberechnung n n = .unveraendert := by
  simp [richtungNeuberechnung]

theorem richtung_mehr (a b : Nat) (h : a < b) : richtungNeuberechnung a b = .erhoehen := by
  simp [richtungNeuberechnung, h]

theorem richtung_weniger (a b : Nat) (h : b < a) : richtungNeuberechnung a b = .senken := by
  have h2 : ¬ a < b := by omega
  simp [richtungNeuberechnung, h2, h]

theorem hauptmieter_antrag_nur_neuberechnung :
    antragsberechtigt .hauptmieter = .offen ∧ neuberechnungAntragsberechtigt .hauptmieter = .ja := by
  decide

theorem gemeinde_antragsberechtigt_nicht_neuberechnung :
    antragsberechtigt .gemeinde = .ja ∧ neuberechnungAntragsberechtigt .gemeinde = .offen := by
  decide

theorem ohne_entscheidung_keine_einhebung : einhebungZulaessig false = .nein := rfl

theorem mit_entscheidung_nicht_entschieden : einhebungZulaessig true = .offen := rfl

theorem auftragsfrist_grenzfaelle (a : Wertung) :
    auftragsfristZulaessig 13 a = .nein ∧ auftragsfristZulaessig 12 a = a := by
  simp [auftragsfristZulaessig]

theorem widerruf_braucht_alles :
    bewilligungZuWiderrufen true true true = true ∧ bewilligungZuWiderrufen false true true = false ∧
    bewilligungZuWiderrufen true false true = false ∧ bewilligungZuWiderrufen true true false = false := by
  decide

theorem rueckerstattung_grenzfaelle :
    rueckerstattungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ = true ∧
    rueckerstattungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ = false := by
  decide +kernel

theorem beilagen_grenzfaelle :
    beilagenVollstaendig ⟨3, 10, true, true, true⟩ = true ∧
    beilagenVollstaendig ⟨2, 10, true, true, true⟩ = false ∧
    beilagenVollstaendig ⟨3, 9, true, true, true⟩ = false ∧
    beilagenVollstaendig ⟨3, 10, false, true, true⟩ = false ∧
    beilagenVollstaendig ⟨3, 10, true, false, true⟩ = false ∧
    beilagenVollstaendig ⟨3, 10, true, true, false⟩ = false := by
  decide

/-! ## § 20: Hauptmietzinsabrechnung -/

/-- Art des vom Vermieter benützten Objekts (§ 20 Abs 1 Z 1 lit b). -/
inductive Objekt
  /-- Wohnung einer Ausstattungskategorie. -/
  | wohnung (k : Kategorie)
  /-- Geschäftsräumlichkeit. -/
  | geschaeftsraum
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Z 1 lit b: Ansatz für ein vom Vermieter benütztes Objekt je Quadratmeter und Monat in Cent: Richtwert
    bei Kategorie A und Geschäftsräumlichkeit (bei Geschäftsräumlichkeit der angemessene Betrag, wenn erwiesen und
    niedriger), 75 vH bei B, 50 vH bei C, der valorisierte Betrag der Kategorie D bei D.
    @key p20/abs1/z1/satz1 p20/abs1/z1/litb p20/abs1/z1/litb/satz1 -/
def ansatzBenuetzt (o : Objekt) (richtwert kategorieD : Nat) (angemessenGeschaeft : Option Nat) : Nat :=
  match o with
  | .wohnung .a => richtwert
  | .wohnung .b => richtwert * 75 / 100
  | .wohnung .c => richtwert * 50 / 100
  | .wohnung .d => kategorieD
  | .geschaeftsraum =>
      match angemessenGeschaeft with
      | some a => if a < richtwert then a else richtwert
      | none => richtwert

/-- Ansatz nach lit b lit aa (Kategorie A, Geschäftsräumlichkeit). @key p20/abs1/z1/litb/litaa -/
theorem ansatz_a (rw d : Nat) (g : Option Nat) : ansatzBenuetzt (.wohnung .a) rw d g = rw := rfl

/-- Ansatz nach lit b lit bb (Kategorie B: 75 vH). @key p20/abs1/z1/litb/litbb -/
theorem ansatz_b (rw d : Nat) (g : Option Nat) : ansatzBenuetzt (.wohnung .b) rw d g = rw * 75 / 100 := rfl

/-- Ansatz nach lit b lit cc (Kategorie C: 50 vH). @key p20/abs1/z1/litb/litcc -/
theorem ansatz_c (rw d : Nat) (g : Option Nat) : ansatzBenuetzt (.wohnung .c) rw d g = rw * 50 / 100 := rfl

/-- Ansatz nach lit b lit dd (Kategorie D: der übergebene valorisierte Betrag). @key p20/abs1/z1/litb/litdd -/
theorem ansatz_d (rw d : Nat) (g : Option Nat) : ansatzBenuetzt (.wohnung .d) rw d g = d := rfl

theorem ansatz_geschaeft_angemessen_niedriger (rw a d : Nat) (h : a < rw) :
    ansatzBenuetzt .geschaeftsraum rw d (some a) = a := by
  simp [ansatzBenuetzt, h]

theorem ansatz_geschaeft_nie_ueber_richtwert (rw d : Nat) (g : Option Nat) :
    ansatzBenuetzt .geschaeftsraum rw d g ≤ rw := by
  unfold ansatzBenuetzt
  cases g <;> simp <;> split <;> omega

/-- Tag der letzten Prüfung des Betrags (RIS und Verlautbarung der Statistik Austria); ab dem Folgetag kann eine
    spätere Kundmachung bestehen, die der Text nicht kennt. -/
def letzterBekannterStand : Datum := ⟨2026, 12, 22⟩

/-- Valorisierter Betrag der Kategorie D in Cent je Quadratmeter und Monat: Stufen ab 1. 9. 2008 nach der Anmerkung zu § 20 Abs 1
    Z 1 lit b lit dd (BGBl. II Nr. 295/2008 bis 170/2023); vor dem 1. 9. 2008 nennt die Anmerkung keinen Betrag (`none`).
    Die letzte Stufe (113 Cent ab 1. 4. 2026) steht nicht im RIS, sondern in der Verlautbarung der Statistik Austria
    ‚Valorisierung nach dem Richtwertgesetz und dem Mietrechtsgesetz‘, https://www.statistik.at/fileadmin/pages/2114/VOe_Richtwerte_Kategoriemieten_20260401.pdf,
    abgerufen am 22. Dezember 2026. Die Valorisierung geht weiter (§ 16 Abs 6), also gilt der Wert nur bis zum Prüfdatum
    (`letzterBekannterStand`), danach `none`.
    @key p20/abs5/satz2 -/
def kategorieDBetrag (stichtag : Datum) : Option Nat :=
  if Datum.lt letzterBekannterStand stichtag then none
  else if Datum.le ⟨2026, 4, 1⟩ stichtag then some 113
  else if Datum.le ⟨2023, 7, 1⟩ stichtag then some 112
  else if Datum.le ⟨2022, 11, 1⟩ stichtag then some 106
  else if Datum.le ⟨2022, 6, 1⟩ stichtag then some 100
  else if Datum.le ⟨2022, 4, 1⟩ stichtag then some 95
  else if Datum.le ⟨2018, 2, 1⟩ stichtag then some 90
  else if Datum.le ⟨2014, 4, 1⟩ stichtag then some 86
  else if Datum.le ⟨2011, 8, 1⟩ stichtag then some 81
  else if Datum.le ⟨2008, 9, 1⟩ stichtag then some 77
  else none

theorem kategorieD_stufen :
    kategorieDBetrag ⟨2023, 7, 1⟩ = some 112 ∧ kategorieDBetrag ⟨2023, 6, 30⟩ = some 106 ∧
    kategorieDBetrag ⟨2022, 11, 1⟩ = some 106 ∧ kategorieDBetrag ⟨2022, 10, 31⟩ = some 100 ∧
    kategorieDBetrag ⟨2022, 6, 1⟩ = some 100 ∧ kategorieDBetrag ⟨2022, 5, 31⟩ = some 95 ∧
    kategorieDBetrag ⟨2022, 4, 1⟩ = some 95 ∧ kategorieDBetrag ⟨2022, 3, 31⟩ = some 90 ∧
    kategorieDBetrag ⟨2018, 2, 1⟩ = some 90 ∧ kategorieDBetrag ⟨2018, 1, 31⟩ = some 86 ∧
    kategorieDBetrag ⟨2014, 4, 1⟩ = some 86 ∧ kategorieDBetrag ⟨2014, 3, 31⟩ = some 81 ∧
    kategorieDBetrag ⟨2011, 8, 1⟩ = some 81 ∧ kategorieDBetrag ⟨2011, 7, 31⟩ = some 77 ∧
    kategorieDBetrag ⟨2008, 9, 1⟩ = some 77 ∧ kategorieDBetrag ⟨2008, 8, 31⟩ = none ∧
    kategorieDBetrag ⟨2026, 3, 31⟩ = some 112 ∧ kategorieDBetrag ⟨2026, 4, 1⟩ = some 113 ∧
    kategorieDBetrag ⟨2026, 12, 22⟩ = some 113 ∧ kategorieDBetrag ⟨2026, 12, 23⟩ = none := by
  decide +kernel

/-- § 20 Abs 1 Z 1 lit d: Bei Leerstand trotz Vermietbarkeit von mehr als sechs Monaten (mit nützlichen
    Verbesserungen ein Jahr länger, also 18) gilt das Eineinhalbfache des Ansatzes nach lit b.
    @key p20/abs1/z1/litd -/
def leerstandAnsatz (ansatz leerMonate : Nat) (verbesserungenDurchgefuehrt : Bool) : Nat :=
  if (if verbesserungenDurchgefuehrt then 18 else 6) < leerMonate then ansatz * 3 / 2 else ansatz

theorem leerstand_grenzfaelle :
    leerstandAnsatz 100 6 false = 100 ∧ leerstandAnsatz 100 7 false = 150 ∧
    leerstandAnsatz 100 18 true = 100 ∧ leerstandAnsatz 100 19 true = 150 ∧
    leerstandAnsatz 100 7 true = 100 := by
  decide

/-- § 20 Abs 1 Z 1 lit e: 25 vH der Einnahmen aus der Überlassung von Dach- oder Fassadenflächen zu Werbezwecken.
    @key p20/abs1/z1/lite -/
def werbeeinnahmen (einnahmen : Nat) : Nat := einnahmen * 25 / 100

theorem werbeeinnahmen_hoechstens_ein_viertel (e : Nat) : 4 * werbeeinnahmen e ≤ e := by
  unfold werbeeinnahmen; omega

theorem werbeeinnahmen_beispiel : werbeeinnahmen 1000 = 250 := by decide

/-- § 20 Abs 1 Z 2 lit b: 20 vH der belegten Kosten in Kalenderjahren, in denen kein nach § 18 Abs 2 oder 3
    erhöhter Hauptmietzins eingehoben wird.
    @key p20/abs1/z2/litb -/
def pauschaleAusgabe (belegteKosten : Nat) (erhoehterHauptmietzinsEingehoben : Bool) : Nat :=
  if erhoehterHauptmietzinsEingehoben then 0 else belegteKosten * 20 / 100

theorem pauschale_grenzfaelle :
    pauschaleAusgabe 1000 true = 0 ∧ pauschaleAusgabe 1000 false = 200 := by
  decide

/-- Steuerpflicht des Vermieters (§ 20 Abs 1 Z 2 lit g). -/
inductive Steuerpflicht
  /-- Einkommensteuerpflicht. -/
  | einkommensteuer
  /-- Körperschaftsteuerpflicht. -/
  | koerperschaftsteuer
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Z 2 lit g: Vom Überschuss der Einnahmen über die Ausgaben nach lit a bis f dürfen 35 vH bei
    Einkommensteuerpflicht oder 25 vH bei Körperschaftsteuerpflicht abgezogen werden, sofern im Kalenderjahr
    keine nach §§ 18 ff erhöhten Hauptmietzinse vereinnahmt wurden. Gibt es keinen Überschuss, ist der Abzug null.
    @key p20/abs1/z2/litg -/
def ueberschussAbzug (einnahmen ausgabenAbisF : Nat) (st : Steuerpflicht) (erhoehteVereinnahmt : Bool) : Nat :=
  if erhoehteVereinnahmt then 0
  else
    let ueberschuss := einnahmen - ausgabenAbisF
    match st with
    | .einkommensteuer => ueberschuss * 35 / 100
    | .koerperschaftsteuer => ueberschuss * 25 / 100

theorem abzug_grenzfaelle :
    ueberschussAbzug 1000 0 .einkommensteuer false = 350 ∧
    ueberschussAbzug 1000 0 .koerperschaftsteuer false = 250 ∧
    ueberschussAbzug 1000 0 .einkommensteuer true = 0 ∧
    ueberschussAbzug 100 500 .einkommensteuer false = 0 := by
  decide

/-- § 20 Abs 2: Der Unterschiedsbetrag aus Einnahmen und Ausgaben ist die Mietzinsreserve (positiv) oder der
    Mietzinsabgang (negativ) des Kalenderjahres, in Cent.
    @key p20/abs2 -/
def mietzinsreserve (einnahmen ausgaben : Nat) : Int := (einnahmen : Int) - (ausgaben : Int)

theorem reserve_vorzeichen :
    mietzinsreserve 500 300 = 200 ∧ mietzinsreserve 300 500 = -200 ∧ mietzinsreserve 300 300 = 0 := by
  decide

/-- § 20 Abs 3 Satz 1: Die Abrechnung über das vorausgegangene Kalenderjahr ist spätestens zum 30. Juni des
    Folgejahres aufzulegen.
    @key p20/abs3/satz1 -/
def abrechnungRechtzeitig (abrechnungsjahr : Nat) (aufgelegt : Datum) : Bool :=
  Datum.le aufgelegt ⟨abrechnungsjahr + 1, 6, 30⟩

theorem abrechnung_grenzfaelle :
    abrechnungRechtzeitig 2025 ⟨2026, 6, 30⟩ = true ∧ abrechnungRechtzeitig 2025 ⟨2026, 7, 1⟩ = false ∧
    abrechnungRechtzeitig 2025 ⟨2026, 1, 1⟩ = true := by
  decide

/-- § 20 Abs 4 Satz 2: Voraussetzung des Auftrags unter Strafandrohung: Weigerung oder Nichterscheinen in der
    mündlichen Verhandlung und Antrag eines Hauptmieters.
    @key p20/abs4/satz2 -/
def auftragUnterStrafandrohung (weigert erscheintNicht hauptmieterAntrag : Bool) : Bool :=
  (weigert || erscheintNicht) && hauptmieterAntrag

/-- § 20 Abs 4 Satz 2: Die Ordnungsstrafe beträgt bis zu 2 000 Euro (200 000 Cent), die Frist des Auftrags ist
    angemessen und höchstens 14 Tage.
    @key p20/abs4/satz2 -/
def ordnungsstrafeZulaessig (cent : Nat) : Bool := cent ≤ 200000

/-- § 20 Abs 4 Satz 2: Die Auftragsfrist übersteigt 14 Tage nicht; über 14 Tage: nein, sonst entscheidet die
    Angemessenheit.
    @key p20/abs4/satz2 -/
def auftragsfrist14 (tage : Nat) (angemessen : Wertung) : Wertung :=
  if 14 < tage then .nein else angemessen

/-- § 20 Abs 4 Satz 3: Die Ordnungsstrafe ist zu verhängen, wenn dem Auftrag ungerechtfertigterweise nicht
    entsprochen wird. Wurde entsprochen: nein; sonst gilt das Gegenteil der Rechtfertigung.
    @key p20/abs4/satz3 -/
def ordnungsstrafeZuVerhaengen (entsprochen : Bool) (gerechtfertigt : Wertung) : Wertung :=
  if entsprochen then .nein else Wertung.nicht gerechtfertigt

theorem strafandrohung_grenzfaelle :
    auftragUnterStrafandrohung true false true = true ∧ auftragUnterStrafandrohung false true true = true ∧
    auftragUnterStrafandrohung false false true = false ∧ auftragUnterStrafandrohung true true false = false := by
  decide

theorem ordnungsstrafe_grenze :
    ordnungsstrafeZulaessig 200000 = true ∧ ordnungsstrafeZulaessig 200001 = false := by decide

theorem frist14_grenze (a : Wertung) : auftragsfrist14 15 a = .nein ∧ auftragsfrist14 14 a = a := by
  simp [auftragsfrist14]

theorem strafe_ungerechtfertigt :
    ordnungsstrafeZuVerhaengen false .nein = .ja ∧ ordnungsstrafeZuVerhaengen false .ja = .nein ∧
    ordnungsstrafeZuVerhaengen false .offen = .offen ∧ ordnungsstrafeZuVerhaengen true .nein = .nein := by
  decide

/-- § 20 Abs 5 Satz 1: Wer die Kosten des Energieausweises unter den Ausgaben verrechnet, muss jedem Hauptmieter auf
    Verlangen Einsicht gewähren.
    @key p20/abs5/satz1 -/
def einsichtEnergieausweisPflicht (verrechnet verlangt : Bool) : Bool := verrechnet && verlangt

theorem energieausweis_grenzfaelle :
    einsichtEnergieausweisPflicht true true = true ∧ einsichtEnergieausweisPflicht false true = false ∧
    einsichtEnergieausweisPflicht true false = false := by decide

/-! ## § 22: Pauschale für Verwaltung -/

/-- § 22: Der Vermieter darf je Kalenderjahr und Quadratmeter Nutzfläche den Betrag nach § 15a Abs 3 Z 1
    anrechnen. Jahresbetrag in Cent aus dem Betrag je Quadratmeter (Cent) und der Nutzfläche in
    Quadratzentimetern (abgerundet auf den Cent).
    @key p22/t1 -/
def verwaltungJahr (betragJeM2 nutzflaecheCm2 : Nat) : Nat := betragJeM2 * nutzflaecheCm2 / 10000

/-- § 22: Der Jahresbetrag ist auf zwölf gleiche Monatsbeträge zu verteilen (abgerundet).
    @key p22/t1 -/
def verwaltungMonat (betragJeM2 nutzflaecheCm2 : Nat) : Nat := verwaltungJahr betragJeM2 nutzflaecheCm2 / 12

theorem verwaltung_monate_decken_jahr_nicht_ueber (b f : Nat) :
    12 * verwaltungMonat b f ≤ verwaltungJahr b f := by
  unfold verwaltungMonat; omega

theorem verwaltung_rest_unter_zwoelf (b f : Nat) :
    verwaltungJahr b f < 12 * verwaltungMonat b f + 12 := by
  unfold verwaltungMonat; omega

theorem verwaltung_beispiel : verwaltungJahr 334 1000000 = 33400 ∧ verwaltungMonat 334 1000000 = 2783 := by
  decide

/-! ## § 23: Hausbetreuung -/

/-- Tätigkeiten, die zur Hausbetreuung zählen können (§ 23 Abs 1). -/
inductive Taetigkeit
  /-- Reinhaltung und Wartung der gemeinsam benützbaren Räume. -/
  | gemeinschaftsraeume
  /-- Reinhaltung und Wartung der Flächen und Anlagen der Liegenschaft. -/
  | flaechenUndAnlagen
  /-- Gehsteige in der Betreuungspflicht des Eigentümers samt Schneeräumung. -/
  | gehsteigeMitSchneeraeumung
  /-- Beaufsichtigung des Hauses und der Liegenschaft. -/
  | beaufsichtigung
  /-- Jede andere Tätigkeit. -/
  | andere
  deriving DecidableEq, Repr

/-- § 23 Abs 1: Die genannten Tätigkeiten gehören zur Hausbetreuung; über andere sagt die Bestimmung nichts
    (`offen`).
    @key p23/abs1 -/
def gehoertZurHausbetreuung : Taetigkeit → Wertung
  | .andere => .offen
  | _ => .ja

/-- Wer die Hausbetreuung erbringt (§ 23 Abs 2). -/
inductive Erbringer
  /-- Ein Dienstnehmer des Vermieters. -/
  | dienstnehmer
  /-- Ein vom Vermieter bestellter Werkunternehmer. -/
  | werkunternehmer
  /-- Der Vermieter selbst. -/
  | vermieterSelbst
  deriving DecidableEq, Repr

/-- Die Aufwendungsbestandteile der Hausbetreuung in Cent. -/
structure Aufwand where
  /-- Entgelt des Dienstnehmers. -/
  entgelt : Nat
  /-- Dienstgeberanteil des Sozialversicherungsbeitrags. -/
  dienstgeberanteil : Nat
  /-- Sonstige gesetzliche Belastungen oder Abgaben. -/
  abgaben : Nat
  /-- Kosten der Gerätschaften und Materialien. -/
  geraete : Nat
  /-- Werklohn des Werkunternehmers. -/
  werklohn : Nat

/-- § 23 Abs 2 lit a bis c: Beim Dienstnehmer und beim Vermieter selbst (lit c verweist auf lit a) zählen Entgelt,
    Dienstgeberanteil, Abgaben, Geräte und Material; beim Werkunternehmer der Werklohn.
    @key p23/abs2/satz1 p23/abs2/lita p23/abs2/litb p23/abs2/litc -/
def aufwand (e : Erbringer) (a : Aufwand) : Nat :=
  match e with
  | .dienstnehmer => a.entgelt + a.dienstgeberanteil + a.abgaben + a.geraete
  | .vermieterSelbst => a.entgelt + a.dienstgeberanteil + a.abgaben + a.geraete
  | .werkunternehmer => a.werklohn

/-- Ob der Aufwand überwälzbar ist, hängt an der Angemessenheit (eine Wertung, Voreinstellung `offen`); der
    zweite Teil des Ergebnisses ist der Betrag nach `aufwand`, bis zu dem überwälzt werden darf, wenn die
    Wertung `ja` ist. Unangemessen (`nein`): nicht in dieser Höhe; den angemessenen Teilbetrag berechnet das
    Modell nicht.
    @key p23/abs2/satz1 -/
def ueberwaelzbar (e : Erbringer) (a : Aufwand) (angemessen : Wertung) : Wertung × Nat := (angemessen, aufwand e a)

theorem selbst_wie_dienstnehmer (a : Aufwand) : aufwand .vermieterSelbst a = aufwand .dienstnehmer a := rfl

theorem werkunternehmer_nur_werklohn (a : Aufwand) : aufwand .werkunternehmer a = a.werklohn := rfl

theorem dienstnehmer_summe :
    aufwand .dienstnehmer ⟨1000, 200, 30, 40, 9999⟩ = 1270 ∧
    aufwand .werkunternehmer ⟨1000, 200, 30, 40, 9999⟩ = 9999 := by decide

theorem hausbetreuung_umfang :
    gehoertZurHausbetreuung .beaufsichtigung = .ja ∧ gehoertZurHausbetreuung .gemeinschaftsraeume = .ja ∧
    gehoertZurHausbetreuung .flaechenUndAnlagen = .ja ∧ gehoertZurHausbetreuung .gehsteigeMitSchneeraeumung = .ja ∧
    gehoertZurHausbetreuung .andere = .offen := by decide

theorem unangemessen_nicht_ueberwaelzbar (e : Erbringer) (a : Aufwand) :
    (ueberwaelzbar e a .nein).1 = .nein ∧ (ueberwaelzbar e a .ja).2 = aufwand e a := ⟨rfl, rfl⟩

theorem ueberwaelzbar_je_erbringer :
    ueberwaelzbar .werkunternehmer ⟨1000, 200, 30, 40, 9999⟩ .ja = (.ja, 9999) ∧
    ueberwaelzbar .dienstnehmer ⟨1000, 200, 30, 40, 9999⟩ .offen = (.offen, 1270) := by decide

/-! ## § 25: Entgelt für Einrichtung und andere Leistungen -/

/-- § 25: Für beigestellte Einrichtungsgegenstände und andere Leistungen darf nur ein angemessenes Entgelt
    vereinbart werden. Ist der angemessene Höchstbetrag unbekannt: `offen`.
    @key p25/t1 -/
def entgeltZulaessig (vereinbart : Nat) (angemessenerHoechstbetrag : Option Nat) : Wertung :=
  match angemessenerHoechstbetrag with
  | none => .offen
  | some h => Wertung.ofBool (vereinbart ≤ h)

theorem entgelt_grenzfaelle :
    entgeltZulaessig 100 (some 100) = .ja ∧ entgeltZulaessig 101 (some 100) = .nein ∧
    entgeltZulaessig 100 none = .offen := by decide

/-! ## § 26: Untermietzins -/

/-- Umfang der Untervermietung (§ 26 Abs 1 und 2). -/
inductive Umfang
  /-- Der Mietgegenstand ist zur Gänze untervermietet. -/
  | ganz
  /-- Nur ein Teil ist untervermietet; der Betrag ist der dem Teil entsprechende angemessene Hauptmietzins
      in Cent. -/
  | teil (anteilHauptmietzins : Nat)
  deriving DecidableEq, Repr

/-- Die Bestandteile des höchstzulässigen Untermietzinses in Cent. -/
structure Untermietzins where
  /-- Der vom Untervermieter zulässigerweise zu entrichtende Hauptmietzins. -/
  hauptmietzins : Nat
  /-- Überwälzte Mietzinsbestandteile nach § 15 Abs 1 Z 2 und 3. -/
  ueberwaelzt23 : Nat
  /-- Überwälzte Bestandteile nach § 15 Abs 1 Z 4 und Umsatzsteuer. -/
  ueberwaelzt4UndUst : Nat
  /-- Angemessen zu berücksichtigende Verbesserungsaufwendungen des Untervermieters (von objektivem Nutzen). -/
  verbesserung : Nat

/-- § 26 Abs 1 Satz 1 und 2, Abs 2: Der Untermietzins darf den Hauptmietzins (bei Teil: den Teilbetrag) um nicht
    mehr als 50 vH übersteigen; dazu kommen die überwälzten Bestandteile und die angemessen berücksichtigten
    Verbesserungsaufwendungen. Betrag in Cent (der Zuschlag von 50 vH abgerundet).
    @key p26/abs1/satz1 p26/abs1/satz2 p26/abs2 -/
def hoechstUnbefristet (u : Umfang) (z : Untermietzins) : Nat :=
  let basis := match u with
    | .ganz => z.hauptmietzins
    | .teil t => t
  basis + basis / 2 + z.verbesserung + z.ueberwaelzt23 + z.ueberwaelzt4UndUst

/-- § 26 Abs 3 Satz 1: Bei befristetem Untermietvertrag vermindert sich der Höchstbetrag um 25 vH, ausgenommen die
    überwälzten Bestandteile nach § 15 Abs 1 Z 2 und 3. Dem Wortlaut nach werden also auch Z 4 und die Umsatzsteuer
    gemindert. Der geminderte Teil wird auf 75 vH abgerundet.
    @key p26/abs3 -/
def hoechstBefristet (u : Umfang) (z : Untermietzins) : Nat :=
  let basis := match u with
    | .ganz => z.hauptmietzins
    | .teil t => t
  let minderbar := basis + basis / 2 + z.verbesserung + z.ueberwaelzt4UndUst
  minderbar * 75 / 100 + z.ueberwaelzt23

/-- § 26 Abs 3 Satz 2: Wird der befristete Vertrag in einen unbefristeten umgewandelt, gilt die Minderung ab der
    Umwandlung nicht mehr, wenn sie im Untermietvertrag ziffernmäßig schriftlich ausgewiesen wurde. Ohne Ausweis
    sagt der Satz nichts (`offen`); ohne Umwandlung gilt die Minderung (`ja`).
    @key p26/abs3/satz2 -/
def minderungGilt (umgewandelt ausgewiesen : Bool) : Wertung :=
  if umgewandelt then (if ausgewiesen then .nein else .offen) else .ja

/-- § 26 Abs 4 Satz 1: Eine Vereinbarung ist insoweit unwirksam, als der vereinbarte Untermietzins den zulässigen
    Höchstbetrag überschreitet. Der unwirksame Teil in Cent.
    @key p26/abs4/satz1 -/
def unwirksamerTeil (vereinbart hoechst : Nat) : Nat := vereinbart - hoechst

/-- § 26 Abs 1 Satz 3: § 25 gilt sinngemäß für das Verhältnis zwischen Untervermieter und Untermieter.
    Kennzeichnung: Diese Definition gibt ihre Eingabe unverändert weiter; sie ist ein benannter Parameter für die
    Stelle, keine Rechenregel (die Wertung oder Tatsache liefert der Aufrufer).
    @key p26/abs1/satz3 -/
def untermieteEntgeltZulaessig : Nat → Option Nat → Wertung := entgeltZulaessig

/-- § 26 Abs 4 Satz 2 und 3: Ende der Frist zur Geltendmachung. Drei Jahre ab `fristbeginn` (den Beginn nennt der
    Satz nicht, er ist ein Parameter); bei befristetem Vertrag frühestens sechs Monate nach Auflösung oder
    Umwandlung (`ereignis`).
    @key p26/abs4/satz2 p26/abs4/satz3 -/
def fristEnde (fristbeginn : Datum) (befristet : Bool) (ereignis : Option Datum) : Datum :=
  let normal := Datum.plusJahre fristbeginn 3
  match befristet, ereignis with
  | true, some e =>
      let spaet := Datum.plusMonate e 6
      if Datum.le normal spaet then spaet else normal
  | _, _ => normal

/-- § 26 Abs 4 Satz 3: Die Verjährungsfrist beträgt bei befristeten Untermietverträgen zehn Jahre. Für
    unbefristete sagt der Satz nichts (`none`).
    @key p26/abs4/satz3 -/
def verjaehrungJahre (befristet : Bool) : Option Nat := if befristet then some 10 else none

theorem teilweise_nie_mehr_als_ganz (t h : Nat) (hh : t ≤ h) (z : Untermietzins) (hz : z.hauptmietzins = h) :
    hoechstUnbefristet (.teil t) z ≤ hoechstUnbefristet .ganz z := by
  simp [hoechstUnbefristet, hz]; omega

theorem hoechst_ganz_beispiel :
    hoechstUnbefristet .ganz ⟨1000, 100, 50, 200⟩ = 1000 + 500 + 200 + 100 + 50 := by decide

theorem hoechst_teil_beispiel :
    hoechstUnbefristet (.teil 400) ⟨1000, 100, 50, 200⟩ = 400 + 200 + 200 + 100 + 50 := by decide

theorem befristet_beispiel :
    hoechstBefristet .ganz ⟨1000, 100, 50, 200⟩ = (1000 + 500 + 200 + 50) * 75 / 100 + 100 := by decide

theorem befristet_nie_mehr (u : Umfang) (z : Untermietzins) :
    hoechstBefristet u z ≤ hoechstUnbefristet u z := by
  unfold hoechstBefristet hoechstUnbefristet
  split <;> dsimp only <;> omega


theorem minderung_faelle :
    minderungGilt false false = .ja ∧ minderungGilt true true = .nein ∧ minderungGilt true false = .offen := by
  decide

theorem unwirksam_grenzfaelle :
    unwirksamerTeil 1500 1500 = 0 ∧ unwirksamerTeil 1501 1500 = 1 ∧ unwirksamerTeil 1000 1500 = 0 := by decide

theorem untermiete_wie_hauptmiete (v : Nat) (h : Option Nat) :
    untermieteEntgeltZulaessig v h = entgeltZulaessig v h := rfl

theorem frist_drei_jahre :
    fristEnde ⟨2024, 5, 10⟩ false none = ⟨2027, 5, 10⟩ ∧
    fristEnde ⟨2024, 5, 10⟩ true none = ⟨2027, 5, 10⟩ ∧
    fristEnde ⟨2024, 5, 10⟩ false (some ⟨2030, 1, 1⟩) = ⟨2027, 5, 10⟩ := by decide +kernel

theorem frist_befristet_spaeter :
    fristEnde ⟨2024, 5, 10⟩ true (some ⟨2027, 4, 1⟩) = ⟨2027, 10, 1⟩ ∧
    fristEnde ⟨2024, 5, 10⟩ true (some ⟨2026, 1, 1⟩) = ⟨2027, 5, 10⟩ := by decide +kernel

theorem verjaehrung_faelle : verjaehrungJahre true = some 10 ∧ verjaehrungJahre false = none := by decide

theorem antragsberechtigt_je_antragsteller :
    antragsberechtigt .vermieter = .ja ∧ antragsberechtigt .gemeinde = .ja ∧
    antragsberechtigt .verwalterNachParagraph6 = .ja ∧ antragsberechtigt .hauptmieter = .offen := by decide

theorem neuberechnung_je_antragsteller :
    neuberechnungAntragsberechtigt .vermieter = .ja ∧ neuberechnungAntragsberechtigt .verwalterNachParagraph6 = .ja ∧
    neuberechnungAntragsberechtigt .hauptmieter = .ja ∧ neuberechnungAntragsberechtigt .gemeinde = .offen := by decide
