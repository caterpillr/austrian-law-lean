import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MRG.Anwendungsbereich

/-!
# Haupt- und Untermiete (§§ 2, 4, 5, 6, 7, 8 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): § 2 (`NOR40273693`), § 4 (`NOR12037205`), § 5 (`NOR12037206`), § 6 (`NOR40080529`), § 7 (`NOR12032498`), § 8 (`NOR40167128`).

Zitate:
* **§ 2 MRG:**
  * § 2 Abs 1 Satz 1: „Hauptmiete liegt vor, wenn der Mietvertrag mit dem Eigentümer oder dem dinglich oder obligatorisch berechtigten Fruchtnießer der Liegenschaft oder mit dem Mieter oder Pächter eines ganzen Hauses geschlossen wird.“
  * § 2 Abs 1 Satz 2: „Steht der Mietgegenstand im Wohnungseigentum, so wird Hauptmiete durch den Mietvertrag mit dem Wohnungseigentümer oder dem dinglich oder obligatorisch berechtigten Fruchtnießer des Wohnungseigentumsobjekts begründet.“
  * § 2 Abs 1 Satz 3: „Wenn am Mietgegenstand Wohnungseigentum erst begründet werden soll, kommt durch den mit dem Wohnungseigentumsbewerber geschlossenen Mietvertrag Hauptmiete mit dem Eigentümer oder den Eigentümern der Liegenschaft zustande, doch geht mit der Begründung von Wohnungseigentum am Mietgegenstand die Rechtsstellung des Vermieters auf den Wohnungseigentümer über.“
  * § 2 Abs 1 Satz 4: „An den wirksam geschlossenen Hauptmietvertrag sind ab der Übergabe des Mietgegenstandes an den Hauptmieter die Rechtsnachfolger des Vermieters auch dann gebunden, wenn der Vertrag nicht in die öffentlichen Bücher eingetragen ist.“
  * § 2 Abs 1 Satz 5: „Enthält ein Hauptmietvertrag Nebenabreden ungewöhnlichen Inhalts, so ist der Rechtsnachfolger des Vermieters an diese Nebenabreden nur gebunden, wenn er sie kannte oder kennen mußte.“
  * § 2 Abs 1 Satz 6: „Soweit das Mietverhältnis zwischen dem Mieter oder Pächter eines ganzen Hauses und dessen Vermieter aufgelöst wird, tritt der Vermieter in den Hauptmietvertrag zwischen dem Mieter oder Pächter des ganzen Hauses und dessen Mieter ein.“
  * § 2 Abs 2 Satz 1: „Untermiete liegt vor, wenn der Mietvertrag mit einer Person geschlossen wird, die in Abs. 1 nicht genannt ist.“
  * § 2 Abs 2 Satz 2: „Wird das Benützungsrecht des Untervermieters aufgelöst, so hat der Untervermieter den Untermieter hievon unverzüglich in Kenntnis zu setzen.“
  * § 2 Abs 3 Satz 1: „Besteht bei Überlegung aller Umstände kein vernünftiger Grund daran zu zweifeln, daß ein Hauptmietvertrag nur zur Untervermietung durch den Hauptmieter und zur Umgehung der einem Hauptmieter nach diesem Bundesgesetz zustehenden Rechte geschlossen wurde, so kann der Mieter, mit dem der Untermietvertrag geschlossen wurde, begehren, als Hauptmieter des Mietgegenstands mit den sich aus diesem Bundesgesetz ergebenden Rechten und Pflichten anerkannt zu werden.“
  * § 2 Abs 3 Satz 2: „Liegen konkrete Anhaltspunkte für eine solche Umgehungshandlung vor – dies ist insbesondere dann der Fall, wenn der Hauptmieter mehr als eine Wohnung im selben Gebäude zur Gänze untervermietet oder bei Vorliegen eines befristeten Hauptmietvertrags die Wohnung zur Gänze untervermietet –, so obliegt es dem Antragsgegner, das Fehlen der Umgehungsabsicht zu beweisen.“
* **§ 4 MRG:**
  * § 4 Abs 1: „Der Vermieter hat nützliche Verbesserungen des Hauses oder einzelner Mietgegenstände nach Maßgabe der rechtlichen, wirtschaftlichen und technischen Gegebenheiten und Möglichkeiten durchzuführen, soweit dies im Hinblick auf den allgemeinen Erhaltungszustand des Hauses zweckmäßig ist; hiebei ist nützlichen Verbesserungen des Hauses gegenüber nützlichen Verbesserungen einzelner Mietgegenstände der Vorrang einzuräumen.“
  * § 4 Abs 2 Satz 1: „Unter den Voraussetzungen des Abs. 1 sind nützliche Verbesserungen:“
  * § 4 Abs 2 Z 1: „die den Erfordernissen der Haushaltsführung der Bewohner dienende Neuerrichtung oder Umgestaltung von Wasserleitungs-, Lichtleitungs-, Gasleitungs-, Beheizungs- (einschließlich von zentralen Wärmeversorgungsanlagen), Kanalisations- und sanitären Anlagen in normaler Ausstattung,“
  * § 4 Abs 2 Z 2: „die Errichtung oder Ausgestaltung von der gemeinsamen Benützung der Bewohner dienenden, einer zeitgemäßen Wohnkultur entsprechenden sonstigen Anlagen in normaler Ausstattung, wie etwa von Personenaufzügen, zentralen Waschküchen oder Schutzräumen vom Typ Grundschutz,“
  * § 4 Abs 2 Z 3: „Maßnahmen, die eine dem jeweiligen Stand der Technik entsprechende Erhöhung der Schalldämmung bewirken, wie die Verbesserung der Schalldämmung von Fenstern, Außentüren, Außenwänden, Dächern, Kellerdecken und obersten Geschoßdecken,“
  * § 4 Abs 2 Z 3a: „die Errichtung einer Anlage, die den Anschluß des Hauses (samt den einzelnen Mietgegenständen) an eine Einrichtung zur Fernwärmeversorgung bewirkt;“
  * § 4 Abs 2 Z 4: „die Installation einer Wasserentnahmestelle oder eines Klosettes im Inneren eines Mietgegenstandes,“
  * § 4 Abs 2 Z 5: „die bautechnische Umgestaltung eines Mietgegenstandes, im besonderen einer Mietwohnung der Ausstattungskategorie D oder C in eine Mietwohnung der Ausstattungskategorie C, B oder A.“
  * § 4 Abs 3 Satz 1: „Nützliche Verbesserungen sind vom Vermieter durchzuführen“
  * § 4 Abs 3 Z 1: „wenn und soweit die Kosten aus den in den vorausgegangenen zehn Kalenderjahren erzielten Mietzinsreserven einschließlich der Zuschüsse, die zur Finanzierung der nützlichen Verbesserung gewährt werden, gedeckt werden können und Erhaltungsarbeiten nicht erforderlich sind oder sichergestellt ist, daß hiemit auch die erforderlichen Erhaltungsarbeiten in einem Zug durchgeführt werden, oder“
  * § 4 Abs 3 Z 2: „wenn und soweit sich der Vermieter und die Mehrheit der Mieter – berechnet nach der Anzahl der im Zeitpunkt der Vereinbarung vermieteten Mietgegenstände – des Hauses über ihre Durchführung und die Finanzierung des durch die in den vorausgegangenen zehn Kalenderjahren erzielten Mietzinsreserven nicht gedeckten Teiles der Kosten schriftlich einigen sowie überdies sichergestellt ist, daß die übrigen Mieter des Hauses durch die Verbesserungsarbeiten finanziell nicht belastet und auch sonst nicht übermäßig beeinträchtigt werden.“
  * § 4 Abs 4: „Nützliche Verbesserungen im Inneren eines Mietgegenstandes bedürfen der Zustimmung des Hauptmieters; es gilt jedoch § 30 Abs. 2 Z 16, sofern der Hauptmieter einer mangelhaft ausgestatteten Wohnung im Sinn des § 3 Z 10 des Stadterneuerungsgesetzes, die zur Anhebung des Standards nach Abs. 2 Z 4 geeignet ist, das vom Vermieter gestellte Anbot, die zur Abwendung eines Enteignungsantrags nach § 14 des Stadterneuerungsgesetzes erforderlichen bautechnischen Maßnahmen gegen Entrichtung des für die so verbesserte Wohnung nach § 15a Abs. 3 Z 3 berechneten Hauptmietzinses durchzuführen, ablehnt und auch nicht bereit ist, diese bautechnischen Maßnahmen selbst durchzuführen.“
  * § 4 Abs 5: „Auf Antrag auch nur eines Mieters hat der Vermieter im Miethaus einen dem Stand der Technik entsprechenden Behindertenaufzug zu errichten, wenn und soweit eine solche Maßnahme bei billiger Abwägung aller Interessen dem Vermieter auch zumutbar ist; die Kosten der Herstellung und Erhaltung dieser Anlage hat der Mieter, der den Antrag gestellt hat, dem Vermieter zu ersetzen.“
* **§ 5 MRG:**
  * § 5 Abs 1: „Als nützliche Verbesserung gilt auch die Vereinigung und bautechnische Umgestaltung zweier oder mehrerer Wohnungen, im besonderen von Mietwohnungen der Ausstattungskategorie D oder C in eine oder mehrere Mietwohnungen der Ausstattungskategorie C, B oder A.“
  * § 5 Abs 2 Satz 1: „Wird eine Wohnung der Ausstattungskategorie D durch Beendigung des Mietverhältnisses frei und ist es baurechtlich zulässig und bautechnisch möglich und zweckmäßig, diese Wohnung mit einer Nachbarwohnung der Ausstattungskategorie D zu einer Wohnung der Ausstattungskategorie C mit einer Nutzfläche bis zu 90 m […] zu vereinigen und umzugestalten, so hat der Vermieter die frei gewordene Wohnung vor der Vermietung an einen Dritten dem Hauptmieter einer zur Anhebung des Standards geeigneten Nachbarwohnung der Ausstattungskategorie D zur Zumietung und Umgestaltung in eine Wohnung der Ausstattungskategorie C gegen Entrichtung des für die so vergrößerte Wohnung nach § 15a Abs. 3 Z 3 berechenbaren Hauptmietzinses anzubieten, es sei denn, daß der Vermieter die durch Beendigung des Mietverhältnisses frei gewordene Wohnung der Ausstattungskategorie D durch sonstige bautechnische Maßnahmen (§ 4 Abs. 2 Z 4 oder 5) in eine Wohnung der Ausstattungskategorie C verbessert.“
  * § 5 Abs 2 Satz 2: „Zur Abgabe des Anbots genügt die Absendung eines eingeschriebenen Briefes.“
  * § 5 Abs 2 Satz 3: „Der Hauptmieter der Nachbarwohnung muß das vom Vermieter gestellte Anbot binnen 30 Tagen annehmen, widrigenfalls sein Recht auf Zumietung erloschen ist.“
  * § 5 Abs 3: „Hat der Vermieter eine durch Beendigung des Mietverhältnisses frei gewordene Wohnung der Ausstattungskategorie D allen hiefür in Betracht kommenden Hauptmietern der Nachbarwohnungen der Ausstattungskategorie D im Sinn des Abs. 2 erfolglos zur Zumietung und Umgestaltung angeboten, so kann der Vermieter die frei gewordene Wohnung der Ausstattungskategorie D an einen Dritten vermieten; mit diesem Hauptmieter darf vereinbart werden, daß sich der Hauptmieter im Fall des Freiwerdens einer zur Anhebung des Standards geeigneten Nachbarwohnung der Ausstattungskategorie D zur Zumietung und Umgestaltung in eine Wohnung der Ausstattungskategorie C gegen Entrichtung des für die so vergrößerte Wohnung nach § 15a Abs. 3 Z 3 berechenbaren Hauptmietzinses verpflichtet und daß für den Fall, in dem er dieser Pflicht nicht nachkommen sollte, das Freiwerden einer solchen Nachbarwohnung der Ausstattungskategorie D einen Kündigungsgrund darstellt, der im Sinn des § 30 Abs. 2 Z 13 als wichtig und bedeutsam anzusehen ist.“
* **§ 6 MRG:**
  * § 6 Abs 1 Satz 1: „Unterläßt der Vermieter durchzuführende Erhaltungs- oder Verbesserungsarbeiten, so hat ihm das Gericht (die Gemeinde, § 39) auf Antrag die Vornahme der Arbeiten binnen angemessener, ein Jahr nicht übersteigender Frist aufzutragen.“
  * § 6 Abs 1 Satz 2: „Sind darunter Arbeiten, die nach § 3 Abs. 3 Z 2 lit. a bis c vorweg durchzuführen sind, so ist die Durchführung dieser Arbeiten vorweg aufzutragen; hinsichtlich solcher Arbeiten gilt Abs. 4 nicht.“
  * § 6 Abs 1 Satz 3: „Zur Antragstellung sind berechtigt“
  * § 6 Abs 1 Z 1: „die Gemeinde, in der das Haus gelegen ist, im eigenen Wirkungsbereich und jeder Hauptmieter des Hauses hinsichtlich der im § 3 Abs. 2 Z 1 bis 4 und 6 genannten Erhaltungsarbeiten,“
  * § 6 Abs 1 Z 2: „die Mehrheit der Hauptmieter – berechnet nach der Anzahl der Mietgegenstände – des Hauses hinsichtlich der im § 3 Abs. 2 Z 5 genannten Erhaltungsarbeiten und der nützlichen Verbesserungen nach Maßgabe des § 4 Abs. 1 und 2.“
  * § 6 Abs 1a: „Dem Vermieter können Erhaltungsarbeiten zur Beseitigung einer erheblichen Gesundheitsgefährdung im Sinn des § 3 Abs. 1 und Abs. 2 Z 2 nur aufgetragen werden, wenn sich die Gesundheitsgefährdung nicht durch andere, den Bewohnern des Hauses zumutbare Maßnahmen abwenden lässt.“
  * § 6 Abs 2 Satz 1: „Der in Rechtskraft erwachsene Auftrag zur Durchführung von Erhaltungs- oder Verbesserungsarbeiten nach Abs. 1 ist ein Exekutionstitel, der nach dem fruchtlosen Ablauf der zur Vornahme der Arbeiten bestimmten Frist jeden Mieter des Hauses und die Gemeinde im eigenen Wirkungsbereich als betreibende Partei zum Antrag berechtigt, zum Zweck der Durchführung der aufgetragenen Arbeiten, der Aufnahme und Tilgung des erforderlichen Kapitals und der ordnungsgemäßen Erhaltung und Verwaltung des Hauses bis zur Tilgung des Kapitals für das Haus einen Verwalter zu bestellen.“
  * § 6 Abs 2 Satz 2: „Zum Verwalter können, wenn sie sich dazu bereit erklären, bestellt werden: die Gemeinde, ein von der Gemeinde vorgeschlagener oder ein hiezu sonst geeigneter Dritter.“
  * § 6 Abs 2 Satz 3: „Der bestellte Verwalter ist im besonderen befugt, zur Finanzierung der aufgetragenen Arbeiten namens des Vermieters ein auf inländische Währung lautendes Hypothekardarlehen gegen angemessene Verzinsung und Abtretung der Hauptmietzinse aufzunehmen, die Übernahme einer Bürgschaft durch eine Gebietskörperschaft, anzustreben, die erforderlichen Urkunden zu fertigen und die grundbücherliche Sicherstellung auf der Liegenschaft, an der die Arbeit vorgenommen werden soll, durchzuführen.“
  * § 6 Abs 2 Satz 4: „Auf Antrag ist ihm auch die Befugnis zur Verwaltung der in den vorausgegangenen zehn Kalenderjahren erzielten Mietzinsreserven zu erteilen und demjenigen, der über diese Mietzinsreserven verfügt, aufzutragen, diese Mietzinsreserven binnen 14 Tagen bei Exekution an den bestellten Verwalter herauszugeben.“
  * § 6 Abs 2 Satz 5: „Im übrigen sind hierauf die §§ 98, 99, 103, 108 – 121, 130 und 132 der Exekutionsordnung sinngemäß anzuwenden.“
  * § 6 Abs 2 Satz 6: „Über den Exekutionsantrag entscheidet das im § 37 Abs. 1 bestimmte Bezirksgericht im Verfahren außer Streitsachen, es sei denn, daß für das Haus bereits eine Zwangsverwaltung nach §§ 97 ff. der Exekutionsordnung anhängig ist.“
  * § 6 Abs 2 Satz 7: „Ist für das Haus bereits ein Zwangsverwalter nach §§ 97 ff. der Exekutionsordnung bestellt, so hat das Exekutionsgericht dem bestellten Zwangsverwalter aufzutragen, die aufgetragenen Arbeiten vordringlich durchzuführen, und ihm die vorstehend genannten Ermächtigungen zu erteilen.“
  * § 6 Abs 3 Satz 1: „Die Zwangsverwaltung nach Abs. 2 ist nach Einvernehmung der Parteien einzustellen, wenn“
  * § 6 Abs 3 Z 1: „die aufgetragenen Arbeiten durchgeführt und das hiezu aufgenommene Kapital getilgt ist,“
  * § 6 Abs 3 Z 2: „sich erweist, daß die aufgetragenen Arbeiten wegen mangelnder Finanzierbarkeit oder aus sonst unüberwindbaren Hindernissen nicht durchgeführt werden können,“
  * § 6 Abs 3 Z 3: „der verpflichtete Vermieter vor der Aufnahme des zur Finanzierung der aufgetragenen Arbeiten erforderlichen Kapitals und der Inangriffnahme der Arbeiten durch den Zwangsverwalter erweist, daß er die aufgetragenen Arbeiten selbst durchführen und finanzieren wird, oder“
  * § 6 Abs 3 Z 4: „nach der Durchführung der aufgetragenen Arbeiten und Aufnahme des erforderlichen Kapitals durch den Zwangsverwalter der Kreditgeber und, falls eine Gebietskörperschaft die Bürgschaft übernommen hat, diese zustimmen.“
  * § 6 Abs 4 Satz 1: „Ist zur Finanzierung der Kosten einer nach Abs. 1 beantragten Erhaltungsarbeit, die nicht vorweg aufzutragen ist, die Einhebung eines erhöhten Hauptmietzinses (§§ 18, 19) erforderlich, so ist der Antrag abzuweisen, wenn die Mehrheit der Hauptmieter – berechnet nach der Anzahl der im Zeitpunkt des Widerspruchs vermieteten Mietgegenstände – des Hauses und der Vermieter der Vornahme der beantragten Arbeit widersprechen.“
  * § 6 Abs 4 Satz 2: „Wird ein solcher Widerspruch nicht erhoben, so hat in diesem Fall sowie auch dann, wenn der Vermieter neben der beantragten Erhaltungsarbeit, die nicht vorweg aufzutragen ist, noch andere unmittelbar heranstehende Erhaltungsarbeiten durchführen will, zu deren Finanzierung die Einhebung eines erhöhten Hauptmietzinses (§§ 18, 19) erforderlich ist, das Gericht (die Gemeinde, § 39) auf Antrag des Vermieters, des von ihm oder des nach Abs. 2 bestellten Verwalters mit der Entscheidung nach Abs. 1 auch die Entscheidung über die Bewilligung zur Einhebung eines erhöhten Hauptmietzinses (§§ 18, 19) zu verbinden.“
* **§ 7 MRG:**
  * § 7 Abs 1 Satz 1: „Wird ein Mietgegenstand durch Zufall zur Gänze oder zum Teil unbrauchbar, so ist der Vermieter zur baurechtlich zulässigen und bautechnisch möglichen Wiederherstellung des Mietgegenstandes in dem Maß verpflichtet, als die Leistungen aus einer bestehenden Versicherung ausreichen.“
  * § 7 Abs 1 Satz 2: „Im übrigen gilt der § 1104 des allgemeinen bürgerlichen Gesetzbuchs.“
  * § 7 Abs 2 Satz 1: „Zur Durchsetzung des Anspruchs auf Wiederherstellung gilt der § 6.“
  * § 7 Abs 2 Satz 2: „Zur Antragstellung sind die Gemeinde im eigenen Wirkungsbereich und jeder Mieter berechtigt, dessen Mietgegenstand unbrauchbar geworden ist.“
* **§ 8 MRG:**
  * § 8 Abs 1 Satz 1: „Der Hauptmieter ist berechtigt, den Mietgegenstand dem Vertrag gemäß zu gebrauchen und zu benützen.“
  * § 8 Abs 1 Satz 2: „Er hat den Mietgegenstand und die für den Mietgegenstand bestimmten Einrichtungen, wie im besonderen die Lichtleitungs-, Gasleitungs-, Wasserleitungs-, Beheizungs- (einschließlich von zentralen Wärmeversorgungsanlagen) und sanitären Anlagen so zu warten und, soweit es sich nicht um die Behebung von ernsten Schäden des Hauses oder um die Beseitigung einer erheblichen Gesundheitsgefährdung handelt, so instand zu halten, daß dem Vermieter und den anderen Mietern des Hauses kein Nachteil erwächst.“
  * § 8 Abs 1 Satz 3: „Wird die Behebung von ernsten Schäden des Hauses nötig, so ist der Hauptmieter bei sonstigem Schadenersatz verpflichtet, dem Vermieter ohne Verzug Anzeige zu machen.“
  * § 8 Abs 2 Satz 1: „Der Hauptmieter hat das Betreten des Mietgegenstandes durch den Vermieter oder die von diesem beauftragten Personen aus wichtigen Gründen zu gestatten, wobei die berechtigten Interessen des Mieters nach Maßgabe der Wichtigkeit des Grundes angemessen zu berücksichtigen sind; er hat die vorübergehende Benützung und die Veränderung seines Mietgegenstandes bei Vorliegen der folgenden Voraussetzungen zuzulassen:“
  * § 8 Abs 2 Z 1: „wenn und soweit ein solcher Eingriff in das Mietrecht zur Durchführung von Erhaltungs- oder Verbesserungsarbeiten an allgemeinen Teilen des Miethauses oder zur Behebung ernster Schäden des Hauses oder zur Erhaltung einer mitvermieteten Heiztherme, eines mitvermieteten Warmwasserboilers oder eines sonstigen mitvermieteten Wärmebereitungsgeräts in seinem oder in einem anderen Mietgegenstand notwendig oder zweckmäßig ist;“
  * § 8 Abs 2 Z 2: „wenn und soweit ein solcher Eingriff in das Mietrecht zur Beseitigung einer von seinem oder einem anderen Mietgegenstand ausgehenden erheblichen Gesundheitsgefährdung oder zur Durchführung von Veränderungen (Verbesserungen) in einem anderen Mietgegenstand notwendig, zweckmäßig und bei billiger Abwägung aller Interessen auch zumutbar ist; die Zumutbarkeit ist im besonderen anzunehmen, wenn die Beseitigungsmaßnahme oder die Veränderung keine wesentliche oder dauernde Beeinträchtigung des Mietrechts zur Folge hat.“
  * § 8 Abs 3: „Alle Erhaltungs-, Verbesserungs-, Änderungs- und Errichtungsarbeiten, die ein Mieter hienach zuzulassen hat, sind so durchzuführen, daß eine möglichste Schonung des Mietrechts des betroffenen Mieters gewährleistet ist; für wesentliche Beeinträchtigungen hat der Vermieter, sofern aber die Arbeiten ein Mieter durchführt, dieser Mieter den Mieter, der hiedurch in seinen Rechten beeinträchtigt wird, angemessen zu entschädigen, wobei im Fall eines zumindest grob fahrlässigen Verstoßes gegen die Pflicht zur möglichsten Schonung des Mietrechts auch auf erlittenes Ungemach Bedacht zu nehmen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 2 (128 Treffer), § 4 (20 Treffer), § 5 (16 Treffer), § 6 (55 Treffer), § 7 (8 Treffer), § 8 (102 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 2, OGH **RS0021130** (`ECLI:AT:OGH0002:1991:RS0021130`, 2Ob527/91; 1Ob512/93; 1Ob620/93; 5Ob202/09f; 5Ob80/21g; 3Ob98/23t; 5Ob46/26i; 2026-07-30): »§ 2 Abs 1 Satz 2 und 3 MRG entspricht in den Voraussetzungen dem § 1120 ABGB.«
* § 2, OGH **RS0069660** (`ECLI:AT:OGH0002:1989:RS0069660`, 5Ob117/89; 3Ob552/91; 8Ob511/91 (8Ob512/91); 5Ob103/93; 5Ob59/94; 5Ob110/94 (5Ob111/94-5Ob124/94); 5Ob81/95; 3Ob4/95; 5Ob2078/96s; 4Ob2069/96k; 1Ob2058/96w; 1Ob2122/96g; 7Ob2070/96d; 5Ob2034/96w; 5Ob420/97v; 5Ob56/98s; 5Ob75/06z; 5Ob170/19i; 5Ob15/22z; 5Ob231/22i; 5Ob61/25v; 5Ob148/25p; 2025-10-30): »Materiellrechtliche Voraussetzung des Anspruches auf Anerkennung als Hauptmieter nach § 2 Abs 3 MRG ist das Vorliegen eines Umgehungsgeschäftes, dass nämlich der Hauptmietvertrag nur zur Untervermietung durch den Hauptmieter und zur Umgehung der dem Hauptmieter nach dem MRG zustehenden Rechte geschlossen worden ist.«
* § 2, OGH **RS0069854** (`ECLI:AT:OGH0002:1994:RS0069854`, 5Ob59/94; 5Ob75/06z; 5Ob170/19i; 5Ob15/22z; 5Ob231/22i; 5Ob61/25v; 5Ob148/25p; 2025-10-30): »Der Feststellungsanspruch nach § 2 Abs 3 MRG setzt nicht das Vorliegen eines Scheingeschäftes, sondern eines Umgehungsgeschäftes voraus. Es kommt daher nicht darauf an, ob die Parteien des Hauptmietvertrages zum Schein tätig wurden, dh das Erklärte tatsächlich nicht wollten, sondern ob sie mit der in § 2 Abs 3 MRG beschriebenen Umgehungsabsicht handelten, dh das Erklärte wirklich wollten, um durch die Art der Gestaltung des Rechtsgeschäftes die Anwendung bestimmter mietrechtsgesetzlicher Regelungen zu vermeiden.«
* § 2, OGH **RS0069728** (`ECLI:AT:OGH0002:1992:RS0069728`, 5Ob68/92; 5Ob103/93; 5Ob2034/96w; 5Ob2377/96m; 5Ob216/02d; 5Ob94/03i; 5Ob75/06z; 5Ob170/19i; 5Ob15/22z; 5Ob231/22i; 5Ob61/25v; 5Ob148/25p; 2025-10-30): »Die Textierung des § 2 Abs 3 MRG ist so zu verstehen, daß der Antragsteller das Vorliegen der Voraussetzungen für die Anerkennung als Hauptmieter zu beweisen hat, die Gegner aber - wenn der Antragsteller seiner Beweispflicht in dem zumutbaren Ausmaß nachgekommen ist - die allein in ihrer Sphäre liegenden Umstände darzutun und offenzulegen haben, die den erbrachten Nachweis entkräften.«
* § 2, OGH **RS0069531** (`ECLI:AT:OGH0002:1986:RS0069531`, 2Ob594/86; 7Ob637/87; 6Ob571/88; 8Ob531/93; 2Ob586/94; 7Ob171/07h; 5Ob102/09z; 3Ob244/10v; 6Ob127/14s; 3Ob116/17f; 3Ob139/25z; 2025-10-28): »Die Nebenabreden der Einräumung der Befugnis zur gänzlichen Untervermietung und der Weitergabe des Mietobjektes sind nicht ungewöhnlich.«
* § 2, OGH **RS0135555** (`ECLI:AT:OGH0002:2025:RS0135555`, 3Ob87/25b; 2025-09-24): »Unter „Auflösung“ iSd § 2 Abs 1 letzter Satz MRG ist jede Form der Beendigung des Mietvertrags zwischen dem Generalbestandnehmer und seinem Bestandgeber zu verstehen.«
* § 2, OGH **RS0018108** (`ECLI:AT:OGH0002:1987:RS0018108`, 5Ob159/86; 5Ob66/88; 5Ob98/95; 5Ob2076/96x; 5Ob2099/96d; 5Ob61/25v; 2025-09-23): »Die von § 2 Abs 3 MRG geforderte Umgehungsabsicht fehlt, wenn der bloß zum Zweck der Untervermietung geschlossene Hauptmietvertrag nicht nur der Umgehung der Mietzinsbeschränkungen und Kündigungsbeschränkungen, sondern auch dazu dienen soll, es dem Hauptmieter zu ermöglichen, durch die Untervermietung der im Standard gehobenen Wohnung das für diese Standardanhebung von ihm aufgewendete Kapital samt angemessener Verzinsung und angemessenem Gewinn während der Bestanddauer der Standardanhebung wieder hereinzubringen (ohne daß der Hauseigentümer mehr als den Kategoriemietzins erhält).«
* § 5, OGH **RS0110050** (`ECLI:AT:OGH0002:1998:RS0110050`, 5Ob138/98z; 1998-05-26): »Das Kriterium der Zweckmäßigkeit gebietet eine Prüfung der Wirtschaftlichkeit der Wohnungszusammenlegung und der Zumutbarkeit unter dem Aspekt einer sinnvollen Nutzung des Hauses.«
* § 5, OGH **RS0069266** (`ECLI:AT:OGH0002:1990:RS0069266`, 5Ob64/90; 3Ob75/92; 5Ob266/97x; 1997-07-08): »Die Anbotspflicht des Vermieters nach § 5 Abs 2 MRG entsteht erst dann, wenn ein - zweckmäßigerweise bedingt geschlossener - Mietvertrag mit einem Dritten oder doch ein bindendes Angebot eines Dritten, die freigewordene Wohnung zu mieten, vorliegt und der Wille des Vermieters, den Vertrag zu schließen, manifestiert ist.«
* § 6, OGH **RS0126324** (`ECLI:AT:OGH0002:2010:RS0126324`, 5Ob173/10t; 5Ob175/10m; 5Ob174/10i; 5Ob88/14y; 5Ob249/15a; 5Ob58/23z; 2023-10-24): »Bei dem in § 6 Abs 1a MRG idF WRN 2006 positivierten Gedanken der Zumutbarkeit von Maßnahmen zur Abwendung der erheblichen Gesundheitsgefährdung geht es nicht um den Aufwand der Maßnahme selbst, sondern darum, dass andere Maßnahmen, die den Bewohnern des Hauses zumutbar sind, die Gesundheitsgefährdung abwenden können, also um effektive Alternativmaßnahmen.«
* § 7, OGH **RS0020787** (`ECLI:AT:OGH0002:1988:RS0020787`, 5Ob19/88; 1Ob64/20y; 2020-07-22): »Kann der durch Zufall unbrauchbar gewordene Mietgegenstand mangels ausreichender Versicherungsleistung nicht zur Gänze wiederhergestellt werden, so ist Teilherstellung geboten, jedoch nur insoweit, als es vom Standpunkt der Brauchbarkeit vernünftig erscheint.«

Auswahl: Von den 10 je Paragraph abgefragten Rechtssätzen (bei § 2 bis § 8 insgesamt 58 Rechtssätze) sind die oben
stehenden gelesen und eingeordnet; die übrigen wurden nur im Anfang gelesen und gestrichen, weil sie Verfahrens-, Beweis-
oder Einzelfragen betreffen, die das Modell nicht abbildet (zum Beispiel Verwalterbestellung, Eingriffshaftung, Beweis im
Einzelfall). Mehr als zehn Treffer gibt es zu § 2 (128), § 6 (55) und § 8 (102); für die Paragraphen mit höherer
Trefferzahl wurden nur die ersten zehn abgefragt.

## Spannungen

**Wortlautfragen (keine belegte Abweichung der Rechtsprechung):**
* § 2 Abs 1 Satz 1 nennt den Eigentümer der Liegenschaft, Satz 2 für Wohnungseigentum den Wohnungseigentümer. Ob der
  Miteigentümer, der nicht Wohnungseigentümer des Mietgegenstands ist, Hauptvermieter sein kann, sagt der Wortlaut nicht;
  `MRG.HauptUntermiete.hauptmiete` liefert dort `offen` (`offen_bei_wohnungseigentum`).
* § 2 Abs 3 Satz 2 nennt zwei Fälle konkreter Anhaltspunkte „insbesondere“. Das Modell macht daraus keine abschließende
  Liste: alle übrigen Anhaltspunkte laufen als Wertung ein.
* § 6 Abs 1 Satz 3 Z 2 und Abs 4 sagen „Mehrheit“ ohne Zahl; das Modell nimmt mehr als die Hälfte an
  (`mehrheit_grenzfall`).
* § 5 Abs 2 Satz 3 nennt keinen Beginn der 30-Tage-Frist; das Modell nimmt ihn als Parameter.

## Befunde

* **Hauptmiete und Untermiete schließen sich aus:** `hauptmiete_gdw_nicht_untermiete`, `andere_ist_untermiete`.
* **Die beiden genannten Anhaltspunkte kehren die Beweislast um:** Ein Hauptmieter, der mehr als eine Wohnung im
  selben Gebäude zur Gänze untervermietet, oder bei befristetem Hauptmietvertrag die Wohnung zur Gänze untervermietet,
  muss das Fehlen der Umgehungsabsicht beweisen (`genannte_faelle_beweislast_antragsgegner`); sonst bleibt die Lage
  nach der Rechtsprechung beim Antragsteller (RS0069728, `beweislast_antragsteller_und_offen`).
* **Verbesserungspflicht (§ 4 Abs 3):** Die Pflicht besteht, wenn die Kosten aus den Mietzinsreserven gedeckt sind
  (Kosten gleich Reserve genügt: `deckung_grenzfall`) oder sich Vermieter und Mehrheit der Mieter einigen; Gleichstand ist
  keine Mehrheit (`mehrheit_grenzfall`, `deckung_genuegt`, `ohne_deckung_ohne_mehrheit_keine_pflicht`).
* **Anbotspflicht (§ 5 Abs 2):** bis 90 m2 vereinigter Nutzfläche, nicht darüber (`anbotspflicht_grenzfaelle`); 30 Tage
  Annahmefrist mit beidseitigem Grenzfall (`annahmefrist_grenzfall`); vor dem erfolglosen Anbot an alle keine freie
  Vermietung (`anbot_vor_vermietung`, `nach_erfolglosem_anbot_frei`).
* **Antragsrecht (§ 6):** Die Gemeinde und der einzelne Hauptmieter nur für die Arbeiten nach § 3 Abs 2 Z 1 bis 4 und 6,
  für Z 5 und Verbesserungen braucht es die Mehrheit (`einzelner_hauptmieter_nur_z1`, `gemeinde_nur_z1`). Der Widerspruch
  braucht Mehrheit der Mieter und Vermieter, bei vorweg aufzutragenden Arbeiten gibt es ihn nicht
  (`widerspruch_braucht_beide`, `vorweg_nie_abgewiesen`, `widerspruch_grenzfall`).
* **Wiederherstellung (§ 7):** Die Pflicht reicht nie über die Versicherungsleistung (`pflicht_nie_ueber_versicherung`,
  `pflicht_und_rest`, `wiederherstellung_grenzfaelle`).
* **Duldung (§ 8 Abs 2):** Z 1 braucht keine Zumutbarkeit, Z 2 schon (`z1_ohne_zumutbarkeit`,
  `z2_unzumutbar_keine_duldung`, `ohne_beeintraechtigung_zumutbar`).

**Annahmen:**

* Einfache Mehrheit (mehr als die Hälfte der Mietgegenstände) für „Mehrheit“.
* Die Anwendung der Paragraphen auf einen Mietgegenstand setzt den Vollanwendungsbereich voraus
  (`MRG.HauptUntermiete.geltung`): §§ 2 bis 13 und 15 bis 28 stehen nicht in der Aufzählung des § 1 Abs 4 und 5.
* Die Wertungen (Zweckmäßigkeit, Zumutbarkeit, Umgehungsabsicht) sind Eingaben mit Voreinstellung `offen`; das Modell
  entscheidet sie nicht.

## Nicht modelliert


* @nicht-modelliert p2/abs1/satz4: Rechtsnachfolge des Vermieters: Bindung an den Hauptmietvertrag ab Übergabe ist eine Rechtsfolge ohne Frist, Zahl oder Ausnahme, die sich nicht als Prüfung abbilden lässt
* @nicht-modelliert p2/abs1/satz5: ungewöhnliche Nebenabreden binden den Rechtsnachfolger nur bei Kenntnis oder Kennenmüssen: Wertung über den Inhalt einer Vertragsklausel, ohne Rechenregel (OGH RS0069531 zu gänzlicher Untervermietung steht oben)
* @nicht-modelliert p2/abs1/satz6: Eintritt des Vermieters in den Hauptmietvertrag bei Auflösung des Hausmietverhältnisses: Rechtsnachfolge ohne Rechenregel (RS0135555: jede Beendigung)
* @nicht-modelliert p2/abs2/satz2: Pflicht des Untervermieters zur Verständigung des Untermieters „unverzüglich“: keine Frist in Tagen, keine Sanktion im Text (die Wirkung für den Räumungsschutz regelt § 34a Abs 1 Satz 2)
* @nicht-modelliert p4/abs5: Behindertenaufzug auf Antrag: Zumutbarkeit bei billiger Abwägung aller Interessen und Kostentragung durch den antragstellenden Mieter, ohne Zahl, Frist oder Ausnahme; die Abwägung ist eine Wertung ohne Rechenregel
* @nicht-modelliert p6/abs2/satz1: Exekutionstitel und Verwalterbestellung: Verfahrensrecht ohne Rechenregel (Antragsberechtigung der Mieter und der Gemeinde ist an den Fristablauf geknüpft, den das Gericht festsetzt)
* @nicht-modelliert p6/abs2/satz2: Auswahl des Verwalters: Organisationsnorm, bereite Personen, ohne Zahl oder Frist
* @nicht-modelliert p6/abs2/satz3: Befugnisse des Verwalters (Hypothekardarlehen, Bürgschaft, Sicherstellung): Ermächtigungskatalog ohne Rechenregel
* @nicht-modelliert p6/abs2/satz4: Verwaltung der Mietzinsreserven und Herausgabe binnen 14 Tagen bei Exekution: der Fristbeginn ist im Text nicht bestimmt, die Pflicht ist Verfahrensrecht
* @nicht-modelliert p6/abs2/satz5: Verweis auf Bestimmungen der Exekutionsordnung (§§ 98, 99, 103, 108 bis 121, 130, 132 EO), nicht im Modell
* @nicht-modelliert p6/abs2/satz6: Zuständigkeit des Bezirksgerichts im Außerstreitverfahren: siehe `MRG.Verfahren` (§ 37)
* @nicht-modelliert p6/abs2/satz7: Auftrag an den bereits bestellten Zwangsverwalter nach der Exekutionsordnung: Verfahrensrecht ohne Rechenregel
* @nicht-modelliert p6/abs4/satz2: Verbindung der Entscheidung über den Auftrag mit der Bewilligung eines erhöhten Hauptmietzinses auf Antrag: Verfahrensverbindung, die Voraussetzungen der Erhöhung stehen in `MRG.Hauptmietzinserhoehung` (§§ 18 ff)
* @nicht-modelliert p7/abs2/satz1: Verweis auf § 6 zur Durchsetzung des Anspruchs auf Wiederherstellung: die Auftrags- und Antragsregeln stehen in den Definitionen zu § 6
* @nicht-modelliert p8/abs1/satz1: Gebrauchsrecht des Hauptmieters „dem Vertrag gemäß“: Verweis auf den Vertragsinhalt, keine Rechenregel
* @nicht-modelliert p8/abs1/satz3: Anzeigepflicht bei ernsten Schäden „ohne Verzug“ bei sonstigem Schadenersatz: keine Frist in Tagen, keine Betragsregel

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 4, 5, 6, 7, 8 MRG (Haupt- und Untermiete, Verbesserung, Anbotspflicht, Wiederherstellung, Duldung), OGH RS0069266, RS0069531, RS0021130 | `andere_ist_untermiete`, `beweislast_antragsteller_und_offen`, `mehrheit_grenzfall`, `deckung_genuegt`, `annahmefrist_grenzfall`, `pflicht_nie_ueber_versicherung`, `ungemach_nur_bei_beidem`

namespace AustrianLawLean.MRG.HauptUntermiete

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Geltung der Vorschriften des I. und II. Hauptstücks, die weder in § 1 Abs 4 noch in Abs 5 MRG genannt
    sind (also nicht §§ 14, 16b, 29 bis 36, 45, 46, 49): sie gelten nur im Vollanwendungsbereich, im
    Anwendungsbereich einer gemeinnützigen Bauvereinigung sagt das Modell nichts (`none`, § 1 Abs 3 verweist
    auf § 20 WGG). Die Einordnung selbst liegt in `MRG.Anwendungsbereich`. -/
def geltung (b : Anwendungsbereich.Bereich) : Option Bool :=
  match b with
  | .voll => some true
  | .gemeinnuetzig => none
  | .teil => some false
  | .wirtschaftspark => some false
  | .vollausnahme => some false
  | .nichtImMRG => some false

/-! ## § 2: Hauptmiete und Untermiete -/

/-- Mit wem der Mietvertrag geschlossen wird (§ 2 Abs 1 MRG). -/
inductive Vertragspartner
  /-- Eigentümer der Liegenschaft. -/
  | liegenschaftsEigentuemer
  /-- Dinglich oder obligatorisch berechtigter Fruchtnießer der Liegenschaft. -/
  | liegenschaftsFruchtniesser
  /-- Mieter oder Pächter eines ganzen Hauses. -/
  | mieterOderPaechterGanzesHaus
  /-- Wohnungseigentümer des Mietgegenstands. -/
  | wohnungseigentuemer
  /-- Dinglich oder obligatorisch berechtigter Fruchtnießer des Wohnungseigentumsobjekts. -/
  | fruchtniesserWohnungseigentumsobjekt
  /-- Wohnungseigentumsbewerber (Wohnungseigentum soll erst begründet werden), Vermieter ist der
      Eigentümer der Liegenschaft. -/
  | wohnungseigentumsBewerber
  /-- Jede andere Person (zum Beispiel ein Hauptmieter, der weitervermietet). -/
  | andere
  deriving DecidableEq, Repr

/-- Hauptmiete im Sinn des § 2 Abs 1 MRG? Ist der Mietgegenstand im Wohnungseigentum (`imWohnungseigentum`),
    spricht Satz 2 vom Wohnungseigentümer und dem Fruchtnießer des Objekts; Satz 1 nennt dagegen den
    Eigentümer der Liegenschaft. Wie beide Sätze zusammenspielen, wenn der Eigentümer der Liegenschaft
    (Miteigentümer) nicht Wohnungseigentümer des Objekts ist, sagt der Wortlaut nicht: dort `offen`. Beim
    Wohnungseigentumsbewerber gilt Satz 3.
    @key p2/abs1/satz1-3 -/
def hauptmiete (partner : Vertragspartner) (imWohnungseigentum : Bool) : Wertung :=
  match partner, imWohnungseigentum with
  | .mieterOderPaechterGanzesHaus, _ => .ja
  | .wohnungseigentumsBewerber, _ => .ja
  | .wohnungseigentuemer, _ => .ja
  | .fruchtniesserWohnungseigentumsobjekt, _ => .ja
  | .liegenschaftsEigentuemer, false => .ja
  | .liegenschaftsFruchtniesser, false => .ja
  | .liegenschaftsEigentuemer, true => .offen
  | .liegenschaftsFruchtniesser, true => .offen
  | .andere, _ => .nein

/-- Untermiete (§ 2 Abs 2 Satz 1 MRG): der Mietvertrag wird mit einer Person geschlossen, die in Abs 1 nicht
    genannt ist, also genau dann, wenn keine Hauptmiete vorliegt.
    @key p2/abs2/satz1 -/
def untermiete (partner : Vertragspartner) (imWohnungseigentum : Bool) : Wertung :=
  Wertung.nicht (hauptmiete partner imWohnungseigentum)

/-- **Satz:** Der Eigentümer der Liegenschaft ist beim Mietgegenstand im Wohnungseigentum nicht eindeutig
    Vermieter einer Hauptmiete: der Wortlaut von Satz 1 und Satz 2 lässt es offen. -/
theorem offen_bei_wohnungseigentum :
    hauptmiete .liegenschaftsEigentuemer true = .offen ∧ untermiete .liegenschaftsEigentuemer true = .offen ∧
    hauptmiete .liegenschaftsEigentuemer false = .ja := by decide

/-- **Satz:** Hauptmiete und Untermiete schließen sich aus. -/
theorem hauptmiete_gdw_nicht_untermiete (p : Vertragspartner) (w : Bool) :
    hauptmiete p w = .ja ↔ untermiete p w = .nein := by
  cases p <;> cases w <;> decide

/-- **Satz:** Wer weitervermietet, ohne in Abs 1 genannt zu sein, ist Untervermieter, auch im
    Wohnungseigentum. -/
theorem andere_ist_untermiete (w : Bool) : untermiete .andere w = .ja := by
  cases w <;> decide

/-- Ein Fall, in dem ein Untermieter Anerkennung als Hauptmieter begehrt (§ 2 Abs 3 MRG). -/
structure Umgehungsfall where
  /-- Es besteht bei Überlegung aller Umstände kein vernünftiger Grund zu zweifeln, dass der Hauptmietvertrag
      nur zur Untervermietung und zur Umgehung der Rechte eines Hauptmieters geschlossen wurde
      (Wertung, Voreinstellung `offen`). -/
  umgehungsVertragNurZurUntervermietung : Wertung := .offen
  /-- Der Hauptmieter vermietet mehr als eine Wohnung im selben Gebäude zur Gänze unter. -/
  mehrAlsEineWohnungGanzUntervermietet : Bool
  /-- Bei befristetem Hauptmietvertrag ist die Wohnung zur Gänze untervermietet. -/
  befristetGanzUntervermietet : Bool
  /-- Sonstige konkrete Anhaltspunkte für eine Umgehungshandlung (Wertung, Voreinstellung `offen`). -/
  sonstigeAnhaltspunkte : Wertung := .offen
  deriving DecidableEq, Repr

/-- Liegen konkrete Anhaltspunkte für eine Umgehungshandlung vor? „Insbesondere“ nennt der Wortlaut die beiden
    Fälle der Tatsachenfelder; sie stehen fest und schlagen eine offene Wertung der übrigen Anhaltspunkte.
    @key p2/abs3/satz2 -/
def konkreteAnhaltspunkte (f : Umgehungsfall) : Wertung :=
  if f.mehrAlsEineWohnungGanzUntervermietet || f.befristetGanzUntervermietet then .ja
  else f.sonstigeAnhaltspunkte

/-- Wer das Fehlen oder Vorliegen der Umgehungsabsicht zu beweisen hat. -/
inductive Beweislast
  /-- Der Antragsteller beweist die Voraussetzungen (OGH RS0069728). -/
  | antragsteller
  /-- Der Antragsgegner muss das Fehlen der Umgehungsabsicht beweisen. -/
  | antragsgegner
  /-- Ob konkrete Anhaltspunkte vorliegen, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Beweislastverteilung nach § 2 Abs 3 Satz 2 MRG: bei konkreten Anhaltspunkten trifft den Antragsgegner
    die Beweislast für das Fehlen der Umgehungsabsicht, sonst bleibt es bei der Beweislast des Antragstellers
    (RS0069728; der Wortlaut sagt zum Fall ohne Anhaltspunkte nichts, die Rechtsprechung schon).
    @key p2/abs3/satz2 -/
def beweislast (f : Umgehungsfall) : Beweislast :=
  match konkreteAnhaltspunkte f with
  | .ja => .antragsgegner
  | .nein => .antragsteller
  | .offen => .offen

/-- Anspruch auf Anerkennung als Hauptmieter (§ 2 Abs 3 Satz 1 MRG): die Wertung, ob der Hauptmietvertrag nur
    zur Umgehung geschlossen wurde. Eine eigene Entscheidung trifft das Modell nicht.
    Kennzeichnung: Diese Definition gibt ihre Eingabe unverändert weiter; sie ist ein benannter Parameter für die
    Stelle, keine Rechenregel (die Wertung oder Tatsache liefert der Aufrufer).
    @key p2/abs3/satz1 -/
def anerkennungAlsHauptmieter (f : Umgehungsfall) : Wertung := f.umgehungsVertragNurZurUntervermietung

/-- **Satz:** Beide im Wortlaut genannten Fälle verlagern die Beweislast auf den Antragsgegner, gleich wie die
    übrigen Anhaltspunkte stehen. -/
theorem genannte_faelle_beweislast_antragsgegner (f : Umgehungsfall)
    (h : f.mehrAlsEineWohnungGanzUntervermietet = true ∨ f.befristetGanzUntervermietet = true) :
    beweislast f = .antragsgegner := by
  rcases h with h | h <;> simp [beweislast, konkreteAnhaltspunkte, h]

/-- **Satz:** Ohne die beiden genannten Fälle entscheidet die Wertung der übrigen Anhaltspunkte. -/
theorem ohne_genannte_faelle_entscheidet_wertung (f : Umgehungsfall)
    (h1 : f.mehrAlsEineWohnungGanzUntervermietet = false) (h2 : f.befristetGanzUntervermietet = false) :
    konkreteAnhaltspunkte f = f.sonstigeAnhaltspunkte := by
  simp [konkreteAnhaltspunkte, h1, h2]

/-- **Satz:** Gibt es keine Anhaltspunkte (festgestellt), bleibt der Antragsteller beweispflichtig; sind sie
    offen, ist auch die Beweislast offen. -/
theorem beweislast_antragsteller_und_offen :
    beweislast { mehrAlsEineWohnungGanzUntervermietet := false, befristetGanzUntervermietet := false,
                 sonstigeAnhaltspunkte := .nein } = .antragsteller ∧
    beweislast { mehrAlsEineWohnungGanzUntervermietet := false, befristetGanzUntervermietet := false } =
      .offen := by decide

/-! ## § 4: Nützliche Verbesserungen -/

/-- Die nützlichen Verbesserungen des § 4 Abs 2 Z 1 bis 5 MRG (und die Vereinigung nach § 5 Abs 1).
    @key p4/abs2 p5/abs1 -/
inductive Verbesserungsart
  /-- Z 1: Neuerrichtung oder Umgestaltung von Leitungs-, Heizungs-, Kanalisations- und sanitären Anlagen. -/
  | leitungsUndSanitaeranlagen
  /-- Z 2: Anlagen zur gemeinsamen Benützung (Personenaufzug, zentrale Waschküche, Schutzraum). -/
  | gemeinschaftsanlagen
  /-- Z 3: Erhöhung der Schalldämmung. -/
  | schalldaemmung
  /-- Z 3a: Anschluss an die Fernwärmeversorgung. -/
  | fernwaerme
  /-- Z 4: Wasserentnahmestelle oder Klosett im Inneren des Mietgegenstandes. -/
  | wasserentnahmeOderKlosett
  /-- Z 5: bautechnische Umgestaltung in eine höhere Ausstattungskategorie. -/
  | kategorieAnhebung
  /-- § 5 Abs 1: Vereinigung und Umgestaltung zweier oder mehrerer Wohnungen. -/
  | wohnungsvereinigung
  deriving DecidableEq, Repr

/-- Eine nützliche Verbesserung, die im Inneren eines Mietgegenstandes durchzuführen ist, braucht die
    Zustimmung des Hauptmieters (§ 4 Abs 4 Satz 1, Halbsatz 1). Die Fälle Z 4 und Z 5 sowie die Vereinigung
    betreffen das Innere; bei den übrigen kommt es auf den Ort der Arbeit an (`imInneren`).
    @key p4/abs4 -/
def brauchtZustimmungHauptmieter (a : Verbesserungsart) (imInneren : Bool) : Bool :=
  match a with
  | .wasserentnahmeOderKlosett => true
  | .kategorieAnhebung => true
  | .wohnungsvereinigung => true
  | _ => imInneren

/-- Mehrheit nach der Anzahl der Mietgegenstände (§ 4 Abs 3 Z 2, § 6 Abs 1 Z 2, Abs 4): mehr als die Hälfte.
    „Mehrheit“ sagt der Wortlaut ohne Zahl; das Modell nimmt die einfache Mehrheit an (mehr als die Hälfte,
    Gleichstand genügt nicht). -/
def mehrheit (dafuer gesamt : Nat) : Bool := 2 * dafuer > gesamt

/-- Die Lage für die Pflicht des Vermieters zur Durchführung nützlicher Verbesserungen (§ 4 Abs 1 und 3). -/
structure Verbesserungslage where
  /-- Die Pflicht nach Abs 1 besteht dem Grunde nach: nützliche Verbesserung im Sinn des Abs 2, nach den
      rechtlichen, wirtschaftlichen und technischen Gegebenheiten möglich und im Hinblick auf den
      allgemeinen Erhaltungszustand zweckmäßig (Wertung, Voreinstellung `offen`). -/
  voraussetzungenAbs1 : Wertung := .offen
  /-- Kosten der Verbesserung in Cent. -/
  kosten : Nat
  /-- Die in den vorausgegangenen zehn Kalenderjahren erzielten Mietzinsreserven samt Zuschüssen in Cent. -/
  mietzinsreserven : Nat
  /-- Erhaltungsarbeiten sind nicht erforderlich oder werden in einem Zug mit durchgeführt (Abs 3 Z 1). -/
  erhaltungsarbeitenGedeckt : Bool
  /-- Zahl der vermieteten Mietgegenstände des Hauses. -/
  mietgegenstaende : Nat
  /-- Zahl der Mietgegenstände, deren Mieter sich mit dem Vermieter über Durchführung und Finanzierung
      geeinigt haben. -/
  einigeMietgegenstaende : Nat
  /-- Die Einigung ist schriftlich. -/
  einigungSchriftlich : Bool
  /-- Die übrigen Mieter werden finanziell nicht belastet und nicht übermäßig beeinträchtigt (Wertung,
      Voreinstellung `offen`). -/
  uebrigeMieterGeschuetzt : Wertung := .offen

/-- Abs 3 Z 1 („wenn und soweit“): die Kosten werden aus den Mietzinsreserven samt Zuschüssen gedeckt (Grenzfall:
    Kosten gleich Reserve genügt) und die Erhaltungsarbeiten sind nicht erforderlich oder gesichert. Ist die
    Reserve null oder sind die Erhaltungsarbeiten nicht gesichert, ist die Deckung `nein`; deckt die Reserve die
    Kosten nur zum Teil, ist die Deckung `offen`: das „soweit“ gibt eine Pflicht im Umfang der Deckung, die das
    Modell nicht als Teilbetrag berechnet. -/
def deckungAusReserven (l : Verbesserungslage) : Wertung :=
  if !l.erhaltungsarbeitenGedeckt then .nein
  else if l.kosten ≤ l.mietzinsreserven then .ja
  else if l.mietzinsreserven = 0 then .nein
  else .offen

/-- Abs 3 Z 2: schriftliche Einigung von Vermieter und Mehrheit der Mieter, und die übrigen Mieter sind
    geschützt. -/
def einigungMitMehrheit (l : Verbesserungslage) : Wertung :=
  Wertung.und (Wertung.ofBool (mehrheit l.einigeMietgegenstaende l.mietgegenstaende && l.einigungSchriftlich))
    l.uebrigeMieterGeschuetzt

/-- Muss der Vermieter die nützliche Verbesserung durchführen? Abs 1 und Abs 3 (Z 1 oder Z 2).
    @key p4/abs1 p4/abs3 -/
def vermieterMussDurchfuehren (l : Verbesserungslage) : Wertung :=
  Wertung.und l.voraussetzungenAbs1
    (Wertung.oder (deckungAusReserven l) (einigungMitMehrheit l))

/-- **Satz:** Genau die Hälfte der Mietgegenstände ist keine Mehrheit; eine mehr schon. -/
theorem mehrheit_grenzfall : mehrheit 5 10 = false ∧ mehrheit 6 10 = true := by decide

/-- **Satz (Grenzfall Deckung):** Kosten gleich Mietzinsreserve werden gedeckt, einen Cent mehr nicht. -/
theorem deckung_grenzfall :
    deckungAusReserven { kosten := 100, mietzinsreserven := 100, erhaltungsarbeitenGedeckt := true,
                         mietgegenstaende := 0, einigeMietgegenstaende := 0, einigungSchriftlich := false } = .ja ∧
    deckungAusReserven { kosten := 101, mietzinsreserven := 100, erhaltungsarbeitenGedeckt := true,
                         mietgegenstaende := 0, einigeMietgegenstaende := 0, einigungSchriftlich := false } = .offen ∧
    deckungAusReserven { kosten := 101, mietzinsreserven := 0, erhaltungsarbeitenGedeckt := true,
                         mietgegenstaende := 0, einigeMietgegenstaende := 0, einigungSchriftlich := false } = .nein ∧
    deckungAusReserven { kosten := 100, mietzinsreserven := 100, erhaltungsarbeitenGedeckt := false,
                         mietgegenstaende := 0, einigeMietgegenstaende := 0, einigungSchriftlich := false } = .nein := by
  decide

/-- **Satz:** Sind die Voraussetzungen des Abs 1 festgestellt und die Kosten gedeckt, besteht die Pflicht,
    unabhängig davon, ob sich die Mieter einigen (die Z 1 und Z 2 sind Alternativen). -/
theorem deckung_genuegt (l : Verbesserungslage) (h1 : l.voraussetzungenAbs1 = .ja)
    (h2 : deckungAusReserven l = .ja) : vermieterMussDurchfuehren l = .ja := by
  simp [vermieterMussDurchfuehren, h1, h2, Wertung.oder, Wertung.und]

/-- **Satz:** Ohne jede Deckung (Reserve null oder Erhaltungsarbeiten nicht gesichert) und ohne Einigung mit der
    Mehrheit gibt es keine Pflicht, wenn die Voraussetzungen festgestellt sind. Bei bloß teilweiser Deckung
    folgt daraus nichts (`teildeckung_nicht_nein`). -/
theorem ohne_deckung_ohne_mehrheit_keine_pflicht (l : Verbesserungslage) (h1 : l.voraussetzungenAbs1 = .ja)
    (h2 : deckungAusReserven l = .nein)
    (h3 : mehrheit l.einigeMietgegenstaende l.mietgegenstaende = false) :
    vermieterMussDurchfuehren l = .nein := by
  simp [vermieterMussDurchfuehren, h1, h2, h3, einigungMitMehrheit, Wertung.ofBool, Wertung.oder, Wertung.und]

/-- **Satz:** Bei teilweiser Deckung (Reserve kleiner als die Kosten, aber nicht null) und ohne Einigung ist die
    Pflicht nicht `nein`, sondern `offen` („soweit“). -/
theorem teildeckung_nicht_nein (l : Verbesserungslage) (h1 : l.voraussetzungenAbs1 = .ja)
    (h2 : deckungAusReserven l = .offen) (h3 : mehrheit l.einigeMietgegenstaende l.mietgegenstaende = false) :
    vermieterMussDurchfuehren l = .offen := by
  simp [vermieterMussDurchfuehren, h1, h2, h3, einigungMitMehrheit, Wertung.ofBool, Wertung.oder, Wertung.und]

/-- **Satz:** Ein Verbesserungsvorhaben im Inneren der Wohnung braucht immer die Zustimmung, die
    Wasserentnahmestelle oder das Klosett im Inneren sogar, wenn der Ort nicht angegeben wird. -/
theorem innere_verbesserung_braucht_zustimmung (a : Verbesserungsart) :
    brauchtZustimmungHauptmieter a true = true := by
  cases a <;> rfl

/-- **Satz:** Nach Wortlaut sind Anlagen zur gemeinsamen Benützung außerhalb der Wohnung zustimmungsfrei. -/
theorem gemeinschaftsanlage_aussen_ohne_zustimmung :
    brauchtZustimmungHauptmieter .gemeinschaftsanlagen false = false := by decide

/-! ## § 5: Vereinigung von Wohnungen, Anbotspflicht -/

/-- Die Lage für die Anbotspflicht des Vermieters (§ 5 Abs 2 Satz 1 MRG). -/
structure Anbotslage where
  /-- Die frei gewordene Wohnung hat die Ausstattungskategorie D. -/
  freieWohnungKategorieD : Bool
  /-- Die Nachbarwohnung hat die Ausstattungskategorie D. -/
  nachbarwohnungKategorieD : Bool
  /-- Nutzfläche der vereinigten Wohnung in Quadratmetern (Summe beider Wohnungen). -/
  nutzflaecheVereinigt : Nat
  /-- Die Vereinigung ist baurechtlich zulässig und bautechnisch möglich. -/
  zulaessigUndMoeglich : Bool
  /-- Die Vereinigung ist zweckmäßig (Wertung, Voreinstellung `offen`; OGH RS0110050: Wirtschaftlichkeit und
      Zumutbarkeit unter dem Aspekt einer sinnvollen Nutzung des Hauses). -/
  zweckmaessig : Wertung := .offen
  /-- Der Vermieter verbessert die frei gewordene Wohnung durch sonstige bautechnische Maßnahmen
      (§ 4 Abs 2 Z 4 oder 5) in eine Wohnung der Kategorie C. -/
  vermieterVerbessertSelbst : Bool
  /-- Ein Mietvertrag mit einem Dritten oder ein bindendes Angebot eines Dritten über die frei gewordene
      Wohnung liegt vor (die Pflicht entsteht erst dann, OGH RS0069266; der Wortlaut sagt „vor der
      Vermietung an einen Dritten“). -/
  drittangebotLiegtVor : Bool

/-- Besteht die Pflicht, die frei gewordene Wohnung dem Hauptmieter der Nachbarwohnung anzubieten?
    Beide Wohnungen Kategorie D, vereinigte Nutzfläche bis 90 m2 (Grenzfall 90 m2 genügt), zulässig und
    möglich, zweckmäßig, der Vermieter verbessert nicht selbst, und es liegt ein Drittangebot vor (RS0069266).
    @key p5/abs2/satz1 -/
def anbotspflicht (l : Anbotslage) : Wertung :=
  if l.freieWohnungKategorieD && l.nachbarwohnungKategorieD && l.nutzflaecheVereinigt ≤ 90 &&
      l.zulaessigUndMoeglich && !l.vermieterVerbessertSelbst && l.drittangebotLiegtVor
  then l.zweckmaessig else .nein

/-- Die Annahmefrist des Hauptmieters der Nachbarwohnung beträgt 30 Tage (§ 5 Abs 2 Satz 3). Einen Fristbeginn
    nennt der Wortlaut nicht (Satz 2 stellt für das Anbot auf die Absendung eines eingeschriebenen Briefes
    ab); das Modell rechnet ab `beginn` (Parameter), der Beginn selbst wird nicht entschieden.
    @key p5/abs2/satz2-3 -/
def annahmeRechtzeitig (beginn annahme : Datum) : Bool := Datum.le annahme (Datum.plusTage beginn 30)

/-- **Satz (Grenzfall):** Am 30. Tag nach dem Fristbeginn ist die Annahme rechtzeitig, am 31. nicht mehr. -/
theorem annahmefrist_grenzfall :
    annahmeRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = true ∧
    annahmeRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = false := by decide +kernel

/-- Darf der Vermieter die frei gewordene Wohnung der Kategorie D an einen Dritten vermieten? Besteht die
    Anbotspflicht, erst nachdem das Anbot allen in Betracht kommenden Hauptmietern erfolglos gemacht wurde
    (Abs 3); besteht sie nicht, schweigt Abs 3 zur Frage nicht, weil die Pflicht dann gar nicht entsteht.
    @key p5/abs3 -/
def vermietungAnDrittenOhneAnbot (l : Anbotslage) (allenErfolglosAngeboten : Bool) : Wertung :=
  Wertung.oder (Wertung.nicht (anbotspflicht l)) (Wertung.ofBool allenErfolglosAngeboten)

/-- **Satz:** Besteht die Anbotspflicht fest und wurde nicht allen angeboten, ist die Vermietung an einen
    Dritten nicht frei. -/
theorem anbot_vor_vermietung (l : Anbotslage) (h : anbotspflicht l = .ja) :
    vermietungAnDrittenOhneAnbot l false = .nein := by
  simp [vermietungAnDrittenOhneAnbot, h, Wertung.nicht, Wertung.ofBool, Wertung.oder]

/-- **Satz:** Nach erfolglosem Anbot an alle ist die Vermietung an einen Dritten frei (Abs 3), gleich wie die
    Pflicht ausgeht. -/
theorem nach_erfolglosem_anbot_frei (l : Anbotslage) : vermietungAnDrittenOhneAnbot l true = .ja := by
  simp only [vermietungAnDrittenOhneAnbot, Wertung.ofBool]
  cases anbotspflicht l <;> rfl

/-- **Satz (Grenzfälle):** Bis 90 m2 vereinigter Nutzfläche besteht die Pflicht (bei festgestellter
    Zweckmäßigkeit), darüber nicht; eine Wohnung der Kategorie C löst sie nicht aus; ohne Drittangebot
    entsteht sie noch nicht. -/
theorem anbotspflicht_grenzfaelle :
    anbotspflicht { freieWohnungKategorieD := true, nachbarwohnungKategorieD := true, nutzflaecheVereinigt := 90,
                    zulaessigUndMoeglich := true, zweckmaessig := .ja, vermieterVerbessertSelbst := false, drittangebotLiegtVor := true } = .ja ∧
    anbotspflicht { freieWohnungKategorieD := true, nachbarwohnungKategorieD := true, nutzflaecheVereinigt := 91,
                    zulaessigUndMoeglich := true, zweckmaessig := .ja, vermieterVerbessertSelbst := false, drittangebotLiegtVor := true } = .nein ∧
    anbotspflicht { freieWohnungKategorieD := true, nachbarwohnungKategorieD := false, nutzflaecheVereinigt := 60,
                    zulaessigUndMoeglich := true, zweckmaessig := .ja, vermieterVerbessertSelbst := false, drittangebotLiegtVor := true } = .nein ∧
    anbotspflicht { freieWohnungKategorieD := true, nachbarwohnungKategorieD := true, nutzflaecheVereinigt := 60,
                    zulaessigUndMoeglich := true, vermieterVerbessertSelbst := false, drittangebotLiegtVor := true } = .offen ∧
    anbotspflicht { freieWohnungKategorieD := true, nachbarwohnungKategorieD := true, nutzflaecheVereinigt := 60,
                    zulaessigUndMoeglich := true, zweckmaessig := .ja, vermieterVerbessertSelbst := false,
                    drittangebotLiegtVor := false } = .nein := by decide

/-! ## § 6: Auftrag zur Durchführung von Arbeiten -/

/-- Die Art der Arbeit, die der Antrag nach § 6 Abs 1 MRG betrifft. -/
inductive Arbeitsart
  /-- Erhaltungsarbeiten nach § 3 Abs 2 Z 1 bis 4 und 6. -/
  | erhaltungAbs2Z1bis4und6
  /-- Erhaltungsarbeiten nach § 3 Abs 2 Z 5. -/
  | erhaltungAbs2Z5
  /-- Nützliche Verbesserungen nach § 4 Abs 1 und 2. -/
  | nuetzlicheVerbesserung
  deriving DecidableEq, Repr

/-- Wer den Antrag stellt. -/
inductive Antragsteller
  /-- Die Gemeinde, in der das Haus liegt, im eigenen Wirkungsbereich. -/
  | gemeinde
  /-- Ein einzelner Hauptmieter des Hauses. -/
  | einzelnerHauptmieter
  /-- Die Mehrheit der Hauptmieter nach der Anzahl der Mietgegenstände. -/
  | mehrheitDerHauptmieter
  deriving DecidableEq, Repr

/-- Antragsrecht nach § 6 Abs 1 Satz 3 MRG. -/
inductive Antragsrecht
  /-- Der Antragsteller ist in Z 1 oder Z 2 genannt. -/
  | berechtigt
  /-- Der Antragsteller ist für diese Arbeit in Z 1 und Z 2 nicht genannt (eine Aussage über andere Wege,
      etwa Abs 2 oder § 7, trifft das nicht). -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- Antragsrecht: Z 1 nennt die Gemeinde und jeden Hauptmieter für die Arbeiten nach § 3 Abs 2 Z 1 bis 4 und
    6, Z 2 die Mehrheit der Hauptmieter für § 3 Abs 2 Z 5 und die nützlichen Verbesserungen.
    @key p6/abs1/satz3 p6/abs1/z1 p6/abs1/z2 -/
def antragsrecht (a : Antragsteller) (w : Arbeitsart) : Antragsrecht :=
  match a, w with
  | .gemeinde, .erhaltungAbs2Z1bis4und6 => .berechtigt
  | .einzelnerHauptmieter, .erhaltungAbs2Z1bis4und6 => .berechtigt
  | .mehrheitDerHauptmieter, .erhaltungAbs2Z5 => .berechtigt
  | .mehrheitDerHauptmieter, .nuetzlicheVerbesserung => .berechtigt
  | _, _ => .nichtGenannt

/-- **Satz:** Ein einzelner Hauptmieter ist für die Arbeiten nach § 3 Abs 2 Z 5 und für Verbesserungen nicht
    genannt (dort ist die Mehrheit verlangt); die Mehrheit kann dagegen nicht in Z 1 wegfallen. -/
theorem einzelner_hauptmieter_nur_z1 :
    antragsrecht .einzelnerHauptmieter .erhaltungAbs2Z5 = .nichtGenannt ∧
    antragsrecht .einzelnerHauptmieter .nuetzlicheVerbesserung = .nichtGenannt ∧
    antragsrecht .einzelnerHauptmieter .erhaltungAbs2Z1bis4und6 = .berechtigt := by decide

/-- **Satz:** Die Gemeinde ist nur in Z 1 genannt. -/
theorem gemeinde_nur_z1 (w : Arbeitsart) :
    antragsrecht .gemeinde w = .berechtigt ↔ w = .erhaltungAbs2Z1bis4und6 := by
  cases w <;> decide

/-- Erhaltungsarbeiten zur Beseitigung einer erheblichen Gesundheitsgefährdung können nur aufgetragen
    werden, wenn sich die Gefährdung nicht durch andere, den Bewohnern zumutbare Maßnahmen abwenden lässt
    (Wertung, ob solche Alternativmaßnahmen wirksam und zumutbar sind, OGH RS0126324). Ergebnis: darf der
    Auftrag ergehen?
    @key p6/abs1a -/
def auftragBeiGesundheitsgefaehrdung (alternativmassnahmenWendenAb : Wertung) : Wertung :=
  Wertung.nicht alternativmassnahmenWendenAb

/-- **Satz:** Wendet eine zumutbare Alternative die Gefährdung ab, ergeht kein Auftrag; ist das offen, ist es
    auch der Auftrag. -/
theorem auftrag_gesundheitsgefaehrdung_gegenprobe :
    auftragBeiGesundheitsgefaehrdung .ja = .nein ∧ auftragBeiGesundheitsgefaehrdung .nein = .ja ∧
    auftragBeiGesundheitsgefaehrdung .offen = .offen := by decide

/-- Die Frist zur Vornahme der Arbeiten darf ein Jahr nicht übersteigen (§ 6 Abs 1 Satz 1); ob sie
    „angemessen“ ist, bleibt eine Wertung des Gerichts. Der Grenzfall genau ein Jahr ist zulässig.
    @key p6/abs1/satz1 -/
def fristInnerhalbGrenze (beginn ende : Datum) : Bool := Datum.le ende (Datum.plusJahre beginn 1)

/-- **Satz (Grenzfall):** Ein Jahr ist zulässig, ein Tag mehr nicht. -/
theorem auftragsfrist_grenzfall :
    fristInnerhalbGrenze ⟨2026, 5, 10⟩ ⟨2027, 5, 10⟩ = true ∧
    fristInnerhalbGrenze ⟨2026, 5, 10⟩ ⟨2027, 5, 11⟩ = false := by decide +kernel

/-- Die Lage für den Widerspruch nach § 6 Abs 4 Satz 1 MRG. -/
structure Widerspruchslage where
  /-- Die Arbeit ist nicht vorweg aufzutragen (§ 3 Abs 3 Z 2 lit a bis c ausgenommen, Abs 1 Satz 2). -/
  nichtVorweg : Bool
  /-- Zur Finanzierung ist ein erhöhter Hauptmietzins (§§ 18, 19) erforderlich. -/
  erhoehterHauptmietzinsNoetig : Bool
  /-- Zahl der im Zeitpunkt des Widerspruchs vermieteten Mietgegenstände. -/
  mietgegenstaende : Nat
  /-- Zahl der Mietgegenstände, deren Hauptmieter widersprechen. -/
  widersprechendeMietgegenstaende : Nat
  /-- Der Vermieter widerspricht. -/
  vermieterWiderspricht : Bool
  /-- Art der beantragten Arbeit: Abs 4 gilt nur für Erhaltungsarbeiten. -/
  arbeitsart : Arbeitsart

/-- Der Antrag ist abzuweisen, wenn die Mehrheit der Hauptmieter und der Vermieter widersprechen, die Arbeit
    nicht vorweg aufzutragen ist und die Finanzierung einen erhöhten Hauptmietzins braucht. Beide müssen
    widersprechen: die Mehrheit allein oder der Vermieter allein genügt nicht. Abs 4 gilt nur für eine
    „Erhaltungsarbeit“: bei einer nützlichen Verbesserung ist `false` die Antwort: nicht nach Abs 4 abzuweisen.
    @key p6/abs4/satz1 p6/abs1/satz2 -/
def antragAbzuweisen (l : Widerspruchslage) : Bool :=
  (match l.arbeitsart with
   | .nuetzlicheVerbesserung => false
   | _ => true) && l.nichtVorweg && l.erhoehterHauptmietzinsNoetig && l.vermieterWiderspricht &&
    mehrheit l.widersprechendeMietgegenstaende l.mietgegenstaende

/-- **Satz:** Der Vermieter allein genügt nicht, die Mehrheit der Mieter allein ebenso wenig. -/
theorem widerspruch_braucht_beide (l : Widerspruchslage) :
    (l.vermieterWiderspricht = false → antragAbzuweisen l = false) ∧
    (mehrheit l.widersprechendeMietgegenstaende l.mietgegenstaende = false → antragAbzuweisen l = false) := by
  constructor <;> intro h <;> simp [antragAbzuweisen, h]

/-- **Satz:** Vorweg aufzutragende Arbeiten werden nie wegen Widerspruchs abgewiesen (Abs 1 Satz 2:
    „hinsichtlich solcher Arbeiten gilt Abs. 4 nicht“). -/
theorem vorweg_nie_abgewiesen (l : Widerspruchslage) (h : l.nichtVorweg = false) :
    antragAbzuweisen l = false := by
  simp [antragAbzuweisen, h]

/-- **Satz (Grenzfall):** Von 10 Mietgegenstände widersprechen 5: keine Mehrheit; bei 6 schon. -/
theorem widerspruch_grenzfall :
    antragAbzuweisen { nichtVorweg := true, erhoehterHauptmietzinsNoetig := true, mietgegenstaende := 10,
                       widersprechendeMietgegenstaende := 5, vermieterWiderspricht := true,
                       arbeitsart := .erhaltungAbs2Z5 } = false ∧
    antragAbzuweisen { nichtVorweg := true, erhoehterHauptmietzinsNoetig := true, mietgegenstaende := 10,
                       widersprechendeMietgegenstaende := 6, vermieterWiderspricht := true,
                       arbeitsart := .erhaltungAbs2Z5 } = true ∧
    antragAbzuweisen { nichtVorweg := true, erhoehterHauptmietzinsNoetig := true, mietgegenstaende := 10,
                       widersprechendeMietgegenstaende := 6, vermieterWiderspricht := true,
                       arbeitsart := .nuetzlicheVerbesserung } = false := by decide

/-- Die Zwangsverwaltung nach Abs 2 ist nach Einvernehmung der Parteien einzustellen, wenn einer der vier
    Gründe vorliegt (Z 1 bis 4 sind Alternativen, verbunden mit „oder“). Ohne Grund sagt Abs 3 nichts
    (`none`): es heißt „ist einzustellen, wenn“, nicht „nur wenn“.
    @key p6/abs3 -/
def zwangsverwaltungEinzustellen (arbeitenUndKapitalErledigt unueberwindlichesHindernis
    vermieterFuehrtSelbstDurch kreditgeberUndBuergeZustimmen : Bool) : Option Bool :=
  if arbeitenUndKapitalErledigt || unueberwindlichesHindernis || vermieterFuehrtSelbstDurch ||
    kreditgeberUndBuergeZustimmen then some true else none

/-- **Satz:** Jeder der vier Gründe genügt allein; ohne Grund trifft Abs 3 keine Aussage. -/
theorem einstellung_je_grund_allein :
    zwangsverwaltungEinzustellen true false false false = some true ∧
    zwangsverwaltungEinzustellen false true false false = some true ∧
    zwangsverwaltungEinzustellen false false true false = some true ∧
    zwangsverwaltungEinzustellen false false false true = some true ∧
    zwangsverwaltungEinzustellen false false false false = none := by decide

/-! ## § 7: Wiederherstellung -/

/-- Wiederherstellungspflicht des Vermieters nach Zufall (§ 7 Abs 1 MRG): Der Vermieter ist zur baurechtlich
    zulässigen und bautechnisch möglichen Wiederherstellung „in dem Maß verpflichtet, als die Leistungen aus
    einer bestehenden Versicherung ausreichen“ (Teilherstellung, OGH RS0020787); der Rest richtet sich nach
    § 1104 ABGB und wird hier nicht entschieden. Ergebnis ist der Betrag in Cent, bis zu dem die Pflicht
    reicht.
    @key p7/abs1/satz1 -/
def wiederherstellungsPflicht (kosten versicherungsleistung : Nat) (zulaessigUndMoeglich : Bool) : Nat :=
  if zulaessigUndMoeglich then min kosten versicherungsleistung else 0

/-- Der Teil der Wiederherstellungskosten, den die Versicherungsleistung nicht deckt. Dafür sagt Satz 2: „Im übrigen gilt der § 1104 des allgemeinen bürgerlichen Gesetzbuchs.“ Über
    diesen Teil trifft § 7 MRG keine Aussage, das Modell auch nicht.
    @key p7/abs1/satz2 -/
def restNachParagraph1104 (kosten versicherungsleistung : Nat) (zulaessigUndMoeglich : Bool) : Nat :=
  if zulaessigUndMoeglich then kosten - min kosten versicherungsleistung else kosten

/-- **Satz:** Die Pflicht reicht nie über die Versicherungsleistung hinaus. -/
theorem pflicht_nie_ueber_versicherung (k v : Nat) (z : Bool) :
    wiederherstellungsPflicht k v z ≤ v := by
  unfold wiederherstellungsPflicht; split <;> omega

/-- **Satz:** Pflichtteil und Rest ergeben die Kosten, nichts geht verloren. -/
theorem pflicht_und_rest (k v : Nat) (z : Bool) :
    wiederherstellungsPflicht k v z + restNachParagraph1104 k v z = k := by
  unfold wiederherstellungsPflicht restNachParagraph1104; split <;> omega

/-- **Satz (Grenzfälle):** Deckt die Versicherung genau die Kosten, besteht die volle Pflicht; fehlt eine
    Versicherungsleistung, besteht keine Pflicht aus § 7. -/
theorem wiederherstellung_grenzfaelle :
    wiederherstellungsPflicht 1000 1000 true = 1000 ∧ wiederherstellungsPflicht 1000 600 true = 600 ∧
    wiederherstellungsPflicht 1000 0 true = 0 ∧ wiederherstellungsPflicht 1000 1000 false = 0 := by decide

/-- Antragsrecht nach § 7 Abs 2 Satz 2 MRG: die Gemeinde im eigenen Wirkungsbereich und jeder Mieter, dessen
    Mietgegenstand unbrauchbar geworden ist.
    @key p7/abs2/satz2 -/
def antragsberechtigtWiederherstellung (gemeinde mieterMitUnbrauchbaremGegenstand : Bool) : Bool :=
  gemeinde || mieterMitUnbrauchbaremGegenstand

/-! ## § 8: Duldung von Eingriffen -/

/-- Der Grund eines Eingriffs in das Mietrecht nach § 8 Abs 2 MRG. -/
inductive Eingriffsgrund
  /-- Z 1: Erhaltungs- oder Verbesserungsarbeiten an allgemeinen Teilen, Behebung ernster Schäden,
      Erhaltung mitvermieteter Wärmebereitungsgeräte. -/
  | z1ErhaltungAllgemeineTeile
  /-- Z 2: Beseitigung einer erheblichen Gesundheitsgefährdung. -/
  | z2Gesundheitsgefaehrdung
  /-- Z 2: Veränderungen (Verbesserungen) in einem anderen Mietgegenstand. -/
  | z2VerbesserungAndererMietgegenstand
  deriving DecidableEq, Repr

/-- Die Lage eines Eingriffs. -/
structure Eingriff where
  grund : Eingriffsgrund
  /-- Der Eingriff ist notwendig (Wertung, Voreinstellung `offen`). -/
  notwendig : Wertung := .offen
  /-- Der Eingriff ist zweckmäßig (Wertung, Voreinstellung `offen`). -/
  zweckmaessig : Wertung := .offen
  /-- Der Eingriff hat eine wesentliche oder dauernde Beeinträchtigung des Mietrechts zur Folge. -/
  wesentlicheOderDauerndeBeeintraechtigung : Bool
  /-- Zumutbarkeit bei billiger Abwägung aller Interessen (Wertung, Voreinstellung `offen`), gebraucht nur
      bei Z 2. -/
  zumutbar : Wertung := .offen

/-- Zumutbarkeit nach Z 2: „im besonderen anzunehmen“, wenn keine wesentliche oder dauernde Beeinträchtigung
    folgt; sonst die Wertung. -/
def zumutbarkeit (e : Eingriff) : Wertung :=
  if e.wesentlicheOderDauerndeBeeintraechtigung then e.zumutbar else .ja

/-- Hat der Hauptmieter den Eingriff zu dulden? Z 1 verlangt „notwendig oder zweckmäßig“, Z 2 notwendig,
    zweckmäßig und zumutbar, also alle drei Merkmale zugleich.
    @key p8/abs2 -/
def duldungspflicht (e : Eingriff) : Wertung :=
  match e.grund with
  | .z1ErhaltungAllgemeineTeile => Wertung.oder e.notwendig e.zweckmaessig
  | _ => Wertung.und (Wertung.und e.notwendig e.zweckmaessig) (zumutbarkeit e)

/-- **Satz:** Bei Z 1 spielt die Zumutbarkeit keine Rolle. -/
theorem z1_ohne_zumutbarkeit (e : Eingriff) (h : e.grund = .z1ErhaltungAllgemeineTeile) (z z' : Wertung) :
    duldungspflicht { e with zumutbar := z } = duldungspflicht { e with zumutbar := z' } := by
  simp [duldungspflicht, h]

/-- **Satz:** Bei Z 2 hebt eine festgestellte Unzumutbarkeit die Duldungspflicht auf, auch wenn der Eingriff
    notwendig ist (feststehend schlägt offen). -/
theorem z2_unzumutbar_keine_duldung (e : Eingriff) (h : e.grund ≠ .z1ErhaltungAllgemeineTeile)
    (hb : e.wesentlicheOderDauerndeBeeintraechtigung = true) (hz : e.zumutbar = .nein) :
    duldungspflicht e = .nein := by
  cases hg : e.grund <;> simp_all [duldungspflicht, zumutbarkeit] <;> cases e.notwendig <;> cases e.zweckmaessig <;> rfl

/-- **Satz:** Ohne wesentliche oder dauernde Beeinträchtigung ist der Eingriff zumutbar. -/
theorem ohne_beeintraechtigung_zumutbar (e : Eingriff) (h : e.wesentlicheOderDauerndeBeeintraechtigung = false) :
    zumutbarkeit e = .ja := by
  simp [zumutbarkeit, h]

/-- Entschädigung für wesentliche Beeinträchtigungen (Abs 3): Es zahlt der Vermieter, führt ein Mieter die
    Arbeiten durch, dieser Mieter. Auf erlittenes Ungemach ist nur bei zumindest grob fahrlässigem Verstoß
    gegen die Pflicht zur möglichsten Schonung Bedacht zu nehmen.
    @key p8/abs3 -/
def ungemachErsetzbar (wesentlicheBeeintraechtigung grobFahrlaessigerVerstoss : Bool) : Bool :=
  wesentlicheBeeintraechtigung && grobFahrlaessigerVerstoss

/-- **Satz:** Ohne wesentliche Beeinträchtigung gibt es keine Entschädigung und auch kein Ungemach; ohne
    groben Verstoß wird Ungemach nicht ersetzt. -/
theorem ungemach_nur_bei_beidem (w g : Bool) :
    ungemachErsetzbar w g = true ↔ w = true ∧ g = true := by
  cases w <;> cases g <;> decide


theorem geltung_faelle :
    geltung .voll = some true ∧ geltung .gemeinnuetzig = none ∧ geltung .teil = some false ∧
    geltung .wirtschaftspark = some false ∧ geltung .vollausnahme = some false ∧ geltung .nichtImMRG = some false := by
  decide

theorem hauptmiete_je_partner :
    hauptmiete .mieterOderPaechterGanzesHaus true = .ja ∧ hauptmiete .mieterOderPaechterGanzesHaus false = .ja ∧
    hauptmiete .wohnungseigentumsBewerber true = .ja ∧ hauptmiete .wohnungseigentuemer true = .ja ∧
    hauptmiete .fruchtniesserWohnungseigentumsobjekt true = .ja ∧
    hauptmiete .liegenschaftsEigentuemer false = .ja ∧ hauptmiete .liegenschaftsFruchtniesser false = .ja ∧
    hauptmiete .liegenschaftsEigentuemer true = .offen ∧ hauptmiete .liegenschaftsFruchtniesser true = .offen ∧
    hauptmiete .andere true = .nein ∧ hauptmiete .andere false = .nein := by
  decide

theorem antragsrecht_je_arbeit :
    antragsrecht .gemeinde .erhaltungAbs2Z1bis4und6 = .berechtigt ∧
    antragsrecht .einzelnerHauptmieter .erhaltungAbs2Z1bis4und6 = .berechtigt ∧
    antragsrecht .mehrheitDerHauptmieter .erhaltungAbs2Z5 = .berechtigt ∧
    antragsrecht .mehrheitDerHauptmieter .nuetzlicheVerbesserung = .berechtigt ∧
    antragsrecht .gemeinde .erhaltungAbs2Z5 = .nichtGenannt := by
  decide

theorem wiederherstellung_antrag_wahrheitstafel :
    antragsberechtigtWiederherstellung true false = true ∧ antragsberechtigtWiederherstellung false true = true ∧
    antragsberechtigtWiederherstellung false false = false ∧ antragsberechtigtWiederherstellung true true = true := by
  decide

theorem duldung_z2_beide_merkmale :
    duldungspflicht { grund := .z2Gesundheitsgefaehrdung, notwendig := .ja, zweckmaessig := .nein,
                      wesentlicheOderDauerndeBeeintraechtigung := false } = .nein ∧
    duldungspflicht { grund := .z1ErhaltungAllgemeineTeile, notwendig := .ja, zweckmaessig := .nein,
                      wesentlicheOderDauerndeBeeintraechtigung := false } = .ja := by
  decide

theorem duldung_z2_reihenfolge :
    duldungspflicht { grund := .z2Gesundheitsgefaehrdung, notwendig := .ja, zweckmaessig := .ja,
                      wesentlicheOderDauerndeBeeintraechtigung := true, zumutbar := .nein } = .nein ∧
    duldungspflicht { grund := .z2Gesundheitsgefaehrdung, notwendig := .nein, zweckmaessig := .ja,
                      wesentlicheOderDauerndeBeeintraechtigung := true, zumutbar := .ja } = .nein := by
  decide

end AustrianLawLean.MRG.HauptUntermiete
