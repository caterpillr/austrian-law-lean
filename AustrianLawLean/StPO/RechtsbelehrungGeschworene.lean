import AustrianLawLean.StPO.FragenFestsetzung
import AustrianLawLean.StPO.VerlesungProtokolle
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Geschworenengericht: Rechtsbelehrung, Akten im Beratungszimmer, Besprechung (§§ 321, 322, 323 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 321 (`NOR12036958`), § 322 (`NOR40093297`), § 323 (`NOR40093299`).

Das Modul rechnet, **wer die Rechtsbelehrung verfasst und was sie enthalten muss** (§ 321: der Vorsitzende nach Beratung mit den übrigen Mitgliedern des Schwurgerichtshofs, unterfertigt und dem Protokoll angeschlossen; für jede Frage gesondert die gesetzlichen Merkmale, die Auslegung der Ausdrücke, das Verhältnis der Fragen und die Folgen von Bejahung und Verneinung), **welche Mängel der Rechtsbelehrung nichtig machen** (RS0125362, RS0100819, RS0123256, RS0100900), **welche Akten in das Beratungszimmer der Geschworenen geschafft werden** (§ 322: alle außer den in der Hauptverhandlung nicht vorgelesenen Vernehmungsprotokollen; die Folgen, wenn sie doch dorthin kommen, sind zwischen RS0108844 und RS0118038 verschieden und werden als Lesart eingegeben), **wo und durch wen die Rechtsbelehrung erteilt wird und wer dabei nicht anwesend sein darf** (§ 323 Abs 1), **was die Besprechung der Fragen umfasst** (Abs 2) und **was am Ende der Belehrung geschieht** (Abs 3: Verständnis, Ergänzung, Übergabe der Niederschrift an den Obmann). Brücken: `StPO.VerlesungProtokolle` (§ 252: die Umgehung des Verlesungsverbots durch Akten im Beratungszimmer über `nichtigkeitWegenUmgehung`) und `StPO.FragenFestsetzung` (das Organ des Schwurgerichtshofs).

* **§ 321 StPO:**
  * § 321 Abs 1 Satz 1: „Der Vorsitzende verfaßt nach Beratung mit den übrigen Mitgliedern des Schwurgerichtshofes die den Geschworenen zu erteilende Rechtsbelehrung.“
  * § 321 Abs 1 Satz 2: „Das Schriftstück ist von ihm zu unterfertigen und dem Protokoll über die Hauptverhandlung anzuschließen.“
  * § 321 Abs 2: „Die Rechtsbelehrung muß – für jede Frage gesondert – eine Darlegung der gesetzlichen Merkmale der strafbaren Handlung, auf die die Haupt- oder Eventualfrage gerichtet ist, sowie eine Auslegung der in den einzelnen Fragen vorkommenden Ausdrücke des Gesetzes enthalten und das Verhältnis der einzelnen Fragen zueinander sowie die Folgen der Bejahung oder Verneinung jeder Frage klarlegen.“
* **§ 322 StPO:**
  * § 322 Satz 1: „Nach Ausfertigung der Rechtsbelehrung begibt sich der Schwurgerichtshof mit dem Schriftführer in das Beratungszimmer der Geschworenen.“
  * § 322 Satz 2: „Der Vorsitzende läßt die Anklageschrift, den gemäß § 244 Abs. 1 vorgelesenen Beschluss des Oberlandesgerichts, die Beweisgegenstände, Augenscheinsprotokolle und die übrigen Akten mit Ausnahme der in der Hauptverhandlung nicht vorgelesenen Vernehmungsprotokolle in das Beratungszimmer schaffen.“
* **§ 323 StPO:**
  * § 323 Abs 1 Satz 1: „Im Beratungszimmer der Geschworenen erteilt ihnen der Vorsitzende die Rechtsbelehrung.“
  * § 323 Abs 1 Satz 2: „Weicht er dabei von der Niederschrift (§ 321 Abs. 1) ab oder geht er über sie hinaus, insbesondere wegen Fragen der Geschworenen, so sind die Änderungen und Ergänzungen der Niederschrift über die Rechtsbelehrung in einem Anhange beizufügen, den der Vorsitzende unterfertigt.“
  * § 323 Abs 2 Satz 1: „Im Anschluß an die Rechtsbelehrung bespricht der Vorsitzende mit den Geschworenen die einzelnen Fragen; er führt die in die Fragen aufgenommenen gesetzlichen Merkmale der strafbaren Handlung auf den ihnen zugrunde liegenden Sachverhalt zurück, hebt die für die Beantwortung der Frage entscheidenden Tatsachen hervor, verweist auf die Verantwortung des Angeklagten und auf die in der Hauptverhandlung durchgeführten Beweise, ohne sich in eine Würdigung der Beweismittel einzulassen, und gibt die von den Geschworenen etwa begehrten Aufklärungen.“
  * § 323 Abs 2 Satz 2: „Er bespricht mit den Geschworenen das Wesen der freien Beweiswürdigung (§ 258 Abs. 2).“
  * § 323 Abs 2 Satz 3: „Ist einem Zeugen nach § 162 gestattet worden, bestimmte Fragen nicht zu beantworten, so fordert der Vorsitzende die Geschworenen auf, insbesondere zu prüfen, ob ihnen und den Beteiligten ausreichend Gelegenheit geboten war, sich mit der Glaubwürdigkeit des Zeugen und der Beweiskraft seiner Aussage auseinanderzusetzen.“
  * § 323 Abs 2 Satz 4: „Er belehrt ferner den Obmann der Geschworenen über die ihm obliegenden Aufgaben, insbesondere über den Vorgang bei der Abstimmung und Aufzeichnung ihres Ergebnisses.“
  * § 323 Abs 3 Satz 1: „Am Schlusse seines Vortrages überzeugt sich der Vorsitzende, ob seine Belehrung von den Geschworenen verstanden worden ist, und ergänzt sie, wenn es zur Behebung von Zweifeln erforderlich ist.“
  * § 323 Abs 3 Satz 2: „Er übergibt sodann dem Obmanne der Geschworenen die Niederschrift der Rechtsbelehrung und des allfälligen Anhanges zu ihr.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph): § 321: 104 Treffer und § 323: 31 Treffer, jeweils davon 10 gespeichert und gelesen (mehr als zehn, die übrigen Treffer sind nicht gelesen); § 322: 5 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze, die unter mehreren Paragraphen stehen, sind einmal geführt.
* **OGH RS0098508** (`ECLI:AT:OGH0002:1963:RS0098508`, 10Os363/62; 12Os18/67; 9Os78/67; 9Os88/68; 9Os155/69; 11Os1/70; 12Os295/69; 10Os130/70; 9Os120/68; 10Os139/71; 10Os153/71; 11Os76/72; 12Os97/72; 12Os154/72; 9Os5/73; 9Os112/73; 10Os28/77; 9Os197/78; 9Os73/81; 9Os188/80; 13Os77/83; 9Os66/84; 12Os120/84; 12Os89/85; 9Os46/86; 13Os19/87; 14Os132/87; 11Os10/89 (11Os11/89); 15Os87/90; 12Os72/92; 14Os155/01; 11Os156/03; 11Os161/03; 15Os45/04; 11Os128/05s; 13Os17/06h; 12Os104/07x; 11Os13/09k; 13Os11/09f; 13Os61/09h; 12Os60/12h; 11Os105/13w; 15Os78/16h; 15Os122/16d; 13Os8/17a; 15Os9/17p; 11Os20/17a; 15Os131/20h; 14Os34/21p; 13Os10/23d; 11Os104/23p; 12Os50/25g (12Os75/25h); 12Os94/25b; 14Os50/26y; 2026-07-28; zu § 321): »Die den Geschwornen erteilte Rechtsbelehrung hat keine Beweisgrundsätze - insbesondere auch keinen Hinweis darauf, dass im Zweifelsfall mit einem Freispruch vorzugehen sei - zu enthalten.« Gerechnet in `beweisgrundsatzInDerBelehrung`.
* **OGH RS0100804** (`ECLI:AT:OGH0002:1988:RS0100804`, 12Os7/88; 11Os43/88; 16Os47/89; 14Os8/92; 14Os69/93; 13Os154/93; 14Os68/94; 13Os188/96; 12Os73/97; 14Os116/99; 13Os158/03; 14Os14/06z; 13Os178/08p; 15Os175/11s; 13Os94/12s; 11Os79/14y; 13Os52/21b (13Os64/21t); 15Os75/24d; 14Os36/26i; 2026-06-30; zu § 321): »Die Rechtsbelehrung hat grundsätzlich für jede gestellte Frage gesondert zu erfolgen (§ 321 Abs 2 StPO), sie ist von den Geschwornen aber stets als Ganzes zur Kenntnis zu nehmen.« Gerechnet in `inhaltDerRechtsbelehrung` (Belehrung für jede gestellte Frage gesondert; die Aussage, die Geschworenen nähmen sie stets als Ganzes zur Kenntnis, ist nicht übernommen).
* **OGH RS0123256** (`ECLI:AT:OGH0002:2008:RS0123256`, 12Os155/07x; 15Os78/16h; 12Os62/21s; 12Os19/26z; 2026-03-24; zu § 321): »Das Fehlen eines Hinweises auf die Möglichkeit, Fragen nur teilweise zu beantworten (§ 330 Abs 2 StPO), steht nicht unter Nichtigkeitssanktion.« Gerechnet in `nichtigkeitWegenMangel`.
* **OGH RS0100900** (`ECLI:AT:OGH0002:1983:RS0100900`, 10Os6/83; 15Os67/90; 14Os69/16b; 11Os132/25h; 2025-12-16; zu § 321): »Das Unterbleiben einer Rechtsbelehrung über das Verhältnis von Fragen zueinander kann - zumal dann, wenn sich dieses Verhältnis auch nicht aus dem Fragenschema selbst ergibt - bei den Geschwornen zu einer für ihren Wahrspruch relevanten Unklarheit führen und damit eine Unklarheit der Rechtsbelehrung bedeuten.« Gerechnet in `unklarheitDurchUnterbliebeneBelehrungUeberVerhaeltnis`.
* **OGH RS0125362** (`ECLI:AT:OGH0002:2009:RS0125362`, 13Os71/09d; 13Os16/11v; 14Os85/20m; 15Os105/21m; 11Os67/25z; 11Os132/25h; 2025-12-16; zu § 321): »Gegenüber dem gesetzlichen Programm unrichtig ist die Rechtsbelehrung jedenfalls, insoweit sie fehlt, aus Sicht maßgerechter Laienrichter undeutlich oder in sich widersprechend ist (WK-StPO § 345 Rz 65).« Gerechnet in `nichtigkeitWegenMangel`.
* **OGH RS0100819** (`ECLI:AT:OGH0002:1952:RS0100819`, 5Os1030/51; 7Os217/60; 13Os6/72; 10Os152/76; 10Os12/80; 11Os96/81; 9Os112/81; 9Os96/84; 10Os39/85; 10Os17/87; 15Os46/09t; 13Os22/23v; 12Os50/25g (12Os75/25h); 11Os132/25h; 2025-12-16; zu § 321): »Zum Wesen der Rechtsbelehrung. Nur die unrichtige, nicht auch die bloß unvollständige Rechtsbelehrung begründet Nichtigkeit gemäß § 345 Z 8 StPO.« Gerechnet in `nichtigkeitWegenMangel`.
* **OGH RS0100859** (`ECLI:AT:OGH0002:1991:RS0100859`, 13Os102/91; 11Os91/93; 13Os35/97; 13Os67/91; 15Os130/03; 14Os89/08g; 13Os16/11v; 11Os79/14y; 12Os91/17z; 12Os70/18p; 13Os82/20p; 14Os90/25d; 2025-10-07; zu § 321): »Die Rechtsbelehrung hat eindeutig zu sein und den Geschwornen eine richtige Vorstellung von der auf Grund der Fragestellung in Betracht kommenden Rechtslage zu vermitteln. Sie darf keine Aussage enthalten, welche bei Berücksichtigung ihrer den Laienrichtern zugänglichen sprachlichen Bedeutung und unter der Voraussetzung ihrer denkgesetzmäßigen Handhabung eine falsche Rechtsansicht nahezulegen vermag. Es ist auch grundsätzlich unzulässig, die Geschwornen mit Ausführungen über strittige oder unterschiedliche Lehrmeinungen oder eine im Laufe der Zeit schwankend gewesene Rechtsprechung zu bestimmten Problemen zu belasten, weil dies die Geschwornen allenfalls verwirren und unter Umständen geeignet sein kann, nicht den mit der Rechtsbelehrung angestrebten Zweck, sondern einen gegenteiligen Effekt zu erzielen. Den Geschwornen darf nur eine einzige Rechtsansicht mitgeteilt werden, wobei es in den Verantwortungsbereich des Vorsitzenden fällt, die rechtsrichtige Auffassung zu finden. Zitierungshinweise auf Literatur, Judikatur und Gesetzesstellen sind für die Erreichung des Belehrungszweckes nicht geboten. Den Geschwornen soll nämlich die Rechtslage verständlich gemacht werden, ohne dass es dabei zusätzlich darum geht, ihnen einen rechtlichen Text zu unterbreiten, welchen sie durch eigenständige Gesetzesauslegung zu überprüfen haben.« Gerechnet in `strittigeLehrmeinungenInDerBelehrung` (die Aussagen, die Belehrung müsse eindeutig sein und Zitierungshinweise seien nicht geboten, sind nicht übernommen).
* **OGH RS0118038** (`ECLI:AT:OGH0002:2003:RS0118038`, 11Os79/03; 15Os4/05k; 12Os138/08y; 14Os73/11h; 12Os43/12h; 15Os7/16t; 11Os82/17v; 14Os21/18x; 11Os88/20f; 2020-12-28; zu § 322): »Wurden den Geschworenen in der Hauptverhandlung nicht vorgekommene Aussageprotokolle überlassen, kann eine darin gelegene Umgehung im Sinn des § 252 Abs 4 StPO aus § 345 Abs 1 Z 4 StPO gerügt werden, soweit die Protokolle den Geschworenen auch bekannt geworden sind.« Gerechnet in `nichtigkeitWegenAktenImBeratungszimmer` (Lesart: Umgehung des § 252 Abs 4).
* **OGH RS0133492** (`ECLI:AT:OGH0002:2020:RS0133492`, 11Os88/20f; 2020-12-28; zu § 322): »Selbst wenn der Vorsitzende des Schwurgerichtshofs ein Privatgutachten des Angeklagten nicht aussondert, sondern mit den übrigen Akten in das Beratungszimmer schaffen (§ 322 zweiter Satz StPO) lässt, könnte darin keine (gemäß § 252 Abs 4 StPO ausdrücklich mit Nichtigkeit bedrohte) Umgehung der Bestimmungen des § 252 Abs 1 StPO gelegen sein. Denn Privatgutachten fallen von vornherein nicht unter (das bedingte Verlesungsverbot des) § 252 Abs 1 StPO.« Gerechnet in `nichtigkeitWegenPrivatgutachtenImBeratungszimmer`.
* **OGH RS0100697** (`ECLI:AT:OGH0002:1981:RS0100697`, 9Os188/80; 13Os39/89; 14Os8/92; 14Os146/93; 14Os72/01; 14Os140/02; 15Os4/05k; 14Os111/07s; 12Os138/08y; 14Os73/11h; 12Os43/12h; 15Os7/16t; 14Os21/18x; 11Os88/20f; 2020-12-28; zu § 322): »Ein Verstoß gegen § 322 StPO ist nicht mit Nichtigkeit bedroht.« Gerechnet in `nichtigkeitWegenAktenImBeratungszimmer` (Lesart: bloße Ordnungsvorschrift).
* **OGH RS0108844** (`ECLI:AT:OGH0002:1997:RS0108844`, 15Os140/97 (15Os141/97); 14Os72/01; 14Os140/02; 2003-02-11; zu § 322): »Wurden in der Hauptverhandlung nicht verlesene, nichtige Zeugenvernehmungsprotokolle des Vorverfahrens und ersten Rechtsganges entgegen der Ordnungsvorschrift des § 322 StPO in das Beratungszimmer der Geschworenen verschafft, wurde dadurch keine Nichtigkeit nach § 345 Abs 1 StPO, also weder nach Z 3 noch nach Z 4, bewirkt.« Gerechnet in `nichtigkeitWegenAktenImBeratungszimmer` (Lesart: bloße Ordnungsvorschrift).
* **OGH RS0100698** (`ECLI:AT:OGH0002:1990:RS0100698`, 15Os88/90 (15Os89/90); 1990-09-18; zu § 322): »Eine Anwesenheit des Verteidigers bei der den Geschwornen zu erteilenden Rechtsbelehrung liefe der Bestimmung des § 322 StPO zuwider.« Gerechnet in `teilnahmeAnDerRechtsbelehrung`.
* **OGH RS0100716** (`ECLI:AT:OGH0002:1991:RS0100716`, 14Os34/91; 12Os90/06m; 15Os90/10i; 12Os47/20h; 12Os41/21b; 15Os106/22k; 11Os48/26g; 2026-06-30; zu § 323): »Gegenstand des Nichtigkeitsgrundes des § 345 Abs 1 Z 8 StPO ist nur die den Geschwornen zu erteilende Rechtsbelehrung, nicht aber der Inhalt der gemäß § 323 Abs 2 StPO in Anschluß an die Rechtsbelehrung abzuhaltenden Besprechung, noch sonstige Äußerungen des Vorsitzenden (Anmerkung: Die Rechtsbelehrung war puncto Folgen der Fragenbeantwortung unrichtig).« Gerechnet in `anfechtbarNachZ8`.
* **OGH RS0116640** (`ECLI:AT:OGH0002:2002:RS0116640`, 14Os17/02; 15Os46/03; 14Os89/08g; 14Os105/09m; 12Os114/12z; 12Os67/20z (12Os68/20x); 15Os138/23t; 14Os33/25x (14Os34/25v); 2025-05-13; zu § 323): »Eine Einflussnahme auf die Beweiswürdigung der Geschworenen im Rahmen der Rechtsbelehrung ist unter dem Aspekt der Nichtigkeitsdrohung des § 345 Abs 1 Z 8 StPO unbeachtlich.« Gerechnet in `einflussAufBeweiswuerdigungImRahmenDerBelehrung`.
* **OGH RS0100843** (`ECLI:AT:OGH0002:1970:RS0100843`, 9Os3/70; 12Os16/71; 10Os168/71; 9Os116/71; 13Os16/72; 12Os29/72; 13Os40/72; 12Os89/72; 12Os111/72; 10Os47/73; 12Os112/73; 9Os24/73; 13Os171/73; 9Os7/75; 9Os131/75; 9Os164/75; 9Os21/77; 13Os208/77; 12Os146/78; 9Os197/78; 9Os175/79; 12Os79/80; 10Os43/80; 9Os52/81; 12Os85/81; 9Os188/80; 10Os89/82 (10Os90/82); 10Os126/82; 12Os61/83; 12Os59/83; 12Os16/84; 12Os50/84; 12Os120/84; 12Os110/84; 13Os108/84; 13Os8/85; 9Os172/85; 9Os24/86; 12Os41/86; 10Os163/85; 13Os44/86; 9Os132/85; 11Os58/86; 9Os70/86; 12Os135/86; 11Os9/87; 11Os31/87; 10Os167/86; 14Os132/87; 15Os75/87; 11Os62/88; 14Os132/88; 13Os94/89; 13Os85/89; 16Os8/90; 14Os97/90; 15Os122/90; 12Os57/90; 12Os72/91; 12Os115/91; 15Os5/92; 13Os7/93; 12Os108/93 (12Os143/93); 15Os23/93; 11Os99/93; 15Os168/93; 15Os182/93 (15Os183/93); 11Os67/94; 11Os93/94; 12Os157/94; 15Os103/94; 15Os104/95; 13Os64/96; 11Os177/96; 15Os46/97; 14Os116/99; 11Os48/02; 14Os17/02; 14Os140/02; 11Os79/03; 14Os76/03; 15Os76/04; 12Os90/06m; 11Os94/06t; 11Os154/07t; 14Os16/18m; 14Os127/18k; 15Os105/21m; 14Os118/21s; 14Os33/25x (14Os34/25v); 2025-05-13; zu § 323): »Die Zurückführung der in die Fragen aufgenommenen gesetzlichen Merkmale auf den ihnen zu Grunde liegenden Sachverhalt fällt überhaupt nicht in den Rahmen der nach dem § 345 Z 8 StPO anfechtbaren Rechtsbelehrung, sondern ist nur Sache der nach dem § 323 Abs 2 StPO abzuhaltenden Besprechung, deren Inhalt keinen aktenmäßigen Niederschlag findet und einer Bekämpfung mit Nichtigkeitsbeschwerde entzogen ist.« Gerechnet in `inSchriftlicherRechtsbelehrungZuBehandeln` und `anfechtbarNachZ8`.
* **OGH RS0100764** (`ECLI:AT:OGH0002:1976:RS0100764`, 12Os40/76; 12Os11/77; 13Os135/76; 12Os66/80; 12Os17/81; 10Os99/82; 11Os160/82; 9Os73/83; 9Os137/83; 12Os179/83; 12Os99/83; 10Os82/86; 11Os31/87; 15Os78/87; 15Os98/87; 15Os5/92; 15Os131/91; 14Os95/92; 12Os119/92 (12Os120/92); 13Os7/93; 12Os108/93 (12Os143/93); 11Os99/93; 15Os168/93; 11Os165/93; 11Os93/94; 12Os157/94; 15Os103/94; 15Os58/95 (15Os59/95); 11Os91/95; 11Os177/96; 15Os46/97; 12Os8/04; 14Os25/06t; 12Os90/06m; 11Os154/07t; 12Os104/07x; 12Os115/08s; 15Os163/11a; 15Os105/21m; 14Os11/22g; 15Os75/24d; 2024-09-04; zu § 323): »Das Zurückführen der Tatbestandsmerkmale auf den zu beurteilenden konkreten Sachverhalt ist nicht Gegenstand der schriftlichen Rechtsbelehrung, sondern Aufgabe der nach dem § 323 Abs 2 StPO abzuhaltenden Besprechung.« Gerechnet in `inSchriftlicherRechtsbelehrungZuBehandeln`.
* **OGH RS0125434** (`ECLI:AT:OGH0002:2009:RS0125434`, 14Os81/09g; 15Os107/11s; 15Os159/12i; 14Os79/14w; 11Os79/14y; 12Os132/14z; 15Os77/15k; 11Os36/15a (11Os70/15a); 11Os81/15v; 15Os157/15z; 12Os73/16a; 13Os37/16i; 15Os9/17p; 15Os101/17t; 12Os85/17t; 11Os35/17g; 15Os87/17h; 11Os116/17v; 13Os4/18i; 12Os13/18f; 13Os115/18p; 14Os28/19b; 14Os98/19x; 14Os142/19t; 14Os7/20s; 12Os67/20z (12Os68/20x); 13Os82/20p; 11Os5/21a; 13Os37/21x; 12Os41/21b; 14Os130/21f; 12Os62/21s; 15Os105/21m; 12Os27/22w; 15Os52/22v; 13Os72/22w; 15Os106/22k; 12Os30/23p; 12Os36/24x; 2024-05-16; zu § 323): »Gegenstand der Instruktionsrüge (Z 8) ist der auf die Darlegung der gesetzlichen Merkmale der strafbaren Handlungen, auf welche die Fragen an die Geschworenen gerichtet sind, die Auslegung der in diesen vorkommenden Ausdrücke des Gesetzes, das Verhältnis der Fragen zueinander und die Folgen der Bejahung oder Verneinung jeder Frage bezogene Inhalt der von §§ 321, 323 Abs 1 und 327 Abs 1 StPO genannten Belehrungen. Allfällige Fehler anderer Belehrungen (vgl §§ 325, 327 Abs 1 StPO), auch bei der Erörterung überflüssiger Rechtsfragen, stehen nicht unter Nichtigkeitssanktion. Hinzu kommt, dass die Rechtsbelehrung nach ständiger Judikatur nur insofern angefochten werden kann, als sie Fragen betrifft, die den Geschworenen tatsächlich gestellt worden sind. Dabei ist zu beachten, dass sämtliche nach §§ 321, 323 Abs 1 und 327 Abs 1 StPO zu den beschriebenen Inhalten erteilten Belehrungen eine Einheit bilden, die nur als Ganzes betrachtet richtig oder unrichtig sein kann (zum Ganzen: Ratz, WK-StPO § 345 Rz 53, 54, 56, 63).« Gerechnet in `anfechtbarNachZ8` und `anfechtungNurFuerGestellteFragen`.
* **OGH RS0079810** (`ECLI:AT:OGH0002:1994:RS0079810`, 15Os103/94; 12Os90/06m; 15Os163/11a; 15Os105/21m; 2021-10-20; zu § 323): »Die Zugehörigkeit der Waffen-SS zu den nationalsozialistischen Organisationen betrifft weder ein gesetzliches Merkmal des Verbrechens nach § 3 g VerbotsG, welches Gegenstand der bezughabenden Hauptfrage ist, noch einen in dieser oder in einer der anderen Fragen vorkommenden Ausdruck des Gesetzes. Sie bedurfte schon aus diesem Grund keiner Erläuterung im Rahmen der schriftlichen Rechtsbelehrung. Ihr (faktischer) Zusammenhang mit der Anklagetat (und Urteilstat) Tat konnte nur Gegenstand der im Anschluß an die Rechtsbelehrung vom Vorsitzenden vorzunehmenden Besprechung (§ 323 Abs 2 StPO) sein, deren inhaltliche Bekämpfung unter der Z 8 des § 345 Abs 1 StPO nicht zulässig ist.« Gerechnet in `inSchriftlicherRechtsbelehrungZuBehandeln`.
* **OGH RS0100699** (`ECLI:AT:OGH0002:1986:RS0100699`, 9Os76/85; 12Os64/04; 14Os89/07f; 12Os56/20g; 13Os85/20d; 2021-02-17; zu § 323): »Eine Teilnahme der Parteien an der nach § 323 StPO vorzunehmenden Rechtsbelehrung und anschließenden Besprechung der einzelnen Fragen ist nach den Intentionen des Gesetzes nicht zulässig.« Gerechnet in `teilnahmeAnDerRechtsbelehrung`.
* **OGH RS0117997** (`ECLI:AT:OGH0002:2003:RS0117997`, 11Os79/03; 12Os91/17z; 14Os98/19x; 2020-01-14; zu § 323): »Die Beschwerdebehauptung, der Vorsitzende sei im Rahmen der Rechtsbelehrung von deren Niederschrift (§ 323 Abs 1 StPO) abgewichen, ohne dass die Abweichung in einem Anhang beigefügt worden wäre, bringt nur eine allfällige Verletzung der nicht unter Nichtigkeitssanktion stehenden Vorschrift des § 323 Abs 1 zweiter Satz StPO, aber noch keine Unrichtigkeit der Rechtsbelehrung zum Ausdruck.« Gerechnet in `nichtigkeitWegenFehlendemAnhang`.
* **OGH RS0100711** (`ECLI:AT:OGH0002:1979:RS0100711`, 12Os97/79; 12Os52/84; 9Os76/85; 14Os171/87; 12Os64/04; 11Os73/08g; 12Os23/09p; 2009-03-26; zu § 323): »Soweit der Vorsitzende bei der mündlichen Rechtsbelehrung (§ 323 StPO) von der schriftlichen (§ 321 StPO) abweicht und dies auch ordnungsgemäß protokolliert, dies somit Bestandteil der schriftlichen Rechtsbelehrung wurde, unterliegt die mündliche Rechtsbelehrung der Anfechtung nach § 381 Abs 1 Z 8 StPO.« Rechtssatz zu früherer Fassung (er nennt § 381 Abs 1 Z 8 der früheren Zählung). Gerechnet in `anfechtbarNachZ8`.

Gelesen und nicht übernommen:
* RS0113270 (OGH, zu § 321): Gerechnet in `StPO.FragenArtenGeschworene` (`vorsatzAusdruecklichZuNennen`).
* RS0119549 (OGH, zu § 321): Eine ordnungsgemäße Ausführung der Instruktionsrüge verlangt den Vergleich der erteilten Belehrung mit dem nach § 321 Abs 2 erforderlichen Inhalt; das betrifft die Darstellung der Nichtigkeitsbeschwerde (§ 345, nicht in diesem Paket).
* RS0100695 (OGH, zu § 321): Die Rechtsbelehrung ist stets nach ihrem gesamten Inhalt zu prüfen; ein Prüfungsmaßstab für das Rechtsmittel ohne Eingabe und Rechenregel.
* RS0105685 (OGH, zu § 323): Entscheidung der Europäischen Kommission für Menschenrechte zu den Ausnahmen von der Öffentlichkeit; betrifft Art 6 EMRK, nicht die Rechtsbelehrung.

## Spannungen

### Nicht verlesene Vernehmungsprotokolle im Beratungszimmer: Ordnungsvorschrift oder Umgehung des § 252
**Art:** Einschränkung

**Wortlaut:** § 322 Satz 2: „Der Vorsitzende läßt die Anklageschrift, den gemäß § 244 Abs. 1 vorgelesenen Beschluss des Oberlandesgerichts, die Beweisgegenstände, Augenscheinsprotokolle und die übrigen Akten mit Ausnahme der in der Hauptverhandlung nicht vorgelesenen Vernehmungsprotokolle in das Beratungszimmer schaffen.“ (NOR40093297)

**Rechtsprechung:** OGH RS0108844 (`ECLI:AT:OGH0002:1997:RS0108844`), zuletzt 2003-02-11: »Wurden in der Hauptverhandlung nicht verlesene, nichtige Zeugenvernehmungsprotokolle des Vorverfahrens und ersten Rechtsganges entgegen der Ordnungsvorschrift des § 322 StPO in das Beratungszimmer der Geschworenen verschafft, wurde dadurch keine Nichtigkeit nach § 345 Abs 1 StPO, also weder nach Z 3 noch nach Z 4, bewirkt.« Dagegen OGH RS0118038 (`ECLI:AT:OGH0002:2003:RS0118038`), zuletzt 2020-12-28: »Wurden den Geschworenen in der Hauptverhandlung nicht vorgekommene Aussageprotokolle überlassen, kann eine darin gelegene Umgehung im Sinn des § 252 Abs 4 StPO aus § 345 Abs 1 Z 4 StPO gerügt werden, soweit die Protokolle den Geschworenen auch bekannt geworden sind.«

**Modell:** Die beiden Rechtssätze stehen in Spannung: Nach dem älteren (RS0108844, zusammen mit RS0100697: ‚Ein Verstoß gegen § 322 StPO ist nicht mit Nichtigkeit bedroht‘) bewirkt das Verschaffen der nicht verlesenen Protokolle keine Nichtigkeit; nach dem jüngeren (RS0118038) kann die Umgehung des § 252 Abs 4 gerügt werden, soweit die Protokolle den Geschworenen bekannt geworden sind. Das Modell nimmt die Lesart als Eingabe (`Lesart322`); bei der ersten ist die Nichtigkeit ausgeschlossen, bei der zweiten richtet sie sich nach der Rechnung des § 252 Abs 4 (`StPO.VerlesungProtokolle.nichtigkeitWegenUmgehung`), und zwar mit der Eingabe, ob die Protokolle bekannt wurden. Ein Beispiel: `nichtigkeitWegenAktenImBeratungszimmer .ordnungsvorschrift true .ja` ist ausgeschlossen, `nichtigkeitWegenAktenImBeratungszimmer .umgehungVon252 true .ja` besteht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚die übrigen Akten‘ (§ 322 Satz 2):** Der Text nennt die Gegenstände abschließend und nimmt nur die nicht vorgelesenen Vernehmungsprotokolle aus; ob ein verlesenes Vernehmungsprotokoll zu den ‚übrigen Akten‘ zählt, sagt der Text nicht; das Modell rechnet es als zu schaffend, weil nur die nicht vorgelesenen ausgenommen sind.
* **‚Beratung mit den übrigen Mitgliedern‘ (§ 321 Abs 1 Satz 1):** Der Text sagt nicht, was geschieht, wenn der Vorsitzende nicht beraten hat; das Modell gibt dafür ‚nicht geregelt‘.
* **‚Parteien‘ (§ 323):** Der Text sagt nichts über die Anwesenheit bei der Rechtsbelehrung; die Unzulässigkeit der Teilnahme der Parteien und des Verteidigers beruht auf RS0100699 und RS0100698 (der zweite stützt sich auf § 322).

## Befunde

* **Inhalt und Mängel (`belehrung_321_beispiele`):** Der Vorsitzende verfasst nach Beratung mit den übrigen Mitgliedern; alle vier Inhalte je Frage sind nötig; unrichtig ist die Belehrung, wenn Inhalt fehlt, undeutlich oder widersprüchlich ist, bloße Unvollständigkeit macht nicht nichtig.
* **Akten (`akten_322_beispiele`):** Alle genannten Akten werden geschafft, nicht vorgelesene Vernehmungsprotokolle nicht; die Folgen hängen von der Lesart ab.
* **Erteilung und Besprechung (`besprechung_323_beispiele`):** Die Belehrung wird im Beratungszimmer erteilt; Abweichung führt zum Anhang; die Besprechung führt die Merkmale auf den Sachverhalt zurück, würdigt aber keine Beweismittel; die Besprechung ist nicht nach Z 8 anfechtbar; die Niederschrift geht an den Obmann.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 53 Mutanten, 53 gültig, 53 getötet, 0 überlebt, 0 ungültig. Definitionen ohne gültigen Mutanten: `nichtigkeitWegenMangel`, `insBeratungszimmerZuSchaffen`, `teilnahmeAnDerRechtsbelehrung`, `besprechungsinhalt`, `inSchriftlicherRechtsbelehrungZuBehandeln`, `ergaenzungDerBelehrung` (Aufzählungen, `match` und Eingaben über `vonWertungHinreichend`).

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 321, 322, 323 StPO, OGH RS0098508, RS0100804, RS0123256, RS0100900, RS0125362, RS0100819, RS0100859, RS0118038, RS0133492, RS0100697, RS0108844, RS0100698, RS0100716, RS0116640, RS0100843, RS0100764, RS0125434, RS0079810, RS0100699, RS0117997, RS0100711 | `belehrung_321_beispiele`, `akten_322_beispiele`, `besprechung_323_beispiele`

namespace AustrianLawLean.StPO.RechtsbelehrungGeschworene

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Rolle)
open AustrianLawLean.StPO.FragenFestsetzung (FragenOrgan)
open AustrianLawLean.StPO.VerlesungProtokolle (nichtigkeitWegenUmgehung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 321: Rechtsbelehrung -/

/-- § 321 Abs 1 Satz 1: Der Vorsitzende verfasst nach Beratung mit den übrigen Mitgliedern des Schwurgerichtshofs die den Geschworenen zu erteilende Rechtsbelehrung: Verfasst sie der Vorsitzende nach der Beratung, ist die Vorschrift erfüllt (`besteht`); für andere Organe und ohne Beratung sagt der Satz nichts (`nichtGeregelt`).
    * @key p321/abs1/satz1 -/
def verfasstRechtsbelehrung (verfasser : FragenOrgan) (beratungMitUebrigenMitgliedern : Bool) : Ausgang :=
  if verfasser = FragenOrgan.vorsitzender && beratungMitUebrigenMitgliedern then .besteht else .nichtGeregelt

/-- § 321 Abs 1 Satz 2: Das Schriftstück ist vom Vorsitzenden zu unterfertigen und dem Protokoll über die Hauptverhandlung anzuschließen: Sind beide Pflichten erfüllt, besteht die Vorschrift (`besteht`), sonst nicht (`ausgeschlossen`); eine Rechtsfolge nennt der Text nicht.
    * @key p321/abs1/satz2 -/
def schriftstueckErfuellt (vomVorsitzendenUnterfertigt demProtokollAngeschlossen : Bool) : Ausgang :=
  if vomVorsitzendenUnterfertigt && demProtokollAngeschlossen then .besteht else .ausgeschlossen

/-- § 321 Abs 2 (mit RS0100804): Die Rechtsbelehrung muss, für jede Frage gesondert, eine Darlegung der gesetzlichen Merkmale der strafbaren Handlung, auf die die Haupt- oder Eventualfrage gerichtet ist, sowie eine Auslegung der in den einzelnen Fragen vorkommenden Ausdrücke des Gesetzes enthalten und das Verhältnis der einzelnen Fragen zueinander sowie die Folgen der Bejahung oder Verneinung jeder Frage klarlegen: Sind alle vier Inhalte für jede gestellte Frage gesondert enthalten, ist die Vorschrift erfüllt (`besteht`); fehlt einer, ist sie nicht erfüllt (`ausgeschlossen`).
    * @key p321/abs2
    * Rechtsprechung zu § 321. -/
def inhaltDerRechtsbelehrung (merkmaleDerHauptOderEventualfrageDargelegt auslegungDerAusdruecke verhaeltnisDerFragenKlargelegt folgenDerBejahungOderVerneinungKlargelegt jedeGestellteFrageGesondert : Bool) : Ausgang :=
  if merkmaleDerHauptOderEventualfrageDargelegt && auslegungDerAusdruecke && verhaeltnisDerFragenKlargelegt && folgenDerBejahungOderVerneinungKlargelegt && jedeGestellteFrageGesondert then .besteht
  else .ausgeschlossen

/-- Die Mängel einer Rechtsbelehrung nach der Rechtsprechung. -/
inductive Belehrungsmangel where
  /-- Inhalt fehlt, der nach dem gesetzlichen Programm des § 321 Abs 2 erforderlich ist (RS0125362). -/
  | fehltImGesetzlichenProgramm
  /-- Sie ist aus Sicht maßgerechter Laienrichter undeutlich (RS0125362). -/
  | undeutlich
  /-- Sie ist in sich widersprüchlich (RS0125362). -/
  | widerspruechlich
  /-- Sie ist bloß unvollständig, ohne dass nach dem gesetzlichen Programm erforderlicher Inhalt fehlt (RS0100819). -/
  | blossUnvollstaendig
  /-- Der Hinweis auf die Möglichkeit, Fragen nur teilweise zu beantworten (§ 330 Abs 2), fehlt (RS0123256). -/
  | hinweisAufTeilweiseBeantwortungFehlt
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0125362, RS0100819, RS0123256) zu § 321: Gegenüber dem gesetzlichen Programm ist die Rechtsbelehrung jedenfalls unrichtig, insoweit sie fehlt, aus Sicht maßgerechter Laienrichter undeutlich oder in sich widersprechend ist; nur die unrichtige, nicht auch die bloß unvollständige Rechtsbelehrung begründet Nichtigkeit nach § 345 Z 8; das Fehlen eines Hinweises auf die Möglichkeit, Fragen nur teilweise zu beantworten (§ 330 Abs 2), steht nicht unter Nichtigkeitssanktion. Bei fehlendem Inhalt, Undeutlichkeit und Widerspruch tritt die Nichtigkeit ein (`besteht`), bei bloßer Unvollständigkeit und beim fehlenden Hinweis auf § 330 Abs 2 nicht (`ausgeschlossen`).
    * Rechtsprechung zu § 321. -/
def nichtigkeitWegenMangel : Belehrungsmangel → Ausgang
  | .fehltImGesetzlichenProgramm | .undeutlich | .widerspruechlich => .besteht
  | .blossUnvollstaendig | .hinweisAufTeilweiseBeantwortungFehlt => .ausgeschlossen

/-- Rechtsprechung (RS0100900) zu § 321: Das Unterbleiben einer Rechtsbelehrung über das Verhältnis von Fragen zueinander kann, zumal wenn sich das Verhältnis auch nicht aus dem Fragenschema selbst ergibt, bei den Geschworenen zu einer für ihren Wahrspruch relevanten Unklarheit führen und damit eine Unklarheit der Rechtsbelehrung bedeuten: Ist die Belehrung darüber unterblieben und ergibt sich das Verhältnis nicht aus dem Fragenschema, liegt eine Unklarheit vor (`besteht`, hinreichende Bedingung); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 321. -/
def unklarheitDurchUnterbliebeneBelehrungUeberVerhaeltnis (belehrungUeberVerhaeltnisUnterblieben verhaeltnisAusFragenschemaErkennbar : Bool) : Ausgang :=
  if belehrungUeberVerhaeltnisUnterblieben && !verhaeltnisAusFragenschemaErkennbar then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0098508) zu § 321: Die den Geschworenen erteilte Rechtsbelehrung hat keine Beweisgrundsätze, insbesondere keinen Hinweis darauf, dass im Zweifelsfall mit einem Freispruch vorzugehen sei, zu enthalten: Enthält sie solche, ist das nicht vorgesehen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 321. -/
def beweisgrundsatzInDerBelehrung (enthaeltBeweisgrundsatz : Bool) : Ausgang :=
  if enthaeltBeweisgrundsatz then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100859) zu § 321: Es ist grundsätzlich unzulässig, die Geschworenen mit Ausführungen über strittige oder unterschiedliche Lehrmeinungen oder eine im Lauf der Zeit schwankende Rechtsprechung zu belasten; den Geschworenen darf nur eine einzige Rechtsansicht mitgeteilt werden: Enthält die Belehrung solche Ausführungen, ist das grundsätzlich unzulässig (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 321. -/
def strittigeLehrmeinungenInDerBelehrung (enthaeltAusfuehrungenUeberStrittigeLehrmeinungenOderSchwankendeRechtsprechung : Bool) : Ausgang :=
  if enthaeltAusfuehrungenUeberStrittigeLehrmeinungenOderSchwankendeRechtsprechung then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 321. -/
theorem belehrung_321_beispiele :
    verfasstRechtsbelehrung .vorsitzender true = .besteht ∧ verfasstRechtsbelehrung .vorsitzender false = .nichtGeregelt ∧
    verfasstRechtsbelehrung .schwurgerichtshof true = .nichtGeregelt ∧
    schriftstueckErfuellt true true = .besteht ∧ schriftstueckErfuellt true false = .ausgeschlossen ∧
    schriftstueckErfuellt false true = .ausgeschlossen ∧
    inhaltDerRechtsbelehrung true true true true true = .besteht ∧ inhaltDerRechtsbelehrung false true true true true = .ausgeschlossen ∧
    inhaltDerRechtsbelehrung true false true true true = .ausgeschlossen ∧ inhaltDerRechtsbelehrung true true false true true = .ausgeschlossen ∧
    inhaltDerRechtsbelehrung true true true false true = .ausgeschlossen ∧ inhaltDerRechtsbelehrung true true true true false = .ausgeschlossen ∧
    nichtigkeitWegenMangel .fehltImGesetzlichenProgramm = .besteht ∧ nichtigkeitWegenMangel .undeutlich = .besteht ∧
    nichtigkeitWegenMangel .widerspruechlich = .besteht ∧ nichtigkeitWegenMangel .blossUnvollstaendig = .ausgeschlossen ∧
    nichtigkeitWegenMangel .hinweisAufTeilweiseBeantwortungFehlt = .ausgeschlossen ∧
    unklarheitDurchUnterbliebeneBelehrungUeberVerhaeltnis true false = .besteht ∧
    unklarheitDurchUnterbliebeneBelehrungUeberVerhaeltnis true true = .nichtGeregelt ∧
    unklarheitDurchUnterbliebeneBelehrungUeberVerhaeltnis false false = .nichtGeregelt ∧
    beweisgrundsatzInDerBelehrung true = .ausgeschlossen ∧ beweisgrundsatzInDerBelehrung false = .nichtGeregelt ∧
    strittigeLehrmeinungenInDerBelehrung true = .ausgeschlossen ∧ strittigeLehrmeinungenInDerBelehrung false = .nichtGeregelt := by
  decide

/-! ## § 322: Akten im Beratungszimmer -/

/-- § 322 Satz 1: Nach Ausfertigung der Rechtsbelehrung begibt sich der Schwurgerichtshof mit dem Schriftführer in das Beratungszimmer der Geschworenen: Nach der Ausfertigung besteht die Pflicht (`besteht`); vorher sagt der Satz nichts (`nichtGeregelt`).
    * @key p322/t1/satz1 -/
def begibtSichInBeratungszimmerDerGeschworenen (rechtsbelehrungAusgefertigt : Bool) : Ausgang :=
  if rechtsbelehrungAusgefertigt then .besteht else .nichtGeregelt

/-- Die Gegenstände, die § 322 Satz 2 nennt oder ausnimmt. -/
inductive Aktenstueck322 where
  | anklageschrift
  /-- Der Beschluss des Oberlandesgerichts, soweit er nach § 244 Abs 1 vorgelesen wurde. -/
  | vorgelesenerBeschlussDesOberlandesgerichts
  | beweisgegenstand
  | augenscheinsprotokoll
  | uebrigerAkt
  /-- Ein in der Hauptverhandlung nicht vorgelesenes Vernehmungsprotokoll. -/
  | nichtVorgelesenesVernehmungsprotokoll
  deriving DecidableEq, Repr

/-- § 322 Satz 2: Der Vorsitzende lässt die Anklageschrift, den nach § 244 Abs 1 vorgelesenen Beschluss des Oberlandesgerichts, die Beweisgegenstände, Augenscheinsprotokolle und die übrigen Akten mit Ausnahme der in der Hauptverhandlung nicht vorgelesenen Vernehmungsprotokolle in das Beratungszimmer schaffen: Die genannten Gegenstände sind zu schaffen (`besteht`), die nicht vorgelesenen Vernehmungsprotokolle nicht (`ausgeschlossen`, Ausnahme).
    * @key p322/t1/satz2 -/
def insBeratungszimmerZuSchaffen : Aktenstueck322 → Ausgang
  | .nichtVorgelesenesVernehmungsprotokoll => .ausgeschlossen
  | _ => .besteht

/-- Die Lesarten zu den Folgen, wenn nicht verlesene Protokolle in das Beratungszimmer gelangen: als bloße Ordnungsvorschrift ohne Nichtigkeit (RS0100697, RS0108844) oder als Umgehung des § 252 Abs 4 (RS0118038). -/
inductive Lesart322 where
  | ordnungsvorschrift
  | umgehungVon252
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0118038, RS0108844, RS0100697) zu § 322 (Brücke zu § 252 Abs 4, `StPO.VerlesungProtokolle.nichtigkeitWegenUmgehung`): Nach RS0108844 und RS0100697 ist die Verletzung des § 322 nicht mit Nichtigkeit bedroht (`ausgeschlossen`); nach RS0118038 kann die Umgehung des § 252 Abs 4 gerügt werden, soweit die Protokolle den Geschworenen auch bekannt geworden sind (Rechnung des § 252 Abs 4 mit der Eingabe, ob sie bekannt wurden; ‚nein‘ sagt nichts, `nichtGeregelt`). Ohne nicht vorgelesene Protokolle im Beratungszimmer sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 322. -/
def nichtigkeitWegenAktenImBeratungszimmer (l : Lesart322) (nichtVorgeleseneProtokolleImBeratungszimmer : Bool) (denGeschworenenBekanntGeworden : Wertung) : Ausgang :=
  if nichtVorgeleseneProtokolleImBeratungszimmer then
    match l with
    | .ordnungsvorschrift => .ausgeschlossen
    | .umgehungVon252 => nichtigkeitWegenUmgehung denGeschworenenBekanntGeworden
  else .nichtGeregelt

/-- Rechtsprechung (RS0133492) zu § 322: Auch wenn der Vorsitzende ein Privatgutachten des Angeklagten nicht aussondert, sondern mit den übrigen Akten in das Beratungszimmer schaffen lässt, liegt darin keine nach § 252 Abs 4 mit Nichtigkeit bedrohte Umgehung des § 252 Abs 1, denn Privatgutachten fallen von vornherein nicht unter § 252 Abs 1: Bei einem Privatgutachten ist die Nichtigkeit ausgeschlossen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 322. -/
def nichtigkeitWegenPrivatgutachtenImBeratungszimmer (istPrivatgutachtenDesAngeklagten : Bool) : Ausgang :=
  if istPrivatgutachtenDesAngeklagten then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 322, einschließlich der Brücke zu § 252 Abs 4 in der Lesart von RS0118038. -/
theorem akten_322_beispiele :
    begibtSichInBeratungszimmerDerGeschworenen true = .besteht ∧ begibtSichInBeratungszimmerDerGeschworenen false = .nichtGeregelt ∧
    insBeratungszimmerZuSchaffen .anklageschrift = .besteht ∧ insBeratungszimmerZuSchaffen .vorgelesenerBeschlussDesOberlandesgerichts = .besteht ∧
    insBeratungszimmerZuSchaffen .beweisgegenstand = .besteht ∧ insBeratungszimmerZuSchaffen .augenscheinsprotokoll = .besteht ∧
    insBeratungszimmerZuSchaffen .uebrigerAkt = .besteht ∧
    insBeratungszimmerZuSchaffen .nichtVorgelesenesVernehmungsprotokoll = .ausgeschlossen ∧
    nichtigkeitWegenAktenImBeratungszimmer .ordnungsvorschrift true .ja = .ausgeschlossen ∧
    nichtigkeitWegenAktenImBeratungszimmer .umgehungVon252 true .ja = .besteht ∧
    nichtigkeitWegenAktenImBeratungszimmer .umgehungVon252 true .nein = .nichtGeregelt ∧
    nichtigkeitWegenAktenImBeratungszimmer .umgehungVon252 true .offen = .offen ∧
    nichtigkeitWegenAktenImBeratungszimmer .umgehungVon252 false .ja = .nichtGeregelt ∧
    nichtigkeitWegenPrivatgutachtenImBeratungszimmer true = .ausgeschlossen ∧ nichtigkeitWegenPrivatgutachtenImBeratungszimmer false = .nichtGeregelt := by
  decide

/-! ## § 323: Erteilung der Rechtsbelehrung und Besprechung der Fragen -/

/-- § 323 Abs 1 Satz 1: Im Beratungszimmer der Geschworenen erteilt ihnen der Vorsitzende die Rechtsbelehrung: Erteilt sie der Vorsitzende dort, ist die Vorschrift erfüllt (`besteht`), sonst nicht (`ausgeschlossen`).
    * @key p323/abs1/satz1 -/
def rechtsbelehrungErteilt (imBeratungszimmerDerGeschworenen vomVorsitzenden : Bool) : Ausgang :=
  if imBeratungszimmerDerGeschworenen && vomVorsitzenden then .besteht else .ausgeschlossen

/-- Rechtsprechung (RS0100699, RS0100698) zu § 323: Eine Teilnahme der Parteien an der Rechtsbelehrung und der anschließenden Besprechung ist nach den Intentionen des Gesetzes nicht zulässig; die Anwesenheit des Verteidigers bei der Rechtsbelehrung liefe § 322 zuwider: Für Staatsanwaltschaft, Privatankläger, Subsidiarankläger, Angeklagten, Privatbeteiligten und Verteidiger ist die Teilnahme nicht zulässig (`ausgeschlossen`); für andere sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 323. -/
def teilnahmeAnDerRechtsbelehrung : Rolle → Ausgang
  | .staatsanwaltschaft | .privatanklaeger | .subsidiaranklaeger | .angeklagter | .privatbeteiligter | .verteidiger => .ausgeschlossen
  | _ => .nichtGeregelt

/-- § 323 Abs 1 Satz 2: Weicht der Vorsitzende dabei von der Niederschrift (§ 321 Abs 1) ab oder geht er über sie hinaus, insbesondere wegen Fragen der Geschworenen, so sind die Änderungen und Ergänzungen der Niederschrift über die Rechtsbelehrung in einem Anhang beizufügen, den der Vorsitzende unterfertigt: Bei Abweichung oder Ergänzung besteht die Pflicht zum Anhang (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p323/abs1/satz2 -/
def anhangBeizufuegen (weichtVonNiederschriftAb gehtUeberSieHinaus : Bool) : Ausgang :=
  if weichtVonNiederschriftAb || gehtUeberSieHinaus then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0117997) zu § 323 Abs 1 Satz 2: Das Fehlen des Anhangs bei einer Abweichung von der Niederschrift ist nur eine Verletzung der nicht unter Nichtigkeitssanktion stehenden Vorschrift und noch keine Unrichtigkeit der Rechtsbelehrung: Fehlt der Anhang, ist die Nichtigkeit deshalb allein ausgeschlossen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 323. -/
def nichtigkeitWegenFehlendemAnhang (anhangFehlt : Bool) : Ausgang :=
  if anhangFehlt then .ausgeschlossen else .nichtGeregelt

/-- Die Gegenstände der Besprechung des Vorsitzenden mit den Geschworenen nach § 323 Abs 2 Satz 1. -/
inductive Besprechungsinhalt323 where
  /-- Die in die Fragen aufgenommenen gesetzlichen Merkmale auf den zugrunde liegenden Sachverhalt zurückführen. -/
  | merkmaleAufSachverhaltZurueckfuehren
  /-- Die für die Beantwortung der Frage entscheidenden Tatsachen hervorheben. -/
  | entscheidendeTatsachenHervorheben
  /-- Auf die Verantwortung des Angeklagten und die durchgeführten Beweise verweisen. -/
  | aufVerantwortungUndBeweiseVerweisen
  /-- Die Beweismittel würdigen. -/
  | beweismittelWuerdigen
  /-- Die von den Geschworenen begehrten Aufklärungen geben. -/
  | aufklaerungenGeben
  deriving DecidableEq, Repr

/-- § 323 Abs 2 Satz 1: Im Anschluss an die Rechtsbelehrung bespricht der Vorsitzende mit den Geschworenen die einzelnen Fragen; er führt die in die Fragen aufgenommenen gesetzlichen Merkmale auf den ihnen zugrunde liegenden Sachverhalt zurück, hebt die für die Beantwortung der Frage entscheidenden Tatsachen hervor, verweist auf die Verantwortung des Angeklagten und auf die in der Hauptverhandlung durchgeführten Beweise, ohne sich in eine Würdigung der Beweismittel einzulassen, und gibt die von den Geschworenen etwa begehrten Aufklärungen: Die ersten drei Handlungen und die Aufklärungen sind vorgesehen (`besteht`), die Würdigung der Beweismittel ist ausgeschlossen (`ausgeschlossen`).
    * @key p323/abs2/satz1 -/
def besprechungsinhalt : Besprechungsinhalt323 → Ausgang
  | .merkmaleAufSachverhaltZurueckfuehren | .entscheidendeTatsachenHervorheben | .aufVerantwortungUndBeweiseVerweisen | .aufklaerungenGeben => .besteht
  | .beweismittelWuerdigen => .ausgeschlossen

/-- Rechtsprechung (RS0100843, RS0100764, RS0079810) zu § 323 Abs 2: Das Zurückführen der in die Fragen aufgenommenen gesetzlichen Merkmale auf den zugrunde liegenden Sachverhalt ist nicht Gegenstand der schriftlichen Rechtsbelehrung, sondern Aufgabe der Besprechung; der faktische Zusammenhang mit der Anklagetat braucht keine Erläuterung in der schriftlichen Belehrung: Das Zurückführen gehört nicht in die schriftliche Rechtsbelehrung (`ausgeschlossen`); für die anderen Gegenstände sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 323. -/
def inSchriftlicherRechtsbelehrungZuBehandeln : Besprechungsinhalt323 → Ausgang
  | .merkmaleAufSachverhaltZurueckfuehren => .ausgeschlossen
  | _ => .nichtGeregelt

/-- § 323 Abs 2 Satz 2: Der Vorsitzende bespricht mit den Geschworenen das Wesen der freien Beweiswürdigung (§ 258 Abs 2): Im Anschluss an die Rechtsbelehrung besteht die Pflicht (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p323/abs2/satz2 -/
def freieBeweiswuerdigungZuBesprechen (imAnschlussAnDieRechtsbelehrung : Bool) : Ausgang :=
  if imAnschlussAnDieRechtsbelehrung then .besteht else .nichtGeregelt

/-- § 323 Abs 2 Satz 3 (zu § 162): Ist einem Zeugen nach § 162 gestattet worden, bestimmte Fragen nicht zu beantworten, so fordert der Vorsitzende die Geschworenen auf, insbesondere zu prüfen, ob ihnen und den Beteiligten ausreichend Gelegenheit geboten war, sich mit der Glaubwürdigkeit des Zeugen und der Beweiskraft seiner Aussage auseinanderzusetzen: Wurde die Gestattung erteilt, besteht die Pflicht zur Aufforderung (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p323/abs2/satz3 -/
def aufforderungZurPruefungDerGelegenheit (gestattungNachParagraph162Erteilt : Bool) : Ausgang :=
  if gestattungNachParagraph162Erteilt then .besteht else .nichtGeregelt

/-- Wer eine Belehrung oder eine Niederschrift erhält. -/
inductive Belehrungsempfaenger where
  | obmann
  | anderesMitglied
  deriving DecidableEq, Repr

/-- § 323 Abs 2 Satz 4: Der Vorsitzende belehrt ferner den Obmann der Geschworenen über die ihm obliegenden Aufgaben, insbesondere über den Vorgang bei der Abstimmung und Aufzeichnung ihres Ergebnisses: Die Belehrung gilt dem Obmann (`besteht`); für andere Mitglieder sagt der Satz nichts (`nichtGeregelt`).
    * @key p323/abs2/satz4 -/
def belehrungUeberAufgaben (e : Belehrungsempfaenger) : Ausgang :=
  if e = .obmann then .besteht else .nichtGeregelt

/-- § 323 Abs 3 Satz 1: Am Schluss seines Vortrags überzeugt sich der Vorsitzende, ob seine Belehrung von den Geschworenen verstanden worden ist, und ergänzt sie, wenn es zur Behebung von Zweifeln erforderlich ist: Ist die Ergänzung zur Behebung von Zweifeln erforderlich, ist sie vorzunehmen (hinreichende Bedingung, `besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p323/abs3/satz1 -/
def ergaenzungDerBelehrung (zurBehebungVonZweifelnErforderlich : Wertung) : Ausgang :=
  vonWertungHinreichend zurBehebungVonZweifelnErforderlich

/-- § 323 Abs 3 Satz 2: Der Vorsitzende übergibt sodann dem Obmann der Geschworenen die Niederschrift der Rechtsbelehrung und des allfälligen Anhangs zu ihr: Die Übergabe gilt dem Obmann (`besteht`); für andere Mitglieder sagt der Satz nichts (`nichtGeregelt`).
    * @key p323/abs3/satz2 -/
def niederschriftAnDenObmann (e : Belehrungsempfaenger) : Ausgang :=
  if e = .obmann then .besteht else .nichtGeregelt

/-- Was nach § 345 Abs 1 Z 8 angefochten wird. -/
inductive Belehrungsteil where
  /-- Die schriftliche Rechtsbelehrung nach § 321. -/
  | schriftlicheRechtsbelehrung
  /-- Die mündliche Rechtsbelehrung nach § 323 Abs 1. -/
  | muendlicheRechtsbelehrung
  /-- Die Besprechung der Fragen nach § 323 Abs 2. -/
  | besprechung
  /-- Sonstige Äußerungen des Vorsitzenden. -/
  | sonstigeAeusserungen
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0100716, RS0100843, RS0125434, RS0100711) zu § 323: Gegenstand des Nichtigkeitsgrundes des § 345 Abs 1 Z 8 ist nur die den Geschworenen zu erteilende Rechtsbelehrung, nicht der Inhalt der Besprechung nach § 323 Abs 2 und nicht sonstige Äußerungen des Vorsitzenden (deren Inhalt keinen aktenmäßigen Niederschlag findet); weicht der Vorsitzende bei der mündlichen Rechtsbelehrung von der schriftlichen ab und wird dies ordnungsgemäß protokolliert, wird das Bestandteil der schriftlichen Rechtsbelehrung und unterliegt der Anfechtung. Die schriftliche Rechtsbelehrung ist anfechtbar (`besteht`), die mündliche, wenn die Abweichung ordnungsgemäß protokolliert ist (`besteht`; sonst `nichtGeregelt`), die Besprechung und sonstige Äußerungen nicht (`ausgeschlossen`).
    * Rechtsprechung zu § 323. -/
def anfechtbarNachZ8 (t : Belehrungsteil) (abweichungOrdnungsgemaessProtokolliert : Bool) : Ausgang :=
  match t with
  | .schriftlicheRechtsbelehrung => .besteht
  | .muendlicheRechtsbelehrung => if abweichungOrdnungsgemaessProtokolliert then .besteht else .nichtGeregelt
  | .besprechung | .sonstigeAeusserungen => .ausgeschlossen

/-- Rechtsprechung (RS0125434) zu § 323: Die Rechtsbelehrung kann nach ständiger Judikatur nur insofern angefochten werden, als sie Fragen betrifft, die den Geschworenen tatsächlich gestellt worden sind (notwendige Bedingung): Betrifft sie keine gestellte Frage, ist die Anfechtung ausgeschlossen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 323. -/
def anfechtungNurFuerGestellteFragen (betrifftTatsaechlichGestellteFrage : Bool) : Ausgang :=
  if betrifftTatsaechlichGestellteFrage then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0116640) zu § 323: Eine Einflussnahme auf die Beweiswürdigung der Geschworenen im Rahmen der Rechtsbelehrung ist unter dem Aspekt der Nichtigkeitsdrohung des § 345 Abs 1 Z 8 unbeachtlich: Bei einer solchen Einflussnahme ist die Nichtigkeit nach Z 8 ausgeschlossen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 323. -/
def einflussAufBeweiswuerdigungImRahmenDerBelehrung (einflussnahmeAufBeweiswuerdigung : Bool) : Ausgang :=
  if einflussnahmeAufBeweiswuerdigung then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 323. -/
theorem besprechung_323_beispiele :
    rechtsbelehrungErteilt true true = .besteht ∧ rechtsbelehrungErteilt false true = .ausgeschlossen ∧
    rechtsbelehrungErteilt true false = .ausgeschlossen ∧
    teilnahmeAnDerRechtsbelehrung .verteidiger = .ausgeschlossen ∧ teilnahmeAnDerRechtsbelehrung .staatsanwaltschaft = .ausgeschlossen ∧
    teilnahmeAnDerRechtsbelehrung .angeklagter = .ausgeschlossen ∧ teilnahmeAnDerRechtsbelehrung .privatbeteiligter = .ausgeschlossen ∧
    teilnahmeAnDerRechtsbelehrung .privatanklaeger = .ausgeschlossen ∧ teilnahmeAnDerRechtsbelehrung .subsidiaranklaeger = .ausgeschlossen ∧
    teilnahmeAnDerRechtsbelehrung .zeuge = .nichtGeregelt ∧
    anhangBeizufuegen true false = .besteht ∧ anhangBeizufuegen false true = .besteht ∧ anhangBeizufuegen false false = .nichtGeregelt ∧
    nichtigkeitWegenFehlendemAnhang true = .ausgeschlossen ∧ nichtigkeitWegenFehlendemAnhang false = .nichtGeregelt ∧
    besprechungsinhalt .merkmaleAufSachverhaltZurueckfuehren = .besteht ∧ besprechungsinhalt .entscheidendeTatsachenHervorheben = .besteht ∧
    besprechungsinhalt .aufVerantwortungUndBeweiseVerweisen = .besteht ∧ besprechungsinhalt .aufklaerungenGeben = .besteht ∧
    besprechungsinhalt .beweismittelWuerdigen = .ausgeschlossen ∧
    inSchriftlicherRechtsbelehrungZuBehandeln .merkmaleAufSachverhaltZurueckfuehren = .ausgeschlossen ∧
    inSchriftlicherRechtsbelehrungZuBehandeln .aufklaerungenGeben = .nichtGeregelt ∧
    freieBeweiswuerdigungZuBesprechen true = .besteht ∧ freieBeweiswuerdigungZuBesprechen false = .nichtGeregelt ∧
    aufforderungZurPruefungDerGelegenheit true = .besteht ∧ aufforderungZurPruefungDerGelegenheit false = .nichtGeregelt ∧
    belehrungUeberAufgaben .obmann = .besteht ∧ belehrungUeberAufgaben .anderesMitglied = .nichtGeregelt ∧
    ergaenzungDerBelehrung .ja = .besteht ∧ ergaenzungDerBelehrung .nein = .nichtGeregelt ∧ ergaenzungDerBelehrung .offen = .offen ∧
    niederschriftAnDenObmann .obmann = .besteht ∧ niederschriftAnDenObmann .anderesMitglied = .nichtGeregelt ∧
    anfechtbarNachZ8 .schriftlicheRechtsbelehrung false = .besteht ∧ anfechtbarNachZ8 .muendlicheRechtsbelehrung true = .besteht ∧
    anfechtbarNachZ8 .muendlicheRechtsbelehrung false = .nichtGeregelt ∧ anfechtbarNachZ8 .besprechung true = .ausgeschlossen ∧
    anfechtbarNachZ8 .sonstigeAeusserungen true = .ausgeschlossen ∧
    anfechtungNurFuerGestellteFragen false = .ausgeschlossen ∧ anfechtungNurFuerGestellteFragen true = .nichtGeregelt ∧
    einflussAufBeweiswuerdigungImRahmenDerBelehrung true = .ausgeschlossen ∧ einflussAufBeweiswuerdigungImRahmenDerBelehrung false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.RechtsbelehrungGeschworene
