import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Kosten
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Kostenentscheidung: Verspätung, Rechtsmittel, Aufhebung, Vorbehalt, Betrag, Kostenverzeichnis (§§ 48, 50 bis 54 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 48 (`NOR12020180`), § 50 (`NOR40105039`), § 51 (`NOR12020183`), § 52 (`NOR40124561`), § 53 (`NOR12020185`), § 54 (`NOR40133138`).

Das Modul erfasst die Kostenfolgen verspäteten Vorbringens und von Zwischenfällen (§ 48), das Rechtsmittelverfahren (§ 50), die Kosten bei Aufhebung oder Nichtigerklärung des Verfahrens (§ 51), die Entscheidung samt Vorbehalt (§ 52), die Feststellung des Betrags (§ 53) sowie Kostenverzeichnis, Einwendungen, Fristen und Ergänzung (§ 54). Die Notfristen (14 Tage, vier Wochen) rechnen mit `ZPO.Bevollmaechtigte34.tagesfristEnde`: § 125 und § 126 Abs 2 ZPO, mit Verschiebung eines Endes auf einen freien Tag. Das Ermessen („kann“), das Verschulden und die Zweckmäßigkeit eines Vorbehalts sind Wertungen mit dem Ausgang `offen`; wo der Text schweigt, steht `none` oder ein eigener Ausgang „nicht geregelt“. § 49 ist im RIS nicht als Dokument geführt und kein Teil des Pakets.

Zitate:
* **§ 48 ZPO:**
  * § 48 Abs 1 Satz 1: „Werden einer Partei dadurch, daß ihr Gegner schuldhaft tatsächliche Anführungen oder Beweisanbietungen verspätet vorbringt, oder lediglich durch Zwischenfälle, die infolge eines Verschuldens des Gegners oder eines ihm widerfahrenen Zufalles im Laufe des Verfahrens eintreten, Kosten verursacht, so kann ihr das Gericht auf Antrag oder von Amts wegen den Ersatz dieser Kosten unabhängig vom Ausgange des Rechtsstreites zusprechen.“
  * § 48 Abs 1 Satz 2: „Ist im Zeitpunkt dieser Entscheidung nicht oder nur mit unverhältnismäßigen Schwierigkeiten festzustellen, welche Kosten durch die Verspätung beziehungsweise den Zwischenfall verursacht worden oder wie hoch sie sind, so ist der Ersatzbetrag in sinngemäßer Anwendung des § 273 zu bestimmen.“
  * § 48 Abs 2: „Die Partei, welcher der Ersatz solcher Kosten bereits während des Rechtsstreites zugesprochen wurde, ist zu deren Wiedererstattung auch dann nicht verpflichtet, wenn sie in der Hauptsache zum Ersatze der Gerichtskosten verurtheilt wird.“
* **§ 50 ZPO:**
  * § 50 Abs 1 Satz 1: „Die Bestimmungen der §§ 40 bis 48 sind auch für das Rechtsmittelverfahren und für die Entscheidungen maßgebend, welche von den Gerichten zweiter und dritter Instanz über die Kosten des Rechtsmittelverfahrens, sowie im Falle der Änderung einer untergerichtlichen Entscheidung, über die Kosten des gesammten vorausgegangenen Verfahrens zu fällen sind.“
  * § 50 Abs 1 Satz 2: „Der Umstand, dass eine Partei Sprüche der unteren Instanzen für sich hat, ist für die Frage des Kostenersatzes nicht maßgebend.“
  * § 50 Abs 2: „Fällt bei einem Rechtsmittel das Rechtsschutzinteresse nachträglich weg, so ist dies bei der Entscheidung über die Kosten des Rechtsmittelverfahrens nicht zu berücksichtigen; würde hiebei die Klärung von Tatsachen einen unverhältnismäßigen Verfahrensaufwand erfordern, so ist über den Kostenersatz nach freier Überzeugung zu entscheiden (§ 273).“
* **§ 51 ZPO:**
  * § 51 Abs 1: „Wenn das Verfahren infolge eines Rechtsmittels oder von amtswegen aufgehoben oder dessen Nichtigkeit ausgesprochen wird, und wenn es zugleich einer der Parteien zum Verschulden zugerechnet werden kann, dass das Verfahren trotz des vorhandenen Aufhebungs- oder Nichtigkeitsgrundes eingeleitet oder fortgeführt wurde, oder wenn der Grund der Aufhebung im Verschulden einer Partei selbst gelegen ist, so kann dieser Partei auf Antrag oder von amtswegen der Ersatz der Kosten des aufgehobenen Verfahrens, sowie des etwaigen Rechtsmittelverfahrens auferlegt werden.“
  * § 51 Abs 2: „Außer diesen Fällen sind die Kosten gegenseitig aufzuheben.“
* **§ 52 ZPO:**
  * § 52 Abs 1 Satz 1: „In jedem Urteil und in den Beschlüssen, welche eine Streitsache für die Instanz vollständig erledigen, ist auch über die Verpflichtung zum Kostenersatz zu entscheiden, sofern das Gericht nicht die Kostenentscheidung bis zur rechtskräftigen Erledigung der Streitsache vorbehält.“
  * § 52 Abs 1 Satz 2: „Ein solcher Vorbehalt kann nicht angefochten werden.“
  * § 52 Abs 1 Satz 3: „In anderen Beschlüssen kann über den Ersatz der Kosten nur insoweit erkannt werden, als die Ersatzpflicht vom Ausgang der Hauptsache unabhängig ist.“
  * § 52 Abs 2 Satz 1: „Ein Vorbehalt der Kostenentscheidung nach Abs. 1 ist nur zulässig, wenn die Entscheidung durch ein Rechtsmittel angefochten werden kann und wenn dies aufgrund der Komplexität der zu treffenden Kostenentscheidung aus Gründen der Verfahrensökonomie zweckmäßig ist.“
  * § 52 Abs 2 Satz 2: „Bei Erlassung eines Zahlungsbefehls, eines Wechselzahlungsauftrags oder eines Versäumungs-, Verzichts- oder Anerkenntnisurteils ist ein Vorbehalt der Kostenentscheidung jedenfalls unzulässig.“
  * § 52 Abs 3 Satz 1: „Hat ein Gericht die Kostenentscheidung vorbehalten, so ist im weiteren Rechtsgang keine Kostenentscheidung zu treffen.“
  * § 52 Abs 3 Satz 2: „Über die Verpflichtung zum Kostenersatz für das gesamte Verfahren entscheidet das Gericht erster Instanz nach rechtskräftiger Erledigung der Streitsache.“
  * § 52 Abs 4: „Ist das Gericht bei Erlassung eines Teilurteils nicht in der Lage, hinsichtlich des abgeurteilten Anspruchs oder Teilanspruchs zugleich über die Kosten zu entscheiden, so ist im Urteil auszusprechen, inwiefern eine solche Entscheidung noch einem weiteren Urteil vorbehalten bleibt.“
  * § 52 Abs 5: „Über die Verpflichtung zum Kostenersatz ist von Amts wegen zu entscheiden, wenn rechtzeitig ein Kostenverzeichnis gelegt wurde.“
* **§ 53 ZPO:**
  * § 53 Abs 1: „Gleichzeitig mit der Entscheidung über die Verpflichtung zum Kostenersatze hat das Gericht, sofern nicht die Kosten gegeneinander aufgehoben werden, den Betrag der zu ersetzenden Kosten festzustellen.“
  * § 53 Abs 2: „Bei der mündlichen Verkündung des Urtheiles oder eines die Verpflichtung zum Kostenersatze aussprechenden Beschlusses kann jedoch in allen Fällen, in welchen das Urtheil oder der Beschluss noch schriftlich auszufertigen sind, die Festsetzung des Kostenbetrages dieser schriftlichen Ausfertigung vorbehalten werden.“
* **§ 54 ZPO:**
  * § 54 Abs 1 Satz 1: „Die Partei, welche Kostenersatz anspricht, hat bei sonstigem Verluste des Ersatzanspruches das Verzeichnis der Kosten sammt den zur Bescheinigung der Ansätze und Angaben dieses Verzeichnisses etwa erforderlichen Belegen vor Schluss der der Entscheidung über den Kostenersatzanspruch (§.“
  * § 54 Abs 1 Satz 2: „52) unmittelbar vorangehenden Verhandlung, wenn aber die Beschlussfassung ohne vorgängige Verhandlung erfolgen soll, bei ihrer Einvernehmung oder gleichzeitig mit dem der Beschlussfassung zu unterziehenden Antrage dem Gerichte zu übergeben.“
  * § 54 Abs 1a Satz 1: „Das am Schluss der mündlichen Streitverhandlung erster Instanz (§ 193) dem Gericht zu übergebende Kostenverzeichnis ist gleichzeitig auch dem Gegner auszuhändigen.“
  * § 54 Abs 1a Satz 2: „Dieser kann dazu binnen einer Notfrist von 14 Tagen Stellung nehmen.“
  * § 54 Abs 1a Satz 3: „Soweit der durch einen Rechtsanwalt vertretene Gegner gegen die verzeichneten Kosten keine begründeten Einwendungen erhebt, hat das Gericht diese seiner Entscheidung zu Grunde zu legen.“
  * § 54 Abs 1a Satz 4: „Ein Kostenersatz für die Einwendungen findet nicht statt.“
  * § 54 Abs 2 Satz 1: „Entstehen einer Partei nach dem Zeitpunkt, bis zu dem nach Abs. 1 das Kostenverzeichnis einzureichen ist, weitere Kosten, deren Ersatz sie von dem anderen Teil verlangen kann, so kann sie eine Ergänzung der Entscheidung über die Höhe der zu ersetzenden Kosten beantragen.“
  * § 54 Abs 2 Satz 2: „Bestehen die Kosten in einer Zahlungspflicht, so gelten sie als mit deren Begründung entstanden; haftet jedoch mit der zum Kostenersatz berechtigten Partei auch deren Gegner solidarisch, gelten die Kosten erst mit der Zahlung als entstanden.“
  * § 54 Abs 2 Satz 3: „Der Antrag auf Ergänzung der Kostenentscheidung ist binnen einer Notfrist von vier Wochen ab dem Entstehen der Kosten zu stellen; bestehen jedoch die Kosten in einer Zahlungspflicht und ist der Gläubiger nicht der Bevollmächtigte der Partei, so beginnt die Frist erst zu laufen, wenn der Partei ihre Verbindlichkeit zahlenmäßig bekanntgegeben und wenn sie fällig oder wenn sie vorher gezahlt wird.“
  * § 54 Abs 2 Satz 4: „Das Gericht entscheidet ohne mündliche Verhandlung durch Beschluß; im Verfahren vor dem Gerichtshof entscheidet der Vorsitzende.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 48 (19 Treffer), § 50 (107 Treffer), § 51 (42 Treffer), § 52 (61 Treffer), § 53 (1 Treffer), § 54 (113 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 48, OGH **RS0113956** (`ECLI:AT:OGH0002:2000:RS0113956`, 6Ob286/99y; 10Ob10/10h; 5Ob16/19t; 1Ob107/25d; 5Ob163/25v; 1Ob168/25z; 2025-12-16): »Rechtsfolge einer derart ergänzungsbedürftigen Klage, deren Unvollständigkeit (hier: über Auftrag des Gerichtes) behoben wurde, ist nicht die fehlende Unterbrechungswirkung, sondern allenfalls eine Kostenseparation gemäß § 142 iVm § 48 ZPO.« Einordnung: § 48: Folge einer ergänzungsbedürftigen Klage ist allenfalls Kostenseparation; nicht modelliert.
* § 50, OGH **RS0036102** (`ECLI:AT:OGH0002:1992:RS0036102`, 4Ob1024/92; 4Ob54/92; 9ObA14/93; 6Ob546/93; 10ObS273/94; 3Ob2362/96s; 6Ob22/97x; 2Ob542/95; 8ObA401/97x; 4Ob152/99b; 6Ob302/00f; 3Ob78/02w; 8Ob90/04z; 3Ob156/06x; 3Ob184/06i; 6Ob36/08z; 3Ob157/10z; 3Ob27/14p; 3Ob155/15p; 4Ob59/16d; 3Ob87/16i; 3Ob239/16t; 3Ob235/16d; 10ObS102/17y; 9Ob57/18z; 1Ob141/19w; 4Ob104/20b (4Ob105/20z); 3Ob101/21f; 4Ob140/22z; 4Ob201/24y; 1Ob29/25h; 4Ob155/25k (4Ob156/25g); 9ObA60/26b; 2026-09-30): »§ 50 Abs 2 ZPO ist schon seinem Wortlaut nach, aber auch nach dem mit seiner Einfügung vom Justizausschuss des Nationalrates verfolgten Zweck auf den Zuspruch der Rechtsmittelkosten beschränkt, wenn ein ursprünglich berechtigtes Rechtsmittel nachträglich mangels Beschwer unzulässig geworden ist. Der nachträgliche Wegfall des Rechtsschutzinteresses in der Hauptsache führt also zwar zur Zurückweisung des Rechtsmittels, ist aber bei der Entscheidung über die Rechtsmittelkosten nicht zu berücksichtigen; die Kostenentscheidung ist vielmehr so zu treffen, wie wenn das Rechtsschutzinteresse nicht weggefallen wäre. Kostenaussprüche der Vorinstanzen werden somit - ebenso wie deren Entscheidungen in der Hauptsache - nicht berührt, wenn ein Rechtsmittel wegen nachträglichen Wegfalles des Rechtsschutzinteresses zurückgewiesen wird.« Einordnung: zu § 50 Abs 2: auf den Zuspruch der Rechtsmittelkosten beschränkt, wenn ein berechtigtes Rechtsmittel nachträglich unzulässig wird (`massstabAbs2`).
* § 50, OGH **RS0123222** (`ECLI:AT:OGH0002:2008:RS0123222`, 2Ob207/07s; 2Ob194/07d; 2Ob155/06t; 2Ob48/07h; 2Ob55/07t; 8Ob57/07a; 2Ob14/08k; 2Ob51/08a; 2Ob255/07z; 9Ob22/07m; 3Ob98/08w; 5Ob110/08z; 3Ob103/08f; 2Ob75/08f; 2Ob175/08m; 2Ob210/07g; 8Ob91/08b; 9Ob32/08h; 1Ob206/08p; 2Ob156/08t; 2Ob92/08f; 8Ob3/09p; 8Ob166/08g; 9Ob9/08a; 9ObA65/09p; 9Ob31/08m; 1Ob42/09x; 9Ob29/08t; 8ObA42/09y; 1Ob150/09d; 8Ob60/09w; 8Ob103/09v; 1Ob168/09a; 6Ob2/09a; 9Ob45/09x; 9Ob87/09y; 8Ob67/09z; 9Ob54/09w; 8Ob117/09b; 6Ob222/09d; 2Ob158/09p; 9ObA124/09i; 3Ob23/10v; 1Ob20/10p; 8Ob15/10d; 2Ob215/09w; 8Ob60/10x; 2Ob210/09k; 9ObA82/10i; 3Ob207/10b; 2Ob173/10w; 8Ob6/10f; 8Ob14/11h; 1Ob182/10m; 2Ob197/10z; 5Ob9/11a; 7Ob222/10p; 2Ob91/10m; 5Ob164/10v; 1Ob24/11b; 1Ob51/11y; 1Ob55/11m; 1Ob119/11y; 6Ob173/11a; 1Ob9/11x; 1Ob177/11b; 10Ob54/11f; 9Ob89/10v; 1Ob203/11a; 2Ob220/10g; 2Ob160/11k; 7Ob204/11t; 5Ob209/11p; 4Ob47/12h; 1Ob9/12y; 2Ob121/12a; 2Ob200/11t; 5Ob123/12t; 2Ob43/12f; 7Ob8/13x; 8Ob80/12s; 10Ob13/13d; 4Ob36/13t; 9ObA4/13y; 4Ob98/13k; 9ObA26/13h; 10Ob11/13k; 9ObA46/13z; 10Ob37/13h; 1Ob140/13i; 9Ob54/13a; 1Ob40/14k; 1Ob44/14y; 1Ob65/14m; 5Ob210/13p; 2Ob100/14s; 2Ob236/13i; 2Ob176/14t; 3Ob186/14w; 1Ob10/15z; 7Ob34/15y; 2Ob60/15k; 8Ob132/14s; 4Ob91/15h; 8Ob41/15k; 10ObS89/15h; 7Ob1/15w; 1Ob252/15p; 3Ob72/16h; 10Ob36/16s; 9ObA67/16t; 9ObA35/16m; 1Ob7/17m; 1Ob103/17d; 9ObA86/17p; 1Ob204/17g; 7Ob38/17i; 9ObA125/17y; 2Ob189/16g; 9ObA71/17g; 4Ob180/17z; 7Ob28/18w; 3Ob89/18m; 1Ob56/18v; 10Ob6/18g; 6Ob145/19w; 2Ob147/19k; 3Ob230/19y; 1Ob143/20s; 3Ob70/20w; 1Ob183/20y; 2Ob51/21w; 6Ob107/21k; 10ObS5/22s; 4Ob118/22i; 2Ob166/22h; 10Ob6/22p; 1Ob168/22w; 3Ob218/22p; 2Ob31/23g; 3Ob17/23f; 4Ob17/23p; 8Ob60/23s; 10Ob49/23p; 10Ob2/24b; 10Ob33/23k; 7Ob60/24k; 2Ob138/24v; 1Ob111/24s; 7Ob17/25p; 1Ob108/24z; 3Ob212/24h; 1Ob31/25b; 1Ob50/25x; 2Ob111/25z; 1Ob51/25v; 6Ob61/25a; 1Ob74/26b; 1Ob97/26k; 2026-09-25): »Im Zwischenstreit über die mangels erheblicher Rechtsfrage verneinte Zulässigkeit der Rechtsmittel gegen ein Teilurteil und einen Aufhebungsbeschluss im Sinn des § 519 Abs 1 Z 2 ZPO des Berufungsgerichts findet ein Kostenvorbehalt nach § 52 ZPO nicht statt.« Einordnung: zu § 52: im Zwischenstreit über die Zulässigkeit von Rechtsmitteln nach § 519 Abs 1 Z 2 findet ein Kostenvorbehalt nicht statt; nicht modelliert.
* § 50, OGH **RS0038907** (`ECLI:AT:OGH0002:1992:RS0038907`, 3Ob41/92; 3Ob76/92; 3Ob1005/93; 3Ob1074/93; 3Ob27/93; 3Ob1142/93; 3Ob125/93 (3Ob1123/93-3Ob1126/93); 3Ob1111/95; 3Ob2171/96b; 3Ob2336/96t; 2Ob542/95; 3Ob2165/96w; 3Ob178/99v; 7Ob92/01g; 8ObA301/01z; 5Ob218/04a; 3Ob41/05h; 3Ob203/05g; 9Ob52/08z; 9Ob57/18z; 6Ob224/24w; 3Ob82/26v; 2026-06-02): »Die Regelung, dass der Wegfall des Rechtsschutzinteresses bei der Entscheidung über die Kosten des Rechtsmittelverfahrens nicht zu berücksichtigen ist, gilt nur, wenn das Rechtsschutzinteresse nach Erhebung des Rechtsmittels, weggefallen ist.« Einordnung: § 50 Abs 2 gilt nur bei Wegfall des Rechtsschutzinteresses nach Erhebung des Rechtsmittels (`massstabAbs2` mit `wegfallNachtraeglich`).
* § 50, OGH **RS0036129** (`ECLI:AT:OGH0002:1992:RS0036129`, 3Ob91/92; 3Ob76/92; 5Ob1507/93 (5Ob1508/93); 4Ob127/93 (4Ob128/93); 8Ob32/95; 3Ob2074/96p; 3Ob215/97g; 3Ob111/98i; 8ObA135/00m; 3Ob36/09d; 2Ob140/13x; 9Ob57/18z; 3Ob82/26v; 2026-06-02): »Keine Anwendung des § 50 Abs 2 ZPO, wenn die Beschwer bereits bei Erhebung des Rechtsmittels nicht mehr gegeben war.« Einordnung: wie RS0038907: bei von Anfang an fehlender Beschwer keine Anwendung des § 50 Abs 2.
* § 50, OGH **RS0106007** (`ECLI:AT:OGH0002:1996:RS0106007`, 6Ob2171/96z; 3Ob178/99v; 5Ob311/99t; 7Ob250/99m; 6Ob12/01k; 7Ob92/01g; 8ObA301/01z; 8ObA90/06b; 3Ob33/07k; 3Ob32/07p; 9Ob52/08z; 3Ob36/09d; 3Ob16/13v; 4Ob128/17b; 10ObS102/17y; 9Ob57/18z; 1Ob141/19w; 3Ob82/26v; 2026-06-02): »§ 50 Abs 2 ZPO ist nur anwendbar, wenn bei einem Rechtsmittel das Rechtsschutzinteresse nachträglich wegfällt. Nachträglich bedeutet Wegfall der Beschwer zwischen Einbringung des Rechtsmittels und der Entscheidung darüber.« Einordnung: wie RS0038907: „nachträglich“ heißt zwischen Einbringung des Rechtsmittels und Entscheidung.
* § 51, OGH **RS0035870** (`ECLI:AT:OGH0002:1992:RS0035870`, 9ObA9/92; 9ObA5/92; 1Ob597/92; 8ObA205/96; 4Ob2331/96i; 2Ob78/97b; 9Ob376/97b; 7Ob131/00s; 8Ob213/00g; 2Ob146/02p; 1Ob144/02m; 1Ob295/02t; 3Ob91/03h; 7Ob66/04p; 7Ob273/05f; 10ObS144/07k; 2Ob233/08s; 9ObA115/12w; 7Ob56/13f; 3Ob230/17w; 2Ob6/20a; 6Ob15/20d; 10ObS80/22w; 9Ob41/25g; 6Ob188/25b; 6Ob189/25z; 2025-11-26): »Kostenentscheidung nach § 52 Abs 1 ZPO bei Aufhebung (nur) einer Entscheidung als nichtig, da die Kostenregel des § 51 ZPO nicht die Aufhebung einer Entscheidung allein, sondern die Aufhebung des Verfahrens betrifft.« Einordnung: zu § 51: Aufhebung nur einer Entscheidung als nichtig fällt unter § 52 Abs 1, nicht unter § 51; nicht modelliert.
* § 51, OGH **RS0123067** (`ECLI:AT:OGH0002:2008:RS0123067`, 4Ob176/07x; 9Ob39/09i; 8Ob15/12g; 9ObA115/12w; 9ObA61/17m; 3Ob230/17w; 9Ob41/25g; 2025-06-25): »Wenn nur die Entscheidung des Berufungsgerichts ohne ein vorausgegangenes Verfahren aufgehoben wird, findet § 51 ZPO nicht Anwendung.« Einordnung: wie RS0035870: Aufhebung nur der Entscheidung des Berufungsgerichts ohne vorausgegangenes Verfahren; § 51 nicht anzuwenden.
* § 51, OGH **RS0035966** (`ECLI:AT:OGH0002:1977:RS0035966`, 2Ob555/76; 7Ob563/79; 6Ob804/81; 7Ob622/81; 8Ob572/82; 3Ob9/89; 9ObA65/98v; 2Ob71/07s; 3Ob101/16y; 1Ob7/20s; 6Ob178/24f; 2025-06-04): »Kostenaufhebung, wenn beide Parteien ein Verschulden an der Einleitung und Fortführung des Verfahrens trotz eines Nichtigkeitsgrundes trifft.« Einordnung: Kostenaufhebung bei Verschulden beider Parteien; als Lesart im Ausgang `aufgehobenWegenBeiderseitigemVerschulden` geführt (nicht im Wortlaut).
* § 51, OGH **RS0122082** (`ECLI:AT:OGH0002:2007:RS0122082`, 9Ob2/07w; 17Ob10/19y; 6Ob33/20a; 1Ob237/20i; 2021-03-02): »Wird die zweitinstanzliche Entscheidung (wegen eines verspätet eingebrachten Rekurses) vom Obersten Gerichtshof von Amts wegen als nichtig aufgehoben und wurde auf diese Verspätung von keiner der Parteien hingewiesen, so sind die Kosten der Parteien im Rekurs- und im Revisionsrekursverfahren gegenseitig aufzuheben.« Einordnung: Aufhebung als nichtig von Amts wegen ohne Hinweis einer Partei: Kosten gegenseitig aufzuheben; nicht modelliert.
* § 51, OGH **RS0035879** (`ECLI:AT:OGH0002:1938:RS0035879`, 2Ob441/38; 1Ob708/51; 2Ob461/38; 1Ob172/70; 7Ob228/70; 4Ob520/73; 7Ob9/76; 2Ob503/78; 3Ob587/78; 8Ob181/81; 6Ob572/82; 6Ob536/85; 4Ob578/89; 2Ob565/89; 8ObA169/99g; 8Ob50/16k; 2017-03-28): »Bei Bewilligung der Wiederaufnahme ist die Entscheidung über die Kosten des Wiederaufnahmeverfahrens der Entscheidung in der Hauptsache vorzubehalten.« Einordnung: Bewilligung der Wiederaufnahme: Kosten des Wiederaufnahmeverfahrens der Hauptsache vorbehalten; nicht modelliert.
* § 52, OGH **RS0129365** (`ECLI:AT:OGH0002:2014:RS0129365`, 1Ob44/14y; 2Ob33/15i; 1Ob190/15w; 7Ob118/16b; 1Ob137/16b; 1Ob163/16a; 2Ob129/16h; 1Ob110/17h; 1Ob121/17a; 5Ob34/18p; 5Ob79/18f; 5Ob84/18s; 6Ob112/18s; 4Ob175/18s; 6Ob11/19i; 5Ob196/19p; 2Ob120/20s; 5Ob202/20x; 2Ob22/22g; 6Ob46/22s; 6Ob67/22d; 2Ob81/22h; 2Ob47/23k; 1Ob36/23k; 4Ob2/24h; 7Ob25/24p; 8Ob64/23d; 6Ob92/24h; 6Ob148/24v; 2Ob101/24b; 2Ob195/24a; 2Ob179/24y; 10Ob59/24k; 3Ob45/25a; 8Ob141/24d; 5Ob196/24w; 1Ob93/25w; 5Ob72/26p; 2026-10-01): »Der in erster Instanz ausgesprochene Kostenvorbehalt nach § 52 Abs 1 ZPO erfasst nur die vom Prozesserfolg in der Hauptsache abhängigen Kosten und steht der Kostenentscheidung im Zwischenstreit nicht entgegen. Dass sich § 52 Abs 3 ZPO nur auf die mit der Entscheidung in der Sache selbst verknüpften Kostenentscheidungen bezieht, ergibt sich schon aus § 52 Abs 1 letzter Satz ZPO, zu dem die Gesetzesmaterialien (ErläutRV 981 BlgNR 24. GP 81) ausdrücklich ausführen, von der Entscheidung in der Hauptsache unabhängige Kostenentscheidungen sollen (wie bisher) sogleich gefällt werden.« Einordnung: zu § 52 Abs 1 und 3: der Kostenvorbehalt erfasst nur die vom Prozesserfolg abhängigen Kosten und steht der Kostenentscheidung im Zwischenstreit nicht entgegen; nicht modelliert.
* § 52, OGH **RS0129336** (`ECLI:AT:OGH0002:2014:RS0129336`, 6Ob133/13x; 2Ob35/16k; 2Ob175/17z; 6Ob235/18d; 8Ob55/19z; 10Ob33/20f; 6Ob129/21w; 6Ob67/22d; 8Ob42/22t; 1Ob52/24i; 2Ob47/24m; 5Ob55/24k; 1Ob83/25z; 4Ob75/25w; 9ObA13/26s; 2026-09-30): »Hat das Erstgericht von der ihm zur Verfügung stehenden Möglichkeit eines Kostenvorbehalts keinen Gebrauch gemacht, wohl aber das Berufungsgericht sowohl hinsichtlich der Kosten des Verfahrens erster Instanz als auch hinsichtlich der Kosten des Berufungsverfahrens, ist daran auch der Oberste Gerichtshof gebunden. Nach § 52 Abs 3 ZPO hat das Erstgericht die Kosten des Rechtsmittelverfahrens zu bestimmen.« Einordnung: zu § 52 Abs 3: Bindung des Obersten Gerichtshofs an den Kostenvorbehalt des Berufungsgerichts; nicht modelliert.
* § 52, OGH **RS0035964** (`ECLI:AT:OGH0002:1980:RS0035964`, 3Ob596/79; 3Ob7/91; 8Ob84/08y; 3Ob207/25z; 3Ob196/25g; 2026-03-25): »Eine Kostenteilung kommt im Falle eines teilweise erfolgreichen einseitigen Rechtsmittels nicht in Betracht, denn der § 43 Abs 1 ZPO findet nur Anwendung, wenn beiden Parteien Kosten aufgelaufen sind und beide teilweise obsiegt haben.« Einordnung: zu § 52/§ 43 Abs 1: keine Kostenteilung bei teilweise erfolgreichem einseitigem Rechtsmittel; nicht modelliert (siehe `Kosten`).
* § 54, OGH **RS0036034** (`ECLI:AT:OGH0002:1977:RS0036034`, 8Ob121/77; 2Ob88/82; 1Ob575/80; 6Ob256/06z; 1Ob70/07m; 10ObS8/12t; 18ONc1/18v; 3Ob76/26m; 2026-06-02): »Werden die Kosten der Revisionsbeantwortung nicht schon in der Rechtsmittelschrift verzeichnet, können die nicht verzeichneten Kosten - ohne dass eine Revisionsverhandlung stattfindet - nicht nachträglich geltend gemacht werden.« Einordnung: zu § 54 Abs 1: nicht verzeichnete Kosten der Revisionsbeantwortung können ohne Revisionsverhandlung nicht nachträglich geltend gemacht werden (`ersatzanspruchNach54`).
* § 54, OGH **RS0036076** (`ECLI:AT:OGH0002:1954:RS0036076`, 1Ob585/52; 1Ob415/54; 4Ob119/54; 3Ob739/54; 2Ob265/56; 4Ob320/66; 4Ob553/68; 4Ob509/79; 8Ob125/79; 4Ob303/81; 4Ob83/85 (4Ob84/85); 4Ob619/88; 8ObA263/97k; 1Ob332/97y; 1Ob190/97s; 10ObS61/02x; 8ObS16/03s; 8Ob66/09b; 8Ob67/13f; 4Ob236/22t; 5Ob8/26a; 2026-03-12): »Ergänzungsanträge nach § 54 Abs 2 ZPO sind ausschließlich von der ersten Instanz zu erledigen.« Einordnung: § 54 Abs 2: Ergänzungsanträge erledigt ausschließlich die erste Instanz (nicht modelliert; `entscheider` bildet nur Abs 2 Satz 4 ab).
* § 54, OGH **RS0127127** (`ECLI:AT:OGH0002:2011:RS0127127`, 5Ob115/11i; 2Ob56/23h; 2Ob184/25k; 2026-01-20): »§ 54 Abs 1a ZPO ist im außerstreitigen Verfahren nach dem MRG nicht anzuwenden.« Einordnung: § 54 Abs 1a gilt im außerstreitigen Verfahren nach dem MRG nicht; das Modell beschränkt sich auf das Zivilprozessverfahren.
* § 54, OGH **RS0036070** (`ECLI:AT:OGH0002:1966:RS0036070`, 8Ob299/66; 5Ob66/68; 5Ob110/68; 1Ob274/70 (1Ob275/70); 1Ob184/74; 10Ob49/13y; 6Ob211/16x; 2Ob92/18w; 2Ob153/19t; 2Ob186/21y; 7Ob126/23i; 6Ob178/24f; 2025-06-04): »Vorprozessuale Kosten können nur zuerkannt werden, wenn sie in das Kostenverzeichnis aufgenommen werden, es sei denn, dass die Akzessorietät dieses Anspruches, etwa weil der Hauptanspruch vor Erhebung der Klage befriedigt wurde, nicht gegeben ist.« Einordnung: vorprozessuale Kosten nur, wenn im Kostenverzeichnis (zu § 54 Abs 1); nicht modelliert.

## Spannungen

### Verschulden beider Parteien in § 51: Der Wortlaut nennt nur „einer der Parteien“, nach RS0035966 wird aufgehoben
**Art:** Höchstgericht

**Wortlaut:** § 51 Abs 1: „[…] wenn es zugleich einer der Parteien zum Verschulden zugerechnet werden kann, dass das Verfahren trotz des vorhandenen Aufhebungs- oder Nichtigkeitsgrundes eingeleitet oder fortgeführt wurde, oder wenn der Grund der Aufhebung im Verschulden einer Partei selbst gelegen ist, so kann dieser Partei auf Antrag oder von amtswegen der Ersatz der Kosten des aufgehobenen Verfahrens, sowie des etwaigen Rechtsmittelverfahrens auferlegt werden.“ Abs 2: „Außer diesen Fällen sind die Kosten gegenseitig aufzuheben.“ (`NOR12020183`)

**Rechtsprechung:** OGH RS0035966: »Kostenaufhebung, wenn beide Parteien ein Verschulden an der Einleitung und Fortführung des Verfahrens trotz eines Nichtigkeitsgrundes trifft.«

**Modell:** `kostenfolge51` gibt bei Verschulden beider Parteien den Ausgang `aufgehobenWegenBeiderseitigemVerschulden` (`kostenfolge51_beispiele`). Der Text sagt zu diesem Fall nichts; Abs 2 („außer diesen Fällen“) und der Rechtssatz stimmen im Ergebnis überein.

### Verschulden beider Parteien am Aufhebungsgrund selbst: RS0035966 nennt nur die Einleitung und Fortführung
**Art:** Analogie

**Wortlaut:** § 51 Abs 1: „[…] oder wenn der Grund der Aufhebung im Verschulden einer Partei selbst gelegen ist, so kann dieser Partei auf Antrag oder von amtswegen der Ersatz der Kosten des aufgehobenen Verfahrens, sowie des etwaigen Rechtsmittelverfahrens auferlegt werden.“ (`NOR12020183`)

**Rechtsprechung:** OGH RS0035966: »Kostenaufhebung, wenn beide Parteien ein Verschulden an der Einleitung und Fortführung des Verfahrens trotz eines Nichtigkeitsgrundes trifft.«

**Modell:** Der Rechtssatz betrifft die erste Alternative (Verschulden an der Einleitung oder Fortführung trotz des Grundes). `Verschulden51` fasst beide Alternativen je Partei zu einer Wertung zusammen; der Ausgang `aufgehobenWegenBeiderseitigemVerschulden` gilt dadurch auch, wenn beide Parteien den Grund der Aufhebung selbst verschuldet haben. Diese Übertragung auf die zweite Alternative ist eine Analogie und nicht durch den Rechtssatz gedeckt.

**Wortlautfragen:**

* **Welche Fristen § 126 Abs 2 ZPO verschiebt:** Die Notfristen des § 54 (14 Tage, vier Wochen) sind Fristen, bis zu deren Ende eine Handlung vorzunehmen ist; das Modell wendet `Regel.zpo126` an (Samstag, Sonntag, Feiertag, Karfreitag; der 24. Dezember zählt nicht). Eine Rückwärts- oder Höchstfrist kommt in diesem Modul nicht vor.
* **Hemmung der Notfristen (§ 222 ZPO):** § 222 Abs 1 hemmt zwischen dem 15. Juli und dem 17. August sowie dem 24. Dezember und dem 6. Jänner nur die Notfristen im Berufungs- und Revisionsverfahren sowie im Rekurs- und Revisionsrekursverfahren (Satz 2: die Notfrist wird um die Dauer oder den noch übrigen Teil verlängert); Abs 2 nimmt Berufung und Revision gegen Versäumungs- und Anerkenntnisurteile (Satz 1) und bestimmte Verfahren (Satz 2 Z 1 bis 10) aus. Die Fristen des § 54 Abs 1a und Abs 2 laufen in der Regel vor dem Gericht, das das Kostenverzeichnis prüft; ob sie im Rechtsmittelverfahren Notfristen im Sinn des § 222 sind, sagt § 54 nicht. Das Modell rechnet ohne Hemmung (`einwendungsfristEnde`, `ergaenzungsfristEnde`).
* **Wann die Frist des § 54 Abs 2 Satz 3 bei einer Zahlungspflicht beginnt:** Der Wortlaut („wenn … zahlenmäßig bekanntgegeben und wenn sie fällig oder wenn sie vorher gezahlt wird“) lässt sich so lesen: bekanntgegeben und (fällig oder vorher gezahlt); das Modell nimmt den späteren Tag aus der Bekanntgabe und dem früheren von Fälligkeit und Zahlung (`fristbeginn_beispiele`). Die Lesart ist eine eigene; der Text nennt nur die Bedingungen.
* **Die Zeiten des § 54 Abs 1:** „vor Schluss der … Verhandlung“ lässt offen, ob der Schlusstag selbst noch zählt; das Modell lässt die Übergabe bis einschließlich dieses Tages zu (`uebergabe_grenzen`).
* **Satz 1 und 2 des § 54 Abs 1 im RIS-Text** sind durch die Abkürzung „§.“ an der Stelle des Verweises auf § 52 künstlich geteilt; beide Sätze gelten für dieselbe Übergabepflicht.
* **Wem „einer der Parteien“ und „dieser Partei“ in § 51 Abs 1 gilt, wenn das Verschulden fraglich ist:** Bei offenem Verschulden einer Partei bleibt das Ergebnis `offen`, auch wenn die andere schuldlos ist (`kostenfolge51_beispiele`).

## Befunde

* **Ersatz aus Verspätung oder Zwischenfall unabhängig vom Ausgang (`ermaechtigt_beispiele`):** Der Anlass (schuldhaftes verspätetes Vorbringen oder Zwischenfall nach Verschulden oder Zufall des Gegners) und die verursachten Kosten ermächtigen das Gericht; die Höhe wird festgestellt oder nach § 273 geschätzt (`festgestellter_betrag_geht_vor`); eine bereits zugesprochene Kostenfolge muss nicht zurückgezahlt werden (`wiedererstattung_unerheblich_der_hauptsache`).
* **Rechtsmittelverfahren (`umfang50_beispiele`, `vorinstanz_nicht_massgebend`, `massstab50_beispiele`):** Ändert ein Rechtsmittelgericht die Entscheidung, entscheidet es über die Kosten des gesamten Verfahrens; die Sprüche der Vorinstanzen sind für den Ersatz nicht maßgebend; bei nachträglichem Wegfall des Rechtsschutzinteresses ist der Wegfall unbeachtlich, außer die Klärung ist unverhältnismäßig (dann freie Überzeugung).
* **§ 51: Aufhebung nur, wenn niemand schuld ist (`kostenfolge51_beispiele`):** Die Kosten sind gegenseitig aufzuheben, wenn keine Partei ein Verschulden trifft; bei Verschulden nur einer Partei kann ihr der Ersatz auferlegt werden; bei Verschulden beider hebt die Rechtsprechung auf.
* **§ 52: Entscheidung oder Vorbehalt (`vorbehalt_beispiele`, `besondere_arten_jedenfalls_unzulaessig`, `kostenentscheidung_beispiele`):** Bei Zahlungsbefehl, Wechselzahlungsauftrag, Versäumungs-, Verzichts- und Anerkenntnisurteil ist der Vorbehalt jedenfalls unzulässig, sonst nur bei anfechtbarer Entscheidung und zweckmäßigem Vorbehalt; ein unzulässiger Vorbehalt ändert nichts an der Pflicht, sofort zu entscheiden.
* **Notfristen mit Verschiebung (`einwendungsfrist_beispiele`, `ergaenzungsfrist_beispiele`, `ergaenzungsfrist_nie_kuerzer`):** Die Stellungnahme zum Kostenverzeichnis (14 Tage) und der Ergänzungsantrag (28 Tage) enden am letzten Tag, nach § 126 Abs 2 am nächsten Werktag; der 24. Dezember verschiebt nicht.
* **Das Kostenverzeichnis ist rechtzeitig bis zum Schlusstag (`uebergabe_grenzen`):** danach geht der Ersatzanspruch verloren (§ 54 Abs 1).

**Annahmen:**

* Kodierung „Norm schweigt“ (einheitlich in diesem Paket): `Option.none` bei `Option`-Ergebnissen, `Ausgang.nichtGeregelt` bei `Ausgang`-Ergebnissen; „nur“-Bedingungen sind notwendig (fehlt die Bedingung: `some false` bzw. `ausgeschlossen`, ist sie erfüllt: `none` bzw. `nichtGeregelt`, kein Umkehrschluss). `Wertung.offen` bedeutet nur eine ungeklärte Wertung oder streitige Lesart, nie Schweigen.
* Zeitpunkte sind Tage seit einem Bezugstag (`AVG.Fristen.Tag`), Feiertage kommen aus `Grundlagen.Fristende.kalender2026` (2026 und 2027); die Verschiebung nach § 126 Abs 2 ZPO gilt nur für Fristen, bis zu deren Ende etwas vorzunehmen ist.
* Beträge in ganzen Cent. Die Schätzung nach § 273 ist Eingabe (`schaetzung`).
* Eine Wertung (Verschulden, Zweckmäßigkeit des Vorbehalts, unverhältnismäßiger Aufwand) ist Eingabe ohne Voreinstellung; die Entscheidung des Gerichts im Ermessen („kann“) ist nicht modelliert, das Ergebnis ist die Ermächtigung.
* Für § 52 Abs 2 Satz 1 genügt „anfechtbar“ als Eingabe; ob eine Entscheidung durch Rechtsmittel anfechtbar ist, regeln andere Vorschriften (nicht in diesem Paket).

## Mutationstest

`tools/mutiere.py` (Lauf nach der Zweitlesung): 118 Mutanten, 100 gültig, 99 getötet, 1 überlebt, 18 ungültig. Der Überlebende vertauscht in `einwendungsfristEnde` Ereignis und Tage (gleiche Summe). `ersatzbetrag_beispiele`, `festgestellter_betrag_geht_vor` und `entstehung_beispiele` haben keinen brechenden Mutanten, weil `ersatzbetrag48`, `betragFestzustellen` und `entstehungstag` keinen gültigen haben; Handmutanten sind getötet. Die Rückgaben `ersatzanspruchNach54` (`some false` bei Verlust, sonst `none`), `kostenerkenntnisNach52` und `ermaechtigtZuspruch` (`Ausgang`) sind durch ihre Beispielsätze gebunden.

## Nicht modelliert

* Rechtsprechung zu Umsatzsteuer, Rechtsschutzversicherung, Kostenseparation im Einzelnen, Kostenvorbehalt in Sonderverfahren und zum Außerstreitverfahren: nur zitiert oder gestrichen.
* Die Rechnung der Kostenhöhe (Tarife, Quoten) steht in `ZPO.Kosten` und ist hier nicht wiederholt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48, 50, 51, 52, 53, 54 ZPO (Kostenentscheidung: Umfang, Vorbehalt, Einwendungsfrist, Ergänzungsfrist) | `kostenentscheidung_beispiele`

namespace AustrianLawLean.ZPO.Kostenentscheidung48

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Kosten (Kostenfolge)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)

/-! ## § 48: Kosten durch Verspätung und Zwischenfälle -/

/-- Anlass, der Kosten unabhängig vom Ausgang verursacht. -/
inductive Anlass48 where
  /-- Der Gegner bringt schuldhaft tatsächliche Anführungen oder Beweisanbietungen verspätet vor. -/
  | verspaetetesVorbringenSchuldhaft
  /-- Ein Zwischenfall infolge eines Verschuldens des Gegners oder eines ihm widerfahrenen Zufalls. -/
  | zwischenfallVerschuldenOderZufallDesGegners
  /-- Jeder andere Anlass (der Text sagt dazu nichts). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 48 Abs 1 Satz 1:** Wurden der Partei durch einen der beiden Anlässe Kosten verursacht (`kostenVerursacht`), kann ihr das Gericht
auf Antrag oder von Amts wegen den Ersatz dieser Kosten unabhängig vom Ausgang des Rechtsstreits zusprechen: Das Ergebnis ist die
Ermächtigung (`besteht`, Ermessen), kein Zwang; wurden keine Kosten verursacht oder liegt ein anderer Anlass vor, trifft der Satz keine Aussage (`nichtGeregelt`).
@key p48/abs1/satz1 -/
def ermaechtigtZuspruch (anlass : Anlass48) (kostenVerursacht : Bool) : Ausgang :=
  match anlass with
  | .sonstiger => .nichtGeregelt
  | _ => if kostenVerursacht then .besteht else .nichtGeregelt

/-- **§ 48 Abs 1 Satz 2:** Ist nicht oder nur mit unverhältnismäßigen Schwierigkeiten festzustellen, welche Kosten verursacht wurden
oder wie hoch sie sind, bestimmt sich der Ersatzbetrag in sinngemäßer Anwendung des § 273 (freie Überzeugung des Gerichts, `schaetzung`);
sonst ist es der festgestellte Betrag. `festgestellt = none`: nicht oder nur mit unverhältnismäßigen Schwierigkeiten feststellbar.
@key p48/abs1/satz2 -/
def ersatzbetrag48 (festgestellt : Option Nat) (schaetzung : Nat) : Nat :=
  match festgestellt with
  | some b => b
  | none => schaetzung

/-- **§ 48 Abs 2:** Wurde der Partei der Ersatz solcher Kosten bereits während des Rechtsstreits zugesprochen, ist sie zur
Wiedererstattung auch dann nicht verpflichtet, wenn sie in der Hauptsache zum Ersatz der Gerichtskosten verurteilt wird (`some false`;
ob sie dort verurteilt wird, ändert daran nichts und ist deshalb keine Eingabe); sonst trifft der Absatz keine Aussage (`none`).
@key p48/abs2 -/
def wiedererstattungspflicht (bereitsZugesprochen : Bool) : Option Bool :=
  if bereitsZugesprochen then some false else none

/-! ## § 50: Rechtsmittelverfahren -/

/-- Umfang der Kostenentscheidung eines Rechtsmittelgerichts. -/
inductive Umfang50 where
  /-- Nur die Kosten des Rechtsmittelverfahrens. -/
  | nurRechtsmittelverfahren
  /-- Auch die Kosten des gesamten vorausgegangenen Verfahrens. -/
  | gesamtesVerfahren
  /-- § 50 Abs 1 Satz 1 erfasst die Entscheidung nicht (Gericht erster Instanz). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 50 Abs 1 Satz 1:** Die §§ 40 bis 48 gelten auch für das Rechtsmittelverfahren; die Gerichte zweiter und dritter Instanz entscheiden
über die Kosten des Rechtsmittelverfahrens und, wenn sie die untergerichtliche Entscheidung ändern, über die Kosten des gesamten
vorausgegangenen Verfahrens.
@key p50/abs1/satz1 -/
def umfangKostenentscheidung (rechtsmittelgericht entscheidungGeaendert : Bool) : Umfang50 :=
  if !rechtsmittelgericht then .nichtErfasst
  else if entscheidungGeaendert then .gesamtesVerfahren else .nurRechtsmittelverfahren

/-- **§ 50 Abs 1 Satz 2:** Dass eine Partei Sprüche der unteren Instanzen für sich hat, ist für die Frage des Kostenersatzes nicht
maßgebend. Wer den Ersatz erhält, regelt § 41 (`ZPO.Kosten`); § 50 sagt dazu nichts.
@key p50/abs1/satz2 -/
def spruchVorinstanzMassgeblich : Bool := false

/-- Maßstab der Kostenentscheidung bei Wegfall des Rechtsschutzinteresses. -/
inductive Massstab50 where
  /-- Der Wegfall bleibt unberücksichtigt, die Tatsachen werden geklärt. -/
  | wegfallUnbeachtlich
  /-- Die Klärung erfordert unverhältnismäßigen Aufwand: Entscheidung nach freier Überzeugung (§ 273). -/
  | freieUeberzeugung273
  /-- Der Wegfall war nicht nachträglich: Abs 2 greift nicht. -/
  | nichtErfasst
  /-- Ob die Klärung unverhältnismäßigen Aufwand erfordert, steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 50 Abs 2:** Fällt bei einem Rechtsmittel das Rechtsschutzinteresse nachträglich weg, ist das bei der Kostenentscheidung nicht zu
berücksichtigen; würde die Klärung von Tatsachen einen unverhältnismäßigen Verfahrensaufwand erfordern (Wertung), ist nach freier
Überzeugung zu entscheiden.
@key p50/abs2 -/
def massstabAbs2 (wegfallNachtraeglich : Bool) (unverhaeltnismaessigerAufwand : Wertung) : Massstab50 :=
  if !wegfallNachtraeglich then .nichtErfasst
  else match unverhaeltnismaessigerAufwand with
    | .nein => .wegfallUnbeachtlich
    | .ja => .freieUeberzeugung273
    | .offen => .offen

/-! ## § 51: Kosten bei Aufhebung oder Nichtigerklärung des Verfahrens -/

/-- Die Partei, der Verschulden zugerechnet werden kann. -/
inductive Partei51 where
  | klaeger
  | beklagter
  deriving DecidableEq, Repr

/-- Für jede Partei: Kann ihr zum Verschulden zugerechnet werden, dass das Verfahren trotz des Aufhebungs- oder Nichtigkeitsgrundes
eingeleitet oder fortgeführt wurde, oder liegt der Grund der Aufhebung in ihrem Verschulden? (Wertungen.) -/
structure Verschulden51 where
  klaeger : Wertung
  beklagter : Wertung
  deriving DecidableEq, Repr

/-- Kostenfolge der Aufhebung. -/
inductive Kostenfolge51 where
  /-- Das Verfahren wurde nicht aufgehoben oder für nichtig erklärt: § 51 gilt nicht. -/
  | nichtErfasst
  /-- Der Partei kann der Ersatz der Kosten auferlegt werden (Ermessen). -/
  | ersatzAuferlegbar (partei : Partei51)
  /-- Die Kosten sind gegenseitig aufzuheben (Abs 2). -/
  | gegenseitigAufgehoben
  /-- Beide Parteien trifft Verschulden: Aufhebung nach RS0035966 (Rechtsprechung, nicht im Wortlaut). -/
  | aufgehobenWegenBeiderseitigemVerschulden
  /-- Das Verschulden steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 51 Abs 1 und 2:** Wird das Verfahren infolge eines Rechtsmittels oder von Amts wegen aufgehoben oder für nichtig erklärt, kann der
Partei, der das Verschulden zuzurechnen ist, der Ersatz der Kosten des aufgehobenen Verfahrens und des etwaigen Rechtsmittelverfahrens
auferlegt werden; außer diesen Fällen sind die Kosten gegenseitig aufzuheben. Trifft beide Parteien Verschulden, hebt die Rechtsprechung
auf (RS0035966, dort nur für das Verschulden an Einleitung und Fortführung; die Übertragung auf den Aufhebungsgrund selbst ist eine
Analogie, siehe Spannungen); das Modell führt das als eigenen Ausgang.
@key p51/abs1
@key p51/abs2 -/
def kostenfolge51 (aufgehoben : Bool) (v : Verschulden51) : Kostenfolge51 :=
  if !aufgehoben then .nichtErfasst
  else match v.klaeger, v.beklagter with
    | .ja, .nein => .ersatzAuferlegbar .klaeger
    | .nein, .ja => .ersatzAuferlegbar .beklagter
    | .nein, .nein => .gegenseitigAufgehoben
    | .ja, .ja => .aufgehobenWegenBeiderseitigemVerschulden
    | _, _ => .offen

/-! ## § 52: Entscheidung über die Kostenersatzpflicht -/

/-- Art der Entscheidung. -/
inductive Art52 where
  /-- Ein Urteil, das keiner der besonderen Arten angehört. -/
  | urteil
  /-- Ein Beschluss, der eine Streitsache für die Instanz vollständig erledigt. -/
  | beschlussVollstaendigErledigend
  /-- Ein anderer Beschluss. -/
  | sonstigerBeschluss
  | zahlungsbefehl
  | wechselzahlungsauftrag
  | versaeumungsurteil
  | verzichtsurteil
  | anerkenntnisurteil
  deriving DecidableEq, Repr

/-- Eine Entscheidung und die Umstände des Vorbehalts. -/
structure Entscheidung52 where
  art : Art52
  /-- Die Entscheidung ist durch ein Rechtsmittel anfechtbar. -/
  anfechtbar : Bool
  /-- Ein Vorbehalt ist wegen der Komplexität der Kostenentscheidung aus Gründen der Verfahrensökonomie zweckmäßig (Wertung). -/
  vorbehaltZweckmaessig : Wertung
  deriving DecidableEq, Repr

/-- Ob die Art eine der in Abs 2 Satz 2 genannten ist. -/
def vorbehaltAusgeschlossen (a : Art52) : Bool :=
  decide (a = .zahlungsbefehl ∨ a = .wechselzahlungsauftrag ∨ a = .versaeumungsurteil ∨ a = .verzichtsurteil ∨ a = .anerkenntnisurteil)

/-- Ob § 52 Abs 2 dem Vorbehalt der Kostenentscheidung entgegensteht. -/
inductive Vorbehalt52 where
  /-- Ein Hindernis des Abs 2 liegt vor (besondere Art der Entscheidung, nicht anfechtbar oder nicht zweckmäßig): Der Vorbehalt ist unzulässig. -/
  | ausgeschlossen
  /-- Kein Hindernis des Abs 2: Abs 2 steht dem Vorbehalt nicht entgegen (die Bedingungen sind notwendig, nicht hinreichend). -/
  | nichtAusgeschlossen
  /-- Ob der Vorbehalt zweckmäßig ist, steht nicht fest. -/
  | offen
  /-- Abs 2 betrifft die Entscheidung nicht (sonstiger Beschluss: Abs 1 Satz 3). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 52 Abs 2:** Der Vorbehalt der Kostenentscheidung ist „nur zulässig“, wenn die Entscheidung durch ein Rechtsmittel anfechtbar und der
Vorbehalt aus Gründen der Verfahrensökonomie zweckmäßig ist (Wertung): beides sind notwendige Bedingungen. Fehlt eine, ist er unzulässig
(`ausgeschlossen`); sind beide erfüllt, steht Abs 2 nicht entgegen (`nichtAusgeschlossen`); bei Zahlungsbefehl, Wechselzahlungsauftrag,
Versäumungs-, Verzichts- und Anerkenntnisurteil ist er jedenfalls unzulässig. Für einen sonstigen Beschluss gilt Abs 1 Satz 3, nicht der
Vorbehalt des Abs 2 (`nichtErfasst`).
@key p52/abs2/satz1
@key p52/abs2/satz2 -/
def vorbehaltZulaessig (e : Entscheidung52) : Vorbehalt52 :=
  if e.art = .sonstigerBeschluss then .nichtErfasst
  else if vorbehaltAusgeschlossen e.art then .ausgeschlossen
  else if !e.anfechtbar then .ausgeschlossen
  else match e.vorbehaltZweckmaessig with
    | .ja => .nichtAusgeschlossen
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- **§ 52 Abs 1 Satz 3:** In anderen Beschlüssen kann über den Ersatz der Kosten „nur insoweit“ erkannt werden, als die Ersatzpflicht vom
Ausgang der Hauptsache unabhängig ist: Ist sie abhängig, kann nicht erkannt werden (`some false`); ist sie unabhängig, sagt der Satz nicht,
dass erkannt werden kann (`none`), ebenso wenig für Entscheidungen, die kein sonstiger Beschluss sind (`none`).
@key p52/abs1/satz3 -/
def kostenerkenntnisNach52 (sonstigerBeschluss kostenpflichtUnabhaengigVomAusgang : Bool) : Option Bool :=
  if sonstigerBeschluss && !kostenpflichtUnabhaengigVomAusgang then some false else none

/-- Die Kostenentscheidung im Urteil oder erledigenden Beschluss. -/
inductive Kostenentscheidung52 where
  /-- Es ist (sofort) über die Kostenersatzpflicht zu entscheiden. -/
  | jetzt
  /-- Die Kostenentscheidung ist vorbehalten. -/
  | vorbehalten
  /-- Die Vorschrift des Abs 1 Satz 1 erfasst die Entscheidung nicht (sonstiger Beschluss: Satz 3). -/
  | nichtErfasst
  /-- Der Vorbehalt ist zulässig oder nicht? Das steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 52 Abs 1 Satz 1:** In jedem Urteil und in den Beschlüssen, die eine Streitsache für die Instanz vollständig erledigen, ist über die
Kostenersatzpflicht zu entscheiden, sofern das Gericht die Entscheidung nicht bis zur rechtskräftigen Erledigung vorbehält. Behält es
sie vor, obwohl der Vorbehalt unzulässig ist, bleibt die Pflicht, sofort zu entscheiden.
@key p52/abs1/satz1 -/
def kostenentscheidung (e : Entscheidung52) (vorbehaltErklaert : Bool) : Kostenentscheidung52 :=
  if e.art = .sonstigerBeschluss then .nichtErfasst
  else if !vorbehaltErklaert then .jetzt
  else match vorbehaltZulaessig e with
    | .nichtAusgeschlossen => .vorbehalten
    | .ausgeschlossen => .jetzt
    | .offen => .offen
    | .nichtErfasst => .nichtErfasst

/-- **§ 52 Abs 1 Satz 2:** Ein solcher Vorbehalt kann nicht angefochten werden.
@key p52/abs1/satz2 -/
def vorbehaltAnfechtbar : Bool := false

/-- **§ 52 Abs 3 Satz 1:** Hat ein Gericht die Kostenentscheidung vorbehalten, ist im weiteren Rechtsgang keine Kostenentscheidung zu
treffen (`some false`: es ist keine zu treffen); ohne Vorbehalt sagt der Satz nichts (`none`).
@key p52/abs3/satz1 -/
def kostenentscheidungImWeiterenRechtsgang (vorbehalten : Bool) : Option Bool := if vorbehalten then some false else none

/-- Das Gericht, das nach rechtskräftiger Erledigung über die Kosten entscheidet. -/
inductive Gericht52 where
  | ersteInstanz
  | rechtsmittelgericht
  deriving DecidableEq, Repr

/-- **§ 52 Abs 3 Satz 2:** Über die Verpflichtung zum Kostenersatz für das gesamte Verfahren entscheidet das Gericht erster Instanz nach
rechtskräftiger Erledigung der Streitsache.
@key p52/abs3/satz2 -/
def entscheidetNachVorbehalt : Gericht52 := .ersteInstanz

/-- Der Ausspruch im Teilurteil über die Kosten. -/
inductive Teilurteil52 where
  /-- Zugleich über die Kosten des abgeurteilten (Teil-)Anspruchs entschieden. -/
  | gleichzeitigEntschieden
  /-- Im Urteil ist auszusprechen, inwiefern die Entscheidung einem weiteren Urteil vorbehalten bleibt. -/
  | vorbehaltImUrteilAuszusprechen
  /-- Ob das Gericht „nicht in der Lage“ ist, steht nicht fest (Wertung). -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 52 Abs 4:** Ist das Gericht bei Erlassung eines Teilurteils nicht in der Lage, über den abgeurteilten Anspruch zugleich über die
Kosten zu entscheiden, ist im Urteil auszusprechen, inwiefern die Entscheidung einem weiteren Urteil vorbehalten bleibt.
@key p52/abs4 -/
def teilurteilKosten (gleichzeitigMoeglich : Wertung) : Teilurteil52 :=
  match gleichzeitigMoeglich with
  | .ja => .gleichzeitigEntschieden
  | .nein => .vorbehaltImUrteilAuszusprechen
  | .offen => .offen

/-- **§ 52 Abs 5:** Über die Verpflichtung zum Kostenersatz ist von Amts wegen zu entscheiden, wenn rechtzeitig ein Kostenverzeichnis
gelegt wurde (`some true`); sonst trifft der Absatz keine Aussage (`none`; dann ist ein Antrag zu klären).
@key p52/abs5 -/
def vonAmtsWegenZuEntscheiden (kostenverzeichnisRechtzeitig : Bool) : Option Bool :=
  if kostenverzeichnisRechtzeitig then some true else none

/-! ## § 53: Feststellung des Kostenbetrags -/

/-- **§ 53 Abs 1:** Gleichzeitig mit der Entscheidung über die Kostenersatzpflicht ist der Betrag der zu ersetzenden Kosten festzustellen,
sofern die Kosten nicht gegeneinander aufgehoben werden.
@key p53/abs1 -/
def betragFestzustellen (folge : Kostenfolge) : Bool := decide (folge ≠ .aufgehoben)

/-- **§ 53 Abs 2:** Bei mündlicher Verkündung eines Urteils oder Beschlusses, die noch schriftlich auszufertigen sind, kann die Festsetzung
des Kostenbetrags der schriftlichen Ausfertigung vorbehalten werden (`some true`); sonst trifft der Absatz keine Aussage (`none`).
@key p53/abs2 -/
def festsetzungVorbehaltbar (muendlichVerkuendet schriftlichAuszufertigen : Bool) : Option Bool :=
  if muendlichVerkuendet && schriftlichAuszufertigen then some true else none

/-! ## § 54: Kostenverzeichnis, Einwendungen, Ergänzung -/

/-- Der Weg zur Entscheidung über den Kostenersatzanspruch. -/
inductive Weg54 where
  /-- Nach einer Verhandlung; `schluss` ist der Tag des Schlusses der unmittelbar vorangehenden Verhandlung. -/
  | mitVerhandlung (schluss : Tag)
  /-- Ohne Verhandlung; `einvernehmung` ist der Tag der Einvernehmung der Partei, `antrag` der Tag des Antrags. -/
  | ohneVerhandlung (einvernehmung : Option Tag) (antrag : Tag)
  deriving DecidableEq, Repr

/-- **§ 54 Abs 1:** Das Kostenverzeichnis samt Belegen ist vor Schluss der der Entscheidung unmittelbar vorangehenden Verhandlung,
bei Beschlussfassung ohne Verhandlung bei der Einvernehmung der Partei oder gleichzeitig mit dem Antrag zu übergeben; bei sonstigem Verlust
des Ersatzanspruchs: Eine spätere Übergabe führt zum Verlust (`some false`); bei rechtzeitiger Übergabe sagt § 54 nur, dass der Anspruch nicht
nach § 54 verloren ist, nicht, dass er besteht (`none`). Das Modell rechnet die Übergabe bis einschließlich des Schlusstages, des Einvernehmungstages
oder des Antragstages als rechtzeitig.
@key p54/abs1/satz1
@key p54/abs1/satz2 -/
def ersatzanspruchNach54 (w : Weg54) (uebergabe : Tag) : Option Bool :=
  let rechtzeitig :=
    match w with
    | .mitVerhandlung s => decide (uebergabe ≤ s)
    | .ohneVerhandlung (some e) _ => decide (uebergabe ≤ e)
    | .ohneVerhandlung none a => decide (uebergabe ≤ a)
  if rechtzeitig then none else some false

/-- **§ 54 Abs 1a Satz 1 und 2:** Das am Schluss der mündlichen Streitverhandlung erster Instanz übergebene Kostenverzeichnis ist
gleichzeitig dem Gegner auszuhändigen; dieser kann binnen einer Notfrist von 14 Tagen Stellung nehmen. Letzter Tag der Frist nach
§ 125 Abs 1 und § 126 Abs 2.
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
@key p54/abs1a/satz1
@key p54/abs1a/satz2 -/
def einwendungsfristEnde (k : Fristkalender) (aushaendigung : Tag) : Tag := letzterTag (fun a => tagesfristEnde k a 14) aushaendigung

/-- Ist die Stellungnahme zum Kostenverzeichnis am Tag `eingang` rechtzeitig? -/
def stellungnahmeRechtzeitig (k : Fristkalender) (aushaendigung eingang : Tag) : Bool :=
  decide (eingang ≤ einwendungsfristEnde k aushaendigung)

/-- **§ 54 Abs 1a Satz 3:** Soweit der durch einen Rechtsanwalt vertretene Gegner gegen die verzeichneten Kosten keine begründeten
Einwendungen erhebt, hat das Gericht diese seiner Entscheidung zu Grunde zu legen (Betrag in Cent). Für einen nicht anwaltlich
vertretenen Gegner trifft der Satz keine Aussage (`none`).
@key p54/abs1a/satz3 -/
def zuGrundeZulegen (anwaltlichVertreten : Bool) (verzeichnet begruendeteEinwendungen : Nat) : Option Nat :=
  if anwaltlichVertreten then some (verzeichnet - begruendeteEinwendungen) else none

/-- **§ 54 Abs 1a Satz 4:** Ein Kostenersatz für die Einwendungen findet nicht statt.
@key p54/abs1a/satz4 -/
def kostenersatzFuerEinwendungen : Bool := false

/-- Art der weiteren Kosten für den Zeitpunkt des Entstehens. -/
inductive Kostenart54 where
  /-- Die Kosten bestehen in einer Zahlungspflicht; `gegnerHaftetSolidarisch`: mit der ersatzberechtigten Partei haftet auch deren Gegner
  solidarisch. -/
  | zahlungspflicht (gegnerHaftetSolidarisch : Bool)
  /-- Andere Kosten. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 54 Abs 2 Satz 2:** Bestehen die Kosten in einer Zahlungspflicht, gelten sie als mit deren Begründung entstanden; haftet jedoch
auch der Gegner solidarisch, erst mit der Zahlung. Für andere Kosten ist `eintritt` der Tag ihres Entstehens.
@key p54/abs2/satz2 -/
def entstehungstag (art : Kostenart54) (eintritt begruendung zahlung : Tag) : Tag :=
  match art with
  | .zahlungspflicht false => begruendung
  | .zahlungspflicht true => zahlung
  | .sonstige => eintritt

/-- Beginn der Notfrist von vier Wochen (§ 54 Abs 2 Satz 3): ab dem Entstehen der Kosten; bestehen sie aber in einer Zahlungspflicht und
ist der Gläubiger nicht der Bevollmächtigte der Partei (`glaeubigerNichtBevollmaechtigter`), beginnt sie erst, wenn der Partei die
Verbindlichkeit zahlenmäßig bekanntgegeben wurde und sie fällig ist oder vorher gezahlt wird. -/
def fristbeginn54 (entstehen : Tag) (zahlungspflichtGlaeubigerNichtBevollmaechtigter : Bool) (bekanntgegeben faellig : Tag)
    (gezahlt : Option Tag) : Tag :=
  if !zahlungspflichtGlaeubigerNichtBevollmaechtigter then entstehen
  else max bekanntgegeben (match gezahlt with | some z => min faellig z | none => faellig)

/-- **§ 54 Abs 2 Satz 3:** Der Antrag auf Ergänzung ist binnen einer Notfrist von vier Wochen zu stellen: Letzter Tag nach § 125 Abs 2
(28 Tage) und § 126 Abs 2.
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
@key p54/abs2/satz3 -/
def ergaenzungsfristEnde (k : Fristkalender) (beginn : Tag) : Tag := letzterTag (fun a => tagesfristEnde k a 28) beginn

/-- **§ 54 Abs 2 Satz 1:** Entstehen nach dem Zeitpunkt des Abs 1 weitere Kosten, deren Ersatz die Partei verlangen kann, kann sie die
Ergänzung der Entscheidung beantragen (rechtzeitig: bis zum letzten Tag der Frist).
@key p54/abs2/satz1 -/
def ergaenzungRechtzeitig (k : Fristkalender) (beginn eingang : Tag) : Bool :=
  decide (eingang ≤ ergaenzungsfristEnde k beginn)

/-- Wer über den Ergänzungsantrag entscheidet. -/
inductive Entscheider54 where
  /-- Das Gericht durch Beschluss, ohne mündliche Verhandlung. -/
  | gerichtOhneVerhandlung
  /-- Im Verfahren vor dem Gerichtshof der Vorsitzende. -/
  | vorsitzender
  deriving DecidableEq, Repr

/-- **§ 54 Abs 2 Satz 4:** Das Gericht entscheidet ohne mündliche Verhandlung durch Beschluss; im Verfahren vor dem Gerichtshof entscheidet
der Vorsitzende.
@key p54/abs2/satz4 -/
def entscheider (gerichtshof : Bool) : Entscheider54 :=
  if gerichtshof then .vorsitzender else .gerichtOhneVerhandlung

/-! ## Sätze -/

/-- § 48 Abs 1 Satz 1: Alle Ausgänge: Anlass und Kosten: besteht; keine Kosten oder sonstiger Anlass: nicht geregelt. -/
theorem ermaechtigt_beispiele :
    ermaechtigtZuspruch .verspaetetesVorbringenSchuldhaft true = .besteht ∧
    ermaechtigtZuspruch .zwischenfallVerschuldenOderZufallDesGegners true = .besteht ∧
    ermaechtigtZuspruch .zwischenfallVerschuldenOderZufallDesGegners false = .nichtGeregelt ∧
    ermaechtigtZuspruch .sonstiger true = .nichtGeregelt ∧ ermaechtigtZuspruch .sonstiger false = .nichtGeregelt := by decide

/-- § 48 Abs 1 Satz 2: Der festgestellte Betrag geht der Schätzung vor. -/
theorem ersatzbetrag_beispiele :
    ersatzbetrag48 (some 12000) 9000 = 12000 ∧ ersatzbetrag48 none 9000 = 9000 := by decide

theorem festgestellter_betrag_geht_vor (b s : Nat) : ersatzbetrag48 (some b) s = b := rfl

/-- § 48 Abs 2: Ist der Ersatz schon zugesprochen, besteht keine Pflicht zur Wiedererstattung, gleich ob in der Hauptsache zum Ersatz der
Gerichtskosten verurteilt wird. -/
theorem wiedererstattung_unerheblich_der_hauptsache :
    wiedererstattungspflicht true = some false := rfl

theorem wiedererstattung_sonst_nicht_geregelt : wiedererstattungspflicht false = none := rfl

/-- § 50 Abs 1 Satz 1: Alle Ausgänge. -/
theorem umfang50_beispiele :
    umfangKostenentscheidung true true = .gesamtesVerfahren ∧
    umfangKostenentscheidung true false = .nurRechtsmittelverfahren ∧
    umfangKostenentscheidung false true = .nichtErfasst ∧ umfangKostenentscheidung false false = .nichtErfasst := by decide

/-- Dokumentationssatz zu § 50 Abs 1 Satz 2: Der Text nennt die Sprüche der unteren Instanzen für den Kostenersatz „nicht maßgebend“. Wer den
Ersatz zugesprochen erhält, sagt § 41 (`ZPO.Kosten`), nicht § 50; der Satz beweist nichts über den Ersatzanspruch selbst. -/
theorem vorinstanz_nicht_massgebend : spruchVorinstanzMassgeblich = false := rfl

/-- § 50 Abs 2: Alle Ausgänge. -/
theorem massstab50_beispiele :
    massstabAbs2 true .nein = .wegfallUnbeachtlich ∧ massstabAbs2 true .ja = .freieUeberzeugung273 ∧
    massstabAbs2 true .offen = .offen ∧ massstabAbs2 false .ja = .nichtErfasst := by decide

/-- § 51: Alle Ausgänge der Kostenfolge. -/
theorem kostenfolge51_beispiele :
    kostenfolge51 false ⟨.ja, .nein⟩ = .nichtErfasst ∧
    kostenfolge51 true ⟨.ja, .nein⟩ = .ersatzAuferlegbar .klaeger ∧
    kostenfolge51 true ⟨.nein, .ja⟩ = .ersatzAuferlegbar .beklagter ∧
    kostenfolge51 true ⟨.nein, .nein⟩ = .gegenseitigAufgehoben ∧
    kostenfolge51 true ⟨.ja, .ja⟩ = .aufgehobenWegenBeiderseitigemVerschulden ∧
    kostenfolge51 true ⟨.offen, .nein⟩ = .offen ∧ kostenfolge51 true ⟨.offen, .ja⟩ = .offen := by decide

/-- § 51: Ein feststehendes Verschulden der einen Partei bei feststehendem Nichtverschulden der anderen gilt unabhängig vom Rest. -/
theorem verschulden_klaeger_feststehend (aufgehoben : Bool) (h : aufgehoben = true) :
    kostenfolge51 aufgehoben ⟨.ja, .nein⟩ = .ersatzAuferlegbar .klaeger := by
  subst h; rfl

/-- § 52 Abs 2: Zulässigkeit des Vorbehalts: Der Ausschluss der besonderen Arten schlägt eine offene Zweckmäßigkeit (feststehend schlägt
offen). -/
theorem vorbehalt_beispiele :
    vorbehaltZulaessig ⟨.urteil, true, .ja⟩ = .nichtAusgeschlossen ∧ vorbehaltZulaessig ⟨.urteil, true, .nein⟩ = .ausgeschlossen ∧
    vorbehaltZulaessig ⟨.urteil, true, .offen⟩ = .offen ∧ vorbehaltZulaessig ⟨.urteil, false, .ja⟩ = .ausgeschlossen ∧
    vorbehaltZulaessig ⟨.urteil, false, .offen⟩ = .ausgeschlossen ∧
    vorbehaltZulaessig ⟨.versaeumungsurteil, true, .ja⟩ = .ausgeschlossen ∧
    vorbehaltZulaessig ⟨.anerkenntnisurteil, true, .offen⟩ = .ausgeschlossen ∧
    vorbehaltZulaessig ⟨.zahlungsbefehl, true, .ja⟩ = .ausgeschlossen ∧
    vorbehaltZulaessig ⟨.wechselzahlungsauftrag, true, .ja⟩ = .ausgeschlossen ∧
    vorbehaltZulaessig ⟨.verzichtsurteil, true, .ja⟩ = .ausgeschlossen ∧
    vorbehaltZulaessig ⟨.sonstigerBeschluss, true, .ja⟩ = .nichtErfasst ∧
    vorbehaltZulaessig ⟨.beschlussVollstaendigErledigend, true, .ja⟩ = .nichtAusgeschlossen := by decide

/-- § 52 Abs 2 Satz 2: Bei den besonderen Arten ist der Vorbehalt jedenfalls unzulässig, was immer die Zweckmäßigkeit ist. -/
theorem besondere_arten_jedenfalls_unzulaessig (a : Art52) (h : vorbehaltAusgeschlossen a = true) (t : Bool) (w : Wertung) :
    vorbehaltZulaessig ⟨a, t, w⟩ = .ausgeschlossen := by
  have hs : a ≠ Art52.sonstigerBeschluss := by
    intro e; subst e; simp [vorbehaltAusgeschlossen] at h
  simp [vorbehaltZulaessig, h, hs]

/-- § 52 Abs 1 Satz 1 und 3: Alle Ausgänge. -/
theorem kostenentscheidung_beispiele :
    kostenentscheidung ⟨.urteil, true, .ja⟩ true = .vorbehalten ∧
    kostenentscheidung ⟨.urteil, true, .ja⟩ false = .jetzt ∧
    kostenentscheidung ⟨.urteil, true, .nein⟩ true = .jetzt ∧
    kostenentscheidung ⟨.urteil, true, .offen⟩ true = .offen ∧
    kostenentscheidung ⟨.anerkenntnisurteil, true, .ja⟩ true = .jetzt ∧
    kostenentscheidung ⟨.zahlungsbefehl, true, .ja⟩ true = .jetzt ∧
    kostenentscheidung ⟨.urteil, true, .ja⟩ true ≠ .nichtErfasst ∧
    kostenentscheidung ⟨.sonstigerBeschluss, true, .ja⟩ true = .nichtErfasst ∧
    kostenerkenntnisNach52 true false = some false ∧ kostenerkenntnisNach52 true true = none ∧
    kostenerkenntnisNach52 false false = none ∧ kostenerkenntnisNach52 false true = none := by decide

/-- § 52 Abs 1 Satz 2, Abs 3, Abs 4 und Abs 5. -/
theorem abs3_bis_abs5_beispiele :
    vorbehaltAnfechtbar = false ∧ kostenentscheidungImWeiterenRechtsgang true = some false ∧
    kostenentscheidungImWeiterenRechtsgang false = none ∧ entscheidetNachVorbehalt = .ersteInstanz ∧
    teilurteilKosten .ja = .gleichzeitigEntschieden ∧ teilurteilKosten .nein = .vorbehaltImUrteilAuszusprechen ∧
    teilurteilKosten .offen = .offen ∧
    vonAmtsWegenZuEntscheiden true = some true ∧ vonAmtsWegenZuEntscheiden false = none := by decide

/-- § 53: Der Betrag ist festzustellen, außer bei Aufhebung; Vorbehalt der Festsetzung nur bei mündlicher Verkündung mit schriftlicher
Ausfertigung. -/
theorem betrag_beispiele :
    betragFestzustellen .aufgehoben = false ∧ betragFestzustellen .beklagterErsetztAlles = true ∧
    betragFestzustellen .klaegerErsetztAlles = true ∧ betragFestzustellen (.geteilt 3 4) = true ∧
    festsetzungVorbehaltbar true true = some true ∧ festsetzungVorbehaltbar true false = none ∧
    festsetzungVorbehaltbar false true = none := by decide

/-- § 54 Abs 1, beidseitig: Am Schlusstag der Verhandlung ist die Übergabe noch rechtzeitig, am Tag danach nicht; ohne Verhandlung zählt die
Einvernehmung, sonst der Antrag. -/
theorem uebergabe_grenzen :
    ersatzanspruchNach54 (.mitVerhandlung 100) 100 = none ∧ ersatzanspruchNach54 (.mitVerhandlung 100) 101 = some false ∧
    ersatzanspruchNach54 (.ohneVerhandlung (some 90) 95) 90 = none ∧ ersatzanspruchNach54 (.ohneVerhandlung (some 90) 95) 91 = some false ∧
    ersatzanspruchNach54 (.ohneVerhandlung none 95) 95 = none ∧ ersatzanspruchNach54 (.ohneVerhandlung none 95) 96 = some false := by decide

/-- § 54 Abs 1a Satz 2, beidseitig: Aushändigung am Freitag, 4. 12. 2026: Ende Freitag, 18. 12.; die Stellungnahme am 18. 12. ist rechtzeitig,
am 19. 12. nicht. Aushändigung am Montag, 7. 12.: Ende Montag, 21. 12. Aushändigung am Donnerstag, 10. 12.: Ende Donnerstag, 24. 12. (der
24. Dezember ist nach § 126 Abs 2 ZPO kein freier Tag). Aushändigung am Samstag, 12. 12.: Das rechnerische Ende Samstag, 26. 12. (auch
Feiertag) rückt über Sonntag auf Montag, 28. 12. -/
theorem einwendungsfrist_beispiele :
    einwendungsfristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2026 12 18 ∧
    stellungnahmeRechtzeitig kalender2026 (tagNr 2026 12 4) (tagNr 2026 12 18) = true ∧
    stellungnahmeRechtzeitig kalender2026 (tagNr 2026 12 4) (tagNr 2026 12 19) = false ∧
    einwendungsfristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2026 12 21 ∧
    einwendungsfristEnde kalender2026 (tagNr 2026 12 10) = tagNr 2026 12 24 ∧
    einwendungsfristEnde kalender2026 (tagNr 2026 12 12) = tagNr 2026 12 28 := by decide

/-- § 54 Abs 1a Satz 3 und 4. -/
theorem einwendungen_beispiele :
    zuGrundeZulegen true 100000 0 = some 100000 ∧ zuGrundeZulegen true 100000 30000 = some 70000 ∧
    zuGrundeZulegen false 100000 0 = none ∧ kostenersatzFuerEinwendungen = false := by decide

/-- § 54 Abs 2: Entstehen der Kosten. -/
theorem entstehung_beispiele :
    entstehungstag (.zahlungspflicht false) 5 10 20 = 10 ∧ entstehungstag (.zahlungspflicht true) 5 10 20 = 20 ∧
    entstehungstag .sonstige 5 10 20 = 5 := by decide

/-- § 54 Abs 2 Satz 3: Fristbeginn bei Zahlungspflicht eines nicht bevollmächtigten Gläubigers: Bekanntgabe am Tag 10, Fälligkeit Tag 20: Beginn
Tag 20; bei früherer Zahlung (Tag 15) Beginn Tag 15; wird vor der Bekanntgabe gezahlt (Tag 5), beginnt die Frist mit der Bekanntgabe (Tag 10). -/
theorem fristbeginn_beispiele :
    fristbeginn54 3 false 10 20 none = 3 ∧ fristbeginn54 3 true 10 20 none = 20 ∧
    fristbeginn54 3 true 10 20 (some 15) = 15 ∧ fristbeginn54 3 true 10 20 (some 5) = 10 ∧
    fristbeginn54 3 true 10 20 (some 25) = 20 := by decide

/-- § 54 Abs 2 Satz 3, beidseitig: Beginn Montag, 7. 12. 2026 (Werktag): vier Wochen später Montag, 4. 1. 2027; der Antrag am 4. 1. ist
rechtzeitig, am 5. 1. nicht. Beginn Freitag, 4. 12.: 28 Tage später ist Freitag, 1. 1. 2027 (Feiertag), das Ende rückt auf Montag, 4. 1. -/
theorem ergaenzungsfrist_beispiele :
    ergaenzungsfristEnde kalender2026 (tagNr 2026 12 7) = tagNr 2027 1 4 ∧
    ergaenzungRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2027 1 4) = true ∧
    ergaenzungRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2027 1 5) = false ∧
    ergaenzungsfristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 1 4 := by decide

/-- § 54 Abs 2 Satz 3: Die Verschiebung macht die Frist nie kürzer. -/
theorem ergaenzungsfrist_nie_kuerzer (k : Fristkalender) (b : Tag) : b + 28 ≤ ergaenzungsfristEnde k b := by
  exact AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020.letzterTag_nie_frueher _ b 28
    (fun a => AustrianLawLean.Grundlagen.Fristende.verschiebe_nie_frueher _ _ _ _)

/-- § 54 Abs 2 Satz 4. -/
theorem entscheider_beispiele :
    entscheider false = .gerichtOhneVerhandlung ∧ entscheider true = .vorsitzender := by decide

end AustrianLawLean.ZPO.Kostenentscheidung48
