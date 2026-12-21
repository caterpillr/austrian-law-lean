import AustrianLawLean.StPO.FragenFestsetzung
import AustrianLawLean.StPO.UnzustaendigkeitAusdehnung
import AustrianLawLean.StPO.ZwischenfaelleHauptverhandlung
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Geschworenengericht: Arten und Fassung der Fragen (§§ 312 bis 317 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 312 (`NOR12030635`), § 313 (`NOR12030636`), § 314 (`NOR12036954`), § 315 (`NOR12030637`), § 316 (`NOR12036955`), § 317 (`NOR12036956`).

Das Modul rechnet, **welche Fragen an die Geschworenen zu stellen sind und wie sie zu fassen sind**: die Hauptfrage auf die Anklagetat mit allen gesetzlichen Merkmalen und einer eigenen Hauptfrage je zusammentreffender strafbarer Handlung (§ 312), die echte Zusatzfrage nach Strafausschließungs- und Strafaufhebungsgründen (§ 313), die Eventualfragen nach Versuch, Beitragstäterschaft und einem anderen, nicht strengeren Strafgesetz sowie die strengere Frage nach Anhörung (§ 314), die Fragen zu einer in der Hauptverhandlung hinzugekommenen Tat mit ihren Ausnahmen (§ 315), die uneigentlichen Zusatzfragen zu strafsatzändernden Erschwerungs- und Milderungsumständen (§ 316) sowie Ja-Nein-Form, Ermessen bei Zusammenfassung und Reihenfolge und die ausdrückliche Bezeichnung von Zusatz- und Eventualfragen (§ 317). Brücken: `StPO.UnzustaendigkeitAusdehnung` (§ 263, über `ausdehnungMoeglich`), `StPO.ZwischenfaelleHauptverhandlung` (§ 279, über `ausdehnungAufHandlungDesAngeklagten`) und `StPO.FragenFestsetzung` (das Organ, das über die Fragen entscheidet).

* **§ 312 StPO:**
  * § 312 Abs 1 Satz 1: „Die Hauptfrage ist darauf gerichtet, ob der Angeklagte schuldig ist, die der Anklage zugrunde liegende strafbare Handlung begangen zu haben.“
  * § 312 Abs 1 Satz 2: „Dabei sind alle gesetzlichen Merkmale der strafbaren Handlung in die Frage aufzunehmen und die besonderen Umstände der Tat nach Ort, Zeit, Gegenstand usw. soweit beizufügen, als es zur deutlichen Bezeichnung der Tat oder für die Entscheidung über die Entschädigungsansprüche notwendig ist.“
  * § 312 Abs 2: „Treffen in der dem Angeklagten in der Anklage zur Last gelegten Tat die Merkmale mehrerer strafbarer Handlungen zusammen, ohne daß eine in der anderen aufgeht, so ist für jede der zusammentreffenden strafbaren Handlungen eine besondere Hauptfrage zu stellen.“
* **§ 313 StPO:**
  * § 313 Satz 1: „Sind in der Hauptverhandlung Tatsachen vorgebracht worden, die – wenn sie als erwiesen angenommen werden – die Strafbarkeit ausschließen oder aufheben würden, so ist eine entsprechende Frage nach dem Strafausschließungs- oder Strafaufhebungsgrunde (Zusatzfrage) zu stellen.“
  * § 313 Satz 2: „(BGBl. Nr. 423/1974, Art. I Z. 94)“
* **§ 314 StPO:**
  * § 314 Abs 1: „Sind in der Hauptverhandlung Tatsachen vorgebracht worden, nach denen – wenn sie als erwiesen angenommen werden – ein eines vollendeten Verbrechens oder Vergehens Angeklagter nur des Versuches schuldig oder ein als unmittelbarer Täter Angeklagter als Täter anzusehen wäre, der einen anderen dazu bestimmt hat, die Tat auszuführen, oder der sonst zu ihrer Ausführung beigetragen hat, oder wonach die dem Angeklagten zur Last gelegte Tat unter ein anderes Strafgesetz fiele, das nicht strenger ist als das in der Anklageschrift angeführte, so sind entsprechende Schuldfragen (Eventualfragen) an die Geschworenen zu stellen.“
  * § 314 Abs 2: „Eine Frage, nach der die dem Angeklagten zur Last gelegte Tat unter ein strengeres Strafgesetz als das in der Anklageschrift angegebene fiele, kann gestellt werden, sofern der Schwurgerichtshof nach Anhörung der Parteien die Vertagung der Hauptverhandlung oder die Ausscheidung des Verfahrens wegen dieser Tat nicht für notwendig erachtet.“
* **§ 315 StPO:**
  * § 315 Abs 1: „Ist der Angeklagte in der Hauptverhandlung noch einer anderen als der der Anklageschrift zugrunde liegenden Tat beschuldigt worden oder hat er während der Hauptverhandlung eine strafbare Handlung begangen, so sind die Bestimmungen der §§ 263 und 279 anzuwenden.“
  * § 315 Abs 2 Satz 1: „Ist die Verhandlung auf die neue Tat ausgedehnt worden, so sind auch wegen dieser Tat die entsprechenden Fragen zu stellen.“
  * § 315 Abs 2 Satz 2: „Die Stellung solcher Fragen unterbleibt jedoch, wenn sich in der Hauptverhandlung ergibt, daß eine bessere Vorbereitung der Anklage oder Verteidigung notwendig ist.“
  * § 315 Abs 2 Satz 3: „In diesem Falle hat der Schwurgerichtshof die Hauptverhandlung gegen den Angeklagten, dem die hinzugekommene Tat zur Last gelegt ist, abzubrechen und die Entscheidung über alle diesem Angeklagten zur Last liegenden strafbaren Handlungen einer neuen Hauptverhandlung vorzubehalten oder, falls er diesen Vorgang nicht für zweckmäßig erachtet, dem Ankläger auf dessen Verlangen die Verfolgung wegen der hinzugekommenen Tat im Urteile vorzubehalten.“
* **§ 316 StPO:**
  * § 316: „Erschwerungs- und Milderungsumstände sind nur unter der Voraussetzung Gegenstand einer Zusatzfrage an die Geschworenen, daß in der Hauptverhandlung Tatsachen vorgebracht worden sind, die – wenn sie als erwiesen angenommen werden – einen im Gesetze namentlich angeführten Erschwerungs- oder Milderungsumstand begründen würden, der nach dem Gesetze die Anwendung eines anderen Strafsatzes bedingt.“
* **§ 317 StPO:**
  * § 317 Abs 1: „Die an die Geschworenen zu richtenden Fragen sind so zu fassen, daß sie sich mit Ja oder Nein beantworten lassen.“
  * § 317 Abs 2: „Welche Tatsachen in einer Frage zusammenzufassen oder zum Gegenstande besonderer Fragen zu machen sind, bleibt ebenso wie die Reihenfolge der Fragen der Beurteilung des Schwurgerichtshofes im einzelnen Fall überlassen.“
  * § 317 Abs 3: „Fragen, die nur für den Fall der Bejahung (Zusatzfragen) oder für den Fall der Verneinung einer anderen Frage (Eventualfragen) gestellt werden, sind als solche ausdrücklich zu bezeichnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph): § 312: 83 Treffer, § 313: 109 Treffer, § 314: 134 Treffer, § 316: 36 Treffer und § 317: 38 Treffer, jeweils davon 10 gespeichert und gelesen (mehr als zehn, die übrigen Treffer sind nicht gelesen); § 315: 4 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze, die unter mehreren Paragraphen stehen, sind einmal geführt.
* **OGH RS0119082** (`ECLI:AT:OGH0002:2004:RS0119082`, 11Os147/03; 11Os91/04; 12Os61/06x; 15Os111/06x; 15Os20/06i; 12Os155/07x; 13Os140/08z; 15Os40/09k; 13Os61/09h; 15Os78/13d; 13Os112/14s; 12Os4/15b; 12Os73/16a; 15Os143/16t; 11Os35/17g; 11Os116/17v; 13Os132/17m; 11Os101/18i; 14Os17/20m; 14Os55/20z; 13Os82/20p; 15Os112/20i (15Os113/20m); 12Os15/21d; 14Os34/21p; 12Os41/21b; 12Os62/21s; 13Os23/22i; 11Os12/23h; 13Os48/23t; 15Os103/23w; 12Os46/23s; 13Os14/26x; 14Os11/26p; 14Os114/26k; 2026-10-20; zu § 312 und § 314): »Nach § 312 StPO sind alle gesetzlichen Merkmale der strafbaren Handlung in die (Haupt-)Frage aufzunehmen, und zwar dergestalt, dass nicht nur die Individualisierung der dem Täter angelasteten Tat(en) (nach Ort, Zeit, Gegenstand und dergleichen) zum Zwecke der Ausschaltung der Gefahr der neuerlichen Verfolgung und Verurteilung wegen derselben Tat sichergestellt ist, sondern auch deren Konkretisierung durch Aufnahme der den einzelnen Deliktsmerkmalen entsprechenden tatsächlichen Gegebenheiten, die die Subsumtion des von den Geschworenen ihrem Wahrspruch zugrunde gelegten Sachverhalts überhaupt erst ermöglicht und andererseits die Überprüfbarkeit dieser Subsumtion durch den Obersten Gerichtshof im Rechtsmittelverfahren (§ 345 Abs 1 Z 11 lit a, 12, 13) gewährleistet (WK-StPO § 312 Rz 24).« Gerechnet in `fragefassungErfuellt` (Individualisierung der Tat und Konkretisierung der Deliktsmerkmale sind notwendig).
* **OGH RS0113270** (`ECLI:AT:OGH0002:2000:RS0113270`, 14Os178/99; 13Os133/02; 13Os52/05d; 13Os22/06v; 13Os78/06d; 15Os142/08h; 11Os107/10k; 12Os119/11h; 15Os107/11s; 11Os142/11h; 14Os122/11i; 14Os138/11t; 15Os106/13x; 14Os2/15y; 15Os40/15v; 15Os77/15k; 12Os73/16a; 14Os88/16x; 11Os145/16g; 11Os140/16x; 14Os55/17w; 14Os65/17s; 11Os116/17v; 15Os44/18m; 13Os30/18p; 11Os101/18i; 14Os126/18p; 12Os12/19k; 15Os26/19s; 14Os98/19x; 15Os44/20i; 15Os13/20f; 14Os33/20i; 14Os55/20z; 15Os124/20d; 14Os135/20i; 14Os36/21g; 14Os56/21y; 12Os15/21d; 15Os92/21z; 13Os113/21y; 12Os62/21s; 15Os16/22z; 14Os44/22k (14Os45/22g); 12Os142/22g; 11Os12/23h; 14Os41/23w; 13Os28/23a; 13Os46/23y; 13Os123/23x; 14Os105/24h; 11Os133/24d; 15Os9/25z; 11Os55/25k; 14Os65/25b; 14Os11/26p; 15Os72/26s; 2026-10-19; zu § 312): »Werden in einem Tatbestand auf der subjektiven Tatseite keine vom Mindesterfordernis des § 5 Abs 1 zweiter Halbsatz (§ 7 Abs 1) StGB abweichenden Vorsatzformen oder allfällige zusätzliche Vorsatzerfordernisse verlangt, so wird bedingter Vorsatz unterstellt, der daher in der Frage nach den gesetzlichen Merkmalen der strafbaren Handlung nicht ausdrücklich erwähnt zu werden braucht. Es genügt eine entsprechende Erläuterung in der Rechtsbelehrung.« Gerechnet in `fragefassungErfuellt` (das Vorsatzmerkmal muss bei bedingtem Vorsatz nicht ausdrücklich in der Frage stehen; die Erläuterung in der Rechtsbelehrung steht nicht in diesem Modul).
* **OGH RS0118085** (`ECLI:AT:OGH0002:2003:RS0118085`, 14Os94/03; 11Os161/03; 11Os159/09f; 13Os34/16y (13Os35/16w); 14Os144/15f; 11Os84/17p; 14Os104/17a; 14Os116/17s; 11Os41/19t; 11Os9/20p; 14Os34/21p; 15Os85/21w (15Os86/21t; 15Os87/21i; 15Os88/21m); 14Os88/25k; 15Os72/26s; 2026-10-19; zu § 312 und § 317): »Zwar ist nach jeder echt (also auch und besonders realkonkurrierenden) konkurrierenden strafbaren Handlung grundsätzlich eine eigene Schuldfrage zu stellen, was sich für Fälle von Realkonkurrenz auch aus einem Größenschluss aus § 312 Abs 2 StPO ergibt. Allerdings räumt § 317 Abs 2 StPO dem Schwurgerichtshof ein Ermessen hinsichtlich der Zusammenfassung (auch) von Schuldfragen ein. Grundsätzlich sollte von derartigen "Kumulativfragen" nur sparsam Gebrauch gemacht werden. Unter dem Gesichtspunkt der Befugnis der Geschworenen zu eingeschränkter Bejahung nach § 330 Abs 2 StPO ist eine Zusammenfassung allerdings nur bei verschiedenen Tätern untersagt. So gesehen hat der Schwurgerichtshof durch eine Zusammenfassung der auf zwei realkonkurrierende strafbare Handlungen gerichteten Hauptfragen zu einer einzigen dann nicht gegen die in den §§ 312 bis 317 StPO enthaltenen Vorschriften (als Gesamtheit) verstoßen, wenn die - nach § 324 Abs 2 StPO darüber ins Bild gesetzten - Geschworenen, ausgehend von den Fähigkeiten maßgerechter Laienrichter, in der Lage waren, von der Möglichkeit des § 330 Abs 2 StPO Gebrauch zu machen.« Gerechnet in `besondereHauptfrageZuStellen` (zusammen mit § 312 Abs 2: bei zwei realkonkurrierenden Handlungen grundsätzlich eigene Schuldfrage, Zusammenfassung bei verschiedenen Tätern untersagt, sonst ohne Verstoß, wenn die Geschworenen zur eingeschränkten Bejahung in der Lage waren; die Ausnahme ist Lesart-Eingabe und nicht weiter verallgemeinert als auf zwei realkonkurrierende Handlungen); der Satz zur sparsamen Verwendung (‚sollte‘) ist nicht übernommen.
* **OGH RS0100509** (`ECLI:AT:OGH0002:1980:RS0100509`, 11Os119/80; 10Os104/82; 11Os13/83; 15Os150/87; 11Os4/88; 11Os30/89; 15Os53/89; 14Os94/90; 14Os8/92; 15Os56/92; 11Os100/92 (11Os101/92); 11Os127/92; 14Os41/93; 14Os40/93; 15Os130/93; 14Os146/93; 11Os154/94 (11Os155/94); 14Os114/95; 15Os78/95; 13Os114/96; 15Os172/96; 11Os112/98 (11Os122/98); 14Os41/02; 13Os135/05k; 13Os117/11x; 13Os25/12v; 15Os110/12h (15Os144/12h); 12Os41/21b; 12Os127/21z; 12Os62/21s; 15Os85/21w (15Os86/21t; 15Os87/21i; 15Os88/21m); 15Os50/22z; 14Os98/26g; 2026-09-22; zu § 312): »Hauptfragen sind stets anklagekonform zu stellen.« Gerechnet in `hauptfrageErfuellt`.
* **OGH RS0100505** (`ECLI:AT:OGH0002:1992:RS0100505`, 14Os8/92; 11Os100/92 (11Os101/92); 14Os41/93; 15Os130/93; 14Os146/93; 11Os154/94 (11Os155/94); 15Os78/95; 13Os5/96; 13Os132/96; 13Os135/05k; 13Os117/11x; 12Os41/21b; 15Os85/21w (15Os86/21t; 15Os87/21i; 15Os88/21m); 15Os50/22z; 14Os89/22b; 12Os142/22g; 11Os12/23h; 14Os98/26g; 2026-09-22; zu § 312): »Bei der Stellung der Hauptfragen ist der Schwurgerichtshof grundsätzlich an den Anklagevorwurf gebunden, weshalb der Inhalt dieser Fragen nicht nur in Ansehung des gesetzlichen Tatbestandes, sondern auch hinsichtlich des konkreten Sachverhaltes mit der Anklage übereinstimmen muss.« Gerechnet in `hauptfrageErfuellt`.
* **OGH RS0100780** (`ECLI:AT:OGH0002:1983:RS0100780`, 10Os6/83; 12Os95/83; 9Os184/84; 10Os111/85; 9Os172/85; 11Os4/88; 12Os53/92 (12Os54/92); 14Os41/93; 13Os4/94; 14Os2/95; 11Os4/96; 14Os116/99; 11Os48/02; 11Os147/03; 12Os7/05d; 13Os17/06h; 12Os61/06x; 15Os111/06x; 14Os75/07x; 14Os64/08f; 13Os83/08t; 14Os112/09s; 14Os166/10h; 12Os4/15b; 15Os149/15y; 12Os73/16a; 15Os143/16t; 11Os35/17g; 11Os116/17v; 14Os118/17k; 13Os132/17m; 14Os127/18k; 11Os41/19t; 14Os98/19x; 14Os17/20m; 14Os33/20i; 15Os98/20f; 13Os82/20p; 15Os112/20i (15Os113/20m); 14Os135/20i; 12Os41/21b; 12Os151/21d; 15Os24/22a; 14Os44/22k (14Os45/22g); 11Os12/23h; 13Os48/23t; 12Os46/23s; 12Os29/25v (12Os30/25s); 13Os14/26x; 2026-04-22; zu § 312): »Zur "deutlichen Bezeichnung der Tat" in einer Frage ist erforderlich, dass sie (über die Angabe der gesetzlichen Deliktsmerkmale in Form der verba legalia hinaus) konkrete Tatumstände anführt, die die rechtliche Überprüfung des Wahrspruchs durch den Schwurgerichtshof gleichwie (im Rechtsmittelverfahren) durch den OGH ermöglichen.« Gerechnet in `fragefassungErfuellt`.
* **OGH RS0089704** (`ECLI:AT:OGH0002:1980:RS0089704`, 10Os147/80; 13Os185/81; 9Os48/82; 11Os4/88; 11Os170/87; 12Os39/06m; 14Os116/19v; 11Os9/26x; 2026-03-17; zu § 312): »Ist das Vorliegen eines die Zurechnungsfähigkeit ausschließenden Rauschzustandes indiziert, so entspricht einzig und allein ein "Dreifragenschema" (Hauptfrage - Zusatzfrage nach § 11 StGB - Eventualfrage in Richtung § 287), nicht aber auch das "Zweifragenschema" dem Gesetz (so schon SSt 44/32, EvBl 1974/77, 1975/285, 10 Os 170/79, 10 Os 61/80 uva).« Gerechnet in `zweifragenschemaGenuegt`.
* **OGH RS0100568** (`ECLI:AT:OGH0002:1972:RS0100568`, 13Os6/72; 13Os69/72; 9Os114/73; 12Os143/78; 13Os44/78; 10Os61/80; 10Os147/80; 13Os38/81; 13Os185/81; 9Os48/82; 9Os46/85; 11Os179/85; 9Os24/86; 13Os126/92; 11Os171/94; 11Os9/26x; 2026-03-17; zu § 312): »Das Zweifragenschema (Hauptfrage auf die Anklagetat und Eventualfrage in Richtung des Vergehens nach § 287 StGB - ohne Stellung einer Zusatzfrage in Richtung des § 11 StGB) kann dann als hinreichend angesehen werden, wenn kein Anhaltspunkt dafür besteht, daß der Angeklagte die Tat im Zustand unverschuldeter voller Berauschung begangen hätte (siehe Gebert-Pallin-Pfeiffer Entscheidung Nr 57 zu § 314 StPO).« Gerechnet in `zweifragenschemaGenuegt`.
* **OGH RS0100495** (`ECLI:AT:OGH0002:1993:RS0100495`, 13Os126/92; 15Os103/94; 15Os101/95; 12Os171/97; 13Os30/03; 11Os94/06t; 13Os128/06g; 13Os22/23v; 13Os51/23h; 14Os120/25s; 2026-01-13; zu § 312 und § 314): »Anders als bei der Formulierung von Schuldfragen (§§ 312, 314 StPO) sowie von unechten Zusatzfragen (§ 316 StPO), in welchen die Tat nicht nur individualisiert, sondern darüber hinaus (durch die Anführung jener konkreten Tatsachen, welche die abstrakten Tatbestandsmerkmale und Qualifikationsmerkmale im Einzelfall verwirklichen) auch ausreichend konkretisiert werden muss (vgl EvBl 1985/97; EvBl 1985/134) genügt es bei der Abfassung von echten Zusatzfragen (§ 313 StPO), darin jene im Gesetz angeführten Gründe anzugeben, welche nach dem die Stellung einer solchen Frage indizierenden Tatsachenvorbringen in der Hauptverhandlung den in Betracht kommenden Straflosigkeitsgrund in concreto zu begründen vermögen, ohne dass es einer weitergehenden Konkretisierung (oder gar Spezialisierung) des von den Geschworenen ihrem Wahrspruch über die echte Zusatzfrage zugrunde zu legenden Sachverhalts bedarf (vgl abermals EvBl 1985/97, 12 Os 135/86).« Gerechnet in `fassungGenuegtNachFrageart` (der Rechtssatz nennt auch die uneigentlichen Zusatzfragen des § 316).
* **OGH RS0135527** (`ECLI:AT:OGH0002:2025:RS0135527`, 13Os111/25k; 2025-10-15; zu § 312): »Gemäß § 312 Abs 1 StPO ist die Hauptfrage darauf gerichtet, ob der Angeklagte schuldig ist, die der Anklage zugrunde liegende strafbare Handlung begangen zu haben. Der Schwurgerichtshof (§ 310 Abs 1 erster Satz StPO) muss daher den in Rede stehenden Lebenssachverhalt so umschreiben, dass er allen Tatbestandselementen einer bestimmten strafbaren Handlung entspricht.« Gerechnet in `hauptfrageErfuellt` (siehe auch `StPO.FragenFestsetzung`).
* **OGH RS0100871** (`ECLI:AT:OGH0002:1976:RS0100871`, 11Os108/76; 11Os186/77; 12Os62/78; 10Os16/80; 11Os11/81; 9Os191/80; 12Os127/81; 9Os4/82; 9Os140/83; 10Os18/84; 9Os19/84; 11Os216/83; 10Os38/84; 9Os192/83; 9Os66/84; 13Os118/84; 13Os177/84; 11Os123/85; 13Os135/85; 12Os142/85; 11Os25/86; 12Os195/85; 13Os44/86; 9Os113/86; 15Os98/87; 11Os115/87; 15Os75/87; 15Os15/88; 11Os161/87; 11Os55/89; 14Os105/89; 11Os107/91 (11Os108/91); 12Os53/92 (12Os54/92); 11Os89/92; 15Os113/92; 11Os138/93; 14Os180/93; 14Os102/96; 15Os66/97; 15Os197/98; 14Os149/02; 14Os75/07x; 15Os32/08g; 11Os114/10i; 11Os82/11k; 12Os110/14i; 15Os38/15z; 12Os67/16v; 15Os130/18h; 13Os6/19k; 15Os44/20i; 12Os46/20m; 15Os115/22h; 13Os138/25f; 11Os9/26x; 12Os54/26x; 2026-07-01; zu § 313 und § 314): »Von einem "Vorbringen" kann nur gesprochen werden, wenn im Beweisverfahren Umstände hervorkommen, die die Annahme solcher Tatsachen als zutreffend in den näheren Bereich der Möglichkeit rücken.« Gerechnet in `vorbringenLiegtVor`.
* **OGH RS0100396** (`ECLI:AT:OGH0002:1985:RS0100396`, 13Os181/85; 11Os25/86; 13Os76/06k; 13Os137/06f; 13Os51/07k; 15Os61/07w; 13Os59/08p; 13Os151/08t; 13Os116/09x; 13Os125/10x; 15Os38/15z; 11Os102/20i; 14Os148/21b; 14Os141/22z; 12Os55/23i; 12Os54/26x; 2026-07-01; zu § 313 und § 314): »Die "Tatsachen" müssen so weit konkretisiert sein, dass sie, wäre das Schöffengericht zuständig, der Begründungspflicht des § 270 Abs 2 Z 5 StPO unterlägen.« Gerechnet in `vorbringenLiegtVor`.
* **OGH RS0100527** (`ECLI:AT:OGH0002:1993:RS0100527`, 14Os1/93; 14Os78/03; 13Os121/05a; 15Os45/07t; 14Os122/12s; 14Os79/19b; 15Os44/20i; 14Os17/20m; 11Os16/20t; 12Os118/22b; 14Os58/23w; 15Os100/23d; 11Os33/24y; 15Os23/24g; 15Os75/24d; 15Os149/24m; 15Os38/25i; 14Os11/26p; 2026-05-19; zu § 313): »Eine allfällige Zurechnungsunfähigkeit des Täters ist im geschwornengerichtlichen Verfahren nur dann zum Gegenstand einer Zusatzfrage zu machen, wenn Verfahrensergebnisse Anlass zu Zweifeln an der biologischen Schuldfähigkeit des Angeklagten, seiner strafrechtlichen Verantwortlichkeit im konkreten Fall, geben, wenn also im Beweisverfahren für das Vorliegen eines im § 11 StGB beschriebenen, die Dispositionsfähigkeit oder Diskretionsfähigkeit des Angeklagten ausschließenden Ausnahmezustandes konkrete (objektive) Anhaltspunkte hervorgekommen sind.« Gerechnet in `zusatzfrageZurechnungsunfaehigkeit`.
* **OGH RS0100678** (`ECLI:AT:OGH0002:1988:RS0100678`, 11Os4/88; 14Os94/89; 13Os4/02; 11Os102/07w; 11Os19/07i; 11Os45/18d; 13Os138/25f; 11Os9/26x; 2026-03-17; zu § 313): »Ein "Vorbringen" von Tatsachen liegt vor, wenn im Beweisverfahren konkrete Umstände behauptet werden oder sonst hervorkommen, die einen Strafausschließungsgrund oder Strafaufhebungsgrund begründen könnten (Mayerhofer-Rieder 2.Auflage, Entscheidung 13 ff zu § 313 StPO).« Gerechnet in `vorbringenLiegtVor` (hinreichende Seite: konkrete Umstände, die einen Grund begründen ‚könnten‘; Spannung zu den strengeren Rechtssätzen als Lesart-Eingabe, siehe Spannungen).
* **OGH RS0100622** (`ECLI:AT:OGH0002:1973:RS0100622`, 12Os59/73; 10Os22/75; 12Os43/75; 9Os21/76; 9Os104/81; 11Os122/81; 12Os41/82; 9Os49/83; 9Os153/82; 11Os216/83; 13Os118/84; 12Os195/85; 12Os147/94; 15Os43/97; 12Os119/05z; 11Os102/07w; 11Os19/07i; 11Os84/17p; 11Os102/20i; 14Os141/22z; 13Os93/25p; 13Os138/25f; 11Os9/26x; 2026-03-17; zu § 313): »Die Stellung einer Zusatzfrage setzt voraus, dass ein solches Maß konkreter Tatsachen behauptet wurde, dass darin ein bestimmter Strafausschließungsgrund oder Strafaufhebungsgrund voll Deckung findet (KH 2781 und 3063); allgemein gehaltene, nicht gehörig substantiierte Behauptungen reichen nicht hin (KH 434).« Gerechnet in `vorbringenLiegtVor`.
* **OGH RS0100625** (`ECLI:AT:OGH0002:1974:RS0100625`, 11Os20/74; 11Os107/74; 10Os67/76; 11Os186/77; 12Os162/79; 9Os112/81; 12Os137/82; 10Os38/84; 12Os144/84; 13Os135/85; 12Os9/93 (12Os10/93); 13Os88/95; 15Os73/96; 14Os149/02; 15Os53/06t; 11Os67/25z; 13Os28/26f; 15Os72/26s; 2026-10-19; zu § 314): »Die Stellung einer Eventualfrage muss jeweils über den Rahmen bloßer Mutmaßungen hinaus durch das Verfahrensergebnis, insbesondere durch die Angeklagtenverantwortung, durch Zeugenaussagen oder Ausführungen von Sachverständigen indiziert sein, wobei die sie bedingenden Tatsachen bestimmt und erheblich sein müssen.« Gerechnet in `eventualfrageIndiziert`.
* **OGH RS0101072** (`ECLI:AT:OGH0002:1976:RS0101072`, 13Os77/76; 10Os18/84; 13Os161/86; 11Os82/87; 14Os105/89; 14Os95/92; 12Os138/93; 11Os4/96; 14Os102/96; 14Os35/06p; 11Os133/24d; 11Os67/25z; 13Os28/26f; 15Os72/26s; 2026-10-19; zu § 314): »Kein Anlaß zu einer Eventualfrage die sich bloß auf denkmögliche Alternativen bzw nicht gewählte Verteidigungsvarianten gründen würde.« Gerechnet in `eventualfrageBlossDenkmoeglich`.
* **OGH RS0101087** (`ECLI:AT:OGH0002:1974:RS0101087`, 9Os23/74; 10Os28/77; 12Os4/78; 10Os131/78; 11Os67/87; 11Os100/92 (11Os101/92); 12Os148/92; 11Os124/93; 15Os73/96; 12Os101/97; 13Os140/98; 14Os136/04; 11Os24/06y; 13Os151/08t; 11Os24/09b; 14Os79/09p; 13Os116/09x; 14Os73/10g; 11Os82/11k; 12Os74/11s; 13Os117/11x; 14Os174/13i; 15Os182/13y; 15Os40/15v; 15Os77/15k; 14Os65/15p; 13Os37/16i; 15Os146/16h; 13Os42/20f; 13Os19/21z; 14Os37/21d; 14Os148/21b; 12Os32/23g (12Os33/23d); 14Os118/23v; 14Os11/24k; 12Os72/24s; 12Os77/24a; 15Os63/24i; 15Os140/24p; 14Os37/25k; 14Os33/25x (14Os34/25v); 11Os67/25z; 14Os120/25s; 15Os66/26h; 12Os54/26x; 15Os72/26s; 2026-10-19; zu § 314): »Eventualfragen sind nur zu stellen, insoweit sie durch die Verfahrensergebnisse "indiziert" sind, das heißt, wenn in der Hauptverhandlung Tatsachen vorgebracht worden sind, die im Falle ihrer Erweislichkeit dem durch die korrespondierende Hauptfrage erfassten Sachverhalt eine andere juristische Gestaltung verleihen.« Gerechnet in `eventualfrageIndiziert`.
* **OGH RS0100628** (`ECLI:AT:OGH0002:1974:RS0100628`, 13Os87/74; 13Os7/80; 1980-09-18; zu § 315): »Über das Vorhandensein der Notwendigkeit einer besseren Vorbereitung der Anklage oder Verteidigung hat der Schwurgerichtshof - als einer questio facti - unter Berücksichtigung der Umstände des jeweiligen Falles nach freiem (pflichtgemäßem) Ermessen zu entscheiden, wobei bloße Zweckmäßigkeitserwägungen eine Trennung der verschiedenen Anklagepunkte nicht zu rechtfertigen vermögen.« Gerechnet in `trennungDerAnklagepunkte`.
* **OGH RS0100627** (`ECLI:AT:OGH0002:1974:RS0100627`, 13Os87/74; 1974-10-17; zu § 315): »Eine Verletzung des § 315 StPO stellt den Nichtigkeitsgrund der Z 6 des § 345 Abs 1 StPO dar.« Gerechnet in `nichtigkeitWegenVerletzungVonParagraph315`.
* **OGH RS0100784** (`ECLI:AT:OGH0002:1973:RS0100784`, 13Os96/73; 1973-09-13; zu § 315): »Keine Bindung an das seinerzeitige Fragenschema in der wiederholten Verhandlung.« Gerechnet in `bindungAnFruehereFragen` (Rechtssatz zu einer wiederholten Verhandlung).
* **OGH RS0119249** (`ECLI:AT:OGH0002:2004:RS0119249`, 14Os80/04; 12Os38/05p; 15Os1/07x; 15Os85/07z; 13Os83/08t; 13Os44/09h; 13Os26/10p; 11Os68/11a; 15Os117/11m; 15Os18/13f; 11Os79/15z; 12Os21/17f; 12Os155/18p; 11Os44/19h; 13Os107/25x; 2026-01-07; zu § 316): »1. Die StPO versteht unter dem Begriff des anzuwendenden Strafsatzes nur die rechtsrichtige Subsumtion. Die "einen bestimmten Strafsatz bedingenden Tatumstände" (§ 260 Abs 1 Z 1 StPO) meinen also nur die Deliktsbeschreibung, nicht aber weitere Strafbarkeitsvoraussetzungen. Auch § 316 StPO zielt mit dem Begriff "Strafsatz" auf die gesetzliche Strafdrohung der strafbaren Handlung ab, der die Tat des Angeklagten subsumiert wurde. Demgemäß sind uneigentliche Zusatzfragen danach, ob der Angeklagte die Tat als Jugendlicher (vergleiche § 5 JGG) oder vor Vollendung des 21. Lebensjahres (§ 36 StGB) begangen hat, nicht zu stellen. 2. Die einen Schuldspruch (§ 260 Abs 1 Z 2 StPO) logisch voraussetzende Frage der Strafbefugnis ist der mit Rüge nach § 281 Abs 1 Z 10 StPO zu bekämpfenden Subsumtion nachgeordnet. Während also eine Beibringung neuer Tatsachen oder Beweismittel, die eine Subsumtion der Tat unter ein milderes Strafgesetz bedingen könnten, zum Gegenstand eines Wiederaufnahmeantrages nach § 353 Z 2 StPO zu machen ist, ist die mit Nichtigkeit nach § 281 Abs 1 Z 11 erster Fall StPO bewehrte, (behauptete) Nichtanwendung des § 5 Z 4 JGG nach § 31a Abs 1 StGB zu beurteilen.« Gerechnet in `zusatzfrageNachAlter` (Nummer 1 des Rechtssatzes; die Nummer 2 betrifft die Strafbefugnis im Rechtsmittelverfahren und die Wiederaufnahme, § 281 und § 353, nicht in diesem Paket).
* **OGH RS0124171** (`ECLI:AT:OGH0002:2008:RS0124171`, 13Os83/08t; 13Os23/22i; 13Os48/23t; 13Os6/24t; 15Os49/24f; 15Os72/25i; 2025-07-16; zu § 316 und § 317): »Irrtümer über normative Tatbestandsmerkmale betreffen den Tatvorsatz und sind Gegenstand der Schuldfragen, nicht eigentlicher Zusatzfragen.« Gerechnet in `eigentlicheZusatzfrageFuerIrrtum`.
* **OGH RS0091034** (`ECLI:AT:OGH0002:1977:RS0091034`, 13Os14/77; 13Os181/77; 10Os154/78; 10Os49/80; 13Os49/81; 10Os31/82; 11Os90/82; 10Os104/82; 12Os176/82; 9Os95/83; 12Os20/84; 9Os118/84; 10Os115/85; 12Os142/85; 13Os197/85; 11Os9/87; 11Os88/87; 13Os111/87; 13Os170/87; 14Os121/88; 11Os92/89; 13Os35/91; 11Os107/91 (11Os108/91); 12Os53/92 (12Os54/92); 12Os35/93 (12Os36/93); 11Os161/94; 14Os15/97; 11Os161/03; 12Os122/05s (12Os123/05p); 13Os83/07s; 12Os33/09h; 15Os38/19f; 12Os62/21s; 11Os29/25m; 2025-05-06; zu § 316): »Strafsatzändernde Erschwerungsumstände und Milderungsumstände können Gegenstand einer Zusatzfrage nach § 316 StPO sein, sie können aber auch in die Hauptfrage aufgenommen werden.« Gerechnet in `strafsatzaenderndeUmstaendeGegenstand`.
* **OGH RS0100643** (`ECLI:AT:OGH0002:1967:RS0100643`, 12Os72/67; 12Os40/70; 9Os65/73; 11Os40/75; 11Os34/78; 9Os4/79; 12Os26/81; 10Os62/82; 14Os190/88; 13Os50/93; 15Os103/94; 11Os1/95; 15Os55/97; 15Os31/05f; 12Os27/22w; 12Os65/24m; 14Os105/24h; 2024-12-16; zu § 316): »Gemäß § 316 StPO sind Erschwerungsumstände und Milderungsumstände nur unter der Voraussetzung Gegenstand einer Zusatzfrage an die Geschwornen, daß in der Hauptverhandlung Tatsachen vorgebracht worden sind, die - wenn sie als erwiesen angenommen werden, - einen im Gesetz namentlich angeführten Erschwerungsumstand oder Milderungsumstand begründen würden, der nach dem Gesetze die Anwendung eine anderen Strafsatzes bedingt. Es können nur solche Strafzumessungsgründe den Gegenstand einer Zusatzfrage bilden, denen nach dem Strafgesetz strafsatzändernde Bedeutung zukommt. Werden in der Hauptverhandlung aber lediglich Tatsachen vorgebracht, die zwar für die Strafzumessung an sich bedeutsam sein können, (zB Täter ist eine psychopathische Persönlichkeit) denen nach dem Strafgesetz aber keine strafsatzändernde Wirkung zukommt, so mangelt es an den Voraussetzungen zur Stellung einer Zusatzfrage im Sinne des § 316 StPO.« Gerechnet in `zusatzfrageNachParagraph316` (nur strafsatzändernde Strafzumessungsgründe).
* **OGH RS0117501** (`ECLI:AT:OGH0002:2003:RS0117501`, 13Os30/03; 11Os85/05t; 13Os78/06d; 14Os118/06v; 11Os94/06t; 11Os112/07s; 15Os43/08z; 12Os114/12z; 14Os68/14b; 12Os4/15b; 15Os51/20v; 11Os74/21y; 13Os74/22i; 13Os22/23v; 13Os51/23h; 2023-09-20; zu § 316): »Im geschworenengerichtlichen Verfahren ist nicht nach der konkreten Fallgestaltung zu fragen, sondern nur nach dem Vorliegen der gesetzlichen Kriterien des Strafausschließungsgrundes schlechthin (vgl § 313 StPO [" ... nach dem Strafausschließungs- oder Strafaufhebungsgrund ... zu stellen"], wogegen §§ 312, 314 und 316 StPO in Hinsicht auf Schuldfragen ausdrücklich auf Tatsachen und nicht bloß auf die rechtlichen Kriterien abstellen). Zwar bilden - ebenso wie in den Fällen der §§ 314, 316 StPO - in der Hauptverhandlung vorgekommene Tatsachen den Anlass, nicht aber den Inhalt der Fragestellung (WK-StPO §281 Rz 619).« Gerechnet in `fassungGenuegtNachFrageart` (echte Zusatzfrage: nur nach den gesetzlichen Kriterien).
* **OGH RS0092164** (`ECLI:AT:OGH0002:1975:RS0092164`, 13Os93/75; 10Os115/75; 13Os167/75; 12Os134/76; 10Os88/83; 12Os37/85; 11Os30/89; 15Os53/89; 12Os82/92; 11Os127/92; 15Os77/93; 13Os154/93; 15Os189/93; 11Os44/97; 13Os85/20d; 12Os142/22g; 2023-02-23; zu § 316): »§ 76 StGB stellt ein eigenes Tatbild dar und enthält daher nicht bloß einen namentlich angeführten Milderungsumstand, der für Mord nach § 75 StGB die Anwendung eines anderen Strafsatzes bedingen würde; es ist somit (bei Anklage wegen § 75 StGB) in Richtung § 76 StGB nicht eine "uneigentliche" Zusatzfrage (§ 316 StPO) zu stellen, sondern eine Eventualfrage im Sinne § 314 Abs 1 StPO.« Gerechnet in `eventualfrageStattZusatzfrage`.
* **OGH RS0100893** (`ECLI:AT:OGH0002:1960:RS0100893`, 8Os5/60; 10Os92/69; 13Os142/73; 9Os179/73; 12Os133/74; 11Os8/75; 9Os23/76; 11Os101/84; 14Os94/03; 11Os161/03; 15Os100/08g; 11Os84/17p; 14Os88/25k; 15Os72/26s; 2026-10-19; zu § 317): »Mehrere unter denselben Deliktsbegriff fallende Taten, zum Beispiel mehrere auch an verschiedenen Personen, zu verschiedenen Zeiten und an verschiedenen Orten begangene Diebstähle, können in einer Schuldfrage, einer sogenannten Kumulativfrage, zusammengefasst werden.« Gerechnet in `kumulativfrageBeiGleichemDeliktsbegriff`.
* **OGH RS0100931** (`ECLI:AT:OGH0002:1992:RS0100931`, 13Os101/91; 13Os29/92; 12Os89/92; 11Os100/92 (11Os101/92); 13Os156/94; 11Os1/95; 13Os64/96; 12Os172/96; 14Os74/97; 14Os41/02; 11Os125/03; 11Os51/19p; 12Os62/21s; 11Os111/21i; 13Os145/25k (13Os4/26a); 2026-05-27; zu § 317): »Die Verbindung oder Teilung von Fragen ist aus dem Grund des § 345 Abs 1 Z 6 StPO nur anfechtbar, wenn der Schwurgerichtshof den Geschwornen durch Form und Inhalt der Fragestellung entgegen den Vorschriften der §§ 312 bis 317 (Abs 1 und Abs 3) StPO die vollständige Prüfung des Sachverhaltes und die erschöpfende Beurteilung desselben unmöglich macht oder die Gefahr einer pauschalen Beurteilung der zusammengefaßten Fragen ohne sorgfältige Prüfung der Schuld im Einzelfall heraufbeschwört und solcherart den Ermessensbereich überschreitet.« Gerechnet in `anfechtungWegenVerbindungOderTeilung` (‚nur anfechtbar‘).
* **OGH RS0100904** (`ECLI:AT:OGH0002:1974:RS0100904`, 13Os42/74; 12Os59/83; 9Os137/84; 13Os108/84; 12Os37/85; 14Os44/99; 15Os11/24t; 2024-04-17; zu § 317): »Nichtigkeit gemäß õ 345 Abs 1 Z 6 StPO wegen Verletzung des õ 317 Abs 2 StPO ist auch bei unlogischer Reihenfolge der gestellten Fragen gegeben (hier: Die auf Notwehr im Sinne õ 2 lit g 1.Alternative StG lautende Zusatzfrage wurde nach der auf schuldhafte Notwehrüberschreitung gerichteten Eventualfrage gestellt, wobei die Vorfrage, ob überhaupt der Rechtfertigungsgrund der Notwehr vorliegt, von der vorherigen Bejahung der auf fahrlässige Überschreitung der Grenzen der Notwehr gerichteten Eventualfrage abhängig gemacht wurde).« Gerechnet in `nichtigkeitWegenReihenfolge`.
* **OGH RS0100962** (`ECLI:AT:OGH0002:1971:RS0100962`, 10Os38/71; 11Os91/72; 13Os142/73; 12Os133/74; 11Os8/75; 10Os32/75; 9Os71/77; 9Os52/81; 10Os99/82; 9Os11/83; 12Os179/83; 11Os101/84; 12Os142/85; 11Os27/87; 11Os9/87; 13Os101/91; 12Os89/92; 15Os101/95; 13Os64/96; 15Os100/08g; 15Os85/21w (15Os86/21t, 15Os87/21i, 15Os88/21m); 2021-10-20; zu § 317): »Eine Verbindung mehrerer Fakten in einer Frage ist zulässig, wenn durch die Zusammenfassung dem Gebote, den Geschwornen eine vollständige Prüfung des Sachverhaltes und ein klare und erschöpfende Beurteilung zu ermöglichen, unter allen Umständen Rechnung getragen ist (JBl 1958,78 = SSt 28/67 ua).« Gerechnet in `verbindungMehrererFaktenZulaessig`.

Gelesen und nicht übernommen:
* RS0120766 (OGH, zu § 313 und § 314): Wer die unterlassene Aufnahme einer Zusatzfrage rügt und sich auf ein Beweisergebnis beruft, muss die Einlassung in ihrer Gesamtheit berücksichtigen; das betrifft die Darstellung der Nichtigkeitsbeschwerde (§ 345, nicht in diesem Paket).
* RS0132634 (OGH, zu § 313, § 314 und § 316): Kriterien der ordnungsgemäßen Darstellung der Fragenrüge (§ 345 Abs 1 Z 6); Rechtsmittelverfahren, nicht in diesem Paket.
* RS0116961 (OGH, zu § 316 und § 317): Eine Fragenrüge, die nicht darlegt, warum die Unterlassung einer uneigentlichen Zusatzfrage trotz § 330 Abs 2 eine der §§ 312 bis 317 verletzt, ist nicht dem Gesetz gemäß ausgeführt; Darstellung des Rechtsmittels, nicht in diesem Paket.
* RS0127264 (OGH, zu § 314): Sachverhaltsannahmen, die eine andere rechtliche Beurteilung nicht indizieren, betreffen keine entscheidenden Tatsachen und sind Gegenstand der Tatsachenrüge; Rechtsmittelverfahren, nicht in diesem Paket.
* RS0089266 (OGH, zu § 313): Notwehrüberschreitung aus asthenischem Affekt, Putativnotwehr und Putativnotwehrexzess schließen die Strafbarkeit für vorsätzliche Tatbegehung aus; materielles Strafrecht (§ 3 Abs 2 und § 8 StGB), nicht Fragestellung.
* RS0100645 (OGH, zu § 315, § 316 und § 317): ‚Voraussetzungen der Stellung einer Zusatzfrage wegen Putativnotwehr - Beschränkung der Rechtsbelehrung auf die tatsächlich gestellten Fragen.‘; Stichwort ohne Voraussetzung im Rechtssatz; die Beschränkung der Rechtsbelehrung steht in `StPO.RechtsbelehrungGeschworene`.
* RS0100674 (OGH, zu § 317): Der Hinweis in der Abfassung der Fragen auf deren Verhältnis zueinander ist vom Gesetz nicht verboten; ein Ergebnis wäre eine Konstante.
* RS0100972 (OGH, zu § 317): Die Befugnis nach Abs 2 wird durch Natur und Zweck der Fragestellung eingeschränkt; Grundsatz ohne Eingaben und Rechenregel, die Grenzen sind in `verbindungMehrererFaktenZulaessig` und `anfechtungWegenVerbindungOderTeilung` gerechnet.

## Spannungen

### Eine besondere Hauptfrage je zusammentreffender strafbarer Handlung und die Zusammenfassung zu einer Kumulativfrage
**Art:** Einschränkung

**Wortlaut:** § 312 Abs 2: „Treffen in der dem Angeklagten in der Anklage zur Last gelegten Tat die Merkmale mehrerer strafbarer Handlungen zusammen, ohne daß eine in der anderen aufgeht, so ist für jede der zusammentreffenden strafbaren Handlungen eine besondere Hauptfrage zu stellen.“ (NOR12030635)

**Rechtsprechung:** OGH RS0118085 (`ECLI:AT:OGH0002:2003:RS0118085`), zuletzt 2026-10-19: »[…] So gesehen hat der Schwurgerichtshof durch eine Zusammenfassung der auf zwei realkonkurrierende strafbare Handlungen gerichteten Hauptfragen zu einer einzigen dann nicht gegen die in den §§ 312 bis 317 StPO enthaltenen Vorschriften (als Gesamtheit) verstoßen, wenn die - nach § 324 Abs 2 StPO darüber ins Bild gesetzten - Geschworenen, ausgehend von den Fähigkeiten maßgerechter Laienrichter, in der Lage waren, von der Möglichkeit des § 330 Abs 2 StPO Gebrauch zu machen.«

**Modell:** Der Wortlaut verlangt eine besondere Hauptfrage je Handlung; der Rechtssatz lässt für zwei realkonkurrierende Handlungen die Zusammenfassung zu, sofern nicht verschiedene Täter betroffen sind und die Geschworenen zur eingeschränkten Bejahung in der Lage waren. Beides ist eine Rechnung (`besondereHauptfrageZuStellen`): Die Pflicht nach Abs 2 besteht; die Ausnahme der Rechtsprechung ist eine eigene Eingabe (Lesart-Wertung) und wird nur bei zwei realkonkurrierenden Handlungen und ohne verschiedene Täter eröffnet; gilt sie, entfällt die Pflicht, gilt sie nicht, bleibt sie, und ist sie ‚offen‘, ist das Ergebnis ‚offen‘ (`fragen_312_beispiele`, am selben Fall mit allen drei Lesarten). Eine Ausweitung auf mehr als zwei Handlungen oder andere Konkurrenzen steht im Rechtssatz nicht und ist nicht gerechnet.

### Vorsatz in der Frage nach den gesetzlichen Merkmalen
**Art:** Einschränkung

**Wortlaut:** § 312 Abs 1 Satz 2: „Dabei sind alle gesetzlichen Merkmale der strafbaren Handlung in die Frage aufzunehmen […]“ (NOR12030635)

**Rechtsprechung:** OGH RS0113270 (`ECLI:AT:OGH0002:2000:RS0113270`), zuletzt 2026-10-19: »[…] so wird bedingter Vorsatz unterstellt, der daher in der Frage nach den gesetzlichen Merkmalen der strafbaren Handlung nicht ausdrücklich erwähnt zu werden braucht. Es genügt eine entsprechende Erläuterung in der Rechtsbelehrung.«

**Modell:** Der Wortlaut verlangt alle gesetzlichen Merkmale in der Frage; der Rechtssatz nimmt den bedingten Vorsatz aus. Das Modell rechnet die Ausnahme dort, wo die Voraussetzung geprüft wird: `fragefassungErfuellt` führt das Vorsatzmerkmal als eigene Eingabe (ausdrücklich aufgenommen, abweichende Vorsatzform), so dass die Ausnahme angewandt wird und nicht neben der Funktion steht (`fragen_312_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Vorbringen‘ (§ 313, § 314): RS0100678 gegenüber RS0100622 und RS0100871:** RS0100678 lässt konkrete Umstände genügen, die einen Strafausschließungs- oder Strafaufhebungsgrund begründen könnten; RS0100622 verlangt ein Maß konkreter Tatsachen, in dem der Grund voll Deckung findet, und lässt allgemein gehaltene Behauptungen nicht genügen; RS0100871 verlangt, dass die Annahme der Tatsachen in den näheren Bereich der Möglichkeit rückt. RS0100678 ist die hinreichende Bedingung (‚liegt vor, wenn … könnten‘), die anderen drei sind notwendige Bedingungen. Welche gilt, entscheidet das Modell nicht: Die Lesart ist eine Eingabe (`vorbringenLiegtVor`), bei ‚offen‘ ist das Ergebnis ‚offen‘, wo die Lesarten verschieden ausgehen (`fragen_313_314_beispiele`, am selben Sachverhalt mit allen drei Lesarten).
* **‚sofern‘ (§ 314 Abs 2):** Der Text nennt die Bedingung, dass der Schwurgerichtshof nach Anhörung der Parteien weder Vertagung noch Ausscheidung für notwendig erachtet, ohne ‚nur‘. Das Modell liest sie als hinreichend für die Befugnis (`strengereFrageMoeglich`), sonst ‚nicht geregelt‘.
* **‚strenger‘ (§ 314 Abs 1 und 2):** Wann ein Strafgesetz strenger oder nicht strenger ist, steht nicht im Text; das Modell nimmt die Einordnung als Eingabe (`Eventualfall`).
* **‚Parteien‘ und ‚Ankläger‘ (§ 314 Abs 2, § 315 Abs 2):** Wer Ankläger im Sinn des § 315 Abs 2 Satz 3 ist, wird nicht ausgeführt; das Modell rechnet die Verlangensrechte nicht und nimmt das Verlangen des Anklägers als Eingabe.
* **‚Zusatzfrage‘ in § 313 und § 317 Abs 3:** § 313 nennt die Frage nach dem Strafausschließungs- oder Strafaufhebungsgrund ‚Zusatzfrage‘, § 316 bezeichnet die Frage nach Erschwerungs- und Milderungsumständen als Gegenstand einer Zusatzfrage (RS0100495 nennt sie ‚unechte‘ oder ‚uneigentliche‘ Zusatzfrage); § 317 Abs 3 nennt Zusatzfragen für den Fall der Bejahung einer anderen Frage. Das Modell unterscheidet die echte und die uneigentliche Zusatzfrage nach der Rechtsprechung, für die Bezeichnungspflicht gelten beide als Zusatzfragen.

## Befunde

* **Hauptfrage und Fassung (`fragen_312_beispiele`):** Die Hauptfrage muss mit der Anklage nach Tatbestand und Sachverhalt übereinstimmen; alle gesetzlichen Merkmale, Individualisierung und Konkretisierung sind notwendig; die ausdrückliche Nennung des Vorsatzmerkmals entfällt nur, wenn der Vorsatz weder abweichend geformt noch durch zusätzliche Erfordernisse gekennzeichnet ist (RS0113270, in die Fassungsprüfung eingebaut); echte Zusatzfragen nennen nur die gesetzlichen Kriterien; ein Zweifragenschema genügt nur ohne Hinweis auf unverschuldete volle Berauschung. Die Pflicht zur besonderen Hauptfrage je Handlung (§ 312 Abs 2) entfällt bei zwei realkonkurrierenden Handlungen desselben Täters nur nach RS0118085 und nur, wenn die Geschworenen die Frage eingeschränkt bejahen konnten (Lesart zur Ausnahme); sonst bleibt es bei der Pflicht.
* **Zusatz- und Eventualfragen (`fragen_313_314_beispiele`):** Zusatzfrage bei Vorbringen von Tatsachen eines Strafausschließungs- oder Strafaufhebungsgrundes (die Lesart zum Vorbringen entscheidet: streng, dann notwendige Bedingung; sonst genügen konkrete Umstände nach RS0100678); Eventualfragen bei Versuch, Beitragstäterschaft und einem anderen, nicht strengeren Strafgesetz; die strengere Frage nur bei Anhörung und ohne Vertagung oder Ausscheidung.
* **Neue Tat (`fragen_315_beispiele`):** Die Fragen zur hinzugekommenen Tat entfallen bei notwendiger besserer Vorbereitung; die Brücken zu § 263 und § 279 gelten für das Geschworenengericht.
* **Uneigentliche Zusatzfragen (`fragen_316_beispiele`):** Nur bei strafsatzändernden Umständen; nicht für Jugendliche oder junge Erwachsene; § 76 StGB neben § 75 StGB als Eventualfrage.
* **Fassung und Reihenfolge (`fragen_317_beispiele`):** Ja-Nein-Form; Ermessen des Schwurgerichtshofs; Kumulativfrage bei gleichem Deliktsbegriff; Nichtigkeit bei unlogischer Reihenfolge; ausdrückliche Bezeichnung.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Das Merkmal ‚strenger‘ des § 314 ist Eingabe. Die Brücken verwenden für das Geschworenengericht den Abschnitt ‚Hauptverhandlung vor dem Geschworenengericht‘ des Moduls zu § 279.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix): 84 Mutanten, 79 gültig, 73 getötet, 6 überlebt, 5 ungültig. Alle sechs Überlebenden vertauschen oder gruppieren nur Operanden von `Wertung.und` oder `Wertung.oder` (in `besondereUmstaendeBeizufuegen`, `zusatzfrageZuStellen`, `vorbringenLiegtVor`, `eventualfrageIndiziert`, `zusatzfrageNachParagraph316`, `anfechtungWegenVerbindungOderTeilung`; kommutativ und assoziativ, auch mit ‚offen‘; gleichwertig). Definitionen ohne gültigen Mutanten: `zweifragenschemaGenuegt`, `zusatzfrageZurechnungsunfaehigkeit`, `eventualfrageZuStellen`, `strafsatzaenderndeUmstaendeGegenstand`, `verbindungMehrererFaktenZulaessig`.

## Nicht modelliert

* @nicht-modelliert p313/t1/satz2: BGBl-Fundstellenvermerk (‚BGBl. Nr. 423/1974, Art. I Z. 94‘), keine Rechtsnorm.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 312 bis 317 StPO, OGH RS0119082, RS0113270, RS0118085, RS0100509, RS0100505, RS0100780, RS0089704, RS0100568, RS0100495, RS0135527, RS0100871, RS0100396, RS0100527, RS0100678, RS0100622, RS0100625, RS0101072, RS0101087, RS0100628, RS0100627, RS0100784, RS0119249, RS0124171, RS0091034, RS0100643, RS0117501, RS0092164, RS0100893, RS0100931, RS0100904, RS0100962 | `fragen_312_beispiele`, `fragen_313_314_beispiele`, `fragen_315_beispiele`, `fragen_316_beispiele`, `fragen_317_beispiele`

namespace AustrianLawLean.StPO.FragenArtenGeschworene

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.FragenFestsetzung (FragenOrgan)
open AustrianLawLean.StPO.UnzustaendigkeitAusdehnung (Antragsteller ausdehnungMoeglich)
open AustrianLawLean.StPO.ZwischenfaelleHauptverhandlung (Abschnitt279 ausdehnungAufHandlungDesAngeklagten)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Arten der Fragen an die Geschworenen. -/
inductive Geschworenenfrage where
  /-- Die Hauptfrage auf die Anklagetat (§ 312). -/
  | hauptfrage
  /-- Die echte Zusatzfrage nach einem Strafausschließungs- oder Strafaufhebungsgrund (§ 313). -/
  | echteZusatzfrage
  /-- Die Eventualfrage (§ 314). -/
  | eventualfrage
  /-- Die uneigentliche (unechte) Zusatzfrage zu Erschwerungs- und Milderungsumständen (§ 316). -/
  | uneigentlicheZusatzfrage
  deriving DecidableEq, Repr

/-! ## § 312: Hauptfrage -/

/-- § 312 Abs 1 Satz 1 mit RS0100509, RS0100505 und RS0135527: Die Hauptfrage ist darauf gerichtet, ob der Angeklagte schuldig ist, die der Anklage zugrunde liegende strafbare Handlung begangen zu haben. Hauptfragen sind stets anklagekonform zu stellen; der Inhalt muss in Tatbestand und konkretem Sachverhalt mit der Anklage übereinstimmen, und der Lebenssachverhalt ist so zu umschreiben, dass er allen Tatbestandselementen einer bestimmten strafbaren Handlung entspricht. Die Vorschrift ist erfüllt (`besteht`), wenn Tatbestand und Sachverhalt mit der Anklage übereinstimmen und die Tatbestandselemente alle abgebildet sind (`ausgeschlossen`, wenn nicht; bei offener Abbildung `offen`); stimmt einer der beiden Teile nicht mit der Anklage überein, ist sie nicht erfüllt (`ausgeschlossen`).
    * @key p312/abs1/satz1
    * Rechtsprechung zu § 312. -/
def hauptfrageErfuellt (tatbestandStimmtMitAnklageUeberein sachverhaltStimmtMitAnklageUeberein : Bool) (alleTatbestandselementeAbgebildet : Wertung) : Ausgang :=
  if tatbestandStimmtMitAnklageUeberein && sachverhaltStimmtMitAnklageUeberein then vonWertungAusloesend alleTatbestandselementeAbgebildet
  else .ausgeschlossen

/-- § 312 Abs 1 Satz 2, erster Teil, mit RS0119082, RS0100780 und RS0113270: Alle gesetzlichen Merkmale der strafbaren Handlung sind in die Frage aufzunehmen. Nach den Rechtssätzen genügt dazu nicht die Angabe der gesetzlichen Deliktsmerkmale in der Form der Worte des Gesetzes; die Tat muss individualisiert (nach Ort, Zeit, Gegenstand) und durch konkrete Tatumstände konkretisiert sein (notwendige Bedingungen). Das Vorsatzmerkmal nimmt RS0113270 aus: Verlangt der Tatbestand keine vom bedingten Vorsatz abweichende Vorsatzform und keine zusätzlichen Vorsatzerfordernisse, wird bedingter Vorsatz unterstellt und braucht in der Frage nicht ausdrücklich erwähnt zu werden (es genügt eine entsprechende Erläuterung in der Rechtsbelehrung, die in `StPO.RechtsbelehrungGeschworene` steht und hier nicht gerechnet ist); bei abweichender Vorsatzform oder zusätzlichem Vorsatzerfordernis muss das Vorsatzmerkmal in der Frage stehen. Die Vorschrift ist erfüllt (`besteht`), wenn alle übrigen gesetzlichen Merkmale aufgenommen sind, das Vorsatzmerkmal aufgenommen oder nach RS0113270 entbehrlich ist, die Tat individualisiert ist und die Tatumstände konkret angeführt sind; fehlt eines, ist sie nicht erfüllt (`ausgeschlossen`).
    * @key p312/abs1/satz2
    * Rechtsprechung zu § 312. -/
def fragefassungErfuellt (uebrigeGesetzlicheMerkmaleAufgenommen vorsatzmerkmalAusdruecklichAufgenommen abweichendeVorsatzformOderZusaetzlicheVorsatzerfordernisse tatIndividualisiert tatumstaendeKonkretAngefuehrt : Bool) : Ausgang :=
  if uebrigeGesetzlicheMerkmaleAufgenommen && (vorsatzmerkmalAusdruecklichAufgenommen || !abweichendeVorsatzformOderZusaetzlicheVorsatzerfordernisse)
      && tatIndividualisiert && tatumstaendeKonkretAngefuehrt then .besteht else .ausgeschlossen

/-- § 312 Abs 1 Satz 2, zweiter Teil: Die besonderen Umstände der Tat nach Ort, Zeit, Gegenstand und so weiter sind soweit beizufügen, als es zur deutlichen Bezeichnung der Tat oder für die Entscheidung über die Entschädigungsansprüche notwendig ist. Ist eines von beiden notwendig, sind sie beizufügen (hinreichende Bedingung, `besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p312/abs1/satz2 -/
def besondereUmstaendeBeizufuegen (notwendigZurDeutlichenBezeichnung notwendigFuerEntschaedigungsansprueche : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder notwendigZurDeutlichenBezeichnung notwendigFuerEntschaedigungsansprueche)

/-- § 312 Abs 2 mit RS0118085 und § 317 Abs 2: Treffen in der dem Angeklagten in der Anklage zur Last gelegten Tat die Merkmale mehrerer strafbarer Handlungen zusammen, ohne dass eine in der anderen aufgeht, so ist für jede der zusammentreffenden strafbaren Handlungen eine besondere Hauptfrage zu stellen. Die Pflicht besteht (`besteht`), wenn mehrere Handlungen zusammentreffen und keine in der anderen aufgeht; geht eine in der anderen auf oder treffen keine zusammen, sagt der Satz nichts (`nichtGeregelt`); bei offener Frage des Aufgehens `offen`. Eine Ausnahme nach der Rechtsprechung (RS0118085) ist eigene Eingabe und reicht nicht weiter als der Rechtssatz: Er betrifft zwei realkonkurrierende Handlungen (Eingabe), schließt die Zusammenfassung bei verschiedenen Tätern aus und lässt sie zu, wenn die Geschworenen zur eingeschränkten Bejahung nach § 330 Abs 2 in der Lage waren (Wertung). Sind diese Voraussetzungen erfüllt, ist die Ausnahme nur eine Lesart-Wertung: Gilt sie (`ja`), entfällt die Pflicht zur eigenen Hauptfrage (`ausgeschlossen`: Zusammenfassung ohne Verstoß), gilt sie nicht (`nein`), bleibt es bei Abs 2 (`besteht`), ist es `offen`, ist das Ergebnis `offen`. Sind die Voraussetzungen der Ausnahme nicht erfüllt (keine Realkonkurrenz zweier Handlungen, verschiedene Täter, Geschworene nicht in der Lage), bleibt es bei Abs 2 (`besteht`); sind sie offen, ist das Ergebnis `offen`, außer die Lesart verneint die Ausnahme. Dieselbe Rechnung beantwortet die Zulässigkeit der Zusammenfassung (`ausgeschlossen` heißt: Zusammenfassung zulässig); die Sparsamkeit (‚sollte nur sparsam‘) ist kein Rechenschritt und nicht übernommen.
    * @key p312/abs2
    * Rechtsprechung zu § 312 und § 317. -/
def besondereHauptfrageZuStellen (mehrereHandlungenTreffenZusammen : Bool) (eineGehtInDerAnderenAuf : Wertung)
    (zweiRealkonkurrierendeHandlungen verschiedeneTaeter : Bool) (geschworeneKonntenEingeschraenktBejahen ausnahmeNachRechtsprechungMassgeblich : Wertung) : Ausgang :=
  if mehrereHandlungenTreffenZusammen then
    match eineGehtInDerAnderenAuf with
    | .ja => .nichtGeregelt
    | .offen => .offen
    | .nein =>
      let ausnahme : Wertung := if zweiRealkonkurrierendeHandlungen && !verschiedeneTaeter then geschworeneKonntenEingeschraenktBejahen else .nein
      match ausnahme, ausnahmeNachRechtsprechungMassgeblich with
      | .nein, _ => .besteht
      | _, .nein => .besteht
      | .ja, .ja => .ausgeschlossen
      | _, _ => .offen
  else .nichtGeregelt

/-- Rechtsprechung (RS0089704, RS0100568) zu § 312: Ist das Vorliegen eines die Zurechnungsfähigkeit ausschließenden Rauschzustandes indiziert, entspricht einzig das Dreifragenschema (Hauptfrage, Zusatzfrage nach § 11 StGB, Eventualfrage in Richtung § 287 StGB), nicht das Zweifragenschema dem Gesetz; das Zweifragenschema kann als hinreichend angesehen werden, wenn kein Anhaltspunkt dafür besteht, dass der Angeklagte die Tat im Zustand unverschuldeter voller Berauschung begangen hätte. Ohne Anhaltspunkt genügt das Zweifragenschema (`besteht`), mit Anhaltspunkt nicht (`ausgeschlossen`), bei offenem Anhaltspunkt `offen`.
    * Rechtsprechung zu § 312. -/
def zweifragenschemaGenuegt (anhaltspunktFuerVolleUnverschuldeteBerauschung : Wertung) : Ausgang :=
  vonWertungAusloesend (Wertung.nicht anhaltspunktFuerVolleUnverschuldeteBerauschung)

/-- Rechtsprechung (RS0100495, RS0117501) zu §§ 312, 314, 316 und 313: Bei der Formulierung von Schuldfragen (§§ 312, 314) und von uneigentlichen Zusatzfragen (§ 316) muss die Tat nicht nur individualisiert, sondern durch die Anführung der konkreten Tatsachen, welche die abstrakten Merkmale im Einzelfall verwirklichen, konkretisiert sein (notwendige Bedingung: fehlt die Konkretisierung, genügt die Fassung nicht, `ausgeschlossen`; sonst folgt daraus allein nichts, `nichtGeregelt`); bei echten Zusatzfragen (§ 313) genügt es, die im Gesetz angeführten Gründe anzugeben (hinreichende Bedingung: `besteht`; nach der konkreten Fallgestaltung wird nicht gefragt, nur nach den gesetzlichen Kriterien des Grundes schlechthin); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 313. -/
def fassungGenuegtNachFrageart (art : Geschworenenfrage) (gesetzlicheKriterienAngegeben tatsachenKonkretisiert : Bool) : Ausgang :=
  match art with
  | .echteZusatzfrage => if gesetzlicheKriterienAngegeben then .besteht else .nichtGeregelt
  | .hauptfrage | .eventualfrage | .uneigentlicheZusatzfrage => if tatsachenKonkretisiert then .nichtGeregelt else .ausgeschlossen

/-- Beispiele zu § 312: Hauptfrage anklagekonform; Fassung mit allen Merkmalen (bedingter Vorsatz muss nicht erwähnt werden, eine abweichende Vorsatzform schon); besondere Hauptfrage je Handlung samt der Ausnahme der Rechtsprechung am selben Fall (zwei realkonkurrierende Handlungen, Geschworene in der Lage: Lesart `ja` Zusammenfassung zulässig, `nein` eigene Hauptfrage, `offen` offen; verschiedene Täter oder mehr als zwei Handlungen: Ausnahme nicht eröffnet). -/
theorem fragen_312_beispiele :
    hauptfrageErfuellt true true .ja = .besteht ∧ hauptfrageErfuellt true true .nein = .ausgeschlossen ∧
    hauptfrageErfuellt true true .offen = .offen ∧ hauptfrageErfuellt false true .ja = .ausgeschlossen ∧
    hauptfrageErfuellt true false .ja = .ausgeschlossen ∧
    fragefassungErfuellt true true false true true = .besteht ∧ fragefassungErfuellt false true false true true = .ausgeschlossen ∧
    fragefassungErfuellt true false false true true = .besteht ∧ fragefassungErfuellt true false true true true = .ausgeschlossen ∧
    fragefassungErfuellt true true true true true = .besteht ∧
    fragefassungErfuellt true true false false true = .ausgeschlossen ∧ fragefassungErfuellt true true false true false = .ausgeschlossen ∧
    besondereUmstaendeBeizufuegen .ja .nein = .besteht ∧ besondereUmstaendeBeizufuegen .nein .ja = .besteht ∧
    besondereUmstaendeBeizufuegen .nein .nein = .nichtGeregelt ∧ besondereUmstaendeBeizufuegen .offen .nein = .offen ∧
    besondereHauptfrageZuStellen true .nein true false .ja .ja = .ausgeschlossen ∧
    besondereHauptfrageZuStellen true .nein true false .ja .nein = .besteht ∧
    besondereHauptfrageZuStellen true .nein true false .ja .offen = .offen ∧
    besondereHauptfrageZuStellen true .nein true false .nein .ja = .besteht ∧
    besondereHauptfrageZuStellen true .nein true false .offen .ja = .offen ∧
    besondereHauptfrageZuStellen true .nein true false .offen .nein = .besteht ∧
    besondereHauptfrageZuStellen true .nein true true .ja .ja = .besteht ∧
    besondereHauptfrageZuStellen true .nein false false .ja .ja = .besteht ∧
    besondereHauptfrageZuStellen true .ja true false .ja .ja = .nichtGeregelt ∧ besondereHauptfrageZuStellen true .offen true false .ja .ja = .offen ∧
    besondereHauptfrageZuStellen false .nein true false .ja .ja = .nichtGeregelt ∧
    zweifragenschemaGenuegt .nein = .besteht ∧ zweifragenschemaGenuegt .ja = .ausgeschlossen ∧
    zweifragenschemaGenuegt .offen = .offen ∧
    fassungGenuegtNachFrageart .hauptfrage true true = .nichtGeregelt ∧ fassungGenuegtNachFrageart .hauptfrage true false = .ausgeschlossen ∧
    fassungGenuegtNachFrageart .eventualfrage true false = .ausgeschlossen ∧ fassungGenuegtNachFrageart .uneigentlicheZusatzfrage false true = .nichtGeregelt ∧
    fassungGenuegtNachFrageart .echteZusatzfrage true false = .besteht ∧ fassungGenuegtNachFrageart .echteZusatzfrage false true = .nichtGeregelt := by
  decide

/-! ## §§ 313, 314: Zusatz- und Eventualfragen -/

/-- § 313 Satz 1: Sind in der Hauptverhandlung Tatsachen vorgebracht worden, die, wenn sie als erwiesen angenommen werden, die Strafbarkeit ausschließen oder aufheben würden, so ist eine entsprechende Frage nach dem Strafausschließungs- oder Strafaufhebungsgrund (Zusatzfrage) zu stellen. Sind beide Voraussetzungen erfüllt, besteht die Pflicht (hinreichende Bedingung, `besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p313/t1/satz1 -/
def zusatzfrageZuStellen (tatsachenVorgebracht wuerdenStrafbarkeitAusschliessenOderAufheben : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und tatsachenVorgebracht wuerdenStrafbarkeitAusschliessenOderAufheben)

/-- Rechtsprechung (RS0100678, RS0100871, RS0100622, RS0100396) zu §§ 313 und 314, ‚Vorbringen‘: RS0100678 sagt, ein Vorbringen liege vor, wenn im Beweisverfahren konkrete Umstände behauptet werden oder sonst hervorkommen, die einen Strafausschließungs- oder Strafaufhebungsgrund begründen könnten (hinreichende Bedingung). RS0100871, RS0100622 und RS0100396 verlangen mehr (notwendige Bedingungen): die Annahme der Tatsachen im näheren Bereich der Möglichkeit, ein solches Maß konkreter Tatsachen, dass der Grund voll Deckung findet (allgemein gehaltene, nicht gehörig substantiierte Behauptungen reichen nicht), und eine Konkretisierung wie bei der Begründungspflicht des § 270 Abs 2 Z 5. Die Rechtssätze stehen in Spannung; welcher Maßstab gilt, ist die Lesart-Wertung ‚die strengeren Rechtssätze sind maßgeblich‘. `ja`: Fehlt eine der strengeren Bedingungen, liegt kein Vorbringen vor (`ausgeschlossen`); sind alle erfüllt, folgt daraus allein nichts (`nichtGeregelt`), bei offener Bedingung `offen`. `nein`: Es gilt RS0100678: Sind konkrete Umstände behauptet oder hervorgekommen, liegt ein Vorbringen vor (`besteht`), sonst sagt der Rechtssatz nichts (`nichtGeregelt`), bei offener Wertung `offen`. `offen`: Das Ergebnis, wenn beide Lesarten dasselbe ergeben, sonst `offen`.
    * Rechtsprechung zu § 313. -/
def vorbringenLiegtVor (strengereRechtssaetzeMassgeblich : Wertung) (konkreteUmstaendeBehauptetOderHervorgekommen naeherBereichDerMoeglichkeit begruendungspflichtigKonkret : Wertung) : Ausgang :=
  let streng := vonWertungNotwendig (Wertung.und konkreteUmstaendeBehauptetOderHervorgekommen (Wertung.und naeherBereichDerMoeglichkeit begruendungspflichtigKonkret))
  let weit := vonWertungHinreichend konkreteUmstaendeBehauptetOderHervorgekommen
  match strengereRechtssaetzeMassgeblich with
  | .ja => streng
  | .nein => weit
  | .offen => if streng = weit then streng else .offen

/-- Rechtsprechung (RS0100527) zu § 313: Eine allfällige Zurechnungsunfähigkeit des Täters ist im geschworenengerichtlichen Verfahren nur dann zum Gegenstand einer Zusatzfrage zu machen, wenn im Beweisverfahren für das Vorliegen eines im § 11 StGB beschriebenen Ausnahmezustandes konkrete (objektive) Anhaltspunkte hervorgekommen sind (notwendige Bedingung): Ohne solche Anhaltspunkte ist die Zusatzfrage nicht zu stellen (`ausgeschlossen`); mit ihnen folgt daraus allein nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 313. -/
def zusatzfrageZurechnungsunfaehigkeit (konkreteObjektiveAnhaltspunkteFuerAusnahmezustand : Wertung) : Ausgang :=
  vonWertungNotwendig konkreteObjektiveAnhaltspunkteFuerAusnahmezustand

/-- Die Fälle des § 314 Abs 1 und 2, in denen eine Eventualfrage in Betracht kommt. -/
inductive Eventualfall where
  /-- Der wegen eines vollendeten Verbrechens oder Vergehens Angeklagte wäre nur des Versuchs schuldig. -/
  | nurVersuch
  /-- Der als unmittelbarer Täter Angeklagte wäre Bestimmungs- oder Beitragstäter. -/
  | bestimmungsOderBeitragstaeter
  /-- Die Tat fiele unter ein anderes Strafgesetz, das nicht strenger ist als das der Anklage. -/
  | anderesStrafgesetzNichtStrenger
  /-- Die Tat fiele unter ein strengeres Strafgesetz als das der Anklage. -/
  | strengeresStrafgesetz
  deriving DecidableEq, Repr

/-- § 314 Abs 1: Sind in der Hauptverhandlung Tatsachen vorgebracht worden, nach denen, wenn sie als erwiesen angenommen werden, ein eines vollendeten Verbrechens oder Vergehens Angeklagter nur des Versuchs schuldig oder ein als unmittelbarer Täter Angeklagter als Bestimmungs- oder Beitragstäter anzusehen wäre oder die Tat unter ein anderes Strafgesetz fiele, das nicht strenger ist als das in der Anklageschrift angeführte, so sind entsprechende Schuldfragen (Eventualfragen) zu stellen: Bei einem der drei Fälle und vorgebrachten Tatsachen besteht die Pflicht (hinreichende Bedingung, `besteht`); sonst sagt der Satz nichts (`nichtGeregelt`); das strengere Strafgesetz ist nicht Gegenstand von Abs 1 (`nichtGeregelt`, siehe `strengereFrageMoeglich`).
    * @key p314/abs1 -/
def eventualfrageZuStellen (f : Eventualfall) (tatsachenVorgebracht : Wertung) : Ausgang :=
  match f with
  | .nurVersuch | .bestimmungsOderBeitragstaeter | .anderesStrafgesetzNichtStrenger => vonWertungHinreichend tatsachenVorgebracht
  | .strengeresStrafgesetz => .nichtGeregelt

/-- § 314 Abs 2: Eine Frage, nach der die dem Angeklagten zur Last gelegte Tat unter ein strengeres Strafgesetz als das in der Anklageschrift angegebene fiele, kann gestellt werden, sofern der Schwurgerichtshof nach Anhörung der Parteien die Vertagung der Hauptverhandlung oder die Ausscheidung des Verfahrens wegen dieser Tat nicht für notwendig erachtet: Sind die Parteien angehört worden und hält der Schwurgerichtshof weder Vertagung noch Ausscheidung für notwendig, besteht die Befugnis (hinreichende Bedingung, `besteht`); sonst sagt der Satz nichts (`nichtGeregelt`; ‚sofern‘ ist ohne ‚nur‘, siehe Spannungen).
    * @key p314/abs2 -/
def strengereFrageMoeglich (parteienAngehoert : Bool) (vertagungOderAusscheidungFuerNotwendigErachtet : Wertung) : Ausgang :=
  if parteienAngehoert then vonWertungHinreichend (Wertung.nicht vertagungOderAusscheidungFuerNotwendigErachtet) else .nichtGeregelt

/-- Rechtsprechung (RS0101087, RS0100625) zu § 314: Eventualfragen sind nur zu stellen, insoweit sie durch die Verfahrensergebnisse indiziert sind, das heißt, wenn in der Hauptverhandlung Tatsachen vorgebracht worden sind, die im Fall ihrer Erweislichkeit dem durch die korrespondierende Hauptfrage erfassten Sachverhalt eine andere juristische Gestaltung verleihen; die Indizierung muss über bloße Mutmaßungen hinaus durch das Verfahrensergebnis bestehen, und die bedingenden Tatsachen müssen bestimmt und erheblich sein (notwendige Bedingungen). Fehlt eine, ist die Eventualfrage nicht zu stellen (`ausgeschlossen`); sind alle erfüllt, folgt daraus allein nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 314. -/
def eventualfrageIndiziert (tatsachenVorgebrachtMitAndererJuristischerGestaltung ueberMutmassungenHinausDurchVerfahrensergebnis bestimmtUndErheblich : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und tatsachenVorgebrachtMitAndererJuristischerGestaltung (Wertung.und ueberMutmassungenHinausDurchVerfahrensergebnis bestimmtUndErheblich))

/-- Rechtsprechung (RS0101072) zu § 314: Kein Anlass zu einer Eventualfrage besteht, wenn sie sich bloß auf denkmögliche Alternativen oder nicht gewählte Verteidigungsvarianten gründen würde: Gründet sie sich nur darauf, ist sie nicht zu stellen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 314. -/
def eventualfrageBlossDenkmoeglich (nurDenkmoeglicheAlternativeOderNichtGewaehlteVerteidigung : Bool) : Ausgang :=
  if nurDenkmoeglicheAlternativeOderNichtGewaehlteVerteidigung then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu §§ 313 und 314. -/
theorem fragen_313_314_beispiele :
    zusatzfrageZuStellen .ja .ja = .besteht ∧ zusatzfrageZuStellen .ja .nein = .nichtGeregelt ∧
    zusatzfrageZuStellen .nein .ja = .nichtGeregelt ∧ zusatzfrageZuStellen .ja .offen = .offen ∧
    vorbringenLiegtVor .ja .ja .ja .ja = .nichtGeregelt ∧ vorbringenLiegtVor .ja .nein .ja .ja = .ausgeschlossen ∧
    vorbringenLiegtVor .ja .ja .nein .ja = .ausgeschlossen ∧ vorbringenLiegtVor .ja .ja .ja .nein = .ausgeschlossen ∧
    vorbringenLiegtVor .ja .ja .ja .offen = .offen ∧
    vorbringenLiegtVor .nein .ja .ja .ja = .besteht ∧ vorbringenLiegtVor .nein .ja .nein .nein = .besteht ∧
    vorbringenLiegtVor .nein .nein .ja .ja = .nichtGeregelt ∧ vorbringenLiegtVor .nein .offen .ja .ja = .offen ∧
    vorbringenLiegtVor .offen .ja .nein .ja = .offen ∧ vorbringenLiegtVor .offen .ja .ja .ja = .offen ∧
    vorbringenLiegtVor .offen .offen .ja .ja = .offen ∧
    zusatzfrageZurechnungsunfaehigkeit .nein = .ausgeschlossen ∧ zusatzfrageZurechnungsunfaehigkeit .ja = .nichtGeregelt ∧
    eventualfrageZuStellen .nurVersuch .ja = .besteht ∧ eventualfrageZuStellen .bestimmungsOderBeitragstaeter .ja = .besteht ∧
    eventualfrageZuStellen .anderesStrafgesetzNichtStrenger .ja = .besteht ∧ eventualfrageZuStellen .nurVersuch .nein = .nichtGeregelt ∧
    eventualfrageZuStellen .strengeresStrafgesetz .ja = .nichtGeregelt ∧
    strengereFrageMoeglich true .nein = .besteht ∧ strengereFrageMoeglich true .ja = .nichtGeregelt ∧
    strengereFrageMoeglich true .offen = .offen ∧ strengereFrageMoeglich false .nein = .nichtGeregelt ∧
    eventualfrageIndiziert .ja .ja .ja = .nichtGeregelt ∧ eventualfrageIndiziert .nein .ja .ja = .ausgeschlossen ∧
    eventualfrageIndiziert .ja .nein .ja = .ausgeschlossen ∧ eventualfrageIndiziert .ja .ja .nein = .ausgeschlossen ∧
    eventualfrageBlossDenkmoeglich true = .ausgeschlossen ∧ eventualfrageBlossDenkmoeglich false = .nichtGeregelt := by
  decide

/-! ## § 315: Hinzugekommene Tat -/

/-- § 315 Abs 1, erster Teil (Brücke zu § 263 Abs 1 Satz 1): Ist der Angeklagte in der Hauptverhandlung noch einer anderen als der der Anklageschrift zugrunde liegenden Tat beschuldigt worden, ist § 263 anzuwenden: Die Möglichkeit der Ausdehnung richtet sich nach `StPO.UnzustaendigkeitAusdehnung.ausdehnungMoeglich`; ohne weitere Beschuldigung sagt der Satz nichts (`nichtGeregelt`).
    * @key p315/abs1 -/
def ausdehnungAufAndereTat (angeklagterNochEinerAnderenTatBeschuldigt : Bool) (a : Antragsteller) (vonAmtsWegenZuVerfolgen angeklagterAnwesend : Bool) : Ausgang :=
  if angeklagterNochEinerAnderenTatBeschuldigt then ausdehnungMoeglich a vonAmtsWegenZuVerfolgen angeklagterAnwesend else .nichtGeregelt

/-- § 315 Abs 1, zweiter Teil (Brücke zu § 279): Hat der Angeklagte während der Hauptverhandlung eine strafbare Handlung begangen, ist § 279 anzuwenden: Die Möglichkeit der Ausdehnung richtet sich nach `StPO.ZwischenfaelleHauptverhandlung.ausdehnungAufHandlungDesAngeklagten` im Abschnitt der Hauptverhandlung vor dem Geschworenengericht.
    * @key p315/abs1 -/
def ausdehnungAufNeueHandlung (angeklagterHatWaehrendHauptverhandlungHandlungBegangen : Bool) (a : Antragsteller) (vonAmtsWegenZuVerfolgen angeklagterAnwesend : Bool) : Ausgang :=
  ausdehnungAufHandlungDesAngeklagten angeklagterHatWaehrendHauptverhandlungHandlungBegangen (Abschnitt279.hauptverhandlung Hauptverfahrensgericht.geschworenengericht) a vonAmtsWegenZuVerfolgen angeklagterAnwesend

/-- § 315 Abs 2 Satz 1 und 2: Ist die Verhandlung auf die neue Tat ausgedehnt worden, so sind auch wegen dieser Tat die entsprechenden Fragen zu stellen; die Stellung solcher Fragen unterbleibt jedoch, wenn sich in der Hauptverhandlung ergibt, dass eine bessere Vorbereitung der Anklage oder Verteidigung notwendig ist. Nach Ausdehnung sind die Fragen zu stellen (`besteht`), wenn eine bessere Vorbereitung nicht notwendig ist; ist sie notwendig, unterbleiben sie (`ausgeschlossen`); bei offener Notwendigkeit `offen`; ohne Ausdehnung sagt der Satz nichts (`nichtGeregelt`).
    * @key p315/abs2/satz1
    * @key p315/abs2/satz2 -/
def fragenZurNeuenTat (verhandlungAufNeueTatAusgedehnt : Bool) (bessereVorbereitungNotwendig : Wertung) : Ausgang :=
  if verhandlungAufNeueTatAusgedehnt then vonWertungAusloesend (Wertung.nicht bessereVorbereitungNotwendig) else .nichtGeregelt

/-- Das Vorgehen des Schwurgerichtshofs, wenn eine bessere Vorbereitung notwendig ist (§ 315 Abs 2 Satz 3). -/
inductive Vorgehen315 where
  /-- Abbruch der Hauptverhandlung gegen den Angeklagten und Vorbehalt der Entscheidung über alle ihm zur Last liegenden strafbaren Handlungen für eine neue Hauptverhandlung. -/
  | abbrechenUndNeueHauptverhandlung
  /-- Dem Ankläger auf dessen Verlangen die Verfolgung wegen der hinzugekommenen Tat im Urteil vorbehalten. -/
  | verfolgungImUrteilVorbehalten
  deriving DecidableEq, Repr

/-- § 315 Abs 2 Satz 3: In diesem Fall hat der Schwurgerichtshof die Hauptverhandlung gegen den Angeklagten, dem die hinzugekommene Tat zur Last gelegt ist, abzubrechen und die Entscheidung über alle diesem Angeklagten zur Last liegenden strafbaren Handlungen einer neuen Hauptverhandlung vorzubehalten oder, falls er diesen Vorgang nicht für zweckmäßig erachtet, dem Ankläger auf dessen Verlangen die Verfolgung wegen der hinzugekommenen Tat im Urteil vorzubehalten. Ist eine bessere Vorbereitung notwendig, besteht der Abbruch mit neuer Hauptverhandlung, wenn der Schwurgerichtshof ihn für zweckmäßig erachtet (`besteht`), sonst nicht (`ausgeschlossen`); der Vorbehalt der Verfolgung im Urteil besteht, wenn er den Abbruch nicht für zweckmäßig erachtet und der Ankläger es verlangt (`besteht`), sonst nicht (`ausgeschlossen`). Ohne notwendige bessere Vorbereitung sagt der Satz nichts (`nichtGeregelt`), bei offenen Wertungen `offen`.
    * @key p315/abs2/satz3 -/
def vorgehenBeiBessererVorbereitung (v : Vorgehen315) (bessereVorbereitungNotwendig abbruchZweckmaessig : Wertung) (anklaegerVerlangtVorbehalt : Bool) : Ausgang :=
  match bessereVorbereitungNotwendig with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja =>
    match v with
    | .abbrechenUndNeueHauptverhandlung => vonWertungAusloesend abbruchZweckmaessig
    | .verfolgungImUrteilVorbehalten =>
      if anklaegerVerlangtVorbehalt then vonWertungAusloesend (Wertung.nicht abbruchZweckmaessig) else .ausgeschlossen

/-- Rechtsprechung (RS0100628) zu § 315: Über das Vorhandensein der Notwendigkeit einer besseren Vorbereitung der Anklage oder Verteidigung hat der Schwurgerichtshof als Tatfrage nach freiem, pflichtgemäßem Ermessen zu entscheiden; bloße Zweckmäßigkeitserwägungen vermögen eine Trennung der verschiedenen Anklagepunkte nicht zu rechtfertigen. Stützt sich die Trennung nur auf Zweckmäßigkeit, ist sie nicht gerechtfertigt (`ausgeschlossen`); sonst richtet sich die Notwendigkeit nach der Eingabe als hinreichender Bedingung (`besteht`, bei ‚nein‘ `nichtGeregelt`).
    * Rechtsprechung zu § 315. -/
def trennungDerAnklagepunkte (nurZweckmaessigkeitserwaegungen : Bool) (bessereVorbereitungNotwendig : Wertung) : Ausgang :=
  if nurZweckmaessigkeitserwaegungen then .ausgeschlossen else vonWertungHinreichend bessereVorbereitungNotwendig

/-- Rechtsprechung (RS0100627) zu § 315: Eine Verletzung des § 315 stellt den Nichtigkeitsgrund der Z 6 des § 345 Abs 1 dar: Ist § 315 verletzt, tritt Nichtigkeit ein (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 315. -/
def nichtigkeitWegenVerletzungVonParagraph315 (paragraph315Verletzt : Bool) : Ausgang :=
  if paragraph315Verletzt then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0100784) zu § 315: In der wiederholten Verhandlung besteht keine Bindung an das seinerzeitige Fragenschema: In einer wiederholten Verhandlung ist die Bindung ausgeschlossen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 315. -/
def bindungAnFruehereFragen (wiederholteVerhandlung : Bool) : Ausgang :=
  if wiederholteVerhandlung then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 315, einschließlich der Brücken zu den §§ 263 und 279 für das Geschworenengericht. -/
theorem fragen_315_beispiele :
    ausdehnungAufAndereTat true .staatsanwalt true true = .besteht ∧ ausdehnungAufAndereTat true .staatsanwalt true false = .ausgeschlossen ∧
    ausdehnungAufAndereTat true .opfer false true = .ausgeschlossen ∧ ausdehnungAufAndereTat false .staatsanwalt true true = .nichtGeregelt ∧
    ausdehnungAufAndereTat true .zurPrivatanklageBerechtigter false true = .besteht ∧ ausdehnungAufAndereTat true .zurPrivatanklageBerechtigter true true = .nichtGeregelt ∧
    ausdehnungAufNeueHandlung true .staatsanwalt true true = .besteht ∧ ausdehnungAufNeueHandlung false .staatsanwalt true true = .nichtGeregelt ∧
    ausdehnungAufNeueHandlung true .zurPrivatanklageBerechtigter false true = .besteht ∧ ausdehnungAufNeueHandlung true .staatsanwalt true false = .ausgeschlossen ∧
    fragenZurNeuenTat true .nein = .besteht ∧ fragenZurNeuenTat true .ja = .ausgeschlossen ∧ fragenZurNeuenTat true .offen = .offen ∧
    fragenZurNeuenTat false .nein = .nichtGeregelt ∧
    vorgehenBeiBessererVorbereitung .abbrechenUndNeueHauptverhandlung .ja .ja false = .besteht ∧
    vorgehenBeiBessererVorbereitung .abbrechenUndNeueHauptverhandlung .ja .nein false = .ausgeschlossen ∧
    vorgehenBeiBessererVorbereitung .verfolgungImUrteilVorbehalten .ja .nein true = .besteht ∧
    vorgehenBeiBessererVorbereitung .verfolgungImUrteilVorbehalten .ja .nein false = .ausgeschlossen ∧
    vorgehenBeiBessererVorbereitung .verfolgungImUrteilVorbehalten .ja .ja true = .ausgeschlossen ∧
    vorgehenBeiBessererVorbereitung .abbrechenUndNeueHauptverhandlung .nein .ja true = .nichtGeregelt ∧
    vorgehenBeiBessererVorbereitung .abbrechenUndNeueHauptverhandlung .offen .ja true = .offen ∧
    trennungDerAnklagepunkte true .ja = .ausgeschlossen ∧ trennungDerAnklagepunkte false .ja = .besteht ∧
    trennungDerAnklagepunkte false .nein = .nichtGeregelt ∧
    nichtigkeitWegenVerletzungVonParagraph315 true = .besteht ∧ nichtigkeitWegenVerletzungVonParagraph315 false = .nichtGeregelt ∧
    bindungAnFruehereFragen true = .ausgeschlossen ∧ bindungAnFruehereFragen false = .nichtGeregelt := by
  decide

/-! ## § 316: Uneigentliche Zusatzfragen -/

/-- § 316: Erschwerungs- und Milderungsumstände sind nur unter der Voraussetzung Gegenstand einer Zusatzfrage an die Geschworenen, dass in der Hauptverhandlung Tatsachen vorgebracht worden sind, die, wenn sie als erwiesen angenommen werden, einen im Gesetz namentlich angeführten Erschwerungs- oder Milderungsumstand begründen würden, der nach dem Gesetz die Anwendung eines anderen Strafsatzes bedingt (notwendige Bedingungen, ‚nur unter der Voraussetzung‘; nach RS0100643 kommen nur Strafzumessungsgründe mit strafsatzändernder Bedeutung in Frage). Fehlt eine Voraussetzung, ist die Zusatzfrage nicht zu stellen (`ausgeschlossen`); sind alle erfüllt, folgt daraus allein nichts (`nichtGeregelt`).
    * @key p316/t1 -/
def zusatzfrageNachParagraph316 (tatsachenVorgebracht namentlichAngefuehrterUmstand bedingtAnderenStrafsatz : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und tatsachenVorgebracht (Wertung.und namentlichAngefuehrterUmstand bedingtAnderenStrafsatz))

/-- Rechtsprechung (RS0119249) zu § 316: Der Begriff des anzuwendenden Strafsatzes meint nur die rechtsrichtige Subsumtion; uneigentliche Zusatzfragen danach, ob der Angeklagte die Tat als Jugendlicher (§ 5 JGG) oder vor Vollendung des 21. Lebensjahres (§ 36 StGB) begangen hat, sind nicht zu stellen: Betrifft die Frage das Alter in diesem Sinn, ist sie nicht zu stellen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 316. -/
def zusatzfrageNachAlter (betrifftJugendlichenOderVor21AlsTaeter : Bool) : Ausgang :=
  if betrifftJugendlichenOderVor21AlsTaeter then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0091034) zu § 316: Strafsatzändernde Erschwerungs- und Milderungsumstände können Gegenstand einer Zusatzfrage nach § 316 sein, sie können aber auch in die Hauptfrage aufgenommen werden. Voraussetzung ist, dass der Umstand strafsatzändernd ist (Wertung; sonst sagt der Rechtssatz nichts, `nichtGeregelt`, bei offener Wertung `offen`): Dann besteht die Möglichkeit für die uneigentliche Zusatzfrage und die Hauptfrage (`besteht`), für die übrigen Fragearten sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 316. -/
def strafsatzaenderndeUmstaendeGegenstand (art : Geschworenenfrage) (umstandIstStrafsatzaendernd : Wertung) : Ausgang :=
  match umstandIstStrafsatzaendernd with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja =>
    match art with
    | .uneigentlicheZusatzfrage | .hauptfrage => .besteht
    | .echteZusatzfrage | .eventualfrage => .nichtGeregelt

/-- Rechtsprechung (RS0092164) zu § 316: § 76 StGB stellt ein eigenes Tatbild dar und enthält nicht bloß einen namentlich angeführten Milderungsumstand, der für Mord nach § 75 StGB die Anwendung eines anderen Strafsatzes bedingen würde; es ist daher bei Anklage wegen § 75 StGB in Richtung § 76 StGB nicht eine uneigentliche Zusatzfrage, sondern eine Eventualfrage nach § 314 Abs 1 zu stellen: Bei einem eigenen Tatbild ist die Eventualfrage zu stellen (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 316. -/
def eventualfrageStattZusatzfrage (milderungsumstandBildetEigenesTatbild : Bool) : Ausgang :=
  if milderungsumstandBildetEigenesTatbild then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0124171) zu §§ 316 und 317: Irrtümer über normative Tatbestandsmerkmale betreffen den Tatvorsatz und sind Gegenstand der Schuldfragen, nicht eigentlicher Zusatzfragen: Betrifft der Irrtum ein normatives Tatbestandsmerkmal, ist eine eigentliche Zusatzfrage nicht zu stellen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 316. -/
def eigentlicheZusatzfrageFuerIrrtum (irrtumUeberNormativesTatbestandsmerkmal : Bool) : Ausgang :=
  if irrtumUeberNormativesTatbestandsmerkmal then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 316. -/
theorem fragen_316_beispiele :
    zusatzfrageNachParagraph316 .ja .ja .ja = .nichtGeregelt ∧ zusatzfrageNachParagraph316 .nein .ja .ja = .ausgeschlossen ∧
    zusatzfrageNachParagraph316 .ja .nein .ja = .ausgeschlossen ∧ zusatzfrageNachParagraph316 .ja .ja .nein = .ausgeschlossen ∧
    zusatzfrageNachParagraph316 .ja .ja .offen = .offen ∧
    zusatzfrageNachAlter true = .ausgeschlossen ∧ zusatzfrageNachAlter false = .nichtGeregelt ∧
    strafsatzaenderndeUmstaendeGegenstand .uneigentlicheZusatzfrage .ja = .besteht ∧ strafsatzaenderndeUmstaendeGegenstand .hauptfrage .ja = .besteht ∧
    strafsatzaenderndeUmstaendeGegenstand .echteZusatzfrage .ja = .nichtGeregelt ∧ strafsatzaenderndeUmstaendeGegenstand .eventualfrage .ja = .nichtGeregelt ∧
    strafsatzaenderndeUmstaendeGegenstand .hauptfrage .nein = .nichtGeregelt ∧ strafsatzaenderndeUmstaendeGegenstand .hauptfrage .offen = .offen ∧
    eventualfrageStattZusatzfrage true = .besteht ∧ eventualfrageStattZusatzfrage false = .nichtGeregelt ∧
    eigentlicheZusatzfrageFuerIrrtum true = .ausgeschlossen ∧ eigentlicheZusatzfrageFuerIrrtum false = .nichtGeregelt := by
  decide

/-! ## § 317: Fassung und Reihenfolge der Fragen -/

/-- § 317 Abs 1: Die an die Geschworenen zu richtenden Fragen sind so zu fassen, dass sie sich mit Ja oder Nein beantworten lassen: Lässt sich die Frage so beantworten, ist die Vorschrift erfüllt (`besteht`), sonst nicht (`ausgeschlossen`).
    * @key p317/abs1 -/
def jaNeinFassung (laesstSichMitJaOderNeinBeantworten : Bool) : Ausgang :=
  if laesstSichMitJaOderNeinBeantworten then .besteht else .ausgeschlossen

/-- § 317 Abs 2, erster Teil: Welche Tatsachen in einer Frage zusammenzufassen oder zum Gegenstand besonderer Fragen zu machen sind, bleibt ebenso wie die Reihenfolge der Fragen der Beurteilung des Schwurgerichtshofs im einzelnen Fall überlassen: Das Ermessen liegt beim Schwurgerichtshof (`besteht`); ob der Vorsitzende allein oder die Geschworenenbank entscheiden könnten, sagt der Text nicht (`nichtGeregelt`).
    * @key p317/abs2 -/
def ermessenBeiZusammenfassungUndReihenfolge (o : FragenOrgan) : Ausgang :=
  if o = FragenOrgan.schwurgerichtshof then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0100893) zu § 317: Mehrere unter denselben Deliktsbegriff fallende Taten, zum Beispiel mehrere, auch an verschiedenen Personen, zu verschiedenen Zeiten und an verschiedenen Orten begangene Diebstähle, können in einer Schuldfrage (Kumulativfrage) zusammengefasst werden: Beim gleichen Deliktsbegriff ist das möglich (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 317. -/
def kumulativfrageBeiGleichemDeliktsbegriff (mehrereTatenGleicherDeliktsbegriff : Bool) : Ausgang :=
  if mehrereTatenGleicherDeliktsbegriff then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0100962) zu § 317: Eine Verbindung mehrerer Fakten in einer Frage ist zulässig, wenn durch die Zusammenfassung dem Gebot, den Geschworenen eine vollständige Prüfung des Sachverhalts und eine klare und erschöpfende Beurteilung zu ermöglichen, unter allen Umständen Rechnung getragen ist (hinreichende Bedingung): Ist ihm Rechnung getragen, ist die Verbindung zulässig (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 317. -/
def verbindungMehrererFaktenZulaessig (vollstaendigePruefungUndErschoepfendeBeurteilungMoeglich : Wertung) : Ausgang :=
  vonWertungHinreichend vollstaendigePruefungUndErschoepfendeBeurteilungMoeglich

/-- Rechtsprechung (RS0100931) zu § 317: Die Verbindung oder Teilung von Fragen ist aus dem Grund des § 345 Abs 1 Z 6 nur anfechtbar, wenn der Schwurgerichtshof den Geschworenen durch Form und Inhalt der Fragestellung entgegen den §§ 312 bis 317 die vollständige Prüfung des Sachverhalts und die erschöpfende Beurteilung unmöglich macht oder die Gefahr einer pauschalen Beurteilung der zusammengefassten Fragen ohne sorgfältige Prüfung der Schuld im Einzelfall heraufbeschwört und so den Ermessensbereich überschreitet (notwendige Bedingung, ‚nur‘): Ist keiner der beiden Fälle gegeben, ist die Anfechtung ausgeschlossen (`ausgeschlossen`); ist einer gegeben, folgt daraus allein nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 317. -/
def anfechtungWegenVerbindungOderTeilung (machtVollstaendigePruefungUnmoeglich pauschaleBeurteilungGefahr : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.oder machtVollstaendigePruefungUnmoeglich pauschaleBeurteilungGefahr)

/-- Rechtsprechung (RS0100904) zu § 317: Nichtigkeit gemäß § 345 Abs 1 Z 6 wegen Verletzung des § 317 Abs 2 ist auch bei unlogischer Reihenfolge der gestellten Fragen gegeben: Bei unlogischer Reihenfolge tritt Nichtigkeit ein (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 317. -/
def nichtigkeitWegenReihenfolge (reihenfolgeUnlogisch : Bool) : Ausgang :=
  if reihenfolgeUnlogisch then .besteht else .nichtGeregelt

/-- § 317 Abs 3: Fragen, die nur für den Fall der Bejahung (Zusatzfragen) oder für den Fall der Verneinung einer anderen Frage (Eventualfragen) gestellt werden, sind als solche ausdrücklich zu bezeichnen: Wird die Frage nur für den Fall der Bejahung oder nur für den Fall der Verneinung einer anderen Frage gestellt, ist die ausdrückliche Bezeichnung vorgeschrieben (`besteht`); für Fragen, die nicht von einer anderen abhängen (etwa die Hauptfrage), sagt der Satz nichts (`nichtGeregelt`). Die echte und die uneigentliche Zusatzfrage gelten beide als Zusatzfragen.
    * @key p317/abs3 -/
def ausdruecklicheBezeichnung (nurFuerFallDerBejahungEinerAnderenFrage nurFuerFallDerVerneinungEinerAnderenFrage : Bool) : Ausgang :=
  if nurFuerFallDerBejahungEinerAnderenFrage || nurFuerFallDerVerneinungEinerAnderenFrage then .besteht else .nichtGeregelt

/-- Beispiele zu § 317. -/
theorem fragen_317_beispiele :
    jaNeinFassung true = .besteht ∧ jaNeinFassung false = .ausgeschlossen ∧
    ermessenBeiZusammenfassungUndReihenfolge .schwurgerichtshof = .besteht ∧
    ermessenBeiZusammenfassungUndReihenfolge .vorsitzender = .nichtGeregelt ∧
    ermessenBeiZusammenfassungUndReihenfolge .geschworenenbank = .nichtGeregelt ∧
    kumulativfrageBeiGleichemDeliktsbegriff true = .besteht ∧ kumulativfrageBeiGleichemDeliktsbegriff false = .nichtGeregelt ∧
    verbindungMehrererFaktenZulaessig .ja = .besteht ∧ verbindungMehrererFaktenZulaessig .nein = .nichtGeregelt ∧
    anfechtungWegenVerbindungOderTeilung .nein .nein = .ausgeschlossen ∧ anfechtungWegenVerbindungOderTeilung .ja .nein = .nichtGeregelt ∧
    anfechtungWegenVerbindungOderTeilung .nein .ja = .nichtGeregelt ∧ anfechtungWegenVerbindungOderTeilung .nein .offen = .offen ∧
    nichtigkeitWegenReihenfolge true = .besteht ∧ nichtigkeitWegenReihenfolge false = .nichtGeregelt ∧
    ausdruecklicheBezeichnung true false = .besteht ∧ ausdruecklicheBezeichnung false true = .besteht ∧
    ausdruecklicheBezeichnung false false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.FragenArtenGeschworene
