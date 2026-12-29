import AustrianLawLean.ZPO.Berufungsverhandlung479
import AustrianLawLean.ZPO.AntiSlapp
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Zurücknahme der Berufung, Ehesachen, Vortrag und Beweisaufnahme (§§ 483a bis 489 ZPO)

Das Modul erfasst die Klagsrücknahme und die abweichenden Vorschriften in Ehesachen (§ 483a), die Zurücknahme der Berufung mit Form, Wirkung, Kostenersatz und der vierwöchigen Notfrist für den Kostenantrag (§ 484), die Aussetzung bei beantragter Ergänzung des Urteils (§ 485), den Ablauf und den Vortrag in der mündlichen Berufungsverhandlung (§ 486), die Beweisaufnahme im Berufungsverfahren (§ 488) und die eidliche Vernehmung einer Partei (§ 489). Die Notfrist rechnet über `Bevollmaechtigte34.tagesfristEnde` (§ 125 Abs 1, § 126 Abs 2). Wo der Text schweigt, steht ‚nicht geregelt‘ (kein Umkehrschluss); wo er Wertungen braucht, sind sie Eingaben ohne Voreinstellung. Bei Sperren (‚nur dann, wenn‘) bedeutet `besteht`, dass die Sperre greift, und `ausgeschlossen`, dass sie nicht greift; das steht bei jeder Definition.

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 483a (`NOR40057888`), § 484 (`NOR12020627`), § 485 (`NOR12020628`), § 486 (`NOR12020629`), § 488 (`NOR12020631`), § 489 (`NOR12020632`).

Zitate:
* **§ 483a ZPO:**
  * § 483a Abs 1: „In Ehesachen (§ 49 Abs. 2 Z 2a JN) gilt § 483 Abs. 3 letzter Satz mit der Maßgabe sinngemäß, daß der Kläger die Klage auch nach dem Schluß der mündlichen Verhandlung bis zur Rechtskraft des Urteils mit Zustimmung des Beklagten zurücknehmen kann.“
  * § 483a Abs 2: „Im Verfahren über die Nichtigerklärung oder die Feststellung des Bestehens oder Nichtbestehens einer Ehe sind die §§ 482 sowie 483 Abs. 1, 2 und 4 nicht anzuwenden.“
* **§ 484 ZPO:**
  * § 484 Abs 1 Satz 1: „Die Zurücknahme der Berufung ist bis zum Schlusse der mündlichen Berufungsverhandlung zulässig.“
  * § 484 Abs 1 Satz 2: „Sie kann bei der mündlichen Verhandlung erklärt werden oder mittels Überreichung eines Schriftsatzes beim Berufungsgerichte erfolgen.“
  * § 484 Abs 1 Satz 3: „Wird der Schriftsatz noch vor Beginn der mündlichen Berufungsverhandlung überreicht, so kann der Vorsitzende des Senates als Einzelrichter anordnen, daß es von der anberaumten Tagsatzung abzukommen habe.“
  * § 484 Abs 2: „Die Zurücknahme hat nebst dem Verluste des Rechtsmittels auch die Verpflichtung zur Folge, die durch das Rechtsmittel entstandenen und insbesondere auch alle hiedurch dem Gegner verursachten Kosten zu tragen.“
  * § 484 Abs 3 Satz 1: „Über die Verpflichtung zum Kostenersatze ist vom Berufungsgerichte, wenn aber der Vorsitzende des Senates angeordnet hat, daß es von der anberaumten Tagsatzung abzukommen habe (Absatz 1), vom Vorsitzenden als Einzelrichter durch Beschluß zu entscheiden.“
  * § 484 Abs 3 Satz 2: „Im ersten Falle kann die Festsetzung des Kostenbetrages einem Senatsmitgliede übertragen werden.“
  * § 484 Abs 3 Satz 3: „Der Antrag ist bei sonstigem Ausschluß bei der mündlichen Berufungsverhandlung, wenn aber eine solche nicht abgehalten worden ist, binnen einer Notfrist von vier Wochen nach Verständigung des Berufungsgegners von der Zurücknahme der Berufung durch das Gericht zu stellen.“
* **§ 485 ZPO:**
  * § 485 Satz 1: „Die Verhandlung über die Berufung gegen ein Urtheil, dessen Ergänzung gemäß §.“
  * § 485 Satz 2: „423 beantragt wurde, kann auf Antrag ausgesetzt werden, bis entweder das Ergänzungsurtheil ohne Berufung in Rechtskraft erwachsen oder auch die Berufung gegen das Ergänzungsurtheil an das Berufungsgericht gelangt ist.“
  * § 485 Satz 3: „Im letzteren Falle ist die Verhandlung über beide Berufungen zu verbinden.“
* **§ 486 ZPO:**
  * § 486 Abs 1: „Die mündliche Berufungsverhandlung beginnt nach dem Aufrufe der Sache mit dem Vortrage eines Mitgliedes des Berufungssenates als Berichterstatter.“
  * § 486 Abs 2 Satz 1: „Derselbe hat mit Hilfe der Processacten den Sachverhalt und den bisherigen Gang des Rechtsstreites, soweit dies zum Verständnisse der Berufungsanträge und zur Prüfung der Richtigkeit des angefochtenen Urtheiles und der Berufungsgründe erforderlich ist, dann das Wesentliche der von den Parteien im Berufungsverfahren erstatteten Schriften darzulegen und die sich daraus ergebenden Streitpunkte zu bezeichnen.“
  * § 486 Abs 2 Satz 2: „Der Vortragende darf seine Ansicht über die zu fällende Entscheidung nicht äußern.“
  * § 486 Abs 3: „Sodann sind die Anträge der Parteien und der durch die Berufung getroffene Theil des erstrichterlichen Urtheiles sammt den Entscheidungsgründen, und wenn es der Vorsitzende oder der Berufungssenat für zweckdienlich erachten, auch die bezüglichen Theile des Verhandlungsprotokolles erster Instanz durch den Schriftführer vorzulesen.“
  * § 486 Abs 4 Satz 1: „Hierauf werden die Parteien mit ihren Vorträgen gehört.“
  * § 486 Abs 4 Satz 2: „Stimmt der Vortrag einer Partei mit dem Inhalte der Processacten nicht überein, so hat der Vorsitzende darauf aufmerksam zu machen.“
* **§ 488 ZPO:**
  * § 488 Abs 1: „Der Berufungssenat kann nicht bloß die zur Unterstützung oder Bekämpfung der Berufungsgründe dienenden Beweise aufnehmen, sondern, wenn dies behufs Entscheidung über die Berufungsanträge nothwendig erscheint, auch eine bereits in erster Instanz erfolgte Beweisaufnahme wiederholen oder ergänzen, und im erstrichterlichen Verfahren von den Parteien erfolglos angebotene Beweise nachträglich aufnehmen.“
  * § 488 Abs 2: „Der Berufungssenat kann im letzteren Falle, sowie wenn ein Augenschein ergänzt werden soll, das Beweisverfahren nach den für dasselbe in erster Instanz geltenden Vorschriften selbst durchführen oder die Beweisaufnahme durch einen beauftragten oder ersuchten Richter vornehmen lassen.“
  * § 488 Abs 3: „Wurde in erster Instanz ein Sachverständigenbeweis geführt, so kann der Berufungssenat denselben unter Bestellung anderer Sachverständiger neuerlich vornehmen lassen.“
  * § 488 Abs 4: „Erwägt das Berufungsgericht von den Feststellungen des Erstgerichts abzuweichen, so darf es nur dann von der neuerlichen Aufnahme eines in erster Instanz unmittelbar aufgenommenen Beweises Abstand nehmen und sich mit der Verlesung des Protokolls hierüber begnügen, wenn es vorher den Parteien bekanntgegeben hat, daß es gegen die Würdigung dieses Beweises durch das Erstgericht Bedenken habe, und ihnen Gelegenheit gegeben hat, eine neuerliche Aufnahme dieses Beweises durch das Berufungsgericht zu beantragen.“
* **§ 489 ZPO:**
  * § 489 Abs 2: „Wird vom Berufungssenate die neuerliche eidliche Einvernehmung einer bereits in erster Instanz eidlich abgehörten Partei angeordnet, so ist dieselbe unter Erinnerung an den in erster Instanz abgelegten Eid zu vernehmen.“
  * § 489 Abs 3: „Das Berufungsgericht kann die eidliche Vernehmung einer Partei, welche in erster Instanz die Vernehmung oder die eidliche Aussage verweigert hat, nur dann anordnen, wenn es die Überzeugung gewonnen hat, dass die Partei genügende Gründe hatte, die Vernehmung zu verweigern, und dass diese Gründe seither weggefallen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 483a (8 Treffer), § 484 (20 Treffer), § 485 (2 Treffer), § 486 (10 Treffer), § 488 (59 Treffer), § 489 (3 Treffer); je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (bei § 484 und § 488 sind die zehn gelesenen nur ein Ausschnitt). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut (Kennungen `RS…` sind Rechtssätze des OGH):
* § 483a, OGH **RS0042004** (`ECLI:AT:OGH0002:1991:RS0042004`, 1Ob553/91; 6Ob216/00h; 2Ob179/02s; 2013-11-21): »Aus § 483 a Abs 1 ZPO ergibt sich, dass im Scheidungsverfahren und Aufhebungsverfahren auch die Partei, die voll obsiegt hat, gegen diese Entscheidung ein Rechtsmittel ergreifen kann, weil sie bis zur Rechtskraft des Urteils die Klage zurücknehmen und so die Ehe aufrechterhalten kann.« Einordnung: Die voll obsiegende Partei kann im Scheidungs- und Aufhebungsverfahren ein Rechtsmittel ergreifen; modelliert in `rechtsmittelDerVollObsiegendenPartei`.
* § 483a, OGH **RS0042010** (`ECLI:AT:OGH0002:1986:RS0042010`, 6Ob673/86 (6Ob674/86); 7Ob2149/96x; 8Ob14/09f; 2011-08-30): »Gegen den Beschluss des Berufungsgerichtes, mit dem die Unwirksamkeit einer Klagszurücknahmeerklärung in Ehesachen ausgesprochen wurde, ist der Rekurs zulässig.« Einordnung: Gegen den Beschluss, mit dem die Unwirksamkeit einer Klagszurücknahme in Ehesachen ausgesprochen wurde, ist der Rekurs zulässig; modelliert in `rekursGegenUnwirksamkeitsbeschluss`.
* § 483a, OGH **RS0042005** (`ECLI:AT:OGH0002:1986:RS0042005`, 6Ob697/85; 9Ob2053/96v; 6Ob216/00h; 2011-08-30): »Nur die Rücknahme der Klage unter Zustimmung des Beklagten, nicht jedoch die Rücknahme der Klage unter Anspruchsverzicht ist möglich (kein Raum für Auslegung oder Lückenfüllung).« Einordnung: Nur die Rücknahme mit Zustimmung des Beklagten, nicht mit Anspruchsverzicht ist möglich; modelliert in `klagsruecknahmeEhesacheNachRechtsprechung`. Der Rechtssatz nennt keinen Zeitpunkt; die Lesarten stehen in der Eingabe `LesartVerzicht`.
* § 483a, OGH **RS0127189** (`ECLI:AT:OGH0002:2011:RS0127189`, 8Ob74/11g; 2011-08-30): »Im Eheverfahren ist nach Schluss der mündlichen Verhandlung erster Instanz eine Zurücknahme der Klage nur mit Zustimmung der beklagten Partei zulässig. Eine Zurücknahme der Klage unter Anspruchsverzicht genügt nicht.« Einordnung: Nach Schluss der mündlichen Verhandlung erster Instanz genügt der Anspruchsverzicht nicht (‚nur mit Zustimmung‘ als notwendige Bedingung: ohne Zustimmung ausgeschlossen, mit Zustimmung gilt der Wortlaut); modelliert in `klagsruecknahmeEhesacheNachRechtsprechung`; siehe Spannungen.
* § 483a, OGH **RS0114148** (`ECLI:AT:OGH0002:2000:RS0114148`, 6Ob216/00h; 2000-08-30): »In Ehescheidungsverfahren kann auch die voll obsiegende Partei gegen die Entscheidung ein Rechtsmittel ergreifen.« Einordnung: Die Ankündigung der Klagsrücknahme in der Berufung ist keine Voraussetzung der Beschwer; modelliert in `ankuendigungDerRuecknahmeAlsBeschwer`.
* § 483a, OGH **RS0042007** (`ECLI:AT:OGH0002:1986:RS0042007`, 6Ob673/86 (6Ob674/86); 1986-11-27): »Die wirksame Klagszurücknahme hat ex lege die Unwirksamkeit des Ersturteiles im Umfang der darauf gerichteten Parteienerklärung zur Folge.« Einordnung: Die wirksame Klagszurücknahme macht das Ersturteil im Umfang der Erklärung unwirksam; modelliert in `urteilUnwirksamNachRuecknahme`.
* § 483a, OGH **RS0042018** (`ECLI:AT:OGH0002:1986:RS0042018`, 6Ob673/86 (6Ob674/86); 1986-11-27): »Klagszurücknahme ist nicht mehr möglich, wenn der Ausspruch über das Begehren der Klägerin insoweit in Rechtskraft erwachsen ist, als die Ehe aus einem Verschulden des Widerklägers geschieden wurde (hier: Berufungsantrag des Widerklägers nur auf Scheidung aus gleichteiligem Verschulden gerichtet).« Einordnung: Die Klagszurücknahme ist nicht mehr möglich, soweit der Ausspruch in Rechtskraft erwachsen ist; modelliert in `klagsruecknahmeEhesacheNachRechtsprechung` für den rechtskräftigen Verschuldensausspruch (Feld `verschuldensausspruchRechtskraeftig`), für andere teilrechtskräftige Aussprüche als Lesart (Eingabe `verallgemeinerung`).
* § 483a, OGH **RS0042013** (`ECLI:AT:OGH0002:1986:RS0042013`, 6Ob673/86 (6Ob674/86); 1986-11-27): »Anders als nach § 79 Abs 1 1.DVEheG soll aus Gründen der Rechtssicherheit durch eine gerichtliche Entscheidung festgestellt werden, in welchem Umfang das Ersturteil außer Kraft tritt. Demnach hat das Berufungsgericht gegebenenfalls auch festzustellen, daß das angefochtene Urteil durch die Klagszurücknahme nicht (bzw daß dieses) wirkungslos ist.« Einordnung: Das Berufungsgericht hat festzustellen, in welchem Umfang das Ersturteil durch die Zurücknahme außer Kraft tritt; modelliert in `feststellungDesUmfangs`.
* § 484, OGH **RS0104364** (`ECLI:AT:OGH0002:1996:RS0104364`, 1Ob2155/96k; 8ObA218/99p; 10ObS276/01p; 2026-10-22): »Nach Entscheidung und Abgabe des Aktes an die Kanzlei ist die Zurückziehung des Rechtsmittels nicht mehr zulässig.« Einordnung: Nach Entscheidung und Abgabe des Aktes an die Kanzlei ist die Zurückziehung nicht mehr zulässig; modelliert in `zuruecknahmeNachRechtsprechung`; siehe Spannungen.
* § 484, OGH **RS0042029** (`ECLI:AT:OGH0002:1954:RS0042029`, 3Ob553/54; 8Ob564/77; 10ObS250/01i; 2026-10-22): »Eine nach Entscheidung des OGH und Hinausgabe der Entscheidung erklärte Rechtsmittelzurückziehung ist gegenstandslos.« Einordnung: Betrifft die Rechtsmittelzurückziehung nach Entscheidung des Obersten Gerichtshofs; Revisionsrecht, nicht modelliert.
* § 484, OGH **RS0042041** (`ECLI:AT:OGH0002:1959:RS0042041`, 2Ob468/58; 1Ob217/70; 4Ob558/83; 2026-07-14): »Rechtsmittelverzicht und Rechtsmittelzurücknahme sind Prozesshandlungen und müssen dem Gericht gegenüber ausdrücklich erklärt werden. - Überweist der Beklagte den ihm vom Urteil zur Zahlung auferlegten Betrag an den Kläger, so kann sein Verhalten weder als Rechtsmittelverzicht noch als Zurücknahme des von ihm bereits erhobenen Rechtsmittels gewertet werden.« Einordnung: Die Zurücknahme muss dem Gericht gegenüber ausdrücklich erklärt werden, die Zahlung an den Gegner ist keine Zurücknahme; modelliert in `formZulaessigNachRechtsprechung`; siehe Spannungen.
* § 484, OGH **RS0135434** (`ECLI:AT:OGH0002:2013:RS0135434`, 8Ob92/12f; 4Ob208/24b; 5Ob86/26x; 2026-07-14): »Über die aus der Zurückziehung einer Revision nach § 484 Abs 3 iVm § 513 ZPO resultierende Kostenersatzpflicht des Rechtsmittelwerbers ist nicht von Amts wegen zu entscheiden.« Einordnung: Betrifft die Kostenersatzpflicht bei Zurückziehung einer Revision; Revisionsrecht, nicht modelliert. Für die Berufung verlangt schon § 484 Abs 3 Satz 3 einen Antrag.
* § 484, OGH **RS0118330** (`ECLI:AT:OGH0002:2003:RS0118330`, 8ObS204/02m; 10Ob17/07h; 3Ob43/08g; 2026-07-14): »Die für die Zurücknahme der Berufung geltenden Grundsätze sind auch für die Zurücknahme von Revisionen anzuwenden.« Einordnung: Die Grundsätze gelten auch für die Zurücknahme von Revisionen; Revisionsrecht, nicht auf die Berufung zurückgespiegelt und nicht modelliert.
* § 484, OGH **RS0110466** (`ECLI:AT:OGH0002:1998:RS0110466`, 6Ob182/98b; 8Ob38/00x; 8Ob231/00d; 2026-06-30): »Auf die Zurücknahme eines Rekurses ist sowohl im Zivilprozess als auch im außerstreitigen Verfahren die Bestimmung über die Zurücknahme der Berufung (§ 484 ZPO) analog anzuwenden.« Einordnung: Betrifft die analoge Anwendung auf die Zurücknahme eines Rekurses; Rekursrecht, nicht modelliert.
* § 484, OGH **RS0035505** (`ECLI:AT:OGH0002:1938:RS0035505`, 3Ob266/38; 4Ob22/13h; 1Ob21/25g; 2026-05-27): »Zieht die Prozesspartei die Revision zurück, dann steht dem Nebenintervenienten das Revisionsrecht nur zu, wenn ihm die Stellung nach § 20 ZPO zukommt.« Einordnung: Betrifft den Nebenintervenienten bei Zurückziehung einer Revision; Revisionsrecht, nicht modelliert.
* § 484, OGH **RS0042060** (`ECLI:AT:OGH0002:1974:RS0042060`, 8Ob91/74; 2Ob4/83; 6Ob542/86; 2026-03-25): »Kostenbestimmungsbeschluß des OGH bei Rückziehung der Revision (einfacher Senat).« Einordnung: Der Rechtssatz besteht nur aus einem Stichwort zur Revision; nicht modelliert.
* § 484, OGH **RS0039897** (`ECLI:AT:OGH0002:1955:RS0039897`, 3Ob335/55; 1Ob217/70; 6Ob182/98b; 2026-01-27): »Die durch Zurücknahme der Berufung, die durch Einlangen des bezüglichen Schriftsatzes bei Gericht wirksam erfolgt ohne daß es einer Verständigung des Gegners oder der Kenntnisnahme durch das Berufungsgericht bedarf, geschaffene Rechtskraft ist in jede Lage von Amts wegen wahrzunehmen.« Einordnung: Die Zurücknahme wird durch Einlangen des Schriftsatzes bei Gericht wirksam; modelliert in `zuruecknahmeWirksam`.
* § 484, OGH **RS0042035** (`ECLI:AT:OGH0002:1951:RS0042035`, 3Ob148/51; 4Ob94/66; 6Ob182/98b; 2025-09-29): »An den Beschluss des Berufungsgerichtes, mit welchem die Zurücknahme der Berufung zur Kenntnis genommen wird, sind keine rechtlichen Wirkungen geknüpft. War daher die Zurückziehung unwirksam - zB weil der betreffende Schriftsatz nicht durch einen Anwalt unterfertigt war - , so kann das Berufungsverfahren ohne weiteres fortgesetzt werden.« Einordnung: Der Beschluss über die Kenntnisnahme hat keine rechtlichen Wirkungen; eine unwirksame Zurückziehung hindert die Fortsetzung nicht; modelliert in `zuruecknahmeWirksam` und `berufungsverfahrenFortsetzbar`.
* § 485, OGH **RS0041786** (`ECLI:AT:OGH0002:1978:RS0041786`, 8Ob147/78; 2Ob46/19g; 2019-03-28): »Daß die Fällung einer ergänzenden Entscheidung im Sinne des § 423 ZPO den Lauf der Rechtsmittelfrist gegen die bereits ergangene ergänzungsbedürftige Entscheidung nicht hemmt oder unterbricht, ergibt sich eindeutig aus den §§ 424, 485 ZPO.« Einordnung: Die Ergänzung hemmt die Rechtsmittelfrist gegen die ergänzungsbedürftige Entscheidung nicht (§§ 424, 485); modelliert in `hemmungDerRechtsmittelfrist`.
* § 485, OGH **RS0036886** (`ECLI:AT:OGH0002:1975:RS0036886`, 3Ob151/75; 1975-10-28): »Die Aussetzung einer gerichtlichen Entscheidung ist dem österreichischen Prozeßrecht im allgemeinen fremd. Die ZPO kennt nur die Aussetzung der Verhandlung über die Berufung gegen ein Urteil, dessen Ergänzung gemäß § 423 ZPO beantragt wurde (§ 485 ZPO) und eine Unterbrechung des Verfahrens in den Fällen der §§ 61, 152, 162, 190 f, 544 und 545 ZPO.« Einordnung: Allgemeine Aussage über die Aussetzung im Prozessrecht; nicht modelliert.
* § 486, OGH **RS0042740** (`ECLI:AT:OGH0002:1953:RS0042740`, 3Ob14/53; 4Ob208/53; 2Ob555/53; 2025-07-17): »Die siegreiche Partei ist nicht genötigt, in der Berufungsmitteilung oder Berufungsverhandlung die ihr ungünstigen Feststellungen des erstinstanzlichen Verfahrens zu bekämpfen, wenn sie im Revisionsverfahren diese Feststellungen angreifen will.« Einordnung: Siehe `Berufungsbeantwortung468` (Spannung ‚Nachteilige Feststellungen der siegreichen Partei‘); Revisionsrecht, hier nicht modelliert.
* § 486, OGH **RS0041806** (`ECLI:AT:OGH0002:1985:RS0041806`, 4Ob508/85; 8Ob602/86; 2Ob32/90; 2021-06-22): »Wird in der Berufungsbeantwortung eine Beweisrüge erhoben, mit welcher sich das Berufungsgericht nicht, und zwar auch nicht schlüssig, auseinandergesetzt hat, muss der betroffenen Partei das Recht eingeräumt werden, den Mangel des Berufungsverfahrens auch noch mit außerordentlicher Revision zu rügen. Da das Berufungsgericht letzte Beweisinstanz ist, muss es sich vor der Abänderung des Ersturteils mit den Beweisrügen der in erster Instanz siegreichen Partei auseinandersetzen.« Einordnung: Das Berufungsgericht muss sich vor der Abänderung des Ersturteils mit den Beweisrügen der siegreichen Partei auseinandersetzen; modelliert in `auseinandersetzungMitBeweisruege`.
* § 486, OGH **RS0041520** (`ECLI:AT:OGH0002:1951:RS0041520`, 1Ob518/51; 1Ob10/93; 10Ob60/15v; 2015-07-30): »Es stellt keinen Nichtigkeitsgrund und auch keinen Verfahrensmangel dar, wenn der Vorsitzende des Berufungssenates zugleich als Berichterstatter tätig ist.« Einordnung: Ein Vorsitzender, der zugleich Berichterstatter ist, begründet keinen Nichtigkeitsgrund und keinen Verfahrensmangel; modelliert in `nichtigkeitBeiVorsitzendemAlsBerichterstatter` und `verfahrensmangelBeiVorsitzendemAlsBerichterstatter`.
* § 486, OGH **RS0042075** (`ECLI:AT:OGH0002:1957:RS0042075`, 1Ob559/56; 1Ob105/06g; 2006-05-16): »Erhebliche Mangelhaftigkeit des Berufungsverfahrens, wenn in der mündlichen Berufungsverhandlung keine Parteienvorträge erstattet werden. Das Recht der Parteien auf mündlichen Vortrag ihrer Berufung in der mündlichen Berufungsverhandlung ist unverzichtbar.« Einordnung: Fehlen die Parteienvorträge, ist das Berufungsverfahren erheblich mangelhaft, das Recht darauf ist unverzichtbar; modelliert in `verfahrensmangelOhneParteienvortrag` und `verzichtAufParteienvortrag`.
* § 486, OGH **RS0105645** (`ECLI:AT:OGH0002:1996:RS0105645`, 1Ob2221/96s; 1996-07-26): »Wenn es die im Verfahren erster Instanz siegreiche Partei unterläßt, für ihren Prozeßstandpunkt nachteilige Feststellungen im Berufungsverfahren konkret zu bekämpfen, kann das in einer außerordentlichen Revision nicht mehr nachgeholt werden.« Einordnung: Siehe `Berufungsbeantwortung468`; Revisionsrecht, hier nicht modelliert.
* § 486, OGH **RS0042086** (`ECLI:AT:OGH0002:1993:RS0042086`, 1Ob10/93; 1993-08-25): »Die Übernahme der Funktion des Berichterstatters durch den Vorsitzenden verstößt zwar gegen § 10 Abs 2 JN in Verbindung mit jenen Vorschriften, die die Bestellung eines Berichterstatters durch den Vorsitzenden anordnen bzw doch voraussetzen, begründet aber keinen Verstoß gegen Besetzungsvorschriften und damit eine Nichtigkeit nach § 477 Abs 1 Z 2 ZPO.« Einordnung: Der Vorsitzende als Berichterstatter verstößt gegen § 10 Abs 2 JN, aber nicht gegen Besetzungsvorschriften, es liegt keine Nichtigkeit nach § 477 Abs 1 Z 2 vor; modelliert in `nichtigkeitBeiVorsitzendemAlsBerichterstatter`.
* § 486, OGH **RS0041779** (`ECLI:AT:OGH0002:1978:RS0041779`, 7Ob582/78; 2Ob208/80 (2Ob209/80); 8Ob675/87; 1988-01-26): »Keine Mangelhaftigkeit des Berufungsverfahrens, wenn die zweite Instanz jene Feststellungen des Erstgerichtes, die dem in erster Instanz Obsiegenden nachteilig sind und von ihm an sich zulässigerweise (SZ 26/262) erst in der Revision bekämpft werden, bereits geprüft und ausdrücklich als unbedenklich übernommen hat, und der Revisionswerber keine neuen Argumente vorbringt. (Unerörtert blieb, welche neuen Argumente in einem solchen Fall beachtlich sein könnten.)« Einordnung: Betrifft die Mangelhaftigkeit des Berufungsverfahrens im Revisionsverfahren; Revisionsrecht, nicht modelliert.
* § 486, OGH **RS0041795** (`ECLI:AT:OGH0002:1978:RS0041795`, 4Ob351/78; 5Ob505/79; 6Ob512/81; 1985-10-02): »Es muß jedenfalls genügen, wenn der in beiden Unterinstanzen Obsiegende entweder im Berufungsverfahren für ihn ungünstige Feststellungen bekämpft hat oder nun in der Revisionsbeantwortung bekämpft; dies muß zu einer Aufhebung des angefochtenen Urteiles und Rückverweisung der Rechtssache an das Berufungsgericht führen, es sei denn, das Berufungsgericht hat sich mit den Einwendungen bereits beschäftigt und diese verworfen.« Einordnung: Betrifft die Bekämpfung nachteiliger Feststellungen im Revisionsverfahren; Revisionsrecht, nicht modelliert.
* § 486, OGH **RS0041801** (`ECLI:AT:OGH0002:1978:RS0041801`, 7Ob38/78; 1Ob31/81; 1981-10-07): »Die in beiden Vorinstanzen siegreiche Partei muß im Revisionsverfahren die ihr ungünstigen, vom Berufungsgericht übernommenen Tatsachenfeststellungen der ersten Instanz auch zu bisher nicht entscheidenden Rechtsfragen rügen, widrigens solche Tatsachenfeststellungen, wenn sie für die rechtliche Beurteilung ausreichen, vom OGH zugrundezulegen sind (ausdrückliche Ablehnung von 8 Ob 196/70).« Einordnung: Betrifft die Rüge nachteiliger Feststellungen im Revisionsverfahren; Revisionsrecht, nicht modelliert.
* § 486, OGH **RS0041855** (`ECLI:AT:OGH0002:1970:RS0041855`, 8Ob196/70; 1970-09-22): »Hat das Erstgericht zu dem Kündigungsgrund B unbekämpft gebliebene Feststellungen getroffen, die auf eine Verneinung dieses Kündigungsgrundes hinaus laufen müßten, waren diese aber für seine Entscheidung letztlich ohne Bedeutung, weil es die Aufkündigung schon wegen des Kündigungsgrundes A für gerechtfertigt hielt, und hat das Berufungsgericht das Ersturteil aus dessen Gründen bestätigt, ohne sich mit den den Kündigungsgrund B betreffenden Feststellung des Erstgerichtes zu befassen, so hat der OGH dem Vermieter, wenn dieser in dritter Instanz mit dem Kündigungsgrund A keinen Erfolg hat, durch Aufhebung der Urteile der Untergerichte und Zurückverweisung der Rechtssache an das Erstgericht zur neuerlichen Entscheidung Gelegenheit zu geben, die Feststellungen des Erstgerichtes zum Kündigungsgrund B zu bekämpfen.« Einordnung: Betrifft einen Aufkündigungsfall im Revisionsverfahren; Revisionsrecht, nicht modelliert.
* § 488, OGH **RS0043026** (`ECLI:AT:OGH0002:1951:RS0043026`, 3Ob678/50; 1Ob140/52; 1Ob316/52; 2026-09-17): »Das Berufungsgericht darf auch ergänzende Feststellungen nur nach Beweiswiederholung bzw Beweisergänzung treffen.« Einordnung: Ergänzende Feststellungen darf das Berufungsgericht nur nach Beweiswiederholung oder Beweisergänzung treffen; modelliert in `verfahrensmangelBeiAbweichung`.
* § 488, OGH **RS0042170** (`ECLI:AT:OGH0002:1956:RS0042170`, 2Ob412/56; 2Ob706/56; 5Ob546/59; 2026-06-02): »Wenn das Berufungsgericht gegen die Beweiswürdigung des Erstgerichtes keine Bedenken hat, ist es nicht verpflichtet, auf die einzelnen Zeugenaussagen besonders einzugehen.« Einordnung: Hat das Berufungsgericht keine Bedenken gegen die Beweiswürdigung, muss es nicht auf einzelne Zeugenaussagen eingehen; modelliert in `eingehenAufEinzelneAussagen`.
* § 488, OGH **RS0043461** (`ECLI:AT:OGH0002:1973:RS0043461`, 1Ob268/72; 2Ob78/73; 5Ob171/74; 2026-05-19): »Es begründet einen Verfahrensmangel, wenn das Berufungsgericht von den tatsächlichen Feststellungen des Erstgerichtes ohne Wiederholung der Beweisaufnahmen abgeht.« Einordnung: Weicht das Berufungsgericht ohne Wiederholung der Beweisaufnahme von den Feststellungen ab, ist das ein Verfahrensmangel; modelliert in `verfahrensmangelBeiAbweichung`.
* § 488, OGH **RS0123663** (`ECLI:AT:OGH0002:2006:RS0123663`, 2Ob262/06b; 6Ob178/10k; 17Ob21/10b; 2026-04-15): »Dass der Oberste Gerichtshof ausschließlich als Rechtsinstanz zur Überprüfung von Rechtsfragen tätig wird, gilt auch für den Fall, dass ein Gericht zweiter Instanz bei Behandlung einer Beweisrüge nach Beweiswiederholung von den Feststellungen des Erstgerichtes abgeht und so eine neue Tatsachengrundlage schafft; auch für diesen Fall sieht § 503 ZPO keine Ausnahmebestimmung vor, welche dem Obersten Gerichtshof (ausnahmsweise) Aufgaben einer Tatsacheninstanz übertragen würde.« Einordnung: Betrifft die Stellung des Obersten Gerichtshofs als Rechtsinstanz; Revisionsrecht, nicht modelliert.
* § 488, OGH **RS0126460** (`ECLI:AT:OGH0002:2010:RS0126460`, 10Ob80/10b; 8Ob19/11v; 10Ob34/12s; 2026-01-27): »Die dem § 488 Abs 4 ZPO nachgebildete Vorschrift des § 52 Abs 2 AußStrG bezieht sich nach ihrem ausdrücklichen Wortlaut nur auf in erster Instanz unmittelbar aufgenommene Beweise.« Einordnung: Betrifft § 52 Abs 2 AußStrG im Rekursverfahren; Außerstreitverfahren, nicht modelliert.
* § 488, OGH **RS0040667** (`ECLI:AT:OGH0002:1973:RS0040667`, 5Ob176/73 (5Ob214/73); 5Ob146/73 (5Ob155/73); 5Ob179/73 (5Ob215/73); 2025-09-23): »Der Oberste Gerichtshof ist mit Fasching III 489 der Ansicht, dass ein Sachverständiger unter den Voraussetzungen des zweiten Satzes des § 355 Abs 2 ZPO auch noch im Verfahren zweiter Instanz abgelehnt werden kann. Wie in allen Fällen einer nachträglichen Ablehnung darf dann das bereits erstattete Gutachten des mit Erfolg abgelehnten Sachverständigen nicht mehr als Prozessstoff berücksichtigt werden (Fasching III 486 § 355 Anmerkung 1); das Gericht hat vielmehr im Sinne des § 362 Abs 2 Satz 2 ZPO eine neuerliche Begutachtung durch einen anderen, unbefangenen Sachverständigen anzuordnen.« Einordnung: Ein Sachverständiger kann auch noch im Verfahren zweiter Instanz abgelehnt werden; das bereits erstattete Gutachten ist dann nicht mehr zu berücksichtigen; modelliert in `sachverstaendigerAblehnbarInZweiterInstanz` und `gutachtenVerwertbarNachAblehnung`.
* § 488, OGH **RS0040278** (`ECLI:AT:OGH0002:1992:RS0040278`, 2Ob588/92; 2Ob226/05g; 8Ob36/08i; 2025-03-03): »Bei der Frage, ob ein mittelbarer Beweis (Indizienbeweis) erbracht wurde, handelt es sich um eine solche der Beweiswürdigung, das Berufungsgericht darf auch in diesem Fall von der Beweiswürdigung nicht ohne Beweiswiederholung abgehen.« Einordnung: Auch beim Indizienbeweis darf das Berufungsgericht von der Beweiswürdigung nicht ohne Beweiswiederholung abgehen; modelliert in `verfahrensmangelBeiAbweichung`.
* § 488, OGH **RS0040132** (`ECLI:AT:OGH0002:1959:RS0040132`, 5Ob502/59; 5Ob30/61; 5Ob424/61; 2024-08-13): »Einer Aufhebung des Ersturteiles unter Bindung an die Beweiswürdigung des Berufungsgerichtes steht die Bestimmung des § 272 ZPO entgegen.« Einordnung: Betrifft die Aufhebung des Ersturteils unter Bindung an die Beweiswürdigung des Berufungsgerichts und § 272 ZPO; nicht modelliert.
* § 488, OGH **RS0113504** (`ECLI:AT:OGH0002:2000:RS0113504`, 10Ob67/00a; 10Ob2/03x; 3Ob68/04b; 2024-06-04): »Es ist entscheidend, ob das Verhalten des Gerichtes dem durch § 488 Abs 4 ZPO gewährleisteten Informationswert entspricht. Gibt das Berufungsgericht bekannt, dass es eine Beweiswiederholung zu dem klaren im Beweisbeschluss bezeichneten prozessentscheidenden Thema vorzunehmen gedenkt, dann war von vornherein klar, was Gegenstand der vom Berufungsgericht im Rahmen der Beweiswiederholung durch Verlesen des Aktes vorzunehmenden Überprüfung der erstgerichtlichen Beweise war.« Einordnung: Entscheidend ist, ob das Verhalten des Gerichts dem Informationswert des § 488 Abs 4 entspricht; als Auslegung des Abs 4 in `verlesungGesperrt` nur im Wortlaut der Voraussetzungen abgebildet.
* § 488, OGH **RS0112459** (`ECLI:AT:OGH0002:1999:RS0112459`, 1Ob17/99b; 10Ob67/00a; 10Ob274/02w; 2024-06-04): »Entspricht die Belehrung des Berufungsgerichts der Bestimmung des § 488 Abs 4 ZPO, ist es Sache der Parteien, die unmittelbare Aufnahme weiterer Beweise vor dem Berufungsgericht zu beantragen. Der Streitfrage, ob die Parteien auf die unmittelbare Beweisaufnahme durch das Berufungsgericht verzichten können, kommt seit der ZVN 1983 im Hinblick auf § 281a ZPO und - seit der WGN 1989 - auf § 488 Abs 4 ZPO keine Bedeutung mehr zu, weil nach entsprechender Belehrung durch das Gericht mangels Widerspruchs der Parteien das Berufungsgericht die erstinstanzlichen Protokolle verlesen kann.« Einordnung: Entspricht die Belehrung dem Abs 4, ist es Sache der Parteien, die unmittelbare Beweisaufnahme zu beantragen, und das Berufungsgericht kann mangels Widerspruchs verlesen; modelliert in `verlesungZulaessigNachBelehrung`.
* § 489, OGH **RS0042092** (`ECLI:AT:OGH0002:1957:RS0042092`, 4Ob154/56; 8Ob221/73; 1973-11-13): »Das Berufungsgericht ist nicht verpflichtet, die in erster Instanz beeidete Partei im Falle der Wiederholung der Parteienvernehmung neuerlich eidlich zu vernehmen.« Einordnung: Das Berufungsgericht ist nicht verpflichtet, die in erster Instanz beeidete Partei neuerlich eidlich zu vernehmen; modelliert in `neuerlicheEidlicheVernehmungPflicht`.
* § 489, OGH **RS0040575** (`ECLI:AT:OGH0002:1955:RS0040575`, 7Ob352/55; 1955-08-31): »Zulässigkeit der Wiederholung der unbeeideten Vernehmung des Gegners der in erster Instanz beeidet vernommenen Partei durch das Berufungsgericht.« Einordnung: Der Rechtssatz besteht nur aus einem Stichwort; nicht modelliert.
* § 489, OGH **RS0042256** (`ECLI:AT:OGH0002:1925:RS0042256`, 2Ob470/25; 1925-06-23): »Bei Bedenken gegen die Beweiswürdigung des Prozeßgerichtes ist das Berufungsgericht verpflichtet, die Beweisaufnahme durch Parteienvernehmung, und zwar auch dann zu wiederholen, wenn das Prozeßgericht eine der Parteien unter Eid vernommen hat; nur darf das Berufungsgericht nicht die Partei unter Eid vernehmen.« Einordnung: Das Berufungsgericht muss bei Bedenken die Parteienvernehmung wiederholen, darf die Partei aber nicht unter Eid vernehmen; modelliert in `parteienvernehmungWiederholen` und `eidlicheVernehmungNachRechtssatz`. Der Rechtssatz stammt aus einer Entscheidung von 1925 (2Ob470/25); ob er heute noch gilt, ist die Eingabe `rechtssatzGiltNoch` (ohne Voreinstellung); siehe Spannungen.

## Spannungen

### § 485: Verweis auf § 423 nach der Umnummerierung

**Art:** Novelle

**Wortlaut:** § 485 (`NOR12020628`): „Die Verhandlung über die Berufung gegen ein Urtheil, dessen Ergänzung gemäß §.“ … „423 beantragt wurde“. BGBl. I Nr. 110/2026 Art 2 Z 11b ordnet an, „§ 423“ durch „§ 420“ zu ersetzen; nach der RIS-Anmerkung konnte die Anordnung nicht durchgeführt werden, weil der Text „§. 423“ schreibt. § 423 regelt seit 24. Dezember 2026 die Geldstrafe.

**Rechtsprechung:** Keine gefunden.

**Modell:** `aussetzungNachASRUN` je Lesart: nach dem Wortlaut verweist § 485 auf eine Ergänzung, die es nach § 423 nicht gibt (nicht geregelt), nach dem Zweck der Novelle auf die Ergänzung nach § 420 (`lesarten485_weichen_ab`). Das Modell entscheidet nicht.

### Klagsrücknahme in Ehesachen nach Schluss der Verhandlung: Verzicht neben Zustimmung?
**Art:** Ergänzung

**Wortlaut:** § 483a Abs 1 ZPO (`NOR40057888`): „In Ehesachen (§ 49 Abs. 2 Z 2a JN) gilt § 483 Abs. 3 letzter Satz mit der Maßgabe sinngemäß, daß der Kläger die Klage auch nach dem Schluß der mündlichen Verhandlung bis zur Rechtskraft des Urteils mit Zustimmung des Beklagten zurücknehmen kann.“

**Rechtsprechung:** OGH RS0127189: »Im Eheverfahren ist nach Schluss der mündlichen Verhandlung erster Instanz eine Zurücknahme der Klage nur mit Zustimmung der beklagten Partei zulässig. Eine Zurücknahme der Klage unter Anspruchsverzicht genügt nicht.«

**Modell:** `klagsruecknahmeEhesacheNachWortlaut` sagt nach dem Schluss zur Rücknahme mit bloßem Verzicht nichts (‚nicht geregelt‘); `klagsruecknahmeEhesacheNachRechtsprechung` schließt sie aus (‚nur mit Zustimmung‘ ist eine notwendige Bedingung: ohne Zustimmung nach dem Schluss `ausgeschlossen`, mit Zustimmung gilt der Wortlaut). RS0042005 nennt keinen Zeitpunkt; ob sie auch vor dem Schluss gilt, steht in der Eingabe `LesartVerzicht`. RS0042018 betrifft den rechtskräftigen Verschuldensausspruch; ob sie auf jeden anderen teilrechtskräftigen Ausspruch übertragen wird, ist eine Verallgemeinerung (Eingabe ‚Verallgemeinerung‘ ohne Voreinstellung). Der Satz `ehesache_wortlaut_und_rechtsprechung` zeigt den Unterschied nach dem Schluss, `lesarten_verzicht_unterscheiden` den vor dem Schluss, `ehesache_teilrechtskraft_lesarten` die Lesarten zur Teilrechtskraft.

### Zurücknahme der Berufung nach der Entscheidung
**Art:** Ergänzung

**Wortlaut:** § 484 Abs 1 Satz 1 ZPO (`NOR12020627`): „Die Zurücknahme der Berufung ist bis zum Schlusse der mündlichen Berufungsverhandlung zulässig.“

**Rechtsprechung:** OGH RS0104364: »Nach Entscheidung und Abgabe des Aktes an die Kanzlei ist die Zurückziehung des Rechtsmittels nicht mehr zulässig.«

**Modell:** `zuruecknahmeNachWortlaut` kennt nur die Berufung mit mündlicher Verhandlung; wird keine abgehalten, sagt der Text nicht, bis wann die Zurücknahme zulässig ist (‚nicht geregelt‘). `zuruecknahmeNachRechtsprechung` ergänzt den Zeitpunkt der Entscheidung und der Abgabe des Aktes an die Kanzlei. Der Satz `zuruecknahme_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Form der Zurücknahme: Zahlung an den Gegner
**Art:** Ergänzung

**Wortlaut:** § 484 Abs 1 Satz 2 ZPO (`NOR12020627`): „Sie kann bei der mündlichen Verhandlung erklärt werden oder mittels Überreichung eines Schriftsatzes beim Berufungsgerichte erfolgen.“

**Rechtsprechung:** OGH RS0042041: »Rechtsmittelverzicht und Rechtsmittelzurücknahme sind Prozesshandlungen und müssen dem Gericht gegenüber ausdrücklich erklärt werden.«

**Modell:** `formZulaessigNachWortlaut` nennt die Erklärung in der Verhandlung und den Schriftsatz und sagt zur Zahlung an den Gegner nichts (‚nicht geregelt‘); `formZulaessigNachRechtsprechung` schließt sie als Zurücknahme aus. Der Satz `form484_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Eidliche Vernehmung durch das Berufungsgericht
**Art:** Einschränkung

**Wortlaut:** § 489 Abs 3 ZPO (`NOR12020632`): „Das Berufungsgericht kann die eidliche Vernehmung einer Partei, welche in erster Instanz die Vernehmung oder die eidliche Aussage verweigert hat, nur dann anordnen, wenn es die Überzeugung gewonnen hat, dass die Partei genügende Gründe hatte, die Vernehmung zu verweigern, und dass diese Gründe seither weggefallen sind.“

**Rechtsprechung:** OGH RS0042256: »Bei Bedenken gegen die Beweiswürdigung des Prozeßgerichtes ist das Berufungsgericht verpflichtet, die Beweisaufnahme durch Parteienvernehmung, und zwar auch dann zu wiederholen, wenn das Prozeßgericht eine der Parteien unter Eid vernommen hat; nur darf das Berufungsgericht nicht die Partei unter Eid vernehmen.«

**Modell:** `eidlicheVernehmungGesperrt` bildet die Bedingungen des Abs 3 ab; `eidlicheVernehmungNachRechtssatz` schließt die eidliche Vernehmung durch das Berufungsgericht nach dem Rechtssatz aus. Der Rechtssatz beruht auf einer Entscheidung von 1925; Abs 1 ist laut Anmerkung des RIS 1983 aufgehoben, ob der Rechtssatz daneben noch gilt, wurde nicht geprüft; die Eingabe ‚Rechtssatz gilt noch‘ führt das ohne Voreinstellung (`ja`: `ausgeschlossen`, `nein`: ‚nicht geregelt‘, `offen`: `offen`). Die Aufforderung zur Wiederholung der Parteienvernehmung (`parteienvernehmungWiederholen`) folgt derselben Eingabe. Der Satz `eid_wortlaut_und_rechtssatz` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sinngemäß‘ (§ 483a Abs 1):** Wie weit § 483 Abs 3 letzter Satz sinngemäß gilt, sagt der Text nicht im Einzelnen; das Modell übernimmt die Voraussetzungen der Zustimmung oder des Verzichts vor dem Schluss der Verhandlung erster Instanz aus § 483 Abs 3 letzter Satz (nicht den Zeitpunkt des Schlusses der Berufungsverhandlung, den `Berufungsverhandlung479.klagsruecknahmeZulaessig` verwendet).
* **Zeitpunkt ohne mündliche Verhandlung (§ 484 Abs 1 Satz 1):** Siehe Spannungen; das Modell kennt nur den Zeitpunkt nach der Entscheidung (RS0104364).
* **‚Im ersten Falle‘ (§ 484 Abs 3 Satz 2):** Gemeint ist die Entscheidung durch das Berufungsgericht; das Modell nimmt das so an. Bei der Entscheidung durch den Vorsitzenden als Einzelrichter sagt der Satz nichts (‚nicht geregelt‘).
* **‚Verständigung durch das Gericht‘ (§ 484 Abs 3 Satz 3):** Ohne Verständigung läuft die Frist nicht an; das Modell sagt dann ‚nicht geregelt‘. Wiedereinsetzung gegen die Notfrist ist nicht modelliert.
* **‚Gleiches‘ im Sinn von ‚im letzteren Falle‘ (§ 488 Abs 2):** Ob sich ‚im letzteren Falle‘ nur auf die nachträgliche Aufnahme erfolglos angebotener Beweise oder auch auf die Wiederholung und Ergänzung bezieht, sagt der Text nicht; das Modell führt beide Lesarten als Eingabe `LesartLetzterenFalle`, der Satz `lesarten_letzterenfalle_unterscheiden` zeigt den Unterschied.
* **‚Mitglied des Berufungssenates‘ (§ 486 Abs 1):** Ob der Vorsitzende selbst Berichterstatter sein darf, sagt der Text nicht; RS0041520 und RS0042086 beurteilen es unterschiedlich (kein Verfahrensmangel, aber Verstoß gegen § 10 Abs 2 JN); das Modell führt nur, dass beide keine Nichtigkeit annehmen.
* **‚Eidlich‘ (§ 489 Abs 2 und 3):** Ob eine eidliche Vernehmung einer Partei heute vorgesehen ist, wurde nicht geprüft; das Modell gibt nur den Wortlaut wieder.
* **‚Erforderlich‘ (§ 486 Abs 2 Satz 1):** Wann der Sachverhalt zur Prüfung des Urteils und der Berufungsgründe ‚erforderlich‘ ist, sagt der Text nicht; das ist eine Eingabe ohne Voreinstellung.

## Befunde

Das Modul `Berufungszuruecknahme484` bildet §§ 483a bis 489 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Ehesachen (`ehesache_wortlaut_und_rechtsprechung`, `lesarten_verzicht_unterscheiden`, `ehesache_teilrechtskraft_lesarten`, `ehesache_folgen_beispiele`, `anwendbarkeit483a_beispiele`):** Die Klagsrücknahme ist bis zur Rechtskraft mit Zustimmung möglich, nach dem Schluss genügt der Verzicht nicht (ohne Zustimmung ausgeschlossen, mit Zustimmung gilt der Wortlaut); der Wortlaut für sich entscheidet die Rücknahme nach dem Schluss mit bloßem Verzicht nicht, die Übertragung auf andere teilrechtskräftige Aussprüche ist eine Lesart; im Verfahren auf Nichtigerklärung oder Feststellung der Ehe gelten §§ 482 und 483 Abs 1, 2 und 4 nicht.
* **Zurücknahme der Berufung (`zuruecknahme_wortlaut_und_rechtsprechung`, `form484_wortlaut_und_rechtsprechung`, `wirksamkeit484_beispiele`, `abkommen484_beispiele`, `folgen484_beispiele`, `organ484_beispiele`, `kostenantrag484_beispiele`, `kostenantragfrist_beispiele`):** Zulässig bis zum Schluss der Verhandlung, Verlust des Rechtsmittels und Kostenpflicht, Kostenantrag in der Verhandlung oder binnen 28 Tagen.
* **Aussetzung und Vortrag (`aussetzung485_beispiele`, `ablauf486_beispiele`, `vortrag486_beispiele`, `vorlesung486_beispiele`, `parteienvortrag486_beispiele`):** Aussetzung auf Antrag bis zur Rechtskraft der Ergänzung, fester Ablauf der Verhandlung, kein Meinungsvortrag des Berichterstatters.
* **Beweisaufnahme und Eid (`beweisaufnahme488_beispiele`, `lesarten_letzterenfalle_unterscheiden`, `sachverstaendige488_beispiele`, `abweichung488_beispiele`, `verlesung488_beispiele`, `eid489_beispiele`, `eid_wortlaut_und_rechtssatz`):** Wiederholung nur bei Notwendigkeit, Verlesung nur nach Hinweis auf Bedenken, eidliche Vernehmung nur unter den Bedingungen des Abs 3; ob die alten Rechtssätze zur Wiederholung der Parteienvernehmung und zum Verbot der eidlichen Vernehmung heute noch gelten, ist eine Eingabe (`rechtssatzGiltNoch`).

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss).
* Die Notfrist des § 484 Abs 3 Satz 3 (vier Wochen) ist 28 Tage ab der Zustellung der Verständigung und rechnet nach § 125 Abs 1 und § 126 Abs 2; Erstreckung ist bei einer Notfrist nicht möglich, Wiedereinsetzung ist nicht modelliert.
* Der Wortlaut des § 489 Abs 1 ist nicht vorhanden (aufgehoben); das RIS führt nur die Anmerkung.
* Die Auswahl der Rechtssätze zu § 484 und § 488 (je 10 von 20 und 59) ist ein Ausschnitt; die Zurücknahme und die Beweisaufnahme sind nicht anhand der Gesamtrechtsprechung ausgelegt.

## Mutationstest

`tools/mutiere.py` (-j 2): 139 Mutanten, 130 gültig, 128 getötet, 2 überlebt, 9 ungültig. Sätze ohne brechenden Mutanten (4 von 26): `anwendbarkeit483a_beispiele`, `form484_wortlaut_und_rechtsprechung`, `vorlesung486_beispiele`, `beweisaufnahme488_beispiele`. Definitionen ohne Killer: keine. Die zwei Überlebenden vertauschen die Argumente von `Wertung.und` (`eidlicheVernehmungGesperrt`) und von `Bevollmaechtigte34.tagesfristEnde` (`kostenantragFristEnde`; Ereignistag und Tage werden addiert): gleichwertig, weil die Verknüpfung kommutativ ist und die Summe gleich bleibt. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig geändert, `ausWertung` gegen `befugnis` getauscht, bei Parametern mit Unterstrich der Parameter wirksam gemacht) und von einem Satz des Moduls gebrochen: `anwendbarkeitInEhesachen` (`anwendbarkeit483a_beispiele`), `formZulaessigNachWortlaut` und `formZulaessigNachRechtsprechung` (`form484_wortlaut_und_rechtsprechung`), `kostenfestsetzungUebertragbar` (`organ484_beispiele`), `vortragsinhaltPflicht` (`vortrag486_beispiele`), `vorzulesen` (`vorlesung486_beispiele`), `beweisaufnahmeBefugt` (`beweisaufnahme488_beispiele`; ein Mutant, der `befugnis` bei der nachträglichen Aufnahme gegen `ausWertung` tauschte, überlebte zunächst, bis der Fall ‚nein‘ zu den Sätzen kam). Damit sind die vier Sätze ohne brechenden Mutanten gebunden.

**Nachlauf nach dem Review (19. Dezember 2026, `tools/mutiere.py --def klagsruecknahmeEhesacheNachWortlaut --def klagsruecknahmeEhesacheNachRechtsprechung --def parteienvernehmungWiederholen --def eidlicheVernehmungNachRechtssatz`, `-j 2`):** Diese Definitionen wurden nach dem Review geändert (Lage mit sieben Feldern, kein Rückgriff auf § 483 Abs 3 in Modul 479, Eingaben `verallgemeinerung` und `rechtssatzGiltNoch`): erster Lauf 24 Mutanten, 20 gültig, 19 getötet, 1 überlebt, 4 ungültig. Der Überlebende ersetzte `&&` durch `||` bei ‚Ehesache und sonstiger Ausspruch teilrechtskräftig‘; der Satz `ehesache_teilrechtskraft_lesarten` hat dafür den Fall ‚keine Ehesache‘ bekommen. Zweiter Lauf: 24 Mutanten, 20 gültig, 20 getötet, 0 überlebt, 4 ungültig. Der Handmutant mit `||` ist ebenfalls getötet.

## Nicht modelliert

Nicht abgebildet sind die Revisions- und Rekursrechtssätze zur Zurückziehung und zur Bekämpfung nachteiliger Feststellungen (RS0042029, RS0135434, RS0118330, RS0110466, RS0035505, RS0042060, RS0041779, RS0041795, RS0041801, RS0041855, RS0123663), die Wiedereinsetzung gegen die Notfrist, das Außerstreitverfahren (RS0126460), die Voraussetzungen der Ablehnung eines Sachverständigen nach § 355 Abs 2 ZPO (RS0040667), die Einzelheiten der Bestimmung des Berichterstatters nach § 10 Abs 2 JN und die Vorlesung durch den Schriftführer im Einzelnen.

* @nicht-modelliert p489/t1/satz1: Absatz 1 ist aufgehoben (Anmerkung des RIS: durch Art. IV Z 89, BGBl. Nr. 135/1983); der Text besteht nur aus dieser Anmerkung, es gibt keinen Rechtssatz zu modellieren.


Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 483a bis 489 ZPO, OGH RS0127189, RS0104364, RS0042041, RS0042075, RS0043461, RS0040667, RS0042256 | `ehesache_wortlaut_und_rechtsprechung`, `zuruecknahme_wortlaut_und_rechtsprechung`, `kostenantrag484_beispiele`, `abweichung488_beispiele`, `eid_wortlaut_und_rechtssatz`

namespace AustrianLawLean.ZPO.Berufungszuruecknahme484

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)

/-! ## Ehesachen (§ 483a) -/

/-- Die Lage der Klagsrücknahme in einer Ehesache (§ 483a Abs 1). -/
structure Lage483a where
  /-- Es handelt sich um eine Ehesache (§ 49 Abs 2 Z 2a JN). -/
  ehesache : Bool
  /-- Die mündliche Verhandlung erster Instanz ist geschlossen. -/
  schlussDerVerhandlungErreicht : Bool
  /-- Das Urteil ist rechtskräftig. -/
  rechtskraftEingetreten : Bool
  /-- Der Beklagte stimmt der Rücknahme zu. -/
  zustimmungDesBeklagten : Bool
  /-- Gleichzeitig wird auf den Anspruch verzichtet. -/
  verzichtGleichzeitig : Bool
  /-- Der Ausspruch, mit dem die Ehe aus Verschulden des Widerklägers geschieden wurde, ist rechtskräftig (der Fall des Rechtssatzes RS0042018). -/
  verschuldensausspruchRechtskraeftig : Bool
  /-- Ein anderer Ausspruch ist (teil)rechtskräftig (nicht der Fall des Rechtssatzes RS0042018). -/
  sonstigerAusspruchTeilrechtskraeftig : Bool

/-- **§ 483a Abs 1 (Wortlaut):** In Ehesachen gilt § 483 Abs 3 letzter Satz sinngemäß mit der Maßgabe, dass der Kläger die Klage auch nach dem Schluss der mündlichen Verhandlung bis zur Rechtskraft des Urteils mit Zustimmung des Beklagten zurücknehmen kann. `besteht`: Rücknahme zulässig (vor dem Schluss der mündlichen Verhandlung erster Instanz mit Zustimmung oder gleichzeitigem Verzicht nach § 483 Abs 3 letzter Satz sinngemäß, nach dem Schluss mit Zustimmung); ohne Ehesache, nach Rechtskraft, oder nach dem Schluss mit bloßem Verzicht regelt der Text nichts (‚nicht geregelt‘). ‚Schluss der mündlichen Verhandlung‘ ist hier der Schluss der Verhandlung erster Instanz, nicht der Schluss der Berufungsverhandlung des § 483 Abs 3 (dort ‚bis zum gleichen Zeitpunkt‘).
    * @key p483a/abs1 -/
def klagsruecknahmeEhesacheNachWortlaut (l : Lage483a) : Ausgang :=
  if !l.ehesache then .nichtGeregelt
  else if l.rechtskraftEingetreten then .nichtGeregelt
  else if l.schlussDerVerhandlungErreicht then (if l.zustimmungDesBeklagten then .besteht else .nichtGeregelt)
  else if l.zustimmungDesBeklagten || l.verzichtGleichzeitig then .besteht
  else .nichtGeregelt

/-- Die Lesarten für den Zeitpunkt, ab dem der Verzicht nicht genügt (OGH RS0042005 nennt keinen Zeitpunkt, RS0127189 den Schluss der Verhandlung). -/
inductive LesartVerzicht where
  /-- Der Verzicht genügt nur nach dem Schluss der mündlichen Verhandlung nicht. -/
  | nurNachSchluss
  /-- Der Verzicht genügt in Ehesachen nie. -/
  | stets
  deriving DecidableEq, Repr

/-- Die Klagsrücknahme in Ehesachen nach der Rechtsprechung: Ist der Ausspruch, mit dem die Ehe aus Verschulden des Widerklägers geschieden wurde, rechtskräftig, ist die Klagszurücknahme nicht mehr möglich (OGH RS0042018, dort die Entscheidung über das Begehren der Klägerin: `ausgeschlossen`). Nach dem Schluss der Verhandlung erster Instanz ist die Rücknahme ‚nur mit Zustimmung‘ des Beklagten zulässig, eine unter Anspruchsverzicht genügt nicht (RS0127189): ‚nur‘ ist eine notwendige Bedingung, ohne Zustimmung ist die Rücknahme nach dem Schluss `ausgeschlossen`; mit Zustimmung gilt der Wortlaut. Vor dem Schluss nennt RS0042005 (‚nur die Rücknahme unter Zustimmung, nicht jedoch unter Anspruchsverzicht‘) keinen Zeitpunkt: Nach der Lesart `stets` ist die Rücknahme unter bloßem Verzicht ohne Zustimmung auch vor dem Schluss `ausgeschlossen`, nach `nurNachSchluss` nicht. Die Übertragung von RS0042018 auf einen anderen teilrechtskräftigen Ausspruch (`sonstigerAusspruchTeilrechtskraeftig`) ist eine Verallgemeinerung; die Eingabe `verallgemeinerung` führt sie ohne Voreinstellung (`ja`: `ausgeschlossen`, `nein`: der Wortlaut gilt, `offen`: `offen`). Sonst gilt der Wortlaut.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 483a Abs 1. -/
def klagsruecknahmeEhesacheNachRechtsprechung (lesart : LesartVerzicht) (verallgemeinerung : Wertung) (l : Lage483a) : Ausgang :=
  if l.ehesache && l.verschuldensausspruchRechtskraeftig then .ausgeschlossen
  else if l.ehesache && !l.rechtskraftEingetreten && l.schlussDerVerhandlungErreicht && !l.zustimmungDesBeklagten then .ausgeschlossen
  else if l.ehesache && !l.rechtskraftEingetreten && !l.zustimmungDesBeklagten && l.verzichtGleichzeitig
      && (match lesart with | .nurNachSchluss => false | .stets => true) then .ausgeschlossen
  else if l.ehesache && l.sonstigerAusspruchTeilrechtskraeftig then
    (match verallgemeinerung with
      | .ja => .ausgeschlossen
      | .nein => klagsruecknahmeEhesacheNachWortlaut l
      | .offen => .offen)
  else klagsruecknahmeEhesacheNachWortlaut l

/-- Die voll obsiegende Partei kann im Scheidungs- und Aufhebungsverfahren ein Rechtsmittel ergreifen, weil sie bis zur Rechtskraft die Klage zurücknehmen kann (OGH RS0042004): `besteht`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 483a Abs 1. -/
def rechtsmittelDerVollObsiegendenPartei (scheidungsOderAufhebungsverfahren : Bool) : Ausgang :=
  if scheidungsOderAufhebungsverfahren then .besteht else .nichtGeregelt

/-- Die Ankündigung oder Erklärung der Klagsrücknahme in der Berufung ist keine Voraussetzung der Beschwer (OGH RS0114148): `ausgeschlossen` im Scheidungsverfahren, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 483a Abs 1. -/
def ankuendigungDerRuecknahmeAlsBeschwer (scheidungsverfahren : Bool) : Ausgang :=
  if scheidungsverfahren then .ausgeschlossen else .nichtGeregelt

/-- Gegen den Beschluss des Berufungsgerichts, mit dem die Unwirksamkeit einer Klagszurücknahme in Ehesachen ausgesprochen wurde, ist der Rekurs zulässig (OGH RS0042010): `besteht`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 483a Abs 1. -/
def rekursGegenUnwirksamkeitsbeschluss (ehesache unwirksamkeitAusgesprochen : Bool) : Ausgang :=
  if ehesache && unwirksamkeitAusgesprochen then .besteht else .nichtGeregelt

/-- Die wirksame Klagszurücknahme hat die Unwirksamkeit des Ersturteils im Umfang der Erklärung zur Folge (OGH RS0042007): `besteht`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 483a Abs 1. -/
def urteilUnwirksamNachRuecknahme (wirksameRuecknahme : Bool) : Ausgang :=
  if wirksameRuecknahme then .besteht else .nichtGeregelt

/-- Das Berufungsgericht hat durch Entscheidung festzustellen, in welchem Umfang das Ersturteil durch die Rücknahme außer Kraft tritt (OGH RS0042013): `besteht` nach erklärter Rücknahme, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 483a Abs 1. -/
def feststellungDesUmfangs (ruecknahmeErklaert : Bool) : Ausgang :=
  if ruecknahmeErklaert then .besteht else .nichtGeregelt

/-- Die Verfahren, für die § 483a Abs 2 etwas anordnet. -/
inductive Verfahren483a where
  /-- Das Verfahren über die Nichtigerklärung oder die Feststellung des Bestehens oder Nichtbestehens einer Ehe. -/
  | nichtigerklaerungOderFeststellung
  /-- Eine andere Ehesache (etwa Scheidung). -/
  | sonstigeEhesache
  /-- Keine Ehesache. -/
  | keineEhesache
  deriving DecidableEq, Repr

/-- Die Vorschriften, die § 483a Abs 2 nennt, und § 483 Abs 3. -/
inductive Norm483a where
  /-- § 482 (Neuerungsverbot). -/
  | p482
  /-- § 483 Abs 1. -/
  | p483Abs1
  /-- § 483 Abs 2. -/
  | p483Abs2
  /-- § 483 Abs 3. -/
  | p483Abs3
  /-- § 483 Abs 4. -/
  | p483Abs4
  deriving DecidableEq, Repr

/-- **§ 483a Abs 2:** Im Verfahren über die Nichtigerklärung oder die Feststellung des Bestehens oder Nichtbestehens einer Ehe sind §§ 482 sowie 483 Abs 1, 2 und 4 nicht anzuwenden: `ausgeschlossen` für diese vier Vorschriften in diesem Verfahren; für § 483 Abs 3 und für andere Verfahren ‚nicht geregelt‘.
    * @key p483a/abs2 -/
def anwendbarkeitInEhesachen (v : Verfahren483a) (n : Norm483a) : Ausgang :=
  match v with
  | .nichtigerklaerungOderFeststellung =>
      match n with
      | .p482 => .ausgeschlossen
      | .p483Abs1 => .ausgeschlossen
      | .p483Abs2 => .ausgeschlossen
      | .p483Abs3 => .nichtGeregelt
      | .p483Abs4 => .ausgeschlossen
  | .sonstigeEhesache => .nichtGeregelt
  | .keineEhesache => .nichtGeregelt

/-! ## Zurücknahme der Berufung (§ 484) -/

/-- **§ 484 Abs 1 Satz 1 (Wortlaut):** Die Zurücknahme der Berufung ist bis zum Schluss der mündlichen Berufungsverhandlung zulässig: `besteht`, wenn eine Verhandlung abgehalten wird und ihr Schluss noch nicht erreicht ist; ohne Verhandlung oder nach dem Schluss regelt der Satz nichts (‚nicht geregelt‘).
    * @key p484/abs1/satz1 -/
def zuruecknahmeNachWortlaut (verhandlungAbgehalten schlussErreicht : Bool) : Ausgang :=
  if !verhandlungAbgehalten then .nichtGeregelt
  else if schlussErreicht then .nichtGeregelt
  else .besteht

/-- Die Zurücknahme nach der Rechtsprechung: Nach Entscheidung und Abgabe des Aktes an die Kanzlei ist die Zurückziehung nicht mehr zulässig (OGH RS0104364: `ausgeschlossen`); sonst gilt der Wortlaut.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 484 Abs 1. -/
def zuruecknahmeNachRechtsprechung (verhandlungAbgehalten schlussErreicht nachEntscheidungUndAbgabeAnKanzlei : Bool) : Ausgang :=
  if nachEntscheidungUndAbgabeAnKanzlei then .ausgeschlossen
  else zuruecknahmeNachWortlaut verhandlungAbgehalten schlussErreicht

/-- Die Formen der Zurücknahme der Berufung. -/
inductive Form484 where
  /-- Die Erklärung bei der mündlichen Verhandlung. -/
  | erklaerungInDerVerhandlung
  /-- Ein Schriftsatz beim Berufungsgericht. -/
  | schriftsatzBeimBerufungsgericht
  /-- Die Zahlung des zuerkannten Betrags an den Gegner. -/
  | zahlungAnDenGegner
  deriving DecidableEq, Repr

/-- **§ 484 Abs 1 Satz 2 (Wortlaut):** Die Zurücknahme kann bei der mündlichen Verhandlung erklärt werden oder mittels Überreichung eines Schriftsatzes beim Berufungsgericht erfolgen: `besteht` für beide Formen; die Zahlung an den Gegner nennt der Text nicht (‚nicht geregelt‘).
    * @key p484/abs1/satz2 -/
def formZulaessigNachWortlaut (f : Form484) : Ausgang :=
  match f with
  | .erklaerungInDerVerhandlung => .besteht
  | .schriftsatzBeimBerufungsgericht => .besteht
  | .zahlungAnDenGegner => .nichtGeregelt

/-- Die Form nach der Rechtsprechung: Die Zurücknahme muss dem Gericht gegenüber ausdrücklich erklärt werden; die Zahlung an den Gegner ist keine Zurücknahme (OGH RS0042041: `ausgeschlossen`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 484 Abs 1. -/
def formZulaessigNachRechtsprechung (f : Form484) : Ausgang :=
  match f with
  | .erklaerungInDerVerhandlung => .besteht
  | .schriftsatzBeimBerufungsgericht => .besteht
  | .zahlungAnDenGegner => .ausgeschlossen

/-- Die Zurücknahme durch Schriftsatz wird mit dem Einlangen bei Gericht wirksam, ohne dass es einer Verständigung des Gegners oder der Kenntnisnahme durch das Gericht bedarf (OGH RS0039897); fehlt die erforderliche Unterschrift (etwa eines Rechtsanwalts), ist sie unwirksam (OGH RS0042035). `besteht`: wirksam; `ausgeschlossen`: unwirksam; vor dem Einlangen ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 484. -/
def zuruecknahmeWirksam (schriftsatzEingelangt erforderlicheUnterschriftVorhanden : Bool) : Ausgang :=
  if !schriftsatzEingelangt then .nichtGeregelt
  else if erforderlicheUnterschriftVorhanden then .besteht
  else .ausgeschlossen

/-- War die Zurückziehung unwirksam, kann das Berufungsverfahren ohne weiteres fortgesetzt werden; der Beschluss über die Kenntnisnahme hat keine rechtliche Wirkung (OGH RS0042035): `besteht`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 484. -/
def berufungsverfahrenFortsetzbar (zuruecknahmeUnwirksam : Bool) : Ausgang :=
  if zuruecknahmeUnwirksam then .besteht else .nichtGeregelt

/-- **§ 484 Abs 1 Satz 3:** Wird der Schriftsatz noch vor Beginn der mündlichen Berufungsverhandlung überreicht, kann der Vorsitzende des Senats als Einzelrichter anordnen, dass von der anberaumten Tagsatzung abzukommen sei (Befugnis): `besteht`, sonst ‚nicht geregelt‘.
    * @key p484/abs1/satz3 -/
def abkommenVonTagsatzungBefugt (schriftsatzVorBeginnUeberreicht : Bool) : Ausgang :=
  if schriftsatzVorBeginnUeberreicht then .besteht else .nichtGeregelt

/-- **§ 484 Abs 2 (Verlust des Rechtsmittels):** Die Zurücknahme hat den Verlust des Rechtsmittels zur Folge: `besteht` bei wirksamer Zurücknahme, sonst ‚nicht geregelt‘.
    * @key p484/abs2 -/
def rechtsmittelVerloren (zuruecknahmeWirksam : Bool) : Ausgang :=
  if zuruecknahmeWirksam then .besteht else .nichtGeregelt

/-- **§ 484 Abs 2 (Kosten):** Die Zurücknahme hat auch die Verpflichtung zur Folge, die durch das Rechtsmittel entstandenen und die dem Gegner verursachten Kosten zu tragen: `besteht` bei wirksamer Zurücknahme, sonst ‚nicht geregelt‘.
    * @key p484/abs2 -/
def kostentragungspflicht (zuruecknahmeWirksam : Bool) : Ausgang :=
  if zuruecknahmeWirksam then .besteht else .nichtGeregelt

/-- Das Organ, das über den Kostenersatz entscheidet (§ 484 Abs 3 Satz 1). -/
inductive Organ484 where
  /-- Das Berufungsgericht. -/
  | berufungsgericht
  /-- Der Vorsitzende des Senats als Einzelrichter durch Beschluss. -/
  | vorsitzenderAlsEinzelrichter
  deriving DecidableEq, Repr

/-- **§ 484 Abs 3 Satz 1:** Über die Verpflichtung zum Kostenersatz entscheidet das Berufungsgericht, wenn aber der Vorsitzende angeordnet hat, dass von der Tagsatzung abzukommen sei, der Vorsitzende als Einzelrichter durch Beschluss.
    * @key p484/abs3/satz1 -/
def kostenentscheidungOrgan (abkommenAngeordnet : Bool) : Organ484 :=
  if abkommenAngeordnet then .vorsitzenderAlsEinzelrichter else .berufungsgericht

/-- **§ 484 Abs 3 Satz 2:** Im ersten Fall (Entscheidung des Berufungsgerichts) kann die Festsetzung des Kostenbetrags einem Senatsmitglied übertragen werden (Befugnis): `besteht` beim Berufungsgericht; beim Einzelrichter ‚nicht geregelt‘.
    * @key p484/abs3/satz2 -/
def kostenfestsetzungUebertragbar (o : Organ484) : Ausgang :=
  match o with
  | .berufungsgericht => .besteht
  | .vorsitzenderAlsEinzelrichter => .nichtGeregelt

/-- Das Ende der Notfrist für den Kostenantrag: 28 Tage (vier Wochen) ab der Zustellung der Verständigung (`Bevollmaechtigte34.tagesfristEnde`; der Zustellungstag zählt nicht mit; fällt das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, endet sie am nächsten anderen Tag).
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    * @key p484/abs3/satz3 -/
def kostenantragFristEnde (k : Fristkalender) (verstaendigung : Tag) : Tag :=
  letzterTag (fun a => tagesfristEnde k a 28) verstaendigung

/-- **§ 484 Abs 3 Satz 3:** Der Kostenantrag ist bei sonstigem Ausschluss bei der mündlichen Berufungsverhandlung, wenn aber keine abgehalten worden ist, binnen einer Notfrist von vier Wochen nach Verständigung des Berufungsgegners von der Zurücknahme durch das Gericht zu stellen. `besteht`: rechtzeitig; `ausgeschlossen`: Ausschluss (nicht in der Verhandlung oder nach Fristende gestellt); ‚nicht geregelt‘: Es wurde noch nicht verständigt, die Frist läuft nicht.
    * @key p484/abs3/satz3 -/
def kostenantragRechtzeitig (k : Fristkalender) (verhandlungAbgehalten antragInVerhandlungGestellt : Bool)
    (verstaendigung : Option Tag) (antragstag : Tag) : Ausgang :=
  if verhandlungAbgehalten then (if antragInVerhandlungGestellt then .besteht else .ausgeschlossen)
  else match verstaendigung with
    | none => .nichtGeregelt
    | some v => if antragstag ≤ kostenantragFristEnde k v then .besteht else .ausgeschlossen

/-! ## Aussetzung bei Ergänzung des Urteils (§ 485) -/

/-- Die Lesart zum Verweis des § 485 seit der Umnummerierung. -/
inductive Lesart485 where
  /-- Der Wortlaut „§. 423“ bleibt. -/
  | wortlaut
  /-- Der Zweck der Novelle: § 420. -/
  | novellenzweck
  deriving DecidableEq, Repr

/-- **§ 485 Satz 1 und 2 (Aussetzung):** Die Verhandlung über die Berufung gegen ein Urteil, dessen Ergänzung nach § 420 (bis 23. Dezember 2026 § 423) beantragt wurde, kann auf Antrag ausgesetzt werden (Befugnis): `besteht`, wenn beides zutrifft, sonst ‚nicht geregelt‘.
    * @key p485/t1/satz1
    * @key p485/t1/satz2 -/
def aussetzungBefugt (ergaenzungNach423Beantragt antragAufAussetzung : Bool) : Ausgang :=
  if ergaenzungNach423Beantragt && antragAufAussetzung then .besteht else .nichtGeregelt

/-- **§ 485 nach dem 23. Dezember 2026:** Gilt die Aussetzung für die Ergänzung nach § 420? Bis dahin wie bisher; danach nach dem Wortlaut (Verweis auf § 423, der keine Ergänzung mehr regelt) `nichtGeregelt`, nach dem Zweck der Novelle wie `aussetzungBefugt`.
    * @key p485/t1/satz2 -/
def aussetzungNachASRUN (l : Lesart485) (tag : AustrianLawLean.AVG.Fristen.Tag) (ergaenzungBeantragt antragAufAussetzung : Bool) : Ausgang :=
  if AustrianLawLean.ZPO.AntiSlapp.inKraftASRUN tag && l == .wortlaut then .nichtGeregelt
  else aussetzungBefugt ergaenzungBeantragt antragAufAussetzung

theorem lesarten485_weichen_ab :
    aussetzungNachASRUN .wortlaut (AustrianLawLean.AVG.Fristen.tagNr 2026 12 24) true true = .nichtGeregelt ∧
    aussetzungNachASRUN .novellenzweck (AustrianLawLean.AVG.Fristen.tagNr 2026 12 24) true true = .besteht ∧
    aussetzungNachASRUN .wortlaut (AustrianLawLean.AVG.Fristen.tagNr 2026 12 23) true true = .besteht := by decide +kernel

/-- **§ 485 Satz 2 (Ende):** Die Aussetzung dauert, bis entweder das Ergänzungsurteil ohne Berufung rechtskräftig geworden oder die Berufung dagegen an das Berufungsgericht gelangt ist: `besteht` (Aussetzung endet), wenn eines davon eingetreten ist; sonst `ausgeschlossen` (dauert an).
    * @key p485/t1/satz2 -/
def aussetzungEndet (ergaenzungsurteilRechtskraeftigOhneBerufung berufungGegenErgaenzungAngelangt : Bool) : Ausgang :=
  if ergaenzungsurteilRechtskraeftigOhneBerufung || berufungGegenErgaenzungAngelangt then .besteht else .ausgeschlossen

/-- **§ 485 Satz 3:** Im letzteren Fall (Berufung gegen das Ergänzungsurteil ist angelangt) ist die Verhandlung über beide Berufungen zu verbinden: `besteht`, sonst ‚nicht geregelt‘.
    * @key p485/t1/satz3 -/
def verhandlungenVerbunden (berufungGegenErgaenzungAngelangt : Bool) : Ausgang :=
  if berufungGegenErgaenzungAngelangt then .besteht else .nichtGeregelt

/-- Die Ergänzung der Entscheidung hemmt oder unterbricht die Rechtsmittelfrist gegen die ergänzungsbedürftige Entscheidung nicht (OGH RS0041786 zu §§ 424, 485): `ausgeschlossen`, wenn eine Ergänzung beantragt oder gefällt wurde, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 485. -/
def hemmungDerRechtsmittelfrist (ergaenzungBeantragtOderGefaellt : Bool) : Ausgang :=
  if ergaenzungBeantragtOderGefaellt then .ausgeschlossen else .nichtGeregelt

/-! ## Verhandlungsablauf und Vortrag (§ 486) -/

/-- Die Schritte der mündlichen Berufungsverhandlung nach § 486. -/
inductive Schritt486 where
  /-- Der Aufruf der Sache. -/
  | aufruf
  /-- Der Vortrag des Berichterstatters. -/
  | vortragDesBerichterstatters
  /-- Das Vorlesen der Anträge und des angefochtenen Urteilsteils durch den Schriftführer. -/
  | vorlesenDurchSchriftfuehrer
  /-- Die Vorträge der Parteien. -/
  | parteienvortraege
  deriving DecidableEq, Repr

/-- **§ 486 Abs 1, 3 und 4 Satz 1 (Reihenfolge):** Die Verhandlung beginnt nach dem Aufruf mit dem Vortrag eines Mitglieds des Senats als Berichterstatter (Abs 1); sodann sind die Anträge und der angefochtene Teil des Urteils vorzulesen (Abs 3); hierauf werden die Parteien mit ihren Vorträgen gehört (Abs 4 Satz 1). Der Nachfolger jedes Schritts; nach den Parteivorträgen regelt § 486 nichts.
    * @key p486/abs1
    * @key p486/abs3
    * @key p486/abs4/satz1 -/
def nachfolger (s : Schritt486) : Option Schritt486 :=
  match s with
  | .aufruf => some .vortragDesBerichterstatters
  | .vortragDesBerichterstatters => some .vorlesenDurchSchriftfuehrer
  | .vorlesenDurchSchriftfuehrer => some .parteienvortraege
  | .parteienvortraege => none

/-- Der Inhalt des Vortrags des Berichterstatters (§ 486 Abs 2 Satz 1). -/
inductive Inhalt486 where
  /-- Der Sachverhalt und der bisherige Gang des Rechtsstreits. -/
  | sachverhaltUndGang
  /-- Das Wesentliche der im Berufungsverfahren erstatteten Schriften. -/
  | wesentlichesDerSchriften
  /-- Die sich ergebenden Streitpunkte. -/
  | streitpunkte
  deriving DecidableEq, Repr

/-- **§ 486 Abs 2 Satz 1:** Der Berichterstatter hat mit Hilfe der Prozessakten den Sachverhalt und den bisherigen Gang des Rechtsstreits, soweit dies zum Verständnis der Berufungsanträge und zur Prüfung der Richtigkeit des Urteils und der Berufungsgründe erforderlich ist, dann das Wesentliche der Schriften darzulegen und die Streitpunkte zu bezeichnen. `besteht` für das Wesentliche der Schriften und die Streitpunkte; für den Sachverhalt und den Gang `besteht`, `ausgeschlossen` oder `offen` je nach der Eingabe ‚erforderlich‘ (`ja`, `nein`, `offen`).
    * @key p486/abs2/satz1 -/
def vortragsinhaltPflicht (sachverhaltErforderlich : Wertung) (i : Inhalt486) : Ausgang :=
  match i with
  | .sachverhaltUndGang => befugnis sachverhaltErforderlich
  | .wesentlichesDerSchriften => .besteht
  | .streitpunkte => .besteht

/-- **§ 486 Abs 2 Satz 2:** Der Vortragende darf seine Ansicht über die zu fällende Entscheidung nicht äußern: `ausgeschlossen` für den Berichterstatter, sonst ‚nicht geregelt‘.
    * @key p486/abs2/satz2 -/
def ansichtsaeusserung (istVortragender : Bool) : Ausgang :=
  if istVortragender then .ausgeschlossen else .nichtGeregelt

/-- Der Gegenstand der Vorlesung durch den Schriftführer (§ 486 Abs 3). -/
inductive Vorlesung486 where
  /-- Die Anträge der Parteien. -/
  | antraege
  /-- Der durch die Berufung getroffene Teil des Urteils samt Entscheidungsgründen. -/
  | angefochtenerUrteilsteil
  /-- Die bezüglichen Teile des Verhandlungsprotokolls erster Instanz. -/
  | protokollteileErsterInstanz
  deriving DecidableEq, Repr

/-- **§ 486 Abs 3:** Vorzulesen sind die Anträge der Parteien und der durch die Berufung getroffene Teil des Urteils samt Gründen (`besteht`) und, wenn es der Vorsitzende oder der Senat für zweckdienlich erachten, auch die bezüglichen Teile des Protokolls erster Instanz (je nach Eingabe `besteht`, `ausgeschlossen` oder `offen`).
    * @key p486/abs3 -/
def vorzulesen (g : Vorlesung486) (zweckdienlich : Wertung) : Ausgang :=
  match g with
  | .antraege => .besteht
  | .angefochtenerUrteilsteil => .besteht
  | .protokollteileErsterInstanz => befugnis zweckdienlich

/-- **§ 486 Abs 4 Satz 1:** Die Parteien werden mit ihren Vorträgen gehört: `besteht` in der mündlichen Verhandlung, sonst ‚nicht geregelt‘.
    * @key p486/abs4/satz1 -/
def parteienvortraegeGehoert (verhandlungAbgehalten : Bool) : Ausgang :=
  if verhandlungAbgehalten then .besteht else .nichtGeregelt

/-- **§ 486 Abs 4 Satz 2:** Stimmt der Vortrag einer Partei mit dem Inhalt der Prozessakten nicht überein, hat der Vorsitzende darauf aufmerksam zu machen: `besteht` bei Abweichung, sonst ‚nicht geregelt‘.
    * @key p486/abs4/satz2 -/
def hinweisBeiAbweichung (vortragWeichtVonDenAktenAb : Bool) : Ausgang :=
  if vortragWeichtVonDenAktenAb then .besteht else .nichtGeregelt

/-- Werden in der mündlichen Berufungsverhandlung keine Parteienvorträge erstattet, ist das Berufungsverfahren erheblich mangelhaft (OGH RS0042075): `besteht`, wenn verhandelt wurde und keine erstattet wurden, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 486 Abs 4. -/
def verfahrensmangelOhneParteienvortrag (verhandlungAbgehalten parteienvortraegeErstattet : Bool) : Ausgang :=
  if verhandlungAbgehalten && !parteienvortraegeErstattet then .besteht else .nichtGeregelt

/-- Das Recht der Parteien auf mündlichen Vortrag ist unverzichtbar (OGH RS0042075): Ein Verzicht ist `ausgeschlossen`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 486 Abs 4. -/
def verzichtAufParteienvortrag (verzichtErklaert : Bool) : Ausgang :=
  if verzichtErklaert then .ausgeschlossen else .nichtGeregelt

/-- Das Berufungsgericht muss sich vor der Abänderung des Ersturteils mit den Beweisrügen der in erster Instanz siegreichen Partei auseinandersetzen (OGH RS0041806): `besteht`, wenn es abändern will und eine Beweisrüge in der Beantwortung erhoben wurde, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 486. -/
def auseinandersetzungMitBeweisruege (abaenderungDesErsturteils beweisruegeInDerBeantwortung : Bool) : Ausgang :=
  if abaenderungDesErsturteils && beweisruegeInDerBeantwortung then .besteht else .nichtGeregelt

/-- Ist der Vorsitzende zugleich Berichterstatter, begründet das keine Nichtigkeit nach § 477 Abs 1 Z 2 (OGH RS0041520, RS0042086): `ausgeschlossen`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 486 Abs 1. -/
def nichtigkeitBeiVorsitzendemAlsBerichterstatter (vorsitzenderIstBerichterstatter : Bool) : Ausgang :=
  if vorsitzenderIstBerichterstatter then .ausgeschlossen else .nichtGeregelt

/-- Ist der Vorsitzende zugleich Berichterstatter, ist das kein Verfahrensmangel (OGH RS0041520: `ausgeschlossen`); RS0042086 spricht dagegen von einem Verstoß gegen § 10 Abs 2 JN, ohne ihn als Verfahrensmangel zu bezeichnen.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 486 Abs 1. -/
def verfahrensmangelBeiVorsitzendemAlsBerichterstatter (vorsitzenderIstBerichterstatter : Bool) : Ausgang :=
  if vorsitzenderIstBerichterstatter then .ausgeschlossen else .nichtGeregelt

/-! ## Beweisaufnahme (§ 488) -/

/-- Die Arten der Beweisaufnahme des Berufungssenats (§ 488 Abs 1). -/
inductive Beweisaufnahme488 where
  /-- Beweise zur Unterstützung oder Bekämpfung der Berufungsgründe. -/
  | zurUnterstuetzungOderBekaempfungDerBerufungsgruende
  /-- Wiederholung oder Ergänzung einer Beweisaufnahme erster Instanz. -/
  | wiederholungOderErgaenzung
  /-- Nachträgliche Aufnahme der in erster Instanz erfolglos angebotenen Beweise. -/
  | nachtraeglicheAufnahmeAngebotener
  deriving DecidableEq, Repr

/-- **§ 488 Abs 1:** Der Berufungssenat kann nicht bloß die zur Unterstützung oder Bekämpfung der Berufungsgründe dienenden Beweise aufnehmen, sondern, wenn dies zur Entscheidung über die Berufungsanträge notwendig erscheint, auch eine Beweisaufnahme erster Instanz wiederholen oder ergänzen und erfolglos angebotene Beweise nachträglich aufnehmen (Befugnis). `besteht` für die erste Art; für die beiden anderen `besteht`, `ausgeschlossen` oder `offen` je nach der Eingabe ‚notwendig‘.
    * @key p488/abs1 -/
def beweisaufnahmeBefugt (art : Beweisaufnahme488) (notwendigBehufsEntscheidung : Wertung) : Ausgang :=
  match art with
  | .zurUnterstuetzungOderBekaempfungDerBerufungsgruende => .besteht
  | .wiederholungOderErgaenzung => befugnis notwendigBehufsEntscheidung
  | .nachtraeglicheAufnahmeAngebotener => befugnis notwendigBehufsEntscheidung

/-- Die Lesarten für ‚im letzteren Falle‘ in § 488 Abs 2. -/
inductive LesartLetzterenFalle where
  /-- Gemeint ist nur die nachträgliche Aufnahme erfolglos angebotener Beweise. -/
  | nurNachtraeglicheAufnahme
  /-- Gemeint sind die Wiederholung oder Ergänzung und die nachträgliche Aufnahme. -/
  | wiederholungErgaenzungUndNachtraeglicheAufnahme
  deriving DecidableEq, Repr

/-- **§ 488 Abs 2:** Im letzteren Fall sowie wenn ein Augenschein ergänzt werden soll, kann der Berufungssenat das Beweisverfahren nach den Vorschriften erster Instanz selbst durchführen oder durch einen beauftragten oder ersuchten Richter vornehmen lassen (Befugnis). `besteht`, wenn die Art unter die Lesart fällt oder ein Augenschein ergänzt wird, sonst ‚nicht geregelt‘.
    * @key p488/abs2 -/
def durchfuehrungBefugt (lesart : LesartLetzterenFalle) (art : Beweisaufnahme488) (augenscheinErgaenzt : Bool) : Ausgang :=
  if augenscheinErgaenzt then .besteht
  else match lesart with
    | .nurNachtraeglicheAufnahme =>
        match art with
        | .nachtraeglicheAufnahmeAngebotener => .besteht
        | .wiederholungOderErgaenzung => .nichtGeregelt
        | .zurUnterstuetzungOderBekaempfungDerBerufungsgruende => .nichtGeregelt
    | .wiederholungErgaenzungUndNachtraeglicheAufnahme =>
        match art with
        | .nachtraeglicheAufnahmeAngebotener => .besteht
        | .wiederholungOderErgaenzung => .besteht
        | .zurUnterstuetzungOderBekaempfungDerBerufungsgruende => .nichtGeregelt

/-- **§ 488 Abs 3:** Wurde in erster Instanz ein Sachverständigenbeweis geführt, kann der Berufungssenat ihn unter Bestellung anderer Sachverständiger neuerlich vornehmen lassen (Befugnis): `besteht`, sonst ‚nicht geregelt‘.
    * @key p488/abs3 -/
def sachverstaendigenbeweisNeuVornehmen (inErsterInstanzGefuehrt : Bool) : Ausgang :=
  if inErsterInstanzGefuehrt then .besteht else .nichtGeregelt

/-- Ein Sachverständiger kann unter den Voraussetzungen des § 355 Abs 2 zweiter Satz auch noch im Verfahren zweiter Instanz abgelehnt werden (OGH RS0040667): `besteht`, wenn sie vorliegen, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 488 Abs 3. -/
def sachverstaendigerAblehnbarInZweiterInstanz (voraussetzungenDesAblehnungsrechts : Bool) : Ausgang :=
  if voraussetzungenDesAblehnungsrechts then .besteht else .nichtGeregelt

/-- Das Gutachten eines mit Erfolg abgelehnten Sachverständigen darf nicht mehr als Prozessstoff berücksichtigt werden (OGH RS0040667): `ausgeschlossen` nach erfolgreicher Ablehnung, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 488 Abs 3. -/
def gutachtenVerwertbarNachAblehnung (erfolgreichAbgelehnt : Bool) : Ausgang :=
  if erfolgreichAbgelehnt then .ausgeschlossen else .nichtGeregelt

/-- **§ 488 Abs 4 (Sperre):** Erwägt das Berufungsgericht, von den Feststellungen des Erstgerichts abzuweichen, darf es nur dann von der neuerlichen Aufnahme eines in erster Instanz unmittelbar aufgenommenen Beweises Abstand nehmen und sich mit der Verlesung des Protokolls begnügen, wenn es vorher den Parteien bekanntgegeben hat, dass es Bedenken gegen die Würdigung habe, und ihnen Gelegenheit gegeben hat, eine neuerliche Aufnahme zu beantragen. `besteht`: Die Sperre greift (Verlesung genügt nicht); `ausgeschlossen`: Sie greift nicht; ‚nicht geregelt‘: Abs 4 ist nicht anwendbar (keine Abweichung erwogen oder kein unmittelbar aufgenommener Beweis).
    * @key p488/abs4 -/
def verlesungGesperrt (erwaegtAbzuweichen unmittelbarAufgenommen bedenkenBekanntgegeben gelegenheitZurAntragstellung : Bool) : Ausgang :=
  if !(erwaegtAbzuweichen && unmittelbarAufgenommen) then .nichtGeregelt
  else if bedenkenBekanntgegeben && gelegenheitZurAntragstellung then .ausgeschlossen
  else .besteht

/-- Weicht das Berufungsgericht von den Feststellungen ab oder ergänzt es sie, ohne die Beweisaufnahme zu wiederholen (auch durch Verlesen nach Belehrung nach Abs 4), ist das ein Verfahrensmangel (OGH RS0043461, RS0043026, RS0040278): `besteht`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 488. -/
def verfahrensmangelBeiAbweichung (abgewichenOderErgaenzt beweisWiederholt : Bool) : Ausgang :=
  if abgewichenOderErgaenzt && !beweisWiederholt then .besteht else .nichtGeregelt

/-- Entspricht die Belehrung dem Abs 4, kann das Berufungsgericht mangels Widerspruchs der Parteien die erstinstanzlichen Protokolle verlesen (OGH RS0112459): `besteht`, sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 488 Abs 4. -/
def verlesungZulaessigNachBelehrung (belehrungEntsprichtAbs4 widerspruchDerParteien : Bool) : Ausgang :=
  if belehrungEntsprichtAbs4 && !widerspruchDerParteien then .besteht else .nichtGeregelt

/-- Hat das Berufungsgericht keine Bedenken gegen die Beweiswürdigung des Erstgerichts, ist es nicht verpflichtet, auf einzelne Zeugenaussagen einzugehen (OGH RS0042170): `ausgeschlossen` (keine Pflicht), sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 488. -/
def eingehenAufEinzelneAussagen (bedenkenGegenWuerdigung : Bool) : Ausgang :=
  if !bedenkenGegenWuerdigung then .ausgeschlossen else .nichtGeregelt

/-! ## Eidliche Vernehmung (§ 489) -/

/-- **§ 489 Abs 2:** Wird vom Berufungssenat die neuerliche eidliche Vernehmung einer bereits in erster Instanz eidlich abgehörten Partei angeordnet, ist sie unter Erinnerung an den in erster Instanz abgelegten Eid zu vernehmen: `besteht` in diesem Fall, sonst ‚nicht geregelt‘.
    * @key p489/abs2 -/
def erinnerungAnEid (neuerlicheEidlicheVernehmungAngeordnet inErsterInstanzEidlichAbgehoert : Bool) : Ausgang :=
  if neuerlicheEidlicheVernehmungAngeordnet && inErsterInstanzEidlichAbgehoert then .besteht else .nichtGeregelt

/-- **§ 489 Abs 3 (Sperre):** Das Berufungsgericht kann die eidliche Vernehmung einer Partei, die in erster Instanz die Vernehmung oder die eidliche Aussage verweigert hat, nur dann anordnen, wenn es die Überzeugung gewonnen hat, dass die Partei genügende Gründe hatte, die Vernehmung zu verweigern, und dass diese Gründe seither weggefallen sind. `besteht`: Die Sperre greift (eine der beiden Bedingungen fehlt); `ausgeschlossen`: Sie greift nicht (beide erfüllt); `offen`: eine Bedingung steht nicht fest; ‚nicht geregelt‘: Die Partei hat nicht verweigert.
    * @key p489/abs3 -/
def eidlicheVernehmungGesperrt (inErsterInstanzVerweigert : Bool) (ueberzeugungGenuegendeGruende gruendeWeggefallen : Wertung) : Ausgang :=
  if !inErsterInstanzVerweigert then .nichtGeregelt
  else match Wertung.und ueberzeugungGenuegendeGruende gruendeWeggefallen with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen

/-- Das Berufungsgericht ist nicht verpflichtet, die in erster Instanz beeidete Partei neuerlich eidlich zu vernehmen (OGH RS0042092): `ausgeschlossen` (keine Pflicht), sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 489. -/
def neuerlicheEidlicheVernehmungPflicht (inErsterInstanzBeeidet : Bool) : Ausgang :=
  if inErsterInstanzBeeidet then .ausgeschlossen else .nichtGeregelt

/-- Bei Bedenken gegen die Beweiswürdigung ist das Berufungsgericht verpflichtet, die Parteienvernehmung zu wiederholen, auch wenn eine Partei in erster Instanz unter Eid vernommen wurde (OGH RS0042256). Der Rechtssatz stammt aus einer Entscheidung von 1925 (2Ob470/25), vermutlich auf der Grundlage des 1983 aufgehobenen § 489 Abs 1; ob er neben § 488 Abs 1 (das nur eine Befugnis zur Wiederholung kennt) und § 489 Abs 3 gilt, ist nicht geprüft. Die Eingabe `rechtssatzGiltNoch` führt diese Lesart ohne Voreinstellung: `ja`: bei Bedenken `besteht` (Pflicht); `nein`: ‚nicht geregelt‘; `offen`: `offen`. Ohne Bedenken regelt der Rechtssatz nichts (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 489. -/
def parteienvernehmungWiederholen (bedenkenGegenBeweiswuerdigung : Bool) (rechtssatzGiltNoch : Wertung) : Ausgang :=
  if bedenkenGegenBeweiswuerdigung then Ausgang.ausWertung rechtssatzGiltNoch else .nichtGeregelt

/-- Das Berufungsgericht darf die Partei nicht unter Eid vernehmen (OGH RS0042256, Entscheidung von 1925). § 489 Abs 3 erlaubt die eidliche Vernehmung einer Partei, die in erster Instanz die Vernehmung oder die eidliche Aussage verweigert hat, unter den dort genannten Bedingungen (`eidlicheVernehmungGesperrt`); der Rechtssatz kann dem widersprechen. Geltung neben § 489 Abs 3 nicht geprüft; die Eingabe `rechtssatzGiltNoch` führt die Lesart ohne Voreinstellung: `ja`: bei Wiederholung der Parteienvernehmung `ausgeschlossen`; `nein`: ‚nicht geregelt‘ (der Wortlaut des Abs 3 gilt); `offen`: `offen`. Ohne Wiederholung ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 489. -/
def eidlicheVernehmungNachRechtssatz (parteienvernehmungWirdWiederholt : Bool) (rechtssatzGiltNoch : Wertung) : Ausgang :=
  if parteienvernehmungWirdWiederholt then
    (match rechtssatzGiltNoch with
      | .ja => .ausgeschlossen
      | .nein => .nichtGeregelt
      | .offen => .offen)
  else .nichtGeregelt

/-! ## Sätze -/

def ehe : Lage483a := ⟨true, false, false, false, false, false, false⟩

theorem ehesache483a_beispiele :
    klagsruecknahmeEhesacheNachWortlaut { ehe with zustimmungDesBeklagten := true } = .besteht ∧
    klagsruecknahmeEhesacheNachWortlaut { ehe with verzichtGleichzeitig := true } = .besteht ∧
    klagsruecknahmeEhesacheNachWortlaut ehe = .nichtGeregelt ∧
    klagsruecknahmeEhesacheNachWortlaut { ehe with schlussDerVerhandlungErreicht := true, zustimmungDesBeklagten := true } = .besteht ∧
    klagsruecknahmeEhesacheNachWortlaut { ehe with rechtskraftEingetreten := true, zustimmungDesBeklagten := true } = .nichtGeregelt ∧
    klagsruecknahmeEhesacheNachWortlaut { ehe with ehesache := false, zustimmungDesBeklagten := true } = .nichtGeregelt := by decide

/-- Nach dem Schluss der Verhandlung liefert der Wortlaut bei bloßem Verzicht ‚nicht geregelt‘, die Rechtsprechung `ausgeschlossen` (RS0127189); ist der Ausspruch teilrechtskräftig, ist die Rücknahme auch mit Zustimmung ausgeschlossen (RS0042018). -/
theorem ehesache_wortlaut_und_rechtsprechung :
    klagsruecknahmeEhesacheNachWortlaut { ehe with schlussDerVerhandlungErreicht := true, verzichtGleichzeitig := true } = .nichtGeregelt ∧
    klagsruecknahmeEhesacheNachWortlaut { ehe with schlussDerVerhandlungErreicht := true } = .nichtGeregelt ∧
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .nein { ehe with schlussDerVerhandlungErreicht := true, verzichtGleichzeitig := true } = .ausgeschlossen ∧
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .nein { ehe with schlussDerVerhandlungErreicht := true } = .ausgeschlossen ∧
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .nein { ehe with schlussDerVerhandlungErreicht := true, zustimmungDesBeklagten := true, verzichtGleichzeitig := true } = .besteht ∧
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .nein { ehe with schlussDerVerhandlungErreicht := true, zustimmungDesBeklagten := true } = .besteht ∧
    klagsruecknahmeEhesacheNachWortlaut { ehe with zustimmungDesBeklagten := true, verschuldensausspruchRechtskraeftig := true } = .besteht ∧
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .nein { ehe with zustimmungDesBeklagten := true, verschuldensausspruchRechtskraeftig := true } = .ausgeschlossen ∧
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .nein { ehe with ehesache := false, verzichtGleichzeitig := true, schlussDerVerhandlungErreicht := true } = .nichtGeregelt ∧
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .nein { ehe with rechtskraftEingetreten := true, schlussDerVerhandlungErreicht := true, verzichtGleichzeitig := true } = .nichtGeregelt := by decide

/-- RS0042018 betrifft den rechtskräftigen Verschuldensausspruch; für einen anderen teilrechtskräftigen Ausspruch ist die Übertragung eine Lesart: `ja` schließt die Rücknahme aus, `nein` lässt es beim Wortlaut (`besteht` mit Zustimmung), `offen` ist `offen`. -/
theorem ehesache_teilrechtskraft_lesarten :
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .ja { ehe with zustimmungDesBeklagten := true, sonstigerAusspruchTeilrechtskraeftig := true } = .ausgeschlossen ∧
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .nein { ehe with zustimmungDesBeklagten := true, sonstigerAusspruchTeilrechtskraeftig := true } = .besteht ∧
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .offen { ehe with zustimmungDesBeklagten := true, sonstigerAusspruchTeilrechtskraeftig := true } = .offen ∧
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .nein { ehe with zustimmungDesBeklagten := true, verschuldensausspruchRechtskraeftig := true } = .ausgeschlossen ∧
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .ja { ehe with ehesache := false, zustimmungDesBeklagten := true, sonstigerAusspruchTeilrechtskraeftig := true } = .nichtGeregelt := by decide

/-- Die Lesarten unterscheiden sich vor dem Schluss der Verhandlung bei bloßem Verzicht: Nach `nurNachSchluss` genügt er (der Wortlaut sagt `besteht`), nach `stets` nicht. -/
theorem lesarten_verzicht_unterscheiden :
    klagsruecknahmeEhesacheNachRechtsprechung .nurNachSchluss .nein { ehe with verzichtGleichzeitig := true } = .besteht ∧
    klagsruecknahmeEhesacheNachRechtsprechung .stets .nein { ehe with verzichtGleichzeitig := true } = .ausgeschlossen ∧
    klagsruecknahmeEhesacheNachRechtsprechung .stets .nein { ehe with verzichtGleichzeitig := true, zustimmungDesBeklagten := true } = .besteht := by decide

theorem ehesache_folgen_beispiele :
    rechtsmittelDerVollObsiegendenPartei true = .besteht ∧ rechtsmittelDerVollObsiegendenPartei false = .nichtGeregelt ∧
    ankuendigungDerRuecknahmeAlsBeschwer true = .ausgeschlossen ∧ ankuendigungDerRuecknahmeAlsBeschwer false = .nichtGeregelt ∧
    rekursGegenUnwirksamkeitsbeschluss true true = .besteht ∧ rekursGegenUnwirksamkeitsbeschluss true false = .nichtGeregelt ∧
    rekursGegenUnwirksamkeitsbeschluss false true = .nichtGeregelt ∧
    urteilUnwirksamNachRuecknahme true = .besteht ∧ urteilUnwirksamNachRuecknahme false = .nichtGeregelt ∧
    feststellungDesUmfangs true = .besteht ∧ feststellungDesUmfangs false = .nichtGeregelt := by decide

theorem anwendbarkeit483a_beispiele :
    anwendbarkeitInEhesachen .nichtigerklaerungOderFeststellung .p482 = .ausgeschlossen ∧
    anwendbarkeitInEhesachen .nichtigerklaerungOderFeststellung .p483Abs1 = .ausgeschlossen ∧
    anwendbarkeitInEhesachen .nichtigerklaerungOderFeststellung .p483Abs2 = .ausgeschlossen ∧
    anwendbarkeitInEhesachen .nichtigerklaerungOderFeststellung .p483Abs3 = .nichtGeregelt ∧
    anwendbarkeitInEhesachen .nichtigerklaerungOderFeststellung .p483Abs4 = .ausgeschlossen ∧
    anwendbarkeitInEhesachen .sonstigeEhesache .p482 = .nichtGeregelt ∧ anwendbarkeitInEhesachen .keineEhesache .p483Abs1 = .nichtGeregelt := by decide

theorem zuruecknahme484_beispiele :
    zuruecknahmeNachWortlaut true false = .besteht ∧ zuruecknahmeNachWortlaut true true = .nichtGeregelt ∧
    zuruecknahmeNachWortlaut false false = .nichtGeregelt := by decide

/-- Ohne mündliche Verhandlung sagt der Wortlaut nichts über den Zeitpunkt; nach Entscheidung und Abgabe des Aktes ist die Zurückziehung nach RS0104364 ausgeschlossen. -/
theorem zuruecknahme_wortlaut_und_rechtsprechung :
    zuruecknahmeNachWortlaut false false = .nichtGeregelt ∧
    zuruecknahmeNachRechtsprechung false false true = .ausgeschlossen ∧
    zuruecknahmeNachRechtsprechung false false false = .nichtGeregelt ∧
    zuruecknahmeNachRechtsprechung true false false = .besteht ∧
    zuruecknahmeNachRechtsprechung true true true = .ausgeschlossen := by decide

/-- Die Zahlung an den Gegner nennt der Wortlaut nicht, die Rechtsprechung schließt sie als Zurücknahme aus (RS0042041). -/
theorem form484_wortlaut_und_rechtsprechung :
    formZulaessigNachWortlaut .erklaerungInDerVerhandlung = .besteht ∧ formZulaessigNachWortlaut .schriftsatzBeimBerufungsgericht = .besteht ∧
    formZulaessigNachWortlaut .zahlungAnDenGegner = .nichtGeregelt ∧
    formZulaessigNachRechtsprechung .erklaerungInDerVerhandlung = .besteht ∧ formZulaessigNachRechtsprechung .schriftsatzBeimBerufungsgericht = .besteht ∧
    formZulaessigNachRechtsprechung .zahlungAnDenGegner = .ausgeschlossen := by decide

theorem wirksamkeit484_beispiele :
    zuruecknahmeWirksam true true = .besteht ∧ zuruecknahmeWirksam true false = .ausgeschlossen ∧
    zuruecknahmeWirksam false true = .nichtGeregelt ∧
    berufungsverfahrenFortsetzbar true = .besteht ∧ berufungsverfahrenFortsetzbar false = .nichtGeregelt := by decide

theorem abkommen484_beispiele :
    abkommenVonTagsatzungBefugt true = .besteht ∧ abkommenVonTagsatzungBefugt false = .nichtGeregelt := by decide

theorem folgen484_beispiele :
    rechtsmittelVerloren true = .besteht ∧ rechtsmittelVerloren false = .nichtGeregelt ∧
    kostentragungspflicht true = .besteht ∧ kostentragungspflicht false = .nichtGeregelt := by decide

theorem organ484_beispiele :
    kostenentscheidungOrgan true = .vorsitzenderAlsEinzelrichter ∧ kostenentscheidungOrgan false = .berufungsgericht ∧
    kostenfestsetzungUebertragbar .berufungsgericht = .besteht ∧ kostenfestsetzungUebertragbar .vorsitzenderAlsEinzelrichter = .nichtGeregelt := by decide

/-- Verständigung am 27. 11. 2026: Die Notfrist von vier Wochen (28 Tage) endet am 28. 12. 2026 (der 25. und 26. 12. sind Feiertage, der 27. 12. ein Sonntag); am 29. 12. ist der Antrag ausgeschlossen. Ohne Verständigung läuft die Frist nicht. -/
theorem kostenantragfrist_beispiele :
    kostenantragFristEnde kalender2026 (tagNr 2026 11 27) = tagNr 2026 12 28 ∧
    kostenantragFristEnde kalender2026 (tagNr 2026 12 2) = tagNr 2026 12 30 := by decide

theorem kostenantrag484_beispiele :
    kostenantragRechtzeitig kalender2026 true true none (tagNr 2026 12 1) = .besteht ∧
    kostenantragRechtzeitig kalender2026 true false (some (tagNr 2026 11 27)) (tagNr 2026 12 1) = .ausgeschlossen ∧
    kostenantragRechtzeitig kalender2026 false false (some (tagNr 2026 11 27)) (tagNr 2026 12 28) = .besteht ∧
    kostenantragRechtzeitig kalender2026 false false (some (tagNr 2026 11 27)) (tagNr 2026 12 29) = .ausgeschlossen ∧
    kostenantragRechtzeitig kalender2026 false false none (tagNr 2026 12 29) = .nichtGeregelt := by decide

theorem aussetzung485_beispiele :
    aussetzungBefugt true true = .besteht ∧ aussetzungBefugt true false = .nichtGeregelt ∧ aussetzungBefugt false true = .nichtGeregelt ∧
    aussetzungEndet true false = .besteht ∧ aussetzungEndet false true = .besteht ∧ aussetzungEndet false false = .ausgeschlossen ∧
    verhandlungenVerbunden true = .besteht ∧ verhandlungenVerbunden false = .nichtGeregelt ∧
    hemmungDerRechtsmittelfrist true = .ausgeschlossen ∧ hemmungDerRechtsmittelfrist false = .nichtGeregelt := by decide

theorem ablauf486_beispiele :
    nachfolger .aufruf = some .vortragDesBerichterstatters ∧ nachfolger .vortragDesBerichterstatters = some .vorlesenDurchSchriftfuehrer ∧
    nachfolger .vorlesenDurchSchriftfuehrer = some .parteienvortraege ∧ nachfolger .parteienvortraege = none := by decide

theorem vortrag486_beispiele :
    vortragsinhaltPflicht .ja .sachverhaltUndGang = .besteht ∧ vortragsinhaltPflicht .nein .sachverhaltUndGang = .ausgeschlossen ∧
    vortragsinhaltPflicht .offen .sachverhaltUndGang = .offen ∧
    vortragsinhaltPflicht .nein .wesentlichesDerSchriften = .besteht ∧ vortragsinhaltPflicht .nein .streitpunkte = .besteht ∧
    ansichtsaeusserung true = .ausgeschlossen ∧ ansichtsaeusserung false = .nichtGeregelt := by decide

theorem vorlesung486_beispiele :
    vorzulesen .antraege .nein = .besteht ∧ vorzulesen .angefochtenerUrteilsteil .nein = .besteht ∧
    vorzulesen .protokollteileErsterInstanz .ja = .besteht ∧ vorzulesen .protokollteileErsterInstanz .nein = .ausgeschlossen ∧
    vorzulesen .protokollteileErsterInstanz .offen = .offen := by decide

theorem parteienvortrag486_beispiele :
    parteienvortraegeGehoert true = .besteht ∧ parteienvortraegeGehoert false = .nichtGeregelt ∧
    hinweisBeiAbweichung true = .besteht ∧ hinweisBeiAbweichung false = .nichtGeregelt ∧
    verfahrensmangelOhneParteienvortrag true false = .besteht ∧ verfahrensmangelOhneParteienvortrag true true = .nichtGeregelt ∧
    verfahrensmangelOhneParteienvortrag false false = .nichtGeregelt ∧
    verzichtAufParteienvortrag true = .ausgeschlossen ∧ verzichtAufParteienvortrag false = .nichtGeregelt ∧
    auseinandersetzungMitBeweisruege true true = .besteht ∧ auseinandersetzungMitBeweisruege true false = .nichtGeregelt ∧
    auseinandersetzungMitBeweisruege false true = .nichtGeregelt ∧
    nichtigkeitBeiVorsitzendemAlsBerichterstatter true = .ausgeschlossen ∧ nichtigkeitBeiVorsitzendemAlsBerichterstatter false = .nichtGeregelt ∧
    verfahrensmangelBeiVorsitzendemAlsBerichterstatter true = .ausgeschlossen ∧ verfahrensmangelBeiVorsitzendemAlsBerichterstatter false = .nichtGeregelt := by decide

theorem beweisaufnahme488_beispiele :
    beweisaufnahmeBefugt .zurUnterstuetzungOderBekaempfungDerBerufungsgruende .nein = .besteht ∧
    beweisaufnahmeBefugt .wiederholungOderErgaenzung .ja = .besteht ∧ beweisaufnahmeBefugt .wiederholungOderErgaenzung .nein = .ausgeschlossen ∧
    beweisaufnahmeBefugt .nachtraeglicheAufnahmeAngebotener .ja = .besteht ∧ beweisaufnahmeBefugt .nachtraeglicheAufnahmeAngebotener .nein = .ausgeschlossen ∧
    beweisaufnahmeBefugt .nachtraeglicheAufnahmeAngebotener .offen = .offen := by decide

/-- Die Lesarten von ‚im letzteren Falle‘ unterscheiden sich bei der Wiederholung oder Ergänzung einer Beweisaufnahme erster Instanz. -/
theorem lesarten_letzterenfalle_unterscheiden :
    durchfuehrungBefugt .nurNachtraeglicheAufnahme .wiederholungOderErgaenzung false = .nichtGeregelt ∧
    durchfuehrungBefugt .wiederholungErgaenzungUndNachtraeglicheAufnahme .wiederholungOderErgaenzung false = .besteht ∧
    durchfuehrungBefugt .nurNachtraeglicheAufnahme .nachtraeglicheAufnahmeAngebotener false = .besteht ∧
    durchfuehrungBefugt .wiederholungErgaenzungUndNachtraeglicheAufnahme .nachtraeglicheAufnahmeAngebotener false = .besteht ∧
    durchfuehrungBefugt .nurNachtraeglicheAufnahme .wiederholungOderErgaenzung true = .besteht ∧
    durchfuehrungBefugt .nurNachtraeglicheAufnahme .zurUnterstuetzungOderBekaempfungDerBerufungsgruende false = .nichtGeregelt ∧
    durchfuehrungBefugt .wiederholungErgaenzungUndNachtraeglicheAufnahme .zurUnterstuetzungOderBekaempfungDerBerufungsgruende false = .nichtGeregelt := by decide

theorem sachverstaendige488_beispiele :
    sachverstaendigenbeweisNeuVornehmen true = .besteht ∧ sachverstaendigenbeweisNeuVornehmen false = .nichtGeregelt ∧
    sachverstaendigerAblehnbarInZweiterInstanz true = .besteht ∧ sachverstaendigerAblehnbarInZweiterInstanz false = .nichtGeregelt ∧
    gutachtenVerwertbarNachAblehnung true = .ausgeschlossen ∧ gutachtenVerwertbarNachAblehnung false = .nichtGeregelt := by decide

/-- Abweichen oder Ergänzen ohne Wiederholung der Beweisaufnahme ist ein Verfahrensmangel (RS0043461, RS0043026, RS0040278). -/
theorem abweichung488_beispiele :
    verfahrensmangelBeiAbweichung true false = .besteht ∧ verfahrensmangelBeiAbweichung true true = .nichtGeregelt ∧
    verfahrensmangelBeiAbweichung false false = .nichtGeregelt ∧
    eingehenAufEinzelneAussagen false = .ausgeschlossen ∧ eingehenAufEinzelneAussagen true = .nichtGeregelt := by decide

theorem verlesung488_beispiele :
    verlesungGesperrt true true true true = .ausgeschlossen ∧ verlesungGesperrt true true true false = .besteht ∧
    verlesungGesperrt true true false true = .besteht ∧ verlesungGesperrt true true false false = .besteht ∧
    verlesungGesperrt false true false false = .nichtGeregelt ∧ verlesungGesperrt true false false false = .nichtGeregelt ∧
    verlesungZulaessigNachBelehrung true false = .besteht ∧ verlesungZulaessigNachBelehrung true true = .nichtGeregelt ∧
    verlesungZulaessigNachBelehrung false false = .nichtGeregelt := by decide

theorem eid489_beispiele :
    erinnerungAnEid true true = .besteht ∧ erinnerungAnEid true false = .nichtGeregelt ∧ erinnerungAnEid false true = .nichtGeregelt ∧
    eidlicheVernehmungGesperrt true .ja .ja = .ausgeschlossen ∧ eidlicheVernehmungGesperrt true .ja .nein = .besteht ∧
    eidlicheVernehmungGesperrt true .nein .ja = .besteht ∧ eidlicheVernehmungGesperrt true .ja .offen = .offen ∧
    eidlicheVernehmungGesperrt true .nein .offen = .besteht ∧ eidlicheVernehmungGesperrt false .ja .ja = .nichtGeregelt ∧
    neuerlicheEidlicheVernehmungPflicht true = .ausgeschlossen ∧ neuerlicheEidlicheVernehmungPflicht false = .nichtGeregelt := by decide

/-- Sind beide Bedingungen des Abs 3 erfüllt, greift die Sperre nicht (der Wortlaut lässt die eidliche Vernehmung zu); nach dem Rechtssatz RS0042256 ist sie bei Wiederholung der Parteienvernehmung dennoch ausgeschlossen, wenn der Rechtssatz noch gilt (`ja`); gilt er nicht (`nein`), bleibt es beim Wortlaut (‚nicht geregelt‘), bei `offen` ist es `offen`. -/
theorem eid_wortlaut_und_rechtssatz :
    eidlicheVernehmungGesperrt true .ja .ja = .ausgeschlossen ∧
    eidlicheVernehmungNachRechtssatz true .ja = .ausgeschlossen ∧ eidlicheVernehmungNachRechtssatz true .nein = .nichtGeregelt ∧
    eidlicheVernehmungNachRechtssatz true .offen = .offen ∧ eidlicheVernehmungNachRechtssatz false .ja = .nichtGeregelt ∧
    parteienvernehmungWiederholen true .ja = .besteht ∧ parteienvernehmungWiederholen true .nein = .nichtGeregelt ∧
    parteienvernehmungWiederholen true .offen = .offen ∧ parteienvernehmungWiederholen false .ja = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Berufungszuruecknahme484
