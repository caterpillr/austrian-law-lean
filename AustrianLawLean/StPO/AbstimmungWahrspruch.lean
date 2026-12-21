import AustrianLawLean.StPO.BeratungGeschworene
import AustrianLawLean.StPO.RechtsmittelGeschworenengericht
import AustrianLawLean.StPO.SenatAbstimmung
import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft

/-!
# Abstimmung und Wahrspruch der Geschworenen (§§ 330, 331 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 330 (`NOR12036966`), § 331 (`NOR12036967`).

Das Modul rechnet, **wie die Geschworenen abstimmen und wie der Wahrspruch aufgezeichnet wird** (§ 330: mündliche Umfrage mit dem Obmann zuletzt, ‚ja‘ oder ‚nein‘ oder teilweise Bejahung mit kurz beigefügter Beschränkung, keine teilweise Verneinung; § 331 Abs 1: Bejahung nur mit mehr als der Hälfte der Stimmen, bei Gleichstand die günstigere Meinung, Enthaltung der überstimmten Geschworenen bei Zusatzfragen; Abs 2: zwei Niederschriften der Fragen mit Antwort, Beschränkung und Stimmenverhältnis, keine Radierungen; Abs 3: die Niederschrift der Erwägungen je Frage; Abs 4: schriftliche Benachrichtigung des Vorsitzenden). Die Mehrheitsrechnung ist über Brücken zu `SenatAbstimmung.entscheidung` (§ 41) und `SenatAbstimmung.stimmenMitEnthaltungen` (§ 42 Abs 3) mit der Abstimmung der Senate verbunden; die Rechtsprechung zur Niederschrift als Anfechtungsgegenstand knüpft an `RechtsmittelGeschworenengericht.Nichtigkeitsgrund345` an. Alle Wertungen und Tatsachen sind Eingaben; die Zahl der Geschworenen (acht) folgt aus der Besetzung des Schwurgerichts.

Zitate:
* **§ 330 StPO:**
  * § 330 Abs 1: „Der Obmann der Geschworenen läßt über die einzelnen Fragen der Reihe nach mündlich abstimmen, indem er jeden Geschworenen um seine Meinung befragt; er selbst gibt seine Stimme zuletzt ab.“
  * § 330 Abs 2 Satz 1: „Die Geschworenen stimmen über jede Frage mit … ja … oder … nein … ab; doch ist ihnen auch gestattet, eine Frage nur teilweise zu bejahen.“
  * § 330 Abs 2 Satz 2: „In diesem Fall ist die Beschränkung kurz beizufügen (zum Beispiel: … Ja, aber nicht mit diesen oder jenen in der Frage enthaltenen Umständen … ).“
* **§ 331 StPO:**
  * § 331 Abs 1 Satz 1: „Zur Bejahung der an die Geschworenen gerichteten Fragen ist absolute Stimmenmehrheit, das ist mehr als die Hälfte sämtlicher Stimmen, erforderlich; bei Stimmengleichheit gibt die dem Angeklagten günstigere Meinung den Ausschlag.“
  * § 331 Abs 1 Satz 2: „Ist eine Schuldfrage zuungunsten des Angeklagten bejaht worden, so können sich die überstimmten Geschworenen der Abstimmung über die für diesen Fall gestellten Zusatzfragen enthalten; ihre Stimmen werden dann den dem Angeklagten günstigsten zugezählt.“
  * § 331 Abs 2 Satz 1: „Der Obmann zählt die Stimmen und schreibt in zwei Niederschriften der Fragen neben jede Frage, je nachdem sie durch die Geschworenen beantwortet worden ist, … ja … oder … nein … , mit den allfälligen Beschränkungen, unter Angabe des Stimmenverhältnisses und unterschreibt diese Aufzeichnung des Wahrspruches der Geschworenen.“
  * § 331 Abs 2 Satz 2: „Es dürfen darin keine Radierungen vorkommen; Ausstreichungen, Randbemerkungen oder Einschaltungen müssen vom Obmanne durch eine von ihm unterschriebene Bemerkung ausdrücklich genehmigt sein.“
  * § 331 Abs 3 Satz 1: „Nach Beendigung der Abstimmung hat der Obmann in einer kurzen Niederschrift, gesondert für jede Frage, die Erwägungen anzugeben, von denen die Mehrheit der Geschworenen bei der Beantwortung dieser Frage ausgegangen ist.“
  * § 331 Abs 3 Satz 2: „Die Niederschrift ist im Einvernehmen mit diesen Geschworenen abzufassen und vom Obmanne zu unterfertigen.“
  * § 331 Abs 4: „Der Obmann der Geschworenen benachrichtigt sodann den Vorsitzenden des Schwurgerichtshofes schriftlich von der Beendigung der Abstimmung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 330: 29 Treffer, davon die ersten 10 gespeichert und gelesen (die übrigen 19 nicht gelesen); § 331: 35 Treffer, davon die ersten 10 gespeichert und gelesen (die übrigen 25 nicht gelesen). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0100662** (`ECLI:AT:OGH0002:1978:RS0100662`, 10Os85/78; 9Os197/78; 13Os136/79; 10Os184/80; 13Os3/81; 9Os11/83; 10Os142/83; 12Os118/83; 12Os142/85; 14Os121/88; 16Os4/89; 15Os56/92; 14Os41/93; 13Os115/93 (13Os116/93); 15Os130/93; 13Os145/95 (13Os146/95); 11Os54/04; 11Os125/05z; 15Os128/06x; 11Os61/08t; 12Os11/09y; 15Os38/19f; 2019-05-29; zu § 330): »Keine Eventualfrage nach "einfachem" Raub (§ 142 StGB), weil diese Variante schon durch die Einschränkung (gemäß § 330 Abs 2 StPO) "nicht unter Verwendung einer Waffe" beantwortet werden kann.« Gerechnet in `eventualfrageNachGrunddelikt`.
* **OGH RS0100786** (`ECLI:AT:OGH0002:1979:RS0100786`, 12Os84/79; 14Os68/14b; 2014-08-12; zu § 330): »Teilweise Verneinung von Fragen ist nicht gestattet.« Gerechnet in `stimmabgabeZulaessig`.
* **OGH RS0100956** (`ECLI:AT:OGH0002:1974:RS0100956`, 13Os142/73; 12Os133/74; 11Os27/76; 12Os16/77; 10Os28/77; 12Os119/77; 9Os129/77; 10Os156/77; 9Os191/80; 9Os52/81; 12Os26/81; 10Os99/82; 9Os154/84; 13Os197/85; 11Os9/87; 13Os122/87; 14Os94/90; 14Os8/92; 11Os100/92 (11Os101/92); 12Os35/93 (12Os36/93); 15Os140/93; 14Os146/93; 14Os116/17s; 2018-02-13; zu § 330): »Bei Mittätern gereicht die Zusammenfassung des Anklagevorwurfs in einer einzigen (kumulativen) Hauptfrage dann nicht zum Nachteil, wenn die Geschwornen gemäß § 330 Abs 2 StPO die Möglichkeit haben, die Hauptfrage auch nur teilweise, also etwa nur hinsichtlich einzelner Angeklagter, zu bejahen.« Gerechnet in `kumulativfrageBeiMittaeternNachteilig`.
* **OGH RS0101107** (`ECLI:AT:OGH0002:1992:RS0101107`, 11Os156/91; 13Os16/16a; 13Os85/20d; 2021-02-17; zu § 330): »Mit der Bejahung der Hauptfrage werden korrespondierende Eventualfragen gegenstandslos und dürfen daher nicht mehr beantwortet werden.« Gerechnet in `eventualfrageNochZuBeantworten`.
* **OGH RS0100809** (`ECLI:AT:OGH0002:1989:RS0100809`, 15Os141/88; 14Os94/90; 14Os23/91; 14Os81/91; 14Os58/91; 12Os147/91; 16Os64/91; 14Os8/92; 14Os56/92; 13Os76/92; 14Os34/93; 14Os142/93; 13Os187/93; 13Os67/94; 15Os103/94; 15Os17/95; 13Os51/95; 14Os124/96; 14Os113/96; 12Os73/97; 15Os108/99; 13Os16/11v; 13Os90/12b; 11Os79/14y; 12Os69/15m; 14Os6/17i; 13Os41/20h; 13Os85/20d; 12Os41/21b; 13Os72/22w; 13Os10/23d; 14Os88/25k; 15Os106/25i; 2025-10-15; zu § 331): »Bei der Überprüfung einer Tatsachenrüge (Z 10 a) kommt es nicht auf die Stichhältigkeit der von den Geschwornen deklarierten Erwägungen (§ 331 Abs 3 StPO), sondern ausschließlich darauf an, ob sich für den Obersten Gerichtshof selbst aus den damit relevierten Verfahrensergebnissen erhebliche Zweifel an der Richtigkeit der dem Verdikt zugrunde liegenden Beweiswürdigung ergeben.« Gerechnet in `tatsachenruegeUndNiederschrift`.
* **OGH RS0100828** (`ECLI:AT:OGH0002:1995:RS0100828`, 11Os161/94; 14Os134/02; 11Os133/24d; 11Os120/25v; 2026-01-13; zu § 331): »Das Fehlen einer ausreichenden Begründung des Wahrspruches in der Niederschrift kann - mangels einer Verpflichtung der Geschworenen zur Begründung ihres Wahrspruches nach Art eines schöffengerichtlichen Urteils - niemals Urteilsnichtigkeit begründen.« Gerechnet in `nichtigkeitWegenUnzureichenderBegruendung`.
* **OGH RS0100917** (`ECLI:AT:OGH0002:1973:RS0100917`, 13Os8/73; 13Os144/74; 9Os139/76; 10Os83/77; 10Os141/77; 10Os1/80; 12Os26/81; 9Os147/83; 13Os177/84; 11Os4/85; 10Os167/86; 9Os30/87; 14Os23/91; 14Os172/93; 14Os85/94; 12Os157/94; 11Os61/95; 15Os101/95; 11Os168/95; 13Os108/00; 11Os8/02; 12Os89/03; 15Os73/07k; 12Os191/08t; 15Os49/10k; 13Os69/21b; 13Os28/23a; 11Os120/25v; 2026-01-13; zu § 331): »Der Inhalt der gemäß dem § 331 Abs 3 StPO vom Obmann der Geschwornen zu verfassenden Niederschrift gehört nicht zum Wahrspruch der Geschwornen. Er ist demnach auch nicht unter den Begriff der "Antwort" im Sinne des § 345 Abs 1 Z 9 StPO zu zählen. Der Inhalt der Niederschrift kann daher weder im Rahmen der Z 9 des § 345 Abs 1 StPO, noch eines anderen Nichtigkeitsgrundes erörtert und wegen Undeutlichkeit, Unvollständigkeit oder inneren Widerspruchs angefochten werden.« Gerechnet in `niederschriftAlsAnfechtungsgegenstand`.
* **OGH RS0100945** (`ECLI:AT:OGH0002:1951:RS0100945`, 5Os324/51; 9Os134/58; 5Os1295/54; 5Os767/55; 7Os272/58; 7Os277/59; 8Os102/61; 9Os464/60; 7Os250/61; 10Os3/62; 10Os86/66; 9Os55/67; 12Os295/69; 11Os92/70; 12Os154/71; 9Os65/72; 9Os46/72; 9Os100/72; 9Os40/73; 13Os84/73; 10Os41/74; 10Os78/74; 11Os102/74; 13Os144/74; 9Os7/75; 9Os175/75; 11Os156/76; 10Os120/77; 9Os203/77; 10Os1/80; 9Os54/80; 11Os96/81; 12Os26/81; 9Os112/81; 9Os188/80; 11Os151/81; 9Os48/82; 10Os3/82; 12Os124/82; 13Os106/83; 11Os144/83; 12Os59/83; 9Os29/84; 9Os78/84; 10Os111/85; 11Os170/85; 12Os189/85; 12Os192/85; 11Os207/85; 11Os23/86; 9Os46/86; 9Os132/85; 13Os187/86; 9Os30/87; 15Os163/87; 14Os169/89; 13Os153/90 (13Os154/90); 13Os143/90; 14Os23/91; 12Os23/91; 11Os75/91; 15Os28/93; 12Os31/93; 14Os41/93; 14Os40/93; 13Os73/93; 15Os75/93 (15Os76/93); 11Os99/93; 15Os168/93; 11Os165/93; 11Os161/94; 14Os45/95; 11Os61/95; 11Os87/95; 15Os101/95; 11Os168/95; 15Os52/99; 11Os34/00; 15Os46/03; 11Os79/03; 12Os89/03; 15Os45/04; 11Os99/05a; 13Os61/09h; 14Os79/09p; 11Os24/11f; 12Os12/15d; 13Os37/16i; 15Os100/17w; 13Os22/18m; 12Os70/18p; 14Os85/20m; 12Os56/20g (12Os107/20g); 12Os62/21s; 11Os151/24a; 11Os120/25v; 2026-01-13; zu § 331): »Der Nichtigkeitsgrund nach § 345 Abs 1 Z 9 StPO kann ausschließlich aus dem Wahrspruch der Geschwornen selbst abgeleitet werden, niemals aber aus der von dem Obmann der Geschwornen gemäß § 331 Abs 3 StPO zu verfassenden Niederschrift. Definition des Begriffes "Wahrspruch der Geschwornen".« Gerechnet in `niederschriftAlsAnfechtungsgegenstand`.
* **OGH RS0101019** (`ECLI:AT:OGH0002:1994:RS0101019`, 14Os146/93; 13Os89/09a; 11Os12/16y; 11Os133/24d; 2024-12-17; zu § 331): »Der Wahrspruch der Geschworenen bedarf - anders als Urteile von Einzelrichtern oder eines Schöffengerichtes - keiner Begründung. Zweck dieser kurzen Niederschrift, in der die Laien ihre Erwägungen nur in Schlagworten angeben müssen, ist vielmehr, dem Schwurgerichtshof Klarheit darüber zu verschaffen, ob sie die Fragen nicht offenbar missverstanden haben. Der Umstand, dass die Niederschrift keine ausreichende Begründung des Wahrspruches enthält, kann Nichtigkeit jedoch niemals bewirken.« Gerechnet in `nichtigkeitWegenUnzureichenderBegruendung`.
* **OGH RS0115549** (`ECLI:AT:OGH0002:2001:RS0115549`, 13Os36/01; 12Os132/03; 11Os161/03; 12Os8/04; 11Os57/04; 15Os87/04; 13Os59/05h; 12Os31/06k; 11Os30/06f; 13Os44/06d; 11Os82/06b; 14Os148/06f; 15Os14/07h; 11Os31/07d; 13Os50/07p; 15Os45/07t; 13Os67/07p; 14Os111/07s; 14Os2/08p; 14Os44/08i; 11Os61/08t; 15Os52/08y; 13Os85/08m; 11Os73/08g; 12Os188/08a; 13Os49/09v; 13Os39/09y; 14Os79/09p; 11Os114/10i; 14Os156/10p; 12Os14/11t; 13Os16/11v; 11Os25/11b; 11Os22/12p; 14Os6/12g; 15Os55/12w; 12Os60/12h; 14Os18/14z; 11Os79/14y; 12Os12/15d; 15Os7/16t; 14Os6/17i; 12Os85/17t; 13Os22/18m; 11Os100/18t; 15Os64/19d; 14Os139/19a; 13Os41/20h; 12Os67/20z (12Os68/20x); 12Os86/20v (12Os87/20s; 12Os88/20p); 13Os85/20d; 13Os52/21b (13Os64/21t); 12Os41/21b; 15Os125/21b; 14Os76/22s; 15Os52/22v; 13Os72/22w; 13Os10/23d; 15Os103/23w; 12Os46/23s; 14Os118/23v; 11Os68/24w; 12Os50/25g (12Os75/25h); 15Os106/25i; 12Os93/26g; 2026-09-15; zu § 331): »Weil die Niederschrift der Geschworenen eine kurze Begründung für ihre Beweiswürdigung darstellt, kann sie nicht gleichzeitig deren Gegenstand bilden. Obwohl sie dem Hauptverhandlungsprotokoll anzuschließen ist (§ 332 Abs 6 StPO) und solcherart zu "den Akten" gehört, kann eine Tatsachenrüge (Z 10a) darauf nicht gegründet werden.« Gerechnet in `tatsachenruegeUndNiederschrift`.
* **OGH RS0118017** (`ECLI:AT:OGH0002:2003:RS0118017`, 14Os76/03; 12Os2/04; 13Os44/06d; 13Os50/07p; 14Os44/08i; 13Os83/08t; 11Os88/20f; 2020-12-28; zu § 331): »Der Inhalt der im § 331 Abs 3 StPO bezeichneten Niederschrift kann nur über eine Anfechtung aus Z 10 erster Fall zur Urteilsnichtigkeit führen (vgl § 332 Abs 4 zweiter Fall (= Teilsatz) StPO).« Gerechnet in `niederschriftAlsAnfechtungsgegenstand`.
* **OGH RS0118546** (`ECLI:AT:OGH0002:2004:RS0118546`, 12Os132/03; 15Os45/04; 11Os44/04; 12Os47/04; 13Os120/04; 12Os148/04; 13Os44/06d; 13Os3/08b; 14Os44/08i; 12Os1/09b; 12Os60/12h; 12Os108/15x; 11Os12/16y; 15Os100/17w; 14Os104/17a; 12Os70/18p; 2018-10-11; zu § 331): »Ein Widerspruch zwischen Niederschrift (§ 331 Abs 3 StPO) und Wahrspruch ohne Verbesserungsauftrag ist unter dem Aspekt der Nichtigkeitsgründe bedeutungslos.« Gerechnet in `niederschriftAlsAnfechtungsgegenstand`.
* **OGH RS0100846** (`ECLI:AT:OGH0002:1972:RS0100846`, 13Os40/72; 13Os81/72; 13Os8/73; 10Os120/72; 11Os177/76; 10Os28/77; 10Os1/80; 13Os43/80; 9Os48/82; 9Os92/82; 12Os101/83; 12Os79/83; 11Os84/84; 11Os137/85; 9Os186/85; 11Os25/86; 11Os31/87; 12Os115/87; 11Os4/88; 14Os95/89; 14Os115/89 (14Os116/89); 14Os94/90; 12Os138/90; 12Os115/91; 15Os5/92; 14Os56/92; 11Os100/92 (11Os101/92); 13Os133/92; 14Os110/92; 13Os7/93; 14Os146/93; 13Os182/94; 15Os17/95; 11Os163/94; 13Os51/95; 11Os46/95; 15Os101/95; 13Os45/00 (13Os47/00); 14Os134/02; 14Os41/02; 15Os11/03; 14Os78/03; 12Os6/05g; 14Os4/09h; 13Os89/09a; 11Os210/09f; 14Os131/10m; 13Os25/12v; 12Os101/15t; 12Os13/18f; 13Os115/18p; 13Os85/20d; 13Os28/23a; 12Os144/23b; 11Os120/25v; 2026-01-13; zu § 342): »Die Niederschrift nach § 331 Abs 3 StPO gehört nicht zum Wahrspruch. Ihr Inhalt kann daher niemals zum Gegenstand einer Nichtigkeitsbeschwerde und schon gar nicht einer Rechtsrüge nach § 345 Abs 1 Z 12 StPO gemacht werden.« Gerechnet in `niederschriftAlsAnfechtungsgegenstand`.

Gelesen und nicht übernommen:
* RS0100654 (OGH, zu § 330): Der Rechtssatz stützt die Ermessensentscheidung des Schwurgerichtshofs über die Zusammenfassung von Tatsachen in einer Frage (§ 317 Abs 2) und verweist auf die teilweise Bejahung; die Gedankenlinie rechnet schon `kumulativfrageBeiMittaeternNachteilig` (RS0100956), eine eigene Voraussetzung enthält er nicht.
* RS0100777 (OGH, zu § 330): Der Rechtssatz lautet nur „Unterbliebene Belehrung über die Möglichkeit der teilweisen Beantwortung der Fragen“ (Stichwort ohne Satzaussage); die Belehrung über die teilweise Beantwortung rechnet `StPO.RechtsbelehrungGeschworene` (RS0123256).
* RS0118085 (OGH, zu § 330): Der Rechtssatz zur besonderen Hauptfrage bei Merkmalen der Anklage, die von der Hauptfrage abweichen, ist in `StPO.FragenArtenGeschworene.besondereHauptfrageZuStellen` gerechnet (Paket 12).
* RS0120164 (OGH, zu § 330): Der Rechtssatz liefert nur Anhaltspunkte für die Beurteilung im Einzelfall, aber keine feste Voraussetzung oder Rechtsfolge, die sich als Rechnung eingeben ließe.
* RS0122944 (OGH, zu § 330): Anforderung an die Ausführung einer Fragenrüge (Darlegung, warum entgegen §§ 317 Abs 2 und 330 Abs 2 eine Hauptfrage nach schwerem Raub ohne uneigentliche Zusatzfrage unzulässig gewesen sein soll); in Paket 12 behandelt und keine Voraussetzung eines Nichtigkeitsgrundes.
* RS0123256 (OGH, zu § 330): Die unterbliebene Belehrung über die Möglichkeit der teilweisen Bejahung (§ 330 Abs 2) ist in `StPO.RechtsbelehrungGeschworene.nichtigkeitWegenMangel` gerechnet (Paket 12).
* RS0127264 (OGH, zu § 330): In `StPO.BeratungGeschworene.abweichendeSachverhaltsannahme` gerechnet (zu § 325).

## Spannungen

### Niederschrift der Erwägungen: Anfechtung nur über Z 10 erster Fall (RS0118017, RS0100917)
**Art:** Einschränkung

**Wortlaut:** § 332 Abs 4: „oder mit dem Inhalte der im § 331 Abs. 3 bezeichneten Niederschrift in Widerspruch steht“ (NOR12036968)

**Rechtsprechung:** OGH RS0118017 (`ECLI:AT:OGH0002:2003:RS0118017`), zuletzt 2020-12-28: »Der Inhalt der im § 331 Abs 3 StPO bezeichneten Niederschrift kann nur über eine Anfechtung aus Z 10 erster Fall zur Urteilsnichtigkeit führen (vgl § 332 Abs 4 zweiter Fall (= Teilsatz) StPO).«

**Modell:** Der Wortlaut des § 332 Abs 4 nennt den Widerspruch zwischen Wahrspruch und Niederschrift als Anlass für den Verbesserungsauftrag; dass die Niederschrift nicht zum Wahrspruch gehört und ihr Inhalt nur über die Z 10 angefochten werden kann, steht dort nicht. Das Modell rechnet `niederschriftAlsAnfechtungsgegenstand`: Für alle Nichtigkeitsgründe außer Z 10 ist die Anfechtung des Inhalts der Niederschrift ausgeschlossen; für die Z 10 nur dann nicht, wenn die Anfechtung den ersten Fall betrifft (Wertung als Eingabe). Ein Widerspruch zwischen Niederschrift und Wahrspruch ohne Verbesserungsauftrag ist nach RS0118546 bedeutungslos.

### Niederschrift ohne ausreichende Begründung: niemals Nichtigkeit (RS0100828, RS0101019)
**Art:** Ergänzung

**Wortlaut:** § 331 Abs 3 Satz 1: „Nach Beendigung der Abstimmung hat der Obmann in einer kurzen Niederschrift, gesondert für jede Frage, die Erwägungen anzugeben, von denen die Mehrheit der Geschworenen bei der Beantwortung dieser Frage ausgegangen ist.“ (NOR12036967)

**Rechtsprechung:** OGH RS0100828 (`ECLI:AT:OGH0002:1995:RS0100828`), zuletzt 2026-01-13: »Das Fehlen einer ausreichenden Begründung des Wahrspruches in der Niederschrift kann - mangels einer Verpflichtung der Geschworenen zur Begründung ihres Wahrspruches nach Art eines schöffengerichtlichen Urteils - niemals Urteilsnichtigkeit begründen.«

**Modell:** Der Wortlaut verlangt die Angabe der Erwägungen, sagt aber nichts zur Folge einer ungenügenden Angabe. Das Modell rechnet `nichtigkeitWegenUnzureichenderBegruendung`: Ist die Begründung der Niederschrift unzureichend, ist die Nichtigkeit ausgeschlossen. Die Erwägungen je Frage und die Unterfertigung rechnen `erwaegungenGesondertJeFrage` und `niederschriftEinvernehmenUndUnterfertigt` getrennt davon.

### Teilweise Verneinung: nicht gestattet (RS0100786)
**Art:** Ergänzung

**Wortlaut:** § 330 Abs 2 Satz 1: „Die Geschworenen stimmen über jede Frage mit „ja“ oder „nein“ ab; doch ist ihnen auch gestattet, eine Frage nur teilweise zu bejahen.“ (NOR12036966)

**Rechtsprechung:** OGH RS0100786 (`ECLI:AT:OGH0002:1979:RS0100786`), zuletzt 2014-08-12: »Teilweise Verneinung von Fragen ist nicht gestattet.«

**Modell:** Der Wortlaut gestattet die teilweise Bejahung und sagt zur teilweisen Verneinung nichts. Das Modell nimmt die Stimmabgaben als Aufzählungstyp (`Stimmabgabe`): `stimmabgabeZulaessig` rechnet die teilweise Verneinung nach dem Rechtssatz als ausgeschlossen, ‚ja‘, ‚nein‘ und die teilweise Bejahung als zulässig.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Zählung der teilweisen Bejahung (§ 331 Abs 1 Satz 1):** Wie eine nur teilweise Bejahung als Stimme zählt (für die Frage mit der Beschränkung oder nicht), sagt der Wortlaut nicht; `frageBejaht` rechnet mit den Zahlen der Ja- und Nein-Stimmen, die Zuordnung der teilweisen Bejahung ist Eingabe.
* **Günstigere Meinung bei Gleichstand (§ 331 Abs 1 Satz 1):** Welche Antwort die dem Angeklagten günstigere Meinung ist (‚ja‘ oder ‚nein‘), hängt von der Frage ab (bei der Schuldfrage ‚nein‘, bei einer Frage nach einem Rechtfertigungsgrund ‚ja‘); das Modell nimmt es als Eingabe (`frageBejaht`).
* **Zusatzfragen bei Enthaltung (§ 331 Abs 1 Satz 2):** Ob die Zusatzfrage zu Gunsten oder zu Ungunsten des Angeklagten formuliert ist, bestimmt, welche Stimmen die „günstigsten“ sind; das Modell rechnet beide Zuordnungen (`zusatzfrageBejaht`, Brücke `enthaltung_wie_senat_bruecke`); Enthaltungen zählen dabei nur, wenn die Voraussetzungen des Satzes 2 vorliegen (`enthaltungErlaubt`), sonst rechnet `zusatzfrageBejaht` nichts (‚nicht geregelt‘).

## Befunde

* **Abstimmung (`abstimmung_330_beispiele`):** Die Umfrage mit allen acht Geschworenen, jeder einmal und der Obmann zuletzt; ‚ja‘, ‚nein‘ und teilweise Bejahung mit beigefügter Beschränkung zulässig, teilweise Verneinung nicht; die Eventualfrage nach Bejahung der Hauptfrage oder bei möglicher Einschränkung; die Kumulativfrage bei Mittätern.
* **Mehrheit und Enthaltung (`frage_331_abs1_beispiele`, `frage_bejaht_wie_senatsentscheidung_bruecke`, `enthaltung_wie_senat_bruecke`):** Fünf von acht bejahen, vier zu vier entscheidet die günstigere Meinung; eine falsche Stimmensumme ist nicht geregelt; Enthaltungen werden den günstigeren Stimmen zugezählt; beide Rechnungen stimmen für alle Verteilungen mit der Entscheidung des Senats nach §§ 41 und 42 überein.
* **Aufzeichnung und Niederschrift (`aufzeichnung_331_beispiele`):** Zwei Niederschriften, Radierungen nie, andere Veränderungen nur mit Genehmigung des Obmanns, Erwägungen je Frage, Einvernehmen und Unterfertigung, schriftliche Benachrichtigung; unzureichende Begründung begründet nie Nichtigkeit; die Niederschrift ist nur über Z 10 erster Fall anfechtbar; die Tatsachenrüge kann sich nicht auf sie stützen.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Die Zahl der Geschworenen (acht) folgt aus der Besetzung des Schwurgerichts; die Rechnung der Mehrheit gilt für die Abstimmung über jede Frage mit allen Stimmen.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix des Reviews): 63 Mutanten, 62 gültig, 62 getötet, 0 überlebt, 1 ungültig. Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `stimmabgabeZulaessig`, `kumulativfrageBeiMittaeternNachteilig`, `niederschriftAlsAnfechtungsgegenstand`.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 330, 331 StPO, OGH RS0100662, RS0100786, RS0100956, RS0101107, RS0100809, RS0100828, RS0100917, RS0100945, RS0101019, RS0115549, RS0118017, RS0118546, RS0100846 | `abstimmung_330_beispiele`, `frage_bejaht_wie_senatsentscheidung_bruecke`, `frage_331_abs1_beispiele`, `enthaltung_wie_senat_bruecke`, `aufzeichnung_331_beispiele`

namespace AustrianLawLean.StPO.AbstimmungWahrspruch

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.Nichtigkeitsgruende (z5aTatsachenruege)
open AustrianLawLean.StPO.RechtsmittelGeschworenengericht (Nichtigkeitsgrund345)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Gerichtsbesetzung)
open AustrianLawLean.StPO.SenatAbstimmung (entscheidung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 330: Die Abstimmung -/

/-- § 330 Abs 1: Der Obmann der Geschworenen lässt über die einzelnen Fragen der Reihe nach mündlich abstimmen, indem er jeden Geschworenen um seine Meinung befragt; er selbst gibt seine Stimme zuletzt ab.
    Die Befragten sind die Geschworenen in der Reihenfolge der Umfrage (jeder mit einer Nummer): Es sind so viele, wie das Schwurgericht Geschworene hat, jeder wird genau einmal befragt, und der Obmann steht an letzter Stelle
    (`besteht`). Ist die Liste nicht so lang oder kommt jemand nicht genau einmal vor, ist die Vorschrift nicht erfüllt (`ausgeschlossen`); der Obmann gehört dabei zu den Befragten.
    * @key p330/abs1 -/
def umfrageErfuellt (befragte : List Nat) (obmann : Nat) : Ausgang :=
  if befragte.length = Gerichtsbesetzung.schwurgericht.laien && befragte.all (fun g => befragte.count g == 1) && befragte.getLast? == some obmann then .besteht
  else .ausgeschlossen

/-- Mögliche Stimmabgaben des einzelnen Geschworenen zu einer Frage (§ 330 Abs 2): ja, nein, die Frage nur teilweise bejahen oder (unzulässig) nur teilweise verneinen. -/
inductive Stimmabgabe where
  | ja
  | nein
  | teilweiseBejaht
  | teilweiseVerneint
  deriving DecidableEq, Repr

/-- § 330 Abs 2 Satz 1 mit RS0100786: Die Geschworenen stimmen über jede Frage mit ‚ja‘ oder ‚nein‘ ab; doch ist ihnen auch gestattet, eine Frage nur teilweise zu bejahen. Eine teilweise Verneinung ist nicht
    gestattet (RS0100786): sie ist `ausgeschlossen`; die anderen drei Stimmabgaben sind zulässig (`besteht`).
    * @key p330/abs2/satz1
    * Rechtsprechung zu § 330. -/
def stimmabgabeZulaessig : Stimmabgabe → Ausgang
  | .ja | .nein | .teilweiseBejaht => .besteht
  | .teilweiseVerneint => .ausgeschlossen

/-- § 330 Abs 2 Satz 2: Bejaht ein Geschworener die Frage nur teilweise, ist die Beschränkung kurz beizufügen (zum Beispiel ‚Ja, aber nicht mit diesen oder jenen in der Frage enthaltenen Umständen‘): Bei der teilweisen
    Bejahung ist die Vorschrift erfüllt, wenn die Beschränkung beigefügt ist (`besteht`), sonst verletzt (`ausgeschlossen`); bei anderen Stimmabgaben sagt der Satz nichts (`nichtGeregelt`).
    * @key p330/abs2/satz2 -/
def beschraenkungBeigefuegt (a : Stimmabgabe) (beschraenkungKurzBeigefuegt : Bool) : Ausgang :=
  match a with
  | .teilweiseBejaht => if beschraenkungKurzBeigefuegt then .besteht else .ausgeschlossen
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0101107) zu § 330: Mit der Bejahung der Hauptfrage werden korrespondierende Eventualfragen gegenstandslos und dürfen nicht mehr beantwortet werden: Ist die Hauptfrage bejaht, ist die
    Beantwortung der Eventualfrage `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 330. -/
def eventualfrageNochZuBeantworten (hauptfrageBejaht : Bool) : Ausgang :=
  if hauptfrageBejaht then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100662) zu § 330: Eine Eventualfrage nach dem Grunddelikt (etwa nach einfachem Raub neben der Hauptfrage nach dem schweren Raub, bei dem die Waffenverwendung ein Merkmal ist) ist nicht zu stellen,
    wenn diese Variante schon durch die Einschränkung nach § 330 Abs 2 (‚nicht unter Verwendung einer Waffe‘) beantwortet werden kann: Dann ist die Eventualfrage `ausgeschlossen`; sonst sagt der Rechtssatz nichts
    (`nichtGeregelt`).
    * Rechtsprechung zu § 330. -/
def eventualfrageNachGrunddelikt (durchEinschraenkungDerHauptfrageBeantwortbar : Bool) : Ausgang :=
  if durchEinschraenkungDerHauptfrageBeantwortbar then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100956) zu § 330: Bei Mittätern gereicht die Zusammenfassung des Anklagevorwurfs in einer einzigen (kumulativen) Hauptfrage dann nicht zum Nachteil, wenn die Geschworenen nach § 330 Abs 2 die
    Möglichkeit haben, die Hauptfrage auch nur teilweise, etwa nur hinsichtlich einzelner Angeklagter, zu bejahen (hinreichende Bedingung für ‚kein Nachteil‘: Ist die Möglichkeit gegeben, `ausgeschlossen`; sonst sagt
    der Rechtssatz nichts, `nichtGeregelt`; offen bleibt `offen`). Der Fall verschiedener Täter ohne diese Möglichkeit ist mit der Wertung eingegeben.
    * Rechtsprechung zu § 330. -/
def kumulativfrageBeiMittaeternNachteilig (teilweiseBejahungMoeglich : Wertung) : Ausgang :=
  vonWertungVerbot teilweiseBejahungMoeglich

/-- Beispiele zu § 330: Umfrage (acht Geschworene, jeder genau einmal, Obmann zuletzt), zulässige Stimmabgaben (keine teilweise Verneinung), Beschränkung bei teilweiser Bejahung, Eventualfragen nach bejahter
    Hauptfrage und beim Grunddelikt, Kumulativfrage bei Mittätern. -/
theorem abstimmung_330_beispiele :
    umfrageErfuellt [1, 2, 3, 4, 5, 6, 7, 8] 8 = .besteht ∧ umfrageErfuellt [8, 2, 3, 4, 5, 6, 7, 1] 8 = .ausgeschlossen ∧
    umfrageErfuellt [1, 2, 3, 4, 5, 6, 7] 7 = .ausgeschlossen ∧ umfrageErfuellt [1, 2, 3, 4, 5, 6, 7, 8, 9] 9 = .ausgeschlossen ∧
    umfrageErfuellt [1, 2, 3, 4, 5, 6, 7, 7] 7 = .ausgeschlossen ∧ umfrageErfuellt [1, 2, 3, 4, 5, 6, 7, 8] 9 = .ausgeschlossen ∧
    stimmabgabeZulaessig .ja = .besteht ∧ stimmabgabeZulaessig .nein = .besteht ∧ stimmabgabeZulaessig .teilweiseBejaht = .besteht ∧
    stimmabgabeZulaessig .teilweiseVerneint = .ausgeschlossen ∧
    beschraenkungBeigefuegt .teilweiseBejaht true = .besteht ∧ beschraenkungBeigefuegt .teilweiseBejaht false = .ausgeschlossen ∧
    beschraenkungBeigefuegt .ja false = .nichtGeregelt ∧ beschraenkungBeigefuegt .teilweiseVerneint true = .nichtGeregelt ∧
    eventualfrageNochZuBeantworten true = .ausgeschlossen ∧ eventualfrageNochZuBeantworten false = .nichtGeregelt ∧
    eventualfrageNachGrunddelikt true = .ausgeschlossen ∧ eventualfrageNachGrunddelikt false = .nichtGeregelt ∧
    kumulativfrageBeiMittaeternNachteilig .ja = .ausgeschlossen ∧ kumulativfrageBeiMittaeternNachteilig .nein = .nichtGeregelt ∧
    kumulativfrageBeiMittaeternNachteilig .offen = .offen := by
  decide

/-! ## § 331 Abs 1: Mehrheit und Stimmenenthaltung -/

/-- § 331 Abs 1 Satz 1: Zur Bejahung der an die Geschworenen gerichteten Fragen ist absolute Stimmenmehrheit, das ist mehr als die Hälfte sämtlicher Stimmen, erforderlich; bei Stimmengleichheit gibt die dem
    Angeklagten günstigere Meinung den Ausschlag. Sämtliche Stimmen sind die der Geschworenen (so viele, wie das Schwurgericht hat); die Summe von Ja- und Nein-Stimmen muss das sein (sonst `nichtGeregelt`).
    Die Frage ist bejaht (`besteht`), wenn mehr als die Hälfte mit ‚ja‘ gestimmt hat, oder bei Gleichstand, wenn ‚ja‘ die dem Angeklagten günstigere Meinung ist (die Eingabe: etwa bei einer Frage nach einem
    Rechtfertigungsgrund ist ‚ja‘ günstiger, bei der Schuldfrage ‚nein‘); sonst ist sie nicht bejaht (`ausgeschlossen`). Stimmen für die teilweise Bejahung sind in der Rechnung mit der Zahl der Jastimmen eingegeben
    (der Wortlaut sagt nicht, wie sie zählen, siehe Spannungen).
    * @key p331/abs1/satz1 -/
def frageBejaht (jaStimmen neinStimmen : Nat) (jaIstDieGuenstigereMeinung : Bool) : Ausgang :=
  if jaStimmen + neinStimmen ≠ Gerichtsbesetzung.schwurgericht.laien then .nichtGeregelt
  else if Gerichtsbesetzung.schwurgericht.laien < 2 * jaStimmen then .besteht
  else if 2 * jaStimmen = Gerichtsbesetzung.schwurgericht.laien && jaIstDieGuenstigereMeinung then .besteht
  else .ausgeschlossen

/-- § 331 Abs 1 Satz 2 (Voraussetzung): Ist eine Schuldfrage zuungunsten des Angeklagten bejaht worden, so können sich die überstimmten Geschworenen der Abstimmung über die für diesen Fall gestellten Zusatzfragen
    enthalten. Die Ermächtigung besteht (hinreichende Bedingung, `besteht`), wenn die Schuldfrage zuungunsten bejaht worden ist, der Geschworene überstimmt wurde und die Zusatzfrage für diesen Fall gestellt ist;
    sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p331/abs1/satz2 -/
def enthaltungErlaubt (schuldfrageZuUngunstenBejaht ueberstimmt zusatzfrageFuerDiesenFallGestellt : Bool) : Ausgang :=
  hinreichend (schuldfrageZuUngunstenBejaht && ueberstimmt && zusatzfrageFuerDiesenFallGestellt)

/-- § 331 Abs 1 Satz 2 (Rechenfolge): Die Stimmen der sich enthaltenden Geschworenen werden den dem Angeklagten günstigsten zugezählt: Die Zahl der Stimmen für die dem Angeklagten günstigere Meinung steigt um die Zahl der
    Enthaltungen; die Zahl der Stimmen für die nachteiligere bleibt. Ergebnis ist das Paar (günstigere Stimmen, nachteiligere Stimmen). Für die Erfassung als Wahrspruch ist danach `frageBejaht` auf die zugezählten
    Stimmen anzuwenden.
    * @key p331/abs1/satz2 -/
def stimmenNachEnthaltung (guenstigereStimmen nachteiligereStimmen enthaltungen : Nat) : Nat × Nat :=
  (guenstigereStimmen + enthaltungen, nachteiligereStimmen)

/-- Die Zusatzfrage mit Enthaltungen im Ganzen: Zählt man die Enthaltungen den günstigeren Stimmen zu (`stimmenNachEnthaltung`), ist die Zusatzfrage bejaht, wenn auf die nachteiligere Meinung mehr als die Hälfte
    der Stimmen entfällt; bei Gleichstand gilt die günstigere. Ob ‚ja‘ die dem Angeklagten günstigere Meinung ist, ist die Eingabe (bei der Zusatzfrage nach einem Rechtfertigungsgrund ist es ‚ja‘, bei einer
    Zusatzfrage nach einem erschwerenden Umstand ‚nein‘). Enthaltungen zählen nur, wenn § 331 Abs 1 Satz 2 sie erlaubt (`enthaltungErlaubt` ergibt `besteht`: Schuldfrage zuungunsten bejaht, der Geschworene überstimmt,
    Zusatzfrage für diesen Fall gestellt); gibt es Enthaltungen ohne diese Erlaubnis, rechnet der Satz nichts (`nichtGeregelt`), weil die Enthaltung dann nicht zu den vorgesehenen Stimmen gehört. Ohne Enthaltungen
    hängt das Ergebnis nicht von der Erlaubnis ab.
    * @key p331/abs1/satz1
    * @key p331/abs1/satz2 -/
def zusatzfrageBejaht (schuldfrageZuUngunstenBejaht ueberstimmt zusatzfrageFuerDiesenFallGestellt : Bool)
    (jaStimmen neinStimmen enthaltungen : Nat) (jaIstDieGuenstigereMeinung : Bool) : Ausgang :=
  if 0 < enthaltungen ∧ enthaltungErlaubt schuldfrageZuUngunstenBejaht ueberstimmt zusatzfrageFuerDiesenFallGestellt ≠ .besteht then .nichtGeregelt
  else
    let zugezaehlt :=
      if jaIstDieGuenstigereMeinung then stimmenNachEnthaltung jaStimmen neinStimmen enthaltungen
      else (jaStimmen, neinStimmen + enthaltungen)
    frageBejaht zugezaehlt.1 zugezaehlt.2 jaIstDieGuenstigereMeinung

/-- Brücke zu § 41 (`SenatAbstimmung.entscheidung`): Für die Stimmen der Geschworenen stimmt `frageBejaht` mit der Entscheidung des Senats nach § 41 Abs 1 überein, wenn man die dem Angeklagten günstigere Meinung als
    Meinung 0 und die nachteiligere als Meinung 1 zählt: Die Frage ist genau dann zu ungunsten (nachteiligere Meinung) bejaht, wenn § 41 die Meinung 1 ergibt. Gerechnet für alle Verteilungen der acht Stimmen, in
    beiden Zuordnungen der Meinungen ‚ja‘ und ‚nein‘. -/
theorem frage_bejaht_wie_senatsentscheidung_bruecke :
    ∀ ja ∈ List.range (Gerichtsbesetzung.schwurgericht.laien + 1),
      (frageBejaht ja (Gerichtsbesetzung.schwurgericht.laien - ja) false = .besteht ↔
        entscheidung (List.replicate ja 1 ++ List.replicate (Gerichtsbesetzung.schwurgericht.laien - ja) 0) = some 1) ∧
      (frageBejaht ja (Gerichtsbesetzung.schwurgericht.laien - ja) true = .besteht ↔
        entscheidung (List.replicate ja 0 ++ List.replicate (Gerichtsbesetzung.schwurgericht.laien - ja) 1) ≠ some 1) := by
  decide

/-- Beispiele zu § 331 Abs 1: Mehrheit (fünf von acht), Gleichstand (vier zu vier: ‚ja‘ günstiger bejaht, sonst nicht), Minderheit, falsche Summe der Stimmen, Zugehörigkeit der Enthaltungen zu den günstigeren
    Stimmen, Voraussetzungen der Enthaltung. -/
theorem frage_331_abs1_beispiele :
    frageBejaht 5 3 false = .besteht ∧ frageBejaht 5 3 true = .besteht ∧ frageBejaht 4 4 true = .besteht ∧ frageBejaht 4 4 false = .ausgeschlossen ∧
    frageBejaht 3 5 true = .ausgeschlossen ∧ frageBejaht 3 5 false = .ausgeschlossen ∧ frageBejaht 8 0 false = .besteht ∧ frageBejaht 0 8 true = .ausgeschlossen ∧
    frageBejaht 4 3 true = .nichtGeregelt ∧ frageBejaht 5 4 false = .nichtGeregelt ∧
    enthaltungErlaubt true true true = .besteht ∧ enthaltungErlaubt false true true = .nichtGeregelt ∧ enthaltungErlaubt true false true = .nichtGeregelt ∧
    enthaltungErlaubt true true false = .nichtGeregelt ∧
    stimmenNachEnthaltung 3 5 2 = (5, 5) ∧ stimmenNachEnthaltung 0 3 0 = (0, 3) ∧
    zusatzfrageBejaht true true true 5 2 1 false = .besteht ∧ zusatzfrageBejaht true true true 4 3 1 false = .ausgeschlossen ∧ zusatzfrageBejaht true true true 3 4 1 false = .ausgeschlossen ∧ zusatzfrageBejaht true true true 3 4 1 true = .besteht ∧
    zusatzfrageBejaht true true true 4 3 1 true = .besteht ∧ zusatzfrageBejaht true true true 4 2 2 false = .ausgeschlossen ∧
    zusatzfrageBejaht true true true 1 5 2 true = .ausgeschlossen ∧ zusatzfrageBejaht true true true 0 3 5 true = .besteht ∧
    zusatzfrageBejaht false true true 5 2 1 false = .nichtGeregelt ∧ zusatzfrageBejaht true false true 5 2 1 false = .nichtGeregelt ∧
    zusatzfrageBejaht true true false 3 4 1 true = .nichtGeregelt ∧
    zusatzfrageBejaht false false false 3 5 0 false = frageBejaht 3 5 false ∧ zusatzfrageBejaht true true true 3 5 0 false = frageBejaht 3 5 false := by
  decide

/-- Brücke zu § 42 Abs 3 Satz 2 (`SenatAbstimmung.stimmenMitEnthaltungen`): Wer sich enthält, dessen Stimme wird bei § 42 der günstigsten abgegebenen Meinung zugezählt; § 331 Abs 1 Satz 2 zählt sie der dem Angeklagten
    günstigsten zu. Beide Rechnungen stimmen überein, solange mindestens eine Stimme für die günstigere Meinung abgegeben worden ist: Dann ist die Entscheidung nach § 41 mit den nach § 42 zugezählten Stimmen
    dieselbe wie mit den nach § 331 zugezählten. Gerechnet für alle Verteilungen mit bis zu sieben abgegebenen Stimmen und bis zu zwei Enthaltungen (Meinung 0 günstiger, Meinung 1 nachteiliger). -/
theorem enthaltung_wie_senat_bruecke :
    ∀ g ∈ List.range 8, ∀ n ∈ List.range 8, ∀ e ∈ List.range 3, 0 < g →
      entscheidung (SenatAbstimmung.stimmenMitEnthaltungen (List.replicate g 0 ++ List.replicate n 1) e) =
        entscheidung (List.replicate (stimmenNachEnthaltung g n e).1 0 ++ List.replicate (stimmenNachEnthaltung g n e).2 1) := by
  decide

/-! ## § 331 Abs 2 bis 4: Aufzeichnung, Niederschrift der Erwägungen, Benachrichtigung -/

/-- § 331 Abs 2 Satz 1: Der Obmann zählt die Stimmen und schreibt in zwei Niederschriften der Fragen neben jede Frage, je nachdem sie durch die Geschworenen beantwortet worden ist, ‚ja‘ oder ‚nein‘, mit den allfälligen
    Beschränkungen, unter Angabe des Stimmenverhältnisses und unterschreibt diese Aufzeichnung des Wahrspruchs. Die Vorschrift ist erfüllt (`besteht`), wenn es genau zwei Niederschriften sind, neben jeder Frage
    die Antwort mit allfälliger Beschränkung und das Stimmenverhältnis stehen und der Obmann unterschrieben hat; sonst verletzt (`ausgeschlossen`).
    * @key p331/abs2/satz1 -/
def aufzeichnungDesWahrspruchs (niederschriften : Nat) (jedeFrageMitAntwortUndBeschraenkung stimmenverhaeltnisAngegeben vomObmannUnterschrieben : Bool) : Ausgang :=
  if niederschriften = 2 && jedeFrageMitAntwortUndBeschraenkung && stimmenverhaeltnisAngegeben && vomObmannUnterschrieben then .besteht else .ausgeschlossen

/-- Arten der nachträglichen Veränderung der Aufzeichnung (§ 331 Abs 2 Satz 2). -/
inductive Veraenderung where
  | radierung
  | ausstreichung
  | randbemerkung
  | einschaltung
  deriving DecidableEq, Repr

/-- § 331 Abs 2 Satz 2: Es dürfen darin keine Radierungen vorkommen; Ausstreichungen, Randbemerkungen oder Einschaltungen müssen vom Obmann durch eine von ihm unterschriebene Bemerkung ausdrücklich genehmigt sein.
    Eine Radierung ist `ausgeschlossen`. Bei den anderen drei Arten ist die Genehmigung notwendig („müssen … genehmigt sein“): fehlt sie, ist die Veränderung `ausgeschlossen`; ist sie erteilt, sagt der Satz nichts
    weiter (`nichtGeregelt`).
    * @key p331/abs2/satz2 -/
def veraenderungZulaessig (v : Veraenderung) (vomObmannDurchUnterschriebeneBemerkungGenehmigt : Bool) : Ausgang :=
  match v with
  | .radierung => .ausgeschlossen
  | _ => vonWertungNotwendig (Wertung.ofBool vomObmannDurchUnterschriebeneBemerkungGenehmigt)

/-- § 331 Abs 3 Satz 1: Nach Beendigung der Abstimmung hat der Obmann in einer kurzen Niederschrift, gesondert für jede Frage, die Erwägungen anzugeben, von denen die Mehrheit der Geschworenen bei der Beantwortung
    dieser Frage ausgegangen ist. Für jede gestellte Frage muss eine gesonderte Angabe stehen: Ist ihre Zahl gleich der der Fragen, ist die Vorschrift erfüllt (`besteht`), bei weniger Angaben verletzt (`ausgeschlossen`);
    mehr Angaben als Fragen sind nicht geregelt (`nichtGeregelt`).
    * @key p331/abs3/satz1 -/
def erwaegungenGesondertJeFrage (gestellteFragen angegebeneErwaegungen : Nat) : Ausgang :=
  if gestellteFragen < angegebeneErwaegungen then .nichtGeregelt
  else if gestellteFragen = angegebeneErwaegungen then .besteht
  else .ausgeschlossen

/-- § 331 Abs 3 Satz 2: Die Niederschrift ist im Einvernehmen mit diesen Geschworenen (der Mehrheit nach Satz 1) abzufassen und vom Obmann zu unterfertigen. Sie ist ordnungsgemäß (`besteht`), wenn beides zutrifft;
    sonst verletzt (`ausgeschlossen`).
    * @key p331/abs3/satz2 -/
def niederschriftEinvernehmenUndUnterfertigt (imEinvernehmenMitDerMehrheit vomObmannUnterfertigt : Bool) : Ausgang :=
  if imEinvernehmenMitDerMehrheit && vomObmannUnterfertigt then .besteht else .ausgeschlossen

/-- § 331 Abs 4: Der Obmann der Geschworenen benachrichtigt sodann den Vorsitzenden des Schwurgerichtshofs schriftlich von der Beendigung der Abstimmung. „Sodann“ heißt nach Abs 3 (Beendigung der Abstimmung und
    Niederschrift): Ist die Benachrichtigung schriftlich an den Vorsitzenden gerichtet, ist die Vorschrift erfüllt (`besteht`), sonst verletzt (`ausgeschlossen`).
    * @key p331/abs4 -/
def benachrichtigungDesVorsitzenden (schriftlich anDenVorsitzenden : Bool) : Ausgang :=
  if schriftlich && anDenVorsitzenden then .besteht else .ausgeschlossen

/-- Rechtsprechung (RS0100828, RS0101019) zu § 331: Das Fehlen einer ausreichenden Begründung des Wahrspruchs in der Niederschrift kann niemals Urteilsnichtigkeit begründen; der Wahrspruch bedarf keiner Begründung nach
    Art eines Urteils: Ist die Begründung der Niederschrift unzureichend, ist die Nichtigkeit `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 331. -/
def nichtigkeitWegenUnzureichenderBegruendung (begruendungDerNiederschriftUnzureichend : Bool) : Ausgang :=
  if begruendungDerNiederschriftUnzureichend then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100846, RS0100917, RS0100945, RS0118017, RS0118546) zu § 331 (Brücke zu § 345): Die Niederschrift nach § 331 Abs 3 gehört nicht zum Wahrspruch; ihr Inhalt kann daher nicht Gegenstand einer
    Nichtigkeitsbeschwerde sein, weder aus Z 9 (RS0100917, RS0100945) noch aus Z 12 (RS0100846) noch aus einem anderen Nichtigkeitsgrund (RS0100917). Eine Anfechtung kann nur („nur“ = notwendige Bedingung) über Z 10
    erster Fall führen (RS0118017: wer den Inhalt der Niederschrift mit dem Verbesserungsauftrag nach § 332 Abs 4 verbindet; ein Widerspruch zwischen Niederschrift und Wahrspruch ohne Verbesserungsauftrag ist unter dem Aspekt der Nichtigkeitsgründe bedeutungslos, RS0118546); ob die Anfechtung diesen Fall betrifft, ist eine Wertung (siehe Spannungen). Für alle
    anderen Gründe ist die Anfechtung `ausgeschlossen`; für Z 10 `ausgeschlossen`, wenn es nicht der erste Fall ist, sonst `nichtGeregelt`.
    * Rechtsprechung zu § 331. -/
def niederschriftAlsAnfechtungsgegenstand (g : Nichtigkeitsgrund345) (betrifftZ10ErsterFall : Wertung) : Ausgang :=
  match g with
  | .z10 => vonWertungNotwendig betrifftZ10ErsterFall
  | _ => .ausgeschlossen

/-- Rechtsprechung (RS0115549, RS0100809) zu § 331 (Brücke zu § 345 Abs 1 Z 10a, `Nichtigkeitsgruende.z5aTatsachenruege`): Weil die Niederschrift eine kurze Begründung der Beweiswürdigung ist, kann sie nicht
    gleichzeitig deren Gegenstand bilden: Eine Tatsachenrüge (Z 10a) kann darauf nicht gegründet werden (RS0115549). Maßgebend sind nicht die Stichhältigkeit der in der Niederschrift deklarierten Erwägungen, sondern
    ausschließlich erhebliche Zweifel, die sich aus den Verfahrensergebnissen selbst ergeben (RS0100809): Eine Rüge, die sich auf die Niederschrift stützt, ist `ausgeschlossen`; sonst gilt die Rechnung der Tatsachenrüge
    (`z5aTatsachenruege`) ohne Kritik an der Beweiswürdigung im engeren Sinn, weil die Erwägungen der Niederschrift nicht in die Rechnung eingehen.
    * Rechtsprechung zu § 331. -/
def tatsachenruegeUndNiederschrift (stuetztSichAufDieNiederschrift : Bool) (erheblicheBedenkenAusDenAkten : Wertung) : Ausgang :=
  if stuetztSichAufDieNiederschrift then .ausgeschlossen else z5aTatsachenruege erheblicheBedenkenAusDenAkten false

/-- Beispiele zu § 331 Abs 2 bis 4: zwei Niederschriften, Veränderungen (Radierung nie, sonst nur mit Genehmigung), Erwägungen je Frage, Niederschrift im Einvernehmen, Benachrichtigung; Nichtigkeitsrechtsprechung
    zur Niederschrift (Z 9 und Z 12 ausgeschlossen, Z 10 nur im ersten Fall, Tatsachenrüge nicht auf die Niederschrift). -/
theorem aufzeichnung_331_beispiele :
    aufzeichnungDesWahrspruchs 2 true true true = .besteht ∧ aufzeichnungDesWahrspruchs 1 true true true = .ausgeschlossen ∧
    aufzeichnungDesWahrspruchs 3 true true true = .ausgeschlossen ∧ aufzeichnungDesWahrspruchs 2 false true true = .ausgeschlossen ∧
    aufzeichnungDesWahrspruchs 2 true false true = .ausgeschlossen ∧ aufzeichnungDesWahrspruchs 2 true true false = .ausgeschlossen ∧
    veraenderungZulaessig .radierung true = .ausgeschlossen ∧ veraenderungZulaessig .radierung false = .ausgeschlossen ∧
    veraenderungZulaessig .ausstreichung true = .nichtGeregelt ∧ veraenderungZulaessig .ausstreichung false = .ausgeschlossen ∧
    veraenderungZulaessig .randbemerkung false = .ausgeschlossen ∧ veraenderungZulaessig .einschaltung true = .nichtGeregelt ∧
    erwaegungenGesondertJeFrage 4 4 = .besteht ∧ erwaegungenGesondertJeFrage 4 3 = .ausgeschlossen ∧ erwaegungenGesondertJeFrage 4 5 = .nichtGeregelt ∧
    niederschriftEinvernehmenUndUnterfertigt true true = .besteht ∧ niederschriftEinvernehmenUndUnterfertigt true false = .ausgeschlossen ∧
    niederschriftEinvernehmenUndUnterfertigt false true = .ausgeschlossen ∧
    benachrichtigungDesVorsitzenden true true = .besteht ∧ benachrichtigungDesVorsitzenden false true = .ausgeschlossen ∧
    benachrichtigungDesVorsitzenden true false = .ausgeschlossen ∧
    nichtigkeitWegenUnzureichenderBegruendung true = .ausgeschlossen ∧ nichtigkeitWegenUnzureichenderBegruendung false = .nichtGeregelt ∧
    niederschriftAlsAnfechtungsgegenstand .z9 .ja = .ausgeschlossen ∧ niederschriftAlsAnfechtungsgegenstand .z12 .ja = .ausgeschlossen ∧
    niederschriftAlsAnfechtungsgegenstand .z10 .ja = .nichtGeregelt ∧ niederschriftAlsAnfechtungsgegenstand .z10 .nein = .ausgeschlossen ∧
    niederschriftAlsAnfechtungsgegenstand .z10 .offen = .offen ∧
    tatsachenruegeUndNiederschrift true .ja = .ausgeschlossen ∧ tatsachenruegeUndNiederschrift false .ja = .besteht ∧
    tatsachenruegeUndNiederschrift false .nein = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.AbstimmungWahrspruch
