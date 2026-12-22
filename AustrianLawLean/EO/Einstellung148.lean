import AustrianLawLean.EO.Versteigerung133
import AustrianLawLean.EO.Einstellung128
import AustrianLawLean.EO.Pfandrecht88
import AustrianLawLean.EO.Einstellung39
import AustrianLawLean.EO.Saeumnis55a
import AustrianLawLean.Grundlagen.DatumJahre

/-!
# Einstellung der Zwangsversteigerung, Verständigung, Ausscheiden eines Gläubigers, Löschung der Anmerkungen und Pfandrechtseintragung (§§ 148, 149, 150, 151, 152 EO)

Das Modul erfasst die Einstellung des Versteigerungsverfahrens durch Beschluss nach Einlösung der Forderung, nach dem Abstehen des betreibenden Gläubigers vor Beginn der Versteigerung (mit `Einstellung39.Erklaerung39` und `Einstellung39.einstellung39`) samt der Sperre einer neuen Versteigerung für ein halbes Jahr und nach Erlag der vollen Befriedigung durch den Verpflichteten (§ 148); die Verständigung von Einstellung und Aufschiebung (mit `Versteigerung133.zustellung136`, abgeglichen mit `Einstellung128.einstellungsfolge130`) und die Belehrung über die Befugnisse nach § 152 (§ 149); die Fortsetzung zugunsten der übrigen betreibenden Gläubiger, wenn der Grund nicht gegen alle wirkt (§ 150, mit `Einstellung39.Grund39` und `Einstellung39.Grund40`); die Löschung der bücherlichen Anmerkungen nach vierzehn Tagen (§ 151, über `Saeumnis55a.fristEnde56`); und die Einverleibung des Pfandrechts im Rang der Anmerkung mit der Rekursfrist von 14 Tagen (§ 152, über `Pfandrecht88.rekursRechtzeitig89` und `Pfandrecht88.bewilligung88`). Die bewilligte Versteigerung je betreibender Gläubiger ist der gemeinsame Typ `Versteigerung133.Einleitung133` (Exekutionsobjekt und Zeitpunkt der Anmerkung).

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 148 (`NOR40233730`), § 149 (`NOR40233737`), § 150 (`NOR40233738`), § 151 (`NOR40233739`), § 152 (`NOR40237087`).

Frühere Gliederung (gelesen, nur zum Einordnen der Rechtsprechung, gleiche Gesetzesnummer): Die §§ 148 bis 152 standen vor der Neugliederung durch BGBl. I Nr. 86/2021 als §§ 200, 205, 206, 207 und 208 in der EO (RIS-Anmerkung ‚früher § …‘ bei den geltenden Paragraphen). Fassung vom 30. Juni 2021 gelesen: § 200 (`NOR40009569`; die damaligen Z 2, 3 und 4 entsprechen den geltenden Z 1, 2 und 3, Z 1 aufgehoben durch BGBl. I Nr. 59/2000), § 205 (`NOR40009573`), § 206 (`NOR40009574`), § 208 (`NOR40009576`); § 207 ist nicht gelesen. Zum Vergleich gelesen: der geltende § 208 (`NOR40233714`; Rückerstattung der Früchte durch den Ersteher nach Aufhebung des Zuschlags).

Zitate:
* **§ 148 EO:**
  * § 148 Satz 1: „Außer den sonst in diesem Gesetz bezeichneten Fällen ist das Versteigerungsverfahren durch Beschluss einzustellen:“
  * § 148 Z 1: „wenn ein Pfandgläubiger die vollstreckbare Forderung, wegen deren Versteigerung bewilligt wurde, unter gleichzeitigem Ersatz aller dem Verpflichteten zur Last fallenden Kosten einlöst und Einstellung der Versteigerung beantragt; einen solchen Antrag kann auch der betreibende Gläubiger stellen, der die Forderungen aller übrigen betreibenden Gläubiger unter Ersatz der dem Verpflichteten zur Last fallenden Kosten einlöst;“
  * § 148 Z 2: „wenn der betreibende Gläubiger vor Beginn der Versteigerung von der Fortsetzung der Exekution absteht (§ 39 Abs. 1 Z 6 letzter Fall); wegen der vollstreckbaren Forderung des betreibenden Gläubigers kann vor Ablauf eines halben Jahres seit dem Antrag auf Einstellung eine neue Versteigerung nicht beantragt werden;“
  * § 148 Z 3: „wenn der Verpflichtete vor Beginn der Versteigerung allen betreibenden Gläubigern die volle Befriedigung ihrer vollstreckbaren Forderungen samt Nebengebühren und die Bezahlung der bis dahin aufgelaufenen Kosten des Versteigerungsverfahrens anbietet, die dazu erforderlichen Geldbeträge dem Richter, der den Versteigerungstermin leitet, übergibt oder gerichtlich erlegt und die Einstellung beantragt; soweit die Kosten des Versteigerungsverfahrens noch nicht bestimmt sind, ist zu deren Deckung ein vom Richter festzusetzender Betrag als Sicherstellung zu übergeben.“
* **§ 149 EO:**
  * § 149 Satz 1: „Von jeder Einstellung oder Aufschiebung eines Versteigerungsverfahrens sind neben dem Verpflichteten der betreibende Gläubiger sowie alle übrigen Personen besonders zu verständigen, die von den Vorfällen des Versteigerungsverfahrens jeweils durch Zustellung schriftlicher Beschlussausfertigungen zu benachrichtigen sind.“
  * § 149 Satz 2: „Von der rechtskräftigen Einstellung ist auch der nach § 190 oder § 199 bestellte Verwalter der Liegenschaft zu verständigen.“
  * § 149 Satz 3: „Der betreibende Gläubiger, zu dessen Gunsten die Einleitung des Versteigerungsverfahrens im Grundbuch angemerkt wurde, ist gleichzeitig von den ihm nach § 208 zustehenden Befugnissen und von der Frist zu verständigen, binnen deren diese Befugnisse auszuüben sind.“
* **§ 150 EO:**
  * § 150 Satz 1: „Erfolgt die Einstellung oder Aufschiebung aus einem Grunde, der nicht in gleicher Weise gegen alle Gläubiger wirkt, die das Versteigerungsverfahren betreiben (§§ 35 bis 37, 39, 40, 148 Z 2, 155, 157, 188), so ist das Versteigerungsverfahren zugunsten der übrigen betreibenden Gläubiger fortzusetzen.“
* **§ 151 EO:**
  * § 151 Abs 1: „Nach Ablauf von vierzehn Tagen seit rechtskräftiger Einstellung eines Versteigerungsverfahrens hat das Exekutionsgericht von amtswegen die Löschung aller auf dieses Versteigerungsverfahren sich beziehenden bücherlichen Anmerkungen zu veranlassen.“
  * § 151 Abs 2: „Erfolgt die Einstellung des Versteigerungsverfahrens nur in Ansehung eines oder einzelner Gläubiger, so sind nur diejenigen bücherlichen Anmerkungen zu löschen, welche zu Gunsten des aus dem Versteigerungsverfahren ausscheidenden Gläubigers eingetragen sind.“
* **§ 152 EO:**
  * § 152 Abs 1: „Innerhalb der in § 151 Abs. 1, angegebenen Frist können alle Gläubiger, zu deren Gunsten die Einleitung des Versteigerungsverfahrens im öffentlichen Buch angemerkt wurde (§ 137), beim Exekutionsgericht den Antrag stellen, dass in der Rangordnung dieser Anmerkung für ihre vollstreckbare Forderung das Pfandrecht auf die in Exekution gezogene Liegenschaft einverleibt werde.“
  * § 152 Abs 2 Satz 1: „Für die Bewilligung und den Vollzug dieser Einverleibung gelten die Bestimmungen des GBG mit der Abweichung, dass die Rekursfrist 14 Tage beträgt.“
  * § 152 Abs 2 Satz 2: „Einer solchen Einverleibung des Pfandrechtes steht nicht entgegen, dass die Liegenschaft inzwischen vom Verpflichteten veräußert wurde.“
  * § 152 Abs 3: „Dagegen kann einem nach Abs. 1 gestellten Antrag nicht Folge gegeben werden, wenn das Versteigerungsverfahren deshalb eingestellt wurde, weil ein Exekutionsverfahren zu Gunsten der bestimmten Forderung überhaupt unzulässig ist, weil der Exekutionstitel rechtskräftig aufgehoben oder unwirksam erklärt wurde oder weil der zu vollstreckende Anspruch berichtigt oder dem Gläubiger rechtskräftig aberkannt wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, unter der geltenden Nummer: § 148 (1 Treffer, gelesen), § 149 (0 Treffer), § 150 (37 Treffer), § 151 (20 Treffer), § 152 (13 Treffer); bei mehr als zehn Treffern sind nur die ersten zehn gelesen, die übrigen nicht gelesen. Alle gelesenen Rechtssätze unter den geltenden Nummern betreffen die Paragraphen gleicher Nummer vor der Neugliederung durch BGBl. I Nr. 86/2021 (Vadium, Übernahme von Lasten, geringstes Gebot, Meistbot) und sind für den geltenden Text nicht einschlägig. Zusätzlich abgefragt unter der früheren Nummer: § 200 (49 Treffer, nur die ersten zehn gelesen), § 205 (1 Treffer, gelesen), § 206 (3 Treffer, alle gelesen), § 207 (5 Treffer, alle gelesen), § 208 (17 Treffer, nur die ersten zehn gelesen). 0 Treffer heißt nur, dass unter dieser Abfrage nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Rechtssätze (Wortlaut bei nicht einschlägigen Rechtssätzen meist nur der erste Satz):
* § 148, OGH **RS0121593** (`ECLI:AT:OGH0002:2006:RS0121593`, 3Ob175/06s; 2006-11-30): »Eine ganz geringfügige Unterschreitung des für das Vadium festgesetzten Mindestbetrags (hier: 0,30EUR) steht seiner Annahme durch das Exekutionsgericht nicht entgegen.« Einordnung: Betrifft das Vadium nach dem früheren § 148 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen), nicht den geltenden § 148; nicht einschlägig.
* § 150, OGH **RS0108175** (`ECLI:AT:OGH0002:1997:RS0108175`, 8Ob2170/96t; 8Ob16/00m; 6Ob95/04w; 5Ob281/08x; 4Ob111/12w; 2Ob108/13s; 10Ob8/23h; 2023-03-28): »Offenkundige, nicht verbücherte Servituten müssen im Zwangsversteigerungsverfahren vom Ersteher nur nach Maßgabe ihres durch den Begründungsakt (vollendete Ersitzung; Schaffung der Offenkundigkeit) geschaffenen Ranges ohne beziehungsweise in Anrechnung auf das Meistbot übernommen werden.« Einordnung: Betrifft die Übernahme von Dienstbarkeiten durch den Ersteher nach dem früheren § 150 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 150, OGH **RS0003028** (`ECLI:AT:OGH0002:1950:RS0003028`, 2Ob25/50; 2Ob229/73 (2Ob230/73); 6Ob773/82; 2Ob632/87; 2Ob547/91; 10Ob68/98t; 1Ob128/98z; 7Ob14/99f; 4Ob285/00s; 7Ob176/01k; 1Ob300/01a; 5Ob141/04b; 7Ob142/04i; 8Ob11/23k; 2023-02-23): »Eine vertragliche, nicht verbücherte Dienstbarkeit ist gegenüber dem Rechtsnachfolger des Bestellers wirksam, wenn dieser von der Servitut Kenntnis hatte.« Einordnung: Betrifft die Übernahme von Dienstbarkeiten nach dem früheren § 150 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 150, OGH **RS0111211** (`ECLI:AT:OGH0002:1998:RS0111211`, 6Ob79/98f; 8Ob16/00m; 5Ob270/03x; 6Ob95/04w; 5Ob281/08x; 1Ob217/10h; 4Ob111/12w; 3Ob97/12d; 3Ob172/13k; 7Ob175/13f; 4Ob232/13s; 2Ob108/13s; 7Ob186/15a; 5Ob48/19y; 1Ob24/22v; 2022-02-21): »Die Offenkundigkeit einer Grunddienstbarkeit durchbricht den Eintragungsgrundsatz.« Einordnung: Betrifft die Übernahme von Dienstbarkeiten nach dem früheren § 150 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 150, OGH **RS0105725** (`ECLI:AT:OGH0002:1996:RS0105725`, 2Ob2344/96m; 3Ob2432/96k; 1Ob243/97k; 1Ob344/99s; 7Ob53/01x; 3Ob300/01s; 1Ob248/03g; 2Ob142/07g; 3Ob208/10z; 9Ob31/11s; 8Ob76/20i; 9Ob28/21i; 2021-05-27): »Der Erwerber der Bestandsache tritt mit deren Übergabe in das an ihr bestehende, durch Rechtsbesitz geschützte Bestandverhältnis ex lege ein. § 1121 ABGB dehnt die Vorschrift des § 1120 auf den Ersteher im Zwangsversteigerungsverfahren aus; für unverbücherte Bestandverträge besteht keinerlei Unterschied, der Ersteher tritt also gleich dem Erwerber in den Bestandvertrag einschließlich aller Sonderregelungen - außer hinsichtlich Kündigung - ein; die §§ 1120 f ABGB durchbrechen insofern den originären Charakter des Eigentumserwerbs durch Zuschlag.« Einordnung: Betrifft den Eintritt des Erstehers in Bestandverträge (früher § 150) (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 150, OGH **RS0003056** (`ECLI:AT:OGH0002:1985:RS0003056`, 1Ob611/85; 2Ob597/86; 7Ob539/87; 2Ob532/87; 6Ob668/90; 1Ob13/94; 8Ob613/93; 3Ob518/95; 8Ob2170/96t; 1Ob416/97a; 6Ob80/98b; 6Ob79/98f; 7Ob125/00h; 3Ob15/04h; 9Ob86/04v; 6Ob95/04w; 5Ob281/08x; 2Ob238/08a; 4Ob111/12w; 2Ob108/13s; 5Ob48/19y; 2019-06-13): »Der Ersteher im Zwangsversteigerungsverfahren hat nicht verbücherte und auch in den Versteigerungsbedingungen nicht erwähnte offenkundige Servituten wenn überhaupt, so jedenfalls nur nach Maßgabe ihres durch den Begründungsakt (vollendete Ersitzung; Schaffung der Offenkundigkeit; nicht hingegen durch Vertrag) geschaffenen Ranges ohne oder in Anrechnung auf das Meistbot zu übernehmen.« Einordnung: Betrifft die Übernahme von Dienstbarkeiten nach dem früheren § 150 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 150, OGH **RS0002893** (`ECLI:AT:OGH0002:1984:RS0002893`, 5Ob683/83; 2Ob527/86; 3Ob139/90 (3Ob1104/90); 8Ob547/93; 1Ob221/99b; 7Ob125/00h; 5Ob191/03d; 5Ob209/10m; 5Ob48/19y; 2019-06-13): »Der Umfang der vom Ersteher zu übernehmenden persönlichen Dienstbarkeiten wird ausschließlich durch die Versteigerungsbedingungen bestimmt.« Einordnung: Betrifft die Übernahme von Dienstbarkeiten nach dem früheren § 150 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 150, OGH **RS0003064** (`ECLI:AT:OGH0002:1983:RS0003064`, 7Ob523/83; 2Ob597/86; 8Ob547/93; 7Ob125/00h; 8Ob16/00m; 6Ob95/04w; 5Ob48/19y; 2019-06-13): »Nicht verbücherte, aber offenkundige Servituten sind vom Ersteher bei einer Zwangsversteigerung nur dann zu übernehmen, wenn sie bereits ersessen sind (wobei wegen des Erfordernisses des besseren Ranges in der Regel eine bereits längere Zeit zurückliegende Vollendung der Ersitzung notwendig sein wird.« Einordnung: Betrifft die Übernahme von Dienstbarkeiten nach dem früheren § 150 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 150, OGH **RS0013795** (`ECLI:AT:OGH0002:1977:RS0013795`, 7Ob563/77; 1Ob612/77 (1Ob613/77); 5Ob581/78; 6Ob612/82; 3Ob171/83; 3Ob103/86; 3Ob18/88; 8Ob528/91; 3Ob81/92 (3Ob82/92, 3Ob83/92); 8Ob547/93; 2Ob212/98k; 9Ob336/98x; 1Ob221/99b; 5Ob21/00z; 7Ob125/00h; 3Ob70/00s; 3Ob220/00z; 5Ob191/03d; 3Ob15/04h; 6Ob95/04w; 3Ob141/05i; 5Ob281/08x; 5Ob209/10m; 9Ob7/12p; 7Ob108/15f; 5Ob144/18i; 5Ob48/19y; 2019-06-13): »Die Versteigerungsbedingungen allein sind dafür maßgebend, welche Lasten der Ersteher zu übernehmen hat.« Einordnung: Betrifft die Übernahme von Lasten durch den Ersteher nach dem früheren § 150 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 150, OGH **RS0113377** (`ECLI:AT:OGH0002:2000:RS0113377`, 5Ob21/00z; 5Ob275/01d; 5Ob247/04s; 5Ob290/05s; 9Ob56/11t; 5Ob115/18z; 2018-07-18): »Bei der Kostenaufteilungsregel des § 19 WEG handelt es sich um eine von den exekutionsrechtlichen Vorschriften über die Übernahme von Belastungen eines versteigerten Miteigentumsanteils unabhängige Anspruchsgrundlage.« Einordnung: Betrifft den Ersteher im Wohnungseigentum (früher § 150) (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 150, OGH **RS0113376** (`ECLI:AT:OGH0002:2000:RS0113376`, 5Ob21/00z; 5Ob207/00b; 5Ob277/01y; 9Ob56/11t; 5Ob115/18z; 2018-07-18): »Mit dem Zuschlag in der Zwangsversteigerung ist der Ersteher in die Wohnungseigentümergemeinschaft eingetreten.« Einordnung: Betrifft den Ersteher im Wohnungseigentum (früher § 150) (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 151, OGH **RS0112363** (`ECLI:AT:OGH0002:1999:RS0112363`, 3Ob53/98k; 1999-08-25): »In den Fällen, in denen die gemeinsam zu versteigernden und eine unterschiedliche Widmung aufweisenden Grundstücke keine wirtschaftliche Einheit bilden, ist ebenfalls ein einheitliches geringstes Gebot festzusetzen, welches sich aber aus der Summe von zwei Dritteln des Wertes der als "Landgüter" anzusehenden Grundstücke und der Hälfte des Wertes der als "Häuser" geltenden Grundstücke zusammensetzt.« Einordnung: Betrifft das geringste Gebot nach dem früheren § 151 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 151, OGH **RS0112362** (`ECLI:AT:OGH0002:1999:RS0112362`, 3Ob53/98k; 1999-08-25): »Nach ständiger Rechtsprechung des Obersten Gerichtshofes ist zwar dann, wenn andere Grundstücke gemeinsam versteigert werden sollen, die teils als "Landgüter" und teils als "Häuser" anzusehen sind und die eine wirtschaftliche Einheit bilden, das geringste Gebot, je nachdem im Ganzen das eine oder andere überwiegt, immer einheitlich zu bemessen.« Einordnung: Betrifft das geringste Gebot nach dem früheren § 151 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 151, OGH **RS0003082** (`ECLI:AT:OGH0002:1928:RS0003082`, 4Ob250/28; 1Ob20/94; 1995-10-17): »Liegenschaften mit den ihr hauptsächliches Ertragsobjekt darstellenden industriellen Anlagen sind wie Häuser zu behandeln.« Einordnung: Betrifft das geringste Gebot nach dem früheren § 151 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 151, OGH **RS0002797** (`ECLI:AT:OGH0002:1971:RS0002797`, 3Ob123/71; 3Ob43/82; 3Ob113/86; 1986-12-10): »Soll beim geringsten Gebot von den gesetzlichen Bestimmungen abgewichen werden, müssen alle betreibenden Gläubiger zustimmen.« Einordnung: Betrifft das geringste Gebot nach dem früheren § 151 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 151, OGH **RS0003102** (`ECLI:AT:OGH0002:1986:RS0003102`, 3Ob83/86; 1986-09-17): »Nur ein Antrag auf Festsetzung eines unter der Verschleuderungsgrenze liegenden geringsten Gebotes ist unzulässig.« Einordnung: Betrifft das geringste Gebot nach dem früheren § 151 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 151, OGH **RS0003090** (`ECLI:AT:OGH0002:1937:RS0003090`, 1Ob61/37; 1Ob821/32; 3Ob171/83; 1984-07-04): »Für die Annahme der Eigenschaft eines Landgutes ist nicht erforderlich, daß die Land- und Forstwirtschaft die einzige oder doch die wichtigste Einkommensquelle für den Eigentümer ist.« Einordnung: Betrifft das geringste Gebot nach dem früheren § 151 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 151, OGH **RS0003097** (`ECLI:AT:OGH0002:1984:RS0003097`, 3Ob171/83; 1984-07-04): »Landgüter sind einen Komplex bildende behauste und unbehauste Grundstücke, die ausschließlich oder vorzugsweise der Land- und/oder Forstwirtschaft gewidmet sind.« Einordnung: Betrifft das geringste Gebot nach dem früheren § 151 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 151, OGH **RS0002922** (`ECLI:AT:OGH0002:1984:RS0002922`, 3Ob171/83; 1984-07-04): »Es dürfte der Absicht des Gesetzgebers, der Häuser und Landgüter einander gegenüberstellt, am besten entsprochen werden, wenn ohne Rücksicht darauf, ob eine Liegenschaft in einer größeren geschlossenen Ortschaft oder auf dem flachen Land liegt, solche Objekte, die aus Wohngebäuden und Grundstücken bestehen, dann nicht zu den Landgütern gezählt werden, wenn die Gebäude durch die Benützung als Wohnstätte oder zu industriellen oder gewerblichen Zwecken das eigentliche Ertragsobjekt bilden und bei denen die Grundstücke den Zwecken des Gebäudes dienen (zB Villa mit Park, Fabrik mit Nebengebäuden, Garten und Grundstücken, die Früchte nur zum eigenen Gebrauch der Bewohner liefern).« Einordnung: Betrifft das geringste Gebot nach dem früheren § 151 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 151, OGH **RS0002822** (`ECLI:AT:OGH0002:1984:RS0002822`, 6Ob601/82; 1984-06-07): »Trifft das Gericht als dem behördlichen Veräußerer im Liegenschaftszwangsversteigerungsverfahren gegenüber dem späteren Ersteher keine Rechtspflicht zur Festsetzung eines objektiv gerechtfertigten geringsten Gebotes, können auch diesbezüglich keine Sorgfaltspflichten des vom Gericht zur Schätzwertermittlung beigezogenen Sachverständigen gegenüber dem späteren Ersteher anerkannt werden.« Einordnung: Betrifft das geringste Gebot und die Schätzung nach dem früheren § 151 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 151, OGH **RS0002847** (`ECLI:AT:OGH0002:1984:RS0002847`, 6Ob601/82; 1984-06-07): »Dem Ersteher ist lediglich ein schutzwürdiges Interesse an einer klaren Umschreibung der in das Austauschverhältnis zu setzenden gegenseitigen Leistungen in den Versteigerungsbedingungen zuzubilligen.« Einordnung: Betrifft das geringste Gebot nach dem früheren § 151 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 152, OGH **RS0130084** (`ECLI:AT:OGH0002:2015:RS0130084`, 3Ob202/14y; 2015-03-18): »Für die Beurteilung, ob das Meistbot (bzw ein Teil des Meistbots) „zweifelsfrei“ zur Befriedigung der Ansprüche des Erstehers zu dienen hat, ist grundsätzlich der Grundbuchstand maßgebend.« Einordnung: Betrifft das Meistbot nach dem früheren § 152 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 152, OGH **RS0118254** (`ECLI:AT:OGH0002:2003:RS0118254`, 3Ob196/03z; 2003-10-22): »Es stellt einen Fall der Verminderung des bar zu erlegenden Betrags dar, wenn ein bei der Versteigerung zum Zuge kommender Buchberechtigter die Liegenschaft ersteht.« Einordnung: Betrifft das Meistbot nach dem früheren § 152 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 152, OGH **RS0118253** (`ECLI:AT:OGH0002:2003:RS0118253`, 3Ob196/03z; 2003-10-22): »Jedenfalls bei Fehlen für die Bewertung der Liegenschaftsanteile maßgebender Belastungen kann in der Exekution nach §§352ff EO (idF der EO-Novelle 2000) einem bisherigen Miteigentümer, der den Zuschlag erhalten hat, in sinngemäßer Anwendung des §152 Abs1 dritter und vierter Satz EO der Erlag des auf seinen bisherigen Anteil entfallenden Teils des Meistbots vom Exekutionsgericht auch ohne Zustimmung der übrigen bisherigen Miteigentümer erlassen werden.« Einordnung: Betrifft das Meistbot nach dem früheren § 152 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 152, OGH **RS0012381** (`ECLI:AT:OGH0002:1993:RS0012381`, 3Ob63/93; 8Ob270/00i; 2001-06-11): »Der Grund für die Verzinsung des Meistbotes liegt darin, daß mit der Erteilung des Zuschlages alle Nutzungen der Liegenschaft, aber auch alle Lasten, soweit sie nicht durch die Versteigerung erlöschen, auf den Ersteher übergehen (§ 156 EO), und daß dem Ersteher der bar zu erlegende Teil des Meistbotes nur gestundet wird.« Einordnung: Betrifft das Meistbot nach dem früheren § 152 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 152, OGH **RS0110232** (`ECLI:AT:OGH0002:1998:RS0110232`, 3Ob124/98a; 1998-06-24): »Bei Normativbedingungen ist das Meistbot bereits mit der Erteilung des Zuschlages und nicht erst mit dem Tag der Feststellung der Grundverkehrsbehörde, daß die Übertragung den Vorschriften des niederösterreichischen Grundverkehrsgesetzes entspricht, zu verzinsen.« Einordnung: Betrifft das Meistbot nach dem früheren § 152 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 152, OGH **RS0003109** (`ECLI:AT:OGH0002:1992:RS0003109`, 7Ob634/92; 1992-12-10): »Das Meistbot ist jenes Entgelt, gegen das dem Ersteher bei dem vom Gericht abzuschließenden publizistischen Verkaufsgeschäft die versteigerte Sache überlassen wird.« Einordnung: Betrifft das Meistbot nach dem früheren § 152 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 152, OGH **RS0003122** (`ECLI:AT:OGH0002:1979:RS0003122`, 1Ob574/79; 6Ob614/80; 1Ob676/86; 1986-11-17): »Das Rechtsverhältnis zwischen den Parteien und dem Gericht, bei dem ein Betrag erliegt, gehört dem öffentlichen Recht an.« Einordnung: Betrifft den gerichtlichen Erlag (früher § 152) (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 152, OGH **RS0002148** (`ECLI:AT:OGH0002:1980:RS0002148`, 3Ob145/80; 1980-11-26): »Eine Übernahme einer Forderung im Zuge des Verteilungsverfahrens ist im übrigen überhaupt nur in Ansehung pfandrechtlich sichergestellter Forderungen rechtlich möglich.« Einordnung: Betrifft die Übernahme von Forderungen bei der Meistbotsverteilung (früher § 152) (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 152, OGH **RS0003111** (`ECLI:AT:OGH0002:1969:RS0003111`, 3Ob40/69; 3Ob111/78; 1979-09-26): »Die rechtzeitige und vollständige Berichtigung des Meistbotes ist dem Ersteher überlassen.« Einordnung: Betrifft die Berichtigung des Meistbots nach dem früheren § 152 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* § 152, OGH **RS0003127** (`ECLI:AT:OGH0002:1971:RS0003127`, 3Ob97/71; 1971-09-15): »Im Hinblick auf § 152 Abs 2 EO ist die Bestimmung, das Vadium könne auch in eine andere als in die letzte Meistbotsrate eingerechnet werden, unzulässig.« Einordnung: Betrifft das Vadium und die Meistbotsraten nach dem früheren § 152 (Gliederung vor BGBl. I Nr. 86/2021; Folgerung aus dem Inhalt, die damalige Fassung ist nicht gelesen); nicht einschlägig.
* früher § 200 (heute § 148), OGH **RS0001493** (`ECLI:AT:OGH0002:1966:RS0001493`, 3Ob135/66; 3Ob96/26b; 2026-06-23): »Nach Beginn der Versteigerung ist auch eine Einstellung der Exektution nach § 39 Abs 1 Z 6 EO nicht mehr zulässig.« Einordnung: Rechtssatz zu früherer Gliederung (Normen: § 39 Abs 1 Z 6, früher § 200 Z 3 = heute § 148 Z 2). Bestätigt ‚vor Beginn der Versteigerung‘ in Z 2 und schließt nach dem Beginn auch die Einstellung nach § 39 Abs 1 Z 6 aus; gerechnet in `Einstellung39.einstellung39` (Spannung dort), hier `einstellung148z2_nach_beginn`.
* früher § 200 (heute § 148), OGH **RS0002844** (`ECLI:AT:OGH0002:1934:RS0002844`, 1Ob225/34; 2Ob419/54; 3Ob114/85; 3Ob135/88; 3Ob167/26v; 2026-10-28): »Das Exekutionsgericht kann den betreibenden Gläubiger zum Erlage eines Vorschusses auf die Kosten der Liegenschaftsschätzung mit der Androhung auffordern, es werde im Falle des Nichterlages angenommen werden, daß der betreibende Gläubiger mit der Einstellung der Exekution gemäß § 200 Z 3 EO einverstanden sei.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 200 Z 3 = heute § 148 Z 2, Fassung vom 30. 6. 2021 gelesen, `NOR40009569`). Über den Wortlaut hinaus (siehe Spannungen), gerechnet in `abstehen148`.
* früher § 200 (heute § 148), OGH **RS0003004** (`ECLI:AT:OGH0002:1962:RS0003004`, 3Ob27/62; 3Ob285/97a; 1997-10-15): »Bei Fortsetzung des Verkaufsverfahrens muß die Sechsmonatsfrist im Zeitpunkt der Beschlußfassung abgelaufen sein (daß der Antrag früher gestellt wurde, schadet nicht). Vgl auch ÖRZ 1955,186« Einordnung: Rechtssatz zu früherer Gliederung, zum Verkaufsverfahren (Fahrnisexekution über § 282 aF); für die Liegenschaft **Analogie** (siehe Spannungen), gerechnet in `sperreNach148`.
* früher § 200 (heute § 148), OGH **RS0108641** (`ECLI:AT:OGH0002:1997:RS0108641`, 3Ob285/97a; 1997-10-15): »Hat der Gläubiger nur einen Teil seines vollstreckbaren Anspruches mit Exekution durch Zwangsversteigerung einer Liegenschaft betrieben, diese aber in der Folge mit den Wirkungen des § 200 Z 3 EO eingestellt, gilt die Sperrfrist auch für den Fall, daß er um einen weiteren Teil seiner vollstreckbaren Forderung durch Zwangsversteigerung auf dieselbe Liegenschaft betreibt.« Einordnung: Rechtssatz zu früherer Gliederung (heute § 148 Z 2). Bestätigt, dass die Sperre die vollstreckbare Forderung erfasst, auch einen weiteren Teil (Quelle); `sperreNach148` liest dafür nur, ob es dieselbe Forderung ist. Zur Frage, ob nur dieselbe Liegenschaft gesperrt ist, sagt der Rechtssatz nichts über andere Liegenschaften (`Lesart148`).
* früher § 200 (heute § 148), OGH **RS0125153** (`ECLI:AT:OGH0002:2009:RS0125153`, 3Ob50/09p; 2009-06-23): »Die rechtskräftige Anordnung einer erneuten Versteigerung nach § 19 Abs 3 TirGVG hat nicht zur Folge, dass der betreibende Gläubiger wiederum bis zum Beginn der Versteigerung nach § 200 Z 3 EO von der Exekution abstehen könnte.« Einordnung: Rechtssatz zu früherer Gliederung. Folgerung: Maßgebend ist der erste Beginn der Versteigerung; die erneute Versteigerung nach Landesrecht (TirGVG, nicht modelliert) ist nicht abgebildet; `einstellungNach148z2` liest nur, ob die Versteigerung begonnen hat.
* früher § 200 (heute § 148), OGH **RS0002965** (`ECLI:AT:OGH0002:1967:RS0002965`, 3Ob5/67; 1Ob16/91; 3Ob32/02f; 2003-03-26): »Nach Abberaumung des Versteigerungstermins sind auch solche Übernahmsanträge zu berücksichtigen, die später als acht Tage nach dem für die Versteigerung in Aussicht genommenen Termin eingebracht worden sind.« Einordnung: Betrifft Übernahmsanträge nach dem früheren § 200 Z 1 (durch BGBl. I Nr. 59/2000 aufgehoben); nicht einschlägig.
* früher § 200 (heute § 148), OGH **RS0002982** (`ECLI:AT:OGH0002:1954:RS0002982`, 3Ob111/54 (3Ob112/54); 3Ob79/70; 3Ob136/73; 3Ob137/73; 3Ob166/93; 1993-10-20): »Der Ausspruch des Gerichtes, daß das Exekutionsverfahren gemäß §§ 200 Z 3, 282 EO eingestellt ist, hat nur deklarative Bedeutung und ist unanfechtbar.« Einordnung: Betrifft die Fahrnisexekution (§§ 280, 282 aF); nicht einschlägig.
* früher § 200 (heute § 148), OGH **RS0002305** (`ECLI:AT:OGH0002:1973:RS0002305`, 3Ob137/73; 3Ob135/84; 3Ob166/93; 1993-10-20): »Beschlüsse auf Einstellung des Verkaufsverfahrens sind nur dann anfechtbar, wenn sie bereits formell nicht durch § 280 Abs 2 EO gedeckt und daher vom Rechtsmittelausschluß des 6. Satzes dieser Gesetzesstelle nicht erfaßt sind, hingegen trotz Fehlerhaftigkeit unanfechtbar und rechtswirksam - also eine Verwertung innerhalb der Frist des § 200 Z 3 EO ausgeschlossen - wenn sie formell als Beschlußfassung nach § 280 Abs 2 EO anzusehen sind (Mit ausführlicher Stellungnahme zur Kritik Heller-Berger-Stix 1832, 1833 und den E 2 Ob 950/53, 3 Ob 111/54, 3 Ob 112/54, 3 Ob 343/53, 3 Ob 79/70).« Einordnung: Betrifft die Fahrnisexekution (§ 280 aF); nicht einschlägig.
* früher § 200 (heute § 148), OGH **RS0003034** (`ECLI:AT:OGH0002:1967:RS0003034`, 8Ob361/66; 6Ob78/69; 6Ob131/71; 1Ob96/72; 1Ob753/76; 8Ob528/85; 4Ob2328/96y; 7Ob2368/96b; 4Ob103/20f; 2020-08-11): »Auch dann, wenn der Verpflichtete den betreibenden Gläubiger dadurch befriedigt, dass er den geschuldeten Betrag einschließlich der Exekutionskosten dem Vollstreckungsorgan übergibt, um die Durchführung des angeordneten exekutiven Verkaufes der gepfändeten Gegenstände hintanzuhalten und die Einstellung der Exekution zu erwirken, liegt eine inkongruente Deckung nicht vor.« Einordnung: Betrifft die Insolvenzanfechtung (KO § 30) bei Zahlung an das Vollstreckungsorgan; nicht einschlägig.
* früher § 200 (heute § 148), OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält.« Einordnung: Betrifft die Bankgarantie als Sicherheitsleistung; für die Sicherstellung nach § 148 Z 3 nicht modelliert.
* früher § 205 und § 207 (heute §§ 149, 151), OGH **RS0003007** (`ECLI:AT:OGH0002:1974:RS0003007`, 3Ob70/74; 1974-04-24): »Das Unterbleiben der im § 205 Abs 1 EO zwingend vorgeschriebenen Verständigung der betreibenden Gläubigerin von den ihr nach § 208 Abs 1 EO zustehenden Befugnissen hemmt nicht den Beginn der Frist des § 207 Abs 1 EO, da das Gesetz eine solche Sanktion nicht enthält.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 205 = heute § 149, § 207 = heute § 151, § 208 = heute § 152; Fassung vom 30. 6. 2021 gelesen, `NOR40009573`). Bestätigt den Wortlaut: Die Frist läuft ab der Rechtskraft, gleich ob belehrt wurde (`fristEnde151` liest die Belehrung nicht).
* früher § 206 (heute § 150), OGH **RS0002983** (`ECLI:AT:OGH0002:1976:RS0002983`, 3Ob14/76; 1976-04-27): »Der im § 206 Abs 1 EO festgelegte Verfahrensgrundsatz gilt sinngemäß auch dann, wenn ein Einstellungs- oder Aufschiebungsgrund nicht für alle am Versteigerungsverfahren beteiligten Verpflichteten gegeben ist. Das Versteigerungsverfahren ist dann gegen die übrigen Verpflichteten fortzusetzen.« Einordnung: Rechtssatz zu früherer Gliederung (Fassung vom 30. 6. 2021 gelesen, `NOR40009574`). Über den Wortlaut hinaus (sinngemäß bei mehreren Verpflichteten; siehe Spannungen), gerechnet in `fortsetzungNach150`.
* früher § 206 (heute § 150), OGH **RS0002957** (`ECLI:AT:OGH0002:1976:RS0002957`, 3Ob14/76; 1976-04-27): »Bei einer Mehrheit von Verpflichteten kann im Regelfall nur jeder Verpflichtete die Einstellung, Einschränkung oder Aufschiebung der gegen ihn gerichteten Exekution beantragen, nicht aber auch der gegen andere Verpflichtete gerichteten Exekutionen.« Einordnung: Rechtssatz zu früherer Gliederung. Betrifft, wer bei mehreren Verpflichteten antragsberechtigt ist; nicht modelliert.
* früher § 206 (heute § 150), OGH **RS0001692** (`ECLI:AT:OGH0002:1972:RS0001692`, 3Ob56/72; 1972-06-08): »Der Umstand, daß die Aufschiebung der Exekution nicht gegen sämtliche betreibende Gläubiger beantragt wurde, schließt grundsätzlich nicht die Bewilligung der Aufschiebung nur gegen einen einzelnen Gläubiger aus.« Einordnung: Rechtssatz zu früherer Gliederung. Bestätigt, dass Gründe gegen einzelne Gläubiger wirken können (Quelle); `fortsetzungNach150` liest das als Wertung.
* früher § 207 (heute § 151), OGH **RS0002987** (`ECLI:AT:OGH0002:1974:RS0002987`, 3Ob70/74; 1974-04-24): »Wird bei einer Mehrheit von betreibenden Gläubigern das Versteigerungsverfahren hinsichtlich eines Gläubigers eingestellt (siehe § 207/2 EO), so beginnt die Frist des § 208 Abs 1 EO mit der Rechtskraft des diesen einzelnen Gläubiger betreffenden Einstellungsbeschlusses.« Einordnung: Rechtssatz zu früherer Gliederung. Bestätigt für Abs 2 die Rechtskraft des den einzelnen Gläubiger betreffenden Beschlusses als Beginn (Quelle; in `fristEnde151` ist sie die Eingabe).
* früher § 207 (heute § 151), OGH **RS0002985** (`ECLI:AT:OGH0002:1953:RS0002985`, 1Ob444/53; 3Ob22/61; 1961-02-01): »Die Frist des § 207 Abs 1 EO ist eine Präklusivfrist. Maßgebend ist daher das Einlangen des Antrages bei Gericht, nicht die Postaufgabe.« Einordnung: Rechtssatz zu früherer Gliederung. Über den Wortlaut hinaus (Präklusivfrist, Einlangen; siehe Spannungen), gerechnet in `fristgerecht152` und `einverleibungNach152`; der Teil zur Nebengebührenkaution ist nicht modelliert.
* früher § 207 (heute § 151), OGH **RS0002694** (`ECLI:AT:OGH0002:1955:RS0002694`, 7Ob384/55; 1955-09-14): »Bei einer Einstellung der Zwangsversteigerung nach § 12 AO ist die im Grundbuch haftende Anmerkung der Einleitung des Versteigerungsverfahrens nicht zu löschen.« Einordnung: Rechtssatz zu früherer Rechtslage (Ausgleichsordnung, nicht mehr in Kraft; Folgerung); nicht modelliert.
* früher § 207 (heute § 151), OGH **RS0001570** (`ECLI:AT:OGH0002:2005:RS0001570`, 5Ob281/04s; 3Ob153/09k; 2009-09-30): »§ 137 Abs 1 Satz 3 EO (idF der EO-Novelle 2000) eröffnet dem betreibenden Gläubiger die Möglichkeit, auf ein Pfandrecht im besseren Rang hinzuweisen.« Einordnung: Rechtssatz zu früherer Gliederung (§ 137 Abs 1 Satz 3 idF der EO-Novelle 2000, § 49 Abs 2 GBG); betrifft die Löschung durch das Grundbuchsgericht; nicht modelliert.
* früher § 208 (heute § 152), OGH **RS0002034** (`ECLI:AT:OGH0002:1971:RS0002034`, 3Ob52/71; 5Ob4/91; 5Ob122/92; 3Ob64/93; 5Ob281/00k; 3Ob191/10z; 3Ob239/11k; 5Ob165/25p; 2026-06-16): »Wird erst nach Ablauf der 14-tägigen Frist (§ 207 EO) eine Pfandrechtseinverleibung nach § 208 EO beantragt, so stellt die Bewilligung der Pfandrechtseinverleibung gemäß den §§ 87 ff EO im laufenden Rang ein zulässiges Minus dar.« Einordnung: Rechtssatz zu früherer Gliederung (Fassung vom 30. 6. 2021 gelesen, `NOR40009576`). Über den Wortlaut hinaus (siehe Spannungen), gerechnet in `laufenderRangNach152`.
* früher § 208 (heute § 152), OGH **RS0002516** (`ECLI:AT:OGH0002:1979:RS0002516`, 3Ob82/79; 3Ob2320/96i; 3Ob223/19v; 2020-02-26): »Im Falle eines Antrages nach § 208 EO sind die Voraussetzungen für diese Pfandrechtseinverleibung ohne Rücksicht darauf, ob die Anmerkung der Einleitung des Versteigerungsverfahrens zulässig war, selbständig zu prüfen, weil die nachträgliche Pfandrechtseinverleibung nach § 208 EO ihrem Wesen nach nichts anderes als eine neue zwangsweise Pfandrechtsbegründung besonderer Art ist.« Einordnung: Rechtssatz zu früherer Gliederung. Folgerung: `laufenderRangNach152` prüft die Voraussetzungen über `Pfandrecht88.bewilligung88`; für die Einverleibung im Rang der Anmerkung (`einverleibungNach152`) sind die Voraussetzungen des § 88 nicht modelliert.
* früher § 208 (heute § 152), OGH **RS0003000** (`ECLI:AT:OGH0002:1979:RS0003000`, 3Ob82/79; 1979-09-12): »Der Pfandrechtseinverleibung im Range der Anmerkung der Einleitung des Versteigerungsverfahrens steht das rangmäßig vor dieser einverleibte Belastungs- und Veräußerungsverbot zugunsten einer anderen Person entgegen.« Einordnung: Rechtssatz zu früherer Gliederung. Über den Wortlaut hinaus (siehe Spannungen), gerechnet in `hindernis152`.
* früher § 208 (heute § 152), OGH **RS0002994** (`ECLI:AT:OGH0002:1979:RS0002994`, 3Ob82/79; 1979-09-12): »Die Entscheidung über die Einverleibung des Pfandrechtes gemäß § 208 EO ist dem aus einem Veräußerungs- und Belastungsverbot Berechtigten zuzustellen.« Einordnung: Rechtssatz zu früherer Gliederung; betrifft die Zustellung im Grundbuchsverfahren; nicht modelliert.
* früher § 208 (heute § 152), OGH **RS0117665** (`ECLI:AT:OGH0002:2003:RS0117665`, 3Ob10/03x; 2003-05-28): »Auch ein gemäß § 208 Abs 1 EO einverleibtes Pfandrecht ermöglicht es, gemäß § 88 Abs 3 EO gegenüber späteren Erwerbern der Liegenschaft unmittelbar Exekution zu führen.« Einordnung: Rechtssatz zu früherer Gliederung (§ 88 Abs 3 aF = heute § 89 Abs 3 Satz 2, Folgerung). Die Wirkung gegen spätere Erwerber rechnet `Pfandrecht88.wirkung89`; hier nicht eigens modelliert.
* früher § 208 (heute § 152), OGH **RS0121345** (`ECLI:AT:OGH0002:2006:RS0121345`, 5Ob163/06s; 2006-10-03): »Der betreibende Gläubiger erlangt durch den aus den §§ 137 f, 208 EO ableitbaren Schutz- und Sicherungszweck insoweit eine dem einverleibten Pfandgläubiger ähnliche Stellung, als ab der zu seinen Gunsten erfolgten Anmerkung der Einleitung des Zwangsversteigerungsverfahrens die Absonderung von Teilwald- und Mitgliedschaftsrechten von der in Exekution gezogenen Stammsitzliegenschaft nicht ohne dessen Zustimmung zulässig ist.« Einordnung: Rechtssatz zu früherer Gliederung; betrifft Teilwald- und Mitgliedschaftsrechte nach Tiroler Landesrecht; nicht modelliert.
* früher § 208 (heute § 152), OGH **RS0002991** (`ECLI:AT:OGH0002:1967:RS0002991`, 3Ob42/67; 3Ob35/85; 7Ob572/90; 3Ob89/91; 3Ob1003/96; 1998-04-15): »Das Recht, im Range eines vom Konkurs nicht berührten Pfandrechtes Befriedigung zu suchen, wird dem betreibenden Gläubiger durch die Konkurseröffnung nicht genommen (Hier wurde das Pfandrecht zur Sicherung der betriebenen Forderung durch Einverleibung im Range der Anmerkung des Versteigerungsverfahrens (§ 208 Abs 1 EO) mit einem Range mehr als 60 Tage vor Konkurseröffnung begründet).« Einordnung: Rechtssatz zu früherer Gliederung; betrifft den Konkurs; nicht modelliert.
* früher § 208 (heute § 152), LG Wels (Gericht zweiter Instanz, nicht OGH) **RWE0000079** (`ECLI:AT:LG00519:2013:RWE0000079`, 22R76/13b; 2013-03-06): »Für kurz aufeinanderfolgende Anträge auf zwangsweise Pfandrechtsbegründung und auf Zwangsversteigerung sind nur dann Kosten zuzusprechen, wenn die Notwendigkeit dieser Vorgangsweise ausreichend dargetan wird (s.a.« Einordnung: Betrifft den Kostenersatz für den Antrag; nicht modelliert.
* früher § 208 (heute § 152), LG für ZRS Graz (Gericht zweiter Instanz, nicht OGH) **RGZ0000027** (`ECLI:AT:LG00638:2008:RGZ0000027`, 4R237/08i; 2008-08-13): »Beim Antrag auf Einverleibung des Pfandrechtes im Rang der Anmerkung der Einleitung des Versteigerungsverfahrens gemäß §208 EO handelt es sich nicht um einen "einleitenden Antrag" iSd §23 Abs8 RATG.« Einordnung: Betrifft die Entlohnung nach RATG; nicht modelliert.
* früher § 208 (heute § 152), LG Krems/Donau (Gericht zweiter Instanz, nicht OGH) **RKR0000210** (`ECLI:AT:LG00129:2005:RKR0000015`, 1R80/05b; 2005-07-25): »Bei offenkundigen hohen vorrangigen Pfandrechten hat die betreibende Partei, wenn sie nach Bewilligung der Zwangsversteigerung den aufgetragenen Kostenvorschuss nicht erlegt, das Zwangsversteigerungsverfahren daher nach § 200/3 EO eingestellt wird, bei einem darauf folgenden Antrag nach § 208 EO keinen Kostenersatzanspruch auf Kosten der rechtsanwaltlichen Vertretung, ohne die Zweckmäßigkeit dieser Vorgangsweise zu behaupten und zu bescheinigen.« Einordnung: Betrifft den Kostenersatz für den Antrag; nicht modelliert. Die ECLI ist im RIS so verzeichnet (mit RKR0000015).

## Spannungen

### Der Nichterlag eines Vorschusses kann als Abstehen gelten
**Art:** Ergänzung

**Wortlaut:** § 148 Z 2 EO: „wenn der betreibende Gläubiger vor Beginn der Versteigerung von der Fortsetzung der Exekution absteht (§ 39 Abs. 1 Z 6 letzter Fall); wegen der vollstreckbaren Forderung des betreibenden Gläubigers kann vor Ablauf eines halben Jahres seit dem Antrag auf Einstellung eine neue Versteigerung nicht beantragt werden;“ (`NOR40233730`)

**Rechtsprechung:** OGH RS0002844, 1Ob225/34, 3Ob167/26v, 2026-10-28 (zum früheren § 200 Z 3): »Das Exekutionsgericht kann den betreibenden Gläubiger zum Erlage eines Vorschusses auf die Kosten der Liegenschaftsschätzung mit der Androhung auffordern, es werde im Falle des Nichterlages angenommen werden, daß der betreibende Gläubiger mit der Einstellung der Exekution gemäß § 200 Z 3 EO einverstanden sei.«

**Modell:** `abstehen148` wertet den Nichterlag nach dem Wortlaut nicht als Abstehen (`nein`), nach der Rechtsprechung bei Androhung als Abstehen; `einstellung148z2_sichten` zeigt den Unterschied (beide Sichten `offen`).

### Die Sperrfrist muss bei der Beschlussfassung abgelaufen sein
**Art:** Analogie

**Wortlaut:** § 148 Z 2 EO: „… wegen der vollstreckbaren Forderung des betreibenden Gläubigers kann vor Ablauf eines halben Jahres seit dem Antrag auf Einstellung eine neue Versteigerung nicht beantragt werden;“ (`NOR40233730`)

**Rechtsprechung:** OGH RS0003004, 3Ob27/62, 3Ob285/97a, 1997-10-15 (zum Verkaufsverfahren nach dem früheren § 200 Z 3): »Bei Fortsetzung des Verkaufsverfahrens muß die Sechsmonatsfrist im Zeitpunkt der Beschlußfassung abgelaufen sein (daß der Antrag früher gestellt wurde, schadet nicht).« Der Rechtssatz betrifft das Verkaufsverfahren; für die Liegenschaft ist er eine Analogie.

**Modell:** `sperreNach148` nimmt nach dem Wortlaut den Tag des neuen Antrags, nach der Rechtsprechung den Tag der Beschlussfassung; `sperre148_feiertag` zeigt den Unterschied (Antrag am 1. 12., Beschluss am 10. 12. 2026: `offen`).

### § 150 gilt sinngemäß bei mehreren Verpflichteten
**Art:** Analogie

**Wortlaut:** § 150 Satz 1 EO: „Erfolgt die Einstellung oder Aufschiebung aus einem Grunde, der nicht in gleicher Weise gegen alle Gläubiger wirkt, die das Versteigerungsverfahren betreiben (§§ 35 bis 37, 39, 40, 148 Z 2, 155, 157, 188), so ist das Versteigerungsverfahren zugunsten der übrigen betreibenden Gläubiger fortzusetzen.“ (`NOR40233738`)

**Rechtsprechung:** OGH RS0002983, 3Ob14/76, 1976-04-27 (zum früheren § 206 Abs 1): »Der im § 206 Abs 1 EO festgelegte Verfahrensgrundsatz gilt sinngemäß auch dann, wenn ein Einstellungs- oder Aufschiebungsgrund nicht für alle am Versteigerungsverfahren beteiligten Verpflichteten gegeben ist. Das Versteigerungsverfahren ist dann gegen die übrigen Verpflichteten fortzusetzen.«

**Modell:** `fortsetzungNach150` gibt bei einzelnen von mehreren Verpflichteten nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung die Fortsetzung; `fortsetzung150_beispiele` zeigt den Unterschied.

### Die Frist für den Antrag nach § 152 ist eine Präklusivfrist, maßgebend ist das Einlangen
**Art:** Ergänzung

**Wortlaut:** § 152 Abs 1 EO: „Innerhalb der in § 151 Abs. 1, angegebenen Frist können alle Gläubiger, zu deren Gunsten die Einleitung des Versteigerungsverfahrens im öffentlichen Buch angemerkt wurde (§ 137), beim Exekutionsgericht den Antrag stellen, dass in der Rangordnung dieser Anmerkung für ihre vollstreckbare Forderung das Pfandrecht auf die in Exekution gezogene Liegenschaft einverleibt werde.“ (`NOR40237087`)

**Rechtsprechung:** OGH RS0002985, 1Ob444/53, 3Ob22/61, 1961-02-01 (zum früheren § 207 Abs 1): »Die Frist des § 207 Abs 1 EO ist eine Präklusivfrist. Maßgebend ist daher das Einlangen des Antrages bei Gericht, nicht die Postaufgabe.«

**Modell:** `fristgerecht152` gibt nach dem Wortlaut bei rechtzeitiger Postaufgabe und verspätetem Einlangen `offen`, nach der Rechtsprechung `nein`; `einverleibungNach152` gibt nach der Frist nach dem Wortlaut ‚nicht geregelt‘ (‚innerhalb‘ ohne ‚nur‘), nach der Rechtsprechung `ausgeschlossen`. `einverleibung152_beispiele` zeigt beides.

### Ein vorrangiges Veräußerungs- und Belastungsverbot steht der Einverleibung entgegen
**Art:** Ergänzung

**Wortlaut:** § 152 Abs 2 EO: „Für die Bewilligung und den Vollzug dieser Einverleibung gelten die Bestimmungen des GBG mit der Abweichung, dass die Rekursfrist 14 Tage beträgt. Einer solchen Einverleibung des Pfandrechtes steht nicht entgegen, dass die Liegenschaft inzwischen vom Verpflichteten veräußert wurde.“ (`NOR40237087`)

**Rechtsprechung:** OGH RS0003000, 3Ob82/79, 1979-09-12 (zum früheren § 208 Abs 1): »Der Pfandrechtseinverleibung im Range der Anmerkung der Einleitung des Versteigerungsverfahrens steht das rangmäßig vor dieser einverleibte Belastungs- und Veräußerungsverbot zugunsten einer anderen Person entgegen.«

**Modell:** `hindernis152` gibt beim vorrangigen Verbot nach dem Wortlaut `offen` (die Folge nach dem GBG ist nicht modelliert), nach der Rechtsprechung ein Hindernis; ein nachrangiges Verbot und die Veräußerung hindern nicht. `einverleibung152_beispiele` zeigt die Fälle.

### Nach Ablauf der Frist ist das Pfandrecht im laufenden Rang zu bewilligen
**Art:** Ergänzung

**Wortlaut:** § 152 Abs 1 EO: „Innerhalb der in § 151 Abs. 1, angegebenen Frist können alle Gläubiger, zu deren Gunsten die Einleitung des Versteigerungsverfahrens im öffentlichen Buch angemerkt wurde (§ 137), beim Exekutionsgericht den Antrag stellen, …“ (`NOR40237087`)

**Rechtsprechung:** OGH RS0002034, 3Ob52/71, 5Ob165/25p, 2026-06-16 (zum früheren § 208): »Wird erst nach Ablauf der 14-tägigen Frist (§ 207 EO) eine Pfandrechtseinverleibung nach § 208 EO beantragt, so stellt die Bewilligung der Pfandrechtseinverleibung gemäß den §§ 87 ff EO im laufenden Rang ein zulässiges Minus dar.«

**Modell:** `laufenderRangNach152` gibt nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung nach der Frist die Bewilligung nach `Pfandrecht88.bewilligung88`; `laufenderRang152_beispiele` zeigt die Fälle.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nach § 208‘ (§ 149 Satz 3, Verweisfehler):** Der geltende § 208 (`NOR40233714`) regelt die Rückerstattung der Früchte durch den Ersteher und nennt keine Frist; die Befugnisse mit Frist stehen in § 152 (früher § 208, BGBl. I Nr. 86/2021). Lesart als Eingabe (`Verweis149`, `belehrung149_lesarten`).
* **‚eine neue Versteigerung‘ (§ 148 Z 2):** Ob nur die Versteigerung derselben Liegenschaft gesperrt ist, sagt der Text nicht: Lesart als Eingabe (`Lesart148`, `sperre148_feiertag`).
* **Die Klammer in § 150:** Ob sie bestimmt, dass Gründe aus den genannten Bestimmungen nicht gegen alle wirken, oder nur verweist: Lesart als Eingabe (`Lesart150`, `fortsetzung150_klammer`).
* **Ende des halben Jahres (§ 148 Z 2):** Ob sich das Ende an einem Samstag, Sonntag oder Feiertag verschiebt, sagt der Text nicht: Rahmen zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`sperrEnde148`).
* **Belehrung bei der Aufschiebung (§ 149 Satz 3):** Satz 3 steht neben der Verständigung von Einstellung und Aufschiebung; Befugnisse nach § 152 entstehen nur nach der Einstellung (**Folgerung**: bei der Aufschiebung ‚nicht geregelt‘).
* **‚bücherliche Anmerkungen‘, ‚im Grundbuch‘, ‚im öffentlichen Buch‘ (§§ 149, 151, 152):** Beim Superädifikat wird die Versteigerung im Protokoll über die pfandweise Beschreibung angemerkt (§ 137 Abs 2); die §§ 149 Satz 3, 151 und 152 sagen dazu nichts (‚nicht geregelt‘). ‚Liegenschaft‘ in § 152 wird beim Anteil und Baurecht nicht eigens gelesen: Anmerkung im öffentlichen Buch genügt.
* **Andere Personen (§ 149 Satz 1):** Wer ‚von den Vorfällen des Versteigerungsverfahrens jeweils durch Zustellung schriftlicher Beschlussausfertigungen zu benachrichtigen‘ ist, regeln andere Bestimmungen; außer dem Wiederkaufsberechtigten (§ 136) ist es eine Tatsache.
* **Fristen und § 58:** Die Fristen der §§ 151 und 152 sind im Gesetz bestimmt und nach § 58 Abs 1 unerstreckbar (`Saeumnis55a.erstreckung58`), eine Wiedereinsetzung findet im Exekutionsverfahren nicht statt (`Saeumnis55a.wiedereinsetzung58`); die Sperre des § 148 Z 2 beginnt mit dem Antrag auf Einstellung, § 58 Abs 3 greift nicht, weil § 148 die Einstellung nicht auch bei Zustimmung vorsieht (**Folgerung**).

## Befunde

Das Modul `Einstellung148` bildet §§ 148 bis 152 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 148 Z 2 und § 39 Abs 1 Z 6 (`abstehen148_wie_39`, `einstellung148z2_wie_39`, `einstellung148z2_nach_beginn`):** Für alle Sichten, Kalender und Tage wertet § 148 Z 2 das Abstehen und das Einverständnis mit dem Innehalten wie `Einstellung39.erklaerung39`, und vor dem Beginn ist nach § 148 Z 2 einzustellen wie auf Antrag nach § 39 Abs 1 Z 6. Nach dem Beginn sagt § 148 Z 2 nichts, und nach der Rechtsprechung ist auch die Einstellung nach § 39 ausgeschlossen (OGH RS0001493).
* **Sperre (`sperre148_feiertag`, `sperre148_am_tag`):** Antrag auf Einstellung am 8. 6. 2026; das halbe Jahr endet am Feiertag 8. 12., offen bis 9. 12. Am Tag des Antrags auf Einstellung ist eine neue Versteigerung für alle Kalender und Tage ab 2000 ausgeschlossen.
* **§ 148 Z 3, Grenze (`befriedigung148_grenze`):** Forderungen 1 000 und 500 Euro, Kosten 300 Euro, Sicherstellung 200 Euro: Erlag 2 000 Euro genügt, 1 999,99 Euro nicht.
* **§ 149 und § 130 Abs 1 (`verstaendigung149_wie_130`):** Für alle Eingaben sind Verpflichteter, betreibender Gläubiger und Verwalter von der Einstellung der Versteigerung so zu verständigen wie von der Einstellung der Zwangsverwaltung nach `Einstellung128.einstellungsfolge130` (der Verwalter erst nach der Rechtskraft).
* **§ 149 und § 136 (`verstaendigung149_beispiele`):** Den Wiederkaufsberechtigten rechnet `Versteigerung133.zustellung136`: bei der Liegenschaft zu verständigen, beim Anteil über § 238 `offen`.
* **§ 151 Abs 2 (`loeschung151_nur_ausscheidender`):** Bei der Einstellung gegen einzelne Gläubiger ist die bücherliche Anmerkung eines anderen Gläubigers für alle Tage und Rechtskraftstände nie zu löschen.
* **Frist der §§ 151 und 152 (`loeschung151_feiertag`, `fristgerecht152_am_tag`):** Rechtskraft am 24. 11. 2026, die vierzehn Tage fallen auf den Feiertag 8. 12. und enden am 9. 12.; Löschung am 10. 12. Bei einem Ende am Karfreitag `offen` bis zum nächsten Werktag (`fristEnde151_werktag_karfreitag`). Ein Antrag am Tag der Rechtskraft ist für alle Kalender und Tage fristgerecht.
* **Rekurs (`rekurs152_feiertag`):** § 152 Abs 2 Satz 1 rechnet wie § 89 Abs 2 über `Pfandrecht88.rekursRechtzeitig89`.
* **Nach dem Abstehen (§ 148 Z 2) und § 152 Abs 3:** Das Abstehen ist kein Grund des Abs 3; nach der Einstellung nach § 148 Z 2 kann der Gläubiger das Pfandrecht im Rang der Anmerkung erlangen (`einverleibung152_beispiele` mit dem Grund ‚anderer‘).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚können … den Antrag stellen‘ = Befugnis (`besteht`); ‚nur diejenigen … zu löschen‘ = die übrigen `ausgeschlossen`; ‚kann … nicht beantragt werden‘ und ‚kann … nicht Folge gegeben werden‘ = `ausgeschlossen`; ‚steht nicht entgegen‘ = Hindernis `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent. Einlösung, Kostenersatz, Wirkung des Grundes gegen alle sind Wertungen; Antrag, Angebot, Beginn der Versteigerung, Benachrichtigung anderer Personen, Bestellung des Verwalters, Rechtskraft, Veräußerung und Verbot mit Rang sind Tatsachen. Ränge als Zeitpunkte des Einlangens wie `GBG.Rangordnung`.
* Tage als `KalenderTag`. Fristberechnung: Der Tag der Rechtskraft zählt nicht; halbes Jahr = sechs Monate nach `Grundlagen.Datum.plusMonate`; Verschiebung des halben Jahres offen zwischen keiner und § 126 Abs 2 ZPO. Die Frist der §§ 151 und 152 ist nach OGH RS0002985 eine Präklusivfrist, bei der das Einlangen zählt; das Modell rechnet ihr Ende als materielle Frist (`Fristart78.Art78.materiell`, Folgerung).
* Unmögliche Eingaben ergeben `none`: kein Gläubiger oder eine Forderung null (`befriedigung148`), Beschluss vor dem neuen Antrag (`sperreNach148`), Antrag vor der Rechtskraft oder Postaufgabe nach dem Einlangen (`fristgerecht152`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Einstellung148`. Erster Lauf: 148 Mutanten, 108 gültig, 90 getötet, 18 überlebt, 40 ungültig (Typfehler im Mutanten, etwa `Option`-Ersetzungen; in beiden Läufen dieselben, kein paralleler Build). Danach neue Fälle in `sperre148_feiertag` (andere Liegenschaft, nur der Wortlaut sperrt) und `einverleibung152_beispiele` (ohne Anmerkung, Postaufgabe am Tag des Einlangens). Zweiter Lauf: 148 Mutanten, 108 gültig, 93 getötet, 15 überlebt, 40 ungültig. Danach ein Fall in `fortsetzung150_beispiele` (Verpflichteter, Grund aus der Klammer, wirkt gegen alle); Nachlauf `--def fortsetzung150 --def fortsetzungNach150`: 14 Mutanten, 10 gültig, 7 getötet, 3 überlebt, 4 ungültig. Die verbleibenden 14 Überlebenden sind gleichwertig:

* `einstellung148z2`, `belehrung149`, `einverleibung152` und `sperre148` mit vertauschten Sichten oder Lesarten: `beide5b` ist symmetrisch.
* `sperre148` mit einer Lesart an Stelle der anderen (drei Mutanten): `sperre148` ist `offen`, sobald zwei der vier Ergebnisse abweichen; die ersetzte Lesart weicht nur ab, wenn eine andere Liegenschaft betroffen ist, und dann bleibt die Abweichung zwischen den übrigen drei erhalten.
* `sperre148` mit vertauschter Forderung und Liegenschaft unter der Lesart ‚dieselbe Liegenschaft‘ (zwei Mutanten): beide müssen gleich sein. Mit verneinter Liegenschaft unter der Lesart ‚jede Versteigerung‘ (zwei Mutanten): diese Lesart liest die Liegenschaft nicht.
* `fortsetzung150` mit einer Lesart an Stelle der anderen (drei Mutanten): wie bei `sperre148`; die bestimmende und die verweisende Lesart weichen beim Gläubiger in beiden Sichten gleich ab, beim Verpflichteten nach dem Wortlaut nie.

Für `rekurs152` erzeugt das Werkzeug keinen gültigen Mutanten; `rekurs152_feiertag` und der Hilfssatz `rahmen7_frueh_ge` (liest nur `Bewilligung7.rahmen7`) bricht kein Werkzeug-Mutant. Handmutanten (Kopien unter `~/scratch/eo/tmp-Einstellung148/`): `rekurs152` mit vertauschter Zustellung und Einbringung oder stets `besteht` (zwei Mutanten) bricht `rekurs152_feiertag`.

## Nicht modelliert

Alle Stellen der §§ 148 bis 152 sind mit `@key` abgebildet, außer:

* @nicht-modelliert p150/t1/satz2: Kein Normtext, nur der Vermerk der Aufhebung der Abs 2 und 3 durch BGBl. I Nr. 59/2000.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 148, 149, 150, 151, 152 EO, OGH RS0002844, RS0003004, RS0002983, RS0002985, RS0003000, RS0002034 | `einstellung148z2_wie_39`, `einstellung148z2_sichten`, `sperre148_feiertag`, `befriedigung148_grenze`, `verstaendigung149_wie_130`, `fortsetzung150_klammer`, `loeschung151_nur_ausscheidender`, `einverleibung152_beispiele`, `laufenderRang152_beispiele`

namespace AustrianLawLean.EO.Einstellung148

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Antraege50 (Anstoss54)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97 Last97 buecherlich97)
open AustrianLawLean.EO.Einstellung39 (Erklaerung39)
open AustrianLawLean.EO.Versteigerung133 (Einleitung133)
open AustrianLawLean.ZPO.Berufungsbeantwortung468 (Antrag464)

/-! ## Einlösung (§ 148 Z 1) -/

/-- Wer die vollstreckbare Forderung einlöst (§ 148 Z 1). -/
inductive Einloeser148 where
  /-- Ein Pfandgläubiger, der die vollstreckbare Forderung einlöst, wegen deren die Versteigerung bewilligt wurde (erster Halbsatz). -/
  | pfandglaeubiger
  /-- Ein betreibender Gläubiger, der die Forderungen aller übrigen betreibenden Gläubiger einlöst (zweiter Halbsatz). -/
  | betreibenderGlaeubiger
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 148 Satz 1 und Z 1:** Ist das Versteigerungsverfahren durch Beschluss einzustellen? Ein Pfandgläubiger löst die vollstreckbare Forderung ein, wegen deren die Versteigerung bewilligt wurde, oder ein betreibender Gläubiger die Forderungen aller übrigen betreibenden Gläubiger (je eine Wertung), jeweils ‚unter gleichzeitigem Ersatz aller dem Verpflichteten zur Last fallenden Kosten‘ (Wertung), und beantragt die Einstellung (Tatsache): Pflicht (`besteht`). Fehlt eine Voraussetzung oder löst ein anderer ein, sagt Z 1 nichts (kein ‚nur‘; ‚Außer den sonst in diesem Gesetz bezeichneten Fällen‘).
    * @key p148/t1/satz1
    * @key p148/z1 -/
def einloesung148 (e : Einloeser148) (eingeloest kostenErsetzt : Wertung) (antrag : Bool) : Ausgang :=
  if e = .sonstiger || !antrag then .nichtGeregelt
  else folgeWenn (Wertung.und eingeloest kostenErsetzt)

/-! ## Abstehen und Sperrfrist (§ 148 Z 2) -/

/-- Woraus das Abstehen des betreibenden Gläubigers folgen könnte (§ 148 Z 2, OGH RS0002844). -/
inductive Abstehen148 where
  /-- Eine Erklärung des betreibenden Gläubigers nach § 39 Abs 1 Z 6 (`Einstellung39.Erklaerung39`). -/
  | erklaerung (e : Erklaerung39)
  /-- Er hat einen ihm aufgetragenen Vorschuss auf die Kosten der Schätzung nicht erlegt; ob ihm dabei angedroht wurde, bei Nichterlag werde sein Einverständnis mit der Einstellung angenommen (Tatsache). -/
  | vorschussNichtErlegt (angedroht : Bool)
  deriving DecidableEq

/-- **§ 148 Z 2 (je Sicht):** Ist der betreibende Gläubiger von der Fortsetzung der Exekution abgestanden (‚§ 39 Abs. 1 Z 6 letzter Fall‘)? Das Abstehen: `ja`. Zurückziehung und Verzicht sind die anderen Fälle der Z 6, nicht der letzte: `nein` (dann gilt § 39 selbst). Das bloße Einverständnis mit dem Innehalten oder der Absetzung eines Termins wie in `Einstellung39.erklaerung39`: nach dem **Wortlaut** `offen`, nach der **Rechtsprechung** `nein` (OGH RS0000598; `abstehen148_wie_39`). Den Nichterlag eines Vorschusses nennt der **Wortlaut** nicht (`nein`); nach der **Rechtsprechung** darf das Gericht bei Androhung das Einverständnis mit der Einstellung annehmen (OGH RS0002844: `ja` bei Androhung, sonst `nein`).
    * @key p148/z2 -/
def abstehen148 (s : Sicht5b) : Abstehen148 → Wertung
  | .erklaerung .abgestanden => .ja
  | .erklaerung .einverstandenMitInnehalten => match s with
    | .wortlaut => .offen
    | .rechtsprechung => .nein
  | .erklaerung _ => .nein
  | .vorschussNichtErlegt angedroht => match s with
    | .wortlaut => .nein
    | .rechtsprechung => Wertung.ofBool angedroht

/-- **§ 148 Satz 1 und Z 2 erster Halbsatz (je Sicht):** Ist das Versteigerungsverfahren einzustellen? Steht der betreibende Gläubiger ‚vor Beginn der Versteigerung‘ (Tatsache) ab (`abstehen148`): Pflicht (`besteht`); nach dem Beginn sagt Z 2 nichts (‚nicht geregelt‘; zu § 39 Abs 1 Z 6 nach dem Beginn OGH RS0001493 in `Einstellung39.einstellung39`, `einstellung148z2_nach_beginn`).
    * @key p148/t1/satz1
    * @key p148/z2 -/
def einstellungNach148z2 (s : Sicht5b) (a : Abstehen148) (versteigerungBegonnen : Bool) : Ausgang :=
  if versteigerungBegonnen then .nichtGeregelt else folgeWenn (abstehen148 s a)

/-- **§ 148 Z 2 erster Halbsatz (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p148/z2 -/
def einstellung148z2 (a : Abstehen148) (versteigerungBegonnen : Bool) : Ausgang :=
  beide5b (einstellungNach148z2 .wortlaut a versteigerungBegonnen) (einstellungNach148z2 .rechtsprechung a versteigerungBegonnen)

/-- Welche neue Versteigerung die Sperre des § 148 Z 2 erfasst (Lesart, keine Voreinstellung): ‚eine neue Versteigerung‘ sagt nicht, ob nur die derselben Liegenschaft gemeint ist. -/
inductive Lesart148 where
  /-- Nur eine neue Versteigerung derselben Liegenschaft (so der Fall in OGH RS0108641). -/
  | dieselbeLiegenschaft
  /-- Jede neue Versteigerung wegen der Forderung. -/
  | jedeVersteigerung
  deriving DecidableEq, Repr

/-- **§ 148 Z 2 zweiter Halbsatz (Ende des halben Jahres, offener Rahmen):** Ein halbes Jahr seit dem Antrag auf Einstellung: sechs Monate (`Datum.plusMonate`, gleicher Monatstag, sonst Monatsende); ob sich das Ende an einem Samstag, Sonntag oder Feiertag verschiebt, sagt der Text nicht: Rahmen zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`Bewilligung7.rahmen7`).
    * @key p148/z2 -/
def sperrEnde148 (k : Fristkalender) (einstellungsantrag : KalenderTag) : Ende :=
  Bewilligung7.rahmen7 .keine .zpo126 k (Datum.plusMonate einstellungsantrag.val 6).toTag

/-- **§ 148 Z 2 zweiter Halbsatz (je Sicht und Lesart):** Ist die neue Versteigerung wegen der Sperre ausgeschlossen? ‚wegen der vollstreckbaren Forderung des betreibenden Gläubigers kann vor Ablauf eines halben Jahres seit dem Antrag auf Einstellung eine neue Versteigerung nicht beantragt werden‘: Wegen derselben Forderung (Tatsache; ein weiterer Teil derselben Forderung zählt mit, OGH RS0108641) und, nach `Lesart148`, auf dieselbe Liegenschaft (Tatsache): liegt der maßgebende Tag vor dem Ablauf (`sperrEnde148`), `ausgeschlossen`; danach ‚nicht geregelt‘; im offenen Rahmen `offen`. Maßgebend ist nach dem **Wortlaut** der Tag des neuen Antrags (‚nicht beantragt werden‘), nach der **Rechtsprechung** der Tag der Beschlussfassung (OGH RS0003004, zum Verkaufsverfahren, **Analogie**). Ein neuer Antrag vor dem Antrag auf Einstellung fällt nicht unter die Sperre (‚nicht geregelt‘). Eine Beschlussfassung vor dem neuen Antrag ist unmöglich: `none`.
    * @key p148/z2 -/
def sperreNach148 (s : Sicht5b) (l : Lesart148) (k : Fristkalender) (einstellungsantrag neuerAntrag beschluss : KalenderTag)
    (dieselbeForderung dieselbeLiegenschaft : Bool) : Option Ausgang :=
  if beschluss.val.toTag < neuerAntrag.val.toTag then none
  else if neuerAntrag.val.toTag < einstellungsantrag.val.toTag then some .nichtGeregelt
  else if !dieselbeForderung then some .nichtGeregelt
  else if l = .dieselbeLiegenschaft && !dieselbeLiegenschaft then some .nichtGeregelt
  else
    let tag := match s with
      | .wortlaut => neuerAntrag
      | .rechtsprechung => beschluss
    some (ausschlussWenn ((sperrEnde148 k einstellungsantrag).rechtzeitig tag.val.toTag))

/-- **§ 148 Z 2 zweiter Halbsatz (beide Sichten, beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p148/z2 -/
def sperre148 (k : Fristkalender) (einstellungsantrag neuerAntrag beschluss : KalenderTag) (dieselbeForderung dieselbeLiegenschaft : Bool) :
    Option Ausgang :=
  match sperreNach148 .wortlaut .dieselbeLiegenschaft k einstellungsantrag neuerAntrag beschluss dieselbeForderung dieselbeLiegenschaft,
    sperreNach148 .rechtsprechung .dieselbeLiegenschaft k einstellungsantrag neuerAntrag beschluss dieselbeForderung dieselbeLiegenschaft,
    sperreNach148 .wortlaut .jedeVersteigerung k einstellungsantrag neuerAntrag beschluss dieselbeForderung dieselbeLiegenschaft,
    sperreNach148 .rechtsprechung .jedeVersteigerung k einstellungsantrag neuerAntrag beschluss dieselbeForderung dieselbeLiegenschaft with
  | some a, some b, some c, some d => some (beide5b (beide5b a b) (beide5b c d))
  | _, _, _, _ => none

/-! ## Befriedigung durch den Verpflichteten (§ 148 Z 3) -/

/-- **§ 148 Satz 1 und Z 3:** Ist das Versteigerungsverfahren einzustellen? Der Verpflichtete bietet ‚vor Beginn der Versteigerung‘ allen betreibenden Gläubigern die volle Befriedigung an und beantragt die Einstellung (je eine Tatsache); die übergebenen oder gerichtlich erlegten Geldbeträge (in Cent) decken die vollstreckbaren Forderungen samt Nebengebühren je Gläubiger (Liste in Cent), die bis dahin aufgelaufenen und bestimmten Kosten des Versteigerungsverfahrens und, soweit die Kosten noch nicht bestimmt sind, den vom Richter festgesetzten Betrag als Sicherstellung (null, wenn alle Kosten bestimmt sind): Pflicht (`besteht`). Fehlt eine Voraussetzung, sagt Z 3 nichts (kein ‚nur‘). Kein betreibender Gläubiger (leere Liste) oder eine Forderung null: `none`.
    * @key p148/t1/satz1
    * @key p148/z3 -/
def befriedigung148 (forderungen : List Nat) (kostenBestimmt sicherstellung erlegt : Nat) (angebotenAllen vorBeginn antrag : Bool) :
    Option Ausgang :=
  if forderungen = [] || forderungen.any (· = 0) then none
  else if !(angebotenAllen && vorBeginn && antrag) then some .nichtGeregelt
  else if forderungen.sum + kostenBestimmt + sicherstellung ≤ erlegt then some .besteht
  else some .nichtGeregelt

/-! ## Verständigung (§ 149) -/

/-- Wovon zu verständigen ist (§ 149 Satz 1). -/
inductive Massnahme149 where
  /-- Die Einstellung des Versteigerungsverfahrens. -/
  | einstellung
  /-- Die Aufschiebung des Versteigerungsverfahrens. -/
  | aufschiebung
  deriving DecidableEq, Repr

/-- Wer von der Einstellung oder Aufschiebung zu verständigen sein könnte (§ 149 Satz 1 und 2). -/
inductive Person149 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Wer ein auf der Liegenschaft einverleibtes Wiederkaufsrecht hat (ihm ist die Bewilligung nach § 136 Abs 1 zuzustellen, `Versteigerung133.zustellung136`). -/
  | wiederkaufsberechtigter
  /-- Eine andere Person; ob sie von den Vorfällen des Versteigerungsverfahrens durch Zustellung schriftlicher Beschlussausfertigungen zu benachrichtigen ist (Tatsache). -/
  | andere (zuBenachrichtigen : Bool)
  /-- Ein Verwalter der Liegenschaft; ob er nach § 190 oder § 199 bestellt ist (Tatsache). -/
  | verwalter (nach190oder199 : Bool)
  deriving DecidableEq, Repr

/-- **§ 149 Satz 1 und 2:** Ist die Person von der Einstellung oder Aufschiebung besonders zu verständigen? Satz 1: der Verpflichtete, der betreibende Gläubiger und alle übrigen Personen, ‚die von den Vorfällen des Versteigerungsverfahrens jeweils durch Zustellung schriftlicher Beschlussausfertigungen zu benachrichtigen sind‘: `besteht`; der Wiederkaufsberechtigte so weit, wie ihm die Bewilligung nach § 136 Abs 1 zuzustellen ist (`Versteigerung133.zustellung136` für das Exekutionsobjekt). Satz 2: der nach § 190 oder § 199 bestellte Verwalter ‚von der rechtskräftigen Einstellung‘ (Rechtskraft als Tatsache): `besteht`; vor der Rechtskraft, bei der Aufschiebung und für einen anders bestellten Verwalter sagt § 149 nichts.
    * @key p149/t1/satz1
    * @key p149/t1/satz2 -/
def verstaendigung149 (m : Massnahme149) (g : Gegenstand97) (rechtskraeftig : Bool) : Person149 → Ausgang
  | .verpflichteter => .besteht
  | .betreibenderGlaeubiger => .besteht
  | .wiederkaufsberechtigter => Versteigerung133.zustellung136 g .wiederkaufsberechtigter
  | .andere b => if b then .besteht else .nichtGeregelt
  | .verwalter v => if v && m = .einstellung && rechtskraeftig then .besteht else .nichtGeregelt

/-- Worauf ‚nach § 208‘ in § 149 Satz 3 verweist (Lesart, keine Voreinstellung). Der geltende § 208 (`NOR40233714`) regelt die Rückerstattung der Früchte durch den Ersteher nach Aufhebung des Zuschlags und nennt keine Frist; die Befugnisse mit Frist stehen in § 152 (früher § 208, Neugliederung durch BGBl. I Nr. 86/2021). -/
inductive Verweis149 where
  /-- Wörtlich der geltende § 208 (`NOR40233714`). -/
  | woertlich
  /-- Redaktionsversehen: gemeint ist § 152. -/
  | p152
  deriving DecidableEq, Repr

/-- **§ 149 Satz 3 (je Lesart):** Ist der betreibende Gläubiger gleichzeitig von seinen Befugnissen und der Frist zu belehren? Nur der Gläubiger, ‚zu dessen Gunsten die Einleitung des Versteigerungsverfahrens im Grundbuch angemerkt wurde‘ (`Versteigerung133.Einleitung133`: Objekt im öffentlichen Buch, Anmerkung vorhanden); beim Superädifikat (Anmerkung im Protokoll) sagt Satz 3 nichts. Nach der Lesart § 152: bei der Einstellung `besteht`; bei der Aufschiebung entstehen keine Befugnisse nach § 152 (Frist ab rechtskräftiger Einstellung), Satz 3 sagt nichts (**Folgerung**). Nach der wörtlichen Lesart gibt es bei der Einstellung keine Befugnisse ‚nach § 208‘ mit Frist (**Folgerung**): ‚nicht geregelt‘. Eine unterbliebene Belehrung hemmt den Beginn der Frist nicht (OGH RS0003007, zum früheren § 205): `fristEnde151` liest sie nicht.
    * @key p149/t1/satz3 -/
def belehrungNach149 (v : Verweis149) (m : Massnahme149) (e : Einleitung133) : Ausgang :=
  if !(buecherlich97 e.gegenstand && e.anmerkung.isSome) then .nichtGeregelt
  else match v, m with
    | .p152, .einstellung => .besteht
    | _, _ => .nichtGeregelt

/-- **§ 149 Satz 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p149/t1/satz3 -/
def belehrung149 (m : Massnahme149) (e : Einleitung133) : Ausgang :=
  beide5b (belehrungNach149 .woertlich m e) (belehrungNach149 .p152 m e)

/-! ## Ausscheiden eines betreibenden Gläubigers (§ 150) -/

/-- Woraus die Einstellung oder Aufschiebung folgt (§ 150 Satz 1, Klammer). -/
inductive Grund150 where
  /-- § 35 (Einwendungen gegen den Anspruch). -/
  | p35
  /-- § 36 (Einwendungen gegen die Bewilligung). -/
  | p36
  /-- § 37 (Widerspruch Dritter). -/
  | p37
  /-- § 39, mit der Ziffer (`Einstellung39.Grund39`). -/
  | p39 (g : Einstellung39.Grund39)
  /-- § 40, mit dem Grund (`Einstellung39.Grund40`). -/
  | p40 (g : Einstellung39.Grund40)
  /-- § 148 Z 2 (Abstehen). -/
  | p148z2
  /-- § 155 (Zwangsverwaltung statt Versteigerung). -/
  | p155
  /-- § 157 (Zahlungsvereinbarung). -/
  | p157
  /-- § 188. -/
  | p188
  /-- Ein anderer Grund. -/
  | anderer

/-- Wie die Klammer in § 150 Satz 1 zu lesen ist (Lesart, keine Voreinstellung). -/
inductive Lesart150 where
  /-- Die Klammer bestimmt: Ein Grund aus den genannten Bestimmungen wirkt nicht in gleicher Weise gegen alle Gläubiger. -/
  | klammerBestimmt
  /-- Die Klammer verweist nur auf Bestimmungen, aus denen solche Gründe kommen können; ob der Grund gegen alle wirkt, bleibt die Wertung. -/
  | klammerVerweist
  deriving DecidableEq, Repr

/-- Wer vom Grund betroffen ist (§ 150 Satz 1, OGH RS0002983). -/
inductive Betroffen150 where
  /-- Einzelne betreibende Gläubiger. -/
  | glaeubiger
  /-- Einzelne von mehreren Verpflichteten. -/
  | verpflichteter
  deriving DecidableEq, Repr

/-- **§ 150 Satz 1 (je Lesart und Sicht):** Ist das Versteigerungsverfahren fortzusetzen? Wirkt der Grund der Einstellung oder Aufschiebung ‚nicht in gleicher Weise gegen alle Gläubiger, die das Versteigerungsverfahren betreiben‘ (Wertung; nach `Lesart150` bei den in der Klammer genannten Bestimmungen `ja`), und gibt es übrige betreibende Gläubiger (Tatsache): Pflicht (`besteht`), zu ihren Gunsten; sonst sagt § 150 nichts. Betrifft der Grund nur einzelne von mehreren Verpflichteten, sagt der **Wortlaut** nichts; nach der **Rechtsprechung** gilt der Grundsatz sinngemäß, das Verfahren ist gegen die übrigen Verpflichteten fortzusetzen (OGH RS0002983, zum früheren § 206; Wertung, ob der Grund für alle Verpflichteten gegeben ist; übrige Verpflichtete als Tatsache).
    * @key p150/t1/satz1 -/
def fortsetzungNach150 (l : Lesart150) (s : Sicht5b) (b : Betroffen150) (g : Grund150) (wirktGegenAlle : Wertung) (uebrige : Bool) :
    Ausgang :=
  let nichtGleich : Wertung := match l, g with
    | .klammerBestimmt, .anderer => Wertung.nicht wirktGegenAlle
    | .klammerBestimmt, _ => .ja
    | .klammerVerweist, _ => Wertung.nicht wirktGegenAlle
  if !uebrige then .nichtGeregelt
  else match b, s with
    | .verpflichteter, .wortlaut => .nichtGeregelt
    | _, _ => folgeWenn nichtGleich

/-- **§ 150 Satz 1 (beide Lesarten und Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p150/t1/satz1 -/
def fortsetzung150 (b : Betroffen150) (g : Grund150) (wirktGegenAlle : Wertung) (uebrige : Bool) : Ausgang :=
  beide5b
    (beide5b (fortsetzungNach150 .klammerBestimmt .wortlaut b g wirktGegenAlle uebrige)
      (fortsetzungNach150 .klammerBestimmt .rechtsprechung b g wirktGegenAlle uebrige))
    (beide5b (fortsetzungNach150 .klammerVerweist .wortlaut b g wirktGegenAlle uebrige)
      (fortsetzungNach150 .klammerVerweist .rechtsprechung b g wirktGegenAlle uebrige))

/-! ## Löschung der Anmerkungen (§ 151) -/

/-- **§ 151 Abs 1 und § 152 Abs 1 (Fristende):** Vierzehn Tage seit rechtskräftiger Einstellung; der Tag der Rechtskraft zählt nicht (§ 125 ZPO über § 78 EO); Präklusivfrist (OGH RS0002985), deshalb materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen (über `Saeumnis55a.fristEnde56`). Die Löschung nach § 151 folgt der Antragsfrist des § 152. Bei der Einstellung nur gegen einzelne Gläubiger ist es die Rechtskraft des diesen Gläubiger betreffenden Beschlusses (OGH RS0002987, zum früheren § 207 Abs 2).
    * @key p151/abs1
    * @key p152/abs1 -/
def fristEnde151 (k : Fristkalender) (rechtskraft : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .materiell k rechtskraft 14

/-- Wie weit das Versteigerungsverfahren eingestellt ist (§ 151 Abs 1 und 2). -/
inductive Umfang151 where
  /-- Das ganze Versteigerungsverfahren (Abs 1). -/
  | ganz
  /-- Nur in Ansehung eines oder einzelner Gläubiger (Abs 2); ob die Anmerkung zu Gunsten des ausscheidenden Gläubigers eingetragen ist (Tatsache). -/
  | einzelne (zuGunstenDesAusscheidenden : Bool)
  deriving DecidableEq, Repr

/-- **§ 151 Abs 1 und 2:** Hat das Exekutionsgericht am Tag die Löschung der Anmerkung (je betreibender Gläubiger eine Einleitung, `Versteigerung133.Einleitung133`) von Amts wegen zu veranlassen? Nur ‚bücherliche Anmerkungen‘: beim Superädifikat (Anmerkung im Protokoll) und ohne Anmerkung sagt § 151 nichts. Abs 2: Bei der Einstellung nur in Ansehung einzelner Gläubiger ‚sind nur diejenigen bücherlichen Anmerkungen zu löschen, welche zu Gunsten des aus dem Versteigerungsverfahren ausscheidenden Gläubigers eingetragen sind‘: die übrigen `ausgeschlossen`. Abs 1: ‚Nach Ablauf von vierzehn Tagen seit rechtskräftiger Einstellung‘ (`fristEnde151`; Tag der Rechtskraft als Tatsache, noch nicht rechtskräftig: keiner): danach Pflicht (`besteht`), bei einem Ende am Karfreitag bis zum nächsten Werktag `offen`, vorher sagt Abs 1 nichts.
    * @key p151/abs1
    * @key p151/abs2 -/
def loeschung151 (k : Fristkalender) (rechtskraft : Option KalenderTag) (tag : KalenderTag) (u : Umfang151) (e : Einleitung133) :
    Ausgang :=
  if !(buecherlich97 e.gegenstand && e.anmerkung.isSome) then .nichtGeregelt
  else if u = .einzelne false then .ausgeschlossen
  else match rechtskraft with
    | none => .nichtGeregelt
    | some r => folgeWenn (Wertung.nicht ((fristEnde151 k r).rechtzeitig tag.val.toTag))

/-! ## Pfandrechtseintragung (§ 152) -/

/-- **§ 152 Abs 1 (je Sicht):** Ist der Antrag innerhalb der Frist des § 151 Abs 1 gestellt (`fristEnde151`)? Nach dem **Wortlaut** zählt das Einlangen bei Gericht; ob die rechtzeitige Postaufgabe genügt, sagt der Text nicht (Postaufgabe in der Frist, Einlangen danach: `offen`). Nach der **Rechtsprechung** ist die Frist eine Präklusivfrist und das Einlangen maßgebend, nicht die Postaufgabe (OGH RS0002985, zum früheren § 207 Abs 1). Ein Antrag vor dem Tag der Rechtskraft (vor dem Beginn der Frist) oder eine Postaufgabe nach dem Einlangen: `none`.
    * @key p152/abs1 -/
def fristgerecht152 (s : Sicht5b) (k : Fristkalender) (rechtskraft einlangen : KalenderTag) (postaufgabe : Option KalenderTag) :
    Option Wertung :=
  if einlangen.val.toTag < rechtskraft.val.toTag then none
  else
    let e := fristEnde151 k rechtskraft
    let beimEinlangen := e.rechtzeitig einlangen.val.toTag
    match postaufgabe with
    | none => some beimEinlangen
    | some p =>
      if einlangen.val.toTag < p.val.toTag then none
      else match s with
        | .wortlaut => some (Wertung.oder beimEinlangen (Wertung.und (e.rechtzeitig p.val.toTag) .offen))
        | .rechtsprechung => some beimEinlangen

/-- Was der Einverleibung im Rang der Anmerkung entgegenstehen könnte (§ 152 Abs 2 Satz 2, OGH RS0003000). -/
inductive Hindernis152 where
  /-- Der Verpflichtete hat die Liegenschaft inzwischen veräußert. -/
  | veraeusserung
  /-- Ein einverleibtes Belastungs- und Veräußerungsverbot zugunsten einer anderen Person, mit seinem Rang (Zeitpunkt des Einlangens wie `GBG.Rangordnung`). -/
  | verbot (rangVerbot : Nat)
  deriving DecidableEq, Repr

/-- **§ 152 Abs 2 Satz 2 und Satz 1 (je Sicht):** Steht der Umstand der Einverleibung im Rang der Anmerkung (Rang als Zeitpunkt) entgegen? Die Veräußerung durch den Verpflichteten ‚steht nicht entgegen‘: `ausgeschlossen` (ausdrückliche Verneinung). Ein Verbot, das der Anmerkung im Rang vorgeht (`GBG.Rangordnung.geht_vor`): nach dem **Wortlaut** gelten die Bestimmungen des GBG, deren Folge für das Verbot hier nicht modelliert ist (`offen`); nach der **Rechtsprechung** steht es entgegen (OGH RS0003000, zum früheren § 208 Abs 1: `besteht`). Ein nachrangiges Verbot: ‚nicht geregelt‘.
    * @key p152/abs2/satz1
    * @key p152/abs2/satz2 -/
def hindernis152 (s : Sicht5b) (rangAnmerkung : Nat) : Hindernis152 → Ausgang
  | .veraeusserung => .ausgeschlossen
  | .verbot r =>
    if !GBG.Rangordnung.geht_vor r rangAnmerkung then .nichtGeregelt
    else match s with
      | .wortlaut => .offen
      | .rechtsprechung => .besteht

/-- Aus welchem Grund das Versteigerungsverfahren eingestellt wurde (§ 152 Abs 3). -/
inductive Grund152 where
  /-- Ein Exekutionsverfahren zu Gunsten der Forderung ist überhaupt unzulässig. -/
  | unzulaessig
  /-- Der Exekutionstitel wurde rechtskräftig aufgehoben oder unwirksam erklärt. -/
  | titelAufgehoben
  /-- Der zu vollstreckende Anspruch wurde berichtigt. -/
  | berichtigt
  /-- Der Anspruch wurde dem Gläubiger rechtskräftig aberkannt. -/
  | aberkannt
  /-- Ein anderer Grund (etwa das Abstehen nach § 148 Z 2). -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 152 Abs 1 bis 3 (je Sicht):** Ist dem Antrag des Gläubigers stattzugeben, in der Rangordnung der Anmerkung das Pfandrecht für seine vollstreckbare Forderung einzuverleiben? Abs 3: bei einem der dort genannten Gründe der Einstellung `ausgeschlossen` (‚kann … nicht Folge gegeben werden‘). Abs 1: nur Gläubiger, zu deren Gunsten die Einleitung ‚im öffentlichen Buch angemerkt wurde (§ 137)‘ (`Versteigerung133.Einleitung133`; beim Superädifikat und ohne Anmerkung sagt § 152 nichts). Der Antrag in der Frist (`fristgerecht152`): eine Befugnis (‚können … den Antrag stellen‘: `besteht`), außer ein Hindernis steht entgegen (`hindernis152`: `besteht` schließt aus, `offen` macht `offen`). Nach der Frist: nach dem **Wortlaut** sagt § 152 nichts (‚innerhalb‘ ohne ‚nur‘); nach der **Rechtsprechung** ist sie eine Präklusivfrist (OGH RS0002985: `ausgeschlossen`). `none` wie `fristgerecht152`.
    * @key p152/abs1
    * @key p152/abs2/satz1
    * @key p152/abs2/satz2
    * @key p152/abs3 -/
def einverleibungNach152 (s : Sicht5b) (k : Fristkalender) (rechtskraft einlangen : KalenderTag) (postaufgabe : Option KalenderTag)
    (e : Einleitung133) (g : Grund152) (hindernisse : List Hindernis152) : Option Ausgang :=
  match fristgerecht152 s k rechtskraft einlangen postaufgabe with
  | none => none
  | some f =>
    if g ≠ .anderer then some .ausgeschlossen
    else match e.anmerkung with
      | none => some .nichtGeregelt
      | some rang =>
        if !buecherlich97 e.gegenstand then some .nichtGeregelt
        else
          let h := hindernisse.map (hindernis152 s rang)
          let frist : Ausgang := match f, s with
            | .ja, _ => .besteht
            | .nein, .wortlaut => .nichtGeregelt
            | .nein, .rechtsprechung => .ausgeschlossen
            | .offen, _ => .offen
          if h.contains .besteht then some .ausgeschlossen
          else if frist = .besteht && h.contains .offen then some .offen
          else some frist

/-- **§ 152 Abs 1 bis 3 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p152/abs1
    * @key p152/abs3 -/
def einverleibung152 (k : Fristkalender) (rechtskraft einlangen : KalenderTag) (postaufgabe : Option KalenderTag) (e : Einleitung133)
    (g : Grund152) (hindernisse : List Hindernis152) : Option Ausgang :=
  match einverleibungNach152 .wortlaut k rechtskraft einlangen postaufgabe e g hindernisse,
    einverleibungNach152 .rechtsprechung k rechtskraft einlangen postaufgabe e g hindernisse with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 152 Abs 1 nach Ablauf der Frist mit § 88 (je Sicht):** Ist ein verspäteter Antrag als Antrag auf zwangsweise Pfandrechtsbegründung im laufenden Rang zu bewilligen? Nach dem **Wortlaut** sagt § 152 nichts (ein neuer Antrag nach § 88 bleibt möglich). Nach der **Rechtsprechung** ist die Bewilligung nach §§ 87 ff im laufenden Rang ein zulässiges Minus (OGH RS0002034), deren Voraussetzungen selbständig zu prüfen sind (OGH RS0002516): `Pfandrecht88.bewilligung88` mit dem Anstoß, der vollstreckbaren Geldforderung, dem Objekt des Verpflichteten (Wertungen) und der Last. In der Frist sagt der Rechtssatz nichts (‚nicht geregelt‘), im offenen Rahmen `offen` (außer § 88 sagt nichts). `none` wie `fristgerecht152` (nach der Rechtsprechung, Einlangen).
    * @key p152/abs1 -/
def laufenderRangNach152 (s : Sicht5b) (k : Fristkalender) (rechtskraft einlangen : KalenderTag) (a : Anstoss54)
    (vollstreckbareGeldforderung objektDesVerpflichteten : Wertung) (l : Last97) : Option Ausgang :=
  match fristgerecht152 .rechtsprechung k rechtskraft einlangen none with
  | none => none
  | some f =>
    match s with
    | .wortlaut => some .nichtGeregelt
    | .rechtsprechung =>
      let b := Pfandrecht88.bewilligung88 .rechtsprechung a vollstreckbareGeldforderung objektDesVerpflichteten l
      match f with
      | .ja => some .nichtGeregelt
      | .nein => some b
      | .offen => some (if b = .nichtGeregelt then .nichtGeregelt else .offen)

/-- **§ 152 Abs 2 Satz 1 (Rekurs):** Ist der am Tag der Einbringung eingebrachte Rekurs gegen Bewilligung oder Vollzug der Einverleibung rechtzeitig? ‚gelten die Bestimmungen des GBG mit der Abweichung, dass die Rekursfrist 14 Tage beträgt‘: gleich lautend mit § 89 Abs 2 (‚mit der Maßgabe, dass die Frist zur Einbringung von Rekursen 14 Tage beträgt‘), gerechnet über `Pfandrecht88.rekursRechtzeitig89` (beide äußeren Lesarten dort, Antrag auf Beigebung eines Rechtsanwalts als Eingabe).
    * @key p152/abs2/satz1 -/
def rekurs152 (k : Fristkalender) (zustellung einbringung : KalenderTag) (a : Antrag464) : Ausgang :=
  Pfandrecht88.rekursRechtzeitig89 k zustellung einbringung a

/-! ## Sätze zu § 148 -/

/-- Hilfssatz: Das früheste Ende des offenen Rahmens (`Bewilligung7.rahmen7` zwischen keiner Verschiebung und § 126 Abs 2 ZPO) liegt nie vor dem rechnerischen Ende. -/
theorem rahmen7_frueh_ge (k : Fristkalender) (t : Nat) : t ≤ (Bewilligung7.rahmen7 .keine .zpo126 k t).frueh := by
  unfold Bewilligung7.rahmen7
  rw [AustrianLawLean.Grundlagen.Fristende.aus_frueh]
  have h1 := AustrianLawLean.Grundlagen.Fristende.ende_frueh_nie_frueher .keine k t
  have h2 := AustrianLawLean.Grundlagen.Fristende.ende_frueh_nie_frueher .zpo126 k t
  exact Nat.le_min.mpr ⟨h1, h2⟩

/-- **§ 148 Z 1:** Pfandgläubiger löst ein und ersetzt die Kosten, Antrag: einzustellen; ebenso der betreibende Gläubiger, der alle übrigen einlöst; Kostenersatz offen: `offen`; ohne Antrag, ohne Kostenersatz oder bei einem anderen Einlöser: ‚nicht geregelt‘. -/
theorem einloesung148_beispiele :
    einloesung148 .pfandglaeubiger .ja .ja true = .besteht ∧
    einloesung148 .betreibenderGlaeubiger .ja .ja true = .besteht ∧
    einloesung148 .pfandglaeubiger .ja .offen true = .offen ∧
    einloesung148 .pfandglaeubiger .ja .nein true = .nichtGeregelt ∧
    einloesung148 .pfandglaeubiger .ja .ja false = .nichtGeregelt ∧
    einloesung148 .sonstiger .ja .ja true = .nichtGeregelt := by decide

/-- **§ 148 Z 2 und § 39 Abs 1 Z 6 (für alle Eingaben):** Das Abstehen und das Einverständnis mit dem Innehalten wertet `abstehen148` in jeder Sicht wie `Einstellung39.erklaerung39`, für alle Kalender und Tage. -/
theorem abstehen148_wie_39 (s : Sicht5b) (k : Fristkalender) (b t : KalenderTag) :
    abstehen148 s (.erklaerung .abgestanden) = Einstellung39.erklaerung39 s k b t .abgestanden ∧
    abstehen148 s (.erklaerung .einverstandenMitInnehalten) = Einstellung39.erklaerung39 s k b t .einverstandenMitInnehalten := by
  cases s <;> exact ⟨rfl, rfl⟩

/-- **§ 148 Z 2 vor Beginn der Versteigerung und § 39 (für alle Eingaben):** Steht der Gläubiger vor dem Beginn ab, ist nach § 148 Z 2 einzustellen wie auf seinen Antrag nach § 39 Abs 1 Z 6 (`Einstellung39.einstellung39`), in jeder Sicht, für alle Kalender und Tage. -/
theorem einstellung148z2_wie_39 (s : Sicht5b) (k : Fristkalender) (b t : KalenderTag) :
    einstellungNach148z2 s (.erklaerung .abgestanden) false = Einstellung39.einstellung39 s k b t (.z6 .abgestanden false) .antrag := by
  cases s <;> rfl

/-- **§ 148 Z 2 nach Beginn der Versteigerung (für alle Eingaben):** § 148 Z 2 sagt nach dem Beginn nichts; nach der Rechtsprechung ist auch die Einstellung nach § 39 Abs 1 Z 6 auf das Abstehen ausgeschlossen (OGH RS0001493, `Einstellung39.einstellung39`), gleich wie angestoßen. -/
theorem einstellung148z2_nach_beginn (s : Sicht5b) (a : Abstehen148) (k : Fristkalender) (b t : KalenderTag) (x : Einstellung39.Anstoss39) :
    einstellungNach148z2 s a true = .nichtGeregelt ∧
    Einstellung39.einstellung39 .rechtsprechung k b t (.z6 .abgestanden true) x = .ausgeschlossen := by
  exact ⟨rfl, rfl⟩

/-- **Spannung (OGH RS0002844):** Vorschuss nicht erlegt, mit Androhung: nach dem Wortlaut kein Abstehen (‚nicht geregelt‘), nach der Rechtsprechung einzustellen; beide zusammen `offen`. Ohne Androhung nach beiden Sichten ‚nicht geregelt‘. Einverständnis mit dem Innehalten: `offen` und ‚nicht geregelt‘; Zurückziehung: § 148 Z 2 sagt nichts (§ 39 gilt). -/
theorem einstellung148z2_sichten :
    einstellungNach148z2 .wortlaut (.vorschussNichtErlegt true) false = .nichtGeregelt ∧
    einstellungNach148z2 .rechtsprechung (.vorschussNichtErlegt true) false = .besteht ∧
    einstellung148z2 (.vorschussNichtErlegt true) false = .offen ∧
    einstellung148z2 (.vorschussNichtErlegt false) false = .nichtGeregelt ∧
    einstellungNach148z2 .wortlaut (.erklaerung .einverstandenMitInnehalten) false = .offen ∧
    einstellungNach148z2 .rechtsprechung (.erklaerung .einverstandenMitInnehalten) false = .nichtGeregelt ∧
    einstellung148z2 (.erklaerung .zurueckgezogen) false = .nichtGeregelt ∧
    einstellung148z2 (.erklaerung .abgestanden) false = .besteht := by decide

/-- **§ 148 Z 2 zweiter Halbsatz, Sperre mit Feiertag (Spannung zur Beschlussfassung, siehe Kopf):** Antrag auf Einstellung am 8. 6. 2026; das halbe Jahr endet am Feiertag 8. 12., offen bis 9. 12. Neuer Antrag am 1. 12. 2026, Beschluss am 10. 12.: nach dem Wortlaut ausgeschlossen, nach der Rechtsprechung (Beschlussfassung) nicht gesperrt; beide zusammen `offen`. Antrag und Beschluss am 9. 12.: `offen`; am 10. 12.: nicht gesperrt; am 8. 12.: ausgeschlossen. Andere Forderung: nicht gesperrt. Andere Liegenschaft: nach der Lesart ‚dieselbe Liegenschaft‘ nicht gesperrt, nach der Lesart ‚jede Versteigerung‘ gesperrt (`offen`), auch wenn nur der Wortlaut sperrt (Antrag am 1. 12., Beschluss am 10. 12.). Beschluss vor dem Antrag: `none`; neuer Antrag vor dem Antrag auf Einstellung: nicht gesperrt. -/
theorem sperre148_feiertag :
    sperrEnde148 kalender2026 (kt 2026 6 8) = .offen (kt 2026 12 8).val.toTag (kt 2026 12 9).val.toTag ∧
    sperreNach148 .wortlaut .dieselbeLiegenschaft kalender2026 (kt 2026 6 8) (kt 2026 12 1) (kt 2026 12 10) true true = some .ausgeschlossen ∧
    sperreNach148 .rechtsprechung .dieselbeLiegenschaft kalender2026 (kt 2026 6 8) (kt 2026 12 1) (kt 2026 12 10) true true = some .nichtGeregelt ∧
    sperre148 kalender2026 (kt 2026 6 8) (kt 2026 12 1) (kt 2026 12 10) true true = some .offen ∧
    sperre148 kalender2026 (kt 2026 6 8) (kt 2026 12 9) (kt 2026 12 9) true true = some .offen ∧
    sperre148 kalender2026 (kt 2026 6 8) (kt 2026 12 10) (kt 2026 12 10) true true = some .nichtGeregelt ∧
    sperre148 kalender2026 (kt 2026 6 8) (kt 2026 12 8) (kt 2026 12 8) true true = some .ausgeschlossen ∧
    sperre148 kalender2026 (kt 2026 6 8) (kt 2026 12 8) (kt 2026 12 8) false true = some .nichtGeregelt ∧
    sperreNach148 .wortlaut .dieselbeLiegenschaft kalender2026 (kt 2026 6 8) (kt 2026 12 8) (kt 2026 12 8) true false = some .nichtGeregelt ∧
    sperreNach148 .wortlaut .jedeVersteigerung kalender2026 (kt 2026 6 8) (kt 2026 12 8) (kt 2026 12 8) true false = some .ausgeschlossen ∧
    sperre148 kalender2026 (kt 2026 6 8) (kt 2026 12 8) (kt 2026 12 8) true false = some .offen ∧
    sperre148 kalender2026 (kt 2026 6 8) (kt 2026 12 1) (kt 2026 12 10) true false = some .offen ∧
    sperre148 kalender2026 (kt 2026 6 8) (kt 2026 12 8) (kt 2026 12 7) true true = none ∧
    sperre148 kalender2026 (kt 2026 6 8) (kt 2026 6 7) (kt 2026 6 7) true true = some .nichtGeregelt := by
  decide +kernel

/-- **§ 148 Z 2 (am Tag des Antrags auf Einstellung, für alle Eingaben ab 2000):** Wird am Tag des Antrags auf Einstellung selbst eine neue Versteigerung wegen derselben Forderung und auf dieselbe Liegenschaft beantragt und darüber entschieden, ist sie nach beiden Sichten und Lesarten ausgeschlossen. -/
theorem sperre148_am_tag (k : Fristkalender) (a : KalenderTag) (h2000 : 2000 ≤ a.val.jahr) :
    sperre148 k a a a true true = some .ausgeschlossen := by
  have hm : a.val.toTag ≤ (Datum.plusMonate a.val 6).toTag := by
    have := Datum.plusMonate_mono_monate a.val 0 6 a.property h2000 (by decide)
    rwa [Datum.plusMonate_null a.val a.property] at this
  have h : (sperrEnde148 k a).rechtzeitig a.val.toTag = .ja :=
    AustrianLawLean.Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _ (Nat.le_trans hm (rahmen7_frueh_ge k _))
  simp [sperre148, sperreNach148, h, ausschlussWenn, beide5b]

/-- **§ 148 Z 3, Grenze:** Zwei Gläubiger mit 1 000 und 500 Euro, Kosten 300 Euro bestimmt, Sicherstellung 200 Euro: Erlag 2 000 Euro genügt, 1 999,99 Euro nicht; nach dem Beginn, ohne Angebot an alle oder ohne Antrag ‚nicht geregelt‘; ohne Gläubiger oder mit einer Forderung null `none`. -/
theorem befriedigung148_grenze :
    befriedigung148 [100000, 50000] 30000 20000 200000 true true true = some .besteht ∧
    befriedigung148 [100000, 50000] 30000 20000 199999 true true true = some .nichtGeregelt ∧
    befriedigung148 [100000, 50000] 30000 20000 200000 true false true = some .nichtGeregelt ∧
    befriedigung148 [100000, 50000] 30000 20000 200000 false true true = some .nichtGeregelt ∧
    befriedigung148 [100000, 50000] 30000 20000 200000 true true false = some .nichtGeregelt ∧
    befriedigung148 [] 30000 20000 200000 true true true = none ∧
    befriedigung148 [100000, 0] 30000 20000 200000 true true true = none := by decide

/-! ## Sätze zu § 149 -/

/-- **§ 149 und § 130 Abs 1 (für alle Eingaben):** Verpflichteter, betreibender Gläubiger und der nach § 190 oder § 199 bestellte Verwalter sind von der Einstellung der Versteigerung so zu verständigen wie von der Einstellung der Zwangsverwaltung nach § 130 Abs 1 (`Einstellung128.einstellungsfolge130`; der Verwalter erst nach der Rechtskraft), für alle Exekutionsobjekte, Rechtskraft, Anträge, Aufforderungen und Restbeträge. -/
theorem verstaendigung149_wie_130 (g : Gegenstand97) (w : Wertung) (r a z auf : Bool) (rest : Nat) :
    verstaendigung149 .einstellung g r .verpflichteter =
      Einstellung128.einstellungsfolge130 r g w a z auf rest (.verstaendigung .verpflichteter) ∧
    verstaendigung149 .einstellung g r .betreibenderGlaeubiger =
      Einstellung128.einstellungsfolge130 r g w a z auf rest (.verstaendigung .betreibenderGlaeubiger) ∧
    verstaendigung149 .einstellung g r (.verwalter true) =
      Einstellung128.einstellungsfolge130 r g w a z auf rest (.verstaendigung .verwalter) := by
  cases r <;> exact ⟨rfl, rfl, rfl⟩

/-- **§ 149 Satz 1 und 2:** Wiederkaufsberechtigter bei der Liegenschaft zu verständigen, beim Anteil `offen` (§ 238); andere nach ihrer Benachrichtigung; Verwalter nach § 190 von der rechtskräftigen Einstellung, nicht von der Aufschiebung oder vor der Rechtskraft; ein anders bestellter Verwalter ‚nicht geregelt‘. -/
theorem verstaendigung149_beispiele :
    verstaendigung149 .aufschiebung .liegenschaft false .wiederkaufsberechtigter = .besteht ∧
    verstaendigung149 .aufschiebung (.anteil false) false .wiederkaufsberechtigter = .offen ∧
    verstaendigung149 .aufschiebung .liegenschaft false (.andere true) = .besteht ∧
    verstaendigung149 .aufschiebung .liegenschaft false (.andere false) = .nichtGeregelt ∧
    verstaendigung149 .einstellung .liegenschaft true (.verwalter true) = .besteht ∧
    verstaendigung149 .aufschiebung .liegenschaft true (.verwalter true) = .nichtGeregelt ∧
    verstaendigung149 .einstellung .liegenschaft false (.verwalter true) = .nichtGeregelt ∧
    verstaendigung149 .einstellung .liegenschaft true (.verwalter false) = .nichtGeregelt ∧
    verstaendigung149 .aufschiebung .liegenschaft false .verpflichteter = .besteht ∧
    verstaendigung149 .aufschiebung .liegenschaft false .betreibenderGlaeubiger = .besteht := by decide

/-- **§ 149 Satz 3 (Lesarten):** Liegenschaft, Anmerkung zum Zeitpunkt 100: bei der Einstellung nach der Lesart § 152 zu belehren, nach der wörtlichen nicht (beide zusammen `offen`); bei der Aufschiebung nach beiden ‚nicht geregelt‘; ohne Anmerkung und beim Superädifikat ‚nicht geregelt‘. -/
theorem belehrung149_lesarten :
    belehrungNach149 .p152 .einstellung ⟨.liegenschaft, kt 2026 3 2, some (kt 2026 3 5), some 100⟩ = .besteht ∧
    belehrungNach149 .woertlich .einstellung ⟨.liegenschaft, kt 2026 3 2, some (kt 2026 3 5), some 100⟩ = .nichtGeregelt ∧
    belehrung149 .einstellung ⟨.liegenschaft, kt 2026 3 2, some (kt 2026 3 5), some 100⟩ = .offen ∧
    belehrung149 .aufschiebung ⟨.liegenschaft, kt 2026 3 2, some (kt 2026 3 5), some 100⟩ = .nichtGeregelt ∧
    belehrung149 .einstellung ⟨.liegenschaft, kt 2026 3 2, some (kt 2026 3 5), none⟩ = .nichtGeregelt ∧
    belehrung149 .einstellung ⟨.superaedifikat, kt 2026 3 2, some (kt 2026 3 5), some 100⟩ = .nichtGeregelt := by decide

/-! ## Sätze zu § 150 -/

/-- **§ 150 (für alle Gründe aus der Klammer):** Bei einem der in der Klammer genannten Gründe und übrigen betreibenden Gläubigern ist das Verfahren nach der bestimmenden Lesart in beiden Sichten fortzusetzen, gleich wie die Wertung steht. -/
theorem fortsetzung150_klammer (g : Grund150) (hg : g ≠ .anderer) (s : Sicht5b) (w : Wertung) :
    fortsetzungNach150 .klammerBestimmt s .glaeubiger g w true = .besteht := by
  cases g <;> first | exact absurd rfl hg | cases s <;> rfl

/-- **§ 150 (Lesarten und Spannung OGH RS0002983):** Abstehen nach § 148 Z 2, Wirkung offen: nach der bestimmenden Lesart fortzusetzen, nach der verweisenden `offen` (zusammen `offen`); wirkt nicht gegen alle: fortzusetzen; wirkt gegen alle oder keine übrigen Gläubiger: ‚nicht geregelt‘. Einzelner von mehreren Verpflichteten: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung fortzusetzen (zusammen `offen`), bei einem Grund aus der Klammer, der gegen alle wirkt, nur nach der bestimmenden Lesart und der Rechtsprechung (zusammen `offen`). Ein anderer Grund, der gegen alle wirkt: nach beiden Lesarten ‚nicht geregelt‘; § 39 Abs 1 Z 8: nach der bestimmenden Lesart fortzusetzen. -/
theorem fortsetzung150_beispiele :
    fortsetzungNach150 .klammerBestimmt .wortlaut .glaeubiger .p148z2 .offen true = .besteht ∧
    fortsetzungNach150 .klammerVerweist .wortlaut .glaeubiger .p148z2 .offen true = .offen ∧
    fortsetzung150 .glaeubiger .p148z2 .offen true = .offen ∧
    fortsetzung150 .glaeubiger .p148z2 .nein true = .besteht ∧
    fortsetzung150 .glaeubiger .p155 .nein false = .nichtGeregelt ∧
    fortsetzungNach150 .klammerVerweist .wortlaut .glaeubiger .p157 .ja true = .nichtGeregelt ∧
    fortsetzungNach150 .klammerVerweist .rechtsprechung .verpflichteter .anderer .nein true = .besteht ∧
    fortsetzungNach150 .klammerVerweist .wortlaut .verpflichteter .anderer .nein true = .nichtGeregelt ∧
    fortsetzung150 .verpflichteter .anderer .nein true = .offen ∧
    fortsetzung150 .verpflichteter .p155 .ja true = .offen ∧
    fortsetzung150 .glaeubiger .anderer .ja true = .nichtGeregelt ∧
    fortsetzungNach150 .klammerBestimmt .wortlaut .glaeubiger (.p39 .z8) .ja true = .besteht := by decide

/-! ## Sätze zu § 151 -/

/-- **§ 151, Frist auf einem Feiertag:** Einstellung rechtskräftig am 24. 11. 2026; die vierzehn Tage fallen auf den Feiertag 8. 12. und enden am 9. 12. Löschung am 8. und 9. 12. ‚nicht geregelt‘, am 10. 12. zu veranlassen; nicht rechtskräftig: ‚nicht geregelt‘. Nur einzelne Gläubiger ausgeschieden: deren Anmerkung zu löschen, die anderen `ausgeschlossen`. Superädifikat und ohne Anmerkung: ‚nicht geregelt‘. -/
theorem loeschung151_feiertag :
    fristEnde151 kalender2026 (kt 2026 11 24) = .am (kt 2026 12 9).val.toTag ∧
    loeschung151 kalender2026 (some (kt 2026 11 24)) (kt 2026 12 8) .ganz ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ = .nichtGeregelt ∧
    loeschung151 kalender2026 (some (kt 2026 11 24)) (kt 2026 12 9) .ganz ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ = .nichtGeregelt ∧
    loeschung151 kalender2026 (some (kt 2026 11 24)) (kt 2026 12 10) .ganz ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ = .besteht ∧
    loeschung151 kalender2026 none (kt 2026 12 10) .ganz ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ = .nichtGeregelt ∧
    loeschung151 kalender2026 (some (kt 2026 11 24)) (kt 2026 12 10) (.einzelne true) ⟨.baurecht, kt 2026 3 2, none, some 100⟩ = .besteht ∧
    loeschung151 kalender2026 (some (kt 2026 11 24)) (kt 2026 12 10) (.einzelne false) ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ =
      .ausgeschlossen ∧
    loeschung151 kalender2026 (some (kt 2026 11 24)) (kt 2026 12 10) .ganz ⟨.superaedifikat, kt 2026 3 2, none, some 100⟩ = .nichtGeregelt ∧
    loeschung151 kalender2026 (some (kt 2026 11 24)) (kt 2026 12 10) .ganz ⟨.liegenschaft, kt 2026 3 2, none, none⟩ = .nichtGeregelt := by
  decide +kernel

/-- **§§ 151, 152, Fristende am Werktag und am Karfreitag:** Rechtskraft am 1. 12. 2026: die Frist endet am Dienstag, 15. 12.; Löschung am 15. 12. ‚nicht geregelt‘, am 16. 12. zu veranlassen. Rechtskraft am 20. 3. 2026: rechnerisches Ende am Karfreitag, 3. 4.; am 7. 4. ist die Löschung `offen` und offen, ob ein Antrag noch fristgerecht ist, am 8. 4. ist zu löschen. -/
theorem fristEnde151_werktag_karfreitag :
    fristEnde151 kalender2026 (kt 2026 12 1) = .am (kt 2026 12 15).val.toTag ∧
    loeschung151 kalender2026 (some (kt 2026 12 1)) (kt 2026 12 15) .ganz ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ = .nichtGeregelt ∧
    loeschung151 kalender2026 (some (kt 2026 12 1)) (kt 2026 12 16) .ganz ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ = .besteht ∧
    fristEnde151 kalender2026 (kt 2026 3 20) = .offen (kt 2026 4 3).val.toTag (kt 2026 4 7).val.toTag ∧
    loeschung151 kalender2026 (some (kt 2026 3 20)) (kt 2026 4 7) .ganz ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ = .offen ∧
    fristgerecht152 .rechtsprechung kalender2026 (kt 2026 3 20) (kt 2026 4 7) none = some .offen ∧
    loeschung151 kalender2026 (some (kt 2026 3 20)) (kt 2026 4 8) .ganz ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ = .besteht := by
  decide +kernel

/-- **§ 151 Abs 2 (für alle Eingaben):** Bei der Einstellung nur gegen einzelne Gläubiger ist die bücherliche Anmerkung eines anderen Gläubigers nie zu löschen, an keinem Tag und gleich ob rechtskräftig. -/
theorem loeschung151_nur_ausscheidender (k : Fristkalender) (r : Option KalenderTag) (t : KalenderTag) (e : Einleitung133)
    (hb : buecherlich97 e.gegenstand = true) (ha : e.anmerkung.isSome = true) :
    loeschung151 k r t (.einzelne false) e = .ausgeschlossen := by
  simp [loeschung151, hb, ha]

/-! ## Sätze zu § 152 -/

/-- **§ 152, Frist und Rang (Spannungen zur Präklusivfrist und zum vorrangigen Verbot, siehe Kopf):** Rechtskraft am 24. 11. 2026, Anmerkung zum Zeitpunkt 100. Antrag eingelangt am 1. 12. oder am 9. 12. (das Ende am Feiertag 8. 12. rückt): einzuverleiben. Postaufgabe am 7. 12., eingelangt am 11. 12.: nach dem Wortlaut `offen`, nach der Rechtsprechung ausgeschlossen (zusammen `offen`). Ohne Postaufgabe am 11. 12.: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung ausgeschlossen. Veräußerung hindert nicht; ein vorrangiges Verbot (Zeitpunkt 50): nach dem Wortlaut `offen`, nach der Rechtsprechung ausgeschlossen; ein nachrangiges (Zeitpunkt 150) hindert nicht. Abs 3 (Titel aufgehoben): ausgeschlossen. Ohne Anmerkung oder beim Superädifikat: ‚nicht geregelt‘. Postaufgabe am Tag des Einlangens: wie ohne Postaufgabe. Antrag vor der Rechtskraft: `none`. -/
theorem einverleibung152_beispiele :
    einverleibung152 kalender2026 (kt 2026 11 24) (kt 2026 12 1) none ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ .anderer [] = some .besteht ∧
    einverleibung152 kalender2026 (kt 2026 11 24) (kt 2026 12 9) none ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ .anderer [] = some .besteht ∧
    einverleibungNach152 .wortlaut kalender2026 (kt 2026 11 24) (kt 2026 12 11) (some (kt 2026 12 7))
      ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ .anderer [] = some .offen ∧
    einverleibungNach152 .rechtsprechung kalender2026 (kt 2026 11 24) (kt 2026 12 11) (some (kt 2026 12 7))
      ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ .anderer [] = some .ausgeschlossen ∧
    einverleibungNach152 .wortlaut kalender2026 (kt 2026 11 24) (kt 2026 12 11) none
      ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ .anderer [] = some .nichtGeregelt ∧
    einverleibung152 kalender2026 (kt 2026 11 24) (kt 2026 12 1) none ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ .anderer
      [.veraeusserung] = some .besteht ∧
    einverleibungNach152 .wortlaut kalender2026 (kt 2026 11 24) (kt 2026 12 1) none ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ .anderer
      [.verbot 50] = some .offen ∧
    einverleibungNach152 .rechtsprechung kalender2026 (kt 2026 11 24) (kt 2026 12 1) none ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ .anderer
      [.verbot 50] = some .ausgeschlossen ∧
    einverleibung152 kalender2026 (kt 2026 11 24) (kt 2026 12 1) none ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ .anderer
      [.verbot 150, .veraeusserung] = some .besteht ∧
    einverleibung152 kalender2026 (kt 2026 11 24) (kt 2026 12 1) none ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ .titelAufgehoben [] =
      some .ausgeschlossen ∧
    einverleibung152 kalender2026 (kt 2026 11 24) (kt 2026 12 1) none ⟨.superaedifikat, kt 2026 3 2, none, some 100⟩ .anderer [] =
      some .nichtGeregelt ∧
    einverleibung152 kalender2026 (kt 2026 11 24) (kt 2026 12 1) none ⟨.liegenschaft, kt 2026 3 2, none, none⟩ .anderer [] =
      some .nichtGeregelt ∧
    einverleibungNach152 .wortlaut kalender2026 (kt 2026 11 24) (kt 2026 12 1) (some (kt 2026 12 1))
      ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ .anderer [] = some .besteht ∧
    einverleibung152 kalender2026 (kt 2026 11 24) (kt 2026 11 23) none ⟨.liegenschaft, kt 2026 3 2, none, some 100⟩ .anderer [] = none := by
  decide +kernel

/-- **§ 152 Abs 1 (am Tag der Rechtskraft, für alle Eingaben):** Ein am Tag der Rechtskraft eingelangter Antrag ist nach beiden Sichten fristgerecht. -/
theorem fristgerecht152_am_tag (s : Sicht5b) (k : Fristkalender) (r : KalenderTag) :
    fristgerecht152 s k r r none = some .ja := by
  have h : (fristEnde151 k r).rechtzeitig r.val.toTag = .ja := by
    apply AustrianLawLean.Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh
    unfold fristEnde151 Saeumnis55a.fristEnde56
    exact Nat.le_trans (Nat.le_add_right _ 14)
      (AustrianLawLean.Grundlagen.Fristende.ende_frueh_nie_frueher AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht k _)
  simp [fristgerecht152, h]

/-- **§ 152 Abs 1 nach der Frist (Spannung zum laufenden Rang, siehe Kopf):** Rechtskraft am 24. 11. 2026, Antrag eingelangt am 11. 12.: nach der Rechtsprechung im laufenden Rang zu bewilligen (§ 88: Antrag des Gläubigers, vollstreckbare Geldforderung, Objekt des Verpflichteten, ohne Last), mit Veräußerungs- und Belastungsverbot ausgeschlossen; nach dem Wortlaut ‚nicht geregelt‘; in der Frist (auch am 9. 12.) ‚nicht geregelt‘; Antrag vor der Rechtskraft `none`. -/
theorem laufenderRang152_beispiele :
    laufenderRangNach152 .rechtsprechung kalender2026 (kt 2026 11 24) (kt 2026 12 11) .antragDesGlaeubigers .ja .ja .keine = some .besteht ∧
    laufenderRangNach152 .rechtsprechung kalender2026 (kt 2026 11 24) (kt 2026 12 11) .antragDesGlaeubigers .ja .ja
      .veraeusserungsBelastungsverbot = some .ausgeschlossen ∧
    laufenderRangNach152 .wortlaut kalender2026 (kt 2026 11 24) (kt 2026 12 11) .antragDesGlaeubigers .ja .ja .keine = some .nichtGeregelt ∧
    laufenderRangNach152 .rechtsprechung kalender2026 (kt 2026 11 24) (kt 2026 12 1) .antragDesGlaeubigers .ja .ja .keine = some .nichtGeregelt ∧
    laufenderRangNach152 .rechtsprechung kalender2026 (kt 2026 11 24) (kt 2026 12 9) .antragDesGlaeubigers .ja .ja .keine = some .nichtGeregelt ∧
    laufenderRangNach152 .rechtsprechung kalender2026 (kt 2026 11 24) (kt 2026 11 23) .antragDesGlaeubigers .ja .ja .keine = none := by
  decide +kernel

/-- **§ 152 Abs 2 Satz 1, Rekurs mit Feiertag:** Zustellung am 24. 11. 2026, vierzehn Tage bis zum Feiertag 8. 12.: am 7. 12. rechtzeitig, am 11. 12. verspätet (ohne Antrag auf Beigebung eines Rechtsanwalts). -/
theorem rekurs152_feiertag :
    rekurs152 kalender2026 (kt 2026 11 24) (kt 2026 12 7) .keiner = .besteht ∧
    rekurs152 kalender2026 (kt 2026 11 24) (kt 2026 12 11) .keiner = .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.EO.Einstellung148
