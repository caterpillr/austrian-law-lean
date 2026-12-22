import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GBG.Rangordnung
import AustrianLawLean.EO.Zwangsverwaltung97
import AustrianLawLean.EO.Wirkung102
import AustrianLawLean.EO.Bestellung99
import AustrianLawLean.EO.Einstellung128
import AustrianLawLean.EO.Uebergang502

/-!
# Zwangsversteigerung: Antrag, Superädifikat, Pfandrecht, Zustellung, Anmerkung, Wirkung und Beitritt (§§ 133 bis 139 EO)

Das Modul erfasst den Beginn der Dritten Abteilung (Zwangsversteigerung) des Ersten Titels über die Exekution auf das unbewegliche Vermögen: die Bewilligung der Zwangsversteigerung einer Liegenschaft, eines Superädifikats oder eines Baurechts auf Antrag des betreibenden Gläubigers und das Verzeichnis der Buchberechtigten (§ 133); die Glaubhaftmachung, die Erhebungen und die pfandweise Beschreibung beim Superädifikat (§ 134); den betreibenden Gläubiger mit Pfandrecht und die Bewilligung im Rang dieses Pfandrechts (§ 135); den nicht eingetragenen Verpflichteten bei einer an den Verwalter übergebenen Liegenschaft (§ 135a); die Zustellungen, den Kostenvorschuss und die Frist der Wiederkaufsberechtigten (§ 136); die Anmerkung der Einleitung des Versteigerungsverfahrens und die Undurchführbarkeit (§ 137); die Wirkung der Anmerkung gegen spätere Erwerber, den Vorrang aus dem Erlös, den Rangvorbehalt und die Unwirksamkeit nicht ordentlicher Rechtshandlungen (§ 138); den Beitritt weiterer Gläubiger (§ 139).

Das Modul legt den gemeinsamen Grundtyp der Zwangsversteigerung an (`Einleitung133`) und den Verweis auf andere Gegenstände als die Liegenschaft (`liegenschaft238`). Objekt und Lasten kommen aus `Zwangsverwaltung97` (`Zwangsverwaltung97.Gegenstand97`, `Zwangsverwaltung97.Last97`, `Zwangsverwaltung97.buecherlich97`, `Zwangsverwaltung97.spaetererErwerber97`). Wo der Text der Zwangsversteigerung dem der Zwangsverwaltung gleicht, rechnet das Modul über deren Funktionen: die Bewilligung über `Zwangsverwaltung97.bewilligung97`, die Urkunden über `Zwangsverwaltung97.urkunde97`, der nicht eingetragene Verpflichtete über `Zwangsverwaltung97.eigentum98`, die Anmerkung über `Zwangsverwaltung97.anmerkung98` und `Zwangsverwaltung97.ersuchenAnmerkung98`, das Superädifikat über `Wirkung102.vorBewilligung102` und `Wirkung102.beschreibung102`, die Priorität über `Wirkung102.zeitpunkt104`, die Undurchführbarkeit über `Bestellung99.auftrag101`, `Bestellung99.abweisung101` und `Bestellung99.einstellung101`, der Verweis des § 238 über `Einstellung128.verweis131`, die Fristen über `Fristart78.ende78`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 133 (`NOR40234061`), § 134 (`NOR40233692`), § 135 (`NOR40009504`), § 135a (`NOR40233703`), § 136 (`NOR40009505`), § 137 (`NOR40009506`), § 138 (`NOR40233693`), § 139 (`NOR40233694`).

Zitierte Normen außerhalb dieser Paragraphen (nur zitiert, nicht vollständig abgebildet): § 238 EO (gleiche Gesetzesnummer, `NOR40233749`), § 335 EO (gleiche Gesetzesnummer, `NOR40233855`), § 101 EO (gleiche Gesetzesnummer, `NOR40233673`, abgebildet in `EO.Bestellung99`), § 58 GBG (Gesetzesnummer 10001941, `NOR12025573`).

Zitate:
* **§ 133 EO:**
  * § 133 Abs 1: „Zu Gunsten einer vollstreckbaren Geldforderung kann auf Antrag des betreibenden Gläubigers die Zwangsversteigerung einer Liegenschaft, eines Superädifikats oder eines Baurechts des Verpflichteten bewilligt werden.“
  * § 133 Abs 2 Satz 1: „Ist dem Antrag ein Verzeichnis der Personen, denen an der Liegenschaft oder dem Superädifikat dingliche Rechte zustehen oder zu deren Gunsten Bestand-, Wiederkaufs- und Vorkaufsrechte eingetragen sind, und ihrer Adressen nicht angeschlossen, so ist der Exekutionsantrag aus diesem Grund nicht abzuweisen.“
  * § 133 Abs 2 Satz 2: „Das Gericht kann den betreibenden Gläubiger auffordern, binnen einer festzusetzenden Frist ein solches Verzeichnis vorzulegen.“
* **§ 134 EO:**
  * § 134 Satz 1: „Bei einem Superädifikat, für das bei Gericht keine Urkunde über den Erwerb des Eigentums durch Hinterlegung aufgenommen wurde, hat der Gläubiger das Eigentum oder den Besitz des Verpflichteten zu behaupten und durch Urkunden glaubhaft zu machen.“
  * § 134 Satz 2: „Fehlt die urkundliche Bescheinigung, so haben der Exekutionsbewilligung Erhebungen des Gerichtsvollziehers und eine Einvernahme des Verpflichteten über die Frage des Eigentums oder des Besitzes voranzugehen.“
  * § 134 Satz 3: „Nach Bewilligung der Exekution hat das Exekutionsgericht von Amts wegen unverzüglich die pfandweise Beschreibung des Superädifikats (§§ 91 ff) zu Gunsten der vollstreckbaren Forderung des betreibenden Gläubigers anzuordnen.“
* **§ 135 EO:**
  * § 135: „Ist für die hereinzubringende vollstreckbare Forderung schon ein Pfandrecht an der Liegenschaft des Verpflichteten rechtskräftig begründet, so bedarf es der Vorlage einer Ausfertigung des Exekutionstitels nicht; die Exekution ist im Rang dieses Pfandrechts zu bewilligen, wenn der betreibende Gläubiger dies beantragt und die Identität der Forderung nachweist.“
* **§ 135a EO:**
  * § 135a: „Der Zwangsversteigerung steht nicht entgegen, dass der Verpflichtete nicht im öffentlichen Buch als Eigentümer der Liegenschaft eingetragen ist, wenn die Exekutionsbewilligung nach § 335 im öffentlichen Buch angemerkt wurde.“
* **§ 136 EO:**
  * § 136 Abs 1 Satz 1: „Die Bewilligung der Exekution ist dem betreibenden Gläubiger, dem Verpflichteten und allen Personen, für die auf der Liegenschaft ein Wiederkaufsrecht einverleibt ist, zuzustellen.“
  * § 136 Abs 1 Satz 2: „Weicht die aus dem Grundbuch ersichtliche Adresse des Verpflichteten von der im Exekutionsantrag oder im Exekutionstitel angegebenen Adresse ab, so ist die Exekutionsbewilligung auch an die im Grundbuch angegebene Adresse zu übersenden.“
  * § 136 Abs 2 Satz 1: „Dem betreibenden Gläubiger ist zugleich der Erlag eines Kostenvorschusses binnen einer mindestens vierwöchigen Frist aufzutragen.“
  * § 136 Abs 2 Satz 2: „Den Wiederkaufsberechtigten ist mitzuteilen, dass sie ihr Recht bei sonstigem Ausschluss innerhalb eines Monats nach Zustellung dieser Verständigung auszuüben haben.“
* **§ 137 EO:**
  * § 137 Abs 1 Satz 1: „Das Bewilligungsgericht hat von Amts wegen anzuordnen, dass die Bewilligung der Zwangsversteigerung bei der betreffenden Liegenschaft unter Angabe des betreibenden Gläubigers und der betriebenen Forderung bücherlich angemerkt wird (Anmerkung der Einleitung des Versteigerungsverfahrens).“
  * § 137 Abs 1 Satz 2: „Ist das Bewilligungsgericht nicht auch Grundbuchsgericht, so hat es dieses unter Anschluss der erforderlichen Anzahl von Ausfertigungen um die Anmerkung zu ersuchen.“
  * § 137 Abs 1 Satz 3: „Wurde die Zwangsversteigerung zur Hereinbringung einer schon pfandrechtlich sichergestellten Forderung bewilligt, so ist in der Anmerkung darauf hinzuweisen.“
  * § 137 Abs 2: „Bei Superädifikaten ist die bewilligte Versteigerung im Protokoll über die Vornahme der pfandweisen Beschreibung anzumerken.“
  * § 137 Abs 3: „Wenn das Versteigerungsverfahren nach dem Grundbuchsstand undurchführbar ist, ist § 101 sinngemäß anzuwenden.“
* **§ 138 EO:**
  * § 138 Abs 1 Satz 1: „Die Anmerkung der Einleitung des Versteigerungsverfahrens hat die Folge, dass die bewilligte Versteigerung gegen jeden späteren Erwerber der Liegenschaft durchgeführt werden kann und dass der Gläubiger, zu dessen Gunsten die Anmerkung erfolgt, in Bezug auf die Befriedigung seiner vollstreckbaren Forderung samt Nebengebühren aus dem Versteigerungserlös allen Personen vorgeht, welche erst später bücherliche Rechte an der Liegenschaft erwerben oder die Versteigerung dieser Liegenschaft erwirken.“
  * § 138 Abs 1 Satz 2: „Für die Priorität des Befriedigungsrechts des betreibenden Gläubigers ist der Zeitpunkt maßgebend, in welchem das Ersuchen um den Vollzug der Anmerkung beim Buchgericht eingelangt ist, oder wenn das Buchgericht selbst zur Bewilligung der Versteigerung berufen war, der Zeitpunkt der Anbringung des Versteigerungsantrags (§ 29 GBG).“
  * § 138 Abs 1 Satz 3: „Bei Superädifikaten entscheidet der Zeitpunkt der Anmerkung der Versteigerungsbewilligung auf dem Protokoll über die pfandweise Beschreibung.“
  * § 138 Abs 1 Satz 4: „Ein Rangvorbehalt nach § 58 GBG bleibt unberücksichtigt, wenn bis zur Anmerkung der Einleitung des Versteigerungsverfahrens hievon kein Gebrauch gemacht wurde.“
  * § 138 Abs 2: „Ab dem Zeitpunkt der Anmerkung der Einleitung des Versteigerungsverfahrens sind Rechtshandlungen des Verpflichteten, die die in Exekution gezogene Liegenschaft sowie deren Zubehör betreffen und die nicht zur ordentlichen Verwaltung gehören, den Gläubigern und dem Ersteher gegenüber unwirksam.“
* **§ 139 EO:**
  * § 139 Satz 1 (Überschrift): „Beitritt“
  * § 139 Abs 1: „Nach Anmerkung der Einleitung des Versteigerungsverfahrens kann, solange dieses im Gang ist, zu Gunsten weiterer vollstreckbarer Forderungen ein besonderes Versteigerungsverfahren hinsichtlich derselben Liegenschaft nicht mehr eingeleitet werden.“
  * § 139 Abs 2: „Alle Gläubiger, welchen während der Anhängigkeit eines Versteigerungsverfahrens die Zwangsversteigerung derselben Liegenschaft bewilligt wird, treten damit dem bereits eingeleiteten Versteigerungsverfahren bei; sie müssen dieses in der Lage annehmen, in der es sich zur Zeit ihres Beitrittes befindet.“
  * § 139 Abs 3: „Von da an haben die beitretenden Gläubiger dieselben Rechte, als wenn das Verfahren auf ihren Antrag eingeleitet worden wäre.“
  * § 139 Abs 4 Satz 1: „Das Exekutionsgericht, das nach den im Abs. 1 bezeichneten Akten die Versteigerung der nämlichen Liegenschaft bewilligt oder um den Vollzug einer bewilligten Versteigerung ersucht wird, hat den Gläubiger, der den Versteigerungsantrag gestellt hat, zu verständigen, dass und welchen anhängigen Versteigerungsverfahren er beigetreten sei.“
  * § 139 Abs 4 Satz 2: „Von jedem Beitritt hat das Exekutionsgericht auch den Verpflichteten zu verständigen.“
* **Zitierte Normen:**
  * § 238 EO (`NOR40233749`): „Soweit das Gesetz nichts anderes bestimmt, sind die Bestimmungen über die Zwangsversteigerung von Liegenschaften auch auf einzelne Liegenschaftsanteile, Superädifikate und Baurechte anzuwenden.“
  * § 335 Abs 3 Satz 3 EO (`NOR40233855`): „Die bücherliche Anmerkung nach § 98 Abs. 1 oder § 137 Abs. 1 ersetzt die bücherliche Anmerkung nach Abs. 1 und erfolgt in deren Rang.“
  * § 58 Abs 1 Satz 1 GBG (Gesetzesnummer 10001941, `NOR12025573`): „Im Falle der Löschung des Pfandrechtes kann der Eigentümer zugleich die Anmerkung im Grundbuch erwirken, daß die Eintragung eines neuen Pfandrechtes im Rang und bis zur Höhe des gelöschten Pfandrechtes binnen drei Jahren nach der Bewilligung der Anmerkung vorbehalten bleibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 133 (54 Treffer; nur die ersten zehn gelesen, die übrigen 44 nicht gelesen), § 134 (6 Treffer, alle gelesen), § 135 (23 Treffer; nur die ersten zehn gelesen, die übrigen 13 nicht gelesen), § 135a (0 Treffer; das heißt nur, dass unter dieser Abfrage nichts verzeichnet ist), § 136 (3 Treffer, alle gelesen), § 137 (4 Treffer, alle gelesen), § 138 (12 Treffer; nur die ersten zehn gelesen, die übrigen zwei nicht gelesen), § 139 (22 Treffer; nur die ersten zehn gelesen, die übrigen zwölf nicht gelesen). VwGH und VfGH: nicht abgefragt. Viele Rechtssätze nennen eine frühere Gliederung der §§ 133 bis 138 (vor der EO-Novelle 2000); ihre Zuordnung zu den heutigen Paragraphen ist aus dem Inhalt erschlossen (**Folgerung**, Fassungsgeschichte nicht gelesen). Rechtssätze im Wortlaut:
* § 133, OGH **RS0132166** (`ECLI:AT:OGH0002:2018:RS0132166`, 3Ob36/18t; 6Ob138/25z; 2026-10-20): »Im Verfahren über die Zwangsversteigerung eines Superädifikats, das nach allgemeinen Regeln ein unselbstständiger Bestandteil wäre (Einfamilienhaus), ist § 258 EO (Pfandvorrechtsklage) nicht anwendbar; die Exekution auf solche Superädifikate ist seit der EO-Novelle 2000 ausdrücklich den Bestimmungen über die Exekution auf unbewegliches Vermögen unterstellt.« Einordnung: Bestätigt das Superädifikat als Exekutionsobjekt der Zwangsversteigerung (Quelle zu § 133 Abs 1, kein Rechtsprechungssatz); die Pfandvorrechtsklage nach § 258 ist nicht modelliert.
* § 133, OGH **RS0002625** (`ECLI:AT:OGH0002:1976:RS0002625`, 3Ob166/76; 3Ob37/77; 3Ob81/78; 3Ob128/79; 3Ob609/83; 3Ob120/83; 7Ob519/84; 3Ob109/85; 3Ob30/86; 3Ob108/86 (3Ob109/86); 3Ob130/86; 5Ob318/87; 3Ob123/87; 1Ob671/87; 3Ob151/87; 3Ob14/88 (3Ob15/88); 3Ob22/90; 3Ob17/91; 8Ob109/13g; 3Ob205/25f; 2026-01-27): »Ein rechtswirksam einverleibtes, dem Pfand- oder Befriedigungsrecht des betreibenden Gläubigers vorausgehendes Veräußerungsverbot hindert die Zwangsversteigerung der Liegenschaft, soferne nicht der Verbotsberechtigte der Zwangsversteigerung zustimmt (Heller-Berger-Stix II S 1090, SZ 19/265, SZ 27/93, EvBl 1962/506 uva - vgl auch SZ 15/17).« Einordnung: Über den Wortlaut hinaus, der zu bücherlichen Lasten schweigt (siehe Spannungen, `hindernisNach133`): ein vorausgehendes Veräußerungsverbot hindert, außer der Verbotsberechtigte stimmt zu.
* § 133, OGH **RS0011313** (`ECLI:AT:OGH0002:1976:RS0011313`, 3Ob118/76; 3Ob98/84; 5Ob1057/93; 5Ob45/95; 5Ob222/03p; 3Ob220/03d; 5Ob195/15k; 5Ob83/16s; 5Ob220/20v; 5Ob7/22y; 5Ob139/25i; 2025-11-20): »Die Bestimmungen der §§ 21 und 94 GrundbuchsGesetz verhindern im Grundbuchsverkehr jede Bedachtnahme auf die tatsächlichen Eigentumsverhältnisse, solange sie nicht im Grundbuch ihren Niederschlag gefunden haben. Eine bücherliche Eintragung gegen die Erben ist daher unzulässig, auch wenn sie bereits nach materiellem Recht Liegenschaftseigentümer sind (ebenso ZBl 1935/274).« Einordnung: Betrifft den Grundbuchsverkehr (§§ 21 und 94 GBG); im Modell gehört das zur Wertung, ob das Objekt dem Verpflichteten gehört (`bewilligung133`), und zu § 135a (`eigentum135a`); nicht eigens modelliert.
* § 133, OGH **RS0002537** (`ECLI:AT:OGH0002:1974:RS0002537`, 3Ob181/74; 3Ob30/76; 3Ob166/76; 3Ob94/81; 2Ob2051/96y; 4Ob170/22m; 2022-11-22): »Das rechtsgeschäftliche Veräußerungsverbot hindert auch die Zwangsversteigerung (SZ 19/265, SZ 28/50).« Einordnung: Wie RS0002625 für das rechtsgeschäftliche Verbot (`hindernisNach133`, Sicht der Rechtsprechung).
* § 133, OGH **RS0002534** (`ECLI:AT:OGH0002:1974:RS0002534`, 3Ob181/74; 3Ob114/75; 3Ob112/84; 5Ob246/98g; 3Ob112/12k; 5Ob45/18f; 5Ob19/19h; 5Ob149/21d; 2021-09-28): »Der Umfang eines Veräußerungsverbotes muss, wenn es sich um ein gesetzliches handelt, dem entsprechenden Gesetz entnommen werden. Das Gesetz kann entweder die Veräußerung einer Sache schlechtweg oder eine bestimmte Art der Veräußerung verbieten, oder die Veräußerung nur unter bestimmten Voraussetzungen gestatten, oder von der Genehmigung einer Behörde abhängig machen.« Einordnung: Der Umfang eines gesetzlichen Verbots folgt aus seinem Gesetz; darum gibt `hindernisNach133` beim gesetzlichen Verbot ohne Zustimmung `offen`.
* § 133, OGH **RS0002605** (`ECLI:AT:OGH0002:1968:RS0002605`, 3Ob51/68; 5Ob34/73; 3Ob84/76; 3Ob108/86 (3Ob109/86); 5Ob97/94; 3Ob135/02b; 3Ob160/03f; 5Ob71/07p; 8Ob139/07k; 3Ob54/17p; 5Ob209/17x; 5Ob36/18g; 2Ob210/18y; 5Ob68/19i; 2019-06-13): »Die im Grundbuch eingetragene Beschränkung durch eine fideikommisarische Substitution steht der Einverleibung eines Pfandrechtes ohne Zustimmung des Nacherben entgegen, gleichgültig, ob es sich um ein vertragliches Pfandrecht oder um eine zwangsweise Pfandrechtsbegründung handelt.« Einordnung: Betrifft die Einverleibung eines Pfandrechts, nicht die Zwangsversteigerung; nicht übertragen (keine Analogie gezogen), die Substitution hindert im Modell nicht (‚nicht geregelt‘).
* § 133, OGH **RS0002504** (`ECLI:AT:OGH0002:1975:RS0002504`, 3Ob114/75; 3Ob20/87; 5Ob45/18f; 2018-07-18): »Das bescheidmäßig eingeräumte Belastungs- und Veräußerungsverbot nach § 6 TirLSG hindert während der Darlehenslaufzeit jede Veräußerungsart, auch die Zwangsversteigerung.« Einordnung: Beispiel eines gesetzlichen Verbots, das auch die Zwangsversteigerung hindert; im Modell Teil der offenen Wertung beim gesetzlichen Verbot (`hindernisNach133`).
* § 133, OGH **RS0002683** (`ECLI:AT:OGH0002:1963:RS0002683`, 3Ob75/63; 3Ob40/64; 3Ob181/74; 2Ob510/77; 3Ob90/77; 3Ob33/78; 5Ob721/80; 3Ob155/80; 3Ob112/84; 3Ob20/87; 3Ob123/87; 3Ob112/12k; 5Ob45/18f; 2018-07-18): »Das Veräußerungsverbot nach § 26 WBFG 1954 verhindert seinem ausdrücklichen Wortlaut nach nur Rechtsgeschäfte unter Lebenden, die ohne schriftliche Zustimmung des Landes abgeschlossen werden, nicht aber Exekutionsmaßnahmen.« Einordnung: Beispiel eines gesetzlichen Verbots, das Exekutionsmaßnahmen nicht hindert; ebenso Teil der offenen Wertung beim gesetzlichen Verbot.
* § 133, OGH **RS0131559** (`ECLI:AT:OGH0002:2017:RS0131559`, 3Ob54/17p; 2017-07-04): »Ein im Grundbuch angemerktes Besitznachfolgerecht hindert auch eine Exekutionsführung zu Gunsten von Nachlassschulden, wenn der Titel nicht auch gegen den Besitznachfolgeberechtigten erwirkt oder dessen Zustimmung gemäß § 9 EO nachgewiesen bzw im Prozessweg erzwungen wurde.« Einordnung: Das Besitznachfolgerecht ist kein `Zwangsverwaltung97.Last97`; nicht modelliert.
* § 133, OGH **RS0111255** (`ECLI:AT:OGH0002:1998:RS0111255`, 3Ob215/98h; 8Ob65/99p; 3Ob60/17w; 2017-05-10): »Nach Bestätigung durch das Konkursgericht, eine im Anmeldeverzeichnis festgestellte Forderung sei in das konkursfreie Vermögen des Gemeinschuldners vollstreckbar, kann Zwangsversteigerung einer nach § 119 Abs 5 KO aus der Konkursmasse ausgeschiedenen Liegenschaft auf Grund dieses Titels bewilligt werden.« Einordnung: Konkursfreies Vermögen; nicht modelliert.
* §§ 134 und 135, OGH **RS0002697** (`ECLI:AT:OGH0002:1988:RS0002697`, 3Ob17/88; 4Ob202/07w; 2008-02-14): »Die Anmerkung der Einleitung des Versteigerungsverfahrens, die die Verstrickung der verbücherten Liegenschaft bewirkt, bezieht sich regelmäßig auch auf Gebäude, die auf ihr errichtet sind.« Einordnung: Die Verstrickung erfasst die Gebäude auf der Liegenschaft; im Modell ist ein Bauwerk, das zur Liegenschaft gehört, kein eigenes Exekutionsobjekt (`Wirkung102.gegenstand297`); nicht eigens modelliert.
* § 134, OGH **RS0117432** (`ECLI:AT:OGH0002:2003:RS0117432`, 3Ob113/02t; 3Ob98/04i; 2004-10-20): »Die Exekution auf Miteigentumsanteile an Superädifikaten ist seit der EO-Novelle 2000, wie aus § 238 Abs 1 EO abzuleiten ist, durch Zwangsversteigerung zu führen.« Einordnung: Miteigentumsanteile an Superädifikaten; `Zwangsverwaltung97.Gegenstand97` kennt nur den Liegenschaftsanteil; nicht modelliert.
* § 134, OGH **RS0004197** (`ECLI:AT:OGH0002:1985:RS0004197`, 5Ob548/85; 3Ob6/96; 3Ob2305/96h; 3Ob113/02t; 2003-01-29): »Die Exekution wegen Geldforderungen auf Miteigentumsanteile des Verpflichteten an Superädifikaten ist nach den Vorschriften der §§ 331 ff EO zu führen.« Einordnung: Ältere Linie (bis 2003) zu Miteigentumsanteilen an Superädifikaten, nach RS0117432 seit der EO-Novelle 2000 überholt (**Folgerung**); keine lebende Sicht, nicht modelliert.
* § 134, OGH **RS0003403** (`JJR_19300128_OGH0002_000RÄS00370_2900000_001RS0003403`, Präs370/29; 3Ob750/36; 3Ob80/69; 5Ob58/82; 3Ob169/83 (3Ob170/83); 5Ob683/83; 3Ob113/02t; 2003-01-29): »Auf Miteigentumsanteile des Verpflichteten an beweglichen körperlichen Sachen ist die Exekution nach §§ 331 ff EO zu führen.« Einordnung: Bewegliche Sachen; nicht einschlägig.
* § 134, OGH **RS0002868** (`ECLI:AT:OGH0002:1989:RS0002868`, 5Ob50/88; 1989-03-31): »Nach der im Versteigerungsverfahren anzuwendenden Spezialbestimmung des § 134 Abs 3 EO iVm § 101 EO darf das Buchgericht - wenn es der Meinung ist, das Versteigerungsverfahren wäre wegen des eingetragenen Belastungs- und Veräußerungsverbotes undurchführbar - die Anmerkung der Einleitung des Versteigerungsverfahrens nicht ablehnen. Es hat vielmehr die begehrte Anmerkung vorzunehmen und sich darauf zu beschränken, das Exekutionsgericht - wie in den §§ 134 Abs 3 und 136 Abs 4 EO vorgesehen - vom Bestehen des vermeintlichen bücherlichen Hindernisses zu verständigen. Diese hätte dann zu entscheiden gehabt, ob das Hindernis zu beheben oder das Verfahren einzustellen ist.« Einordnung: Rechtssatz zu einer früheren Gliederung (‚§ 134 Abs 3‘, ‚§ 136 Abs 4‘; nach dem Inhalt heute § 137 Abs 3, **Folgerung**): Das Buchgericht nimmt die Anmerkung trotz eines Hindernisses vor und verständigt das Exekutionsgericht; das Modell rechnet nur das Verfahren des Exekutionsgerichts nach § 101 (`undurchfuehrbar137`).
* § 134, OGH **RS0002694** (`ECLI:AT:OGH0002:1955:RS0002694`, 7Ob384/55; 1955-09-14): »Bei einer Einstellung der Zwangsversteigerung nach § 12 AO ist die im Grundbuch haftende Anmerkung der Einleitung des Versteigerungsverfahrens nicht zu löschen.« Einordnung: Einstellung nach der früheren Ausgleichsordnung; nicht modelliert (die Löschung der Anmerkung regelt § 151).
* § 135, OGH **RS0061785** (`ECLI:AT:OGH0002:1995:RS0061785`, 3Ob170/94; 3Ob136/95; 3Ob25/00y; 3Ob300/01s; 9Ob31/11s; 5Ob197/12z; 2012-10-23): »Die hier zwischen betreibender Gläubigerin und Verpflichtetem strittige Frage, ob ein Bestandverhältnis gültig zustandegekommen ist und vom Ersteher der Liegenschaft zu übernehmen sein wird, stellt eine Vorfrage für die Festsetzung des Schätzwertes durch das Gericht dar. Ein Ersteher kann - ohne Bindung an die Festsetzung des Schätzwertes gemäß § 144 EO - mit der Begründung, das Bestandobjekt werde ohne Rechtstitel benützt, auf Räumung klagen.« Einordnung: Betrifft die Festsetzung des Schätzwerts (§§ 143 und 144, Modul `EO.Schaetzung140`); hier nicht modelliert.
* § 135, OGH **RS0008346** (`ECLI:AT:OGH0002:1983:RS0008346`, 7Ob818/82; 6Ob633/85; 3Ob63/86; 3Ob610/86; 8Ob1521/88; 5Ob638/88; 3Ob134/88; 2Ob616/88; 3Ob89/92; 3Ob572/92; 3Ob532/93; 3Ob170/94; 9Ob189/00k; 9Ob58/03z; 9Ob103/03t; 9Ob31/11s; 2012-03-29): »Mietverträge, die der Eigentümer trotz Einleitung des Versteigerungsverfahrens abgeschlossen hat, sind deshalb nicht unwirksam. Allerdings kann ein dadurch geschädigter Pfandgläubiger schädigende Einwirkungen auch eines Dritten mit der dinglichen Davastationsklage abwehren; diese Klage setzt aber Verschulden voraus.« Einordnung: Mietverträge nach der Einleitung sind nicht unwirksam: Im Modell entscheidet über § 138 Abs 2 die Wertung der ordentlichen Verwaltung (`unwirksam138`); ob der Rechtssatz einen Mietvertrag der ordentlichen Verwaltung zuordnet oder zu einer früheren Fassung ohne Abs 2 erging, ist nicht geprüft (Fassungsgeschichte nicht gelesen). Die Devastationsklage ist nicht modelliert.
* § 135, OGH **RS0008355** (`ECLI:AT:OGH0002:1992:RS0008355`, 3Ob572/92; 8Ob612/93; 8Ob170/99d; 9Ob58/03z; 6Ob34/11k; 2011-02-24): »Nur wenn es der Schutz des Erstehers erforderte, könnte ihm analog eine Devastationsklage zustehen; dies ist aber nicht der Fall, wenn dem Ersteher zur Zeit der Abgabe seines Anbotes das Bestandverhältnis bekannt war.« Einordnung: Devastationsklage des Erstehers; nicht modelliert.
* § 135, OGH **RS0008356** (`ECLI:AT:OGH0002:1992:RS0008356`, 3Ob572/92; 9Ob58/03z; 3Ob66/06m; 6Ob34/11k; 2011-02-24): »Es ist wegen Verletzung öffentlicher Interessen sittenwidrig, wenn der Verpflichtete einen Bestandvertrag abschließt, der den Wert der der Zwangsversteigerung unterworfenen Sache so weit verringert, dass jemand, der ein Gebot in der Höhe des geringsten Gebotes abgibt, mit einem Schaden rechnen muss, und wenn zumindest eine der Parteien des Vertrages dies beabsichtigt oder in Kauf nimmt und es der anderen Partei zumindest erkennbar ist. Der gemäß § 1120 iVm § 1121 ABGB anstelle der Verpflichteten in den Bestandvertrag eingetretene Ersteher ist berechtigt, die hiedurch bewirkte Nichtigkeit des Vertrages geltend zu machen.« Einordnung: Sittenwidriger Bestandvertrag; nicht modelliert (Wertung außerhalb des § 138).
* § 135, OGH **RS0002700** (`ECLI:AT:OGH0002:1983:RS0002700`, 7Ob818/82; 3Ob63/86; 3Ob45/88; 3Ob89/92; 6Ob261/01b; 9Ob58/03z; 6Ob34/11k; 2011-02-24): »Der Ersteher einer Liegenschaft hat keinen Räumungsanspruch gegen einen Mieter, der nach Einleitung eines Zwangsversteigerungsverfahrens gutgläubig Bestandrechte erworben hat, die bei der Schätzung der Liegenschaft auch berücksichtigt wurden (teilweise abweichend von 7 Ob 211/71).« Einordnung: Räumungsanspruch des Erstehers gegen einen gutgläubigen Mieter; nicht modelliert.
* § 135, OGH **RS0002719** (`ECLI:AT:OGH0002:1985:RS0002719`, 3Ob38/85; 3Ob255/07g; 2008-02-27): »Der Vorteil einer Klage auf rückständige Realleistungen und der damit verbundenen Anmerkung besteht nur darin, dass die Eintragung eines Pfandrechtes für einen bestimmten Rückstand möglich ist, der dann aber ein eigenständiger neuer Rang zukommt, oder dass die Zwangsversteigerung beantragt werden kann, wodurch wiederum ein eigenständiger neuer Rang gemäß § 135 EO entsteht, ohne dass dadurch aber der Rang des Bezugsrechtes selbst verbessert und die Sachhaftung hiefür gemäß § 216 Abs 2 EO erweitert werden könnte. Die Frage der Verjährung hat mit diesem Rangproblem nichts zu tun; die Klagsanmerkung kann nur die Folge haben, dass jedermann mit bestehenden und eingeklagten Rückständen zu rechnen hat.« Einordnung: Rechtssatz zur früheren Gliederung (‚§ 135 EO‘ als Rang der Zwangsversteigerung, heute § 138 Abs 1 Satz 2, **Folgerung**): Die Zwangsversteigerung begründet einen eigenen Rang; bestätigt `zeitpunkt138`.
* § 135, OGH **RS0114377** (`ECLI:AT:OGH0002:2000:RS0114377`, 3Ob26/00w; 3Ob31/03k; 5Ob103/07v; 2007-06-04): »Bei Veräußerung der Liegenschaft geht die Zwangsversteigerung gegen den Erwerber weiter. Da § 234 ZPO im Exekutionsverfahren nicht gilt, kann die Zwangsversteigerung nicht gegen den früheren grundbücherlichen Eigentümer als Verpflichteten fortgeführt werden. Wird dem Parteiwechsel auf Schuldnerseite im Exekutionsverfahren nicht Rechnung getragen, so hat der frühere Verpflichtete gegen den betreibenden Gläubiger die Einwendungen nach § 35 EO (Oppositionsklage), weil seine Schuld erloschen ist.« Einordnung: Die Zwangsversteigerung geht gegen den Erwerber weiter (bestätigt `wirkung138`, Quelle); Parteiwechsel und Oppositionsklage nicht modelliert.
* §§ 135 und 138, OGH **RS0002752** (`ECLI:AT:OGH0002:1956:RS0002752`, 1Ob407/56; 3Ob165/58; 3Ob61/06a; 2006-06-27): »Die Wirkung des § 138 EO besteht darin, dass zur Hereinbringung einer vollstreckbaren Forderung die Zwangsversteigerung einer Liegenschaft, auf der das Pfandrecht für die hereinzubringende Forderung schon rechtskräftig eingetragen ist, ohne Beibringung einer Ausfertigung des Exekutionstitels bewilligt werden muss. Die Vorschrift enthebt das Gericht nicht der Verpflichtung, die vom Gesetz bestimmten sonstigen Voraussetzungen für eine Exekutionsführung und insbesondere für eine Zwangsversteigerung zu prüfen. Kann die betreibende Partei den Nachweis, dass die zur Versteigerung beantragte Liegenschaft der verpflichteten Partei gehört oder dass eine Sachlage, wie sie die §§ 9 und 88 Abs 3 EO vorsehen, eingetreten ist, nicht erbringen, so ist der Antrag auf Zwangsversteigerung der Liegenschaft einer von der verpflichteten Partei verschiedenen Person trotz eines vorher fälschlich und selbst rechtskräftig begründeten Zwangspfandrechtes des betreibenden Gläubigers auf Grund eines Exekutionstitels gegen die verpflichtete Partei und nicht gegen den Dritten abzuweisen.« Einordnung: Rechtssatz zur früheren Gliederung (‚§ 138 EO‘; nach dem Inhalt heute § 135 erster Halbsatz, **Folgerung**): bestätigt, dass nur die Ausfertigung entfällt und die übrigen Voraussetzungen zu prüfen sind (`urkunde135`, `bewilligung133`).
* §§ 135 und 138, OGH **RS0002647** (`ECLI:AT:OGH0002:1960:RS0002647`, 3Ob107/60; 3Ob19/75; 3Ob61/06a; 2006-06-27): »Wie der OGH bereits wiederholt ausgesprochen hat (vergleiche Entscheidung 1Ob 407/56, EvBl 1957/26, 3 Ob 165/58 ua), besteht die Wirkung des § 138 Abs 1 EO darin, dass zur Hereinbringung einer vollstreckbaren Forderung die Zwangsversteigerung einer Liegenschaft, auf der das Pfandrecht für die hereinzubringende Forderung schon rechtskräftig zwangsweise eingetragen ist, ohne Beibringung des Exekutionstitels bewilligt werden muss. Das Gesetz hält offenbar eine neue Prüfung des Exekutionstitels in dem Fall für unzulässig und überflüssig, wo auf Grund desselben Titels auf dieselbe Liegenschaft die Exekution durch zwangsweise Pfandrechtsbegründung schon rechtskräftig bewilligt ist. Diese Vorschrift enthebt das Gericht allerdings nicht der Verpflichtung, die vom Gesetz bestimmten sonstigen Voraussetzungen für die Zwangsversteigerung zu prüfen, so zum Beispiel ob die Zwangsversteigerung nach dem Grundbuchsstand zulässig ist.« Einordnung: Wie RS0002752 (frühere Gliederung, heute § 135 erster Halbsatz, **Folgerung**); bestätigt `urkunde135`.
* § 136, OGH **RS0002743** (`ECLI:AT:OGH0002:1976:RS0002743`, 3Ob13/76; 3Ob85/81; 3Ob166/94 (3Ob167/94); 1995-02-22): »Undurchführbarkeit einer Zwangsversteigerung ist nach dem Grundbuchsstand bei zweifelhaftem Eigentum nur dann gegeben, wenn der Ersteher möglicherweise einem besseren Berechtigten weichen muß.« Einordnung: Rechtssatz zur früheren Gliederung (heute § 137 Abs 3, **Folgerung**): Inhalt der Wertung der Undurchführbarkeit bei zweifelhaftem Eigentum; nicht eigens modelliert (`undurchfuehrbar137` nimmt die Undurchführbarkeit als Wertung).
* § 136, OGH **RS0002738** (`ECLI:AT:OGH0002:1976:RS0002738`, 3Ob13/76; 3Ob85/81; 3Ob126/81; 3Ob17/88; 1988-07-13): »Der Umstand, daß ein nicht als Überbau zu qualifizierendes Gebäude teilweise auf der in Exekution gezogenen Liegenschaft und teilweise auf dem Nachbargrundstück steht, fällt nicht unter § 136 Abs 4 EO, weil der Grundbuchsstand nicht zweifelhaft ist und für § 418 Satz 3 ABGB auch keine Gefahr für den Ersteher besteht, einem besseren Berechtigten weichen zu müssen.« Einordnung: Rechtssatz zur früheren Gliederung (‚§ 136 Abs 4‘, heute § 137 Abs 3, **Folgerung**): Inhalt der Wertung der Undurchführbarkeit; nicht eigens modelliert.
* § 136, OGH **RS0002661** (`ECLI:AT:OGH0002:1981:RS0002661`, 3Ob7/81; 1981-03-11): »Aus den §§ 3 Abs 1, 13 Abs 1 GBG, §§ 87, 97 Abs 1, 101, 133, 136 Abs 4 EO ist abzuleiten, daß grundsätzlich nur ein ganzer Grundbuchskörper oder der Anteil eines Miteigentümers, nicht aber einzelne Bestandteile eines Grundbuchskörpers, Gegenstand einer Zwangsversteigerung sein können. Dies gilt auch für eine im Rahmen einer gemäß § 328 Abs 2 EO beantragten Zwangsversteigerung. Die Bewilligung der Einleitung des Zwangsversteigerungsverfahrens ist daher nur bei Abschreibung der in Exekution zu ziehenden Parzellen und Bildung einer neuen Einlage im Grundbuch möglich.« Einordnung: Nur ein ganzer Grundbuchskörper oder ein Anteil ist Gegenstand der Zwangsversteigerung; passt zu `Zwangsverwaltung97.Gegenstand97`, der keinen Bestandteil kennt (Quelle).
* §§ 137 und 138, OGH **RS0125447** (`ECLI:AT:OGH0002:2009:RS0125447`, 3Ob153/09k; 3Ob180/09f; 3Ob33/16y; 2017-02-22): »Im Zwangsversteigerungsverfahren kommt es zu keinem Parteiwechsel, wenn nach Anmerkung der Einleitung der Zwangsversteigerung im Rang einer vorrangigen Anmerkung der Rangordnung der beabsichtigten Veräußerung anstelle der verpflichteten Partei ein neuer Eigentümer im Grundbuch einverleibt wird, sofern nicht zugunsten des betreibenden Gläubigers für die betriebene Forderung ein der Ranganmerkung vorrangiges Pfandrecht besteht. Abgesehen von diesem Ausnahmefall besteht daher auch kein Anlass für eine Berichtigung der Bezeichnung der verpflichteten Partei.« Einordnung: Über den Wortlaut des § 138 Abs 1 hinaus (siehe Spannungen, `wirkungNach138`): Mit einem der Rangordnung vorgehenden Pfandrecht für die betriebene Forderung wirkt die Versteigerung auch gegen den Erwerber im Rang der Rangordnung.
* §§ 137 und 138, OGH **RS0125610** (`ECLI:AT:OGH0002:2009:RS0125610`, 3Ob243/09w; 2009-12-14): »Die rechtskräftig in einem späteren Rang erlassene Bewilligung der Zwangsversteigerung bewirkt kein Rechtskrafthindernis für die Erledigung des Sachantrags auf Zwangsversteigerung in dem zunächst beantragten (früheren) Rang.« Einordnung: Rechtskraft und Rang mehrerer Bewilligungen; nicht modelliert.
* § 137, OGH **RS0125449** (`ECLI:AT:OGH0002:2009:RS0125449`, 3Ob153/09k; 2009-09-30): »Das Exekutionsgericht hat im Sinn des § 137 Abs 3 iVm § 101 EO vor der Einstellung des Verfahrens wegen Undurchführbarkeit zu versuchen, abzuklären, ob zugunsten des betreibenden Gläubigers ein im Rang der Ranganmerkung vorgehendes Pfandrecht für die betriebene Forderung einverleibt ist; es wird als meist den betreibenden Gläubiger aufzufordern haben, das Hindernis für die Fortführung der Exekution (Titel gegen einen andern als den nunmehrigen Eigentümer) durch den Nachweis eines solchen Pfandrechts binnen angemessener Frist zu beseitigen.« Einordnung: Bestätigt den Auftrag nach § 101 Satz 1 vor der Einstellung (`undurchfuehrbar137`); die Nachweise im Einzelnen sind nicht modelliert.
* § 137, OGH **RS0001570** (`ECLI:AT:OGH0002:2005:RS0001570`, 5Ob281/04s; 3Ob153/09k; 2009-09-30): »§ 137 Abs 1 Satz 3 EO (idF der EO-Novelle 2000) eröffnet dem betreibenden Gläubiger die Möglichkeit, auf ein Pfandrecht im besseren Rang hinzuweisen. Diese Information ist nicht zuletzt für die Frage bedeutsam, ob sich auf das Versteigerungsverfahren beziehende Anmerkungen nach § 49 Abs 2 GBG zu löschen sind. Für das Grundbuchsverfahren ist durch einen Hinweis nach § 137 Abs 1 Satz 3 EO eine zweifelsfreie Beurteilung des Befriedigungsranges des Pfandrechtes im Rahmen des angemerkten Zwangsversteigerungsverfahrens möglich. Nimmt der betreibende Gläubiger die Möglichkeit eines Hinweises nach § 137 Abs 1 Satz 3 EO nicht wahr, dann hat er die daraus allenfalls resultierenden Nachteile, etwa in Form der Einstellung des Zwangsversteigerungsverfahrens selbst zu vertreten. § 207 Abs 1 EO beschränkt die Entscheidungskompetenz des Grundbuchsgerichtes insoweit nicht.« Einordnung: Über den Wortlaut des § 137 Abs 1 Satz 3 hinaus (siehe Spannungen, `hinweisNach137`): Der Hinweis hängt am Vorbringen des Gläubigers.
* § 138, OGH **RS0126911** (`ECLI:AT:OGH0002:2011:RS0126911`, 10Ob14/11y; 2011-03-29): »Ein nach § 138 Abs 2 EO relativ unwirksames Rechtsgeschäft wird bei Einstellung der (gesamten) Exekution voll wirksam.« Einordnung: Über den Wortlaut des § 138 Abs 2 hinaus (siehe Spannungen, `unwirksamNach138`): Mit der Einstellung der gesamten Exekution wird die Rechtshandlung voll wirksam.
* § 138, OGH **RS0003520** (`ECLI:AT:OGH0002:1990:RS0003520`, 5Ob49/90; 5Ob236/08d; 2008-11-04): »Die erfolgte Anmerkung der Einleitung des Versteigerungsverfahrens verschafft zwar dem betreibenden Gläubiger ein Befriedigungsrecht im Rang der Anmerkung bezüglich der von der Exekutionsbewilligung erfassten, länger als 3 Jahre rückständigen Zinsen, führt aber nicht zu einer Mehrbelastung des Erwerbers; eine ihm allenfalls zustehende Hyperocha bliebe ohne Rücksicht darauf gleich, in welchem Rang der mehr als 3jährige Zinsenrückstand zu befriedigen ist.« Einordnung: Umfang des Befriedigungsrechts bei Zinsen; nicht modelliert.
* § 138, OGH **RS0121345** (`ECLI:AT:OGH0002:2006:RS0121345`, 5Ob163/06s; 2006-10-03): »Der betreibende Gläubiger erlangt durch den aus den §§ 137 f, 208 EO ableitbaren Schutz- und Sicherungszweck insoweit eine dem einverleibten Pfandgläubiger ähnliche Stellung, als ab der zu seinen Gunsten erfolgten Anmerkung der Einleitung des Zwangsversteigerungsverfahrens die Absonderung von Teilwald- und Mitgliedschaftsrechten von der in Exekution gezogenen Stammsitzliegenschaft nicht ohne dessen Zustimmung zulässig ist.« Einordnung: Absonderung von Teilwaldrechten nach der Anmerkung; nicht modelliert.
* § 138, OGH **RS0002003** (`ECLI:AT:OGH0002:1975:RS0002003`, 3Ob19/75; 3Ob61/06a; 2006-06-27): »Wurde zugunsten der betriebenen Forderung bereits die zwangsweise Pfandrechtsbegründung bewilligt, bedarf es zur Bewilligung der Zwangsversteigerung nicht mehr der Vorlage des Exekutionstitels. Es genügt der Hinweis auf das Zwangspfandrecht.« Einordnung: Rechtssatz zur früheren Gliederung (‚§ 138 EO‘, heute § 135 erster Halbsatz, **Folgerung**): bestätigt `urkunde135` (der Hinweis auf das Zwangspfandrecht genügt).
* § 138, OGH **RS0119731** (`ECLI:AT:OGH0002:2005:RS0119731`, 1Ob295/04w; 2005-01-25): »Die Frage, ob dem vormaligen (in Ansehung der betriebenen Forderung nicht zur Gänze befriedigten) Hypothekar und späteren Ersteher der mit dem Pfandrecht belasteten Liegenschaft im Zwangsversteigerungsverfahren ein Beseitigungsanspruch auf Grund einer "Pfandverschlechterungsklage" analog § 458 ABGB zusteht, ist an sich als erhebliche Rechtsfrage im Sinne des §502 Abs1 ZPO zu beurteilen.« Einordnung: Pfandverschlechterungsklage; nicht einschlägig.
* § 138, OGH **RS0002750** (`ECLI:AT:OGH0002:1969:RS0002750`, 3Ob103/69; 1969-10-08): »Die Bestimmung des § 138 Abs 1 EO kann nicht auf vollstreckbare Notariatsakte angewendet werden.« Einordnung: Rechtssatz zur früheren Gliederung (‚§ 138 Abs 1 EO‘, heute § 135 erster Halbsatz, **Folgerung**, 1969): keine gleichrangige Sicht; siehe Spannungen, `urkunde135` gibt beim Notariatsakt `offen`, wo § 135 die Ausfertigung erließe.
* § 139, OGH **RS0002779** (`ECLI:AT:OGH0002:1972:RS0002779`, 3Ob86/72; 3Ob49/92; 6Ob81/01g; 3Ob80/04t; 2004-07-21): »Der Beitritt im Sinne des § 139 Abs 2 EO bedarf zu seiner Begründung oder Rechtswirksamkeit nicht einer diesbezüglichen gerichtlichen Entscheidung (Anordnung), sondern er tritt im Fall der neuerlichen Bewilligung einer Zwangsversteigerung derselben Liegenschaft als eine der Rechtswirkungen des Befriedigungsrechts (Anmerkung der Zwangsversteigerung) des vorangehenden ("führenden") Gläubigers von Gesetzes wegen ein. Der Beitritt ist daher nicht anzuordnen (zu bewilligen), die Parteien sind vielmehr hievon bloß zu verständigen (§ 139 Abs 4 EO). Daher ist der Verpflichtete durch eine vom Titelgericht in seine Exekutionsbewilligung aufgenommene Verständigung dieser Art ebensowenig beschwert wie der betreibende Gläubiger durch die Aufhebung der vom Titelgericht in die Exekutionsbewilligung aufgenommenen Verständigung.« Einordnung: Über den Wortlaut des § 139 Abs 2 hinaus (siehe Spannungen, `beitrittNach139`): Der Beitritt folgt aus dem Gesetz (keine Anordnung, nur die Verständigung, wie `verstaendigung139`) als Wirkung der Anmerkung des vorangehenden Gläubigers.
* § 139, OGH **RS0002770** (`ECLI:AT:OGH0002:1974:RS0002770`, 3Ob37/74; 6Ob81/01g; 2002-02-21): »Ein beigetretener Gläubiger ist den anderen grundsätzlich gleichgestellt; sein Verfahren ist, soweit es ihn betrifft, vollkommen selbständig (Heller-Berger-Stix, Komm z EO II Bd; 1105).« Einordnung: Bestätigt § 139 Abs 3 (Quelle); die Selbständigkeit des Verfahrens je Gläubiger ist nicht eigens modelliert.
* § 139, OGH **RS0002784** (`ECLI:AT:OGH0002:1957:RS0002784`, 3Ob329/57; 3Ob49/92; 1992-04-29): »Ist hinsichtlich einer Liegenschaftshälfte bereits ein Versteigerungsverfahren anhängig, kann hinsichtlich dieser gleichen Liegenschaftshälfte kein besonderes Versteigerungsverfahren bewilligt werden, vielmehr tritt der neue betreibende Gläubiger dem bereits anhängigen Verfahren bei. Dies gilt auch dann, wenn die ganze Liegenschaft in Exekution gezogen und der Beitritt nur hinsichtlich eines Liegenschaftsanteiles beantragt wird.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen, `beitrittNach139`): Beim Liegenschaftsanteil tritt der neue Gläubiger bei.
* § 139, OGH **RS0001912** (`ECLI:AT:OGH0002:1992:RS0001912`, 3Ob49/92; 1992-04-29): »Auch wenn die Bewilligung einer Zwangsversteigerung beantragt wird, die zum Beitritt zu einem anhängigen Versteigerungsverfahren führt, muß der Exekutionsantrag den im § 54 EO festgelegten Erfordernissen entsprechen und die Exekutionsbewilligung die gemäß § 63 EO erforderlichen Angaben enthalten. Nicht erforderlich ist hingegen, daß ausdrücklich die Bewilligung des Beitritts beantragt wird.« Einordnung: Bestätigt, dass der Beitritt nicht eigens zu beantragen ist (`beitritt139` folgt aus der Bewilligung); die Erfordernisse des Antrags rechnet `Antraege50`.
* § 139, OGH **RS0002797** (`ECLI:AT:OGH0002:1971:RS0002797`, 3Ob123/71; 3Ob43/82; 3Ob113/86; 1986-12-10): »Soll beim geringsten Gebot von den gesetzlichen Bestimmungen abgewichen werden, müssen alle betreibenden Gläubiger zustimmen.« Einordnung: Abweichung beim geringsten Gebot; gehört zu § 146 Abs 1 Z 5 (Modul `EO.Schaetzung140`); hier nicht modelliert.
* § 139, OGH **RS0002775** (`ECLI:AT:OGH0002:1986:RS0002775`, 3Ob3/86; 1986-07-30): »Ist das Bewilligungsgericht nicht auch zum Exekutionsvollzug berufen, hat es sich um die Frage des Beitrittes nicht zu kümmern. Es ist Sache des Exekutionsgerichtes, den Beitritt festzustellen.« Einordnung: Bestätigt `verstaendigung139`: Das Bewilligungsgericht, das nicht Exekutionsgericht ist, verständigt nicht.
* § 139, OGH **RS0002773** (`ECLI:AT:OGH0002:1973:RS0002773`, 3Ob141/73; 3Ob13/86; 1986-04-30): »Ein beigetretener Gläubiger ist nicht berechtigt, die Aufschiebung des Versteigerungsverfahrens auch hinsichtlich der Forderungen der übrigen Gläubiger zu bekämpfen.« Einordnung: Rechtsmittel des beigetretenen Gläubigers gegen eine Aufschiebung; nicht modelliert.
* § 139, OGH **RS0002758** (`ECLI:AT:OGH0002:1984:RS0002758`, 3Ob139/83 (3Ob140/83); 1984-01-25): »Ein Beitritt ist auch nach Bewilligung der Wiederversteigerung zulässig, und zwar auch dann, wenn man in der Wiederversteigerung ein Versteigerungsverfahren besonderer Art erblickt, das sich nicht allein gegen den Verpflichteten richtet, sondern auch Elemente einer Exekution gegen den säumigen Ersteher enthält. Der später hinzukommende Gläubiger muß das Verfahren allerdings gemäß § 139 Abs 2 EO in der Lage annehmen, in der es sich zur Zeit seines Beitrittes befindet.« Einordnung: Beitritt nach Bewilligung der Wiederversteigerung; nicht modelliert.
* § 139, OGH **RS0002790** (`ECLI:AT:OGH0002:1978:RS0002790`, 3Ob45/78; 1978-04-18): »Der Beitritt von Pfandgläubigern macht die nach § 119 KO eingeleitete Exekution nicht zu einer reinen Exekutionssache.« Einordnung: Exekution nach der früheren Konkursordnung; nicht modelliert.
* § 139, OGH **RS0002791** (`ECLI:AT:OGH0002:1978:RS0002791`, 3Ob45/78; 1978-04-18): »Zu einem nach § 151 Abs 3 EO eingestellten Versteigerungsverfahren gibt es keinen Beitritt.« Einordnung: Rechtssatz zur früheren Gliederung (‚§ 151 Abs 3‘, **Folgerung**): Zu einem eingestellten Verfahren gibt es keinen Beitritt; im Modell ist das eingestellte Verfahren nicht mehr anhängig (`beitritt139`).

## Spannungen

### Ein vorausgehendes Veräußerungsverbot hindert die Zwangsversteigerung
**Art:** Ergänzung

**Wortlaut:** § 133 Abs 1 EO: „Zu Gunsten einer vollstreckbaren Geldforderung kann auf Antrag des betreibenden Gläubigers die Zwangsversteigerung einer Liegenschaft, eines Superädifikats oder eines Baurechts des Verpflichteten bewilligt werden.“ (`NOR40234061`)

**Rechtsprechung:** OGH RS0002625, 3 Ob 166/76 (zuletzt 3 Ob 205/25f, 27. 1. 2026): »Ein rechtswirksam einverleibtes, dem Pfand- oder Befriedigungsrecht des betreibenden Gläubigers vorausgehendes Veräußerungsverbot hindert die Zwangsversteigerung der Liegenschaft, soferne nicht der Verbotsberechtigte der Zwangsversteigerung zustimmt (Heller-Berger-Stix II S 1090, SZ 19/265, SZ 27/93, EvBl 1962/506 uva - vgl auch SZ 15/17).«

**Modell:** `hindernisNach133` rechnet beide Sichten: Nach dem Wortlaut hindert keine bücherliche Last (‚nicht geregelt‘), nach der Rechtsprechung schließt ein vorausgehendes rechtsgeschäftliches Verbot ohne Zustimmung aus, ein gesetzliches ist `offen` (Umfang nach seinem Gesetz, RS0002534). `bewilligung133_verbot` zeigt den Unterschied; bei der Zwangsverwaltung hindert das Verbot nicht (`verbot133_gegen_97`).

### Der Hinweis auf das Pfandrecht hängt am Vorbringen des Gläubigers
**Art:** Einschränkung

**Wortlaut:** § 137 Abs 1 Satz 3 EO: „Wurde die Zwangsversteigerung zur Hereinbringung einer schon pfandrechtlich sichergestellten Forderung bewilligt, so ist in der Anmerkung darauf hinzuweisen.“ (`NOR40009506`)

**Rechtsprechung:** OGH RS0001570, 5 Ob 281/04s (zuletzt 3 Ob 153/09k, 30. 9. 2009): »§ 137 Abs 1 Satz 3 EO (idF der EO-Novelle 2000) eröffnet dem betreibenden Gläubiger die Möglichkeit, auf ein Pfandrecht im besseren Rang hinzuweisen.« und »Nimmt der betreibende Gläubiger die Möglichkeit eines Hinweises nach § 137 Abs 1 Satz 3 EO nicht wahr, dann hat er die daraus allenfalls resultierenden Nachteile, etwa in Form der Einstellung des Zwangsversteigerungsverfahrens selbst zu vertreten.«

**Modell:** `hinweisNach137` rechnet beide Sichten: Nach dem Wortlaut ist bei sichergestellter Forderung hinzuweisen (`besteht`), nach der Rechtsprechung nur, wenn der Gläubiger darauf hingewiesen hat (sonst ‚nicht geregelt‘). `hinweis137_beispiele` zeigt den Unterschied (`hinweis137`: `offen`).

### Mit einem vorrangigen Pfandrecht wirkt die Versteigerung auch gegen den Erwerber im Rang einer Rangordnung
**Art:** Ergänzung

**Wortlaut:** § 138 Abs 1 Satz 1 EO: „Die Anmerkung der Einleitung des Versteigerungsverfahrens hat die Folge, dass die bewilligte Versteigerung gegen jeden späteren Erwerber der Liegenschaft durchgeführt werden kann und dass der Gläubiger, zu dessen Gunsten die Anmerkung erfolgt, in Bezug auf die Befriedigung seiner vollstreckbaren Forderung samt Nebengebühren aus dem Versteigerungserlös allen Personen vorgeht, welche erst später bücherliche Rechte an der Liegenschaft erwerben oder die Versteigerung dieser Liegenschaft erwirken.“ (`NOR40233693`)

**Rechtsprechung:** OGH RS0125447, 3 Ob 153/09k (zuletzt 3 Ob 33/16y, 22. 2. 2017): »Im Zwangsversteigerungsverfahren kommt es zu keinem Parteiwechsel, wenn nach Anmerkung der Einleitung der Zwangsversteigerung im Rang einer vorrangigen Anmerkung der Rangordnung der beabsichtigten Veräußerung anstelle der verpflichteten Partei ein neuer Eigentümer im Grundbuch einverleibt wird, sofern nicht zugunsten des betreibenden Gläubigers für die betriebene Forderung ein der Ranganmerkung vorrangiges Pfandrecht besteht.«

**Modell:** `wirkungNach138` rechnet beide Sichten: Nach dem Wortlaut wirkt die Versteigerung nur gegen den, der im Rang nach der Anmerkung erwirbt; nach der Rechtsprechung auch gegen den Erwerber im Rang einer Rangordnung, wenn ein Pfandrecht für die betriebene Forderung ihr vorgeht. `wirkung138_beispiele` zeigt den Unterschied (`wirkung138`: `offen`).

### Mit der Einstellung der gesamten Exekution wird die Rechtshandlung voll wirksam
**Art:** Ergänzung

**Wortlaut:** § 138 Abs 2 EO: „Ab dem Zeitpunkt der Anmerkung der Einleitung des Versteigerungsverfahrens sind Rechtshandlungen des Verpflichteten, die die in Exekution gezogene Liegenschaft sowie deren Zubehör betreffen und die nicht zur ordentlichen Verwaltung gehören, den Gläubigern und dem Ersteher gegenüber unwirksam.“ (`NOR40233693`)

**Rechtsprechung:** OGH RS0126911, 10 Ob 14/11y, 29. 3. 2011: »Ein nach § 138 Abs 2 EO relativ unwirksames Rechtsgeschäft wird bei Einstellung der (gesamten) Exekution voll wirksam.«

**Modell:** `unwirksamNach138` rechnet beide Sichten: Nach dem Wortlaut bleibt die Unwirksamkeit ab der Anmerkung, die Einstellung liest er nicht; nach der Rechtsprechung ist sie nach der Einstellung der gesamten Exekution `ausgeschlossen`. `unwirksam138_beispiele` zeigt den Unterschied.

### Der Beitritt ist eine Wirkung der Anmerkung des vorangehenden Gläubigers
**Art:** Einschränkung

**Wortlaut:** § 139 Abs 2 EO: „Alle Gläubiger, welchen während der Anhängigkeit eines Versteigerungsverfahrens die Zwangsversteigerung derselben Liegenschaft bewilligt wird, treten damit dem bereits eingeleiteten Versteigerungsverfahren bei; sie müssen dieses in der Lage annehmen, in der es sich zur Zeit ihres Beitrittes befindet.“ (`NOR40233694`)

**Rechtsprechung:** OGH RS0002779, 3 Ob 86/72 (zuletzt 3 Ob 80/04t, 21. 7. 2004): »Der Beitritt im Sinne des § 139 Abs 2 EO bedarf zu seiner Begründung oder Rechtswirksamkeit nicht einer diesbezüglichen gerichtlichen Entscheidung (Anordnung), sondern er tritt im Fall der neuerlichen Bewilligung einer Zwangsversteigerung derselben Liegenschaft als eine der Rechtswirkungen des Befriedigungsrechts (Anmerkung der Zwangsversteigerung) des vorangehenden ("führenden") Gläubigers von Gesetzes wegen ein.«

**Modell:** `beitrittNach139` rechnet beide Sichten: Nach dem Wortlaut genügt die Anhängigkeit des Verfahrens, nach der Rechtsprechung tritt der Beitritt als Wirkung der Anmerkung ein (Bewilligung im Rang nach der Anmerkung). `beitritt139_beispiele` zeigt den Unterschied vor der Anmerkung (`beitritt139`: `offen`); die Zwangsverwaltung verlangt die Anmerkung schon nach dem Wortlaut (`beitritt139_gegen_103`).

### Auch beim Liegenschaftsanteil tritt der neue Gläubiger bei
**Art:** Ergänzung

**Wortlaut:** § 139 Abs 1 EO: „Nach Anmerkung der Einleitung des Versteigerungsverfahrens kann, solange dieses im Gang ist, zu Gunsten weiterer vollstreckbarer Forderungen ein besonderes Versteigerungsverfahren hinsichtlich derselben Liegenschaft nicht mehr eingeleitet werden.“ (`NOR40233694`)

**Rechtsprechung:** OGH RS0002784, 3 Ob 329/57 (zuletzt 3 Ob 49/92, 29. 4. 1992): »Ist hinsichtlich einer Liegenschaftshälfte bereits ein Versteigerungsverfahren anhängig, kann hinsichtlich dieser gleichen Liegenschaftshälfte kein besonderes Versteigerungsverfahren bewilligt werden, vielmehr tritt der neue betreibende Gläubiger dem bereits anhängigen Verfahren bei.«

**Modell:** Nach dem Wortlaut gilt § 139 für den Anteil nur über § 238 (`liegenschaft238`: `offen`); nach der Rechtsprechung wie bei der Liegenschaft (`beitrittNach139`, `beitritt139_anteil`).

### Kein Erlass der Ausfertigung beim vollstreckbaren Notariatsakt
**Art:** Einschränkung

**Wortlaut:** § 135 EO: „Ist für die hereinzubringende vollstreckbare Forderung schon ein Pfandrecht an der Liegenschaft des Verpflichteten rechtskräftig begründet, so bedarf es der Vorlage einer Ausfertigung des Exekutionstitels nicht; die Exekution ist im Rang dieses Pfandrechts zu bewilligen, wenn der betreibende Gläubiger dies beantragt und die Identität der Forderung nachweist.“ (`NOR40009504`)

**Rechtsprechung:** OGH RS0002750, 3 Ob 103/69, 8. 10. 1969 (frühere Gliederung): »Die Bestimmung des § 138 Abs 1 EO kann nicht auf vollstreckbare Notariatsakte angewendet werden.«

**Modell:** Der Rechtssatz nennt die frühere Gliederung; ob er zum geltenden § 135 fortgilt, ist nicht belegt, darum ist er keine gleichrangige Sicht. `urkunde135` gibt beim vollstreckbaren Notariatsakt `offen`, wo § 135 die Ausfertigung erließe, sonst den Wortlaut (`urkunde135_beispiele`).

### Die dem Verwalter übergebene Liegenschaft ohne Anmerkung nach § 335
**Art:** Ergänzung

**Wortlaut:** § 135a EO: „Der Zwangsversteigerung steht nicht entgegen, dass der Verpflichtete nicht im öffentlichen Buch als Eigentümer der Liegenschaft eingetragen ist, wenn die Exekutionsbewilligung nach § 335 im öffentlichen Buch angemerkt wurde.“ (`NOR40233703`)

**Rechtsprechung:** OGH RS0120626, 1 Ob 151/05w, 7. 3. 2006: »Sodann beantragt der betreibende Gläubiger entweder eine Zwangsverwaltung, bei der er oder der Verwalter, dem die Liegenschaft iSd § 328 Abs 1 EO übergeben wurde, die bücherliche Eintragung des Eigentumsrechts des Verpflichteten erwirkt, oder er beantragt die Zwangsversteigerung der dem Verwalter übergebenen Liegenschaft, wobei es einer bücherlichen Eintragung des Verpflichteten nicht bedarf.«

**Modell:** Der Rechtssatz ist zu §§ 97 und 98 indiziert, nennt § 328 Abs 1 in einer früheren Fassung (heute regelt § 335 die Übergabe und die Anmerkung, **Folgerung**) und verlangt keine Anmerkung; er ist keine gleichrangige Sicht. `eigentum135a` gibt bei einer dem Verwalter übergebenen Liegenschaft ohne Anmerkung `offen`, sonst den Wortlaut (`eigentum135a_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Liegenschaft‘ und § 238:** §§ 133 bis 139 nennen meist nur die Liegenschaft; § 238 wendet die Bestimmungen über die Zwangsversteigerung von Liegenschaften auf Anteile, Superädifikate und Baurechte an, ‚soweit das Gesetz nichts anderes bestimmt‘. Ob ein Satz mit dem Wort ‚Liegenschaft‘ anderes bestimmt, sagt der Text nicht. Das Modell behandelt das Wort überall gleich (`liegenschaft238`): beim Anteil, beim Baurecht und beim Superädifikat `offen`, wo es bei der Liegenschaft eine Folge gäbe, außer der Satz nennt den Gegenstand selbst (§ 133 Abs 2: Superädifikat; § 137 Abs 2 und § 138 Abs 1 Satz 3: Superädifikate). Gerechnet wird über die gemeinsame Rechnung der Zwangsverwaltung für § 131 (`Zwangsverwaltung97.liegenschaft131`, für alle Eingaben wie `Einstellung128.verweis131`, `liegenschaft238_gegen_zwangsverwaltung`). Dort ist die Wertung, ob das Gesetz anderes bestimmt, Eingabe ohne Voreinstellung; hier setzt `liegenschaft238` sie fest auf `offen`. Grund: Die §§ 133 bis 158 nennen die Liegenschaft an mehr als zwanzig Stellen; eine eigene Eingabe je Stelle trüge die Frage durch alle Definitionen der Versteigerung, ohne dass Text oder gelesene Rechtsprechung sie für eine Stelle beantworten (einzige Ausnahme RS0002784 zum Beitritt beim Anteil, als eigene Sicht in `beitrittNach139`). Mit der Wertung `offen` rechnen Anmerkung, Wirkung gegen Erwerber und Vorrang wie bei der Zwangsverwaltung mit derselben Wertung (`liegenschaft238_gegen_zwangsverwaltung`, `wirkung138_wie_98`, `vorrang138_wie_104`); mit `nein` oder `ja` weicht die Zwangsverwaltung ab (`liegenschaft238_beispiele`).
* **Anteil in § 133 Abs 1:** Abs 1 nennt Liegenschaft, Superädifikat und Baurecht, den Anteil nicht; § 238 erfasst ihn, ‚soweit das Gesetz nichts anderes bestimmt‘. `bewilligung133` rechnet den Anteil deshalb über `liegenschaft238` (`offen`, wo bei der Liegenschaft bewilligt oder ausgeschlossen wäre), anders als `Zwangsverwaltung97.bewilligung97`, das die Gegenstände nicht unterscheidet (dort trägt die Wertung, ob das Objekt dem Verpflichteten gehört, auch den Anteil).
* **Frist nach § 133 Abs 2 Satz 2:** Der Text nennt keine Folge, wenn das Verzeichnis nicht binnen der Frist vorgelegt wird; die Frist ist darum nicht gerechnet, und die Abweisung aus diesem Grund bleibt nach Satz 1 ausgeschlossen (`verzeichnis133`).
* **‚Gerichtsvollzieher‘ (§ 134 Satz 2):** § 102 Abs 1 Satz 2 sagt ‚Vollstreckungsorgan‘; das Modell rechnet beide gleich (`superaedifikat134` über `Wirkung102.vorBewilligung102`). Ob § 134 Satz 3 nur für das Superädifikat ohne hinterlegte Urkunde gilt, ist dieselbe Lesart wie in § 102 (`Wirkung102.Lesart102`, beide gerechnet).
* **Rang nach § 135 und Priorität nach § 138 Abs 1 Satz 2:** Ist die Exekution im Rang des Pfandrechts bewilligt, nimmt das Modell diesen Rang als Zeitpunkt der Priorität (`zeitpunkt138`; **Folgerung** aus dem Wortlaut ‚im Rang dieses Pfandrechts zu bewilligen‘). Den Rang der Anmerkung nach § 335 Abs 3 Satz 3 rechnet das Modell nicht.
* **Adresse (§ 136 Abs 1 Satz 2):** Ob schon die Abweichung von einer der beiden Adressen (Antrag oder Titel) genügt oder die Grundbuchsadresse von der Adresse abweichen muss, an die zugestellt wird, sagt der Text nicht: `Lesart136`, beide gerechnet (`uebersendung136`).
* **Kostenvorschuss (§ 136 Abs 2 Satz 1):** ‚mindestens vierwöchig‘ ist eine Untergrenze: 28 Tage oder mehr; die Länge darüber ist Ermessen. Die Folge eines nicht erlegten Vorschusses nennt § 136 nicht (RS0002844 zu § 140 nennt eine Androhung nach § 200 Z 3; nicht modelliert).
* **Wiederkaufsrecht (§ 136 Abs 2 Satz 2):** Eine Ausübung vor der Zustellung der Verständigung versäumt die Frist nicht (**Folgerung**: der Ausschluss knüpft an das Versäumen). Ob sich das Ende an einem Samstag, Sonntag oder Feiertag verschiebt, sagt der Text nicht. Das Modell rechnet die Frist als materielle (Gestaltungsrecht, Belege in `Fristart78`): Das Ende rückt auf den nächsten Werktag, am Karfreitag bleibt das offen.
* **Zeitpunkt der Anmerkung (§ 138 Abs 2, § 139 Abs 1):** Das Modell setzt ihn dem Zeitpunkt des Einlangens des Ersuchens gleich (Rang, § 29 GBG; beim Superädifikat die Anmerkung im Protokoll), Rechtshandlung und weitere Bewilligung im selben Maß. Im selben Zeitpunkt ist die Reihenfolge nicht bekannt: `offen`.
* **‚im Gang‘ und ‚Anhängigkeit‘ (§ 139 Abs 1 und 2):** Das Modell liest beide als dieselbe Tatsache (das Verfahren ist anhängig, nicht beendet und nicht eingestellt).

## Befunde

* **Grundtyp (`Einleitung133`, `liegenschaft238`):** für §§ 133 bis 158 (Einstellung und Aufschiebung lesen die Anmerkung und den Gegenstand).
* **Bewilligung wie bei der Zwangsverwaltung (`bewilligung133_wie_97`, `bewilligung133_beispiele`):** Ohne Hindernis rechnet § 133 Abs 1 für Liegenschaft, Superädifikat und Baurecht für alle Eingaben wie § 97 Abs 1 ohne Last und ohne Abs 4; beim Anteil über § 238 `offen`, wo dort eine Folge bestünde. Ein vorausgehendes Veräußerungsverbot ohne Zustimmung schließt die Zwangsversteigerung nach der Rechtsprechung aus, die Zwangsverwaltung nicht (`verbot133_gegen_97`).
* **Verzeichnis (`verzeichnis133_beispiele`):** Ohne Verzeichnis ist der Antrag bei Liegenschaft und Superädifikat aus diesem Grund nicht abzuweisen, beim Anteil und Baurecht `offen` (§ 238).
* **Pfandrecht (`urkunde135_wie_97`, `urkunde135_beispiele`, `rang135_beispiele`):** Außer beim Notariatsakt rechnet § 135 erster Halbsatz für alle Eingaben wie § 97 Abs 3; der Rang des Pfandrechts nur auf Antrag und mit Nachweis der Identität.
* **Wiederkauf (`ausschluss136_feiertag`, `ausschluss136_grenzen`):** Verständigung zugestellt am 8. 11. 2026, die Monatsfrist fällt auf den Feiertag 8. 12. und endet am 9. 12.: ohne Ausübung ab 10. 12. ausgeschlossen. Endet sie am Karfreitag, ist es bis zum nächsten Werktag `offen` (`ausschluss136_karfreitag`). Am Tag der Zustellung ist nichts versäumt.
* **Kostenvorschuss (`vorschussfrist136_grenzen`):** Der Auftrag ist mit der Bewilligung zu erteilen (`vorschussauftrag136`); zur Länge der Frist sind 27 Tage zu kurz (`ausgeschlossen`), ab 28 Tagen sagt das Gesetz nichts mehr (‚nicht geregelt‘, `vorschussfrist136`).
* **Späterer Erwerber (`wirkung138_wie_98`, `wirkung138_beispiele`, `wirkung138_superaedifikat`):** Für alle Objekte im öffentlichen Buch wirkt die Anmerkung nach dem Wortlaut wie die der Zwangsverwaltung mit offener Wertung nach § 131 (`Zwangsverwaltung97.wirkung98`); beim Superädifikat `offen`, bei der Zwangsverwaltung `besteht` (§ 102 Abs 3, `Wirkung102.gegenErwerber102`).
* **Priorität (`zeitpunkt138_beispiele`, `vorrang138_wie_104`, `rangvorbehalt138_beispiele`):** Der Vorrang rechnet für alle Gegenstände und Zeitpunkte wie § 104 Abs 1 Satz 2 mit offener Wertung nach § 131, bei Liegenschaft und Superädifikat mit jeder Wertung; ein Rangvorbehalt ohne Gebrauch bis zur Anmerkung bleibt unberücksichtigt, gleicher Zeitpunkt `offen`.
* **Unwirksamkeit (`unwirksam138_ab_anmerkung`, `unwirksam138_beispiele`):** Nach der Anmerkung ist jede nicht ordentliche Rechtshandlung über die Liegenschaft den Gläubigern und dem Ersteher gegenüber unwirksam (für alle Zeitpunkte, nach dem Wortlaut); § 98a knüpft bei der Zwangsverwaltung an die Zustellung, § 138 Abs 2 an die Anmerkung (`unwirksam138_gegen_98a`).
* **Beitritt (`beitritt139_beispiele`, `beitritt139_gegen_103`, `verstaendigung139_beispiele`):** Nach dem Wortlaut tritt bei, wem während der Anhängigkeit bewilligt wird, auch vor der Anmerkung; bei der Zwangsverwaltung erst nach der Anmerkung.
* **Undurchführbarkeit (`undurchfuehrbar137_beispiele`):** § 101 sinngemäß: Auftrag, Abweisung nach fruchtlosem Ablauf (Frist bis zum Feiertag 8. 12. 2026) und Einstellung; bei offener Undurchführbarkeit wird die Einstellung `offen`.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht. Beim Beitritt kommt es auf den Exekutionsantrag des führenden Gläubigers an (§ 502 Abs 5): `beitritt139` prüft das.
* Kodierung wie `Zwangsverwaltung97`: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ausdrücklich verneint (‚nicht abzuweisen‘, ‚bedarf es … nicht‘, ‚steht nicht entgegen‘, ‚nicht mehr‘) = `ausgeschlossen`; Norm schweigt = ‚nicht geregelt‘.
* Tage als `KalenderTag`; Ränge und Zeitpunkte der Anmerkung als Zeitpunkt des Einlangens (Zahl, wie `GBG.Rangordnung`). Der Monat des § 136 Abs 2 Satz 2 nach `Grundlagen.Datum.plusMonate` (gleicher Monatstag, sonst Monatsende), der Tag der Zustellung zählt nicht.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, `-j 1`): 125 Mutanten, 92 gültig, 83 getötet, 9 überlebt, 33 ungültig (Fehler in einer Definition). Alle 9 Überlebenden sind gleichwertig: drei vertauschen die Argumente von `GBG.Rangordnung.gleicherRang` (symmetrisch: `rangvorbehalt138`, `unwirksamNach138`, `beitrittNach139`), drei die Sichten in `beide5b` (symmetrisch: `uebersendung136`, `hinweis137`, `beitritt139`), einer die Wertungen in `Wertung.und` (symmetrisch: `undurchfuehrbar137`, Auftrag), zwei verneinen eine Eingabe, die nur die Rechtsprechung liest, im Aufruf der Wortlautsicht (`hinweis137`, `unwirksam138`). Ein früherer Lauf fand zwei echte Lücken (`urkunde135` beim selbst ausgestellten Notariatsakt, jetzt in `urkunde135_beispiele`) und einen überflüssigen Zweig in `ausschluss136` (Ausübung vor der Zustellung; seither vereinfacht).

Nachlauf (`liegenschaft238` über `Zwangsverwaltung97.liegenschaft131` mit der Wertung `offen`, `anmerkung137` über `Zwangsverwaltung97.anmerkung98` mit derselben Wertung; `liegenschaft238_gegen_zwangsverwaltung` für alle Eingaben, neu `liegenschaft238_beispiele`), `--def` für `liegenschaft238`, `anmerkung137` und `vorrang138`, `-j 1`: 8 Mutanten, 6 gültig, 6 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition).

Nachlauf nach dem Review (`bewilligung133` mit dem Gegenstand, Anteil über `liegenschaft238`; § 136 Abs 2 Satz 1 getrennt in `vorschussauftrag136` und `vorschussfrist136`, diese ab 28 Tagen ‚nicht geregelt‘), `--def` für die drei Definitionen, `-j 1`: 6 Mutanten, 4 gültig, 4 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition); für `bewilligung133` und `vorschussauftrag136` kein gültiger Werkzeug-Mutant. Handmutanten (Kopien unter `~/scratch/eo/tmp-Versteigerung133/hand-fix/`): Anteil ohne § 238, § 238 für alle Gegenstände, Anteil fest `offen`, offene Bewilligung `besteht`, sonst `besteht`, bewilligt ‚nicht geregelt‘: 6 Mutanten, alle getötet (`bewilligung133_wie_97`, `bewilligung133_beispiele`, `bewilligung133_verbot`, `vorschussfrist136_grenzen`).

Übergangsrecht ergänzt (22. Dezember 2026), nur `beitrittNach139`, `beitritt139`: 9 Mutanten, 6 gültig, 4 getötet, 2 überlebt, 3 ungültig. Überlebende gleichwertig (vertauschte Argumente von `gleicherRang` und `beide5b`). Ein Handmutant am Stichtag: getötet.

## Nicht modelliert

Nicht abgebildet sind die Folgen eines nicht vorgelegten Verzeichnisses und eines nicht erlegten Kostenvorschusses, der Parteiwechsel auf den Erwerber (RS0114377), die Rechte des Erstehers gegen Mieter (RS0008346, RS0002700), der Rang der Anmerkung nach § 335 Abs 3 Satz 3 und das Verhalten des Buchgerichts bei einem Hindernis (RS0002868).

* @nicht-modelliert p139/t1/satz1: Überschrift ‚Beitritt‘ des § 139, kein Normsatz und keine Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 133, 134, 135, 135a, 136, 137, 138, 139 EO, OGH RS0002625, RS0001570, RS0125447, RS0126911, RS0002779, RS0002784 | `beitritt139_stichtag`, `bewilligung133_wie_97`, `bewilligung133_beispiele`, `verbot133_gegen_97`, `ausschluss136_feiertag`, `wirkung138_wie_98`, `vorrang138_wie_104`, `liegenschaft238_gegen_zwangsverwaltung`, `unwirksam138_ab_anmerkung`, `beitritt139_gegen_103`

namespace AustrianLawLean.EO.Versteigerung133

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Antraege50 (Anstoss54 Titel54 Urkunde54)
open AustrianLawLean.EO.Exekutionstitel1 (Ort2)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97 Last97 Einleitung97 buecherlich97 spaetererErwerber97)

/-! ## Gemeinsamer Grundtyp (§§ 133 bis 158) -/

/-- Die bewilligte Zwangsversteigerung, soweit §§ 133 bis 158 an sie anknüpfen: das Exekutionsobjekt (`Zwangsverwaltung97.Gegenstand97`), der Tag der Bewilligung, der Tag der Zustellung der Bewilligung an den Verpflichteten (noch nicht zugestellt: `none`) und der Zeitpunkt der Anmerkung der Einleitung des Versteigerungsverfahrens: beim Objekt im öffentlichen Buch der Zeitpunkt, in dem das Ersuchen um die bücherliche Anmerkung beim Buchgericht eingelangt ist (§ 137 Abs 1, § 29 GBG, wie `GBG.Rangordnung`), beim Superädifikat der Zeitpunkt der Anmerkung im Protokoll über die pfandweise Beschreibung (§ 137 Abs 2); noch nicht angemerkt: `none`. Je betreibender Gläubiger eine Einleitung (der Beitritt hat seine eigene Anmerkung). Gemeinsamer Typ für §§ 133 bis 158; Tatsachen, keine Voreinstellungen. -/
structure Einleitung133 where
  /-- Das Exekutionsobjekt. -/
  gegenstand : Gegenstand97
  /-- Der Tag der Bewilligung. -/
  bewilligung : KalenderTag
  /-- Der Tag der Zustellung der Bewilligung an den Verpflichteten. -/
  zustellungVerpflichteter : Option KalenderTag
  /-- Der Zeitpunkt der Anmerkung der Einleitung (bücherlich oder im Protokoll). -/
  anmerkung : Option Nat
  deriving DecidableEq, Repr

/-- Sind die Tage der Einleitung möglich? Eine Zustellung der Bewilligung vor dem Tag der Bewilligung ist unmöglich.
    * Keine Stelle des Gesetzes; Baustein für unmögliche Eingaben. -/
def Einleitung133.moeglich (e : Einleitung133) : Bool :=
  match e.zustellungVerpflichteter with
  | some z => decide (e.bewilligung.val.toTag ≤ z.val.toTag)
  | none => true

/-- Dieselben Tatsachen in der Form der Zwangsverwaltung (`Zwangsverwaltung97.Einleitung97`), damit die gleich lautenden Bestimmungen über deren Funktionen rechnen: die Anmerkung nur beim Objekt im öffentlichen Buch (beim Superädifikat führt `Einleitung97` die Anmerkung im Protokoll nicht).
    * Keine Stelle des Gesetzes; Baustein für § 138 (`Wirkung102.zeitpunkt104`, `Zwangsverwaltung97.wirkung98`). -/
def Einleitung133.alsZwangsverwaltung (e : Einleitung133) : Einleitung97 :=
  { gegenstand := e.gegenstand, bewilligung := e.bewilligung, zustellungVerpflichteter := e.zustellungVerpflichteter,
    anmerkung := if buecherlich97 e.gegenstand then e.anmerkung else none }

/-- **§ 238 (Verweis):** Der Ausgang einer Bestimmung, die nur die Liegenschaft nennt, für den Gegenstand. Bei der Liegenschaft der Ausgang selbst. Beim Anteil, beim Superädifikat und beim Baurecht gilt die Bestimmung nach § 238, ‚soweit das Gesetz nichts anderes bestimmt‘; ob das Wort ‚Liegenschaft‘ anderes bestimmt, sagt der Text nicht (offene Wertung). § 238 ist wie § 131 gebaut; das Modell rechnet ihn über die gemeinsame Rechnung `Zwangsverwaltung97.liegenschaft131` (für alle Eingaben wie `Einstellung128.verweis131`) mit der Wertung `offen` (Begründung im Kopf, Wortlautfrage ‚Liegenschaft‘ und § 238): `offen`, außer die Bestimmung sagt auch bei der Liegenschaft nichts. Wo ein Satz das Superädifikat selbst nennt, ruft das Modell den Verweis für das Superädifikat nicht auf.
    * Keine Stelle der §§ 133 bis 139; Verweisfunktion für § 238. -/
def liegenschaft238 (g : Gegenstand97) (fuerLiegenschaft : Ausgang) : Ausgang :=
  Zwangsverwaltung97.liegenschaft131 .offen g fuerLiegenschaft

/-! ## Bewilligung (§ 133) -/

/-- Art eines Veräußerungs- und Belastungsverbots (OGH RS0002537, RS0002534). -/
inductive ArtVerbot133 where
  /-- Ein rechtsgeschäftlich begründetes Verbot. -/
  | rechtsgeschaeftlich
  /-- Ein gesetzliches oder durch Bescheid eingeräumtes Verbot; sein Umfang folgt aus seinem Gesetz. -/
  | gesetzlich
  deriving DecidableEq, Repr

/-- **§ 133 Abs 1 mit der Rechtsprechung (je Sicht):** Hindert die bücherliche Last die Zwangsversteigerung? Nach dem **Wortlaut** sagt § 133 zu keiner Last etwas (‚nicht geregelt‘). Nach der **Rechtsprechung** hindert ein einverleibtes, dem Pfand- oder Befriedigungsrecht des betreibenden Gläubigers vorausgehendes Veräußerungsverbot (Rang des Verbots vor dem Rang des Gläubigers, `GBG.Rangordnung.geht_vor`), soferne nicht der Verbotsberechtigte zustimmt (OGH RS0002625, RS0002537): beim rechtsgeschäftlichen Verbot ohne Zustimmung `ausgeschlossen`, mit Zustimmung ‚nicht geregelt‘, offen `offen`; beim gesetzlichen folgt der Umfang aus seinem Gesetz (RS0002534): ohne Zustimmung `offen`. Ein nachgehendes Verbot, die Substitution und die Gütergemeinschaft: kein gelesener Rechtssatz zur Zwangsversteigerung (‚nicht geregelt‘).
    * @key p133/abs1 -/
def hindernisNach133 (s : Sicht5b) (l : Last97) (art : ArtVerbot133) (rangVerbot rangGlaeubiger : Nat) (zustimmung : Wertung) :
    Ausgang :=
  match s, l with
  | .rechtsprechung, .veraeusserungsBelastungsverbot =>
    if !GBG.Rangordnung.geht_vor rangVerbot rangGlaeubiger then .nichtGeregelt
    else match art with
      | .rechtsgeschaeftlich => ausschlussWenn (Wertung.nicht zustimmung)
      | .gesetzlich => if zustimmung = .ja then .nichtGeregelt else .offen
  | _, _ => .nichtGeregelt

/-- **§ 133 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p133/abs1 -/
def hindernis133 (l : Last97) (art : ArtVerbot133) (rangVerbot rangGlaeubiger : Nat) (zustimmung : Wertung) : Ausgang :=
  beide5b (hindernisNach133 .wortlaut l art rangVerbot rangGlaeubiger zustimmung)
    (hindernisNach133 .rechtsprechung l art rangVerbot rangGlaeubiger zustimmung)

/-- **§ 133 Abs 1:** Kann die Zwangsversteigerung bewilligt werden? Der Wortlaut gleicht § 97 Abs 1; das Modell rechnet über `Zwangsverwaltung97.bewilligung97` ohne Last: der Anstoß nach `Antraege50.bewilligungAuf54` (anderer Anstoß `offen` wie dort), dann die Befugnis bei vollstreckbarer Geldforderung und einem Objekt des Verpflichteten (je eine Wertung): `besteht`. Das Hindernis (etwa `hindernis133`) steht an der Stelle des § 97 Abs 4: `ausgeschlossen` schließt aus, `offen` macht eine bestehende Befugnis `offen`. Liegenschaft, Superädifikat und Baurecht nennt Abs 1 selbst; den Anteil nennt er nicht, für ihn gilt Abs 1 über § 238 (`liegenschaft238`: `offen`, wo bei der Liegenschaft etwas gilt).
    * @key p133/abs1 -/
def bewilligung133 (g : Gegenstand97) (a : Anstoss54) (vollstreckbareGeldforderung objektDesVerpflichteten : Wertung) (hindernis : Ausgang) :
    Ausgang :=
  let x := Zwangsverwaltung97.bewilligung97 .wortlaut a vollstreckbareGeldforderung objektDesVerpflichteten .keine hindernis
  match g with
  | .anteil _ => liegenschaft238 g x
  | _ => x

/-- Was das Gericht wegen eines fehlenden Verzeichnisses tun könnte (§ 133 Abs 2). -/
inductive Schritt133 where
  /-- Den Exekutionsantrag aus diesem Grund abweisen (Satz 1). -/
  | abweisung
  /-- Den Gläubiger auffordern, binnen einer Frist das Verzeichnis vorzulegen (Satz 2). -/
  | aufforderung
  deriving DecidableEq, Repr

/-- **§ 133 Abs 2 Satz 1 und 2:** Ist dem Antrag das Verzeichnis der Buchberechtigten und ihrer Adressen nicht angeschlossen (Tatsache), ‚so ist der Exekutionsantrag aus diesem Grund nicht abzuweisen‘ (`ausgeschlossen`) und das Gericht ‚kann‘ den Gläubiger auffordern (Befugnis: `besteht`). Satz 1 nennt Liegenschaft und Superädifikat; beim Anteil und beim Baurecht über § 238 (`liegenschaft238`: `offen`). Ist das Verzeichnis angeschlossen, sagt Abs 2 nichts. Eine Folge der versäumten Frist nennt Satz 2 nicht; die Abweisung aus diesem Grund bleibt ausgeschlossen.
    * @key p133/abs2/satz1
    * @key p133/abs2/satz2 -/
def verzeichnis133 (g : Gegenstand97) (angeschlossen : Bool) : Schritt133 → Ausgang
  | .abweisung => if angeschlossen then .nichtGeregelt else if g = .superaedifikat then .ausgeschlossen else liegenschaft238 g .ausgeschlossen
  | .aufforderung => if angeschlossen then .nichtGeregelt else if g = .superaedifikat then .besteht else liegenschaft238 g .besteht

/-! ## Superädifikat (§ 134) -/

/-- Was beim Superädifikat vor und nach der Bewilligung zu geschehen hat (§ 134). -/
inductive Schritt134 where
  /-- Der Gläubiger behauptet Eigentum oder Besitz des Verpflichteten und macht sie durch Urkunden glaubhaft (Satz 1). -/
  | behauptung
  /-- Erhebungen des Gerichtsvollziehers und Einvernahme des Verpflichteten (Satz 2). -/
  | erhebungen
  /-- Die pfandweise Beschreibung von Amts wegen nach der Bewilligung (Satz 3). -/
  | beschreibung
  deriving DecidableEq, Repr

/-- **§ 134 Satz 1 bis 3:** Ist der Schritt geboten? Der Wortlaut gleicht § 102 Abs 1 (‚Gerichtsvollzieher‘ statt ‚Vollstreckungsorgan‘); das Modell rechnet Satz 1 und 2 über `Wirkung102.vorBewilligung102` (nur beim Superädifikat ohne hinterlegte Urkunde; Erhebungen, wenn die urkundliche Bescheinigung fehlt, Wertung) und Satz 3 über `Wirkung102.beschreibung102` (nach der Bewilligung, Tatsache; bei hinterlegter Urkunde nach den beiden Lesarten des § 102 `offen`).
    * @key p134/t1/satz1
    * @key p134/t1/satz2
    * @key p134/t1/satz3 -/
def superaedifikat134 (g : Gegenstand97) (urkundeHinterlegt : Bool) (urkundlichBescheinigt : Wertung) (bewilligt : Bool) :
    Schritt134 → Ausgang
  | .behauptung => Wirkung102.vorBewilligung102 g urkundeHinterlegt urkundlichBescheinigt .behauptungDesGlaeubigers
  | .erhebungen => Wirkung102.vorBewilligung102 g urkundeHinterlegt urkundlichBescheinigt .erhebungen
  | .beschreibung => Wirkung102.beschreibung102 g urkundeHinterlegt bewilligt

/-! ## Betreibender Gläubiger mit Pfandrecht (§§ 135 und 135a) -/

/-- **§ 135 erster Halbsatz mit § 54 Abs 3:** Ist die Urkunde dem Antrag anzuschließen? Der Wortlaut gleicht § 97 Abs 3; das Modell rechnet über `Zwangsverwaltung97.urkunde97` (Pfandrecht an der Liegenschaft rechtskräftig begründet: die Ausfertigung ‚bedarf es … nicht‘, bei einem anderen Objekt `offen`). OGH RS0002750 (1969, frühere Gliederung) wendet die Regel nicht auf vollstreckbare Notariatsakte an; er ist keine gleichrangige Sicht: Wo § 135 beim Notariatsakt eine Urkunde erließe, die § 54 Abs 3 verlangt, gibt das Modell `offen`.
    * @key p135/t1 -/
def urkunde135 (g : Gegenstand97) (pfandrechtRechtskraeftig : Bool) (o : Ort2) (t : Titel54) (selbstAusgestellt inhaltAufgenommen : Bool)
    (u : Urkunde54) : Ausgang :=
  let r := Zwangsverwaltung97.urkunde97 g pfandrechtRechtskraeftig o t selbstAusgestellt inhaltAufgenommen u
  match t with
  | .akt (.notariatsakt _) =>
    if r = .ausgeschlossen ∧ Antraege50.urkunde54 o t selbstAusgestellt inhaltAufgenommen u ≠ .ausgeschlossen then .offen else r
  | _ => r

/-- **§ 135 zweiter Halbsatz:** Ist die Exekution im Rang des Pfandrechts zu bewilligen? Ist für die Forderung ein Pfandrecht rechtskräftig begründet und beantragt der Gläubiger den Rang (Tatsachen), ‚ist‘ sie im Rang zu bewilligen, ‚wenn‘ er die Identität der Forderung nachweist (Wertung: `folgeWenn`). Ohne Pfandrecht oder ohne Antrag sagt der Halbsatz nichts. ‚Pfandrecht an der Liegenschaft‘: beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`liegenschaft238`).
    * @key p135/t1 -/
def rang135 (g : Gegenstand97) (pfandrechtRechtskraeftig beantragt : Bool) (identitaetNachgewiesen : Wertung) : Ausgang :=
  if pfandrechtRechtskraeftig && beantragt then liegenschaft238 g (folgeWenn identitaetNachgewiesen) else .nichtGeregelt

/-- **§ 135a:** Steht der Zwangsversteigerung entgegen, dass der Verpflichtete nicht als Eigentümer eingetragen ist? Der Wortlaut gleicht § 98 Abs 4 Satz 1 (‚nach § 335‘ statt ‚nach § 335 Abs. 1‘); das Modell rechnet über `Zwangsverwaltung97.eigentum98`: nicht eingetragen und die Exekutionsbewilligung nach § 335 angemerkt (Tatsachen): ‚steht nicht entgegen‘ (`ausgeschlossen`), beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`liegenschaft238`). OGH RS0120626 (zu § 328 in früherer Fassung, keine gleichrangige Sicht) verlangt bei der dem Verwalter übergebenen Liegenschaft keine Eintragung und keine Anmerkung: Wo er greifen könnte (nicht eingetragen, nicht angemerkt, übergeben), gibt das Modell `offen`.
    * @key p135a/t1 -/
def eigentum135a (g : Gegenstand97) (eingetragen angemerkt335 uebergeben : Bool) : Ausgang :=
  let w := liegenschaft238 g (Zwangsverwaltung97.eigentum98 eingetragen angemerkt335)
  if w = .nichtGeregelt ∧ !eingetragen ∧ uebergeben then .offen else w

/-! ## Zustellungen (§ 136) -/

/-- Wem die Bewilligung zuzustellen sein könnte (§ 136 Abs 1 Satz 1). -/
inductive Empfaenger136 where
  /-- Der betreibende Gläubiger. -/
  | glaeubiger
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Eine Person, für die auf der Liegenschaft ein Wiederkaufsrecht einverleibt ist. -/
  | wiederkaufsberechtigter
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 136 Abs 1 Satz 1:** Ist die Bewilligung dem Empfänger zuzustellen? Betreibender Gläubiger und Verpflichteter: `besteht`; wer ein auf der Liegenschaft einverleibtes Wiederkaufsrecht hat: `besteht`, beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`liegenschaft238`). Andere: Satz 1 sagt nichts.
    * @key p136/abs1/satz1 -/
def zustellung136 (g : Gegenstand97) : Empfaenger136 → Ausgang
  | .glaeubiger => .besteht
  | .verpflichteter => .besteht
  | .wiederkaufsberechtigter => liegenschaft238 g .besteht
  | .sonstiger => .nichtGeregelt

/-- Wann die Grundbuchsadresse ‚abweicht‘ (§ 136 Abs 1 Satz 2; Lesart, keine Voreinstellung). -/
inductive Lesart136 where
  /-- Schon die Abweichung von einer der beiden Adressen (im Antrag oder im Titel) genügt. -/
  | eineAdresse
  /-- Die Grundbuchsadresse muss von beiden angegebenen Adressen abweichen. -/
  | beideAdressen
  deriving DecidableEq, Repr

/-- **§ 136 Abs 1 Satz 2 (je Lesart):** Ist die Bewilligung auch an die Grundbuchsadresse zu übersenden? Adressen als Nummern; die Adresse im Titel kann fehlen (`none`, dann weicht sie nicht ab). Weicht die Grundbuchsadresse ab: `besteht`; sonst sagt Satz 2 nichts. Ohne Grundbuch (Superädifikat, `Zwangsverwaltung97.buecherlich97`) sagt Satz 2 nichts.
    * @key p136/abs1/satz2 -/
def uebersendungNach136 (l : Lesart136) (g : Gegenstand97) (grundbuch antrag : Nat) (titel : Option Nat) : Ausgang :=
  let vonAntrag := grundbuch != antrag
  let vonTitel : Bool := match titel with
    | some t => grundbuch != t
    | none => false
  let ab : Bool := match l with
    | .eineAdresse => vonAntrag || vonTitel
    | .beideAdressen => vonAntrag && (vonTitel || titel.isNone)
  if buecherlich97 g && ab then .besteht else .nichtGeregelt

/-- **§ 136 Abs 1 Satz 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p136/abs1/satz2 -/
def uebersendung136 (g : Gegenstand97) (grundbuch antrag : Nat) (titel : Option Nat) : Ausgang :=
  beide5b (uebersendungNach136 .eineAdresse g grundbuch antrag titel) (uebersendungNach136 .beideAdressen g grundbuch antrag titel)

/-- **§ 136 Abs 2 Satz 1 (Auftrag):** Ist dem betreibenden Gläubiger der Erlag eines Kostenvorschusses aufzutragen? ‚zugleich‘ mit der Bewilligung (Ausgang der Bewilligung, etwa `bewilligung133`): wird bewilligt, `besteht`; ist die Bewilligung `offen`, `offen`; sonst sagt Satz 1 nichts. Die Länge der Frist prüft `vorschussfrist136`.
    * @key p136/abs2/satz1 -/
def vorschussauftrag136 (bewilligung : Ausgang) : Ausgang :=
  match bewilligung with
  | .besteht => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-- **§ 136 Abs 2 Satz 1 (Länge der Frist):** Steht die Länge der Frist (in Tagen) dem Auftrag entgegen? ‚binnen einer mindestens vierwöchigen Frist‘: weniger als 28 Tage `ausgeschlossen`; 28 Tage oder mehr sind zulässig, darüber sagt das Gesetz nichts (‚nicht geregelt‘, die Länge ist Ermessen). Ob der Auftrag zu erteilen ist, rechnet `vorschussauftrag136`. Ende und Säumnis der Frist rechnen wie `Saeumnis55a.fristEnde56` (§ 146 Abs 2, `EO.Schaetzung140`).
    * @key p136/abs2/satz1 -/
def vorschussfrist136 (tage : Nat) : Ausgang :=
  if 28 ≤ tage then .nichtGeregelt else .ausgeschlossen

/-- **§ 136 Abs 2 Satz 2 (Fristende):** Ende der Frist der Wiederkaufsberechtigten, ‚innerhalb eines Monats nach Zustellung dieser Verständigung‘ (Monat nach `Grundlagen.Datum.plusMonate`); das Wiederkaufsrecht ist ein Gestaltungsrecht, seine Frist eine materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen.
    * @key p136/abs2/satz2 -/
def wiederkaufsfristEnde136 (k : Fristkalender) (zustellung : KalenderTag) : Ende :=
  Fristart78.ende78 .materiell k (Datum.plusMonate zustellung.val 1).toTag

/-- **§ 136 Abs 2 Satz 2:** Ist der Wiederkaufsberechtigte am Tag mit seinem Recht ausgeschlossen? Die Verständigung mit dem Hinweis auf die Frist (Tag ihrer Zustellung; keine: `none`, dann sagt Satz 2 nichts); ‚bei sonstigem Ausschluss‘: Hat er sein Recht bis zum Ende (`wiederkaufsfristEnde136`) nicht ausgeübt (Tag der Ausübung, keine: `none`; eine Ausübung nach dem Ende macht die Frist nicht gewahrt, eine vor der Zustellung versäumt sie nicht), `besteht` der Ausschluss; vor dem Ablauf sagt der Satz nichts, am offenen Ende `offen`.
    * @key p136/abs2/satz2 -/
def ausschluss136 (k : Fristkalender) (zustellung ausgeuebt : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  match zustellung with
  | none => .nichtGeregelt
  | some z =>
    let ende := wiederkaufsfristEnde136 k z
    let bis : Nat := match ausgeuebt with
      | some a => min a.val.toTag tag.val.toTag
      | none => tag.val.toTag
    folgeWenn (Wertung.nicht (ende.rechtzeitig bis))

/-! ## Anmerkung (§ 137) -/

/-- Was das Gericht zur Anmerkung zu tun hat (§ 137 Abs 1 und 2). -/
inductive Schritt137 where
  /-- Die bücherliche Anmerkung von Amts wegen anordnen (Abs 1 Satz 1). -/
  | anordnung
  /-- Das Grundbuchsgericht um die Anmerkung ersuchen (Abs 1 Satz 2). -/
  | ersuchen
  /-- Die Versteigerung im Protokoll über die pfandweise Beschreibung anmerken (Abs 2). -/
  | protokoll
  deriving DecidableEq, Repr

/-- **§ 137 Abs 1 Satz 1 und 2, Abs 2:** Ist der Schritt geboten? Abs 1 gleicht § 98 Abs 1 Satz 1 und 2; das Modell rechnet über `Zwangsverwaltung97.anmerkung98` mit der Wertung des § 238 (`offen`, wie `liegenschaft238`) und `Zwangsverwaltung97.ersuchenAnmerkung98` (Gerichte als Nummern ihrer Sprengel) mit dem Wort ‚Liegenschaft‘ über § 238 (`liegenschaft238`: beim Anteil und Baurecht `offen`; das Superädifikat steht nicht im öffentlichen Buch). Abs 2: beim Superädifikat die Anmerkung im Protokoll `besteht`; sonst sagt Abs 2 nichts.
    * @key p137/abs1/satz1
    * @key p137/abs1/satz2
    * @key p137/abs2 -/
def anmerkung137 (g : Gegenstand97) (bewilligungsgericht grundbuchsgericht : Nat) : Schritt137 → Ausgang
  | .anordnung => Zwangsverwaltung97.anmerkung98 .offen g
  | .ersuchen => liegenschaft238 g (Zwangsverwaltung97.ersuchenAnmerkung98 g bewilligungsgericht grundbuchsgericht)
  | .protokoll => if g = .superaedifikat then .besteht else .nichtGeregelt

/-- **§ 137 Abs 1 Satz 1:** Die fehlenden Angaben der angeordneten Anmerkung: der betreibende Gläubiger und die betriebene Forderung (Tatsachen je Angabe; Typ `Zwangsverwaltung97.Angabe98`). Eine Rechtsfolge fehlender Angaben nennt § 137 nicht.
    * @key p137/abs1/satz1 -/
def fehlend137 (glaeubigerAngegeben forderungAngegeben : Bool) : List Zwangsverwaltung97.Angabe98 :=
  (if glaeubigerAngegeben then [] else [.glaeubiger]) ++ (if forderungAngegeben then [] else [.forderung])

/-- **§ 137 Abs 1 Satz 3 (je Sicht):** Ist in der Anmerkung auf die pfandrechtliche Sicherstellung hinzuweisen? Wurde die Versteigerung für eine schon pfandrechtlich sichergestellte Forderung bewilligt (Tatsache), nach dem **Wortlaut** `besteht`; nach der **Rechtsprechung** eröffnet Satz 3 dem Gläubiger die Möglichkeit, darauf hinzuweisen, und er trägt die Nachteile, wenn er es nicht tut (OGH RS0001570): `besteht`, wenn er hingewiesen hat (Tatsache), sonst ‚nicht geregelt‘. Ohne Sicherstellung sagt Satz 3 nichts.
    * @key p137/abs1/satz3 -/
def hinweisNach137 (s : Sicht5b) (sichergestellt glaeubigerHingewiesen : Bool) : Ausgang :=
  if !sichergestellt then .nichtGeregelt
  else match s with
    | .wortlaut => .besteht
    | .rechtsprechung => if glaeubigerHingewiesen then .besteht else .nichtGeregelt

/-- **§ 137 Abs 1 Satz 3 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p137/abs1/satz3 -/
def hinweis137 (sichergestellt glaeubigerHingewiesen : Bool) : Ausgang :=
  beide5b (hinweisNach137 .wortlaut sichergestellt glaeubigerHingewiesen) (hinweisNach137 .rechtsprechung sichergestellt glaeubigerHingewiesen)

/-- Welche Folge des § 101 gefragt ist (§ 137 Abs 3). -/
inductive Folge137 where
  /-- Der Auftrag, die Beseitigung des Hindernisses darzutun (§ 101 Satz 1). -/
  | auftrag
  /-- Die Abweisung des Exekutionsantrags nach fruchtlosem Ablauf (§ 101 Satz 2). -/
  | abweisung
  /-- Die Einstellung, wenn sich das Hindernis erst aus dem Grundbuchsstand des Vollzugsgerichts ergibt (§ 101 Satz 3). -/
  | einstellung
  deriving DecidableEq, Repr

/-- **§ 137 Abs 3 mit § 101 (sinngemäß):** Ist das Versteigerungsverfahren ‚nach dem Grundbuchsstand undurchführbar‘ (Wertung), gilt § 101 mit allen drei Sätzen: der Auftrag über `Bestellung99.auftrag101`, die Abweisung nach fruchtlosem Ablauf über `Bestellung99.abweisung101`, die Einstellung über `Bestellung99.einstellung101` (Gerichte nach `Zustaendigkeit5b.Gerichte`, Gericht des Antrags, Beseitigbarkeit als Wertung, Zustellung des Auftrags, Länge der Frist in Tagen, Tag des Dartuns, Tag der Frage; Frist von null Tagen oder Dartun vor der Zustellung: `none`). Bei der Einstellung setzt § 101 Satz 3 das Hindernis voraus: nicht undurchführbar ‚nicht geregelt‘, offen `offen`, wo § 101 einstellte. Auftrag und Abweisung lesen die Undurchführbarkeit schon in § 101 Satz 1.
    * @key p137/abs3 -/
def undurchfuehrbar137 (gerichte : Zustaendigkeit5b.Gerichte) (antragBei : Nat) (undurchfuehrbar beseitigbar : Wertung)
    (erstAusVollzugsstand : Bool) (k : Fristkalender) (zustellung : KalenderTag) (tage : Nat) (dargetan : Option KalenderTag)
    (tag : KalenderTag) : Folge137 → Option Ausgang
  | .auftrag => some (Bestellung99.auftrag101 gerichte antragBei undurchfuehrbar beseitigbar)
  | .abweisung => Bestellung99.abweisung101 gerichte antragBei undurchfuehrbar beseitigbar k zustellung tage dargetan tag
  | .einstellung =>
    let e := Bestellung99.einstellung101 erstAusVollzugsstand beseitigbar k zustellung tage dargetan tag
    match undurchfuehrbar with
    | .ja => e
    | .nein => e.map fun _ => .nichtGeregelt
    | .offen => e.map fun x => if x = .nichtGeregelt then .nichtGeregelt else .offen

/-! ## Wirkung der Anmerkung (§ 138) -/

/-- **§ 138 Abs 1 Satz 1, erste Folge (je Sicht):** Kann die bewilligte Versteigerung gegen den Erwerber durchgeführt werden? Nach dem **Wortlaut** ‚gegen jeden späteren Erwerber der Liegenschaft‘: angemerkt und der Erwerber im Rang nach der Anmerkung (`Zwangsverwaltung97.spaetererErwerber97`, mit einer für die Veräußerung angemerkten Rangordnung, keine: `none`): `besteht`. Nach der **Rechtsprechung** auch dann, wenn ein Pfandrecht für die betriebene Forderung (sein Rang, keines: `none`) dem Rang des Erwerbers vorgeht (OGH RS0125447, Erwerber im Rang einer Rangordnung). Für Anteil, Baurecht und Superädifikat über § 238 (`liegenschaft238`: `offen`). Zu früheren Erwerbern sagt Satz 1 nichts.
    * @key p138/abs1/satz1 -/
def wirkungNach138 (s : Sicht5b) (e : Einleitung133) (rangordnung : Option GBG.Rangordnung.Anmerkung) (erwerbEingelangt : Nat)
    (pfandrecht : Option Nat) : Ausgang :=
  let nachAnmerkung : Bool := match e.anmerkung with
    | some r => spaetererErwerber97 r rangordnung erwerbEingelangt
    | none => false
  let nachPfandrecht : Bool := match s, pfandrecht with
    | .rechtsprechung, some p => spaetererErwerber97 p rangordnung erwerbEingelangt
    | _, _ => false
  liegenschaft238 e.gegenstand (if nachAnmerkung || nachPfandrecht then .besteht else .nichtGeregelt)

/-- **§ 138 Abs 1 Satz 1, erste Folge (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p138/abs1/satz1 -/
def wirkung138 (e : Einleitung133) (rangordnung : Option GBG.Rangordnung.Anmerkung) (erwerbEingelangt : Nat) (pfandrecht : Option Nat) :
    Ausgang :=
  beide5b (wirkungNach138 .wortlaut e rangordnung erwerbEingelangt pfandrecht)
    (wirkungNach138 .rechtsprechung e rangordnung erwerbEingelangt pfandrecht)

/-- **§ 138 Abs 1 Satz 2 und 3 mit § 135:** Der für die Priorität des Befriedigungsrechts maßgebende Zeitpunkt. Satz 2 und 3 gleichen § 104 Abs 1 Satz 1 und Abs 2; das Modell rechnet über `Wirkung102.zeitpunkt104`: beim Superädifikat die Anmerkung im Protokoll, sonst, wenn das Buchgericht selbst zur Bewilligung berufen war (Tatsache), die Anbringung des Antrags, sonst das Einlangen des Ersuchens um die Anmerkung. Wurde die Exekution nach § 135 im Rang eines Pfandrechts bewilligt (sein Rang, sonst `none`), gilt dieser Rang (**Folgerung** aus ‚im Rang dieses Pfandrechts zu bewilligen‘). Fehlt der Zeitpunkt: `none`.
    * @key p138/abs1/satz2
    * @key p138/abs1/satz3 -/
def zeitpunkt138 (e : Einleitung133) (buchgerichtBewilligt : Bool) (antragAngebracht : Nat) (imRang135 : Option Nat) : Option Nat :=
  match imRang135 with
  | some p => some p
  | none => Wirkung102.zeitpunkt104 e.alsZwangsverwaltung e.anmerkung buchgerichtBewilligt antragAngebracht

/-- Wem gegenüber der betreibende Gläubiger aus dem Erlös vorgehen kann (§ 138 Abs 1 Satz 1). -/
inductive Person138 where
  /-- Wer bücherliche Rechte an der Liegenschaft erwirbt. -/
  | buecherlichesRecht
  /-- Wer die Versteigerung der Liegenschaft erwirkt (auch durch Beitritt). -/
  | versteigerung
  /-- Jemand anderer. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 138 Abs 1 Satz 1, zweite Folge:** Geht der betreibende Gläubiger mit seiner Forderung samt Nebengebühren aus dem Versteigerungserlös der Person vor? Ist sein Zeitpunkt (`zeitpunkt138`) früher als der, in dem die Person ‚erst später‘ bücherliche Rechte erwirbt oder die Versteigerung erwirkt (`GBG.Rangordnung.geht_vor`): `besteht`; sonst und für andere Personen sagt Satz 1 nichts. ‚an der Liegenschaft‘: beim Superädifikat setzt Satz 3 den Vorrang voraus (wie bei der Liegenschaft); beim Anteil und beim Baurecht über § 238 (`liegenschaft238`).
    * @key p138/abs1/satz1 -/
def vorrang138 (g : Gegenstand97) (eigen : Option Nat) (p : Person138) (anderer : Nat) : Ausgang :=
  let x : Ausgang := match eigen, p with
    | _, .sonstige => .nichtGeregelt
    | none, _ => .nichtGeregelt
    | some z, _ => if GBG.Rangordnung.geht_vor z anderer then .besteht else .nichtGeregelt
  if g = .superaedifikat then x else liegenschaft238 g x

/-- **§ 138 Abs 1 Satz 4:** Bleibt ein Rangvorbehalt nach § 58 GBG unberücksichtigt? Hat der Eigentümer vom Vorbehalt (Zeitpunkt des Gebrauchs, keiner: `none`) bis zur Anmerkung der Einleitung keinen Gebrauch gemacht: `besteht`; früherer Gebrauch: ‚nicht geregelt‘; im selben Zeitpunkt wie die Anmerkung `offen`. Ohne Anmerkung und beim Superädifikat (kein Grundbuch, kein § 58 GBG) sagt Satz 4 nichts.
    * @key p138/abs1/satz4 -/
def rangvorbehalt138 (e : Einleitung133) (gebrauch : Option Nat) : Ausgang :=
  if !buecherlich97 e.gegenstand then .nichtGeregelt
  else match e.anmerkung, gebrauch with
    | none, _ => .nichtGeregelt
    | some _, none => .besteht
    | some a, some u =>
      if GBG.Rangordnung.geht_vor u a then .nichtGeregelt
      else if GBG.Rangordnung.gleicherRang u a then .offen
      else .besteht

/-- Wem gegenüber eine Rechtshandlung unwirksam sein könnte (§ 138 Abs 2). -/
inductive Gegenueber138 where
  /-- Den Gläubigern. -/
  | glaeubiger
  /-- Dem Ersteher. -/
  | ersteher
  /-- Einem anderen. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 138 Abs 2 (je Sicht):** Ist die Rechtshandlung des Verpflichteten (Zeitpunkt im Maß der Anmerkung) der Person gegenüber unwirksam? ‚Ab dem Zeitpunkt der Anmerkung‘: nach der Anmerkung `besteht`, wenn die Handlung die Liegenschaft oder ihr Zubehör betrifft (Tatsache) und nicht zur ordentlichen Verwaltung gehört (Wertung), gegenüber den Gläubigern und dem Ersteher; im selben Zeitpunkt `offen`, außer Abs 2 greift ohnehin nicht; vorher, ohne Anmerkung und gegenüber anderen sagt Abs 2 nichts. Nach der **Rechtsprechung** wird die Rechtshandlung mit der Einstellung der gesamten Exekution (Tatsache) voll wirksam (OGH RS0126911): dann `ausgeschlossen`; der **Wortlaut** liest die Einstellung nicht. Für Anteil, Baurecht und Superädifikat über § 238 (`liegenschaft238`).
    * @key p138/abs2 -/
def unwirksamNach138 (s : Sicht5b) (e : Einleitung133) (handlung : Nat) (p : Gegenueber138) (betrifftLiegenschaftOderZubehoer : Bool)
    (ordentlicheVerwaltung : Wertung) (gesamtEingestellt : Bool) : Ausgang :=
  let x : Ausgang := match e.anmerkung with
    | none => .nichtGeregelt
    | some a =>
      if p = .anderer || !betrifftLiegenschaftOderZubehoer then .nichtGeregelt
      else
        let w := folgeWenn (Wertung.nicht ordentlicheVerwaltung)
        if GBG.Rangordnung.geht_vor a handlung then w
        else if GBG.Rangordnung.gleicherRang a handlung then (if w = .nichtGeregelt then .nichtGeregelt else .offen)
        else .nichtGeregelt
  let y : Ausgang := if s = .rechtsprechung ∧ gesamtEingestellt ∧ x ≠ .nichtGeregelt then .ausgeschlossen else x
  liegenschaft238 e.gegenstand y

/-- **§ 138 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p138/abs2 -/
def unwirksam138 (e : Einleitung133) (handlung : Nat) (p : Gegenueber138) (betrifftLiegenschaftOderZubehoer : Bool)
    (ordentlicheVerwaltung : Wertung) (gesamtEingestellt : Bool) : Ausgang :=
  beide5b (unwirksamNach138 .wortlaut e handlung p betrifftLiegenschaftOderZubehoer ordentlicheVerwaltung gesamtEingestellt)
    (unwirksamNach138 .rechtsprechung e handlung p betrifftLiegenschaftOderZubehoer ordentlicheVerwaltung gesamtEingestellt)

/-! ## Beitritt (§ 139) -/

/-- Was aus einer weiteren Bewilligung der Zwangsversteigerung derselben Liegenschaft folgt (§ 139 Abs 1 bis 3). -/
inductive Folge139 where
  /-- Ein besonderes Versteigerungsverfahren zugunsten der weiteren Forderung (Abs 1). -/
  | besonderesVerfahren
  /-- Der Gläubiger tritt dem eingeleiteten Verfahren bei (Abs 2). -/
  | beitritt
  /-- Er muss das Verfahren in der Lage zur Zeit seines Beitritts annehmen (Abs 2). -/
  | lageAnnehmen
  /-- Er hat dieselben Rechte, als wäre es auf seinen Antrag eingeleitet worden (Abs 3). -/
  | dieselbenRechte
  deriving DecidableEq, Repr

/-- **§ 139 Abs 1 bis 3 (je Sicht):** Was folgt, wenn einem weiteren Gläubiger die Zwangsversteigerung derselben Liegenschaft bewilligt wird (Zeitpunkt der Bewilligung im Maß der Anmerkung), solange das erste Verfahren anhängig ist (Tatsache; ‚im Gang‘ und ‚Anhängigkeit‘ gleich gelesen)? Abs 1: nach der Anmerkung ein besonderes Verfahren ‚nicht mehr‘ (`ausgeschlossen`; im selben Zeitpunkt `offen`, vorher ‚nicht geregelt‘). Abs 2 und 3: Beitritt, Lage und dieselben Rechte (`besteht`); nach dem **Wortlaut** genügt die Anhängigkeit, nach der **Rechtsprechung** ist der Beitritt eine Wirkung der Anmerkung des vorangehenden Gläubigers (OGH RS0002779: wie Abs 1 erst nach der Anmerkung). Nicht anhängig: ‚nicht geregelt‘. ‚derselben Liegenschaft‘: beim Anteil, beim Superädifikat und beim Baurecht nach dem Wortlaut über § 238 (`liegenschaft238`); beim Anteil nach der Rechtsprechung wie bei der Liegenschaft (OGH RS0002784). Alles nur, wenn der Exekutionsantrag des führenden betreibenden Gläubigers (`fuehrend`: Tag des Einlangens) nach dem 30. Juni 2021 eingelangt ist (§ 502 Abs 5, `Uebergang502.nach502`); sonst gilt das alte Recht: ‚nicht geregelt‘.
    * @key p139/abs1
    * @key p139/abs2
    * @key p139/abs3 -/
def beitrittNach139 (s : Sicht5b) (fuehrend : KalenderTag) (e : Einleitung133) (anhaengig : Bool) (bewilligung : Nat) (f : Folge139) : Ausgang :=
  let nachAnmerkung : Ausgang → Ausgang := fun r => match e.anmerkung with
    | none => .nichtGeregelt
    | some a =>
      if GBG.Rangordnung.geht_vor a bewilligung then r
      else if GBG.Rangordnung.gleicherRang a bewilligung then .offen
      else .nichtGeregelt
  let x : Ausgang :=
    if !anhaengig then .nichtGeregelt
    else match f, s with
      | .besonderesVerfahren, _ => nachAnmerkung .ausgeschlossen
      | _, .wortlaut => .besteht
      | _, .rechtsprechung => nachAnmerkung .besteht
  Uebergang502.nach502 (.beitritt fuehrend) (match s, e.gegenstand with
    | .rechtsprechung, .anteil _ => x
    | _, g => liegenschaft238 g x)

/-- **§ 139 Abs 1 bis 3 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p139/abs1
    * @key p139/abs2
    * @key p139/abs3 -/
def beitritt139 (fuehrend : KalenderTag) (e : Einleitung133) (anhaengig : Bool) (bewilligung : Nat) (f : Folge139) : Ausgang :=
  beide5b (beitrittNach139 .wortlaut fuehrend e anhaengig bewilligung f) (beitrittNach139 .rechtsprechung fuehrend e anhaengig bewilligung f)

/-- Wen das Exekutionsgericht vom Beitritt verständigen könnte (§ 139 Abs 4). -/
inductive Person139 where
  /-- Den Gläubiger, der den Versteigerungsantrag gestellt hat (Satz 1). -/
  | antragsteller
  /-- Den Verpflichteten (Satz 2). -/
  | verpflichteter
  /-- Jemand anderen. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 139 Abs 4 Satz 1 und 2:** Hat das Gericht die Person vom Beitritt zu verständigen? Das Exekutionsgericht, das die Versteigerung bewilligt oder um den Vollzug ersucht wird (Tatsache), verständigt den Antragsteller, dass und welchem Verfahren er beigetreten ist, und den Verpflichteten: `besteht`, wenn der Beitritt besteht (etwa `beitritt139`), `offen` bei offenem Beitritt. Ein Bewilligungsgericht, das nicht Exekutionsgericht ist, nennt Abs 4 nicht (OGH RS0002775: es hat sich um den Beitritt nicht zu kümmern); andere Personen: ‚nicht geregelt‘.
    * @key p139/abs4/satz1
    * @key p139/abs4/satz2 -/
def verstaendigung139 (beitritt : Ausgang) (exekutionsgericht : Bool) (p : Person139) : Ausgang :=
  if !exekutionsgericht || p = .sonstiger then .nichtGeregelt
  else match beitritt with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-! ## Beispiele und Sätze -/

/-- Musterfall: Zwangsversteigerung einer Liegenschaft, bewilligt am 1. 12. 2026, dem Verpflichteten zugestellt am 9. 12. 2026, Ersuchen um die Anmerkung eingelangt zum Zeitpunkt 100. -/
def musterEinleitung133 : Einleitung133 :=
  { gegenstand := .liegenschaft, bewilligung := kt 2026 12 1, zustellungVerpflichteter := some (kt 2026 12 9), anmerkung := some 100 }

/-- **Mögliche Einleitung:** Zustellung am 9. 12. 2026 nach der Bewilligung am 1. 12.: möglich; am Tag der Bewilligung möglich; am 30. 11. unmöglich; ohne Zustellung möglich. -/
theorem einleitung133_moeglich :
    musterEinleitung133.moeglich = true ∧
    { musterEinleitung133 with zustellungVerpflichteter := some (kt 2026 12 1) }.moeglich = true ∧
    { musterEinleitung133 with zustellungVerpflichteter := some (kt 2026 11 30) }.moeglich = false ∧
    { musterEinleitung133 with zustellungVerpflichteter := none }.moeglich = true := by decide +kernel

/-- **Satz (§ 133 Abs 1 und § 97 Abs 1, für alle Eingaben):** Ohne bücherliche Last rechnet die Bewilligung der Zwangsversteigerung einer Liegenschaft, eines Superädifikats oder eines Baurechts in beiden Sichten wie die der Zwangsverwaltung ohne Last und ohne Hindernis nach § 97 Abs 4; beim Anteil über § 238 aus diesem Ausgang (`liegenschaft238`). -/
theorem bewilligung133_wie_97 (g : Gegenstand97) (a : Anstoss54) (v o : Wertung) (art : ArtVerbot133) (r q : Nat) (z : Wertung) :
    bewilligung133 g a v o (hindernis133 .keine art r q z) =
      match g with
      | .anteil _ => liegenschaft238 g (Zwangsverwaltung97.bewilligungBeide97 a v o .keine .nichtGeregelt)
      | _ => Zwangsverwaltung97.bewilligungBeide97 a v o .keine .nichtGeregelt := by
  cases g <;> cases a <;> cases v <;> cases o <;> rfl

/-- **§ 133 Abs 1:** Antrag des Gläubigers, vollstreckbare Geldforderung, Objekt des Verpflichteten: bewilligt; Geldforderung offen: `offen`; nicht vollstreckbar: ‚nicht geregelt‘; Hindernis `offen`: `offen`; Hindernis `ausgeschlossen`: ausgeschlossen. Baurecht und Superädifikat wie die Liegenschaft (Abs 1); Anteil über § 238 `offen`, wo bei der Liegenschaft bewilligt oder ausgeschlossen wäre, ‚nicht geregelt‘ bleibt. -/
theorem bewilligung133_beispiele :
    bewilligung133 .liegenschaft .antragDesGlaeubigers .ja .ja .nichtGeregelt = .besteht ∧
    bewilligung133 .liegenschaft .antragDesGlaeubigers .offen .ja .nichtGeregelt = .offen ∧
    bewilligung133 .liegenschaft .antragDesGlaeubigers .nein .ja .nichtGeregelt = .nichtGeregelt ∧
    bewilligung133 .liegenschaft .antragDesGlaeubigers .ja .ja .offen = .offen ∧
    bewilligung133 .liegenschaft .antragDesGlaeubigers .ja .ja .ausgeschlossen = .ausgeschlossen ∧
    bewilligung133 .baurecht .antragDesGlaeubigers .ja .ja .nichtGeregelt = .besteht ∧
    bewilligung133 .superaedifikat .antragDesGlaeubigers .ja .ja .ausgeschlossen = .ausgeschlossen ∧
    bewilligung133 (.anteil false) .antragDesGlaeubigers .ja .ja .nichtGeregelt = .offen ∧
    bewilligung133 (.anteil true) .antragDesGlaeubigers .ja .ja .ausgeschlossen = .offen ∧
    bewilligung133 (.anteil false) .antragDesGlaeubigers .nein .ja .nichtGeregelt = .nichtGeregelt := by decide

/-- **Spannung (RS0002625, RS0002534):** Veräußerungsverbot im Rang 10, Pfandrecht des Gläubigers im Rang 20. Rechtsgeschäftliches Verbot ohne Zustimmung: nach dem Wortlaut kein Hindernis, nach der Rechtsprechung ausgeschlossen, beide zusammen `offen`; mit Zustimmung kein Hindernis, Zustimmung offen `offen`. Gesetzliches Verbot ohne Zustimmung: `offen`. Nachgehendes Verbot (Rang 30) und gleicher Rang: kein Hindernis. Substitution: kein Hindernis. Beim Anteil macht § 238 aus dem Ausschluss `offen`. -/
theorem bewilligung133_verbot :
    hindernisNach133 .wortlaut .veraeusserungsBelastungsverbot .rechtsgeschaeftlich 10 20 .nein = .nichtGeregelt ∧
    hindernisNach133 .rechtsprechung .veraeusserungsBelastungsverbot .rechtsgeschaeftlich 10 20 .nein = .ausgeschlossen ∧
    hindernis133 .veraeusserungsBelastungsverbot .rechtsgeschaeftlich 10 20 .nein = .offen ∧
    hindernisNach133 .rechtsprechung .veraeusserungsBelastungsverbot .rechtsgeschaeftlich 10 20 .ja = .nichtGeregelt ∧
    hindernisNach133 .rechtsprechung .veraeusserungsBelastungsverbot .rechtsgeschaeftlich 10 20 .offen = .offen ∧
    hindernisNach133 .rechtsprechung .veraeusserungsBelastungsverbot .gesetzlich 10 20 .nein = .offen ∧
    hindernisNach133 .rechtsprechung .veraeusserungsBelastungsverbot .gesetzlich 10 20 .ja = .nichtGeregelt ∧
    hindernisNach133 .rechtsprechung .veraeusserungsBelastungsverbot .rechtsgeschaeftlich 30 20 .nein = .nichtGeregelt ∧
    hindernisNach133 .rechtsprechung .veraeusserungsBelastungsverbot .rechtsgeschaeftlich 20 20 .nein = .nichtGeregelt ∧
    hindernisNach133 .rechtsprechung (.substitution true) .rechtsgeschaeftlich 10 20 .nein = .nichtGeregelt ∧
    bewilligung133 .liegenschaft .antragDesGlaeubigers .ja .ja (hindernis133 .veraeusserungsBelastungsverbot .rechtsgeschaeftlich 10 20 .nein) = .offen ∧
    bewilligung133 .liegenschaft .antragDesGlaeubigers .ja .ja (hindernisNach133 .rechtsprechung .veraeusserungsBelastungsverbot .rechtsgeschaeftlich 10 20 .nein)
      = .ausgeschlossen ∧
    bewilligung133 (.anteil false) .antragDesGlaeubigers .ja .ja
      (hindernisNach133 .rechtsprechung .veraeusserungsBelastungsverbot .rechtsgeschaeftlich 10 20 .nein) = .offen := by decide

/-- **Abgleich mit `Zwangsverwaltung97.bewilligung97`:** Dasselbe vorausgehende Veräußerungsverbot ohne Zustimmung schließt die Zwangsversteigerung nach der Rechtsprechung aus; die Zwangsverwaltung bleibt in beiden Sichten bewilligt (das Verbot hindert sie nicht, `Zwangsverwaltung97.verbot97_unerheblich`). -/
theorem verbot133_gegen_97 :
    bewilligung133 .liegenschaft .antragDesGlaeubigers .ja .ja (hindernisNach133 .rechtsprechung .veraeusserungsBelastungsverbot .rechtsgeschaeftlich 10 20 .nein)
      = .ausgeschlossen ∧
    Zwangsverwaltung97.bewilligungBeide97 .antragDesGlaeubigers .ja .ja .veraeusserungsBelastungsverbot .nichtGeregelt = .besteht := by decide

/-- **§ 133 Abs 2:** Ohne Verzeichnis ist der Antrag bei Liegenschaft und Superädifikat aus diesem Grund nicht abzuweisen, der Gläubiger kann aufgefordert werden; beim Anteil und beim Baurecht `offen` (§ 238). Mit Verzeichnis sagt Abs 2 nichts. -/
theorem verzeichnis133_beispiele :
    verzeichnis133 .liegenschaft false .abweisung = .ausgeschlossen ∧ verzeichnis133 .superaedifikat false .abweisung = .ausgeschlossen ∧
    verzeichnis133 .liegenschaft false .aufforderung = .besteht ∧ verzeichnis133 .superaedifikat false .aufforderung = .besteht ∧
    verzeichnis133 .baurecht false .abweisung = .offen ∧ verzeichnis133 (.anteil true) false .aufforderung = .offen ∧
    verzeichnis133 .liegenschaft true .abweisung = .nichtGeregelt ∧ verzeichnis133 .superaedifikat true .aufforderung = .nichtGeregelt ∧
    verzeichnis133 .baurecht true .abweisung = .nichtGeregelt := by decide

/-- **§ 134:** Superädifikat ohne hinterlegte Urkunde: Behauptung des Gläubigers geboten; Erhebungen, wenn die urkundliche Bescheinigung fehlt, offen `offen`; nach der Bewilligung die pfandweise Beschreibung, bei hinterlegter Urkunde `offen` (Lesarten des § 102). Liegenschaft: § 134 sagt nichts. -/
theorem superaedifikat134_beispiele :
    superaedifikat134 .superaedifikat false .nein false .behauptung = .besteht ∧
    superaedifikat134 .superaedifikat false .nein false .erhebungen = .besteht ∧
    superaedifikat134 .superaedifikat false .ja false .erhebungen = .nichtGeregelt ∧
    superaedifikat134 .superaedifikat false .offen false .erhebungen = .offen ∧
    superaedifikat134 .superaedifikat false .ja true .beschreibung = .besteht ∧
    superaedifikat134 .superaedifikat true .ja true .beschreibung = .offen ∧
    superaedifikat134 .superaedifikat false .ja false .beschreibung = .nichtGeregelt ∧
    superaedifikat134 .liegenschaft false .nein true .erhebungen = .nichtGeregelt ∧
    superaedifikat134 .liegenschaft false .nein true .beschreibung = .nichtGeregelt := by decide

/-- **Satz (§ 135 und § 97 Abs 3, für alle Eingaben):** Außer beim Notariatsakt rechnet § 135 erster Halbsatz wie § 97 Abs 3. -/
theorem urkunde135_wie_97 (g : Gegenstand97) (p : Bool) (o : Ort2) (t : Titel54) (s i : Bool) (u : Urkunde54)
    (h : ∀ w, t ≠ .akt (.notariatsakt w)) :
    urkunde135 g p o t s i u = Zwangsverwaltung97.urkunde97 g p o t s i u := by
  unfold urkunde135
  split
  · rename_i w; exact absurd rfl (h w)
  · rfl

/-- **§ 135 erster Halbsatz:** Inländisches Urteil, Pfandrecht an der Liegenschaft: die Ausfertigung ist nicht vorzulegen, die Bestätigung der Vollstreckbarkeit schon. Notariatsakt mit Pfandrecht: Ausfertigung `offen` (RS0002750, frühere Gliederung), außer § 54 Abs 3 verlangt sie ohnehin nicht (selbst ausgestellt, Inhalt aufgenommen); ohne Pfandrecht vorzulegen. Pfandrecht an einem Anteil: Ausfertigung `offen`. -/
theorem urkunde135_beispiele :
    urkunde135 .liegenschaft true .inland (.akt (.urteil .ja .nein)) false false .ausfertigung = .ausgeschlossen ∧
    urkunde135 .liegenschaft true .inland (.akt (.urteil .ja .nein)) false false .bestaetigungVollstreckbarkeit = .besteht ∧
    urkunde135 .liegenschaft true .inland (.akt (.notariatsakt .ja)) false false .ausfertigung = .offen ∧
    urkunde135 .liegenschaft false .inland (.akt (.notariatsakt .ja)) false false .ausfertigung = .besteht ∧
    urkunde135 .liegenschaft true .inland (.akt (.notariatsakt .ja)) true true .ausfertigung = .ausgeschlossen ∧
    urkunde135 .liegenschaft true .inland (.akt (.notariatsakt .ja)) true false .ausfertigung = .offen ∧
    urkunde135 .liegenschaft true .inland (.akt (.notariatsakt .ja)) false true .ausfertigung = .offen ∧
    urkunde135 (.anteil false) true .inland (.akt (.urteil .ja .nein)) false false .ausfertigung = .offen := by decide

/-- **§ 135 zweiter Halbsatz:** Pfandrecht und Antrag: mit nachgewiesener Identität im Rang zu bewilligen, offen `offen`, nicht nachgewiesen ‚nicht geregelt‘; ohne Antrag oder ohne Pfandrecht ‚nicht geregelt‘; beim Baurecht `offen` (§ 238). -/
theorem rang135_beispiele :
    rang135 .liegenschaft true true .ja = .besteht ∧ rang135 .liegenschaft true true .offen = .offen ∧
    rang135 .liegenschaft true true .nein = .nichtGeregelt ∧ rang135 .liegenschaft true false .ja = .nichtGeregelt ∧
    rang135 .liegenschaft false true .ja = .nichtGeregelt ∧ rang135 .baurecht true true .ja = .offen := by decide

/-- **§ 135a:** Nicht eingetragen, nach § 335 angemerkt: kein Hindernis; eingetragen: ‚nicht geregelt‘; nicht eingetragen, nicht angemerkt, dem Verwalter übergeben: `offen` (RS0120626), nicht übergeben ‚nicht geregelt‘; beim Anteil mit Anmerkung `offen` (§ 238). -/
theorem eigentum135a_beispiele :
    eigentum135a .liegenschaft false true false = .ausgeschlossen ∧ eigentum135a .liegenschaft true true true = .nichtGeregelt ∧
    eigentum135a .liegenschaft false false true = .offen ∧ eigentum135a .liegenschaft false false false = .nichtGeregelt ∧
    eigentum135a (.anteil false) false true false = .offen := by decide

/-- **§ 136 Abs 1:** Zuzustellen an Gläubiger, Verpflichteten und Wiederkaufsberechtigten (beim Baurecht `offen`); Grundbuchsadresse 3, Adresse im Antrag 1, im Titel 3: nach einer Lesart weicht sie ab, nach der anderen nicht (`offen`); weicht sie von beiden ab, zu übersenden; stimmt sie mit dem Antrag überein und fehlt der Titel, nicht; beim Superädifikat nicht. -/
theorem zustellung136_beispiele :
    zustellung136 .liegenschaft .glaeubiger = .besteht ∧ zustellung136 .liegenschaft .verpflichteter = .besteht ∧
    zustellung136 .liegenschaft .wiederkaufsberechtigter = .besteht ∧ zustellung136 .baurecht .wiederkaufsberechtigter = .offen ∧
    zustellung136 .liegenschaft .sonstiger = .nichtGeregelt ∧
    uebersendung136 .liegenschaft 3 1 (some 3) = .offen ∧ uebersendung136 .liegenschaft 3 1 (some 2) = .besteht ∧
    uebersendung136 .liegenschaft 3 1 none = .besteht ∧ uebersendung136 .liegenschaft 3 3 none = .nichtGeregelt ∧
    uebersendung136 .liegenschaft 3 3 (some 2) = .offen ∧ uebersendung136 .superaedifikat 3 1 (some 2) = .nichtGeregelt := by decide

/-- **§ 136 Abs 2 Satz 1:** Eine Frist von 27 Tagen ist zu kurz (`ausgeschlossen`); bei 28 Tagen (vier Wochen) und mehr sagt das Gesetz zur Länge nichts mehr. Der Auftrag selbst ist bei bewilligter Versteigerung zu erteilen, bei offener Bewilligung `offen`, sonst ‚nicht geregelt‘. -/
theorem vorschussfrist136_grenzen :
    vorschussfrist136 27 = .ausgeschlossen ∧ vorschussfrist136 28 = .nichtGeregelt ∧ vorschussfrist136 60 = .nichtGeregelt ∧
    vorschussauftrag136 (bewilligung133 .liegenschaft .antragDesGlaeubigers .ja .ja .nichtGeregelt) = .besteht ∧
    vorschussauftrag136 (bewilligung133 (.anteil false) .antragDesGlaeubigers .ja .ja .nichtGeregelt) = .offen ∧
    vorschussauftrag136 .ausgeschlossen = .nichtGeregelt ∧ vorschussauftrag136 .nichtGeregelt = .nichtGeregelt := by decide

/-- **§ 136 Abs 2 Satz 2, Fristende auf einem Feiertag:** Verständigung zugestellt am Sonntag, 8. 11. 2026: die Monatsfrist fällt auf den Feiertag 8. 12. und endet am 9. 12. Ohne Ausübung am 8. und 9. 12. ‚nicht geregelt‘, ab 10. 12. ausgeschlossen. Ausübung am 8. oder 9. 12.: kein Ausschluss. Am Tag der Zustellung ist nichts versäumt. -/
theorem ausschluss136_feiertag :
    wiederkaufsfristEnde136 (argKalender .offen) (kt 2026 11 8) = .am (AVG.Fristen.tagNr 2026 12 9) ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 11 8)) none (kt 2026 12 8) = .nichtGeregelt ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 11 8)) none (kt 2026 12 9) = .nichtGeregelt ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 11 8)) none (kt 2026 12 10) = .besteht ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 11 8)) (some (kt 2026 12 9)) (kt 2026 12 20) = .nichtGeregelt ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 11 8)) (some (kt 2026 12 8)) (kt 2026 12 20) = .nichtGeregelt ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 11 8)) none (kt 2026 11 8) = .nichtGeregelt := by decide +kernel

/-- **§ 136 Abs 2 Satz 2, Grenzen:** Zustellung am Dienstag, 3. 11. 2026, Ende am Donnerstag, 3. 12.: am 3. 12. ‚nicht geregelt‘, am 4. 12. ausgeschlossen. Ausübung am 5. 12. ist verspätet (am 4. 12. noch nicht ausgeübt, am 20. 12. zu spät); eine Ausübung vor der Zustellung versäumt nichts. Ohne Verständigung sagt Satz 2 nichts. -/
theorem ausschluss136_grenzen :
    wiederkaufsfristEnde136 (argKalender .offen) (kt 2026 11 3) = .am (AVG.Fristen.tagNr 2026 12 3) ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 11 3)) none (kt 2026 12 3) = .nichtGeregelt ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 11 3)) none (kt 2026 12 4) = .besteht ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 11 3)) (some (kt 2026 12 5)) (kt 2026 12 4) = .besteht ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 11 3)) (some (kt 2026 12 5)) (kt 2026 12 20) = .besteht ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 11 3)) (some (kt 2026 12 3)) (kt 2026 12 20) = .nichtGeregelt ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 11 3)) (some (kt 2026 11 1)) (kt 2026 12 20) = .nichtGeregelt ∧
    ausschluss136 (argKalender .offen) none none (kt 2026 12 20) = .nichtGeregelt := by decide +kernel

/-- **§ 136 Abs 2 Satz 2, Fristende am Karfreitag:** Zustellung am 3. 3. 2026: der Monat endet am Karfreitag, 3. 4. 2026; ob das Ende auf Dienstag, 7. 4. rückt, ist offen. Ohne Ausübung am 3. 4. ‚nicht geregelt‘, am 7. 4. `offen`, am 8. 4. ausgeschlossen. -/
theorem ausschluss136_karfreitag :
    ausschluss136 (argKalender .offen) (some (kt 2026 3 3)) none (kt 2026 4 3) = .nichtGeregelt ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 3 3)) none (kt 2026 4 7) = .offen ∧
    ausschluss136 (argKalender .offen) (some (kt 2026 3 3)) none (kt 2026 4 8) = .besteht := by decide +kernel

/-- **§ 137 Abs 1 und 2:** Liegenschaft: Anmerkung anzuordnen; Bewilligungsgericht 7, Grundbuchsgericht 3: Ersuchen, gleiches Gericht nicht. Anteil: `offen` (§ 238). Superädifikat: keine bücherliche Anmerkung, Anmerkung im Protokoll. Fehlende Angaben werden aufgezählt. -/
theorem anmerkung137_beispiele :
    anmerkung137 .liegenschaft 7 3 .anordnung = .besteht ∧ anmerkung137 .liegenschaft 7 3 .ersuchen = .besteht ∧
    anmerkung137 .liegenschaft 3 3 .ersuchen = .nichtGeregelt ∧ anmerkung137 .liegenschaft 7 3 .protokoll = .nichtGeregelt ∧
    anmerkung137 (.anteil false) 7 3 .anordnung = .offen ∧ anmerkung137 .baurecht 3 3 .ersuchen = .nichtGeregelt ∧
    anmerkung137 .superaedifikat 7 3 .anordnung = .nichtGeregelt ∧ anmerkung137 .superaedifikat 7 3 .protokoll = .besteht ∧
    fehlend137 true true = [] ∧ fehlend137 false true = [.glaeubiger] ∧ fehlend137 false false = [.glaeubiger, .forderung] := by decide

/-- **Spannung (RS0001570):** Sichergestellte Forderung, der Gläubiger hat nicht hingewiesen: nach dem Wortlaut hinzuweisen, nach der Rechtsprechung ‚nicht geregelt‘, beide zusammen `offen`; hat er hingewiesen, hinzuweisen; ohne Sicherstellung ‚nicht geregelt‘. -/
theorem hinweis137_beispiele :
    hinweisNach137 .wortlaut true false = .besteht ∧ hinweisNach137 .rechtsprechung true false = .nichtGeregelt ∧
    hinweis137 true false = .offen ∧ hinweis137 true true = .besteht ∧ hinweis137 false true = .nichtGeregelt := by decide

/-- **§ 137 Abs 3 mit § 101:** Gerichte 1 (Bewilligung) und 2 (Vollzug), Antrag beim Bewilligungsgericht, Auftrag zugestellt am 24. 11. 2026, Frist 14 Tage (Feiertag 8. 12., verschoben auf den 9. 12.). Undurchführbar und beseitigbar: Auftrag; ohne Dartun Abweisung am 10. 12., am 9. 12. noch nicht. Erst aus dem Vollzugsstand und nicht beseitigbar: Einstellung sofort; ist die Undurchführbarkeit offen, `offen`; nicht undurchführbar ‚nicht geregelt‘. Frist von null Tagen: `none`. -/
theorem undurchfuehrbar137_beispiele :
    undurchfuehrbar137 ⟨1, 2⟩ 1 .ja .ja false (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 10) .auftrag = some .besteht ∧
    undurchfuehrbar137 ⟨1, 2⟩ 1 .ja .ja false (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 10) .abweisung = some .besteht ∧
    undurchfuehrbar137 ⟨1, 2⟩ 1 .ja .ja false (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 12 9) .abweisung = some .nichtGeregelt ∧
    undurchfuehrbar137 ⟨1, 2⟩ 1 .ja .nein true (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 11 24) .einstellung = some .besteht ∧
    undurchfuehrbar137 ⟨1, 2⟩ 1 .offen .nein true (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 11 24) .einstellung = some .offen ∧
    undurchfuehrbar137 ⟨1, 2⟩ 1 .nein .nein true (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 11 24) .einstellung
      = some .nichtGeregelt ∧
    undurchfuehrbar137 ⟨1, 2⟩ 1 .offen .nein false (argKalender .offen) (kt 2026 11 24) 14 none (kt 2026 11 24) .einstellung
      = some .nichtGeregelt ∧
    undurchfuehrbar137 ⟨1, 2⟩ 1 .ja .ja true (argKalender .offen) (kt 2026 11 24) 0 none (kt 2026 12 10) .einstellung = none := by
  decide +kernel

/-- **Satz (§ 138 Abs 1 Satz 1 und § 98 Abs 2, für alle Einleitungen und Zeitpunkte):** Bei einem Objekt im öffentlichen Buch und ohne Pfandrecht wirkt die Anmerkung der Versteigerung nach dem Wortlaut gegen den späteren Erwerber wie die der Zwangsverwaltung (`Zwangsverwaltung97.wirkung98`) mit der Wertung des § 238 (offen, ob das Gesetz anderes bestimmt). -/
theorem wirkung138_wie_98 (e : Einleitung133) (h : buecherlich97 e.gegenstand = true) (ro : Option GBG.Rangordnung.Anmerkung)
    (x : Nat) :
    wirkungNach138 .wortlaut e ro x none = Zwangsverwaltung97.wirkung98 .offen e.alsZwangsverwaltung ro x := by
  rcases e with ⟨g, b, z, a⟩
  cases a <;> cases g <;> simp_all [wirkungNach138, Zwangsverwaltung97.wirkung98, Einleitung133.alsZwangsverwaltung, liegenschaft238,
    Zwangsverwaltung97.liegenschaft131, buecherlich97] <;> split <;> simp_all

/-- **Spannung (RS0125447):** Anmerkung zum Zeitpunkt 100; der Erwerber hat den Rang einer zum Zeitpunkt 90 angesuchten Rangordnung (Frist bis 200), das Pfandrecht für die betriebene Forderung den Rang 80. Nach dem Wortlaut ist der Erwerber kein späterer, nach der Rechtsprechung wirkt die Versteigerung gegen ihn; beide zusammen `offen`. Ohne Pfandrecht oder mit nachgehendem Pfandrecht (95) ‚nicht geregelt‘; Erwerber zum Zeitpunkt 101 ohne Rangordnung: wirkt. -/
theorem wirkung138_beispiele :
    wirkungNach138 .wortlaut musterEinleitung133 (some ⟨90, 200⟩) 150 (some 80) = .nichtGeregelt ∧
    wirkungNach138 .rechtsprechung musterEinleitung133 (some ⟨90, 200⟩) 150 (some 80) = .besteht ∧
    wirkung138 musterEinleitung133 (some ⟨90, 200⟩) 150 (some 80) = .offen ∧
    wirkung138 musterEinleitung133 (some ⟨90, 200⟩) 150 none = .nichtGeregelt ∧
    wirkung138 musterEinleitung133 (some ⟨90, 200⟩) 150 (some 95) = .nichtGeregelt ∧
    wirkung138 musterEinleitung133 none 101 none = .besteht ∧ wirkung138 musterEinleitung133 none 100 none = .nichtGeregelt ∧
    wirkung138 { musterEinleitung133 with gegenstand := .baurecht } none 101 none = .offen := by decide

/-- **Abgleich mit `Wirkung102.gegenErwerber102`:** Superädifikat, Anmerkung im Protokoll zum Zeitpunkt 100, Erwerb zum Zeitpunkt 101: die Versteigerung wirkt nach § 238 `offen` (§ 138 Abs 1 Satz 1 nennt nur die Liegenschaft), die Zwangsverwaltung nach § 102 Abs 3. -/
theorem wirkung138_superaedifikat :
    wirkung138 { musterEinleitung133 with gegenstand := .superaedifikat } none 101 none = .offen ∧
    Wirkung102.gegenErwerber102 .offen { musterEinleitung133 with gegenstand := .superaedifikat }.alsZwangsverwaltung (some 100) 101 = .besteht := by
  decide

/-- **§ 138 Abs 1 Satz 2 und 3:** Anmerkung zum Zeitpunkt 100: maßgebend 100; hat das Buchgericht bewilligt (Antrag zum Zeitpunkt 50), 50; im Rang eines Pfandrechts (20) bewilligt, 20; Superädifikat: die Anmerkung im Protokoll; ohne Anmerkung `none`. -/
theorem zeitpunkt138_beispiele :
    zeitpunkt138 musterEinleitung133 false 50 none = some 100 ∧ zeitpunkt138 musterEinleitung133 true 50 none = some 50 ∧
    zeitpunkt138 musterEinleitung133 false 50 (some 20) = some 20 ∧
    zeitpunkt138 { musterEinleitung133 with gegenstand := .superaedifikat } true 50 none = some 100 ∧
    zeitpunkt138 { musterEinleitung133 with anmerkung := none } false 50 none = none := by decide

/-- **Satz (§ 138 Abs 1 Satz 1 und § 104 Abs 1 Satz 2, für alle Gegenstände und Zeitpunkte):** Der Vorrang aus dem Erlös rechnet wie der aus den Erträgnissen der Zwangsverwaltung (`Wirkung102.vorrang104`) mit der Wertung des § 238 (offen, ob das Gesetz anderes bestimmt); die Person, die die Versteigerung erwirkt, steht an der Stelle dessen, der die Zwangsverwaltung erwirkt. Bei Liegenschaft und Superädifikat gilt das für jede Wertung der Zwangsverwaltung. -/
theorem vorrang138_wie_104 (g : Gegenstand97) (eigen : Option Nat) (x : Nat) :
    vorrang138 g eigen .buecherlichesRecht x = Wirkung102.vorrang104 .offen g eigen .buecherlichesRecht x ∧
    vorrang138 g eigen .versteigerung x = Wirkung102.vorrang104 .offen g eigen .zwangsverwaltung x ∧
    vorrang138 g eigen .sonstige x = Wirkung102.vorrang104 .offen g eigen .sonstige x ∧
    ((g = .liegenschaft ∨ g = .superaedifikat) → ∀ w : Wertung,
      vorrang138 g eigen .buecherlichesRecht x = Wirkung102.vorrang104 w g eigen .buecherlichesRecht x) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · cases eigen <;> rfl
  · cases eigen <;> rfl
  · cases eigen <;> rfl
  · rintro (rfl | rfl) w <;> cases eigen <;> rfl

/-- **§ 138 Abs 1 Satz 4:** Anmerkung zum Zeitpunkt 100: ohne Gebrauch des Vorbehalts bleibt er unberücksichtigt, ebenso bei Gebrauch danach (120); Gebrauch vorher (90): ‚nicht geregelt‘; im selben Zeitpunkt `offen`. Ohne Anmerkung und beim Superädifikat ‚nicht geregelt‘. -/
theorem rangvorbehalt138_beispiele :
    rangvorbehalt138 musterEinleitung133 none = .besteht ∧ rangvorbehalt138 musterEinleitung133 (some 120) = .besteht ∧
    rangvorbehalt138 musterEinleitung133 (some 90) = .nichtGeregelt ∧ rangvorbehalt138 musterEinleitung133 (some 100) = .offen ∧
    rangvorbehalt138 { musterEinleitung133 with anmerkung := none } none = .nichtGeregelt ∧
    rangvorbehalt138 { musterEinleitung133 with gegenstand := .superaedifikat } none = .nichtGeregelt := by decide

/-- **Satz (§ 138 Abs 2, für alle Zeitpunkte):** Ist die Einleitung einer Liegenschaft angemerkt und nimmt der Verpflichtete danach eine Rechtshandlung vor, die die Liegenschaft betrifft und feststehend nicht zur ordentlichen Verwaltung gehört, ist sie den Gläubigern und dem Ersteher gegenüber unwirksam, solange die Exekution nicht zur Gänze eingestellt ist. -/
theorem unwirksam138_ab_anmerkung (b : KalenderTag) (z : Option KalenderTag) (a h : Nat) (p : Gegenueber138) (hp : p ≠ .anderer)
    (ha : a < h) :
    unwirksam138 ⟨.liegenschaft, b, z, some a⟩ h p true .nein false = .besteht := by
  have h1 : GBG.Rangordnung.geht_vor a h = true := by simp [GBG.Rangordnung.geht_vor, ha]
  cases p <;> simp_all [unwirksam138, unwirksamNach138, liegenschaft238, Zwangsverwaltung97.liegenschaft131, folgeWenn, Wertung.nicht, beide5b]

/-- **Spannung (RS0126911):** Anmerkung zum Zeitpunkt 100, Rechtshandlung zum Zeitpunkt 120, nicht ordentlich: ohne Einstellung unwirksam; nach Einstellung der gesamten Exekution nach dem Wortlaut unwirksam, nach der Rechtsprechung ausgeschlossen, beide zusammen `offen`. Handlung im selben Zeitpunkt `offen`, vorher ‚nicht geregelt‘; ordentliche Verwaltung offen `offen`; gegenüber anderen ‚nicht geregelt‘; beim Anteil `offen` (§ 238). -/
theorem unwirksam138_beispiele :
    unwirksam138 musterEinleitung133 120 .glaeubiger true .nein false = .besteht ∧
    unwirksam138 musterEinleitung133 120 .ersteher true .nein false = .besteht ∧
    unwirksamNach138 .wortlaut musterEinleitung133 120 .glaeubiger true .nein true = .besteht ∧
    unwirksamNach138 .rechtsprechung musterEinleitung133 120 .glaeubiger true .nein true = .ausgeschlossen ∧
    unwirksam138 musterEinleitung133 120 .glaeubiger true .nein true = .offen ∧
    unwirksam138 musterEinleitung133 100 .glaeubiger true .nein false = .offen ∧
    unwirksam138 musterEinleitung133 100 .glaeubiger true .ja false = .nichtGeregelt ∧
    unwirksam138 musterEinleitung133 90 .glaeubiger true .nein false = .nichtGeregelt ∧
    unwirksam138 musterEinleitung133 120 .glaeubiger true .offen false = .offen ∧
    unwirksam138 musterEinleitung133 120 .glaeubiger false .nein false = .nichtGeregelt ∧
    unwirksam138 musterEinleitung133 120 .anderer true .nein false = .nichtGeregelt ∧
    unwirksamNach138 .rechtsprechung musterEinleitung133 90 .glaeubiger true .nein true = .nichtGeregelt ∧
    unwirksam138 { musterEinleitung133 with anmerkung := none } 120 .glaeubiger true .nein false = .nichtGeregelt ∧
    unwirksam138 { musterEinleitung133 with gegenstand := .anteil false } 120 .glaeubiger true .nein false = .offen := by decide

/-- **Abgleich mit `Zwangsverwaltung97.unwirksam98a`:** Bewilligung dem Verpflichteten am 9. 12. 2026 zugestellt, Anmerkung zum Zeitpunkt 100. Eine Rechtshandlung am 10. 12. 2026, die vor der Anmerkung liegt (Zeitpunkt 90), ist bei der Zwangsverwaltung unwirksam (§ 98a knüpft an die Zustellung), bei der Versteigerung nicht (§ 138 Abs 2 knüpft an die Anmerkung). -/
theorem unwirksam138_gegen_98a :
    Zwangsverwaltung97.unwirksam98a .offen musterEinleitung133.alsZwangsverwaltung (kt 2026 12 10) true .nein = some .besteht ∧
    unwirksam138 musterEinleitung133 90 .glaeubiger true .nein false = .nichtGeregelt := by decide +kernel

/-- **Spannung (RS0002779):** Anmerkung zum Zeitpunkt 100, Verfahren anhängig. Bewilligung zum Zeitpunkt 101: kein besonderes Verfahren, Beitritt mit Lage und denselben Rechten. Bewilligung zum Zeitpunkt 99: nach dem Wortlaut Beitritt, nach der Rechtsprechung ‚nicht geregelt‘, beide zusammen `offen`; ein besonderes Verfahren ist dann nicht ausgeschlossen. Im selben Zeitpunkt `offen`. Nicht anhängig oder ohne Anmerkung (Rechtsprechung): ‚nicht geregelt‘. -/
theorem beitritt139_beispiele :
    beitritt139 (kt 2026 11 2) musterEinleitung133 true 101 .besonderesVerfahren = .ausgeschlossen ∧
    beitritt139 (kt 2026 11 2) musterEinleitung133 true 101 .beitritt = .besteht ∧
    beitritt139 (kt 2026 11 2) musterEinleitung133 true 101 .lageAnnehmen = .besteht ∧
    beitritt139 (kt 2026 11 2) musterEinleitung133 true 101 .dieselbenRechte = .besteht ∧
    beitrittNach139 .wortlaut (kt 2026 11 2) musterEinleitung133 true 99 .beitritt = .besteht ∧
    beitrittNach139 .rechtsprechung (kt 2026 11 2) musterEinleitung133 true 99 .beitritt = .nichtGeregelt ∧
    beitritt139 (kt 2026 11 2) musterEinleitung133 true 99 .beitritt = .offen ∧
    beitritt139 (kt 2026 11 2) musterEinleitung133 true 99 .besonderesVerfahren = .nichtGeregelt ∧
    beitritt139 (kt 2026 11 2) musterEinleitung133 true 100 .besonderesVerfahren = .offen ∧
    beitrittNach139 .rechtsprechung (kt 2026 11 2) musterEinleitung133 true 100 .beitritt = .offen ∧
    beitritt139 (kt 2026 11 2) musterEinleitung133 false 101 .beitritt = .nichtGeregelt ∧
    beitrittNach139 .rechtsprechung (kt 2026 11 2) { musterEinleitung133 with anmerkung := none } true 101 .beitritt = .nichtGeregelt ∧
    beitrittNach139 .wortlaut (kt 2026 11 2) { musterEinleitung133 with anmerkung := none } true 101 .beitritt = .besteht := by decide

/-- **Grenze des § 502 Abs 5:** Führender Gläubiger mit Exekutionsantrag vom 30. Juni 2021: ein Beitritt 2026 folgt noch dem alten Recht (‚nicht geregelt‘, auch zum besonderen Verfahren); mit Antrag vom 1. Juli 2021 gilt § 139. -/
theorem beitritt139_stichtag :
    beitritt139 (kt 2021 6 30) musterEinleitung133 true 101 .beitritt = .nichtGeregelt ∧
    beitritt139 (kt 2021 6 30) musterEinleitung133 true 101 .besonderesVerfahren = .nichtGeregelt ∧
    beitritt139 (kt 2021 7 1) musterEinleitung133 true 101 .beitritt = .besteht ∧
    beitritt139 (kt 2021 7 1) musterEinleitung133 true 101 .besonderesVerfahren = .ausgeschlossen := by decide

/-- **Abgleich mit `Wirkung102.weitererGlaeubiger103`:** Bewilligung zum Zeitpunkt 99, vor der Anmerkung (100): nach dem Wortlaut des § 139 tritt der Gläubiger der Versteigerung bei, der Zwangsverwaltung nach § 103 nicht (§ 103 knüpft an die Anmerkung). -/
theorem beitritt139_gegen_103 :
    beitrittNach139 .wortlaut (kt 2026 11 2) musterEinleitung133 true 99 .beitritt = .besteht ∧
    Wirkung102.weitererGlaeubiger103 musterEinleitung133.alsZwangsverwaltung none false 99 .beitritt = .nichtGeregelt := by decide

/-- **Spannung (RS0002784):** Anteil, Bewilligung zum Zeitpunkt 101 nach der Anmerkung: nach dem Wortlaut über § 238 `offen`, nach der Rechtsprechung Beitritt wie bei der Liegenschaft; beide zusammen `offen`. Baurecht nach der Rechtsprechung `offen`. -/
theorem beitritt139_anteil :
    beitrittNach139 .wortlaut (kt 2026 11 2) { musterEinleitung133 with gegenstand := .anteil false } true 101 .beitritt = .offen ∧
    beitrittNach139 .rechtsprechung (kt 2026 11 2) { musterEinleitung133 with gegenstand := .anteil false } true 101 .beitritt = .besteht ∧
    beitritt139 (kt 2026 11 2) { musterEinleitung133 with gegenstand := .anteil false } true 101 .beitritt = .offen ∧
    beitrittNach139 .rechtsprechung (kt 2026 11 2) { musterEinleitung133 with gegenstand := .baurecht } true 101 .beitritt = .offen := by decide

/-- **§ 139 Abs 4:** Das Exekutionsgericht verständigt bei bestehendem Beitritt den Antragsteller und den Verpflichteten, bei offenem `offen`; ohne Beitritt, ohne Exekutionsgericht und andere Personen ‚nicht geregelt‘. -/
theorem verstaendigung139_beispiele :
    verstaendigung139 .besteht true .antragsteller = .besteht ∧ verstaendigung139 .besteht true .verpflichteter = .besteht ∧
    verstaendigung139 .offen true .antragsteller = .offen ∧ verstaendigung139 .nichtGeregelt true .antragsteller = .nichtGeregelt ∧
    verstaendigung139 .ausgeschlossen true .verpflichteter = .nichtGeregelt ∧
    verstaendigung139 .besteht false .antragsteller = .nichtGeregelt ∧ verstaendigung139 .besteht true .sonstiger = .nichtGeregelt ∧
    verstaendigung139 (beitritt139 (kt 2026 11 2) musterEinleitung133 true 101 .beitritt) true .antragsteller = .besteht := by decide

/-- **Satz (§ 238 und § 131, für alle Eingaben):** Der Verweis des § 238 rechnet wie die gemeinsame Rechnung der Zwangsverwaltung für ‚Liegenschaft‘ (`Zwangsverwaltung97.liegenschaft131`) mit offener Wertung, also wie `Einstellung128.verweis131` mit offener Wertung. Die Anordnung der bücherlichen Anmerkung (§ 137 Abs 1) rechnet wie die der Zwangsverwaltung (`Zwangsverwaltung97.anmerkung98`), der Vorrang aus dem Erlös wie der aus den Erträgnissen (`Wirkung102.vorrang104`), beide mit derselben Wertung. -/
theorem liegenschaft238_gegen_zwangsverwaltung (g : Gegenstand97) (x : Ausgang) (b gb : Nat) (eigen : Option Nat) (z : Nat) :
    liegenschaft238 g x = Zwangsverwaltung97.liegenschaft131 .offen g x ∧
    liegenschaft238 g x = (if g = .liegenschaft then x else Einstellung128.verweis131 .offen x g) ∧
    anmerkung137 g b gb .anordnung = Zwangsverwaltung97.anmerkung98 .offen g ∧
    vorrang138 g eigen .buecherlichesRecht z = Wirkung102.vorrang104 .offen g eigen .buecherlichesRecht z := by
  refine ⟨rfl, Einstellung128.liegenschaft131_wie_verweis131 .offen g x, rfl, (vorrang138_wie_104 g eigen z).1⟩

/-- **§ 238 neben § 131 (Beispiele):** Anteil: die Anmerkung der Versteigerung ist `offen`, die der Zwangsverwaltung nur bei offener Wertung, ohne andere Bestimmung angeordnet; Baurecht: der Vorrang aus dem Erlös `offen`, aus den Erträgnissen ohne andere Bestimmung `besteht`, bei anderer Bestimmung ‚nicht geregelt‘; eine nicht ordentliche Rechtshandlung nach der Anmerkung ist beim Baurecht `offen`, bei der Zwangsverwaltung nach der Zustellung mit offener Wertung ebenso, ohne andere Bestimmung unwirksam. -/
theorem liegenschaft238_beispiele :
    anmerkung137 (.anteil false) 7 3 .anordnung = .offen ∧ Zwangsverwaltung97.anmerkung98 .offen (.anteil false) = .offen ∧
    Zwangsverwaltung97.anmerkung98 .nein (.anteil false) = .besteht ∧
    vorrang138 .baurecht (some 10) .buecherlichesRecht 20 = .offen ∧
    Wirkung102.vorrang104 .nein .baurecht (some 10) .buecherlichesRecht 20 = .besteht ∧
    Wirkung102.vorrang104 .ja .baurecht (some 10) .buecherlichesRecht 20 = .nichtGeregelt ∧
    unwirksam138 { musterEinleitung133 with gegenstand := .baurecht } 120 .glaeubiger true .nein false = .offen ∧
    Zwangsverwaltung97.unwirksam98a .offen { musterEinleitung133 with gegenstand := .baurecht }.alsZwangsverwaltung (kt 2026 12 10) true .nein
      = some .offen ∧
    Zwangsverwaltung97.unwirksam98a .nein { musterEinleitung133 with gegenstand := .baurecht }.alsZwangsverwaltung (kt 2026 12 10) true .nein
      = some .besteht := by decide +kernel

end AustrianLawLean.EO.Versteigerung133
