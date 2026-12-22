import AustrianLawLean.EO.Bewilligung63
import AustrianLawLean.EO.Bewilligungsverfahren54b
import AustrianLawLean.EO.Handlung353
import AustrianLawLean.EO.Mitwirkung27a
import AustrianLawLean.KSchG.Strafbestimmungen

/-!
# Exekution auf Duldung und Unterlassung (§§ 355–359 und 363 EO)

Wann wegen eines Zuwiderhandelns eine Strafe zu verhängen ist, welche und bis zu welcher Obergrenze, wie sie auszumessen und zu begründen ist und wann eine Sicherheit aufgetragen werden kann (§ 355); wann der Gläubiger zur Wiederherstellung des früheren Zustands zu ermächtigen ist (§ 356) und wann ihm gegen Widerstand ein Vollstreckungsorgan beizugeben ist (§ 357); Übersendung des Strafantrags, Mutwillensstrafe, Äußerung und Widerspruch gegen die Strafhöhe (§ 358); Höchstbetrag und Rückzahlung der Geldstrafen (§ 359); Ersatz bei mutwillig erwirkter Strafe (§ 363).

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 355 (`NOR40234171`), § 356 (`NOR40233874`), § 357 (`NOR40233875`), § 358 (`NOR40233876`), § 359 (`NOR40234172`), § 363 (`NOR40233879`).

Zitierte Normen außerhalb der Fassung: EO § 5c Abs 2 (`NOR40233500`, in `Zustaendigkeit5b`), § 48 Abs 2 Satz 3 (`NOR40233560`, in `Vermoegensverzeichnis47`), § 55 Abs 1 Satz 3 (`NOR40237075`, in `Bewilligungsverfahren54b`), § 63a Abs 2 und § 63b (`NOR40233573`, `NOR40233574`, in `Bewilligung63`, über `Bewilligung63.festsetzung63a`, `Bewilligung63.freieUeberzeugungBeide63a`, `Bewilligung63.exekutionBeide63a` und `Bewilligung63.strafe63b`), § 78 (`NOR40233593`), § 353 Abs 1 und 2 (`NOR40233872`) und § 354 Abs 1 (`NOR40233873`, beide in `Handlung353`, über `Handlung353.wegNach353`, `Handlung353.vollstreckbarNach353`, `Handlung353.vorauszahlung353`, `Handlung353.geldstrafe359` und `Handlung353.gesamt354`), § 361 (`NOR40233877`, in `Haft360`), § 397 (`NOR40234183`) und § 398 (`NOR40233914`, beide in `Widerspruch397`); KSchG (Gesetzesnummer 10002462) § 32a (`NOR40245469`, in `KSchG.Strafbestimmungen`, über `KSchG.Strafbestimmungen.obergrenze32aCent`); ZPO (Gesetzesnummer 10001699) § 126 Abs 2 (`NOR40138482`, über `ZPO.Bevollmaechtigte34.tagesfristEnde`) und § 220 Abs 1 (`NOR40106061`, in `ZPO.Strafen220`, über `ZPO.Strafen220.mutwillensstrafeZulaessig`).

Zitate:
* **§ 355 EO:**
  * § 355 Abs 1 Satz 1: „Die Exekution gegen den zur Unterlassung einer Handlung oder zur Duldung der Vornahme einer Handlung Verpflichteten geschieht dadurch, dass wegen eines jeden Zuwiderhandelns nach Eintritt der Vollstreckbarkeit des Exekutionstitels auf Antrag vom Exekutionsgericht anlässlich der Bewilligung der Exekution eine Geldstrafe verhängt wird.“
  * § 355 Abs 1 Satz 2: „Wegen eines jeden weiteren Zuwiderhandelns hat das Exekutionsgericht auf Antrag eine weitere Geldstrafe oder eine Haft bis zur Gesamtdauer eines Jahres zu verhängen.“
  * § 355 Abs 1 Satz 3: „Diese sind nach Art und Schwere des jeweiligen Zuwiderhandelns, unter Bedachtnahme auf die wirtschaftliche Leistungsfähigkeit des Verpflichteten und das Ausmaß der Beteiligung an der Zuwiderhandlung auszumessen.“
  * § 355 Abs 1 Satz 4: „In einem Beschluss, mit dem eine Geldstrafe oder eine Haft verhängt wird, sind auch die Gründe anzuführen, die für die Festsetzung der Höhe der Strafe maßgeblich sind.“
  * § 355 Abs 2 Satz 1: „Auf Antrag des betreibenden Gläubigers kann dem Verpflichteten vom Exekutionsgericht die Bestellung einer Sicherheit für den durch ferneres Zuwiderhandeln entstehenden Schaden aufgetragen werden.“
  * § 355 Abs 2 Satz 2: „Hiebei ist die Höhe und Art der zu leistenden Sicherheit, sowie die Zeit zu bestimmen, für welche sie zu haften hat.“
  * § 355 Abs 2 Satz 3: „In Ansehung der Vollstreckung dieses Beschlusses gelten die Bestimmungen des § 353 Abs. 2.“
* **§ 356 EO:**
  * § 356 Abs 1: „Wurde im Falle des § 355 durch das Verhalten des Verpflichteten eine dem Recht des betreibenden Gläubigers widerstreitende Veränderung herbeigeführt, so hat das Exekutionsgericht den betreibenden Gläubiger auf Antrag zu ermächtigen, den früheren Zustand auf Gefahr und Kosten des Verpflichteten wieder herstellen zu lassen.“
  * § 356 Abs 2: „Der Beschluss, durch den die Kosten dieser Wiederherstellung bestimmt werden, ist in das Vermögen des Verpflichteten vollstreckbar.“
* **§ 357 EO:**
  * § 357: „Leistet der Verpflichtete gegen die Vornahme einer Handlung, die er nach Inhalt des § 356 Abs. 1, zu dulden hat, Widerstand, so ist dem betreibenden Gläubiger auf Antrag zum Zwecke der Beseitigung des Widerstandes und zum Schutze der auszuführenden Arbeit ein Vollstreckungsorgan beizugeben.“
* **§ 358 EO:**
  * § 358 Abs 1 Satz 1: „Der betreibende Gläubiger hat den Antrag auf Bewilligung der Exekution und jeden Strafantrag zugleich dem Verpflichteten direkt zu übersenden; diese Übersendung ist auf dem dem Gericht überreichten Stück des Schriftsatzes zu vermerken.“
  * § 358 Abs 1 Satz 2: „Bei unrichtigen Angaben hat das Gericht dem betreibenden Gläubiger eine mit Rücksicht auf die besonderen Umstände des Einzelfalls zu bemessende Mutwillensstrafe aufzuerlegen.“
  * § 358 Abs 2 Satz 1: „Sofern nicht Gefahr im Verzug ist, hat das Gericht vor der Verhängung von Geldstrafen dem Verpflichteten Gelegenheit zu einer Äußerung zu den Strafzumessungsgründen zu geben, wenn nicht bereits eine Äußerung zu einem im Wesentlichen gleichen Antrag notorisch ist.“
  * § 358 Abs 2 Satz 2: „Gegen die Höhe einer Strafe kann der Verpflichtete, falls er nicht bereits vor der Beschlussfassung einvernommen wurde, Widerspruch erheben.“
  * § 358 Abs 2 Satz 3: „Auf den Widerspruch sind die §§ 397 f sinngemäß anzuwenden.“
* **§ 359 EO:**
  * § 359 Abs 1: „Die Geldstrafe darf je Antrag 100 000 Euro nicht übersteigen.“
  * § 359 Abs 2 Satz 1: „Ist die Geldstrafe zu Unrecht verhängt worden oder wird der Antrag vor Rechtskraft des Strafbeschlusses zurückgezogen, so ist der erhaltene Betrag dem Verpflichteten zurückzuzahlen.“
  * § 359 Abs 2 Satz 2: „Über die Rückzahlungspflicht hat auf Antrag des Verpflichteten das Exekutionsgericht durch Beschluss zu entscheiden.“
* **§ 363 EO:**
  * § 363 Satz 1: „Wird die Verhängung einer Strafe vom betreibenden Gläubiger mutwillig erwirkt, so hat er dem Verpflichteten alle verursachten Vermögensnachteile zu ersetzen.“
  * § 363 Satz 2: „§ 63a Abs. 2 ist sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 355 (286 Treffer), § 356 (23 Treffer), § 357 (7 Treffer), § 358 (18 Treffer), § 359 (35 Treffer), § 363 (0 Treffer). Gelesen sind nur diese ersten zehn je Paragraph; die übrigen Treffer sind nicht ausgewertet. 0 Treffer heißt nur, dass unter dieser Abfrage nichts verzeichnet ist. Zusätzlich ein Rechtssatz zu den §§ 353 und 354, der auch § 357 betrifft. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: RGZ0000082 (LG für ZRS Graz). Der Wortlaut dieser Paragraphen ist gegenüber der bis 30. Juni 2021 geltenden Fassung nur in der Rechtschreibung geändert, außer in § 363 Satz 2 (Verweis auf § 63a statt § 54f). Rechtssätze zu § 358 aus der Zeit vor dem Widerspruch gegen die Strafhöhe betreffen eine frühere Fassung (Folgerung aus RS0128958; die Fassungsgeschichte ist nicht gelesen). Rechtssätze im Wortlaut:
* § 355, OGH **RS0085147** (`ECLI:AT:OGH0002:1995:RS0085147`, 3Ob185/94; 7Ob150/97b; 3Ob2392/96b; 7Ob261/04i; 10Ob119/05f; 3Ob190/11d; 3Ob240/11g; 3Ob11/12g; 3Ob129/16s; 3Ob132/17h; 8Ob121/21h; 3Ob95/26f; 2026-09-29): »Grund für eine Exekution nach § 355 EO kann nur ein Verhalten bilden, das schuldhaft, also zumindest fahrlässig gesetzt wurde (so schon SZ 45/84).« Einordnung: Verschulden als Erfordernis (`strafpflichtNach355`, Spannung).
* § 355, OGH **RS0107694** (`ECLI:AT:OGH0002:1997:RS0107694`, 3Ob135/97t; 7Ob150/97b; 3Ob91/98y; 3Ob92/98w; 3Ob254/03d; 3Ob261/03h; 3Ob54/04v; 7Ob261/04i; 10Ob119/05f; 3Ob159/06p; 3Ob107/07t; 3Ob129/08d; 3Ob272/09k; 3Ob120/10h; 3Ob133/10w; 3Ob151/10t; 3Ob190/11d; 3Ob220/11s; 3Ob19/12h; 3Ob11/12g; 3Ob115/13b; 4Ob71/14s; 3Ob12/14g; 3Ob89/14f; 3Ob242/14f; 3Ob74/16b; 3Ob129/16s; 3Ob132/17h; 3Ob1/18w; 3Ob219/17b; 3Ob226/18h; 3Ob183/19m; 8Ob121/21h; 8Ob84/24x; 3Ob95/26f; 2026-09-29): »Der Verpflichtete kann die Aufhebung eines Strafbeschlusses mit Impugnationsklage unter anderem dann erreichen, wenn er im Prozess dartut, ein Unterlassungsgebot ohne jedes Verschulden verletzt zu haben (so schon SZ 68/151).« Einordnung: Fehlendes Verschulden ist mit Impugnationsklage geltend zu machen; stützt `strafpflichtNach355`. Der Rechtsbehelf ist nicht modelliert.
* § 355, OGH **RS0123123** (`ECLI:AT:OGH0002:2007:RS0123123`, 3Ob205/07d; 3Ob172/09d; 3Ob206/09d; 3Ob195/09m; 3Ob127/10p; 3Ob235/10w; 3Ob237/10i; 3Ob236/10t; 3Ob100/11v; 4Ob88/11m; 3Ob240/11g; 3Ob75/12v (3Ob87/12h); 3Ob201/12y; 3Ob115/13b; 4Ob71/14s; 3Ob12/14g; 3Ob89/14f; 3Ob242/14f; 3Ob262/15y; 3Ob263/15w; 4Ob30/17s; 3Ob132/17h; 3Ob162/17w; 3Ob219/17b; 3Ob132/18k; 3Ob180/18v; 3Ob226/18h; 3Ob161/19a; 3Ob183/19m; 3Ob57/20h; 3Ob230/19y; 3Ob210/20h; 3Ob211/20f; 3Ob85/26k; 3Ob95/26f; 2026-09-29): »Bestreitet der Verpflichtete, dass der behauptete Sachverhalt rechtlich ein Zuwiderhandeln gegen das titelmäßige Duldungs- oder Unterlassungsgebot darstellt, steht ihm dafür nur der Rekurs, nicht auch die Impugnationsklage zur Verfügung. Bestreitet er hingegen, den als Zuwiderhandlung behaupteten Sachverhalt verwirklicht zu haben, kann er sowohl gegen die Exekutionsbewilligung als auch gegen den Strafbeschluss Impugnationsklage nach § 36 Abs 1 Z 1 EO erheben.« Einordnung: Welcher Rechtsbehelf gegen das Zuwiderhandeln selbst offensteht; der Widerspruch nach § 358 gehört nicht dazu (`Angriff358`).
* § 355, OGH **RS0002023** (`ECLI:AT:OGH0002:1973:RS0002023`, 1Ob199/73; 8Ob651/87; 1Ob27/91; 8Ob635/92; 3Ob507/93; 1Ob520/94; 1Ob594/94; 4Ob551/95; 6Ob109/98t; 5Ob228/98k; 2Ob55/99y; 3Ob246/01z; 3Ob153/03a; 3Ob36/04x; 3Ob95/26f; 5Ob50/26b; 2026-10-01): »Bei Unterlassungsklagen ist bestimmt anzugeben, welche Handlungen der Beklagte, allenfalls auch wann und wo, zu unterlassen hat.« Einordnung: Bestimmtheit des Unterlassungsbegehrens; betrifft den Titel, nicht modelliert.
* § 355, OGH **RS0000878** (`ECLI:AT:OGH0002:1971:RS0000878`, 6Ob159/71; 4Ob323/72; 1Ob199/73; 4Ob580/74; 4Ob336/74; 4Ob519/78; 4Ob381/79; 3Ob596/79; 5Ob693/80; 4Ob505/81; 4Ob421/81; 7Ob609/85; 4Ob147/89; 6Ob530/90 (6Ob531/90); 4Ob17/91; 1Ob27/91; 4Ob108/92; 3Ob507/93; 4Ob159/93; 1Ob520/94; 1Ob594/94; 1Ob36/95; 4Ob1011/96; 6Ob40/97v; 7Ob327/98h; 4Ob337/99h; 1Ob162/00f; 6Ob260/01f; 4Ob131/02x; 1Ob96/03d; 16Ok11/04; 6Ob246/04a; 3Ob119/05d; 4Ob49/06v; 4Ob242/06a; 3Ob136/07g (3Ob148/07x); 9ObA104/07w; 8Ob89/08h; 16Ok13/08; 3Ob194/09i; 3Ob227/09t; 7Ob54/11h; 1Ob47/15s; 7Ob26/16y; 1Ob68/16f; 3Ob223/16i; 3Ob118/17z; 3Ob119/17x; 3Ob117/17b; 4Ob234/17s; 6Ob149/19h; 16Ok4/20d; 6Ob211/21d; 4Ob185/21s; 8Ob137/21m; 5Ob181/22m; 5Ob66/23a; 1Ob100/24y; 9ObA70/25x; 6Ob189/24y; 5Ob50/26b; 4Ob41/26x; 2026-10-01): »Bei einer Unterlassungsklage muss die Unterlassungspflicht so deutlich gekennzeichnet sein, dass ihre Verletzung gemäß § 355 EO exekutiv getroffen werden kann. Eine Anführung aller Möglichkeiten des Zuwiderhandelns ist aber nicht nur unmöglich, sondern auch überflüssig, weil es allenfalls dem Exekutionsbewilligungsrichter obliegen wird, zu beurteilen, ob bei einer Exekutionsführung die von der betreibenden Partei behauptete Zuwiderhandlung als Verstoß gegen den Exekutionstitel gewertet werden kann (SZ 33/46).« Einordnung: Bestimmtheit des Unterlassungsbegehrens; ob ein Verhalten gegen den Titel verstößt, ist hier Wertung (`Zuwiderhandeln355`).
* § 355, OGH **RS0000845** (`ECLI:AT:OGH0002:1970:RS0000845`, 6Ob208/70; 5Ob203/71; 1Ob199/73; 3Ob180/74; 7Ob562/77; 3Ob118/77; 4Ob320/79; 4Ob406/78; 4Ob358/79; 3Ob88/79; 4Ob405/79; 3Ob596/79; 5Ob693/80; 4Ob505/81; 4Ob421/81; 3Ob148/81; 4Ob303/82; 4Ob338/82; 4Ob374/82; 4Ob367/82; 4Ob394/85; 3Ob41/86; 3Ob59/86; 4Ob389/86; 8Ob651/87; 6Ob572/87; 4Ob4/89; 4Ob94/89; 4Ob147/89; 3Ob125/89; 4Ob75/90; 6Ob530/90 (6Ob531/90); 4Ob89/90; 4Ob17/91; 1Ob27/91; 4Ob1002/93; 4Ob47/94; 4Ob1017/95; 4Ob551/95; 1Ob36/95; 4Ob2077/96m; 4Ob379/97g; 4Ob364/97a; 10Ob63/01i; 3Ob246/01z; 4Ob131/02x; 3Ob36/04x; 9ObA104/07w; 16Ok2/09 (16Ok3/09); 3Ob54/11d; 4Ob7/11z; 3Ob88/13g; 4Ob13/15p; 6Ob200/14a; 2Ob166/14x; 3Ob223/16i; 1Ob100/17p; 3Ob118/17z; 3Ob119/17x; 3Ob117/17b; 4Ob190/17w; 6Ob149/19h; 4Ob178/19h; 6Ob211/21d; 5Ob134/22z; 5Ob66/23a; 3Ob95/26f; 5Ob50/26b; 2026-10-01): »Der Begriff der Bestimmtheit eines Unterlassungsbegehrens darf nicht allzu eng ausgelegt werden, da es praktisch unmöglich ist, alle nur denkbaren Eingriffshandlungen zu beschreiben. Das erlassene Eingriffsverbot umfasst alle gleichen oder ähnlichen Handlungsweisen.« Einordnung: Das Verbot umfasst gleiche und ähnliche Handlungen; Gegenstand der Wertung in `Zuwiderhandeln355`.
* § 355, OGH **RS0013493** (`ECLI:AT:OGH0002:1993:RS0013493`, 3Ob8/94; 3Ob93/94; 3Ob34/95; 3Ob17/95; 3Ob78/95 (3Ob79/95); 3Ob2180/96a; 3Ob246/01z; 3Ob11/12g; 3Ob75/12v (3Ob87/12h); 3Ob3/17p; 3Ob95/26f; 2026-09-29): »Stimmt der Exekutionstitel im wesentlichen mit dem Wortlaut des Gesetzes überein, kann die gesetzliche Bestimmung zur Auslegung des Exekutionstitels herangezogen werden.« Einordnung: Auslegung des Titels nach dem Gesetz; Gegenstand der Wertung in `Zuwiderhandeln355`.
* § 355, OGH **RS0111745** (`ECLI:AT:OGH0002:1999:RS0111745`, 6Ob272/98p; 3Ob116/00f; 6Ob229/02y; 6Ob210/25p; 6Ob195/25g; 2026-08-12): »Die Bestimmungen der § 483 Abs 3 ZPO über die Klagerücknahme sind analog auch auf die Antragsrücknahme im Firmenbuchverfahren anzuwenden.« Einordnung: Antragsrücknahme im Firmenbuchverfahren; nicht einschlägig.
* § 355, OGH **RS0118686** (`ECLI:AT:OGH0002:2004:RS0118686`, 3Ob162/03z (3Ob163/03x); 3Ob52/04z; 3Ob39/04p; 3Ob77/04a; 3Ob61/04y; 3Ob64/04i; 3Ob167/04m; 3Ob302/04i; 3Ob79/05x; 3Ob166/05s (3Ob167/05p); 3Ob270/05k; 3Ob69/06b; 3Ob217/05s; 3Ob142/06p; 3Ob61/06a; 3Ob162/06d; 3Ob177/06k; 3Ob222/06b; 3Ob273/06b; 3Ob64/07v; 3Ob51/07g; 3Ob181/07z; 3Ob167/07s; 3Ob7/09i; 3Ob145/09h; 3Ob153/09k; 3Ob251/09x; 3Ob98/10y; 3Ob157/10z; 3Ob161/10p; 3Ob152/10i; 3Ob217/10y; 3Ob168/10t; 8Ob27/11w; 3Ob198/10d; 3Ob86/11k; 3Ob118/11s; 3Ob247/11m; 3Ob32/12w; 3Ob31/12y; 3Ob65/12y; 3Ob81/12a; 3Ob127/12s; 3Ob163/13m; 3Ob197/14p; 3Ob97/14g; 3Ob32/15z; 3Ob41/15y; 3Ob79/15m; 3Ob152/15x; 3Ob199/15h; 3Ob243/15d; 3Ob68/16w; 3Ob25/16x; 3Ob26/16v; 3Ob63/16k; 3Ob223/16i; 3Ob193/16b; 3Ob239/16t; 3Ob100/17b; 3Ob54/17p; 3Ob108/17d; 3Ob118/17z; 3Ob119/17x; 3Ob117/17b; 3Ob126/17a; 3Ob28/18s; 8Ob48/18v; 3Ob23/18f; 3Ob146/18v; 8Ob83/19t; 3Ob232/19t; 3Ob228/19d; 3Ob191/20i; 3Ob17/21b; 3Ob222/21z; 3Ob221/21b; 3Ob185/22k; 8Ob104/23m; 8Ob99/23a; 3Ob178/24h; 8Ob97/24h; 3Ob21/25x; 3Ob168/25i; 3Ob206/25b; 3Ob70/26d; 3Ob84/26p; 8Ob65/26f; 2026-06-24): »Unter Bedachtnahme auf die E des EGMR vom 6. Februar 2001 Beer gegen Österreich und die darauf gestützte Rechtsfortbildung durch Analogie im österreichischen Verfahrensrecht bleibt das Exekutionsbewilligungsverfahren - so auch bei der Exekution nach § 355 EO - in erster Instanz jedenfalls einseitig. In zweiter Instanz bleibt es gleichfalls weiterhin einseitig, soweit die Herstellung der Waffengleichheit im Rekursverfahren durch Anhörung des Rekursgegners nicht aus besonderen - nur von der zweiten Instanz im Einzelfall im Rahmen ihres pflichtgemäßen rechtlichen Ermessens beurteilbaren - Gründen geboten erscheint; letzterer Gesichtspunkt kann - in manchen Fällen (vgl 3 Ob 92/03f) - dann zum Tragen kommen, wenn eine Anrufung des Obersten Gerichtshofs jedenfalls unzulässig ist und das Rekursgericht deshalb als letzte Instanz entscheidet. In dritter Instanz ist das Rechtsmittelverfahren an sich gleichfalls einseitig, sofern nicht der Oberste Gerichtshof im Einzelfall (vgl 3 Ob 92/03f) eine Rechtsmittelbeantwortung für geboten hält.« Einordnung: Das Bewilligungsverfahren ist in erster Instanz einseitig; das Rechtsmittelverfahren ist nicht modelliert.
* § 355, OGH **RS0116292** (`ECLI:AT:OGH0002:2002:RS0116292`, 3Ob317/01s; 3Ob254/03d; 3Ob261/03h; 3Ob195/04d; 3Ob159/06p; 3Ob192/06s; 3Ob54/07y; 3Ob195/09m; 3Ob133/10w; 3Ob151/10t; 3Ob219/17b; 3Ob180/18v; 3Ob85/26k; 2026-06-23): »Der Impugnationsklage gegen eine Unterlassungsexekution ist soweit stattzugeben, als der Verpflichtete die der Exekutionsbewilligung beziehungsweise Strafbeschlüssen zugrunde liegenden titelwidrigen Verhaltensweisen nicht realisierte, also die betreibende Partei insofern einen in Wahrheit nicht bestehenden Vollstreckungsanspruch für sich in Anspruch nahm.« Einordnung: Umfang der Impugnationsklage; nicht modelliert.
* § 356, OGH **RS0133628** (`ECLI:AT:OGH0002:2021:RS0133628`, 3Ob215/20v; 2021-05-20): »Der Gesetzeswortlaut („im Falle des § 355“) verlangt für die Bewilligung eines Antrags nach § 356 Abs 1 EO nicht, dass mit diesem zeitgleich auch ein Antrag auf Bewilligung der Exekution nach § 355 EO gestellt und bewilligt wird. Die vom Gesetzgeber angestrebte Exekutionseffizienz verlangt vielmehr, dass ein Antrag nach § 356 Abs 1 EO als ein eigenständiges Exekutionsmittel verstanden wird und daher unabhängig von einem Exekutionsantrag nach § 355 EO beantragt und ohne zeitgleiche Exekutionsbewilligung nach § 355 EO entschieden werden kann.« Einordnung: § 356 ist ein eigenständiges Exekutionsmittel; deshalb ist ein Antrag nach § 355 keine Eingabe von `wiederherstellungNach356`.
* § 356, OGH **RS0004551** (`ECLI:AT:OGH0002:1980:RS0004551`, 3Ob30/80; 7Ob261/04i; 2005-01-12): »Kann eine Unterlassungsexekution nach § 355 EO mangels eines tauglichen Exekutionstitels nicht bewilligt werden, dann fehlt auch die rechtliche Grundlage für eine Anordnung nach § 356 EO.« Einordnung: Ohne tauglichen Titel keine Anordnung nach § 356 (`wiederherstellungNach356`, Spannung).
* § 356, OGH **RS0004511** (`ECLI:AT:OGH0002:1989:RS0004511`, 4Ob301/89; 7Ob261/04i; 2005-01-12): »Die Sonderbestimmung des § 356 Abs 1 EO gilt nur für Störungen, die im Erkenntnisverfahren noch nicht beanstandet werden konnten, weil sie erst später entstanden sind. Daraus folgt aber nicht, daß dem Betreibenden die Exekution zur Erwirkung von Unterlassungen zu verwehren wäre, wenn der Verpflichtete einen bereits bei Schaffung des Exekutionstitels bestehenden rechtswidrigen Dauerzustand weiterhin aufrechterhält.« Einordnung: Nur später entstandene Störungen (`wiederherstellungNach356`, Spannung).
* § 356, OGH **RS0004663** (`ECLI:AT:OGH0002:1976:RS0004663`, 3Ob136/76; 3Ob51/90; 7Ob261/04i; 2005-01-12): »Zielt der Exekutionsantrag auf Beseitigung eines Zustandes, der nicht bereits Gegenstand des im Exekutionstitels erteilten Leistungsauftrages, sondern erst durch ein neuerliches titelwidriges Verhalten nach Zustellung des Exekutionstitels an den Verpflichteten herbeigeführt wurde, ist die Exekutionsführung nicht nach § 353 sondern nach § 356 EO zu erwirken, wenn dies durch eine vertretbare Handlung zu erwirken ist.« Einordnung: Abgrenzung zu § 353: nach dem Titel herbeigeführt und durch vertretbare Handlung zu beseitigen (`wiederherstellungNach356`).
* § 356, OGH **RS0004643** (`ECLI:AT:OGH0002:1979:RS0004643`, 3Ob2/79; 3Ob61/79; 3Ob30/80; 7Ob261/04i; 3Ob215/20v; 2021-05-20): »Zweck de § 356 EO ist es, dem betreibenden Gläubiger den an sich notwendigen Weg über den Beseitigungstitel, der nach § 353 EO zu vollstrecken wäre, zu ersparen. Das Verfahren nach § 356 EO ersetzt einen solchen Titel sowie die ihm folgende Exekutionsbewilligung und setzt sofort beim Vollstreckungszwang ein.« Einordnung: § 356 ersetzt den Beseitigungstitel; Zweck der Bestimmung, stützt die Abgrenzung zu § 353.
* § 356, OGH **RS0004772** (`ECLI:AT:OGH0002:1964:RS0004772`, 3Ob108/64; 3Ob136/76; 3Ob86/97m; 1997-03-26): »§ 356 EO sieht keine Vorauszahlung der Wiederherstellungskosten durch den Verpflichteten vor.« Einordnung: Keine Vorauszahlung der Wiederherstellungskosten (`vorauszahlung356`).
* § 356, OGH **RS0004759** (`ECLI:AT:OGH0002:1954:RS0004759`, 1Ob567/54; 3Ob2039/96s; 3Ob143/14x; 2014-12-18): »Der betreibende Gläubiger kann sich auch selbst zur Vornahme der vertretbaren Handlung ermächtigen lassen.« Einordnung: Vornahme durch den Gläubiger selbst; bei § 353 gerechnet (`Handlung353.vornahme353`).
* § 356, OGH **RS0000138** (`ECLI:AT:OGH0002:1965:RS0000138`, 3Ob134/65; 3Ob6/73; 3Ob261/75; 3Ob113/81; 1981-11-11): »Für das Begehren der betreibenden Gläubigerin auf Androhung einer Geldstrafe nach § 355 Abs 1 EO, auf Ermächtigung einer Ersatzvornahme und Bestimmung der Kosten derselben gemäß § 356 Abs 1 EO und auf Bestimmung einer Sicherheit für den durch ferneres Zuwiderhandeln entstehenden Schaden nach § 355 Abs 2 EO ist nicht das Bewilligungs-(Titel-)gericht, als welches das Erstgericht einschreitet, sondern das Exekutionsgericht zuständig.« Einordnung: Zuständig ist das Exekutionsgericht (`strafpflichtNach355`, `sicherheit355`, `wiederherstellungNach356`). Zur früheren Fassung, nach der die Strafe erst anzudrohen war.
* § 356, OGH **RS0004514** (`ECLI:AT:OGH0002:1971:RS0004514`, 3Ob131/71 (3Ob132/71); 3Ob13/74; 4Ob531/80; 3Ob20/00p; 3Ob195/04d; 3Ob222/06b; 2006-11-30): »Gibt das Rekursgericht dem gegen die Verhängung einer Beugehaft gemäß § 355 EO erhobenen Rekurs nicht Folge und eliminiert es bloß die darin enthaltene Androhung einer weiteren Haft im Falle einer neuerlichen Zuwiderhandlung gegen den Exekutionstitel, so liegt ein bestätigender Beschluß des § 528 ZPO vor.« Einordnung: Bestätigender Beschluss im Rekursverfahren; nicht modelliert.
* § 356, OGH **RS0053204** (`ECLI:AT:OGH0002:1995:RS0053204`, 3Ob168/94; 1995-06-28): »Das Titelgericht ist funktionell zur Erteilung einer Klageermächtigung und Auferlegung eines Kostenvorschusses an die verpflichtete Partei unzuständig. Ein dennoch gefaßter Beschluß ist nichtig.« Einordnung: Funktionelle Zuständigkeit für Klageermächtigung und Kostenvorschuss; nicht modelliert.
* § 357, OGH **RS0004660** (`ECLI:AT:OGH0002:1978:RS0004660`, 3Ob21/78; 3Ob3/25z; 2025-02-26): »Beim Widerstand des Verpflichteten gegen die Vornahme der Arbeit muß es sich nicht um einen qualifizierten Widerstand (Anwendung von Gewalt) handeln, es genügt bereits, daß der Verpflichtete die Vornahme der auszuführenden Arbeiten und Handlungen verbietet. Er liegt schon dann vor, wenn der Verpflichtete den Zutritt zu Räumen verwehrt, deren Betreten zum Zwecke der Durchführung der Arbeiten unerläßlich ist.« Einordnung: Auch Verbot und verwehrter Zutritt sind Widerstand (`widerstandNach357`, Spannung).
* § 357, OGH **RS0004670** (`ECLI:AT:OGH0002:1978:RS0004670`, 3Ob21/78; 3Ob3/25z; 2025-02-26): »Ein Vollstreckungsorgan ist nicht nur dann beizugeben, wenn die Arbeiten bereits begonnen worden sind und hierbei ein Widerstand geleistet wurde, sondern auch dann, wenn ein Widerstand des Verpflichteten zu befürchten ist.« Einordnung: Befürchteter Widerstand genügt (`widerstandNach357`, Spannung).
* § 357, OGH **RS0004734** (`ECLI:AT:OGH0002:1951:RS0004734`, 1Ob722/51; 3Ob3/25z; 2025-02-26): »Die Exekution zur Wiederherstellung eines Weges ist nach § 353 EO zu führen. Ein Widerstand des Grundeigentümers ist durch Beigabe eines Vollstreckungsorganes zu brechen.« Einordnung: Beigabe eines Vollstreckungsorgans bei § 353 (`beigabeNach357`, Spannung).
* § 357, OGH **RS0004628** (`ECLI:AT:OGH0002:1975:RS0004628`, 3Ob153/75; 3Ob100/78; 1978-07-20): »Der Umstand, daß eine Exekution auf Handlungen, deren Vornahme auch durch einen Dritten erfolgen kann (§ 353 EO) gegen den Willen des Verpflichteten vollzogen werden muß, rechtfertigt keine Exekution nach § 354 EO, weil ein allfälliger Widerstand des Verpflichteten auch im Falle einer Exekutionsführung gem § 353 EO entsprechend der Bestimmung des § 357 EO durch Beigabe eines Vollstreckers gebrochen werden kann.« Einordnung: § 357 gilt entsprechend bei § 353 (`beigabeNach357`, Spannung).
* § 357, OGH **RS0000994** (`ECLI:AT:OGH0002:1958:RS0000994`, 2Ob546/57; 3Ob8/79; 3Ob106/89; 3Ob174/97b; 3Ob7/99x; 4Ob71/14s; 2014-06-24): »Wird der Betreibende nach § 353 EO zur Vornahme einer dem Verpflichteten obliegenden Handlung ermächtigt, richtet sich diese Ermächtigung nur gegen den Verpflichteten und kann sich niemals auf eine Handlung beziehen, die der Verpflichtete selbst mangels eines Exekutionstitels gegen einen Dritten nicht vornehmen könnte. Der Dritte, dessen Rechtssphäre durch eine solche Ermächtigung, die die rechtliche Möglichkeit der Brechung eines allfälligen Widerstandes in sinngemässer Anwendung des § 357 EO in sich schließt (SZ 6/171), verletzt wird, kann gemäß § 37 Abs 1 EO gegen die Exekution Widerspruch erheben.« Einordnung: § 357 gilt sinngemäß bei § 353 (`beigabeNach357`, Spannung); Rechte Dritter sind nicht modelliert.
* §§ 353 und 354, OGH **RS0004781** (`ECLI:AT:OGH0002:1957:RS0004781`, 7Ob323/57; 3Ob43/98i; 3Ob210/10v; 3Ob153/12i; 3Ob207/14h; 3Ob215/16p; 3Ob208/25x; 2026-01-27): »Die §§ 353 f EO enthalten eine zwingende Regelung der jeweils zugelassenen Exekutionsart; Verstöße gegen diese Bestimmungen sind, ungeachtet der Rechtskraft der Exekutionsbewilligung, auf bloße Anzeige hin vom Amts wegen zu beachten; der Vollzug einer unzulässigen Exekution darf abgelehnt werden. Die Schließung einer Maueröffnung kann als vertretbare Handlung nicht nach § 354 EO, sondern nur nach § 353 EO erzwungen, ein allfälliger Widerstand des Verpflichteten nach § 357 EO gebrochen werden.« Einordnung: Widerstand gegen eine Ersatzvornahme ist nach § 357 zu brechen (`beigabeNach357`, Spannung).
* § 357, OGH **RS0004509** (`ECLI:AT:OGH0002:1962:RS0004509`, 3Ob169/62; 1962-12-14): »Die wesentliche Voraussetzung für eine Exekution nach § 357 EO ist das Vorliegen einer Ermächtigung nach § 356 Abs 1 EO.« Einordnung: Wesentliche Voraussetzung ist eine Ermächtigung nach § 356; anders die jüngeren Rechtssätze zu § 353 (`beigabeNach357`, Spannung).
* § 357, OGH **RS0004518** (`ECLI:AT:OGH0002:1961:RS0004518`, 3Ob251/61 (3Ob255/61); 1961-06-27): »§ 357 EO setzt voraus, daß der betreibende Gläubiger gem § 356 Abs 2 EO ermächtigt wurde, eine Handlung vorzunehmen, die der Verpflichtete zu dulden hat, und daß der Verpflichtete gegen eine solche Handlung Widerstand leistet.« Einordnung: Wie RS0004509 (der Rechtssatz nennt § 356 Abs 2); zur Anwendung bei § 353 anders die jüngeren Rechtssätze.
* § 358, OGH **RS0128958** (`ECLI:AT:OGH0002:2013:RS0128958`, 3Ob104/13k; 3Ob145/17w; 2017-08-30): »Das nunmehr eingeführte Widerspruchssystem lässt das Bedürfnis für diese Durchbrechung des Neuerungsverbots entfallen. Will der Verpflichtete, der bisher dazu nicht gehört wurde, zur Frage der Strafhöhe neue, bisher nicht aktenkundige Umstände vorbringen, steht hiefür der Widerspruch zur Verfügung. Entsprechendes Rekursvorbringen unterfällt hingegen dem Neuerungsverbot.« Einordnung: Neue Umstände zur Strafhöhe gehören in den Widerspruch, nicht in den Rekurs (stützt `widerspruchNach358`).
* § 358, OGH **RS0131659** (`ECLI:AT:OGH0002:2017:RS0131659`, 3Ob145/17w; 2017-08-30): »Der Verpflichtete kann bei Vorliegen einer notorischen Äußerung zu einem im Wesentlichen gleichen Antrag nur dann zulässig Widerspruch gegen die Höhe der Strafe wegen der fehlenden Gelegenheit zur Äußerung erheben, wenn er sich auf für die Strafzumessung wesentliche neue Tatsachen beruft. Nur für diesen Fall gilt der Verweis in § 358 Abs 2 letzter Satz EO auf § 398 Abs 1 EO, wonach über den Widerspruch mündlich zu verhandeln ist.« Einordnung: Widerspruch bei notorischer Äußerung nur mit neuen Tatsachen (`widerspruchNach358`, `folge358`, Spannung).
* § 358, OGH **RS0004692** (`ECLI:AT:OGH0002:1959:RS0004692`, 3Ob505/59; 3Ob21/77; 3Ob80/77; 3Ob72/90 (3Ob73/90, 3Ob1016/90); 3Ob65/93; 3Ob106/03i; 3Ob226/10x; 3Ob41/15y; 2015-05-20): »Der Exekutionsrichter hat über den Antrag auf Verhängung einer Vollzugsstrafe auf Grund der Behauptungen der betreibenden Partei zu entscheiden. Die Behauptungen müssen aber schlüssig ein Zuwiderhandeln gegen die Exekutionsbewilligung erkennen lassen.« Einordnung: Entschieden wird auf Grund schlüssiger Behauptungen des Gläubigers; hier als Wertung in `Zuwiderhandeln355`.
* § 358, OGH **RS0110233** (`ECLI:AT:OGH0002:1998:RS0110233`, 3Ob153/98s; 3Ob319/98b (3Ob320/98z); 3Ob20/03t; 3Ob106/03i; 3Ob26/05b; 3Ob163/06a; 3Ob259/06v; 3Ob274/06z; 3Ob107/07t; 3Ob273/07d; 3Ob100/08i; 3Ob181/09b; 3Ob8/12s; 3Ob104/13k; 2013-06-19): »Neuerungen, die für die Strafhöhe von Bedeutung sind, können auch im Revisionsrekurs vorgebracht werden, wenn der Verpflichtete vorher noch nicht gehört und Strafanträgen erst im Rekursverfahren stattgegeben wurde.« Einordnung: Neuerungen zur Strafhöhe im Revisionsrekurs; vor Einführung des Widerspruchs, heute anders RS0128958.
* § 358, OGH **RS0113232** (`ECLI:AT:OGH0002:1999:RS0113232`, 3Ob168/99y (3Ob169/99w; 3Ob170/99t; 3Ob241/99h); 3Ob8/12s; 3Ob35/12m; 3Ob65/12y; 3Ob104/13k; 2013-06-19): »Gemäß § 358 EO kann der Verpflichtete ua vor der Entscheidung über den Antrag auf Bewilligung der Unterlassungsexekution und über weitere Strafanträge (§ 355 Abs 1 EO) einvernommen werden, sofern nicht Gefahr im Verzuge ist. Die Einvernahme ist nicht zwingend vorgeschrieben; sie bleibt dem Ermessen des Gerichtes anheimgestellt.« Einordnung: Einvernahme im Ermessen des Gerichts; zu einer früheren Fassung, heute ist die Gelegenheit zur Äußerung nach Abs 2 Satz 1 grundsätzlich zu geben (`aeusserung358`).
* §§ 358 und 359, OGH **RS0085144** (`ECLI:AT:OGH0002:1995:RS0085144`, 3Ob185/94; 3Ob135/97t; 3Ob2433/96g; 3Ob110/97s; 3Ob199/97d; 3Ob2231/96a; 3Ob307/97m; 4Ob366/97w; 3Ob1/98p; 3Ob153/98s; 3Ob243/98a; 3Ob156/00p; 3Ob102/00x; 3Ob215/02t (3Ob321/02f); 3Ob20/03t; 3Ob106/03i; 3Ob191/04s (3Ob192/04p); 3Ob26/05b; 3Ob30/05s; 3Ob163/06a; 3Ob181/09b; 3Ob35/12m; 3Ob104/13k; 2013-06-19): »Der Verpflichtete kann im Verfahren über die Strafhöhe im Rekurs nicht nur dann Neuerungen vorbringen, wenn er zu Unrecht nicht gemäß § 358 EO gehört wurde, sondern auch dann, wenn sich aus den Akten ergebende, für die Strafbemessung wesentliche Umstände (etwa seine wirtschaftliche Leistungsfähigkeit) in der Zwischenzeit geändert haben.« Einordnung: Neuerungen zur Strafhöhe im Rekurs; vor Einführung des Widerspruchs, heute anders RS0128958.
* § 358, OGH **RGZ0000082** (`ECLI:AT:LG00638:2012:RGZ0000082`, 4R333/11m; 2012-03-08): »Hat das Erstgericht dem Verpflichteten gemäß § 358 Abs 2 EO Gelegenheit gegeben, sich zu den Strafzumessungsgründen zu äußern, und nimmt er diese Möglichkeit nicht wahr, dann muss das erstmals im Rekurs erstattete Vorbringen die verhängte Strafe sei überhalten und mangels wirtschaftlicher Leistungsfähigkeit überhöht, als Neuerung unbeachtlich bleiben. Es besteht insoweit kein Bedürfnis mehr für die seit SZ 68/151 vertretene Durchbrechung des Neuerungsverbotes.« Einordnung: Gericht zweiter Instanz (LG für ZRS Graz): Wer die Gelegenheit nicht nützt, kann es im Rekurs nicht nachholen. Zum Widerspruch sagt der Rechtssatz nichts; `widerspruchNach358` gibt offen.
* § 358, OGH **RS0004536** (`ECLI:AT:OGH0002:1951:RS0004536`, 1Ob577/51; 3Ob27/61; 3Ob98/66; 3Ob106/03i; 3Ob26/05b; 3Ob30/05s; 2005-10-20): »Die im § 358 EO vorgeschriebene Vernehmung des Verpflichteten soll nicht diesem Gelegenheit geben, seine Einwendungen gegen den Anspruch vorzubringen, sondern sich nur auf die Frage der Durchführung der Exekution beschränken, weil die Exekutionsführung nach §§ 353 bis 357 EO unter Umständen gewisse Schwierigkeiten bietet.« Einordnung: Zweck der Einvernahme; zu einer früheren Fassung. Dass der Anspruch selbst nicht Gegenstand ist, entspricht dem heutigen ‚zu den Strafzumessungsgründen‘.
* § 358, OGH **RS0085141** (`ECLI:AT:OGH0002:1995:RS0085141`, 3Ob185/94; 3Ob93/95 (3Ob1094/95, 3Ob1095/95); 3Ob30/05s; 2005-10-20): »Bescheinigt der betreibende Gläubiger im Exekutionsantrag beziehungsweise Strafantrag nicht aktenkundige Umstände, die nur für die Strafhöhe von Bedeutung sind, ist zur Wahrung des rechtlichen Gehörs der Verpflichtete vor der Beschlußfassung gemäß § 358 EO zu hören.« Einordnung: Anhörung zu nicht aktenkundigen Umständen der Strafhöhe; zu einer früheren Fassung, heute Abs 2 Satz 1.
* § 358, OGH **RS0004742** (`ECLI:AT:OGH0002:1953:RS0004742`, 1Ob189/53; 5Ob223/70 (5Ob224/70); 6Ob774/78; 7Ob561/83; 3Ob116/83; 3Ob227/09t; 4Ob184/24y; 9Ob72/25s; 2025-08-26): »Ein Exekutionstitel, der auf "Unterfertigung aller Urkunden, welche zur Erlangung des Gewerberechtes der Rückstellungswerber, wie es der geschädigte Eigentümer bis 1938 besessen habe, erforderlich seien" lautet, ist hinreichend bestimmt. Die betreibende Partei ist nicht gehalten, im Exekutionsantrag diese Urkunden genau zu bezeichnen. Im Zweifelsfalle wird vor der Bewilligung gemäß § 358 EO eine Tagsatzung anzuordnen sein.« Einordnung: Bestimmtheit eines Titels auf Unterfertigung von Urkunden; nicht modelliert.
* § 359, OGH **RS0013515** (`ECLI:AT:OGH0002:1993:RS0013515`, 3Ob151/93; 3Ob146/93; 3Ob187/93 (3Ob188/93-3Ob199/93); 3Ob2231/96a; 3Ob163/99p; 3Ob168/99y (3Ob169/99w; 3Ob170/99t; 3Ob241/99h); 3Ob21/00k; 3Ob76/07h; 3Ob190/11d; 3Ob220/11s; 3Ob19/12h; 3Ob8/12s; 3Ob11/12g; 3Ob115/13b; 3Ob89/14f; 3Ob242/14f; 3Ob129/16s; 3Ob132/17h; 3Ob162/17w; 3Ob226/18h; 3Ob141/23s; 2023-09-06): »Es gibt nach Vollstreckbarkeit des auf Duldung oder Unterlassung lautenden Exekutionstitels keinen Zeitraum, in dem der Verpflichtete sanktionslos dem Titel zuwiderhandeln könnte. Auch der Exekutionsbewilligungsantrag ist bereits ein Strafantrag, mit dem eine Vollzugsstufe beginnt. Es sind daher auf Grund weiterer Strafanträge für Zuwiderhandeln nach Einbringen des Exekutionsbewilligungsantrages aber vor Bewilligung der Exekution Strafen zu verhängen (ausdrückliche Ablehnung von SZ 64/72).« Einordnung: Auch Verstöße zwischen dem Antrag und der Bewilligung sind zu strafen; entspricht `strafpflichtNach355` (jeder Tag nach der Vollstreckbarkeit).
* § 359, OGH **RS0013516** (`ECLI:AT:OGH0002:1993:RS0013516`, 3Ob151/93; 3Ob90/95 (3Ob91/95); 3Ob163/99p; 3Ob195/04d; 3Ob133/10w; 3Ob132/10y; 3Ob74/16b; 2016-04-27): »Wegen aller Zuwiderhandlungen, die an einem Tag begangen wurden, kann selbst dann, wenn mehrere Strafanträge gestellt wurden, nur eine Strafe verhängt werden.« Einordnung: Eine Strafe für alle Zuwiderhandlungen eines Tages (`strafpflichtNach355`, Spannung).
* § 359, OGH **RS0013533** (`ECLI:AT:OGH0002:1993:RS0013533`, 3Ob187/93 (3Ob188/93 -3Ob199/93); 3Ob146/93; 3Ob16/97t; 3Ob163/99p; 3Ob133/10w; 2010-11-11): »Es gilt zwar auch nach der Neufassung des § 359 Abs 1 EO durch die WGN 1989 das Absorptionsprinzip, für jeden berechtigten Strafantrag ist aber eine Geldstrafe zu verhängen.« Einordnung: Für jeden berechtigten Strafantrag eine Geldstrafe; das Höchstmaß gilt je Antrag (`hoechstbetrag359`, `strafe355`).
* § 359, OGH **RS0030819** (`ECLI:AT:OGH0002:1993:RS0030819`, 3Ob151/93; 3Ob16/97t; 3Ob393/97h (3Ob394/97f); 3Ob319/98b (3Ob320/98z); 3Ob317/01s; 3Ob215/02t (3Ob321/02f); 3Ob254/09p; 3Ob133/10w; 3Ob132/10y; 3Ob7/12v; 3Ob74/16b; 2016-04-27): »Ein mehrfaches Zuwiderhandeln ist bei der Bemessung der Strafe zu berücksichtigen.« Einordnung: Mehrfaches Zuwiderhandeln ist zu berücksichtigen (`ausmessung355`, Spannung).
* § 359, OGH **RS0012388** (`ECLI:AT:OGH0002:1993:RS0012388`, 3Ob89/93 (3Ob90/93 -3Ob116/93); 3Ob185/94; 3Ob189/03w; 3Ob302/04i; 3Ob72/05t (3Ob73/05i, 3Ob74/05m); 3Ob50/06h; 3Ob222/06b; 3Ob259/06v; 3Ob8/07h; 3Ob100/08i; 3Ob181/09b; 3Ob254/09p; 3Ob20/10b; 3Ob135/10i (3Ob136/10m); 3Ob133/10w; 3Ob132/10y; 3Ob8/12s; 3Ob242/11a; 3Ob7/12v; 3Ob68/13s; 3Ob150/14a; 3Ob3/17p; 3Ob204/19z; 3Ob228/19d; 3Ob7/21g; 3Ob204/20a; 2021-03-24): »Welche Geldstrafe im Einzelfall tatsächlich zu verhängen ist, kommt immer auf die konkreten Umstände an.« Einordnung: Die Höhe hängt von den Umständen des Einzelfalls ab; `strafe355` rechnet nur die Obergrenze.
* § 359, OGH **RS0080946** (`ECLI:AT:OGH0002:1995:RS0080946`, 3Ob90/95 (3Ob91/95); 3Ob82/95; 3Ob2169/96h; 3Ob92/98w; 3Ob85/99t; 3Ob102/00x; 3Ob317/01s; 3Ob169/03d; 3Ob195/04d; 3Ob225/06v; 3Ob205/07d; 3Ob133/12y; 3Ob201/12y; 3Ob89/14f; 3Ob242/14f; 3Ob191/16h; 3Ob1/18w; 2018-01-24): »Substrat der Exekutionsbewilligung nach § 355 EO oder eines darauf folgenden Strafbeschlusses ist nur das vom betreibenden Gläubiger behauptete Verhalten. Nur dieses Verhalten kann dann aber Gegenstand eines vom Verpflichteten eingeleiteten Impugnationsverfahrens sein. Dem beklagten betreibenden Gläubiger ist es verwehrt, die Berechtigung der Exekutionsbewilligung oder des Strafantrages im Verfahren über die Impugnationsklage auf ein im Exekutionsverfahren nicht behauptetes Zuwiderhandeln zu stützen (ausdrückliche Ablehnung von 3 Ob 44-66, 1053/91).« Einordnung: Gegenstand der Bewilligung ist nur das behauptete Verhalten; deshalb ist `Zuwiderhandeln355` ein einzelnes behauptetes Verhalten.
* § 359, OGH **RS0085146** (`ECLI:AT:OGH0002:1995:RS0085146`, 3Ob185/94; 3Ob135/97t; 3Ob110/97s; 3Ob89/14f; 2014-07-23): »Umstände, die nur für die Strafhöhe von Bedeutung sind, können nicht zum Gegenstand einer Impugnationsklage gemacht werden.« Einordnung: Die Strafhöhe ist kein Gegenstand der Impugnationsklage; nicht modelliert.
* § 359, OGH **RS0106432** (`ECLI:AT:OGH0002:1996:RS0106432`, 3Ob88/95; 3Ob48/11x; 3Ob35/12m; 2012-04-18): »An die rechtskräftige Androhung einer bestimmten Beugestrafe ist das Exekutionsgericht bei Änderung der Sachlage (hier: teilweise Erfüllung einer Rechnungslegungspflicht) nicht gebunden. In diesem Fall kann anstelle der angedrohten Haft eine weitere Geldstrafe verhängt werden.« Einordnung: Keine Bindung an die angedrohte Strafe bei geänderter Sachlage; bei § 354 gerechnet (`Handlung353.schrittNach354`).
* § 359, OGH **RS0118548** (`ECLI:AT:OGH0002:2004:RS0118548`, 3Ob3/04v; 3Ob5/04p; 3Ob212/10p; 2010-11-11): »Bei einem Rekurs gegen die Abweisung eines Antrags der verpflichteten Partei auf Rückerstattung einer gemäß § 355 Abs 1 EO rechtskräftig verhängten und gezahlten Geldstrafen folgt der Entscheidungsgegenstand zweiter Instanz nicht aus einer Bewertung des die Exekutionsbewilligung tragenden Unterlassungsinteresses der betreibenden Partei, sondern aus der Höhe der Geldstrafe, deren Rückerstattung die verpflichtete Partei im Rekursverfahren noch begehrt. Maßgebend ist demnach der Geldwert des Rückerstattungsinteresses der verpflichteten Partei und nicht der Geldwert des Vollstreckungsinteresses der betreibenden Partei. Geldstrafen, die aufgrund unterschiedlicher Strafanträge verhängt wurden, sind bei Ermittlung des Entscheidungsgegenstands (der Entscheidungsgegenstände) überdies nicht zusammenzurechnen.« Einordnung: Entscheidungsgegenstand im Rekurs über die Rückzahlung; nicht modelliert.

## Spannungen

### Verschulden als Voraussetzung der Strafe
**Art:** Einschränkung

**Wortlaut:** § 355 Abs 1 Satz 1 EO (`NOR40234171`): „Die Exekution gegen den zur Unterlassung einer Handlung oder zur Duldung der Vornahme einer Handlung Verpflichteten geschieht dadurch, dass wegen eines jeden Zuwiderhandelns nach Eintritt der Vollstreckbarkeit des Exekutionstitels auf Antrag vom Exekutionsgericht anlässlich der Bewilligung der Exekution eine Geldstrafe verhängt wird.“

**Rechtsprechung:** OGH RS0085147, 3Ob95/26f, 2026-09-29: »Grund für eine Exekution nach § 355 EO kann nur ein Verhalten bilden, das schuldhaft, also zumindest fahrlässig gesetzt wurde (so schon SZ 45/84).«

**Modell:** Der Wortlaut nennt kein Verschulden. `strafpflichtNach355` schließt nach der Rechtsprechung ohne Verschulden aus, `strafpflicht355` gibt dann offen (`strafpflicht355_sichten`).

### Eine Strafe je Tag
**Art:** Einschränkung

**Wortlaut:** § 355 Abs 1 Satz 2 EO (`NOR40234171`): „Wegen eines jeden weiteren Zuwiderhandelns hat das Exekutionsgericht auf Antrag eine weitere Geldstrafe oder eine Haft bis zur Gesamtdauer eines Jahres zu verhängen.“

**Rechtsprechung:** OGH RS0013516, 3Ob74/16b, 2016-04-27: »Wegen aller Zuwiderhandlungen, die an einem Tag begangen wurden, kann selbst dann, wenn mehrere Strafanträge gestellt wurden, nur eine Strafe verhängt werden.«

**Modell:** ‚eines jeden weiteren Zuwiderhandelns‘ trifft auch einen zweiten Verstoß am selben Tag; nach der Rechtsprechung ist eine zweite Strafe für diesen Tag ausgeschlossen (`strafpflichtNach355`, `strafpflicht355_sichten`).

### Mehrfaches Zuwiderhandeln bei der Ausmessung
**Art:** Ergänzung

**Wortlaut:** § 355 Abs 1 Satz 3 EO (`NOR40234171`): „Diese sind nach Art und Schwere des jeweiligen Zuwiderhandelns, unter Bedachtnahme auf die wirtschaftliche Leistungsfähigkeit des Verpflichteten und das Ausmaß der Beteiligung an der Zuwiderhandlung auszumessen.“

**Rechtsprechung:** OGH RS0030819, 3Ob74/16b, 2016-04-27: »Ein mehrfaches Zuwiderhandeln ist bei der Bemessung der Strafe zu berücksichtigen.«

**Modell:** Der Wortlaut nennt den Umstand nicht eigens; `ausmessung355` gibt nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung ‚besteht‘ (`ausmessung355_beispiele`).

### Titel und Entstehung der Veränderung
**Art:** Einschränkung

**Wortlaut:** § 356 Abs 1 EO (`NOR40233874`): „Wurde im Falle des § 355 durch das Verhalten des Verpflichteten eine dem Recht des betreibenden Gläubigers widerstreitende Veränderung herbeigeführt, so hat das Exekutionsgericht den betreibenden Gläubiger auf Antrag zu ermächtigen, den früheren Zustand auf Gefahr und Kosten des Verpflichteten wieder herstellen zu lassen.“

**Rechtsprechung:** OGH RS0004511, 7Ob261/04i, 2005-01-12: »Die Sonderbestimmung des § 356 Abs 1 EO gilt nur für Störungen, die im Erkenntnisverfahren noch nicht beanstandet werden konnten, weil sie erst später entstanden sind. Daraus folgt aber nicht, daß dem Betreibenden die Exekution zur Erwirkung von Unterlassungen zu verwehren wäre, wenn der Verpflichtete einen bereits bei Schaffung des Exekutionstitels bestehenden rechtswidrigen Dauerzustand weiterhin aufrechterhält.«

**Modell:** Der Wortlaut verlangt nicht, dass die Veränderung erst nach dem Titel entstanden ist. `wiederherstellungNach356` schließt nach der Rechtsprechung sonst aus, ebenso ohne tauglichen Titel (OGH RS0004551), siehe `wiederherstellung356_beispiele`.

### Verbot und befürchteter Widerstand
**Art:** Ergänzung

**Wortlaut:** § 357 EO (`NOR40233875`): „Leistet der Verpflichtete gegen die Vornahme einer Handlung, die er nach Inhalt des § 356 Abs. 1, zu dulden hat, Widerstand, so ist dem betreibenden Gläubiger auf Antrag zum Zwecke der Beseitigung des Widerstandes und zum Schutze der auszuführenden Arbeit ein Vollstreckungsorgan beizugeben.“

**Rechtsprechung:** OGH RS0004670, 3Ob3/25z, 2025-02-26: »Ein Vollstreckungsorgan ist nicht nur dann beizugeben, wenn die Arbeiten bereits begonnen worden sind und hierbei ein Widerstand geleistet wurde, sondern auch dann, wenn ein Widerstand des Verpflichteten zu befürchten ist.«

**Modell:** ‚Leistet … Widerstand‘ trifft befürchteten Widerstand nicht; `widerstandNach357` gibt nach dem Wortlaut ‚nein‘, nach der Rechtsprechung ‚ja‘. Ein bloßes Verbot ist nach dem Wortlaut offen, nach OGH RS0004660 Widerstand (`beigabe357_beispiele`).

### Widerstand gegen eine Ersatzvornahme
**Art:** Analogie

**Wortlaut:** § 357 EO (`NOR40233875`): „Leistet der Verpflichtete gegen die Vornahme einer Handlung, die er nach Inhalt des § 356 Abs. 1, zu dulden hat, Widerstand, so ist dem betreibenden Gläubiger auf Antrag zum Zwecke der Beseitigung des Widerstandes und zum Schutze der auszuführenden Arbeit ein Vollstreckungsorgan beizugeben.“

**Rechtsprechung:** OGH RS0004628, 3Ob100/78, 1978-07-20: »Der Umstand, daß eine Exekution auf Handlungen, deren Vornahme auch durch einen Dritten erfolgen kann (§ 353 EO) gegen den Willen des Verpflichteten vollzogen werden muß, rechtfertigt keine Exekution nach § 354 EO, weil ein allfälliger Widerstand des Verpflichteten auch im Falle einer Exekutionsführung gem § 353 EO entsprechend der Bestimmung des § 357 EO durch Beigabe eines Vollstreckers gebrochen werden kann.«

**Modell:** Der Wortlaut nennt nur § 356 Abs 1. `beigabeNach357` wendet nach der Rechtsprechung § 357 auch bei § 353 an (ebenso RS0000994, RS0004734 und RS0004781; gerechnet ist aus RS0004509 nur, dass es ohne Ermächtigung nicht geht; die Beschränkung auf § 356 in RS0004509 und RS0004518 nicht), siehe `beigabe357_beispiele`.

### Widerspruch bei notorischer Äußerung
**Art:** Einschränkung

**Wortlaut:** § 358 Abs 2 Satz 2 EO (`NOR40233876`): „Gegen die Höhe einer Strafe kann der Verpflichtete, falls er nicht bereits vor der Beschlussfassung einvernommen wurde, Widerspruch erheben.“

**Rechtsprechung:** OGH RS0131659, 3Ob145/17w, 2017-08-30: »Der Verpflichtete kann bei Vorliegen einer notorischen Äußerung zu einem im Wesentlichen gleichen Antrag nur dann zulässig Widerspruch gegen die Höhe der Strafe wegen der fehlenden Gelegenheit zur Äußerung erheben, wenn er sich auf für die Strafzumessung wesentliche neue Tatsachen beruft. Nur für diesen Fall gilt der Verweis in § 358 Abs 2 letzter Satz EO auf § 398 Abs 1 EO, wonach über den Widerspruch mündlich zu verhandeln ist.«

**Modell:** Ob eine frühere Äußerung zu einem gleichen Antrag ein ‚einvernommen‘ ist, sagt der Wortlaut nicht (offen); nach der Rechtsprechung ist der Widerspruch nur mit wesentlichen neuen Tatsachen zulässig (`widerspruchNach358`, `widerspruch358_beispiele`).

**Aus dem Wortlaut entschieden:** Anlässlich der Bewilligung ist nur eine Geldstrafe möglich, keine Haft (`strafe355`, `strafe355_bewilligung_nie_haft`): Nach § 355 Abs 1 Satz 1 ‚geschieht‘ die Exekution ‚dadurch, dass‘ eine Geldstrafe verhängt wird, die Haft nennt erst Satz 2 beim weiteren Zuwiderhandeln. Dass § 354 Abs 2 ‚nur‘ sagt und § 355 nicht, ändert daran nichts, weil Satz 1 das Mittel selbst festlegt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Diese sind … auszumessen‘ (§ 355 Abs 1 Satz 3):** Ob auch die erste Geldstrafe nach Satz 1 gemeint ist, sagt der Text nicht: `ausmessung355` gibt offen (`ausmessung355_beispiele`).
* **‚nach Eintritt der Vollstreckbarkeit‘ (§ 355 Abs 1 Satz 1) und ‚vor Rechtskraft‘ (§ 359 Abs 2 Satz 1):** Am selben Tag offen, weil die Stunde keine Eingabe ist (`strafpflicht355_beispiele`, `rueckzahlung359_beispiele`).
* **‚einvernommen‘ (§ 358 Abs 2 Satz 2):** Satz 1 verlangt nur Gelegenheit zu einer Äußerung, Satz 2 stellt auf die Einvernahme ab, die nach § 55 Abs 1 Satz 3 auch durch Abfordern schriftlicher Äußerungen geschehen kann. Ob eine ungenützte Gelegenheit genügt, bleibt offen (`widerspruch358_beispiele`).
* **‚Bei unrichtigen Angaben … Mutwillensstrafe‘ (§ 358 Abs 1 Satz 2):** Der Satz nennt keinen Mindestbetrag und verlangt kein Verschulden ausdrücklich; ob § 220 Abs 1 ZPO die Höhe begrenzt, ist wie bei § 63b eine Lesart als Eingabe (`mutwillensstrafe358_grenzen`).
* **‚§ 63a Abs. 2 ist sinngemäß anzuwenden‘ (§ 363 Satz 2):** Ob auch der Pauschalbetrag für die Kosten des Einspruchs sinngemäß gilt (etwa für den Widerspruch), sagt der Verweis nicht; `regel363` rechnet ihn nicht.
* **Fristende an einem freien Tag (§ 358 Abs 2 Satz 3 mit § 397 Abs 2):** Der Widerspruch ist eine Handlung im Verfahren; für seine Frist gilt über § 78 Abs 1 EO § 126 Abs 2 ZPO: Fällt das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, ist der nächste Werktag der letzte Tag (`widerspruchRechtzeitig358`, `erhoben358_feiertag`). Dass § 126 Abs 2 ZPO nach § 78 EO auch im Exekutionsverfahren anzuwenden ist, sagt OGH 3 Ob 60/84 (13. Juni 1984, im Volltext gelesen, `JJT_19840613_OGH0002_0030OB00060_8400000_000`) für die Rekursfrist; für den Widerspruch ist es eine Folgerung. `Widerspruch397` rechnet mit derselben Funktion.

## Befunde

* **§ 355 gegen § 354 (`gesamt355_mindestens_gesamt354`):** Für jeden Beginn ab dem Jahr 2000 ist die Gesamtdauer der Haft nach § 355 nicht kürzer als die nach § 354.
* **§ 358 Abs 1 Satz 2 gegen § 63b (`mutwillensstrafe358_wie_63b`):** Ab 100 Euro rechnen beide Mutwillensstrafen für alle Lesarten gleich; darunter lässt § 358 eine Strafe zu, § 63b nicht (`mutwillensstrafe358_grenzen`).
* **§ 359 Abs 1 mit § 32a KSchG (`hoechstbetrag359_mindestens`):** Für alle Umsätze liegt der Höchstbetrag nie unter 100 000 Euro.
* **§ 358 Abs 2 mit § 397 (`folge358_hemmt_nie`):** Der Widerspruch hemmt die Vollziehung nie, auch wenn er zusteht und rechtzeitig ist.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Befugnis = ‚besteht‘; ‚auf Antrag‘ = notwendige Bedingung (ohne Antrag ausgeschlossen); ‚sofern nicht‘, ‚falls er nicht‘ und ‚wenn nicht‘ sind hinreichend, der Gegenfall ist nicht geregelt; ‚darf … nicht übersteigen‘ und ‚bis zur Gesamtdauer‘ = Obergrenze (darüber ausgeschlossen). Bei `strafpflicht355`, `ausmessung355`, `wiederherstellung356`, `beigabe357`, `aeusserung358` und `beschluss359` heißt ‚besteht‘ Pflicht des Gerichts, bei `strafe355`, `sicherheit355` und `widerspruchNach358` Befugnis, bei `rueckzahlung359` und `ersatz363` Zahlungspflicht; bei `mutwillensstrafe358` heißt es nur, dass der Betrag im zulässigen Rahmen liegt.
* Tage, Anträge, Gericht, Art und Höhe der Strafe, frühere Hafttage, Inhalt der Beschlüsse, Übersendung, Vermerk, erhaltener Betrag und Nachteil sind Tatsachen; Verstoß gegen den Titel, Verschulden, widerstreitende Veränderung, Entstehung nach dem Titel, Gefahr im Verzug, notorische Äußerung, neue Tatsachen, unrichtige Angaben, zu Unrecht verhängt und mutwillig sind Wertungen.
* ‚zugleich‘ (§ 358 Abs 1 Satz 1) heißt am Tag des Antrags.
* ‚Gesamtdauer eines Jahres‘ zählt alle Haft nach § 355 wegen desselben Titels, gerechnet wie bei § 48 Abs 2 Satz 3.
* Bei der KSchG-Obergrenze gilt die Vorgabe von `KSchG.Strafbestimmungen` (der höhere der beiden Beträge).
* Unmögliche Eingaben ergeben none: Strafe ohne Ausmaß, mehr frühere Hafttage als ein Jahr, Sicherheit, Kosten oder Mutwillensstrafe von null Cent.

## Mutationstest

`tools/mutiere.py` mit `-j 2`, voller Lauf: 109 Mutanten, 86 gültig, 76 getötet, 10 überlebt, 23 ungültig. Die zehn Überlebenden sind vertauschte Argumente von `Zustaendigkeit5b.beide5b` (`strafpflicht355`, `wiederherstellung356`, `beigabe357`), `Wertung.und` (`strafpflichtNach355`, `wiederherstellungNach356` zweimal, `aeusserung358`, `folge358`) und `Wertung.oder` (`strafpflichtNach355`, `rueckzahlung359`): symmetrisch.

10 Handmutanten (Kopien unter `~/scratch/eo/tmp-B19/`) für `widerspruchNach358` und `regel363` (kein gültiger Werkzeug-Mutant), alle getötet; sie brechen auch `widerspruch358_beispiele`, das kein Werkzeug-Mutant bricht.

`strafe355_bewilligung_nie_haft` und `folge358_hemmt_nie`, die kein Werkzeug-Mutant bricht, brechen zwei Handmutanten (Kopien unter `~/scratch/eo/tmp-fix19/`): `strafe355` mit ‚nicht geregelt‘ bei Haft anlässlich der Bewilligung, `folge358` mit Hemmung, wenn der Widerspruch zusteht.

Nachlauf nach dem Review (22. Dezember 2026, `-j 2`, Verzeichnis `~/scratch/mut/eo/fix21/`, nur `widerspruchRechtzeitig358` und `erhoben358`): 8 Mutanten, 7 getötet. Der Überlebende vertauscht Ereignis und Tage in `tagesfristEnde` und ist gleichwertig (Summe). Ein Handmutant, der die Frist wieder mit `rechtzeitig54c` rechnet, ist getötet.

## Nicht modelliert

* @nicht-modelliert p355/abs2/satz4: Abs 3 ist aufgehoben (Art. II Z 4, BGBl. Nr. 120/1980); der Vermerk steht im Text der Fassung hinter Abs 2 Satz 3.
* @nicht-modelliert p359/abs2/satz3: Abs 3 ist aufgehoben (BGBl. I Nr. 59/2000); der Vermerk steht im Text der Fassung hinter Abs 2 Satz 2.
* Die Sicherheitsleistung nach § 398 Abs 2, der Rekurs, die Impugnationsklage (§ 36), die Rechte Dritter gegen eine Ermächtigung (§ 37) und wer als Vollstreckungsorgan einschreitet (§ 24).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 355, 356, 357, 358, 359, 363 EO, OGH RS0085147, RS0013516, RS0131659 | `strafpflicht355_sichten`, `gesamt355_mindestens_gesamt354`, `mutwillensstrafe358_wie_63b`, `hoechstbetrag359_mindestens`, `strafe355_bewilligung_nie_haft`, `folge358_hemmt_nie`

namespace AustrianLawLean.EO.Unterlassung355

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b Gerichte)
open AustrianLawLean.EO.Vollzug16 (alsWertung18 unter18)
open AustrianLawLean.EO.Aufschiebung42 (ausschlussUeber44)
open AustrianLawLean.EO.Mitwirkung27a (zuvor27a)
open AustrianLawLean.EO.Bewilligung63 (LesartHoechstbetrag63b festsetzung63a freieUeberzeugungBeide63a exekutionBeide63a)
open AustrianLawLean.EO.Handlung353 (Handlung353 Strafe354 Dauer354 wegNach353 vollstreckbarNach353 verfuegungTage361 geldstrafe359 Zeitpunkt353 vorauszahlung353)

/-! ## Strafen wegen Zuwiderhandelns (§ 355 Abs 1) -/

/-- Ein behauptetes Zuwiderhandeln gegen den Titel auf Unterlassung oder Duldung. -/
structure Zuwiderhandeln355 where
  /-- Der Tag des Verhaltens. -/
  tag : KalenderTag
  /-- Das Verhalten verstößt gegen das Gebot des Titels (Wertung). -/
  gegenTitel : Wertung
  /-- Der Verpflichtete hat zumindest fahrlässig gehandelt (Wertung; nur nach der Rechtsprechung von Bedeutung). -/
  verschulden : Wertung
  /-- Wegen eines Zuwiderhandelns an demselben Tag wurde schon eine Strafe verhängt. -/
  amSelbenTagBestraft : Bool
  deriving DecidableEq, Repr

/-- **§ 355 Abs 1 Satz 1 und 2 (je Sicht):** Hat das Gericht wegen dieses Zuwiderhandelns eine Strafe zu verhängen? ‚auf Antrag‘: ohne Antrag ‚ausgeschlossen‘. Berufen ist das Exekutionsgericht (Gericht des Vollzugs; ebenso OGH RS0000138); zu einem anderen Gericht sagt Abs 1 nichts. Nach dem **Wortlaut** ‚wegen eines jeden Zuwiderhandelns nach Eintritt der Vollstreckbarkeit des Exekutionstitels‘: ein Verstoß an einem Tag nach dem Eintritt (am selben Tag ‚offen‘, weil die Stunde keine Eingabe ist): ‚besteht‘; sonst sagt Abs 1 nichts. Nach der **Rechtsprechung** ist außerdem Verschulden nötig (OGH RS0085147), und wegen aller Zuwiderhandlungen an einem Tag kann ‚nur eine Strafe verhängt werden‘ (OGH RS0013516): sonst ‚ausgeschlossen‘. Welche Strafe, rechnet `strafe355`.
    * @key p355/abs1/satz1
    * @key p355/abs1/satz2 -/
def strafpflichtNach355 (s : Sicht5b) (g : Gerichte) (bei : Nat) (antrag : Bool) (vollstreckbarSeit : Option KalenderTag) (z : Zuwiderhandeln355) : Ausgang :=
  if !antrag then .ausgeschlossen
  else if bei ≠ g.vollzug then .nichtGeregelt
  else
    let tatbestand := folgeWenn (Wertung.und z.gegenTitel (zuvor27a vollstreckbarSeit z.tag))
    match s with
    | .wortlaut => tatbestand
    | .rechtsprechung => ausschlussUeber44 (Wertung.oder (Wertung.nicht z.verschulden) (Wertung.ofBool z.amSelbenTagBestraft)) tatbestand

/-- **§ 355 Abs 1 Satz 1 und 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst ‚offen‘.
    * @key p355/abs1/satz1
    * @key p355/abs1/satz2 -/
def strafpflicht355 (g : Gerichte) (bei : Nat) (antrag : Bool) (vollstreckbarSeit : Option KalenderTag) (z : Zuwiderhandeln355) : Ausgang :=
  beide5b (strafpflichtNach355 .wortlaut g bei antrag vollstreckbarSeit z) (strafpflichtNach355 .rechtsprechung g bei antrag vollstreckbarSeit z)

/-- Der Anlass der Strafe. -/
inductive Anlass355 where
  /-- Anlässlich der Bewilligung der Exekution (Satz 1). -/
  | bewilligung
  /-- Wegen eines weiteren Zuwiderhandelns (Satz 2). -/
  | weiteres
  deriving DecidableEq, Repr

/-- **§ 355 Abs 1 Satz 2 (‚Haft bis zur Gesamtdauer eines Jahres‘):** Wie viele Tage darf eine Haft höchstens noch dauern, die an diesem Tag beginnt, wenn der Verpflichtete wegen dieses Titels nach § 355 schon so viele Tage angehalten wurde? Ein Jahr ab dem Beginn (`Datum.plusJahre`) abzüglich der früheren Tage, wie bei § 48 Abs 2 Satz 3; mehr frühere Tage als ein Jahr: none. Die Grenze je Strafverfügung (§ 361) kommt in `strafe355` und `Haft360.hoechstTage361` dazu.
    * @key p355/abs1/satz2 -/
def gesamt355 (beginn : KalenderTag) (fruehereTage : Nat) : Option Nat :=
  let jahr := (Datum.plusJahre beginn.val 1).toTag - beginn.val.toTag
  if jahr < fruehereTage then none else some (jahr - fruehereTage)

/-- **§ 355 Abs 1 Satz 1 und 2 mit § 359 Abs 1 und § 361 Satz 1:** Kann auf Grund eines Antrags diese Strafe verhängt werden (Befugnis nach Art und Obergrenze; das Ausmaß im Einzelfall ist Ermessen)? Eine Geldstrafe bei jedem Anlass bis zum Höchstbetrag (Eingabe, `hoechstbetrag359`), darüber ‚ausgeschlossen‘. Eine Haft über zwei Monate in einer Strafverfügung (`Handlung353.verfuegungTage361`) oder über den Rest der Gesamtdauer eines Jahres (`gesamt355`) ist ‚ausgeschlossen‘, innerhalb dieser Grenzen ‚besteht‘ sie wegen eines weiteren Zuwiderhandelns. Anlässlich der Bewilligung ist jede Haft ‚ausgeschlossen‘: Die Exekution ‚geschieht dadurch, dass‘ eine Geldstrafe verhängt wird (Satz 1), Haft nennt erst Satz 2. Ob der Sachverhalt bewiesen ist, prüft `Haft360.verhaengungNach361`. Eine Strafe ohne Ausmaß oder mehr frühere Hafttage als ein Jahr: none.
    * @key p355/abs1/satz1
    * @key p355/abs1/satz2
    * @key p359/abs1 -/
def strafe355 (a : Anlass355) (hoechstCent : Nat) (s : Strafe354) (beginn : KalenderTag) (fruehereTage : Nat) : Option Ausgang :=
  match s with
  | .geldstrafe c =>
    (geldstrafe359 hoechstCent [c]).map fun x => if x = .ausgeschlossen then .ausgeschlossen else .besteht
  | .haft d =>
    if s.moeglich then
      (gesamt355 beginn fruehereTage).map fun rest =>
        match a with
        | .bewilligung => .ausgeschlossen
        | .weiteres => if min rest (verfuegungTage361 beginn) < d.tageAb beginn then .ausgeschlossen else .besteht
    else none

/-- Umstände, die für das Ausmaß der Strafe in Betracht kommen (§ 355 Abs 1 Satz 3). -/
inductive Umstand355 where
  /-- Die Art des Zuwiderhandelns. -/
  | art
  /-- Die Schwere des Zuwiderhandelns. -/
  | schwere
  /-- Die wirtschaftliche Leistungsfähigkeit des Verpflichteten. -/
  | leistungsfaehigkeit
  /-- Das Ausmaß der Beteiligung an der Zuwiderhandlung. -/
  | beteiligung
  /-- Dass mehrfach zuwidergehandelt wurde. -/
  | mehrfach
  /-- Ein anderer Umstand. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 355 Abs 1 Satz 3 (je Sicht):** Ist dieser Umstand bei der Ausmessung der Strafe zu berücksichtigen? Art, Schwere, wirtschaftliche Leistungsfähigkeit und Beteiligung bei einem weiteren Zuwiderhandeln: ‚besteht‘. ‚Diese sind … auszumessen‘ folgt auf Satz 2; ob es auch die erste Geldstrafe nach Satz 1 meint, sagt der Text nicht: ‚offen‘. Mehrfaches Zuwiderhandeln nennt der **Wortlaut** nicht; nach der **Rechtsprechung** ist es ‚bei der Bemessung der Strafe zu berücksichtigen‘ (OGH RS0030819). Zu anderen Umständen sagt Satz 3 nichts.
    * @key p355/abs1/satz3 -/
def ausmessung355 (s : Sicht5b) (a : Anlass355) (u : Umstand355) : Ausgang :=
  match u with
  | .mehrfach => if s = .rechtsprechung then .besteht else .nichtGeregelt
  | .anderer => .nichtGeregelt
  | _ => if a = .weiteres then .besteht else .offen

/-- **§ 355 Abs 1 Satz 4:** Entspricht ein Beschluss dem Satz 4? Wird eine Geldstrafe oder Haft verhängt, muss er auch die Gründe anführen, die für die Höhe der Strafe maßgeblich sind; ein Beschluss ohne Strafe (none) braucht sie nicht.
    * @key p355/abs1/satz4 -/
def begruendet355 (strafe : Option Strafe354) (gruendeZurHoehe : Bool) : Wertung :=
  Wertung.ofBool (strafe.isNone || gruendeZurHoehe)

/-! ## Sicherheit (§ 355 Abs 2) -/

/-- **§ 355 Abs 2 Satz 1:** Kann das Gericht dem Verpflichteten eine Sicherheit auftragen (Befugnis)? ‚Auf Antrag‘: ohne Antrag ‚ausgeschlossen‘. ‚kann … vom Exekutionsgericht‘ für den ‚durch ferneres Zuwiderhandeln entstehenden Schaden‘: ‚besteht‘; für schon entstandenen Schaden und zu einem anderen Gericht sagt Satz 1 nichts.
    * @key p355/abs2/satz1 -/
def sicherheit355 (g : Gerichte) (bei : Nat) (antrag : Bool) (fuerKuenftigenSchaden : Bool) : Ausgang :=
  if !antrag then .ausgeschlossen
  else if bei = g.vollzug && fuerKuenftigenSchaden then .besteht
  else .nichtGeregelt

/-- Der Beschluss über die Sicherheit: was er bestimmt (§ 355 Abs 2 Satz 2). -/
structure Sicherheit355 where
  /-- Die Höhe in Cent; none: nicht bestimmt. -/
  hoeheCent : Option Nat
  /-- Die Art der Sicherheit ist bestimmt. -/
  artBestimmt : Bool
  /-- Die Zeit ist bestimmt, für welche die Sicherheit zu haften hat. -/
  haftungszeitBestimmt : Bool
  deriving DecidableEq, Repr

/-- **§ 355 Abs 2 Satz 2:** Bestimmt der Beschluss alles Nötige: Höhe, Art und Haftungszeit? Eine Höhe von null Cent ist keine Sicherheit (none).
    * @key p355/abs2/satz2 -/
def bestimmt355 (b : Sicherheit355) : Option Wertung :=
  if b.hoeheCent = some 0 then none
  else some (Wertung.ofBool (b.hoeheCent.isSome && b.artBestimmt && b.haftungszeitBestimmt))

/-- **§ 355 Abs 2 Satz 3 mit § 353 Abs 2 (je Sicht):** Kann auf Grund des Beschlusses über die Sicherheit in das Vermögen des Verpflichteten vollstreckt werden? Es gelten ‚die Bestimmungen des § 353 Abs. 2‘: Ein Beschluss, der die Sicherheit aufträgt (Tatsache; ob er alles Nötige bestimmt, prüft `bestimmt355`), wie ein stattgebender Beschluss über die Vorauszahlung (`Handlung353.vollstreckbarNach353`, mit der Sicht zur Aufschiebung).
    * @key p355/abs2/satz3 -/
def vollstreckbarSicherheit355 (s : Sicht5b) (aufgetragen exekutionAufgeschoben : Bool) : Ausgang :=
  vollstreckbarNach353 s aufgetragen exekutionAufgeschoben

/-! ## Wiederherstellung und Widerstand (§§ 356 und 357) -/

/-- Eine Veränderung, deren Beseitigung der Gläubiger verlangt (§ 356 Abs 1; Wertungen). -/
structure Veraenderung356 where
  /-- Fall des § 355: ein tauglicher Titel auf Unterlassung oder Duldung gegen den Verpflichteten. -/
  titelNach355 : Wertung
  /-- Das Verhalten des Verpflichteten hat eine Veränderung herbeigeführt, die dem Recht des betreibenden Gläubigers widerstreitet. -/
  widerstreitend : Wertung
  /-- Die Veränderung ist erst nach dem Titel entstanden (nur nach der Rechtsprechung von Bedeutung). -/
  nachDemTitel : Wertung
  /-- Einordnung der Handlung, die den früheren Zustand wiederherstellt (nur nach der Rechtsprechung von Bedeutung). -/
  wiederherstellung : Handlung353
  deriving DecidableEq, Repr

/-- **§ 356 Abs 1 (je Sicht):** Hat das Exekutionsgericht den Gläubiger zu ermächtigen, den früheren Zustand wiederherstellen zu lassen? ‚auf Antrag‘: ohne Antrag ‚ausgeschlossen‘; zu einem anderen Gericht sagt Abs 1 nichts. Nach dem **Wortlaut**, wenn ‚im Falle des § 355‘ durch das Verhalten des Verpflichteten eine widerstreitende Veränderung herbeigeführt wurde. Nach der **Rechtsprechung** fehlt ohne tauglichen Titel die Grundlage (OGH RS0004551), und § 356 gilt ‚nur für Störungen‘, die erst nach dem Erkenntnisverfahren entstanden sind (OGH RS0004511): sonst ‚ausgeschlossen‘; er gilt, ‚wenn dies durch eine vertretbare Handlung zu erwirken ist‘ (OGH RS0004663), sonst sagt die Rechtsprechung nichts. Ein gleichzeitiger Antrag nach § 355 ist nicht nötig (OGH RS0133628) und deshalb keine Eingabe.
    * @key p356/abs1 -/
def wiederherstellungNach356 (s : Sicht5b) (g : Gerichte) (bei : Nat) (antrag : Bool) (v : Veraenderung356) : Ausgang :=
  if !antrag then .ausgeschlossen
  else if bei ≠ g.vollzug then .nichtGeregelt
  else match s with
    | .wortlaut => folgeWenn (Wertung.und v.titelNach355 v.widerstreitend)
    | .rechtsprechung =>
      ausschlussUeber44 (Wertung.nicht (Wertung.und v.titelNach355 v.nachDemTitel))
        (folgeWenn (Wertung.und v.widerstreitend (alsWertung18 (wegNach353 .wortlaut v.wiederherstellung .ersatzvornahme))))

/-- **§ 356 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst ‚offen‘.
    * @key p356/abs1 -/
def wiederherstellung356 (g : Gerichte) (bei : Nat) (antrag : Bool) (v : Veraenderung356) : Ausgang :=
  beide5b (wiederherstellungNach356 .wortlaut g bei antrag v) (wiederherstellungNach356 .rechtsprechung g bei antrag v)

/-- **§ 356 Abs 2:** Kann wegen der Kosten der Wiederherstellung in das Vermögen des Verpflichteten vollstreckt werden? Auf Grund des Beschlusses, der sie bestimmt (Betrag in Cent): ‚besteht‘; ohne Beschluss (none) sagt Abs 2 nichts. Kosten von null Cent: none.
    * @key p356/abs2 -/
def kostenVollstreckbar356 (bestimmteKostenCent : Option Nat) : Option Ausgang :=
  match bestimmteKostenCent with
  | some 0 => none
  | some _ => some .besteht
  | none => some .nichtGeregelt

/-- Worauf sich die Handlung stützt, gegen die der Verpflichtete Widerstand leistet. -/
inductive Grundlage357 where
  /-- Eine Ermächtigung nach § 356 Abs 1. -/
  | ermaechtigung356
  /-- Eine Ermächtigung zur Ersatzvornahme nach § 353 Abs 1. -/
  | ermaechtigung353
  /-- Keine Ermächtigung. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 356 mit § 353 Abs 2 Satz 1:** Kann der Gläubiger die Vorauszahlung der Kosten verlangen? Bei der Ersatzvornahme nach § 353 (`Handlung353.vorauszahlung353`); für die Wiederherstellung nach § 356 sieht das Gesetz keine vor (OGH RS0004772; Abs 2 nennt nur den Beschluss, der die Kosten ‚bestimmt‘): ‚nicht geregelt‘.
    * @key p356/abs2 -/
def vorauszahlung356 (g : Grundlage357) (z : Zeitpunkt353) (schonEntstanden : Bool) : Ausgang :=
  if g = .ermaechtigung353 then vorauszahlung353 z schonEntstanden else .nichtGeregelt

/-- Wie sich der Verpflichtete der Handlung widersetzt: **eine** Einordnung. -/
inductive Widerstand357 where
  /-- Mit Gewalt oder durch sonstiges Hindern der begonnenen Arbeit. -/
  | taetlich
  /-- Er verbietet die Vornahme oder verwehrt den Zutritt, ohne Gewalt. -/
  | verbot
  /-- Er hat noch keinen Widerstand geleistet; Widerstand ist zu befürchten. -/
  | zuBefuerchten
  /-- Kein Widerstand, auch nicht zu befürchten. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 357 (Widerstand, je Sicht):** Liegt der Widerstand vor, den § 357 verlangt? Nach dem **Wortlaut** (‚Leistet der Verpflichtete … Widerstand‘) bei tätlichem Widerstand; ob ein bloßes Verbot genügt, sagt das Wort nicht (‚offen‘); befürchteter Widerstand ist nicht geleistet. Nach der **Rechtsprechung** genügen Verbot und verwehrter Zutritt (OGH RS0004660) und auch, dass Widerstand ‚zu befürchten ist‘ (OGH RS0004670).
    * @key p357/t1 -/
def widerstandNach357 (s : Sicht5b) (w : Widerstand357) : Wertung :=
  match w, s with
  | .taetlich, _ => .ja
  | .verbot, .wortlaut => .offen
  | .verbot, .rechtsprechung => .ja
  | .zuBefuerchten, .wortlaut => .nein
  | .zuBefuerchten, .rechtsprechung => .ja
  | .keiner, _ => .nein

/-- **§ 357 (je Sicht):** Ist dem Gläubiger ein Vollstreckungsorgan beizugeben? ‚auf Antrag‘: ohne Antrag ‚ausgeschlossen‘. Bei Widerstand (`widerstandNach357`) gegen eine Handlung nach § 356 Abs 1: ‚besteht‘. Bei einer Ersatzvornahme nach § 353 sagt der **Wortlaut** nichts; die **Rechtsprechung** wendet § 357 dort entsprechend an (OGH RS0004628, RS0000994, RS0004734, RS0004781; anders noch RS0004509 und RS0004518). Ohne Ermächtigung fehlt nach der Rechtsprechung ‚die wesentliche Voraussetzung‘ (OGH RS0004509): ‚ausgeschlossen‘; der Wortlaut sagt dazu nichts.
    * @key p357/t1 -/
def beigabeNach357 (s : Sicht5b) (g : Grundlage357) (w : Widerstand357) (antrag : Bool) : Ausgang :=
  if !antrag then .ausgeschlossen
  else match g, s with
    | .ermaechtigung356, _ => folgeWenn (widerstandNach357 s w)
    | .ermaechtigung353, .rechtsprechung => folgeWenn (widerstandNach357 s w)
    | .keine, .rechtsprechung => .ausgeschlossen
    | _, .wortlaut => .nichtGeregelt

/-- **§ 357 (beide Sichten):** gleich, dann dieser Ausgang; sonst ‚offen‘.
    * @key p357/t1 -/
def beigabe357 (g : Grundlage357) (w : Widerstand357) (antrag : Bool) : Ausgang :=
  beide5b (beigabeNach357 .wortlaut g w antrag) (beigabeNach357 .rechtsprechung g w antrag)

/-! ## Strafantrag, Äußerung und Widerspruch (§ 358) -/

/-- **§ 358 Abs 1 Satz 1:** Hat der Gläubiger den Antrag auf Bewilligung oder den Strafantrag ordnungsgemäß übersandt? ‚zugleich dem Verpflichteten direkt‘: am Tag des Antrags (ein anderer Tag ist nicht ‚zugleich‘) und unmittelbar; ‚auf dem dem Gericht überreichten Stück … zu vermerken‘. Welche Folge ein Verstoß hat, sagt Satz 1 nicht.
    * @key p358/abs1/satz1 -/
def uebersandt358 (antrag : KalenderTag) (uebersendung : Option KalenderTag) (direkt vermerkt : Bool) : Wertung :=
  Wertung.ofBool (uebersendung = some antrag && direkt && vermerkt)

/-- **§ 358 Abs 1 Satz 2 (eine Lesart):** Ist bei diesen Angaben eine Mutwillensstrafe in dieser Höhe (Cent) mit Satz 2 verträglich? ‚Bei unrichtigen Angaben hat das Gericht … aufzuerlegen‘ (Pflicht); die Höhe ist ‚mit Rücksicht auf die besonderen Umstände des Einzelfalls‘ zu bemessen (Ermessen). Anders als § 63b nennt Satz 2 keinen Mindestbetrag. Ob über § 78 EO der Höchstbetrag des § 220 Abs 1 ZPO gilt, sagt er nicht (dieselbe Lesart wie bei § 63b). Richtige Angaben: ‚nicht geregelt‘. Null Cent: none.
    * @key p358/abs1/satz2 -/
def mutwillensstrafe358 (l : LesartHoechstbetrag63b) (unrichtigeAngaben : Wertung) (betragCent : Nat) : Option Ausgang :=
  if betragCent = 0 then none
  else match unrichtigeAngaben with
    | .nein => some .nichtGeregelt
    | .offen => some .offen
    | .ja => some (match l with
      | .ohneHoechstbetrag => .besteht
      | .wie220ZPO => ZPO.Strafen220.mutwillensstrafeZulaessig betragCent)

/-- **§ 358 Abs 2 Satz 1:** Hat das Gericht dem Verpflichteten vor der Verhängung dieser Strafe Gelegenheit zu einer Äußerung zu den Strafzumessungsgründen zu geben? ‚vor der Verhängung von Geldstrafen‘, sofern nicht Gefahr im Verzug ist und nicht schon eine Äußerung zu einem im Wesentlichen gleichen Antrag notorisch ist (Wertungen): ‚besteht‘. Sonst besteht nach Satz 1 keine Pflicht, verboten ist die Anhörung nicht: ‚nicht geregelt‘; ebenso bei Haft (dort § 361).
    * @key p358/abs2/satz1 -/
def aeusserung358 (s : Strafe354) (gefahrImVerzug aeusserungNotorisch : Wertung) : Ausgang :=
  match s with
  | .haft _ => .nichtGeregelt
  | .geldstrafe _ => folgeWenn (Wertung.und (Wertung.nicht gefahrImVerzug) (Wertung.nicht aeusserungNotorisch))

/-- Wie der Verpflichtete vor der Beschlussfassung zur Strafhöhe gehört wurde: **eine** Einordnung. -/
inductive Gehoer358 where
  /-- Er wurde einvernommen (mündlich oder durch eine abgegebene schriftliche Äußerung). -/
  | einvernommen
  /-- Er hatte Gelegenheit zu einer Äußerung und nützte sie nicht. -/
  | ungenuetzt
  /-- Er wurde nicht gehört, weil eine Äußerung zu einem im Wesentlichen gleichen Antrag notorisch ist; ob er sich jetzt auf wesentliche neue Tatsachen beruft (Wertung). -/
  | notorisch (neueTatsachen : Wertung)
  /-- Er wurde aus einem anderen Grund nicht gehört. -/
  | nichtGehoert
  deriving DecidableEq, Repr

/-- Wogegen sich der Widerspruch richtet. -/
inductive Angriff358 where
  /-- Gegen die Höhe der Strafe. -/
  | hoehe
  /-- Gegen die Verhängung dem Grunde nach (etwa: kein Zuwiderhandeln). -/
  | grund
  deriving DecidableEq, Repr

/-- **§ 358 Abs 2 Satz 2 (je Sicht):** Kann der Verpflichtete Widerspruch erheben (Befugnis)? ‚Gegen die Höhe einer Strafe‘; gegen den Grund sagt Satz 2 nichts (dafür Rekurs oder Impugnationsklage, OGH RS0123123). ‚falls er nicht bereits vor der Beschlussfassung einvernommen wurde‘ ist hinreichend: nicht gehört ‚besteht‘, einvernommen ‚nicht geregelt‘. Ob eine ungenützte Gelegenheit ein ‚einvernommen‘ ist (§ 55 Abs 1 Satz 3: ‚durch das Abfordern schriftlicher Äußerungen‘), sagt Satz 2 nicht: ‚offen‘. Ob eine notorische frühere Äußerung genügt, sagt der **Wortlaut** nicht (‚offen‘); nach der **Rechtsprechung** ist der Widerspruch dann ‚nur … zulässig‘, wenn sich der Verpflichtete auf wesentliche neue Tatsachen beruft (OGH RS0131659): ohne sie ‚ausgeschlossen‘.
    * @key p358/abs2/satz2 -/
def widerspruchNach358 (s : Sicht5b) (a : Angriff358) (g : Gehoer358) : Ausgang :=
  match a, g with
  | .grund, _ => .nichtGeregelt
  | .hoehe, .einvernommen => .nichtGeregelt
  | .hoehe, .ungenuetzt => .offen
  | .hoehe, .nichtGehoert => .besteht
  | .hoehe, .notorisch neu => match s with
    | .wortlaut => .offen
    | .rechtsprechung => ausschlussUeber44 (Wertung.nicht neu) .besteht

/-- **§ 358 Abs 2 Satz 3 mit § 397 Abs 2:** Ist der Widerspruch rechtzeitig? Vierzehn Tage nach der Zustellung, der Tag der Zustellung zählt nicht mit; ein Ende an einem freien Tag verschiebt sich auf den nächsten Werktag (§ 126 Abs 2 ZPO, `tagesfristEnde`). Vor der Zustellung offen. Dieselbe Funktion rechnet die Frist in `Widerspruch397.rechtzeitig397`.
    * @key p358/abs2/satz3 -/
def widerspruchRechtzeitig358 (k : Fristkalender) (zustellung einbringung : KalenderTag) : Wertung :=
  if einbringung.val.toTag < zustellung.val.toTag then .offen
  else Wertung.ofBool (decide (einbringung.val.toTag ≤ ZPO.Bevollmaechtigte34.tagesfristEnde k zustellung.val.toTag 14))

/-- **§ 358 Abs 2 Satz 3 mit § 397 Abs 2:** Ist der Widerspruch fristgerecht beim richtigen Gericht erhoben? ‚Der Widerspruch muss innerhalb vierzehn Tagen nach Zustellung des Beschlusses‘ bei dem Gericht erhoben werden, bei dem der Antrag angebracht wurde; beides ist nötig. Die Frist rechnet `widerspruchRechtzeitig358`.
    * @key p358/abs2/satz3 -/
def erhoben358 (k : Fristkalender) (zustellung einbringung : KalenderTag) (gerichtDesAntrags bei : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool (bei = gerichtDesAntrags)) (widerspruchRechtzeitig358 k zustellung einbringung)

/-- Was auf einen Widerspruch folgen kann (§§ 397 und 398). -/
inductive Folge358 where
  /-- Die Vollziehung wird gehemmt. -/
  | hemmung
  /-- Über den Widerspruch wird mündlich verhandelt und durch Beschluss entschieden. -/
  | verhandlung
  deriving DecidableEq, Repr

/-- **§ 358 Abs 2 Satz 3 mit § 397 Abs 3 und § 398 Abs 1:** Tritt die Folge ein, wenn der Widerspruch nach Satz 2 zusteht (Ausgang) und ordnungsgemäß erhoben ist (`erhoben358`)? Mündliche Verhandlung und Beschluss: ‚besteht‘ (bei notorischer Äußerung nur mit neuen Tatsachen, OGH RS0131659). Die Vollziehung wird durch die Erhebung nicht gehemmt: ‚ausgeschlossen‘, gleich ob der Widerspruch zusteht.
    * @key p358/abs2/satz3 -/
def folge358 (f : Folge358) (widerspruch : Ausgang) (erhoben : Wertung) : Ausgang :=
  match f with
  | .hemmung => .ausgeschlossen
  | .verhandlung => folgeWenn (Wertung.und (alsWertung18 widerspruch) erhoben)

/-! ## Höchstbetrag und Rückzahlung (§ 359) -/

/-- **§ 359 Abs 1 mit § 32a Abs 2 KSchG:** Der Höchstbetrag der Geldstrafen je Antrag in Cent: 100 000 Euro. In den Fällen des § 32a Abs 1 KSchG und bei einem Verfahren zur Verhängung von Sanktionen nach Art 21 der Verordnung (EU) 2017/2394 der höhere Betrag nach `KSchG.Strafbestimmungen.obergrenze32aCent` (4 % des Jahresumsatzes, ohne Angaben zwei Millionen Euro). Ob die Geldstrafen eines Antrags ihn einhalten, rechnet `Handlung353.geldstrafe359`.
    * @key p359/abs1 -/
def hoechstbetrag359 (fall32a sanktionsverfahren : Bool) (jahresumsatzCent : Option Nat) : Nat :=
  (KSchG.Strafbestimmungen.obergrenze32aCent fall32a sanktionsverfahren jahresumsatzCent 10000000).getD 10000000

/-- **§ 359 Abs 2 Satz 1:** Ist der erhaltene Betrag dem Verpflichteten zurückzuzahlen? Wenn die Geldstrafe zu Unrecht verhängt wurde (Wertung) **oder** der Antrag vor Rechtskraft des Strafbeschlusses zurückgezogen wird (Tag; none: nicht zurückgezogen): ‚besteht‘. Ist der Beschluss noch nicht rechtskräftig (none), ist jede Rückziehung früher; am Tag der Rechtskraft ‚offen‘. Ohne erhaltenen Betrag ist nichts zurückzuzahlen: ‚nicht geregelt‘.
    * @key p359/abs2/satz1 -/
def rueckzahlung359 (erhaltenCent : Nat) (zuUnrecht : Wertung) (rueckziehung rechtskraft : Option KalenderTag) : Ausgang :=
  if erhaltenCent = 0 then .nichtGeregelt
  else
    let vorRechtskraft := match rechtskraft with
      | none => Wertung.ofBool rueckziehung.isSome
      | some r => zuvor27a rueckziehung r
    folgeWenn (Wertung.oder zuUnrecht vorRechtskraft)

/-- **§ 359 Abs 2 Satz 2:** Hat dieses Gericht über die Rückzahlungspflicht durch Beschluss zu entscheiden? ‚auf Antrag des Verpflichteten‘: ohne Antrag ‚ausgeschlossen‘; mit Antrag das Exekutionsgericht: ‚besteht‘, gleich wie es entscheidet. Zu einem anderen Gericht sagt Satz 2 nichts.
    * @key p359/abs2/satz2 -/
def beschluss359 (g : Gerichte) (bei : Nat) (antragDesVerpflichteten : Bool) : Ausgang :=
  if !antragDesVerpflichteten then .ausgeschlossen
  else if bei = g.vollzug then .besteht
  else .nichtGeregelt

/-! ## Schadenersatz bei Mutwilligkeit (§ 363) -/

/-- **§ 363 Satz 1:** Hat der betreibende Gläubiger dem Verpflichteten die Vermögensnachteile zu ersetzen? Wenn eine Strafe verhängt wurde, er sie mutwillig erwirkt hat (Wertung) und dadurch ein Nachteil (Cent) verursacht wurde: ‚besteht‘; sonst sagt Satz 1 nichts (Ersatz nach anderen Bestimmungen bleibt möglich).
    * @key p363/t1/satz1 -/
def ersatz363 (strafeVerhaengt : Bool) (mutwillig : Wertung) (nachteilCent : Nat) : Ausgang :=
  if strafeVerhaengt && nachteilCent ≠ 0 then folgeWenn mutwillig else .nichtGeregelt

/-- Was § 63a Abs 2 anordnet und § 363 Satz 2 übernimmt. -/
inductive Regel363 where
  /-- Das Exekutionsgericht setzt auf Antrag des Verpflichteten die Höhe des Ersatzes fest (§ 63a Abs 2 Satz 1). -/
  | festsetzung (antrag : Bool)
  /-- Dabei nach freier Überzeugung; ob der Beweis der Höhe unzumutbar ist (Wertung). -/
  | freieUeberzeugung (beweisUnzumutbar : Wertung)
  /-- Exekution auf das Vermögen des betreibenden Gläubigers auf Grund des Beschlusses; ob er rechtskräftig ist (§ 63a Abs 2 Satz 3). -/
  | exekution (rechtskraeftig : Bool)
  deriving DecidableEq, Repr

/-- **§ 363 Satz 2 mit § 63a Abs 2:** Gilt die Regel des § 63a Abs 2 für den Ersatz nach Satz 1 (Ausgang, etwa `ersatz363`)? Festsetzung und freie Überzeugung wie dort (`Bewilligung63.festsetzung63a`, `Bewilligung63.freieUeberzeugungBeide63a`); Exekution, wenn der Ersatz besteht, wie `Bewilligung63.exekutionBeide63a`.
    * @key p363/t1/satz2 -/
def regel363 (r : Regel363) (ersatz : Ausgang) : Ausgang :=
  match r with
  | .festsetzung antrag => festsetzung63a antrag ersatz
  | .freieUeberzeugung u => freieUeberzeugungBeide63a ersatz u
  | .exekution rk => unter18 (alsWertung18 ersatz) (exekutionBeide63a rk)

/-! ## Sätze -/

/-- Ein Verstoß am 9. 12. 2026, verschuldet, ohne frühere Strafe für diesen Tag (Muster für Beispiele). -/
def musterVerstoss355 : Zuwiderhandeln355 := ⟨kt 2026 12 9, .ja, .ja, false⟩

/-- **§ 355 Abs 1 (Beispiele, Sichten):** Titel vollstreckbar seit 8. 12. 2026: Der Verstoß am 9. 12. ist auf Antrag vom Exekutionsgericht zu bestrafen; ohne Antrag nicht; beim anderen Gericht, vor der Vollstreckbarkeit oder ohne vollstreckbaren Titel sagt Abs 1 nichts; am Tag des Eintritts selbst ist es offen. -/
theorem strafpflicht355_beispiele :
    strafpflicht355 ⟨1, 2⟩ 2 true (some (kt 2026 12 8)) musterVerstoss355 = .besteht ∧
    strafpflicht355 ⟨1, 2⟩ 2 false (some (kt 2026 12 8)) musterVerstoss355 = .ausgeschlossen ∧
    strafpflicht355 ⟨1, 2⟩ 1 true (some (kt 2026 12 8)) musterVerstoss355 = .nichtGeregelt ∧
    strafpflicht355 ⟨1, 2⟩ 2 true (some (kt 2026 12 9)) musterVerstoss355 = .offen ∧
    strafpflicht355 ⟨1, 2⟩ 2 true (some (kt 2026 12 10)) musterVerstoss355 = .nichtGeregelt ∧
    strafpflicht355 ⟨1, 2⟩ 2 true none musterVerstoss355 = .nichtGeregelt ∧
    strafpflicht355 ⟨1, 2⟩ 2 true (some (kt 2026 12 8)) { musterVerstoss355 with gegenTitel := .nein } = .nichtGeregelt := by decide

/-- **§ 355 Abs 1 mit OGH RS0085147 und RS0013516 (Sichten):** Ohne jedes Verschulden und bei einem zweiten Verstoß am selben, schon bestraften Tag ist nach dem Wortlaut (‚eines jeden Zuwiderhandelns‘) zu strafen, nach der Rechtsprechung nicht. -/
theorem strafpflicht355_sichten :
    strafpflichtNach355 .wortlaut ⟨1, 1⟩ 1 true (some (kt 2026 12 8)) { musterVerstoss355 with verschulden := .nein } = .besteht ∧
    strafpflichtNach355 .rechtsprechung ⟨1, 1⟩ 1 true (some (kt 2026 12 8)) { musterVerstoss355 with verschulden := .nein } = .ausgeschlossen ∧
    strafpflichtNach355 .rechtsprechung ⟨1, 1⟩ 1 true (some (kt 2026 12 8)) { musterVerstoss355 with verschulden := .offen } = .offen ∧
    strafpflichtNach355 .wortlaut ⟨1, 1⟩ 1 true (some (kt 2026 12 8)) { musterVerstoss355 with amSelbenTagBestraft := true } = .besteht ∧
    strafpflichtNach355 .rechtsprechung ⟨1, 1⟩ 1 true (some (kt 2026 12 8)) { musterVerstoss355 with amSelbenTagBestraft := true } = .ausgeschlossen ∧
    strafpflicht355 ⟨1, 1⟩ 1 true (some (kt 2026 12 8)) { musterVerstoss355 with amSelbenTagBestraft := true } = .offen := by decide

/-- **§ 355 Abs 1 Satz 2 (‚Gesamtdauer eines Jahres‘):** Ab 1. 3. 2026 sind es 365 Tage, ab 1. 3. 2027 wegen des 29. 2. 2028 366 Tage, ab 29. 2. 2028 nach der Klemmregel (Ende 28. 2. 2029) 365 Tage. Nach 360 früheren Tagen bleiben fünf, nach 365 keiner, mehr sind unmöglich. -/
theorem gesamt355_grenzen :
    gesamt355 (kt 2026 3 1) 0 = some 365 ∧ gesamt355 (kt 2027 3 1) 0 = some 366 ∧ gesamt355 (kt 2028 2 29) 0 = some 365 ∧
    gesamt355 (kt 2026 3 1) 360 = some 5 ∧ gesamt355 (kt 2026 3 1) 365 = some 0 ∧ gesamt355 (kt 2026 3 1) 366 = none := by decide +kernel

/-- **§ 355 Abs 1 mit § 359 Abs 1 (Grenzen):** Geldstrafe bis genau 100 000 Euro bei jedem Anlass, ein Cent mehr nicht. Haft anlässlich der Bewilligung ist ausgeschlossen; wegen eines weiteren Zuwiderhandelns bis genau zum Rest der Gesamtdauer und in einer Verfügung höchstens zwei Monate (§ 361). Strafen ohne Ausmaß und mehr frühere Tage als ein Jahr: none. -/
theorem strafe355_grenzen :
    strafe355 .bewilligung 10000000 (.geldstrafe 10000000) (kt 2026 3 1) 0 = some .besteht ∧
    strafe355 .bewilligung 10000000 (.geldstrafe 10000001) (kt 2026 3 1) 0 = some .ausgeschlossen ∧
    strafe355 .weiteres 10000000 (.geldstrafe 0) (kt 2026 3 1) 0 = none ∧
    strafe355 .bewilligung 10000000 (.haft ⟨0, 5⟩) (kt 2026 3 1) 0 = some .ausgeschlossen ∧
    strafe355 .weiteres 10000000 (.haft ⟨0, 5⟩) (kt 2026 3 1) 360 = some .besteht ∧
    strafe355 .weiteres 10000000 (.haft ⟨0, 6⟩) (kt 2026 3 1) 360 = some .ausgeschlossen ∧
    strafe355 .weiteres 10000000 (.haft ⟨2, 0⟩) (kt 2026 3 1) 0 = some .besteht ∧
    strafe355 .weiteres 10000000 (.haft ⟨2, 1⟩) (kt 2026 3 1) 0 = some .ausgeschlossen ∧
    strafe355 .bewilligung 10000000 (.haft ⟨0, 0⟩) (kt 2026 3 1) 0 = none ∧
    strafe355 .weiteres 10000000 (.haft ⟨0, 0⟩) (kt 2026 3 1) 0 = none ∧
    strafe355 .weiteres 10000000 (.haft ⟨0, 1⟩) (kt 2026 3 1) 366 = none := by decide +kernel

/-- **§ 355 Abs 1 Satz 1 (für alle Dauern, Tage und Höchstbeträge):** Anlässlich der Bewilligung wird nie eine Haft verhängt; bei unmöglicher Eingabe none. -/
theorem strafe355_bewilligung_nie_haft (h : Nat) (d : Dauer354) (b : KalenderTag) (f : Nat) :
    strafe355 .bewilligung h (.haft d) b f = none ∨ strafe355 .bewilligung h (.haft d) b f = some .ausgeschlossen := by
  simp only [strafe355]
  split
  · cases gesamt355 b f <;> simp
  · simp

/-- **§ 355 Abs 1 gegen § 354 (Höchstdauer, für jeden Beginn ab 2000):** Die Gesamtdauer nach § 355 (ein Jahr) ist nie kürzer als die nach § 354 (sechs Monate). -/
theorem gesamt355_mindestens_gesamt354 (b : KalenderTag) (h : 2000 ≤ b.val.jahr) (x y : Nat)
    (h1 : Handlung353.gesamt354 b 0 = some x) (h2 : gesamt355 b 0 = some y) : x ≤ y := by
  have hm := Datum.plusMonate_mono_monate b.val 6 12 b.property h (by omega)
  simp only [Handlung353.gesamt354, Vermoegensverzeichnis47.hoechstTage48, gesamt355, Datum.plusJahre] at h1 h2
  simp at h1 h2
  omega

/-- **§ 355 Abs 1 Satz 3 und 4 (Beispiele, Sichten):** Bei weiteren Verstößen sind die vier genannten Umstände zu berücksichtigen; bei der ersten Geldstrafe ist es offen. Mehrfaches Zuwiderhandeln zählt nach der Rechtsprechung. Ein Strafbeschluss ohne Gründe zur Höhe entspricht Satz 4 nicht. -/
theorem ausmessung355_beispiele :
    ausmessung355 .wortlaut .weiteres .art = .besteht ∧ ausmessung355 .wortlaut .weiteres .schwere = .besteht ∧
    ausmessung355 .wortlaut .weiteres .leistungsfaehigkeit = .besteht ∧ ausmessung355 .wortlaut .weiteres .beteiligung = .besteht ∧
    ausmessung355 .wortlaut .bewilligung .schwere = .offen ∧
    ausmessung355 .wortlaut .weiteres .mehrfach = .nichtGeregelt ∧ ausmessung355 .rechtsprechung .weiteres .mehrfach = .besteht ∧
    ausmessung355 .rechtsprechung .weiteres .anderer = .nichtGeregelt ∧
    begruendet355 (some (.geldstrafe 100000)) false = .nein ∧ begruendet355 (some (.geldstrafe 100000)) true = .ja ∧
    begruendet355 none false = .ja := by decide

/-- **§ 355 Abs 2 (Beispiele, Sichten):** Sicherheit auf Antrag beim Exekutionsgericht für künftigen Schaden; ohne Antrag nicht; für schon entstandenen Schaden oder bei einem anderen Gericht sagt Satz 1 nichts. Der Beschluss muss Höhe, Art und Haftungszeit bestimmen. Vollstreckbar ist er wie nach § 353 Abs 2, bei Aufschiebung nach der Rechtsprechung nicht. -/
theorem sicherheit355_beispiele :
    sicherheit355 ⟨1, 2⟩ 2 true true = .besteht ∧ sicherheit355 ⟨1, 2⟩ 2 false true = .ausgeschlossen ∧
    sicherheit355 ⟨1, 2⟩ 2 true false = .nichtGeregelt ∧ sicherheit355 ⟨1, 2⟩ 1 true true = .nichtGeregelt ∧
    bestimmt355 ⟨some 1000000, true, true⟩ = some .ja ∧ bestimmt355 ⟨none, true, true⟩ = some .nein ∧
    bestimmt355 ⟨some 1000000, false, true⟩ = some .nein ∧ bestimmt355 ⟨some 1000000, true, false⟩ = some .nein ∧
    bestimmt355 ⟨some 0, true, true⟩ = none ∧
    vollstreckbarSicherheit355 .wortlaut true false = .besteht ∧
    vollstreckbarSicherheit355 .wortlaut false false = .nichtGeregelt ∧
    vollstreckbarSicherheit355 .rechtsprechung true true = .ausgeschlossen := by decide

/-- Eine Veränderung, die alle Erfordernisse erfüllt (Muster für Beispiele). -/
def musterVeraenderung356 : Veraenderung356 := ⟨.ja, .ja, .ja, .vertretbar⟩

/-- **§ 356 Abs 1 (Beispiele, Sichten):** Mit allen Erfordernissen ist der Gläubiger zu ermächtigen, ohne Antrag nicht, beim anderen Gericht ist nichts geregelt. War die Veränderung schon vor dem Titel da oder fehlt der Titel, schließt die Rechtsprechung aus; ist die Wiederherstellung keine vertretbare Handlung, sagt sie nichts. -/
theorem wiederherstellung356_beispiele :
    wiederherstellung356 ⟨1, 2⟩ 2 true musterVeraenderung356 = .besteht ∧
    wiederherstellung356 ⟨1, 2⟩ 2 false musterVeraenderung356 = .ausgeschlossen ∧
    wiederherstellung356 ⟨1, 2⟩ 1 true musterVeraenderung356 = .nichtGeregelt ∧
    wiederherstellungNach356 .wortlaut ⟨1, 2⟩ 2 true { musterVeraenderung356 with nachDemTitel := .nein } = .besteht ∧
    wiederherstellungNach356 .rechtsprechung ⟨1, 2⟩ 2 true { musterVeraenderung356 with nachDemTitel := .nein } = .ausgeschlossen ∧
    wiederherstellungNach356 .wortlaut ⟨1, 2⟩ 2 true { musterVeraenderung356 with titelNach355 := .nein } = .nichtGeregelt ∧
    wiederherstellungNach356 .rechtsprechung ⟨1, 2⟩ 2 true { musterVeraenderung356 with titelNach355 := .nein } = .ausgeschlossen ∧
    wiederherstellungNach356 .rechtsprechung ⟨1, 2⟩ 2 true { musterVeraenderung356 with wiederherstellung := .unvertretbar } = .nichtGeregelt ∧
    wiederherstellung356 ⟨1, 2⟩ 2 true { musterVeraenderung356 with widerstreitend := .nein } = .nichtGeregelt ∧
    wiederherstellung356 ⟨1, 2⟩ 2 true { musterVeraenderung356 with nachDemTitel := .nein } = .offen := by decide

/-- **§ 356 Abs 2 (Beispiele):** Der Beschluss über die Kosten ist vollstreckbar; ohne Beschluss sagt Abs 2 nichts. Vorauszahlung kann nur bei der Ersatzvornahme nach § 353 beantragt werden, für § 356 ist sie nicht vorgesehen. -/
theorem kosten356_beispiele :
    kostenVollstreckbar356 (some 1) = some .besteht ∧ kostenVollstreckbar356 none = some .nichtGeregelt ∧
    kostenVollstreckbar356 (some 0) = none ∧
    vorauszahlung356 .ermaechtigung353 .zugleich false = .besteht ∧ vorauszahlung356 .ermaechtigung353 .zugleich true = .nichtGeregelt ∧
    vorauszahlung356 .ermaechtigung356 .zugleich false = .nichtGeregelt := by decide

/-- **§ 357 (Beispiele, Sichten):** Tätlicher Widerstand gegen die Wiederherstellung: Ein Vollstreckungsorgan ist beizugeben. Ein bloßes Verbot genügt nach der Rechtsprechung, nach dem Wortlaut ist es offen; befürchteter Widerstand genügt nur nach der Rechtsprechung. Bei der Ersatzvornahme nach § 353 wendet die Rechtsprechung § 357 entsprechend an, ohne Ermächtigung schließt sie aus. Ohne Antrag nie. -/
theorem beigabe357_beispiele :
    beigabe357 .ermaechtigung356 .taetlich true = .besteht ∧ beigabe357 .ermaechtigung356 .taetlich false = .ausgeschlossen ∧
    beigabeNach357 .wortlaut .ermaechtigung356 .verbot true = .offen ∧
    beigabeNach357 .rechtsprechung .ermaechtigung356 .verbot true = .besteht ∧
    beigabeNach357 .wortlaut .ermaechtigung356 .zuBefuerchten true = .nichtGeregelt ∧
    beigabeNach357 .rechtsprechung .ermaechtigung356 .zuBefuerchten true = .besteht ∧
    beigabe357 .ermaechtigung356 .keiner true = .nichtGeregelt ∧
    beigabeNach357 .wortlaut .ermaechtigung353 .taetlich true = .nichtGeregelt ∧
    beigabeNach357 .rechtsprechung .ermaechtigung353 .taetlich true = .besteht ∧
    beigabeNach357 .rechtsprechung .keine .taetlich true = .ausgeschlossen ∧
    beigabeNach357 .wortlaut .keine .taetlich true = .nichtGeregelt ∧
    beigabe357 .ermaechtigung353 .taetlich true = .offen := by decide

/-- **§ 358 Abs 1 Satz 1 (Beispiele):** Übersendung am Tag des Antrags, direkt und vermerkt; am nächsten Tag, gar nicht, nicht direkt oder ohne Vermerk nicht ordnungsgemäß. -/
theorem uebersandt358_beispiele :
    uebersandt358 (kt 2026 12 9) (some (kt 2026 12 9)) true true = .ja ∧
    uebersandt358 (kt 2026 12 9) (some (kt 2026 12 10)) true true = .nein ∧
    uebersandt358 (kt 2026 12 9) none true true = .nein ∧
    uebersandt358 (kt 2026 12 9) (some (kt 2026 12 9)) false true = .nein ∧
    uebersandt358 (kt 2026 12 9) (some (kt 2026 12 9)) true false = .nein := by decide

/-- **§ 358 Abs 1 Satz 2 gegen § 63b (für alle Lesarten, Wertungen und Beträge ab 100 Euro):** Ab dem Mindestbetrag des § 63b rechnen beide Mutwillensstrafen gleich. -/
theorem mutwillensstrafe358_wie_63b (l : LesartHoechstbetrag63b) (w : Wertung) (c : Nat) (h : 10000 ≤ c) :
    mutwillensstrafe358 l w c = Bewilligung63.strafe63b l w c := by
  have h0 : c ≠ 0 := by omega
  have h1 : ¬ c < 10000 := by omega
  cases l <;> cases w <;> simp [mutwillensstrafe358, Bewilligung63.strafe63b, h0, h1]

/-- **§ 358 Abs 1 Satz 2 (Grenzen):** Unter 100 Euro lässt § 358 eine Mutwillensstrafe zu, § 63b nicht. Gilt § 220 ZPO, ist bei 4 000 Euro Schluss, sonst nicht. Richtige Angaben: nicht geregelt; null Cent: none. -/
theorem mutwillensstrafe358_grenzen :
    mutwillensstrafe358 .ohneHoechstbetrag .ja 9999 = some .besteht ∧ Bewilligung63.strafe63b .ohneHoechstbetrag .ja 9999 = some .ausgeschlossen ∧
    mutwillensstrafe358 .wie220ZPO .ja 400000 = some .besteht ∧ mutwillensstrafe358 .wie220ZPO .ja 400001 = some .ausgeschlossen ∧
    mutwillensstrafe358 .ohneHoechstbetrag .ja 400001 = some .besteht ∧
    mutwillensstrafe358 .wie220ZPO .nein 400001 = some .nichtGeregelt ∧ mutwillensstrafe358 .wie220ZPO .offen 1 = some .offen ∧
    mutwillensstrafe358 .wie220ZPO .ja 0 = none := by decide

/-- **§ 358 Abs 2 Satz 1 (Beispiele):** Vor einer Geldstrafe ist Gelegenheit zur Äußerung zu geben, wenn weder Gefahr im Verzug noch eine Äußerung notorisch ist; sonst und bei Haft ist nichts geregelt; ist eines offen, ist es die Pflicht auch. -/
theorem aeusserung358_beispiele :
    aeusserung358 (.geldstrafe 100000) .nein .nein = .besteht ∧ aeusserung358 (.geldstrafe 100000) .ja .nein = .nichtGeregelt ∧
    aeusserung358 (.geldstrafe 100000) .nein .ja = .nichtGeregelt ∧ aeusserung358 (.geldstrafe 100000) .offen .nein = .offen ∧
    aeusserung358 (.haft ⟨0, 7⟩) .nein .nein = .nichtGeregelt := by decide

/-- **§ 358 Abs 2 Satz 2 (Beispiele, Sichten):** Wer nicht gehört wurde, kann gegen die Höhe Widerspruch erheben; gegen den Grund ist nichts geregelt; bei ungenützter Gelegenheit ist es offen. Bei notorischer Äußerung lässt die Rechtsprechung den Widerspruch nur mit wesentlichen neuen Tatsachen zu. -/
theorem widerspruch358_beispiele :
    widerspruchNach358 .wortlaut .hoehe .nichtGehoert = .besteht ∧ widerspruchNach358 .rechtsprechung .hoehe .nichtGehoert = .besteht ∧
    widerspruchNach358 .wortlaut .grund .nichtGehoert = .nichtGeregelt ∧
    widerspruchNach358 .wortlaut .hoehe .einvernommen = .nichtGeregelt ∧ widerspruchNach358 .rechtsprechung .hoehe .ungenuetzt = .offen ∧
    widerspruchNach358 .wortlaut .hoehe (.notorisch .ja) = .offen ∧
    widerspruchNach358 .rechtsprechung .hoehe (.notorisch .ja) = .besteht ∧
    widerspruchNach358 .rechtsprechung .hoehe (.notorisch .nein) = .ausgeschlossen := by decide

/-- **§ 358 Abs 2 Satz 3 mit § 397 Abs 3 (für jeden Widerspruch):** Der Widerspruch hemmt die Vollziehung nie, gleich ob er zusteht und ob er ordnungsgemäß erhoben ist. -/
theorem folge358_hemmt_nie (w : Ausgang) (e : Wertung) : folge358 .hemmung w e = .ausgeschlossen := rfl

/-- **§ 358 Abs 2 Satz 3 mit §§ 397 und 398 (Feiertag):** Strafbeschluss zugestellt am 24. 11. 2026: Die 14 Tage enden am Feiertag 8. 12. 2026. Der letzte Tag ist der 9. 12. (§ 126 Abs 2 ZPO). Widerspruch am 8. und am 9. 12. rechtzeitig, am 10. 12. verspätet, vor der Zustellung offen. Zustellung am 1. 12. 2026: Der letzte Tag ist der 15. 12., kein freier Tag. Beim falschen Gericht nicht ordnungsgemäß. Dann ist mündlich zu verhandeln; die Vollziehung wird nie gehemmt. -/
theorem erhoben358_feiertag :
    erhoben358 kalender2026 (kt 2026 11 24) (kt 2026 12 8) 1 1 = .ja ∧ erhoben358 kalender2026 (kt 2026 11 24) (kt 2026 12 9) 1 1 = .ja ∧
    erhoben358 kalender2026 (kt 2026 12 1) (kt 2026 12 15) 1 1 = .ja ∧ erhoben358 kalender2026 (kt 2026 12 1) (kt 2026 12 16) 1 1 = .nein ∧
    erhoben358 kalender2026 (kt 2026 11 24) (kt 2026 11 24) 1 1 = .ja ∧ erhoben358 kalender2026 (kt 2026 11 24) (kt 2026 11 23) 1 1 = .offen ∧
    erhoben358 kalender2026 (kt 2026 11 24) (kt 2026 12 10) 1 1 = .nein ∧ erhoben358 kalender2026 (kt 2026 11 24) (kt 2026 12 8) 1 2 = .nein ∧
    folge358 .verhandlung (widerspruchNach358 .wortlaut .hoehe .nichtGehoert) (erhoben358 kalender2026 (kt 2026 11 24) (kt 2026 12 8) 1 1) = .besteht ∧
    folge358 .verhandlung (widerspruchNach358 .wortlaut .hoehe .nichtGehoert) (erhoben358 kalender2026 (kt 2026 11 24) (kt 2026 12 10) 1 1) = .nichtGeregelt ∧
    folge358 .verhandlung (widerspruchNach358 .rechtsprechung .hoehe (.notorisch .nein)) .ja = .nichtGeregelt ∧
    folge358 .hemmung .besteht .ja = .ausgeschlossen := by decide +kernel

/-- **§ 359 Abs 1 mit § 32a Abs 2 KSchG (für alle Umsätze):** Der Höchstbetrag liegt nie unter 100 000 Euro. -/
theorem hoechstbetrag359_mindestens (f s : Bool) (u : Option Nat) : 10000000 ≤ hoechstbetrag359 f s u := by
  cases f <;> cases s <;> simp [hoechstbetrag359, KSchG.Strafbestimmungen.obergrenze32aCent]
  exact Nat.le_max_left _ _

/-- **§ 359 Abs 1 (Grenzen):** 100 000 Euro je Antrag. Im Sanktionsverfahren nach § 32a KSchG bei 5 Millionen Euro Umsatz 200 000 Euro, bei 1 Million (4 % sind 40 000 Euro) weiter 100 000 Euro, ohne Angaben 2 Millionen. Eine Geldstrafe von 150 000 Euro ist nur im ersten Fall möglich. -/
theorem hoechstbetrag359_grenzen :
    hoechstbetrag359 false true (some 500000000) = 10000000 ∧ hoechstbetrag359 true false (some 500000000) = 10000000 ∧
    hoechstbetrag359 true true (some 500000000) = 20000000 ∧ hoechstbetrag359 true true (some 100000000) = 10000000 ∧
    hoechstbetrag359 true true none = 200000000 ∧
    strafe355 .weiteres (hoechstbetrag359 true true (some 500000000)) (.geldstrafe 15000000) (kt 2026 3 1) 0 = some .besteht ∧
    strafe355 .weiteres (hoechstbetrag359 false false none) (.geldstrafe 15000000) (kt 2026 3 1) 0 = some .ausgeschlossen := by decide +kernel

/-- **§ 359 Abs 2 (Beispiele):** Rechtskraft am 9. 12. 2026: Rückziehung am 8. 12. verpflichtet zur Rückzahlung, am 9. 12. offen, am 10. 12. nicht nach dieser Bestimmung; ohne Rechtskraft genügt jede Rückziehung; eine zu Unrecht verhängte Strafe ist immer zurückzuzahlen, ohne erhaltenen Betrag nichts. Entschieden wird auf Antrag des Verpflichteten vom Exekutionsgericht. -/
theorem rueckzahlung359_beispiele :
    rueckzahlung359 100000 .nein (some (kt 2026 12 8)) (some (kt 2026 12 9)) = .besteht ∧
    rueckzahlung359 100000 .nein (some (kt 2026 12 9)) (some (kt 2026 12 9)) = .offen ∧
    rueckzahlung359 100000 .nein (some (kt 2026 12 10)) (some (kt 2026 12 9)) = .nichtGeregelt ∧
    rueckzahlung359 100000 .nein (some (kt 2026 12 10)) none = .besteht ∧ rueckzahlung359 100000 .nein none none = .nichtGeregelt ∧
    rueckzahlung359 100000 .ja none (some (kt 2026 12 9)) = .besteht ∧ rueckzahlung359 0 .ja none none = .nichtGeregelt ∧
    beschluss359 ⟨1, 2⟩ 2 true = .besteht ∧ beschluss359 ⟨1, 2⟩ 2 false = .ausgeschlossen ∧ beschluss359 ⟨1, 2⟩ 1 true = .nichtGeregelt := by decide

/-- **§ 363 (Beispiele):** Mutwillig erwirkte Strafe mit Nachteil: Ersatz; ohne Strafe, ohne Mutwillen oder ohne Nachteil sagt Satz 1 nichts. Die Höhe wird auf Antrag festgesetzt; nach Rechtskraft findet Exekution gegen den Gläubiger statt, vorher ist es offen wie bei § 63a. -/
theorem ersatz363_beispiele :
    ersatz363 true .ja 50000 = .besteht ∧ ersatz363 false .ja 50000 = .nichtGeregelt ∧ ersatz363 true .nein 50000 = .nichtGeregelt ∧
    ersatz363 true .ja 0 = .nichtGeregelt ∧ ersatz363 true .offen 50000 = .offen ∧
    regel363 (.festsetzung true) (ersatz363 true .ja 50000) = .besteht ∧
    regel363 (.festsetzung false) (ersatz363 true .ja 50000) = .nichtGeregelt ∧
    regel363 (.freieUeberzeugung .ja) (ersatz363 true .ja 50000) = .besteht ∧
    regel363 (.freieUeberzeugung .nein) (ersatz363 true .ja 50000) = .offen ∧
    regel363 (.exekution true) (ersatz363 true .ja 50000) = .besteht ∧
    regel363 (.exekution false) (ersatz363 true .ja 50000) = .offen ∧
    regel363 (.exekution true) (ersatz363 true .nein 50000) = .nichtGeregelt := by decide

end AustrianLawLean.EO.Unterlassung355
