import AustrianLawLean.StPO.BeweiswuerdigungFreispruch
import AustrianLawLean.StPO.Beschluesse

/-!
# Schuldspruch: Inhalt des Strafurteils und Bindung an die Anklage (§§ 260, 267 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 260 (`NOR40106009`), § 267 (`NOR40093259`).

Das Modul rechnet, **was ein Strafurteil aussprechen muss** (§ 260 Abs 1: Tat mit den den Strafsatz bedingenden Umständen, strafbare Handlung mit Verbrechen oder Vergehen, Strafe, drei Punkte bei sonstiger Nichtigkeit; außerdem Bestimmungen, Ansprüche und Kosten; nur für den Schuldspruch, nicht für den Freispruch, RS0098353), **wann die Feststellung zur vorsätzlichen Begehung nötig ist und wie sie nachgeholt wird** (§ 260 Abs 2 und 3: Strafhöhe, bedingte Nachsicht, Beschwerde an das Oberlandesgericht binnen vierzehn Tagen) und **wie weit das Gericht an die Anklage gebunden ist** (§ 267: nicht schuldig erklären kann es wegen einer Tat, auf die die Anklage weder ursprünglich gerichtet noch ausgedehnt wurde; an die rechtliche Beurteilung des Anklägers ist es nicht gebunden). Die Art des Urteils (`Urteilsart`) stammt aus `BeweiswuerdigungFreispruch`.

Zitate:
* **§ 260 StPO:**
  * § 260 Abs 1 Satz 1: „Wird der Angeklagte schuldig befunden, so muß das Strafurteil aussprechen:“
  * § 260 Abs 1 Z 1: „welcher Tat der Angeklagte schuldig befunden worden ist, und zwar unter ausdrücklicher Bezeichnung der einen bestimmten Strafsatz bedingenden Tatumstände;“
  * § 260 Abs 1 Z 2: „welche strafbare Handlung durch die als erwiesen angenommenen Tatsachen, deren der Angeklagte schuldig befunden worden ist, begründet wird, unter gleichzeitigem Ausspruch, ob die strafbare Handlung ein Verbrechen oder ein Vergehen ist;“
  * § 260 Abs 1 Z 3: „zu welcher Strafe der Angeklagte verurteilt wird;“
  * § 260 Abs 1 Schlussteil: „und zwar diese drei Punkte bei sonstiger Nichtigkeit; außerdem ist noch beizufügen:“
  * § 260 Abs 1 Z 4: „welche strafgesetzlichen Bestimmungen auf ihn angewendet wurden;“
  * § 260 Abs 1 Z 5: „die Entscheidung über die geltend gemachten Entschädigungsansprüche und über die Prozeßkosten.“
  * § 260 Abs 2 Satz 1: „Wird der Angeklagte wegen vorsätzlicher und fahrlässiger Taten“
  * § 260 Abs 2 Z 1: „zu einer mehr als einjährigen Freiheitsstrafe verurteilt, so ist im Anschluss an den Strafausspruch festzustellen, ob auf eine oder mehrere vorsätzlich begangene Straftaten eine mehr als einjährige Freiheitsstrafe entfällt, oder“
  * § 260 Abs 2 Z 2: „zu einer nicht bedingt nachgesehenen Freiheitsstrafe von mehr als sechs Monaten verurteilt, so ist im Anschluss an den Strafausspruch festzustellen, ob auf eine oder mehrere vorsätzlich begangene Straftaten eine nicht bedingt nachgesehene Freiheitsstrafe von mehr als sechs Monaten entfällt.“
  * § 260 Abs 3 Satz 1: „Ist die im Abs. 2 genannte Feststellung im Strafurteil unterblieben, so ist sie von Amts wegen oder auf Antrag eines zur Ergreifung der Nichtigkeitsbeschwerde Berechtigten mit Beschluß nachzuholen.“
  * § 260 Abs 3 Satz 2: „Gegen diesen Beschluß, der dem Ankläger und dem Angeklagten zuzustellen ist, steht jedem zur Ergreifung der Nichtigkeitsbeschwerde Berechtigten die binnen vierzehn Tagen einzubringende Beschwerde an das Oberlandesgericht zu.“
  * § 260 Abs 3 Satz 3: „Ist außer über die Beschwerde noch über eine von wem immer ergriffene Nichtigkeitsbeschwerde zu entscheiden, so entscheidet der Oberste Gerichtshof auch über die Beschwerde.“
* **§ 267 StPO:**
  * § 267: „An die Anträge des Anklägers ist das Schöffengericht nur insoweit gebunden, daß es den Angeklagten nicht einer Tat schuldig erklären kann, auf die die Anklage weder ursprünglich gerichtet noch während der Hauptverhandlung ausgedehnt wurde (§ 4 Abs. 3).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 260: 203 Treffer, 10 gelesen; § 267: 70 Treffer, 10 gelesen. Nicht abgefragt: die übrigen 193 Treffer zu § 260 und 60 zu § 267, VwGH und VfGH.

* **OGH RS0098353** (`ECLI:AT:OGH0002:1980:RS0098353`, 13Os87/80; 10Os153/80; 13Os137/87; 15Os100/92 (15Os103/92); 15Os6/94; 15Os33/94 (15Os34/95; 15Os35/95); 16Bkd8/11; 23Ds4/25b; 2026-03-10; zu § 259 und § 260): »Ein bestimmter Inhalt ist nur für den Schuldspruch, nämlich im § 260 Abs 1 und 2 StPO, vorgeschrieben. Daraus folgt, daß eine dem kondemnierenden Urteilssatz entsprechende Fassung des freisprechenden Urteilssatzes vom Gesetz nicht verlangt wird (vgl 9 Os 19/76, Harbich in RZ 1977,143, Roeder, System S 275 Anmerkung 1, Roeder, Lehrbuch erste und zweite Auflage, S 213 Anmerkung 2) - hier: keine Anführung von Gesetzesstellen des materiellen Rechts in der Formulierung des Freispruchs.«
  Gerechnet in `urteilssatzInhaltVorgeschrieben` (ein bestimmter Inhalt ist nur für den Schuldspruch vorgeschrieben, nicht für den Freispruch; Rechtssatz zu § 259, hier gerechnet, weil er auf § 260 Abs 1 und 2 verweist).
* **OGH RS0098734** (`ECLI:AT:OGH0002:1968:RS0098734`, 11Os14/68; 9Os4/70; 12Os71/74; 12Os100/74; 11Os33/76; 12Os44/76; 12Os155/76; 13Os147/76; 10Os140/76; 9Os13/77; 10Os119/77; 10Os32/78; 11Os59/80; 11Os163/80; 12Os130/80; 13Os123/81; 13Os148/81; 11Os194/81; 12Os66/82; 12Os28/83; 9Os62/83; 9Os43/84; 9Os51/84; 11Os14/85; 11Os16/85; 9Os14/85; 10Os53/85 (10Os91/85); 9Os159/85; 9Os139/86; 9Os39/86; 12Os44/87; 14Os112/87; 13Os149/87; 15Os28/88; 12Os139/88; 13Os168/88; 14Os12/89 (14Os13/89); 15Os71/89; 11Os23/89; 11Os17/91; 13Os17/91; 11Os30/91; 11Os48/92; 11Os31/95 (11Os33/95; 11Os34/95; 11Os35/95); 12Os45/95; 11Os170/95; 13Os184/95; 14Os177/96; 11Os75/96; 15Os116/99; 14Os159/99; 14Os112/00; 11Os44/01; 13Os102/02; 13Os158/02; 15Os3/03 (15Os4/03); 14Os87/04; 15Os146/04; 14Os23/06y; 14Os20/06g; 13Os90/08x; 14Os10/12w; 12Os71/13b; 12Os113/14f; 11Os34/18m; 23Ds4/19v; 14Os23/21w; 15Os10/22t; 15Os7/23b; 15Os156/23i; 12Os148/23s; 15Os105/26v; 2026-10-19; zu § 260): »Da Spruch und Gründe ein untrennbares Ganzes bilden, kommt einer verfehlten Fassung des Spruches keine Bedeutung zu, wenn in den Gründen deutlich dargetan wird, welches Verhalten zur Unterstellung der Tat laut Spruch Anlass gab.«
  Gerechnet in `nichtigkeitWegenVerfehlterSpruchfassung` (Spruch und Gründe sind ein untrennbares Ganzes; eine verfehlte Fassung des Spruchs ist ohne Bedeutung, wenn die Gründe deutlich darlegen, welches Verhalten zur Unterstellung unter die Tat laut Spruch Anlass gab).
* **OGH RS0116669** (`ECLI:AT:OGH0002:2002:RS0116669`, 12Os56/02; 15Os132/08p; 12Os46/10x (12Os64/10v); 13Os68/11s; 11Os109/11f (11Os110/11b); 15Os163/14f (15Os164/15b); 11Os88/15y; 11Os98/17x; 11Os34/18m; 15Os40/20a; 12Os126/20a; 13Os104/20y; 13Os85/21f; 22Ds6/23m; 22Ds4/23t; 15Os29/24i; 22Ds11/23x; 12Os23/24k; 24Ds1/24t; 24Ds2/24i; 15Os142/24g; 12Os146/24y; 9ObA82/24k; 14Os81/25f (14Os82/25b); 15Os76/25b; 14Os93/25w; 11Os143/25a; 12Os30/26t; 15Os68/26b; 2026-09-03; zu § 260): »Ist trotz irrig zusammenfassender Subsumtionsbezeichnung erkennbar, welche strafbaren Handlungen durch die als erwiesen angenommenen Tatsachen, deren der Angeklagte schuldig befunden worden ist, begründet werden, so stellt der Oberste Gerichtshof den Inhalt des Schuldspruchs klar.«
  Gerechnet in `nichtigkeitWegenVerfehlterSpruchfassung` (bei irrig zusammenfassender Subsumtionsbezeichnung stellt der Oberste Gerichtshof den Inhalt des Schuldspruchs klar, wenn erkennbar ist, welche strafbaren Handlungen die erwiesenen Tatsachen begründen).
* **OGH RS0098936** (`ECLI:AT:OGH0002:1979:RS0098936`, 11Os108/79; 11Os163/79; 10Os21/81; 11Os58/81; 11Os54/81; 13Os28/82; 12Os9/82; 10Os46/82; 11Os88/82; 9Os177/82; 11Os196/82; 11Os110/83; 12Os82/83; 12Os16/83; 12Os92/83; 9Os92/84; 13Os195/84; 9Os44/85; 9Os71/85; 11Os101/85; 9Os73/85; 12Os157/85; 13Os188/85; 9Os11/86; 12Os10/86; 14Os61/87; 11Os37/87; 11Os106/87; 12Os66/87; 14Os88/88; 12Os21/89; 14Os33/8923; 12Os112/90; 15Os108/917; 14Os112/91 (14Os113/91); 11Os71/92; 14Os136/926; 14Os104/93; 13Os75/93; 12Os22/97 (12Os23/97); 11Os41/97 (11Os42/97); 11Os132/02; 15Os74/03; 15Os171/03; 12Os137/07z; 15Os38/08i; 13Os29/09b; 12Os47/09t; 13Os43/10p; 13Os105/09d; 13Os46/10d; 11Os99/11k; 15Os55/13x; 12Os79/13d; 12Os74/14w; 13Os143/14z; 14Os47/16t; 14Os25/17h; 14Os34/17g; 14Os128/16d (14Os129/16a); 14Os29/17x; 13Os69/17x; 14Os82/17s; 14Os85/17g; 11Os5/19y; 15Os11/20m; 15Os12/23p; 15Os13/23k; 12Os64/23p; 15Os101/23a; 15Os14/24h; 11Os95/25t; 13Os127/25p; 13Os88/26d; 2026-09-23; zu § 260): »Substanzloser Gebrauch der verba legalia ersetzt nicht die zur Rechtfertigung der Anwendung einer strafgesetzlichen Norm erforderlichen Tatsachenfeststellungen.«
  Gerechnet in `ersetztFehlendeKonstatierungen` (substanzloser Gebrauch der verba legalia ersetzt die erforderlichen Tatsachenfeststellungen nicht).
* **OGH RS0117119** (`ECLI:AT:OGH0002:2002:RS0117119`, 11Os142/02; 15Os150/07h; 15Os41/12m; 13Os11/13m; 11Os83/14m; 15Os124/15x; 13Os78/17w; 11Os76/17m; 12Os139/25w; 11Os29/26p; 2026-08-25; zu § 260): »Die bloße Anführung der eine Qualifikation betreffenden Tatumstände im Urteilsspruch (§ 270 Abs 2 Z 4 in Verbindung mit § 260 Abs 1 Z 1 StPO) vermag die fehlenden Konstatierungen nicht zu ersetzen.«
  Gerechnet in `ersetztFehlendeKonstatierungen` (die bloße Anführung der eine Qualifikation betreffenden Tatumstände im Urteilsspruch ersetzt fehlende Konstatierungen nicht).
* **OGH RS0098557** (`ECLI:AT:OGH0002:1978:RS0098557`, 10Os126/78; 13Os116/81; 13Os14/82; 9Os65/82; 12Os161/82; 11Os29/83; 9Os93/83; 11Os85/84; 13Os111/84; 10Os147/84; 13Os138/86 (13Os139/86); 12Os143/86; 12Os172/86; 12Os80/87; 13Os64/87; 13Os20/90; 12Os165/89 (12Os170/89); 13Os127/82 (13Os128/82); 12Os186/93; 15Os4/94; 15Os135/94; 15Os96/95; 11Os180/95; 15Os147/96; 15Os133/97; 15Os47/96; 15Os148/98 (15Os149/98); 13Os136/01 (13Os137/01); 11Os58/02; 15Os41/03; 12Os21/03; 12Os106/02; 14Os150/02; 15Os101/04; 13Os12/05x; 12Os139/06t; 11Os14/07d; 14Os56/07b; 13Os52/07g; 13Os90/08x; 15Os90/08m; 12Os74/09p; 11Os128/09x; 15Os152/09f; 13Os42/10s; 15Os61/10z; 14Os158/10g; 11Os38/11i; 15Os47/11t; 12Os106/11x (12Os108/11s); 12Os43/12h; 14Os80/12i; 15Os130/12z; 14Os119/12z; 14Os79/12t; 11Os24/13h; 15Os166/12v; 15Os1/13f; 12Os60/13k; 12Os73/13x; 15Os54/14a; 17Os17/14z; 14Os100/14h; 11Os131/14w; 12Os122/14d; 20Os2/14s; 11Os152/14h; 12Os27/15k; 12Os136/14p; 13Os3/15p; 12Os147/15g; 12Os142/15x; 12Os18/16p; 12Os22/16a; 12Os26/16i; 11Os76/17m; 14Os108/17i; 13Os78/19y; 14Os32/21v; 15Os13/22h (15Os14/22f); 15Os54/23i; 15Os4/24p; 15Os9/25z; 15Os38/26s; 12Os18/26b; 14Os80/26k; 2026-09-22; zu § 260): »Ist die Tat sonst hinlänglich individualisiert, kommt der Tatzeit und damit einer diesbezüglich widersprüchlichen Feststellung keine Bedeutung zu.«
  Gerechnet in `tatzeitMangelErheblich` (ist die Tat sonst hinlänglich individualisiert, hat eine widersprüchliche Feststellung der Tatzeit keine Bedeutung).
* **OGH RS0098693** (`ECLI:AT:OGH0002:1972:RS0098693`, 12Os80/72; 13Os88/72; 9Os52/74; 12Os7/76; 11Os69/76; 10Os3/76; 12Os75/77; 9Os140/76; 10Os126/78; 12Os2/80; 11Os183/80; 12Os93/82; 9Os94/83; 11Os85/84; 12Os80/87; 13Os64/87; 12Os94/87; 13Os132/88; 14Os8/89; 12Os186/93; 12Os187/93 (12Os188/93; 12Os189/93); 13Os17/96; 13Os53/96 (13Os54/96); 11Os15/96; 15Os9/97; 15Os47/96; 15Os192/98; 11Os61/12y; 15Os166/12v; 17Os4/13m (17Os5/13h); 15Os139/13z; 12Os115/16b; 15Os16/20x; 14Os29/21b; 15Os95/25x; 12Os18/26b; 2026-08-05; zu § 260): »Wird der Zeitpunkt der Tat nicht auf den Tag genau festgestellt, wird weder der Nichtigkeitsgrund nach § 281 Z 3 noch der nach Z 5 StPO begründet, wenn die Tat im Urteilsspruch und Entscheidungsgründen hinlänglich individualisiert und eindeutig von anderen Taten unterscheidbar ist ("Anfang Juli 1971").«
  Gerechnet in `tatzeitMangelErheblich` (keine Nichtigkeit nach Z 3 oder Z 5 bei nicht tagesgenau festgestellter Tatzeit, wenn die Tat hinlänglich individualisiert und von anderen Taten eindeutig unterscheidbar ist).
* **OGH RS0117995** (`ECLI:AT:OGH0002:2003:RS0117995`, 15Os105/03; 14Os151/03; 15Os88/04; 15Os9/05w; 11Os73/04; 15Os60/05w; 14Os85/05i; 11Os143/05x; 14Os43/06i; 13Os7/06p; 13Os35/06f; 12Os84/06d; 13Os115/06w; 13Os77/07h; 14Os166/07d; 11Os148/07k; 11Os130/07p; 13Os36/08f; 13Os78/08g; 12Os31/07m; 14Os172/07m; 13Os147/08d; 12Os74/08m; 14Os115/09g; 13Os24/10v; 12Os152/09h; 12Os50/11m; 15Os46/11w; 13Os68/11s; 14Os145/11x; 15Os167/11i; 11Os31/12m; 15Os46/13y; 12Os52/13h; 11Os101/13g (11Os139/13wq); 14Os148/13s; 12Os117/12s (12Os118/12p); 17Os3/14s; 11Os57/14p; 14Os87/14x; 13Os113/14p; 13Os64/14g; 26Os1/14p; 13Os6/15d; 11Os12/15x; 15Os49/15t; 12Os149/14z; 13Os44/15t; 13Os71/15p; 13Os127/15y; 13Os143/15a; 14Os140/15t; 13Os69/16w; 13Os86/17x; 13Os140/18i; 13Os15/20k; 13Os35/20a; 13Os50/20g; 14Os72/21a; 15Os13/23k; 15Os127/23z; 12Os11/25x; 15Os46/26t; 2026-09-03; zu § 260): »Der Begründungsmangel der Undeutlichkeit liegt dann vor, wenn nicht unzweifelhaft erkennbar ist, ob eine entscheidende Tatsache in den Entscheidungsgründen festgestellt wurde oder auch aus welchen Gründen die Feststellung entscheidender Tatsachen erfolgt ist (WK-StPO § 281 Rz 419).«
  Gerechnet in `undeutlichkeitDerFeststellung` (Begründungsmangel der Undeutlichkeit, wenn nicht unzweifelhaft erkennbar ist, ob oder aus welchen Gründen eine entscheidende Tatsache festgestellt wurde).
* **OGH RS0120226** (`ECLI:AT:OGH0002:2005:RS0120226`, 13Os85/05g; 13Os35/06f; 14Os103/06p; 11Os153/07w; 15Os63/09t; 12Os128/10f; 13Os18/11p; 11Os76/11b; 11Os75/12g; 11Os101/12f; 15Os54/14a; 11Os75/14k; 14Os149/14i; 12Os4/16d; 14Os106/17w; 13Os35/18y; 15Os59/18t; 13Os122/19v; 13Os12/20v; 15Os40/20a; 15Os100/21a; 21Ds3/20h; 15Os7/23b; 15Os68/23y; 12Os148/23s; 13Os10/25g; 11Os113/25i; 12Os41/26k; 13Os45/26f; 15Os105/26v; 2026-10-19; zu § 260): »Soweit der Ausspruch nach § 260 Abs 1 Z 1 StPO - neben einer in der Anführung der in den Entscheidungsgründen festgestellten entscheidenden Tatsachen bestehenden Ordnungsfunktion - eine sichere Individualisierungsgrundlage bezweckt, streiten daraus resultierende Zweifel im Fall einer nachfolgenden Verurteilung für die Annahme von Tatidentität und damit das Vorliegen des aus dem XX. Hauptstück der StPO resultierenden Verfolgungshindernisses.«
  Gerechnet in `tatidentitaetBeiNachfolgenderVerurteilung` (Zweifel aus der Individualisierung nach Abs 1 Z 1 streiten bei nachfolgender Verurteilung für die Annahme von Tatidentität und damit des Verfolgungshindernisses).
* **OGH RS0134391** (`ECLI:AT:OGH0002:2023:RS0134391`, 11Os43/23t; 14Os73/23a; 11Os9/24v; 11Os45/24p; 11Os97/24k; 13Os86/24g; 13Os107/24w (13Os108/24t); 11Os149/24g; 13Os39/25x (13Os40/25v); 11Os83/25b (11Os84/25z; 11Os85/25x); 11Os130/25i; 12Os82/26i; 11Os29/26p; 2026-08-25; zu § 260): »Der Ausspruch einer vermögensrechtlichen Anordnung (§ 260 Abs 1 Z 3 iVm § 433 Abs 3 StPO) ist so klar und bestimmt zu fassen, dass über deren Zuordnung zu einer von ihr betroffenen Person und über ihren Vollzug kein Zweifel entstehen kann.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0090794** (`ECLI:AT:OGH0002:1985:RS0090794`, 10Os211/84; 12Os61/86; 12Os26/87; 15Os4/88; 12Os161/98; 14Os116/05y; 13Os1/07g; 12Os44/26a; 2026-08-05; zu § 260): »1) Auch in den Fällen eines fortgesetzten Delikts werden durch eine Verurteilung nur dann alle Einzelakte erfaßt und abgegolten, wenn die betreffende Taten-Gesamtheit auf Grund ihrer (taxativ oder) pauschalen Individualisierung Gegenstand der Entscheidung ist; denn die prozessuale Sperrwirkung eines Urteils erstreckt sich auch in diesen Fällen ausschließlich auf jene Einzelakte, die darin als historische Ereignisse individualisiert sind. 2) Bei nur teilweiser Aburteilung eines fortgesetzten Delikts sind dessen noch nicht erfaßten Teilakte weiterhin sowohl materiellrechtlich als auch prozessual vollauf erfaßbar, und zwar ebenfalls in ihrer Qualität als Einzelakte, diesfalls unter Beachtung allenfalls aktueller materiellrechtlicher Konsequenzen des Fortsetzungszusammenhangs, oder aber durch eine Entscheidung über das restliche fortgesetzte Delikt in seiner verbliebenen Gesamtheit (im Wege einer nunmehr pauschalierenden Teilakte): materiellrechtliche Doppelnatur des Teilaktes eines fortgesetzten Delikts. 3) Die Aburteilung eines fortgesetzten Delikts in seiner Gesamtheit trotz einer Beschränkung der Anklage auf Einzelfakten kann auch vom öffentlichen Ankläger nach § 281 Abs 1 Z 8 StPO angefochten werden; Ausscheidung (§ 57 StPO) und Verfolgungsvorbehalt (§ 263 Abs 2 StPO) sind trotz Fortsetzungszusammenhangs zulässig und wirksam.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0113142** (`ECLI:AT:OGH0002:2000:RS0113142`, 14Os3/00; 13Os7/01 (13Os8/01); 14Os96/03; 14Os79/03; 12Os109/04; 11Os83/05y; 12Os118/05b; 11Os121/05m; 11Os12/06h; 14Os17/06s; 13Os87/06b; 13Os70/07d; 15Os46/07i; 11Os65/07d; 13Os102/07k; 12Os141/07p; 16Bkd1/07; 14Os170/07t; 11Os108/07b; 12Os81/08s; 13Os60/08k; Ds4/08; 12Os91/08m; 13Os31/09x; 14Os88/09m; 13Os75/09t; 14Os112/09s; 12Os133/09i; 12Os152/09h; 11Os158/10k; 12Os147/10z; 15Os56/11s; 11Os74/11h; 13Os161/11t; 13Os94/12s; 12Os136/12k; 14Os45/13v; 14Os187/13a; 13Os8/15y; 13Os46/15m; 14Os59/15f; 12Os67/15t; 14Os70/15y; 15Os196/15k; 11Os20/16z; 13Os82/16g; 14Os132/16t; 11Os55/17y; 1Ob192/17t; 1Ob183/17v; 1Ob32/18i; 13Os22/18m; 12Os148/17g; 14Os23/20v; 14Os48/20w; 14Os94/20k; 12Os71/20p; 11Os72/21d; 15Os11/21p; 13Os95/21a; 15Os100/21a; 15Os76/22y; 11Os120/22i; 13Os14/23t; 13Os42/23k; 15Os99/23g; 14Os103/23p; 15Os147/24t (15Os148/24i); 14Os105/25k; 13Os140/25z; 12Os144/25f; 13Os41/26t; 12Os18/26b; 12Os44/26a; 15Os68/26b; 2026-09-03; zu § 267): »Ob das Urteil die Anklage überschreitet, ist an Hand des prozessualen Tatbegriffes zu beurteilen. Meinen Anklage und Urteil denselben Sachverhalt, dieselbe Tat, liegt Anklageüberschreitung nicht vor.«
  Gerechnet in `schuldspruchWegenTatMoeglich` (ob das Urteil die Anklage überschreitet, bestimmt der prozessuale Tatbegriff; meinen Anklage und Urteil denselben Sachverhalt, liegt keine Anklageüberschreitung vor).
* **OGH RS0097725** (`ECLI:AT:OGH0002:1981:RS0097725`, 12Os51/81 (12Os81/81); 12Os20/85; 11Os201/85; 13Os63/88; 11Os102/88; 14Os68/88; 14Os150/88; 12Os28/89 (12Os57/89); 12Os32/89; 11Os23/89; 11Os47/90; 15Os70/90; 14Os95/90; 11Os137/90; 14Os11/93; 13Os88/93; 12Os92/93; 12Os36/94; 11Os144/94; 15Os6/95; 14Os47/96; 11Os5/96; 14Os83/04; 14Os28/05g; 14Os52/05m; 11Os112/08t (11Os113/08i); 12Os136/12k; 14Os70/15y; 11Os13/17x; 11Os34/18m; 13Os119/22g; 15Os37/24s; 2024-05-15; zu § 267): »Das Gericht ist bei der Urteilsfällung nur an den in der Anklage (einschließlich ihrer Begründung) individualisierten Sachverhalt gebunden, nicht aber an die rechtliche Beurteilung der Tat durch den Ankläger.«
  Gerechnet in `gerichtGebundenAn` (das Gericht ist nur an den in der Anklage individualisierten Sachverhalt gebunden, nicht an die rechtliche Beurteilung des Anklägers).
* **OGH RS0098487** (`ECLI:AT:OGH0002:1972:RS0098487`, 11Os102/72; 12Os118/74; 13Os86/78; 10Os115/78; 10Os102/80; 13Os93/81; 12Os136/82; 12Os113/83; 13Os82/84; 9Os201/84; 11Os33/85; 11Os78/85; 9Os6/86; 12Os186/85; 15Os111/87; 14Os150/88; 12Os66/89; 12Os32/89; 13Os30/90 (13Os31/90); 11Os47/90; 11Os137/90; 12Os152/91; 14Os56/92; 14Os11/93; 13Os86/93; 15Os100/92 (15Os103/92); 14Os64/94; 12Os36/94; 15Os6/95; 14Os47/96; 15Os147/96; 14Os90/00 (14Os99/00); 15Os80/01 (15Os81/01); 12Os5/02; 15Os107/07k; 12Os133/09i; 12Os28/10z; 11Os110/10a; 14Os45/13m; 15Os19/15f; 14Os132/16t; 15Os13/17a; 11Os55/17y; 12Os85/18v; 15Os151/18x; 14Os40/19t; 14Os48/20w; 12Os71/20p; 14Ns78/20m; 14Os45/21f; 11Os120/22i; 13Os42/23k; 2023-06-28; zu § 267): »Gegenstand einer Anklage ist immer nur ein historisches Ereignis, nämlich die Beziehung eines Menschen zu einem bestimmten Geschehen, das nach der Ansicht des Anklägers einen bestimmten strafgesetzwidrigen Erfolg herbeiführen sollte; nur diesbezüglich besteht das Verbot der Anklageüberschreitung (Gebert - Pallin - Pfeiffer III 2 Nr 1 ff zu §§ 262, 267 StPO). Hinsichtlich der Modalitäten dieses Geschehens wie überhaupt hinsichtlich der konkreten Umstände der in der Anklage individualisierten Straftat ist aber das Gericht an die Ansicht des Anklägers nicht gebunden (aaO Nr 18 ff).«
  Gerechnet in `gerichtGebundenAn` (gebunden nur an das historische Ereignis; an die Modalitäten des Geschehens und die konkreten Umstände ist das Gericht nicht gebunden).
* **OGH RS0088302** (`ECLI:AT:OGH0002:1980:RS0088302`, 10Os149/80; 12Os33/81; 12Os130/80; 13Os35/81; 13Os155/81; 11Os188/81; 11Os117/82; 10Os174/82; 9Os181/82; 12Os11/83; 12Os107/82; 12Os200/82; 12Os22/83; 9Os183/82 (9Os184/82); 10Os49/84; 10Os30/84; 9Os106/84; 9Os166/84; 9Os93/85; 15Os49/94; 12Os116/94; 15Os107/93 (15Os108/93); 13Os71/96; 14Os132/16t; 11Os55/17y; 14Os63/22d; 2022-09-27; zu § 267): »Der Ausspruch über den Umfang der zur Verwirklichung des Tatbestands nach § 9 Abs 1 Z 2 SGG benützten Suchtgiftmenge betrifft bloß eine für die Schuldfrage unerhebliche Modalität der Tat, die zum einen für die Frage der Identität von Anklagesachverhalt und Urteilssachverhalt keine Bedeutung hat (bei Abweichung des Urteils von der Anklage ohne Anklageausdehnung bzw Teilfreispruch kein NG der Z 7 bzw Z 8 des § 281 Abs 1 StPO) und sich zum anderen nicht auf eine entscheidende Tatsache (kein § 281 Abs 1 Z 5) bezieht.«
  Gerechnet in `gerichtGebundenAn` (der Umfang der benützten Suchtgiftmenge ist eine Modalität der Tat ohne Bedeutung für die Identität von Anklage- und Urteilssachverhalt).
* **OGH RS0098697** (`ECLI:AT:OGH0002:1957:RS0098697`, 5Os600/57; 7Os281/60 (7Os282/60); 7Os253/61; 11Os139/65; 9Os143/65 (9Os144/65); 9Os6/68; 12Os25/74; 13Os163/73; 2Os74/74; 11Os49/79; 12Os165/89-9 (12Os170/89); 13Os71/96; 15Os196/15k; 14Os132/16t; 14Os53/22h; 14Os63/22d; 2022-09-27; zu § 267): »Die Zeit der Begehung einer Straftat gehört nicht zu den wesentlichen, die Identität der Handlung bestimmenden Merkmalen, sobald sicher ergibt, dass es sich um dasselbe konkrete Tun handelt.«
  Gerechnet in `gerichtGebundenAn` (die Zeit der Begehung gehört nicht zu den die Identität der Handlung bestimmenden Merkmalen, sobald sicher ist, dass es dasselbe konkrete Tun ist).
* **OGH RS0119791** (`ECLI:AT:OGH0002:2005:RS0119791`, 12Os37/04; 11Os52/05i; 11Os133/07d; 14Os58/22v; 2022-08-24; zu § 267): »Das Gericht kann ohne Anklageüberschreitung innerhalb jedes Vergehens nach § 159 StGB Begehungsarten des Abs 5 leg cit neben den oder an Stelle der im Strafantrag genannten annehmen. Eine von der Anklage abweichende Subsumtion ist grundsätzlich nur in den Entscheidungsgründen zum Ausdruck zu bringen, wobei auch die Aufnahme zusätzlicher (in der Anklage nicht genannter) Begehungsformen in den Urteilstenor zulässig ist.«
  Gerechnet in `gerichtGebundenAn` (innerhalb jedes Vergehens nach § 159 StGB kann das Gericht Begehungsarten des Abs 5 neben oder an Stelle der im Strafantrag genannten annehmen: abweichende Subsumtion, keine Anklageüberschreitung).
* **OGH RS0113755** (`ECLI:AT:OGH0002:2000:RS0113755`, 14Os34/00; 13Os61/00; 12Os87/04; 14Os67/04; 11Os56/04; 14Os76/05s (14Os77/05p); 14Os108/05x; 14Os17/06s; 12Os73/06m; 15Os85/06y; 14Os84/06v; 13Os87/06b; 13Os139/06z; 11Os21/07h; 15Os46/07i; 11Os86/07t (11Os87/07i); 12Os5/07p; Ds5/07; 11Os108/07b; 12Os17/08d; 11Os32/08b; 11Os65/08f; 11Os106/09m (11Os108/09f); Bsw42780/98; 12Os133/09i; 14Os142/09b; 14Os161/09x; 13Os36/09g; 13Os54/10f; 15Os124/10i; 4Bkd1/10; 11Os56/10k (11Os93/10a; 11Os94/10y; 11Os95/10w); 11Os49/11g; 13Os153/11s; 11Os110/12d; 14Os103/12x; 15Os16/13m; 13Os121/13m; 11Os128/14d; 12Os43/15p; 14Os108/15m; 14Os120/15a; 11Os63/15x; 12Os67/15t; 14Os77/15b (14Os114/15v; 14Os136/15d); 15Os183/15y (15Os184/15w; 15Os185/15t; 15Os186/15i); 11Os20/16z; 13Os133/17h; 11Os117/17s; 12Os60/18t; 12Os116/19d; 11Os125/19w; 13Os32/20k; 14Os110/20p; 12Os18/21w; 11Os76/21t; 13Os89/22w; 15Os102/22x; 12Os127/22a; 11Os131/22g; 11Os54/23k (11Os55/23g; 11Os56/23d; 11Os57/23a); 15Os128/23x; 15Os37/24s; 15Os104/24v; 14Os72/24f; 14Os21/25g; 15Os133/25k; 15Os81/26i; 2026-09-03; zu § 267): »Beurteilt ein Gericht nicht nur die im Anklagetenor genannte Tat in rechtlicher Hinsicht abweichend von der Anklage, spricht es den Angeklagten vielmehr - wenngleich ohne Abgehen von dem der Anklage (als Gesamtheit) zugrunde liegenden Sachverhalt - statt der im Anklagetenor genannten Tat einer anderen Tat schuldig, muss mit Blick auf die Fairness des Verfahrens zugunsten des Angeklagten dem Schutzzweck des § 262 StPO zuvor entsprochen worden sein. Dabei steht die strikte Einhaltung der von § 262 StPO beschriebenen Form als solche nicht unter der Nichtigkeitssanktion des § 281 Abs 1 Z 8 StPO. So wird etwa eine abweichende Beurteilung durch den Ankläger in der Hauptverhandlung dem grundrechtlich geschützten Ziel, über ausreichende Zeit und Gelegenheit zur Vorbereitung der Verteidigung zu verfügen (Art 6 Abs 3 lit b MRK), durchaus gerecht, weil es dem Angeklagten solcherart offensteht, sich dazu zu äußern sowie Fragen und Anträge zu seiner Verteidigung zu stellen, deren Missachtung einen Verfahrensmangel (§ 281 Abs 1 Z 4 StPO) begründen kann. Die in einer - danach mehrfach wegen Zeitablaufes und Richterwechsels (§ 276a StPO) wiederholten - Hauptverhandlung gestellte Frage des Vorsitzenden (§ 245 Abs 1 erster Satz StPO): "Haben sie in Österreich Zigaretten erworben, bei denen die Eingangsabgaben nicht bezahlt waren?" für sich allein genügt aber nicht.«
  Gerechnet im Modul `UnzustaendigkeitAusdehnung` (Funktion `anhoerungVorAbweichungNoetig`, § 262: bei Schuldspruch wegen einer anderen Tat ohne Abgehen vom Gesamtsachverhalt ist dem Schutzzweck des § 262 zuvor zu entsprechen).
* **OGH RS0098514** (`ECLI:AT:OGH0002:1971:RS0098514`, 9Os182/70; 11Os17/73; 13Os163/73; 13Os176/76; 11Os77/77; 12Os54/78; 11Os56/84; 11Os158/85; 15Os95/87; 11Os51/87; 14Os126/87; 11Os102/88; 13Os6/89; 11Os75/89 (11Os76/89); 14Os64/94; 12Os36/94; 14Os47/99; 12Os44/26a; 2026-08-05; zu § 267): »Das den Gegenstand der Anklage bildende Ereignis ist nicht als etwas nach deren bloßen Wortlaut in sich Abgeschlossenes anzusehen. Das Strafgericht muß daher, um zu einer richtigen Beurteilung des Anklagevorwurfes zu gelangen, über den durch den Wortlaut der Anklage scheinbar gegebenen Tatsachenkreis und den darnach in Frage kommenden Tatbestand hinausgreifen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0113754** (`ECLI:AT:OGH0002:2000:RS0113754`, 14Os34/00; 14Os79/03; 14Os67/04; 12Os133/09i; 13Os129/10k; 13Os15/13z (13Os16/13x); 13Os42/15y; 12Os136/18v; 14Os61/23m; 13Os90/25x; 2025-08-13; zu § 267): »Der prozessuale Tatbegriff (nach welchem beurteilt wird, ob Anklage und Urteil denselben Lebenssachverhalt meinen) ist aus Gründen der Prozessökonomie und, um dem Angeklagten mehrfache Verfolgung zu ersparen, vom materiellen Tatbegriff derart zu unterscheiden, dass zwar bei Tateinheit stets auch nur eine Tat im Sinn des Prozessrechtes vorliegt, nicht aber umgekehrt.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0090571** (`ECLI:AT:OGH0002:1989:RS0090571`, 13Os19/89; 13Os169/99; 13Os53/02; 14Os49/04 (14Os50/04); 14Os3/05f; 14Os37/05f; 15Os52/13f; 14Os3/18z; 12Os136/18v; 12Os107/19f; 11Os84/23x; 2023-11-14; zu § 267): »Begriff der Tat in §§ 28, 57 Abs 2, 58 Abs 3 Z 2 StGB, §§ 207 Abs 2 Z 2, 260 Abs 1 Z 1, 262, 267 StPO. Der Begriff Tat im § 58 StGB ist bedeutungsgleich mit jenem in § 28 StGB, §§ 207 Abs 2 Z 2 Ende, 260 Abs 1 Z 1, 262 Ende, 267 StPO. Es ist darunter jenes physische Verhalten zu verstehen, das (nach Ansicht des Anklägers) juristisch eine "strafbare Handlung" (vgl § 28 StGB, § 260 Abs 1 Z 2 StPO), dh einen strafgesetzlichen Tatbestand (objektiv eingegrenzt auf "Tatbild" im § 58 Abs 1 StGB) begründet und dergestalt als historischer Sachverhalt vom Verfolgungsantrag umfaßt wird.«
  Gelesen und nicht übernommen, siehe unten.

Gelesen und nicht übernommen:
* RS0134391 (OGH, zu § 260 Abs 1 Z 3): Der Rechtssatz verlangt, die vermögensrechtliche Anordnung so klar und bestimmt zu fassen, dass über Zuordnung und Vollzug kein Zweifel entsteht; das ist eine Bestimmtheitsanforderung an die Fassung ohne Eingabe, Zahl, Frist oder Ausnahme.
* RS0090794 (OGH, zu § 260 Abs 1 Z 1): Er betrifft die Sperrwirkung eines Urteils bei fortgesetzten Delikten (nur die als historische Ereignisse individualisierten Einzelakte, Ausscheidung und Verfolgungsvorbehalt, Anfechtung durch den Ankläger); die Rechenregel (Sperrwirkung nur für individualisierte Einzelakte) wäre ein Alias von `vonWertungAusloesend`, und der Rechtssatz betrifft im Übrigen die materiellrechtliche Konkurrenzfrage des fortgesetzten Delikts, nicht den Verfahrensablauf.
* RS0098514 (OGH, zu § 267): Der Rechtssatz sagt, dass das Ereignis der Anklage nicht nach dem bloßen Wortlaut abgeschlossen zu verstehen ist und das Gericht über den scheinbar gegebenen Tatsachenkreis hinausgreifen muss; das ist ein Auslegungsgrundsatz ohne Rechenregel (die Eingabe dieselbeTatWieDieAnklage von `schuldspruchWegenTatMoeglich` ist die Wertung, die er anleitet).
* RS0113754 (OGH, zu § 267): Er unterscheidet den prozessualen vom materiellen Tatbegriff (bei Tateinheit liegt stets eine Tat im Sinn des Prozessrechts vor, nicht umgekehrt); die einzige Rechenregel (Tateinheit ⇒ eine Tat im Prozessrecht) wäre ein Alias von `vonWertungHinreichend`.
* RS0090571 (OGH, zu § 267): Er bestimmt den Begriff der Tat in mehreren Vorschriften als bedeutungsgleich (das physische Verhalten, das nach Ansicht des Anklägers eine strafbare Handlung begründet und als historischer Sachverhalt vom Verfolgungsantrag umfasst wird); das ist eine Begriffsbestimmung, deren Anwendung die Eingabe dieselbeTatWieDieAnklage bleibt.

## Spannungen

Keine Spannung zwischen Gesetz und Rechtsprechung gefunden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nicht bedingt nachgesehene Freiheitsstrafe‘ in § 260 Abs 2 Z 2 bei teilweise bedingter Nachsicht:** Das Modell nimmt den nicht bedingt nachgesehenen Teil der Strafe als die Strafe im Sinn der Ziffer; ob bei teilweise bedingter Nachsicht die ganze Strafe oder nur dieser Teil gemeint ist, sagt der Text nicht.
* **‚Diese drei Punkte bei sonstiger Nichtigkeit‘ in § 260 Abs 1:** Das Modell lässt die Nichtigkeit nur für die Punkte der Z 1 bis 3 bestehen; für die Z 4 und 5 (‚außerdem ist noch beizufügen‘) nennt der Text keine Nichtigkeit, das Modell sagt dazu nichts (`nichtGeregelt`).
* **‚Oder‘ in § 260 Abs 2 Z 1 und Z 2:** Das Modell liest die beiden Ziffern als eigene hinreichende Bedingungen für die Feststellung; sie können zugleich gegeben sein.

## Befunde

* **Inhalt des Urteils (`inhalt_beispiele_260`):** Nur das Strafurteil nach Schuldspruch hat die Punkte des Abs 1 auszusprechen; die Nichtigkeit droht nur bei den ersten drei; der Freispruch hat keinen vorgeschriebenen Inhalt.
* **Feststellung und Nachholung (`feststellung_beispiele_260`):** Die Feststellung ist bei einer Strafe über einem Jahr oder einem nicht bedingt nachgesehenen Teil über sechs Monaten nötig, wenn vorsätzliche und fahrlässige Taten abgeurteilt werden; sie ist nachzuholen; die Beschwerde dagegen ist binnen vierzehn Tagen einzubringen (Brücke zu `Beschluesse.beschwerdefristEnde`).
* **Bindung an die Anklage (`bindung_beispiele_267`):** Wegen einer anderen Tat, auf die die Anklage weder gerichtet noch ausgedehnt wurde, kann das Gericht nicht schuldig sprechen; an die rechtliche Beurteilung und die Modalitäten ist es nicht gebunden.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Die Strafhöhe wird nur in drei Stufen unterschieden (bis sechs Monate, über sechs Monate bis ein Jahr, über ein Jahr), weil nur diese Grenzen vorkommen.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 61 Mutanten, 49 gültig, 47 getötet, 2 überlebt, 12 ungültig. Die 2 Überlebenden sind gleichwertig: ein Operandentausch in `undeutlichkeitDerFeststellung` und die Rangzahl 2 → 3 für `mehrAlsEinJahr` in `Strafhoehe.rang` (es wird nur verglichen, die Reihenfolge bleibt). Die echten Überlebenden des ersten Laufs (Rangzahl 1 → 2 und 2 → 1, die den Teil über der ganzen Strafe nicht mehr als unmöglich erkannten) sind durch ergänzte Beispiele zu `feststellungVorgeschrieben` getötet. Definitionen ohne gültigen Mutanten: `nichtigkeitWegenFehlendemAusspruch`, `nichtigkeitWegenVerfehlterSpruchfassung`, `tatzeitMangelErheblich`, `ersetztFehlendeKonstatierungen`, `gerichtGebundenAn`.

## Nicht modelliert

* Der Wortlaut der Spruchformeln und die Entscheidung über Ansprüche und Kosten im Einzelnen (siehe § 260 Abs 1 Z 5, nur als Pflicht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 260, 267 StPO, OGH RS0098353, RS0098734, RS0116669, RS0098936, RS0117119, RS0098557, RS0098693, RS0117995, RS0120226, RS0113142, RS0097725, RS0098487, RS0088302, RS0098697, RS0119791 | `inhalt_beispiele_260`, `feststellung_beispiele_260`, `bindung_beispiele_267`

namespace AustrianLawLean.StPO.Schuldspruch

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.BeweiswuerdigungFreispruch (Urteilsart)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 260 Abs 1: Inhalt des Strafurteils -/

/-- Die Bestandteile des Strafurteils nach § 260 Abs 1. -/
inductive Spruchbestandteil where
  /-- Z 1: welcher Tat der Angeklagte schuldig befunden worden ist, unter ausdrücklicher Bezeichnung der den Strafsatz bedingenden Tatumstände. -/
  | tat
  /-- Z 2: welche strafbare Handlung die als erwiesen angenommenen Tatsachen begründen, mit dem Ausspruch, ob sie ein Verbrechen oder ein Vergehen ist. -/
  | strafbareHandlung
  /-- Z 3: zu welcher Strafe der Angeklagte verurteilt wird. -/
  | strafe
  /-- Z 4: welche strafgesetzlichen Bestimmungen angewendet wurden. -/
  | strafgesetzlicheBestimmungen
  /-- Z 5 (erster Teil): die Entscheidung über die geltend gemachten Entschädigungsansprüche. -/
  | entscheidungUeberGeltendGemachteAnsprueche
  /-- Z 5 (zweiter Teil): die Entscheidung über die Prozesskosten. -/
  | entscheidungUeberProzesskosten
  deriving DecidableEq, Repr

/-- § 260 Abs 1 Satz 1 und Z 1 bis 5 mit RS0098353: Wird der Angeklagte schuldig befunden, so muss das Strafurteil die Bestandteile aussprechen (`besteht`); die Entscheidung über Entschädigungsansprüche nur, soweit sie geltend gemacht wurden (sonst `nichtGeregelt`). Ein bestimmter Inhalt ist nur für den Schuldspruch vorgeschrieben: Für den Freispruch verlangt das Gesetz diese Fassung nicht (`ausgeschlossen`, keine Anführung von Gesetzesstellen im Freispruch).
    * @key p260/abs1/satz1
    * @key p260/abs1/z1
    * @key p260/abs1/z2
    * @key p260/abs1/z3
    * @key p260/abs1/z4
    * @key p260/abs1/z5 -/
def urteilssatzInhaltVorgeschrieben (u : Urteilsart) (b : Spruchbestandteil) (anspruecheGeltendGemacht : Bool) : Ausgang :=
  match u, b with
  | .freispruch, _ => .ausgeschlossen
  | .schuldspruch, .entscheidungUeberGeltendGemachteAnsprueche => if anspruecheGeltendGemacht then .besteht else .nichtGeregelt
  | .schuldspruch, _ => .besteht

/-- § 260 Abs 1 Z 1: Der Ausspruch nennt die Tat und, soweit ein bestimmter Strafsatz durch Tatumstände bedingt ist, diese Umstände ausdrücklich (`ja`); sonst nicht (`nein`).
    * @key p260/abs1/z1 -/
def tatausspruchVollstaendig (tatBezeichnet strafsatzBedingtDurchTatumstaende tatumstaendeAusdruecklichBezeichnet : Bool) : Wertung :=
  if tatBezeichnet && (!strafsatzBedingtDurchTatumstaende || tatumstaendeAusdruecklichBezeichnet) then .ja else .nein

/-- § 260 Abs 1 Z 2: Der Ausspruch nennt die strafbare Handlung und zugleich, ob sie ein Verbrechen oder ein Vergehen ist (`ja`); sonst nicht (`nein`).
    * @key p260/abs1/z2 -/
def handlungsausspruchVollstaendig (strafbareHandlungBezeichnet verbrechenOderVergehenAusgesprochen : Bool) : Wertung :=
  if strafbareHandlungBezeichnet && verbrechenOderVergehenAusgesprochen then .ja else .nein

/-- § 260 Abs 1 Schlussteil: Die Punkte der Z 1 bis 3 sind bei sonstiger Nichtigkeit auszusprechen: Fehlt einer, besteht die Nichtigkeit (`besteht`, hinreichende Bedingung). Für Z 4 und Z 5 (‚außerdem beizufügen‘) nennt der Text keine Nichtigkeit (`nichtGeregelt`).
    * @key p260/abs1/s1 -/
def nichtigkeitWegenFehlendemAusspruch (b : Spruchbestandteil) (fehlt : Wertung) : Ausgang :=
  match b with
  | .tat | .strafbareHandlung | .strafe => vonWertungHinreichend fehlt
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0098734, RS0116669) zu § 260 Abs 1 Z 1 und 2: Spruch und Gründe bilden ein untrennbares Ganzes; einer verfehlten Fassung des Spruchs kommt keine Bedeutung zu, wenn in den Gründen deutlich dargetan wird, welches Verhalten zur Unterstellung der Tat laut Spruch Anlass gab (hinreichende Bedingung für die Bedeutungslosigkeit: `ausgeschlossen`, die Nichtigkeit wegen der Fassung besteht dann nicht); bei irrig zusammenfassender Subsumtion stellt der Oberste Gerichtshof den Inhalt klar. Sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 260. -/
def nichtigkeitWegenVerfehlterSpruchfassung (inDenGruendenDeutlichDargetan : Wertung) : Ausgang :=
  match inDenGruendenDeutlichDargetan with
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Rechtsprechung (RS0098557, RS0098693) zu § 260 Abs 1 Z 1: Ist die Tat im Urteilsspruch und in den Entscheidungsgründen hinlänglich individualisiert und eindeutig von anderen Taten unterscheidbar, hat ein Mangel der Tatzeit (widersprüchliche oder nicht tagesgenaue Feststellung) keine Bedeutung (hinreichende Bedingung: `ausgeschlossen`, keine Nichtigkeit nach Z 3 oder Z 5); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 260. -/
def tatzeitMangelErheblich (tatHinlaenglichIndividualisiertUndUnterscheidbar : Wertung) : Ausgang :=
  match tatHinlaenglichIndividualisiertUndUnterscheidbar with
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Womit ein Spruch die erforderlichen Tatsachenfeststellungen ersetzen wollte. -/
inductive Ersatzmittel where
  /-- Bloße Anführung der eine Qualifikation betreffenden Tatumstände im Spruch. -/
  | bloesseAnfuehrungImSpruch
  /-- Substanzloser Gebrauch der verba legalia (Worte des Gesetzes). -/
  | verbaLegaliaOhneTatsachen
  /-- Die Tatsachenfeststellungen in den Entscheidungsgründen selbst. -/
  | feststellungenInDenGruenden
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098936, RS0117119) zu § 260 Abs 1 Z 1: Die bloße Anführung der Tatumstände im Spruch und der substanzlose Gebrauch der verba legalia ersetzen die zur Rechtfertigung der Anwendung einer strafgesetzlichen Norm erforderlichen Tatsachenfeststellungen nicht (`ausgeschlossen`). Zu den Feststellungen in den Gründen sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 260. -/
def ersetztFehlendeKonstatierungen : Ersatzmittel → Ausgang
  | .bloesseAnfuehrungImSpruch | .verbaLegaliaOhneTatsachen => .ausgeschlossen
  | .feststellungenInDenGruenden => .nichtGeregelt

/-- Rechtsprechung (RS0117995) zu § 260: Der Begründungsmangel der Undeutlichkeit liegt vor, wenn nicht unzweifelhaft erkennbar ist, ob eine entscheidende Tatsache festgestellt wurde, oder auch, aus welchen Gründen die Feststellung erfolgt ist (hinreichende Bedingung: eine der beiden Wertungen `nein`, dann `besteht`; sonst `nichtGeregelt`; `offen` bleibt `offen`).
    * Rechtsprechung zu § 260. -/
def undeutlichkeitDerFeststellung (unzweifelhaftErkennbarObFestgestellt unzweifelhaftErkennbarAusWelchenGruenden : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder (Wertung.nicht unzweifelhaftErkennbarObFestgestellt) (Wertung.nicht unzweifelhaftErkennbarAusWelchenGruenden))

/-- Rechtsprechung (RS0120226) zu § 260 Abs 1 Z 1: Soweit der Ausspruch nach Z 1 eine sichere Individualisierungsgrundlage bezweckt, streiten daraus resultierende Zweifel im Fall einer nachfolgenden Verurteilung für die Annahme von Tatidentität und damit des Verfolgungshindernisses (hinreichende Bedingung: nachfolgende Verurteilung und Zweifel `ja` ergibt `besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 260. -/
def tatidentitaetBeiNachfolgenderVerurteilung (nachfolgendeVerurteilung : Bool) (zweifelAusDerIndividualisierung : Wertung) : Ausgang :=
  if nachfolgendeVerurteilung then vonWertungHinreichend zweifelAusDerIndividualisierung else .nichtGeregelt

/-- Beispiele zu § 260 Abs 1: Nur der Schuldspruch hat vorgeschriebenen Inhalt; ein unvollständiger Ausspruch zu Z 1 bis 3 macht nichtig, zu Z 4 und 5 nicht geregelt; bedeutungslose Fassungsmängel und Zeitmängel; die Anführung im Spruch ersetzt keine Feststellungen. -/
theorem inhalt_beispiele_260 :
    urteilssatzInhaltVorgeschrieben .schuldspruch .tat false = .besteht ∧ urteilssatzInhaltVorgeschrieben .schuldspruch .strafbareHandlung false = .besteht ∧
    urteilssatzInhaltVorgeschrieben .schuldspruch .strafe false = .besteht ∧ urteilssatzInhaltVorgeschrieben .schuldspruch .strafgesetzlicheBestimmungen false = .besteht ∧
    urteilssatzInhaltVorgeschrieben .schuldspruch .entscheidungUeberProzesskosten false = .besteht ∧
    urteilssatzInhaltVorgeschrieben .schuldspruch .entscheidungUeberGeltendGemachteAnsprueche true = .besteht ∧
    urteilssatzInhaltVorgeschrieben .schuldspruch .entscheidungUeberGeltendGemachteAnsprueche false = .nichtGeregelt ∧
    urteilssatzInhaltVorgeschrieben .freispruch .strafgesetzlicheBestimmungen false = .ausgeschlossen ∧
    tatausspruchVollstaendig true true true = .ja ∧ tatausspruchVollstaendig true true false = .nein ∧
    tatausspruchVollstaendig true false false = .ja ∧ tatausspruchVollstaendig false false true = .nein ∧
    handlungsausspruchVollstaendig true true = .ja ∧ handlungsausspruchVollstaendig true false = .nein ∧
    handlungsausspruchVollstaendig false true = .nein ∧
    nichtigkeitWegenFehlendemAusspruch .tat (Wertung.nicht (tatausspruchVollstaendig true true false)) = .besteht ∧
    nichtigkeitWegenFehlendemAusspruch .strafbareHandlung (Wertung.nicht (handlungsausspruchVollstaendig true false)) = .besteht ∧
    nichtigkeitWegenFehlendemAusspruch .strafe .nein = .nichtGeregelt ∧ nichtigkeitWegenFehlendemAusspruch .strafe .offen = .offen ∧
    nichtigkeitWegenFehlendemAusspruch .strafgesetzlicheBestimmungen .ja = .nichtGeregelt ∧
    nichtigkeitWegenFehlendemAusspruch .entscheidungUeberProzesskosten .ja = .nichtGeregelt ∧
    nichtigkeitWegenVerfehlterSpruchfassung .ja = .ausgeschlossen ∧ nichtigkeitWegenVerfehlterSpruchfassung .nein = .nichtGeregelt ∧
    nichtigkeitWegenVerfehlterSpruchfassung .offen = .offen ∧
    tatzeitMangelErheblich .ja = .ausgeschlossen ∧ tatzeitMangelErheblich .nein = .nichtGeregelt ∧ tatzeitMangelErheblich .offen = .offen ∧
    ersetztFehlendeKonstatierungen .bloesseAnfuehrungImSpruch = .ausgeschlossen ∧ ersetztFehlendeKonstatierungen .verbaLegaliaOhneTatsachen = .ausgeschlossen ∧
    ersetztFehlendeKonstatierungen .feststellungenInDenGruenden = .nichtGeregelt ∧
    undeutlichkeitDerFeststellung .nein .ja = .besteht ∧ undeutlichkeitDerFeststellung .ja .nein = .besteht ∧
    undeutlichkeitDerFeststellung .ja .ja = .nichtGeregelt ∧ undeutlichkeitDerFeststellung .ja .offen = .offen ∧
    tatidentitaetBeiNachfolgenderVerurteilung true .ja = .besteht ∧ tatidentitaetBeiNachfolgenderVerurteilung true .nein = .nichtGeregelt ∧
    tatidentitaetBeiNachfolgenderVerurteilung false .ja = .nichtGeregelt ∧ tatidentitaetBeiNachfolgenderVerurteilung true .offen = .offen := by
  decide

/-! ## § 260 Abs 2 und 3: Feststellung zur vorsätzlichen Begehung -/

/-- Die Höhe einer Freiheitsstrafe in den Stufen, auf die es in Abs 2 ankommt. -/
inductive Strafhoehe where
  /-- Bis zu sechs Monaten. -/
  | bisSechsMonate
  /-- Mehr als sechs Monate bis zu einem Jahr. -/
  | mehrAlsSechsMonateBisEinJahr
  /-- Mehr als ein Jahr. -/
  | mehrAlsEinJahr
  deriving DecidableEq, Repr

/-- Die Rangzahl der Strafhöhe, für den Vergleich. -/
def Strafhoehe.rang : Strafhoehe → Nat
  | .bisSechsMonate => 0
  | .mehrAlsSechsMonateBisEinJahr => 1
  | .mehrAlsEinJahr => 2

/-- Ob die Strafe bedingt nachgesehen wurde. -/
inductive Nachsicht where
  /-- Keine bedingte Nachsicht. -/
  | keine
  /-- Die Strafe ist zur Gänze bedingt nachgesehen. -/
  | zurGaenze
  /-- Teilweise bedingt nachgesehen; der Teil, der nicht bedingt nachgesehen ist, hat diese Höhe. -/
  | teilweise (nichtBedingtNachgesehenerTeil : Strafhoehe)
  deriving DecidableEq, Repr

/-- Die Höhe des nicht bedingt nachgesehenen Teils der Strafe; ein Teil, der höher ist als die ganze Strafe, ist eine unmögliche Eingabe (`none`). Bei bedingter Nachsicht zur Gänze ist der unbedingte Teil höchstens sechs Monate. -/
def unbedingterTeil (gesamt : Strafhoehe) : Nachsicht → Option Strafhoehe
  | .keine => some gesamt
  | .zurGaenze => some .bisSechsMonate
  | .teilweise t => if t.rang ≤ gesamt.rang then some t else none

/-- § 260 Abs 2: Wird der Angeklagte wegen vorsätzlicher und fahrlässiger Taten zu einer mehr als einjährigen Freiheitsstrafe (Z 1) oder zu einer nicht bedingt nachgesehenen Freiheitsstrafe von mehr als sechs Monaten (Z 2) verurteilt, so ist im Anschluss an den Strafausspruch festzustellen, ob auf eine oder mehrere vorsätzlich begangene Straftaten eine solche Strafe entfällt (hinreichende Bedingung: die Feststellung ist vorgeschrieben, `besteht`; sonst `nichtGeregelt`). Ein unbedingter Teil, der höher ist als die ganze Strafe, ist eine unmögliche Eingabe (`none`).
    * @key p260/abs2/satz1
    * @key p260/abs2/z1
    * @key p260/abs2/z2 -/
def feststellungVorgeschrieben (vorsaetzlicheUndFahrlaessigeTaten : Bool) (gesamt : Strafhoehe) (n : Nachsicht) : Option Ausgang :=
  match unbedingterTeil gesamt n with
  | none => none
  | some t =>
    some (if vorsaetzlicheUndFahrlaessigeTaten && (gesamt = .mehrAlsEinJahr || 1 ≤ t.rang) then .besteht else .nichtGeregelt)

/-- § 260 Abs 3 Satz 1: Ist die Feststellung nach Abs 2 im Strafurteil unterblieben, so ist sie von Amts wegen oder auf Antrag eines zur Ergreifung der Nichtigkeitsbeschwerde Berechtigten mit Beschluss nachzuholen (`besteht`, wenn die Feststellung vorgeschrieben war und unterblieben ist; sonst `nichtGeregelt`; offen bleibt `offen`). Eingabe ist der Ausgang von `feststellungVorgeschrieben`.
    * @key p260/abs3/satz1 -/
def nachholungDerFeststellung (vorgeschrieben : Option Ausgang) (unterblieben : Bool) : Option Ausgang :=
  match vorgeschrieben with
  | none => none
  | some .besteht => some (if unterblieben then .besteht else .nichtGeregelt)
  | some .offen => some (if unterblieben then .offen else .nichtGeregelt)
  | some _ => some .nichtGeregelt

/-- § 260 Abs 3 Satz 2: Gegen den Beschluss, der dem Ankläger und dem Angeklagten zuzustellen ist, steht jedem zur Ergreifung der Nichtigkeitsbeschwerde Berechtigten die binnen vierzehn Tagen einzubringende Beschwerde an das Oberlandesgericht zu. Ist der Betroffene zur Nichtigkeitsbeschwerde berechtigt, ist die Beschwerde rechtzeitig, wenn sie spätestens am Ende der Frist von vierzehn Tagen eingebracht wird (`besteht`); danach ist sie verspätet (`ausgeschlossen`, ‚binnen‘); ist er nicht berechtigt, sagt der Satz nichts (`nichtGeregelt`). Das Fristende rechnet `Beschluesse.beschwerdefristEnde` (§ 88 Abs 1 Satz 2, § 84); ihren Beginn nennt § 260 nicht, Eingabe ist der Tag der Zustellung.
    * @key p260/abs3/satz2 -/
def beschwerdeAnDasOberlandesgericht (k : Fristkalender) (zustellung eingebrachtAm : Tag) (zurNichtigkeitsbeschwerdeBerechtigt : Bool) : Ausgang :=
  if !zurNichtigkeitsbeschwerdeBerechtigt then .nichtGeregelt
  else if eingebrachtAm ≤ Beschluesse.beschwerdefristEnde k zustellung then .besteht else .ausgeschlossen

/-- § 260 Abs 3 Satz 3: Ist außer über die Beschwerde noch über eine von wem immer ergriffene Nichtigkeitsbeschwerde zu entscheiden, so entscheidet der Oberste Gerichtshof auch über die Beschwerde (`besteht`, wenn eine Nichtigkeitsbeschwerde zu entscheiden ist; sonst `nichtGeregelt`, es bleibt beim Oberlandesgericht nach Satz 2).
    * @key p260/abs3/satz3 -/
def oghEntscheidetAuchUeberBeschwerde (nichtigkeitsbeschwerdeZuEntscheiden : Bool) : Ausgang :=
  if nichtigkeitsbeschwerdeZuEntscheiden then .besteht else .nichtGeregelt

/-- Beispiele zu § 260 Abs 2 und 3: Die Feststellung ist bei vorsätzlichen und fahrlässigen Taten und einer Strafe über einem Jahr oder einem unbedingten Teil über sechs Monaten vorgeschrieben; die Beschwerdefrist beträgt vierzehn Tage (Brücke zu `Beschluesse.beschwerdefristEnde`). -/
theorem feststellung_beispiele_260 :
    feststellungVorgeschrieben true .mehrAlsEinJahr .keine = some .besteht ∧
    feststellungVorgeschrieben true .mehrAlsEinJahr .zurGaenze = some .besteht ∧
    feststellungVorgeschrieben true .mehrAlsSechsMonateBisEinJahr .keine = some .besteht ∧
    feststellungVorgeschrieben true .mehrAlsSechsMonateBisEinJahr .zurGaenze = some .nichtGeregelt ∧
    feststellungVorgeschrieben true .mehrAlsSechsMonateBisEinJahr (.teilweise .bisSechsMonate) = some .nichtGeregelt ∧
    feststellungVorgeschrieben true .mehrAlsSechsMonateBisEinJahr (.teilweise .mehrAlsSechsMonateBisEinJahr) = some .besteht ∧
    feststellungVorgeschrieben true .bisSechsMonate .keine = some .nichtGeregelt ∧
    feststellungVorgeschrieben false .mehrAlsEinJahr .keine = some .nichtGeregelt ∧
    feststellungVorgeschrieben true .mehrAlsSechsMonateBisEinJahr (.teilweise .mehrAlsEinJahr) = none ∧
    feststellungVorgeschrieben true .mehrAlsEinJahr (.teilweise .mehrAlsSechsMonateBisEinJahr) = some .besteht ∧
    feststellungVorgeschrieben true .mehrAlsEinJahr (.teilweise .mehrAlsEinJahr) = some .besteht ∧
    feststellungVorgeschrieben true .bisSechsMonate (.teilweise .mehrAlsEinJahr) = none ∧
    nachholungDerFeststellung (some .besteht) true = some .besteht ∧ nachholungDerFeststellung (some .besteht) false = some .nichtGeregelt ∧
    nachholungDerFeststellung (some .nichtGeregelt) true = some .nichtGeregelt ∧ nachholungDerFeststellung (some .offen) true = some .offen ∧
    nachholungDerFeststellung none true = none ∧
    beschwerdeAnDasOberlandesgericht (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 24) true = .besteht ∧
    beschwerdeAnDasOberlandesgericht (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 25) true = .ausgeschlossen ∧
    beschwerdeAnDasOberlandesgericht (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 24) false = .nichtGeregelt ∧
    oghEntscheidetAuchUeberBeschwerde true = .besteht ∧ oghEntscheidetAuchUeberBeschwerde false = .nichtGeregelt ∧
    Beschluesse.beschwerdefristEnde (argKalender .offen) (tagNr 2026 12 10) = tagNr 2026 12 24 := by
  decide +kernel

/-! ## § 267: Bindung an die Anklage -/

/-- § 267: An die Anträge des Anklägers ist das Schöffengericht nur insoweit gebunden, dass es den Angeklagten nicht einer Tat schuldig erklären kann, auf die die Anklage weder ursprünglich gerichtet noch während der Hauptverhandlung ausgedehnt wurde (§ 4 Abs 3). Mit RS0113142: Maßgebend ist der prozessuale Tatbegriff; meinen Anklage und Urteil dieselbe Tat, liegt keine Anklageüberschreitung vor. Eingaben sind die Wertung, ob dieselbe Tat gemeint ist, und ob die Anklage ausgedehnt wurde. Ist es dieselbe Tat oder wurde ausgedehnt, steht § 267 dem Schuldspruch nicht entgegen (`nichtGeregelt`); sonst ist der Schuldspruch wegen dieser Tat ausgeschlossen (`ausgeschlossen`, ‚nur insoweit‘).
    * @key p267/t1 -/
def schuldspruchWegenTatMoeglich (dieselbeTatWieDieAnklage : Wertung) (anklageAusgedehnt : Bool) : Ausgang :=
  if anklageAusgedehnt then .nichtGeregelt
  else match dieselbeTatWieDieAnklage with
    | .ja => .nichtGeregelt
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- Woran das Gericht bei der Urteilsfällung gegenüber der Anklage gebunden sein kann. -/
inductive Bindungsgegenstand where
  /-- Der in der Anklage (einschließlich ihrer Begründung) individualisierte Sachverhalt, das historische Ereignis. -/
  | individualisierterSachverhalt
  /-- Die rechtliche Beurteilung der Tat durch den Ankläger (auch die Begehungsarten innerhalb eines Delikts). -/
  | rechtlicheBeurteilungDurchDenAnklaeger
  /-- Die Modalitäten des Geschehens und die konkreten Umstände (Tatzeit bei demselben konkreten Tun, Umfang der Suchtgiftmenge). -/
  | modalitaetenDesGeschehens
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0097725, RS0098487, RS0088302, RS0098697, RS0119791) zu § 267: Das Gericht ist bei der Urteilsfällung nur an den in der Anklage individualisierten Sachverhalt, das historische Ereignis, gebunden (`besteht`), nicht aber an die rechtliche Beurteilung der Tat durch den Ankläger, an die Modalitäten des Geschehens und die konkreten Umstände (`ausgeschlossen`; dazu gehören die Tatzeit, sobald sicher ist, dass es dasselbe konkrete Tun ist, der Umfang der Suchtgiftmenge und die Begehungsarten innerhalb eines Vergehens nach § 159 StGB).
    * Rechtsprechung zu § 267. -/
def gerichtGebundenAn : Bindungsgegenstand → Ausgang
  | .individualisierterSachverhalt => .besteht
  | .rechtlicheBeurteilungDurchDenAnklaeger | .modalitaetenDesGeschehens => .ausgeschlossen

/-- Beispiele zu § 267: Wegen einer anderen, nicht angeklagten und nicht ausgedehnten Tat kann das Gericht nicht schuldig sprechen; an die rechtliche Beurteilung und die Modalitäten ist es nicht gebunden. -/
theorem bindung_beispiele_267 :
    schuldspruchWegenTatMoeglich .nein false = .ausgeschlossen ∧ schuldspruchWegenTatMoeglich .nein true = .nichtGeregelt ∧
    schuldspruchWegenTatMoeglich .ja false = .nichtGeregelt ∧ schuldspruchWegenTatMoeglich .offen false = .offen ∧
    schuldspruchWegenTatMoeglich .offen true = .nichtGeregelt ∧
    gerichtGebundenAn .individualisierterSachverhalt = .besteht ∧ gerichtGebundenAn .rechtlicheBeurteilungDurchDenAnklaeger = .ausgeschlossen ∧
    gerichtGebundenAn .modalitaetenDesGeschehens = .ausgeschlossen := by
  decide

end AustrianLawLean.StPO.Schuldspruch
