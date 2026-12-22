import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Zinsanpassungsklauseln, Nutzfläche und Erhöhung der Hauptmietzinse (§§ 16a, 17, 18, 18a, 18b, 18c MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): § 16a (`NOR12037214`), § 17 (`NOR40008317`), § 18 (`NOR40021886`), § 18a (`NOR12032551`), § 18b (`NOR12032552`), § 18c (`NOR12037216`).

Zitate:
* **§ 16a MRG:**
  * § 16a Abs 1 Satz 1: „Vereinbarungen, die eine Erhöhung des Hauptmietzinses für den Fall einer Änderung der gesetzlichen Vorschriften über die Höhe des Hauptmietzinses vorsehen, sind rechtsunwirksam.“
  * § 16a Abs 1 Satz 2: „Darunter sind auch Vereinbarungen zu verstehen, in denen sich der Mieter für den Fall einer Änderung der gesetzlichen Vorschriften über die Höhe des Hauptmietzinses zum Abschluß einer neuen Mietzinsvereinbarung verpflichtet hat.“
  * § 16a Abs 2: „Ist oder war das Vorliegen einer Zinsanpassungsklausel im Sinn des Abs. 1 Beweggrund für den Abschluß einer Mietzinsvereinbarung, so ist diese Vereinbarung rechtsunwirksam; in diesem Fall gilt eine frühere Mietzinsvereinbarung weiter.“
* **§ 17 MRG:**
  * § 17 Abs 1: „Insoweit nicht zwischen dem Vermieter und allen Mietern des Hauses für einzelne Aufwendungen des Hauses schriftlich ein anderer Verteilungsschlüssel vereinbart worden ist oder sich aus den folgenden Bestimmungen ein solcher Verteilungsschlüssel ergibt, bestimmt sich der Anteil eines Mietgegenstandes an den Gesamtkosten des Hauses nach dem Verhältnis der Nutzfläche des Mietgegenstandes zur Nutzfläche aller vermieteten, vom Vermieter benützten oder trotz ihrer Vermietbarkeit nicht vermieteten Wohnungen oder sonstigen Mietgegenstände des Hauses.“
  * § 17 Abs 1a Satz 1: „Wenn einzelne Aufwendungen vom Verbrauch abhängig sind und die Anteile der Wohnungen oder sonstigen Mietgegenstände des Hauses am Gesamtverbrauch mit wirtschaftlich vernünftigem Kostenaufwand durch Meßvorrichtungen ermittelt werden können, kann durch schriftliche Vereinbarung zwischen dem Vermieter und einer Mehrheit von mindestens zwei Dritteln der Mieter – berechnet nach der Anzahl der vermieteten Mietgegenstände – des Hauses eine Aufteilung dieser Aufwendungen nach den Verbrauchsanteilen festgelegt werden.“
  * § 17 Abs 1a Satz 2: „Bei Vorliegen einer solchen Vereinbarung hat jeder Mieter die Erfassung der Verbrauchsanteile in seinem Mietgegenstand zu dulden.“
  * § 17 Abs 1a Satz 3: „Konnten trotz zumutbarer Bemühungen Verbrauchsanteile nicht erfaßt werden, so sind sie, sofern dies dem Stand der Technik entspricht, durch rechnerische Verfahren zu ermitteln; die Nutzfläche, für die auf diese Weise die Verbrauchsanteile ermittelt werden, darf 20 vH nicht übersteigen.“
  * § 17 Abs 1a Satz 4: „Der Teil der Aufwendungen, der dem auf die allgemeinen Teile des Hauses entfallenden Verbrauchsanteil zuzuordnen ist, ist nach dem Verhältnis der Nutzflächen im Sinn des Abs. 1 aufzuteilen.“
  * § 17 Abs 1a Satz 5: „Der Vermieter kann für diese Aufwendungen eine vom Kalenderjahr abweichende Abrechnungsperiode in der Dauer von zwölf Monaten vorsehen.“
  * § 17 Abs 2 Satz 1: „Die Nutzfläche, die in Quadratmetern auszudrücken ist, ist die gesamte Bodenfläche einer Wohnung oder eines sonstigen Mietgegenstandes abzüglich der Wandstärken und der im Verlauf der Wände befindlichen Durchbrechungen (Ausnehmungen).“
  * § 17 Abs 2 Satz 2: „Keller- und Dachbodenräume, soweit sie ihrer Ausstattung nach nicht für Wohn- oder Geschäftszwecke geeignet sind, sowie Treppen, offene Balkone und Terrassen sind bei der Berechnung der Nutzfläche nicht zu berücksichtigen.“
  * § 17 Abs 2 Satz 3: „Veränderungen der Nutzfläche auf Grund baulicher Maßnahmen des Mieters oder sonstigen Nutzers im Inneren der Wohnung oder des sonstigen Mietgegenstandes einschließlich der Verglasung von Balkonen bleiben bis zur Beendigung seines Miet- oder sonstigen Nutzungsverhältnisses unberücksichtigt.“
  * § 17 Abs 3 Satz 1: „Die Nutzfläche ist nach dem Naturmaß zu berechnen.“
  * § 17 Abs 3 Satz 2: „Bei Gebäuden, für die die Baubewilligung nach dem 1. Jänner 1985 erteilt wurde, ist sie jedoch auf Grund des behördlich genehmigten Bauplans zu berechnen, es sei denn, daß dies nicht möglich ist oder eine Abweichung vom behördlich genehmigten Bauplan um mehr als 3 vH erwiesen wird.“
* **§ 18 MRG:**
  * § 18 Abs 1 Satz 1: „Finden die Kosten einer vom Vermieter durchzuführenden, unmittelbar heranstehenden größeren Erhaltungsarbeit einschließlich der nach § 3 Abs. 3 Z 1 anrechenbaren Verzinsung und Geldbeschaffungskosten in der Summe der sich in den vorausgegangenen zehn Kalenderjahren ergebenden Mietzinsreserven oder Mietzinsabgänge keine Deckung und übersteigen sie die während des Verteilungszeitraums zu erwartenden Hauptmietzinseinnahmen, so kann zur Deckung des Fehlbetrags eine Erhöhung des Hauptmietzinses begehrt werden.“
  * § 18 Abs 1 Satz 2: „Zur Festsetzung des erforderlichen erhöhten Hauptmietzinses sind maßgebend:“
  * § 18 Abs 1 Z 1: „die Summe der sich in den vorausgegangenen zehn Kalenderjahren ergebenden Mietzinsreserven oder Mietzinsabgänge einschließlich eines allfälligen Zuschusses, der aus Anlaß der Durchführung der Arbeiten gewährt wird;“
  * § 18 Abs 1 Z 2: „die angemessenen Kosten der durch einen Kostenvoranschlag umschriebenen unmittelbar heranstehenden Erhaltungsarbeit einschließlich der angemessenen Kosten der Bauverwaltung und Bauüberwachung, soweit diese zusammen 5 vH der Baukosten nicht überschreiten; diese Kosten sind um den Unterschiedsbetrag nach Z 1 zu kürzen oder zu erhöhen (Deckungsfehlbetrag);“
  * § 18 Abs 1 Z 3: „ein zehn Jahre nicht übersteigender Verteilungszeitraum, der unter Berücksichtigung des Zeitraums, in dem sich solche oder ähnliche Arbeiten bei Zugrundelegung regelmäßiger Bestandsdauer erfahrungsgemäß wiederholen, sowie der wirtschaftlichen Lage des Vermieters und der Gesamtheit der Mieter des Hauses nach billigem Ermessen zu bestimmen ist;“
  * § 18 Abs 1 Z 4: „das zur Finanzierung des Deckungsfehlbetrags notwendige eigene oder fremde Kapital des Vermieters samt den mit der Aufnahme fremden Kapitals verbundenen Geldbeschaffungskosten sowie das auf den Kalendermonat umzurechnende Erfordernis zur Tilgung und angemessenen Verzinsung dieses Kapitals;“
  * § 18 Abs 1 Z 5: „ein nach freier Überzeugung (§ 273 ZPO) festzusetzender Pauschalbetrag zur Deckung der Kosten von laufend wiederkehrenden Erhaltungsarbeiten und der laufend fällig werdenden Aufwendungen für die mit dem Eigentum verbundene Vermögensteuer samt Zuschlägen zuzüglich des allfälligen Betrags, der zur Tilgung und Verzinsung einer nach § 3 Abs. 3 Z 1 finanzierten früheren Erhaltungsarbeit je Kalendermonat aufgebracht werden muß;“
  * § 18 Abs 1 Z 6: „die Gesamtsumme der für die vermieteten, vom Vermieter benützten oder trotz ihrer Vermietbarkeit leerstehenden Mietgegenstände des Hauses anrechenbaren monatlichen Hauptmietzinse, die sich gemäß § 20 Abs. 1 Z 1 lit. b bis d errechnen;“
  * § 18 Abs 1 Z 7: „die Feststellung, ob oder inwieweit das nach Z 4 und 5 ermittelte monatliche Deckungserfordernis in der nach Z 6 ermittelten Gesamtsumme Deckung findet oder nicht.“
  * § 18 Abs 2: „Ist der monatliche Hauptmietzins, den ein Hauptmieter für seinen Mietgegenstand entrichtet, niedriger als der bei der Berechnung der Gesamtsumme nach Abs. 1 Z 6 für den Mietgegenstand ausgewiesene Betrag, so hat das Gericht (die Gemeinde, § 39) dem Vermieter während des festgesetzten Verteilungszeitraums die Anhebung dieses Hauptmietzinses nach Maßgabe des Deckungserfordernisses (Abs. 1 Z 4 und 5) bis zu der im Abs. 1 Z 6 für den Mietgegenstand ausgewiesenen Höhe des Hauptmietzinses zu bewilligen.“
  * § 18 Abs 3: „Findet das nach Abs. 1 Z 4 und 5 ermittelte Deckungserfordernis in der nach Abs. 1 Z 6 ermittelten Gesamtsumme nicht oder nicht zur Gänze Deckung, so hat das Gericht (die Gemeinde, § 39) neben der nach Abs. 2 allenfalls zu bewilligenden Anhebung der Hauptmietzinse die Einhebung eines erhöhten Hauptmietzinses während des festgesetzten Verteilungszeitraums in der Weise zu bewilligen, daß der Vermieter von jedem Hauptmieter eines Mietgegenstandes im Haus neben dem für den Mietgegenstand nach Abs. 1 Z 6 ausgewiesenen und allenfalls nach Abs. 2 angehobenen monatlichen Hauptmietzins den auf den Mietgegenstand nach dem Verhältnis der Nutzflächen (§ 17) entfallenden Anteil am nicht gedeckten Teil des Deckungserfordernisses begehren darf.“
  * § 18 Abs 4: „Steht fest, daß eine Erhöhung der Hauptmietzinse auch dann erforderlich ist, wenn die von den Hauptmietern gegen die Hauptmietzinsabrechnung der vorausgegangenen zehn Kalenderjahre erhobenen Einwendungen berechtigt sind, und ist zu besorgen, daß durch die Überprüfung dieser Einwendungen der Hauptmieter die Durchführung der Erhaltungsarbeiten verzögert würde, so kann das Gericht (die Gemeinde, § 39) die Überprüfung dieser Einwendungen der Hauptmieter der Entscheidung nach § 19 Abs. 3 vorbehalten und zunächst die Höhe der anrechenbaren Mietzinsreserven oder Mietzinsabgänge nach freier Überzeugung (§ 273 ZPO) festsetzen.“
  * § 18 Abs 5 Satz 1: „Der Vermieter kann eine Erhöhung der Hauptmietzinse für eine Wohnung nicht verlangen,“
  * § 18 Abs 5 Z 1: „wenn es sich um eine Wohnung der Ausstattungskategorie D handelt und für sie ein Hauptmietzins vereinbart wurde, der 0,66 Euro … je Quadratmeter der Nutzfläche und Monat übersteigt; dieser Betrag valorisiert sich entsprechend der Regelung des § 16 Abs. 6;“
  * § 18 Abs 5 Z 2 Satz 1: „wenn bei einem befristeten Hauptmietvertrag (§ 29 Abs. 1 Z 3) die jeweils vereinbarte Vertragsdauer weniger als vier Jahre beträgt.“
  * § 18 Abs 5 Z 2 Satz 2: „(________________________ Anm. 1: gemäß BGBl. II Nr. 185/2004 ab 1.6.2004: 0,69 Euro gemäß BGBl. II Nr. 296/2006 ab 1.9.2006: 0,73 Euro gemäß BGBl. II Nr. 295/2008 ab 1.9.2008: 0,77 Euro gemäß BGBl. II Nr. 218/2011 ab 1.8.2011: 0,81 Euro gemäß BGBl. II Nr. 62/2014 ab 1.4.2014: 0,86 Euro gemäß BGBl. II Nr. 10/2018 ab 1.2.2018: 0,90 Euro gemäß BGBl. II Nr. 138/2022 ab 1.4.2022: 0,95 Euro gemäß BGBl. II Nr. 209/2022 ab 1.6.2022: 1,00 Euro gemäß BGBl. II Nr. 363/2022 ab 1.11.2022: 1,06 Euro gemäß BGBl. II Nr. 170/2023 ab 1.7.2023: 1,12 Euro)“
* **§ 18a MRG:**
  * § 18a Abs 1: „Wird vor der Durchführung einer Erhaltungsarbeit eine Erhöhung der Hauptmietzinse (§ 18) begehrt, so hat das Gericht (die Gemeinde, § 39) auf Antrag zunächst dem Grunde nach zu entscheiden, ob und inwieweit die bestimmt bezeichnete Erhaltungsarbeit die Erhöhung der Hauptmietzinse rechtfertigt und innerhalb welchen Zeitraumes, der zehn Jahre nicht übersteigen darf, die dafür erforderlichen Kosten aus den Hauptmietzinsen zu decken sind.“
  * § 18a Abs 2 Satz 1: „Verpflichtet sich der Vermieter, die in der Grundsatzentscheidung (Abs. 1) genannten Erhaltungsarbeiten innerhalb einer angemessenen Frist in Angriff zu nehmen und durchzuführen, so kann das Gericht (die Gemeinde, § 39) auf Antrag aussprechen, daß eine vorläufige Erhöhung des Hauptmietzinses zulässig ist.“
  * § 18a Abs 2 Satz 2: „Beginn und Ausmaß dieser vorläufigen Erhöhung (auch die zunächst zugrunde gelegten Ausstattungskategorien) sind unter Berücksichtigung der bereits vorliegenden Verfahrensergebnisse so festzusetzen, daß sie das in der endgültigen Erhöhung voraussichtlich ergebende Ausmaß nicht übersteigen.“
  * § 18a Abs 2 Satz 3: „Werden der Entscheidung über die endgültige Mietzinserhöhung bei einzelnen Mietgegenständen andere Ausstattungskategorien zugrunde gelegt als in der vorläufigen Mietzinserhöhung, so hat der Hauptmieter den sich daraus ergebenden Differenzbetrag nachzuzahlen bzw. ist ihm ein übersteigender Betrag zurückzuerstatten.“
  * § 18a Abs 2 Satz 4: „Hält der Vermieter seine Pflicht zur Durchführung der Arbeiten nicht ein, so hat er – unbeschadet der Bestimmungen des § 6 – die aus der vorläufigen Erhöhung der Hauptmietzinse sich ergebenden Mehrbeträge samt einer angemessenen Verzinsung zurückzuerstatten.“
* **§ 18b MRG:**
  * § 18b Satz 1: „Werden an einem Haus Sanierungsmaßnahmen (§ 11 des Wohnhaussanierungsgesetzes, BGBl. Nr. 483/1984) vorgenommen, die mit Mitteln gefördert werden, die auf Grund der Bestimmungen des Wohnhaussanierungsgesetzes gewährt worden sind, sind die zur Finanzierung erforderlichen Darlehen innerhalb eines Zeitraumes zurückzuzahlen, der zehn Jahre nicht übersteigt und ist außerdem zur Finanzierung der Sanierungsmaßnahmen (Deckung des Fehlbetrages) eine Erhöhung der Hauptmietzinse notwendig, so gelten Sanierungsmaßnahmen in den Verfahren zur Erhöhung der Hauptmietzinse (§§ 18, 18a) als Erhaltungsarbeiten.“
  * § 18b Satz 2: „Die Erhöhung der Hauptmietzinse darf jedoch nicht das Ausmaß übersteigen, das sich bei bloßer Durchführung von Erhaltungsarbeiten (§ 3) ohne Gewährung öffentlicher Förderungsmittel nach dem Wohnhaussanierungsgesetz ergeben würde.“
* **§ 18c MRG:**
  * § 18c Abs 1: „Werden in einem Haus (auf einer Liegenschaft) oder in Häusern auf einer Liegenschaft, die hinsichtlich der Mietzinsbildung eine wirtschaftliche Einheit bilden, nachträglich weitere Wohnungen oder Geschäftsräumlichkeiten durch Auf-, Ein-, Um- oder Zubau neu errichtet, sind diese hinsichtlich ihrer Errichtungskosten als eigene wirtschaftliche Einheit zu behandeln.“
  * § 18c Abs 2: „Stünden den Baumaßnahmen Rechte zur Benützung von allgemeinen Teilen der Liegenschaft, wie etwa von Dachboden- oder Kellerräumen, Grünanlagen oder Hofflächen entgegen, so haben dennoch die bisherigen Benützungsberechtigten die Baumaßnahmen unter der Voraussetzung zu dulden, daß ihnen gleichwertige Benützungsrechte oder die sonstige Möglichkeit zur gleichwertigen Befriedigung ihrer Interessen eingeräumt werden, oder daß ihnen der Verlust des Benützungsrechtes unter Berücksichtigung der bisherigen Ausübung abgegolten wird.“
  * § 18c Abs 3: „Die Kosten von Baumaßnahmen zur nachträglichen Neuerrichtung weiterer Wohnungen oder Geschäftsräumlichkeiten durch Auf-, Ein-, Um- oder Zubau können, soweit diese Baumaßnahmen in absehbarer Zeit notwendig werdende Erhaltungsarbeiten ersetzen oder nützliche Verbesserungen sind, in der Hauptmietzinsabrechnung nach Maßgabe des § 4 als Ausgaben ausgewiesen werden.“
  * § 18c Abs 4 Satz 1: „Werden Baumaßnahmen nach Abs. 1 durchgeführt, so hat das Gericht (die Gemeinde, § 39) auf Antrag des Vermieters über die Höhe der Kosten gemäß Abs. 3 zu entscheiden, die aus der Mietzinsreserve zu decken sind.“
  * § 18c Abs 4 Satz 2: „Reicht die Mietzinsreserve zur Deckung der Kosten für die jeweils erkennbaren und in absehbarer Zeit notwendig werdenden Erhaltungsarbeiten sowie nützlichen Verbesserungsarbeiten nicht aus, so sind die Fehlbeträge unter Anwendung der §§ 18, 18a, 18b und 19 zu decken.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 16a (7 Treffer), § 17 (71 Treffer), § 18 (90 Treffer), § 18a (27 Treffer), § 18b (3 Treffer), § 18c (10 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 16a, OGH **RS0123072** (`ECLI:AT:OGH0002:2008:RS0123072`, 1Ob202/07y; 2008-01-29): »Die Wirksamkeit einer bedingten Zinsanpassungsklausel ist nach den im Zeitpunkt des Eintritts der Bedingung geltenden Vorschriften zu beurteilen.«
* § 16a, OGH **RS0069790** (`ECLI:AT:OGH0002:1987:RS0069790`, 1Ob636/87; 2Ob547/87; 2Ob629/90; 1990-12-19): »Die Regelung des § 16 a MRG umfaßt alle auf Änderung der Gesetzeslage abstellenden Zinsanpassungsklauseln, gleichgültig ob danach eine Verpflichtung zum Abschluß eines angepaßten Vertrages vorgesehen ist oder die Mietzinsänderung ohne Vereinbarung eintreten soll; nur Zinsanpassungen infolge tatsächlicher Änderungen (zB der Nutzfläche) werden davon nicht berührt.«
* § 17, OGH **RS0107467** (`ECLI:AT:OGH0002:1997:RS0107467`, 5Ob126/97h; 5Ob328/98s; 5Ob69/02m; 9Ob12/03k; 5Ob213/03i; 5Ob123/11s; 5Ob233/16z; 5Ob88/25i; 2026-01-29): »§ 17 Abs 1 MRG normiert die grundsätzlich gleichförmige Verteilung der Betriebskosten nach Nutzflächen. Der Gesetzgeber hat hiebei die Einzelfallgerechtigkeit gegenüber der Verrechnungsvereinfachung zurückgesetzt. Ausnahmsweise wurde von der Rechtsprechung einem Mieter, der unverhältnismäßig hohe Betriebskosten (zum Beispiel Wasserkosten) verursacht, das Übermaß auferlegt (MietSlg 38.370, 38.371; 5 Ob 1068/92). Für den Fall, daß ein Wohnungsmieter wesentlich weniger Wasser verbraucht als die anderen, ist hingegen am allgemeinen Aufteilungsgrundsatz festzuhalten, weil hier das Billigkeitsargument nicht gleich schwer wiegt wie im genannten Ausnahmefall.«
* § 17, OGH **RS0070105** (`ECLI:AT:OGH0002:1990:RS0070105`, 5Ob107/90; 5Ob36/93 (5Ob37/93); 5Ob66/93; 1Ob34/97z; 5Ob67/98h; 5Ob23/01w; 5Ob134/08d; 5Ob255/12d; 5Ob139/14y; 5Ob128/17k; 5Ob29/25p; 2025-10-30): »Ob die Eignung für Wohnzwecke oder Geschäftszwecke (jeweils im Zeitpunkt der Vorschreibung des Erhaltungsbeitrages) besteht, ist weder nach der subjektiven Ansicht der Vertragsteile noch nach der tatsächlichen Verwendung, sondern nach dem objektiven Zustand der Räume - auch unter Beachtung der einschlägigen Rechtsvorschriften - zu beurteilen.«
* § 17, OGH **RS0069959** (`ECLI:AT:OGH0002:1992:RS0069959`, 5Ob117/92; 5Ob117/02w; 5Ob134/08d; 5Ob255/12d; 5Ob211/15p; 5Ob29/25p; 2025-10-30): »Jeder zu Wohnzwecken oder Geschäftszwecken selbständig vermietbare Raum ist in die Nutzflächenberechnung einzubeziehen. Es schadet nicht, wenn dieser Raum nur auf fünf Seiten umschlossen ist, ihm also auf einer Seite die Abgrenzung fehlt; selbst eine Geschäftspassage wurde bei entsprechender Ausgestaltung bereits zur Nutzfläche einer angrenzenden Geschäftsräumlichkeit gezählt.«
* § 17, OGH **RS0116795** (`ECLI:AT:OGH0002:2002:RS0116795`, 5Ob23/01w; 3Ob299/04y; 5Ob134/08d; 5Ob255/12d; 5Ob29/25p; 2025-10-30): »Kellerräume sind als Zubehör einer Wohnung nutzflächenirrelevant, wenn sie nicht zu Wohnzwecken (etwa als Kellerstüberl, Hobbywerkstatt oder Sauna) ausgestattet sind, wohl aber nutzflächenrelevant, wenn sie selbständig zu Betriebszwecken, Geschäftszwecken oder Wohnzwecken nutzbar sind oder als Zubehör mit einem betrieblichen, gewerblichen oder sonstigen geschäftlichen Nutzgegenstand räumlich oder rechtlich verbunden sind. Die bereits erfolgte Widmung als Zubehör zu einem Geschäftslokal kann nicht vom Vermieter ohne wichtigen Grund einseitig aufgehoben werden, wenn dadurch die objektive Unvermietbarkeit der Kellerräume allein (ohne Geschäftslokal) eintritt.«
* § 18, OGH **RS0070224** (`ECLI:AT:OGH0002:1991:RS0070224`, 5Ob64/91; 5Ob144/94; 1Ob154/98y; 1Ob322/98d; 5Ob6/15s; 5Ob128/23v; 2024-03-12): »Der Vermieter muss zur Fremdfinanzierung eines sonst nicht gedeckten Erhaltungsaufwandes die günstigste ihm zumutbare Variante wählen, hat sich daher auch um eine mögliche Förderung aus öffentlichen Mitteln zu bemühen.«
* § 18, OGH **RS0070004** (`ECLI:AT:OGH0002:1991:RS0070004`, 5Ob96/90; 5Ob119/02i; 5Ob13/04d; 5Ob43/05t; 5Ob120/09x; 5Ob204/09z; 5Ob80/10s; 5Ob220/13h; 5Ob128/23v; 2024-03-12): »Nach dem klaren Wortlaut des § 18a MRG besteht der Inhalt der Grundsatzentscheidung nur in der Festlegung der einzelnen Arbeiten nach Art und Umfang und des Verteilungszeitraumes der hiefür notwendigen Kosten. Dementsprechend müssen deren Kosten und die Richtigkeit der Hauptmietzinsabrechnung nur soweit geprüft werden, als dies zur Beurteilung der Frage nötig ist, ob überhaupt eine Erhöhung erforderlich ist und ob nicht mit den voraussichtlichen Eingängen während der Bestanddauer der Arbeiten (höchstens von zehn Jahren) das Auslangen gefunden werden kann.«
* § 18, OGH **RS0034039** (`ECLI:AT:OGH0002:1990:RS0034039`, 1Ob652/89; 5Ob1137/94; 5Ob115/20b; 4Ob104/22f; 2022-09-23): »Ein Verzicht des Vermieters auf die Einhebung eines erhöhten Mietzinses, mit der Wirkung, dass der Vermieter den Ausfall aus eigenem zu tragen hat, ist zulässig. Dieser Verzicht wirkt, ebenso wie die Unterlassung der Einhebung des bewilligten höheren Mietzinses, nur inter partes, nicht aber gegenüber den anderen Mietern, denen gegenüber der Vermieter den vollen erhöhten Mietzins fiktiv gutzubringen hat. Eine derartige Vereinbarung ist somit auf das Mietzinserhöhungsverfahren gemäß §§ 18, 19 MRG, dem alle Mieter als Parteien beizuziehen sind, ohne Einfluss.«
* § 18a, OGH **RS0070476** (`ECLI:AT:OGH0002:1991:RS0070476`, 5Ob112/91; 5Ob95/99b; 5Ob105/99y; 5Ob13/04d; 5Ob124/06f; 5Ob120/09x; 5Ob204/09z; 5Ob80/10s; 5Ob220/13h; 5Ob6/15s; 5Ob128/23v; 2024-03-12): »Der gesetzliche Auftrag, die vorläufige Erhöhung der Hauptmietzinse mit der voraussichtlichen definitiven Erhöhung zu begrenzen, kann nicht so verstanden werden, dass die Entscheidungsgrundlagen für eine vorläufige Mietzinserhöhung annähernd gleich vollständig und verlässlich sein müssen wie für die endgültige. Bei der in § 18a Abs 2 MRG vorgesehenen Entscheidung soll vielmehr prinzipiell mit den bereits vorliegenden Verfahrensergebnissen das Auslangen gefunden werden. Für eine spätere Anpassung der Fremdfinanzierungskosten (etwa auch unter Berücksichtigung von öffentlichen Mitteln zur Wohnhaussanierung) ist sogar noch im Fall einer "endgültigen" Erhöhung der Hauptmietzinse Vorsorge in § 19 Abs 3 MRG getroffen.«
* § 18a, OGH **RS0117153** (`ECLI:AT:OGH0002:2002:RS0117153`, 5Ob119/02i; 4Ob173/04a; 5Ob120/09x; 2009-09-01): »Sinn und Zweck einer Grundsatzentscheidung nach § 18a MRG ist es, in mehr oder minder groben Umrissen festzuhalten, ob und welche Instandsetzungsarbeiten eine Erhöhung des Hauptmietzinses rechtfertigen und innerhalb welchen Zeitraums die dafür erforderlichen Kosten aus dem Hauptmietzins zu decken sein werden. Auf Grund dieser Entscheidung sollen sich die Beteiligten lediglich ein ungefähres Bild machen können, welche Kosten einerseits der Vermieter auf den Mieter überwälzen und in welcher Zeit er mit der Hereinbringung rechnen kann und ein wie hoher Hauptmietzins andererseits von den Mietern zu zahlen sein wird.«
* § 18b, OGH **RS0118004** (`ECLI:AT:OGH0002:2003:RS0118004`, 5Ob58/03w; 2003-06-02): »Nach anderen Möglichkeiten, die Wärmedämmung eines Hauses als eine die Mietzinserhöhung nach §§ 18 ff MRG rechtfertigende Erhaltungsarbeit zu behandeln, ist erst zu suchen, wenn eine Subsumierung der Arbeiten unter §3 Abs2 Z 5 MRG ausscheidet. Sie allein deshalb den Sonderbestimmungen des § 18b MRG zu unterwerfen, weil die Anbringung der Wärmedämmung am verfahrensgegenständlichen Haus mit Mitteln gefördert wird, die auf Grund der Bestimmungen des Wohnhaussanierungsgesetzes gewährt worden sind, würde der Zielsetzung des § 18b MRG nicht gerecht, unter der Voraussetzung einer öffentlichen Förderung auch Maßnahmen der Verbesserung des Hauses in den Kreis jener Arbeiten einzubeziehen, die über eine Erhöhung der Hauptmietzinse finanziert werden können. Derartige Sanierungsmaßnahmen "gelten" in Verfahren zur Erhöhung der Hauptmietzinse als Erhaltungsarbeiten, was bei Erhaltungsarbeiten, die ohnehin im Katalog des §3 Abs 2 MRG enthalten sind, gar nicht erst fingiert werden muss.«
* § 18c, OGH **RS0107166** (`ECLI:AT:OGH0002:1997:RS0107166`, 5Ob2426/96t; 5Ob60/99f; 5Ob238/00m; 5Ob53/03k; 5Ob61/09w; 5Ob137/14d; 2014-09-04): »Die durch das 3.WÄG eingeführte Regelung des § 18c Abs 2 MRG sollte die Schaffung neuen Wohnraums im Wege der wohnungspolitisch erwünschten "Nachverdichtung" der bestehenden Gebäudesubstanz erleichtern. § 18c Abs 2 MRG ist daher im Zweifel so auszulegen, dass die Voraussetzungen, unter denen ein Mieter den Ausbau eines von ihm mitbenützten Dachbodens zu dulden hat, gegenüber der früheren Rechtslage vermindert und nicht erschwert werden.«
* § 18c, OGH **RS0107171** (`ECLI:AT:OGH0002:1997:RS0107171`, 5Ob2426/96t; 5Ob53/03k; 2003-09-09): »Es ist keineswegs unzulässig, die in § 18c Abs 2 MRG normierten Tatbestandsvoraussetzungen der Duldungspflicht des Mieters zu kombinieren.«
* § 18c, OGH **RS0107194** (`ECLI:AT:OGH0002:1997:RS0107194`, 6Ob2293/96s; 9Ob118/98p; 1998-04-29): »§ 18c MRG normiert keinen eigenen Kündigungsgrund. Die im Abs 2 dieser Gesetzesstelle angeordnete Duldungspflicht ist im außerstreitigen Verfahren durchzusetzen (§ 37 Abs 1 Z 5 MRG).«

Auswahl: Je Paragraph wurden die ersten zehn Rechtssätze abgefragt (§ 16a: 7 Treffer, § 17: 71, § 18: 90, § 18a: 27,
§ 18b: 3, § 18c: 10; mehr als zehn Treffer gibt es also bei § 17, § 18 und § 18a). Die oben stehenden sind gelesen und
eingeordnet; die übrigen wurden nur im Anfang gelesen und gestrichen, weil sie Verfahrens- oder Einzelfragen betreffen
(Gemeindeverfahren, Hausbegriff, Hauptmietzinsabrechnung im Einzelfall, Wiederholungen derselben Rechtssätze unter
mehreren Paragraphen), die das Modell nicht abbildet.

## Spannungen

**Rechtsprechung neben dem Wortlaut (nicht modelliert):**
* § 17 Abs 1 MRG kennt nur den Schlüssel nach Nutzflächen oder die schriftliche Vereinbarung mit allen Mietern. Die
  Rechtsprechung berichtet eine Ausnahme: »Ausnahmsweise wurde von der Rechtsprechung einem Mieter, der unverhältnismäßig
  hohe Betriebskosten (zum Beispiel Wasserkosten) verursacht, das Übermaß auferlegt« (OGH RS0107467); beim bloß geringeren
  Wasserverbrauch gilt dagegen der allgemeine Schlüssel. Das Modell rechnet nur den Nutzflächenschlüssel
  (`kostenanteil`).
* § 17 Abs 3 Satz 2 spricht von der „Baubewilligung nach dem 1. Jänner 1985“; ob ein Bescheid am 1. Jänner 1985 selbst
  genügt, folgt aus „nach“: er genügt nicht (`grundlage_grenzfaelle`).
* § 18 Abs 5 Z 1 nennt 0,66 Euro und verweist auf die Valorisierung nach § 16 Abs 6; die Anmerkung nennt die späteren Beträge
  (im RIS zuletzt 1,12 Euro ab 1. Juli 2023; seit 1. April 2026 1,13 Euro nach der Verlautbarung der Statistik Austria). Das Modell nimmt die Grenze als Parameter.

## Befunde

* **Zinsanpassungsklauseln (§ 16a):** Beide Klauseln des Abs 1 sind unwirksam, andere Vereinbarungen erfasst die Bestimmung
  nicht (und auch nicht als wirksam; `klauseln_unwirksam_sonstige_nicht_erfasst`). War die Klausel Beweggrund, gilt die
  frühere Vereinbarung weiter (`beweggrund_entscheidet`).
* **Kostenverteilung (§ 17):** Der Anteil wächst mit der Nutzfläche, das ganze Haus trägt alles
  (`kostenanteil_monoton`, `ganzes_haus_traegt_alles`, `kostenanteil_nie_ueber_gesamt`); für eine Aufteilung nach
  Verbrauch braucht es zwei Drittel der Mieter und Schriftform (`zwei_drittel_grenzfall`), rechnerisch ermittelte Anteile
  höchstens für 20 vH der Fläche (`zwanzig_prozent_grenzfall`). Die Berechnungsgrundlage hat beidseitige Grenzfälle bei 3 vH
  Abweichung und beim Stichtag 1. Jänner 1985 (`grundlage_grenzfaelle`).
* **Erhöhung (§ 18):** Der Fehlbetrag ist null, wenn Reserven die Kosten genau decken (`erhoehung_grenzfaelle`); die
  Bauverwaltung zählt nur bis 5 vH (`bauverwaltung_fuenf_prozent`); Anhebung nach Abs 2 und Verteilung nach Abs 3 decken
  das Erfordernis genau (`abs2_und_abs3_decken_erfordernis`); der Ausschluss nach Abs 5 hat beidseitige Grenzfälle bei
  der Grenze und bei vier Jahren (`abs5_grenzfaelle`), und trifft er nicht zu, folgt daraus keine Erlaubnis.
* **Vorläufige Erhöhung (§ 18a):** höchstens so hoch wie die voraussichtlich endgültige (`vorlaeufig_grenzfall`),
  Ausgleich nach dem endgültigen Betrag (`ausgleich_vorzeichen`), ohne Verpflichtungserklärung keine vorläufige Erhöhung
  (`ohne_verpflichtung_keine_vorlaeufige_erhoehung`).
* **Sanierung und Neuerrichtung (§§ 18b, 18c):** `sanierung_nie_mehr_als_erhaltung`, `sanierung_grenzfall`; die Duldung nach
  § 18c Abs 2 hat drei Alternativen (`eine_alternative_genuegt`); die Reserve deckt zuerst (`reserve_und_fehlbetrag`).

**Annahmen:**

* Beträge in Cent, Flächen im Anteil in beliebiger gleicher Einheit, die Nutzfläche in Quadratzentimetern (ohne Rundung).
* Rundung des Kostenanteils auf den Cent abwärts, der Wortlaut sagt dazu nichts.
* „Mehrheit von mindestens zwei Dritteln“ als `3 * dafür ≥ 2 * gesamt`.
* Wertungen (Gleichwertigkeit, Angemessenheit der Frist) sind Eingaben mit Voreinstellung `offen`.

## Nicht modelliert


* @nicht-modelliert p17/abs1a/satz2: Duldungspflicht des Mieters für die Erfassung der Verbrauchsanteile bei Vorliegen der Vereinbarung: Pflicht ohne Zahl, Frist oder Betrag
* @nicht-modelliert p18/abs1/z4: notwendiges Kapital samt Geldbeschaffungskosten, Tilgung und angemessener Verzinsung: Finanzierungsrechnung ohne feste Zahl (der Zinssatz ist „angemessen“), RS0070224 verlangt die günstigste zumutbare Finanzierung
* @nicht-modelliert p18/abs1/z5: Pauschalbetrag für laufende Erhaltungsarbeiten und Steuern nach freier Überzeugung (§ 273 ZPO): richterliches Ermessen ohne Zahl
* @nicht-modelliert p18/abs4: Vorbehalt der Überprüfung der Einwendungen gegen die Hauptmietzinsabrechnung und Festsetzung der Reserven nach freier Überzeugung: Verfahrensermessen ohne Zahl, Frist oder Schwelle
* @nicht-modelliert p18a/abs2/satz4: Rückerstattung der Mehrbeträge samt angemessener Verzinsung bei Verletzung der Durchführungspflicht: der Zinssatz ist „angemessen“ ohne Zahl, der Betrag ist die Summe der Mehrbeträge

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16a, 17, 18, 18a, 18b, 18c MRG (Zinsanpassungsklauseln, Kostenverteilung, Erhöhung der Hauptmietzinse), OGH RS0107467, RS0070224, RS0034039 | `beweggrund_entscheidet`, `kostenanteil_monoton`, `zwei_drittel_grenzfall`, `grundlage_grenzfaelle`, `erhoehung_grenzfaelle`, `abs5_grenzfaelle`, `sanierung_nie_mehr_als_erhaltung`

namespace AustrianLawLean.MRG.Hauptmietzinserhoehung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 16a: Zinsanpassungsklauseln -/

/-- Art einer Vereinbarung über die Anpassung des Hauptmietzinses an eine Gesetzesänderung. -/
inductive Klausel
  /-- Satz 1: Erhöhung des Hauptmietzinses für den Fall einer Änderung der gesetzlichen Vorschriften über die
      Höhe des Hauptmietzinses. -/
  | erhoehungBeiRechtsaenderung
  /-- Satz 2: Verpflichtung des Mieters, für diesen Fall eine neue Mietzinsvereinbarung abzuschließen. -/
  | verpflichtungZuNeuerVereinbarung
  /-- Jede andere Vereinbarung (zum Beispiel eine Wertsicherung). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Folge nach § 16a Abs 1. -/
inductive Folge
  /-- Die Vereinbarung ist rechtsunwirksam. -/
  | unwirksam
  /-- § 16a Abs 1 erfasst die Vereinbarung nicht; über ihre Wirksamkeit sagt die Bestimmung nichts. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Rechtsunwirksam sind Klauseln nach Satz 1 und 2; andere Vereinbarungen erfasst § 16a nicht (daraus folgt
    nicht, dass sie wirksam sind).
    @key p16a/abs1 -/
def folge : Klausel → Folge
  | .erhoehungBeiRechtsaenderung => .unwirksam
  | .verpflichtungZuNeuerVereinbarung => .unwirksam
  | .sonstige => .nichtErfasst

/-- Der Hauptmietzins nach Abs 2: War das Vorliegen einer Zinsanpassungsklausel Beweggrund für eine
    Mietzinsvereinbarung, ist diese rechtsunwirksam, und eine frühere Mietzinsvereinbarung gilt weiter.
    Ob die Klausel Beweggrund war, ist eine Wertung (Voreinstellung `offen`): dann `none`.
    @key p16a/abs2 -/
def geltenderHauptmietzins (frueher neu : Nat) (klauselWarBeweggrund : Wertung) : Option Nat :=
  match klauselWarBeweggrund with
  | .ja => some frueher
  | .nein => some neu
  | .offen => none

/-- **Satz:** Beide Klauseln des Abs 1 sind unwirksam, eine sonstige Vereinbarung ist nicht erfasst, nicht
    wirksam. -/
theorem klauseln_unwirksam_sonstige_nicht_erfasst :
    folge .erhoehungBeiRechtsaenderung = .unwirksam ∧ folge .verpflichtungZuNeuerVereinbarung = .unwirksam ∧
    folge .sonstige = .nichtErfasst := by decide

/-- **Satz:** War die Klausel Beweggrund, gilt die frühere Vereinbarung weiter, sonst die neue; offen bleibt
    offen. -/
theorem beweggrund_entscheidet (f n : Nat) :
    geltenderHauptmietzins f n .ja = some f ∧ geltenderHauptmietzins f n .nein = some n ∧
    geltenderHauptmietzins f n .offen = none := by simp [geltenderHauptmietzins]

/-! ## § 17: Verteilung der Gesamtkosten, Nutzfläche -/

/-- Anteil eines Mietgegenstandes an den Gesamtkosten des Hauses nach dem Verhältnis der Nutzflächen (Abs 1),
    in Cent, auf den Cent abwärts gerundet (der Wortlaut sagt zur Rundung nichts). Die Nutzfläche des
    Mietgegenstandes steht zur Nutzfläche aller vermieteten, vom Vermieter benützten oder trotz ihrer
    Vermietbarkeit nicht vermieteten Wohnungen oder sonstigen Mietgegenstände im Verhältnis. Haben alle
    Mieter schriftlich einen anderen Verteilungsschlüssel vereinbart, gilt dieser, das Modell rechnet ihn
    nicht (`none`). Ist die Gesamtfläche null, gibt es keinen Verhältniswert (`none`).
    @key p17/abs1 -/
def kostenanteil (nutzflaeche gesamtNutzflaeche gesamtkosten : Nat) (andererSchluesselVereinbart : Bool) : Option Nat :=
  if andererSchluesselVereinbart || gesamtNutzflaeche = 0 then none else some (gesamtkosten * nutzflaeche / gesamtNutzflaeche)

/-- **Satz:** Kein Mietgegenstand zahlt mehr als die Gesamtkosten, wenn seine Fläche in der Gesamtfläche
    enthalten ist. -/
theorem kostenanteil_nie_ueber_gesamt (n g k a : Nat) (hg : 0 < g) (hn : n ≤ g)
    (h : kostenanteil n g k false = some a) : a ≤ k := by
  have hg0 : g ≠ 0 := by omega
  simp [kostenanteil, hg0] at h
  subst h
  calc k * n / g ≤ k * g / g := Nat.div_le_div_right (Nat.mul_le_mul_left _ hn)
    _ = k := Nat.mul_div_cancel _ hg

/-- **Satz:** Das ganze Haus trägt alle Kosten (bei positiver Fläche). -/
theorem ganzes_haus_traegt_alles (g k : Nat) (hg : 0 < g) : kostenanteil g g k false = some k := by
  have hg0 : g ≠ 0 := by omega
  simp [kostenanteil, hg0, Nat.mul_div_cancel _ hg]

/-- **Satz:** Der Anteil wächst mit der Fläche. -/
theorem kostenanteil_monoton (n n' g k : Nat) (h : n ≤ n') :
    (kostenanteil n g k false).getD 0 ≤ (kostenanteil n' g k false).getD 0 := by
  by_cases hg : g = 0
  · simp [kostenanteil, hg]
  · simp [kostenanteil, hg]
    exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- **Satz (Beispiel):** Von 1000 m2 Gesamtfläche trägt eine Wohnung mit 50 m2 fünf Prozent; bei einer
    schriftlichen Vereinbarung aller Mieter über einen anderen Schlüssel rechnet das Modell nicht. -/
theorem kostenanteil_beispiel :
    kostenanteil 50 1000 200000 false = some 10000 ∧ kostenanteil 50 1000 200000 true = none ∧
    kostenanteil 50 0 200000 false = none := by decide

/-- Eine Aufteilung nach Verbrauchsanteilen (Abs 1a Satz 1) braucht die schriftliche Vereinbarung des
    Vermieters mit einer Mehrheit von mindestens zwei Dritteln der Mieter, nach der Anzahl der vermieteten
    Mietgegenstände (Grenzfall: genau zwei Drittel genügen). Außerdem müssen die Verbrauchsanteile mit
    wirtschaftlich vernünftigem Kostenaufwand durch Messvorrichtungen ermittelbar sein.
    @key p17/abs1a/satz1 -/
def verbrauchsaufteilungVereinbart (dafuer gesamt : Nat) (schriftlich messbar : Bool) : Bool :=
  3 * dafuer ≥ 2 * gesamt && schriftlich && messbar

/-- **Satz (Grenzfälle):** Von 9 Mietern genügen 6, nicht 5; ohne Schriftform genügt auch Einstimmigkeit nicht. -/
theorem zwei_drittel_grenzfall :
    verbrauchsaufteilungVereinbart 6 9 true true = true ∧ verbrauchsaufteilungVereinbart 5 9 true true = false ∧
    verbrauchsaufteilungVereinbart 9 9 false true = false := by decide

/-- Rechnerisch ermittelte Verbrauchsanteile (Abs 1a Satz 3): Die Nutzfläche, für die sie so ermittelt
    werden, darf 20 vH der Gesamtnutzfläche nicht übersteigen (Grenzfall: genau 20 vH sind zulässig).
    @key p17/abs1a/satz3 -/
def rechnerischErmittelbar (flaecheRechnerisch gesamtFlaeche : Nat) : Bool :=
  100 * flaecheRechnerisch ≤ 20 * gesamtFlaeche

/-- **Satz (Grenzfälle):** 200 von 1000 m2 sind zulässig, 201 nicht. -/
theorem zwanzig_prozent_grenzfall :
    rechnerischErmittelbar 200 1000 = true ∧ rechnerischErmittelbar 201 1000 = false := by decide

/-- Aufteilung des auf die allgemeinen Teile entfallenden Verbrauchsanteils nach den Nutzflächen (Satz 4);
    die abweichende Abrechnungsperiode darf zwölf Monate dauern (Satz 5).
    @key p17/abs1a/satz4-5 -/
def abrechnungsperiodeZulaessig (monate : Nat) : Bool := monate = 12

/-- Art eines Raumes für die Berechnung der Nutzfläche (Abs 2 Satz 2). -/
inductive Raumart
  /-- Räume und Flächen, die für Wohn- oder Geschäftszwecke geeignet sind. -/
  | wohnOderGeschaeft
  /-- Keller- und Dachbodenräume, die ihrer Ausstattung nach nicht für Wohn- oder Geschäftszwecke geeignet
      sind. -/
  | kellerOderDachbodenUngeeignet
  /-- Treppen. -/
  | treppe
  /-- Offene Balkone. -/
  | offenerBalkon
  /-- Terrassen. -/
  | terrasse
  deriving DecidableEq, Repr

/-- Zählt die Fläche zur Nutzfläche (Satz 2)?
    @key p17/abs2/satz2 -/
def zaehltZurNutzflaeche : Raumart → Bool
  | .wohnOderGeschaeft => true
  | _ => false

/-- Nutzfläche in Quadratzentimetern: die gesamte Bodenfläche abzüglich der Wandstärken und der im Verlauf
    der Wände befindlichen Durchbrechungen (Satz 1). Quadratzentimeter, damit die Rechnung ohne Rundung
    auskommt.
    @key p17/abs2/satz1 -/
def nutzflaeche (bodenflaeche wandstaerken durchbrechungen : Nat) : Nat :=
  bodenflaeche - wandstaerken - durchbrechungen

/-- Veränderungen der Nutzfläche durch bauliche Maßnahmen des Mieters im Inneren (einschließlich der
    Verglasung von Balkonen) bleiben bis zur Beendigung seines Miet- oder Nutzungsverhältnisses
    unberücksichtigt (Satz 3).
    @key p17/abs2/satz3 -/
def massgeblicheNutzflaeche (vorMassnahme nachMassnahme : Nat) (massnahmeDesMieters verhaeltnisBeendet : Bool) : Nat :=
  if massnahmeDesMieters && !verhaeltnisBeendet then vorMassnahme else nachMassnahme

/-- **Satz:** Bis zur Beendigung zählt die frühere Fläche, danach die neue. -/
theorem massnahme_des_mieters_zaehlt_erst_nach_ende :
    massgeblicheNutzflaeche 500000 600000 true false = 500000 ∧
    massgeblicheNutzflaeche 500000 600000 true true = 600000 ∧
    massgeblicheNutzflaeche 500000 600000 false false = 600000 := by decide

/-- **Satz:** Nur geeignete Räume zählen zur Nutzfläche; Keller, Treppen, offene Balkone und Terrassen
    nicht. -/
theorem nur_geeignete_raeume_zaehlen :
    zaehltZurNutzflaeche .wohnOderGeschaeft = true ∧ zaehltZurNutzflaeche .kellerOderDachbodenUngeeignet = false ∧
    zaehltZurNutzflaeche .treppe = false ∧ zaehltZurNutzflaeche .offenerBalkon = false ∧
    zaehltZurNutzflaeche .terrasse = false := by decide

/-- Wonach die Nutzfläche zu berechnen ist (Abs 3). -/
inductive Berechnungsgrundlage
  /-- Nach dem Naturmaß (Satz 1). -/
  | naturmass
  /-- Auf Grund des behördlich genehmigten Bauplans (Satz 2). -/
  | bauplan
  deriving DecidableEq, Repr

/-- Berechnungsgrundlage: Bei Gebäuden, für die die Baubewilligung nach dem 1. Jänner 1985 erteilt wurde, der
    behördlich genehmigte Bauplan, es sei denn, dass dies nicht möglich ist oder eine Abweichung vom Bauplan
    um mehr als 3 vH erwiesen wird; sonst das Naturmaß.
    @key p17/abs3 -/
def grundlage (baubewilligung : Datum) (bauplanMoeglich : Bool) (bauplanFlaeche erwieseneFlaeche : Nat) :
    Berechnungsgrundlage :=
  let abweichung := if bauplanFlaeche ≤ erwieseneFlaeche then erwieseneFlaeche - bauplanFlaeche
    else bauplanFlaeche - erwieseneFlaeche
  if Datum.lt ⟨1985, 1, 1⟩ baubewilligung && bauplanMoeglich && !(100 * abweichung > 3 * bauplanFlaeche)
  then .bauplan else .naturmass

/-- **Satz (Grenzfälle):** Eine Abweichung von genau 3 vH ändert nichts, mehr als 3 vH schon; die Bewilligung
    am 1. Jänner 1985 selbst reicht nicht („nach dem 1. Jänner 1985“). -/
theorem grundlage_grenzfaelle :
    grundlage ⟨1990, 5, 1⟩ true 10000 10300 = .bauplan ∧ grundlage ⟨1990, 5, 1⟩ true 10000 10301 = .naturmass ∧
    grundlage ⟨1985, 1, 1⟩ true 10000 10000 = .naturmass ∧ grundlage ⟨1985, 1, 2⟩ true 10000 10000 = .bauplan ∧
    grundlage ⟨1990, 5, 1⟩ false 10000 10000 = .naturmass := by decide

/-! ## § 18: Erhöhung der Hauptmietzinse -/

/-- Anrechenbare Kosten der Erhaltungsarbeit (Abs 1 Z 2): die angemessenen Baukosten einschließlich der Kosten
    der Bauverwaltung und Bauüberwachung, soweit diese zusammen 5 vH der Baukosten nicht überschreiten.
    @key p18/abs1/z2 -/
def anrechenbareKosten (baukosten bauverwaltung : Nat) : Nat :=
  baukosten + min bauverwaltung (baukosten * 5 / 100)

/-- Deckungsfehlbetrag (Abs 1 Z 1 und 2): die anrechenbaren Kosten gekürzt oder erhöht um die Summe der
    Mietzinsreserven (positiv) oder Mietzinsabgänge (negativ) der vorausgegangenen zehn Kalenderjahre samt
    Zuschüssen.
    @key p18/abs1/satz2 p18/abs1/z1 -/
def deckungsfehlbetrag (anrechenbareKosten : Nat) (summeReserven : Int) : Int := anrechenbareKosten - summeReserven

/-- Zulässiger Verteilungszeitraum: höchstens zehn Jahre (Abs 1 Z 3, ebenso § 18a Abs 1). Die Dauer im
    Einzelnen bestimmt das Gericht nach billigem Ermessen.
    @key p18/abs1/z3 p18a/abs1 -/
def verteilungszeitraumZulaessig (monate : Nat) : Bool := monate ≤ 120

/-- Eine Erhöhung kann begehrt werden, wenn die Kosten in der Summe der Reserven keine Deckung finden und die
    zu erwartenden Hauptmietzinseinnahmen des Verteilungszeitraums übersteigen (Abs 1 Satz 1).
    @key p18/abs1/satz1 -/
def erhoehungBegehrbar (kosten : Nat) (summeReserven : Int) (erwarteteEinnahmen : Nat) : Bool :=
  decide ((summeReserven : Int) < kosten) && erwarteteEinnahmen < kosten

/-- **Satz (Grenzfälle):** Decken die Reserven die Kosten genau, gibt es keinen Fehlbetrag und keine Erhöhung;
    ein Cent weniger Deckung genügt. Erhöhung auch nur, wenn die Einnahmen die Kosten nicht erreichen. -/
theorem erhoehung_grenzfaelle :
    deckungsfehlbetrag 1000 1000 = 0 ∧ deckungsfehlbetrag 1000 999 = 1 ∧ deckungsfehlbetrag 1000 (-50) = 1050 ∧
    erhoehungBegehrbar 1000 1000 0 = false ∧ erhoehungBegehrbar 1000 999 0 = true ∧
    erhoehungBegehrbar 1000 0 1000 = false ∧ erhoehungBegehrbar 1000 0 999 = true := by decide

/-- **Satz:** Die Bauverwaltung zählt höchstens bis zu 5 vH der Baukosten. -/
theorem bauverwaltung_fuenf_prozent :
    anrechenbareKosten 100000 5000 = 105000 ∧ anrechenbareKosten 100000 5001 = 105000 ∧
    anrechenbareKosten 100000 4999 = 104999 := by decide

/-- **Satz:** Die Zehn-Jahres-Grenze gilt beidseitig. -/
theorem verteilungszeitraum_grenzfall :
    verteilungszeitraumZulaessig 120 = true ∧ verteilungszeitraumZulaessig 121 = false := by decide

/-- Spielraum für die Anhebung niedriger Hauptmietzinse nach Abs 2: Summe der Beträge, um die der bisherige
    monatliche Hauptmietzins eines Mietgegenstandes unter dem nach Abs 1 Z 6 ausgewiesenen liegt (je Paar:
    bisheriger Hauptmietzins, ausgewiesener Betrag).
    @key p18/abs2 p18/abs1/z6 -/
def anhebungsspielraum (mietgegenstaende : List (Nat × Nat)) : Nat :=
  (mietgegenstaende.map fun p => p.2 - p.1).foldr (· + ·) 0

/-- Der Teil des monatlichen Deckungserfordernisses, der durch Anhebung nach Abs 2 gedeckt wird: nicht mehr als
    der Spielraum und nicht mehr als das Erfordernis. Das ist die Feststellung nach Abs 1 Z 7, ob oder
    inwieweit das Deckungserfordernis in der Gesamtsumme Deckung findet.
    @key p18/abs1/z7 -/
def gedecktDurchAnhebung (erfordernis spielraum : Nat) : Nat := min erfordernis spielraum

/-- Der nach Abs 3 auf alle Hauptmieter nach den Nutzflächen zu verteilende nicht gedeckte Teil.
    @key p18/abs3 -/
def nichtGedeckterTeil (erfordernis spielraum : Nat) : Nat := erfordernis - gedecktDurchAnhebung erfordernis spielraum

/-- **Satz:** Anhebung nach Abs 2 und Verteilung nach Abs 3 decken das Erfordernis genau, nichts mehr und nichts
    weniger. -/
theorem abs2_und_abs3_decken_erfordernis (e s : Nat) :
    gedecktDurchAnhebung e s + nichtGedeckterTeil e s = e := by
  unfold nichtGedeckterTeil gedecktDurchAnhebung; omega

/-- **Satz:** Reicht der Spielraum, bleibt nach Abs 3 nichts zu verteilen. -/
theorem genug_spielraum_nichts_zu_verteilen (e s : Nat) (h : e ≤ s) : nichtGedeckterTeil e s = 0 := by
  unfold nichtGedeckterTeil gedecktDurchAnhebung; omega

/-- **Satz (Beispiel):** Zwei Mietgegenstände mit Hauptmietzins 100 und 150 gegenüber ausgewiesenen 300 und 200
    haben einen Spielraum von 250; wer schon darüber liegt, trägt nichts bei. -/
theorem spielraum_beispiel :
    anhebungsspielraum [(100, 300), (150, 200)] = 250 ∧ anhebungsspielraum [(400, 300)] = 0 := by decide

/-- Ausschluss der Erhöhung für eine Wohnung nach Abs 5: Kategorie D mit einem Hauptmietzins über der
    valorisierten Grenze (Gesamtbetrag in Cent je Monat und Nutzfläche in cm2, verglichen durch Kreuzmultiplikation mit
    der Grenze in Cent je m2 und Monat, damit Bruchteile eines Cent je m2 nicht verloren gehen; das Gesetz nennt 0,66 Euro als Ausgangswert, die Anmerkung die
    späteren Beträge, die Grenze ist ein Parameter) oder befristeter Hauptmietvertrag mit weniger als vier
    Jahren vereinbarter Dauer (48 Monate). Trifft kein Ausschluss zu, folgt daraus nichts: die Erhöhung
    richtet sich dann nach Abs 1 bis 4.
    @key p18/abs5 -/
def erhoehungAusgeschlossen (kategorieD : Bool) (hauptmietzinsCent nutzflaecheCm2 grenzeCent : Nat)
    (befristet : Bool) (vertragsdauerMonate : Nat) : Bool :=
  (kategorieD && 0 < nutzflaecheCm2 && grenzeCent * nutzflaecheCm2 < hauptmietzinsCent * 10000) ||
    (befristet && vertragsdauerMonate < 48)

/-- Der Ausgangswert der Grenze nach dem Wortlaut: 0,66 Euro je m2 und Monat, in Cent. -/
def grenzeKategorieDAusgangswert : Nat := 66

/-- **Satz (Grenzfälle):** Genau an der Grenze wird nicht ausgeschlossen, einen Cent darüber schon; vier Jahre
    genau schließen nicht aus, 47 Monate schon. -/
theorem abs5_grenzfaelle :
    erhoehungAusgeschlossen true 3300 500000 grenzeKategorieDAusgangswert false 0 = false ∧
    erhoehungAusgeschlossen true 3301 500000 grenzeKategorieDAusgangswert false 0 = true ∧
    erhoehungAusgeschlossen true 3320 500000 grenzeKategorieDAusgangswert false 0 = true ∧
    erhoehungAusgeschlossen true 3300 0 grenzeKategorieDAusgangswert false 0 = false ∧
    erhoehungAusgeschlossen false 500 500000 grenzeKategorieDAusgangswert true 48 = false ∧
    erhoehungAusgeschlossen false 500 500000 grenzeKategorieDAusgangswert true 47 = true := by decide

/-- **Satz:** Eine höhere (valorisierte) Grenze lässt mehr Hauptmietzinse zu (Monotonie in der Grenze). -/
theorem hoehere_grenze_schliesst_weniger_aus (k : Bool) (h f g g' : Nat) (b : Bool) (m : Nat) (hg : g ≤ g') :
    erhoehungAusgeschlossen k h f g' b m = true → erhoehungAusgeschlossen k h f g b m = true := by
  unfold erhoehungAusgeschlossen
  have := Nat.mul_le_mul_right f hg
  cases k <;> cases b <;> simp <;> omega

/-! ## § 18a: Grundsatzentscheidung und vorläufige Erhöhung -/

/-- Die vorläufige Erhöhung darf das voraussichtliche Ausmaß der endgültigen Erhöhung nicht übersteigen
    (Abs 2 Satz 2); Grenzfall: gleich hoch ist zulässig.
    @key p18a/abs2/satz2 -/
def vorlaeufigeErhoehungZulaessig (vorlaeufig voraussichtlichEndgueltig : Nat) : Bool :=
  vorlaeufig ≤ voraussichtlichEndgueltig

/-- Ausgleich nach Abs 2 Satz 3: Werden bei der endgültigen Entscheidung andere Ausstattungskategorien
    zugrunde gelegt, zahlt der Hauptmieter die Differenz nach (positiv) oder bekommt sie zurück (negativ).
    @key p18a/abs2/satz3 -/
def ausgleich (vorlaeufigGezahlt endgueltigGeschuldet : Nat) : Int := (endgueltigGeschuldet : Int) - vorlaeufigGezahlt

/-- **Satz:** Zahlt der Mieter vorläufig genau das Endgültige, bleibt nichts auszugleichen; eine zu niedrige
    vorläufige Zahlung führt zu einer Nachzahlung, eine zu hohe zu einer Rückerstattung. -/
theorem ausgleich_vorzeichen :
    ausgleich 100 100 = 0 ∧ 0 < ausgleich 100 120 ∧ ausgleich 120 100 < 0 := by decide

/-- **Satz (Grenzfälle):** Die vorläufige Erhöhung bis zur voraussichtlichen endgültigen ist zulässig, darüber
    nicht. -/
theorem vorlaeufig_grenzfall :
    vorlaeufigeErhoehungZulaessig 100 100 = true ∧ vorlaeufigeErhoehungZulaessig 101 100 = false := by decide

/-- Die Grundsatzentscheidung vor der Erhaltungsarbeit entscheidet zunächst dem Grunde nach (Abs 1); die
    vorläufige Erhöhung setzt voraus, dass sich der Vermieter verpflichtet, die Arbeiten innerhalb einer
    angemessenen Frist in Angriff zu nehmen und durchzuführen (Abs 2 Satz 1). Angemessen ist eine
    Wertung (Voreinstellung `offen`).
    @key p18a/abs2/satz1 -/
def vorlaeufigeErhoehungMoeglich (verpflichtungErklaert : Bool) (frist : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool verpflichtungErklaert) frist

/-- **Satz:** Ohne Verpflichtung des Vermieters gibt es keine vorläufige Erhöhung, auch wenn die Frist offen
    ist. -/
theorem ohne_verpflichtung_keine_vorlaeufige_erhoehung (f : Wertung) :
    vorlaeufigeErhoehungMoeglich false f = .nein := by
  cases f <;> rfl

/-! ## § 18b: Sanierungsmaßnahmen -/

/-- Eine Sanierungsmaßnahme gilt in den Verfahren nach §§ 18 und 18a als Erhaltungsarbeit, wenn sie mit
    Mitteln nach dem Wohnhaussanierungsgesetz gefördert wird, die Darlehen innerhalb von höchstens zehn Jahren
    zurückzuzahlen sind und zur Finanzierung eine Erhöhung der Hauptmietzinse notwendig ist.
    @key p18b/t1/satz1 -/
def sanierungGiltAlsErhaltung (gefoerdertNachWSG : Bool) (rueckzahlungMonate : Nat) (erhoehungNoetig : Bool) : Bool :=
  gefoerdertNachWSG && rueckzahlungMonate ≤ 120 && erhoehungNoetig

/-- Die Erhöhung darf nicht das Ausmaß übersteigen, das sich bei bloßer Durchführung von Erhaltungsarbeiten
    ohne Förderung ergäbe (Satz 2).
    @key p18b/t1/satz2 -/
def erhoehungBeiSanierung (beantragt beiBlosserErhaltung : Nat) : Nat := min beantragt beiBlosserErhaltung

/-- **Satz:** Die Erhöhung bei Sanierung übersteigt nie die bei bloßer Erhaltung. -/
theorem sanierung_nie_mehr_als_erhaltung (a b : Nat) : erhoehungBeiSanierung a b ≤ b := by
  unfold erhoehungBeiSanierung; omega

/-- **Satz (Grenzfälle):** Zehn Jahre Rückzahlung gelten noch, elf nicht. -/
theorem sanierung_grenzfall :
    sanierungGiltAlsErhaltung true 120 true = true ∧ sanierungGiltAlsErhaltung true 121 true = false ∧
    sanierungGiltAlsErhaltung true 5 false = false := by decide

/-! ## § 18c: Nachträgliche Neuerrichtung von Mietgegenständen -/

/-- Die neu errichteten Wohnungen oder Geschäftsräumlichkeiten sind hinsichtlich ihrer Errichtungskosten als
    eigene wirtschaftliche Einheit zu behandeln (Abs 1). Ergebnis: Sie bilden eine eigene Einheit, wenn sie durch
    Auf-, Ein-, Um- oder Zubau nachträglich neu errichtet werden.
    Kennzeichnung: Diese Definition gibt ihre Eingabe unverändert weiter; sie ist ein benannter Parameter für die
    Stelle, keine Rechenregel (die Wertung oder Tatsache liefert der Aufrufer).
    @key p18c/abs1 -/
def eigeneWirtschaftlicheEinheit (nachtraeglichNeuErrichtet : Bool) : Bool := nachtraeglichNeuErrichtet

/-- Duldung der Baumaßnahmen trotz entgegenstehender Benützungsrechte (Abs 2): wenn gleichwertige
    Benützungsrechte oder die sonstige Möglichkeit zur gleichwertigen Befriedigung der Interessen eingeräumt
    werden oder der Verlust des Benützungsrechts abgegolten wird. Die Voraussetzungen sind Alternativen und
    können kombiniert werden (OGH RS0107171). Gleichwertigkeit und Abgeltung sind Wertungen.
    @key p18c/abs2 -/
def duldungspflicht (gleichwertigeRechte sonstigeMoeglichkeit verlustAbgegolten : Wertung) : Wertung :=
  Wertung.oder gleichwertigeRechte (Wertung.oder sonstigeMoeglichkeit verlustAbgegolten)

/-- **Satz:** Eine einzige erfüllte Alternative genügt, auch wenn die übrigen offen sind; fehlen alle
    festgestellt, besteht keine Duldungspflicht. -/
theorem eine_alternative_genuegt :
    duldungspflicht .ja .offen .offen = .ja ∧ duldungspflicht .offen .nein .ja = .ja ∧
    duldungspflicht .nein .nein .nein = .nein ∧ duldungspflicht .nein .offen .nein = .offen := by decide

/-- Ausweis der Kosten als Ausgabe der Hauptmietzinsabrechnung (Abs 3): soweit die Baumaßnahmen in
    absehbarer Zeit notwendig werdende Erhaltungsarbeiten ersetzen oder nützliche Verbesserungen sind, nach
    Maßgabe des § 4 (`MRG.HauptUntermiete.vermieterMussDurchfuehren`).
    @key p18c/abs3 -/
def ausweisbareKosten (kosten ersetzteErhaltungsarbeiten nuetzlicheVerbesserungen : Nat) : Nat :=
  min kosten (ersetzteErhaltungsarbeiten + nuetzlicheVerbesserungen)

/-- Der aus der Mietzinsreserve zu deckende Teil und der Fehlbetrag, der nach §§ 18, 18a, 18b und 19 zu decken
    ist (Abs 4).
    @key p18c/abs4 -/
def fehlbetragNachReserve (kosten mietzinsreserve : Nat) : Nat := kosten - min kosten mietzinsreserve

/-- **Satz:** Die Reserve deckt zuerst; Reserve und Fehlbetrag ergeben die ausgewiesenen Kosten. -/
theorem reserve_und_fehlbetrag (k r : Nat) : min k r + fehlbetragNachReserve k r = k := by
  unfold fehlbetragNachReserve; omega

/-- **Satz (Grenzfall):** Reicht die Reserve genau, bleibt kein Fehlbetrag; ein Cent weniger ergibt einen
    Cent Fehlbetrag. -/
theorem fehlbetrag_grenzfall :
    fehlbetragNachReserve 1000 1000 = 0 ∧ fehlbetragNachReserve 1000 999 = 1 ∧ fehlbetragNachReserve 1000 2000 = 0 := by
  decide

/-- **Satz:** Die ausweisbaren Kosten übersteigen nie die Kosten der Baumaßnahme. -/
theorem ausweisbar_nie_ueber_kosten (k e n : Nat) : ausweisbareKosten k e n ≤ k := by
  unfold ausweisbareKosten; omega


theorem abrechnungsperiode_faelle :
    abrechnungsperiodeZulaessig 12 = true ∧ abrechnungsperiodeZulaessig 11 = false ∧
    abrechnungsperiodeZulaessig 13 = false := by decide

theorem nutzflaeche_beispiel : nutzflaeche 1000 100 50 = 850 := by decide

theorem grundlage_bauplan_groesser :
    grundlage ⟨1986, 1, 1⟩ true 1000 970 = .bauplan ∧ grundlage ⟨1986, 1, 1⟩ true 1000 969 = .naturmass ∧
    grundlage ⟨1986, 1, 1⟩ true 970 1000 = .naturmass ∧ grundlage ⟨1986, 1, 1⟩ true 1000 1030 = .bauplan := by
  decide +kernel

theorem verteilungszeitraum_grenzen :
    verteilungszeitraumZulaessig 0 = true ∧ verteilungszeitraumZulaessig 1 = true ∧
    verteilungszeitraumZulaessig 120 = true ∧ verteilungszeitraumZulaessig 121 = false := by decide

theorem wirtschaftliche_einheit_faelle :
    eigeneWirtschaftlicheEinheit true = true ∧ eigeneWirtschaftlicheEinheit false = false := by decide

theorem ausweisbar_beispiel : ausweisbareKosten 1000 300 200 = 500 ∧ ausweisbareKosten 400 300 200 = 400 := by decide

theorem erhoehung_ausgeschlossen_kleine_flaeche :
    erhoehungAusgeschlossen true 1 1 66 false 0 = true ∧ erhoehungAusgeschlossen true 100 15151 66 false 0 = true ∧
    erhoehungAusgeschlossen true 100 15152 66 false 0 = false := by decide

end AustrianLawLean.MRG.Hauptmietzinserhoehung
