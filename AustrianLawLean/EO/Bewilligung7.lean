import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Urteilsinhalt404
import AustrianLawLean.ZPO.Raeumungsfrist573
import AustrianLawLean.ZPO.Rekursverfahren521
import AustrianLawLean.ZPO.Revisionserhebung505
import AustrianLawLean.ZPO.Berufung461
import AustrianLawLean.UGB.Zahlungsverzug
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Exekutionstitel1

/-!
# Bewilligung der Exekution: Bestimmtheit, Fälligkeit, Zug um Zug, Wertsicherung, Zinsen, Rechtsnachfolge, Wahlschulden, Teilvollstreckbarkeit, mehrere Exekutionsmittel und Gemeinden (§§ 7, 8, 8a, 9, 10, 12, 13, 14, 15 EO)

Wann die Exekution nach dem Titel bewilligt werden kann: Bestimmtheit des Titels (§ 7 Abs 1), Fälligkeit, Leistungsfrist und Urkundenbeweis (§ 7 Abs 2), Aufhebung der Bestätigung der Vollstreckbarkeit (§ 7 Abs 3 bis 5), Zug-um-Zug-Leistung und Wertsicherung (§ 8), variable Zinsen (§ 8a), Rechtsnachfolge (§ 9), das Urteil nach § 10, Wahlschulden (§ 12), Teilvollstreckbarkeit (§ 13), mehrere Exekutionsmittel (§ 14) und Exekution gegen Gemeinden (§ 15). Fristen rechnen mit `Grundlagen.Fristende`, die Leistungsfrist des Urteils mit `ZPO.Urteilsinhalt404`, die hemmenden Rechtsmittel mit `ZPO.Berufung461`, `ZPO.Revisionserhebung505` und `ZPO.Rekursverfahren521`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 7 (`NOR40233494`), § 8 (`NOR40233495`), § 8a (`NOR40041548`), § 9 (`NOR40233496`), § 10 (`NOR40233497`), § 12 (`NOR40233526`), § 13 (`NOR40233527`), § 14 (`NOR40233528`), § 15 (`NOR40233529`).

Zitate:
* **§ 7 EO:**
  * § 7 Abs 1: „Die Exekution darf nur bewilligt werden, wenn aus dem Exekutionstitel – im Fall des § 308a Abs. 5 im Zusammenhalt mit einer Entscheidung nach § 292g – nebst der Person des Berechtigten und Verpflichteten auch Gegenstand, Art, Umfang und Zeit der geschuldeten Leistung oder Unterlassung zu entnehmen sind.“
  * § 7 Abs 2 Satz 1: „Vor Eintritt der Fälligkeit einer Forderung und vor Ablauf der in einem Urteil oder in einem anderen Exekutionstitel für die Leistung bestimmten Frist kann die Exekution nicht bewilligt werden.“
  * § 7 Abs 2 Satz 2: „Ist der Fälligkeitstag oder das Ende der Leistungsfrist im Exekutionstitel weder durch Angabe eines Kalendertages, noch durch Angabe eines kalendermäßig feststehenden Anfangspunktes der Frist bestimmt, oder ist im Exekutionstitel die Vollstreckbarkeit des Anspruches von dem seitens des Berechtigten zu beweisenden Eintritte einer Tatsache, namentlich von einer vorangegangenen Leistung des Berechtigten abhängig gemacht, so muss der Eintritt der hienach für die Fälligkeit oder Vollstreckbarkeit maßgebenden Tatsachen mittels öffentlicher oder öffentlich beglaubigter Urkunden bewiesen werden.“
  * § 7 Abs 3 Satz 1: „Die gesetzwidrig oder irrtümlich erteilte Bestätigung der Vollstreckbarkeit ist von dem Gericht, das sie erteilt hat, von Amts wegen oder auf Antrag eines Beteiligten durch Beschluss aufzuheben.“
  * § 7 Abs 3 Satz 2: „Der Beschluss ist allen Beteiligten zuzustellen.“
  * § 7 Abs 4: „Ist die Bestätigung der Vollstreckbarkeit für einen der in § 1 Z 13 oder in § 3 Abs. 2 VVG angeführten Exekutionstitel gesetzwidrig oder irrtümlich erteilt worden, so sind Anträge auf Aufhebung der Bestätigung bei jener Stelle anzubringen, von der der Exekutionstitel ausgegangen ist.“
  * § 7 Abs 5 Satz 1: „Mit dem Antrag auf Aufhebung der Bestätigung kann der Antrag auf Einstellung (§ 39 Z 9) oder auf Aufschiebung (§ 42 Abs. 2) verbunden werden; diese Anträge sind, wenn sie nicht beim Exekutionsgericht gestellt werden, an dieses zur Erledigung zu leiten.“
* **§ 8 EO:**
  * § 8 Abs 1 Satz 1: „Die Bewilligung der Exekution wegen eines Anspruches, den der Verpflichtete nur gegen eine ihm Zug um Zug zu gewährende Gegenleistung zu erfüllen hat, ist von dem Nachweis, dass die Gegenleistung bereits bewirkt oder doch ihre Erfüllung sichergestellt sei, nicht abhängig.“
  * § 8 Abs 1 Satz 2: „Die Gegenleistung kann beim Exekutionsgericht erlegt werden, soweit es sich um zum gerichtlichen Erlag geeignete Gegenstände handelt.“
  * § 8 Abs 2 Satz 1: „Die Exekution ist auch hinsichtlich des Anspruchs zu bewilligen, der sich auf Grund einer Wertsicherungsklausel ergibt, wenn“
  * § 8 Abs 2 Z 1: „die Wertsicherungsklausel an nicht mehr als eine veränderliche Größe anknüpft und“
  * § 8 Abs 2 Z 2 Satz 1: „der Aufwertungsschlüssel durch eine unbedenkliche Urkunde bewiesen wird.“
  * § 8 Abs 2 Z 2 Satz 2: „Der Beweis entfällt, wenn Aufwertungsschlüssel ein von der Bundesanstalt … Statistik Österreich … verlautbarter Verbraucherpreisindex oder die Höhe des Aufwertungsschlüssels gesetzlich bestimmt ist.“
  * § 8 Abs 3 Satz 1: „Ist nach einem Exekutionstitel ein Anspruch wertgesichert zu zahlen, ohne dass hiezu Näheres bestimmt ist, so gilt als Aufwertungsschlüssel der von der Bundesanstalt … Statistik Österreich … verlautbarte, für den Monat der Schaffung des Exekutionstitels gültige Verbraucherpreisindex.“
  * § 8 Abs 3 Satz 2: „Der Anspruch vermindert oder erhöht sich in dem Maß, als sich der Verbraucherpreisindex gegenüber dem Zeitpunkt der Schaffung des Exekutionstitels ändert.“
  * § 8 Abs 3 Satz 3: „Änderungen sind so lange nicht zu berücksichtigen, als sie 10% der bisher maßgebenden Indexzahl nicht übersteigen.“
* **§ 8a EO:**
  * § 8a Satz 1: „Die Exekution ist bezüglich der Zinsen auch dann zu bewilligen, wenn der Zinssatz in einer bestimmten Zahl von Prozentpunkten über dem Basiszinssatz ausgedrückt wird.“
  * § 8a Satz 2: „Eines Nachweises des Basiszinssatzes bedarf es nicht.“
* **§ 9 EO:**
  * § 9: „Zu Gunsten einer anderen als der im Exekutionstitel als berechtigt bezeichneten Person oder wider einen anderen als den im Exekutionstitel benannten Verpflichteten kann die Exekution nur soweit stattfinden, als durch öffentliche oder öffentlich beglaubigte Urkunden bewiesen wird, dass der im Exekutionstitel anerkannte Anspruch oder die darin festgestellte Verpflichtung von den daselbst benannten Personen auf diejenigen Personen übergegangen ist, von welchen oder wider welche die Exekution beantragt wird.“
* **§ 10 EO:**
  * § 10: „Wenn die in § 7 Abs. 1 und 2, § 8 Abs. 2 und § 9 geforderten urkundlichen Beweise nicht erbracht werden können, muss der Bewilligung der Exekution oder ihrer Fortführung die Erwirkung eines gerichtlichen Urteils vorausgehen.“
* **§ 12 EO:**
  * § 12 Abs 1 Satz 1: „Wenn dem Verpflichteten die Wahl zwischen mehreren Leistungen zusteht, kann der Gläubiger nach fruchtlosem Ablauf der für die Leistung bestimmten Frist die Exekution zur Bewirkung einer dieser Leistungen beantragen.“
  * § 12 Abs 1 Satz 2: „Die von dem Gläubiger gewünschte Leistung ist im Exekutionsantrag anzugeben.“
  * § 12 Abs 2: „Der Verpflichtete kann dessen ungeachtet sein Wahlrecht solange ausüben, als der Gläubiger die seinerseits gewählte Leistung weder ganz noch zum Teil empfangen hat.“
* **§ 13 EO:**
  * § 13: „Auf Grund einer Entscheidung, in der mehrere voneinander unabhängige Ansprüche zuerkannt wurden, kann, wenn nur hinsichtlich einzelner dieser Ansprüche ein die Exekution hemmendes Rechtsmittel erhoben wurde, zu Gunsten der übrigen nicht angefochtenen Ansprüche die Exekution bewilligt werden, sobald die Entscheidung über diese Ansprüche in Rechtskraft erwachsen ist.“
* **§ 14 EO:**
  * § 14: „Die gleichzeitige Anwendung mehrerer Exekutionsmittel ist gestattet; die Bewilligung kann jedoch auf einzelne Exekutionsmittel beschränkt werden, wenn aus dem Exekutionsantrag offenbar erhellt, dass bereits eines oder mehrere der beantragten Exekutionsmittel zur Befriedigung des betreibenden Gläubigers hinreichen.“
* **§ 15 EO:**
  * § 15 Satz 1: „Gegen eine Gemeinde oder gegen eine durch Ausspruch einer Verwaltungsbehörde als öffentlich und gemeinnützig erklärte Anstalt kann die Exekution zum Zwecke der Hereinbringung von Geldforderungen, falls es sich nicht um die Verwirklichung eines vertragsmäßigen Pfandrechtes handelt, nur in Ansehung solcher Vermögensbestandteile bewilligt werden, welche ohne Beeinträchtigung der durch die Gemeinde oder jene Anstalt zu wahrenden öffentlichen Interessen zur Befriedigung des Gläubigers verwendet werden können.“
  * § 15 Satz 2: „Zur Abgabe der Erklärung, inwieweit letzteres hinsichtlich bestimmter Vermögensbestandteile zutrifft, sind die staatlichen Verwaltungsbehörden berufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 7 (514 Treffer), § 8 (42 Treffer), § 8a (1 Treffer, gelesen), § 9 (109 Treffer), § 10 (47 Treffer), § 12 (7 Treffer, alle gelesen), § 13 (2 Treffer, beide gelesen), § 14 (28 Treffer), § 15 (10 Treffer, alle gelesen). Zu §§ 7, 8, 9, 10 und 14 sind nur die ersten zehn Treffer gelesen, die übrigen nicht (zu § 7 also 504 nicht). VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 7, OGH **RS0002023** (`ECLI:AT:OGH0002:1973:RS0002023`, 1Ob199/73; 8Ob651/87; 1Ob27/91; 8Ob635/92; 3Ob507/93; 1Ob520/94; 1Ob594/94; 4Ob551/95; 6Ob109/98t; 5Ob228/98k; 2Ob55/99y; 3Ob246/01z; 3Ob153/03a; 3Ob36/04x; 3Ob95/26f; 5Ob50/26b; 2026-10-01): »Bei Unterlassungsklagen ist bestimmt anzugeben, welche Handlungen der Beklagte, allenfalls auch wann und wo, zu unterlassen hat.« Einordnung: Bestimmtheit eines Unterlassungstitels; im Modell ist die Bestimmtheit Eingabe (`bestimmt7`).
* § 7, OGH **RS0119807** (`ECLI:AT:OGH0002:2005:RS0119807`, 4Ob258/04a; 4Ob177/05s; 4Ob140/06a; 4Ob29/07d; 4Ob95/09p; 4Ob29/10h; 4Ob47/10f; 17Ob1/10m; 4Ob93/10w; 4Ob153/13y; 4Ob206/18z; 6Ob149/19h; 4Ob206/19a; 4Ob178/19h; 4Ob25/20k; 4Ob138/20b; 4Ob108/21t; 4Ob190/21a; 4Ob185/21s; 4Ob20/22b; 2Ob11/23s; 1Ob100/24y; 9ObA70/25x; 6Ob189/24y; 4Ob168/25x; 6Ob147/25y; 3Ob95/26f; 5Ob50/26b; 2026-10-01): »Ein Unterlassungsgebot muss das verbotene Verhalten so deutlich umschreiben, dass es dem Beklagten als Richtschnur für sein künftiges Verhalten dienen kann. … sondern es muss in einer für das Gericht und die Parteien unverwechselbaren Weise feststehen, was geschuldet wird.« Einordnung: Wie RS0002023; Eingabe von `bestimmt7`.
* § 7, OGH **RS0000878** (`ECLI:AT:OGH0002:1971:RS0000878`, 6Ob159/71; 4Ob323/72; 1Ob199/73; 4Ob580/74; 4Ob336/74; 4Ob519/78; 4Ob381/79; 3Ob596/79; 5Ob693/80; 4Ob505/81; 4Ob421/81; 7Ob609/85; 4Ob147/89; 6Ob530/90 (6Ob531/90); 4Ob17/91; 1Ob27/91; 4Ob108/92; 3Ob507/93; 4Ob159/93; 1Ob520/94; 1Ob594/94; 1Ob36/95; 4Ob1011/96; 6Ob40/97v; 7Ob327/98h; 4Ob337/99h; 1Ob162/00f; 6Ob260/01f; 4Ob131/02x; 1Ob96/03d; 16Ok11/04; 6Ob246/04a; 3Ob119/05d; 4Ob49/06v; 4Ob242/06a; 3Ob136/07g (3Ob148/07x); 9ObA104/07w; 8Ob89/08h; 16Ok13/08; 3Ob194/09i; 3Ob227/09t; 7Ob54/11h; 1Ob47/15s; 7Ob26/16y; 1Ob68/16f; 3Ob223/16i; 3Ob118/17z; 3Ob119/17x; 3Ob117/17b; 4Ob234/17s; 6Ob149/19h; 16Ok4/20d; 6Ob211/21d; 4Ob185/21s; 8Ob137/21m; 5Ob181/22m; 5Ob66/23a; 1Ob100/24y; 9ObA70/25x; 6Ob189/24y; 5Ob50/26b; 4Ob41/26x; 2026-10-01): »Bei einer Unterlassungsklage muss die Unterlassungspflicht so deutlich gekennzeichnet sein, dass ihre Verletzung gemäß § 355 EO exekutiv getroffen werden kann. Eine Anführung aller Möglichkeiten des Zuwiderhandelns ist aber nicht nur unmöglich, sondern auch überflüssig, weil es allenfalls dem Exekutionsbewilligungsrichter obliegen wird, zu beurteilen, ob bei einer Exekutionsführung die von der betreibenden Partei behauptete Zuwiderhandlung als Verstoß gegen den Exekutionstitel gewertet werden kann (SZ 33/46).« Einordnung: Wie RS0002023; ob eine Zuwiderhandlung vom Titel erfasst ist, beurteilt das Bewilligungsgericht (nicht modelliert).
* § 7, OGH **RS0000845** (`ECLI:AT:OGH0002:1970:RS0000845`, 6Ob208/70; 5Ob203/71; 1Ob199/73; 3Ob180/74; 7Ob562/77; 3Ob118/77; 4Ob320/79; 4Ob406/78; 4Ob358/79; 3Ob88/79; 4Ob405/79; 3Ob596/79; 5Ob693/80; 4Ob505/81; 4Ob421/81; 3Ob148/81; 4Ob303/82; 4Ob338/82; 4Ob374/82; 4Ob367/82; 4Ob394/85; 3Ob41/86; 3Ob59/86; 4Ob389/86; 8Ob651/87; 6Ob572/87; 4Ob4/89; 4Ob94/89; 4Ob147/89; 3Ob125/89; 4Ob75/90; 6Ob530/90 (6Ob531/90); 4Ob89/90; 4Ob17/91; 1Ob27/91; 4Ob1002/93; 4Ob47/94; 4Ob1017/95; 4Ob551/95; 1Ob36/95; 4Ob2077/96m; 4Ob379/97g; 4Ob364/97a; 10Ob63/01i; 3Ob246/01z; 4Ob131/02x; 3Ob36/04x; 9ObA104/07w; 16Ok2/09 (16Ok3/09); 3Ob54/11d; 4Ob7/11z; 3Ob88/13g; 4Ob13/15p; 6Ob200/14a; 2Ob166/14x; 3Ob223/16i; 1Ob100/17p; 3Ob118/17z; 3Ob119/17x; 3Ob117/17b; 4Ob190/17w; 6Ob149/19h; 4Ob178/19h; 6Ob211/21d; 5Ob134/22z; 5Ob66/23a; 3Ob95/26f; 5Ob50/26b; 2026-10-01): »Der Begriff der Bestimmtheit eines Unterlassungsbegehrens darf nicht allzu eng ausgelegt werden, da es praktisch unmöglich ist, alle nur denkbaren Eingriffshandlungen zu beschreiben. Das erlassene Eingriffsverbot umfasst alle gleichen oder ähnlichen Handlungsweisen.« Einordnung: Maßstab der Bestimmtheit; Eingabe von `bestimmt7`.
* § 7, OGH **RS0016629** (`ECLI:AT:OGH0002:1994:RS0016629`, 1Ob610/93; 2Ob565/95; 2Ob232/08v; 6Ob128/26f; 2026-09-29): »Wird beim Titelgericht ein Antrag auf Aufhebung der Bestätigung der Vollstreckbarkeit gemäß § 7 EO gestellt, so liegt diesbezüglich ein Zwischenstreit vor.« Einordnung: Verfahrensnatur der Aufhebung (Zwischenstreit); nicht modelliert.
* § 7, OGH **RS0126302** (`ECLI:AT:OGH0002:2010:RS0126302`, 2Ob170/10d; 1Ob108/18s; 10Ob25/19b; 7Ob59/19f; 3Ob185/20g; 7Ob30/24y; 2Ob216/25s; 3Ob136/26k; 2026-09-29): »Im Verfahren über einen Wiedereinsetzungsantrag bedarf es keiner selbständigen Bewertung des Streitgegenstands durch das Rechtsmittelgericht, weil der Entscheidungsgegenstand im Verfahren über den materiellen Anspruch und im Wiedereinsetzungsverfahren zwingend identisch ist und daher auch die Anfechtbarkeit in beiden Verfahren nach den gleichen Grundsätzen beurteilt werden muss. Dasselbe gilt für das Verfahren über die Aufhebung der Vollstreckbarkeitsbestätigung.« Einordnung: Bewertung im Rechtsmittelverfahren über die Aufhebung; nicht modelliert.
* § 7, OGH **RS0001596** (`ECLI:AT:OGH0002:1935:RS0001596`, 3Ob70/35; 1Ob858/54 (1Ob859/54); 7Ob194/63; 7Ob83/72; 6Ob93/73; 9ObA175/87; 1Ob607/88; 9ObA164/92; 9Ob191/98y; 4Ob241/99s; 9ObA88/00g; 3Ob188/00v; 5Ob302/00y; 3Ob204/00x; 8Ob61/03h; 8Ob90/04z; 6Ob99/07p; 9Ob51/07a; 3Ob168/07p; 3Ob257/07a; 10Ob107/07v; 8Ob26/09w; 2Ob232/08v; 4Ob90/11f; 1Ob146/13x; 1Ob209/13m; 1Ob22/14p; 9ObA151/15v; 17Ob12/19t; 3Ob185/20g; 5Ob48/24f; 1Ob15/24y; 6Ob128/26f; 2026-09-29): »Das Verfahren über die Beschwerde nach § 7 Abs 3 EO ist ein selbständiges, nur dem Titelgerichte zustehendes Verfahren, wofür die Grundsätze des Verfahrens gelten, in dem der betreffende Exekutionstitel entstanden ist; die Entscheidung betrifft die Wirksamkeit des Titels.« Einordnung: Engt die Zuständigkeit für die Aufhebung auf das Titelgericht ein (siehe Spannungen, `stelle7`, `stelle7_sichten`).
* § 7, OGH **RS0001384** (`ECLI:AT:OGH0002:1977:RS0001384`, 3Ob13/77; 3Ob116/77; 3Ob87/79; 3Ob147/83; 1Ob19/88; 3Ob19/96; 3Ob163/98m; 3Ob143/98w; 3Ob143/97v; 3Ob207/01i; 3Ob188/02x; 10Ob33/07m; 5Ob41/09d; 3Ob162/13i; 3Ob20/14h; 3Ob38/15g; 3Ob229/18z; 3Ob1/20y; 6Ob132/20k; 3Ob119/25h; 3Ob193/25s; 5Ob10/25v; 2026-07-30): »Der Zweck der Klage nach § 10 EO ist der Nachweis bestimmter Vollstreckbarkeitsvoraussetzungen für einen bereits vorhandenen Exekutionstitel, aber nicht die Schaffung eines neuen Titels. Es kommen nur die in § 7 Abs 2 und § 9 EO vorgesehenen Fälle in Betracht, wenn der erforderliche urkundliche Nachweis auf die dort vorgesehene Art nicht erbracht werden kann.« Einordnung: Betrifft § 10 (siehe Spannungen, `erfasst10`).
* § 7, OGH **RS0000653** (`ECLI:AT:OGH0002:1990:RS0000653`, 2Ob155/89; 2Ob79/97z; 2Ob27/16h; 2Ob142/16w; 9Ob59/20x; 2Ob48/26m; 2026-07-28): »Rentenansprüche unterliegen wie sonstige Unterhaltsansprüche der clausula rebus sic stantibus (SZ 36/132 ua). Künftige Veränderungen, die sich zB aus einem höheren Rentenanspruch des Klägers wegen Vermehrung seiner Bedürfnisse oder infolge inflationärer Entwicklung ergeben können, rechtfertigen eine Rentenanpassung, müssen aber gesondert eingeklagt werden. Sollte einer Herabsetzung der geschuldeten Rente berechtigt sein, müssten dies die Beklagten mit Oppositionsklage geltend machen (hier: Veränderungen im Bereich des Hilflosenzuschusses). Eine Berücksichtigung derartiger Änderungen bereits im Titel ist mangels Bestimmtheit (§ 7 Abs 1 EO) nicht möglich.« Einordnung: Künftige Veränderungen im Titel sind nicht bestimmt: im Modell eine Angabe mit `nein` in `bestimmt7`.
* § 7, OGH **RS0013464** (`ECLI:AT:OGH0002:1993:RS0013464`, 3Ob160/93; 3Ob102/06f; 3Ob169/07k; 3Ob17/09k; 3Ob210/10v; 3Ob13/17h; 3Ob215/16p; 3Ob33/16y; 3Ob173/18i; 3Ob193/18f; 3Ob51/19z (3Ob52/19x; 3Ob53/19v; 3Ob54/19s; 3Ob55/19p; 3Ob56/19k); 3Ob44/26f; 2026-04-29): »Die materielle Berechtigung des betriebenen Anspruchs ist, soweit davon nicht die Bestimmung des § 7 Abs 1 (eingeschränkt durch § 10a EO) und Abs 2 EO betroffen sind, vor der Exekutionsbewilligung nicht zu prüfen (hier: Verjährung des betriebenen Unterhaltsrückstandes).« Einordnung: Das Modell prüft vor der Bewilligung nur § 7 Abs 1 und 2 (`bewilligung7`); die materielle Berechtigung ist keine Eingabe.
* § 8, OGH **RS0000267** (`ECLI:AT:OGH0002:1979:RS0000267`, 3Ob5/79; 1Ob20/85; 3Ob2102/96f; 3Ob307/05a; 3Ob127/17y; 3Ob152/18a; 4Ob214/18a; 3Ob101/25m; 3Ob117/25i; 3Ob209/25v; 2026-01-27): »Die Bewilligung einer Exekution nach § 350 EO auf Grund eines Zug-um-Zug-Titels ist vor Erbringung der Gegenleistung ausgeschlossen; diese muß nicht bloß behauptet, sondern durch eine dem § 7 Abs 2 EO entsprechende Urkunde nachgewiesen werden.« Einordnung: Schränkt § 8 Abs 1 für § 350 ein (siehe Spannungen, `zugUmZug8`).
* § 8, OGH **RS0000269** (`ECLI:AT:OGH0002:1983:RS0000269`, 1Ob708/83; 3Ob2102/96f; 3Ob117/25i; 2025-09-24): »§ 367 Abs 2 EO setzt für seinen Bereich, abweichend von § 8 EO, die Zug-um-Zug-Leistung der Vorleistung gleich.« Einordnung: § 367 Abs 2 als Sondernorm; in beiden Sichten von `zugUmZug8` (Nachweis notwendig).
* § 8, OGH **RS0000264** (`ECLI:AT:OGH0002:1981:RS0000264`, 1Ob630/81; 5Ob240/15b; 5Ob139/17b; 5Ob124/25h; 2025-09-23): »Die (vertragliche) Verpflichtung zur Erbringung der Gegenleistung Zug um Zug bei Veräußerung einer Liegenschaft bedeutet, dass mit dem Grundbuchsgesuch auf Einverleibung des Eigentumsrechts die Bezahlung des Kaufpreises nachzuweisen ist.« Einordnung: Grundbuchsrecht; nicht modelliert.
* § 8, OGH **RS0106938** (`ECLI:AT:OGH0002:1996:RS0106938`, 3Ob98/95; 3Ob2231/96a; 3Ob100/99y; 3Ob41/02d; 3Ob172/07a; 3Ob95/23a; 3Ob223/23z; 2024-04-03): »Das Vollstreckungsinteresse des betreibenden Gläubigers ist Exekutionsvoraussetzung. Es fehlt nicht schon dann, wenn der Drittschuldner im Ausland wohnhaft ist oder dort seinen Sitz hat.« Einordnung: Vollstreckungsinteresse als allgemeine Voraussetzung; nicht modelliert.
* § 8, OGH **RS0002042** (`ECLI:AT:OGH0002:1978:RS0002042`, 3Ob78/78; 8Ob514/80; 1Ob708/83; 2Ob695/86 (2Ob696/86); 3Ob99/92; 3Ob9/00w; 3Ob220/07k; 7Ob77/10i; 1Ob103/15a; 9Ob20/16f; 8Ob47/20z; 2020-08-25): »Wie bei Unbestimmtheit einer Leistung steht auch die Unbestimmtheit einer Zug um Zug zu erbringenden Gegenleistung der exekutiven Durchsetzung der - an sich bestimmten - Leistung entgegen.« Einordnung: Bestimmtheit der Gegenleistung (siehe Spannungen, `zugUmZug8`).
* § 8, OGH **RS0000048** (`ECLI:AT:OGH0002:1950:RS0000048`, 1Ob331/50; 8Ob213/69; 3Ob15/77; 1Ob519/83; 3Ob136/93 (3Ob1135/93); 3Ob18/02x; 5Ob178/07y; 1Ob208/11m; 6Ob132/16d; 2016-08-30): »Auf Grund eines Exekutionstitels, in dem die Verbindlichkeit zu einer Leistung an den Kläger (Antragsteller) Zug um Zug gegen eine an den Beklagten (Antragsgegner) zu erbringende Gegenleistung ausgesprochen wurde, kann dieser zur Hereinbringung der Gegenleistung nicht Exekution führen.« Einordnung: `exekutionWegenGegenleistung8` (`ausgeschlossen`).
* § 8, OGH **RS0002046** (`ECLI:AT:OGH0002:1953:RS0002046`, 1Ob569/53; 5Ob248/71; 3Ob78/78; 8Ob514/80; 3Ob99/92; 3Ob9/00w; 7Ob77/10i; 1Ob103/15a; 9Ob20/16f; 2016-06-24): »Es muss bei der Exekution nach § 8 EO auch die von der betreibenden Partei zu erbringende Gegenleistung im Exekutionstitel im Sinne des § 7 Abs 1 EO genau bezeichnet sein.« Einordnung: Bestimmtheit der Gegenleistung (siehe Spannungen, `zugUmZug8`).
* § 8, OGH **RS0001518** (`ECLI:AT:OGH0002:1971:RS0001518`, 1Ob42/71; 8Ob514/80; 1Ob706/88; 3Ob311/04p (3Ob312/04k); 7Ob77/10i; 1Ob103/15a; 2015-07-08): »Ein Leistungsbegehren ist auch dann nicht bestimmt, wenn nur die vom obsiegenden Teil zu erbringende Gegenleistung unbestimmt ist. Eine Verurteilung zur Räumung einer Liegenschaft oder eines Liegenschaftsteiles Zug um Zug gegen Bezahlung eines bestimmbaren wertgesicherten Geldbetrages ist jedoch zulässig. Die Räumungsexekution kann vollzogen werden, sobald der im Titel als Zug-um-Zug-Leistung angeführte nicht aufgewertete Geldbetrag bezahlt ist; dass ein Mehranspruch besteht, kann der Verpflichtete nur im Klagewege geltend machen.« Einordnung: Bestimmbarer wertgesicherter Betrag als Gegenleistung und Vollzug nach Zahlung des nicht aufgewerteten Betrags; nicht modelliert (die Bestimmtheit ist Eingabe).
* § 8, OGH **RS0129773** (`ECLI:AT:OGH0002:2014:RS0129773`, 3Ob176/14z; 2014-10-22): »§ 8 Abs 2 EO hat eine „Aufwertung“ (und nicht eine Abwertung) im Auge. Sie ermöglicht ‑ als Ausnahme von dem in § 7 Abs 1 EO begründeten Erfordernis der bestimmten Bezeichnung der geschuldeten Geldleistung ‑ die Hereinbringung eines zusätzlichen Betrages, der infolge Aufwertung aus einer Wertsicherungsklausel geschuldet wird. Eine Negativbehauptung, dass kein über den titelmäßig geschuldeten Betrag hinausgehender Betrag betrieben wird, wird weder von § 54 EO noch von § 54b Abs 2 EO gefordert.« Einordnung: § 8 Abs 2 nur für die Aufwertung; `wertsicherung8` unterscheidet die Richtung nicht (Annahme: der Antrag betrifft eine Aufwertung). Abs 3 Satz 2 rechnet beide Richtungen (`anspruch8_schwelle`).
* § 8, OGH **RS0000502** (`ECLI:AT:OGH0002:1952:RS0000502`, 1Ob931/52; 5Ob266/66; 3Ob17/59; 3Ob299/59; 6Ob243/68; 1Ob23/71; 6Ob249/72; 1Ob82/74; 6Ob126/74; 5Ob54/75; 8Ob514/80; 4Ob97/13p; 2013-07-09): »Muss die Zug um Zug vom Kläger zu erbringende Gegenleistung vor der Verurteilung nicht erbracht sein (Übernahme eines Hofes durch den Kläger "Zug um Zug gegen den mit den Erben zu vereinbarenden oder gerichtlich zu bestimmenden Übernahmswert"), so kann es auch nicht schaden, wenn die Gegenleistung ziffernmäßig noch nicht präzisiert ist. Dem Beklagten obliegt die entsprechende Bezeichnung der Gegenleistung, wenn er die vom Kläger zugegebene nicht gelten lassen will. Wenn aber der Beklagte selbst nur die unbestimmte Formulierung "Schätzwert der Liegenschaft" beantragt, kann er sich nicht darüber beschweren, dass in dem Urteil die ihm gebührende Gegenleistung nicht mit einem bestimmten Betrag festgesetzt ist. Es fehlt nicht an der Fälligkeit und mangelt dem Exekutionstitel nicht an der notwendigen Bestimmtheit.« Einordnung: Bestimmtheit der Gegenleistung im Erkenntnisverfahren; im Modell Eingabe von `zugUmZug8`.
* § 8a, OGH **RS0130051** (`ECLI:AT:OGH0002:2015:RS0130051`, 3Ob10/15i (3Ob12/15h); 2015-02-18): »Ein Titel über Kapital samt Zinsen iHv 8 % "über dem jeweiligen Basiszinssatz" bezieht sich darauf, dass Zinsen in Höhe von 8 % über dem Basiszinssatz geschuldet werden und nicht Zinsen in Höhe des um 8 % erhöhten Basiszinssatzes. Ist der Exekutionstitel so auszulegen, dass damit ein Zinssatz von bestimmten Prozentpunkten über dem Basiszinssatz zugesprochen wurde, ergibt sich auch die Anwendbarkeit des § 8a EO, wonach die Exekution bezüglich der Zinsen auch dann zu bewilligen ist, wenn der Zinssatz in einer bestimmten Zahl von Prozentpunkten über dem Basiszinssatz ausgedrückt wird.« Einordnung: Auslegung eines Titels: zwei Lesarten in `auslegung8a`, die Rechtsprechung liest Prozentpunkte (`zinsen8a_lesarten`).
* § 9, OGH **RS0001384** (`ECLI:AT:OGH0002:1977:RS0001384`, 3Ob13/77; 3Ob116/77; 3Ob87/79; 3Ob147/83; 1Ob19/88; 3Ob19/96; 3Ob163/98m; 3Ob143/98w; 3Ob143/97v; 3Ob207/01i; 3Ob188/02x; 10Ob33/07m; 5Ob41/09d; 3Ob162/13i; 3Ob20/14h; 3Ob38/15g; 3Ob229/18z; 3Ob1/20y; 6Ob132/20k; 3Ob119/25h; 3Ob193/25s; 5Ob10/25v; 2026-07-30): »Der Zweck der Klage nach § 10 EO ist der Nachweis bestimmter Vollstreckbarkeitsvoraussetzungen für einen bereits vorhandenen Exekutionstitel, aber nicht die Schaffung eines neuen Titels. Es kommen nur die in § 7 Abs 2 und § 9 EO vorgesehenen Fälle in Betracht, wenn der erforderliche urkundliche Nachweis auf die dort vorgesehene Art nicht erbracht werden kann.« Einordnung: Betrifft § 10 (siehe Spannungen, `erfasst10`).
* § 9, OGH **RS0000290** (`ECLI:AT:OGH0002:1974:RS0000290`, 3Ob58/74; 3Ob75/78; 3Ob101/78; 3Ob95/94 (3Ob96/94); 3Ob67/93; 3Ob281/98i; 3Ob47/00h; 3Ob202/00b; 3Ob152/01a; 3Ob63/05v; 3Ob299/05z; 3Ob14/11x; 3Ob69/26g; 2026-06-23): »Der betreibende Gläubiger muss die tatsächlichen rechtlichen Voraussetzungen des Forderungsüberganges auf die im § 9 EO geforderte Art nachweisen. Der Nachweis der Rechtsnachfolge ist nicht erbracht, wenn der bisherige Gläubiger in einer öffentlich beglaubigten Urkunde lediglich erklärt, dass der Anspruch auf die betreibende Gläubigerin "übergegangen" sei.« Einordnung: Schränkt den Nachweis ein (siehe Spannungen, `dritte9`).
* § 9, OGH **RS0000291** (`ECLI:AT:OGH0002:1977:RS0000291`, 7Ob836/76; 3Ob285/02m; 3Ob86/06b; 3Ob14/11x; 3Ob185/22k; 3Ob193/25s; 3Ob69/26g; 2026-06-23): »Solange der Exekutionstitel zu Recht besteht, ist es ohne Bedeutung, ob die Rechtsnachfolge vor oder nach dessen Entstehen eintrat, wenn diese erst nach Streitanhängigkeit im Titelverfahren erfolgt ist.« Einordnung: Zeitpunkt der Nachfolge; keine Eingabe (siehe Annahmen).
* § 9, OGH **RS0142722** (`ECLI:AT:OGH0002:2025:RS0142722`, 3Ob193/25s; 2025-12-17): »Eine über die Bestätigung des Rechtsübergangs hinausgehende explizite Erklärung über die sich aus § 9 EO ergebende Rechtsfolge dieses Rechtsübergangs, nämlich dass die betriebene Forderung nun „zugunsten der Klägerin vollstreckbar“ sei, ist nach dem eindeutigen Gesetzeswortlaut nicht erforderlich.« Einordnung: Bestätigt den Wortlaut: Urkunden über den Übergang genügen (`dritte9` mit `Nachweis9.urkundenUeberDieVoraussetzungen`).
* § 9, OGH **RS0000352** (`ECLI:AT:OGH0002:1957:RS0000352`, 1Ob792/54; 5Ob163/66; 6Ob674/94; 7Ob2052/96g; 8Ob300/98w; 8Ob53/03g; 1Ob21/25g; 2025-02-25): »Die Bestimmung des § 568 ZPO hat im Einklang mit § 349 Abs 1 EO lediglich eine erweiterte Möglichkeit des Exekutionsvollzuges gegen dritte Personen geschaffen, die ihr Benützungsrecht vom Verpflichteten ableiten. Trotz dieser Norm trifft auch bei Vorhandensein eines Untermieters die Räumungspflicht immer nur den Hauptmieter, die Exekution kann daher nur gegen diesen als den nach Inhalt des Titels Verpflichteten bewilligt werden.« Einordnung: Der Untermieter ist nicht Rechtsnachfolger: ohne Urkunde über einen Übergang `ausgeschlossen` (`dritte9`).
* § 9, OGH **RS0000327** (`ECLI:AT:OGH0002:1972:RS0000327`, 3Ob141/71; 3Ob50/73; 3Ob4/74; 3Ob131/75; 3Ob111/76; 3Ob102/90; 3Ob292/05w; 3Ob220/07k; 3Ob135/08m; 3Ob165/12d; 3Ob61/19w; 3Ob211/23k; 2024-01-31): »Ein Verstoß bei der Bewilligung der Exekution gegen § 7 Abs 1 EO kann nur durch Rekurs oder durch einen Einstellungsantrag bekämpft werden, nicht aber durch Klage nach § 36 EO.« Einordnung: Rechtsbehelfe gegen eine Bewilligung entgegen § 7 Abs 1; nicht modelliert.
* § 9, OGH **RS0134674** (`ECLI:AT:OGH0002:2024:RS0134674`, 3Ob195/23g; 2024-01-31): »Eine Berichtigung der Parteibezeichnung kann zwar auch noch nach rechtskräftigem Abschluss des Verfahrens erfolgen, allerdings nur dann, wenn eine vor Rechtskraft des Titels bereits unrichtige Bezeichnung der Partei korrigiert werden soll. Im Fall einer Gesamtrechtsnachfolge nach rechtskräftiger Beendigung des Titelverfahrens ist § 9 EO einschlägig.« Einordnung: Abgrenzung zur Berichtigung der Parteibezeichnung; nicht modelliert (die Bezeichnung im Titel ist Eingabe von `dritte9`).
* § 9, OGH **RS0000343** (`ECLI:AT:OGH0002:1980:RS0000343`, 3Ob142/79; 3Ob13/89; 8Ob153/03p; 3Ob98/23t; 2023-05-25): »Eine Bestreitung der Rechtsnachfolge kann nur durch Klage nach § 36 Abs 1 Z 1 EO erfolgen.« Einordnung: Bestreitung durch Klage nach § 36; nicht modelliert.
* § 9, OGH **RS0000304** (`ECLI:AT:OGH0002:1961:RS0000304`, 3Ob38/61; 5Ob322/61; 6Ob399/66; 7Ob216/68; 6Ob594/85 (60b595/85); 6Ob621/93; 6Ob2238/96b; 3Ob188/02x; 5Ob41/09d; 3Ob33/16y; 3Ob185/22k; 3Ob237/22g; 2023-02-02): »Auf Grund eines auf Teilung einer Liegenschaft lautenden Urteiles allein kann, wenn die Klage nicht angemerkt wurde, auch gegen denjenigen nicht Exekution geführt werden, der die Liegenschaft vom Beklagten erst nach Streitanhängigkeit erworben hat. Eine Klage nach § 10 EO ist zulässig, wenn Beklagter vom Teilungsprozess Kenntnis hatte. Der Urteilstenor nach § 10 EO ist von Amts wegen zu formulieren (JB Nr 63 neu, JBl 1958 S 75 und 3 Ob 620/52).« Einordnung: Erwerb nach Streitanhängigkeit ohne Anmerkung der Klage; nicht modelliert (Weg nach § 10: `klage10`).
* § 9, OGH **RS0000318** (`ECLI:AT:OGH0002:1965:RS0000318`, 5Ob35/65; 3Ob175/65; 6Ob212/66; 6Ob399/66; 3Ob52/69; 3Ob94/83; 3Ob581/86; 3Ob100/86; 1Ob709/89; 5Ob131/03f; 3Ob111/11m; 8Ob25/13d; 3Ob33/16y; 5Ob180/22i; 3Ob231/22z; 2023-02-02): »Trotz der Veräußerung des Anteiles eines auf Aufhebung der Eigentumsgemeinschaft belangten Miteigentümers kann im Falle der vorangegangenen Anmerkung der Teilungsklage ein Urteil im Sinne des Klagebegehrens ergehen, da dessen Vollstreckbarkeit gegen des Erwerber gemäß § 9 EO dann gegeben ist, wenn dieser sich nicht auf das Publizitätsprinzip und seinen guten Glauben berufen kann (JBl 1953,602).« Einordnung: Erwerb nach Anmerkung der Teilungsklage; nicht modelliert.
* § 10, OGH **RS0001384** (`ECLI:AT:OGH0002:1977:RS0001384`, 3Ob13/77; 3Ob116/77; 3Ob87/79; 3Ob147/83; 1Ob19/88; 3Ob19/96; 3Ob163/98m; 3Ob143/98w; 3Ob143/97v; 3Ob207/01i; 3Ob188/02x; 10Ob33/07m; 5Ob41/09d; 3Ob162/13i; 3Ob20/14h; 3Ob38/15g; 3Ob229/18z; 3Ob1/20y; 6Ob132/20k; 3Ob119/25h; 3Ob193/25s; 5Ob10/25v; 2026-07-30): »Der Zweck der Klage nach § 10 EO ist der Nachweis bestimmter Vollstreckbarkeitsvoraussetzungen für einen bereits vorhandenen Exekutionstitel, aber nicht die Schaffung eines neuen Titels. Es kommen nur die in § 7 Abs 2 und § 9 EO vorgesehenen Fälle in Betracht, wenn der erforderliche urkundliche Nachweis auf die dort vorgesehene Art nicht erbracht werden kann.« Einordnung: Schränkt § 10 auf § 7 Abs 2 und § 9 ein (siehe Spannungen, `erfasst10`).
* § 10, OGH **RS0000421** (`ECLI:AT:OGH0002:1954:RS0000421`, 3Ob471/54; 3Ob143/97v; 3Ob316/99p; 6Ob126/01z; 5Ob41/09d; 3Ob38/15g; 3Ob1/20y; 3Ob119/25h; 5Ob10/25v; 2026-07-30): »Zulässigkeit der Klage nach § 10 EO.« Einordnung: Ohne Inhalt im Rechtssatz; nicht modelliert.
* § 10, OGH **RS0000406** (`ECLI:AT:OGH0002:1954:RS0000406`, 2Ob1032/53; 7Ob123/55; 1Ob283/66; 1Ob101/72; 2Ob502/81; 8Ob526/87; 6Ob573/85; 9Ob72/98y; 9ObA83/98s; 8Ob163/06p; 1Ob210/15m; 1Ob4/17w; 1Ob16/20i; 8ObA65/22z; 1Ob94/24s; 1Ob120/25s; 2025-09-30): »Nach § 914 ABGB ist nicht der Parteiwille, sondern die Absicht der Parteien (der Geschäftszweck) zu erforschen. Ergänzende Vertragsauslegung ist daher zulässig, sodass der Richter im Hinblick auf den gemeinsamen Geschäftszweck einen übereinstimmenden Parteiwillen auch dann als gegeben annehmen kann, wenn ein Punkt zwischen den Parteien strittig ist, hinsichtlich dessen die vertragsschließenden Teile etwas anderes gewollt haben (hier Auslegung des Begriffes "Beziehbarkeit der Wohnung").« Einordnung: Vertragsauslegung; nicht modelliert.
* § 10, OGH **RS0000420** (`ECLI:AT:OGH0002:1952:RS0000420`, 1Ob21/52; 3Ob489/60; 3Ob163/98m; 3Ob143/98w; 3Ob188/02x; 5Ob41/09d; 3Ob20/14h; 3Ob119/25h; 2025-09-24): »Im Rechtsstreit über eine Klage nach § 10 EO ist der im Exekutionstitel zugrunde liegende materielle Anspruch nicht neuerlich zu prüfen. Einwendungen gegen den Anspruch kann der Verpflichtete auch dann mittels Oppositionsklage geltend machen, wenn sie sich auf Umstände stützen, die vor Schluss der Verhandlung erster Instanz in dem Verfahren über die Klage nach § 10 EO eingetreten sind. Einwendungen nach § 36 Abs 1 Z 1 EO sind im Rechtsstreite nach § 10 EO jedoch beachtlich.« Einordnung: Prüfungsumfang im Verfahren nach § 10; nicht modelliert.
* § 10, OGH **RS0000562** (`ECLI:AT:OGH0002:1979:RS0000562`, 6Ob536/79; 5Ob752/80; 3Ob114/90; 10ObS210/97y; 3Ob143/97v; 3Ob207/01i; 3Ob162/13i; 1Ob182/14t; 3Ob38/15g; 8ObA18/15b; 3Ob229/18z; 3Ob1/20y; 6Ob132/20k; 3Ob119/25h; 2025-09-24): »Ist die Leistungsverpflichtung in einem Exekutionstitel relativ unbestimmt, in einer den Erfordernissen nach § 7 Abs 1 EO nicht gerecht werdenden Weise umschrieben, ist der Exekutionstitel nicht im Sinn des § 10 EO oder doch in einer diesem Fall rechtsähnlichen Weise zu ergänzen, sondern vielmehr überhaupt erst zu schaffen.« Einordnung: Unbestimmter Titel ist neu zu schaffen (siehe Spannungen, `erfasst10`).
* § 10, OGH **RS0125007** (`ECLI:AT:OGH0002:2009:RS0125007`, 5Ob41/09d; 3Ob66/25i; 2025-05-28): »Der Anspruch auf Ergänzung eines Unterhaltstitels für ein Kind ist im außerstreitigen Verfahren zu verfolgen.« Einordnung: Verfahrensart bei Unterhaltstiteln; nicht modelliert.
* § 10, OGH **RS0062340** (`ECLI:AT:OGH0002:1995:RS0062340`, 5Ob94/95; 5Ob98/24h; 2025-01-30): »Auch die erleichterten Eintragungsvoraussetzungen für eine Grundbuchsberichtigung im Sinne des § 136 GBG erlauben es jedoch nicht, sich ohne urkundlichen Nachweis der Zustimmung eines von der Eintragung betroffenen Buchberechtigten oder ein diese Zustimmung ersetzendes Urteil über bücherliche Rechtspositionen hinwegzusetzen (hier: durch die Einverleibung des Forderungsüberganges würde die bisherige Pfandgläubigerin ihre bücherliche Rechtsposition verlieren, sodaß zu Recht deren Einbeziehung in den Nachweis des Forderungsüberganges zu fordern ist). Diese Zustimmung kann durch eine beglaubigte Zustimmungserklärung der Zedentin im Sinne des § 32 Abs 1 lit b GBG, aber auch dadurch geschehen, daß gemäß § 10 EO ein (weiteres) Ergänzungsurteil gegen die Zedentin erwirkt wird. Ein Ergänzungsurteil, das die Legalzession nur im Verhältnis zwischen der Antragstellerin und dem Hypothekarschuldner feststellt, vermag die am Verfahren nicht beteiligte Zedentin aber nicht zu binden.« Einordnung: Grundbuchsrecht; nicht modelliert.
* § 10, OGH **RS0125008** (`ECLI:AT:OGH0002:2009:RS0125008`, 5Ob41/09d; 4Ob163/24k; 2024-10-22): »Im Verfahren über die Ergänzung des Unterhaltstitels eines minderjährigen Kindes nach § 10 EO findet ein Kostenersatz nicht statt.« Einordnung: Kostenersatz; nicht modelliert.
* § 10, OGH **RS0000304** (`ECLI:AT:OGH0002:1961:RS0000304`, 3Ob38/61; 5Ob322/61; 6Ob399/66; 7Ob216/68; 6Ob594/85 (60b595/85); 6Ob621/93; 6Ob2238/96b; 3Ob188/02x; 5Ob41/09d; 3Ob33/16y; 3Ob185/22k; 3Ob237/22g; 2023-02-02): »Auf Grund eines auf Teilung einer Liegenschaft lautenden Urteiles allein kann, wenn die Klage nicht angemerkt wurde, auch gegen denjenigen nicht Exekution geführt werden, der die Liegenschaft vom Beklagten erst nach Streitanhängigkeit erworben hat. Eine Klage nach § 10 EO ist zulässig, wenn Beklagter vom Teilungsprozess Kenntnis hatte. Der Urteilstenor nach § 10 EO ist von Amts wegen zu formulieren (JB Nr 63 neu, JBl 1958 S 75 und 3 Ob 620/52).« Einordnung: Klage nach § 10 gegen den Erwerber; im Modell `klage10` für § 9.
* § 10, OGH **RS0000306** (`ECLI:AT:OGH0002:1955:RS0000306`, PRÄ290/55; 2Ob492/57; 5Ob457/59; 2Ob423/50; 5Ob322/61; 6Ob56/63; 7Ob246/63; 7Ob116/64; 6Ob399/66; 7Ob216/68; 6Ob308/68; 6Ob77/69; 7Ob187/72 (7Ob188/72); 6Ob66/73; 7Ob190/74; 7Ob206/74 (7Ob207/74); 7Ob262/75; 6Ob592/78; 4Ob392/78; 3Ob87/79; 7Ob46/79; 8Ob139/80; 7Ob68/82; 6Ob618/81; 3Ob95/94 (3Ob96/94); 10Ob8/15x; 6Ob97/21i; 2021-11-15): »Der neuerlichen Leistungsklage des Übernehmers einer Forderung steht die Rechtskraft des für die Forderung vom Überträger erwirkten Leistungsurteile entgegen. Dem Übernehmer einer Forderung, für die der Überträger bereits ein rechtskräftiges Leistungsurteil erwirkt hat, stehen zur Hereinbringung der Forderung nur die in den §§ 9 und 10 EO vorgesehenen Wege zu Gebote. Die Klage nach § 10 EO kann vom Übernehmer der Forderung auch gegen den übernommenen Schuldner erhoben werden.« Einordnung: Der Übernehmer einer Forderung hat nur die Wege der §§ 9 und 10 (`dritte9`, `klage10`).
* § 12, OGH **RS0001415** (`ECLI:AT:OGH0002:1972:RS0001415`, 3Ob39/72; 3Ob72/77; 7Ob164/10h; 2010-11-24): »Zur Hereinbringung einer Abfindungsleistung auf Grund einer Alternativermächtigung darf die Exekution nicht bewilligt werden.« Einordnung: `abfindung12`; `abfindung12` übernimmt das Ergebnis aus `ZPO.Urteilsinhalt404.exekutionAufAbfindungsleistung`.
* § 12, OGH **RS0000542** (`ECLI:AT:OGH0002:1972:RS0000542`, 5Ob152/72; 5Ob532/89; 2Ob62/04p; 2006-02-20): »Dem einer Partei aus dem Gesetz oder einer Vereinbarung zustehenden Wahlrecht zwischen zwei oder mehreren ihr obliegenden Leistungen wird, wenn diese Partei keine der geschuldeten Leistungen erbringt, durch ein alternatives Klagebegehren Rechnung getragen. Ein auf nur eine der mehreren geschuldeten Leistungen gerichtetes Klagebegehren müßte in diesem Fall abgewiesen werden, weil es durch die materielle Rechtslage nicht gedeckt ist. Der Beklagte kann hier auch nicht zur wahlweisen Erfüllung einer der tatsächlich geschuldeten Leistungen verurteilt werden, weil ein solches Urteil durch das Begehren nicht gedeckt wäre. Anders verhält es sich aber dann, wenn der Kläger zwar nur eine der mehreren wahlweise geschuldeten Leistungen einklagt, dem Beklagten jedoch die Ermächtigung einräumt, sich von dieser Verpflichtung durch die Erfüllung einer der übrigen alternativ geschuldeten Leistungen zu befreien. In diesem Falle steht dem Beklagten das Wahlrecht uneingeschränkt offen, er kann es sogar noch ausüben, wenn gegen ihn zur Hereinbringung der Judikatschuld Exekution geführt wird, und dann die Einstellung dieser Exekution wegen Erfüllung mit Erfolg begehren. Der Urteilsspruch entspricht hier zwar nicht der materiellen Rechtslage, der Beklagte ist dadurch aber nicht beschwert.« Einordnung: Klagebegehren bei Wahlschulden; nicht modelliert.
* § 12, OGH **RS0000533** (`ECLI:AT:OGH0002:1973:RS0000533`, 8Ob49/73; 2Ob62/04p; 2006-02-20): »Der Gläubiger kann, falls der Schuldner das ihm zustehende Wahlrecht nicht innerhalb der Leistungsfrist ausübt, die Wahl durch bloße Erklärung gegenüber dem Schuldner unter der Voraussetzung ausüben, daß er sich für eine vom Schuldner abzugebende Willenserklärung entscheidet. Die mit der Verständigung des Schuldners hievon eingetretene Rechtswirkung kann nicht mehr durch ein Wahlrecht des Schuldners beseitigt werden.« Einordnung: Wahl durch den Gläubiger bei einer Willenserklärung; nicht modelliert.
* § 12, OGH **RS0001489** (`ECLI:AT:OGH0002:1972:RS0001489`, 3Ob39/72; 3Ob50/88; 1988-06-29): »Bei einer Wahlschuld kann die Exekution nur zur Bewirkung einer der geschuldenten Leistungen beantragt und bewilligt werden.« Einordnung: Schränkt den Antrag auf eine Leistung ein (siehe Spannungen, `wahlschuld12`).
* § 12, OGH **RS0000535** (`ECLI:AT:OGH0002:1977:RS0000535`, 3Ob72/77; 1977-07-05): »Ist im Exekutionstitel lediglich ausgesprochen, daß sich der Verpflichtete von der geschuldeten Leistung durch Zahlung eines bestimmten Betrages befreien können, handelt es sich um keine Alternativobligation, sondern um den Ausspruch einer Lösungsbefugnis (Alternativermächtigung) im Sinne des § 410 ZPO.« Einordnung: Abgrenzung der Lösungsbefugnis; im Modell Eingabe von `abfindung12`.
* § 12, OGH **RS0000537** (`ECLI:AT:OGH0002:1953:RS0000537`, 2Ob811/53; 1953-10-28): »Liegt ein Exekutionstitel vor, so kann der Verpflichtete sein Wahlrecht nur durch die wirkliche Erfüllung der von ihm gewählten Leistung ausüben, sonst läge es in seiner Hand, die Zwangsvollstreckung aus dem Exekutionstitel zu vereiteln; er brauchte sich nur für die Leistung entscheiden, von der er weiß, daß sie nicht vollstreckbar ist und könnte sich hiedurch von der Erfüllung der anderen möglichen Leistung befreien.« Einordnung: Schränkt die Ausübung auf die Erfüllung ein (siehe Spannungen, `wahlrecht12`).
* § 12, OGH **RS0000539** (`ECLI:AT:OGH0002:1928:RS0000539`, 1Ob179/28; 1928-02-21): »Die Bestimmungen des § 12 EO gelten auch für die Rechtshilfe auf Grund tschechoslowakischer Exekutionstitel.« Einordnung: Ausländische Titel; nicht modelliert.
* § 13, OGH **RS0000541** (`ECLI:AT:OGH0002:1986:RS0000541`, 3Ob1/86; 1986-01-15): »Wird die Entscheidung in der Hauptsache teilweise durch ein die Exekution hemmendes Rechtsmittel angefochten, kann keine Teilrechtskraft der Kostenentscheidung eintreten und zwar auch dann, wenn das Rechtsmittel nur von der Partei erhoben wird, die sich von einem Erfolg ihres Rechtsmittels auch eine Besserstellung beim Prozeßkostenzuspruch erhofft. Selbst bei Teilrechtskraft der Entscheidung über die Hauptsache kann nämlich die einheitliche Kostenersatzentscheidung nicht dem einen oder dem anderen ursprünglich geltend gemachten Anspruch zugeordnet werden, sondern imm nur mit der Entscheidung in der Hauptsache rechtskräftig werden. Ob die Kostenentscheidung sich für den betreibenden Gläubiger nur noch günstig verändern kann und mit einer Herabsetzung seiner Kostenersatzforderung bei der Verfahrenslage nicht zu rechnen ist, ist ohne Bedeutung für die Frage ihrer (grundsätzlichen) Exiquierbarkeit. Die vom Bestand der Entscheidung in der Hauptsache abhängige und untrennbare Kostenentscheidung kann daher keinen Anwendungsfall des § 13 EO bilden, weil es daran fehlt, daß Teilrechtskraft einer Entscheidung über einen selbständigen Anspruch eintritt.« Einordnung: Kostenentscheidung (siehe Spannungen, `teilexekution13`).
* § 13, OGH **RS0000544** (`ECLI:AT:OGH0002:1954:RS0000544`, 1Ob126/54; 1954-02-24): »Der Anspruch auf Rückstellung eines Unternehmens kann gleichzeitig mit dem Unternehmen selbst gepfändet werden (wenn im Rückstellungsverfahren ein Teilerkenntnis erflossen ist).« Einordnung: Pfändung eines Rückstellungsanspruchs; nicht modelliert.
* § 14, LG Eisenstadt (zweite Instanz, Rechtssatz RES0000089; nicht OGH) **RES0000089** (`ECLI:AT:LG00309:2006:RES0000089`, 13R50/06k; 2006-03-22): »Ein Exekutionsantrag ist grundsätzlich auch dann zu bewilligen, wenn er mit einem früheren Exekutionsantrag bereits verbunden hätte werden können. Allerdings darf die Summe der für beide Exekutionsanträge zugesprochenen Kosten die Summe nicht übersteigen, die für einen gemeinschaftlichen Exekutionsantrag gebührt hätte. Auch bei einer geringfügigen Forderung sind Anträge auf Fahrnis- und Forderungsexekution grundsätzlich zu verbinden.« Einordnung: Kosten getrennter Anträge; nicht modelliert.
* § 14, OGH **RS0000573** (`ECLI:AT:OGH0002:1991:RS0000573`, 3Ob14/91 (3Ob15/91; 3Ob16/91); 3Ob93/01z; 2001-11-20): »Im § 96 EO und im § 263 EO findet sich zwar eine Regelung für die Einschränkung einer Exekution, die durch nur ein bestimmtes Exekutionsmittel geführt wird; die EO enthält aber keine Regelung, wie vorzugehen ist, wenn vom Einstellungsantrag des Verpflichteten mehrere Exekutionsmittel betroffen sind. Es ist aber zu beachten, daß dem betreibenden Gläubiger die Wahl der Exekutionsmittel freisteht und daß er gemäß § 54 Abs 1 Z 3 EO die anzuwendende Exekutionsmittel im Exekutionsantrag zu bezeichnen hat. Daraus folgt für die Frage der Einstellung wegen Überdeckung, daß in erster Linie der betreibende Gläubiger das Recht hat zu entscheiden, welche Exekutionsmittel weiterhin angewendet werden sollen, und daß er aus Anlaß der gemäß § 41 Abs 2 EO durchzuführenden Vernehmung aufzufordern ist, dieses Exekutionsmittel zu bezeichnen.« Einordnung: Wahl des Gläubigers bei der Einstellung wegen Überdeckung (§ 41 Abs 2); nicht modelliert.
* § 14, OGH **RS0115425** (`ECLI:AT:OGH0002:2001:RS0115425`, 8Ob271/00m; 2001-06-11): »Kommt es nicht zu einer Zuweisung von Zinsen aus der Nebengebührensicherstellung und kommt es zu deren zinstragender Anlage, sind dem Gläubiger die anteiligen bereits bekannten Meistbotszinsen und Fruktifikationszinsen zuzuweisen; darauf ist im Zuge einer allfälligen Nachtragsverteilung Bedacht zu nehmen.« Einordnung: Verteilung; nicht modelliert.
* § 14, LG für ZRS Wien (zweite Instanz, Rechtssatz RWZ0000029; nicht OGH) **RWZ0000029** (`ECLI:AT:LG00003:1998:RWZ0000029`, 46R647/98g; 1998-05-15): »- Die Bestimmung des § 14 Abs 3 EO verfolgt den Zweck, eine Umgehung des § 14 Abs 2EO zu verhindern, indem zuerst Fahrnis- und hierauf Forderungsexekution beantragt wird; - Der Hinweis der betreibenden Partei, erst nach Einbringung des Fahrnisexekutionsantrages das Geburtsdatum des Verpflichteten in Erfahrung gebracht zu haben, reicht nicht aus, die Exekutionssperre des § 14 Abs 3 EO zu durchdringen.« Einordnung: Zu § 14 Abs 3 einer früheren Fassung; heute hat § 14 keine Absätze. Nicht modelliert.
* § 14, OGH **RS0000558** (`ECLI:AT:OGH0002:1991:RS0000558`, 3Ob14/91 (3Ob15/91; 3Ob16/91); 3Ob2379/96s; 1997-06-18): »Sieht man vom Fall der schikanösen Rechtsausübung ab, rechtfertigt es der Umstand, daß der betreibende Gläubiger die Anwendung mehrerer Exekutionsmittel beantragt hat, nicht, ihn schlechter zu stellen, als wenn er von vornherein die Exekution nur durch ein Exekutionsmittel geführt hätte, und ihm deshalb ein Wahlrecht bei Überdeckung nicht zuzugestehen. Erst wenn der betreibende Gläubiger der Aufforderung, das weiterhin anzuwendende Exekutionsmittel zu bezeichnen, nicht nachkommt, oder sein Wahlrecht schikanös ausübt, steht die Entscheidung über die Einstellung oder Einschränkung der Exekutionen im Ermessen des Gerichtes, das hiebei das Interesse des betreibenden Gläubigers an der möglichst raschen und für ihn möglichst wenig Kosten verursachenden Befriedigung seiner Forderung gegen das Interesse des Verpflichteten an einer möglichst schonenden Exekutionsart abzuwägen hat.« Einordnung: Wahlrecht bei Überdeckung; nicht modelliert.
* § 14, OGH **RS0107707** (`ECLI:AT:OGH0002:1997:RS0107707`, 3Ob2379/96s; 1997-06-18): »Führt ein betreibender Gläubiger sowohl eine Exekution auf Geldforderungen als auch durch zwangsweise Pfandrechtsbegründung, kommt eine Einschränkung auf letztere nicht in Betracht.« Einordnung: Keine Beschränkung auf die zwangsweise Pfandrechtsbegründung (siehe Spannungen, `beschraenkung14`); Analogie aus § 41 Abs 2.
* § 14, OGH **RS0000569** (`ECLI:AT:OGH0002:1951:RS0000569`, 3Ob610/51; 3Ob386/57; 3Ob168/62; 3Ob56/69; 3Ob121/71; 3Ob153/72; 3Ob56/87; 3Ob95/90 (3Ob1033/90); 3Ob14/91 (3Ob15/91; 3Ob16/91); 3Ob2379/96s; 1997-06-18): »Die Einschränkung oder Einstellung der Exekution nach § 41 Abs 2 (§14) EO ist nur dann möglich, wenn die Zulänglichkeit des anderen Exekutionsmittels aus dem Antrage oder der Aktenlage offenbar erhellt.« Einordnung: ‚nur dann‘ (siehe Spannungen, `beschraenkung14`).
* § 14, OGH **RS0107714** (`ECLI:AT:OGH0002:1997:RS0107714`, 3Ob2429/96v; 1997-03-26): »Beantragt der betreibende Gläubiger Lohnpfändung und Fahrnisexekution, ist ein Vermögensverzeichnis erst dann vorzulegen und zu unterfertigen, wenn beide Voraussetzungen des § 47 Abs 2 EO gegeben sind.« Einordnung: Vermögensverzeichnis; nicht modelliert.
* § 14, OGH **RS0106349** (`ECLI:AT:OGH0002:1996:RS0106349`, 1Ob10/96; 1996-07-26): »Sofern das Gesetz in Fällen wie dem vorliegenden eine Rangordnung unter den Exekutionsmitteln nicht vorsieht, ist der Vollzug aller Exekutionsmittel - soweit es freilich die Aktenbehandlung und der Gang der Geschäfte zulassen und soweit nicht andere, etwa grundbuchsrechtliche Vorschriften, anderes vorsehen - durch das zuständige Organ des Exekutionsgerichts gleichzeitig zu veranlassen.« Einordnung: Gleichzeitiger Vollzug; bestätigt `gleichzeitig14`.
* § 14, OGH **RS0000555** (`ECLI:AT:OGH0002:1991:RS0000555`, 3Ob14/91 (3Ob15/91; 3Ob16/91); 1991-06-26): »Geht aus der Äußerung des betreibenden Gläubigers hervor, daß er die Exekution bei Überdeckung durch ein von ihm bezeichnetes Exekutionsmittel jedenfalls fortsetzen will, so kann es durchaus sachgerecht sein, den auf Einstellung dieser Exekution gerichteten Antrag abzuweisen, ehe über die Anträge auf Einstellung anderer Exekutionen entschieden wird, solange die Aufschiebung dieser Entscheidung für den Verpflichteten nicht - etwa wegen einer bevorstehenden Vollzugshandlung - mit einem Nachteil verbunden ist. Auf diese Weise wird nämlich oft die Frage der Überdeckung verläßlich gelöst werden können. Es muß daher keineswegs über mehrere, auf die Überdeckung gestützte Einstellungsanträge immer nur gemeinsam entschieden werden.« Einordnung: Reihenfolge der Entscheidungen über Einstellungsanträge; nicht modelliert.
* § 15, LG für ZRS Graz (zweite Instanz, Rechtssatz RGZ0000003; nicht OGH) **RGZ0000003** (`ECLI:AT:LG00638:2002:RGZ0000003`, 4R12/02t; 2002-02-14): »Keine Anwendung auf die Exekution durch zwangsweise Pfandrechtsbegründung« Einordnung: Zweite Instanz; weiter als RS0000581 (§ 15 gar nicht auf die zwangsweise Pfandrechtsbegründung anzuwenden). Nicht in die Sicht übernommen; `gemeinde15` folgt dem OGH.
* § 15, OGH **RS0000587** (`ECLI:AT:OGH0002:1992:RS0000587`, 3Ob77/92; 1992-10-14): »Für die Frage, ob eine Exekutionsbewilligung mit Rücksicht auf § 15 EO zu Unrecht erfolgte, ist entscheidend, ob das Erstgericht schon bei der Entscheidung über den Exekutionsantrag ausreichende Hinweise vorfand, daß es sich bei der verpfichteten Partei um eine durch den Ausspruch einer Verwaltungsbehörde als öffentlich und gemeinnützig erklärte "Anstalt" handeln könne. Andernfalls hatte das Erstgericht die Exekution ohne Beschränkung auf die Vermögensbestandteile zu bewilligen, welche ohne Beeinträchtigung der von der verpflichteten Partei zu wahrenden öffentlichen Interessen zur Befriedigung der betreibenden Partei verwendet werden können.« Einordnung: Wann das Gericht die Beschränkung beachten muss; nicht modelliert (die Art des Verpflichteten ist Eingabe).
* § 15, OGH **RS0000589** (`ECLI:AT:OGH0002:1992:RS0000589`, 3Ob77/92; 1992-10-14): »Wenn ein Land zum Zwecke der Betriebes und der Verwaltung der öffentlichen und gemeinnützigen Krankenanstalten eine Gesellschaft mbH errichtet und als Verwaltungsbehörde ihr die Rechtsträgerschaft über diese Krankenanstalten überträgt und auch noch feststellt, dass die Anstalten als gemeinnützig und öffentlich erklärt wurden, kommt die Exekutionsbeschränkung gemäß dem durch § 15 EO beabsichtigten Ziel auch dem Rechtsträger zu, der zwar nicht selbst "Anstalt" ist, aber diese keine Rechtspersönlichkeit besitzenden Anstalten führt.« Einordnung: Erstreckt den Schutz auf den Rechtsträger (siehe Spannungen, `gemeinde15`).
* § 15, OGH **RS0000585** (`ECLI:AT:OGH0002:1992:RS0000585`, 3Ob77/92; 1992-10-14): »Nach § 39 Abs 1 Z 4 EO ist die Exekution auf Antrag oder auch von Amts wegen (§ 39 Abs 2 Satz 1 EO) unter Aufhebung aller bis dahin vollzogenen Exekutionsakte einzustellen ist, wenn mit dem Bescheid der Verwaltungsbehörde rechtskräftig entschieden ist, dass kein Vermögensbestandteil ohne Beeinträchtigung der zu wahrenden öffentlichen Interessen zur Befriedigung der betreibenden Partei verwendet werden kann. Soweit die Bezirksverwaltungsbehörde nur einzelne Vermögensbestandteile als unverzichtbar erklärt, wäre die Exekution auf die übrigen Vermögensbestandteile einzuschränken.« Einordnung: Einstellung nach § 39 Abs 1 Z 4; nicht modelliert.
* § 15, OGH **RS0000590** (`ECLI:AT:OGH0002:1992:RS0000590`, 3Ob77/92; 1992-10-14): »Bei der Frage, ob der Rechtsträger einer gemeinnützigen und öffentlichrechtlichen Krankenanstalt den Schutz des § 15 EO genießt, kommt es nicht darauf an, ob die Krankenanstalt in ihrem eigenen Vermögen betroffen oder bedroht ist; maßgebend ist vielmehr die Gefährdung ihres Betriebes durch die Exekution auf das ihr dienende Vermögen.« Einordnung: Maßstab der Gefährdung; Eingabe (`Erklaerung15`).
* § 15, OGH **RS0000592** (`ECLI:AT:OGH0002:1991:RS0000592`, 3Ob88/90; 3Ob77/92; 1992-10-14): »Bis zum Vorliegen der verwaltungsbehördlichen Entscheidung ist davon auszugehen, daß die Vermögensgegenstände der Gemeinde der Exekution entzogen sind. Vor der Exekutionsbewilligung ist daher die Einholung der Entscheidung der Verwaltungsbehörde, so sie nicht schon von der betreibenden Partei vorgelegt wird, unvermeidbar. Nur dadurch wird der im § 15 EO vorgesehene Schutz vor einer Beeinträchtigung der zu wahrenden öffentlichen Interessen gesichert. Das Gericht hat bis zum Vorliegen der wirksamen Erklärung die Bewilligung der Exekution auszusetzen und von Amts wegen den Feststellungsbescheid der Verwaltungsbehörde einzuholen.« Einordnung: Bis zur Erklärung der Exekution entzogen (siehe Spannungen, `gemeinde15`).
* § 15, OGH **RS0000594** (`ECLI:AT:OGH0002:1991:RS0000594`, 3Ob88/90; 1991-07-10): »Bei der Pfändung einer Forderung gegenüber der Bank aus einem Kontovertrag können die durch § 15 EO zu wahrenden öffentlichen Interessen schon durch die Pfändung beeinträchtigt sein, weil damit der Gemeinde die Verfügung über die angelegten Gelder entzogen wird und keineswegs klar ist, daß es sich um einen Vermögensbestandteil handelt, auf den nach § 15 EO Exekution geführt werden kann.« Einordnung: Kontopfändung; in der Erklärung (`Erklaerung15`) enthalten, nicht eigens modelliert.
* § 15, OGH **RS0000583** (`ECLI:AT:OGH0002:1951:RS0000583`, 1Ob330/51; 1951-05-23): »Zur Auslegung des § 15 EO.« Einordnung: Ohne Inhalt im Rechtssatz; nicht modelliert.
* § 15, OGH **RS0000581** (`ECLI:AT:OGH0002:1933:RS0000581`, 4Ob294/33; 1933-06-27): »Eine zwangsweise Pfandrechtsbegründung kann auch vor Einlangen der Antwort auf die an die Verwaltungsbehörde gerichtete Anfrage bewilligt werden.« Einordnung: Pfandrechtsbegründung vor der Antwort der Behörde (siehe Spannungen, `gemeinde15`).
* § 15, OGH **RS0000580** (`ECLI:AT:OGH0002:1930:RS0000580`, Präs166/30; 1930-06-28): »Die Bestimmung des ersten Teiles, zweiten Abschnittes, der Exekutionsordnung, betreffend die Exekution wegen Geldforderungen, finden Anwendung, wenn ein dem Gläubiger gegen den Bundesschatz zuerkannter Geldbetrag in der im Exekutionstitel vorgesehenen Frist nicht bezahlt wurde. Der Verwaltungsbehörde bleibt es überlassen, im einzelnen Falle mit Rücksicht auf die Beschaffenheit des Gegenstandes, auf den Exekution geführt wird, die Unzulässigkeit der Durchführung der Exekution geltend zu machen. Der Spruch Nr 173 wird aufgehoben.« Einordnung: Exekution gegen den Bund; nicht modelliert.

## Spannungen

### Aufhebung der Bestätigung nur durch das Titelgericht
**Art:** Ergänzung

**Wortlaut:** § 7 Abs 3 Satz 1 EO: „Die gesetzwidrig oder irrtümlich erteilte Bestätigung der Vollstreckbarkeit ist von dem Gericht, das sie erteilt hat, von Amts wegen oder auf Antrag eines Beteiligten durch Beschluss aufzuheben.“ (`NOR40233494`)

**Rechtsprechung:** OGH RS0001596, zuletzt 2026: »Das Verfahren über die Beschwerde nach § 7 Abs 3 EO ist ein selbständiges, nur dem Titelgerichte zustehendes Verfahren«

**Modell:** `stelle7` rechnet beide Sichten: Ein anderes Gericht nennt der Wortlaut nicht (‚nicht geregelt‘), nach der Rechtsprechung ist es `ausgeschlossen` (`stelle7_sichten`).

### Zug um Zug bei der Exekution nach § 350
**Art:** Einschränkung

**Wortlaut:** § 8 Abs 1 Satz 1 EO: „Die Bewilligung der Exekution wegen eines Anspruches, den der Verpflichtete nur gegen eine ihm Zug um Zug zu gewährende Gegenleistung zu erfüllen hat, ist von dem Nachweis, dass die Gegenleistung bereits bewirkt oder doch ihre Erfüllung sichergestellt sei, nicht abhängig.“ (`NOR40233495`)

**Rechtsprechung:** OGH RS0000267, zuletzt 2026: »Die Bewilligung einer Exekution nach § 350 EO auf Grund eines Zug-um-Zug-Titels ist vor Erbringung der Gegenleistung ausgeschlossen; diese muß nicht bloß behauptet, sondern durch eine dem § 7 Abs 2 EO entsprechende Urkunde nachgewiesen werden.«

**Modell:** `nachweisErforderlich8` und `zugUmZug8` rechnen beide Sichten: Das Erfordernis des Nachweises ist bei § 350 nach dem Wortlaut `ausgeschlossen` (‚nicht abhängig‘), nach der Rechtsprechung gegeben; die Bewilligung ohne Nachweis ist nach dem Wortlaut ‚nicht geregelt‘ (nicht gehindert), nach der Rechtsprechung `ausgeschlossen`; `zugUmZugBeide8` gibt `offen` (`zugUmZug8_sichten`). Für § 367 setzt dessen Abs 2 die Zug-um-Zug-Leistung der Vorleistung gleich (RS0000269); das rechnen beide Sichten.

### Bestimmtheit der Gegenleistung
**Art:** Ergänzung

**Wortlaut:** § 8 Abs 1 Satz 1 EO (wie oben, `NOR40233495`); § 7 Abs 1 nennt nur die ‚geschuldete Leistung oder Unterlassung‘ des Verpflichteten.

**Rechtsprechung:** OGH RS0002046, Entscheidung von 2016: »Es muss bei der Exekution nach § 8 EO auch die von der betreibenden Partei zu erbringende Gegenleistung im Exekutionstitel im Sinne des § 7 Abs 1 EO genau bezeichnet sein.« Ebenso RS0002042.

**Modell:** `zugUmZug8` verlangt nach der Rechtsprechung die Bestimmtheit der Gegenleistung als notwendige Bedingung; der Wortlaut nicht (`zugUmZug8_sichten`).

### Nachweis der Rechtsnachfolge durch bloße Erklärung
**Art:** Einschränkung

**Wortlaut:** § 9 EO: „… kann die Exekution nur soweit stattfinden, als durch öffentliche oder öffentlich beglaubigte Urkunden bewiesen wird, dass der im Exekutionstitel anerkannte Anspruch oder die darin festgestellte Verpflichtung von den daselbst benannten Personen auf diejenigen Personen übergegangen ist, von welchen oder wider welche die Exekution beantragt wird.“ (`NOR40233496`)

**Rechtsprechung:** OGH RS0000290, zuletzt 2026: »Der Nachweis der Rechtsnachfolge ist nicht erbracht, wenn der bisherige Gläubiger in einer öffentlich beglaubigten Urkunde lediglich erklärt, dass der Anspruch auf die betreibende Gläubigerin "übergegangen" sei.«

**Modell:** `dritte9`: Ob eine beglaubigte Erklärung des Übergangs den Übergang ‚beweist‘, lässt der Wortlaut offen (`offen`); nach der Rechtsprechung genügt sie nicht (`ausgeschlossen`; `dritte9_sichten`).

### Urteil nach § 10 nur für § 7 Abs 2 und § 9
**Art:** Einschränkung

**Wortlaut:** § 10 EO: „Wenn die in § 7 Abs. 1 und 2, § 8 Abs. 2 und § 9 geforderten urkundlichen Beweise nicht erbracht werden können, muss der Bewilligung der Exekution oder ihrer Fortführung die Erwirkung eines gerichtlichen Urteils vorausgehen.“ (`NOR40233497`)

**Rechtsprechung:** OGH RS0001384, zuletzt 2026: »Es kommen nur die in § 7 Abs 2 und § 9 EO vorgesehenen Fälle in Betracht, wenn der erforderliche urkundliche Nachweis auf die dort vorgesehene Art nicht erbracht werden kann.« OGH RS0000562, zuletzt 2025: »ist der Exekutionstitel nicht im Sinn des § 10 EO oder doch in einer diesem Fall rechtsähnlichen Weise zu ergänzen, sondern vielmehr überhaupt erst zu schaffen.«

**Modell:** `erfasst10`, `klage10` und `urteil10` rechnen beide Sichten: § 7 Abs 1 nach dem Wortlaut erfasst, nach der Rechtsprechung nicht; § 8 Abs 2 nach der Rechtsprechung `offen`, weil der Rechtssatz von 1977 stammt und § 8 Abs 2 nicht nennt (`urteil10_sichten`).

### Exekution bei der Wahlschuld nur auf eine Leistung
**Art:** Einschränkung

**Wortlaut:** § 12 Abs 1 Satz 1 EO: „Wenn dem Verpflichteten die Wahl zwischen mehreren Leistungen zusteht, kann der Gläubiger nach fruchtlosem Ablauf der für die Leistung bestimmten Frist die Exekution zur Bewirkung einer dieser Leistungen beantragen.“ (`NOR40233526`)

**Rechtsprechung:** OGH RS0001489, Entscheidung von 1988: »Bei einer Wahlschuld kann die Exekution nur zur Bewirkung einer der geschuldenten Leistungen beantragt und bewilligt werden.«

**Modell:** `wahlschuld12`: Mehrere gewünschte Leistungen nach dem Wortlaut ‚nicht geregelt‘ (‚einer‘ kann auch unbestimmter Artikel sein), nach der Rechtsprechung `ausgeschlossen` (`wahlschuld12_beispiele`).

### Wahlrecht des Verpflichteten nur durch Erfüllung
**Art:** Einschränkung

**Wortlaut:** § 12 Abs 2 EO: „Der Verpflichtete kann dessen ungeachtet sein Wahlrecht solange ausüben, als der Gläubiger die seinerseits gewählte Leistung weder ganz noch zum Teil empfangen hat.“ (`NOR40233526`)

**Rechtsprechung:** OGH RS0000537, Entscheidung von 1953: »Liegt ein Exekutionstitel vor, so kann der Verpflichtete sein Wahlrecht nur durch die wirkliche Erfüllung der von ihm gewählten Leistung ausüben«

**Modell:** `wahlrecht12`: Die bloße Erklärung nach dem Wortlaut `besteht`, nach der Rechtsprechung `ausgeschlossen` (`wahlrecht12_sichten`).

### Keine Teilvollstreckbarkeit der Kostenentscheidung
**Art:** Einschränkung

**Wortlaut:** § 13 EO: „Auf Grund einer Entscheidung, in der mehrere voneinander unabhängige Ansprüche zuerkannt wurden, kann, wenn nur hinsichtlich einzelner dieser Ansprüche ein die Exekution hemmendes Rechtsmittel erhoben wurde, zu Gunsten der übrigen nicht angefochtenen Ansprüche die Exekution bewilligt werden, sobald die Entscheidung über diese Ansprüche in Rechtskraft erwachsen ist.“ (`NOR40233527`)

**Rechtsprechung:** OGH RS0000541, Entscheidung von 1986: »Die vom Bestand der Entscheidung in der Hauptsache abhängige und untrennbare Kostenentscheidung kann daher keinen Anwendungsfall des § 13 EO bilden«

**Modell:** `teilexekution13`: Für die Kostenentscheidung entscheidet nach dem Wortlaut die Eingabe ‚unabhängig‘, nach der Rechtsprechung ist sie `ausgeschlossen` (`teilexekution13_beispiele`).

### Beschränkung auf einzelne Exekutionsmittel nur bei offenbarer Zulänglichkeit
**Art:** Ergänzung

**Wortlaut:** § 14 EO: „… die Bewilligung kann jedoch auf einzelne Exekutionsmittel beschränkt werden, wenn aus dem Exekutionsantrag offenbar erhellt, dass bereits eines oder mehrere der beantragten Exekutionsmittel zur Befriedigung des betreibenden Gläubigers hinreichen.“ (`NOR40233528`)

**Rechtsprechung:** OGH RS0000569, zuletzt 1997: »Die Einschränkung oder Einstellung der Exekution nach § 41 Abs 2 (§14) EO ist nur dann möglich, wenn die Zulänglichkeit des anderen Exekutionsmittels aus dem Antrage oder der Aktenlage offenbar erhellt.« OGH RS0107707, Entscheidung von 1997 (zu § 41 Abs 2, hier als Analogie): »Führt ein betreibender Gläubiger sowohl eine Exekution auf Geldforderungen als auch durch zwangsweise Pfandrechtsbegründung, kommt eine Einschränkung auf letztere nicht in Betracht.«

**Modell:** `beschraenkung14`: Ohne offenbare Zulänglichkeit nach dem Wortlaut ‚nicht geregelt‘ (‚kann … wenn‘, kein Umkehrschluss), nach der Rechtsprechung `ausgeschlossen`; die Beschränkung auf die Pfandrechtsbegründung neben einer Forderungsexekution nach der Rechtsprechung `ausgeschlossen` (`beschraenkung14_sichten`).

### Gemeinden: vor der Erklärung der Behörde
**Art:** Ergänzung

**Wortlaut:** § 15 Satz 1 EO: „… nur in Ansehung solcher Vermögensbestandteile bewilligt werden, welche ohne Beeinträchtigung der durch die Gemeinde oder jene Anstalt zu wahrenden öffentlichen Interessen zur Befriedigung des Gläubigers verwendet werden können.“ (`NOR40233529`)

**Rechtsprechung:** OGH RS0000592, zuletzt 1992: »Bis zum Vorliegen der verwaltungsbehördlichen Entscheidung ist davon auszugehen, daß die Vermögensgegenstände der Gemeinde der Exekution entzogen sind.« OGH RS0000581, Entscheidung von 1933: »Eine zwangsweise Pfandrechtsbegründung kann auch vor Einlangen der Antwort auf die an die Verwaltungsbehörde gerichtete Anfrage bewilligt werden.«

**Modell:** `gemeinde15`: Vor der Erklärung nach dem Wortlaut `offen` (ob verwendbar, steht nicht fest), nach der Rechtsprechung `ausgeschlossen`, die zwangsweise Pfandrechtsbegründung aber `besteht` (`gemeinde15_sichten`). Die beiden Rechtssätze stehen in Spannung zueinander (RS0000581 ist älter).

### Rechtsträger einer Anstalt
**Art:** Analogie

**Wortlaut:** § 15 Satz 1 EO: „Gegen eine Gemeinde oder gegen eine durch Ausspruch einer Verwaltungsbehörde als öffentlich und gemeinnützig erklärte Anstalt …“ (`NOR40233529`)

**Rechtsprechung:** OGH RS0000589, Entscheidung von 1992: »kommt die Exekutionsbeschränkung gemäß dem durch § 15 EO beabsichtigten Ziel auch dem Rechtsträger zu, der zwar nicht selbst "Anstalt" ist, aber diese keine Rechtspersönlichkeit besitzenden Anstalten führt.«

**Modell:** `gemeinde15` erfasst den Rechtsträger nur nach der Rechtsprechung (`gemeinde15_sichten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Am Fälligkeitstag selbst (§ 7 Abs 2 Satz 1):** Ob die Fälligkeit am Fälligkeitstag schon ‚eingetreten‘ ist oder erst mit seinem Ablauf, sagt der Text nicht: `offen` (`faelligkeitEingetreten7`). Am letzten Tag der Leistungsfrist ist sie nicht abgelaufen (`ausgeschlossen`).
* **Freie Tage (§ 7 Abs 2 Satz 1):** Ob sich ein Fälligkeitstag oder das Ende einer Leistungsfrist an einem Samstag, Sonntag oder Feiertag verschiebt, sagt § 7 nicht. Das Modell rechnet die Leistungsfrist als materielle Frist (Belege in `Fristart78`); für die Frist des § 409 ZPO rechnet es daneben § 126 Abs 2 ZPO, weil die Einordnung nicht entschieden ist (am Karfreitag `offen`). OGH 7 Ob 157/07z entscheidet das nicht: Er nennt die Leistungsfrist des § 409 ZPO nur als Beispiel zu einer Frage, die er offen lässt, und verweist auf zwei Ansichten der Lehre (materiell-rechtlich, oder materiell-rechtlich und prozessual zugleich). Ihr Ende rückt nach § 903 Satz 3 ABGB mit Art 5 EuFrÜb, am Karfreitag bleibt das offen (`Regel.zivilrecht`). Der vereinbarte Fälligkeitstag bleibt im offenen Rahmen bis § 903 ABGB (`rahmen7`), weil die Vereinbarung anderes bestimmen kann. Für Urteile mit Frist nach § 409 ZPO rechnet `ZPO.Urteilsinhalt404.leistungsfristEndeOffen` beide Regeln (`zeitpunkt7_409_wie_frist`).
* **Genau 10 % (§ 8 Abs 3 Satz 3):** ‚nicht übersteigen‘: eine Änderung um genau 10 % bleibt unberücksichtigt (`anspruch8_schwelle`).
* **Gewünschte Leistung nicht angegeben (§ 12 Abs 1 Satz 2):** Ordnungsvorschrift ohne Rechtsfolge im Text (‚nicht geregelt‘, `wahlschuld12`).
* **‚solange‘ (§ 12 Abs 2) und ‚sobald‘ (§ 13):** als Grenze und frühester Zeitpunkt gelesen (siehe Annahmen).

## Befunde

Das Modul `Bewilligung7` bildet §§ 7, 8, 8a, 9, 10, 12, 13, 14 und 15 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Fristende am Feiertag (`zeitpunkt7_feiertag`, `faelligkeit7_beispiele`):** Leistungsfrist bis Dienstag, 8. 12. 2026: Bewilligung am 8. und 9. 12. `ausgeschlossen`, ab 10. 12. ‚nicht geregelt‘; Ende am Freitag, 25. 12.: Frist bis Montag, 28. 12. Fällig am Sonntag, 6. 12.: am 6. und 7. 12. `offen`. Eine Bewilligung vor Beginn der Frist ist zu früh.
* **Abgleich mit `ZPO.Urteilsinhalt404` (`zeitpunkt7_409`):** Leistungsfrist von 14 Tagen ab Wirksamkeit am 24. 11. 2026: die beiden Lesarten des § 409 ergeben den 7. oder den 9. 12.; die Bewilligung ist am 7. 12. `ausgeschlossen`, am 9. 12. `offen`, ab 10. 12. ‚nicht geregelt‘. Nach einem Rechtsmittel rechnet § 7 die Frist des § 409 wie jede andere Frist ab der Rechtskraft, soweit das Ende nach § 126 Abs 2 ZPO nicht außerhalb des Rahmens der materiellen Frist liegt (`zeitpunkt7_409_wie_frist`). Am Karfreitag, 3. 4. 2026, gehen beide auseinander, wenn er nicht mehr als notifiziert gilt: Die Frist des § 409 ist am 4. 4. noch `offen`.
* **Abgleich mit `ZPO.Raeumungsfrist573` (`zeitpunkt7_wie_573`):** Für alle Fristenden und Tage schließt § 7 Abs 2 Satz 1 genau dort aus, wo § 573 Abs 3 ZPO ausschließt, und ist genau dort `offen`; wo § 573 die Bewilligung gibt, sagt § 7 nichts.
* **Abgleich mit `UGB.Zahlungsverzug` (`zinsen8a_wie_456UGB`):** Ein Titel über Verzugszinsen von 9,2 Prozentpunkten über dem Basiszinssatz fällt für alle Basiszinssätze unter § 8a und ergibt denselben Zinssatz wie § 456 UGB.
* **Lesarten eines Zinstitels (`zinsen8a_lesarten`, RS0130051):** ‚8 % über dem Basiszinssatz‘ bei 3 %: 11 % (Prozentpunkte, § 8a) oder 3,24 % (erhöhter Basiszinssatz, § 8a sagt nichts).
* **Wertsicherung (`anspruch8_schwelle`, `abs3_mit_abs2_8`):** Erst eine Änderung über 10 % der bisher maßgebenden Indexzahl zählt; schleichende Änderungen sammeln sich bis zur Schwelle. Ist nichts Näheres bestimmt, gilt nach Abs 3 der Verbraucherpreisindex (`schluessel8`), und für alle vereinbarten Schlüssel und Wertungen entfällt der Urkundenbeweis nach Abs 2.
* **Übernahme aus `ZPO.Urteilsinhalt404`:** `abfindung12` verwendet `exekutionAufAbfindungsleistung` (RS0001415, § 410 ZPO) unmittelbar.
* **Hemmende Rechtsmittel (`teilexekution13_beispiele`):** Berufung und ordentliche Revision hemmen, die außerordentliche Revision und der gewöhnliche Rekurs nicht; nur im ersten Fall greift § 13.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ‚nur‘, ‚nicht … vor‘, ‚muss … bewiesen werden‘, ‚muss … vorausgehen‘ = notwendige Bedingung (unerfüllt `ausgeschlossen`, erfüllt ‚nicht geregelt‘); ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss).
* Tage als `KalenderTag`. Eine Frist von n Tagen ab einem Anfangspunkt endet n Tage danach (der Anfangstag zählt nicht, wie § 125 ZPO); die Leistungsfrist eines Urteils rechnet § 409 ZPO mit beiden Lesarten. Eine Bewilligung vor Beginn der Frist ist zu früh (kein `none`).
* ‚solange‘ (§ 12 Abs 2) ist die Grenze des Wahlrechts (danach `ausgeschlossen`); ‚sobald‘ (§ 13) nennt den frühesten Zeitpunkt (vorher `ausgeschlossen`), wie in `ZPO.Raeumungsfrist573.exekutionBewilligbar573`.
* § 367 Abs 2 gilt in beiden Sichten von `nachweisErforderlich8` als Sondernorm zu § 8 Abs 1 (RS0000269).
* Die Leistungsfrist eines Urteils nach § 409 ZPO hat einen feststehenden Anfangspunkt (Wirksamkeit oder Rechtskraft, vom Titelgericht bestätigt); § 7 Abs 2 Satz 2 verlangt dafür keinen Urkundenbeweis (`ohneKalender7`, `urkundenbeweis7_beispiele`).
* Ein Urteil nach § 10 ist eine öffentliche Urkunde und erbringt den Beweis nach § 7 Abs 2 oder § 9 (nicht eigens gerechnet).
* Bei § 9 ist vorausgesetzt, dass die Nachfolge nach Streitanhängigkeit eintrat (RS0000291); ihr Zeitpunkt ist keine Eingabe. § 8 Abs 2 betrifft nur Aufwertungen (RS0129773).
* Beträge in Cent, Indexzahlen in Zehnteln, Zinsen in Basispunkten; Ergebnisse abgerundet.
* Unmögliche Eingaben geben `none`: keine Wertsicherungsklausel, Index 0, Rechtskraft vor Wirksamkeit, weniger als zwei Leistungen oder mehr gewünschte als geschuldete (§ 12), weniger als zwei Ansprüche oder keiner oder alle angefochten (§ 13), weniger als zwei Exekutionsmittel (§ 14).

## Mutationstest

`tools/mutiere.py` mit `-j 1`, erster Lauf: 172 Mutanten, 139 gültig, 119 getötet, 20 überlebt, 33 ungültig. Danach getötet mit neuen Teilsätzen: `nachTatsache` mit `faelligkeitEingetreten7` statt `fristAbgelaufen7` (letzter Tag der Frist, `urkundenbeweis7_beispiele`), verneinte Eingaben in `bewilligung7` (§ 308a Abs 5 und Vorleistung, `urkundenbeweis7_beispiele`), Rundung in `zinssatz8a` (`zinsen8a_lesarten`), `false` für die erklärte Anstalt in `gemeinde15` (`gemeinde15_sichten`); die Bedingung ‚weniger als zwei Ansprüche‘ in `teilexekution13` war neben ‚keiner oder alle angefochten‘ überflüssig und ist entfernt.

Endlauf mit `-j 1`: 169 Mutanten, 136 gültig, 125 getötet, 11 überlebt, 33 ungültig. Alle Überlebenden sind gleichwertig:
* `Bestimmtheit7.alle` mit umgestellten Gliedern und `Bestimmtheit7.zusammen` mit vertauschten Argumenten (5): Kleene-‚und‘ und ‚oder‘ sind kommutativ.
* `urteil10` und `wahlschuld12` mit vertauschten Gliedern des Kleene-‚und‘; `bewilligung7` mit vertauschten Argumenten von `kombiniere` (symmetrisch).
* `zugUmZugBeide8` mit vertauschten Sichten: `beide7` ist symmetrisch.
* `abstand8` mit `<` statt `≤`: bei gleichen Zahlen ergeben beide Zweige 0.

Handmutanten für die Definitionen ohne gültigen Werkzeug-Mutanten (`fristAbgelaufen7`, `zeitpunkt7`, `verbindung7`, `erlag8`, `zinsen8a`, `nachweisBasiszinssatz8a`, `klage10`, `wahlrecht12`) und für `bewilligung7` (Kopien unter `~/scratch/eo/tmp-Bewilligung7/`): 20 Mutanten, alle getötet, unter anderem `fristAbgelaufen7` ohne Verneinung (`zeitpunkt7_feiertag`, `zeitpunkt7_wie_573`), `zeitpunkt7` mit `folgeWenn` oder `ausschlussWenn`, vertauschte Ausgänge in `verbindung7`, `zinsen8a`, `nachweisBasiszinssatz8a`, `klage10` und `wahlrecht12`, `erlag8` mit `notwendigeBedingung`, `bewilligung7` ohne `bestimmt7` oder ohne `urkundenbeweis7`.

Nachlauf nach dem Review (`-j 1 --def nachweisErforderlich8 --def zugUmZug8 --def schluessel8 --def abs4Titel7 --def stelle7 --def ohneKalender7`): 13 Mutanten, 12 gültig, 10 getötet, 2 überlebt, 1 ungültig. `zugUmZug8` mit vertauschten Argumenten von `kombiniere` ist gleichwertig (symmetrisch); `schluessel8` mit dem gesetzlichen Schlüssel statt dem Verbraucherpreisindex ist danach durch `wertsicherung8_beispiele` getötet. Handmutanten (Kopien unter `~/scratch/eo/fix1/hand/`), alle getötet: `nachweisErforderlich8` bei § 350 nach der Rechtsprechung und bei § 367 auf `ausgeschlossen` (`zugUmZug8_sichten`), `abs4Titel7` ohne Rückstandsausweis oder ohne Zahlungsauftrag über Abgaben (`stelle7_sichten`), `ohneKalender7` mit der Frist nach § 409 ZPO (`urkundenbeweis7_beispiele`).

**Nach der Angleichung der Frist des § 409 ZPO (22. Dezember 2026, `-j 1`, Issue #1176; die übrigen Zahlen sind der Stand davor):** `eingetreten7`: 17 Mutanten, 10 gültig, alle getötet, 7 ungültig.

## Nicht modelliert

* @nicht-modelliert p7/abs5/satz2: Anmerkung des RIS zum aufgehobenen Abs 6 (BGBl. I Nr. 86/2021); kein Normtext.

Als Eingabe statt gerechnet: die Exekutionsart nach §§ 350 und 367 (`Exekutionsart8`; die Paragraphen selbst rechnen `Buechereintragung350` und `Willenserklaerung367`) und ob ein Beweis nach § 10 urkundlich erbracht werden kann (`urteil10`). § 7 Abs 4 rechnet den Titel nach § 1 Z 13 über `Exekutionstitel1.Akt1` (`abs4Titel7`).

Nicht abgebildet sind die Verfahren über die Aufhebung der Bestätigung (Zwischenstreit, Bewertung), die Einstellung wegen Überdeckung (§ 41 Abs 2) über die Beschränkung nach § 14 hinaus, die Kosten verbindbarer Anträge und die übrigen als ‚nicht modelliert‘ eingeordneten Rechtssätze.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 8a, 9, 10, 12, 13, 14, 15 EO, OGH RS0001596, RS0000267, RS0001384, RS0001489, RS0000541, RS0000592 | `zeitpunkt7_feiertag`, `zeitpunkt7_409_wie_frist`, `zeitpunkt7_409_karfreitag`, `zeitpunkt7_wie_573`, `anspruch8_schwelle`, `zinsen8a_wie_456UGB`, `urteil10_sichten`, `gemeinde15_sichten`

namespace AustrianLawLean.EO.Bewilligung7

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung kombiniere)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht7 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Zwei Sichten zusammen: gleich, dann dieser Ausgang; sonst `offen`.
    * Keine Stelle des Gesetzes; Baustein. -/
def beide7 (a b : Ausgang) : Ausgang := if a = b then a else .offen

/-! ## Bestimmtheit des Exekutionstitels (§ 7 Abs 1) -/

/-- Was dem Exekutionstitel zu entnehmen ist (§ 7 Abs 1), je als Wertung. -/
structure Bestimmtheit7 where
  /-- Die Person des Berechtigten. -/
  berechtigter : Wertung
  /-- Die Person des Verpflichteten. -/
  verpflichteter : Wertung
  /-- Der Gegenstand der geschuldeten Leistung oder Unterlassung. -/
  gegenstand : Wertung
  /-- Ihre Art. -/
  art : Wertung
  /-- Ihr Umfang. -/
  umfang : Wertung
  /-- Ihre Zeit. -/
  zeit : Wertung
  deriving DecidableEq, Repr

/-- Alle sechs Angaben sind zu entnehmen (Kleene-‚und‘).
    * Keine Stelle des Gesetzes; Baustein zu § 7 Abs 1. -/
def Bestimmtheit7.alle (b : Bestimmtheit7) : Wertung :=
  Wertung.und b.berechtigter (Wertung.und b.verpflichteter
    (Wertung.und b.gegenstand (Wertung.und b.art (Wertung.und b.umfang b.zeit))))

/-- Titel im Zusammenhalt mit einer Entscheidung: jede Angabe ist dem einen oder der anderen zu entnehmen.
    * Keine Stelle des Gesetzes; Baustein zu § 7 Abs 1. -/
def Bestimmtheit7.zusammen (t e : Bestimmtheit7) : Bestimmtheit7 :=
  ⟨Wertung.oder t.berechtigter e.berechtigter, Wertung.oder t.verpflichteter e.verpflichteter,
   Wertung.oder t.gegenstand e.gegenstand, Wertung.oder t.art e.art,
   Wertung.oder t.umfang e.umfang, Wertung.oder t.zeit e.zeit⟩

/-- **§ 7 Abs 1:** Die Exekution darf ‚nur‘ bewilligt werden, wenn dem Exekutionstitel Berechtigter, Verpflichteter, Gegenstand, Art, Umfang und Zeit der geschuldeten Leistung oder Unterlassung zu entnehmen sind; im Fall des § 308a Abs 5 im Zusammenhalt mit einer Entscheidung nach § 292g. Notwendige Bedingung: fehlt eine Angabe, `ausgeschlossen`; sind alle zu entnehmen, ‚nicht geregelt‘ (Abs 1 gibt keinen Anspruch auf Bewilligung); `offen`, wenn es offen ist.
    * @key p7/abs1 -/
def bestimmt7 (fall308aAbs5 : Bool) (titel entscheidung292g : Bestimmtheit7) : Ausgang :=
  notwendigeBedingung (if fall308aAbs5 then (titel.zusammen entscheidung292g).alle else titel.alle)

/-! ## Fälligkeit, Leistungsfrist und Urkundenbeweis (§ 7 Abs 2) -/

/-- Offener Rahmen zwischen zwei Regeln der Verschiebung an freien Tagen: vom frühesten bis zum spätesten Ende.
    * Keine Stelle des Gesetzes; Baustein für Fristen, deren Verschiebung das Gesetz nicht regelt. -/
def rahmen7 (r1 r2 : Regel) (k : Fristkalender) (t : Tag) : Ende :=
  Ende.aus (min (r1.ende k t).frueh (r2.ende k t).frueh) (max (r1.ende k t).spaet (r2.ende k t).spaet)

/-- Wie der Exekutionstitel Fälligkeit oder Leistungsfrist bestimmt (§ 7 Abs 2). -/
inductive Termin7 where
  /-- Weder Fälligkeit noch Leistungsfrist: sofort vollstreckbar. -/
  | sofort
  /-- Fälligkeitstag durch Angabe eines Kalendertags. -/
  | faelligAm (tag : KalenderTag)
  /-- Ende der Leistungsfrist durch Angabe eines Kalendertags. -/
  | fristEndetAm (tag : KalenderTag)
  /-- Leistungsfrist von `tage` Tagen ab einem kalendermäßig feststehenden Anfangspunkt. -/
  | fristAb (anfang : KalenderTag) (tage : Nat)
  /-- Leistungsfrist eines Urteils nach § 409 ZPO (Tage ab Wirksamkeit oder Rechtskraft, `ZPO.Urteilsinhalt404`). -/
  | frist409 (keinRechtsmittelOderZurueckgenommen : Bool) (wirksamGewordenAm rechtskraftAm : KalenderTag) (tage : Nat)
  /-- Weder Kalendertag noch kalendermäßig feststehender Anfangspunkt: die Frist von `tage` Tagen läuft ab dem Tag `eintritt` der Tatsache. -/
  | nachTatsache (eintritt : KalenderTag) (tage : Nat)
  deriving DecidableEq

/-- Ist die Fälligkeit am Tag `tag` eingetreten? Vor dem frühesten Fälligkeitstag `nein`, nach dem spätesten `ja`, am Fälligkeitstag selbst `offen` (Wortlautfrage).
    * Keine Stelle des Gesetzes; Baustein zu § 7 Abs 2 Satz 1. -/
def faelligkeitEingetreten7 (e : Ende) (tag : Tag) : Wertung :=
  if tag < e.frueh then .nein else if e.spaet < tag then .ja else .offen

/-- Ist die Frist am Tag `tag` abgelaufen? Am letzten Tag der Frist noch nicht.
    * Keine Stelle des Gesetzes; Baustein zu § 7 Abs 2 Satz 1. -/
def fristAbgelaufen7 (e : Ende) (tag : Tag) : Wertung := Wertung.nicht (e.rechtzeitig tag)

/-- **§ 7 Abs 2 Satz 1 (Zeitpunkt):** Sind Fälligkeit und Ablauf der Leistungsfrist am Tag `tag` eingetreten? Ob sich ein Ende an einem Samstag, Sonntag oder Feiertag verschiebt, sagt § 7 nicht. Die Leistungsfrist ist eine materielle Frist (`Regel.zivilrecht`, § 903 Satz 3 ABGB mit Art 5 EuFrÜb): Ihr Ende rückt auf den nächsten Werktag, am Karfreitag bleibt das offen. Der Fälligkeitstag liegt im offenen Rahmen zwischen keiner Verschiebung und § 903 ABGB; die Frist nach § 409 ZPO rechnet `ZPO.Urteilsinhalt404.leistungsfristEndeOffen` (materiell und nach § 126 Abs 2 ZPO, am Karfreitag `offen`). Rechtskraft vor der Wirksamkeit (unmöglich): `none`.
    * @key p7/abs2/satz1 -/
def eingetreten7 (k : Fristkalender) (t : Termin7) (tag : KalenderTag) : Option Wertung :=
  match t with
  | .sofort => some .ja
  | .faelligAm f => some (faelligkeitEingetreten7 (rahmen7 .keine .abgb903 k f.val.toTag) tag.val.toTag)
  | .fristEndetAm e => some (fristAbgelaufen7 (Regel.zivilrecht.ende k e.val.toTag) tag.val.toTag)
  | .fristAb a n => some (fristAbgelaufen7 (Regel.zivilrecht.ende k (a.val.toTag + n)) tag.val.toTag)
  | .frist409 b w r n =>
    if r.val.toTag < w.val.toTag then none
    else some (fristAbgelaufen7 (ZPO.Urteilsinhalt404.leistungsfristEndeOffen k b w.val.toTag r.val.toTag n) tag.val.toTag)
  | .nachTatsache e n => some (fristAbgelaufen7 (Regel.zivilrecht.ende k (e.val.toTag + n)) tag.val.toTag)

/-- **§ 7 Abs 2 Satz 1:** Vor Eintritt der Fälligkeit und vor Ablauf der Leistungsfrist kann die Exekution nicht bewilligt werden: vorher `ausgeschlossen`, danach ‚nicht geregelt‘, im Rahmen `offen`. Eine Bewilligung vor Beginn der Frist ist zu früh (kein `none`).
    * @key p7/abs2/satz1 -/
def zeitpunkt7 (k : Fristkalender) (t : Termin7) (tag : KalenderTag) : Option Ausgang :=
  (eingetreten7 k t tag).map notwendigeBedingung

/-- Muss der Eintritt von Tatsachen urkundlich bewiesen werden? Bei einem Termin ohne Kalendertag und ohne kalendermäßig feststehenden Anfangspunkt (`Termin7.nachTatsache`). Die Leistungsfrist eines Urteils nach § 409 ZPO (`Termin7.frist409`) zählt nicht dazu (Annahme): Ihr Anfangspunkt, die Wirksamkeit oder Rechtskraft des Urteils, steht nach § 409 ZPO fest und wird vom Titelgericht mit der Bestätigung der Vollstreckbarkeit bestätigt; eine vom Berechtigten zu beweisende Tatsache ist er nicht.
    * Keine Stelle des Gesetzes; Baustein zu § 7 Abs 2 Satz 2. -/
def ohneKalender7 : Termin7 → Bool
  | .nachTatsache _ _ => true
  | _ => false

/-- **§ 7 Abs 2 Satz 2:** Ist der Termin weder durch einen Kalendertag noch durch einen kalendermäßig feststehenden Anfangspunkt bestimmt, oder hängt die Vollstreckbarkeit vom Eintritt einer vom Berechtigten zu beweisenden Tatsache ab (etwa einer Vorleistung), so muss der Eintritt durch öffentliche oder öffentlich beglaubigte Urkunden bewiesen werden: notwendige Bedingung (`urkunde`); sonst ‚nicht geregelt‘.
    * @key p7/abs2/satz2 -/
def urkundenbeweis7 (t : Termin7) (vollstreckbarkeitVonTatsache : Bool) (urkunde : Wertung) : Ausgang :=
  if ohneKalender7 t || vollstreckbarkeitVonTatsache then notwendigeBedingung urkunde else .nichtGeregelt

/-- **§ 7 Abs 1 und 2 zusammen:** Bestimmtheit, Zeitpunkt und Urkundenbeweis (alle drei notwendige Bedingungen). `none` wie `eingetreten7`.
    * @key p7/abs1
    * @key p7/abs2/satz1
    * @key p7/abs2/satz2 -/
def bewilligung7 (fall308aAbs5 : Bool) (titel entscheidung292g : Bestimmtheit7) (k : Fristkalender) (t : Termin7)
    (vollstreckbarkeitVonTatsache : Bool) (urkunde : Wertung) (tag : KalenderTag) : Option Ausgang :=
  (zeitpunkt7 k t tag).map fun z =>
    kombiniere (bestimmt7 fall308aAbs5 titel entscheidung292g) (kombiniere z (urkundenbeweis7 t vollstreckbarkeitVonTatsache urkunde))

/-! ## Aufhebung der Bestätigung der Vollstreckbarkeit (§ 7 Abs 3 bis 5) -/

/-- Wodurch das Verfahren über die Aufhebung eingeleitet wird (§ 7 Abs 3). -/
inductive Anstoss7 where
  | vonAmtsWegen
  | antragEinesBeteiligten
  | antragEinesAnderen
  deriving DecidableEq, Repr

/-- **§ 7 Abs 3 Satz 1:** Die gesetzwidrig oder irrtümlich erteilte Bestätigung ist von Amts wegen oder auf Antrag eines Beteiligten durch Beschluss aufzuheben (`besteht`, wenn sie gesetzwidrig oder irrtümlich erteilt ist); auf Antrag eines anderen sagt Abs 3 nichts.
    * @key p7/abs3/satz1 -/
def aufhebung7 (anstoss : Anstoss7) (gesetzwidrigOderIrrtuemlich : Wertung) : Ausgang :=
  if anstoss = .antragEinesAnderen then .nichtGeregelt else folgeWenn gesetzwidrigOderIrrtuemlich

/-- **§ 7 Abs 3 Satz 2:** Der Beschluss ist allen Beteiligten zuzustellen.
    * @key p7/abs3/satz2 -/
def zustellung7 (beteiligter : Bool) : Ausgang := if beteiligter then .besteht else .nichtGeregelt

/-- Der Exekutionstitel (§ 7 Abs 4). -/
inductive Titelart7 where
  /-- Ein Titel nach § 1 EO, als Akt nach `Exekutionstitel1.Akt1`. -/
  | nach1 (a : Exekutionstitel1.Akt1)
  /-- Ein Titel nach § 3 Abs 2 VVG. -/
  | vvg3abs2
  /-- Ein anderer Titel (nach anderen Gesetzen). -/
  | andere

/-- **§ 7 Abs 4 (Verweis auf § 1 Z 13):** Ist der Titel einer der in § 1 Z 13 oder in § 3 Abs 2 VVG angeführten? Für § 1 Z 13 gerechnet über die Konstruktoren von `Exekutionstitel1.Akt1`: Zahlungsaufträge über Abgaben und Rückstandsausweise.
    * @key p7/abs4 -/
def abs4Titel7 : Titelart7 → Bool
  | .nach1 (.zahlungsauftragAbgaben _) => true
  | .nach1 (.rueckstandsausweis _ _) => true
  | .vvg3abs2 => true
  | _ => false

/-- Eine Stelle, bei der ein Antrag angebracht wird. -/
inductive Stelle7 where
  | gericht (sprengel : Nat)
  | behoerde (nummer : Nat)
  deriving DecidableEq, Repr

/-- **§ 7 Abs 3 und 4 (je Sicht):** Ist die Stelle `bei` für die Aufhebung der Bestätigung zuständig? Bei Titeln nach § 1 Z 13 oder § 3 Abs 2 VVG (`abs4Titel7`) sind Anträge bei der Stelle anzubringen, von der der Titel ausgegangen ist (Abs 4, `besteht`); sonst hebt das Gericht auf, das die Bestätigung erteilt hat (Abs 3, `besteht`). Ein anderes Gericht nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** ist das Verfahren ‚nur dem Titelgerichte‘ zustehend (OGH RS0001596): `ausgeschlossen`.
    * @key p7/abs3/satz1
    * @key p7/abs4 -/
def stelle7 (s : Sicht7) (titel : Titelart7) (erteilendesGericht : Nat) (ausgangsstelle bei : Stelle7) : Ausgang :=
  if abs4Titel7 titel then (if bei = ausgangsstelle then .besteht else .nichtGeregelt)
  else if bei = .gericht erteilendesGericht then .besteht
  else match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .ausgeschlossen

/-- Ein Antrag, der mit dem Antrag auf Aufhebung verbunden wird (§ 7 Abs 5). -/
inductive Verbundantrag7 where
  /-- Auf Einstellung nach § 39 Z 9. -/
  | einstellung39Z9
  /-- Auf Aufschiebung nach § 42 Abs 2. -/
  | aufschiebung42Abs2
  /-- Ein anderer Antrag. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 7 Abs 5 Satz 1, erster Halbsatz:** Mit dem Antrag auf Aufhebung kann der Antrag auf Einstellung (§ 39 Z 9) oder Aufschiebung (§ 42 Abs 2) verbunden werden (`besteht`); andere nennt Abs 5 nicht.
    * @key p7/abs5/satz1 -/
def verbindung7 (a : Verbundantrag7) : Ausgang :=
  match a with
  | .anderer => .nichtGeregelt
  | _ => .besteht

/-- **§ 7 Abs 5 Satz 1, zweiter Halbsatz:** Ein verbundener Antrag, der nicht beim Exekutionsgericht gestellt wird, ist an dieses zur Erledigung zu leiten (`besteht`); sonst ‚nicht geregelt‘.
    * @key p7/abs5/satz1 -/
def weiterleitung7 (a : Verbundantrag7) (gestelltBei exekutionsgericht : Nat) : Ausgang :=
  if verbindung7 a = .besteht ∧ gestelltBei ≠ exekutionsgericht then .besteht else .nichtGeregelt

/-! ## Zug um Zug und Wertsicherung (§ 8) -/

/-- Die Exekution, die auf Grund eines Zug-um-Zug-Titels beantragt wird. -/
inductive Exekutionsart8 where
  /-- Nach § 350 (bücherliche Rechte). -/
  | buecherlich350
  /-- Nach § 367 (Abgabe einer Willenserklärung). -/
  | willenserklaerung367
  /-- Jede andere. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 8 Abs 1 Satz 1 (Erfordernis des Nachweises, je Sicht):** Ist die Bewilligung vom Nachweis abhängig, dass die Gegenleistung bewirkt oder sichergestellt ist? Der Satz verneint das ausdrücklich (‚ist … nicht abhängig‘): das Erfordernis ist `ausgeschlossen`, wie in `nachweisBasiszinssatz8a` (‚bedarf es nicht‘). Ausnahme in beiden Sichten: § 367 Abs 2 setzt die Zug-um-Zug-Leistung der Vorleistung gleich (OGH RS0000269), der Nachweis ist erforderlich (`besteht`). Nach der **Rechtsprechung** ist er auch bei § 350 erforderlich (OGH RS0000267: `besteht`).
    * @key p8/abs1/satz1 -/
def nachweisErforderlich8 (s : Sicht7) (art : Exekutionsart8) : Ausgang :=
  match art, s with
  | .willenserklaerung367, _ => .besteht
  | .buecherlich350, .rechtsprechung => .besteht
  | _, _ => .ausgeschlossen

/-- **§ 8 Abs 1 Satz 1 (Bewilligung, je Sicht):** Ist der Nachweis der Gegenleistung erforderlich (`nachweisErforderlich8`), ist er notwendige Bedingung der Bewilligung (ohne ihn `ausgeschlossen`); ist das Erfordernis `ausgeschlossen`, hindert sein Fehlen die Bewilligung nicht (‚nicht geregelt‘). Nach der **Rechtsprechung** muss die Gegenleistung außerdem im Titel bestimmt bezeichnet sein (OGH RS0002046, RS0002042; notwendige Bedingung).
    * @key p8/abs1/satz1 -/
def zugUmZug8 (s : Sicht7) (art : Exekutionsart8) (gegenleistungBestimmt nachweis : Wertung) : Ausgang :=
  let n : Ausgang := if nachweisErforderlich8 s art = .besteht then notwendigeBedingung nachweis else .nichtGeregelt
  match s with
  | .wortlaut => n
  | .rechtsprechung => kombiniere (notwendigeBedingung gegenleistungBestimmt) n

/-- **§ 8 Abs 1 Satz 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p8/abs1/satz1 -/
def zugUmZugBeide8 (art : Exekutionsart8) (gegenleistungBestimmt nachweis : Wertung) : Ausgang :=
  beide7 (zugUmZug8 .wortlaut art gegenleistungBestimmt nachweis) (zugUmZug8 .rechtsprechung art gegenleistungBestimmt nachweis)

/-- **§ 8 Abs 1 Satz 2:** Die Gegenleistung kann beim Exekutionsgericht erlegt werden, soweit sie zum gerichtlichen Erlag geeignet ist (`besteht`); sonst ‚nicht geregelt‘.
    * @key p8/abs1/satz2 -/
def erlag8 (geeignet : Wertung) : Ausgang := folgeWenn geeignet

/-- Auf Grund eines Zug-um-Zug-Titels kann der Verpflichtete zur Hereinbringung der Gegenleistung keine Exekution führen (OGH RS0000048: `ausgeschlossen`); sonst sagt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 8 Abs 1. -/
def exekutionWegenGegenleistung8 (durchDenVerpflichteten : Bool) : Ausgang :=
  if durchDenVerpflichteten then .ausgeschlossen else .nichtGeregelt

/-- Der Aufwertungsschlüssel einer Wertsicherungsklausel (§ 8 Abs 2 Z 2). -/
inductive Schluessel8 where
  /-- Ein von der Bundesanstalt Statistik Österreich verlautbarter Verbraucherpreisindex. -/
  | verbraucherpreisindex
  /-- Ein gesetzlich bestimmter Schlüssel. -/
  | gesetzlich
  /-- Ein anderer Schlüssel. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 8 Abs 2:** Die Exekution ist auch hinsichtlich des Anspruchs aus einer Wertsicherungsklausel zu bewilligen (`besteht`), wenn die Klausel an nicht mehr als eine veränderliche Größe anknüpft (Z 1) und der Aufwertungsschlüssel durch eine unbedenkliche Urkunde bewiesen wird (Z 2 Satz 1); der Beweis entfällt beim Verbraucherpreisindex und beim gesetzlich bestimmten Schlüssel (Z 2 Satz 2). Sonst sagt Abs 2 nichts (‚nicht geregelt‘; es bleibt § 7 Abs 1). Keine veränderliche Größe (keine Wertsicherungsklausel): `none`.
    * @key p8/abs2/satz1
    * @key p8/abs2/z1
    * @key p8/abs2/z2/satz1
    * @key p8/abs2/z2/satz2 -/
def wertsicherung8 (veraenderlicheGroessen : Nat) (schluessel : Schluessel8) (urkunde : Wertung) : Option Ausgang :=
  if veraenderlicheGroessen = 0 then none
  else if 1 < veraenderlicheGroessen then some .nichtGeregelt
  else some (if schluessel = .anderer then folgeWenn urkunde else .besteht)

/-- **§ 8 Abs 3 Satz 1 (Schlüssel):** Ist nach dem Titel ein Anspruch wertgesichert zu zahlen, ohne dass Näheres bestimmt ist (`naeheresBestimmt` falsch), gilt als Aufwertungsschlüssel der Verbraucherpreisindex; sonst der im Titel bestimmte Schlüssel (`vereinbart`).
    * @key p8/abs3/satz1 -/
def schluessel8 (naeheresBestimmt : Bool) (vereinbart : Schluessel8) : Schluessel8 :=
  if naeheresBestimmt then vereinbart else .verbraucherpreisindex

/-- Abstand zweier Indexzahlen.
    * Keine Stelle des Gesetzes; Baustein zu § 8 Abs 3. -/
def abstand8 (a b : Nat) : Nat := if a ≤ b then b - a else a - b

/-- **§ 8 Abs 3 Satz 3:** Die maßgebende Indexzahl nach einer Folge verlautbarter Indexzahlen: Eine Änderung wird erst berücksichtigt, wenn sie 10 % der bisher maßgebenden Indexzahl übersteigt; dann ist die neue Zahl maßgebend.
    * @key p8/abs3/satz3 -/
def massgebend8 (bisher : Nat) : List Nat → Nat
  | [] => bisher
  | i :: rest => massgebend8 (if bisher < abstand8 i bisher * 10 then i else bisher) rest

/-- **§ 8 Abs 3 Satz 1 bis 3:** Ist ein Anspruch wertgesichert zu zahlen, ohne dass Näheres bestimmt ist, gilt als Schlüssel der Verbraucherpreisindex für den Monat der Schaffung des Titels (basis); der Anspruch vermindert oder erhöht sich im Maß der Änderung gegenüber diesem Zeitpunkt (Satz 2), wobei nach Satz 3 nur Änderungen über 10 % zählen (`massgebend8`). Beträge in Cent, abgerundet. Basis 0 (kein Index): `none`.
    * @key p8/abs3/satz1
    * @key p8/abs3/satz2
    * @key p8/abs3/satz3 -/
def anspruch8 (betrag basis : Nat) (indexzahlen : List Nat) : Option Nat :=
  if basis = 0 then none else some (betrag * massgebend8 basis indexzahlen / basis)

/-! ## Variable Zinsen (§ 8a) -/

/-- Wie der Titel die Zinsen angibt (Basispunkte, 100 = ein Prozentpunkt). -/
inductive Zinsangabe8a where
  /-- Ein fester Zinssatz. -/
  | fest (bp : Int)
  /-- Eine bestimmte Zahl von Prozentpunkten über dem Basiszinssatz. -/
  | prozentpunkteUeberBasis (bp : Int)
  /-- Der um einen Prozentsatz erhöhte Basiszinssatz (Hundertstel Prozent). -/
  | erhoehterBasis (hundertstelProzent : Nat)
  deriving DecidableEq, Repr

/-- **§ 8a Satz 1:** Die Exekution ist bezüglich der Zinsen auch zu bewilligen, wenn der Zinssatz in Prozentpunkten über dem Basiszinssatz ausgedrückt wird (`besteht`); andere Angaben regelt § 8a nicht.
    * @key p8a/t1/satz1 -/
def zinsen8a (z : Zinsangabe8a) : Ausgang :=
  match z with
  | .prozentpunkteUeberBasis _ => .besteht
  | _ => .nichtGeregelt

/-- **§ 8a Satz 2:** Eines Nachweises des Basiszinssatzes bedarf es nicht: Das Erfordernis ist `ausgeschlossen`; sonst ‚nicht geregelt‘.
    * @key p8a/t1/satz2 -/
def nachweisBasiszinssatz8a (z : Zinsangabe8a) : Ausgang :=
  match z with
  | .prozentpunkteUeberBasis _ => .ausgeschlossen
  | _ => .nichtGeregelt

/-- Der Zinssatz in Basispunkten beim Basiszinssatz `basisBp` (abgerundet).
    * @key p8a/t1/satz1 -/
def zinssatz8a (z : Zinsangabe8a) (basisBp : Int) : Int :=
  match z with
  | .fest bp => bp
  | .prozentpunkteUeberBasis bp => basisBp + bp
  | .erhoehterBasis h => basisBp * (10000 + h) / 10000

/-- Lesarten eines Titels über Zinsen von ‚x % über dem Basiszinssatz‘ (x wie `auslegung8a`). -/
inductive Lesart8a where
  /-- x Prozentpunkte über dem Basiszinssatz. -/
  | prozentpunkte
  /-- Der um x % erhöhte Basiszinssatz. -/
  | erhoehterBasiszinssatz
  deriving DecidableEq, Repr

/-- Die Zinsangabe nach der Lesart (`x` in Hundertstel Prozent).
    * @key p8a/t1/satz1 -/
def auslegung8a (l : Lesart8a) (x : Nat) : Zinsangabe8a :=
  match l with
  | .prozentpunkte => .prozentpunkteUeberBasis x
  | .erhoehterBasiszinssatz => .erhoehterBasis x

/-! ## Rechtsnachfolge (§ 9) und Ergänzungsurteil (§ 10) -/

/-- Was der Antragsteller über den Übergang vorlegt (§ 9). -/
inductive Nachweis9 where
  /-- Öffentliche oder öffentlich beglaubigte Urkunden über die tatsächlichen und rechtlichen Voraussetzungen des Übergangs. -/
  | urkundenUeberDieVoraussetzungen
  /-- Nur eine öffentlich beglaubigte Erklärung des bisherigen Gläubigers, der Anspruch sei ‚übergegangen‘. -/
  | blosseErklaerung
  /-- Keine solche Urkunde. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 9 (je Sicht):** Für oder gegen eine andere als die im Titel bezeichnete Person kann die Exekution ‚nur soweit stattfinden‘, als der Übergang urkundlich bewiesen wird: notwendige Bedingung. Urkunden über die Voraussetzungen genügen (‚nicht geregelt‘), ohne Urkunde `ausgeschlossen`. Die bloße Erklärung des bisherigen Gläubigers: nach dem **Wortlaut** `offen`, nach der **Rechtsprechung** nicht genügend (OGH RS0000290: `ausgeschlossen`). Für die im Titel bezeichnete Person sagt § 9 nichts.
    * @key p9/t1 -/
def dritte9 (s : Sicht7) (imTitelBezeichnet : Bool) (n : Nachweis9) : Ausgang :=
  if imTitelBezeichnet then .nichtGeregelt
  else notwendigeBedingung (match n with
    | .urkundenUeberDieVoraussetzungen => .ja
    | .keiner => .nein
    | .blosseErklaerung => match s with
      | .wortlaut => .offen
      | .rechtsprechung => .nein)

/-- Der urkundliche Beweis, der nicht erbracht werden kann (§ 10). -/
inductive Beweis10 where
  /-- Nach § 7 Abs 1 (Bestimmtheit). -/
  | p7abs1
  /-- Nach § 7 Abs 2 (Fälligkeit, Tatsachen). -/
  | p7abs2
  /-- Nach § 8 Abs 2 (Aufwertungsschlüssel). -/
  | p8abs2
  /-- Nach § 9 (Rechtsnachfolge). -/
  | p9
  deriving DecidableEq, Repr

/-- **§ 10 (je Sicht):** Erfasst § 10 den Beweis? Nach dem **Wortlaut** alle vier. Nach der **Rechtsprechung** ‚nur‘ § 7 Abs 2 und § 9 (OGH RS0001384); ein unbestimmter Titel ist nicht nach § 10 zu ergänzen, sondern erst zu schaffen (OGH RS0000562): § 7 Abs 1 `nein`. § 8 Abs 2 `offen`: RS0001384 stammt aus 1977 und nennt ihn nicht.
    * @key p10/t1 -/
def erfasst10 (s : Sicht7) (b : Beweis10) : Wertung :=
  match s, b with
  | .wortlaut, _ => .ja
  | .rechtsprechung, .p7abs1 => .nein
  | .rechtsprechung, .p8abs2 => .offen
  | .rechtsprechung, _ => .ja

/-- **§ 10 (Klage, je Sicht):** Ist die Klage auf ein Urteil nach § 10 der Weg? `besteht`, wenn § 10 den Beweis erfasst; sonst nach der Rechtsprechung `ausgeschlossen` (RS0001384 ‚nur‘).
    * @key p10/t1 -/
def klage10 (s : Sicht7) (b : Beweis10) : Ausgang :=
  match erfasst10 s b with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 10 (Bewilligung, je Sicht):** Kann der Beweis nicht urkundlich erbracht werden und erfasst § 10 ihn, muss der Bewilligung oder Fortführung die Erwirkung eines Urteils vorausgehen: notwendige Bedingung (`urteilErwirkt`). Ist der Beweis urkundlich erbringbar, sagt § 10 nichts.
    * @key p10/t1 -/
def urteil10 (s : Sicht7) (b : Beweis10) (urkundlichErbringbar urteilErwirkt : Wertung) : Ausgang :=
  match Wertung.und (erfasst10 s b) (Wertung.nicht urkundlichErbringbar) with
  | .ja => notwendigeBedingung urteilErwirkt
  | .nein => .nichtGeregelt
  | .offen => beide7 (notwendigeBedingung urteilErwirkt) .nichtGeregelt

/-! ## Wahlschuld (§ 12) -/

/-- **§ 12 Abs 1 (je Sicht):** Steht dem Verpflichteten die Wahl zwischen `anzahlLeistungen` Leistungen zu, kann der Gläubiger nach fruchtlosem Ablauf der Leistungsfrist (`eingetreten7`, ohne Leistung) die Exekution zur Bewirkung einer dieser Leistungen beantragen (`besteht`). Die gewünschte Leistung ist im Antrag anzugeben (Satz 2, Ordnungsvorschrift: `gewuenscht` 0 heißt keine angegeben, ‚nicht geregelt‘). Mehrere gewünschte Leistungen: nach dem **Wortlaut** ‚nicht geregelt‘, nach der **Rechtsprechung** ‚nur zur Bewirkung einer‘ (OGH RS0001489): `ausgeschlossen`. Unmöglich (weniger als zwei Leistungen, mehr gewünscht als geschuldet, `none` aus `eingetreten7`): `none`.
    * @key p12/abs1/satz1
    * @key p12/abs1/satz2 -/
def wahlschuld12 (s : Sicht7) (k : Fristkalender) (t : Termin7) (tag : KalenderTag) (geleistet : Wertung)
    (anzahlLeistungen gewuenscht : Nat) : Option Ausgang :=
  if anzahlLeistungen < 2 ∨ anzahlLeistungen < gewuenscht then none
  else (eingetreten7 k t tag).map fun e =>
    if gewuenscht = 0 then .nichtGeregelt
    else if gewuenscht = 1 then folgeWenn (Wertung.und e (Wertung.nicht geleistet))
    else match s with
      | .wortlaut => .nichtGeregelt
      | .rechtsprechung => .ausgeschlossen

/-- Wie der Verpflichtete sein Wahlrecht ausübt (§ 12 Abs 2). -/
inductive Ausuebung12 where
  /-- Durch Erfüllung der gewählten Leistung. -/
  | erfuellung
  /-- Durch bloße Erklärung. -/
  | erklaerung
  deriving DecidableEq, Repr

/-- **§ 12 Abs 2 (je Sicht):** Der Verpflichtete kann sein Wahlrecht ausüben, solange der Gläubiger die von ihm gewählte Leistung weder ganz noch zum Teil empfangen hat (`besteht`); danach `ausgeschlossen` (Annahme: ‚solange‘ nennt die Grenze). Nach der **Rechtsprechung** nur durch wirkliche Erfüllung (OGH RS0000537, 1953): die bloße Erklärung `ausgeschlossen`; der **Wortlaut** nennt keine Form.
    * @key p12/abs2 -/
def wahlrecht12 (s : Sicht7) (empfangen : Wertung) (a : Ausuebung12) : Ausgang :=
  match empfangen with
  | .ja => .ausgeschlossen
  | .offen => .offen
  | .nein =>
    match a, s with
    | .erklaerung, .rechtsprechung => .ausgeschlossen
    | _, _ => .besteht

/-- Zur Hereinbringung einer Abfindungsleistung auf Grund einer Alternativermächtigung darf die Exekution nicht bewilligt werden (OGH RS0001415: `ausgeschlossen`); bei einer Wahlschuld gilt § 12. Das Ergebnis übernimmt das Modul aus `ZPO.Urteilsinhalt404.exekutionAufAbfindungsleistung` (derselbe Rechtssatz zu § 410 ZPO).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 12. -/
def abfindung12 (alternativermaechtigung : Bool) : Ausgang :=
  if alternativermaechtigung then ZPO.Urteilsinhalt404.exekutionAufAbfindungsleistung else .nichtGeregelt

/-! ## Teilvollstreckbarkeit (§ 13) -/

/-- Das gegen einzelne Ansprüche erhobene Rechtsmittel (§ 13). -/
inductive Rechtsmittel13 where
  /-- Berufung (§ 466 ZPO). -/
  | berufung (rechtzeitig zulaessig rechtsmittelverzichtErklaert : Bool)
  /-- Revision (§ 505 ZPO). -/
  | revision (art : ZPO.Revisionserhebung505.Revisionsart505) (rechtzeitig : Bool)
  /-- Rekurs (§ 524 ZPO). -/
  | rekurs (strafverfuegungImInstanzenzugAnfechtbar gesetzBestimmtAnderes : Bool)
  deriving DecidableEq

/-- Hemmt das Rechtsmittel die Exekution? Gerechnet mit `ZPO.Berufung461.hemmungDerRechtskraft`, `ZPO.Revisionserhebung505.hemmungNachWortlaut` (Vollstreckbarkeit) und `ZPO.Rekursverfahren521.aufschiebendeWirkung524`.
    * @key p13/t1 -/
def hemmend13 : Rechtsmittel13 → Ausgang
  | .berufung r z v => ZPO.Berufung461.hemmungDerRechtskraft .angefochten r z v
  | .revision a r => (ZPO.Revisionserhebung505.hemmungNachWortlaut a r).vollstreckbarkeit
  | .rekurs st g => ZPO.Rekursverfahren521.aufschiebendeWirkung524 st g

/-- Der nicht angefochtene Teil der Entscheidung (§ 13). -/
inductive Teil13 where
  /-- Ein Anspruch in der Hauptsache. -/
  | anspruch
  /-- Die Kostenentscheidung. -/
  | kosten
  deriving DecidableEq, Repr

/-- **§ 13 (je Sicht):** Sind in einer Entscheidung mehrere Ansprüche zuerkannt und wurde nur gegen einzelne ein die Exekution hemmendes Rechtsmittel erhoben, kann für die übrigen, unabhängigen Ansprüche die Exekution bewilligt werden (`besteht`), sobald die Entscheidung über sie rechtskräftig ist (vorher `ausgeschlossen`, Annahme wie `ZPO.Raeumungsfrist573.exekutionBewilligbar573`: ‚sobald‘ nennt den frühesten Zeitpunkt). Hemmt das Rechtsmittel nicht, sagt § 13 nichts. Nach der **Rechtsprechung** nie für die Kostenentscheidung (OGH RS0000541: `ausgeschlossen`); nach dem Wortlaut entscheidet die Eingabe `unabhaengig`. Unmöglich (keiner oder alle angefochten, damit auch weniger als zwei Ansprüche): `none`.
    * @key p13/t1 -/
def teilexekution13 (s : Sicht7) (rm : Rechtsmittel13) (ansprueche angefochten : Nat) (teil : Teil13)
    (unabhaengig rechtskraeftig : Wertung) : Option Ausgang :=
  if angefochten = 0 ∨ ansprueche ≤ angefochten then none
  else if hemmend13 rm ≠ .besteht then some .nichtGeregelt
  else if s = .rechtsprechung ∧ teil = .kosten then some .ausgeschlossen
  else
    let r : Ausgang := match rechtskraeftig with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen
    some (match unabhaengig with
      | .ja => r
      | .nein => .nichtGeregelt
      | .offen => beide7 r .nichtGeregelt)

/-! ## Mehrere Exekutionsmittel (§ 14) -/

/-- **§ 14, erster Halbsatz:** Die gleichzeitige Anwendung mehrerer Exekutionsmittel ist gestattet (`besteht`). Weniger als zwei: `none`.
    * @key p14/t1 -/
def gleichzeitig14 (exekutionsmittel : Nat) : Option Ausgang :=
  if exekutionsmittel < 2 then none else some .besteht

/-- **§ 14, zweiter Halbsatz (je Sicht):** Die Bewilligung kann auf einzelne Exekutionsmittel beschränkt werden, wenn aus dem Antrag offenbar erhellt, dass sie zur Befriedigung hinreichen (`besteht`). Der **Wortlaut** sagt sonst nichts (kein Umkehrschluss). Nach der **Rechtsprechung** ‚nur dann‘ (OGH RS0000569): sonst `ausgeschlossen`; und keine Beschränkung auf die zwangsweise Pfandrechtsbegründung neben einer Exekution auf Geldforderungen (OGH RS0107707).
    * @key p14/t1 -/
def beschraenkung14 (s : Sicht7) (offenbarHinreichend : Wertung) (nurPfandrechtsbegruendungNebenForderungsexekution : Bool) : Ausgang :=
  match s with
  | .wortlaut => folgeWenn offenbarHinreichend
  | .rechtsprechung =>
    if nurPfandrechtsbegruendungNebenForderungsexekution then .ausgeschlossen
    else match offenbarHinreichend with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen

/-! ## Gemeinden und öffentliche Anstalten (§ 15) -/

/-- Die verpflichtete Partei (§ 15). -/
inductive Verpflichteter15 where
  | gemeinde
  /-- Eine durch Ausspruch einer Verwaltungsbehörde als öffentlich und gemeinnützig erklärte Anstalt. -/
  | erklaerteAnstalt
  /-- Der Rechtsträger, der solche Anstalten ohne eigene Rechtspersönlichkeit führt. -/
  | rechtstraegerDerAnstalt
  | andere
  deriving DecidableEq, Repr

/-- Die Erklärung der Verwaltungsbehörde über den Vermögensbestandteil (§ 15 Satz 2). -/
inductive Erklaerung15 where
  /-- Ohne Beeinträchtigung der öffentlichen Interessen verwendbar. -/
  | verwendbar
  /-- Nicht verwendbar. -/
  | nichtVerwendbar
  /-- Noch nicht abgegeben. -/
  | ausstehend
  deriving DecidableEq, Repr

/-- **§ 15 Satz 1 (je Sicht):** Gegen eine Gemeinde oder eine erklärte Anstalt kann die Exekution wegen Geldforderungen, außer zur Verwirklichung eines vertragsmäßigen Pfandrechts, ‚nur‘ auf Vermögensbestandteile bewilligt werden, die ohne Beeinträchtigung der öffentlichen Interessen verwendet werden können: notwendige Bedingung; vor der Erklärung nach dem **Wortlaut** `offen`. Nach der **Rechtsprechung** ist das Vermögen bis zur Erklärung der Exekution entzogen (OGH RS0000592: `ausgeschlossen`), eine zwangsweise Pfandrechtsbegründung kann aber schon vorher bewilligt werden (OGH RS0000581: `besteht`); der Schutz gilt auch für den Rechtsträger der Anstalt (OGH RS0000589). Sonst sagt § 15 nichts.
    * @key p15/t1/satz1 -/
def gemeinde15 (s : Sicht7) (v : Verpflichteter15) (geldforderung vertragsmaessigesPfandrecht pfandrechtsbegruendung : Bool)
    (e : Erklaerung15) : Ausgang :=
  let erfasst : Bool := match v, s with
    | .gemeinde, _ => true
    | .erklaerteAnstalt, _ => true
    | .rechtstraegerDerAnstalt, .rechtsprechung => true
    | _, _ => false
  if !erfasst || !geldforderung || vertragsmaessigesPfandrecht then .nichtGeregelt
  else match e, s with
    | .verwendbar, _ => .nichtGeregelt
    | .nichtVerwendbar, _ => .ausgeschlossen
    | .ausstehend, .wortlaut => .offen
    | .ausstehend, .rechtsprechung => if pfandrechtsbegruendung then .besteht else .ausgeschlossen

/-- Wer die Erklärung abgibt (§ 15 Satz 2). -/
inductive Stelle15 where
  | verwaltungsbehoerde
  | exekutionsgericht
  | andere
  deriving DecidableEq, Repr

/-- **§ 15 Satz 2:** Zur Abgabe der Erklärung sind die staatlichen Verwaltungsbehörden berufen (`besteht`); andere nennt Satz 2 nicht.
    * @key p15/t1/satz2 -/
def erklaerung15 (st : Stelle15) : Ausgang := if st = .verwaltungsbehoerde then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 7 Abs 1:** Alle Angaben im Titel: ‚nicht geregelt‘; fehlt der Umfang: `ausgeschlossen`; im Fall des § 308a Abs 5 ergänzt die Entscheidung nach § 292g den Umfang; ist die Zeit offen: `offen`. -/
theorem bestimmt7_beispiele :
    bestimmt7 false ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ = .nichtGeregelt ∧
    bestimmt7 false ⟨.ja, .ja, .ja, .ja, .nein, .ja⟩ ⟨.nein, .nein, .nein, .nein, .ja, .nein⟩ = .ausgeschlossen ∧
    bestimmt7 true ⟨.ja, .ja, .ja, .ja, .nein, .ja⟩ ⟨.nein, .nein, .nein, .nein, .ja, .nein⟩ = .nichtGeregelt ∧
    bestimmt7 true ⟨.ja, .ja, .ja, .ja, .nein, .ja⟩ ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ = .ausgeschlossen ∧
    bestimmt7 false ⟨.ja, .ja, .ja, .ja, .ja, .offen⟩ ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ = .offen := by decide

/-- **§ 7 Abs 2 Satz 1, Ende am Feiertag:** Leistungsfrist endet laut Titel am Dienstag, 8. 12. 2026 (Feiertag): Bewilligung am 8. 12. `ausgeschlossen`, ebenso am 9. 12. (das Ende rückt auf diesen Tag), ab 10. 12. ‚nicht geregelt‘. Ende am Freitag, 25. 12. 2026: Die Frist läuft bis Montag, 28. 12.; ebenso bei einer Frist ab einem Tag oder einer Tatsache. -/
theorem zeitpunkt7_feiertag :
    zeitpunkt7 kalender2026 (.fristEndetAm (kt 2026 12 8)) (kt 2026 12 8) = some .ausgeschlossen ∧
    zeitpunkt7 kalender2026 (.fristEndetAm (kt 2026 12 8)) (kt 2026 12 9) = some .ausgeschlossen ∧
    zeitpunkt7 kalender2026 (.fristEndetAm (kt 2026 12 8)) (kt 2026 12 10) = some .nichtGeregelt ∧
    zeitpunkt7 kalender2026 (.fristEndetAm (kt 2026 12 25)) (kt 2026 12 28) = some .ausgeschlossen ∧
    zeitpunkt7 kalender2026 (.fristEndetAm (kt 2026 12 25)) (kt 2026 12 29) = some .nichtGeregelt ∧
    zeitpunkt7 kalender2026 (.fristAb (kt 2026 11 24) 14) (kt 2026 12 8) = some .ausgeschlossen ∧
    zeitpunkt7 kalender2026 (.fristAb (kt 2026 11 24) 14) (kt 2026 12 9) = some .ausgeschlossen ∧
    zeitpunkt7 kalender2026 (.nachTatsache (kt 2026 11 24) 14) (kt 2026 12 9) = some .ausgeschlossen ∧
    zeitpunkt7 kalender2026 (.fristAb (kt 2026 11 24) 14) (kt 2026 11 1) = some .ausgeschlossen := by decide

/-- **§ 7 Abs 2 Satz 1, Ende am Werktag:** 14 Tage ab dem 1. 12. 2026 und eine Frist bis zum Dienstag, 15. 12. 2026: am 15. 12. `ausgeschlossen`, am 16. 12. ‚nicht geregelt‘. -/
theorem zeitpunkt7_werktag :
    ∀ t ∈ [Termin7.fristEndetAm (kt 2026 12 15), .fristAb (kt 2026 12 1) 14, .nachTatsache (kt 2026 12 1) 14],
      zeitpunkt7 kalender2026 t (kt 2026 12 15) = some .ausgeschlossen ∧
      zeitpunkt7 kalender2026 t (kt 2026 12 16) = some .nichtGeregelt := by decide

/-- **§ 7 Abs 2 Satz 1, Ende am Karfreitag:** Die Leistungsfrist endet am 3. 4. 2026: am 3. 4. `ausgeschlossen`, am Dienstag nach Ostern, 7. 4., `offen` (ob der Karfreitag im Zivilrecht als freier Tag zählt), ab 8. 4. ‚nicht geregelt‘. -/
theorem zeitpunkt7_karfreitag :
    ∀ t ∈ [Termin7.fristEndetAm (kt 2026 4 3), .fristAb (kt 2026 3 20) 14, .nachTatsache (kt 2026 3 20) 14],
      zeitpunkt7 kalender2026 t (kt 2026 4 3) = some .ausgeschlossen ∧
      zeitpunkt7 kalender2026 t (kt 2026 4 7) = some .offen ∧
      zeitpunkt7 kalender2026 t (kt 2026 4 8) = some .nichtGeregelt := by decide

/-- **§ 7 Abs 2 Satz 1, Fälligkeitstag:** Fällig am Sonntag, 6. 12. 2026: am 5. 12. `ausgeschlossen`, vom 6. bis zum 7. 12. `offen` (der Fälligkeitstag selbst und die Verschiebung nach § 903 ABGB), ab 8. 12. ‚nicht geregelt‘. Ohne Termin sofort ‚nicht geregelt‘. -/
theorem faelligkeit7_beispiele :
    zeitpunkt7 kalender2026 (.faelligAm (kt 2026 12 6)) (kt 2026 12 5) = some .ausgeschlossen ∧
    zeitpunkt7 kalender2026 (.faelligAm (kt 2026 12 6)) (kt 2026 12 6) = some .offen ∧
    zeitpunkt7 kalender2026 (.faelligAm (kt 2026 12 6)) (kt 2026 12 7) = some .offen ∧
    zeitpunkt7 kalender2026 (.faelligAm (kt 2026 12 6)) (kt 2026 12 8) = some .nichtGeregelt ∧
    zeitpunkt7 kalender2026 .sofort (kt 2026 12 8) = some .nichtGeregelt := by decide

/-- **§ 7 Abs 2 mit § 409 ZPO:** Urteil wirksam am 24. 11. 2026, kein Rechtsmittel, 14 Tage: Die Frist endet nach den Lesarten des § 409 am 7. 12. (Wirksamkeitstag zählt mit) oder am 9. 12. (zählt nicht; rechnerisch am 8. 12., einem Feiertag): am 7. 12. `ausgeschlossen`, am 9. 12. `offen`, ab 10. 12. ‚nicht geregelt‘. Rechtskraft vor der Wirksamkeit: `none`. -/
theorem zeitpunkt7_409 :
    zeitpunkt7 kalender2026 (.frist409 true (kt 2026 11 24) (kt 2026 11 24) 14) (kt 2026 12 7) = some .ausgeschlossen ∧
    zeitpunkt7 kalender2026 (.frist409 true (kt 2026 11 24) (kt 2026 11 24) 14) (kt 2026 12 9) = some .offen ∧
    zeitpunkt7 kalender2026 (.frist409 true (kt 2026 11 24) (kt 2026 11 24) 14) (kt 2026 12 10) = some .nichtGeregelt ∧
    zeitpunkt7 kalender2026 (.frist409 false (kt 2026 11 24) (kt 2026 11 20) 14) (kt 2026 12 10) = none := by decide

/-- **§ 7 Abs 2 mit § 409 ZPO, nach einem Rechtsmittel:** Die Leistungsfrist des Urteils rechnet wie jede andere Frist ab dem Tag der Rechtskraft (`Termin7.fristAb`), für jeden Kalender, jede Dauer und jeden Tag, sofern das Ende nach § 126 Abs 2 ZPO im Rahmen des Endes als materielle Frist liegt (`h2`). Außerhalb davon bleibt die Leistungsfrist wegen der nicht entschiedenen Einordnung `offen` (`zeitpunkt7_409_karfreitag`). -/
theorem zeitpunkt7_409_wie_frist (k : Fristkalender) (w r tag : KalenderTag) (n : Nat) (h : ¬ r.val.toTag < w.val.toTag)
    (h2 : (Regel.zivilrecht.ende k (r.val.toTag + n)).frueh ≤ (Regel.zpo126.ende k (r.val.toTag + n)).frueh ∧
      (Regel.zpo126.ende k (r.val.toTag + n)).spaet ≤ (Regel.zivilrecht.ende k (r.val.toTag + n)).spaet) :
    zeitpunkt7 k (.frist409 false w r n) tag = zeitpunkt7 k (.fristAb r n) tag := by
  have e : ZPO.Urteilsinhalt404.leistungsfristEndeOffen k false w.val.toTag r.val.toTag n = Regel.zivilrecht.ende k (r.val.toTag + n) := by
    rw [ZPO.Urteilsinhalt404.leistungsfristEndeOffen_rechtsmittel, ZPO.Urteilsinhalt404.endeBeiderRegeln409,
      Nat.min_eq_left h2.1, Nat.max_eq_left h2.2]
    simp only [Regel.ende]
    cases k.karfreitagNotifiziert <;>
      first
      | (simp only [Grundlagen.Fristende.aus_frueh, Grundlagen.Fristende.aus_spaet]; done)
      | simp [Ende.frueh, Ende.spaet, Ende.aus]
  simp only [zeitpunkt7, eingetreten7, ite_eq_right h, e]

/-- **§ 7 Abs 2 mit § 409 ZPO, Ende am Karfreitag:** Gilt der Karfreitag nicht mehr als notifiziert, ist eine gewöhnliche materielle Frist ab der Rechtskraft am 20. 3. 2026 am 4. 4. abgelaufen; die Leistungsfrist des Urteils ist es nur nach der materiellen Einordnung, nicht nach § 126 Abs 2 ZPO, also `offen`. -/
theorem zeitpunkt7_409_karfreitag :
    zeitpunkt7 (Grundlagen.Fristende.kalender2026Mit .nein) (.fristAb (kt 2026 3 20) 14) (kt 2026 4 4) = some .nichtGeregelt ∧
    zeitpunkt7 (Grundlagen.Fristende.kalender2026Mit .nein) (.frist409 false (kt 2026 3 2) (kt 2026 3 20) 14) (kt 2026 4 4) = some .offen := by decide

/-- **Abgleich mit `ZPO.Raeumungsfrist573` (für alle Fristenden und Tage):** Bei rechtskräftigem Titel ist die Bewilligung nach § 7 Abs 2 Satz 1 genau dann `ausgeschlossen` oder `offen`, wenn sie es nach § 573 Abs 3 ZPO ist; wo § 573 sie gibt (`besteht`), sagt § 7 nichts. -/
theorem zeitpunkt7_wie_573 (e : Ende) (tag : Tag) :
    (notwendigeBedingung (fristAbgelaufen7 e tag) = .ausgeschlossen ↔ ZPO.Raeumungsfrist573.exekutionBewilligbar573 true e tag = .ausgeschlossen) ∧
    (notwendigeBedingung (fristAbgelaufen7 e tag) = .offen ↔ ZPO.Raeumungsfrist573.exekutionBewilligbar573 true e tag = .offen) ∧
    (notwendigeBedingung (fristAbgelaufen7 e tag) = .nichtGeregelt ↔ ZPO.Raeumungsfrist573.exekutionBewilligbar573 true e tag = .besteht) := by
  cases h : e.rechtzeitig tag <;>
    simp [fristAbgelaufen7, ZPO.Raeumungsfrist573.exekutionBewilligbar573, h, notwendigeBedingung, Wertung.nicht]

/-- **§ 7 Abs 2 Satz 2:** Frist ab einer Tatsache oder Vollstreckbarkeit abhängig von einer Vorleistung: ohne Urkunde `ausgeschlossen`; mit Urkunde ‚nicht geregelt‘; bei kalendermäßig bestimmtem Termin oder einer Leistungsfrist nach § 409 ZPO ohne Bedingung keine Urkunde nötig. Zusammen: Frist ab der Übergabe am 24. 11. 2026, 14 Tage, Bewilligung am 10. 12. mit Urkunde ‚nicht geregelt‘, ohne `ausgeschlossen`; am letzten Tag der Frist (8. 12.) `ausgeschlossen`. Im Fall des § 308a Abs 5 ergänzt die Entscheidung nach § 292g den Titel; bei einer Vorleistung ohne Urkunde `ausgeschlossen`. -/
theorem urkundenbeweis7_beispiele :
    urkundenbeweis7 (.nachTatsache (kt 2026 11 24) 14) false .nein = .ausgeschlossen ∧
    urkundenbeweis7 (.nachTatsache (kt 2026 11 24) 14) false .ja = .nichtGeregelt ∧
    urkundenbeweis7 (.fristEndetAm (kt 2026 12 8)) true .nein = .ausgeschlossen ∧
    urkundenbeweis7 (.fristEndetAm (kt 2026 12 8)) false .nein = .nichtGeregelt ∧
    urkundenbeweis7 (.frist409 true (kt 2026 11 24) (kt 2026 11 24) 14) false .nein = .nichtGeregelt ∧
    urkundenbeweis7 (.frist409 true (kt 2026 11 24) (kt 2026 11 24) 14) true .nein = .ausgeschlossen ∧
    bewilligung7 false ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ kalender2026
      (.nachTatsache (kt 2026 11 24) 14) false .ja (kt 2026 12 10) = some .nichtGeregelt ∧
    bewilligung7 false ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ kalender2026
      (.nachTatsache (kt 2026 11 24) 14) false .nein (kt 2026 12 10) = some .ausgeschlossen ∧
    bewilligung7 false ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ kalender2026
      (.nachTatsache (kt 2026 11 24) 14) false .ja (kt 2026 12 7) = some .ausgeschlossen ∧
    zeitpunkt7 kalender2026 (.nachTatsache (kt 2026 11 24) 14) (kt 2026 12 8) = some .ausgeschlossen ∧
    bewilligung7 true ⟨.ja, .ja, .ja, .ja, .nein, .ja⟩ ⟨.nein, .nein, .nein, .nein, .ja, .nein⟩ kalender2026
      .sofort false .nein (kt 2026 12 10) = some .nichtGeregelt ∧
    bewilligung7 false ⟨.ja, .ja, .ja, .ja, .nein, .ja⟩ ⟨.nein, .nein, .nein, .nein, .ja, .nein⟩ kalender2026
      .sofort false .nein (kt 2026 12 10) = some .ausgeschlossen ∧
    bewilligung7 false ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ kalender2026
      (.fristEndetAm (kt 2026 12 8)) true .nein (kt 2026 12 10) = some .ausgeschlossen := by decide

/-- **§ 7 Abs 3 bis 5:** Aufhebung von Amts wegen oder auf Antrag eines Beteiligten; Zustellung an Beteiligte; Verbindung mit Einstellungs- oder Aufschiebungsantrag und Weiterleitung an das Exekutionsgericht. -/
theorem aufhebung7_beispiele :
    aufhebung7 .vonAmtsWegen .ja = .besteht ∧ aufhebung7 .antragEinesBeteiligten .ja = .besteht ∧
    aufhebung7 .antragEinesBeteiligten .nein = .nichtGeregelt ∧ aufhebung7 .antragEinesAnderen .ja = .nichtGeregelt ∧
    zustellung7 true = .besteht ∧ zustellung7 false = .nichtGeregelt ∧
    verbindung7 .einstellung39Z9 = .besteht ∧ verbindung7 .aufschiebung42Abs2 = .besteht ∧ verbindung7 .anderer = .nichtGeregelt ∧
    weiterleitung7 .einstellung39Z9 3 5 = .besteht ∧ weiterleitung7 .einstellung39Z9 5 5 = .nichtGeregelt ∧
    weiterleitung7 .anderer 3 5 = .nichtGeregelt := by decide

/-- **Spannung (§ 7 Abs 3 und 4, OGH RS0001596):** Bestätigung vom Gericht 3 erteilt: dort `besteht`; beim Gericht 5 nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`. Rückstandsausweis oder Zahlungsauftrag über Abgaben (§ 1 Z 13, `Exekutionstitel1.Akt1`) von der Behörde 7: Antrag bei ihr, nicht beim Gericht; ein Zahlungsbefehl (§ 1 Z 3) wie jeder andere Titel beim Gericht, das die Bestätigung erteilt hat. -/
theorem stelle7_sichten :
    stelle7 .wortlaut .andere 3 (.behoerde 7) (.gericht 3) = .besteht ∧
    stelle7 .rechtsprechung .andere 3 (.behoerde 7) (.gericht 3) = .besteht ∧
    stelle7 .wortlaut .andere 3 (.behoerde 7) (.gericht 5) = .nichtGeregelt ∧
    stelle7 .rechtsprechung .andere 3 (.behoerde 7) (.gericht 5) = .ausgeschlossen ∧
    stelle7 .rechtsprechung (.nach1 (.rueckstandsausweis .ja .ja)) 3 (.behoerde 7) (.behoerde 7) = .besteht ∧
    stelle7 .rechtsprechung (.nach1 (.zahlungsauftragAbgaben .ja)) 3 (.behoerde 7) (.gericht 3) = .nichtGeregelt ∧
    stelle7 .rechtsprechung .vvg3abs2 3 (.behoerde 7) (.gericht 3) = .nichtGeregelt ∧
    stelle7 .rechtsprechung (.nach1 (.zahlungsbefehl .ja)) 3 (.behoerde 7) (.gericht 3) = .besteht ∧
    stelle7 .rechtsprechung (.nach1 (.zahlungsbefehl .ja)) 3 (.behoerde 7) (.gericht 5) = .ausgeschlossen := by decide

/-- **Spannung (§ 8 Abs 1, OGH RS0000267 und RS0002046):** Das Erfordernis des Nachweises ist nach dem Wortlaut außer bei § 367 `ausgeschlossen`, nach der Rechtsprechung bei § 350 und § 367 gegeben; bei anderen Exekutionen in beiden Sichten `ausgeschlossen`. Exekution nach § 350 ohne Nachweis der Gegenleistung: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`, zusammen `offen`; bei § 367 in beiden Sichten `ausgeschlossen`; bei anderen Exekutionen nur die Bestimmtheit der Gegenleistung. -/
theorem zugUmZug8_sichten :
    nachweisErforderlich8 .wortlaut .buecherlich350 = .ausgeschlossen ∧
    nachweisErforderlich8 .rechtsprechung .buecherlich350 = .besteht ∧
    nachweisErforderlich8 .wortlaut .willenserklaerung367 = .besteht ∧
    nachweisErforderlich8 .rechtsprechung .andere = .ausgeschlossen ∧
    zugUmZug8 .wortlaut .buecherlich350 .ja .nein = .nichtGeregelt ∧
    zugUmZug8 .rechtsprechung .buecherlich350 .ja .nein = .ausgeschlossen ∧
    zugUmZugBeide8 .buecherlich350 .ja .nein = .offen ∧
    zugUmZugBeide8 .willenserklaerung367 .ja .nein = .ausgeschlossen ∧
    zugUmZugBeide8 .andere .ja .nein = .nichtGeregelt ∧
    zugUmZugBeide8 .andere .nein .ja = .offen ∧
    zugUmZug8 .rechtsprechung .andere .nein .ja = .ausgeschlossen ∧
    zugUmZugBeide8 .buecherlich350 .ja .ja = .nichtGeregelt ∧
    erlag8 .ja = .besteht ∧ erlag8 .nein = .nichtGeregelt ∧
    exekutionWegenGegenleistung8 true = .ausgeschlossen ∧ exekutionWegenGegenleistung8 false = .nichtGeregelt := by decide

/-- **§ 8 Abs 2:** Eine veränderliche Größe: Verbraucherpreisindex oder gesetzlicher Schlüssel ohne Urkunde `besteht`, anderer Schlüssel nur mit Urkunde; zwei Größen: ‚nicht geregelt‘; keine: `none`. Ohne nähere Bestimmung gilt nach Abs 3 der Verbraucherpreisindex (`schluessel8`), sonst der vereinbarte Schlüssel. -/
theorem wertsicherung8_beispiele :
    wertsicherung8 1 .verbraucherpreisindex .nein = some .besteht ∧
    wertsicherung8 1 .gesetzlich .nein = some .besteht ∧
    wertsicherung8 1 .anderer .ja = some .besteht ∧
    wertsicherung8 1 .anderer .nein = some .nichtGeregelt ∧
    wertsicherung8 1 .anderer .offen = some .offen ∧
    wertsicherung8 2 .verbraucherpreisindex .ja = some .nichtGeregelt ∧
    wertsicherung8 0 .verbraucherpreisindex .ja = none ∧
    schluessel8 false .anderer = .verbraucherpreisindex ∧ schluessel8 true .anderer = .anderer := by decide

/-- **§ 8 Abs 3, Schwelle von 10 %:** Basis 1000 (Indexzahl in Zehnteln), Anspruch 50 000 Cent. Steigt der Index auf genau 1100 (10 %), bleibt der Anspruch; bei 1101 steigt er auf 55 050 Cent. Schleichend über 1050 und 1100 auf 1101: erst dann. Danach zählt die neue Zahl: 1200 (9 % über 1101) bleibt, 1212 zählt. Rückgang auf 899: 44 950 Cent. Basis 0: `none`. -/
theorem anspruch8_schwelle :
    anspruch8 50000 1000 [1100] = some 50000 ∧ anspruch8 50000 1000 [1101] = some 55050 ∧
    anspruch8 50000 1000 [1050, 1100, 1101] = some 55050 ∧
    anspruch8 50000 1000 [1101, 1200] = some 55050 ∧ anspruch8 50000 1000 [1101, 1212] = some 60600 ∧
    anspruch8 50000 1000 [899] = some 44950 ∧ anspruch8 50000 1000 [900] = some 50000 ∧
    anspruch8 50000 0 [1101] = none := by decide

/-- **Satz (§ 8 Abs 3 Satz 1 mit Abs 2 Z 2 Satz 2, für alle Eingaben):** Ist im Titel zur Wertsicherung nichts Näheres bestimmt, gilt nach Abs 3 der Verbraucherpreisindex als Schlüssel (`schluessel8`); für jeden sonst vereinbarten Schlüssel und jede Wertung der Urkunde ist die Exekution dann nach Abs 2 zu bewilligen, der Beweis entfällt. -/
theorem abs3_mit_abs2_8 (vereinbart : Schluessel8) (urkunde : Wertung) :
    wertsicherung8 1 (schluessel8 false vereinbart) urkunde = some .besteht := by
  simp [schluessel8, wertsicherung8]

/-- **§ 8a mit Lesarten (OGH RS0130051):** ‚8 % über dem Basiszinssatz‘ bei einem Basiszinssatz von 3 %: als Prozentpunkte 11 % (§ 8a: `besteht`, kein Nachweis des Basiszinssatzes), als erhöhter Basiszinssatz 3,24 % (§ 8a sagt nichts). Die Rechtsprechung liest Prozentpunkte. -/
theorem zinsen8a_lesarten :
    zinssatz8a (auslegung8a .prozentpunkte 800) 300 = 1100 ∧
    zinssatz8a (auslegung8a .erhoehterBasiszinssatz 800) 300 = 324 ∧
    zinsen8a (auslegung8a .prozentpunkte 800) = .besteht ∧
    zinsen8a (auslegung8a .erhoehterBasiszinssatz 800) = .nichtGeregelt ∧
    nachweisBasiszinssatz8a (auslegung8a .prozentpunkte 800) = .ausgeschlossen ∧
    nachweisBasiszinssatz8a (.fest 400) = .nichtGeregelt ∧ zinsen8a (.fest 400) = .nichtGeregelt ∧
    zinssatz8a (.fest 400) 300 = 400 ∧ zinssatz8a (.prozentpunkteUeberBasis (-100)) 300 = 200 ∧
    zinssatz8a (.erhoehterBasis 800) 999 = 1078 := by decide

/-- **Abgleich mit `UGB.Zahlungsverzug` (für alle Basiszinssätze):** Ein Titel über die Verzugszinsen nach § 456 UGB (9,2 Prozentpunkte über dem Basiszinssatz) fällt unter § 8a und ergibt denselben Zinssatz. -/
theorem zinsen8a_wie_456UGB (basisBp : Int) :
    zinsen8a (.prozentpunkteUeberBasis UGB.Zahlungsverzug.zuschlagBp) = .besteht ∧
    zinssatz8a (.prozentpunkteUeberBasis UGB.Zahlungsverzug.zuschlagBp) basisBp = UGB.Zahlungsverzug.verzugszinssatzBp basisBp := by
  simp [zinsen8a, zinssatz8a, UGB.Zahlungsverzug.verzugszinssatzBp]

/-- **Spannung (§ 9, OGH RS0000290):** Bloße Erklärung des bisherigen Gläubigers: nach dem Wortlaut `offen`, nach der Rechtsprechung `ausgeschlossen`. Urkunden über die Voraussetzungen genügen, ohne Urkunde `ausgeschlossen`; für die im Titel bezeichnete Person sagt § 9 nichts. -/
theorem dritte9_sichten :
    dritte9 .wortlaut false .blosseErklaerung = .offen ∧
    dritte9 .rechtsprechung false .blosseErklaerung = .ausgeschlossen ∧
    dritte9 .wortlaut false .urkundenUeberDieVoraussetzungen = .nichtGeregelt ∧
    dritte9 .rechtsprechung false .keiner = .ausgeschlossen ∧
    dritte9 .rechtsprechung true .keiner = .nichtGeregelt := by decide

/-- **Spannung (§ 10, OGH RS0001384 und RS0000562):** Nach dem Wortlaut ist die Klage nach § 10 für alle vier Beweise der Weg; nach der Rechtsprechung für § 7 Abs 1 `ausgeschlossen` (der Titel ist neu zu schaffen), für § 8 Abs 2 `offen`. Kann der Beweis nach § 7 Abs 2 nicht urkundlich erbracht werden, ist ohne Urteil die Bewilligung in beiden Sichten `ausgeschlossen`; ist er erbringbar, sagt § 10 nichts. -/
theorem urteil10_sichten :
    klage10 .wortlaut .p7abs1 = .besteht ∧ klage10 .rechtsprechung .p7abs1 = .ausgeschlossen ∧
    klage10 .rechtsprechung .p7abs2 = .besteht ∧ klage10 .rechtsprechung .p9 = .besteht ∧
    klage10 .rechtsprechung .p8abs2 = .offen ∧
    urteil10 .wortlaut .p7abs2 .nein .nein = .ausgeschlossen ∧
    urteil10 .rechtsprechung .p7abs2 .nein .nein = .ausgeschlossen ∧
    urteil10 .rechtsprechung .p7abs2 .nein .ja = .nichtGeregelt ∧
    urteil10 .rechtsprechung .p7abs2 .ja .nein = .nichtGeregelt ∧
    urteil10 .wortlaut .p7abs1 .nein .nein = .ausgeschlossen ∧
    urteil10 .rechtsprechung .p7abs1 .nein .nein = .nichtGeregelt ∧
    urteil10 .rechtsprechung .p8abs2 .nein .nein = .offen := by decide

/-- **§ 12 Abs 1:** Zwei wahlweise geschuldete Leistungen, Frist bis 8. 12. 2026: am 10. 12. ohne Leistung für eine gewünschte `besteht`, nach Leistung ‚nicht geregelt‘, am 8. und 9. 12. ‚nicht geregelt‘ (vor Ablauf, das Ende am Feiertag rückt; § 7 Abs 2 schließt aus). Zwei gewünschte: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`. Keine angegeben: ‚nicht geregelt‘. Unmöglich: `none`. -/
theorem wahlschuld12_beispiele :
    wahlschuld12 .wortlaut kalender2026 (.fristEndetAm (kt 2026 12 8)) (kt 2026 12 10) .nein 2 1 = some .besteht ∧
    wahlschuld12 .wortlaut kalender2026 (.fristEndetAm (kt 2026 12 8)) (kt 2026 12 10) .ja 2 1 = some .nichtGeregelt ∧
    wahlschuld12 .wortlaut kalender2026 (.fristEndetAm (kt 2026 12 8)) (kt 2026 12 8) .nein 2 1 = some .nichtGeregelt ∧
    wahlschuld12 .wortlaut kalender2026 (.fristEndetAm (kt 2026 12 8)) (kt 2026 12 9) .nein 2 1 = some .nichtGeregelt ∧
    wahlschuld12 .wortlaut kalender2026 (.fristEndetAm (kt 2026 12 8)) (kt 2026 12 10) .nein 2 2 = some .nichtGeregelt ∧
    wahlschuld12 .rechtsprechung kalender2026 (.fristEndetAm (kt 2026 12 8)) (kt 2026 12 10) .nein 2 2 = some .ausgeschlossen ∧
    wahlschuld12 .rechtsprechung kalender2026 (.fristEndetAm (kt 2026 12 8)) (kt 2026 12 10) .nein 2 0 = some .nichtGeregelt ∧
    wahlschuld12 .wortlaut kalender2026 (.fristEndetAm (kt 2026 12 8)) (kt 2026 12 10) .nein 1 1 = none ∧
    wahlschuld12 .wortlaut kalender2026 (.fristEndetAm (kt 2026 12 8)) (kt 2026 12 10) .nein 2 3 = none := by decide

/-- **Spannung (§ 12 Abs 2, OGH RS0000537):** Vor dem Empfang kann der Verpflichtete wählen; durch bloße Erklärung nach dem Wortlaut `besteht`, nach der Rechtsprechung `ausgeschlossen`. Nach dem (Teil-)Empfang `ausgeschlossen`. Abfindung bei Alternativermächtigung `ausgeschlossen`. -/
theorem wahlrecht12_sichten :
    wahlrecht12 .wortlaut .nein .erklaerung = .besteht ∧
    wahlrecht12 .rechtsprechung .nein .erklaerung = .ausgeschlossen ∧
    wahlrecht12 .rechtsprechung .nein .erfuellung = .besteht ∧
    wahlrecht12 .wortlaut .ja .erfuellung = .ausgeschlossen ∧
    wahlrecht12 .wortlaut .offen .erfuellung = .offen ∧
    abfindung12 true = .ausgeschlossen ∧ abfindung12 false = .nichtGeregelt := by decide


/-- **§ 13 mit den Rechtsmitteln der ZPO (OGH RS0000541):** Drei Ansprüche, einer mit rechtzeitiger zulässiger Berufung angefochten: für die übrigen nach Rechtskraft `besteht`, vorher `ausgeschlossen`; nicht unabhängig: ‚nicht geregelt‘. Kostenentscheidung: nach dem Wortlaut wie ein Anspruch, nach der Rechtsprechung `ausgeschlossen`. Außerordentliche Revision und Rekurs hemmen die Exekution nicht: § 13 sagt nichts. Unmöglich: `none`. -/
theorem teilexekution13_beispiele :
    teilexekution13 .wortlaut (.berufung true true false) 3 1 .anspruch .ja .ja = some .besteht ∧
    teilexekution13 .wortlaut (.berufung true true false) 3 1 .anspruch .ja .nein = some .ausgeschlossen ∧
    teilexekution13 .wortlaut (.berufung true true false) 3 1 .anspruch .nein .ja = some .nichtGeregelt ∧
    teilexekution13 .wortlaut (.berufung true true false) 3 1 .anspruch .offen .ja = some .offen ∧
    teilexekution13 .wortlaut (.berufung true true false) 3 1 .kosten .ja .ja = some .besteht ∧
    teilexekution13 .rechtsprechung (.berufung true true false) 3 1 .kosten .ja .ja = some .ausgeschlossen ∧
    teilexekution13 .wortlaut (.berufung false true false) 3 1 .anspruch .ja .ja = some .nichtGeregelt ∧
    teilexekution13 .wortlaut (.revision .ordentlich true) 3 1 .anspruch .ja .ja = some .besteht ∧
    teilexekution13 .wortlaut (.revision .ausserordentlich true) 3 1 .anspruch .ja .ja = some .nichtGeregelt ∧
    teilexekution13 .wortlaut (.rekurs false false) 3 1 .anspruch .ja .ja = some .nichtGeregelt ∧
    teilexekution13 .wortlaut (.rekurs true false) 3 1 .anspruch .ja .ja = some .besteht ∧
    teilexekution13 .wortlaut (.berufung true true false) 1 1 .anspruch .ja .ja = none ∧
    teilexekution13 .wortlaut (.berufung true true false) 3 3 .anspruch .ja .ja = none ∧
    teilexekution13 .wortlaut (.berufung true true false) 3 0 .anspruch .ja .ja = none ∧
    teilexekution13 .wortlaut (.berufung true true false) 2 1 .anspruch .ja .ja = some .besteht := by decide

/-- **Spannung (§ 14, OGH RS0000569 und RS0107707):** Offenbar hinreichend: Beschränkung `besteht`; nicht offenbar: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `ausgeschlossen`; auf die Pfandrechtsbegründung neben einer Forderungsexekution nach der Rechtsprechung nie. Gleichzeitige Anwendung `besteht`, ein einziges Mittel `none`. -/
theorem beschraenkung14_sichten :
    beschraenkung14 .wortlaut .ja false = .besteht ∧ beschraenkung14 .rechtsprechung .ja false = .besteht ∧
    beschraenkung14 .wortlaut .nein false = .nichtGeregelt ∧ beschraenkung14 .rechtsprechung .nein false = .ausgeschlossen ∧
    beschraenkung14 .wortlaut .ja true = .besteht ∧ beschraenkung14 .rechtsprechung .ja true = .ausgeschlossen ∧
    beschraenkung14 .rechtsprechung .offen false = .offen ∧
    gleichzeitig14 2 = some .besteht ∧ gleichzeitig14 1 = none := by decide

/-- **Spannung (§ 15, OGH RS0000592, RS0000581 und RS0000589):** Gemeinde, Geldforderung: vor der Erklärung nach dem Wortlaut `offen`, nach der Rechtsprechung `ausgeschlossen`, die zwangsweise Pfandrechtsbegründung aber `besteht`; verwendbares Vermögen ‚nicht geregelt‘, nicht verwendbares `ausgeschlossen`; vertragsmäßiges Pfandrecht: § 15 sagt nichts; Rechtsträger der Anstalt nur nach der Rechtsprechung geschützt. -/
theorem gemeinde15_sichten :
    gemeinde15 .wortlaut .gemeinde true false false .ausstehend = .offen ∧
    gemeinde15 .rechtsprechung .gemeinde true false false .ausstehend = .ausgeschlossen ∧
    gemeinde15 .rechtsprechung .gemeinde true false true .ausstehend = .besteht ∧
    gemeinde15 .wortlaut .erklaerteAnstalt true false false .verwendbar = .nichtGeregelt ∧
    gemeinde15 .wortlaut .erklaerteAnstalt true false false .nichtVerwendbar = .ausgeschlossen ∧
    gemeinde15 .wortlaut .gemeinde true false false .nichtVerwendbar = .ausgeschlossen ∧
    gemeinde15 .wortlaut .gemeinde true true false .nichtVerwendbar = .nichtGeregelt ∧
    gemeinde15 .wortlaut .gemeinde false false false .nichtVerwendbar = .nichtGeregelt ∧
    gemeinde15 .wortlaut .rechtstraegerDerAnstalt true false false .nichtVerwendbar = .nichtGeregelt ∧
    gemeinde15 .rechtsprechung .rechtstraegerDerAnstalt true false false .nichtVerwendbar = .ausgeschlossen ∧
    gemeinde15 .rechtsprechung .andere true false false .nichtVerwendbar = .nichtGeregelt ∧
    erklaerung15 .verwaltungsbehoerde = .besteht ∧ erklaerung15 .exekutionsgericht = .nichtGeregelt := by decide

end AustrianLawLean.EO.Bewilligung7
