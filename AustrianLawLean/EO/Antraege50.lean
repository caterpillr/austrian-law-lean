import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.Prozessvertretung
import AustrianLawLean.ZPO.SchriftsatzInhalt
import AustrianLawLean.ZPO.SchriftsatzVerbesserung
import AustrianLawLean.JN.Zustaendigkeit
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Exekutionstitel1
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.EO.Exekutionspaket19

/-!
# Verfahrensbestimmungen und Exekutionsantrag (§§ 50, 51, 52, 53, 54, 54a EO)

Das Modul erfasst den Ausschluss der Laienrichter (§ 50), die ausschließlichen Gerichtsstände und die Wirkungslosigkeit von Vereinbarungen (§ 51), das Handeln in Person oder durch Bevollmächtigte ohne Anwaltspflicht (§ 52), die Form der Anträge, Ausfertigungen und Abschriften (§ 53), den Antrag auf Exekutionsbewilligung mit seinem Inhalt und seinen Urkunden (§ 54) und die Verbesserung (§ 54a). Gerichtsstände rechnen über `Zustaendigkeit5b` und `JN.Zustaendigkeit`, die Vertretung über `ZPO.Prozessvertretung` und `ZPO.Verfahrensgang`, die Schriftsätze über `ZPO.SchriftsatzInhalt` und `ZPO.SchriftsatzVerbesserung`, Titel und Zinsen über `Exekutionstitel1` und `Bewilligung7`, die Exekutionsmittel über `Exekutionspaket19.Antrag19` (derselbe Antragstyp wie in `Bewilligungsverfahren54b`). Die Art des Verfahrens (`Verfahren50`) nutzt auch `Saeumnis55a`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 50 (`NOR40243709`), § 51 (`NOR40237072`), § 52 (`NOR40233568`), § 53 (`NOR40237073`), § 54 (`NOR40237074`), § 54a (`NOR40233571`).

Zitate:
* **§ 50 EO:**
  * § 50: „Die gesetzlichen Bestimmungen über die Beiziehung eines fachkundigen Laienrichters finden auf die Ausübung der Gerichtsbarkeit im Exekutionsverfahren keine Anwendung.“
* **§ 51 EO:**
  * § 51 Satz 1: „Die im gegenwärtigen Gesetz angeordneten Gerichtsstände sind ausschließliche.“
  * § 51 Satz 2: „Vereinbarungen der Parteien über die Zuständigkeit der Gerichte im Exekutionsverfahren sind wirkungslos.“
* **§ 52 EO:**
  * § 52 Satz 1: „Im Exekutionsverfahren können die Parteien und sonstigen Beteiligten sowohl in Person, als durch Bevollmächtigte handeln.“
  * § 52 Satz 2: „Die Vertretung durch Rechtsanwälte ist im Exekutionsverfahren weder vor den Bezirksgerichten noch vor den Gerichtshöfen erster Instanz geboten.“
* **§ 53 EO:**
  * § 53 Abs 1 Satz 1: „Die im Exekutionsverfahren vorkommenden Anträge können, falls in diesem Gesetz nichts anderes bestimmt ist, mittels Schriftsatzes angebracht oder mündlich zu gerichtlichem Protokoll erklärt werden.“
  * § 53 Abs 1 Satz 2: „Wird ein Antrag mündlich vorgebracht, so hat das Gericht die zur Stellung eines dem Gesetz entsprechenden Antrages nötige Anleitung zu geben.“
  * § 53 Abs 2 Satz 1: „Exekutionsanträge und andere Schriftsätze sind in einfacher Ausfertigung und ohne Beibringung von Halbschriften zu überreichen.“
  * § 53 Abs 2 Satz 2: „Die Zustellung von Ausfertigungen von Schriftsätzen an die Gegner kann entfallen, wenn der Inhalt des Schriftsatzes in der Erledigung des Gerichts vollständig wiedergegeben wird.“
  * § 53 Abs 2 Satz 3: „Abschriften der Beilagen des Schriftsatzes sind dem Gegner nicht zuzustellen.“
  * § 53 Abs 3: „Eine Abschrift des Protokolles über einen mündlich vorgebrachten Antrag ist dem Gegner bei der Mitteilung des Beschlusses nur dann zuzustellen, wenn das Protokoll für die Beurteilung der Gesetzmäßigkeit des gefassten Beschlusses wesentliche aus dem Beschlusse selbst nicht ersichtliche Angaben enthält.“
* **§ 54 EO:**
  * § 54 Abs 1 Satz 1: „Die Bewilligung der Exekution erfolgt auf Antrag des betreibenden Gläubigers.“
  * § 54 Abs 1 Satz 2: „Über den Antrag auf Bewilligung der Exekution ist, sofern nichts anderes angeordnet ist, ohne vorhergehende mündliche Verhandlung und ohne Einvernehmung des Gegners Beschluss zu fassen.“
  * § 54 Abs 2 Satz 1: „Der Antrag auf Exekutionsbewilligung muss neben den sonst vorgeschriebenen besonderen Angaben und Belegen enthalten:“
  * § 54 Abs 2 Z 1: „die genaue Bezeichnung des Antragstellers und desjenigen, wider welchen die Exekution geführt werden soll, nach § 75 ZPO sowie die Angabe aller für die Ermittlung des Exekutionsgerichts wesentlichen Umstände;“
  * § 54 Abs 2 Z 2 Satz 1: „die bestimmte Angabe des Anspruches, wegen dessen die Exekution stattfinden soll, und des dafür vorhandenen Exekutionstitels.“
  * § 54 Abs 2 Z 2 Satz 2: „Bei Geldforderungen sind auch“
  * § 54 Abs 2 Z 2 lit a: „der Betrag, der im Exekutionsweg hereingebracht werden soll,“
  * § 54 Abs 2 Z 2 lit b: „die beanspruchten Nebengebühren,“
  * § 54 Abs 2 Z 2 lit c: „bei variablen Zinsen ein prozentmäßiger Zinssatz, soweit er feststeht, und“
  * § 54 Abs 2 Z 2 lit d: „der Anspruch, der sich auf Grund einer Wertsicherungsklausel ergibt, anzugeben;“
  * § 54 Abs 2 Z 3 Satz 1: „die Bezeichnung der anzuwendenden Exekutionsmittel und bei Exekution auf das Vermögen, die Bezeichnung der Vermögenstheile, auf welche Exekution geführt werden soll, sowie des Ortes, wo sich dieselben befinden, und endlich alle jene Angaben, welche nach Beschaffenheit des Falles für die vom bewilligenden Gericht oder vom Exekutionsgericht im Interesse der Exekutionsführung zu erlassenden Verfügungen von Wichtigkeit sind.“
  * § 54 Abs 2 Z 3 Satz 2: „Dieser Angaben bedarf es nicht, wenn der betreibende Gläubiger zur Hereinbringung einer Geldforderung Exekution auf die beweglichen Sachen, auf die Forderungen oder auf die Vermögensrechte des Verpflichteten, für deren Durchführung ein Verwalter zu bestellen ist, oder die Durchführung eines Exekutionspakets beantragt.“
  * § 54 Abs 3 Satz 1: „Dem Exekutionsantrag ist eine Ausfertigung des Exekutionstitels samt Bestätigung der Vollstreckbarkeit anzuschließen, bei einem rechtskräftig für vollstreckbar erklärten ausländischen Exekutionstitel auch die Vollstreckbarerklärung samt Bestätigung der Rechtskraft dieser Entscheidung.“
  * § 54 Abs 3 Satz 2: „Eine Bestätigung der Vollstreckbarkeit ist bei Beschlüssen, mit denen die Exekutionskosten bestimmt werden, bei Vergleichen und bei vollstreckbaren Notariatsakten nicht erforderlich.“
  * § 54 Abs 3 Satz 3: „Hat der betreibende Gläubiger den Exekutionstitel selbst ausgestellt, so genügt es, den Inhalt des Exekutionstitels in den Exekutionsantrag aufzunehmen.“
  * § 54 Abs 4: „Ist die hereinzubringende Forderung eine Unterhaltsforderung oder eine Forderung auf sonstige wiederkehrende Leistungen, die auf demselben Rechtsgrund beruht, und liegen ihr mehrere Exekutionstitel zu Grunde, so genügt es, die hereinzubringende Forderung mit dem Gesamtbetrag anzuführen.“
* **§ 54a EO:**
  * § 54a Abs 1: „Fehlt im Exekutionsantrag das gesetzlich vorgeschriebene Vorbringen oder sind ihm nicht alle vorgeschriebenen Urkunden angeschlossen, so ist der Schriftsatz zur Verbesserung zurückzustellen.“
  * § 54a Abs 2: „Ergeht ein Auftrag zur Verbesserung einer Eingabe, weil sich der Antragsteller nicht des hiefür eingeführten Formblatts bedient hat, so ist diesem Auftrag das entsprechende Formblatt anzuschließen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 50 (3 Treffer, alle gelesen), § 51 (17 Treffer, nur die ersten zehn gelesen, die übrigen nicht gelesen), § 52 (6 Treffer, alle gelesen), § 53 (3 Treffer, alle gelesen), § 54 (243 Treffer, nur die ersten zehn gelesen, die übrigen nicht gelesen), § 54a (1 Treffer, gelesen). VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 50, OGH **RS0001884** (`ECLI:AT:OGH0002:1972:RS0001884`, 3Ob45/72; 14Ob11/86; 8ObA169/00m; 2000-09-28): »Die Vorschrift des § 50 EO, wonach die Bestimmungen über die Beiziehung eines fachmännischen Laienrichter auf die Ausübung der Gerichtsbarkeit im Exekutionsverfahren nicht anzuwenden sind, gilt nicht für Rechtsstreitigkeiten nach der Exekutionsordnung, insbesondere nach § 36 EO.« Einordnung: Quelle: ‚Exekutionsverfahren‘ umfasst die Rechtsstreitigkeiten nach der EO nicht (`Verfahren50`, `laienrichter50`).
* § 50, OGH **RS0001883** (`ECLI:AT:OGH0002:1981:RS0001883`, 4Ob395/81; 4Ob52/88 (4Ob55/88); 1988-07-12): »Wenn auch nach der PatGNov 1977 das Erstgericht im Verfahren zur Erlassung einer einstweilige Verfügung unter Beiziehtung eines fachmännischen Laienrichters zu entscheiden hat, gilt das nicht für die Besetzung des Rekursgerichtes: Der fachmännische Laienrichter ist nur für die Entscheidung über eine Berufung gegen das Urteil eines Kausalsenates erster Instanz beizuziehen, über Rekurse in Rechtssachen der Kausalgerichtsbarkeit erkennt grundsätzlich ein Senat aus drei Berufsrichtern. Wenn dies auch unkonsequent und unbefriedigend ist, liegt hierin keine Nichtigkeit des Rekursverfahrens wegen vorschriftswidriger Besetzung des erkennenden Gerichtes (§ 477 Abs 1 Z 2 ZPO).« Einordnung: Besetzung des Rekursgerichts im Provisorialverfahren nach dem PatG; keine Aussage zu § 50 im Exekutionsverfahren, nicht modelliert.
* § 50, OGH **RS0001878** (`ECLI:AT:OGH0002:1972:RS0001878`, 3Ob45/72; 3Ob108/74; 7Ob658/84 (7Ob659/84); 14Ob11/86; 1986-03-04): »Die §§ 50 und 51 EO beziehen sich unter "Exekutionsverfahren" nicht auch auf die im Zusammenhang mit einem Exekutionsverfahren entstehenden Prozeßverfahren, wie jene nach §§ 35 bis 37 EO (vgl SZ 14/189, 19/279).« Einordnung: Quelle für die Trennung von Exekutionsverfahren und Prozess in §§ 50 und 51 (`Verfahren50`).
* § 51, OGH **RS0001266** (`ECLI:AT:OGH0002:1932:RS0001266`, 3Ob140/32; 7Ob139/75; 3Ob28/77; 3Ob114/82; 3Ob90/91; 3Ob33/07k; 3Ob32/07p; 3Ob16/13v; 3Ob32/25i; 2025-06-24): »Die Entscheidung über die Unzulässigkeit der Exekution hat nur die Beseitigung der Exekution zum Gegenstande, nicht aber das materielle Recht des Widerspruchsklägers. Hat das als Exekutionsgericht einschreitende Bezirksgericht im Widerspruchsstreit auch über einen mit geltend gemachten Ausfolgungsanspruch entschieden, so ist das Verfahren trotz § 51 EO nicht nichtig.« Einordnung: Im Prozess (Widerspruchsstreit) keine Nichtigkeit nach § 51; stimmt mit `ausschliesslich51` überein (Prozess ‚nicht geregelt‘), die Entscheidung über den Ausfolgungsanspruch ist nicht modelliert.
* § 51, OGH **RS0001630** (`ECLI:AT:OGH0002:1973:RS0001630`, 3Ob199/73; 3Ob234/24v; 2025-01-22): »Die Zuständigkeitsbestimmung des § 45 Abs 2 EO gilt für jede Art der Exekutionseinstellung gem § 39 (bzw § 40) EO, also auch für eine amtswegige Einstellung des Exekutionsverfahrens. Ein vom unzuständigen (hier: Prozeß) Gericht bewirkter Beschluß ist zufolge § 51 EO, § 477 Z 3 ZPO nichtig.« Einordnung: Ergänzung: Nichtigkeit des Beschlusses eines unzuständigen Gerichts (`nichtig51`, Sicht Rechtsprechung); die Zuständigkeit nach § 45 Abs 2 ist nicht Gegenstand dieses Moduls. Siehe Spannung ‚Nichtigkeit bei Unzuständigkeit‘.
* § 51, OGH **RS0001893** (`ECLI:AT:OGH0002:1968:RS0001893`, 3Ob134/68; 6Ob24/69; 3Ob72/69; 3Ob141/70; 3Ob199/73; 3Ob223/73; 3Ob129/74; 3Ob17/76; 3Ob117/76; 2Ob502/77 (2Ob503/77); 3Ob96/77; 5Ob567/89; 3Ob158/14b; 2014-10-22): »Wurden der erstinstanzliche Exekutionsbewilligungsbeschluß sowie das diesem nachfolgende Verfahren als nichtig aufgehoben und dem Erstgericht die Einleitung des gesetzlichen Verfahrens über den Exekutionsantrag durch dessen Überweisung an das zuständige Gericht (§ 44 JN) aufgetragen, so liegt eine in Wahrheit abändernde und daher anfechtbare Entscheidung vor.« Einordnung: Anfechtbarkeit einer Aufhebung wegen Nichtigkeit mit Überweisung; Rechtsmittelrecht, nicht modelliert.
* § 51, OGH **RS0001904** (`ECLI:AT:OGH0002:1968:RS0001904`, 3Ob134/68; 7Ob127/70; 3Ob141/70; 3Ob6/73; 3Ob129/74; 3Ob233/74; 3Ob261/75; 3Ob265/75; 2Ob502/77 (2Ob503/77); 3Ob42/79; 3Ob20/82 (3Ob21/82); 3Ob70/82; 3Ob61/89; 3Ob108/95; 3Ob2433/96g; 3Ob357/97i; 3Ob393/97h (3Ob394/97f); 3Ob63/99g; 8Ob240/99y; 3Ob205/04z; 3Ob162/07f; 3Ob115/09x; 2009-07-22): »Eine vom unheilbar unzuständigen Exekutionsgericht erlassene Exekutionsbewilligung ist zur Gänze nichtig (Auseinandersetzung mit der uneinheitlichen Rechtsprechung und Neumann-Lichtblau, Kommentar zur EO, 4. Auflage, Seite 170 f).« Einordnung: Ergänzung: Nichtigkeit der Bewilligung des unzuständigen Gerichts (`nichtig51`, Sicht Rechtsprechung), siehe Spannung ‚Nichtigkeit bei Unzuständigkeit‘.
* § 51, OGH **RS0000140** (`ECLI:AT:OGH0002:1980:RS0000140`, 3Ob122/80; 9Ob17/02v; 5Ob292/02f; 8Ob17/09x; 2009-04-02): »Die Unanfechtbarkeit der bejahenden Zuständigkeitsentscheidung eines Gerichtshofes betrifft nicht Fälle der individuellen Zuständigkeit eines Gerichtes. Eine solche individuelle Zuständigkeitsregelung enthält § 4 EO für die Exekutionsbewilligung hinsichtlich Titel- und Exekutionsgericht. Verstöße gegen diese überdies zwingende (§ 51 EO) Zuständigkeitsordnung unterliegen nicht dem Rechtsmittelausschluss des § 45 Abs 1 JN.« Einordnung: § 51 macht die Zuständigkeit nach § 4 zwingend; die Folge für den Rechtsmittelausschluss nach § 45 JN ist nicht modelliert.
* § 51, OGH **RS0001485** (`ECLI:AT:OGH0002:1967:RS0001485`, 3Ob55/67; 3Ob45/72; 3Ob98/75; 3Ob91/77; 3Ob139/08z; 2008-07-11): »Die Bestimmung des § 51 EO über die Unwirksamkeit von Gerichtsstandsvereinbarungen bezieht sich nur auf das eigentliche Exekutionsverfahren, nicht aber auf in der Exekutionsordnung vorgesehene Prozesse. Es ist daher zulässig, für einen Oppositionsstreit die Zuständigkeit eines anderen Gerichtes als des Bewilligungsgerichtes zu vereinbaren. Aus diesem Grund bildet die Einbringung der Oppositionsklage bei einem unzustädigen Gericht nicht den Nichtigkeitsgrund nach § 477 Z 3 ZPO.« Einordnung: Quelle zu § 51 Satz 2: im Prozess ist die Vereinbarung zulässig (`vereinbarung51`, `vereinbarung51_gegen_104JN`).
* § 51, OGH **RS0001900** (`ECLI:AT:OGH0002:1950:RS0001900`, 2Ob724/50; 1Ob123/51 (1Ob124/51); 4Ob163/52; 8Ob340/65; 8Ob29/67; 7Ob40/67; 1Ob174/74; 6Ob727/80; 5Ob595/81 (5Ob596/81); 2Ob518/81; 1Ob583/81; 4Ob530/95; 2Ob330/97m; 3Ob221/99t; 8Ob240/99y; 1Ob159/02t; 9Ob11/03p; 17Ob22/07w; 2007-12-11): »Wird die Unzuständigkeit des Gerichtes, das die Exekution oder das Verfahren zur Erlassung einer einstweiligen Verfügung bereits eingeleitet hat, wahrgenommen, so hat dieses Gericht in jeder Lage des Verfahrens seine Unzuständigkeit auszusprechen und die Sache an das zuständige Gericht zu verweisen, doch bleiben die bereits vollzogenen Exekutionsakte oder Sicherungsmaßnahmen und die bereits in Rechtskraft erwachsenen Beschlüsse aufrecht.« Einordnung: Verweisung bei Unzuständigkeit, vollzogene Akte bleiben aufrecht; siehe Spannung ‚Nichtigkeit bei Unzuständigkeit‘; nicht modelliert.
* § 51, OGH **RS0000638** (`ECLI:AT:OGH0002:1976:RS0000638`, 3Ob17/76; 3Ob114/98f; 1998-05-06): »1.) Zur Entscheidung über einen im Sicherungsexekutionsverfahren gestellten Antrag auf Zwangsverwaltung eines gepfändeten Vermögensrechtes ist iVm § 51 EO nur das Exekutionsgericht (§§ 9 17 EO). 2.) Wird ein Antrag auf Bewilligung der Zwangsverwaltung zugleich mit dem Antrag auf Bewilligung der Pfändung eines Vermögensrechtes beim Titel- (als Bewilligungs-)Gericht gestellt, so hat letzteres die Entscheidung über den Antrag auf Bewilligung der Zwangsverwaltung nach ständiger Spruchpraxis dem Exekutionsgericht "vorzubehalten". 3.) Einer formellen Überweisung iS des § 44 Abs 1 JN bedarf es selbst dann nicht, wenn der betreibende Gläubiger ausdrücklich eine Entscheidung des Titelsgerichtes begehren sollte.« Einordnung: Zuständigkeit des Exekutionsgerichts für die Zwangsverwaltung (§§ 9, 17) in Verbindung mit § 51; die Zuständigkeit selbst ist nicht Gegenstand dieses Moduls, nicht modelliert.
* § 51, OGH **RS0001911** (`ECLI:AT:OGH0002:1965:RS0001911`, 5Ob230/65; 7Ob258/65; 3Ob47/69 (3Ob48/69); 7Ob145/75; 1Ob615/76; 8Ob570/78 (8Ob571/78, 8Ob572/78); 8Ob241/80 (8Ob242/80); 4Ob423/81; 10Ob524/95 (10Ob1572/95); 1995-10-31): »§ 7a JN ist keine Bestimmung über die Zuständigkeit, sondern über die Besetzung des Gerichtes.« Einordnung: § 7a JN betrifft die Besetzung, nicht die Zuständigkeit; keine Aussage zu § 51, nicht modelliert.
* § 51, OGH **RS0001878** (`ECLI:AT:OGH0002:1972:RS0001878`, 3Ob45/72; 3Ob108/74; 7Ob658/84 (7Ob659/84); 14Ob11/86; 1986-03-04): »Die §§ 50 und 51 EO beziehen sich unter "Exekutionsverfahren" nicht auch auf die im Zusammenhang mit einem Exekutionsverfahren entstehenden Prozeßverfahren, wie jene nach §§ 35 bis 37 EO (vgl SZ 14/189, 19/279).« Einordnung: Quelle für die Trennung von Exekutionsverfahren und Prozess in §§ 50 und 51 (`Verfahren50`).
* § 52, OGH **RS0122824** (`ECLI:AT:OGH0002:2007:RS0122824`, 3Ob105/07y; 7Nc13/14t; 7Nc23/15i; 5Nc18/19w; 2019-07-23): »Im Parteiprozess können Partei und Anwalt nebeneinander handeln. Die Partei ist nicht gehindert, Sachdispositionserklärungen auch anstelle des Bevollmächtigten persönlich vorzunehmen, dies selbst ohne dessen Wissen.« Einordnung: Quelle zu § 52 Satz 1: Partei und Anwalt können nebeneinander handeln, wie in `ZPO.Prozessvertretung` (`handeln52_wie_26ZPO`).
* § 52, OGH **RS0119921** (`ECLI:AT:OGH0002:2005:RS0119921`, 7Ob10/05d; 2005-02-16): »Streitige Ehescheidungssachen sind vor den Bezirksgerichten von der absoluten Anwaltspflicht ausgenommen. Im Rechtsmittelverfahren herrscht volle Anwaltspflicht. Für damit in Zusammenhang stehende einstweilige Verfügungen bestehen Ausnahmen von der Anwaltspflicht nur vor den Bezirksgerichten und den Gerichtshöfen erster Instanz. Rechtsmittel unterliegen auch der absoluten Anwaltspflicht.« Einordnung: Zum Provisorialverfahren; die Übertragung auf Rechtsmittel im Exekutionsverfahren ist eine Analogie (`anwaltspflicht52`, Sicht Rechtsprechung), siehe Spannung ‚Anwaltspflicht für Rechtsmittel‘.
* § 52, OGH **RS0001930** (`ECLI:AT:OGH0002:1982:RS0001930`, 3Ob70/82; 3Ob168/95; 3Ob77/95; 3Ob2027/96a; 3Ob2012/96w; 3Ob2366/96d; 8Ob240/99y; 1999-10-21): »Die in § 355 Abs 1 EO normierte Zuständigkeit des Exekutionsgerichtes für die Erledigung von Strafvollzugsanträgen ist zwingend (§ 51 EO). Die Verletzung dieser Zuständigkeitsbestimmung begründet daher eine Nichtigkeit der vom unzuständigen Gericht getroffenen Entscheidung gemäß § 477 Abs 1 Z 3 ZPO.« Einordnung: Zwingende Zuständigkeit nach § 355 Abs 1 über § 51 und Nichtigkeit bei Verletzung; wie RS0001904 (`nichtig51`).
* § 52, OGH **RS0001939** (`ECLI:AT:OGH0002:1966:RS0001939`, 5Ob217/66; 8Ob507/78; 1978-02-15): »Gemäß § 520 ZPO (§ 78 EO) ist der Rekurs bei dem Gerichte zu erheben, dessen erstinstanzlicher Beschluß angefochten wird. Dem steht auch § 52 Abs 2 EO nicht entgegen, da diese Bestimmung keine von § 520 ZPO abweichende Anordnung hinsichtlich der Protokollarrekurse gegen Beschlüsse der Gerichtshöfe zweiter Instanz trifft.« Einordnung: Frühere Gliederung (‚§ 52 Abs 2‘ entspricht § 52 Satz 2): § 52 ändert den Ort der Rekurserhebung nicht; nicht modelliert.
* § 52, OGH **RS0001919** (`ECLI:AT:OGH0002:1963:RS0001919`, 3Ob96/63; 3Ob139/68; 3Ob156/68 (3Ob157/68); 1968-12-18): »Auch im Exekutionsverfahren ist ein Notar nicht befugt, namens der Parteien schriftliche Rekurse zu fertigen.« Einordnung: Ergänzung zu § 52 Satz 1: wer Bevollmächtigter sein kann (kein Notar für schriftliche Rekurse); nicht modelliert.
* § 52, OGH **RS0001937** (`ECLI:AT:OGH0002:1956:RS0001937`, 7Ob189/56; 7Ob190/56; 1956-04-25): »Zustellung der Exekutionsbewilligung an den Prozeßkurator der verpflichteten Partei, dessen Legitimation sich nicht auch auf das Exekutionsverfahren erstreckt. Kein Rekursrecht dieses Kurators.« Einordnung: Reichweite der Bestellung eines Prozesskurators; nicht modelliert.
* § 53, OGH **RS0102751** (`ECLI:AT:OGH0002:1996:RS0102751`, 3Ob9/96; 1Ob263/00h; 2000-11-28): »Entscheidend für die Lösung der Frage, welche Exekutionssache ein Schriftsatz betrifft, ist allein sein Inhalt. Die fehlende oder unrichtige Angabe des Aktenzeichens hat auf die Zuordnung eines Schriftsatzes zu einer bestimmten Rechtssache keinen Einfluß (so schon 3 Ob 90, 91/95).« Einordnung: Zuordnung eines Schriftsatzes nach seinem Inhalt; nicht modelliert.
* § 53, OGH **RS0107715** (`ECLI:AT:OGH0002:1997:RS0107715`, 3Ob2429/96v; 1997-03-26): »Auch dort, wo das Exekutionsgericht von Amts wegen vorzugehen hat, sind Parteianträge zulässig; über diese ist beschlußmäßig abzusprechen.« Einordnung: Parteianträge sind auch bei amtswegigem Vorgehen zulässig; Ergänzung zu § 53 Abs 1, nicht modelliert.
* § 53, OGH **RS0001941** (`ECLI:AT:OGH0002:1972:RS0001941`, 4Ob347/72; 1972-10-20): »Daß dem Gegner der gefährdeten Partei nicht auch Abschriften der Beilagen zum Antrag auf Bewilligung der einstweiligen Verfügung zugestellt wurden, bildet, weil im Gesetz nicht vorgesehen, keinen Verfahrensverstoß.« Einordnung: Quelle zu § 53 Abs 2 Satz 3 im Provisorialverfahren (`beilagen53`).
* § 54, OGH **RS0002034** (`ECLI:AT:OGH0002:1971:RS0002034`, 3Ob52/71; 5Ob4/91; 5Ob122/92; 3Ob64/93; 5Ob281/00k; 3Ob191/10z; 3Ob239/11k; 5Ob165/25p; 2026-06-16): »Wird erst nach Ablauf der 14-tägigen Frist (§ 207 EO) eine Pfandrechtseinverleibung nach § 208 EO beantragt, so stellt die Bewilligung der Pfandrechtseinverleibung gemäß den §§ 87 ff EO im laufenden Rang ein zulässiges Minus dar.« Einordnung: Pfandrechtseinverleibung als Minus (§§ 87, 208); nicht modelliert.
* § 54, OGH **RS0000808** (`ECLI:AT:OGH0002:1971:RS0000808`, 3Ob57/71; 3Ob157/73 (3Ob158/73; 3Ob159/73; 3Ob160/73); 3Ob62/77; 3Ob100/78; 3Ob66/79; 3Ob1008/85; 3Ob73/86; 3Ob38/88; 3Ob31/90; 1Ob505/94; 4Ob1570/95; 3Ob149/94; 3Ob2039/96s; 3Ob2286/96i; 5Ob47/99v; 3Ob248/99p; 3Ob149/02m; 5Ob207/07p; 3Ob178/09m; 9Ob22/11t; 2Ob123/12w; 3Ob90/15d; 3Ob17/19z; 5Ob178/21v; 5Ob6/22a; 5Ob196/25x; 2026-04-14): »Im Exekutionsantrag nach § 353 EO hat die betreibende Partei zu behaupten, dass der Verpflichtete die ihm laut Exekutionstitel obliegenden Handlungen nicht oder nicht vollständig vorgenommen hat. Sie muss genau anführen, zur Vornahme welcher Handlungen sie an Stelle des Verpflichteten ermächtigt werden soll. Muss sich die betreibende Partei hiezu eines Sachverständigen bedienen, so sind auch dessen Kosten zur Rechtsverfolgung notwendig. Das Bewilligungsgericht hat dann zu prüfen, ob diese Handlungen durch den Exekutionstitel gedeckt sind. Im Exekutionstitel sind vertretbare oder unvertretbare Handlungen zwar möglichst genau zu beschreiben und es ist davon auszugehen, dass die Leistungen den bestehenden Vorschriften und den im betreffenden Geschäftszweig herrschenden Grundsätzen entsprechen, eine Beschreibung aller Einzelheiten ist aber untunlich und kann daher nicht verlangt werden. Falls der Verpflichtete behauptet, die Arbeiten dem Exekutionstitel entsprechend bereits vereinbarungsgemäß durchgeführt zu haben, obliegt es ihm, Einwendungen nach § 35 EO zu erheben. Bei der Entscheidung über den Exekutionsantrag ist hierauf aber nicht Bedacht zu nehmen.« Einordnung: Besondere Angaben im Antrag nach § 353 (‚sonst vorgeschriebene besondere Angaben‘ des § 54 Abs 2); nicht modelliert.
* § 54, OGH **RS0036243** (`ECLI:AT:OGH0002:1968:RS0036243`, 5Ob117/68 (5Ob135/68); 3Ob54/71; 5Ob5/80; 6Ob738/81; 3Ob1011/86; 7Ob61/87; 10ObS320/88; 4Ob585/89 (4Ob586/89); 4Ob558/90; 8Ob22/95; 4Ob271/98a; 8Ob53/99y; 4Ob286/00p; 8ObS282/00d; 3Ob252/03k; 8Ob5/04z; 1Ob114/04b; 9ObA98/05k; 6Ob133/05k; 3Ob280/05f; 3Ob165/06w; 3Ob226/06s; 3Ob229/06g; 6Ob67/07g; 2Ob41/07d (2Ob42/07a); 3Ob42/08k; 3Ob118/08m; 3Ob208/08x; 3Ob81/09x; 6Ob146/09b (6Ob147/09z; 6Ob166/09v); 3Ob84/10i; 7Ob100/10x; 2Ob226/10i; 1Ob73/11h (1Ob149/11k); 5Ob38/11s; 3Ob22/12z; 3Ob105/14h; 2Ob224/16d; 9Ob34/20w; 5Ob54/20g; 6Ob231/20v; 10ObS51/21d; 5Ob183/21d; 2Ob66/25g; 2Ob42/26d; 2026-03-26): »Lehre und Rechtsprechung (Fasching Kommentar II S 562, Rechtsprechung 1936 Nr 262) sind darin einig, dass ein Verbesserungsauftrag überhaupt nicht erfolgreich bekämpft werden kann. Denn erst die Zurückweisung des nichtverbesserten Schriftsatzes berührt die Interessen des Einschreiters.« Einordnung: Unanfechtbarkeit des Verbesserungsauftrags (§ 54a); nicht modelliert.
* § 54, LG für ZRS Graz **RGZ0000103** (`ECLI:AT:LG00638:2026:RGZ0000103`, 4R14/26x; 2026-01-29; Gericht zweiter Instanz, nicht bindend): »1. Nach § 54 Abs 3 EO ist im ordentlichen Bewilligungsverfahren dem Exekutionsantrag eine geschäftsordnungsgemäße Ausfertigung des Exekutionstitels samt Bestätigung der Vollstreckbarkeit anzuschließen. 2. Die Bestätigung der Vollstreckbarkeit ist nach § 150 Abs 3 Satz 1 Geo unter Verwendung der Unterfertigungsstampiglie des Richters (Diplomrechtspflegers) vom Leiter der Geschäftsabteilung mit der Wendung „Für die Richtigkeit der Ausfertigung der Leiter der Geschäftsabteilung:“ zu unterschreiben; im Falle einer elektronischen Ausfertigung ist stattdessen die Wendung „Elektronische Ausfertigung nach § 79 GOG“ zu verwenden. 3. Alle Ausfertigungen der Erledigungen der ordentlichen Gerichte in bürgerlichen Rechtssachen, die elektronisch erstellt und abgefertigt werden, sind seit Inkrafttreten des § 79 Abs 1 GOG idF ZVN 2022 am 1.7.2023 mit der elektronischen Signatur der Justiz zu versehen. Diese muss den Anforderungen der §§ 19 und 20 E-Government-Gesetz entsprechen. In der Ausfertigung ist auch der Name des Entscheidungsorgans anzuführen. Bei der Signatur handelt es sich seither um ein essentielles Element der Gestaltung des Fertigungsblocks elektronischer Ausfertigungen, ohne sie liegt keine geschäftsordnungsgemäße Ausfertigung für eine Exekutionsführung vor.« Einordnung: Ergänzung zu § 54 Abs 3: Form der Ausfertigung und der Bestätigung der Vollstreckbarkeit; die Form ist nicht modelliert (`urkunde54` fragt nur, welche Urkunde anzuschließen ist).
* § 54, OGH **RS0000217** (`ECLI:AT:OGH0002:1972:RS0000217`, 3Ob118/72; 3Ob23/76; 3Ob10/77; 3Ob110/83; 3Ob92/84; 3Ob45/85; 3Ob63/90; 3Ob43/95; 3Ob95/97k; 3Ob2231/96a; 3Ob2392/96b; 3Ob393/97h (3Ob394/97f); 3Ob153/98s; 3Ob92/98w; 3Ob248/99p; 3Ob280/00y; 3Ob209/01h; 3Ob244/02g; 3Ob138/03w; 3Ob113/03v; 3Ob162/03z (3Ob163/03x); 3Ob79/05x; 3Ob64/06t; 3Ob131/05v; 3Ob274/06z; 3Ob264/06d; 3Ob280/08k; 3Ob194/09i; 3Ob272/09k; 3Ob262/09i; 3Ob198/10d; 3Ob153/12i; 3Ob88/13g; 3Ob150/14a; 3Ob10/15i (3Ob12/15h); 3Ob68/16w; 3Ob215/16p; 3Ob97/17m; 3Ob211/17a; 3Ob173/18i; 3Ob193/18f; 3Ob141/23s; 3Ob205/25f; 3Ob208/25x; 2026-01-27): »Das Bewilligungsgericht hat bei der Entscheidung über den Exekutionsantrag zu prüfen, ob das Begehren (§ 54 EO) durch den Exekutionstitel gedeckt ist (§ 7 EO). Es hat hierbei die Verpflichtung nur auf Grund des Titels festzustellen; es hat nicht zu untersuchen, was der Verpflichtete nach dem Gesetz zu leisten hat, sondern nur, wozu er im Titel verpflichtet wurde.« Einordnung: Prüfung der Deckung durch den Titel (§ 7, `Bewilligung7`); nicht Gegenstand dieses Moduls.
* § 54, OGH **RS0000031** (`ECLI:AT:OGH0002:1974:RS0000031`, 3Ob222/73; 3Ob70/92; 3Ob133/99a; 3Ob113/05x; 3Ob102/06f; 3Ob17/09k; 3Ob215/16p; 3Ob208/25x; 2026-01-27): »Bei der Entscheidung über den Exekutionsantrag sind grundsätzlich nur das Vorbringen des betreibenden Gläubigers und die seinem Antrag angeschlossenen Urkunden (Exekutionstitel udgl) zu berücksichtigen (§ 54 EO). Soweit der betreibende Gläubiger rechtsaufhebende oder rechtseinschränkende Tatsachen im Exekutionsantrag vorbringt, sind diese zu beachten (RZ 1937,303; 3 Ob 296,297/56, 3 Ob 260/58).« Einordnung: Grundlage der Prüfung ist der Antrag mit seinen Urkunden; Quelle für `angaben54` und `urkunde54`.
* § 54, OGH **RS0106413** (`ECLI:AT:OGH0002:1996:RS0106413`, 3Ob2323/96f; 3Ob86/97m; 3Ob201/97y; 3Ob27/98m; 3Ob276/98d; 3Ob22/00g; 3Ob243/00g; 3Ob161/00y; 3Ob189/01t; 3Ob177/03f; 3Ob162/05b; 3Ob166/05s (3Ob167/05p); 3Ob232/06y; 3Ob53/08b; 3Ob145/09h; 3Ob152/13v; 3Ob219/15z; 3Ob151/16a; 3Ob147/16p; 3Ob215/16p; 3Ob138/20w; 3Ob208/25x; 2026-01-27): »Auch die einem Exekutionsantrag anhaftenden Inhaltsmängel sind gemäß § 54 Abs 3 EO in der Fassung der EO-Novelle 1995 verbesserungsfähig.« Einordnung: Frühere Fassung (§ 54 Abs 3 in der Fassung der EO-Novelle 1995, heute § 54a Abs 1): auch Inhaltsmängel sind verbesserungsfähig; Quelle für `verbesserung54a`.
* § 54, OGH **RS0000122** (`ECLI:AT:OGH0002:1960:RS0000122`, 3Ob516/59; 3Ob178/65; 3Ob150/66; 3Ob15/69; 3Ob29/74; 3Ob1042/95; 3Ob21/03i; 3Ob180/14p; 3Ob215/16p; 3Ob193/18f; 3Ob208/25x; 2026-01-27): »Bei der Bewilligung der Exekution ist der Exekutionstitel und die beantragte Exekutionsart zu prüfen. In die Prüfung der Frage, ob die begehrte Exekution auch zu einem Erfolg führen wird, insbesondere, ob die behauptete Forderung, deren Pfändung begehrt wird, überhaupt, oder doch in einer die Exekutionsbeschränkung übersteigenden Höhe besteht, hat sich das zur Exekutionsbewilligung berufene Gericht nicht einzulassen.« Einordnung: Umfang der Prüfung bei der Bewilligung; nicht modelliert.
* § 54, OGH **RS0000006** (`ECLI:AT:OGH0002:1960:RS0000006`, 3Ob60/65; 3Ob210/10v; 3Ob85/16w; 3Ob215/16p; 3Ob180/21y; 3Ob210/23p; 3Ob208/25x; 2026-01-27): »Die Anordnungen der Exekutionsordnung, soweit sie eine bestimmte Exekutionsart vorschreiben, sind zwingendes Recht, unterliegen nicht der Parteiverfügung und müssen daher in jeder Instanz von Amts wegen beachtet werden.« Einordnung: Die Exekutionsart ist zwingend; nicht modelliert.
* § 54, OGH **RS0000892** (`ECLI:AT:OGH0002:1977:RS0000892`, 3Ob62/77; 3Ob104/77; 3Ob116/77; 3Ob116/83; 3Ob114/90; 10ObS210/97y; 3Ob173/98g; 3Ob28/98h; 3Ob288/04f; 3Ob238/04b; 3Ob71/08z; 3Ob233/08y; 3Ob88/13g; 9Ob72/25s; 3Ob208/25x; 2026-01-27): »Bei der Exekutionsführung auf Grund eines Vergleiches kommt es nicht darauf an, was die Parteien bei Abschluss eines Vergleiches gemeint haben, sondern bloß auf den Wortlaut des Titels.« Einordnung: Auslegung des Titels nach seinem Wortlaut (§ 7); nicht Gegenstand dieses Moduls.
* § 54a, OGH **RS0122491** (`ECLI:AT:OGH0002:2007:RS0122491`, 3Ob134/07p; 2007-08-16): »Ein Exekutionsantrag nach § 350 EO ist einer Verbesserung nach § 54 Abs 3 EO beziehungsweise § 54a Abs 3 Z 3 EO nicht zugänglich, wenn diese mit der Gefahr einer unzulässigen Rangverschiebung verbunden wäre.« Einordnung: Rechtssatz zu einer früheren Fassung (‚§ 54 Abs 3 EO beziehungsweise § 54a Abs 3 Z 3 EO‘); dass er zum geltenden § 54a Abs 1 fortgilt, ist nicht belegt. Er ist darum keine gleichrangige Sicht: `verbesserung54a` gibt dort, wo er greifen könnte, `offen`; siehe Spannung ‚Keine Verbesserung bei Gefahr der Rangverschiebung‘.

## Spannungen

### Anwaltspflicht für Rechtsmittel
**Art:** Analogie

**Wortlaut:** § 52 Satz 2 EO: „Die Vertretung durch Rechtsanwälte ist im Exekutionsverfahren weder vor den Bezirksgerichten noch vor den Gerichtshöfen erster Instanz geboten.“ (NOR40233568)

**Rechtsprechung:** OGH RS0119921, 7Ob10/05d, 2005-02-16: »Rechtsmittel unterliegen auch der absoluten Anwaltspflicht.«

**Modell:** Der Rechtssatz betrifft einstweilige Verfügungen im Zusammenhang mit Ehescheidungssachen; seine Übertragung auf jedes Rechtsmittel im Exekutionsverfahren ist eine Analogie. `anwaltspflicht52` rechnet beide Sichten: nach dem Wortlaut zählt nur das Gericht, vor dem gehandelt wird (Bezirksgericht oder Gerichtshof erster Instanz: ausgeschlossen), nach der Rechtsprechung besteht für ein Rechtsmittel Anwaltspflicht; `anwaltspflichtBeide52` gibt dann `offen` (`anwaltspflicht52_sichten`). Vor dem Rechtsmittelgericht sagt § 52 nichts; dort gilt § 27 ZPO.

### Nichtigkeit bei Unzuständigkeit
**Art:** Ergänzung

**Wortlaut:** § 51 Satz 1 EO: „Die im gegenwärtigen Gesetz angeordneten Gerichtsstände sind ausschließliche.“ (NOR40237072)

**Rechtsprechung:** OGH RS0001904, 3Ob134/68 und weitere, zuletzt 2009-07-22: »Eine vom unheilbar unzuständigen Exekutionsgericht erlassene Exekutionsbewilligung ist zur Gänze nichtig« Dagegen für die Folgen OGH RS0001900, 2Ob724/50 und weitere, zuletzt 2007-12-11: »doch bleiben die bereits vollzogenen Exekutionsakte oder Sicherungsmaßnahmen und die bereits in Rechtskraft erwachsenen Beschlüsse aufrecht.«

**Modell:** `nichtig51` rechnet beide Sichten: Nach dem Wortlaut nennt § 51 keine Folge der Unzuständigkeit (‚nicht geregelt‘); nach RS0001904 und RS0001630 ist die Entscheidung nichtig, wenn das Gericht nach `ausschliesslich51` ausgeschlossen ist. `nichtigBeide51` gibt dann `offen` (`ausschliesslich51_mit_5b`). Dass vollzogene Akte und rechtskräftige Beschlüsse nach RS0001900 aufrecht bleiben, ist nicht modelliert.

### Keine Verbesserung bei Gefahr der Rangverschiebung (Rechtssatz zu früherer Fassung)
**Art:** Novelle

**Wortlaut:** § 54a Abs 1 EO: „Fehlt im Exekutionsantrag das gesetzlich vorgeschriebene Vorbringen oder sind ihm nicht alle vorgeschriebenen Urkunden angeschlossen, so ist der Schriftsatz zur Verbesserung zurückzustellen.“ (NOR40233571)

**Rechtsprechung:** OGH RS0122491, 3Ob134/07p, 2007-08-16 (frühere Gliederung): »Ein Exekutionsantrag nach § 350 EO ist einer Verbesserung nach § 54 Abs 3 EO beziehungsweise § 54a Abs 3 Z 3 EO nicht zugänglich, wenn diese mit der Gefahr einer unzulässigen Rangverschiebung verbunden wäre.«

**Modell:** Nach dem Wortlaut ist jeder unvollständige Antrag zurückzustellen. Der Rechtssatz nennt die frühere Gliederung; ob er zum geltenden § 54a Abs 1 fortgilt, ist nicht belegt, darum ist er keine gleichrangige Sicht. `verbesserung54a` gibt für einen Antrag nach § 350 mit sicherer oder offener Gefahr der Rangverschiebung `offen`, sonst den Wortlaut (`verbesserung54a_rangverschiebung`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Gerichtsstände, die die EO nicht anordnet (§ 51 Satz 1):** ‚ausschließliche‘ betrifft ‚die im gegenwärtigen Gesetz angeordneten Gerichtsstände‘; ordnet die EO für einen Fall keinen an, sagt Satz 1 nichts (‚nicht geregelt‘, kein Umkehrschluss; `ausschliesslich51`).
* **Andere Anstöße zur Bewilligung (§ 54 Abs 1 Satz 1):** ‚erfolgt auf Antrag des betreibenden Gläubigers‘ sagt wörtlich nichts über einen anderen Anstoß; als Antragsgrundsatz gelesen schließt es ihn aus. Beide Lesarten (`Lesart54`, `bewilligungAuf54_lesarten`).
* **Bezug des Relativsatzes in § 54 Abs 2 Z 3 Satz 2:** ‚für deren Durchführung ein Verwalter zu bestellen ist‘ kann sich nur auf die Vermögensrechte oder auf alle drei Arten beziehen; beide Lesarten (`LesartZ3_54`, `angabenZ3_54_lesarten`).
* **Exekutionspaket mit anderem Antrag (§ 54 Abs 2 Z 3 Satz 2):** Beantragt der Gläubiger neben dem Paket anderes, beschreibt der Antragstyp `Exekutionspaket19.Antrag19` das andere nicht; ob es der Angaben bedarf, bleibt `offen` (`angabenZ3_54_lesarten`).
* **Gesamtbetrag bei mehreren Titeln (§ 54 Abs 4):** Abs 4 lässt den Gesamtbetrag bei Unterhalt und wiederkehrenden Leistungen aus demselben Rechtsgrund genügen; für andere Forderungen mit mehreren Titeln sagt der Text nichts (`offen`, kein Umkehrschluss; `betragGenuegt54_grenze`).
* **Andere Formen (§ 53 Abs 1 Satz 1):** Schriftsatz und Protokoll sind zulässig; andere Formen nennt der Satz nicht (‚nicht geregelt‘, `form53`).

## Befunde

* **Ausschließliche Gerichtsstände (`ausschliesslich51_mit_5b`):** Ordnet die EO für den Fall einen Gerichtsstand an, ist ein Gericht, das `Zustaendigkeit5b.antragBeide5` nicht nennt, ausgeschlossen; seine Bewilligung ist nach der Rechtsprechung nichtig, nach dem Wortlaut sagt § 51 dazu nichts (zusammen `offen`).
* **Vereinbarung und Einlassung (`vereinbarung51_gegen_104JN`, `einlassung51_gegen_104JN`):** Für alle Lagen: eine nach `JN.Zustaendigkeit.prorogationWirksam` wirksame Vereinbarung und eine nach `JN.Zustaendigkeit.einlassungHeilt` heilende Einlassung wirken im Prozess, im Exekutionsverfahren nicht.
* **Handeln in Person (`handeln52_wie_26ZPO`):** Ohne Anwaltspflicht wie `ZPO.Prozessvertretung.prozesshandlungMoeglich`; mit Anwaltspflicht lässt § 52 das Handeln in Person zu, § 26 ZPO regelt es nicht.
* **Keine Anwaltspflicht (`anwaltspflicht52_gegen_27ZPO`, `anwaltspflicht52_wertgrenze`):** Für alle Handlungen außerhalb der Gerichtskanzlei verlangt `ZPO.Verfahrensgang.absoluteAnwaltspflicht` vor dem Gerichtshof erster Instanz den Anwalt, § 52 nicht; vor dem Bezirksgericht unter der Wertgrenze verlangt ihn auch die ZPO nicht.
* **Form (`form53_mit_74ZPO`, `beilagen53_gegen_81ZPO`):** Weil § 53 das Protokoll zulässt, verlangt `ZPO.SchriftsatzInhalt.schriftsatzErforderlich` keinen Schriftsatz; Abschriften der Beilagen sind nach § 81 ZPO anzuschließen (`ZPO.SchriftsatzVerbesserung.abschriftenAnzuschliessen`), nach § 53 Abs 2 Satz 3 nicht zuzustellen.
* **Inhalt des Antrags (`z1_54_wie_75ZPO`, `geld54_mit_8a`, `angaben54_beispiele`):** Für alle Anträge ohne Parteienbezeichnung fehlt Z 1, und `ZPO.SchriftsatzInhalt.mangel` meldet den Mangel; Zinsen über dem Basiszinssatz nach `Bewilligung7.zinsen8a` sind variabel und verlangen den Zinssatz, soweit er feststeht.
* **Urkunden (`bestaetigung54_vergleich`, `urkunde54_beispiele`):** Für alle Vergleiche, Notariatsakte und Kostenbeschlüsse keine Bestätigung der Vollstreckbarkeit; Titel nach `Exekutionstitel1.Akt1`; ausländisch ist ein Titel, den § 2 nicht gleichstellt (`auslaendisch54` mit `Exekutionstitel1.gleichstellung2`), auch der Schiedsspruch einer dem Inland unterstellten Stelle im Ausland. Dieselbe Einteilung nimmt § 54b Abs 1 Z 4 (`Bewilligungsverfahren54b.z4_54b_wie_54`).
* **Verbesserung (`verbesserung54a_gegen_84ZPO`, `verbesserung54a_rangverschiebung`, `verbesserung54a_mit_54`):** § 54a verlangt die Verbesserung auch ohne einzuhaltende Frist, § 84 Abs 3 ZPO dann nicht; ein unvollständiger Musterantrag nach `angaben54` und `fehlendeUrkunden54` ist zurückzustellen; beim Antrag nach § 350 mit Gefahr der Rangverschiebung `offen` (OGH RS0122491, frühere Fassung).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht und Befugnis = `besteht`; ‚keine Anwendung‘, ‚wirkungslos‘, ‚weder … noch … geboten‘, ‚ohne‘, ‚nicht zuzustellen‘, ‚nicht erforderlich‘ und ‚bedarf es nicht‘ = `ausgeschlossen`; ‚nur dann‘ = notwendige Bedingung (erfüllt: ‚nicht geregelt‘); der Text schweigt = ‚nicht geregelt‘.
* Das Verfahren (Exekutionsverfahren oder Prozess nach der ZPO), ob die EO für den Fall einen Gerichtsstand anordnet, das Gericht, das Rechtsmittel, die Form, die vorgelegten Urkunden und die Titelzahl sind Tatsachen (Eingaben); Bestimmtheit des Anspruchs, vollständige Wiedergabe, wesentliche Angaben, Vollständigkeit der Angaben und die Gefahr der Rangverschiebung sind Wertungen.
* Beträge, Zinsen und Wertsicherung prüft das Modul nur auf ihre Angabe; ihre Höhe und die Deckung durch den Titel rechnen `Bewilligung7` und das Bewilligungsverfahren.

## Mutationstest

Lauf 1 (`tools/mutiere.py` mit `-j 1`, ohne die Muster `musterLage51`, `musterHandlung52`, `musterGeld54`, `musterAntrag54`): 133 Mutanten, 121 gültig, 107 getötet, 14 überlebt, 12 ungültig. Fünf Überlebende waren Lücken und sind mit Sätzen gebunden: `z2_54` mit `betragGenuegt54` statt `geld54` (`angaben54_beispiele`, beanspruchte Nebengebühren ohne Angabe), ‚oder‘ statt ‚und‘ bei selbst ausgestelltem Titel in `urkunde54` und drei Mutanten in `fehlendeUrkunden54` (`urkunde54_beispiele`).

Lauf 2 (voll, nach den neuen Sätzen, Endstand): 133 Mutanten, 121 gültig, 112 getötet, 9 überlebt, 12 ungültig. Die 9 Überlebenden sind gleichwertig: vertauschte Argumente von `Zustaendigkeit5b.beide5b` (`anwaltspflichtBeide52`, `bewilligungAuf54`, `angabenZ3_54`; symmetrisch); vertauschte Argumente des Kleene-‚und‘ und ‚oder‘ (`geld54`, `z2_54`, `angaben54`, `verbesserung54a`; kommutativ); ein verneintes Rechtsmittel- bzw. § 350-Merkmal in der Wortlaut-Sicht von `anwaltspflichtBeide52` und der damaligen beidseitigen Fassung von § 54a (die Wortlaut-Sicht liest es nicht).

Nachlauf nach dem Review (`tools/mutiere.py` mit `-j 1`, nur die geänderten und neuen Definitionen `ausschliesslich51`, `nichtig51`, `nichtigBeide51`, `protokollabschrift53`, `vermoegensart54`, `befreit54`, `angabenZ3Nach54`, `angabenZ3_54`, `z3_54`, `angaben54`, `auslaendisch54`, `urkunde54`, `verbesserung54a`; Endstand): 80 Mutanten, 61 gültig, 55 getötet, 6 überlebt, 19 ungültig. Die 6 Überlebenden sind gleichwertig: vertauschte Argumente von `Zustaendigkeit5b.beide5b` in `nichtigBeide51` und `angabenZ3_54` (symmetrisch); vertauschte Glieder des Kleene-‚und‘ in `angaben54` und des Kleene-‚oder‘ in `verbesserung54a` (kommutativ); in `vermoegensart54` Fahrnis als Forderung statt als bewegliche Sache (`befreit54` behandelt beide Arten nach beiden Lesarten gleich); ein verneintes Merkmal ‚anderes Recht ist Vermögensrecht‘ in der Lesart `LesartZ3_54.alleDreiArten` (diese Lesart verlangt für alle drei Arten den Verwalter und liest die Art nicht). `nichtig51` hat keinen gültigen Werkzeug-Mutanten; seine drei Zweige bindet `ausschliesslich51_mit_5b`. Die früheren Läufe oben betreffen den Stand vor dem Review; die dort genannte beidseitige Fassung von § 54a (damals verbesserungBeide54a) gibt es nicht mehr.

Handmutanten (Kopien unter `~/scratch/eo/tmp-Antraege50/`, nicht im Repo) für die Definitionen ohne gültigen Werkzeug-Mutanten (`ausschliesslich51`, `nichtig51`, `handeln52`, `ebene52`, `beibringung53`, `entfall53`, `bewilligungAufNach54`): 19 Handmutanten, 19 getötet. Der zunächst überlebende Handmutant von `ebene52` (Bezirksgericht als höheres Gericht) ist mit `anwaltspflicht52_wertgrenze` gebunden.

## Nicht modelliert

Nicht abgebildet sind die ‚sonst vorgeschriebenen besonderen Angaben und Belege‘ der einzelnen Exekutionsarten (§ 54 Abs 2 Satz 1), die Form der Ausfertigung (RGZ0000103), die Folgen der Nichtigkeit für vollzogene Akte (RS0001900), die Anfechtbarkeit des Verbesserungsauftrags (RS0036243) und wer Bevollmächtigter sein kann (RS0001919).

Alle Stellen der §§ 50 bis 54a sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 50, 51, 52, 53, 54, 54a EO, OGH RS0001904, RS0119921, RS0122491 | `ausschliesslich51_mit_5b`, `vereinbarung51_gegen_104JN`, `anwaltspflicht52_sichten`, `protokollabschrift53_beispiele`, `angabenZ3_54_lesarten`, `urkunde54_beispiele`, `verbesserung54a_rangverschiebung`

namespace AustrianLawLean.EO.Antraege50

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Exekutionstitel1 (Akt1 Ort2)
open AustrianLawLean.EO.Exekutionspaket19 (Antrag19 Exekutionsart19)
open AustrianLawLean.JN.Zustaendigkeit (Gerichtsstandslage Gerichtsart)

/-! ## Laienrichter und Gerichtsstände (§§ 50, 51) -/

/-- Worum es geht: das eigentliche Exekutionsverfahren oder ein im Zusammenhang mit ihm entstehender Prozess (etwa nach §§ 35 bis 37), der nach der ZPO zu verhandeln und zu entscheiden ist (OGH RS0001878, RS0001485; vgl. § 58 Abs 2 Halbsatz 2). Welche Art vorliegt, ist Eingabe. -/
inductive Verfahren50 where
  /-- Das Exekutionsverfahren selbst (Bewilligung, Vollzug, Entscheidungen des Exekutionsgerichts). -/
  | exekutionsverfahren
  /-- Ein Prozess im Zusammenhang mit der Exekution (Oppositions-, Impugnations-, Exszindierungsklage). -/
  | prozess
  deriving DecidableEq, Repr

/-- **§ 50:** Ist ein fachkundiger Laienrichter beizuziehen? Sehen gesetzliche Bestimmungen die Beiziehung vor (Tatsache), ‚finden‘ sie ‚auf die Ausübung der Gerichtsbarkeit im Exekutionsverfahren keine Anwendung‘: im Exekutionsverfahren `ausgeschlossen`. In einem Prozess nach §§ 35 bis 37 gilt § 50 nicht (OGH RS0001878, RS0001884: ‚nicht für Rechtsstreitigkeiten nach der Exekutionsordnung‘), er sagt dort nichts (‚nicht geregelt‘). Ohne eine solche Bestimmung sagt § 50 nichts.
    * @key p50/t1 -/
def laienrichter50 (v : Verfahren50) (beiziehungVorgesehen : Bool) : Ausgang :=
  if !beiziehungVorgesehen then .nichtGeregelt
  else match v with
    | .exekutionsverfahren => .ausgeschlossen
    | .prozess => .nichtGeregelt

/-- **§ 51 Satz 1:** Ist das Gericht zuständig, wenn `nachEO` das Ergebnis der Gerichtsstände der EO für dieses Gericht ist (etwa `Zustaendigkeit3.oertlichZustaendig4` oder `Zustaendigkeit5b.antragBeide5`)? Satz 1 betrifft nur ‚die im gegenwärtigen Gesetz angeordneten Gerichtsstände‘: Ordnet die EO für den Fall einen Gerichtsstand an (`eoRegeltFall`, Tatsache), ‚sind‘ sie ‚ausschließliche‘: Ergibt die EO das Gericht (`besteht`), bleibt es dabei; ergibt sie es nicht (‚nicht geregelt‘ oder `ausgeschlossen`), ist dieses Gericht neben dem angeordneten `ausgeschlossen`; `offen` bleibt `offen`. Ordnet die EO für den Fall keinen Gerichtsstand an, sagt Satz 1 nichts (kein Umkehrschluss auf ein Gericht, das die EO gar nicht regelt). In einem Prozess nach §§ 35 bis 37 gilt § 51 nicht (OGH RS0001878, RS0001485): ‚nicht geregelt‘.
    * @key p51/t1/satz1 -/
def ausschliesslich51 (v : Verfahren50) (eoRegeltFall : Bool) (nachEO : Ausgang) : Ausgang :=
  match v with
  | .prozess => .nichtGeregelt
  | .exekutionsverfahren =>
    if !eoRegeltFall then .nichtGeregelt
    else match nachEO with
      | .besteht => .besteht
      | .offen => .offen
      | _ => .ausgeschlossen

/-- **§ 51 Satz 2 mit § 104 JN:** Hat eine Vereinbarung der Parteien über die Zuständigkeit Wirkung? Ohne Vereinbarung (`Gerichtsstandslage.vereinbart` leer) sagt § 51 nichts. Im Exekutionsverfahren ist sie ‚wirkungslos‘ (`ausgeschlossen`), auch wenn sie nach § 104 JN wirksam wäre. In einem Prozess nach der EO gilt Satz 2 nicht (OGH RS0001485: ‚zulässig, für einen Oppositionsstreit die Zuständigkeit eines anderen Gerichtes als des Bewilligungsgerichtes zu vereinbaren‘); dort entscheidet § 104 Abs 1 und 2 JN (`JN.Zustaendigkeit.prorogationWirksam`, ‚nur dann rechtliche Wirkung‘: sonst `ausgeschlossen`).
    * @key p51/t1/satz2 -/
def vereinbarung51 (v : Verfahren50) (l : Gerichtsstandslage) (gewaehlt sachlich : Gerichtsart) (ausschliesslichGerichtshof : Bool) :
    Ausgang :=
  if l.vereinbart.isNone then .nichtGeregelt
  else match v with
    | .exekutionsverfahren => .ausgeschlossen
    | .prozess => if JN.Zustaendigkeit.prorogationWirksam l gewaehlt sachlich ausschliesslichGerichtshof then .besteht else .ausgeschlossen

/-- **§ 51 Satz 1 mit § 104 Abs 3 JN (Folgerung):** Wird ein unzuständiges Gericht durch Einlassung zuständig? Die Heilung des § 104 Abs 3 JN rechnet `JN.Zustaendigkeit.einlassungHeilt`. Im Exekutionsverfahren ist die Unzuständigkeit wegen der ausschließlichen Gerichtsstände nicht heilbar (Folgerung aus Satz 1; OGH RS0001904: ‚unheilbar unzuständigen Exekutionsgericht‘): `ausgeschlossen`. Im Prozess heilt sie nach § 104 Abs 3 JN (`besteht`). Liegen die Voraussetzungen der Heilung nicht vor, sagt der Satz nichts.
    * @key p51/t1/satz1 -/
def einlassung51 (v : Verfahren50) (eingelassen einredeErhoben anwaltOderNotar belehrtUndProtokolliert : Bool) : Ausgang :=
  if !JN.Zustaendigkeit.einlassungHeilt eingelassen einredeErhoben anwaltOderNotar belehrtUndProtokolliert then .nichtGeregelt
  else match v with
    | .exekutionsverfahren => .ausgeschlossen
    | .prozess => .besteht

/-- **§ 51 Satz 1 (je Sicht):** Ist die Entscheidung des Gerichts nichtig (§ 477 Abs 1 Z 3 ZPO), wenn `zustaendig` das Ergebnis von `ausschliesslich51` ist? Nach dem **Wortlaut** nennt § 51 keine Folge der Unzuständigkeit (‚nicht geregelt‘). Nach der **Rechtsprechung** ist im Exekutionsverfahren die Bewilligung eines unzuständigen Gerichts ‚zur Gänze nichtig‘ (OGH RS0001904; RS0001630: ‚zufolge § 51 EO, § 477 Z 3 ZPO nichtig‘): bei `ausgeschlossen` `besteht`, bei `offen` `offen`; ein zuständiges Gericht und den Prozess (RS0001485: Einbringung beim unzuständigen Gericht ‚nicht den Nichtigkeitsgrund‘) regelt der Rechtssatz nicht.
    * @key p51/t1/satz1 -/
def nichtig51 (s : Sicht5b) (v : Verfahren50) (zustaendig : Ausgang) : Ausgang :=
  match s, v, zustaendig with
  | .rechtsprechung, .exekutionsverfahren, .ausgeschlossen => .besteht
  | .rechtsprechung, .exekutionsverfahren, .offen => .offen
  | _, _, _ => .nichtGeregelt

/-- **§ 51 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p51/t1/satz1 -/
def nichtigBeide51 (v : Verfahren50) (zustaendig : Ausgang) : Ausgang :=
  beide5b (nichtig51 .wortlaut v zustaendig) (nichtig51 .rechtsprechung v zustaendig)

/-! ## Vertretung (§ 52) -/

/-- Wer im Exekutionsverfahren handelt (§ 52 Satz 1). -/
inductive Beteiligter52 where
  /-- Eine Partei (betreibender Gläubiger, Verpflichteter). -/
  | partei
  /-- Ein sonstiger Beteiligter (etwa Drittschuldner, Pfandgläubiger). -/
  | sonstigerBeteiligter
  /-- Jemand, der am Exekutionsverfahren nicht beteiligt ist. -/
  | unbeteiligt
  deriving DecidableEq, Repr

/-- **§ 52 Satz 1:** Kann die Person im Exekutionsverfahren handeln, ‚sowohl in Person, als durch Bevollmächtigte‘? Parteien und sonstige Beteiligte: `besteht`, für beide Weisen (`ZPO.Prozessvertretung.Weise`); die Weise ist darum keine Eingabe. Andere nennt Satz 1 nicht (‚nicht geregelt‘). Ob Satz 1 auch vor dem Rechtsmittelgericht gilt, wenn dort Anwaltspflicht besteht (`anwaltspflicht52`), sagt der Text nicht (Wortlautfrage im Kopf).
    * @key p52/t1/satz1 -/
def handeln52 : Beteiligter52 → Ausgang
  | .partei => .besteht
  | .sonstigerBeteiligter => .besteht
  | .unbeteiligt => .nichtGeregelt

/-- Vor welchem Gericht gehandelt wird (§ 52 Satz 2). -/
inductive Instanz52 where
  /-- Bezirksgericht. -/
  | bezirksgericht
  /-- Gerichtshof erster Instanz. -/
  | gerichtshofErsterInstanz
  /-- Rechtsmittelgericht (Gerichtshof zweiter Instanz, OGH), vor dem gehandelt wird. -/
  | rechtsmittelgericht
  deriving DecidableEq, Repr

/-- Die Ebene der ZPO (`ZPO.Verfahrensgang.Ebene`) zum Gericht: Bezirksgericht oder höheres Gericht.
    * Keine Stelle des Gesetzes; Brücke zu `ZPO.Verfahrensgang.absoluteAnwaltspflicht`. -/
def ebene52 : Instanz52 → ZPO.Verfahrensgang.Ebene
  | .bezirksgericht => .bezirksgericht
  | _ => .hoehereGerichte

/-- **§ 52 Satz 2 (je Sicht):** Ist die Vertretung durch Rechtsanwälte geboten? Vor dem Bezirksgericht und dem Gerichtshof erster Instanz ‚weder … noch … geboten‘ (`ausgeschlossen`, ausdrückliche Verneinung). Vor dem Rechtsmittelgericht sagt § 52 nichts; über § 78 EO gilt § 27 ZPO (Folgerung): `ZPO.Verfahrensgang.absoluteAnwaltspflicht` für die höheren Gerichte (`besteht`, sonst ‚nicht geregelt‘). Nach dem **Wortlaut** zählt nur das Gericht, vor dem gehandelt wird; ein Rechtsmittel (`rechtsmittel`), das beim Gericht erster Instanz eingebracht wird, ist von Satz 2 erfasst. Nach der **Rechtsprechung** unterliegen ‚Rechtsmittel … auch der absoluten Anwaltspflicht‘ (OGH RS0119921, zum Provisorialverfahren; auf das Exekutionsverfahren übertragen eine Analogie): `besteht`.
    * @key p52/t1/satz2 -/
def anwaltspflicht52 (s : Sicht5b) (g : Instanz52) (rechtsmittel : Bool) (h : ZPO.Verfahrensgang.Handlung) : Ausgang :=
  match g with
  | .rechtsmittelgericht => if ZPO.Verfahrensgang.absoluteAnwaltspflicht (ebene52 g) h then .besteht else .nichtGeregelt
  | _ =>
    match s with
    | .wortlaut => .ausgeschlossen
    | .rechtsprechung => if rechtsmittel then .besteht else .ausgeschlossen

/-- **§ 52 Satz 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p52/t1/satz2 -/
def anwaltspflichtBeide52 (g : Instanz52) (rechtsmittel : Bool) (h : ZPO.Verfahrensgang.Handlung) : Ausgang :=
  beide5b (anwaltspflicht52 .wortlaut g rechtsmittel h) (anwaltspflicht52 .rechtsprechung g rechtsmittel h)

/-! ## Form der Anträge (§ 53) -/

/-- Wie ein Antrag angebracht wird (§ 53 Abs 1). -/
inductive Form53 where
  /-- Mittels Schriftsatzes. -/
  | schriftsatz
  /-- Mündlich zu gerichtlichem Protokoll. -/
  | protokoll
  /-- Auf eine andere Weise (etwa formlos am Telefon). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 53 Abs 1 Satz 1:** Kann der Antrag in dieser Form angebracht werden? Schriftsatz und Protokoll: `besteht`, ‚falls in diesem Gesetz nichts anderes bestimmt ist‘ (Tatsache; sonst ‚nicht geregelt‘). Andere Formen nennt Satz 1 nicht (‚nicht geregelt‘).
    * @key p53/abs1/satz1 -/
def form53 (f : Form53) (andersBestimmt : Bool) : Ausgang :=
  if andersBestimmt then .nichtGeregelt
  else match f with
    | .schriftsatz => .besteht
    | .protokoll => .besteht
    | .andere => .nichtGeregelt

/-- **§ 53 Abs 1 Satz 2:** Hat das Gericht die zur Stellung eines dem Gesetz entsprechenden Antrages nötige Anleitung zu geben? Bei einem mündlich vorgebrachten Antrag `besteht`; sonst sagt Satz 2 nichts.
    * @key p53/abs1/satz2 -/
def anleitung53 (f : Form53) : Ausgang :=
  if f = .protokoll then .besteht else .nichtGeregelt

/-- Was beim Überreichen eines Schriftsatzes beizubringen sein könnte (§ 53 Abs 2 Satz 1). -/
inductive Beibringung53 where
  /-- Eine Ausfertigung des Schriftsatzes. -/
  | ausfertigung
  /-- Eine weitere Ausfertigung. -/
  | weitereAusfertigung
  /-- Halbschriften (Gleichschriften für Gegner und Akt). -/
  | halbschrift
  deriving DecidableEq, Repr

/-- **§ 53 Abs 2 Satz 1:** Ist das Stück beizubringen? ‚in einfacher Ausfertigung und ohne Beibringung von Halbschriften zu überreichen‘: die eine Ausfertigung `besteht`; weitere Ausfertigungen und Halbschriften sind nicht erforderlich (`ausgeschlossen`).
    * @key p53/abs2/satz1 -/
def beibringung53 : Beibringung53 → Ausgang
  | .ausfertigung => .besteht
  | .weitereAusfertigung => .ausgeschlossen
  | .halbschrift => .ausgeschlossen

/-- **§ 53 Abs 2 Satz 2:** Kann die Zustellung einer Ausfertigung des Schriftsatzes an den Gegner entfallen? Wenn sein Inhalt ‚in der Erledigung des Gerichts vollständig wiedergegeben wird‘ (Wertung): Befugnis `besteht`; sonst sagt Satz 2 nichts.
    * @key p53/abs2/satz2 -/
def entfall53 (vollstaendigWiedergegeben : Wertung) : Ausgang := folgeWenn vollstaendigWiedergegeben

/-- **§ 53 Abs 2 Satz 3:** Sind Abschriften der Beilagen zuzustellen? Dem Gegner ‚nicht‘ (`ausgeschlossen`); andere Empfänger nennt Satz 3 nicht.
    * @key p53/abs2/satz3 -/
def beilagen53 (anGegner : Bool) : Ausgang := if anGegner then .ausgeschlossen else .nichtGeregelt

/-- **§ 53 Abs 3:** Ist dem Gegner bei der Mitteilung des Beschlusses eine Abschrift des Protokolls über einen mündlich vorgebrachten Antrag zuzustellen? ‚nur dann …, wenn das Protokoll … wesentliche aus dem Beschlusse selbst nicht ersichtliche Angaben enthält‘ (Wertung): notwendige Bedingung (`notwendigeBedingung`): fehlen sie, `ausgeschlossen`; enthält es sie, sagt Abs 3 nichts Weiteres (‚nicht geregelt‘, ‚nur dann‘ ist nicht hinreichend). Ein schriftlicher Antrag hat kein solches Protokoll (‚nicht geregelt‘).
    * @key p53/abs3 -/
def protokollabschrift53 (muendlich : Bool) (wesentlicheAngaben : Wertung) : Ausgang :=
  if !muendlich then .nichtGeregelt else notwendigeBedingung wesentlicheAngaben

/-! ## Antrag und Bewilligung (§ 54 Abs 1) -/

/-- Wer das Bewilligungsverfahren anstößt (§ 54 Abs 1 Satz 1). -/
inductive Anstoss54 where
  /-- Ein Antrag des betreibenden Gläubigers. -/
  | antragDesGlaeubigers
  /-- Ein Antrag eines anderen (etwa des Verpflichteten). -/
  | antragEinesAnderen
  /-- Kein Antrag, das Gericht von Amts wegen. -/
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- Wie ‚Die Bewilligung der Exekution erfolgt auf Antrag des betreibenden Gläubigers‘ zu lesen ist (Lesart, keine Voreinstellung). -/
inductive Lesart54 where
  /-- Wörtlich: Satz 1 nennt den Antrag des Gläubigers; über andere Anstöße sagt er nichts. -/
  | woertlich
  /-- Antragsgrundsatz: Die Bewilligung erfolgt nur auf Antrag des Gläubigers. -/
  | antragsgrundsatz
  deriving DecidableEq, Repr

/-- **§ 54 Abs 1 Satz 1 (eine Lesart):** Erfolgt die Bewilligung auf diesen Anstoß? Auf Antrag des betreibenden Gläubigers `besteht` (die übrigen Voraussetzungen der Bewilligung stehen anderswo, etwa `Bewilligung7.bewilligung7`). Andere Anstöße: nach `Lesart54.woertlich` ‚nicht geregelt‘ (kein ‚nur‘ im Text), nach `Lesart54.antragsgrundsatz` `ausgeschlossen`.
    * @key p54/abs1/satz1 -/
def bewilligungAufNach54 (l : Lesart54) (a : Anstoss54) : Ausgang :=
  match a, l with
  | .antragDesGlaeubigers, _ => .besteht
  | _, .woertlich => .nichtGeregelt
  | _, .antragsgrundsatz => .ausgeschlossen

/-- **§ 54 Abs 1 Satz 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p54/abs1/satz1 -/
def bewilligungAuf54 (a : Anstoss54) : Ausgang :=
  beide5b (bewilligungAufNach54 .woertlich a) (bewilligungAufNach54 .antragsgrundsatz a)

/-- Was das Gericht vor dem Beschluss über den Antrag tut (§ 54 Abs 1 Satz 2). -/
inductive Vorgang54 where
  /-- Eine mündliche Verhandlung. -/
  | muendlicheVerhandlung
  /-- Die Einvernehmung des Gegners. -/
  | einvernehmungDesGegners
  /-- Die Beschlussfassung über den Antrag. -/
  | beschluss
  deriving DecidableEq, Repr

/-- **§ 54 Abs 1 Satz 2:** Ist der Vorgang vor der Entscheidung über den Antrag auf Bewilligung vorgesehen? ‚ohne vorhergehende mündliche Verhandlung und ohne Einvernehmung des Gegners Beschluss zu fassen‘: Verhandlung und Einvernehmung `ausgeschlossen`, Beschluss `besteht`; ‚sofern nichts anderes angeordnet ist‘ (Tatsache): dann ‚nicht geregelt‘. Daher sind bei der Entscheidung ‚grundsätzlich nur das Vorbringen des betreibenden Gläubigers und die seinem Antrag angeschlossenen Urkunden … zu berücksichtigen‘ (OGH RS0000031).
    * @key p54/abs1/satz2 -/
def vorgang54 (v : Vorgang54) (andersAngeordnet : Bool) : Ausgang :=
  if andersAngeordnet then .nichtGeregelt
  else match v with
    | .beschluss => .besteht
    | _ => .ausgeschlossen

/-! ## Inhalt des Antrags (§ 54 Abs 2 und 4) -/

/-- Wie der Antrag den hereinzubringenden Betrag angibt (§ 54 Abs 2 Z 2 lit a, Abs 4). -/
inductive Betrag54 where
  /-- Je Exekutionstitel ein Betrag. -/
  | jeTitel
  /-- Nur ein Gesamtbetrag. -/
  | gesamtbetrag
  /-- Kein Betrag. -/
  | keiner
  deriving DecidableEq, Repr

/-- Die Angaben zu einer Geldforderung (§ 54 Abs 2 Z 2 Satz 2 lit a bis d, Abs 4). -/
structure Geld54 where
  /-- Wie der Betrag angegeben ist (lit a). -/
  betrag : Betrag54
  /-- Die Zahl der Exekutionstitel, die der Forderung zugrunde liegen (Abs 4). -/
  titel : Nat
  /-- Die Forderung ist eine Unterhaltsforderung oder eine Forderung auf sonstige wiederkehrende Leistungen aus demselben Rechtsgrund (Abs 4). -/
  wiederkehrendDerselbeGrund : Bool
  /-- Es werden Nebengebühren beansprucht (lit b). -/
  nebengebuehrenBeansprucht : Bool
  /-- Die beanspruchten Nebengebühren sind angegeben (lit b). -/
  nebengebuehrenAngegeben : Bool
  /-- Die beanspruchten Zinsen, wie der Titel sie angibt (`Bewilligung7.Zinsangabe8a`); keine Zinsen: `none` (lit c). -/
  zinsen : Option Bewilligung7.Zinsangabe8a
  /-- Der prozentmäßige Zinssatz steht fest (Wertung, lit c: ‚soweit er feststeht‘). -/
  zinssatzFeststeht : Wertung
  /-- Ein prozentmäßiger Zinssatz ist angegeben (lit c). -/
  zinssatzAngegeben : Bool
  /-- Der Titel enthält eine Wertsicherungsklausel (lit d). -/
  wertsicherungsklausel : Bool
  /-- Der Anspruch aus der Wertsicherungsklausel ist angegeben (lit d). -/
  wertsicherungAngegeben : Bool
  deriving DecidableEq, Repr

/-- **§ 54 Abs 2 Z 2 lit c (Hilfe):** Sind die Zinsen variabel? Ein fester Zinssatz nicht; Prozentpunkte über dem Basiszinssatz und ein erhöhter Basiszinssatz (`Bewilligung7.Zinsangabe8a`) folgen dem Basiszinssatz und sind variabel.
    * @key p54/abs2/z2/litc -/
def variabel54 : Bewilligung7.Zinsangabe8a → Bool
  | .fest _ => false
  | _ => true

/-- **§ 54 Abs 2 Z 2 lit a mit Abs 4:** Genügt die Angabe des Betrags? Je Titel: `ja`; kein Betrag: `nein`. Ein Gesamtbetrag: bei einem Titel `ja`; bei mehreren Titeln einer Unterhaltsforderung oder wiederkehrender Leistungen aus demselben Rechtsgrund ‚genügt es, die hereinzubringende Forderung mit dem Gesamtbetrag anzuführen‘ (`ja`); bei mehreren Titeln sonst sagt der Text nicht, ob er genügt (`offen`, kein Umkehrschluss aus Abs 4). Kein Titel: `none`.
    * @key p54/abs2/z2/lita
    * @key p54/abs4 -/
def betragGenuegt54 (g : Geld54) : Option Wertung :=
  if g.titel = 0 then none
  else match g.betrag with
    | .jeTitel => some .ja
    | .keiner => some .nein
    | .gesamtbetrag => if g.titel = 1 || g.wiederkehrendDerselbeGrund then some .ja else some .offen

/-- **§ 54 Abs 2 Z 2 Satz 2 lit a bis d:** Enthält der Antrag die Angaben zur Geldforderung? lit a über `betragGenuegt54`; lit b die beanspruchten Nebengebühren (nur wenn welche beansprucht werden); lit c bei variablen Zinsen (`variabel54`) ein prozentmäßiger Zinssatz, ‚soweit er feststeht‘ (steht er nicht fest, ist nichts anzugeben); lit d der Anspruch aus einer Wertsicherungsklausel (nur wenn der Titel eine enthält). Kleene-‚und‘; kein Titel: `none`.
    * @key p54/abs2/z2/satz2
    * @key p54/abs2/z2/lita
    * @key p54/abs2/z2/litb
    * @key p54/abs2/z2/litc
    * @key p54/abs2/z2/litd -/
def geld54 (g : Geld54) : Option Wertung :=
  (betragGenuegt54 g).map fun a =>
    let b : Wertung := Wertung.ofBool (!g.nebengebuehrenBeansprucht || g.nebengebuehrenAngegeben)
    let c : Wertung := match g.zinsen with
      | some z => if variabel54 z && !g.zinssatzAngegeben then Wertung.nicht g.zinssatzFeststeht else .ja
      | none => .ja
    let d : Wertung := Wertung.ofBool (!g.wertsicherungsklausel || g.wertsicherungAngegeben)
    Wertung.und a (Wertung.und b (Wertung.und c d))

/-- Worauf die Exekution geführt werden soll (§ 54 Abs 2 Z 3 Satz 2). -/
inductive Vermoegensart54 where
  /-- Auf die beweglichen Sachen. -/
  | beweglicheSachen
  /-- Auf die Forderungen. -/
  | forderungen
  /-- Auf die Vermögensrechte. -/
  | vermoegensrechte
  deriving DecidableEq, Repr

/-- **§ 54 Abs 2 Z 3 Satz 2 (Hilfe):** Auf welche der drei Arten des Satzes 2 geht das Exekutionsmittel (`Exekutionspaket19.Exekutionsart19`)? Fahrnis auf die beweglichen Sachen; die wiederkehrenden Bezüge auf Forderungen; ein ‚anderes Recht des beweglichen Vermögens‘ (`Exekutionsart19.anderesBeweglich`) auf eine Forderung oder ein Vermögensrecht (`recht`, Tatsache). Vermögensverzeichnis und unbewegliches Vermögen nennt Satz 2 nicht (`none`).
    * @key p54/abs2/z3/satz2 -/
def vermoegensart54 (recht : Bool) : Exekutionsart19 → Option Vermoegensart54
  | .fahrnis => some .beweglicheSachen
  | .bezugGenannt | .bezugErmittelt | .bezugSonst => some .forderungen
  | .anderesBeweglich => some (if recht then .vermoegensrechte else .forderungen)
  | .vermoegensverzeichnis | .unbeweglich => none

/-- Worauf sich ‚für deren Durchführung ein Verwalter zu bestellen ist‘ in Z 3 Satz 2 bezieht (Lesart, keine Voreinstellung). -/
inductive LesartZ3_54 where
  /-- Nur auf die Vermögensrechte (das letzte Glied der Aufzählung). -/
  | nurVermoegensrechte
  /-- Auf die Exekution auf alle drei Arten. -/
  | alleDreiArten
  deriving DecidableEq, Repr

/-- **§ 54 Abs 2 Z 3 Satz 2 (eine Lesart, je Mittel):** Ist das Exekutionsmittel von den Angaben der Z 3 Satz 1 befreit? Nach `LesartZ3_54.nurVermoegensrechte` braucht nur die Exekution auf Vermögensrechte den Verwalter, nach `LesartZ3_54.alleDreiArten` alle drei; ob für die Durchführung ein Verwalter zu bestellen ist, ist Tatsache (`mitVerwalter`: die Mittel, für die das zutrifft). Mittel außerhalb der drei Arten: nicht befreit.
    * @key p54/abs2/z3/satz2 -/
def befreit54 (l : LesartZ3_54) (mitVerwalter : List Exekutionsart19) (recht : Bool) (m : Exekutionsart19) : Bool :=
  match vermoegensart54 recht m, l with
  | none, _ => false
  | some .beweglicheSachen, .nurVermoegensrechte => true
  | some .forderungen, .nurVermoegensrechte => true
  | some _, _ => mitVerwalter.contains m

/-- **§ 54 Abs 2 Z 3 (eine Lesart):** Bedarf der Antrag der Angaben der Z 3 Satz 1 (Exekutionsmittel, Vermögensteile, Ort, weitere wichtige Angaben)? ‚Dieser Angaben bedarf es nicht‘ (`ausgeschlossen`), wenn zur Hereinbringung einer Geldforderung (`geldforderung`) Exekution auf die beweglichen Sachen, die Forderungen oder die Vermögensrechte, ‚für deren Durchführung ein Verwalter zu bestellen ist‘ (`befreit54`, für alle genannten Mittel), oder die Durchführung eines Exekutionspakets beantragt wird. Der Antrag ist derselbe wie in § 19 (`Exekutionspaket19.Antrag19`): Paket und erweitertes Paket (§ 20) befreien; beantragt der Gläubiger daneben anderes (die Merkmale zu nichts anderem: falsch), sagt der Antragstyp nicht, was, und es bleibt `offen` (wie `Bewilligungsverfahren54b.z1_54b`). Sonst ‚muss‘ der Antrag sie enthalten (`besteht`); ohne Geldforderung liest die Definition den Antragstyp nicht. Ein Antrag mit leerer Liste der Mittel ist unmöglich (`none`).
    * @key p54/abs2/z3/satz1
    * @key p54/abs2/z3/satz2 -/
def angabenZ3Nach54 (l : LesartZ3_54) (geldforderung : Bool) (a : Antrag19) (mitVerwalter : List Exekutionsart19) (recht : Bool) :
    Option Ausgang :=
  if !geldforderung then some .besteht
  else match a with
    | .mittel [] => none
    | .mittel ms => some (if ms.all (befreit54 l mitVerwalter recht) then .ausgeschlossen else .besteht)
    | .ohneMittel nichtsAnderes | .erweitert nichtsAnderes => some (if nichtsAnderes then .ausgeschlossen else .offen)

/-- **§ 54 Abs 2 Z 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`. `none` wie `angabenZ3Nach54`.
    * @key p54/abs2/z3 -/
def angabenZ3_54 (geldforderung : Bool) (a : Antrag19) (mitVerwalter : List Exekutionsart19) (recht : Bool) : Option Ausgang :=
  match angabenZ3Nach54 .nurVermoegensrechte geldforderung a mitVerwalter recht,
      angabenZ3Nach54 .alleDreiArten geldforderung a mitVerwalter recht with
  | some x, some y => some (beide5b x y)
  | _, _ => none

/-- Der Antrag auf Exekutionsbewilligung, soweit § 54 Abs 2 seinen Inhalt regelt. -/
structure Antrag54 where
  /-- Der Antrag als Schriftsatz nach § 75 ZPO (`ZPO.SchriftsatzInhalt.Schriftsatz`); Z 1 liest die Bezeichnung der Parteien. -/
  schriftsatz : ZPO.SchriftsatzInhalt.Schriftsatz
  /-- Alle für die Ermittlung des Exekutionsgerichts wesentlichen Umstände sind angegeben (Z 1, Wertung). -/
  umstaendeExekutionsgericht : Wertung
  /-- Der Anspruch ist bestimmt angegeben (Z 2 Satz 1, Wertung). -/
  anspruchBestimmt : Wertung
  /-- Der Exekutionstitel ist angegeben (Z 2 Satz 1). -/
  titelAngegeben : Bool
  /-- Die Angaben zur Geldforderung; keine Geldforderung: `none` (Z 2 Satz 2). -/
  geld : Option Geld54
  /-- Die beantragten Exekutionsmittel oder das Exekutionspaket, derselbe Antragstyp wie in § 19 (Z 3 Satz 2). -/
  antrag : Antrag19
  /-- Die Mittel, für deren Durchführung ein Verwalter zu bestellen ist (Z 3 Satz 2, Tatsache). -/
  mitVerwalter : List Exekutionsart19
  /-- Ein ‚anderes Recht des beweglichen Vermögens‘ ist ein Vermögensrecht, keine Forderung (Z 3 Satz 2, Tatsache). -/
  anderesIstRecht : Bool
  /-- Die Angaben der Z 3 Satz 1 sind enthalten (Wertung: ‚alle jene Angaben, welche nach Beschaffenheit des Falles … von Wichtigkeit sind‘). -/
  angabenZ3 : Wertung

/-- **§ 54 Abs 2 Z 1:** Enthält der Antrag die genaue Bezeichnung des Antragstellers und des Verpflichteten ‚nach § 75 ZPO‘ (`ZPO.SchriftsatzInhalt.Schriftsatz.parteienBezeichnet`) und die für die Ermittlung des Exekutionsgerichts wesentlichen Umstände?
    * @key p54/abs2/z1 -/
def z1_54 (a : Antrag54) : Wertung :=
  Wertung.und (Wertung.ofBool a.schriftsatz.parteienBezeichnet) a.umstaendeExekutionsgericht

/-- **§ 54 Abs 2 Z 2:** Bestimmte Angabe des Anspruchs und des Exekutionstitels (Satz 1), bei Geldforderungen die Angaben nach `geld54` (Satz 2). Kein Titel bei einer Geldforderung: `none`.
    * @key p54/abs2/z2/satz1
    * @key p54/abs2/z2/satz2 -/
def z2_54 (a : Antrag54) : Option Wertung :=
  let satz1 := Wertung.und a.anspruchBestimmt (Wertung.ofBool a.titelAngegeben)
  match a.geld with
  | none => some satz1
  | some g => (geld54 g).map (Wertung.und satz1)

/-- **§ 54 Abs 2 Z 3:** Sind die Angaben der Z 3 vorhanden, soweit es ihrer bedarf? Bedarf es ihrer (`angabenZ3_54`: `besteht`), zählt die Wertung des Antrags; bedarf es ihrer nicht (`ausgeschlossen`), `ja`; ist es offen, ist es `ja`, wenn sie enthalten sind, sonst `offen`. `none` wie `angabenZ3_54`.
    * @key p54/abs2/z3 -/
def z3_54 (a : Antrag54) : Option Wertung :=
  (angabenZ3_54 a.geld.isSome a.antrag a.mitVerwalter a.anderesIstRecht).map fun
    | .besteht => a.angabenZ3
    | .offen => if a.angabenZ3 = .ja then .ja else .offen
    | _ => .ja

/-- **§ 54 Abs 2 Satz 1:** Enthält der Antrag die Angaben, die er ‚muss‘ (Z 1 bis 3, Kleene-‚und‘)? Die ‚sonst vorgeschriebenen besonderen Angaben und Belege‘ stehen bei den einzelnen Exekutionsarten und sind hier nicht gerechnet. Kein Titel bei einer Geldforderung oder leere Liste der Mittel: `none`.
    * @key p54/abs2/satz1 -/
def angaben54 (a : Antrag54) : Option Wertung :=
  match z2_54 a, z3_54 a with
  | some z2, some z3 => some (Wertung.und (z1_54 a) (Wertung.und z2 z3))
  | _, _ => none

/-! ## Urkunden (§ 54 Abs 3) -/

/-- Der Exekutionstitel, soweit § 54 Abs 3 ihn unterscheidet. -/
inductive Titel54 where
  /-- Ein Akt nach § 1 (`Exekutionstitel1.Akt1`). -/
  | akt (a : Akt1)
  /-- Ein Beschluss, mit dem die Exekutionskosten bestimmt werden. -/
  | kostenbeschluss
  deriving DecidableEq, Repr

/-- **§ 54 Abs 3 Satz 2 (Hilfe):** Ist der Titel ein Beschluss über Exekutionskosten, ein Vergleich (vor Gericht, vor einem Organ, vor einem Schiedsgericht) oder ein vollstreckbarer Notariatsakt (§ 1 Z 5, 15, 16, 17 in `Exekutionstitel1.Akt1`)?
    * @key p54/abs3/satz2 -/
def ohneBestaetigung54 : Titel54 → Bool
  | .kostenbeschluss => true
  | .akt (.vergleichVorGericht _ _) => true
  | .akt (.vergleichVorOrgan _) => true
  | .akt .schiedsvergleich => true
  | .akt (.notariatsakt _) => true
  | .akt _ => false

/-- Eine Urkunde, die dem Antrag anzuschließen sein könnte (§ 54 Abs 3 Satz 1). -/
inductive Urkunde54 where
  /-- Eine Ausfertigung des Exekutionstitels. -/
  | ausfertigung
  /-- Die Bestätigung der Vollstreckbarkeit. -/
  | bestaetigungVollstreckbarkeit
  /-- Die Vollstreckbarerklärung eines ausländischen Titels. -/
  | vollstreckbarerklaerung
  /-- Die Bestätigung der Rechtskraft der Vollstreckbarerklärung. -/
  | rechtskraftbestaetigung
  deriving DecidableEq, Repr

/-- **§ 54 Abs 3 Satz 1 mit § 2 (Hilfe):** Ist der Titel ein ‚ausländischer Exekutionstitel‘, der für vollstreckbar erklärt sein muss? Ein inländischer nicht; ein im Ausland errichteter nicht, wenn § 2 ihn einem inländischen gleichstellt (`Exekutionstitel1.gleichstellung2`: `besteht`; Abs 1 Akte einer dem Inland unterstellten Stelle zu den genannten Ziffern, Abs 2 Akte ohne gesonderte Vollstreckbarerklärung); sonst ja, auch der Akt einer dem Inland unterstellten Stelle zu einer von § 2 Abs 1 nicht genannten Ziffer. Einen Kostenbeschluss nennt `Exekutionstitel1.Akt1` nicht; für ihn zählt nur der Ort (sonst im Ausland: ja). Dieselbe Einteilung nimmt § 54b Abs 1 Z 4 (`Bewilligungsverfahren54b.z4_54b`).
    * @key p54/abs3/satz1 -/
def auslaendisch54 (o : Ort2) : Titel54 → Bool
  | .akt a => o != .inland && Exekutionstitel1.gleichstellung2 o a != .besteht
  | .kostenbeschluss => o == .auslandSonst

/-- **§ 54 Abs 3:** Ist die Urkunde dem Antrag anzuschließen? Satz 1: Ausfertigung und Bestätigung der Vollstreckbarkeit `besteht`; bei einem ausländischen, für vollstreckbar erklärten Titel (`auslaendisch54`) ‚auch‘ Vollstreckbarerklärung und Rechtskraftbestätigung, sonst nennt Satz 1 diese nicht. Satz 2: Die Bestätigung der Vollstreckbarkeit ist bei Kostenbeschlüssen, Vergleichen und vollstreckbaren Notariatsakten ‚nicht erforderlich‘ (`ausgeschlossen`, `ohneBestaetigung54`). Satz 3: Hat der Gläubiger den Titel selbst ausgestellt und dessen Inhalt in den Antrag aufgenommen, ‚genügt es‘: Ausfertigung und Bestätigung `ausgeschlossen`.
    * @key p54/abs3/satz1
    * @key p54/abs3/satz2
    * @key p54/abs3/satz3 -/
def urkunde54 (o : Ort2) (t : Titel54) (selbstAusgestellt inhaltAufgenommen : Bool) (u : Urkunde54) : Ausgang :=
  match u with
  | .ausfertigung => if selbstAusgestellt && inhaltAufgenommen then .ausgeschlossen else .besteht
  | .bestaetigungVollstreckbarkeit =>
    if (selbstAusgestellt && inhaltAufgenommen) || ohneBestaetigung54 t then .ausgeschlossen else .besteht
  | _ => if auslaendisch54 o t then .besteht else .nichtGeregelt

/-- **§ 54 Abs 3:** Die Urkunden, die anzuschließen sind (`urkunde54`: `besteht`), aber nicht vorgelegt wurden (`vorgelegt`).
    * @key p54/abs3/satz1 -/
def fehlendeUrkunden54 (o : Ort2) (t : Titel54) (selbstAusgestellt inhaltAufgenommen : Bool) (vorgelegt : List Urkunde54) :
    List Urkunde54 :=
  [Urkunde54.ausfertigung, .bestaetigungVollstreckbarkeit, .vollstreckbarerklaerung, .rechtskraftbestaetigung].filter
    fun u => urkunde54 o t selbstAusgestellt inhaltAufgenommen u = .besteht && !vorgelegt.contains u

/-! ## Verbesserung (§ 54a) -/

/-- **§ 54a Abs 1:** Ist der Schriftsatz zur Verbesserung zurückzustellen? ‚Fehlt im Exekutionsantrag das gesetzlich vorgeschriebene Vorbringen‘ (`angaben`: `ja` heißt vollständig, etwa `angaben54`) ‚oder sind ihm nicht alle vorgeschriebenen Urkunden angeschlossen‘ (`urkundenFehlen`, etwa `fehlendeUrkunden54` nicht leer): `besteht`; sonst ‚nicht geregelt‘. OGH RS0122491 (zur früheren Gliederung ‚§ 54 Abs 3 EO beziehungsweise § 54a Abs 3 Z 3 EO‘) schließt die Verbesserung eines Antrags nach § 350 (`p350`) bei Gefahr einer unzulässigen Rangverschiebung aus; ob der Rechtssatz zur geltenden Fassung fortgilt, ist nicht belegt. Er ist darum keine gleichrangige Sicht: Wo er greifen könnte (Antrag nach § 350, Gefahr `ja` oder `offen`, Verbesserung nach dem Wortlaut nicht ‚nicht geregelt‘), ist das Ergebnis `offen`; sonst der Wortlaut.
    * @key p54a/abs1 -/
def verbesserung54a (angaben : Wertung) (urkundenFehlen p350 : Bool) (rangverschiebung : Wertung) : Ausgang :=
  let w := folgeWenn (Wertung.oder (Wertung.nicht angaben) (Wertung.ofBool urkundenFehlen))
  if p350 && rangverschiebung != .nein && w != .nichtGeregelt then .offen else w

/-- **§ 54a Abs 2:** Ist dem Verbesserungsauftrag das Formblatt anzuschließen? Wenn er ergeht, ‚weil sich der Antragsteller nicht des hiefür eingeführten Formblatts bedient hat‘: `besteht`; ein Auftrag aus anderem Grund oder kein Auftrag: ‚nicht geregelt‘.
    * @key p54a/abs2 -/
def formblatt54a (auftrag wegenFormblatt : Bool) : Ausgang :=
  if auftrag && wegenFormblatt then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 50:** Im Exekutionsverfahren ist der Laienrichter trotz einer Bestimmung über seine Beiziehung ausgeschlossen; im Prozess nach §§ 35 bis 37 (OGH RS0001878) und ohne eine solche Bestimmung sagt § 50 nichts. -/
theorem laienrichter50_beispiele :
    laienrichter50 .exekutionsverfahren true = .ausgeschlossen ∧ laienrichter50 .prozess true = .nichtGeregelt ∧
    laienrichter50 .exekutionsverfahren false = .nichtGeregelt := by decide

/-- **§ 51 Satz 1 mit `Zustaendigkeit5b`:** Exekution nach § 353, Gericht nach § 4 ist das Bezirksgericht 7; die EO ordnet für den Fall einen Gerichtsstand an. Bei Gericht 7 `besteht` (`Zustaendigkeit5b.antragBeide5`), bei Gericht 8 sagt § 5c nichts, § 51 schließt es aus. Seine Bewilligung ist nach der Rechtsprechung nichtig (`nichtig51`), nach dem Wortlaut sagt § 51 dazu nichts (zusammen `offen`). Ordnet die EO für den Fall keinen Gerichtsstand an, sagt § 51 nichts; im Prozess gilt § 51 nicht. -/
theorem ausschliesslich51_mit_5b :
    ausschliesslich51 .exekutionsverfahren true (Zustaendigkeit5b.antragBeide5 7 [] (.orte []) .p353 7) = .besteht ∧
    Zustaendigkeit5b.antragBeide5 7 [] (.orte []) .p353 8 = .nichtGeregelt ∧
    ausschliesslich51 .exekutionsverfahren true (Zustaendigkeit5b.antragBeide5 7 [] (.orte []) .p353 8) = .ausgeschlossen ∧
    nichtig51 .rechtsprechung .exekutionsverfahren
      (ausschliesslich51 .exekutionsverfahren true (Zustaendigkeit5b.antragBeide5 7 [] (.orte []) .p353 8)) = .besteht ∧
    nichtig51 .wortlaut .exekutionsverfahren .ausgeschlossen = .nichtGeregelt ∧
    nichtigBeide51 .exekutionsverfahren .ausgeschlossen = .offen ∧
    ausschliesslich51 .exekutionsverfahren true .offen = .offen ∧ ausschliesslich51 .exekutionsverfahren true .ausgeschlossen = .ausgeschlossen ∧
    ausschliesslich51 .exekutionsverfahren false .nichtGeregelt = .nichtGeregelt ∧
    ausschliesslich51 .prozess true .ausgeschlossen = .nichtGeregelt ∧
    nichtigBeide51 .exekutionsverfahren .besteht = .nichtGeregelt ∧ nichtig51 .rechtsprechung .exekutionsverfahren .offen = .offen ∧
    nichtig51 .rechtsprechung .prozess .ausgeschlossen = .nichtGeregelt := by decide

/-- **Abweichung von § 104 JN (§ 51 Satz 2, für alle Lagen):** Ist eine Gerichtsstandsvereinbarung nach `JN.Zustaendigkeit.prorogationWirksam` wirksam, so ist sie im Exekutionsverfahren wirkungslos, im Prozess nach der EO wirksam (OGH RS0001485). -/
theorem vereinbarung51_gegen_104JN (l : Gerichtsstandslage) (g s : Gerichtsart) (a : Bool)
    (h : JN.Zustaendigkeit.prorogationWirksam l g s a = true) :
    vereinbarung51 .exekutionsverfahren l g s a = .ausgeschlossen ∧ vereinbarung51 .prozess l g s a = .besteht := by
  have hv : l.vereinbart.isSome = true := by
    unfold JN.Zustaendigkeit.prorogationWirksam at h
    simp only [Bool.and_eq_true] at h
    exact h.1.1.1.1
  have hn : l.vereinbart.isNone = false := by
    cases hl : l.vereinbart <;> simp_all
  simp [vereinbarung51, hn, h]

/-- Eine Lage mit urkundlich nachgewiesener, bestimmter Vereinbarung des Bezirksgerichts 9. -/
def musterLage51 : Gerichtsstandslage :=
  { wohnsitze := [7], vereinbart := some 9, vereinbartUrkundlich := true, vereinbartBestimmt := true }

/-- **§ 51 Satz 2:** Mit Vereinbarung: im Exekutionsverfahren wirkungslos, im Prozess wirksam; ohne urkundlichen Nachweis auch im Prozess ohne Wirkung (§ 104 Abs 1 JN); ohne Vereinbarung sagt § 51 nichts. -/
theorem vereinbarung51_beispiele :
    vereinbarung51 .exekutionsverfahren musterLage51 .bezirksgericht .bezirksgericht false = .ausgeschlossen ∧
    vereinbarung51 .prozess musterLage51 .bezirksgericht .bezirksgericht false = .besteht ∧
    vereinbarung51 .prozess { musterLage51 with vereinbartUrkundlich := false } .bezirksgericht .bezirksgericht false = .ausgeschlossen ∧
    vereinbarung51 .exekutionsverfahren { musterLage51 with vereinbart := none } .bezirksgericht .bezirksgericht false = .nichtGeregelt := by
  decide

/-- **Abweichung von § 104 Abs 3 JN (§ 51 Satz 1, für alle Umstände):** Heilt die Einlassung nach `JN.Zustaendigkeit.einlassungHeilt`, so im Prozess (`besteht`), im Exekutionsverfahren nicht (`ausgeschlossen`). Ohne Heilung nach JN (Einrede erhoben) sagt der Satz nichts. -/
theorem einlassung51_gegen_104JN (e r a b : Bool) (h : JN.Zustaendigkeit.einlassungHeilt e r a b = true) :
    einlassung51 .exekutionsverfahren e r a b = .ausgeschlossen ∧ einlassung51 .prozess e r a b = .besteht := by
  simp [einlassung51, h]

/-- **§ 51 Satz 1:** Einlassung mit Anwalt heilt im Prozess, nicht im Exekutionsverfahren; mit erhobener Einrede sagt § 104 Abs 3 JN nichts. -/
theorem einlassung51_beispiele :
    einlassung51 .exekutionsverfahren true false true false = .ausgeschlossen ∧ einlassung51 .prozess true false true false = .besteht ∧
    einlassung51 .exekutionsverfahren true true true false = .nichtGeregelt := by decide

/-- **Abgleich mit § 26 ZPO (§ 52 Satz 1, für beide Weisen):** Ohne Anwaltspflicht rechnet `ZPO.Prozessvertretung.prozesshandlungMoeglich` wie § 52 Satz 1 für eine Partei; mit Anwaltspflicht regelt § 26 ZPO das Handeln in Person nicht, § 52 Satz 1 lässt es zu. Unbeteiligte nennt § 52 nicht. -/
theorem handeln52_wie_26ZPO (w : ZPO.Prozessvertretung.Weise) :
    ZPO.Prozessvertretung.prozesshandlungMoeglich false w = handeln52 .partei ∧
    ZPO.Prozessvertretung.prozesshandlungMoeglich true .inPerson ≠ handeln52 .partei ∧
    handeln52 .sonstigerBeteiligter = .besteht ∧ handeln52 .unbeteiligt = .nichtGeregelt := by
  cases w <;> decide

/-- Eine Handlung über 6 000 Euro außerhalb der Gerichtskanzlei ohne Ausnahme des § 27 ZPO. -/
def musterHandlung52 : ZPO.Verfahrensgang.Handlung :=
  { streitwert := 600000, wertunabhaengigBezirksgericht := false, verbandsklage := false, inGerichtskanzlei := false,
    erweiterungOderVergleich := false }

/-- **Abweichung von § 27 ZPO (§ 52 Satz 2, für alle Handlungen außerhalb der Gerichtskanzlei):** Vor dem Gerichtshof erster Instanz verlangt `ZPO.Verfahrensgang.absoluteAnwaltspflicht` den Anwalt, § 52 Satz 2 schließt die Pflicht aus (nach beiden Sichten, wenn kein Rechtsmittel). -/
theorem anwaltspflicht52_gegen_27ZPO (h : ZPO.Verfahrensgang.Handlung) (hk : h.inGerichtskanzlei = false) :
    ZPO.Verfahrensgang.absoluteAnwaltspflicht (ebene52 .gerichtshofErsterInstanz) h = true ∧
    anwaltspflichtBeide52 .gerichtshofErsterInstanz false h = .ausgeschlossen := by
  simp [ZPO.Verfahrensgang.absoluteAnwaltspflicht, ebene52, hk, anwaltspflichtBeide52, anwaltspflicht52, beide5b]

/-- **§ 52 Satz 2 und die Wertgrenze des § 27 ZPO:** Eine Handlung über 1 000 Euro: nach `ZPO.Verfahrensgang.absoluteAnwaltspflicht` vor dem Bezirksgericht ohne, vor dem Gerichtshof erster Instanz mit Anwaltspflicht; § 52 Satz 2 schließt sie vor beiden aus. -/
theorem anwaltspflicht52_wertgrenze :
    ZPO.Verfahrensgang.absoluteAnwaltspflicht (ebene52 .bezirksgericht) { musterHandlung52 with streitwert := 100000 } ≠
      ZPO.Verfahrensgang.absoluteAnwaltspflicht (ebene52 .gerichtshofErsterInstanz) { musterHandlung52 with streitwert := 100000 } ∧
    anwaltspflichtBeide52 .bezirksgericht false { musterHandlung52 with streitwert := 100000 } = .ausgeschlossen ∧
    anwaltspflichtBeide52 .gerichtshofErsterInstanz false { musterHandlung52 with streitwert := 100000 } = .ausgeschlossen := by decide

/-- **§ 52 Satz 2 (Sichten):** Ein Rechtsmittel beim Bezirksgericht: nach dem Wortlaut keine Anwaltspflicht, nach OGH RS0119921 (Analogie) Anwaltspflicht, zusammen `offen`; ohne Rechtsmittel beide ausgeschlossen. Vor dem Rechtsmittelgericht gilt § 27 ZPO: `besteht`, in der Gerichtskanzlei ‚nicht geregelt‘. -/
theorem anwaltspflicht52_sichten :
    anwaltspflicht52 .wortlaut .bezirksgericht true musterHandlung52 = .ausgeschlossen ∧
    anwaltspflicht52 .rechtsprechung .bezirksgericht true musterHandlung52 = .besteht ∧
    anwaltspflichtBeide52 .bezirksgericht true musterHandlung52 = .offen ∧
    anwaltspflichtBeide52 .bezirksgericht false musterHandlung52 = .ausgeschlossen ∧
    anwaltspflichtBeide52 .rechtsmittelgericht false musterHandlung52 = .besteht ∧
    anwaltspflichtBeide52 .rechtsmittelgericht true { musterHandlung52 with inGerichtskanzlei := true } = .nichtGeregelt := by decide

/-- **Abgleich mit § 74 ZPO (§ 53 Abs 1 Satz 1, für alle Lagen):** Weil § 53 das Anbringen zu Protokoll gestattet, verlangt `ZPO.SchriftsatzInhalt.schriftsatzErforderlich` keinen Schriftsatz; ohne diese Gestattung wäre einer erforderlich. -/
theorem form53_mit_74ZPO (b a : Bool) :
    ZPO.SchriftsatzInhalt.schriftsatzErforderlich b a (form53 .protokoll false == .besteht) = .nichtGeregelt ∧
    ZPO.SchriftsatzInhalt.schriftsatzErforderlich true true false = .besteht := by
  cases b <;> cases a <;> decide

/-- **§ 53 Abs 1:** Schriftsatz und Protokoll zulässig, andere Formen nicht geregelt, eine andere Bestimmung geht vor; Anleitung nur beim mündlichen Antrag. -/
theorem form53_beispiele :
    form53 .schriftsatz false = .besteht ∧ form53 .protokoll false = .besteht ∧ form53 .andere false = .nichtGeregelt ∧
    form53 .protokoll true = .nichtGeregelt ∧ anleitung53 .protokoll = .besteht ∧ anleitung53 .schriftsatz = .nichtGeregelt := by decide

/-- **Abweichung von § 81 Abs 1 ZPO (§ 53 Abs 2):** Nach `ZPO.SchriftsatzVerbesserung.abschriftenAnzuschliessen` sind dem Gegner Abschriften der Beilagen anzuschließen, nach § 53 Abs 2 Satz 3 nicht zuzustellen. Eine Ausfertigung genügt, Halbschriften nicht nötig; die Zustellung des Schriftsatzes kann bei vollständiger Wiedergabe entfallen. -/
theorem beilagen53_gegen_81ZPO :
    ZPO.SchriftsatzVerbesserung.abschriftenAnzuschliessen true false = .besteht ∧ beilagen53 true = .ausgeschlossen ∧
    beilagen53 false = .nichtGeregelt ∧ beibringung53 .ausfertigung = .besteht ∧ beibringung53 .weitereAusfertigung = .ausgeschlossen ∧
    beibringung53 .halbschrift = .ausgeschlossen ∧ entfall53 .ja = .besteht ∧ entfall53 .nein = .nichtGeregelt ∧
    entfall53 .offen = .offen := by decide

/-- **§ 53 Abs 3:** Ohne wesentliche Angaben keine Zustellung (`ausgeschlossen`); mit ihnen sagt ‚nur dann‘ nichts Weiteres (‚nicht geregelt‘, keine Pflicht); offen `offen`; beim schriftlichen Antrag nicht geregelt. -/
theorem protokollabschrift53_beispiele :
    protokollabschrift53 true .ja = .nichtGeregelt ∧ protokollabschrift53 true .nein = .ausgeschlossen ∧
    protokollabschrift53 true .offen = .offen ∧ protokollabschrift53 false .nein = .nichtGeregelt := by decide

/-- **§ 54 Abs 1 Satz 1 (Lesarten):** Auf Antrag des Gläubigers erfolgt die Bewilligung; von Amts wegen wörtlich nicht geregelt, nach dem Antragsgrundsatz ausgeschlossen, zusammen `offen`. -/
theorem bewilligungAuf54_lesarten :
    bewilligungAuf54 .antragDesGlaeubigers = .besteht ∧ bewilligungAufNach54 .woertlich .vonAmtsWegen = .nichtGeregelt ∧
    bewilligungAufNach54 .antragsgrundsatz .vonAmtsWegen = .ausgeschlossen ∧ bewilligungAuf54 .vonAmtsWegen = .offen ∧
    bewilligungAuf54 .antragEinesAnderen = .offen := by decide

/-- **§ 54 Abs 1 Satz 2:** Beschluss ohne Verhandlung und ohne Einvernehmung des Gegners; eine andere Anordnung geht vor. -/
theorem vorgang54_beispiele :
    vorgang54 .beschluss false = .besteht ∧ vorgang54 .muendlicheVerhandlung false = .ausgeschlossen ∧
    vorgang54 .einvernehmungDesGegners false = .ausgeschlossen ∧ vorgang54 .einvernehmungDesGegners true = .nichtGeregelt := by decide

/-- Eine Geldforderung aus einem Titel, Betrag je Titel, ohne Nebengebühren, Zinsen und Wertsicherung. -/
def musterGeld54 : Geld54 :=
  { betrag := .jeTitel, titel := 1, wiederkehrendDerselbeGrund := false, nebengebuehrenBeansprucht := false,
    nebengebuehrenAngegeben := false, zinsen := none, zinssatzFeststeht := .offen, zinssatzAngegeben := false,
    wertsicherungsklausel := false, wertsicherungAngegeben := false }

/-- **Grenze (§ 54 Abs 4):** Gesamtbetrag bei einem Titel genügt; bei zwei Titeln einer Unterhaltsforderung genügt er, bei zwei Titeln sonst sagt der Text nichts (`offen`); kein Betrag genügt nie; kein Titel `none`. -/
theorem betragGenuegt54_grenze :
    betragGenuegt54 { musterGeld54 with betrag := .gesamtbetrag } = some .ja ∧
    betragGenuegt54 { musterGeld54 with betrag := .gesamtbetrag, titel := 2, wiederkehrendDerselbeGrund := true } = some .ja ∧
    betragGenuegt54 { musterGeld54 with betrag := .gesamtbetrag, titel := 2 } = some .offen ∧
    betragGenuegt54 { musterGeld54 with betrag := .keiner, titel := 2, wiederkehrendDerselbeGrund := true } = some .nein ∧
    betragGenuegt54 { musterGeld54 with titel := 0 } = none := by decide

/-- **§ 54 Abs 2 Z 2 lit c mit § 8a (`Bewilligung7`):** Zinsen von 4 Prozentpunkten über dem Basiszinssatz sind bewilligungsfähig (`Bewilligung7.zinsen8a`) und variabel; steht der Zinssatz fest, fehlt ohne Angabe lit c (`nein`), steht er nicht fest, ist nichts anzugeben; feste Zinsen verlangen keine Angabe. Nebengebühren und Wertsicherung nur, wenn beansprucht bzw. vereinbart. -/
theorem geld54_mit_8a :
    Bewilligung7.zinsen8a (.prozentpunkteUeberBasis 400) = .besteht ∧
    geld54 { musterGeld54 with zinsen := some (.prozentpunkteUeberBasis 400), zinssatzFeststeht := .ja } = some .nein ∧
    geld54 { musterGeld54 with zinsen := some (.prozentpunkteUeberBasis 400), zinssatzFeststeht := .nein } = some .ja ∧
    geld54 { musterGeld54 with zinsen := some (.prozentpunkteUeberBasis 400), zinssatzFeststeht := .offen } = some .offen ∧
    geld54 { musterGeld54 with zinsen := some (.prozentpunkteUeberBasis 400), zinssatzFeststeht := .ja, zinssatzAngegeben := true } = some .ja ∧
    geld54 { musterGeld54 with zinsen := some (.fest 400), zinssatzFeststeht := .ja } = some .ja ∧
    geld54 { musterGeld54 with nebengebuehrenBeansprucht := true } = some .nein ∧
    geld54 { musterGeld54 with wertsicherungsklausel := true } = some .nein ∧
    geld54 { musterGeld54 with wertsicherungsklausel := true, wertsicherungAngegeben := true } = some .ja ∧
    geld54 { musterGeld54 with titel := 0 } = none := by decide

/-- **§ 54 Abs 2 Z 3 (Lesarten):** Fahrnis ohne Verwalter: nach der einen Lesart keine Angaben nötig, nach der anderen schon (`offen`); ebenso ein Bezug; ein anderes Recht als Vermögensrecht ohne Verwalter nach beiden nötig, als Forderung `offen`; ein Vermögensrecht mit Verwalter nach beiden nicht; gemischt mit unbeweglichem Vermögen oder dem Vermögensverzeichnis nötig. Exekutionspaket und erweitertes Paket nie, mit anderem daneben `offen`; ohne Geldforderung immer; leere Liste `none`. -/
theorem angabenZ3_54_lesarten :
    angabenZ3Nach54 .nurVermoegensrechte true (.mittel [.fahrnis]) [] false = some .ausgeschlossen ∧
    angabenZ3Nach54 .alleDreiArten true (.mittel [.fahrnis]) [] false = some .besteht ∧
    angabenZ3_54 true (.mittel [.fahrnis]) [] false = some .offen ∧
    angabenZ3_54 true (.mittel [.bezugGenannt]) [] false = some .offen ∧
    angabenZ3_54 true (.mittel [.anderesBeweglich]) [] true = some .besteht ∧
    angabenZ3_54 true (.mittel [.anderesBeweglich]) [] false = some .offen ∧
    angabenZ3_54 true (.mittel [.anderesBeweglich]) [.anderesBeweglich] true = some .ausgeschlossen ∧
    angabenZ3_54 true (.mittel [.anderesBeweglich, .unbeweglich]) [.anderesBeweglich] true = some .besteht ∧
    angabenZ3_54 true (.mittel [.vermoegensverzeichnis]) [.vermoegensverzeichnis] true = some .besteht ∧
    angabenZ3_54 true (.ohneMittel true) [] false = some .ausgeschlossen ∧ angabenZ3_54 true (.erweitert true) [] false = some .ausgeschlossen ∧
    angabenZ3_54 true (.ohneMittel false) [] false = some .offen ∧ angabenZ3_54 false (.ohneMittel true) [] false = some .besteht ∧
    angabenZ3_54 true (.mittel []) [] false = none := by decide

/-- **Abgleich mit § 75 ZPO (§ 54 Abs 2 Z 1, für alle Anträge):** Fehlt die Bezeichnung der Parteien, ist Z 1 nicht erfüllt, und `ZPO.SchriftsatzInhalt.mangel` meldet denselben Schriftsatz als mangelhaft (`bezeichnungFehlt`). -/
theorem z1_54_wie_75ZPO (a : Antrag54) (h : a.schriftsatz.parteienBezeichnet = false) :
    z1_54 a = .nein ∧ (ZPO.SchriftsatzInhalt.mangel a.schriftsatz).contains .bezeichnungFehlt = true := by
  constructor
  · simp [z1_54, h, Wertung.ofBool, Wertung.und]
  · simp [ZPO.SchriftsatzInhalt.mangel, h]

/-- Ein vollständiger Antrag: Geldforderung, Fahrnisexekution mit Verwalter, alle Angaben außer denen der Z 3. -/
def musterAntrag54 : Antrag54 :=
  { schriftsatz := ZPO.SchriftsatzInhalt.musterSchriftsatz, umstaendeExekutionsgericht := .ja, anspruchBestimmt := .ja,
    titelAngegeben := true, geld := some musterGeld54, antrag := .mittel [.fahrnis], mitVerwalter := [.fahrnis], anderesIstRecht := false,
    angabenZ3 := .nein }

/-- **§ 54 Abs 2:** Der Musterantrag ist vollständig (die Angaben der Z 3 entfallen); ohne Titelangabe oder ohne Parteienbezeichnung nicht; bei Exekution auf unbewegliches Vermögen fehlen die Angaben der Z 3; bei Fahrnis ohne Verwalter hängt es an der Lesart; ohne Geldforderung bedarf es ihrer immer; beanspruchte, aber nicht angegebene Nebengebühren machen ihn unvollständig; ohne Titelzahl oder mit leerer Liste der Mittel `none`. -/
theorem angaben54_beispiele :
    angaben54 musterAntrag54 = some .ja ∧ angaben54 { musterAntrag54 with titelAngegeben := false } = some .nein ∧
    angaben54 { musterAntrag54 with schriftsatz := { ZPO.SchriftsatzInhalt.musterSchriftsatz with parteienBezeichnet := false } } = some .nein ∧
    angaben54 { musterAntrag54 with antrag := .mittel [.unbeweglich] } = some .nein ∧
    angaben54 { musterAntrag54 with mitVerwalter := [] } = some .offen ∧
    angaben54 { musterAntrag54 with mitVerwalter := [], angabenZ3 := .ja } = some .ja ∧
    angaben54 { musterAntrag54 with geld := none } = some .nein ∧
    angaben54 { musterAntrag54 with geld := none, angabenZ3 := .ja } = some .ja ∧
    angaben54 { musterAntrag54 with geld := some { musterGeld54 with nebengebuehrenBeansprucht := true } } = some .nein ∧
    angaben54 { musterAntrag54 with geld := some { musterGeld54 with titel := 0 } } = none ∧
    angaben54 { musterAntrag54 with antrag := .mittel [] } = none := by decide

/-- **§ 54 Abs 3 Satz 2 (für alle Vergleiche und Notariatsakte):** Die Bestätigung der Vollstreckbarkeit ist nicht erforderlich. -/
theorem bestaetigung54_vergleich (o : Ort2) (p : Wertung) (n : Bool) :
    urkunde54 o (.akt (.vergleichVorGericht p n)) false false .bestaetigungVollstreckbarkeit = .ausgeschlossen ∧
    urkunde54 o (.akt (.vergleichVorOrgan p)) false false .bestaetigungVollstreckbarkeit = .ausgeschlossen ∧
    urkunde54 o (.akt (.notariatsakt p)) false false .bestaetigungVollstreckbarkeit = .ausgeschlossen ∧
    urkunde54 o .kostenbeschluss false false .bestaetigungVollstreckbarkeit = .ausgeschlossen := by
  simp [urkunde54, ohneBestaetigung54]

/-- **§ 54 Abs 3:** Urteil im Inland: Ausfertigung und Bestätigung anzuschließen, keine Vollstreckbarerklärung; im Ausland für vollstreckbar erklärt: auch Vollstreckbarerklärung und Rechtskraftbestätigung; Urteil einer dem Inland unterstellten Stelle im Ausland (§ 2 Abs 1) und Titel nach § 2 Abs 2 ohne, Schiedsspruch dort (von § 2 Abs 1 nicht erfasst) mit Vollstreckbarerklärung; Kostenbeschluss nur nach dem Ort; Schiedsvergleich ohne Bestätigung; selbst ausgestellt und Inhalt aufgenommen: keine Ausfertigung und keine Bestätigung; nur eines von beiden: doch. Fehlende Urkunden je Fall. -/
theorem urkunde54_beispiele :
    urkunde54 .inland (.akt (.urteil .ja .nein)) false false .ausfertigung = .besteht ∧
    urkunde54 .inland (.akt (.urteil .ja .nein)) false false .bestaetigungVollstreckbarkeit = .besteht ∧
    urkunde54 .inland (.akt (.urteil .ja .nein)) false false .vollstreckbarerklaerung = .nichtGeregelt ∧
    urkunde54 .auslandSonst (.akt (.urteil .ja .nein)) false false .rechtskraftbestaetigung = .besteht ∧
    urkunde54 .auslandUnterInlaendischerBehoerde (.akt (.urteil .ja .nein)) false false .vollstreckbarerklaerung = .nichtGeregelt ∧
    urkunde54 .auslandUnterInlaendischerBehoerde (.akt (.schiedsspruch .ja)) false false .vollstreckbarerklaerung = .besteht ∧
    urkunde54 .auslandOhneVollstreckbarerklaerung (.akt (.urteil .ja .nein)) false false .vollstreckbarerklaerung = .nichtGeregelt ∧
    urkunde54 .auslandSonst .kostenbeschluss false false .vollstreckbarerklaerung = .besteht ∧
    urkunde54 .auslandUnterInlaendischerBehoerde .kostenbeschluss false false .vollstreckbarerklaerung = .nichtGeregelt ∧
    urkunde54 .inland (.akt .schiedsvergleich) false false .bestaetigungVollstreckbarkeit = .ausgeschlossen ∧
    urkunde54 .inland (.akt (.rueckstandsausweis .ja .ja)) true true .ausfertigung = .ausgeschlossen ∧
    urkunde54 .inland (.akt (.rueckstandsausweis .ja .ja)) true true .bestaetigungVollstreckbarkeit = .ausgeschlossen ∧
    urkunde54 .inland (.akt (.rueckstandsausweis .ja .ja)) true false .ausfertigung = .besteht ∧
    urkunde54 .inland (.akt (.rueckstandsausweis .ja .ja)) false true .ausfertigung = .besteht ∧
    urkunde54 .inland (.akt (.urteil .ja .nein)) true false .bestaetigungVollstreckbarkeit = .besteht ∧
    fehlendeUrkunden54 .inland (.akt (.urteil .ja .nein)) false false [] = [.ausfertigung, .bestaetigungVollstreckbarkeit] ∧
    fehlendeUrkunden54 .inland (.akt (.urteil .ja .nein)) true true [] = [] ∧
    fehlendeUrkunden54 .inland (.akt (.urteil .ja .nein)) false false [.ausfertigung] = [.bestaetigungVollstreckbarkeit] ∧
    fehlendeUrkunden54 .auslandSonst (.akt (.urteil .ja .nein)) false false [.ausfertigung, .bestaetigungVollstreckbarkeit] =
      [.vollstreckbarerklaerung, .rechtskraftbestaetigung] ∧
    fehlendeUrkunden54 .inland (.akt .schiedsvergleich) false false [.ausfertigung] = [] := by decide

/-- **Abweichung von § 84 Abs 3 ZPO (§ 54a Abs 1):** Fehlt vorgeschriebenes Vorbringen, verlangt § 54a die Verbesserung wie `ZPO.SchriftsatzVerbesserung.verbesserungBeiFehlendemVorbringen` bei einzuhaltender Frist; ohne einzuhaltende Frist verlangt § 84 Abs 3 ZPO sie nicht, § 54a doch. -/
theorem verbesserung54a_gegen_84ZPO :
    verbesserung54a .nein false false .nein = ZPO.SchriftsatzVerbesserung.verbesserungBeiFehlendemVorbringen true true ∧
    verbesserung54a .nein false false .nein ≠ ZPO.SchriftsatzVerbesserung.verbesserungBeiFehlendemVorbringen false true := by
  decide

/-- **§ 54a Abs 1 und OGH RS0122491 (frühere Fassung):** Fehlende Angaben oder Urkunden: zurückzustellen; vollständig: nicht geregelt; offene Angaben `offen`. Ein Antrag nach § 350 mit Gefahr der Rangverschiebung (sicher oder offen) und fehlender Angabe: `offen`, weil der Rechtssatz zu einer früheren Fassung ergangen ist; ohne Gefahr oder vollständig wie der Wortlaut. -/
theorem verbesserung54a_rangverschiebung :
    verbesserung54a .nein false false .nein = .besteht ∧ verbesserung54a .ja true false .nein = .besteht ∧
    verbesserung54a .ja false false .nein = .nichtGeregelt ∧ verbesserung54a .offen false false .nein = .offen ∧
    verbesserung54a .nein false true .ja = .offen ∧ verbesserung54a .nein false true .offen = .offen ∧
    verbesserung54a .nein false true .nein = .besteht ∧ verbesserung54a .nein false false .ja = .besteht ∧
    verbesserung54a .ja false true .ja = .nichtGeregelt := by decide

/-- **§ 54a mit § 54 (Brücke):** Der Musterantrag ohne Titelangabe und mit fehlender Bestätigung ist zur Verbesserung zurückzustellen; der vollständige mit allen Urkunden nicht. Mit Formblatt-Auftrag ist das Formblatt anzuschließen. -/
theorem verbesserung54a_mit_54 :
    ((angaben54 { musterAntrag54 with titelAngegeben := false }).map fun w =>
      verbesserung54a w (!(fehlendeUrkunden54 .inland (.akt (.urteil .ja .nein)) false false [.ausfertigung]).isEmpty) false .nein) =
      some .besteht ∧
    ((angaben54 musterAntrag54).map fun w =>
      verbesserung54a w (!(fehlendeUrkunden54 .inland (.akt (.urteil .ja .nein)) false false
        [.ausfertigung, .bestaetigungVollstreckbarkeit]).isEmpty) false .nein) = some .nichtGeregelt ∧
    formblatt54a true true = .besteht ∧ formblatt54a true false = .nichtGeregelt ∧ formblatt54a false true = .nichtGeregelt := by decide

end AustrianLawLean.EO.Antraege50
