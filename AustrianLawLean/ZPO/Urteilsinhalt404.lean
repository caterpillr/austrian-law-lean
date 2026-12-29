import AustrianLawLean.ZPO.Bevollmaechtigte34

/-!
# Urteilsinhalt, Bindung an die Anträge, Leistungsfrist, Rechtskraft (§§ 404, 405, 406, 407, 408, 409, 410, 411 ZPO)

Das Modul erfasst, was das Urteil enthalten darf und muss: die Erledigung aller Hauptsacheanträge und das gemeinschaftliche Urteil bei verbundenen Rechtsstreitigkeiten (§ 404), die Bindung des Gerichts an die Anträge (§ 405), die Fälligkeit bei der Verurteilung und die Alimente für die Zukunft (§ 406), die Sicherheitsleistung bei Geldrenten (§ 407), die Entschädigung für mutwillige Prozessführung (§ 408, in der Fassung für Klagen bis 23. Dezember 2026; für spätere Klagen rechnet `AustrianLawLean.ZPO.AntiSlappUrteil.entschaedigung408`), die Leistungsfrist mit ihrem Beginn (§ 409), die Lösungsbefugnis (§ 410) und die Rechtskraft des Urteils mit ihrem Umfang (§ 411). Unbestimmte Begriffe („offenbar notwendig“, „offenbar mutwillig“, „erheblich verschlechtert“) sind Wertungen der Eingabe; die Leistungsfrist wird als materielle Frist gerechnet (`Grundlagen.Fristende`, `Regel.zivilrecht`), die Verschiebung nach § 126 Abs 2 ZPO steht als Gegenlesart daneben.

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 404 (`NOR12020541`), § 405 (`NOR12020542`), § 406 (`NOR12020543`), § 407 (`NOR12020544`), § 408 (`NOR40283025`), § 409 (`NOR12020546`), § 410 (`NOR12020547`), § 411 (`NOR12020548`).

Zitate:
* **§ 404 ZPO:**
  * § 404 Abs 1: „Das in der Hauptsache gefällte Urtheil hat alle die Hauptsache betreffenden Anträge zu erledigen, sofern nicht über einzelne dieser Anträge bereits früher entschieden wurde oder dieselben einer abgesonderten Erledigung vorbehalten werden.“
  * § 404 Abs 2: „Mehrere Rechtsstreitigkeiten, die nach § 187 zu gemeinsamer Verhandlung verbunden wurden, können durch ein gemeinschaftliches Urteil entschieden werden, wenn die Verbindung der Verhandlung nicht schon vor Fällung des Urteiles aufgehoben oder nicht über einen der verbundenen Prozesse gemäß § 390 durch besonderes Urteil entschieden wurde.“
* **§ 405 ZPO:**
  * § 405 Satz 1: „Das Gericht ist nicht befugt, einer Partei etwas zuzusprechen, was nicht beantragt ist.“
  * § 405 Satz 2: „Dies gilt insbesondere von Früchten, Zinsen und anderen Nebenforderungen.“
* **§ 406 ZPO:**
  * § 406 Satz 1: „Die Verurtheilung zu einer Leistung ist nur zulässig, wenn die Fälligkeit zur Zeit der Urtheilsschöpfung bereits eingetreten ist.“
  * § 406 Satz 2: „Bei Ansprüchen auf Alimente kann auch zu Leistungen verurtheilt werden, welche erst nach Erlassung des Urtheiles fällig werden.“
* **§ 407 ZPO:**
  * § 407 Abs 1 Satz 1: „Bei Verurtheilung zur Entrichtung einer Geldrente wegen Tödtung, Körperverletzung oder Freiheitsentziehung kann das Gericht, wenn eine Sicherstellung der künftigen Zahlungen offenbar nothwendig erscheint, auf Antrag im Urtheile auch auf Sicherheitsleistung erkennen.“
  * § 407 Abs 1 Satz 2: „Wenngleich im Processe ein solcher Antrag nicht gestellt wurde, kann der Berechtigte nachträglich im Wege der Klage Sicherheitsleistung verlangen, falls die Vermögensverhältnisse des Verpflichteten sich inzwischen erheblich verschlechtert haben.“
  * § 407 Abs 2: „Unter derselben Voraussetzung kann der Berechtigte eine Erhöhung der im Urtheile bestimmten Sicherheit mittels Klage begehren.“
* **§ 408 ZPO:**
  * § 408 Abs 1 (Fassung für Klagen bis 23. Dezember 2026, `NOR12020545`): „Findet das Gericht, dass die unterliegende Partei offenbar muthwillig Process geführt hat, so kann es dieselbe auf Antrag der siegenden Partei zur Leistung eines entsprechenden Entschädigungsbetrages verurtheilen.“
  * § 408 Abs 2: „Durch die Verhandlung über diesen Antrag darf die Entscheidung in der Hauptsache nicht aufgehalten werden.“
  * § 408 Abs 3: „Dieser Entschädigungsbetrag ist vom Gericht nach freier Überzeugung zu bestimmen.“
* **§ 409 ZPO:**
  * § 409 Abs 1 Satz 1: „Wenn in einem Urtheile die Verbindlichkeit zu einer Leistung auferlegt wird, ist zugleich auch die Frist für diese Leistung zu bestimmen.“
  * § 409 Abs 1 Satz 2: „Diese Frist beträgt, sofern in diesem Gesetze nicht etwas anderes bestimmt ist, vierzehn Tage.“
  * § 409 Abs 2 Satz 1: „Wird jedoch die Pflicht zur Verrichtung einer Arbeit oder eines Geschäftes auferlegt, so hat das Gericht zur Erfüllung der Verbindlichkeit mit Berücksichtigung der persönlichen Verhältnisse des Verpflichteten eine angemessene Frist zu bestimmen.“
  * § 409 Abs 2 Satz 2: „Hiebei ist insbesondere auch darauf zu achten, dass der Verpflichtete durch die zu verrichtende Handlung nicht an der rechtzeitigen Vornahme der Saat-, Schnitt- oder Weinlesearbeiten gehindert wird.“
  * § 409 Abs 3: „Die Fristen sind, wenn gegen das Urteil innerhalb der Rechtsmittelfrist kein Rechtsmittel eingelegt oder wenn das eingelegte Rechtsmittel vor der Entscheidung der höheren Instanz zurückgenommen (§ 484) wurde, von dem Tage an zu berechnen, mit dem das Urteil gegenüber der zur Leistung verpflichteten Person wirksam geworden ist (§ 416), sonst von dem Tage nach Eintritt der Rechtskraft.“
* **§ 410 ZPO:**
  * § 410: „Wird in einem Urtheile ein Gegenstand zuerkannt, der nicht in einem Geldbetrage besteht, so ist zugleich auszusprechen, dass sich der Beklagte durch Zahlung des Geldbetrages, welchen der Kläger in der Klage oder während der Verhandlung anstatt dieses Gegenstandes anzunehmen sich bereit erklärt hat, von der Leistung dieses Gegenstandes befreien könne.“
* **§ 411 ZPO:**
  * § 411 Abs 1 Satz 1: „Durch ein Rechtsmittel nicht mehr anfechtbare Urtheile sind der Rechtskraft insoweit theilhaft, als in dem Urtheile über einen durch Klage oder Widerklage geltend gemachten Anspruch oder über ein im Laufe des Processes streitig gewordenes Rechtsverhältnis oder Recht entschieden ist, hinsichtlich dessen gemäß §§.“
  * § 411 Abs 1 Satz 2: „236 oder 259 die Feststellung des Bestehens oder Nichtbestehens begehrt wurde.“
  * § 411 Abs 1 Satz 3: „Die Entscheidung über den Bestand oder Nichtbestand einer vom Beklagten zur Compensation geltend gemachten Gegenforderung ist der Rechtskraft nur bis zur Höhe des Betrages theilhaft, mit welchem aufgerechnet werden soll.“
  * § 411 Abs 2: „Die Rechtskraft des Urtheiles ist von amtswegen zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 404 (5 Treffer), § 405 (335 Treffer), § 406 (124 Treffer), § 407 (6 Treffer), § 408 (20 Treffer), § 409 (37 Treffer), § 410 (28 Treffer), § 411 (577 Treffer; für § 411 am 18. Dezember 2026 nachgetragen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 404, OGH **RS0006324** (`ECLI:AT:OGH0002:1961:RS0006324`, 6Ob416/61; 1961-11-08): »Unzulässigkeit (Nichtigkeit) bedingter Entscheidungen.« Einordnung: Bedingte Entscheidungen sind unzulässig (nichtig); modelliert in `bedingteEntscheidungZulaessig`.
* § 404, OGH **RS0037168** (`ECLI:AT:OGH0002:1990:RS0037168`, 3Ob131/90 (3Ob132/90, 3Ob133/90); 1990-12-19): »Ergeht in verbundenen Rechtssachen eine gemeinsame Entscheidung, so ist sie dem gemeinsamen Parteienvertreter nur einmal zuzustellen; andernfalls ist nur die erste Zustellung maßgeblich.« Einordnung: In verbundenen Rechtssachen ist die gemeinsame Entscheidung dem gemeinsamen Parteienvertreter nur einmal zuzustellen; Zustellungsrecht, nicht modelliert (Abs 2 ist in `gemeinschaftlichesUrteil` abgebildet); nicht modelliert.
* § 404, OGH **RS0040898** (`ECLI:AT:OGH0002:1984:RS0040898`, 3Ob592/84 (3Ob593/84); 1984-12-12): »Eine spruchmäßige "Feststellung", daß die Stellung einer bestimmten Art des Begehrens, etwa eines Leistungsbegehrens, zur Durchsetzung eines bestimmten Anspruches ungeachtet seiner mangelnden materiellen Berechtigung an sich "richtig", nämlich zur Durchsetzung dieses Anspruches geeignet, sei, ist in den Zivilverfahrensvorschriften nicht vorgesehen.« Einordnung: Eine spruchmäßige ‚Feststellung‘, dass die Stellung eines bestimmten Begehrens zur Durchsetzung des Anspruchs richtig war, ist nicht zulässig; Spruchfassung im Einzelfall, nicht modelliert; nicht modelliert.
* § 404, OGH **RS0040903** (`ECLI:AT:OGH0002:1977:RS0040903`, 4Ob126/77; 1977-10-11): »Der abweisliche Teil des Urteilstenors muß den gesamten abgewiesenen Teil des Klagebegehrens umfassen.« Einordnung: Der abweisliche Teil des Urteilstenors muss den gesamten abgewiesenen Teil des Klagebegehrens umfassen; modelliert in `abweisungUmfasstAllesAbgewiesene`.
* § 404, OGH **RS0040916** (`ECLI:AT:OGH0002:1977:RS0040916`, 4Ob126/77; 1977-10-11): »Geht aus den Entscheidungsgründen des Urteils des Berufungsgerichtes eindeutig hervor, daß es im Gegensatz zum Urteilstenor den gesamten Mehrbetrag abweisen wollte, liegt nur ein Versehen in der Formulierung vor, dem im Urteil des OGH (hier durch den Wegfall eines die Maßgabebestätigung enthaltenden überflüssigen Zusatzes des Berufungsgerichtes) Rechnung zu tragen war.« Einordnung: Geht aus den Gründen eindeutig ein anderer Wille hervor als der Tenor ausdrückt, liegt nur ein Formulierungsversehen vor; das ist der Fall der Berichtigung (siehe Modul zu §§ 419 bis 424); nicht modelliert.
* § 405, OGH **RS0008751** (`ECLI:AT:OGH0002:1972:RS0008751`, 1Ob115/72; 4Ob564/73; 7Ob209/75; 7Ob638/76; 1Ob723/76; 1Ob657/78; 3Ob583/84; 1Ob575/86; 1Ob552/87; 2Ob610/87; 1Ob524/90; 1Ob581/90; 7Ob671/90; 7Ob550/91; 4Ob565/91; 4Ob507/92; 7Ob541/93; 1Ob4/93; 1Ob607/94; 8Ob522/94; 9Ob513/95; 7Ob1641/95; 5Ob197/97z; 7Ob190/99p; 8Ob91/07a; 5Ob247/12b; 3Ob241/12f; 2Ob42/13k; 3Ob75/26i; 2026-07-20): »Es gibt außerstreitige Verfahren, in denen das Antragsprinzip uneingeschränkt herrscht, so insbesonders auch bei der Regelung der Gemeinschaftsverhältnisse zwischen Miteigentümer. In solchen Fällen ist das Gericht an den Sachantrag gebunden, es finden also die Bestimmungen des § 405 ZPO sinngemäß Anwendung (Fasching III 658).« Einordnung: In außerstreitigen Verfahren mit uneingeschränktem Antragsprinzip ist das Gericht an den Sachantrag gebunden und § 405 sinngemäß anzuwenden; außerstreitiges Verfahren, nicht modelliert; nicht modelliert.
* § 405, OGH **RS0010393** (`ECLI:AT:OGH0002:1979:RS0010393`, 5Ob626/79; 5Ob714/79; 5Ob658/83; 2Ob611/83; 3Ob536/93; 7Ob117/25v; 4Ob76/25t; 2026-03-26): »Die Unterlassungsklage ist ein Mittel des vorbeugenden Rechtsschutzes und kann bereits vorgefallene, der Vergangenheit angehörige Zuwiderhandlungen nicht mehr ungeschehen machen. Ein Anspruch auf Unterlassung seiner Handlung, die bereits geschehen ist und nicht mehr vorgenommen werden kann, ist denkunmöglich.« Einordnung: Die Unterlassungsklage kann bereits vorgefallene Zuwiderhandlungen nicht ungeschehen machen; materielles Unterlassungsrecht, nicht modelliert; nicht modelliert.
* § 405, OGH **RS0031014** (`ECLI:AT:OGH0002:1961:RS0031014`, 5Ob22/61; 2Ob286/67; 2Ob45/74; 2Ob70/78; 5Ob662/79; 1Ob710/80; 4Ob342/80 (4Ob343/80); 2Ob149/83; 14Ob188/86; 8Ob59/87; 2Ob6/88 (2Ob7/88); 1Ob660/89; 1Ob537/90; 6Ob653/90; 1Ob666/90; 8Ob672/89; 1Ob617/91; 3Ob241/97f; 2Ob333/98d; 7Ob113/98p; 6Ob30/00f; 4Ob188/00a; 9ObA307/00p; 1Ob294/00t; 1Ob291/00a; 1Ob26/01g; 10Ob29/01i; 1Ob188/01f; 2Ob34/02t; 6Ob86/02v; 8Ob294/01w; 8ObA22/02x; 1Ob110/02m; 8Ob135/03s; 9ObA13/04h; 9Ob114/04m; 9ObA7/04a; 8Ob121/04h; 7Ob105/05z; 6Ob51/05a; 6Ob275/05t; 9Ob45/05s; 4Ob241/05b; 8ObA18/06i; 1Ob99/07a; 4Ob240/07h; 7Ob139/08d; 10Ob63/08z; 3Ob72/09y; 3Ob258/09a; 6Ob258/09y (6Ob259/09w); 1Ob58/10a; 4Ob173/10k; 8Ob6/10f; 10Ob49/11w; 6Ob21/12z; 9Ob4/12x; 8Ob55/12i; 4Ob168/12b; 1Ob111/13z; 10Ob37/13h; 4Ob131/13p; 3Ob191/13d; 4Ob182/14i; 7Ob49/15d; 4Ob42/15b; 4Ob91/15h; 4Ob95/15x; 7Ob59/15z; 4Ob241/14s; 4Ob159/15h; 7Ob118/15a; 7Ob178/15z; 6Ob214/16p; 9ObA117/15v; 4Ob199/16t; 6Ob190/16h; 7Ob67/17d; 4Ob137/17a; 1Ob141/17t; 8Ob97/18z; 10Ob61/18w; 8Ob131/18z; 2Ob238/17i; 2Ob139/18g; 4Ob105/19y; 17Ob18/19z; 1Ob177/19i; 6Ob171/19v; 2Ob67/20x; 4Ob187/20h; 8Ob91/20w; 6Ob239/20w; 2Ob65/20b; 4Ob160/21i; 5Ob177/21x; 4Ob81/22y; 4Ob230/22k; 7Ob166/22w; 7Ob22/23w; 1Ob96/23h; 5Ob32/23a; 1Ob77/23i; 1Ob93/23t; 9Ob76/24b; 4Ob110/24s; 9Ob2/25x; 1Ob166/24d; 7Ob25/25i; 4Ob173/24f; 10Ob38/25y; 7Ob80/26d; 2026-06-24): »Jeder von mehreren in einer Klage geltend gemachten Schadenersatzansprüchen muss ziffernmäßig bestimmt und individualisiert sein. Der Kläger kann daher nicht verlangen, dass ihm ein vom Gericht vorgenommener Abstrich beim Schmerzengeld als weiterer Verdienstentgang zuerkannt werde.« Einordnung: Jeder von mehreren Schadenersatzansprüchen muss ziffernmäßig bestimmt und individualisiert sein; ein Abstrich beim Schmerzengeld darf nicht als Verdienstentgang zugesprochen werden; Bestimmtheit der Klage, nicht modelliert; nicht modelliert.
* § 405, OGH **RS0037485** (`ECLI:AT:OGH0002:1972:RS0037485`, 1Ob108/72; 8Ob85/72 (8Ob129/72); 7Ob85/74 (7Ob129/74); 2Ob134/75; 7Ob642/76; 7Ob578/77; 4Ob571/78; 1Ob560/80; 7Ob622/80; 5Ob697/80; 4Ob147/80; 1Ob544/83; 7Ob732/83 (7Ob733/83-7Ob738/83); 8Ob579/85; 7Ob648/87; 2Ob688/87; 1Ob544/88; 7Ob597/88; 7Ob641/89; 2Ob72/90; 1Ob618/91; 1Ob565/92; 3Ob554/94; 6Ob644/94; 2Ob522/95; 6Ob193/98w; 1Ob11/99w; 9ObA144/00t; 6Ob226/00d; 2Ob255/07z; 6Ob2/09a; 7Ob245/09v; 9Ob43/09b; 1Ob130/12t; 8Ob126/12f; 4Ob93/13z; 10Ob5/14d; 4Ob25/14a; 8Ob13/14s; 8Ob104/14y; 3Ob234/14d; 8Ob52/15b; 3Ob86/16t; 9Ob73/17a; 4Ob91/18p; 1Ob96/18a; 4Ob237/18h; 4Ob9/19f; 5Ob164/20h; 6Ob51/21z; 5Ob182/21g; 5Ob38/22g; 6Ob76/22b; 4Ob152/23s; 8Ob17/25w; 1Ob46/25h; 5Ob41/25b; 4Ob6/25y; 6Ob78/25a; 2026-03-18): »Auch bei Feststellungsklagen ist der Zuspruch eines minus zulässig. Eine Überschreitung des § 405 ZPO liegt hiebei dann nicht vor, wenn entweder ein quantitativ geringerer Umfang des Rechtes, dessen Feststellung begehrt wird, urteilsmäßig festgestellt wird oder aber an Stelle des begehrten Rechtes ein qualitativ geringeres Recht festgestellt wird, das aber begrifflich in dem Recht oder Rechtsverhältnis, dessen Feststellung begehrt wird, zur Gänze seine Deckung findet.« Einordnung: Auch bei Feststellungsklagen ist der Zuspruch eines Minus zulässig, ohne § 405 zu überschreiten; modelliert in `zuspruchInnerhalbAntrag`.
* § 405, OGH **RS0037551** (`ECLI:AT:OGH0002:1968:RS0037551`, 8Ob92/68; 6Ob258/69; 2Ob307/70 (2Ob308/70); 6Ob305/70; 5Ob11/71; 5Ob58/73; 3Ob51/74; 4Ob506/75; 4Ob540/75; 5Ob101/75; 7Ob503/76; 1Ob746/76; 1Ob762/76; 1Ob603/77; 2Ob188/77 (2Ob189/77); 1Ob719/78; 7Ob801/79; 8Ob518/80; 4Ob362/80; 8Ob520/80; 3Ob510/81; 8Ob512/81; 5Ob623/80; 7Ob36/81; 1Ob42/81; 5Ob744/81; 4Ob551/82; 4Ob519/83; 6Ob664/83; 2Ob534/86; 6Ob516/87; 4Ob314/87; 9ObA89/89; 4Ob151/89; 3Ob120/90; 1Ob557/91; 7Ob537/93; 5Ob334/98y; 5Ob162/05t; 7Ob207/10g; 7Ob194/10w; 6Ob3/11a; 8Ob99/10g; 3Ob196/10k; 8Ob110/10z; 6Ob247/10g; 1Ob182/10m; 5Ob7/11g; 8Ob74/11g; 2Ob143/10h; 6Ob218/11v; 4Ob183/12h; 10Ob36/13m; 3Ob133/13z; 1Ob38/14s; 8ObA53/14y; 9Ob10/15h; 8ObA61/15a; 5Ob246/15k; 2Ob130/16f; 9ObA115/17b; 2Ob26/17p; 5Ob17/18p; 4Ob209/19t; 5Ob199/23k; 4Ob25/24s; 5Ob161/25z; 5Ob102/25y; 2026-09-28): »Klagegrund ist das tatsächliche Vorbringen, nicht die rechtliche Beurteilung dieses Vorbringens (ZBl 1920/24 S 68 ff ua).« Einordnung: Klagegrund ist das tatsächliche Vorbringen, nicht die rechtliche Beurteilung; Streitgegenstandslehre, nicht modelliert; nicht modelliert.
* § 405, OGH **RS0037603** (`ECLI:AT:OGH0002:1977:RS0037603`, 5Ob615/77 (5Ob616/77); 5Ob117/14p; 10Ob14/17g; 3Ob70/26d; 2026-06-23): »Vor der Entscheidung über ein Klagehilfsbegehren muß über das Klagehauptbegehren und, wenn in wertender Reihenfolge zwei Hilfsbegehren gestellt wurden, über das erste Hilfsbegehren zuerst entschieden werden.« Einordnung: Vor der Entscheidung über ein Hilfsbegehren muss über das Hauptbegehren und das erste Hilfsbegehren entschieden werden; modelliert in `eventualbegehrenZuEntscheiden`.
* § 405, OGH **RS0037610** (`ECLI:AT:OGH0002:1950:RS0037610`, 1Ob271/49; 2Ob873/23; 2Ob134/50; 3Ob292/51; 2Ob520/53; 2Ob594/53; 1Ob833/53; 1Ob995/53; 3Ob589/54; 1Ob921/54; 1Ob418/55; 1Ob575/55; 3Ob223/54; 1Ob493/56; 7Ob599/57; 5Ob348/58; 5Ob594/59; 5Ob381/61; 3Ob37/62; 8Ob83/62; 8Ob92/62; 1Ob205/62; 2Ob66/62; 5Ob342/62; 5Ob41/63; 5Ob36/63; 8Ob157/63; 1Ob104/63; 4Ob511/64; 6Ob86/64; 6Ob141/64; 6Ob324/64; 6Ob140/65; 5Ob56/65; 8Ob158/65; 6Ob218/65; 4Ob316/65; 6Ob338/65; 6Ob69/66; 6Ob93/66; 6Ob113/66; 5Ob166/66; 8Ob233/66; 6Ob241/66; 8Ob257/66; 4Ob56/66; 4Ob79/66; 4Ob34/66 (4Ob35/66); 2Ob214/67; 3Ob79/67; 1Ob33/67; 6Ob175/67; 6Ob226/67; 1Ob206/67; 5Ob226/67; 5Ob24/68 (5Ob25/68); 6Ob278/68; 6Ob188/68; 8Ob273/68; 6Ob31/69; 7Ob27/69; 4Ob559/69; 5Ob156/69; 5Ob142/69; 6Ob226/69; 7Ob220/69; 8Ob5/70; 2Ob123/69; 1Ob105/70; 1Ob135/70; 7Ob181/70; 2Ob307/70 (2Ob308/70); 2Ob380/70; 8Ob271/70; 5Ob11/71; 1Ob42/71; 1Ob76/71; 7Ob94/71; 7Ob118/71 (7Ob119/71); 6Ob192/71; 6Ob273/71; 5Ob224/71; 5Ob324/71; 6Ob209/71; 7Ob228/71; 6Ob280/71; 1Ob36/72; 1Ob20/72; 6Ob110/72; 6Ob115/72; 5Ob139/72; 3Ob110/72 (3Ob111/72); 4Ob583/72; 4Ob594/72; 7Ob187/72 (7Ob188/72); 6Ob1/73; 1Ob3/73; 1Ob270/72; 6Ob16/73; 7Ob19/73; 6Ob23/73; 1Ob88/73; 4Ob316/73; 4Ob555/73; 6Ob173/73 (6Ob174/73); 5Ob157/73; 7Ob207/73; 1Ob7/74; 8Ob94/74; 4Ob506/75; 1Ob223/74; 8Ob50/75; 5Ob101/75; 1Ob82/75; 3Ob152/75; 7Ob503/76; 3Ob227/75; 1Ob560/76; 2Ob44/76; 8Ob551/76; 1Ob738/76; 6Ob677/76; 4Ob395/76; 1Ob815/76; 2Ob563/76; 4Ob63/77; 6Ob566/77; 5Ob539/77; 1Ob584/77; 7Ob695/77; 7Ob7/78; 6Ob823/77; 6Ob812/77 (6Ob813/77); 4Ob63/78; 1Ob686/78; 1Ob734/78; 6Ob700/78; 7Ob693/78; 7Ob504/79; 1Ob628/79 (1Ob629/79; 1Ob630/79); 7Ob695/79; 7Ob55/79; 7Ob810/79; 7Ob801/79; 5Ob748/79; 7Ob748/79; 7Ob692/80; 8Ob549/80; 5Ob559/81; 8Ob512/81; 1Ob639/81; 6Ob587/81; 3Ob584/81; 8Ob528/81; 7Ob681/82; 2Ob580/82; 7Ob684/82; 1Ob37/82; 7Ob28/82; 1Ob16/83; 8Ob99/83; 1Ob38/83; 6Ob874/82; 1Ob590/84; 7Ob701/84; 7Ob594/85; 4Ob92/85; 1Ob667/85; 7Ob8/86; 7Ob644/86; 7Ob23/87; 2Ob573/87; 1Ob652/87; 1Ob518/88; 3Ob607/86; 9ObA165/87; 4Ob549/88; 7Ob693/88; 6Ob664/88; 7Ob13/89; 4Ob59/90; 7Ob1533/90; 7Ob25/90; 9ObA36/91; 4Ob135/91; 7Ob603/93; 8ObA213/94; 7Ob548/94; 9Ob504/94; 7Ob1532/95; 8Ob515/95; 3Ob1612/95; 5Ob542/95; 4Ob52/95; 5Ob2101/96y; 7Ob17/95; 4Ob138/97s; 4Ob5/97g; 8ObA187/97a; 1Ob210/97g; 7Ob288/97x; 9Ob355/97i; 2Ob338/97p; 4Ob213/98x; 8ObA49/99k; 1Ob379/98m; 4Ob79/99t; 7Ob336/98g; 9Ob120/99h; 1Ob286/99m; 2Ob251/00a; 4Ob299/00z; 4Ob12/02x; 1Ob198/02b; 8Ob82/03x; 1Ob76/04i; 7Ob274/04a; 6Ob291/05w; 3Ob295/05m; 7Ob212/06m; 7Ob187/06k; 7Ob275/06a; 4Ob26/07p; 6Ob147/07x; 2Ob273/06w; 10Ob11/08b; 2Ob217/08p; 8Ob29/09m; 2Ob203/08d; 2Ob200/09i; 2Ob243/09p; 5Ob195/09a; 7Ob207/10g; 7Ob194/10w; 3Ob196/10k; 7Ob223/10k; 5Ob7/11g; 7Ob104/11m; 3Ob175/11y; 2Ob30/11t; 4Ob174/11h; 4Ob183/12h; 1Ob168/12f; 3Ob189/12h; 7Ob87/12p; 4Ob79/13s; 3Ob133/13z; 8ObA53/14y; 8ObA61/15a; 5Ob246/15k; 18OCg3/16i; 2Ob18/16k; 6Ob75/17y; 2Ob130/16f; 6Ob114/17h; 6Ob228/16x; 2Ob38/17b; 9ObA115/17b; 8ObA47/17w; 2Ob206/16g; 5Ob17/18p; 4Ob209/19t; 4Ob180/19b; 8ObA59/21s; 9Ob11/22s; 4Ob216/22a; 2Ob57/24g; 6Ob231/23y; 2Ob55/25i; 5Ob102/25y; 2026-09-28): »Das Gericht ist nicht nur an die klägerischen Sachanträge gebunden, sondern auch an den geltend gemachten Anspruch. Ist kein bestimmter Rechtsgrund geltend gemacht worden, dann verstößt das Gericht nicht gegen die Vorschrift des § 405 ZPO, wenn es unter den in concreto möglichen Ansprüchen die Wahl trifft. Soweit aber ein bestimmter Rechtsgrund ausdrücklich geltend gemacht wird, ist das Gericht daran gebunden und darf der Klage nicht aus einem anderen Rechtsgrund stattgeben.« Einordnung: Das Gericht ist an die Sachanträge und an den geltend gemachten Anspruch gebunden; fehlt ein bestimmter Rechtsgrund, darf es unter den möglichen Ansprüchen wählen; Auslegung des Antrags im Einzelfall, nicht modelliert; nicht modelliert.
* § 405, OGH **RS0037625** (`ECLI:AT:OGH0002:1957:RS0037625`, 3Ob628/56; 8Ob54/64; 5Ob145/71; 7Ob15/74; 7Ob605/76; 2Ob4/80; 2Ob599/82; 3Ob106/89; 7Ob126/04m; 4Ob171/08p; 5Ob93/10b; 5Ob117/14p; 10Ob14/17g; 1Ob141/17t; 9ObA46/20k; 2Ob241/22p; 6Ob205/22y; 3Ob70/26d; 2026-06-23): »Wurde dem Hauptbegehren des Klägers Folge gegeben, so entfällt damit die Voraussetzung, über ein Eventualbegehren zu entscheiden.« Einordnung: Wurde dem Hauptbegehren Folge gegeben, entfällt die Entscheidung über ein Eventualbegehren; modelliert in `eventualbegehrenZuEntscheiden`.
* § 405, OGH **RS0039606** (`ECLI:AT:OGH0002:1991:RS0039606`, 10ObS61/91; 10ObS246/91; 10ObS150/89; 10ObS397/90; 10ObS13/93; 10ObS1/96; 10ObS222/98i; 9ObA255/99m; 3Ob57/01f; 4Ob130/09k; 10Ob25/09p; 1Ob85/11y; 3Ob147/12g; 4Ob93/13z; 4Ob18/14x; 8ObA66/14k; 1Ob181/16y; 4Ob218/22w; 10ObS100/23p; 4ob135/23s; 1Ob95/24p; 4Ob63/24d; 10Ob63/24y; 2Ob63/25s; 7Ob60/26p; 2026-08-18): »Wird die nicht gänzliche Erledigung des Klagebegehrens durch das Ersturteil vom Kläger weder in der Berufung noch in der Revision gerügt, ist davon auszugehen, dass der nicht erledigte Teil aus dem Verfahren ausgeschieden ist.« Einordnung: Wird die nicht gänzliche Erledigung des Klagebegehrens nicht gerügt, ist der unerledigte Teil aus dem Verfahren ausgeschieden; betrifft die Ergänzung, siehe Modul zu §§ 419 bis 424; nicht modelliert.
* § 405, OGH **RS0041089** (`ECLI:AT:OGH0002:1974:RS0041089`, 5Ob116/74; 8Ob4/78; 4Ob343/78; 8Ob130/82; 7Ob673/82; 7Ob25/86; 2Ob39/86; 1Ob570/95; 9ObA144/00t; 10Ob87/01v; 10Ob209/02m; 9ObA218/02b; 5Ob38/04f; 1Ob11/06h; 9Ob36/07w; 10Ob39/07v; 2Ob290/06w; 7Ob6/07v; 3Ob82/08t; 9Ob71/09w; 4Ob118/11y; 5Ob135/12g; 10ObS128/12i; 4Ob65/14h; 5Ob117/14p; 1Ob109/14g; 8ObA29/15w; 8Ob52/15b; 4Ob16/17g; 4Ob83/17k; 6Ob228/16x; 8Ob159/18t; 4Ob108/20s; 4Ob181/21b; 4Ob216/22a; 1Ob148/23f; 9Ob73/23k; 9Ob9/24z; 2Ob67/25d; 4Ob41/26x; 2026-09-15): »Verstoß gegen § 405 ZPO stellt keine unrichtige Beurteilung im Sinne des § 503 Z 4 ZPO sondern eine Mangelhaftigkeit dar.« Einordnung: Ein Verstoß gegen § 405 ist eine Mangelhaftigkeit, keine unrichtige rechtliche Beurteilung; Rechtsmittelgrund, nicht modelliert; nicht modelliert.
* § 406, OGH **RS0000841** (`ECLI:AT:OGH0002:1985:RS0000841`, 8Ob529/84; 4Ob7/02m; 9Ob73/07m; 5Ob55/24k; 5Ob113/25s; 2026-07-14): »Nachträgliche Änderungen des Sachverhalts ermöglichen gegen Unterhaltstitel eine neue Klage. Diese ist auf Aufhebung bzw Teilaufhebung eines Exekutionstitels gerichtet und daher keine gewöhnliche Feststellungsklage, sondern ein besonderer Rechtsbehelf in Bezug auf die Sonderregelung des § 406 Satz 2 ZPO.« Einordnung: Nachträgliche Änderungen des Sachverhalts ermöglichen gegen Unterhaltstitel eine neue Klage; Rechtsbehelf gegen den Titel, nicht modelliert; nicht modelliert.
* § 406, OGH **RS0004877** (`ECLI:AT:OGH0002:1975:RS0004877`, 5Ob41/75; 5Ob103/75 (5Ob104/75); 1Ob212/75; 1Ob258/71 (1Ob259/71); 4Ob367/82; 4Ob366/86; 4Ob125/98f; 4Ob199/98p; 4Ob117/00k; 4Ob123/03x; 7Ob150/15g; 6Ob194/18z; 6Ob228/18z; 7Ob164/25f; 2025-10-22): »Auch bei einstweiligen Verfügungen kommt es in Ansehung der Sachverhaltsvoraussetzungen auf den Zeitpunkt der Erlassung der einstweiligen Verfügung an.« Einordnung: Auch bei einstweiligen Verfügungen kommt es auf den Zeitpunkt der Erlassung an; Provisorialverfahren, nicht modelliert; nicht modelliert.
* § 406, OGH **RS0036969** (`ECLI:AT:OGH0002:1953:RS0036969`, 3Ob730/53; 3Ob147/57; 7Ob48/64; 5Ob247/65; 6Ob2/68; 7Ob75/72; 5Ob70/73; 6Ob121/73; 2Ob516/77; 2Ob131/78 (2Ob132/78); 2Ob159/78; 8Ob514/79; 3Ob588/81; 5Ob677/81; 1Ob510/82; 2Ob525/82; 7Ob15/83; 5Ob591/83; 6Ob813/82; 3Ob93/83; 6Ob593/84; 9ObS2/87; 10ObS314/88; 4Ob630/88; 10ObS312/91; 4Ob501/93; 10ObS130/93; 10ObS262/93; 8Ob2042/96v; 6Ob150/99y; 3Ob263/02a; 5Ob95/09w; 3Ob252/09v; 16Ok8/10; 7Ob192/12d; 4Ob51/13y; 3Ob216/13f; 1Ob222/15a; 7Ob139/15i; 2Ob103/15h; 1Ob93/16g; 10ObS27/17v; 9ObA124/17a; 1Ob62/18a; 6Ob190/18m; 5Ob5/25h; 5Ob76/25z; 2025-11-20): »Maßgebend ist der Schluss der Verhandlung, nicht der Zeitpunkt der Urteilsschöpfung.« Einordnung: Maßgebend ist der Schluss der Verhandlung, nicht der Zeitpunkt der Urteilsschöpfung; modelliert in `verurteilungNachFaelligkeit`.
* § 406, OGH **RS0037998** (`ECLI:AT:OGH0002:1975:RS0037998`, 1Ob19/75; 1Ob588/88; 9Ob13/03g; 1Ob14/04x; 3Ob57/05m; 3Ob31/05p; 10Ob58/13x; 4Ob88/25g; 2025-09-11): »Schutzwürdiges Interesse der Ehegattin an einem Urteil auf Alimente für die Zukunft, selbst wenn der beklagte Gatte mit Unterhaltsleistungen nicht säumig war, jedoch die Unterhaltspflicht mit der Behauptung bestreitet, die Gattin habe den Unterhaltsanspruch verwirkt.« Einordnung: Schutzwürdiges Interesse an einem Urteil auf künftige Alimente, wenn der Beklagte die Unterhaltspflicht bestreitet, auch ohne Verzug; ein Fall der drohenden Verletzung (Wertung `verzugOderDrohendeVerletzung`); nicht modelliert.
* § 406, OGH **RS0041080** (`ECLI:AT:OGH0002:1977:RS0041080`, 6Ob521/77; 8Ob185/81; 7Ob631/83; 2Ob155/89; 6Ob154/99m; 8Ob63/02a; 7Ob212/02f; 7Ob44/12i; 9Ob59/20x; 2Ob48/26m; 2026-07-28): »Der Grundsatz, daß die tatsächlichen Verhältnisse im Zeitpunkt des Schlusses der Verhandlung erster Instanz für die zu treffende Entscheidung maßgeblich sind, gilt auch dann, wenn es sich um einen Anspruch auf künftig fällig werdende Alimente handelt.« Einordnung: Maßgebend sind die tatsächlichen Verhältnisse beim Schluss der Verhandlung erster Instanz, auch bei künftig fällig werdenden Alimenten; im Modul als maßgeblicher Zeitpunkt Eingabe von `verurteilungNachFaelligkeit`; nicht modelliert.
* § 406, OGH **RS0041109** (`ECLI:AT:OGH0002:1981:RS0041109`, 1Ob591/81; 7Ob643/95; 4Ob213/11v; 10Ob58/13x; 4Ob88/25g; 1Ob13/26g; 2026-03-10): »Eine Verurteilung zu künftigen Leistungen gemäß § 406 zweiter Satz ZPO setzt entweder eingetretenen Schuldnerverzug oder zumindest eine drohende Verletzung der künftigen Verpflichtungen voraus (Hier: Ausgedingsleistungen).« Einordnung: Eine Verurteilung zu künftigen Leistungen setzt eingetretenen Schuldnerverzug oder zumindest eine drohende Verletzung der künftigen Verpflichtungen voraus; modelliert in `verurteilungNachFaelligkeit`.
* § 406, OGH **RS0047184** (`ECLI:AT:OGH0002:1974:RS0047184`, 3Ob126/74; 5Ob794/81; 1Ob588/88; 6Ob567/93; 6Ob15/98v; 9Ob13/03g; 3Ob57/05m; 10Ob58/13x; 2Ob32/14s; 5Ob152/15m; 8Ob39/16t; 4Ob88/25g; 1Ob13/26g; 2026-03-10): »Die Verurteilung des Unterhaltspflichtigen zu künftigen Unterhaltsleistungen hat eine bereits eingetretene oder zumindest drohende Verletzung des Unterhaltsanspruches des Unterhaltsberechtigten zur Voraussetzung.« Einordnung: Die Verurteilung zu künftigem Unterhalt setzt eine bereits eingetretene oder zumindest drohende Verletzung des Unterhaltsanspruchs voraus; modelliert in `verurteilungNachFaelligkeit`.
* § 406, OGH **RS0109183** (`ECLI:AT:OGH0002:1997:RS0109183`, 5Ob498/97i; 5Ob165/00a; 9ObA330/00w; 5Ob131/03f; 8ObA102/03p; 3Ob129/05z; 5Ob155/06i; 5Ob80/08p; 3Ob104/11g; 3Ob21/12b; 1Ob253/11d; 4Ob212/12y; 1Ob150/14m; 3Ob198/16p; 5Ob161/16m; 5Ob115/18z; 2Ob22/22g; 3Ob98/23t; 5Ob5/25h; 3Ob69/26g; 2026-06-23): »§ 234 ZPO stellt nach der herrschenden Irrelevanztheorie insofern eine Ausnahme gegenüber § 406 ZPO dar, als für die Frage der Aktivlegitimation und Passivlegitimation der Zeitpunkt der Streitanhängigkeit entscheidet; für die anderen Entscheidungsgrundlagen bleibt es bei der Maßgeblichkeit des Zeitpunktes des Schlusses der Verhandlung der Tatsacheninstanz. Auf letzteren Zeitpunkt kommt es auch für die Frage der Möglichkeit der Begründung von Wohnungseigentum im Zuge eines Teilungsverfahrens an (hier: Kläger veräußert einen Teil seines Miteigentumsanteils nach Streitanhängigkeit aber vor Schluss der mündlichen Streitverhandlung erster Instanz an einen Dritten).« Einordnung: Für die Aktiv- und Passivlegitimation entscheidet der Zeitpunkt der Streitanhängigkeit (§ 234), für die übrigen Entscheidungsgrundlagen bleibt der Schluss der Verhandlung maßgebend; Ausnahmeregel zu § 406, nicht modelliert; nicht modelliert.
* § 407, OGH **RS0041110** (`ECLI:AT:OGH0002:1957:RS0041110`, 2Ob301/57; 2Ob590/59 (2Ob591/59); 1960-01-19): »Regressansprüche für an die Witwe zu leistenden Unterhalt können auch für die Zukunft geltend gemacht werden.« Einordnung: Regressansprüche für an die Witwe zu leistenden Unterhalt können auch für die Zukunft geltend gemacht werden; Anspruchsgrundlage im Einzelfall, nicht modelliert; nicht modelliert.
* § 407, OGH **RS0041155** (`ECLI:AT:OGH0002:1961:RS0041155`, 5Ob91/61; 1961-04-19): »Zuspruch künftigen Schadenersatzes ist nur bei Körperverletzung, Tötung oder Freiheitsentziehung, nicht aber bei Vertragsverletzung zulässig.« Einordnung: Zuspruch künftigen Schadenersatzes ist nur bei Körperverletzung, Tötung oder Freiheitsentziehung zulässig, nicht bei Vertragsverletzung; modelliert in `rentengrundErfasst`.
* § 407, OGH **RS0041164** (`ECLI:AT:OGH0002:1963:RS0041164`, 2Ob120/63; 1963-05-09): »Der Sicherungsanspruch nach § 407 ZPO besteht nur bei offenbarer Notwendigkeit, wenn nämlich die künftige Vollstreckung der Rentenforderung gefährdet ist. Diese Voraussetzung ist zu verneinen, wenn der Rentenanspruch des Verletzten durch die zur Verfügung stehende Haftpflichtversicherungssumme gedeckt ist.« Einordnung: Der Sicherungsanspruch besteht nur bei offenbarer Notwendigkeit, wenn die künftige Vollstreckung der Rentenforderung gefährdet ist; modelliert in `sicherheitsleistungImUrteil`.
* § 407, Reichsgericht (kein OGH-Rechtssatz; Spruch RG vom 14. 11. 1940, im RIS als Rechtssatz geführt) **RS0105174** (`ECLI:AT:RG00002:1940:RS0105174`, 8RG119/40 - GZ vom OGH vergeben; 1940-11-14): »RG 14.11.1940, VIII 119 Voraussetzung des Erkenntnisses auf Sicherheitsleistung ist, daß der Verpflichtete vermögensunsicher geworden ist, dh, daß die künftige Vollstreckung der Rentenforderung gefährdet ist. "Inzwischen" heißt, nach Schluß der mündlichen Verhandlung.« Einordnung: Reichsgerichts-Spruch von 1940 (Rechtslage und Instanz vor der heutigen Gerichtsorganisation, nicht vom OGH); danach ist Voraussetzung, dass der Verpflichtete vermögensunsicher geworden ist, und ‚inzwischen‘ heißt nach Schluss der mündlichen Verhandlung; steht hinter der Wertung `vermoegenErheblichVerschlechtert`, nicht als eigene Regel modelliert; nicht modelliert.
* § 407, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält. Wird sie nicht rechtzeitig prolongiert, ist das Gericht verpflichtet, sie rechtzeitig abzurufen.« Einordnung: Eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie keine zusätzlichen Bedingungen enthält; Art der Sicherheit, nicht modelliert; nicht modelliert.
* § 408, OGH **RS0041171** (`ECLI:AT:OGH0002:1990:RS0041171`, 4Ob44/90 (4Ob45/90); 9ObA2218/96h; 10ObS142/07s; 6Ob41/18z; 9ObA96/21i; 2022-02-17): »Da der Entschädigungsbetrag nach § 408 ZPO immer nur der siegreichen Partei - neben dem Hauptanspruch und Kostenanspruch - zuerkannt werden kann, kommt der Zuspruch von Verfahrenskosten, die dem Antragsteller im Hinblick auf den für ihn negativen Verfahrensausgang auferlegt und - als eigene Kosten - von ihm selbst zu tragen sind, begrifflich nicht in Frage. Das gilt auch für die Kosten eines Zwischenstreites, der zum Nachteil des Entschädigungswerbers ausgegangen ist, weil er eben in diesem Umfang nicht siegende Partei ist.« Einordnung: Der Entschädigungsbetrag kann immer nur der siegreichen Partei zuerkannt werden; modelliert in `entschaedigungMoeglich`.
* § 408, OGH **RS0041173** (`ECLI:AT:OGH0002:1952:RS0041173`, 1Ob495/52; 2Ob438/52; 10ObS142/07s; 17Ob28/09f; 3Ob116/19h; 4Ob5/20v; 4Ob179/23m; 2024-03-19): »Der Entschädigungsanspruch nach § 408 ZPO stellt keine Mutwillensstrafe oder Buße, sondern einen materiellrechtlichen Schadenersatzanspruch dar, der dem Grunde und der Höhe nach bewiesen werden muss. Der Hinweis auf § 273 ZPO bedeutet nur, dass über die Höhe des Schadens nach freiem Ermessen mit Übergehung der angebotenen Beweise zu entscheiden ist.« Einordnung: Der Entschädigungsanspruch ist ein materiellrechtlicher Schadenersatzanspruch, der dem Grunde und der Höhe nach bewiesen werden muss; die Höhe ist nach freiem Ermessen zu bestimmen; modelliert in `freieBemessungDesBetrags`.
* § 408, OGH **RS0041177** (`ECLI:AT:OGH0002:1994:RS0041177`, 6Ob544/94; 7Ob596/94 (7Ob570/94); 7Ob271/02g; 4Ob179/23m; 2024-03-19): »Keine Zusammenrechnung von Klagsanspruch und einem vom Beklagten verlangten Entschädigungsbetrag wegen mutwilliger Prozeßführung für die Beurteilung der Revisionszulässigkeit.« Einordnung: Klagsanspruch und Entschädigungsbetrag werden für die Revisionszulässigkeit nicht zusammengerechnet; Rechtsmittelrecht, nicht modelliert; nicht modelliert.
* § 408, OGH **RS0041183** (`ECLI:AT:OGH0002:1920:RS0041183`, 2R200/20; 6Ob544/94; 7Ob569/94 (7Ob570/94); 7Ob271/02g; 4Ob5/20v; 4Ob179/23m; 2024-03-19): »Der Entschädigungsbetrag nach § 408 ZPO ist ein selbständiger Anspruch mit selbständigem Rechtsgrund; er fällt nicht unter die im § 54 JN aufgezählten Nebenforderungen.« Einordnung: Der Entschädigungsbetrag ist ein selbständiger Anspruch und fällt nicht unter die Nebenforderungen des § 54 JN; Streitwertrecht, nicht modelliert; nicht modelliert.
* § 408, OGH **RS0041191** (`ECLI:AT:OGH0002:1923:RS0041191`, 1Ob458/23; 17Ob28/09f; 2009-12-16): »Das Begehren nach § 408 ZPO erfordert ziffernmäßige Angabe des Betrages. Der Betrag ist keine Strafe oder Buße, sondern ein Entschädigungsbetrag.« Einordnung: Das Begehren nach § 408 erfordert die ziffernmäßige Angabe des Betrags; modelliert in `entschaedigungsantragBestimmt`.
* § 408, OGH **RS0058535** (`ECLI:AT:OGH0002:1995:RS0058535`, 3Ob544/95 (3Ob545/95); 3Ob330/98w; 10ObS142/07s; 6Ob156/08x; 1Ob187/11y; 6Ob57/14x; 8ObA11/24m; 2024-03-22): »Der durch mutwillige Prozessführung Geschädigte kann seinen Schaden nach seiner Wahl mit selbständiger Klage oder mit einem Antrag gemäß § 408 Abs 1 ZPO geltend machen.« Einordnung: Der durch mutwillige Prozessführung Geschädigte kann seinen Schaden nach Wahl mit selbständiger Klage oder mit einem Antrag nach Abs 1 geltend machen; Wahlrecht, nicht modelliert; nicht modelliert.
* § 408, OGH **RS0079881** (`ECLI:AT:OGH0002:1995:RS0079881`, 1Ob1571/95; 7Ob218/07w; 3Ob29/18p; 4Ob179/23m; 2024-03-19): »Ob im konkreten Fall der Kläger solche Umstände ausreichend deutlich behauptet hat und ob unter der Annahme ausreichender Behauptungen das Verhalten einer Prozeßpartei in einem Vorverfahren als mutwillig beurteilt werden muß, betrifft aber wegen des Abstellens auf die maßgeblichen Umstände des Einzelfalls keine erhebliche Rechtsfrage im Sinn des § 502 Abs 1 ZPO.« Einordnung: Ob solche Umstände ausreichend behauptet sind und ein Verhalten als mutwillig zu beurteilen ist, betrifft die Einzelfallbeurteilung; die Mutwilligkeit ist Wertung der Eingabe; nicht modelliert.
* § 408, OGH **RS0123111** (`ECLI:AT:OGH0002:2008:RS0123111`, 8Ob122/07k; 9Ob44/10a; 2010-07-28): »§ 408 ZPO ist im Konkursverfahren nicht anwendbar.« Einordnung: § 408 ist im Konkursverfahren nicht anwendbar; Konkursrecht, nicht modelliert; nicht modelliert.
* § 408, OGH **RS0123142** (`ECLI:AT:OGH0002:2007:RS0123142`, 10ObS142/07s; 6Ob41/18z; 2018-03-28): »Der Wortlaut des §408 Abs1 ZPO und sein materiellrechtlicher Inhalt decken nur die mutwillige Prozessführung vor Gericht ab, nicht aber das Verhalten vor dem gerichtlichen Verfahren. Ein auf das vorprozessuale Verhalten der unterlegenen Partei gestützter Schadenersatzanspruch kann nur selbständig geltend gemacht werden, nicht mit einem Antrag nach §408 ZPO.« Einordnung: Wortlaut und Inhalt decken nur die mutwillige Prozessführung vor Gericht, nicht das Verhalten davor; Anspruch aus vorprozessualem Verhalten nach allgemeinem Schadenersatzrecht, nicht modelliert; nicht modelliert.
* § 408, OGH **RS0123949** (`ECLI:AT:OGH0002:2008:RS0123949`, 6Ob156/08x; 8Ob9/13a; 2013-03-04): »§ 408 ZPO sieht ausdrücklich eine Haftung der Partei für mutwillige Prozessführung vor. Für diese Bestimmung kann es im Hinblick auf §§ 34, 39 ZPO aus systematischen Gründen keinem Zweifel unterliegen, dass (schwerwiegende) Fehler des Rechtsanwalts der Partei zuzurechnen sind. Im Fall des Bewusstseins der Unrichtigkeit des eigenen Rechtsstandpunkts besteht eine Schadenersatzpflicht wegen Sittenwidrigkeit. Insofern besteht zwischen § 408 ZPO und dem allgemeinen Zivilrecht eine wertungsmäßige Parallele. Eine Partei muss im Rahmen der Haftung für rechtsmissbräuchliche Prozesshandlungen für Fehler ihres Rechtsanwalts einstehen.« Einordnung: Schwerwiegende Fehler des Rechtsanwalts sind der Partei zuzurechnen (§§ 34, 39); Zurechnung, nicht modelliert; nicht modelliert.
* § 409, OGH **RS0017667** (`ECLI:AT:OGH0002:1959:RS0017667`, 1Ob202/59; 6Ob211/60; 7Ob329/63; 6Ob354/61; 4Ob160/80; 6Ob603/85; 9Ob1758/91; 6Ob1671/95; 1Ob146/16a; 2016-11-23): »Die Bestimmungen der §§ 406 und 409 ZPO stehen auch der richterlichen Festsetzung der Zahlungspflicht auf einen der Urteilsfällung nachfolgenden Zeitpunkt nicht entgegen, wenn feststeht, dass die Schuld nach Tunlichkeit und Möglichkeit zu bezahlen ist und der Zeitpunkt der Tunlichkeit und Möglichkeit der Zahlung schon gemacht ist. Der Richter kann vielmehr in einem solchen Falle, statt die Klage als verfrüht oder teilweise verfrüht zur Gänze oder zum Teil abzuweisen, auf Bezahlung in Raten erkennen.« Einordnung: Die §§ 406 und 409 stehen einer richterlichen Festsetzung der Zahlungspflicht auf einen späteren Zeitpunkt nicht entgegen, wenn feststeht, dass die Schuld nach Tunlichkeit zu bezahlen ist; nicht modelliert; nicht modelliert.
* § 409, OGH **RS0035890** (`ECLI:AT:OGH0002:1970:RS0035890`, 5Ob306/69; 3Ob77/70; 6Ob70/70; 1Ob159/72; 5Ob58/73; 4Ob3/74 (4Ob4/74); 2Ob549/79; 4Ob30/81; 1Ob604/83; 4Ob83/82; 14ObA14/87; 8Ob23/90; 3Ob103/92; 3Ob138/03w; 9ObA87/08x; 7Ob70/14s; 17Ob8/22h; 2022-07-12): »Der Masseverwalter ist zur Erfüllung von Masseforderungen - insbesondere auch zum Prozesskostenersatz - "binnen vierzehn Tagen bei Exekution" zu verurteilen.« Einordnung: Der Masseverwalter ist zur Erfüllung von Masseforderungen binnen vierzehn Tagen bei Exekution zu verurteilen; Konkursrecht, nicht modelliert; nicht modelliert.
* § 409, OGH **RS0041260** (`ECLI:AT:OGH0002:1978:RS0041260`, 4Ob337/78; 4Ob1/89; 4Ob50/89 (4Ob51/89); 4Ob80/92; 4Ob29/98p; 4Ob130/03a; 10Ob70/07b; 7Ob84/12x; 2Ob131/12x; 5Ob118/13h; 3Ob150/14a; 2Ob20/15b; 6Ob235/15z; 8Ob132/15t; 4Ob147/17x; 2Ob155/16g; 9Ob84/17v; 9Ob82/17z; 8Ob61/19g; 4Ob206/19a; 5Ob175/21b; 7Ob97/22y; 4Ob170/25s; 2026-05-19): »Bei reinen Unterlassungsklagen ist keine Leistungsfrist zu setzen.« Einordnung: Bei reinen Unterlassungsklagen ist keine Leistungsfrist zu setzen; modelliert in `leistungsfristZuBestimmen`.
* § 409, OGH **RS0041265** (`ECLI:AT:OGH0002:1978:RS0041265`, 4Ob337/78; 4Ob1/89; 4Ob130/03a; 10Ob70/07b; 6Ob24/11i; 2Ob131/12x; 7Ob44/13s; 9Ob56/13w; 1Ob105/14v; 5Ob118/13h; 3Ob150/14a; 1Ob88/14v; 9Ob7/15t; 9Ob26/15m; 7Ob180/15v; 1Ob222/15a; 2Ob20/15b; 9Ob31/15x; 6Ob120/15p; 4Ob139/16v; 6Ob242/15d; 6Ob235/15z; 8Ob132/15t; 4Ob147/17x; 9Ob82/17z; 6Ob56/18f; 9Ob73/17a; 9Ob11/18k; 4Ob58/18k; 9Ob76/18v; 1Ob124/18v; 10Ob63/19s; 1Ob162/20k; 9Ob57/20b; 5Ob175/21b; 7Ob97/22y; 7Ob153/22h; 2Ob11/23s; 2Ob238/23y; 7Ob65/25x; 7Ob115/25z; 4Ob170/25s; 2026-05-19): »Die Bestimmung des § 409 ZPO ist auf reine Unterlassungsansprüche nicht anzuwenden. Die urteilsmäßige Verpflichtung zu einer reinen Unterlassung - also nicht zu einer Unterlassung, die auch ein positives Tun, wie etwa eine Beseitigung, umfasst - tritt daher sofort mit der Wirksamkeit des Urteiles (§ 416 ZPO) ein.« Einordnung: Die Leistungsfrist gilt nicht für reine Unterlassungsansprüche; modelliert in `Frist409`, `leistungsfristZuBestimmen`.
* § 409, OGH **RS0041276** (`ECLI:AT:OGH0002:1979:RS0041276`, 5Ob700/79; 1Ob234/20y; 2021-01-28): »§ 409 Abs 1 ZPO gilt für die Übergabe einer Quantität vertretbarer Sachen oder einer bestimmten Sache - wobei für die Übergabe eines Bestandgegenstandes die Sonderbestimmung des § 573 ZPO besteht - und für die Zahlung von Geld, § 409 Abs 2 ZPO für die Erbringung einer Arbeitsleistung oder die Errichtung eines Werkes.« Einordnung: Abs 1 gilt für die Übergabe vertretbarer oder bestimmter Sachen und für Geldzahlung, Abs 2 für Arbeitsleistungen und Geschäfte; so in `Leistung409` unterschieden (für Bestandgegenstände gilt § 573 als Sonderbestimmung, nicht modelliert); nicht modelliert.
* § 409, OGH **RS0123981** (`ECLI:AT:OGH0002:2008:RS0123981`, 6Ob123/08v; 9Ob82/17z; 5Ob175/21b; 2022-08-25): »Die Leistungsfrist des § 409 ZPO ist eine dem Verurteilten vom Gericht eingeräumte Exekutionsstundung, die jedoch nicht ex lege eintritt. Vielmehr gebietet das Gesetz dem Richter, im Urteil eine Leistungsfrist auszusprechen; ohne derartigen richterlichen Ausspruch wird hingegen keine« […] »wirksam. Urteile, die keinen Ausspruch über eine Leistungsfrist enthalten, sind somit sofort vollstreckbar.« Einordnung: Die Leistungsfrist ist eine vom Gericht eingeräumte Exekutionsstundung, die nicht von Gesetzes wegen eintritt; ohne Ausspruch ist das Urteil sofort vollstreckbar; modelliert in `leistungsfristZuBestimmen`, `gesetzlicheExekutionsstundung`.
* § 409, OGH **RS0132474** (`ECLI:AT:OGH0002:2019:RS0132474`, 10ObS133/18h; 2019-01-22): »§ 31 Abs 4 letzter Satz KBGG idF der Novelle BGBl I 2016/53 schränkt zwar die von § 89 Abs 4 ASGG normierte Möglichkeit der Gewährung von Ratenzahlungen durch die Arbeits- und Sozialgerichte ein, nicht aber die Gewährung von Stundungen, die über die gesetzliche Leistungsfrist nach § 409 ZPO hinausgehen.« Einordnung: Im Sozialrecht schränkt das KBGG die Gewährung von Ratenzahlungen ein, nicht aber Stundungen über die gesetzliche Leistungsfrist hinaus; Sonderrecht, nicht modelliert; nicht modelliert.
* § 409, OGH **RS0132632** (`ECLI:AT:OGH0002:2019:RS0132632`, 3Ob17/19z; 2019-04-26): »Eine zu kurz bemessene Leistungsfrist ist mit Mängelrüge zu bekämpfen.« Einordnung: Eine zu kurz bemessene Leistungsfrist ist mit Mängelrüge zu bekämpfen; Rechtsmittelrecht, nicht modelliert; nicht modelliert.
* § 410, OGH **RS0001415** (`ECLI:AT:OGH0002:1972:RS0001415`, 3Ob39/72; 3Ob72/77; 7Ob164/10h; 2010-11-24): »Zur Hereinbringung einer Abfindungsleistung auf Grund einer Alternativermächtigung darf die Exekution nicht bewilligt werden.« Einordnung: Zur Hereinbringung einer Abfindungsleistung auf Grund einer Alternativermächtigung darf die Exekution nicht bewilligt werden; modelliert in `exekutionAufAbfindungsleistung`.
* § 410, OGH **RS0017669** (`ECLI:AT:OGH0002:1992:RS0017669`, 1Ob626/92; 3Ob86/95; 3Ob56/05i; 7Ob164/10h; 5Ob139/22k; 2022-09-27): »Wird dem Schuldner eine Lösungsbefugnis eingeräumt, schuldet er im Gegensatz zur Wahlschuld nur eine bestimmte Leistung, ihm steht das Recht zu, anstelle der geschuldeten eine andere Leistung mit schuldbefreiender Wirkung zu erbringen. Die Lösungsbefugnis unterscheidet sich von einer Leistung an Zahlungs Statt dadurch, dass das alte Schuldverhältnis nicht durch ein neues ersetzt wird. Es liegt vielmehr die Einräumung eines Gestaltungsrechtes vor.« Einordnung: Bei der Lösungsbefugnis schuldet der Schuldner nur eine bestimmte Leistung und kann statt ihrer eine andere mit Befreiung erbringen; Unterschied zur Wahlschuld, materielles Recht, nicht modelliert; nicht modelliert.
* § 410, OGH **RS0024633** (`ECLI:AT:OGH0002:1955:RS0024633`, 1Ob267/55; 3Ob380/55; 2Ob105/59; 7Ob22/69; 7Ob164/10h; 2010-11-24): »Wenn das Klagebegehren auf die geschuldete Leistung oder an dessen Stelle auf Leistung eines Geldbetrages lautet (Abfindungsbefugnis), kann der Beklagte gegen diesen Abfindungsbetrag seine Gegenforderungen aufrechnen.« Einordnung: Bei einem Begehren auf die geschuldete Leistung oder stattdessen auf einen Geldbetrag kann der Beklagte mit Gegenforderungen aufrechnen; Aufrechnung, nicht modelliert; nicht modelliert.
* § 410, OGH **RS0037674** (`ECLI:AT:OGH0002:1961:RS0037674`, 5Ob436/60; 9ObA208/01f; 17Ob18/08h; 4Ob101/09w; 2Ob41/15s; 5Ob14/17w; 3Ob70/26d; 2026-06-23): »In der Entscheidung kommt implicite die Ansicht zum Ausdruck, dass das Revisionsgericht sogleich über das Eventualbegehren entscheiden kann, wenn es in Abänderung des Berufungsurteils das Hauptbegehren abweist. - Hiezu Stellungnahme im Akt unter Berufung auf Rosenberg S 460, 461 und die Rechtsprechung des RG und BGH insbesonders RGZ 77,120 und BGH NJW 1952,184.« Einordnung: Das Revisionsgericht kann sogleich über das Eventualbegehren entscheiden, wenn es das Hauptbegehren abweist; Rechtsmittelrecht, nicht modelliert; nicht modelliert.
* § 410, OGH **RS0041467** (`ECLI:AT:OGH0002:1950:RS0041467`, 1Ob446/50; 6Ob71/99f; 1Ob246/14d; 2015-03-03): »Ein Ausspruch nach § 410 ZPO ist überhaupt keine Entscheidung, sondern nur die Erfüllung der dem Gerichte auferlegten Pflicht, dem Beklagten ein vom Kläger gestelltes Anbot mitzuteilen. Dieser Ausspruch ist - da es sich eben um keine Entscheidung handelt - mit einem Rechtsmittel nicht bekämpfbar.« Einordnung: Der Ausspruch nach § 410 ist keine Entscheidung und mit Rechtsmittel nicht bekämpfbar; modelliert in `ausspruchAnfechtbar`.
* § 410, OGH **RS0041470** (`ECLI:AT:OGH0002:1994:RS0041470`, 10Ob504/94; 3Ob147/12g; 2012-09-19): »Ab dem Zugang der einseitigen Erklärung des Klägers (Gläubigers) gemäß § 410 ZPO hat der Beklagte (Schuldner) das Recht, statt der eingeklagten (geschuldeten) Leistung eine nicht geschuldete mit Befreiungswirkung zu geben; es handelt sich keineswegs um eine unverbindliche, jederzeit widerrufbare Erklärung.« Einordnung: Ab dem Zugang der Erklärung des Klägers hat der Beklagte das Recht, statt der geschuldeten Leistung eine nicht geschuldete mit Befreiungswirkung zu erbringen; materielles Recht, nicht modelliert; nicht modelliert.
* § 410, OGH **RS0041477** (`ECLI:AT:OGH0002:1972:RS0041477`, 4Ob534/72; 1Ob626/92; 3Ob562/95; 6Ob71/99f; 7Ob209/02i; 7Ob164/10h; 1Ob246/14d; 2015-03-03): »Die Lösungsbefugnis im Sinne des § 410 ZPO ist überhaupt keine gerichtliche Entscheidung oder sonstige Willenserklärung, sondern nur eine in das Urteil aufgenommene Beurkundung einer privatrechtlich erheblichen Erklärung des Klägers ohne Urteilswirkung oder Vollstreckungswirkung. Exekution kann nur zur Hereinbringung der primär geforderten Leistung geführt werden, während der Ausspruch der Lösungsbefugnis nicht exequierbar ist.« Einordnung: Die Lösungsbefugnis ist nur die Beurkundung einer privatrechtlich erheblichen Erklärung des Klägers ohne Urteils- oder Vollstreckungswirkung; modelliert in `exekutionAufAbfindungsleistung`.
* § 410, OGH **RS0041484** (`ECLI:AT:OGH0002:1963:RS0041484`, 5Ob337/62; 6Ob880/82; 8Ob518/88; 1Ob707/88; 1Ob626/92; 6Ob71/99f; 7Ob164/10h; 1Ob246/14d; 2015-03-03): »Die Alternativermächtigung ist überhaupt nicht Gegenstand der richterlichen Entscheidung Sie ist nur, falls der Klage stattgegeben wird, in den Urteilsspruch aufzunehmen. Im Falle der Klagsabweisung wird sie gegenstandslos.« Einordnung: Die Alternativermächtigung ist nur bei Stattgebung in den Spruch aufzunehmen; bei Klagsabweisung wird sie gegenstandslos; modelliert in `loesungsbefugnisAuszusprechen`.
* § 410, OGH **RS0041514** (`ECLI:AT:OGH0002:1994:RS0041514`, 10Ob504/94; 7Ob164/10h; 3Ob147/12g; 2012-09-19): »Beim Anbot im Sinne des § 410 ZPO handelt es sich materiellrechtlich um eine einseitige empfangsbedürftige Willenserklärung des Gläubigers, die mit ihrem Zugang an den Erklärungsempfänger für den Gläubiger bindend wurde.« Einordnung: Das Anbot ist materiellrechtlich eine einseitige empfangsbedürftige Willenserklärung des Gläubigers, die mit Zugang bindend wird; materielles Recht, nicht modelliert; nicht modelliert.
* § 410, OGH **RS0112038** (`ECLI:AT:OGH0002:1999:RS0112038`, 6Ob71/99f; 5Ob119/19i; 2019-11-27): »Die Ablehnung eines Ausspruchs über die vom Kläger dem Beklagten gemäß § 410 ZPO eingeraumte Lösungsbefugnis ist mit Rekurs anfechtbar.« Einordnung: Die Ablehnung eines Ausspruchs über die vom Kläger eingeräumte Lösungsbefugnis ist mit Rekurs anfechtbar; modelliert in `ablehnungDesAusspruchsAnfechtbar`.

* § 411, OGH **RS0041180** (`ECLI:AT:OGH0002:1980:RS0041180`, 1Ob581/80; 1Ob525/90; 1Ob667/90; 7Ob612/93; 1Ob536/94; 6Ob211/98t; 10ObS218/01h; 5Ob11/02g; 4Ob151/07w; 1Ob83/08z; 5Ob214/10x; 7Ob214/10m; 5Ob212/10b; 1Ob200/14i; 7Ob60/15x; 1Ob28/15x; 1Ob79/16y; 8Ob26/17g; 9ObA37/17g; 5Ob64/18z; 2Ob33/18v; 4Ob99/18i; 2Ob137/18p; 9ObA83/18y; 3Ob181/18s; 2Ob122/20k; 10ObS113/22y; 10ObS104/22z; 10ObS140/22v; 6Ob143/22f; 1Ob94/23i; 2Ob51/24z; 2Ob52/24x; 2Ob108/24g; 5Ob113/25s; 2026-07-14): »Die bloße Lösung als Vorfrage in den Entscheidungsgründen löst die Bindungswirkung nicht aus. Eine zwei Entscheidungsgegenständen gemeinsame Vorfrage könnte daher in beiden Prozessen verschieden beurteilt werden.« Einordnung: Die bloße Lösung einer Vorfrage in den Entscheidungsgründen löst keine Bindungswirkung aus; modelliert in `rechtskraftErfasst` (Gegenstand `vorfrageInDenGruenden`).
* § 411, OGH **RS0042580** (`ECLI:AT:OGH0002:1950:RS0042580`, 2Ob423/50; 5Ob237/64; 6Ob701/89; 6Ob621/93; 8ObA212/94; 1Ob200/97m; 1Ob245/08y; 3Ob89/20i; 3Ob69/26g; 2Ob31/26m; 2026-10-21): »Die Wirkungen der Rechtskraft erstreckt sich sowohl auf Gesamtrechtsnachfolger wie auf Einzelrechtsnachfolger der Parteien.« Einordnung: Die Rechtskraft wirkt für und gegen Gesamt- und Einzelrechtsnachfolger; Rechtsnachfolge ist im Text von § 411 nicht geregelt (Wirkung auf Dritte), nicht modelliert; nicht modelliert.
* § 411, OGH **RS0111150** (`ECLI:AT:OGH0002:1998:RS0111150`, 1Ob256/98y; 1Ob109/00m; 7Ob44/02z; 9ObA112/04t; 3Ob129/05z; 4Ob42/18g; 1Ob37/18z; 6Ob97/21i; 3Ob69/26g; 2Ob31/26m; 2026-10-21): »Die Erstreckung der Wirkungen der materiellen Rechtskraft auf Einzelrechtsnachfolger ist eine Funktion des Rechtsübergangs an sich. Sie bedarf keines weiteren konstitutiven Akts.« […] »Eine neue Klage des Rechtsnachfolgers beziehungsweise gegen diesen löst daher im Verhältnis zur anderen Partei des Vorprozesses auch die Bindungswirkung der materiellen Rechtskraft aus, soweit der Klagegrund beziehungsweise Einwendungsgrund innerhalb der objektiven Grenzen der materiellen Rechtskraft liegt.« Einordnung: Erstreckung auf Einzelrechtsnachfolger; subjektive Grenzen der Rechtskraft, nicht modelliert; nicht modelliert.
* § 411, OGH **RS0041582** (`ECLI:AT:OGH0002:1959:RS0041582`, 5Ob27/58; 1Ob4/63 (1Ob5/63); 1Ob247/68; 5Ob269/69; 1Ob25/72; 1Ob129/72; 1Ob174/73; 1Ob129/74; 2Ob177/79; 2Ob153/82; 9ObA14/87; 2Ob570/88; 1Ob561/92; 1Ob12/93; 7Ob503/94; 3Ob502/95; 1Ob5/94; 3Ob125/95; 5Ob502/96; 9Ob290/97f; 5Ob240/00f; 6Ob273/01t; 1Ob33/02p; 1Ob201/02v; 2Ob71/07s; 1Ob5/10g; 5Ob17/10a; 7Ob116/11a; 5Ob220/10d; 5Ob47/17y; 10Ob27/18w; 6Ob3/19p; 5Ob179/21s; 5Ob103/23t; 2Ob31/26m; 2026-10-21): »Wird derselbe Anspruch auf Grund eines anderen Sachvorbringens geltend gemacht als dem Gerichte im Vorprozess vorlag, dann steht die Rechtskraft des früheren Urteiles der neuerlichen Einklagung des Anspruches nicht entgegen.« Einordnung: Wird derselbe Anspruch auf anderes Sachvorbringen gestützt, steht die Rechtskraft nicht entgegen; Streitgegenstandslehre (objektive Grenzen), nicht modelliert; nicht modelliert.
* § 411, OGH **RS0040727** (`ECLI:AT:OGH0002:1958:RS0040727`, 1Ob263/58; 5Ob140/73; 7Ob255/75 (7Ob256/75); 2Ob518/77; 1Ob716/81; 6Ob590/83; 1Ob504/90; 1Ob711/89; 6Ob111/19w; 8Ob56/19x; 7Ob13/21v; 1Ob63/23f; 3Ob67/23h; 2Ob31/24h; 7Ob132/24y; 2Ob11/26w; 10ObS12/26a; 8Ob45/26i; 9Ob44/26z; 10ObS89/26z; 2026-10-19): »Für die Beurteilung, ob ein Urteil oder ein Beschluss vorliegt, ist nicht die tatsächlich gewählte, sondern die vom Gesetz vorgesehene Form der Entscheidung maßgebend.« Einordnung: Ob ein Urteil oder ein Beschluss vorliegt, bestimmt die vom Gesetz vorgesehene Form (Rechtsmittelrecht); modelliert im Modul zu §§ 425 und 426 (`massgeblicheForm`); hier nicht modelliert.
* § 411, OGH **RS0107779** (`ECLI:AT:OGH0002:1997:RS0107779`, 3Ob16/97t; 2Ob159/99t; 1Ob204/03m; 8ObA28/06k; 7Ob213/08m; 6Ob64/13z; 4Ob188/13w; 9Ob2/15g; 5Ob205/15f; 4Ob16/17g; 5Ob117/17t; 4Ob69/18b; 10ObS61/22a; 10Ob48/23s; 4Ob63/24d; 10ObS5/25w; 6Ob90/26t; 2026-09-29): »Ein Verstoß gegen die Teilrechtskraft im Sinn des § 466 ZPO begründet einen ungeschriebenen Nichtigkeitsgrund nach § 477 ZPO.« Einordnung: Ein Verstoß gegen die Teilrechtskraft ist ein ungeschriebener Nichtigkeitsgrund; Rechtsmittelrecht, nicht modelliert; nicht modelliert.
* § 411, OGH **RS0040743** (`ECLI:AT:OGH0002:1954:RS0040743`, 3Ob336/54 (3Ob337/54); 3Ob505/57; 1Ob411/53; 2Ob107/57; 2Ob312/58; 1Ob241/60; 6Ob187/61; 5Ob8/66; 4Ob15/69; 4Ob13/72; 1Ob65/75; 7Ob802/76 (7Ob803/76-7Ob807/76); 4Ob552/78 (4Ob553/78); 6Ob553/90; 1Ob8/90; 5Ob261/02x; 5Ob242/02b; 1Ob178/04i; 2Ob144/09d; 5Ob212/10b; 2Ob58/15s; 7Ob165/16i; 4Ob123/17t; 1Ob166/24d; 7Ob108/25w; 3Ob68/26k; 2026-07-20): »In das Verfahren über den Grund des Anspruches sind vielmehr sämtliche das Bestehen des Anspruches betreffende Behauptungen der Parteien verwiesen.« […] »Um den Eintritt der rechtskräftigen Feststellung des aufrechten Bestandes der Schadenersatzforderung zu verhindern, muss die beklagte Partei noch vor dem Schluss der Verhandlung erster Instanz, die den Grund des Anspruches betrifft, sämtliche Einwendungen dazu vorbringen.« Einordnung: Im Zwischenurteil über den Grund erwächst der Bestand des Anspruchs in Rechtskraft; alle Einwendungen zum Bestehen sind vorher vorzubringen; Zwischenurteil (§ 393, siehe das Modul zu §§ 391 bis 395), hier nicht modelliert; nicht modelliert.

Gelesen und als nicht einschlägig gestrichen: Rechtssätze zur Wertsicherung und Bemessung von Renten nach dem ABGB (RS0019225, RS0031369), materielles Schadenersatzrecht; Rechtssatz zu den Voraussetzungen eines öffentlich-rechtlichen Versorgungsanspruchs der früheren Ehefrau (RS0038005), materielles Unterhaltsrecht; Rechtssatz zur Belastungsübernahme nach § 1404 ABGB (RS0033314), materielles Recht; Rechtssatz, der nur auf RS0041265 verweist (RW0000916); zu § 411: Rechtssätze zur Rechtskraft im außerstreitigen Unterhaltsverfahren und zur Umstandsklausel (RS0107666, RS0007161) und zur Rechtskraft von Bescheiden im sozialgerichtlichen Leistungsverfahren (RS0110119), ein anderes Verfahren als das Urteil nach der ZPO.

## Spannungen

### Verurteilung zu künftigen Alimenten nur bei Verzug oder drohender Verletzung?
**Art:** Einschränkung

**Wortlaut:** § 406 Satz 2 ZPO (`NOR12020543`): „Bei Ansprüchen auf Alimente kann auch zu Leistungen verurtheilt werden, welche erst nach Erlassung des Urtheiles fällig werden.“

**Rechtsprechung:** OGH RS0047184: »Die Verurteilung des Unterhaltspflichtigen zu künftigen Unterhaltsleistungen hat eine bereits eingetretene oder zumindest drohende Verletzung des Unterhaltsanspruches des Unterhaltsberechtigten zur Voraussetzung.« OGH RS0041109: »Eine Verurteilung zu künftigen Leistungen gemäß § 406 zweiter Satz ZPO setzt entweder eingetretenen Schuldnerverzug oder zumindest eine drohende Verletzung der künftigen Verpflichtungen voraus (Hier: Ausgedingsleistungen).«

**Modell:** `verurteilungNachFaelligkeit` folgt den Rechtssätzen: ein nach dem maßgebenden Zeitpunkt fälliger Aliment-Anspruch führt nur bei eingetretenem oder drohendem Verzug zur Verurteilung (Wertung, Befugnis nach Satz 2); ohne diese Voraussetzung ist die Verurteilung ausgeschlossen, auch wenn der Wortlaut sie zulässt (`faelligkeit_beispiele`). Der Wortlaut nennt die Voraussetzung nicht. Die eingetretene Fälligkeit nach Satz 1 („nur zulässig, wenn“) ist eine notwendige Bedingung und macht die Verurteilung nicht schon zulässig (`eingetretene_faelligkeit_genuegt_nicht`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beginn der Leistungsfrist (§ 409 Abs 3):** Der Text rechnet im ersten Fall „von dem Tage an“, an dem das Urteil wirksam geworden ist, im zweiten „von dem Tage nach“ dem Eintritt der Rechtskraft; § 125 Abs 1 lässt den Tag des Ereignisses nicht mitzählen (ist die Frist materiell, so gelten die §§ 123 bis 129 ZPO nicht, und dasselbe folgt aus § 902 Abs 1 ABGB, `NOR12018626`, und Art 3 Abs 1 EuFrÜb). Ob der Wirksamkeitstag im ersten Fall mitzählt (Ende 13 Tage danach) oder nicht (14 Tage danach), ist offen. Das Modell führt die Lesart als Pflichtparameter (`Lesart409`, kein Standardwert) und zeigt den Unterschied an einem Beispiel (`lesarten_409_verschieden`: 14. gegen 15. 12. 2026, 24. gegen 28. 12. 2026); `leistungsfristEndeOffen` gibt bei verschiedenen Enden `offen`. Im zweiten Fall wirkt die Lesart nicht.
* **Fristverschiebung der Leistungsfrist (§ 409):** Der Paragraph sagt nicht, was gilt, wenn die Leistungsfrist an einem freien Tag endet, und keine gelesene Entscheidung entscheidet es.
  * **Lesart des Modells:** Die Frist ist materiell, weil sie bestimmt, bis wann der Verpflichtete dem Gegner leistet, nicht bis wann er im Verfahren handelt. § 903 Satz 3 ABGB (`NOR12018627`) stellt ausdrücklich auf den letzten Tag ab, der „für eine Leistung“ bestimmt ist, und Art 1 Abs 1 EuFrÜb (`NOR12010622`) erfasst Fristen, die „von einem Gericht“ festgesetzt sind. Danach rückt das Ende von Samstag, Sonntag und Feiertag auf den nächsten Werktag; am Karfreitag hängt es davon ab, ob er noch notifiziert ist (`Regel.zivilrecht`).
  * **Beleg:** OGH 7 Ob 157/07z (26. 9. 2007, `JJT_20070926_OGH0002_0070OB00157_07Z0000_000`, zu § 382b Abs 4 EO) nennt die Leistungsfrist als Beispiel: Sie werde »als materiell-rechtliche Frist« oder als Frist »mit materiell-rechtlichem und prozessualen Charakter« angesehen, und auch für die zweite Ansicht seien die §§ 123 bis 129 ZPO nach Buchegger nicht anwendbar. Die Frage war dort »nicht abschließend zu beantworten«. Für »alle materiell-rechtlichen Fristen des Privatrechts« gilt danach die Verschiebung nach § 903 Satz 3 ABGB und Art 5 EuFrÜb, auch am Samstag. Dass die Leistungsfrist so rückt, ist eine **Folgerung** daraus, nicht entschieden.
  * **Gegenlesart:** § 126 Abs 1 ZPO (`NOR40138482`) nennt gesetzliche und richterliche Fristen, Abs 2 spricht vom Ende ‚einer Frist‘ ohne Einschränkung. Danach rückt auch ein Ende am Karfreitag fest (`leistungsfristEndeNach409` mit `Regel.zpo126`). An Samstagen, Sonntagen und Feiertagen führen beide Lesarten zum selben Tag.
  * **Rechnung:** Die offene Lesart wird nicht entschieden: `leistungsfristEnde` rechnet beide Regeln (`endeBeiderRegeln409`), ein Ende steht nur fest, wenn sie übereinstimmen. Am Karfreitag ist es deshalb auch dann `offen`, wenn er nicht mehr als notifiziert gilt (`leistungsfrist409_freie_tage`); gilt er als notifiziert, rücken beide Regeln auf denselben Tag.
  * **Suche** in den Entscheidungstexten der Justiz am 22. Dezember 2026: „Leistungsfrist“ mit „Samstag“ 20 Treffer, mit „Sonntag“ 16, mit „§ 903 ABGB“ 2, mit „126 Abs 2 ZPO“ 1. Einschlägig war nur 7 Ob 157/07z. Kommentare sind nicht eingesehen.
* **Reine Unterlassung (§ 409 Abs 1 Satz 1):** Der Wortlaut nennt „die Verbindlichkeit zu einer Leistung“ ohne Einschränkung; dass bei reinen Unterlassungsansprüchen keine Frist zu setzen ist, stützt sich allein auf OGH RS0041265 und RS0041260 (`leistungsfristZuBestimmen`).
* **Bezug des Relativsatzes (§ 411 Abs 1 Satz 1):** ‚hinsichtlich dessen gemäß §§ 236 oder 259 die Feststellung begehrt wurde‘ kann sich auf das Rechtsverhältnis oder Recht allein oder auch auf den durch Klage oder Widerklage geltend gemachten Anspruch beziehen. Das Modell nimmt das Erste an (sonst wäre jedes Leistungsurteil ohne Feststellungsbegehren nicht rechtskraftfähig); der Text sagt es nicht ausdrücklich.
* **Teilbetrag bei der Gegenforderung (§ 411 Abs 1 Satz 3):** ‚nur bis zur Höhe des Betrages, mit welchem aufgerechnet werden soll‘ nennt eine Obergrenze; ob die Rechtskraft darüber hinaus bei einer Gegenforderung, die kleiner als der Aufrechnungsbetrag ist, den Rest erfasst, sagt der Text nicht (`rechtskraftGegenforderung` fragt nach einem Betrag und vergleicht ihn mit dem Aufrechnungsbetrag).
* **„Offenbar notwendig“ (§ 407 Abs 1):** Der Text nennt keinen Maßstab; der Rechtssatz RS0041164 nennt die Gefährdung der künftigen Vollstreckung; im Modell eine Wertung (`sicherheitsleistungImUrteil`).
* **Arbeit oder Geschäft (§ 409 Abs 2):** Die „angemessene Frist“ bestimmt das Gericht; sie ist keine Zahl im Modell (`Frist409.angemessen`).

## Befunde

Das Modul `Urteilsinhalt404` bildet § 404, § 405, § 406, § 407, § 408, § 409, § 410, § 411 in 40 Definitionen und Typen ab; alle 23 Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Urteilsinhalt (`erledigungspflicht_beispiele`, `abweisung_beispiele`, `gemeinschaftliches_urteil_beispiele`):** Die Hauptsacheanträge sind zu erledigen, soweit nicht früher entschieden oder abgesondert vorbehalten; bedingte Entscheidungen sind unzulässig; die Verbindung nach § 187 erlaubt das gemeinschaftliche Urteil.
* **Bindung an die Anträge (`antragsbindung_beispiele`, `eventualbegehren_beispiele`):** Ohne Antrag kein Zuspruch, auch nicht von Früchten, Zinsen und Nebenforderungen; ein Minus ist zulässig; das Eventualbegehren entfällt bei Stattgebung des Hauptbegehrens.
* **Fälligkeit (`faelligkeit_beispiele`, `verurteilung_monoton`, `eingetretene_faelligkeit_genuegt_nicht`, `fehlende_faelligkeit_schliesst_aus`):** Die Fälligkeit zur Zeit des Schlusses der Verhandlung ist notwendig (fehlt sie, ist die Verurteilung ausgeschlossen), aber nicht hinreichend (sie macht die Verurteilung nicht schon zulässig); Alimente für die Zukunft nur bei Verzug oder drohender Verletzung.
* **Sicherheit, Mutwille (`sicherheit_beispiele`, `mutwillen_beispiele`):** Sicherheitsleistung bei Geldrenten wegen Tötung, Körperverletzung oder Freiheitsentziehung; Entschädigung für mutwillige Prozessführung nur der siegenden Partei und mit ziffernmäßigem Antrag.
* **Leistungsfrist und Lösungsbefugnis (`leistungsfrist_beispiele`, `leistungsfristende_beispiele`, `loesungsbefugnis_beispiele`):** Vierzehn Tage bei Geld und Sachen, angemessene Frist bei Arbeit, keine bei reiner Unterlassung; Fristbeginn mit der Wirksamkeit oder der Rechtskraft, im ersten Fall mit Lesart als Pflichtparameter (`lesarten_409_verschieden`, `lesart_409_nur_ohne_rechtsmittel`); Weihnachten 2026 als Verschiebungsfall; freie Endtage in beiden Lesarten (`leistungsfrist409_freie_tage`); mit Rechtsmittel steht ein einziges rechnerisches Ende (`leistungsfristEndeOffen_rechtsmittel`); Lösungsbefugnis nur bei Stattgebung.
* **Rechtskraft (`rechtskraft_beispiele`, `gegenforderung_beispiele`, `gegenforderung_nicht_ueber_aufrechnung`, `rechtskraft_von_amts_wegen`, `beruecksichtigung_beispiele`):** Nicht mehr anfechtbare Urteile erwachsen in Rechtskraft über Ansprüche aus Klage oder Widerklage und über Feststellungen nach § 236 oder § 259, nur soweit entschieden ist; die Vorfrage in den Gründen erwächst nicht (RS0041180); die Gegenforderung nur bis zum Aufrechnungsbetrag; die Rechtskraft ist von Amts wegen zu berücksichtigen, die Einrede ist unerheblich.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, Voraussetzung feststehend verfehlt oder Verbot = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* Beträge sind in Cent; der maßgebende Zeitpunkt der Fälligkeit ist der Schluss der Verhandlung (OGH RS0036969).
* Fristbeginn § 409 Abs 3: Lesart des Wirksamkeitstags ist Pflichtparameter; die Leistungsfrist ist als materielle Frist (`Regel.zivilrecht`) und nach der Gegenlesart (`Regel.zpo126`) gerechnet; die materielle Einordnung ist eine Folgerung (siehe die Wortlautfrage zur Fristverschiebung).
* **Zeitlicher Bereich:** Gerechnet wird nach geltendem Recht; Fristenden vor dem 1. 1. 2012 sind nicht geprüft. Bis dahin verschob § 126 Abs 2 ZPO nach seinem Wortlaut nur ein Ende an einem Sonntag oder Feiertag; die heutige Fassung (`NOR40138482`) gilt seit 1. 1. 2012.
* § 411: Der Relativsatz ‚hinsichtlich dessen …‘ bezieht sich auf das Rechtsverhältnis oder Recht (Wortlautfrage); Rechtskraft setzt voraus, dass über den Gegenstand entschieden ist (‚insoweit als‘).
* Die Wertungen (drohende Verletzung, offenbare Notwendigkeit, Mutwillen, Verschlechterung der Vermögensverhältnisse) sind Eingabe.

## Nicht modelliert

Nicht abgebildet sind das Rechtsmittelrecht (Mangelhaftigkeit statt unrichtiger rechtlicher Beurteilung RS0041089, Rüge der nicht gänzlichen Erledigung RS0039606, zu kurze Leistungsfrist RS0132632), das Konkursrecht (RS0123111, RS0035890), das Streitgegenstands- und Antragsrecht (RS0037610, RS0037551, RS0031014, RS0008751), das Provisorialverfahren (RS0004877), das materielle Recht der Lösungsbefugnis (RS0017669, RS0041470, RS0041514, RS0024633) und die Art der Sicherheit (RS0107697); zu § 411 die Wirkung auf Rechtsnachfolger (RS0042580, RS0111150), die objektiven Grenzen (Sachvorbringen RS0041582, Zwischenurteil RS0040743), die Rechtsmittelfolgen (RS0107779) und die Abgrenzung von Urteil und Beschluss (RS0040727, siehe das Modul zu §§ 425 und 426). Die Rechtssätze zur Wertsicherung von Renten, zum öffentlich-rechtlichen Versorgungsanspruch der früheren Ehefrau, zur Belastungsübernahme und der Verweis RW0000916 sind als nicht einschlägig gestrichen.

## Mutationstest

Prüfung mit `tools/mutiere.py` (18. Dezember 2026, `-j 2`; nach dem Review neu gelaufen am 18. Dezember 2026): 64 Mutanten, 60 gültig, 59 getötet, 1 überlebt, 4 ungültig (Fehler in einer Definition; zählen nicht).
* **Nach der Umstellung der Leistungsfrist (22. Dezember 2026, `-j 1`, Issue #1176; die übrigen Zahlen sind der Stand davor):** `fristBezugstag`, `leistungsfristEndeNach409`, `leistungsfristEnde`, `leistungsfristEndeOffen`: 15 Mutanten, 14 gültig, alle getötet, 1 ungültig.
* **Nach dem Review (23. Dezember 2026, `-j 1`):** `endeBeiderRegeln409`, `leistungsfristEnde`: 7 Mutanten, 7 gültig, alle getötet; dazu 2 Handmutanten (nur eine der beiden Regeln), getötet.
* **Sätze ohne brechenden Mutanten (2 von 21):** `erledigungspflicht_beispiele`, `rechtskraft_von_amts_wegen`. Jeder ist durch mindestens einen Handmutanten gebrochen (Handmutanten der Definitionen ohne gültigen Mutanten oder gezielte Mutanten, siehe unten).
* **Definitionen ohne Killer (0):** – (der einzige gleichwertige Mutant von `leistungsfristEnde` überlebt, siehe Überlebende; die übrigen Mutanten werden getötet).
* **Definitionen ohne gültigen Mutanten (8):** `urteilMussErledigen`, `bedingteEntscheidungZulaessig`, `hauptsacheDurchAntragAufhaltbar`, `leistungsfristZuBestimmen`, `ausspruchAnfechtbar`, `ablehnungDesAusspruchsAnfechtbar`, `exekutionAufAbfindungsleistung`, `rechtskraftZuBeruecksichtigen`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen, Bool-Literale tauschen; `befugnis` und `Ausgang.ausWertung`, `Wertung.und` und `Wertung.oder` gegeneinander tauschen, `Wertung.nicht` und `!` weglassen): 12 gebildet, 12 gültig, 12 getötet, 0 überlebt.
* **Überlebende (1), alle gleichwertig:** 1 Vertauschungen von Ereignistag und Tagesanzahl in `tagesfristEnde` oder `tagesfristEndeOffen` (in `leistungsfristEnde`; beide gehen nur als Summe ein, die Addition ist kommutativ).
* **Gezielte Handmutanten (8, alle getötet):**
  * `rechtskraftZuBeruecksichtigen`: Einrede wirksam gemacht: bricht `rechtskraft_von_amts_wegen`, `beruecksichtigung_beispiele`.
  * `rechtskraftErfasst`: Entscheidung negiert: bricht `rechtskraft_beispiele`, `beruecksichtigung_beispiele`.
  * `rechtskraftErfasst`: Vorfrage ‚nicht geregelt‘ statt ausgeschlossen: bricht `rechtskraft_beispiele`.
  * `rechtskraftGegenforderung`: strenge statt weiter Grenze: bricht `gegenforderung_beispiele`, `gegenforderung_nicht_ueber_aufrechnung`.
  * `verurteilungNachFaelligkeit`: Fälligkeit als hinreichende Bedingung (`besteht`): bricht `faelligkeit_beispiele`, `eingetretene_faelligkeit_genuegt_nicht`.
  * `fristBezugstag`: Wirksamkeitstag zählt mit wie nicht: bricht `leistungsfristende_beispiele`, `lesarten_409_verschieden`.
  * `leistungsfristZuBestimmen`: Arbeit oder Geschäft verneint: bricht `leistungsfrist_beispiele`.
  * `rechtskraftZuBeruecksichtigen`: `besteht` durch ‚nicht geregelt‘ ersetzt: bricht `beruecksichtigung_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 404, 405, 406, 407, 408, 409, 410, 411 ZPO, OGH RS0006324, RS0040903, RS0037485, RS0037603, RS0037625, RS0036969, RS0041109, RS0047184, RS0041155, RS0041164, RS0041171, RS0041173, RS0041191, RS0041260, RS0041265, RS0123981, RS0001415, RS0041467, RS0041477, RS0041484, RS0112038, RS0041180 | `erledigungspflicht_beispiele`, `abweisung_beispiele`, `gemeinschaftliches_urteil_beispiele`, `antragsbindung_beispiele`, `eventualbegehren_beispiele`, `faelligkeit_beispiele`, `verurteilung_monoton`, `sicherheit_beispiele`, `mutwillen_beispiele`, `leistungsfrist_beispiele`, `leistungsfristende_beispiele`, `lesarten_409_verschieden`, `leistungsfrist409_freie_tage`, `leistungsfristEndeOffen_rechtsmittel`, `loesungsbefugnis_beispiele`, `rechtskraft_beispiele`, `gegenforderung_beispiele`, `rechtskraft_von_amts_wegen`

namespace AustrianLawLean.ZPO.Urteilsinhalt404

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026 kalender2026Mit)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Inhalt des Urteils (§ 404) -/

/-- Stand eines Antrags in der Hauptsache bei der Urteilsfällung. -/
inductive Antragsstand404 where
  /-- Noch nicht entschieden und nicht vorbehalten. -/
  | offenerAntrag
  /-- Über den Antrag wurde bereits früher entschieden. -/
  | frueherEntschieden
  /-- Der Antrag wurde einer abgesonderten Erledigung vorbehalten. -/
  | abgesondertVorbehalten
  deriving DecidableEq, Repr

/-- **§ 404 Abs 1:** Das in der Hauptsache gefällte Urteil hat alle die Hauptsache betreffenden Anträge zu erledigen (`besteht`), sofern nicht über einzelne bereits früher entschieden wurde oder sie einer
    abgesonderten Erledigung vorbehalten werden (dann entfällt die Pflicht: `ausgeschlossen`).
    * @key p404/abs1 -/
def urteilMussErledigen : Antragsstand404 → Ausgang
  | .offenerAntrag => .besteht
  | .frueherEntschieden => .ausgeschlossen
  | .abgesondertVorbehalten => .ausgeschlossen

/-- Der abweisliche Teil des Urteilstenors muss den gesamten abgewiesenen Teil des Klagebegehrens umfassen (OGH RS0040903): der zugesprochene und der im Spruch abgewiesene Betrag ergeben
    das Begehren (Beträge in Cent).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 404 Abs 1. -/
def abweisungUmfasstAllesAbgewiesene (begehrt zugesprochen imSpruchAbgewiesen : Nat) : Bool :=
  decide (zugesprochen + imSpruchAbgewiesen = begehrt)

/-- Bedingte Entscheidungen sind unzulässig (OGH RS0006324: Nichtigkeit): `ausgeschlossen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 404. -/
def bedingteEntscheidungZulaessig : Ausgang := .ausgeschlossen

/-- **§ 404 Abs 2:** Mehrere nach § 187 zu gemeinsamer Verhandlung verbundene Rechtsstreitigkeiten können durch ein gemeinschaftliches Urteil entschieden werden (`besteht`), wenn die Verbindung nicht vor
    Fällung des Urteils aufgehoben und nicht über einen der verbundenen Prozesse nach § 390 durch besonderes Urteil entschieden wurde; sonst regelt der Absatz nichts.
    * @key p404/abs2 -/
def gemeinschaftlichesUrteil (verbundenNach187 verbindungVorUrteilAufgehoben besonderesUrteilNach390 : Bool) : Ausgang :=
  if verbundenNach187 && !verbindungVorUrteilAufgehoben && !besonderesUrteilNach390 then .besteht else .nichtGeregelt

/-! ## Bindung an die Anträge (§ 405) -/

/-- Die Art dessen, was einer Partei zugesprochen werden soll. -/
inductive Zuspruch405 where
  | hauptsache
  | fruechte
  | zinsen
  | andereNebenforderung
  deriving DecidableEq, Repr

/-- **§ 405 Satz 1:** Das Gericht ist nicht befugt, einer Partei etwas zuzusprechen, was nicht beantragt ist (`ausgeschlossen`); ist es beantragt, regelt der Satz nichts (kein Zuspruchszwang).
    * @key p405/t1/satz1 -/
def zuspruchBefugt (beantragt : Bool) : Ausgang := if beantragt then .nichtGeregelt else .ausgeschlossen

/-- **§ 405 Satz 2:** Das gilt insbesondere von Früchten, Zinsen und anderen Nebenforderungen: ohne Antrag `ausgeschlossen`; die Hauptsache fällt unter Satz 1, nicht unter Satz 2 (`nichtGeregelt`).
    * @key p405/t1/satz2 -/
def nebenforderungOhneAntrag (z : Zuspruch405) (beantragt : Bool) : Ausgang :=
  match z with
  | .hauptsache => .nichtGeregelt
  | _ => zuspruchBefugt beantragt

/-- Liegt ein Zuspruch (zugesprochen, in Cent) innerhalb des beantragten Betrages? Ein Minus gegenüber dem Antrag ist zulässig (OGH RS0037485); ein Mehr überschreitet § 405.
    * @key p405/t1/satz1 -/
def zuspruchInnerhalbAntrag (beantragt zugesprochen : Nat) : Bool := decide (zugesprochen ≤ beantragt)

/-- Wurde dem Hauptbegehren Folge gegeben, entfällt die Entscheidung über ein Eventualbegehren (`ausgeschlossen`, OGH RS0037625); sonst ist über das Hauptbegehren zuerst zu entscheiden und dann
    über das Eventualbegehren (`besteht`, RS0037603).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 405. -/
def eventualbegehrenZuEntscheiden (hauptbegehrenStattgegeben : Bool) : Ausgang :=
  if hauptbegehrenStattgegeben then .ausgeschlossen else .besteht

/-! ## Fälligkeit (§ 406) -/

/-- Die Art des Anspruchs. -/
inductive Anspruch406 where
  /-- Anspruch auf Alimente. -/
  | alimente
  /-- Jeder andere Leistungsanspruch. -/
  | sonstigerLeistungsanspruch
  deriving DecidableEq, Repr

/-- **§ 406 Satz 1 und 2:** Die Verurteilung zu einer Leistung ist nach Satz 1 „nur zulässig, wenn“ die Fälligkeit zur Zeit der Urteilsschöpfung bereits eingetreten ist (maßgebend ist der Schluss der
    Verhandlung, OGH RS0036969: Eingabe massgebend). Die Fälligkeit ist damit eine notwendige Bedingung: Fehlt sie, ist die Verurteilung `ausgeschlossen` (außer bei Alimenten nach Satz 2); ist sie
    eingetreten, folgt daraus nicht schon die Zulässigkeit, der Satz regelt dann nichts (`nichtGeregelt`; weitere Voraussetzungen wie der Antrag nach § 405 sind nicht Gegenstand dieses Satzes). Bei
    Ansprüchen auf Alimente kann nach Satz 2 auch zu Leistungen verurteilt werden, die erst nach Erlassung des Urteils fällig werden (Befugnis, `besteht`); das setzt nach OGH RS0047184 und RS0041109
    voraus, dass die Verletzung des Anspruchs bereits eingetreten oder zumindest drohend ist (Wertung, Eingabe verzugOderDrohendeVerletzung): ohne sie ist die Verurteilung `ausgeschlossen`.
    * @key p406/t1/satz1
    * @key p406/t1/satz2 -/
def verurteilungNachFaelligkeit (a : Anspruch406) (faelligkeit massgebend : Tag) (verzugOderDrohendeVerletzung : Wertung) : Ausgang :=
  if faelligkeit ≤ massgebend then .nichtGeregelt
  else match a with
    | .sonstigerLeistungsanspruch => .ausgeschlossen
    | .alimente =>
      match verzugOderDrohendeVerletzung with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen

/-! ## Sicherheitsleistung bei Geldrenten (§ 407) -/

/-- Wegen welchen Ereignisses die Geldrente zu entrichten ist. -/
inductive Rentengrund where
  | toetung
  | koerperverletzung
  | freiheitsentziehung
  /-- Ein anderer Grund, z. B. Vertragsverletzung (OGH RS0041155). -/
  | andererGrund
  deriving DecidableEq, Repr

/-- Ist der Rentengrund einer der in § 407 genannten? -/
def rentengrundErfasst : Rentengrund → Bool
  | .andererGrund => false
  | _ => true

/-- **§ 407 Abs 1 Satz 1:** Bei Verurteilung zur Entrichtung einer Geldrente wegen Tötung, Körperverletzung oder Freiheitsentziehung kann das Gericht, wenn eine Sicherstellung der künftigen Zahlungen
    offenbar notwendig erscheint (Wertung; nach OGH RS0041164 ist sie es nur, wenn die künftige Vollstreckung gefährdet ist), auf Antrag im Urteil auch auf Sicherheitsleistung erkennen (`besteht`).
    Ohne Antrag oder bei anderem Rentengrund regelt der Satz nichts.
    * @key p407/abs1/satz1 -/
def sicherheitsleistungImUrteil (g : Rentengrund) (antrag : Bool) (offenbarNotwendig : Wertung) : Ausgang :=
  if rentengrundErfasst g && antrag then Ausgang.ausWertung offenbarNotwendig else .nichtGeregelt

/-- **§ 407 Abs 1 Satz 2:** Wurde im Prozess kein Antrag gestellt, kann der Berechtigte nachträglich im Klageweg Sicherheitsleistung verlangen, falls die Vermögensverhältnisse des Verpflichteten sich
    inzwischen erheblich verschlechtert haben (Wertung; „inzwischen“ heißt nach einem Reichsgerichts-Spruch von 1940, im RIS als RS0105174 geführt und kein OGH-Rechtssatz, nach dem Schluss der Verhandlung);
    bei anderem Rentengrund regelt der Satz nichts.
    * @key p407/abs1/satz2 -/
def nachtraeglicheSicherheit (g : Rentengrund) (vermoegenErheblichVerschlechtert : Wertung) : Ausgang :=
  if rentengrundErfasst g then Ausgang.ausWertung vermoegenErheblichVerschlechtert else .nichtGeregelt

/-- **§ 407 Abs 2:** Unter derselben Voraussetzung kann der Berechtigte eine Erhöhung der im Urteil bestimmten Sicherheit mittels Klage begehren; es muss eine Sicherheit im Urteil bestimmt sein.
    * @key p407/abs2 -/
def erhoehungDerSicherheit (g : Rentengrund) (sicherheitImUrteilBestimmt : Bool) (vermoegenErheblichVerschlechtert : Wertung) : Ausgang :=
  if sicherheitImUrteilBestimmt then nachtraeglicheSicherheit g vermoegenErheblichVerschlechtert else .nichtGeregelt

/-! ## Mutwillige Prozessführung (§ 408, Klagen bis 23. Dezember 2026) -/

/-- **§ 408 Abs 1 (Klagen bis 23. Dezember 2026):** Findet das Gericht, dass die unterliegende Partei offenbar mutwillig Prozess geführt hat (Wertung), kann es sie auf Antrag der siegenden Partei zur Leistung eines entsprechenden
    Entschädigungsbetrages verurteilen (`besteht`). Nur die siegende Partei kann den Betrag erhalten (OGH RS0041171); ohne ihren Antrag oder wenn der Antragsteller nicht siegt, regelt der Absatz nichts.
    * @key p408/abs1 -/
def entschaedigungMoeglich (antragDerSiegendenPartei antragstellerObsiegt : Bool) (mutwilligGefuehrt : Wertung) : Ausgang :=
  if antragDerSiegendenPartei && antragstellerObsiegt then Ausgang.ausWertung mutwilligGefuehrt else .nichtGeregelt

/-- Das Begehren nach § 408 erfordert die ziffernmäßige Angabe des Betrages (OGH RS0041191: `besteht` bei Angabe, sonst `ausgeschlossen`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 408 Abs 1. -/
def entschaedigungsantragBestimmt (ziffernmaessig : Bool) : Ausgang := if ziffernmaessig then .besteht else .ausgeschlossen

/-- **§ 408 Abs 2:** Durch die Verhandlung über den Antrag darf die Entscheidung in der Hauptsache nicht aufgehalten werden (`ausgeschlossen`).
    * @key p408/abs2 -/
def hauptsacheDurchAntragAufhaltbar : Ausgang := .ausgeschlossen

/-- **§ 408 Abs 3:** Der Entschädigungsbetrag ist nach freier Überzeugung zu bestimmen (§ 273); er ist ein materiellrechtlicher Schadenersatzanspruch, der dem Grunde nach bewiesen sein muss
    (OGH RS0041173): ohne Nachweis des Schadens dem Grunde nach `ausgeschlossen`, sonst die freie Bemessung der Höhe (`besteht`).
    * @key p408/abs3 -/
def freieBemessungDesBetrags (schadenDemGrundeNachBewiesen : Bool) : Ausgang :=
  if schadenDemGrundeNachBewiesen then .besteht else .ausgeschlossen

/-! ## Leistungsfrist (§ 409) -/

/-- Die Art der auferlegten Leistung. -/
inductive Leistung409 where
  /-- Zahlung von Geld oder Übergabe einer (vertretbaren oder bestimmten) Sache (Abs 1). -/
  | geldOderSache
  /-- Verrichtung einer Arbeit oder eines Geschäftes (Abs 2). -/
  | arbeitOderGeschaeft
  /-- Reine Unterlassung (OGH RS0041265: § 409 nicht anzuwenden). -/
  | reineUnterlassung
  deriving DecidableEq, Repr

/-- Die im Urteil zu bestimmende Frist. -/
inductive Frist409 where
  /-- Eine feste Zahl von Tagen. -/
  | tage (n : Nat)
  /-- Eine angemessene Frist, vom Gericht unter Berücksichtigung der persönlichen Verhältnisse zu bestimmen. -/
  | angemessen
  /-- Keine Frist. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 409 Abs 1 Satz 1:** Wird in einem Urteil die Verbindlichkeit zu einer Leistung auferlegt, ist zugleich die Frist für diese Leistung zu bestimmen (`besteht`); nicht bei reinen
    Unterlassungsansprüchen (OGH RS0041265, RS0041260: `ausgeschlossen`). Die Frist ist ein richterlicher Ausspruch: ohne ihn gibt es keine gesetzliche Exekutionsstundung (RS0123981).
    * @key p409/abs1/satz1 -/
def leistungsfristZuBestimmen : Leistung409 → Ausgang
  | .geldOderSache => .besteht
  | .arbeitOderGeschaeft => .besteht
  | .reineUnterlassung => .ausgeschlossen

/-- **§ 409 Abs 1 Satz 2 und Abs 2 Satz 1:** Die Frist beträgt, sofern im Gesetz nicht etwas anderes bestimmt ist (Eingabe abweichendNachGesetz), vierzehn Tage; bei der Verpflichtung zur Verrichtung
    einer Arbeit oder eines Geschäftes hat das Gericht eine angemessene Frist zu bestimmen, bei reiner Unterlassung gibt es keine Frist.
    * @key p409/abs1/satz2
    * @key p409/abs2/satz1 -/
def leistungsfrist (a : Leistung409) (abweichendNachGesetz : Option Nat) : Frist409 :=
  match a with
  | .geldOderSache => .tage (abweichendNachGesetz.getD 14)
  | .arbeitOderGeschaeft => .angemessen
  | .reineUnterlassung => .keine

/-- **§ 409 Abs 2 Satz 2:** Bei der Bestimmung der angemessenen Frist ist insbesondere darauf zu achten, dass der Verpflichtete durch die zu verrichtende Handlung nicht an der rechtzeitigen Vornahme
    der Saat-, Schnitt- oder Weinlesearbeiten gehindert wird: eine Frist, die ihn hindert, ist `ausgeschlossen`; sonst regelt der Satz nichts.
    * @key p409/abs2/satz2 -/
def fristDarfErntearbeitenNichtHindern (hindertDieFrist : Bool) : Ausgang := if hindertDieFrist then .ausgeschlossen else .nichtGeregelt

/-- Lesart zum Beginn der Leistungsfrist im ersten Fall des § 409 Abs 3 (‚von dem Tage an, mit dem das Urteil … wirksam geworden ist‘, Satzteil des Wortlauts mit Auslassung). Der Text lässt offen, ob der Wirksamkeitstag mitzählt; die Lesart
    ist ein Pflichtparameter, das Modell entscheidet sie nicht (Satz `lesarten_409_verschieden` zeigt den Unterschied).
    * Wortlautfrage, keine Stelle des Gesetzes. -/
inductive Lesart409 where
  /-- Der Wirksamkeitstag ist der Tag des Ereignisses und zählt nicht mit (§ 125 Abs 1 ZPO; § 902 Abs 1 ABGB): Die Frist von 14 Tagen endet 14 Tage danach. -/
  | wirksamkeitstagZaehltNicht
  /-- „von dem Tage an“ wörtlich: Der Wirksamkeitstag ist der erste Tag der Frist und zählt mit: Die Frist von 14 Tagen endet 13 Tage danach. -/
  | wirksamkeitstagZaehltMit
  deriving DecidableEq, Repr

/-- **§ 409 Abs 3:** Der Bezugstag, von dem die Frist nach Tagen gezählt wird (Ereignistag im Sinn des § 125 Abs 1 ZPO und des § 902 Abs 1 ABGB; die Frist endet nach der Zahl der Tage ab ihm): Wurde innerhalb der Rechtsmittelfrist
    kein Rechtsmittel eingelegt oder ein eingelegtes vor der Entscheidung der höheren Instanz zurückgenommen, ist es der Tag, mit dem das Urteil gegenüber dem Verpflichteten wirksam geworden ist (§ 416),
    je nach Lesart zählt dieser Tag nicht mit (Bezugstag ist er selbst) oder als erster Tag mit (Bezugstag ist der Vortag); sonst gilt „von dem Tage nach Eintritt der Rechtskraft“: Der erste Tag der Frist
    ist der Tag nach der Rechtskraft, Bezugstag ist der Rechtskrafttag; die Lesart wirkt dann nicht (Satz `lesart_409_nur_ohne_rechtsmittel`).
    * @key p409/abs3 -/
def fristBezugstag (l : Lesart409) (keinRechtsmittelOderZurueckgenommen : Bool) (wirksamGewordenAm rechtskraftAm : Tag) : Tag :=
  if keinRechtsmittelOderZurueckgenommen then
    match l with
    | .wirksamkeitstagZaehltNicht => wirksamGewordenAm
    | .wirksamkeitstagZaehltMit => wirksamGewordenAm - 1
  else rechtskraftAm

/-- **§ 409 Abs 3 und Abs 1 Satz 2 (ein Rahmen der Verschiebung):** Ende der Leistungsfrist von `tage` Tagen für eine Lesart zum Fristbeginn und den Rahmen `r`, nach dem ein Ende an einem freien Tag
    rückt. § 409 nennt den Rahmen nicht; `leistungsfristEnde` rechnet `Regel.zivilrecht` und die Gegenlesart `Regel.zpo126` (Kopf, Fristverschiebung der Leistungsfrist).
    * @key p409/abs3 -/
def leistungsfristEndeNach409 (r : Regel) (l : Lesart409) (k : Fristkalender) (keinRechtsmittelOderZurueckgenommen : Bool) (wirksamGewordenAm rechtskraftAm : Tag) (tage : Nat) : Ende :=
  r.ende k (fristBezugstag l keinRechtsmittelOderZurueckgenommen wirksamGewordenAm rechtskraftAm + tage)

/-- Zwei Regeln der Verschiebung, zwischen denen die Einordnung offen ist: vom frühesten bis zum spätesten Ende; ein bestimmter Tag nur, wenn beide übereinstimmen.
    * Hilfsdefinition; keine Stelle des Gesetzes. -/
def endeBeiderRegeln409 (a b : Ende) : Ende := Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- **§ 409 Abs 3 und Abs 1 Satz 2:** Ende der Leistungsfrist von `tage` Tagen für eine Lesart zum Fristbeginn. Ob die Frist materiell (`Regel.zivilrecht`: § 903 Satz 3 ABGB, Art 5 EuFrÜb) oder prozessual (`Regel.zpo126`: § 126 Abs 2 ZPO) ist,
    ist nicht entschieden (OGH 7 Ob 157/07z lässt es offen): Das Modell rechnet beide, ein Ende an Samstag, Sonntag oder Feiertag rückt fest, am Karfreitag ist es `offen`, solange die Regeln auseinandergehen.
    * @key p409/abs3 -/
def leistungsfristEnde (l : Lesart409) (k : Fristkalender) (keinRechtsmittelOderZurueckgenommen : Bool) (wirksamGewordenAm rechtskraftAm : Tag) (tage : Nat) : Ende :=
  endeBeiderRegeln409 (leistungsfristEndeNach409 .zivilrecht l k keinRechtsmittelOderZurueckgenommen wirksamGewordenAm rechtskraftAm tage)
    (leistungsfristEndeNach409 .zpo126 l k keinRechtsmittelOderZurueckgenommen wirksamGewordenAm rechtskraftAm tage)

/-- Ende der Leistungsfrist, wenn die Lesart zum Fristbeginn offen ist: vom frühesten Ende der Lesart ‚Wirksamkeitstag zählt mit‘ bis zum spätesten der Lesart ‚zählt nicht‘; ein bestimmter Tag, wenn beide
    zusammenfallen.
    * Hilfsdefinition zu § 409 Abs 3. -/
def leistungsfristEndeOffen (k : Fristkalender) (keinRechtsmittelOderZurueckgenommen : Bool) (wirksamGewordenAm rechtskraftAm : Tag) (tage : Nat) : Ende :=
  Ende.aus (leistungsfristEnde .wirksamkeitstagZaehltMit k keinRechtsmittelOderZurueckgenommen wirksamGewordenAm rechtskraftAm tage).frueh
    (leistungsfristEnde .wirksamkeitstagZaehltNicht k keinRechtsmittelOderZurueckgenommen wirksamGewordenAm rechtskraftAm tage).spaet

/-- Ohne richterlichen Ausspruch einer Leistungsfrist ist das Urteil sofort vollstreckbar; es tritt keine „gesetzliche Exekutionsstundung“ ein (OGH RS0123981; `ausgeschlossen`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 409 Abs 1. -/
def gesetzlicheExekutionsstundung (fristImUrteilAusgesprochen : Bool) : Ausgang :=
  if fristImUrteilAusgesprochen then .nichtGeregelt else .ausgeschlossen

/-! ## Lösungsbefugnis (§ 410) -/

/-- **§ 410:** Wird in einem Urteil ein Gegenstand zuerkannt, der nicht in einem Geldbetrag besteht, so ist zugleich auszusprechen, dass sich der Beklagte durch Zahlung des Geldbetrags, den der Kläger
    in der Klage oder während der Verhandlung anstatt des Gegenstandes anzunehmen bereit erklärt hat, von der Leistung befreien kann (`besteht`). Im Fall der Klagsabweisung wird die Befugnis
    gegenstandslos (OGH RS0041484); ohne Anbot regelt die Vorschrift nichts.
    * @key p410/t1 -/
def loesungsbefugnisAuszusprechen (gegenstandIstGeldbetrag klaegerAnbotErklaert klageStattgegeben : Bool) : Ausgang :=
  if klageStattgegeben && !gegenstandIstGeldbetrag && klaegerAnbotErklaert then .besteht else .nichtGeregelt

/-- Der Ausspruch nach § 410 ist keine Entscheidung und mit Rechtsmittel nicht bekämpfbar (OGH RS0041467: `ausgeschlossen`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 410. -/
def ausspruchAnfechtbar : Ausgang := .ausgeschlossen

/-- Die Ablehnung eines Ausspruchs über die vom Kläger eingeräumte Lösungsbefugnis ist mit Rekurs anfechtbar (OGH RS0112038: `besteht`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 410. -/
def ablehnungDesAusspruchsAnfechtbar : Ausgang := .besteht

/-- Zur Hereinbringung einer Abfindungsleistung aufgrund der Alternativermächtigung darf keine Exekution bewilligt werden (OGH RS0001415, RS0041477: `ausgeschlossen`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 410. -/
def exekutionAufAbfindungsleistung : Ausgang := .ausgeschlossen

/-! ## Rechtskraft des Urteils (§ 411) -/

/-- Worüber das Urteil entschieden hat (§ 411 Abs 1 Satz 1). -/
inductive Gegenstand411 where
  /-- Ein durch Klage oder Widerklage geltend gemachter Anspruch. -/
  | anspruchDurchKlageOderWiderklage
  /-- Ein im Laufe des Prozesses streitig gewordenes Rechtsverhältnis oder Recht, hinsichtlich dessen nach § 236 oder § 259 die Feststellung des Bestehens oder Nichtbestehens begehrt wurde. -/
  | feststellungNach236Oder259
  /-- Ein im Laufe des Prozesses streitig gewordenes Rechtsverhältnis oder Recht, hinsichtlich dessen keine Feststellung begehrt wurde. -/
  | streitigesRechtsverhaeltnisOhneFeststellungsbegehren
  /-- Eine Vorfrage, die nur in den Entscheidungsgründen beantwortet wurde (OGH RS0041180). -/
  | vorfrageInDenGruenden
  deriving DecidableEq, Repr

/-- **§ 411 Abs 1 Satz 1 und 2:** Durch ein Rechtsmittel nicht mehr anfechtbare Urteile sind der Rechtskraft insoweit teilhaft, als über einen durch Klage oder Widerklage geltend gemachten Anspruch oder über ein
    streitig gewordenes Rechtsverhältnis oder Recht entschieden ist, hinsichtlich dessen nach § 236 oder § 259 die Feststellung begehrt wurde. Ist das Urteil noch anfechtbar, regelt der Absatz nichts
    (`nichtGeregelt`); ist über den Gegenstand nicht entschieden, ist er von der Rechtskraft nicht erfasst (`ausgeschlossen`, ‚insoweit als‘ begrenzt die Rechtskraft auf das Entschiedene).
    Annahme (Wortlautfrage unten): Der Relativsatz „hinsichtlich dessen …“ bezieht sich auf das Rechtsverhältnis oder Recht, nicht auf den durch Klage oder Widerklage geltend gemachten Anspruch. Ein
    Rechtsverhältnis ohne Feststellungsbegehren nennt der Satz nicht (`nichtGeregelt`); die bloße Lösung einer Vorfrage in den Gründen löst nach OGH RS0041180 keine Bindungswirkung aus (`ausgeschlossen`).
    * @key p411/abs1/satz1
    * @key p411/abs1/satz2 -/
def rechtskraftErfasst (nichtMehrAnfechtbar : Bool) (g : Gegenstand411) (entschieden : Bool) : Ausgang :=
  if !nichtMehrAnfechtbar then .nichtGeregelt
  else if !entschieden then .ausgeschlossen
  else match g with
    | .anspruchDurchKlageOderWiderklage => .besteht
    | .feststellungNach236Oder259 => .besteht
    | .streitigesRechtsverhaeltnisOhneFeststellungsbegehren => .nichtGeregelt
    | .vorfrageInDenGruenden => .ausgeschlossen

/-- **§ 411 Abs 1 Satz 3:** Die Entscheidung über den Bestand oder Nichtbestand einer vom Beklagten zur Kompensation geltend gemachten Gegenforderung ist der Rechtskraft nur bis zur Höhe des Betrages teilhaft,
    mit dem aufgerechnet werden soll (Beträge in Cent). Der Eingabewert betrag ist der Betrag der Gegenforderung, für den gefragt wird, ob die Entscheidung rechtskräftig ist: bis zur Höhe des Aufrechnungsbetrages `besteht`
    die Rechtskraft, darüber hinaus ist sie `ausgeschlossen`. Ist das Urteil noch anfechtbar, regelt der Satz nichts (`nichtGeregelt`).
    * @key p411/abs1/satz3 -/
def rechtskraftGegenforderung (nichtMehrAnfechtbar : Bool) (betrag aufgerechnet : Nat) : Ausgang :=
  if !nichtMehrAnfechtbar then .nichtGeregelt
  else if betrag ≤ aufgerechnet then .besteht
  else .ausgeschlossen

/-- **§ 411 Abs 2:** Die Rechtskraft des Urteils ist von Amts wegen zu berücksichtigen: Besteht sie nach Abs 1 (`besteht`), ist sie zu berücksichtigen, auch wenn keine Partei sie einwendet (Satz
    `rechtskraft_von_amts_wegen`); steht sie nicht fest, regelt der Absatz nichts (`nichtGeregelt`); ist sie offen, bleibt es `offen`.
    * @key p411/abs2 -/
def rechtskraftZuBeruecksichtigen (rechtskraft : Ausgang) (_einredeErhoben : Bool) : Ausgang :=
  match rechtskraft with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-! ## Sätze und Beispiele -/

/-- Die Erledigungspflicht in der Hauptsache. -/
theorem erledigungspflicht_beispiele :
    urteilMussErledigen .offenerAntrag = .besteht ∧ urteilMussErledigen .frueherEntschieden = .ausgeschlossen ∧
    urteilMussErledigen .abgesondertVorbehalten = .ausgeschlossen ∧ bedingteEntscheidungZulaessig = .ausgeschlossen := by decide

/-- Der abweisliche Teil muss das gesamte Abgewiesene umfassen: 10 000 begehrt, 6 000 zugesprochen, 4 000 im Spruch abgewiesen. -/
theorem abweisung_beispiele :
    abweisungUmfasstAllesAbgewiesene 10000 6000 4000 = true ∧ abweisungUmfasstAllesAbgewiesene 10000 6000 3000 = false ∧
    abweisungUmfasstAllesAbgewiesene 10000 6000 5000 = false := by decide

/-- Gemeinschaftliches Urteil bei verbundenen Rechtsstreitigkeiten. -/
theorem gemeinschaftliches_urteil_beispiele :
    gemeinschaftlichesUrteil true false false = .besteht ∧ gemeinschaftlichesUrteil true true false = .nichtGeregelt ∧
    gemeinschaftlichesUrteil true false true = .nichtGeregelt ∧ gemeinschaftlichesUrteil false false false = .nichtGeregelt := by decide

/-- Ohne Antrag keine Zusprechung, auch nicht von Nebenforderungen; die Hauptsache fällt nur unter Satz 1. -/
theorem antragsbindung_beispiele :
    zuspruchBefugt false = .ausgeschlossen ∧ zuspruchBefugt true = .nichtGeregelt ∧
    nebenforderungOhneAntrag .zinsen false = .ausgeschlossen ∧ nebenforderungOhneAntrag .fruechte false = .ausgeschlossen ∧
    nebenforderungOhneAntrag .andereNebenforderung false = .ausgeschlossen ∧ nebenforderungOhneAntrag .zinsen true = .nichtGeregelt ∧
    nebenforderungOhneAntrag .hauptsache false = .nichtGeregelt ∧
    zuspruchInnerhalbAntrag 10000 10000 = true ∧ zuspruchInnerhalbAntrag 10000 8000 = true ∧ zuspruchInnerhalbAntrag 10000 10001 = false := by decide

/-- Das Eventualbegehren entfällt, wenn dem Hauptbegehren Folge gegeben wurde. -/
theorem eventualbegehren_beispiele :
    eventualbegehrenZuEntscheiden true = .ausgeschlossen ∧ eventualbegehrenZuEntscheiden false = .besteht := by decide

/-- Fälligkeit zur Zeit der Urteilsschöpfung als notwendige Bedingung (nicht als hinreichende); Alimente für die Zukunft nur bei Verzug oder drohender Verletzung. -/
theorem faelligkeit_beispiele :
    verurteilungNachFaelligkeit .sonstigerLeistungsanspruch (tagNr 2026 12 1) (tagNr 2026 12 1) .nein = .nichtGeregelt ∧
    verurteilungNachFaelligkeit .sonstigerLeistungsanspruch (tagNr 2026 12 2) (tagNr 2026 12 1) .ja = .ausgeschlossen ∧
    verurteilungNachFaelligkeit .alimente (tagNr 2026 12 2) (tagNr 2026 12 1) .ja = .besteht ∧
    verurteilungNachFaelligkeit .alimente (tagNr 2026 12 2) (tagNr 2026 12 1) .nein = .ausgeschlossen ∧
    verurteilungNachFaelligkeit .alimente (tagNr 2026 12 2) (tagNr 2026 12 1) .offen = .offen ∧
    verurteilungNachFaelligkeit .alimente (tagNr 2026 12 1) (tagNr 2026 12 1) .nein = .nichtGeregelt := by decide

/-- Die Verurteilung ist monoton in der Wertung der drohenden Verletzung. -/
theorem verurteilung_monoton (a : Anspruch406) (f m : Tag) :
    Monoton (fun w : Wertung => verurteilungNachFaelligkeit a f m w) := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases a <;> by_cases hf : f ≤ m <;> simp [verurteilungNachFaelligkeit, hf] <;> cases z <;> cases z' <;> revert h <;> decide

/-- Die eingetretene Fälligkeit allein macht die Verurteilung nicht zulässig (§ 406 Satz 1: „nur zulässig, wenn“ nennt eine notwendige Bedingung): Der Satz regelt dann nichts, bei jedem Anspruch und jeder Wertung. -/
theorem eingetretene_faelligkeit_genuegt_nicht (a : Anspruch406) (f m : Tag) (w : Wertung) (h : f ≤ m) :
    verurteilungNachFaelligkeit a f m w = .nichtGeregelt := by
  simp [verurteilungNachFaelligkeit, h]

/-- Fehlt die Fälligkeit zur Zeit der Urteilsschöpfung, ist die Verurteilung zu einer Leistung, die kein Alimentenanspruch ist, ausgeschlossen, welche Wertung auch eingegeben wird. -/
theorem fehlende_faelligkeit_schliesst_aus (f m : Tag) (w : Wertung) (h : ¬ f ≤ m) :
    verurteilungNachFaelligkeit .sonstigerLeistungsanspruch f m w = .ausgeschlossen := by
  simp [verurteilungNachFaelligkeit, h]

/-- Sicherheitsleistung nur bei den genannten Rentengründen, auf Antrag und bei offenbarer Notwendigkeit; die Nachforderung durch Klage und die Erhöhung hängen von der Verschlechterung ab. -/
theorem sicherheit_beispiele :
    sicherheitsleistungImUrteil .toetung true .ja = .besteht ∧ sicherheitsleistungImUrteil .koerperverletzung true .offen = .offen ∧
    sicherheitsleistungImUrteil .freiheitsentziehung true .nein = .nichtGeregelt ∧ sicherheitsleistungImUrteil .toetung false .ja = .nichtGeregelt ∧
    sicherheitsleistungImUrteil .andererGrund true .ja = .nichtGeregelt ∧
    nachtraeglicheSicherheit .koerperverletzung .ja = .besteht ∧ nachtraeglicheSicherheit .andererGrund .ja = .nichtGeregelt ∧
    erhoehungDerSicherheit .toetung true .ja = .besteht ∧ erhoehungDerSicherheit .toetung false .ja = .nichtGeregelt ∧
    erhoehungDerSicherheit .toetung true .offen = .offen := by decide

/-- Entschädigung für mutwillige Prozessführung; die Verhandlung über den Antrag hält die Hauptsache nicht auf. -/
theorem mutwillen_beispiele :
    entschaedigungMoeglich true true .ja = .besteht ∧ entschaedigungMoeglich true true .offen = .offen ∧
    entschaedigungMoeglich true true .nein = .nichtGeregelt ∧ entschaedigungMoeglich false true .ja = .nichtGeregelt ∧
    entschaedigungMoeglich true false .ja = .nichtGeregelt ∧
    entschaedigungsantragBestimmt true = .besteht ∧ entschaedigungsantragBestimmt false = .ausgeschlossen ∧
    hauptsacheDurchAntragAufhaltbar = .ausgeschlossen ∧
    freieBemessungDesBetrags true = .besteht ∧ freieBemessungDesBetrags false = .ausgeschlossen := by decide

/-- Leistungsfrist: 14 Tage bei Geld und Sachen, vom Gericht angemessen bei Arbeit, keine bei reiner Unterlassung; abweichende gesetzliche Frist hat Vorrang. -/
theorem leistungsfrist_beispiele :
    leistungsfristZuBestimmen .geldOderSache = .besteht ∧ leistungsfristZuBestimmen .arbeitOderGeschaeft = .besteht ∧ leistungsfristZuBestimmen .reineUnterlassung = .ausgeschlossen ∧
    leistungsfrist .geldOderSache none = .tage 14 ∧ leistungsfrist .geldOderSache (some 7) = .tage 7 ∧
    leistungsfrist .arbeitOderGeschaeft none = .angemessen ∧ leistungsfrist .arbeitOderGeschaeft (some 7) = .angemessen ∧
    leistungsfrist .reineUnterlassung none = .keine ∧
    fristDarfErntearbeitenNichtHindern true = .ausgeschlossen ∧ fristDarfErntearbeitenNichtHindern false = .nichtGeregelt ∧
    gesetzlicheExekutionsstundung false = .ausgeschlossen ∧ gesetzlicheExekutionsstundung true = .nichtGeregelt := by decide

/-- Fristbeginn und Fristende: ohne Rechtsmittel gilt der Wirksamkeitstag (je nach Lesart als Bezugstag selbst oder als Vortag des ersten Tages), sonst der Rechtskrafttag als Bezugstag; Beispiel mit der
    Weihnachtsverschiebung (Bezugstag 11. 12. 2026 + 14 Tage = Freitag, 25. 12., Feiertag, verschoben auf Montag, 28. 12.). -/
theorem leistungsfristende_beispiele :
    fristBezugstag .wirksamkeitstagZaehltNicht true (tagNr 2026 12 1) (tagNr 2026 12 20) = tagNr 2026 12 1 ∧
    fristBezugstag .wirksamkeitstagZaehltMit true (tagNr 2026 12 1) (tagNr 2026 12 20) = tagNr 2026 11 30 ∧
    fristBezugstag .wirksamkeitstagZaehltNicht false (tagNr 2026 12 1) (tagNr 2026 12 20) = tagNr 2026 12 20 ∧
    leistungsfristEnde .wirksamkeitstagZaehltNicht kalender2026 true (tagNr 2026 12 11) (tagNr 2026 12 20) 14 = .am (tagNr 2026 12 28) ∧
    leistungsfristEnde .wirksamkeitstagZaehltNicht kalender2026 true (tagNr 2026 12 1) (tagNr 2026 12 20) 14 = .am (tagNr 2026 12 15) ∧
    leistungsfristEnde .wirksamkeitstagZaehltNicht kalender2026 false (tagNr 2026 12 1) (tagNr 2026 12 1) 14 = .am (tagNr 2026 12 15) := by decide

/-- Die Lesarten zum Fristbeginn sind verschieden: Wurde das Urteil am 1. 12. 2026 wirksam, endet die Leistungsfrist von 14 Tagen am 14. 12. (Wirksamkeitstag zählt mit) oder am 15. 12. (zählt nicht); bei
    der Wirksamkeit am 11. 12. am 24. 12. oder, wegen des Feiertags am 25. 12., am 28. 12. Das Ende ist dann `offen` (kein einzelner Tag). -/
theorem lesarten_409_verschieden :
    leistungsfristEnde .wirksamkeitstagZaehltMit kalender2026 true (tagNr 2026 12 1) (tagNr 2026 12 20) 14 = .am (tagNr 2026 12 14) ∧
    leistungsfristEnde .wirksamkeitstagZaehltNicht kalender2026 true (tagNr 2026 12 1) (tagNr 2026 12 20) 14 = .am (tagNr 2026 12 15) ∧
    leistungsfristEnde .wirksamkeitstagZaehltMit kalender2026 true (tagNr 2026 12 11) (tagNr 2026 12 20) 14 = .am (tagNr 2026 12 24) ∧
    leistungsfristEnde .wirksamkeitstagZaehltNicht kalender2026 true (tagNr 2026 12 11) (tagNr 2026 12 20) 14 = .am (tagNr 2026 12 28) ∧
    leistungsfristEndeOffen kalender2026 true (tagNr 2026 12 1) (tagNr 2026 12 20) 14 = .offen (tagNr 2026 12 14) (tagNr 2026 12 15) ∧
    leistungsfristEndeOffen kalender2026 true (tagNr 2026 12 11) (tagNr 2026 12 20) 14 = .offen (tagNr 2026 12 24) (tagNr 2026 12 28) := by decide

/-- Im zweiten Fall des § 409 Abs 3 („von dem Tage nach Eintritt der Rechtskraft“) wirkt die Lesart nicht: Beide Lesarten ergeben dasselbe Ende, das Ende steht fest. -/
theorem lesart_409_nur_ohne_rechtsmittel (k : Fristkalender) (w r : Tag) (n : Nat) :
    leistungsfristEnde .wirksamkeitstagZaehltMit k false w r n = leistungsfristEnde .wirksamkeitstagZaehltNicht k false w r n := rfl

/-- Leistungsfrist von 14 Tagen nach einem Rechtsmittel, Ende an einem freien Tag. Rechtskraft am Samstag, 14. 11. 2026: rechnerisches Ende am Samstag, 28. 11.; am Sonntag, 15. 11.: Ende am Sonntag, 29. 11.;
    am Freitag, 11. 12.: Ende am Freitag, 25. 12. (Feiertag). Beide Rahmen geben den nächsten Werktag, Montag, 30. 11., und Montag, 28. 12. Bei Rechtskraft am Freitag, 20. 3. 2026, fällt das Ende auf den
    Karfreitag, 3. 4.: `offen` bis Dienstag, 7. 4., nach der Gegenlesart allein (§ 126 Abs 2 ZPO) fest der 7. 4. Gilt der Karfreitag nicht mehr als notifiziert, gibt die materielle Regel allein den 3. 4.; das Ende bleibt `offen`. Gilt er als notifiziert, steht der 7. 4. fest. Ist auch der Fristbeginn offen (Wirksamkeit am 20. 3.), beginnt der offene
    Rahmen am Gründonnerstag, 2. 4. -/
theorem leistungsfrist409_freie_tage :
    leistungsfristEnde .wirksamkeitstagZaehltNicht kalender2026 false (tagNr 2026 11 2) (tagNr 2026 11 14) 14 = .am (tagNr 2026 11 30) ∧
    leistungsfristEndeNach409 .zpo126 .wirksamkeitstagZaehltNicht kalender2026 false (tagNr 2026 11 2) (tagNr 2026 11 14) 14 = .am (tagNr 2026 11 30) ∧
    leistungsfristEnde .wirksamkeitstagZaehltNicht kalender2026 false (tagNr 2026 11 2) (tagNr 2026 11 15) 14 = .am (tagNr 2026 11 30) ∧
    leistungsfristEndeNach409 .zpo126 .wirksamkeitstagZaehltNicht kalender2026 false (tagNr 2026 11 2) (tagNr 2026 11 15) 14 = .am (tagNr 2026 11 30) ∧
    leistungsfristEnde .wirksamkeitstagZaehltNicht kalender2026 false (tagNr 2026 11 2) (tagNr 2026 12 11) 14 = .am (tagNr 2026 12 28) ∧
    leistungsfristEndeNach409 .zpo126 .wirksamkeitstagZaehltNicht kalender2026 false (tagNr 2026 11 2) (tagNr 2026 12 11) 14 = .am (tagNr 2026 12 28) ∧
    leistungsfristEnde .wirksamkeitstagZaehltNicht kalender2026 false (tagNr 2026 3 2) (tagNr 2026 3 20) 14 = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    leistungsfristEndeNach409 .zpo126 .wirksamkeitstagZaehltNicht kalender2026 false (tagNr 2026 3 2) (tagNr 2026 3 20) 14 = .am (tagNr 2026 4 7) ∧
    leistungsfristEndeOffen kalender2026 true (tagNr 2026 3 20) (tagNr 2026 4 20) 14 = .offen (tagNr 2026 4 2) (tagNr 2026 4 7) ∧
    leistungsfristEndeNach409 .zivilrecht .wirksamkeitstagZaehltNicht (kalender2026Mit .nein) false (tagNr 2026 3 2) (tagNr 2026 3 20) 14 = .am (tagNr 2026 4 3) ∧
    leistungsfristEnde .wirksamkeitstagZaehltNicht (kalender2026Mit .nein) false (tagNr 2026 3 2) (tagNr 2026 3 20) 14 = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    leistungsfristEnde .wirksamkeitstagZaehltNicht (kalender2026Mit .ja) false (tagNr 2026 3 2) (tagNr 2026 3 20) 14 = .am (tagNr 2026 4 7) := by decide

/-- Mit Rechtsmittel (zweiter Fall des § 409 Abs 3) wirkt die Lesart zum Fristbeginn nicht: Das Ende ist das der beiden Regeln ab der Rechtskraft, für jeden Kalender und jede Dauer. -/
theorem leistungsfristEndeOffen_rechtsmittel (k : Fristkalender) (w r : Tag) (n : Nat) :
    leistungsfristEndeOffen k false w r n = endeBeiderRegeln409 (Regel.zivilrecht.ende k (r + n)) (Regel.zpo126.ende k (r + n)) := by
  simp only [leistungsfristEndeOffen, leistungsfristEnde, leistungsfristEndeNach409, fristBezugstag, endeBeiderRegeln409,
    Bool.false_eq_true, ite_false, Grundlagen.Fristende.aus_frueh, Grundlagen.Fristende.aus_spaet]

/-- Lösungsbefugnis: nur bei stattgebendem Urteil über einen Nicht-Geld-Gegenstand und erklärtem Anbot des Klägers. -/
theorem loesungsbefugnis_beispiele :
    loesungsbefugnisAuszusprechen false true true = .besteht ∧ loesungsbefugnisAuszusprechen true true true = .nichtGeregelt ∧
    loesungsbefugnisAuszusprechen false false true = .nichtGeregelt ∧ loesungsbefugnisAuszusprechen false true false = .nichtGeregelt ∧
    ausspruchAnfechtbar = .ausgeschlossen ∧ ablehnungDesAusspruchsAnfechtbar = .besteht ∧
    exekutionAufAbfindungsleistung = .ausgeschlossen := by decide

/-- Rechtskraft nach Abs 1: Anspruch aus Klage oder Widerklage und Feststellung nach § 236 oder § 259 ja; Rechtsverhältnis ohne Feststellungsbegehren nicht geregelt; Vorfrage in den Gründen nein
    (OGH RS0041180); nicht entschieden: nein; noch anfechtbar: nicht geregelt. -/
theorem rechtskraft_beispiele :
    rechtskraftErfasst true .anspruchDurchKlageOderWiderklage true = .besteht ∧
    rechtskraftErfasst true .feststellungNach236Oder259 true = .besteht ∧
    rechtskraftErfasst true .streitigesRechtsverhaeltnisOhneFeststellungsbegehren true = .nichtGeregelt ∧
    rechtskraftErfasst true .vorfrageInDenGruenden true = .ausgeschlossen ∧
    rechtskraftErfasst true .anspruchDurchKlageOderWiderklage false = .ausgeschlossen ∧
    rechtskraftErfasst false .anspruchDurchKlageOderWiderklage true = .nichtGeregelt ∧
    rechtskraftErfasst false .vorfrageInDenGruenden true = .nichtGeregelt := by decide

/-- Rechtskraft der Entscheidung über die Gegenforderung nur bis zur Höhe des Aufrechnungsbetrages (hier 1 000 Euro = 100 000 Cent): Grenzfall genau 100 000 Cent ja, 100 001 Cent nein. -/
theorem gegenforderung_beispiele :
    rechtskraftGegenforderung true 100000 100000 = .besteht ∧ rechtskraftGegenforderung true 100001 100000 = .ausgeschlossen ∧
    rechtskraftGegenforderung true 0 100000 = .besteht ∧ rechtskraftGegenforderung false 100000 100000 = .nichtGeregelt := by decide

/-- Die Gegenforderung ist nie über den Aufrechnungsbetrag hinaus rechtskräftig: Ist das Urteil nicht mehr anfechtbar und liegt der Betrag darüber, ist die Rechtskraft ausgeschlossen. -/
theorem gegenforderung_nicht_ueber_aufrechnung (betrag aufgerechnet : Nat) (h : aufgerechnet < betrag) :
    rechtskraftGegenforderung true betrag aufgerechnet = .ausgeschlossen := by
  simp [rechtskraftGegenforderung, Nat.not_le.mpr h]

/-- Von Amts wegen: Ob eine Partei die Rechtskraft einwendet, ändert nichts (Abs 2). -/
theorem rechtskraft_von_amts_wegen (r : Ausgang) : rechtskraftZuBeruecksichtigen r true = rechtskraftZuBeruecksichtigen r false := by
  cases r <;> rfl

/-- Die Rechtskraft ist zu berücksichtigen, wenn sie nach Abs 1 besteht, auch ohne Einrede; bei ausgeschlossener oder nicht geregelter Rechtskraft regelt Abs 2 nichts. -/
theorem beruecksichtigung_beispiele :
    rechtskraftZuBeruecksichtigen (rechtskraftErfasst true .anspruchDurchKlageOderWiderklage true) false = .besteht ∧
    rechtskraftZuBeruecksichtigen (rechtskraftErfasst true .vorfrageInDenGruenden true) false = .nichtGeregelt ∧
    rechtskraftZuBeruecksichtigen .offen true = .offen := by decide

end AustrianLawLean.ZPO.Urteilsinhalt404
