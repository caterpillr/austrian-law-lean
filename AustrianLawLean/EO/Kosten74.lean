import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Kostenersatz41
import AustrianLawLean.ZPO.Kostenzinsen54a
import AustrianLawLean.ZPO.Kostenentscheidung48
import AustrianLawLean.ZPO.Sicherheitsleistung56
import AustrianLawLean.ZPO.RuhenVerfahren168
import AustrianLawLean.ZPO.Fristberechnung125
import AustrianLawLean.ZPO.Revisionsrekurs526
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.EO.Einstellung39
import AustrianLawLean.EO.Einwendungen35
import AustrianLawLean.EO.Bewilligungsverfahren54b
import AustrianLawLean.EO.Exekutionspaket19
import AustrianLawLean.EO.Saeumnis55a
import AustrianLawLean.EO.Zahlungsunfaehigkeit49a
import AustrianLawLean.EO.Bewilligung63
import AustrianLawLean.EO.Rekurs65
import AustrianLawLean.EO.Uebergang502

/-!
# Kosten des Exekutionsverfahrens und sinngemäße Anwendung der ZPO (§§ 74, 74a, 74b, 75, 76, 77, 78 EO)

Das Modul erfasst den Ersatz der Exekutionskosten (§ 74 Abs 1), ihr Erlöschen mangels rechtzeitiger Bestimmung (§ 74 Abs 2), die Bestimmung erst nach dem Bericht des Vollstreckungsorgans bei der Fahrnisexekution (§ 74 Abs 3), die Vollstreckbarkeit der Kostenbestimmung (§ 74 Abs 4), die Belegpflicht für kleine Barauslagen (§ 74a), die Pauschalbeträge für Kinder- und Jugendhilfeträger (§ 74b), die Aberkennung der Kosten bei bestimmten Einstellungen (§ 75), die Einhebungskosten (§ 76), die fruchtbringende Anlage erlegter Beträge (§ 77) und die sinngemäße Anwendung von JN und ZPO mit ihren Ausnahmen (§ 78). Der Ersatz wird mit `ZPO.Kostenersatz41.postenErsatz` (§ 41 ZPO), die Zinsen mit `ZPO.Kostenzinsen54a.verzugszinsenGeschuldet`, die spät entstandenen Kosten mit `ZPO.Kostenentscheidung48.ergaenzungRechtzeitig` (§ 54 Abs 2 ZPO), die Hemmung mit `ZPO.Fristberechnung125.hemmungsende` (§ 222 ZPO), die Frist mit `EO.Saeumnis55a.erstreckung58` und `EO.Saeumnis55a.wiedereinsetzung58`, die Aufforderung und der Einspruch mit `EO.Bewilligungsverfahren54b.aufforderung54b` und `EO.Bewilligungsverfahren54b.einspruch54c`, die Einstellung mit `EO.Einwendungen35.einstellungNachKlage35`, `EO.Einstellung39.kosten39` und `EO.Bewilligungsverfahren54b.einstellung54e`, der Ersatz nach § 63a mit `EO.Bewilligung63.ersatz63a`, `EO.Bewilligung63.ersatzDritter63a`, `EO.Bewilligung63.einspruchskosten63a`, `EO.Bewilligung63.kostenDritter63a` und `EO.Bewilligung63.exekution63a`, das Ruhen mit `ZPO.RuhenVerfahren168.ruhenWirksam` und `EO.Zahlungsunfaehigkeit49a.ruht49a`, die Sicherheitsleistung mit `ZPO.Sicherheitsleistung56.sicherheitZuLeisten` der Revisionsrekurs mit `ZPO.Revisionsrekurs526.revisionsrekursZ2_528`, das zweiseitige Rekursverfahren mit `EO.Rekurs65.zweiseitig65` und `ZPO.Rekursverfahren521.zustellungDerRekursschrift521a` und der Vollzug mit `EO.Rekurs65.vollzug67` abgeglichen. Fristenden rechnen über `Bewilligung7.rahmen7` (für die vier Wochen mit der Tagesfrist `EO.Saeumnis55a.fristEnde56`), die Sichten über `Zustaendigkeit5b.Sicht5b`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 74 (`NOR40234045`), § 74a (`NOR40009497`), § 74b (`NOR40279798`), § 75 (`NOR40233591`), § 76 (`NOR40233592`), § 77 (`NOR40234047`), § 78 (`NOR40233593`).

Zitate:
* **§ 74 EO:**
  * § 74 Abs 1 Satz 1: „Sofern nicht für einzelne Fälle etwas anderes angeordnet ist, hat der Verpflichtete dem betreibenden Gläubiger auf dessen Verlangen alle ihm verursachten, zur Rechtsverwirklichung notwendigen Kosten des Exekutionsverfahrens zu erstatten; welche Kosten notwendig sind, hat das Gericht nach sorgfältiger Erwägung aller Umstände zu bestimmen.“
  * § 74 Abs 1 Satz 2: „Der § 54a ZPO ist auf die Kosten des Exekutionsverfahrens nicht anzuwenden.“
  * § 74 Abs 2 Satz 1: „Der Anspruch auf Ersatz der nicht schon rechtskräftig zuerkannten Exekutionskosten erlischt, wenn deren Bestimmung nicht binnen vier Wochen begehrt wird.“
  * § 74 Abs 2 Satz 2: „Die Frist beginnt mit der Beendigung oder Einstellung der Exekution zu laufen.“
  * § 74 Abs 2 Satz 3: „Entstehen jedoch Kosten erst danach, so gilt § 54 Abs. 2 ZPO.“
  * § 74 Abs 3: „Bei der Exekution auf bewegliche körperliche Sachen sind die nach Bewilligung der Exekution entstandenen Kosten erst nach Bericht des Vollstreckungsorgans zu bestimmen.“
  * § 74 Abs 4: „Beschlüsse, mit denen die Exekutionskosten bestimmt werden, sind ab deren Erlassung vollstreckbar.“
* **§ 74a EO:**
  * § 74a Satz 1: „Der betreibende Gläubiger, der einen Antrag im elektronischen Rechtsverkehr einbringt, braucht Barauslagen, wenn sie den Betrag von 30 Euro nicht übersteigen, nur auf Aufforderung des Gerichts zu belegen.“
  * § 74a Satz 2: „Diese Aufforderung ist bei Bedenken gegen die Richtigkeit der verzeichneten Barauslagen oder auf Verlangen des Verpflichteten zu erlassen.“
  * § 74a Satz 3: „§ 54b Abs. 2 Z 3 und §§ 54c ff sind sinngemäß anzuwenden, wobei der Verpflichtete im Einspruch nur geltend machen kann, dass die vom betreibenden Gläubiger verzeichneten Barauslagen diesem nicht oder nicht in der geltend gemachten Höhe entstanden sind.“
* **§ 74b EO:**
  * § 74b Abs 1: „Vertritt ein Kinder- und Jugendhilfeträger einen Minderjährigen als betreibenden Gläubiger in einem Exekutionsverfahren zur Hereinbringung einer Unterhaltsforderung, so sind die dem Minderjährigen zu ersetzenden, durch die Führung der Exekution verursachten notwendigen Barauslagen mangels Nachweises höherer Kosten mit einem Pauschalbetrag zu bestimmen.“
  * § 74b Abs 2 Satz 1: „Der Pauschalbetrag beträgt 1. bei Exekutionen bis zu einem Gesamtbetrag der vollstreckbaren Forderung von 5 000 Euro 100 Euro, 2. darüber hinaus zuzüglich pro angefangene 1 000 Euro 20 Euro, höchstens jedoch 500 Euro.“
  * § 74b Abs 2 Satz 2: „Der Gesamtbetrag der vollstreckbaren Forderung ist durch Zusammenrechnung des Rückstandes und, sofern künftig fällig werdende Forderungen in Exekution gezogen werden, deren einfachen Jahresbetrages zu ermitteln.“
  * § 74b Abs 3: „Sind an ein und demselben gerichtlichen Verfahren mehrere Minderjährige beteiligt, so gebührt der Pauschalbetrag (Abs. 2) jedem von ihnen.“
  * § 74b Abs 4: „Bei Exekutionen von Vereinbarungen nach § 42 des Bundes-Kinder- und Jugendhilfegesetzes 2013 (B-KJHG), BGBl. I Nr. 69/2013, gerichtlichen Entscheidungen nach § 43 B-KJHG und Rechtsansprüchen, die auf den Kinder- und Jugendhilfeträger übergegangen sind, und damit zusammenhängenden Rechtsstreitigkeiten gelten für den Ersatz der Kosten des Kinder- und Jugendhilfeträgers – sofern ihm ein Kostenersatzanspruch zusteht – die Pauschalbeträge nach Abs. 2 und 3.“
* **§ 75 EO:**
  * § 75 Satz 1: „Wenn ein Exekutionsverfahren aus einem der in den §§ 35, 36 und 39 Abs. 1 Z 1, 9 und 10 sowie § 54e angeführten Gründe eingestellt wird oder dessen Einstellung aus anderen, dem betreibenden Gläubiger bei Stellung des Antrages auf Exekutionsbewilligung oder bei Beginn des Exekutionsvollzugs schon bekannten Gründen erfolgen musste, so hat der betreibende Gläubiger auf Ersatz der gesamten bis zur Einstellung aufgelaufenen Exekutionskosten keinen Anspruch.“
  * § 75 Satz 2: „Dies gilt nicht, wenn die Exekution eingestellt wird, weil dem Verpflichteten im Titelverfahren die Wiedereinsetzung in den vorigen Stand bewilligt wurde.“
* **§ 76 EO:**
  * § 76 Satz 1: „Bei der voraussichtlich letzten gerichtlichen Bestimmung der Exekutionskosten sind auch die Auslagen von amtswegen zu berücksichtigen, die durch das Einheben der Exekutionskosten entstehen dürften.“
  * § 76 Satz 2: „Eine nachträgliche Bestimmung dieser Einhebungskosten findet nicht statt.“
* **§ 77 EO:**
  * § 77 Satz 1: „Wenn sich mit Rücksicht auf die Höhe der Beträge, die wahrscheinliche Dauer des Erlages oder aus anderen Gründen die fruchtbringende Anlage der im Laufe eines Exekutionsverfahrens zu Gericht erlegten Ertragsüberschüsse, Feilbietungserlöse, Kassareste oder anderen Bargeldbeträge empfiehlt, so hat das Gericht von amtswegen oder auf Antrag wegen deren fruchtbringender Anlage das Geeignete zu veranlassen.“
  * § 77 Satz 2: „Die näheren Bestimmungen über die Art der Anlage und das hiebei zu beobachtende Verfahren sind im Verordnungswege zu treffen.“
* **§ 78 EO:**
  * § 78 Abs 1: „Soweit in diesem Bundesgesetz nichts anderes angeordnet ist, sind auf das Verfahren die Jurisdiktionsnorm, die Zivilprozessordnung und ihre Einführungsgesetze sinngemäß anzuwenden.“
  * § 78 Abs 2 Satz 1: „Nicht anzuwenden sind die Bestimmungen über“
  * § 78 Abs 2 Z 1: „das Erfordernis einer Sicherheitsleistung,“
  * § 78 Abs 2 Z 2: „das Ruhen des Verfahrens und“
  * § 78 Abs 2 Z 3: „die Hemmung von Fristen und die Erstreckung von Tagsatzungen nach § 222 ZPO.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 74 (102 Treffer, nur die ersten zehn gelesen), § 74a (2 Treffer), § 74b (0 Treffer), § 75 (25 Treffer, nur die ersten zehn gelesen), § 76 (0 Treffer), § 77 (1 Treffer), § 78 (191 Treffer, nur die ersten zehn gelesen). 0 Treffer heißt nur, dass unter der Norm im RIS (Justiz) nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 74, OGH **RS0000808** (`ECLI:AT:OGH0002:1971:RS0000808`, 3Ob57/71; 3Ob157/73 (3Ob158/73; 3Ob159/73; 3Ob160/73); 3Ob62/77; 3Ob100/78; 3Ob66/79; 3Ob1008/85; 3Ob73/86; 3Ob38/88; 3Ob31/90; 1Ob505/94; 4Ob1570/95; 3Ob149/94; 3Ob2039/96s; 3Ob2286/96i; 5Ob47/99v; 3Ob248/99p; 3Ob149/02m; 5Ob207/07p; 3Ob178/09m; 9Ob22/11t; 2Ob123/12w; 3Ob90/15d; 3Ob17/19z; 5Ob178/21v; 5Ob6/22a; 5Ob196/25x; 2026-04-14): »Im Exekutionsantrag nach § 353 EO hat die betreibende Partei zu behaupten, dass der Verpflichtete die ihm laut Exekutionstitel obliegenden Handlungen nicht oder nicht vollständig vorgenommen hat. Sie muss genau anführen, zur Vornahme welcher Handlungen sie an Stelle des Verpflichteten ermächtigt werden soll. Muss sich die betreibende Partei hiezu eines Sachverständigen bedienen, so sind auch dessen Kosten zur Rechtsverfolgung notwendig. Das Bewilligungsgericht hat dann zu prüfen, ob diese Handlungen durch den Exekutionstitel gedeckt sind. Im Exekutionstitel sind vertretbare oder unvertretbare Handlungen zwar möglichst genau zu beschreiben und es ist davon auszugehen, dass die Leistungen den bestehenden Vorschriften und den im betreffenden Geschäftszweig herrschenden Grundsätzen entsprechen, eine Beschreibung aller Einzelheiten ist aber untunlich und kann daher nicht verlangt werden. Falls der Verpflichtete behauptet, die Arbeiten dem Exekutionstitel entsprechend bereits vereinbarungsgemäß durchgeführt zu haben, obliegt es ihm, Einwendungen nach § 35 EO zu erheben. Bei der Entscheidung über den Exekutionsantrag ist hierauf aber nicht Bedacht zu nehmen.« Einordnung: Quelle: Kosten eines Sachverständigen, dessen sich die betreibende Partei für den Antrag nach § 353 bedienen muss, sind zur Rechtsverfolgung notwendig; Wertung der Eingabe ‚notwendig‘ von `ersatz74`. Der übrige Inhalt betrifft § 353 und § 35, nicht modelliert.
* § 74, OGH **RS0001079** (`ECLI:AT:OGH0002:1973:RS0001079`, 6Ob207/72; 3Ob25/13t; 3Ob143/14x; 3Ob116/25t; 5Ob196/25x; 2026-04-14): »Mit der Leistung des Kostenvorschusses ist der gem § 353 Abs 1 EO durchzusetzende Anspruch durch den Verpflichteten nicht erfüllt. Die vom Verpflichteten gem §§ 353 Abs 2 EO vorgeschossenen Kosten stellen vielmehr einen zur Durchführung der Exekution erforderlichen Aufwand dar, sie gehören zu den notwendigen Kosten der Zwangsvollstreckung und sind daher Exekutionskosten, welche vorauszuzahlen sind.« Einordnung: Quelle: Der Kostenvorschuss nach § 353 Abs 2 gehört zu den notwendigen Kosten der Exekution; Wertung der Eingabe ‚notwendig‘ von `ersatz74`.
* § 74, LG für ZRS Graz **RGZ0000101** (`ECLI:AT:LG00638:2025:RGZ0000101`, 4R183/24x; 4R117/25t; 4R131/25a; 4R169/25i; 4R161/25p; 2026-01-14; Gericht zweiter Instanz, nicht bindend): »Im Fall der Ausdehnung der Exekutionsbewilligung (Fahrnisexekution) gemäß § 54f EO auf das weitere Exekutionsmittel der Forderungsexekution nach § 294 EO oder § 295 EO (wie auch im umgekehrten Fall) ist der Ausdehnungsantrag ungeachtet seiner fehlenden Nennung in TP 1 und 3 RATG nicht nach TP 2 RATG, sondern - in analoger Anwendung von TP 1 Z III lit a oder b RATG - nach TP 1 RATG zu honorieren.« Einordnung: Honorierung eines Ausdehnungsantrags nach § 54f nach dem RATG (TP 1 analog); die Höhe der Kosten ist nicht modelliert.
* § 74, OGH **RS0002209** (`ECLI:AT:OGH0002:1980:RS0002209`, 6Ob760/80; 1Ob582/81; 5Ob667/81; 8Ob520/84; 8Ob83/22x; 10Ob50/23k; 2024-11-19): »Von der öffentlich-rechtlichen Natur des Kostenanspruches kann nur solange ausgegangen werden, als nicht die Akzessorietät durch die Verselbständigung des Kostenanspruches untergegangen ist. Dies ist dann der Fall, wenn eine abschließende über die Verfahrensvorschriften der Exekutionsordnung hinausgehende und von der zwangsweisen Durchsetzung des Hauptanspruches unabhängige vertragliche Regelung über die Tragung der Kosten vorliegt.« Einordnung: Öffentlich-rechtliche Natur des Kostenanspruchs bis zu einer abschließenden vertraglichen Kostenregelung; als ‚für einzelne Fälle etwas anderes angeordnet‘ nicht einschlägig (eine Vereinbarung ist keine Anordnung), nicht modelliert.
* § 74, LG für ZRS Graz **RGZ0000098** (`ECLI:AT:LG00638:2023:RGZ0000098`, 4R140/23x; 4R145/23g; 4R163/23d; 4R196/23g; 4R257/23b; 2024-02-14; Gericht zweiter Instanz, nicht bindend): »1. Solange ein Exekutionsverfahren gegen den Verpflichteten zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen anhängig ist, ist eine Ausdehnung der bereits erteilten Exekutionsbewilligung auf ein weiteres Exekutionsmittel möglich. 2. Als „anhängig“ wird nach herrschender Meinung eine bewilligte und noch nicht eingestellte oder beendete Exekution verstanden. 3. Eine Forderungsexekution auf unbeschränkt pfändbare einmalige Forderungen wie Bankguthaben ist grundsätzlich mit der Zustellung der Exekutionsbewilligung an den Drittschuldner, spätestens aber mit der Ausfolgung des Erlöses an den Betreibenden beendet; beendet ist sie auch dann, wenn ein weiterer Erfolg der Forderungsexekution auszuschließen ist, etwa wenn gewiss ist, dass die zur Einziehung überwiesene gepfändete Forderung geringer als die betriebene Forderung war und sich daher nicht zur vollständigen Befriedigung des betreibenden Gläubigers eignet. 4. Ein „weiteres Exekutionsmittel“ iSd § 54f EO liegt auch dann vor, wenn dasselbe Exekutionsmittel zwar bewilligt wurde, diese Exekution aber im Zeitpunkt der Entscheidung über den Antrag nach § 54f EO bereits beendet oder eingestellt und daher nicht mehr anhängig ist. Als „weiteres Exekutionsmittel“ ist daher nicht nur ein bisher nicht bewilligtes neues, sondern auch ein nicht mehr anhängiges Exekutionsmittel anzusehen.« Einordnung: Betrifft die Ausdehnung nach § 54f (Anhängigkeit, Beendigung einer Forderungsexekution), nicht die Kosten; die Beendigung ist in `erloschen74` Eingabe.
* § 74, OGH **RS0002189** (`ECLI:AT:OGH0002:1972:RS0002189`, 3Ob138/72; 3Ob92/75; 3Ob130/75 (3Ob150/75); 3Ob172/76; 3Ob76/77; 3Ob18/84; 3Ob38/84; 3Ob93/85; 3Ob2220/96h; 3Ob218/98z; 3Ob139/98g; 3Ob224/01i; 3Ob114/10a; 3Ob226/10x; 3Ob129/16s; 3Ob3/18i; 2018-04-25): »Dem Verpflichteten steht ein Kostenersatzanspruch nach § 41 ZPO, § 78 EO zu, wenn er in einem Zwischenstreit (RMVerf) obsiegt hat (vergleiche MietSlg 2161) hier § 355 EO - ergibt sich aus dem Spruch.« Einordnung: Über § 78 gilt § 41 ZPO im Zwischenstreit: der obsiegende Verpflichtete hat Kostenersatz. Gerechnet in `sinngemaess78` mit `ZPO.Kostenersatz41.postenErsatz` (`sinngemaess78_umfang`).
* § 74, LG Klagenfurt **RKL0000142** (`ECLI:AT:LG00729:2018:RKL0000142`, 3R18/18h; 2018-03-01; Gericht zweiter Instanz, nicht bindend): »1) Wenn der Gerichtsvollzieher beim Termin zur zwangsweisen Räumung dieselbe eingeleitet hat, sind auch nachher entstandene, zur Räumung notwendige Kosten von der verpflichteten Partei zu ersetzen (Kosten für Arbeitskräfte, Fachkräfte, Transport, Verpackung, Entrümpelung) 2) Das Gericht hat lediglich zu prüfen, ob die Transport-leistungen im verrechneten Umfang notwendig waren und auch tatsächlich erbracht wurden. Die Preisangemessenheit ist nur dann zu prüfen, wenn eine Überhöhung offensichtlich ist.« Einordnung: Quelle: Nach Einleitung der Räumung entstandene, zur Räumung notwendige Kosten sind zu ersetzen; die Preisangemessenheit nur bei offensichtlicher Überhöhung zu prüfen. Wertung der Eingabe ‚notwendig‘ von `ersatz74`.
* § 74, LG Wiener Neustadt **RWN0000024** (`ECLI:AT:LG00239:2017:RWN0000024`, 17R11/17i; 2017-04-20; Gericht zweiter Instanz, nicht bindend): »Nur eine gemäß § 26a EO zulässige Öffnung einer Haus- oder Wohnungstür stellt eine im Sinne des § 74 EO notwendige Maßnahme für den Fortgang des Exekutionsverfahrens dar.« Einordnung: Quelle: Nur eine nach § 26a zulässige Türöffnung ist notwendig im Sinn des § 74; Wertung der Eingabe ‚notwendig‘ von `ersatz74`.
* § 74, OGH **RS0002207** (`ECLI:AT:OGH0002:1952:RS0002207`, 2Ob855/52; 3Ob143/62; 3Ob18/65; 3Ob143/73; 3Ob113/74; 3Ob41/85; 3Ob214/07b; 3Ob33/16y; 2017-02-22): »Das Verfahren zur Teilung körperlicher Liegenschaften nach § 351 EO, §§ 841 ff ABGB ist ein Exekutionsverfahren und es finden daher die Bestimmungen des § 74 EO über den Kostenersatz Anwendung.« Einordnung: Quelle: Das Teilungsverfahren nach § 351 ist Exekutionsverfahren, § 74 gilt; Tatsache der Eingabe ‚Kosten des Exekutionsverfahrens‘, nicht eigens modelliert.
* § 74, OGH **RS0107415** (`ECLI:AT:OGH0002:1997:RS0107415`, 3Ob2141/96s; 3Ob2152/96h; 3Ob137/98p; 3Ob54/99h; 8Ob271/00m; 3Ob289/01y; 3Ob113/02t; 3Ob254/04f; 3Ob228/07m; 3Ob278/07i; 3Ob7/09i; 3Ob105/15k; 2015-06-17): »Bei einem durch den Widerspruch einer Partei im Rahmen des Meistbotsverteilungsverfahrens ausgelösten Zwischenstreit, sind für die Kostenentscheidung nicht die Grundsätze des Jud 201, sondern die Vorschriften der ZPO (hier § 52 ZPO in Verbindung mit § 78 EO) maßgebend.« Einordnung: Im Zwischenstreit über einen Widerspruch im Meistbotsverteilungsverfahren gilt die ZPO (§ 52 ZPO iVm § 78); gerechnet wie RS0002189 (`sinngemaess78_umfang`).
* § 74a, LG für ZRS Graz **RGZ0000007** (`ECLI:AT:LG00638:2005:RGZ0000007`, 4R19/05a; 2005-03-01; Gericht zweiter Instanz, nicht bindend): »Diese Bestimmung ist dahin auszulegen, dass dem betreibenden Gläubiger der "Freibetrag" von EUR 30« (im Original `30,--`) »für jeden Verpflichteten zusteht, wenn ihm zwei (oder mehrere) verpflichtete Parteien gegenüberstehen.« Einordnung: Über den Wortlaut hinaus: Die Grenze von 30 Euro gilt je verpflichteter Partei. Gerechnet in `belegpflicht74a` (Sicht Rechtsprechung, siehe Spannungen).
* § 74a, LG St. Pölten **RSP0000024** (`ECLI:AT:LG00199:2003:RSP0000024`, 36R191/03m; 2003-07-31; Gericht zweiter Instanz, nicht bindend): »Die Kosten einer Online-Meldeanfrage im Einzelfall lassen sich praktisch gar nicht bestimmen und bescheinigen, weil sie neben der Abfragengebühr von € 3« (im Original `3,--`) »gemäß § 15 Abs. 2 MeldeG-Durchführungsverordnung/MeldeV, nicht auf die einzelne Abfrage bezogene Kosten, wie den pauschalen Kostenersatz gemäß § 14 MeldeG-Durchführungsverordnung/MeldeV, aber auch Online-Gebühren etc. enthalten. Die Schwierigkeiten der Ermittlung der Kosten einer Online-Abfrage sind im Kostenrecht der ZPO nicht geregelt, es liegt daher eine planwidrige Lücke vor. Aus § 74a EO lässt sich die Wertung des Gesetzgebers gewinnen, dass bei relativ geringfügigen Barauslagen die Bescheinigung im Einzelfall nur dort erforderlich scheint, wo Bedenken gegen die Höhe der Gebühr bestehen. Übersteigen die geltend gemachten Kosten nicht jene für eine amtliche Meldeanfrage (Eingabengebühr € 13« (im Original `13,--`) »gem. § 14 TP 6 GebG zuzüglich € 3« (im Original `3,--`) »Abfragegebühr gem. § 15 Abs. 2 MeldeG-Durchführungsverordnung/MeldeV), so bestehen gegen die Bestimmung in dieser Höhe keine Bedenken.« Einordnung: Wertung des § 74a im Kostenrecht der ZPO (Online-Meldeanfrage, Analogie außerhalb der EO); im Exekutionsverfahren nicht einschlägig, nicht modelliert.
* § 75, OGH **RS0001793** (`ECLI:AT:OGH0002:1974:RS0001793`, 3Ob198/74; 3Ob25/13t; 3Ob52/14i; 3Ob143/14x; 3Ob116/25t; 5Ob196/25x; 2026-04-14): »1.) Bei den Kosten der Ersatzvornahme handelt es sich, obwohl sie auf Grund eines neuen, selbständigen Exekutionstitels in einem neuen Exekutionsverfahrens hereinzubringen sind, um Kosten der Exekution nach § 353 EO. 2.) Wird den Einwendungen gegen den Anspruch, zu dessen Durchsetzung die Exekution nach § 353 EO bewilligt wurde, mit rechtskräftigem Urteil gemäß § 35 EO stattgeben, so geht der betreibende Gläubiger aller Kosten des eingestellten Exekutionsverfahrens verlustig. Die zugunsten des betreibenden Gläubigers ergangenen Kostenbestimmungsbeschlüsse sind trotz ihrer formellen Rechtskraft aufzuheben. 3.) Daraus folgt, daß die zur Hereinbringung der Kosten der Ersatzvornahme bewilligte Exekution aus Anlaß der Einwendungen gegen den Anspruch aufgeschoben werden kann.« Einordnung: Quelle zu Satz 1 (§ 35): Der betreibende Gläubiger geht aller Kosten des eingestellten Verfahrens verlustig, rechtskräftige Kostenbestimmungsbeschlüsse sind aufzuheben (`aberkennung75`). Kosten der Ersatzvornahme und Aufschiebung: nicht modelliert.
* § 75, OGH **RS0001356** (`ECLI:AT:OGH0002:1960:RS0001356`, 3Ob47/60; 3Ob131/63; 3Ob2/77; 3Ob37/81; 3Ob123/82; 6Ob505/86; 3Ob72/98d; 3Ob116/14a; 2014-07-23): »Das Erlöschen des Anspruches ist nach dem Zeitpunkt zu beurteilen, in dem die den Anspruch aufhebende oder hemmende Tatsache wirksam wurde. Es ist daher möglich, daß eine Exekutionsbewilligung im Zeitpunkt der Bewilligung begründet war und erst durch die später eintretende Tatsache, die den Anspruch aufhebt oder hemmt, unzulässig wird. In einem solchen Fall kann die Exekution nur bezüglich des Kapitals und der Zinsen für unzulässig erklärt werden, während die Exekution zur Hereinbringung von Klagskosten weiterzuführen ist. In diesem Fall ist die Exekution nach § 39 Z 5 und 43 EO nur einzuschränken. Bezüglich der Exekutionskosten ist nicht im Oppositionsprozeß, sondern vom Exekutionsgericht gemäß § 75 EO zu entscheiden. Die Entscheidung hängt wieder von dem Zeitpunkt ab, in dem die aufhebende oder hemmende Tatsache wirksam wurde; vor diesem Zeitpunkt entstandene Exekutionskosten bleiben aufrecht. Auf nachher entstandene Exekutionskosten hat der betreibende Gläubiger keinen Anspruch.« Einordnung: Einschränkung: Bei der Einstellung nach § 35 bleiben die vor dem Wirksamwerden der aufhebenden oder hemmenden Tatsache entstandenen Kosten aufrecht. Gerechnet in `aberkennung75` (Sicht Rechtsprechung, siehe Spannungen).
* § 75, LG Wiener Neustadt **RWN0000018** (`ECLI:AT:LG00239:2014:RWN0000018`, 17R61/14p; 2014-07-11; Gericht zweiter Instanz, nicht bindend): »Tritt einer der in § 75 EO ziffernmäßig genannten Einstellungsgründe erst nach Beendigung der Exekution zu Tage, ist dem Verpflichteten der Ersatz der von ihm getragenen Exekutionskosten zu gewähren. Gleiches hat zu gelten, wenn nach Einstellung der Exekution aus einem Grund, der nicht die Rechtsfolgen des § 75 EO auslöst, ein Einstellungsgrund bekannt wird, bei dessen zeitgerechter Wahrnehmung dem betreibenden Gläubiger die Kosten des Exekutionsverfahrens nach § 75 EO abzuerkennen gewesen wären.« Einordnung: Über den Wortlaut hinaus: Wird ein Grund erst nach Beendigung oder nach einer Einstellung aus anderem Grund bekannt, hat der Verpflichtete Ersatz der getragenen Kosten. Gerechnet in `rueckersatz75` (Sicht Rechtsprechung, siehe Spannungen).
* § 75, Landesgericht (ECLI-Gerichtscode LG00469) **RRI0000042** (`ECLI:AT:LG00469:2013:RRI0000042`, 14R107/13f; 2013-12-19; Gericht zweiter Instanz, nicht bindend): »Durch die Anfügung des letzten Satzes des § 75 EO durch Artikel I Z 6 der EO-Novelle 2000, BGBl 2000/59, ist klargestellt, dass auch die Kosten eines durch die Wiedereinsetzung frustrierten Exekutionsverfahrens vom Wiedereinsetzungswerber zu tragen sind. Ausgenommen sind nur jene Kosten, die der betreibende Gläubiger trotz Kenntnis oder Kennen-Müssens von der bewilligten Wiedereinsetzung verursacht hat.« Einordnung: Zu Satz 2: Die Kosten des durch die Wiedereinsetzung frustrierten Verfahrens trägt der Wiedereinsetzungswerber, ausgenommen die trotz Kenntnis oder Kennenmüssens der bewilligten Wiedereinsetzung verursachten Kosten. Gerechnet in `aberkennung75` (Sicht Rechtsprechung, siehe Spannungen).
* § 75, Landesgericht (ECLI-Gerichtscode LG00469) **RRI0000043** (`ECLI:AT:LG00469:2013:RRI0000043`, 6R98/13y; 2013-10-11; Gericht zweiter Instanz, nicht bindend): »Ein gesondert eingebrachter erfolgreicher Kostenrekurs ist aufgrund der Erfolglosigkeit der Berufung in der Hauptsache nicht zu honorieren. Auch im Fall einer - jedenfalls kostenrechtlich zu fordernden - Verbindung mit der Berufung hätte nämlich ein solcher Erfolg im Kostenpunkt als bloßer Nebenpunkt nicht zu einer Honorierung als fiktiver Kostenrekurs geführt.« Einordnung: Honorierung eines Kostenrekurses im Titelverfahren; zu § 75 nicht einschlägig, nicht modelliert.
* § 75, LG Eisenstadt **RES0000128** (`ECLI:AT:LG00309:2007:RES0000128`, 13R60/07g; 2007-05-02; Gericht zweiter Instanz, nicht bindend): »Dem betreibenden Gläubiger sind die Kosten für einen weiteren Exekutionsantrag nicht schon dann nach § 75 EO abzuerkennen, wenn sich dieser im Hinblick auf eine Pfandrechtserstreckung iSd § 299 EO ex-post betrachtet als überflüssig erwiesen hat.« Einordnung: Quelle: Ein ex post überflüssiger weiterer Exekutionsantrag ist kein Grund des § 75; bestätigt, dass § 75 nur die genannten oder bekannten Einstellungsgründe erfasst (`aberkennung75`: sonstiger Grund ohne Kenntnis ‚nicht geregelt‘).
* § 75, OGH **RS0015103** (`ECLI:AT:OGH0002:1994:RS0015103`, 3Ob27/94; 3Ob153/94; 3Ob37/99h; 3Ob212/06g; 2006-11-30): »Auch nach § 75 EO getroffene Entscheidungen sind solche über den Kostenpunkt und daher einer Überprüfung durch den Obersten Gerichtshof entzogen.« Einordnung: Entscheidungen nach § 75 betreffen den Kostenpunkt und sind dem OGH entzogen (§ 528 Abs 2 Z 3 ZPO über § 78); Rechtsmittel nicht modelliert.
* § 75, OGH **RS0001074** (`ECLI:AT:OGH0002:1974:RS0001074`, 3Ob220/74; 3Ob87/78; 3Ob89/81; 3Ob118/85; 3Ob181/88; 3Ob32/90; 3Ob4/90; 3Ob144/89; 3Ob1127/93; 3Ob63/99g; 3Ob29/01p; 3Ob213/02y; 3Ob132/05s; 2005-08-24): »Die gänzliche Einstellung einer Exekution mit der Wirkung der Aufhebung aller bisher vollzogenen Exekutionsakte iS § 39 Abs 1 EO beseitigt das Interesse der Verpflichteten an der Anfechtung des dieser Exekution zugrundeliegenden Bewilligungsbeschlusses erst nach Rechtskraft eines derartigen Einstellungsbeschlusses und zwar jedenfalls in Ansehung der Hauptsache.« Einordnung: Rechtsschutzinteresse an der Anfechtung der Bewilligung nach rechtskräftiger Einstellung; nicht modelliert.
* § 75, OGH **RS0050092** (`ECLI:AT:OGH0002:1995:RS0050092`, 3Ob40/95; 3Ob62/95; 3Ob315/99s; 3Ob234/00h; 5Ob218/04a; 3Ob37/05w; 3Ob132/05s; 2005-08-24): »Das hypothetische Ergebnis eines außerordentlichen Revisionsrekurses, wäre das Anfechtungsinteresse nicht nach Einbringung des Rechtsmittels weggefallen, bedarf dann keiner Erörterung aus kostenrechtlichen Gründen, wenn wegen Wegfalles des Exekutionstitels und rechtskräftiger Abweisung des Antrages auf Exekutionsbewilligung die Schaffung eines sich auf Exekutionskosten des betreibenden Gläubigers beziehenden Titels im Hinblick auf die §§ 39 und 75 EO ohnehin nicht mehr in Betracht kommt.« Einordnung: Kostenrechtliche Prüfung eines weggefallenen Rechtsmittelinteresses; bestätigt nur, dass nach §§ 39 und 75 kein Kostentitel mehr entsteht; nicht modelliert.
* § 75, LG Leoben **RLE0000014** (`ECLI:AT:LG00609:2004:RLE0000014`, 32R91/04h; 2004-11-08; Gericht zweiter Instanz, nicht bindend): »Kosten sind dem betreibenden Gläubiger im Rahmen der gebotenen bereicherungsrechtlichen Abwicklung abzuerkennen, wenn nach rechtskräftiger Einstellung der Exekution aus einem nicht in § 75 EO namentlich angeführten Tatbestand (hier: § 39 Abs.1 Z 6 EO) ein Einstellungsgrund bekannt wird, bei dessen Wahrnehmung dem betreibenden Gläubiger die Kosten des Exekutionsverfahrens nach § 75 EO abzuerkennen gewesen wären.« Einordnung: Wie RWN0000018 (zweiter Satz): Wird nach rechtskräftiger Einstellung aus einem nicht genannten Grund ein Grund des § 75 bekannt, sind die Kosten bereicherungsrechtlich abzuerkennen. Gerechnet in `rueckersatz75` (Sicht Rechtsprechung).
* § 77, OGH **RS0013501** (`ECLI:AT:OGH0002:1993:RS0013501`, 3Ob128/93 (3Ob129/93); 1993-10-20): »Zinsen der fruchtbringenden Anlegung des Meistbotes können in Prozentsätzen der aus der sonstigen Verteilungsmasse zuerkannten Beträge zugewiesen werden.« Einordnung: Verteilung der Zinsen aus der Anlage des Meistbots; die Verteilung ist nicht modelliert.
* § 78, OGH **RS0002321** (`ECLI:AT:OGH0002:1983:RS0002321`, 3Ob157/83; 3Ob93/84; 3Ob106/84; 3Ob127/84; 2Ob672/84; 3Ob134/84; 6Ob504/85; 3Ob16/85; 3Ob28/85; 3Ob1020/85; 3Ob1024/85; 3Ob1022/85; 3Ob84/85; 3Ob101/85; 3Ob94/85; 3Ob95/85; 3Ob126/85; 3Ob130/85; 3Ob18/86; 3Ob8/86; 3Ob49/86; 3Ob54/86 (3Ob55/86); 8Ob600/86; 8Ob596/86; 3Ob80/86; 3Ob69/86; 3Ob99/86; 3Ob127/86; 3Ob26/87; 3Ob121/86; 3Ob9/87; 3Ob25/87; 2Ob590/87; 3Ob18/87; 7Ob562/87; 3Ob64/87; 3Ob40/87; 3Ob79/87; 3Ob101/87; 3Ob121/87; 3Ob109/87; 1Ob701/87; 3Ob138/87; 3Ob157/87; 3Ob67/88; 3Ob8/88; 3Ob86/88; 3Ob124/88; 5Ob613/88; 7Ob651/88; 3Ob117/88 (3Ob118/88); 3Ob25/89; 3Ob31/89; 8Ob515/89; 3Ob20/90; 8Ob513/90; 1Ob541/90; 3Ob61/90; 3Ob140/90; 3Ob85/91 (3Ob86/91); 3Ob76/91; 3Ob38/92; 3Ob30/92; 3Ob47/92; 3Ob55/92; 3Ob58/92; 3Ob67/92; 3Ob4/93 (3Ob5/93); 3Ob16/93; 3Ob44/93; 3Ob202/93; 3Ob181/93 (3Ob185/93); 3Ob9/94; 3Ob53/94; 3Ob179/94; 3Ob5/95; 1Ob2082/96z; 3Ob2272/96f; 3Ob141/98a; 3Ob216/98f; 3Ob340/99t; 3Ob125/01f; 3Ob127/01z; 3Ob45/03v; 3Ob191/03i; 3Ob77/04a; 3Ob189/04x; 3Ob205/04z; 3Ob195/04d; 3Ob38/05t; 3Ob284/04t; 3Ob126/06k; 3Ob140/06v (3Ob141/06s); 3Ob189/06z; 3Ob199/06w; 3Ob277/08v; 3Ob43/09h; 3Ob116/09v; 3Ob225/09y; 3Ob22/10x; 3Ob123/10z; 3Ob222/10h; 4Ob189/10p; 3Ob24/11t; 3Ob52/11k (3Ob53/11g); 1Ob79/11s; 3Ob64/11z; 3Ob85/11p; 3Ob73/11y; 3Ob61/11h; 3Ob133/11x; 3Ob16/12t; 3Ob89/12b; 3Ob120/12m; 3Ob121/12h; 3Ob17/13s; 3Ob8/13t; 3Ob100/14y; 3Ob146/14p; 3Ob199/15h; 3Ob18/16t; 3Ob196/16v; 3Ob253/16a; 3Ob254/16y; 3Ob111/17w; 3Ob74/18f; 3Ob23/18f; 3Ob169/20d; 4Ob126/21i (4Ob127/21m; 4Ob128/21h); 10Ob4/24x; 3Ob118/25m; 3Ob120/25f; 3Ob126/25p; 3Ob11/26b; 3Ob35/26g; 3Ob17/26k; 3Ob101/26p (3Ob102/26k); 3Ob24/26i; 3Ob167/26v; 2026-10-28): »Die Bestimmung des § 528 ZPO ist eine "allgemeine" Bestimmung der ZPO über das Rechtsmittel des Rekurses und gilt daher gemäß § 78 EO auch im Exekutionsverfahren. Auch wenn man aus § 65 EO ableiten könnte, dass die Frage, ob wider die im Exekutionsverfahren ergehenden gerichtlichen Beschlüsse das Rechtsmittel des Rekurses zulässig ist oder nicht, nur in der EO selbst und nicht gemäß § 78 EO, § 514 f ZPO auch in der ZPO geregelt sein kann, kommt man zum Ergebnis der Geltung des § 528 ZPO; denn durch die Bestimmungen der §§ 83 Abs 3, 239 Abs 3 EO ist klargestellt, dass die EO selbst von der Geltung des § 528 ZPO auch ohne Heranziehung des § 78 EO ausgeht.« Einordnung: Quelle: § 528 ZPO gilt über § 78 im Exekutionsverfahren; gerechnet in `sinngemaess78` mit `ZPO.Revisionsrekurs526.revisionsrekursZ2_528` (`sinngemaess78_umfang`). Die genannten §§ 83 Abs 3 und 239 Abs 3 sind nicht modelliert.
* § 78, OGH **RS0132903** (`ECLI:AT:OGH0002:2019:RS0132903`, 3Ob174/19p; 3Ob41/20f (3Ob42/20b); 3Ob65/20k; 3Ob137/20y; 3Ob169/20d; 3Ob120/25f; 3Ob100/25i; 3Ob126/25p; 3Ob11/26b; 3Ob17/26k; 3Ob101/26p (3Ob102/26k); 3Ob46/26z (3Ob47/26x); 3Ob167/26v; 2026-10-28): »Von § 528 Abs 2 Z 2 ZPO iVm § 78 EO macht die EO nur in den Fällen des § 402 Abs 1 letzter Satz (Entscheidung im Provisorialverfahren), § 411 Abs 4 EO (Erteilung oder Versagung der Vollstreckbarerklärung eines ausländischen Exekutionstitels) und § 418 Abs 4 EO (Entscheidungen über den Antrag auf Versagung der Vollstreckung) eine Ausnahme. Wegen des generellen Verweises in § 88 Abs 2 EO auf das GBG gilt das nach der Rechtsprechung auch für die zwangsweise Pfandrechtsbegründung (so schon 3 Ob 43/18x).« Einordnung: Quelle: Die EO ordnet nur in den Fällen der §§ 402 Abs 1 letzter Satz, 411 Abs 4 und 418 Abs 4 (und über § 88 Abs 2 für die zwangsweise Pfandrechtsbegründung) etwas anderes an als § 528 Abs 2 Z 2 ZPO; Wertung der Eingabe ‚die EO ordnet etwas anderes an‘ von `sinngemaess78`.
* § 78, OGH **RS0012387** (`ECLI:AT:OGH0002:1993:RS0012387`, 3Ob176/93; 3Ob128/93 (3Ob129/93); 3Ob200/93; 3Ob55/94; 3Ob111/94; 3Ob109/94; 3Ob159/94; 3Ob23/95; 1Ob501/95; 3Ob289/97i; 3Ob109/99x; 3Ob340/99t; 3Ob97/99g; 3Ob152/00z; 3Ob119/01y; 3Ob222/01w; 3Ob247/01x; 3Ob261/01f; 3Ob265/01v; 3Ob216/01p; 3Ob110/02a; 3Ob217/02m; 1Ob226/02w; 3Ob249/03v; 3Ob77/04a; 3Ob189/04x; 3Ob195/04d; 3Ob38/05t; 3Ob200/05s; 3Ob321/05k; 3Ob69/06b; 3Ob140/06v (3Ob141/06s); 3Ob189/06z; 3Ob199/06w; 3Ob231/06a; 3Ob230/06d; 3Ob219/06m; 3Ob251/06t; 3Ob74/07i; 3Ob174/08x; 3Ob277/08v; 3Ob116/09v; 3Ob266/09b; 3Ob90/10x; 3Ob123/10z; 3Ob178/10p; 3Ob233/10a; 4Ob189/10p; 3Ob52/11k (3Ob53/11g); 3Ob64/11z; 3Ob73/11y; 3Ob61/11h; 3Ob157/11a; 3Ob15/12w; 3Ob12/12d; 3Ob17/13s; 3Ob116/13z; 3Ob8/15w; 3Ob233/14g; 3Ob42/15w; 3Ob120/15s; 3Ob252/15b; 3Ob183/16g (3Ob184/16d); 3Ob233/16k; 3Ob196/16v; 3Ob13/17h; 3Ob253/16a; 3Ob254/16y; 3Ob37/17p; 3Ob27/17t (3Ob42/17y); 3Ob38/17k; 3Ob102/17x; 3Ob111/17w; 3Ob218/17f; 3Ob216/17m; 3Ob74/18f; 3Ob43/18x; 3Ob158/18h; 3Ob220/18a; 3Ob10/19w; 3Ob42/19a; 3Ob51/19z (3Ob52/19x; 3Ob53/19v; 3Ob54/19s; 3Ob55/19p; 3Ob56/19k); 3Ob70/19v; 3Ob104/19v; 3Ob151/19f; 3Ob174/19p; 3Ob169/20d; 3Ob7/21g; 3Ob36/21x; 3Ob83/25i; 3Ob118/25m; 3Ob120/25f; 3Ob111/25g; 3Ob100/25i; 3Ob129/25d; 3Ob126/25p; 3Ob125/25s; 3Ob153/25h; 3Ob189/25b; 3Ob11/26b; 4Ob204/25s (4Ob7/26x); 3Ob17/26k; 3Ob90/26w; 3Ob101/26p (3Ob102/26k); 3Ob46/26z (3Ob47/26x); 3Ob167/26v; 2026-10-28): »Von der Regelung des § 528 Abs 2 Z 2 ZPO nimmt die EO nur in den Fällen des § 83 Abs 3 EO, § 239 Abs 3 EO und § 402 Abs 1 letzter Satz EO Abstand. In allen anderen Fällen ist im Exekutionsverfahren ein weiterer Rechtszug gegen die zur Gänze bestätigende Rekursentscheidung unzulässig, daher auch im Verfahren zur Entscheidung über den Antrag auf Aufschiebung der Exekution nach § 34a MRG.« Einordnung: Wie RS0132903, nennt aber §§ 83 Abs 3 und 239 Abs 3; § 83 hat in der geltenden Fassung keinen Abs 3 (insoweit Rechtssatz zu früherer Fassung). Wertung der Eingabe von `sinngemaess78`.
* § 78, OGH **RS0041371** (`ECLI:AT:OGH0002:1983:RS0041371`, 6Ob742/83; 6Ob1511/83; 6Ob803/83; 6Ob793/83; 2Ob602/83; 6Ob732/83; 8Ob620/84; 8Ob46/85; 8Ob1027/85; 8Ob1028/85; 8Ob551/85; 8Ob71/85; 8Ob634/85; 8Ob503/86; 6Ob530/88; 4Ob9/89; 8Ob648/89; 7Ob534/90; 7Ob542/90; 3Ob1035/92; 8Ob533/93; 1Ob574/94 (1Ob575/94); 1Ob1702/94; 8ObA333/99z; 6Ob253/00z; 3Ob48/01g; 3Ob138/01t; 3Ob324/00v; 3Ob86/01w; 3Ob169/01a; 1Ob299/01d; 7Ob89/04w; 3Ob164/04w; 3Ob132/05s; 3Ob45/05x; 3Ob151/05k; 10ObS141/06t; 3Ob192/06s; 3Ob54/07y; 9Ob5/07m; 4Ob21/08d; 3Ob81/08w; 2Ob121/08w; 7Ob212/08i; 6Ob200/09v; 3Ob100/10t; 3Ob133/10w; 3Ob132/10y; 7Ob47/10b; 3Ob2/11g; 3Ob186/12t; 5Ob41/13k; 4Ob19/14v; 3Ob255/13s; 8Ob62/14x; 5Ob152/14k; 5Ob221/14g; 8Ob42/15g; 6Ob230/16s; 7Ob234/16m; 9ObA73/17a; 7Ob155/18x; 2Ob211/19x; 6Ob52/20w; 5Ob176/22a; 6Ob206/22w; 1Ob136/23s; 10ObS6/24s; 9Ob20/25v; 5Ob2/25t; 3Ob112/25d; 8Ob111/25v; 4Ob39/26b; 5Ob60/26y; 7Ob130/26g; 8Ob112/26t; 2026-10-22): »In den Fällen in denen ein für die Beurteilung der Anfechtungszulässigkeit notwendiger Ausspruch in der anzufechtenden oder angefochtenen Entscheidung fehlt, hat das Gericht zweiter Instanz in sinngemäßer Anwendung des § 423 ZPO diesen nachzutragen.« Einordnung: § 423 ZPO gilt sinngemäß (Nachtrag des Ausspruchs über die Anfechtbarkeit); bestätigt die sinngemäße Anwendung (`anwendung78`), nicht eigens modelliert.
* § 78, OGH **RS0002375** (`ECLI:AT:OGH0002:1962:RS0002375`, 3Ob144/62; 3Ob15/75 (3Ob16/75); 3Ob97/80; 8Ob600/86; 3Ob149/26x; 2026-09-29): »Eine vom Gericht verfügte einstweilige Hemmung der Vollstreckung dauert bis zum Ablauf des Tages, an dem die rekursgerichtliche Entscheidung zugestellt wird. Solange die einstweilige Hemmung dauert, kann eine Exekution nicht bewilligt werden.« Einordnung: Dauer einer einstweiligen Hemmung der Vollstreckung; nicht modelliert.
* § 78, OGH **RS0044487** (`ECLI:AT:OGH0002:1992:RS0044487`, 4Ob509/92 (4Ob510/92; 4Ob511/92); 5Ob520/92; 7Ob655/92; 3Ob70/93; 8Ob20/92; 5Ob2042/96x; 1Ob2066/96x; 7Ob92/97y; 1Ob295/97g; 3Ob109/99x; 8Ob271/99g; 8Ob106/99t; 6Ob292/99f; 8Ob279/99h; 8Ob215/99x; 8Ob214/99z; 8Ob65/00t; 8Ob195/01m; 2Ob174/01d; 3Ob225/01m; 5Ob74/02x; 1Ob226/02w; 3Ob212/02a; 7Ob265/03a; 7Ob27/04b; 7Ob94/04f; 5Ob111/05t; 6Ob63/05s (6Ob175/05m; 6Ob176/05h); 3Ob200/05s; 2Ob97/06p; 2Ob263/05y; 7Ob189/06d; 6Ob158/07i; 6Ob277/07i; 9Ob77/08a; 5Ob212/08z; 3Ob277/08v; 7Ob90/09z; 7Ob177/09v; 2Ob12/09t; 6Ob107/10v; 3Ob123/10z; 1Ob146/13x; 10ObS150/13a; 1Ob18/15a; 1Ob89/15t; 10ObS75/15z; 9Ob46/15b; 3Ob160/15y; 3Ob79/16p; 7Ob111/16y; 6Ob128/18v; 9Ob34/19v; 7Ob4/19t; 9ObA106/19g; 6Ob170/20y; 6Ob167/21h; 17Ob14/21i; 4Ob18/23k; 10Ob1/25g; 4Ob98/25b; 10ObS7/26s; 10ObS2/26f; 6Ob73/26t; 7Ob120/26m; 2026-08-18): »Wohl bezeichnet der JAB (991 BlgNR 17.GP zu § 528 ZPO) die in § 528 Abs 2 Z 2 ZPO idF der WGN 1989 von der Unanfechtbarkeit ausgenommenen Beschlüsse als jene, "durch die der Rechtsschutzanspruch überhaupt verneint wird"; er meint damit aber - wie die folgenden Ausführungen unmissverständlich erkennen lassen - nur formalrechtlich begründete Klagezurückweisungen.« Einordnung: Auslegung des § 528 Abs 2 Z 2 ZPO (formalrechtliche Klagezurückweisung); rechnet `ZPO.Revisionsrekurs526.revisionsrekursZ2_528`.
* § 78, OGH **RS0116198** (`ECLI:AT:OGH0002:2002:RS0116198`, 3Ob216/01p; 3Ob149/02m; 3Ob20/03t; 3Ob162/03z (3Ob163/03x); 3Ob28/05x; 3Ob61/06a; 3Ob202/06m; 3Ob176/08s; 3Ob7/09i; 3Ob98/10y; 3Ob157/10z; 3Ob189/10f; 3Ob152/10i; 8Ob27/11w; 3Ob118/11s; 3Ob32/12w; 3Ob12/12d; 3Ob223/11g; 3Ob31/12y; 3Ob65/12y; 3Ob81/12a; 3Ob176/12x; 3Ob73/13a; 3Ob90/14b; 3Ob197/14p; 3Ob97/14g; 3Ob32/15z; 7Ob123/15m; 3Ob219/15z; 3Ob46/16k; 3Ob63/16k; 3Ob3/17p; 3Ob7/21g; 3Ob16/21f; 3Ob70/26d; 2026-06-23): »Der Rekurs (und auch der Revisionsrekurs) ist im Verfahren nach der EO - sieht man von den Ausnahmen nach § 84 Abs 1 und § 402 Abs 1 EO ab - stets einseitig.« Einordnung: Der Rekurs ist im Exekutionsverfahren einseitig, außer nach §§ 84 Abs 1 und 402 Abs 1; die EO ordnet insoweit etwas anderes an als die ZPO (`anwendung78`); Rekursverfahren nicht modelliert.
* § 78, OGH **RS0002439** (`ECLI:AT:OGH0002:1967:RS0002439`, 3Ob72/67; 4Nd9/75; 3Ob617/79; 3Nd1/80; 2Nd502/82; 3Nd523/82; 3Nd1/86; 3Nd3/88; 3Nd4/88; 3Nd509/88; 3Nd3/89; 3Nd5/89; 3Nd4/90; 3Nd3/91; 3Nd1/91; 3Nd1/93; 8Ob19/95; 3Nd1/97; 8Nd2/99; 3Nd5/99; 8Nd515/01; 5Ob292/02f; 3Nc34/03k; 5Nc35/04y; 5Nc16/06g; 6Nc19/08h; Ds7/09; 4Nc3/10v; 5Nc9/10h; 3Nc18/10t; 5Nc15/10s; 7Nc1/11y; 3Nc12/11m; 9Nc9/11i; 2Nc20/11f; 8Nc63/11y; 3Nc6/12f; 7Nc4/12s; 7Nc18/12z; 6Nc19/12i; 4Nc2/13a; 4Nc12/14y; 9Nc1/15v; 2Nc4/15h; 7Nc2/15a; 5Nc33/15w; 5Nc12/16h; 3Nc4/17v; 3Nc7/17k; 4Nc2/17g; 3Nc4/17v; 5Nc2/18s; 4Nc7/18v; 5Nc8/18y; 9Nc20/18t; 3Nc6/19s; 3Nc20/19z; 10Nc27/20g; 6Nc30/22x; 7Nc2/23p; 3Nc6/23x; 8Nc2/25y; 2Nc22/25w; 4Nc5/25k; 1Nc40/25k; 9Nc8/26i; 5Nc5/26v; 2026-06-16): »Der rechtskräftige Überweisungsbeschluss gemäß § 44 JN bindet das Gericht, an das die Sache überwiesen wurde, zumindest insoferne, als letzteres Gericht seine Zuständigkeit nicht wegen der Zuständigkeit des überweisenden Gerichtes verneinen kann. (Ob die Bindung an den Überweisungsbeschluss auch besteht, wenn nach Ansicht des Gerichtes, dem die Sache überwiesen worden ist, zwar nicht das überweisende, aber ein drittes Gericht zuständig ist, brauchte hier nicht erörtert zu werden.)« Einordnung: Bindung an einen Überweisungsbeschluss nach § 44 JN über § 78; bestätigt die Anwendung der JN, nicht eigens modelliert.
* § 78, OGH **RS0002386** (`ECLI:AT:OGH0002:1977:RS0002386`, 6Ob705/77; 5Ob666/78; 1Ob615/81; 7Ob557/82; 1Ob554/84; 4Ob323/87; 4Ob17/89; 4Ob69/94; 4Ob138/94; 4Ob2386/96b; 4Ob2391/96p; 3Ob332/98i; 1Ob276/99s; 3Ob42/01z; 3Ob311/00g (3Ob88/01i; 3Ob89/01m); 4Ob114/03y; 7Ob242/03v; 4Ob60/26s; 2026-05-19): »Die durch die Konkurseröffnung erfolgte Unterbrechung des Rechtsstreites wirkt auch auf das im Zuge desselben durchgeführte Verfahren zur Erlassung einer einstweiligen Verfügung. Über Rekurse die vor Eröffnung des Konkurses eingebracht wurden, ist vorerst nicht zu entscheiden, sondern der Akt dem Erstgericht zurückzustellen.« Einordnung: Unterbrechung durch Konkurseröffnung im Provisorialverfahren; die Unterbrechung nennt § 78 Abs 2 nicht (anders als das Ruhen), nicht modelliert.
* § 78, OGH **RS0002511** (`ECLI:AT:OGH0002:1970:RS0002511`, 3Ob96/70; 3Ob74/70; 3Ob108/70; 8Ob192/70; 3Ob131/71 (3Ob132/71); 3Ob31/72; 3Ob98/72; 3Ob94/72 (3Ob95/72); 3Ob99/73; 3Ob10/74; 3Ob201/74; 7Ob60/75; 3Ob245/75; 4Ob337/76; 3Ob117/76; 2Ob534/76; 3Ob170/76; 3Ob33/77; 3Ob40/77; 5Ob638/77; 4Ob366/78; 4Ob576/78; 6Ob773/78; 1Ob513/79; 4Ob304/81; 3Ob68/81; 3Ob120/81; 3Ob105/81; 1Ob812/81; 3Ob125/81; 3Ob61/82; 3Ob90/82; 3Ob80/82; 3Ob89/82; 2Ob576/82; 1Ob768/82; 7Ob532/83; 3Ob20/83; 3Ob200/82; 3Ob61/83; 3Ob64/83; 3Ob124/83; 3Ob153/83; 3Ob152/83; 7Ob503/84; 3Ob189/83; 3Ob1/84; 3Ob57/84 (3Ob58/84); 3Ob75/85; 3Ob118/85; 3Ob130/85; 3Ob66/86; 8Ob614/86; 3Ob95/86; 8Ob541/87; 3Ob59/87 (3Ob60/87); 3Ob30/88; 3Ob138/88; 3Ob167/88; 3Ob143/88; 3Ob146/88; 3Ob1048/88; 3Ob83/89; 3Ob85/89; 3Ob115/89; 3Ob8/90; 3Ob42/90; 3Ob70/90; 3Ob89/90; 3Ob101/90; 3Ob1096/90; 3Ob106/91 (3Ob107/91; 3Ob1089/91); 3Ob18/92 (3Ob19/92-3Ob24/92); 3Ob47/92; 3Ob87/92; 3Ob6/93; 3Ob155/93; 3Ob18/94; 3Ob200/93; 3Ob31/94 (3Ob87/94); 3Ob154/94 (3Ob155/94; 3Ob156/94); 1Ob501/95; 4Ob89/95; 1Ob2082/96z; 3Ob374/97i; 9Ob17/02v; 3Ob138/05y; 3Ob126/06k; 3Ob123/10z; 3Ob24/11t; 3Ob52/11k (3Ob53/11g); 3Ob64/11z; 3Ob73/11y; 3Ob61/11h; 3Ob121/12h; 3Ob17/13s; 3Ob100/14y; 3Ob8/15w; 3Ob42/15w; 3Ob83/15z; 3Ob18/16t; 3Ob61/16s; 3Ob196/16v; 3Ob111/17w; 3Ob74/18f; 3Ob169/20d; 3Ob76/23g; 3Ob167/25t; 3Ob35/26g; 3Ob24/26i; 2026-04-29): »§ 528 ZPO gilt auch im Exekutionsverfahren.« Einordnung: Quelle: § 528 ZPO gilt auch im Exekutionsverfahren; gerechnet in `sinngemaess78` (`sinngemaess78_umfang`).

## Spannungen

### Grenze von 30 Euro je verpflichteter Partei
**Art:** Ergänzung

**Wortlaut:** § 74a Satz 1 EO: „Der betreibende Gläubiger, der einen Antrag im elektronischen Rechtsverkehr einbringt, braucht Barauslagen, wenn sie den Betrag von 30 Euro nicht übersteigen, nur auf Aufforderung des Gerichts zu belegen.“ (`NOR40009497`)

**Rechtsprechung:** LG für ZRS Graz RGZ0000007, 4R19/05a, 2005-03-01 (zweite Instanz): »Diese Bestimmung ist dahin auszulegen, dass dem betreibenden Gläubiger der "Freibetrag" von EUR 30« (im Original `30,--`) »für jeden Verpflichteten zusteht, wenn ihm zwei (oder mehrere) verpflichtete Parteien gegenüberstehen.«

**Modell:** `belegpflicht74a` rechnet die Grenze nach dem Wortlaut mit 30 Euro, nach der Rechtsprechung mit 30 Euro je verpflichteter Partei. Bei einer verpflichteten Partei stimmen beide Sichten überein; bei zwei Verpflichteten und 60 Euro Barauslagen braucht der Gläubiger nach der Rechtsprechung nur auf Aufforderung zu belegen, nach dem Wortlaut sagt § 74a nichts (`belegpflicht74a_sichten`).

### Vor der aufhebenden Tatsache entstandene Kosten
**Art:** Einschränkung

**Wortlaut:** § 75 Satz 1 EO: „Wenn ein Exekutionsverfahren aus einem der in den §§ 35, 36 und 39 Abs. 1 Z 1, 9 und 10 sowie § 54e angeführten Gründe eingestellt wird oder dessen Einstellung aus anderen, dem betreibenden Gläubiger bei Stellung des Antrages auf Exekutionsbewilligung oder bei Beginn des Exekutionsvollzugs schon bekannten Gründen erfolgen musste, so hat der betreibende Gläubiger auf Ersatz der gesamten bis zur Einstellung aufgelaufenen Exekutionskosten keinen Anspruch.“ (`NOR40233591`)

**Rechtsprechung:** OGH RS0001356, zuletzt 3Ob116/14a, 2014-07-23: »Die Entscheidung hängt wieder von dem Zeitpunkt ab, in dem die aufhebende oder hemmende Tatsache wirksam wurde; vor diesem Zeitpunkt entstandene Exekutionskosten bleiben aufrecht. Auf nachher entstandene Exekutionskosten hat der betreibende Gläubiger keinen Anspruch.«

**Modell:** `aberkennung75` erkennt nach dem Wortlaut bei der Einstellung nach § 35 alle bis zur Einstellung aufgelaufenen Kosten ab. Nach der Rechtsprechung bleiben die vor dem Wirksamwerden der aufhebenden oder hemmenden Tatsache entstandenen Kosten aufrecht (‚nicht geregelt‘), nur die späteren sind abzuerkennen (`aberkennung75_sichten`). Die übrigen genannten Gründe betrifft der Rechtssatz nicht.

### Trotz Kenntnis der Wiedereinsetzung verursachte Kosten
**Art:** Einschränkung

**Wortlaut:** § 75 Satz 2 EO: „Dies gilt nicht, wenn die Exekution eingestellt wird, weil dem Verpflichteten im Titelverfahren die Wiedereinsetzung in den vorigen Stand bewilligt wurde.“ (`NOR40233591`)

**Rechtsprechung:** Landesgericht (ECLI-Gerichtscode LG00469) RRI0000042, 14R107/13f, 2013-12-19 (zweite Instanz): »Ausgenommen sind nur jene Kosten, die der betreibende Gläubiger trotz Kenntnis oder Kennen-Müssens von der bewilligten Wiedereinsetzung verursacht hat.«

**Modell:** Nach dem Wortlaut gilt Satz 1 bei der Einstellung wegen Wiedereinsetzung nicht: `aberkennung75` sagt nichts (‚nicht geregelt‘). Nach der Rechtsprechung zweiter Instanz sind die trotz Kenntnis oder Kennenmüssens der bewilligten Wiedereinsetzung verursachten Kosten abzuerkennen (`aberkennung75_sichten`).

### Ersatz an den Verpflichteten bei nachträglich bekanntem Grund
**Art:** Ergänzung

**Wortlaut:** § 75 Satz 1 EO: „… so hat der betreibende Gläubiger auf Ersatz der gesamten bis zur Einstellung aufgelaufenen Exekutionskosten keinen Anspruch.“ (`NOR40233591`)

**Rechtsprechung:** LG Wiener Neustadt RWN0000018, 17R61/14p, 2014-07-11 (zweite Instanz): »Tritt einer der in § 75 EO ziffernmäßig genannten Einstellungsgründe erst nach Beendigung der Exekution zu Tage, ist dem Verpflichteten der Ersatz der von ihm getragenen Exekutionskosten zu gewähren.« Ebenso für eine Einstellung aus einem nicht genannten Grund LG Leoben RLE0000014 (zweite Instanz).

**Modell:** Einen Ersatzanspruch des Verpflichteten für schon getragene Kosten nennt § 75 nicht (‚nicht geregelt‘). Nach der Rechtsprechung zweiter Instanz besteht er, wenn die Kosten bei rechtzeitiger Kenntnis des Grundes nach § 75 abzuerkennen gewesen wären (`rueckersatz75`, `rueckersatz75_sichten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚binnen vier Wochen‘ ab ‚Beendigung oder Einstellung‘ (§ 74 Abs 2):** Der Tag der Beendigung zählt nicht mit (§ 125 Abs 1 ZPO über § 78 EO); ob ein Ende an einem Samstag, Sonntag oder Feiertag nach § 126 Abs 2 ZPO verschoben wird, sagt § 74 nicht: `offen` zwischen beiden Enden (`EO.Saeumnis55a.fristEnde56`, `erloschen74_feiertag`). Die Frist des § 54 Abs 2 ZPO für erst danach entstandene Kosten rechnet `ZPO.Kostenentscheidung48.ergaenzungsfristEnde` fest mit der Verschiebung; das ist eine Uneinheitlichkeit der Modelle, keine Rechtsabweichung.
* **‚30 Euro‘ (§ 74a Satz 1):** Ob die Grenze für jede Barauslage oder für ihre Summe gilt, sagt der Text nicht ausdrücklich; das Modell rechnet wie RGZ0000007 (‚Freibetrag‘) mit der Summe der verzeichneten Barauslagen.
* **‚jedem von ihnen‘ (§ 74b Abs 3):** Ob der Pauschalbetrag für jeden Minderjährigen aus seinem eigenen Gesamtbetrag oder aus dem Gesamtbetrag des Verfahrens zu rechnen ist, sagt der Text nicht: Lesart als Eingabe (`Lesart74b`, `pauschaleMehrere74b_lesarten`).
* **Nachweis höherer Kosten (§ 74b Abs 4):** Abs 4 verweist nur auf die Pauschalbeträge nach Abs 2 und 3, nicht auf Abs 1 (‚mangels Nachweises höherer Kosten‘); ob der Träger höhere Kosten nachweisen kann, ist `offen` (`pauschal74b`).
* **‚erfolgen musste‘ (§ 75 Satz 1):** Das Modell nimmt als Eingabe, ob die Einstellung nach der jeweiligen Bestimmung erfolgt oder erfolgen muss (`aberkennung75`; etwa `EO.Bewilligungsverfahren54b.einstellung54e`).
* **‚nach Streitanhängigkeit‘ (§ 78 Abs 1 mit § 521a Abs 1 Satz 1 ZPO):** Ob das Exekutionsverfahren bei sinngemäßer Anwendung des § 521a ZPO wie ein Prozess nach Streitanhängigkeit zu behandeln ist (anhängig mit dem Antrag), sagt weder § 78 noch § 65 Abs 3. Lesart als Eingabe ohne Voreinstellung (`LesartStreitanhaengigkeit78`); beide Lesarten zusammen in `rekursschriftLesarten78` (`rekursschrift78_lesarten`).
* **‚nach § 222 ZPO‘ (§ 78 Abs 2 Z 3):** Das Modell liest den Verweis für die Hemmung von Fristen und die Erstreckung von Tagsatzungen (`Bereich78`).

## Befunde

Das Modul `Kosten74` bildet §§ 74 bis 78 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Ersatz mit § 41 ZPO (`ersatz74_beispiele`, `aberkennung75_mit_54e`):** Ohne Sonderregel und auf Verlangen rechnet § 74 Abs 1 den Kostenposten mit `ZPO.Kostenersatz41.postenErsatz`; eine Aberkennung nach § 75 (für alle Sichten und Kostenposten bei der Einstellung nach § 54e) oder der Ausschluss nach § 39 Abs 5 gehen vor.
* **Keine Zinsen nach § 54a ZPO (`zinsen74_gegen_54a`):** Für alle Tage besteht der Zinsanspruch nach § 54a ZPO auf Exekutionskosten nie; ohne Zahlung, wo ihn `ZPO.Kostenzinsen54a.verzugszinsenGeschuldet` gäbe, ist er ausgeschlossen.
* **Erlöschen (`erloschen74_feiertag`, `erloschen74_ohne_222`, `erloschen74_unerstreckbar`):** Das Ende der vier Wochen liegt zwischen dem rechnerischen Ende und dem Ende nach § 126 Abs 2 ZPO (`EO.Saeumnis55a.fristEnde56`). Beendigung am 27. 11. 2026: rechnerisches Ende am Feiertag 25. 12.; vom 26. bis 28. 12. `offen`, ab 29. 12. erloschen; erst danach entstandene Kosten mit Fristbeginn am 27. 11. erlöschen nach § 54 Abs 2 ZPO ab 29. 12. Beendigung am 1. 7. 2026: ab 30. 7. erloschen, obwohl § 222 ZPO die Frist bis 1. 9. verlängerte. Für alle Kalender, Beendigungstage und Tage nach dem Ende nach § 126 Abs 2 ZPO ist der Anspruch ohne Antrag erloschen; die Frist ist nach § 58 Abs 1 unerstreckbar, eine Wiedereinsetzung im Exekutionsverfahren ausgeschlossen.
* **Vollstreckbarkeit (`vollstreckbar74_gegen_63a`):** Für alle Lesarten und Tage ab der Erlassung ist ein Kostenbestimmungsbeschluss vollstreckbar; ein am selben Tag erlassener Ersatzbeschluss nach § 63a Abs 2 Satz 3 (`EO.Bewilligung63.exekution63a`) ist es genau dann ebenso, wenn er rechtskräftig ist, vorher in keiner Lesart.
* **Barauslagen (`belegpflicht74a_sichten`, `aufforderung74a_wie_54b`, `einspruch74a_gegen_54c`):** Ohne Verlangen des Verpflichteten ist die Aufforderung wie nach § 54b Abs 2 Z 3 zu erlassen; mit keinem Grund des § 54c Abs 1 Satz 2 kann der Verpflichtete Einspruch gegen Barauslagen erheben.
* **Pauschalbetrag (`pauschale74b_grenzen`, `gesamt74b_gegen_54b`, `pauschaleMehrere74b_lesarten`, `betrag74b_wie_63a`):** 5 000 Euro: 100 Euro; 5 000,01 bis 6 000 Euro: 120 Euro; ab 24 000,01 Euro: 500 Euro. Die künftigen Leistungen zählen mit ihrem Jahresbetrag, anders als in § 54b Abs 1 Z 2. Zwei Kinder mit je 3 000 Euro: 200 Euro (je Kind) oder 240 Euro (gemeinsam). ‚mangels Nachweises höherer Kosten‘ rechnet für alle Nachweise wie § 63a Abs 2 Satz 2 und Abs 3 Satz 2.
* **Aberkennung (`aberkennung75_mit_54e`, `aberkennung75_titel_und_63a`, `aberkennung75_dritter_und_63a`, `aberkennung75_mit_35`):** Für alle Sichten und Kostenposten: Wird nach § 54e oder nach § 35 eingestellt, verliert der Gläubiger seine Kosten. Muss er nach § 63a Abs 1 Vermögensnachteile ersetzen, weil er nicht über den Titel samt Bestätigung verfügt, verliert er nach § 54e und § 75 stets auch seine Kosten (ohne Nachteil nur diese). Muss er einem einbezogenen Dritten allein wegen der Einstellung dessen Kosten ersetzen (§ 63a Abs 3), ist nach § 39 Abs 1 Z 10 eingestellt und er verliert auch seine eigenen.
* **Einhebungskosten (`einhebung76_gegen_54ZPO`):** Eine nachträgliche Bestimmung ist ausgeschlossen, auch wo § 54 Abs 2 ZPO über § 74 Abs 2 Satz 3 eine Ergänzung rechtzeitig fände.
* **Rekursschrift (`rekursschrift78_mit_65`, `rekursschrift78_lesarten`):** Für alle Sichten, Lesarten und Eingaben gilt § 521a Abs 1 Satz 1 ZPO über § 78 Abs 1 bei Kostenentscheidungen wie in der ZPO; bei Entscheidungen außerhalb des § 65 Abs 3 schließt `EO.Rekurs65.zweiseitig65` ihn aus. Ohne Streitanhängigkeit gibt § 521a nie eine Zustellungspflicht; bei einer nicht verfahrensleitenden Kostenentscheidung sind beide Lesarten zusammen `offen`.
* **Vollstreckbar nach der Rekursfrist (`vollstreckbar74_gegen_67`):** Für alle Tage nach dem Ende der Rekursfrist (`EO.Rekurs65.rekursfristEnde65`) sagt § 67 Abs 1 nichts mehr (`EO.Rekurs65.vollzug67`); der Kostenbestimmungsbeschluss bleibt nach § 74 Abs 4 vollstreckbar.
* **ZPO im Exekutionsverfahren (`sinngemaess78_umfang`, `ruhen78_gegen_168`, `sicherheit78_gegen_57`):** Für alle Bereiche, Wertungen und Ausgänge tritt eine Rechtsfolge der ZPO (etwa § 41 oder § 528 Abs 2 Z 2 ZPO) genau dann ein, wenn die Bestimmung unter Abs 1 fällt und die EO nichts anderes anordnet; ein Ruhen nach § 168 ZPO und eine Sicherheitsleistung nach § 57 ZPO entstehen im Exekutionsverfahren für keine Eingabe, das Ruhen nach § 49a Abs 2 schon.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht. § 74b gilt erst für Exekutionsanträge nach dem 30. September 2026 (§ 506 Z 1): `pauschal74b` prüft das, die Beträge (`pauschale74b`, `gesamt74b`, `betrag74b`, `pauschaleMehrere74b`) setzen es voraus.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚erst‘, ‚nur‘ = notwendige Bedingung (`ausgeschlossen`, wo sie fehlt); ‚keinen Anspruch‘, ‚findet nicht statt‘, ‚nicht anzuwenden‘ = `ausgeschlossen`; der Text schweigt = ‚nicht geregelt‘.
* Tage als `KalenderTag`, Beträge in Cent. Verlangen, Antrag, Beendigung, Einstellung, Bericht, Erlassung, Einbringung im elektronischen Rechtsverkehr, Zahl der Verpflichteten, Fall des § 74b, Einstellungsgrund und Erlag sind Tatsachen; Verursachung, Notwendigkeit, Kenntnis, Bedenken, ob sich die Anlage empfiehlt und ob die EO etwas anderes anordnet, sind Wertungen.
* ‚nicht anzuwenden‘ (§ 74 Abs 1 Satz 2, § 78 Abs 2): Eine Rechtsfolge, die die ZPO-Bestimmung bejahte oder offen ließe, tritt nicht ein (`ausgeschlossen`); ein Ausschluss der ZPO-Bestimmung entfällt (‚nicht geregelt‘), `nichtAnzuwenden74`.

## Mutationstest

Nachlauf nach dem Review (geänderte oder neue Definitionen `erloschen74`, `pauschale74b`, `rekursschrift78`, `rekursschriftLesarten78` und die Definitionen, deren Sätze ersetzt wurden: `sinngemaess78`, `anwendung78`, `ersatz74`, `vollstreckbar74`, `aberkennung75`; `tools/mutiere.py` mit `-j 1`): 72 Mutanten, 61 gültig, 56 getötet, 5 überlebt, 11 ungültig. Alle Überlebenden sind gleichwertig: in `erloschen74` die beiden schon unten begründeten Vergleiche (Antrag und Tag; Tag und Beendigung); in `pauschale74b` `<` statt `≤` und 4 999,99 statt 5 000 Euro bei der Grenze der Z 1 (bei genau 5 000 Euro ergibt auch die Rechnung der Z 2 null angefangene Tausender, also 100 Euro); in `rekursschriftLesarten78` die Verneinung des zurückgewiesenen Rekurses in der Lesart ohne Streitanhängigkeit (diese Lesart gibt ohne Streitanhängigkeit unabhängig davon ‚nicht geregelt‘). `anwendung78` hat keinen gültigen Werkzeug-Mutanten; Handmutanten (Kopien unter `~/scratch/eo/tmp-Kosten74/hm5/`), alle getötet: `anwendung78` ohne Verneinung (`sinngemaess78_umfang`, `rekursschrift78_mit_65`, `rekursschrift78_lesarten`), `anwendung78` mit `nichtGeregelt` außerhalb der sonstigen Bereiche (`sinngemaess78_umfang`, `ruhen78_gegen_168`, `sicherheit78_gegen_57`), `rekursschrift78` stets nach Streitanhängigkeit (`rekursschrift78_mit_65`, `rekursschrift78_lesarten`) und `genannt75` ohne § 54e (`aberkennung75_mit_54e`, auf dem `aberkennung75_titel_und_63a` aufbaut). `aberkennung75_dritter_und_63a` wird von Werkzeug-Mutanten in `aberkennung75` gebrochen. Nach dem Wechsel von `erloschen74` auf `EO.Saeumnis55a.fristEnde56` nur diese Definition noch einmal: 18 Mutanten, 15 gültig, 13 getötet, 2 überlebt (die beiden gleichwertigen Vergleiche oben), 3 ungültig.

Dritter Lauf (voll, nach `zinsen74_beispiele`; `tools/mutiere.py` mit `-j 1`): 120 Mutanten, 99 gültig, 93 getötet, 6 überlebt, 21 ungültig. Zweiter Lauf (voll, nach den Änderungen aus dem ersten Lauf und mit `rekursschrift78`): dieselben Zahlen.

Erster Lauf (`-j 1`): 119 Mutanten, 99 gültig, 89 getötet, 10 überlebt, 20 ungültig. Danach getötet mit neuen Gliedern: `erloschen74` mit `≤` statt `<` beim Vergleich von Beginn und Beendigung (`erloschen74_feiertag`, Beginn am Tag der Beendigung) und `einspruch74a` mit vertauschten Tagen beim Grund ‚nicht in dieser Höhe‘ (`einspruch74a_feiertag`, 10. 12.). Zwei Überlebende in `pauschale74b` (Grenze 5 000 Euro mit `<` oder 4 999,99 Euro) entfielen mit der vereinfachten Formel (die Differenz endet bis 5 000 Euro bei null).

Gleichwertig und deshalb überlebend (6): in `erloschen74` `<` statt `≤` beim Vergleich von Antrag und Tag (am Tag des Antrags ist beides derselbe Tag) und `≤` statt `<` beim Vergleich von Tag und Beendigung im Zweig ‚danach‘ (am Tag der Beendigung ist die Frist nicht abgelaufen: beides `nichtGeregelt`); vertauschte Sichten in `belegpflichtBeide74a` (`Zustaendigkeit5b.beide5b` ist symmetrisch); vertauschte Wertungen ‚vor der Tatsache‘ und ‚trotz Kenntnis‘ beim Aufruf der Wortlaut-Sicht in `aberkennungBeide75` und `offen` statt `nein` für diese Wertungen in `rueckersatz75` (die Wortlaut-Sicht liest beide nicht).

Handmutanten (Kopien unter `~/scratch/eo/tmp-Kosten74/hm/`) für die Definitionen ohne gültigen Werkzeug-Mutanten (`nichtAnzuwenden74`, `zinsen74`, `anwendung78`), die Definition ohne Killer (`rueckersatz75`), `rekursschrift78` und die Sätze ohne brechenden Werkzeug-Mutanten: 15 Mutanten, alle getötet (einer, `zinsen74` ohne Zahlungstag, erst mit dem neuen `zinsen74_beispiele`). Gebrochen werden `zinsen74_gegen_54a`, `zinsen74_beispiele`, `einspruch74a_gegen_54c` (`einspruch74a` ohne Ausschluss beim Grund des § 54c), `ruhen78_gegen_168` und `sicherheit78_gegen_57` (`anwendung78` mit `nichtGeregelt` außerhalb der sonstigen Bereiche); `anwendung78` ohne Verneinung brach die damaligen Sätze über § 41 und § 528 ZPO, heute `sinngemaess78_umfang`.

Übergangsrecht ergänzt (22. Dezember 2026), nur `pauschal74b`: 4 Mutanten, 2 gültig, 2 getötet, 0 überlebt, 2 ungültig. Zwei Handmutanten am Stichtag: getötet.

## Nicht modelliert

* @nicht-modelliert p77/t1/satz2: Verordnungsermächtigung für die Art der Anlage und das Verfahren; sie enthält keine Rechtsfolge für den Einzelfall.

Nicht abgebildet sind die Höhe der Kosten nach RATG und GGG (RGZ0000101), die Kosten des Verfahrens nach § 353 im Einzelnen (RS0000808, RS0001079), die vertragliche Kostenregelung (RS0002209), die Rechtsmittel im Kostenpunkt (RS0015103), die Verteilung der Anlagezinsen (RS0013501), die einstweilige Hemmung (RS0002375), die Unterbrechung (RS0002386), die Einseitigkeit des Rekurses (RS0116198) die §§ 54c ff außer der Rechtzeitigkeit des Einspruchs (§ 74a Satz 3) und von § 54 Abs 2 ZPO alles außer der Frist (§ 74 Abs 2 Satz 3; wer über die Ergänzung entscheidet, rechnet `ZPO.Kostenentscheidung48`, hier nicht verbunden).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 74, 74a, 74b, 75, 76, 77, 78 EO, OGH RS0001356, RS0002321, LG für ZRS Graz RGZ0000007 | `pauschal74b_stichtag`, `aberkennung75_mit_54e`, `erloschen74_feiertag`, `erloschen74_ohne_222`, `belegpflicht74a_sichten`, `pauschale74b_grenzen`, `aberkennung75_sichten`, `aberkennung75_titel_und_63a`, `sinngemaess78_umfang`

namespace AustrianLawLean.EO.Kosten74

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Kostenersatz41 (Posten postenErsatz)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Einstellung39 (Grund39)
open AustrianLawLean.EO.Exekutionspaket19 (Exekutionsart19)
open AustrianLawLean.EO.Bewilligungsverfahren54b (Grund54c)

/-! ## Ersatz der Exekutionskosten (§ 74 Abs 1) -/

/-- **§ 74 Abs 1 Satz 1:** Hat der Verpflichtete dem betreibenden Gläubiger den Kostenposten `p` zu erstatten? ‚Sofern nicht für einzelne Fälle etwas anderes angeordnet ist‘: Eine Sonderregel (`sonderregel`, etwa `aberkennung75` oder `EO.Einstellung39.kosten39`) geht vor, wenn sie etwas sagt; ist sie offen, bleibt ein Ersatz offen. Sonst ‚auf dessen Verlangen‘ (`verlangt`) die ihm verursachten, zur Rechtsverwirklichung notwendigen Kosten (Wertungen des Postens, Kleene-‚und‘ wie `ZPO.Kostenersatz41.postenErsatz`): `besteht`; ohne Verlangen sagt Satz 1 nichts.
    * @key p74/abs1/satz1 -/
def ersatz74 (sonderregel : Ausgang) (verlangt : Bool) (p : Posten) : Ausgang :=
  let grund : Ausgang := if verlangt then postenErsatz p else .nichtGeregelt
  match sonderregel with
  | .nichtGeregelt => grund
  | .offen => if grund = .nichtGeregelt then .nichtGeregelt else .offen
  | r => r

/-- **§ 74 Abs 1 Satz 2, § 78 Abs 2 (Hilfe):** Eine ZPO-Bestimmung ist ‚nicht anzuwenden‘: Was sie bejaht oder offen lässt (`zpo`), tritt nicht ein (`ausgeschlossen`); was sie ausschließt oder nicht regelt, bleibt ‚nicht geregelt‘.
    * @key p74/abs1/satz2
    * @key p78/abs2/satz1 -/
def nichtAnzuwenden74 (zpo : Ausgang) : Ausgang :=
  match zpo with
  | .besteht => .ausgeschlossen
  | .offen => .ausgeschlossen
  | _ => .nichtGeregelt

/-- **§ 74 Abs 1 Satz 2:** Schuldet der Verpflichtete Zinsen nach § 54a ZPO auf die Exekutionskosten (Vollstreckbarkeit ab `vollstreckbarAb`, Zahlung `zahlung`)? § 54a ZPO ist nicht anzuwenden (`nichtAnzuwenden74` über `ZPO.Kostenzinsen54a.verzugszinsenGeschuldet`).
    * @key p74/abs1/satz2 -/
def zinsen74 (vollstreckbarAb : KalenderTag) (zahlung : Option KalenderTag) : Ausgang :=
  nichtAnzuwenden74 (ZPO.Kostenzinsen54a.verzugszinsenGeschuldet vollstreckbarAb.val.toTag (zahlung.map (fun z => z.val.toTag)))

/-! ## Erlöschen (§ 74 Abs 2) -/

/-- Wann die Kosten entstanden sind (§ 74 Abs 2). -/
inductive Entstehung74 where
  /-- Bis zur Beendigung oder Einstellung (Satz 1 und 2). -/
  | bisBeendigung
  /-- Erst danach (Satz 3); Beginn der Frist nach § 54 Abs 2 ZPO am Tag `beginn` (`ZPO.Kostenentscheidung48.fristbeginn54`). -/
  | danach (beginn : KalenderTag)
  deriving DecidableEq

/-- **§ 74 Abs 2:** Ist der Anspruch auf Ersatz am Tag `tag` erloschen? Rechtskräftig zuerkannte Kosten (`zuerkannt`): Abs 2 sagt nichts. Sonst maßgebend ist der Tag des Antrags auf Bestimmung (`antrag`, wenn bis `tag` gestellt), sonst `tag`. Bis zur Beendigung entstandene Kosten: Die vier Wochen (28 Tage) laufen ab der Beendigung oder Einstellung (Tag `beendigung`, zählt nicht mit, § 125 Abs 1 ZPO über § 78); ob ein Ende an einem freien Tag nach § 126 Abs 2 ZPO verschoben wird, sagt § 74 nicht, das Ende liegt im offenen Rahmen der gemeinsamen Tagesfrist `EO.Saeumnis55a.fristEnde56` (`Bewilligung7.rahmen7` zwischen keiner Verschiebung und § 126 Abs 2 ZPO); keine Hemmung nach § 222 ZPO (§ 78 Abs 2 Z 3). Nach dem spätesten Ende erloschen (`besteht`), bis zum frühesten nicht, dazwischen `offen`. Erst danach entstandene: ‚so gilt § 54 Abs. 2 ZPO‘ (`ZPO.Kostenentscheidung48.ergaenzungRechtzeitig`): nach dem Ende dieser Frist erloschen. Vor der Beendigung: ‚nicht geregelt‘. Fristbeginn nach § 54 Abs 2 vor der Beendigung: `none`.
    * @key p74/abs2/satz1
    * @key p74/abs2/satz2
    * @key p74/abs2/satz3 -/
def erloschen74 (k : Fristkalender) (zuerkannt : Bool) (beendigung : KalenderTag) (e : Entstehung74) (antrag : Option KalenderTag)
    (tag : KalenderTag) : Option Ausgang :=
  let stichtag : Tag := match antrag with
    | some a => if a.val.toTag ≤ tag.val.toTag then a.val.toTag else tag.val.toTag
    | none => tag.val.toTag
  match e with
  | .bisBeendigung =>
    if zuerkannt || tag.val.toTag < beendigung.val.toTag then some .nichtGeregelt
    else some (folgeWenn (Wertung.nicht ((EO.Saeumnis55a.fristEnde56 k beendigung 28).rechtzeitig stichtag)))
  | .danach beginn =>
    if beginn.val.toTag < beendigung.val.toTag then none
    else if zuerkannt || tag.val.toTag < beendigung.val.toTag then some .nichtGeregelt
    else some (folgeWenn (Wertung.ofBool (!ZPO.Kostenentscheidung48.ergaenzungRechtzeitig k beginn.val.toTag stichtag)))

/-! ## Bestimmung und Vollstreckbarkeit (§ 74 Abs 3 und 4) -/

/-- **§ 74 Abs 3:** Dürfen die Kosten bestimmt werden? Bei der Exekution auf bewegliche körperliche Sachen (`Exekutionspaket19.Exekutionsart19.fahrnis`) sind die nach Bewilligung entstandenen Kosten (`nachBewilligung`) ‚erst nach Bericht des Vollstreckungsorgans‘ (`bericht`) zu bestimmen: ohne Bericht `ausgeschlossen`; sonst sagt Abs 3 nichts.
    * @key p74/abs3 -/
def bestimmung74 (a : Exekutionsart19) (nachBewilligung bericht : Bool) : Ausgang :=
  if a = .fahrnis && nachBewilligung && !bericht then .ausgeschlossen else .nichtGeregelt

/-- **§ 74 Abs 4:** Ist der Beschluss, mit dem die Exekutionskosten bestimmt werden (erlassen am Tag `erlassung`), am Tag `tag` vollstreckbar? Ab der Erlassung `besteht`; vorher sagt Abs 4 nichts.
    * @key p74/abs4 -/
def vollstreckbar74 (erlassung tag : KalenderTag) : Ausgang :=
  if erlassung.val.toTag ≤ tag.val.toTag then .besteht else .nichtGeregelt

/-! ## Barauslagen im elektronischen Rechtsverkehr (§ 74a) -/

/-- **§ 74a Satz 1 (je Sicht):** Hat der betreibende Gläubiger die Barauslagen (Summe `barauslagen` in Cent) zu belegen? Hat er den Antrag im elektronischen Rechtsverkehr eingebracht (`erv`) und übersteigen sie die Grenze nicht, ‚nur auf Aufforderung des Gerichts‘ (`aufgefordert`): ohne Aufforderung `ausgeschlossen`, mit `besteht`. Die Grenze ist nach dem **Wortlaut** 30 Euro, nach der **Rechtsprechung** 30 Euro je verpflichteter Partei (`verpflichtete`; LG für ZRS Graz RGZ0000007). Sonst sagt § 74a nichts. Keine verpflichtete Partei: `none`.
    * @key p74a/t1/satz1 -/
def belegpflicht74a (s : Sicht5b) (erv : Bool) (barauslagen verpflichtete : Nat) (aufgefordert : Bool) : Option Ausgang :=
  if verpflichtete = 0 then none
  else
    let grenze := match s with
      | .wortlaut => 3000
      | .rechtsprechung => 3000 * verpflichtete
    if erv && decide (barauslagen ≤ grenze) then some (if aufgefordert then .besteht else .ausgeschlossen)
    else some .nichtGeregelt

/-- **§ 74a Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p74a/t1/satz1 -/
def belegpflichtBeide74a (erv : Bool) (barauslagen verpflichtete : Nat) (aufgefordert : Bool) : Option Ausgang :=
  match belegpflicht74a .wortlaut erv barauslagen verpflichtete aufgefordert,
      belegpflicht74a .rechtsprechung erv barauslagen verpflichtete aufgefordert with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 74a Satz 2:** Ist die Aufforderung zu erlassen? Auf Verlangen des Verpflichteten (`verlangt`) `besteht`; sonst bei Bedenken gegen die Richtigkeit der verzeichneten Barauslagen (Wertung).
    * @key p74a/t1/satz2 -/
def aufforderung74a (bedenken : Wertung) (verlangt : Bool) : Ausgang :=
  if verlangt then .besteht else folgeWenn bedenken

/-- Worauf der Verpflichtete den Einspruch gegen die Barauslagen stützt (§ 74a Satz 3). -/
inductive Grund74a where
  /-- Die Barauslagen sind dem Gläubiger nicht entstanden. -/
  | nichtEntstanden
  /-- Sie sind ihm nicht in der geltend gemachten Höhe entstanden. -/
  | nichtInHoehe
  /-- Ein Einspruchsgrund nach § 54c Abs 1 Satz 2 (`Bewilligungsverfahren54b.Grund54c`). -/
  | nach54c (g : Grund54c)
  /-- Ein sonstiger Grund. -/
  | sonstiger
  deriving DecidableEq

/-- **§ 74a Satz 3:** Steht dem Verpflichteten der Einspruch gegen die Barauslagen mit dem Grund `g` zu? §§ 54c ff sinngemäß: binnen der Einspruchsfrist ab Zustellung (`EO.Bewilligungsverfahren54b.rechtzeitig54c`, Tage `zustellung` und `einbringung`), ‚nur‘ mit dem Grund, dass sie nicht oder nicht in der Höhe entstanden sind: `besteht` (rechtzeitig), `offen` wie dort; verspätet sagt Satz 3 nichts (Zurückweisung nach § 54c). Jeder andere Grund: `ausgeschlossen`.
    * @key p74a/t1/satz3 -/
def einspruch74a (k : Fristkalender) (zustellung einbringung : KalenderTag) (g : Grund74a) : Ausgang :=
  match g with
  | .nichtEntstanden => folgeWenn (EO.Bewilligungsverfahren54b.rechtzeitig54c k zustellung einbringung)
  | .nichtInHoehe => folgeWenn (EO.Bewilligungsverfahren54b.rechtzeitig54c k zustellung einbringung)
  | _ => .ausgeschlossen

/-! ## Pauschalbeträge (§ 74b) -/

/-- **§ 74b Abs 2 Satz 1:** Der Pauschalbetrag in Cent bei einem Gesamtbetrag `gesamt` (Cent): Z 1 bis 5 000 Euro 100 Euro; Z 2 darüber zuzüglich 20 Euro ‚pro angefangene 1 000 Euro‘ (Zahl der angefangenen 1 000 Euro über 5 000 Euro, aufgerundet; die Differenz ist hier positiv), höchstens 500 Euro. Gesamtbetrag null: `none`.
    * @key p74b/abs2/satz1 -/
def pauschale74b (gesamt : Nat) : Option Nat :=
  if gesamt = 0 then none
  else if gesamt ≤ 500000 then some 10000
  else some (min 50000 (10000 + 2000 * ((gesamt - 500000 + 99999) / 100000)))

/-- **§ 74b Abs 2 Satz 2:** Der Gesamtbetrag der vollstreckbaren Forderung: der Rückstand (`rueckstand`) und, sofern künftig fällig werdende Forderungen in Exekution gezogen werden, deren einfacher Jahresbetrag (`jahresbetrag`, `none`: keine).
    * @key p74b/abs2/satz2 -/
def gesamt74b (rueckstand : Nat) (jahresbetrag : Option Nat) : Nat :=
  rueckstand + jahresbetrag.getD 0

/-- Wie ‚so gebührt der Pauschalbetrag (Abs. 2) jedem von ihnen‘ zu lesen ist (Lesart, keine Voreinstellung). -/
inductive Lesart74b where
  /-- Jedem Minderjährigen der Pauschalbetrag aus seinem eigenen Gesamtbetrag. -/
  | jeKind
  /-- Jedem Minderjährigen der Pauschalbetrag aus dem Gesamtbetrag des Verfahrens. -/
  | gemeinsam
  deriving DecidableEq, Repr

/-- **§ 74b Abs 3 (eine Lesart):** Die Summe der Pauschalbeträge, wenn an demselben Verfahren mehrere Minderjährige mit den Gesamtbeträgen `gesamtbetraege` beteiligt sind (`pauschale74b`). Kein Minderjähriger oder einer mit Gesamtbetrag null: `none`.
    * @key p74b/abs3 -/
def pauschaleMehrere74b (l : Lesart74b) (gesamtbetraege : List Nat) : Option Nat :=
  if gesamtbetraege = [] || gesamtbetraege.any (· = 0) then none
  else match l with
    | .jeKind => (gesamtbetraege.mapM pauschale74b).map List.sum
    | .gemeinsam => (pauschale74b gesamtbetraege.sum).map (· * gesamtbetraege.length)

/-- Der Fall des § 74b. -/
inductive Fall74b where
  /-- Abs 1: Ein Kinder- und Jugendhilfeträger vertritt einen Minderjährigen als betreibenden Gläubiger in einer Unterhaltsexekution. -/
  | minderjaehriger
  /-- Abs 4: Exekution einer Vereinbarung nach § 42 B-KJHG, einer Entscheidung nach § 43 B-KJHG oder eines übergegangenen Anspruchs, mit damit zusammenhängenden Rechtsstreitigkeiten. -/
  | traeger
  /-- Ein anderer Fall. -/
  | sonst
  deriving DecidableEq, Repr

/-- **§ 74b Abs 1 und 4:** Sind die Barauslagen (Abs 1) oder die Kosten des Trägers (Abs 4) mit dem Pauschalbetrag zu bestimmen? Nur soweit ein Ersatzanspruch besteht (`anspruch`, etwa `ersatz74`; Abs 4: ‚sofern ihm ein Kostenersatzanspruch zusteht‘; offen bleibt offen). Abs 1: ‚mangels Nachweises höherer Kosten‘: ohne Nachweis `besteht`, mit Nachweis (`hoehereNachgewiesen`) nicht (`ausgeschlossen`, die nachgewiesenen gelten, `betrag74b`). Abs 4 nennt den Nachweis nicht: ohne Nachweis `besteht`, mit `offen`. Andere Fälle: ‚nicht geregelt‘. § 74b gilt nur, wenn der Exekutionsantrag nach dem 30. September 2026 ‚gestellt‘ ist (§ 506 Z 1, `Uebergang502.nach506`): vorher ‚nicht geregelt‘; an diesem Tag oder früher abgesendet (`abgesendet`) und erst danach eingelangt (`eingelangt`) `offen`; Einlangen vor der Absendung unmöglich (`none`).
    * @key p74b/abs1
    * @key p74b/abs4 -/
def pauschal74b (abgesendet eingelangt : KalenderTag) (f : Fall74b) (anspruch : Ausgang) (hoehereNachgewiesen : Bool) : Option Ausgang :=
  let grund : Ausgang := match f, hoehereNachgewiesen with
    | .minderjaehriger, false => .besteht
    | .minderjaehriger, true => .ausgeschlossen
    | .traeger, false => .besteht
    | .traeger, true => .offen
    | .sonst, _ => .nichtGeregelt
  Uebergang502.nach506 abgesendet eingelangt (match anspruch with
    | .besteht => grund
    | .offen => if grund = .nichtGeregelt then .nichtGeregelt else .offen
    | _ => .nichtGeregelt)

/-- **§ 74b Abs 1:** Der zu bestimmende Betrag in Cent ‚mangels Nachweises höherer Kosten‘: der Pauschalbetrag (`pauschale`), sind höhere Kosten nachgewiesen (`nachgewiesen`), diese.
    * @key p74b/abs1 -/
def betrag74b (pauschale : Nat) (nachgewiesen : Option Nat) : Nat :=
  match nachgewiesen with
  | some n => if pauschale < n then n else pauschale
  | none => pauschale

/-! ## Aberkennung (§ 75) -/

/-- Der Grund, aus dem eingestellt wird oder eingestellt werden musste (§ 75). -/
inductive Grund75 where
  /-- Einwendungen gegen den Anspruch (§ 35). -/
  | oppositionsklage35
  /-- Klage nach § 36 (Impugnationsklage: Einwendungen gegen die Exekutionsbewilligung). -/
  | impugnationsklage36
  /-- Ein Grund des § 39 Abs 1 (Ziffer `g`), außer der Wiedereinsetzung im Titelverfahren. -/
  | nach39 (g : Grund39)
  /-- Einstellung nach § 54e. -/
  | einspruch54e
  /-- Einstellung, weil dem Verpflichteten im Titelverfahren die Wiedereinsetzung in den vorigen Stand bewilligt wurde (Satz 2). -/
  | wiedereinsetzung
  /-- Ein sonstiger Grund. -/
  | sonstiger
  deriving DecidableEq

/-- **§ 75 Satz 1 (Hilfe):** Ist der Grund in §§ 35, 36, 39 Abs 1 Z 1, 9 und 10 oder § 54e angeführt?
    * @key p75/t1/satz1 -/
def genannt75 : Grund75 → Bool
  | .oppositionsklage35 => true
  | .impugnationsklage36 => true
  | .nach39 g => g = .z1 || g = .z9 || g = .z10
  | .einspruch54e => true
  | _ => false

/-- **§ 75 (je Sicht):** Hat der betreibende Gläubiger auf Ersatz des Kostenpostens keinen Anspruch (`ausgeschlossen`)? Nur wenn eingestellt wird oder werden musste (`einstellung`, der Ausgang der Einstellungsnorm, etwa `EO.Einwendungen35.einstellungNachKlage35`, `EO.Bewilligungsverfahren54b.einstellung54e`: `besteht`; offen bleibt offen). Satz 1: aus einem angeführten Grund (`genannt75`) `ausgeschlossen`; aus einem anderen, dem Gläubiger bei Antrag oder Vollzugsbeginn schon bekannten Grund (`bekannt`, Wertung) ebenso. Satz 2: bei der Einstellung wegen Wiedereinsetzung gilt das nicht (‚nicht geregelt‘). Nach der **Rechtsprechung** bleiben bei § 35 die vor dem Wirksamwerden der aufhebenden Tatsache entstandenen Kosten aufrecht (`vorTatsache`; OGH RS0001356), und bei der Wiedereinsetzung sind die trotz Kenntnis verursachten Kosten abzuerkennen (`trotzKenntnis`; RRI0000042).
    * @key p75/t1/satz1
    * @key p75/t1/satz2 -/
def aberkennung75 (s : Sicht5b) (einstellung : Ausgang) (g : Grund75) (bekannt vorTatsache trotzKenntnis : Wertung) : Ausgang :=
  let kern : Ausgang := match g, s with
    | .wiedereinsetzung, .wortlaut => .nichtGeregelt
    | .wiedereinsetzung, .rechtsprechung => ausschlussWenn trotzKenntnis
    | .oppositionsklage35, .rechtsprechung => ausschlussWenn (Wertung.nicht vorTatsache)
    | _, _ => if genannt75 g then .ausgeschlossen else ausschlussWenn bekannt
  match einstellung with
  | .besteht => kern
  | .offen => if kern = .nichtGeregelt then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-- **§ 75 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p75/t1/satz1
    * @key p75/t1/satz2 -/
def aberkennungBeide75 (einstellung : Ausgang) (g : Grund75) (bekannt vorTatsache trotzKenntnis : Wertung) : Ausgang :=
  beide5b (aberkennung75 .wortlaut einstellung g bekannt vorTatsache trotzKenntnis)
    (aberkennung75 .rechtsprechung einstellung g bekannt vorTatsache trotzKenntnis)

/-- **§ 75 Satz 1 (je Sicht), über den Wortlaut hinaus:** Hat der Verpflichtete Ersatz der von ihm getragenen Kosten, wenn der Grund `g` erst nach Beendigung der Exekution oder nach einer Einstellung aus einem anderen Grund bekannt wird? Der **Wortlaut** sagt nichts. Nach der **Rechtsprechung** zweiter Instanz (LG Wiener Neustadt RWN0000018, LG Leoben RLE0000014) `besteht`, wenn die Kosten bei rechtzeitiger Einstellung aus diesem Grund nach dem Wortlaut des § 75 abzuerkennen gewesen wären (`aberkennung75`); offen bleibt offen.
    * @key p75/t1/satz1 -/
def rueckersatz75 (s : Sicht5b) (g : Grund75) (bekannt : Wertung) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung =>
    match aberkennung75 .wortlaut .besteht g bekannt .nein .nein with
    | .ausgeschlossen => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-! ## Einhebungskosten und Anlage (§§ 76, 77) -/

/-- **§ 76:** Sind die Auslagen der Einhebung bei der Bestimmung der Exekutionskosten zu berücksichtigen? Bei der voraussichtlich letzten Bestimmung (Wertung) von Amts wegen `besteht`; eine nachträgliche Bestimmung (`nachtraeglich`) ‚findet nicht statt‘: `ausgeschlossen`.
    * @key p76/t1/satz1
    * @key p76/t1/satz2 -/
def einhebung76 (voraussichtlichLetzte : Wertung) (nachtraeglich : Bool) : Ausgang :=
  if nachtraeglich then .ausgeschlossen else folgeWenn voraussichtlichLetzte

/-- **§ 77 Satz 1:** Hat das Gericht wegen fruchtbringender Anlage das Geeignete zu veranlassen? Für im Lauf eines Exekutionsverfahrens zu Gericht erlegte Bargeldbeträge (`erlegt`), wenn sich die Anlage empfiehlt (Wertung): `besteht`, von Amts wegen oder auf Antrag; sonst sagt § 77 nichts.
    * @key p77/t1/satz1 -/
def anlage77 (erlegt : Bool) (empfiehltSich : Wertung) : Ausgang :=
  if erlegt then folgeWenn empfiehltSich else .nichtGeregelt

/-! ## Sinngemäße Anwendung von JN und ZPO (§ 78) -/

/-- Die Bestimmungen von JN und ZPO nach ihrem Gegenstand (§ 78). -/
inductive Bereich78 where
  /-- Das Erfordernis einer Sicherheitsleistung (Abs 2 Z 1). -/
  | sicherheitsleistung
  /-- Das Ruhen des Verfahrens (Abs 2 Z 2). -/
  | ruhen
  /-- Die Hemmung von Fristen nach § 222 ZPO (Abs 2 Z 3). -/
  | hemmung222
  /-- Die Erstreckung von Tagsatzungen nach § 222 ZPO (Abs 2 Z 3). -/
  | erstreckung222
  /-- Jede andere Bestimmung (Abs 1). -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 78:** Sind die Bestimmungen dieses Bereichs auf das Exekutionsverfahren sinngemäß anzuwenden? Abs 2: ‚Nicht anzuwenden‘ (`ausgeschlossen`). Abs 1: ‚Soweit in diesem Bundesgesetz nichts anderes angeordnet ist‘ (Wertung `eoOrdnetAnderesAn`): ordnet die EO nichts anderes an, `besteht`; ordnet sie anderes an, gilt ihre Regel (‚nicht geregelt‘); offen bleibt offen.
    * @key p78/abs1
    * @key p78/abs2/satz1
    * @key p78/abs2/z1
    * @key p78/abs2/z2
    * @key p78/abs2/z3 -/
def anwendung78 (b : Bereich78) (eoOrdnetAnderesAn : Wertung) : Ausgang :=
  match b with
  | .sonstige => folgeWenn (Wertung.nicht eoOrdnetAnderesAn)
  | _ => .ausgeschlossen

/-- **§ 78 mit einer Bestimmung der ZPO:** Was folgt im Exekutionsverfahren aus der ZPO-Bestimmung des Bereichs `b`, die außerhalb den Ausgang `zpo` hätte? Ist sie anzuwenden (`anwendung78`), dieser Ausgang; ist sie nicht anzuwenden, `nichtAnzuwenden74`; ist offen, ob die EO anderes anordnet, `offen` (außer die ZPO regelt nichts); ordnet die EO anderes an, sagt § 78 nichts.
    * @key p78/abs1
    * @key p78/abs2/satz1 -/
def sinngemaess78 (b : Bereich78) (eoOrdnetAnderesAn : Wertung) (zpo : Ausgang) : Ausgang :=
  match anwendung78 b eoOrdnetAnderesAn with
  | .besteht => zpo
  | .ausgeschlossen => nichtAnzuwenden74 zpo
  | .offen => if zpo = .nichtGeregelt then .nichtGeregelt else .offen
  | .nichtGeregelt => .nichtGeregelt

/-- Wie ‚nach Streitanhängigkeit‘ (§ 521a Abs 1 Satz 1 ZPO) bei sinngemäßer Anwendung über § 78 Abs 1 auf das Exekutionsverfahren zu lesen ist (Lesart, keine Voreinstellung). -/
inductive LesartStreitanhaengigkeit78 where
  /-- Das Exekutionsverfahren ist mit dem Antrag anhängig und steht einem Prozess nach Streitanhängigkeit gleich. -/
  | wieNachStreitanhaengigkeit
  /-- Das Exekutionsverfahren kennt keine Streitanhängigkeit; die Voraussetzung des § 521a ZPO ist nicht erfüllt. -/
  | ohneStreitanhaengigkeit
  deriving DecidableEq, Repr

/-- **§ 78 Abs 1 mit § 65 Abs 3 EO und § 521a Abs 1 Satz 1 ZPO (je Sicht und Lesart):** Ist die Rekursschrift dem Gegner zuzustellen (zweiseitiges Rekursverfahren)? Wo § 65 Abs 3 § 521a ZPO ausschließt (`EO.Rekurs65.zweiseitig65`: `ausgeschlossen`), ordnet die EO etwas anderes an: `ausgeschlossen`. Sonst gilt § 521a Abs 1 Satz 1 ZPO sinngemäß (`sinngemaess78` mit `ZPO.Rekursverfahren521.zustellungDerRekursschrift521a`), mit `zurueckgewiesen` (der Rekurs wurde zurückgewiesen) und `blossVerfahrensleitend` (Wertung) wie dort. Ob das Exekutionsverfahren dabei wie ein Prozess nach Streitanhängigkeit zu behandeln ist, sagt weder § 78 noch § 65: Lesart `l` (`LesartStreitanhaengigkeit78`). Ist offen, ob § 65 Abs 3 ausschließt, `offen`.
    * @key p78/abs1 -/
def rekursschrift78 (l : LesartStreitanhaengigkeit78) (s : Sicht5b) (e : EO.Rekurs65.Entscheidung65) (waffengleichheitGeboten : Wertung)
    (zurueckgewiesen : Bool) (blossVerfahrensleitend : Wertung) : Ausgang :=
  let zpo := ZPO.Rekursverfahren521.zustellungDerRekursschrift521a (l == .wieNachStreitanhaengigkeit) zurueckgewiesen
    blossVerfahrensleitend
  match EO.Rekurs65.zweiseitig65 s e waffengleichheitGeboten with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => sinngemaess78 .sonstige .offen zpo
  | _ => sinngemaess78 .sonstige .nein zpo

/-- **§ 78 Abs 1 mit § 65 Abs 3 EO und § 521a Abs 1 Satz 1 ZPO (je Sicht, beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen` (`Zustaendigkeit5b.beide5b`).
    * @key p78/abs1 -/
def rekursschriftLesarten78 (s : Sicht5b) (e : EO.Rekurs65.Entscheidung65) (waffengleichheitGeboten : Wertung) (zurueckgewiesen : Bool)
    (blossVerfahrensleitend : Wertung) : Ausgang :=
  beide5b (rekursschrift78 .wieNachStreitanhaengigkeit s e waffengleichheitGeboten zurueckgewiesen blossVerfahrensleitend)
    (rekursschrift78 .ohneStreitanhaengigkeit s e waffengleichheitGeboten zurueckgewiesen blossVerfahrensleitend)

/-! ## Sätze: § 74 Abs 1 -/

/-- Ein Kostenposten (Muster): 120 Euro, verursacht und notwendig nach den Wertungen `v` und `n`.
    * Keine Stelle des Gesetzes; Muster. -/
def musterPosten74 (v n : Wertung) : Posten := { betrag := 12000, verursacht := v, notwendig := n }

theorem ersatz74_beispiele :
    ersatz74 .nichtGeregelt true (musterPosten74 .ja .ja) = .besteht ∧
    ersatz74 .nichtGeregelt false (musterPosten74 .ja .ja) = .nichtGeregelt ∧
    ersatz74 .nichtGeregelt true (musterPosten74 .ja .nein) = .nichtGeregelt ∧
    ersatz74 .nichtGeregelt true (musterPosten74 .offen .ja) = .offen ∧
    ersatz74 .ausgeschlossen true (musterPosten74 .ja .ja) = .ausgeschlossen ∧
    ersatz74 .offen true (musterPosten74 .ja .ja) = .offen ∧
    ersatz74 .offen false (musterPosten74 .ja .ja) = .nichtGeregelt ∧
    ersatz74 (EO.Einstellung39.kosten39 true true) true (musterPosten74 .ja .ja) = .ausgeschlossen := by
  decide

/-- Für alle Tage: Zinsen nach § 54a ZPO schuldet der Verpflichtete auf Exekutionskosten nie; ohne Zahlung, wo § 54a ZPO sie immer gäbe, sind sie ausgeschlossen. -/
theorem zinsen74_gegen_54a (v : KalenderTag) (z : Option KalenderTag) :
    zinsen74 v z ≠ .besteht ∧ zinsen74 v none = .ausgeschlossen := by
  constructor
  · unfold zinsen74 nichtAnzuwenden74
    split <;> simp
  · rfl

/-- Zahlung vor, am und nach dem Tag der Vollstreckbarkeit: Wo § 54a ZPO nichts regelt, regelt Satz 2 auch nichts. -/
theorem zinsen74_beispiele :
    zinsen74 (kt 2026 3 10) (some (kt 2026 3 9)) = .nichtGeregelt ∧ zinsen74 (kt 2026 3 10) (some (kt 2026 3 10)) = .ausgeschlossen ∧
    zinsen74 (kt 2026 3 10) (some (kt 2026 3 11)) = .ausgeschlossen := by
  decide

/-! ## Sätze: § 74 Abs 2 -/

/-- Beendigung am 27. 11. 2026: rechnerisches Ende am Feiertag 25. 12.; am 25. 12. nicht erloschen, vom 26. bis 28. 12. `offen`, ab 29. 12. erloschen, mit Antrag am 28. 12. `offen`, mit Antrag am 24. 12. nicht. Erst danach entstandene Kosten, Fristbeginn nach § 54 Abs 2 ZPO am 27. 11. (Beendigung am 20. 11.): am 28. 12. nicht, ab 29. 12. erloschen; Fristbeginn am Tag der Beendigung (20. 11.): am 18. 12. nicht, ab 19. 12. erloschen. Rechtskräftig zuerkannt: nicht geregelt; Fristbeginn vor der Beendigung: `none`. -/
theorem erloschen74_feiertag :
    erloschen74 argKalender false (kt 2026 11 27) .bisBeendigung none (kt 2026 12 25) = some .nichtGeregelt ∧
    erloschen74 argKalender false (kt 2026 11 27) .bisBeendigung none (kt 2026 12 26) = some .offen ∧
    erloschen74 argKalender false (kt 2026 11 27) .bisBeendigung none (kt 2026 12 28) = some .offen ∧
    erloschen74 argKalender false (kt 2026 11 27) .bisBeendigung none (kt 2026 12 29) = some .besteht ∧
    erloschen74 argKalender false (kt 2026 11 27) .bisBeendigung (some (kt 2026 12 28)) (kt 2027 1 15) = some .offen ∧
    erloschen74 argKalender false (kt 2026 11 27) .bisBeendigung (some (kt 2026 12 24)) (kt 2027 1 15) = some .nichtGeregelt ∧
    erloschen74 argKalender false (kt 2026 11 27) .bisBeendigung (some (kt 2027 1 20)) (kt 2027 1 15) = some .besteht ∧
    erloschen74 argKalender true (kt 2026 11 27) .bisBeendigung none (kt 2027 1 15) = some .nichtGeregelt ∧
    erloschen74 argKalender false (kt 2026 11 27) .bisBeendigung none (kt 2026 11 26) = some .nichtGeregelt ∧
    erloschen74 argKalender false (kt 2026 11 20) (.danach (kt 2026 11 27)) none (kt 2026 12 28) = some .nichtGeregelt ∧
    erloschen74 argKalender false (kt 2026 11 20) (.danach (kt 2026 11 27)) none (kt 2026 12 29) = some .besteht ∧
    erloschen74 argKalender false (kt 2026 11 20) (.danach (kt 2026 11 27)) none (kt 2026 11 19) = some .nichtGeregelt ∧
    erloschen74 argKalender true (kt 2026 11 20) (.danach (kt 2026 11 27)) none (kt 2026 12 29) = some .nichtGeregelt ∧
    erloschen74 argKalender false (kt 2026 11 20) (.danach (kt 2026 11 20)) none (kt 2026 12 18) = some .nichtGeregelt ∧
    erloschen74 argKalender false (kt 2026 11 20) (.danach (kt 2026 11 20)) none (kt 2026 12 19) = some .besteht ∧
    erloschen74 argKalender false (kt 2026 11 27) (.danach (kt 2026 11 20)) none (kt 2026 12 29) = none := by
  decide +kernel

/-- Beendigung am 1. 7. 2026: Die vier Wochen enden am 29. 7.; ab 30. 7. ist der Anspruch erloschen. Die Hemmung nach § 222 ZPO verlängerte eine solche Frist bis 1. 9. 2026 (`ZPO.Fristberechnung125.hemmungsende`); § 78 Abs 2 Z 3 schließt sie aus. -/
theorem erloschen74_ohne_222 :
    erloschen74 argKalender false (kt 2026 7 1) .bisBeendigung none (kt 2026 7 30) = some .besteht ∧
    (kt 2026 7 30).val.toTag < ZPO.Fristberechnung125.hemmungsende (tagNr 2026 7 1) (tagNr 2026 7 1 + 28) ∧
    sinngemaess78 .hemmung222 .nein .besteht = .ausgeschlossen := by
  decide +kernel

/-- Für alle Kalender, Beendigungstage, Tage nach dem Ende nach § 126 Abs 2 ZPO, Sichten und Wiedereinsetzungsanträge: Ohne Antrag ist der Anspruch erloschen; die Frist ist als im Gesetz bestimmte nach § 58 Abs 1 unerstreckbar, eine Wiedereinsetzung im Exekutionsverfahren nach § 58 Abs 2 ausgeschlossen. -/
theorem erloschen74_unerstreckbar (k : Fristkalender) (b t : KalenderTag)
    (h : ZPO.Bevollmaechtigte34.tagesfristEnde k b.val.toTag 28 < t.val.toTag)
    (s : Sicht5b) (a : ZPO.VersaeumungWiedereinsetzung.Wiedereinsetzungsantrag) :
    erloschen74 k false b .bisBeendigung none t = some .besteht ∧
    EO.Saeumnis55a.erstreckung58 true false = .ausgeschlossen ∧
    EO.Saeumnis55a.wiedereinsetzung58 s (.allgemein .exekutionsverfahren) a = .ausgeschlossen := by
  refine ⟨?_, rfl, by cases s <;> rfl⟩
  have hle : b.val.toTag + 28 ≤ ZPO.Bevollmaechtigte34.tagesfristEnde k b.val.toTag 28 :=
    Grundlagen.Fristende.verschiebe_nie_frueher .zpo126 k false (b.val.toTag + 28)
  have hlt : b.val.toTag + 28 < t.val.toTag := Nat.lt_of_le_of_lt hle h
  have hb : ¬ t.val.toTag < b.val.toTag := Nat.not_lt.mpr (Nat.le_of_lt (Nat.lt_of_le_of_lt (Nat.le_add_right _ 28) hlt))
  have hf : ¬ t.val.toTag ≤ b.val.toTag + 28 := Nat.not_le.mpr hlt
  have he : EO.Saeumnis55a.fristEnde56 k b 28 = Ende.aus (b.val.toTag + 28) (ZPO.Bevollmaechtigte34.tagesfristEnde k b.val.toTag 28) := by
    have ht : ZPO.Bevollmaechtigte34.tagesfristEnde k b.val.toTag 28 = Regel.zpo126.verschiebe k false (b.val.toTag + 28) := rfl
    have hz := ZPO.Bevollmaechtigte34.tagesfristEnde_ist_zpo126_ende k b.val.toTag 28
    rw [ht] at hz hle ⊢
    have hk : ∀ c, Regel.keine.verschiebe k c (b.val.toTag + 28) = b.val.toTag + 28 := by
      intro c
      unfold Regel.verschiebe
      exact Grundlagen.Fristende.verschiebeP_werktag_bleibt _ _ _ rfl
    have hkeine : Regel.keine.ende k (b.val.toTag + 28) = .am (b.val.toTag + 28) := by
      unfold Regel.ende
      cases k.karfreitagNotifiziert <;> simp [hk, Ende.aus]
    simp only [EO.Saeumnis55a.fristEnde56, Bewilligung7.rahmen7, hkeine, hz, Ende.frueh, Ende.spaet]
    rw [Nat.max_eq_right hle, Nat.min_eq_left hle]
  have hr : (EO.Saeumnis55a.fristEnde56 k b 28).rechtzeitig t.val.toTag = .nein := by
    rw [he]
    unfold Ende.aus
    by_cases hc : b.val.toTag + 28 = ZPO.Bevollmaechtigte34.tagesfristEnde k b.val.toTag 28
    · rw [ite_eq_left_of_eq_true _ _ (eq_true hc)]
      simp [Ende.rechtzeitig, hf, Wertung.ofBool]
    · rw [ite_eq_right_of_eq_false _ _ (eq_false hc)]
      simp [Ende.rechtzeitig, hf, h]
  simp [erloschen74, hb, hr, folgeWenn, Wertung.nicht]

/-! ## Sätze: § 74 Abs 3 und 4 -/

theorem bestimmung74_beispiele :
    bestimmung74 .fahrnis true false = .ausgeschlossen ∧ bestimmung74 .fahrnis true true = .nichtGeregelt ∧
    bestimmung74 .fahrnis false false = .nichtGeregelt ∧ bestimmung74 .unbeweglich true false = .nichtGeregelt := by
  decide

/-- Für alle Lesarten, Tage der Erlassung und der Rechtskraft und alle Tage ab der Erlassung: Ein Beschluss, der am Tag der Erlassung ergeht und am Tag der Rechtskraft rechtskräftig wird, ist als Kostenbestimmung (§ 74 Abs 4) und als Ersatzbeschluss nach § 63a Abs 2 Satz 3 genau dann gleich vollstreckbar, wenn er rechtskräftig ist; zwischen Erlassung und Rechtskraft ist die Kostenbestimmung vollstreckbar, die Exekution aus dem Ersatzbeschluss in keiner Lesart. -/
theorem vollstreckbar74_gegen_63a (l : EO.Bewilligung63.LesartRechtskraft63a) (e r t : KalenderTag)
    (het : e.val.toTag ≤ t.val.toTag) :
    vollstreckbar74 e t = .besteht ∧
    (EO.Bewilligung63.exekution63a l (decide (r.val.toTag ≤ t.val.toTag)) = vollstreckbar74 e t ↔ r.val.toTag ≤ t.val.toTag) := by
  have hv : vollstreckbar74 e t = .besteht := by simp [vollstreckbar74, het]
  refine ⟨hv, ?_⟩
  rw [hv]
  by_cases hr : r.val.toTag ≤ t.val.toTag
  · simp [EO.Bewilligung63.exekution63a, hr]
  · cases l <;> simp [EO.Bewilligung63.exekution63a, hr]

theorem vollstreckbar74_beispiele :
    vollstreckbar74 (kt 2026 12 9) (kt 2026 12 8) = .nichtGeregelt ∧ vollstreckbar74 (kt 2026 12 9) (kt 2026 12 9) = .besteht ∧
    vollstreckbar74 (kt 2026 12 9) (kt 2026 12 10) = .besteht := by
  decide +kernel

/-! ## Sätze: § 74a -/

/-- 30 Euro bei einer verpflichteten Partei: beide Sichten gleich; 30,01 Euro: nicht geregelt. Zwei Verpflichtete, 60 Euro: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung nur auf Aufforderung zu belegen; 60,01 Euro: beide nicht geregelt. Ohne elektronischen Rechtsverkehr: nicht geregelt; keine verpflichtete Partei: `none`. -/
theorem belegpflicht74a_sichten :
    belegpflichtBeide74a true 3000 1 false = some .ausgeschlossen ∧ belegpflichtBeide74a true 3000 1 true = some .besteht ∧
    belegpflichtBeide74a true 3001 1 false = some .nichtGeregelt ∧
    belegpflicht74a .wortlaut true 6000 2 false = some .nichtGeregelt ∧
    belegpflicht74a .rechtsprechung true 6000 2 false = some .ausgeschlossen ∧
    belegpflichtBeide74a true 6000 2 false = some .offen ∧
    belegpflicht74a .rechtsprechung true 6001 2 false = some .nichtGeregelt ∧
    belegpflichtBeide74a false 1000 1 false = some .nichtGeregelt ∧ belegpflichtBeide74a true 1000 0 false = none := by
  decide

/-- Ohne Verlangen des Verpflichteten ist die Aufforderung für jede Wertung wie nach § 54b Abs 2 Z 3 Satz 2 zu erlassen; auf Verlangen immer. -/
theorem aufforderung74a_wie_54b (b : Wertung) :
    aufforderung74a b false = EO.Bewilligungsverfahren54b.aufforderung54b b .nein ∧ aufforderung74a b true = .besteht := by
  cases b <;> decide

/-- Für alle Kalender, Tage und Gründe des § 54c: Mit einem solchen Grund ist der Einspruch gegen Barauslagen ausgeschlossen; gegen die Bewilligung im vereinfachten Verfahren stünde er dem Verpflichteten bei einem feststehenden Grund zu. -/
theorem einspruch74a_gegen_54c (k : Fristkalender) (z e : KalenderTag) (g : Grund54c) :
    einspruch74a k z e (.nach54c g) = .ausgeschlossen ∧
    (EO.Bewilligungsverfahren54b.grund54c g = .ja → EO.Bewilligungsverfahren54b.einspruch54c true true g = .besteht) := by
  refine ⟨rfl, ?_⟩
  intro h
  simp [EO.Bewilligungsverfahren54b.einspruch54c, h]

/-- Zustellung am 24. 11. 2026: Einspruchsfrist bis zum Feiertag 8. 12. oder bis 9. 12.; am 8. 12. steht der Einspruch zu, am 9. 12. `offen`, am 10. 12. sagt Satz 3 nichts; mit einem anderen Grund ausgeschlossen. -/
theorem einspruch74a_feiertag :
    einspruch74a argKalender (kt 2026 11 24) (kt 2026 12 8) .nichtEntstanden = .besteht ∧
    einspruch74a argKalender (kt 2026 11 24) (kt 2026 12 9) .nichtInHoehe = .offen ∧
    einspruch74a argKalender (kt 2026 11 24) (kt 2026 12 10) .nichtEntstanden = .nichtGeregelt ∧
    einspruch74a argKalender (kt 2026 11 24) (kt 2026 12 10) .nichtInHoehe = .nichtGeregelt ∧
    einspruch74a argKalender (kt 2026 11 24) (kt 2026 12 1) .sonstiger = .ausgeschlossen := by
  decide +kernel

/-! ## Sätze: § 74b -/

/-- 5 000 Euro: 100 Euro; 5 000,01 Euro: 120 Euro; 6 000 Euro: 120 Euro; 6 000,01 Euro: 140 Euro; 24 000 Euro: 480 Euro; 24 000,01 Euro: 500 Euro; 25 000,01 Euro: höchstens 500 Euro; null: `none`. -/
theorem pauschale74b_grenzen :
    pauschale74b 500000 = some 10000 ∧ pauschale74b 500001 = some 12000 ∧ pauschale74b 600000 = some 12000 ∧
    pauschale74b 600001 = some 14000 ∧ pauschale74b 2400000 = some 48000 ∧ pauschale74b 2400001 = some 50000 ∧
    pauschale74b 2500001 = some 50000 ∧ pauschale74b 1 = some 10000 ∧ pauschale74b 499999 = some 10000 ∧ pauschale74b 0 = none := by
  decide

/-- Rückstand 40 000 Euro, künftige Leistungen mit Jahresbetrag 12 000 Euro: § 74b rechnet 52 000 Euro (Pauschalbetrag 500 Euro); § 54b Abs 1 Z 2 zählt nur den Rückstand (Grenze 50 000 Euro erfüllt). -/
theorem gesamt74b_gegen_54b :
    gesamt74b 4000000 (some 1200000) = 5200000 ∧ pauschale74b (gesamt74b 4000000 (some 1200000)) = some 50000 ∧
    gesamt74b 4000000 none = 4000000 ∧
    EO.Bewilligungsverfahren54b.z2_54b 4000000 1200000 0 = some .ja := by
  decide

/-- Zwei Minderjährige mit je 3 000 Euro: je Kind 200 Euro, gemeinsam (6 000 Euro, je 120 Euro) 240 Euro; ein Kind: beide Lesarten gleich; kein Kind oder eines mit null: `none`. -/
theorem pauschaleMehrere74b_lesarten :
    pauschaleMehrere74b .jeKind [300000, 300000] = some 20000 ∧ pauschaleMehrere74b .gemeinsam [300000, 300000] = some 24000 ∧
    pauschaleMehrere74b .jeKind [700000] = some 14000 ∧ pauschaleMehrere74b .gemeinsam [700000] = some 14000 ∧
    pauschaleMehrere74b .jeKind [] = none ∧ pauschaleMehrere74b .gemeinsam [300000, 0] = none := by
  decide

theorem pauschal74b_beispiele :
    pauschal74b (kt 2026 10 1) (kt 2026 10 1) .minderjaehriger .besteht false = some .besteht ∧ pauschal74b (kt 2026 10 1) (kt 2026 10 1) .minderjaehriger .besteht true = some .ausgeschlossen ∧
    pauschal74b (kt 2026 10 1) (kt 2026 10 1) .traeger .besteht false = some .besteht ∧ pauschal74b (kt 2026 10 1) (kt 2026 10 1) .traeger .besteht true = some .offen ∧
    pauschal74b (kt 2026 10 1) (kt 2026 10 1) .traeger .nichtGeregelt false = some .nichtGeregelt ∧ pauschal74b (kt 2026 10 1) (kt 2026 10 1) .traeger .offen false = some .offen ∧
    pauschal74b (kt 2026 10 1) (kt 2026 10 1) .minderjaehriger .ausgeschlossen false = some .nichtGeregelt ∧ pauschal74b (kt 2026 10 1) (kt 2026 10 1) .sonst .besteht false = some .nichtGeregelt ∧
    pauschal74b (kt 2026 10 1) (kt 2026 10 1) .sonst .offen false = some .nichtGeregelt := by
  decide

/-- **Grenze des § 506 Z 1:** Exekutionsantrag vom 30. September 2026: § 74b gilt noch nicht (‚nicht geregelt‘), vom 1. Oktober 2026: der Pauschalbetrag. Am 30. September abgesendet, am 1. Oktober eingelangt: `offen`. Einlangen vor der Absendung: `none`. -/
theorem pauschal74b_stichtag :
    pauschal74b (kt 2026 9 30) (kt 2026 9 30) .minderjaehriger .besteht false = some .nichtGeregelt ∧
    pauschal74b (kt 2026 10 1) (kt 2026 10 1) .minderjaehriger .besteht false = some .besteht ∧
    pauschal74b (kt 2026 9 30) (kt 2026 10 1) .minderjaehriger .besteht false = some .offen ∧
    pauschal74b (kt 2026 9 30) (kt 2026 10 1) .sonst .besteht false = some .nichtGeregelt ∧
    pauschal74b (kt 2026 10 1) (kt 2026 9 30) .traeger .besteht false = none := by
  decide

/-- ‚mangels Nachweises höherer Kosten‘ rechnet für alle Nachweise wie § 63a Abs 2 Satz 2 (20 Euro) und Abs 3 Satz 2 (50 Euro); mit 100 Euro: 99 Euro nachgewiesen gibt 100, 101 Euro gibt 101. -/
theorem betrag74b_wie_63a (n : Option Nat) :
    betrag74b 2000 n = EO.Bewilligung63.einspruchskosten63a n ∧ betrag74b 5000 n = EO.Bewilligung63.kostenDritter63a n ∧
    betrag74b 10000 (some 9900) = 10000 ∧ betrag74b 10000 (some 10100) = 10100 := by
  cases n <;> simp [betrag74b, EO.Bewilligung63.einspruchskosten63a, EO.Bewilligung63.kostenDritter63a]

/-! ## Sätze: § 75 -/

theorem aberkennung75_beispiele :
    aberkennung75 .wortlaut .besteht (.nach39 .z9) .nein .nein .nein = .ausgeschlossen ∧
    aberkennung75 .wortlaut .besteht (.nach39 .z1) .nein .nein .nein = .ausgeschlossen ∧
    aberkennung75 .wortlaut .besteht (.nach39 .z6) .nein .nein .nein = .nichtGeregelt ∧
    aberkennung75 .wortlaut .besteht (.nach39 .z6) .ja .nein .nein = .ausgeschlossen ∧
    aberkennung75 .wortlaut .besteht .sonstiger .offen .nein .nein = .offen ∧
    aberkennung75 .wortlaut .besteht .impugnationsklage36 .nein .nein .nein = .ausgeschlossen ∧
    aberkennung75 .wortlaut .nichtGeregelt .einspruch54e .nein .nein .nein = .nichtGeregelt ∧
    aberkennung75 .wortlaut .offen .einspruch54e .nein .nein .nein = .offen ∧
    aberkennung75 .wortlaut .offen .sonstiger .nein .nein .nein = .nichtGeregelt ∧
    aberkennung75 .rechtsprechung .besteht .impugnationsklage36 .nein .ja .nein = .ausgeschlossen := by
  decide

/-- Die Sichten: Bei § 35 bleiben nach der Rechtsprechung die vor der Tatsache entstandenen Kosten aufrecht (RS0001356); bei der Wiedereinsetzung sind nach der Rechtsprechung die trotz Kenntnis verursachten abzuerkennen (RRI0000042). Für alle anderen Gründe stimmen die Sichten überein. -/
theorem aberkennung75_sichten (e : Ausgang) (g : Grund75) (b v t : Wertung) (h1 : g ≠ .oppositionsklage35) (h2 : g ≠ .wiedereinsetzung) :
    aberkennung75 .wortlaut .besteht .oppositionsklage35 .nein .ja .nein = .ausgeschlossen ∧
    aberkennung75 .rechtsprechung .besteht .oppositionsklage35 .nein .ja .nein = .nichtGeregelt ∧
    aberkennung75 .rechtsprechung .besteht .oppositionsklage35 .nein .nein .nein = .ausgeschlossen ∧
    aberkennungBeide75 .besteht .oppositionsklage35 .nein .ja .nein = .offen ∧
    aberkennung75 .wortlaut .besteht .wiedereinsetzung .ja .nein .ja = .nichtGeregelt ∧
    aberkennung75 .rechtsprechung .besteht .wiedereinsetzung .ja .nein .ja = .ausgeschlossen ∧
    aberkennung75 .rechtsprechung .besteht .wiedereinsetzung .ja .nein .nein = .nichtGeregelt ∧
    aberkennung75 .wortlaut e g b v t = aberkennung75 .rechtsprechung e g b v t := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, ?_⟩
  cases g <;> simp_all [aberkennung75]

/-- Für alle Sichten, Wertungen der Z 2 und Kostenposten: Wird nach § 54e wegen Z 1 eingestellt, hat der Gläubiger keinen Anspruch auf Ersatz (§ 75 geht § 74 Abs 1 vor). -/
theorem aberkennung75_mit_54e (s s' : Sicht5b) (a : EO.Bewilligungsverfahren54b.Abweichung54e) (b v t : Wertung) (p : Posten) :
    aberkennung75 s (EO.Bewilligungsverfahren54b.einstellung54e s' .ja a) .einspruch54e b v t = .ausgeschlossen ∧
    ersatz74 (aberkennung75 s (EO.Bewilligungsverfahren54b.einstellung54e s' .ja a) .einspruch54e b v t) true p = .ausgeschlossen := by
  have h : EO.Bewilligungsverfahren54b.einstellung54e s' .ja a = .besteht := by
    simp [EO.Bewilligungsverfahren54b.einstellung54e, Wertung.oder, folgeWenn]
  rw [h]
  cases s <;> simp [aberkennung75, genannt75, ersatz74]

/-- Für alle Sichten: Wird der Klage nach § 35 rechtskräftig ganz stattgegeben, verliert der Gläubiger die Kosten, die nach dem Wirksamwerden der aufhebenden Tatsache entstanden sind; bei Abweisung sagt § 75 nichts. -/
theorem aberkennung75_mit_35 (s : Sicht5b) (b t : Wertung) :
    aberkennung75 s (EO.Einwendungen35.einstellungNachKlage35 true .ganzStattgegeben) .oppositionsklage35 b .nein t = .ausgeschlossen ∧
    aberkennung75 s (EO.Einwendungen35.einstellungNachKlage35 true .abgewiesen) .oppositionsklage35 b .nein t = .nichtGeregelt := by
  cases s <;> cases b <;> cases t <;> decide

/-- Für alle Sichten, Abweichungen und Wertungen, mit gemeinsamer Wertung, ob der Gläubiger über den Titel samt Bestätigung verfügt (fehlt er, ist Z 1 des § 54e erfüllt): Muss der Gläubiger nach § 63a Abs 1 die Vermögensnachteile ersetzen, so wird nach § 54e eingestellt und er verliert nach § 75 auch seine Kosten. Umgekehrt nicht: Ohne Vermögensnachteil sagt § 63a Abs 1 nichts, die Kosten sind trotzdem aberkannt. -/
theorem aberkennung75_titel_und_63a (s s' : Sicht5b) (a : EO.Bewilligungsverfahren54b.Abweichung54e) (verfuegt nachteil b v t : Wertung) :
    (EO.Bewilligung63.ersatz63a true verfuegt nachteil = .besteht →
      aberkennung75 s (EO.Bewilligungsverfahren54b.einstellung54e s' (Wertung.nicht verfuegt) a) .einspruch54e b v t = .ausgeschlossen) ∧
    (verfuegt = .nein → nachteil = .nein →
      EO.Bewilligung63.ersatz63a true verfuegt nachteil = .nichtGeregelt ∧
      aberkennung75 s (EO.Bewilligungsverfahren54b.einstellung54e s' (Wertung.nicht verfuegt) a) .einspruch54e b v t = .ausgeschlossen) := by
  have hja := (aberkennung75_mit_54e s s' a b v t (musterPosten74 .ja .ja)).1
  constructor
  · intro h
    cases verfuegt <;> cases nachteil <;>
      simp [EO.Bewilligung63.ersatz63a, folgeWenn, Wertung.und, Wertung.nicht] at h ⊢ <;> exact hja
  · intro hv hn
    subst hv; subst hn
    exact ⟨by decide, hja⟩

/-- Für alle Sichten, Gründe des § 39 Abs 1 und Wertungen, mit gemeinsamem Einstellungsgrund: Hat der Gläubiger einem durch eine neue Anschrift oder einen neuen Namen einbezogenen Dritten dessen Kosten allein wegen der Einstellung gegen ihn zu ersetzen (§ 63a Abs 3, ohne sonst feststehende Einbeziehung), so ist nach § 39 Abs 1 Z 10 eingestellt, und der Gläubiger verliert nach § 75 auch seine eigenen Kosten. -/
theorem aberkennung75_dritter_und_63a (s : Sicht5b) (g : Grund39) (b v t : Wertung) :
    EO.Bewilligung63.ersatzDritter63a true (some g) .nein = .besteht →
      g = .z10 ∧ aberkennung75 s .besteht (.nach39 g) b v t = .ausgeschlossen := by
  intro h
  cases g <;> cases s <;> simp_all [EO.Bewilligung63.ersatzDritter63a, EO.Bewilligung63.feststehend63a, folgeWenn,
    aberkennung75, genannt75]

/-- Für alle Gründe und Wertungen sagt der Wortlaut zum Rückersatz nichts; nach der Rechtsprechung besteht er bei jedem angeführten Grund und bei einem bekannten anderen, nicht bei der Wiedereinsetzung. -/
theorem rueckersatz75_sichten (g : Grund75) (b : Wertung) :
    rueckersatz75 .wortlaut g b = .nichtGeregelt ∧
    rueckersatz75 .rechtsprechung (.nach39 .z10) b = .besteht ∧ rueckersatz75 .rechtsprechung .sonstiger .ja = .besteht ∧
    rueckersatz75 .rechtsprechung .sonstiger .offen = .offen ∧ rueckersatz75 .rechtsprechung .sonstiger .nein = .nichtGeregelt ∧
    rueckersatz75 .rechtsprechung .wiedereinsetzung .ja = .nichtGeregelt := by
  cases b <;> exact ⟨rfl, by decide, by decide, by decide, by decide, by decide⟩

/-! ## Sätze: §§ 76, 77 -/

/-- Eine nachträgliche Bestimmung der Einhebungskosten ist ausgeschlossen, auch wenn § 54 Abs 2 ZPO über § 74 Abs 2 Satz 3 eine am Fristbeginn eingebrachte Ergänzung für rechtzeitig hielte. -/
theorem einhebung76_gegen_54ZPO (k : Fristkalender) (beginn : Tag) (w : Wertung) :
    einhebung76 w true = .ausgeschlossen ∧ ZPO.Kostenentscheidung48.ergaenzungRechtzeitig k beginn beginn = true := by
  refine ⟨rfl, ?_⟩
  have h := Grundlagen.Fristende.verschiebe_nie_frueher .zpo126 k false (beginn + 28)
  simp [ZPO.Kostenentscheidung48.ergaenzungRechtzeitig, ZPO.Kostenentscheidung48.ergaenzungsfristEnde,
    ZPO.Bevollmaechtigte34.tagesfristEnde]
  exact decide_eq_true (Nat.le_trans (Nat.le_add_right beginn 28) h)

theorem einhebung76_beispiele :
    einhebung76 .ja false = .besteht ∧ einhebung76 .nein false = .nichtGeregelt ∧ einhebung76 .offen false = .offen := by
  decide

theorem anlage77_beispiele :
    anlage77 true .ja = .besteht ∧ anlage77 true .nein = .nichtGeregelt ∧ anlage77 true .offen = .offen ∧
    anlage77 false .ja = .nichtGeregelt := by
  decide

/-! ## Sätze: § 78 -/

theorem anwendung78_beispiele :
    anwendung78 .sonstige .nein = .besteht ∧ anwendung78 .sonstige .ja = .nichtGeregelt ∧ anwendung78 .sonstige .offen = .offen ∧
    anwendung78 .sicherheitsleistung .nein = .ausgeschlossen ∧ anwendung78 .ruhen .nein = .ausgeschlossen ∧
    anwendung78 .hemmung222 .nein = .ausgeschlossen ∧ anwendung78 .erstreckung222 .nein = .ausgeschlossen ∧
    sinngemaess78 .sonstige .offen .besteht = .offen ∧ sinngemaess78 .sonstige .offen .nichtGeregelt = .nichtGeregelt ∧
    sinngemaess78 .sonstige .ja .besteht = .nichtGeregelt ∧ sinngemaess78 .ruhen .nein .ausgeschlossen = .nichtGeregelt ∧
    sinngemaess78 .ruhen .nein .offen = .ausgeschlossen := by
  decide

/-- Umfangssatz für die Verweisfunktion `sinngemaess78`, für alle Bereiche, Wertungen und Ausgänge der ZPO-Bestimmung: Eine Rechtsfolge (`besteht`) der ZPO tritt im Exekutionsverfahren genau dann ein, wenn die Bestimmung unter Abs 1 fällt, die EO nichts anderes anordnet und die ZPO sie gibt (so § 41 ZPO im Zwischenstreit, OGH RS0002189, RS0107415, und § 528 Abs 2 Z 2 ZPO, OGH RS0002321, RS0002511). Ausgeschlossen ist sie genau dann, wenn die ZPO unter Abs 1 ausschließt oder eine Bestimmung des Abs 2 sie gäbe oder offen ließe. -/
theorem sinngemaess78_umfang (b : Bereich78) (w : Wertung) (zpo : Ausgang) :
    (sinngemaess78 b w zpo = .besteht ↔ b = .sonstige ∧ w = .nein ∧ zpo = .besteht) ∧
    (sinngemaess78 b w zpo = .ausgeschlossen ↔
      (b = .sonstige ∧ w = .nein ∧ zpo = .ausgeschlossen) ∨ (b ≠ .sonstige ∧ (zpo = .besteht ∨ zpo = .offen))) := by
  cases b <;> cases w <;> cases zpo <;> decide

/-- Für alle Eingaben des § 168 ZPO und Wertungen: Ein Ruhen nach § 168 ZPO tritt im Exekutionsverfahren nie ein; das Ruhen nach § 49a Abs 2 Satz 2 schon. -/
theorem ruhen78_gegen_168 (v : Bool) (a : Option Tag) (h : Tag) (e z n : Bool) (w : Wertung) :
    sinngemaess78 .ruhen w (ZPO.RuhenVerfahren168.ruhenWirksam v a h e z n) ≠ .besteht ∧
    EO.Zahlungsunfaehigkeit49a.ruht49a true .ja = .besteht := by
  refine ⟨?_, rfl⟩
  simp only [sinngemaess78, anwendung78, nichtAnzuwenden74]
  split <;> simp

/-- Für jeden Kläger und jede Wertung: Eine Sicherheitsleistung nach § 57 ZPO ist im Exekutionsverfahren nie geschuldet. -/
theorem sicherheit78_gegen_57 (k : ZPO.Sicherheitsleistung56.Klaeger57) (w : Wertung) :
    sinngemaess78 .sicherheitsleistung w (ZPO.Sicherheitsleistung56.voraussetzungAlsAusgang (ZPO.Sicherheitsleistung56.sicherheitZuLeisten k)) ≠ .besteht := by
  simp only [sinngemaess78, anwendung78, nichtAnzuwenden74]
  split <;> simp

/-- Für alle Sichten, Lesarten und Eingaben: Bei Entscheidungen über die Kosten gilt § 521a ZPO über § 78 Abs 1 wie in der ZPO, nach Streitanhängigkeit oder nicht je nach Lesart; bei anderen Entscheidungen schließt § 65 Abs 3 ihn in jeder Lesart aus. Über die Bewilligung nach der Rechtsprechung, wenn die Waffengleichheit es gebietet, wie in der ZPO. -/
theorem rekursschrift78_mit_65 (l : LesartStreitanhaengigkeit78) (s : Sicht5b) (w : Wertung) (z : Bool) (b : Wertung) :
    rekursschrift78 l s .kosten w z b =
      ZPO.Rekursverfahren521.zustellungDerRekursschrift521a (l == .wieNachStreitanhaengigkeit) z b ∧
    rekursschrift78 l s .anderer w z b = .ausgeschlossen ∧
    rekursschrift78 l .wortlaut .bewilligung w z b = .ausgeschlossen ∧
    rekursschrift78 l .rechtsprechung .bewilligung .ja z b =
      ZPO.Rekursverfahren521.zustellungDerRekursschrift521a (l == .wieNachStreitanhaengigkeit) z b := by
  cases l <;> cases s <;> cases w <;> cases z <;> cases b <;> decide

/-- Für alle Sichten, Entscheidungen und Eingaben: Ohne Streitanhängigkeit gibt § 521a ZPO über § 78 nie eine Zustellungspflicht; die Lesarten stimmen überein, wo § 65 Abs 3 ausschließt, und sonst gibt die Lesart ohne Streitanhängigkeit ‚nicht geregelt‘. Kosten, nicht verfahrensleitend: nach der einen Lesart Pflicht, nach der anderen nichts, beide zusammen `offen`. -/
theorem rekursschrift78_lesarten (s : Sicht5b) (e : EO.Rekurs65.Entscheidung65) (w : Wertung) (z : Bool) (b : Wertung) :
    rekursschrift78 .ohneStreitanhaengigkeit s e w z b =
      (if rekursschrift78 .wieNachStreitanhaengigkeit s e w z b = .ausgeschlossen then .ausgeschlossen else .nichtGeregelt) ∧
    rekursschrift78 .wieNachStreitanhaengigkeit s .kosten w false .nein = .besteht ∧
    rekursschrift78 .ohneStreitanhaengigkeit s .kosten w false .nein = .nichtGeregelt ∧
    rekursschriftLesarten78 s .kosten w false .nein = .offen := by
  cases s <;> cases e <;> cases w <;> cases z <;> cases b <;> decide

theorem rekursschrift78_beispiele :
    rekursschrift78 .wieNachStreitanhaengigkeit .wortlaut .kosten .nein false .nein = .besteht ∧
    rekursschrift78 .wieNachStreitanhaengigkeit .wortlaut .einstellungAntrag .nein false .ja = .nichtGeregelt ∧
    rekursschrift78 .wieNachStreitanhaengigkeit .wortlaut .angeordnet .nein true .nein = .nichtGeregelt ∧
    rekursschrift78 .wieNachStreitanhaengigkeit .rechtsprechung .bewilligung .offen false .nein = .offen ∧
    rekursschrift78 .ohneStreitanhaengigkeit .rechtsprechung .bewilligung .offen false .nein = .nichtGeregelt ∧
    rekursschrift78 .wieNachStreitanhaengigkeit .rechtsprechung .bewilligung .nein false .nein = .ausgeschlossen ∧
    rekursschriftLesarten78 .wortlaut .anderer .nein false .nein = .ausgeschlossen ∧
    rekursschriftLesarten78 .wortlaut .einstellungAntrag .nein false .ja = .nichtGeregelt := by
  decide

/-- Für alle Sichten, Kalender, Beschlussarten und Tage: Nach dem Ende der Rekursfrist sagt § 67 Abs 1 nichts mehr über den Vollzug; ein Kostenbestimmungsbeschluss ist nach § 74 Abs 4 ab der Erlassung vollstreckbar, auch dann. -/
theorem vollstreckbar74_gegen_67 (s : Sicht5b) (k : Fristkalender) (art : ZPO.Rekursverfahren521.Beschlussart521) (e z t : KalenderTag)
    (h1 : e.val.toTag ≤ t.val.toTag) (h2 : EO.Rekurs65.rekursfristEnde65 s k art z < t.val.toTag) :
    vollstreckbar74 e t = .besteht ∧ EO.Rekurs65.vollzug67 s k art false z t = .nichtGeregelt := by
  refine ⟨by simp [vollstreckbar74, h1], ?_⟩
  have h3 : ¬ t.val.toTag ≤ EO.Rekurs65.rekursfristEnde65 s k art z := Nat.not_le.mpr h2
  simp [EO.Rekurs65.vollzug67, h3]

end AustrianLawLean.EO.Kosten74
