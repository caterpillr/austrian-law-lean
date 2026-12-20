import AustrianLawLean.StPO.VerlesungProtokolle
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Urteilsgrundlage, Beweiswürdigung und Freispruch (§§ 258, 259 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 258 (`NOR40093226`), § 259 (`NOR40093230`).

Das Modul rechnet, **worauf das Gericht sein Urteil stützen darf** (§ 258 Abs 1: nur auf das, was in der Hauptverhandlung vorgekommen ist; Aktenstücke nur, soweit sie verlesen oder vorgetragen wurden; die Brücke zu `VerlesungProtokolle.inDerHauptverhandlungVorgekommen`), **nach welchem Maßstab es Tatsachen als erwiesen annimmt** (§ 258 Abs 2 Satz 2: freie, aus der Prüfung aller Beweismittel gewonnene Überzeugung, keine gesetzlichen Beweisregeln), **wann der Freispruch zu fällen ist** (§ 259 Z 1 bis 3: Anklage ohne oder gegen den Willen des Anklägers, Rücktritt des Anklägers, Freispruch in der Sache) und **wovon nicht freizusprechen ist** (nur von der Tat, nicht von einer rechtlichen Kategorie). Der Schuldspruch folgt in `Schuldspruch` (§§ 260, 267).

Zitate:
* **§ 258 StPO:**
  * § 258 Abs 1 Satz 1: „Das Gericht hat bei der Urteilsfällung nur auf das Rücksicht zu nehmen, was in der Hauptverhandlung vorgekommen ist.“
  * § 258 Abs 1 Satz 2: „Aktenstücke können nur insoweit als Beweismittel dienen, als sie bei der Hauptverhandlung vorgelesen oder vom Vorsitzenden vorgetragen (§ 252 Abs. 2a) worden sind.“
  * § 258 Abs 2 Satz 1: „Das Gericht hat die Beweismittel auf ihre Glaubwürdigkeit und Beweiskraft sowohl einzeln als auch in ihrem inneren Zusammenhange sorgfältig und gewissenhaft zu prüfen.“
  * § 258 Abs 2 Satz 2: „Über die Frage, ob eine Tatsache als erwiesen anzunehmen sei, entscheiden die Richter nicht nach gesetzlichen Beweisregeln, sondern nur nach ihrer freien, aus der gewissenhaften Prüfung aller für und wider vorgebrachten Beweismittel gewonnenen Überzeugung.“
  * § 258 Abs 3: „Bei der Beurteilung der Aussage eines Zeugen, dem nach § 162 gestattet worden ist, bestimmte Fragen nicht zu beantworten, ist insbesondere zu prüfen, ob dem Gericht und den Beteiligten ausreichend Gelegenheit geboten war, sich mit der Glaubwürdigkeit des Zeugen und der Beweiskraft seiner Aussage auseinanderzusetzen.“
* **§ 259 StPO:**
  * § 259 Satz 1: „Der Angeklagte wird durch Urteil des Schöffengerichts von der Anklage freigesprochen:“
  * § 259 Z 1: „wenn sich zeigt, daß das Strafverfahren ohne den Antrag eines gesetzlich berechtigten Anklägers eingeleitet oder gegen dessen Willen fortgesetzt worden sei;“
  * § 259 Z 2: „wenn der Ankläger nach Eröffnung der Hauptverhandlung und ehe das Schöffengericht sich zur Schöpfung des Urteiles zurückzieht, von der Anklage zurücktritt;“
  * § 259 Z 3: „wenn das Schöffengericht erkennt, daß die der Anklage zugrunde liegende Tat vom Gesetze nicht mit Strafe bedroht oder der Tatbestand nicht hergestellt oder nicht erwiesen sei, daß der Angeklagte die ihm zur Last gelegte Tat begangen habe, oder daß Umstände vorliegen, durch die die Strafbarkeit aufgehoben oder die Verfolgung aus anderen als den unter Z. 1 und 2 angegebenen Gründen ausgeschlossen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 258: 257 Treffer, 10 gelesen; § 259: 88 Treffer, 10 gelesen. Nicht abgefragt: die übrigen 247 Treffer zu § 258 und 78 zu § 259, VwGH und VfGH.

* **OGH RS0121833** (`ECLI:AT:OGH0002:2007:RS0121833`, 13Os15/07s; 15Os4/11v; 15Os4/18d; 15Os39/19b; 15Os52/25y (15Os53/25w; 15Os54/25t); 15Os52/26z (15Os53/26x); 15Os103/26z; 2026-10-19; zu § 258): »Bei Unterlassen des von § 252 Abs 2a StPO verlangten Vortrages sind Aktenbestandteile nicht im Sinne des § 258 Abs 1 StPO in der Hauptverhandlung vorgekommen. Die bloße Kenntnis dieser Aktenbestandteile durch die Parteien des Strafverfahrens genügt weder dem Grundsatz der Öffentlichkeit noch demjenigen der Mündlichkeit der Hauptverhandlung, konnten doch solcherart weder Zuhörer noch beisitzender Richter und Schöffen vom Inhalt der Schriftstücke Kenntnis erlangen (vgl Art 6 Abs 1 MRK).«
  Gerechnet in `VerlesungProtokolle.inDerHauptverhandlungVorgekommen` und hier über die Brücke `aktenstueckAlsBeweismittel` (Abs 1 Satz 2).
* **OGH RS0111533** (`ECLI:AT:OGH0002:1998:RS0111533`, 14Os129/98; 13Os136/99; 13Os153/99; 15Os181/99; 14Os8/00; 14Os31/01; 12Os41/02; 13Os28/02; 14Os143/01; 14Os8/03; 13Os48/03; 15Os94/03; 13Os96/03; 13Os151/03; 14Os27/04; 14Os93/04; 11Os77/04; 12Os132/04; 11Os132/04; 12Os59/05a; 14Os19/05h; 11Os36/05m; 12Os14/06k; 12Os20/06t; 12Os23/09p; 15Os103/09z; 13Os97/09b; 13Os36/10h; 15Os4/11v; 13Os52/11p; 11Os120/11y; 11Os125/12k; 13Os76/12v; 14Os79/12t; 15Os1/13f; 15Os52/13f; 11Os31/14i; 14Os27/14y; 11Os84/14h; 15Os88/16d; 17Os27/16y; 15Os4/18d; 11Os51/18m; 15Os39/19b; 15Os90/20d; 11Os74/20x; 15Os38/22k; 12Os148/23s; 15Os82/24h; 15Os52/25y (15Os53/25w; 15Os54/25t); 15Os78/25x; 15Os154/25y; 13Os48/26x; 2026-09-23; zu § 258): »Haben beide Teile auf die tatsächliche Verlesung beziehungsweise Vorführung von in § 252 Abs 1 beziehungsweise Abs 2 StPO bezeichneten Schriftstücken beziehungsweise Aufzeichnungen verzichtet, ist die Art, wie ein solches Beweismittel in der Hauptverhandlung vorgekommen ist (§ 258 Abs 1 erster Satz StPO), einer nachträglichen Kritik aus § 281 Abs 1 Z 5 StPO entzogen. Für eine deutliche und bestimmte Bezeichnung (§ 285 Abs 1 zweiter Satz StPO) einer auf die Missachtung der Förmlichkeit des § 258 Abs 1 zweiter Satz StPO angelegten Mängelrüge (§ 281 Abs 1 Z 5 StPO) bedarf es der Behauptung, dass auf die tatsächliche Verlesung (beziehungsweise Vorführung) nicht verzichtet worden ist (WK-StPO § 281 Rz 460).«
  Gerechnet in `VerlesungProtokolle.ruegeWegenArtDesVorkommens`; für die Verlesung selbst siehe `aktenstueckAlsBeweismittel`.
* **OGH RS0127712** (`ECLI:AT:OGH0002:2012:RS0127712`, 15Os158/11s; 15Os123/12w; 11Os31/14i; 15Os123/14y; 15Os156/15b; 11Os163/15b; 11Os83/16i; 15Os88/16d; 12Os33/17w (12Os34/17t; 12Os35/17i); 11Os82/17v; 14Os106/17w; 13Os132/17m; 13Os31/18k; 15Os107/18a; 13Os80/18s; 12Os108/19b; 14Os144/19m; 15Os90/20d; 14Os34/21p; 15Os101/21y; 11Os60/21i; 14Os121/21g (14Os25/22s; 14Os26/22p); 12Os128/21x; 15Os61/22t; 13Os75/22m; 11Os54/23k (11Os55/23g; 11Os56/23d; 11Os57/23a); 15Os43/23x; 11Os38/24h; 14Os130/23h; 15Os39/24k; 14Os14/25b (14Os18/25s); 11Os28/26s; 12Os24/26k (12Os25/26g; 12Os26/26d; 12Os27/26a; 12Os28/26y); 12Os89/26v; 2026-09-15; zu § 258): »Die Zustimmung des Anklägers oder des Angeklagten zu einem Vortrag gemäß § 252 Abs 2a StPO beinhaltet deren Einverständnis (§ 252 Abs 1 Z 4 StPO), dass die vom Vortrag umfassten Aktenstücke in der Hauptverhandlung vorkommen (§ 258 Abs 1 StPO), weil der Vortrag die Verlesung oder Vorführung nach § 252 Abs 1 oder Abs 2 StPO substituiert, demnach eine Zustimmung zum Vortrag eine umfassende Willenserklärung zum Vorkommendürfen darstellt. Ein Referat nach § 252 Abs 2a StPO kann angesichts der Zustimmung von Ankläger und Angeklagtem ‑ unter diesem Gesichtspunkt ‑ daher keine Nichtigkeit bewirken.«
  Gerechnet in `VerlesungProtokolle` (Zustimmung zum Vortrag als Einverständnis mit dem Vorkommen), hier nur als Eingabe vortragZulaessig der Brücke `aktenstueckAlsBeweismittel`.
* **OGH RS0098139** (`ECLI:AT:OGH0002:1987:RS0098139`, 15Os82/87; 13Os34/01; 15Os86/02; 13Os110/02; 12Os61/03; 15Os11/04; 14Os129/05k; 11Os104/04; 11Os75/17i; 11Os44/20k; 13Os127/23k; 11Os7/25a; 14Os66/25z (14Os67/25x); 12Os93/26g; 2026-09-15; zu § 258): »Aufgabe eines Privatgutachtens ist nur, dem Angeklagten oder seinem Verteidiger eine über ihr eigenes Wissen und Können hinausgehende Information zu verschaffen und es ihnen dadurch leichter zu ermöglichen, sachdienliche Anträge an das Gericht oder entsprechende Fragen an den gerichtlich bestellten Sachverständigen zu stellen. Wird aber ein Privatgutachten in Verkennung dieses Zwecks vom Gericht in der Hauptverhandlung verlesen, dann wird es zum Gegenstand des Beweisverfahrens; sein Inhalt ist somit diesfalls nach § 258 Abs 2 StPO auf Glaubwürdigkeit und Beweiskraft zu prüfen.«
  Gerechnet in `VerlesungProtokolle.privatgutachtenWirdBeweisgegenstand` (Abs 2: Prüfung auf Glaubwürdigkeit und Beweiskraft, sobald das Privatgutachten verlesen wurde).
* **OGH RS0113209** (`ECLI:AT:OGH0002:2000:RS0113209`, 13Os6/00; 12Os41/02; 14Os129/02; 15Os143/03; 13Os153/03; Dg1/03; 14Os19/05; 12Os104/05v; 11Os141/07f; 14Bkd17/07; 15Os4/11v; 11Os108/11h; 15Os150/11i; 14Os79/12t; 13Os134/12y; 15Os1/13f; 17Os9/13x; 15Os178/13k; 14Os27/14y; 13Os78/15t; 15Os4/18d; 12Os112/17p; 12Os127/18w; 15Os39/19b; 13Os1/20a; 13Os84/19f; 11Os52/20m; 15Os2/20p; 15Os6/21b; 13Os47/21t; 11Os104/21k; 15Os98/22h; 11Os69/23s; 15Os136/23y; 15Os89/24p; 15Os35/25y (15Os44/25x); 15Os52/25y (15Os53/25w; 15Os54/25t); 13Os118/25i (13Os119/25m); 11Os16/26a; 15Os52/26z (15Os53/26x); 15Os103/26z; 2026-10-19; zu § 258): »Ein Urteil, welches die Feststellung entscheidender Tatsachen auf Beweismittel gründet, die in der Hauptverhandlung nicht vorgekommen sind (§ 258 Abs 1 StPO), ist nach § 281 Abs 1 Z 5 StPO nichtig. Die bloß illustrative Erwähnung (angeblich) nicht verlesener Aktenstücke in den Entscheidungsgründen genügt hingegen nicht. Eine Mangelhaftigkeit nach § 281 Abs 1 Z 5 StPO liegt also nur dann vor, wenn die volle Überzeugung der Tatrichter vom Vorliegen einer entscheidenden Tatsache sich auch auf das in der Hauptverhandlung nicht vorgekommene Beweismittel stützt (WK-StPO § 281 Rz 464).«
  Gerechnet in `nichtigkeitWegenNichtVorgekommenemBeweismittel` (hinreichend: Feststellung einer entscheidenden Tatsache auf ein nicht vorgekommenes Beweismittel gegründet; notwendige Bedingung, ‚nur dann‘: die volle Überzeugung stützt sich auch auf dieses Beweismittel; bloß illustrative Erwähnung genügt nicht).
* **OGH RS0098495** (`ECLI:AT:OGH0002:1950:RS0098495`, 2Os291/50; 10Os133/69; 12Os221/71; 10Os273/71; 12Os52/72; 10Os40/72; 12Os40/72; 12Os120/73; 10Os134/73; 9Os170/73; 9Os45/74; 11Os63/74; 11Os76/74; 12Os69/76; 12Os178/78; 13Os12/81; 12Os112/82; 10Os44/85; 11Os106/85; 9Os192/85; 13Os76/86; 14Os112/89; 13Os44/90; 13Os125/90; 11Os10/91; 13Os14/91; 14Os81/92; 11Os43/93 (11Os51/93); 14Os107/93; 11Os14/95; 13Os42/97; 14Os132/99; 14Os159/99; 11Os72/00; 14Os68/01; 14Os19/02; 15Os70/02; 15Os62/02; 11Os127/02; 15Os93/03; 15Os148/03; 15Os42/04; 11Os55/10p; 13Os161/11t; 13Os17/12t; 13Os28/13m; 15Os7/14i; 17Os36/14v; 11Os93/14g; 12Os155/15h; 14Os61/17b; 27Ds6/19t; 15Os94/21v; 11Os16/22w; 11Os117/22y; 12Os103/22x; 14Os125/22x; 15Os139/23i; 13Os21/26a; 15Os3/26v; 14Os106/26h; 2026-10-20; zu § 258): »Wenngleich das Gericht nach § 258 StPO in der Beweiswürdigung vollkommen freie Hand hat, so ist es doch verpflichtet, im Urteil bei sonstiger Nichtigkeit zu zeigen, dass es alle vorgekommenen entscheidenden Beweismittel gewürdigt habe, und zu erörtern, wie es über die seinen Feststellungen entgegenstehenden Beweistatsachen hinweggekommen ist (KH 2642). Ein Urteil ist daher wegen Unvollständigkeit des Ausspruches über entscheidende Tatsachen nichtig, wenn das Gericht bei der Feststellung einer entscheidenden Tatsache in der Hauptverhandlung erörterte Tatsachen oder aufgenommene Beweise mit Stillschweigen übergeht oder ungewürdigt lässt (SSt XI/21, VIII/16, VI/16 ua).«
  Gerechnet in `nichtigkeitWegenUnvollstaendigkeit` (freie Beweiswürdigung, aber Pflicht zur Würdigung aller entscheidenden Beweismittel bei sonstiger Nichtigkeit; Stillschweigen über erörterte Tatsachen oder aufgenommene Beweise bei einer entscheidenden Tatsache macht das Urteil nichtig).
* **OGH RS0124169** (`ECLI:AT:OGH0002:2008:RS0124169`, 13Os83/08t; 15Os52/12c; 15Os179/13g; 15Os44/14f; 11Os128/14d; 14Os107/16s; 14Os74/17i; 14Os76/17h; 14Os85/17g; 17Os25/17f; 11Os99/22a; 14Os104/22h; 13Os55/23x; 15Os79/26w; 2026-10-19; zu § 258): »Die Notorietät einer Tatsache entbindet zwar von einem darauf bezogenen Beweisverfahren und (außerhalb des geschworenengerichtlichen Verfahrens, wo ohnehin keine Begründungspflicht besteht) einer darüber hinausgehenden Begründung, nicht jedoch von deren Feststellung (WK-StPO § 281 Rz 348, 456).«
  Gerechnet in `notorietaetEntbindetVon` (Notorietät entbindet vom Beweisverfahren und, außerhalb des Geschworenenverfahrens, von einer weiteren Begründung, nicht von der Feststellung).
* **OGH RS0092437** (`ECLI:AT:OGH0002:1995:RS0092437`, 14Os44/95; 14Os63/00; 11Os129/02; 14Os31/03; 13Os122/03; 14Os154/03; 13Os179/03; 13Os101/05k; 14Os105/05f; 11Os119/05t; 11Os10/07s; 14Os57/07z; 13Os108/07t; 12Os190/08w; 15Os6/10m; 13Os14/11z; 15Os117/13i; 14Os127/13b; 11Os44/15b; 14Os49/15k; 12Os81/16b; 11Os65/16t; 17Os16/17g; 17Os25/17f; 15Os34/18s; 14Os49/18i; 14Os78/18d; 15Os49/18x; 15Os74/18y; 14Os62/19b; 14Os75/19i; 15Os135/19w; 14Os109/19i; 14Os9/20k; 15Os26/20t; 14Os13/20y; 23Ds3/19x; 30Ds5/19t; 21Ds1/20i; 11Os18/21p; 12Os17/21y; 28Ds6/20a; 14Os109/21t; 23Ds1/20d; 15Os9/22w; 29Ds1/20y; 28Ds10/21s; 28Ds12/21k; 23Ds7/22i; 15Os66/22b; 12Os98/22m; 13Os46/22x; 13Os80/22x; 13Os98/22v; 20Ds5/22y; 24Ds16/22w; 20Ds17/22p; 22Ds17/22b; 21Ds1/23v; 23Ds6/23v; 23Ds7/23s; 12Os20/25w; 14Os66/25z (14Os67/25x); 15Os103/25y; 13Os144/25p; 11Os36/26t; 21Ds6/25g; 11Os19/26t; 14Os140/25g (14Os25/26x); 15Os79/26w; 2026-10-19; zu § 258): »Die Beurteilung der Ernstlichkeit einer (sich ihrem Wortlaut nach als Drohung manifestierenden) Äußerung wie auch ihres Sinnes und Bedeutungsinhaltes betrifft ausschließlich eine - im Rahmen der freien Beweiswürdigung zu lösende - Tatfrage.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0092588** (`ECLI:AT:OGH0002:1966:RS0092588`, 10Os127/66; 9Os159/68; 10Os35/69; 12Os192/68; 12Os112/69; 9Os180/69; 10Os215/69; 9Os85/69; 9Os195/69; 11Os93/70; 11Os137/71; 10Os217/71; 12Os219/71; 9Os29/72; 13Os68/72; 13Os65/72; 12Os160/72; 9Os92/72; 11Os162/72; 12Os136/72; 9Os60/73; 12Os97/73; 13Os48/74; 11Os137/74; 13Os31/75; 12Os113/76; 11Os129/77; 9Os26/78; 11Os63/78; 12Os150/78; 11Os183/78; 9Os61/78 (9Os62/78); 9Os130/79; 13Os18/80; 13Os17/80; 12Os80/80; 12Os58/80; 13Os72/80; 12Os142/80; 9Os152/80; 12Os105/80; 13Os168/80; 9Os104/80; 12Os35/81; 12Os128/81; 13Os127/81; 10Os4/82; 9Os73/82; 10Os65/82; 12Os140/82; 12Os39/83 (12Os40/83); 10Os119/83; 13Os180/83; 12Os147/83; 10Os207/83; 12Os14/84; 12Os64/84; 13Os89/84; 9Os115/84; 12Os112/84; 13Os86/84; 13Os132/84; 11Os145/84; 11Os176/84; 9Os6/85; 11Os146/85; 10Os64/86; 13Os60/86; 10Os189/86; 9Os18/87 (9Os19/87); 13Os53/87; 14Os109/87; 11Os30/88; 13Os162/88; 12Os127/88; 11Os32/89; 11Os93/89; 13Os21/90 (13Os22/90); 11Os81/90; 11Os17/91; 11Os63/91 (11Os64/91); 11Os87/91 (11Os88/91); 14Os86/91; 15Os5/91; 13Os11/92 (13Os12/92); 14Os17/92; 13Os16/92; 13Os57/92; 13Os136/92 (13Os137/92); 12Os72/92; 13Os31/93; 13Os125/92; 11Os133/93; 14Os44/95; 12Os101/95; 11Os17/96 (11Os18/96); 13Os19/96 (13Os20/96); 13Os72/96; 14Os126/96; 15Os181/95; 11Os177/96; 13Os48/00; 14Os63/00; 13Os38/02; 11Os129/02; 11Os115/03; 12Os84/03; 11Os60/04; 11Os91/04; 15Os52/05v; 14Os105/05f; 11Os10/07s; 11Os18/07t; 15Os40/07g; 13Os108/07t; 11Os124/07f (11Os125/07b); 15Os6/08h (15Os7/08f); 15Os10/08x (15Os23/08h; 15Os24/08f); 15Os113/08v; 15Os15/08g (15Os148/08s; 15Os149/08p); 13Os12/09b; 12Os190/08w; 15Os172/08w (15Os173/08t); 13Os130/10g (13Os136/10i); 13Os14/11z; 15Os189/10y; 15Os5/11s; 11Os132/11p; 14Os127/13b; 14Os15/14h; 15Os66/16v; 15Os130/16f (15Os131/16b); 13Os8/18b; 13Os47/18p (13Os51/18a); 15Os33/18v; 14Os49/18i; 14Os115/19x; 14Os109/19i; 30Ds5/19t; 21Ds1/20i; 12Os17/21y; 28Ds10/21s; 14Os84/22t; 24Ds16/22w; 14Os31/23z; 15Os4/24p; 12Os140/23i; 12Os34/25d; 15Os13/26i (15Os14/26m); 15Os29/26t; 2026-09-03; zu § 258): »Die Feststellung, welchen Sinn eine Äußerung hat, ist eine solche tatsächlicher Natur, welche von mehreren nach dem Sprachgebrauch, nach den Gewohnheiten und nach dem Bildungsgrad des Sprechenden sowie nach den Begleitumständen in Betracht kommende Bedeutung einer Äußerung zukommt, hat das Gericht nach § 258 StPO festzustellen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0097283** (`ECLI:AT:OGH0002:1986:RS0097283`, 10Os137/86; 11Os196/93; 14Os77/94; 13Os181/96; 11Os178/96; 11Os55/05f; 15Os68/07z; 14Os52/07i; 14Os75/08y; 12Os31/07m; 12Os22/08i; 14Os81/08f; 13Os8/09i; 14Os73/09f; 15Os1/10a; 11Os94/11z; 11Os39/12p; 12Os8/17v; 12Os54/17h; 15Os139/18g; 14Os68/19k; 15Os77/20t; 15Os95/22t; 11Os78/23i (11Os79/23m; 11Os123/23g); 11Os61/24s; 11Os58/25a; 11Os97/26p; 14Os76/26x; 2026-10-20; zu § 258): »Ein Sachverständigengutachten ist nur dann einzuholen, wenn Umstände vorgebracht werden, deren richtige Auswertung von Fachkenntnissen abhängt, die nicht jedes Mitglied des Gerichtes besitzt (SSt 22/53). Soweit die Richter ein Beweisergebnis nach ihrer allgemeinen und fachlichen Bildung beurteilen können, bedarf es eines Sachverständigenbeweises nicht (so bereits KH 1543 ua).«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0125740** (`ECLI:AT:OGH0002:2010:RS0125740`, 12Os10/10b; 2010-03-11; zu § 259): »Aus dem Verzicht auf einen Schlussvortrag durch den Staatsanwalt kann nicht eo ipso auf einen Rücktritt von der Anklage geschlossen werden. Dazu bedürfte es eines unmissverständlichen Akts, also einer ausdrücklichen oder wenigstens sinngemäßen, aber nach dem Erklärungsinhalt eindeutigen Bekundung. Bloßes Schweigen oder der Verzicht auf ein Plädoyer beinhalten allerdings keine schlüssige Erklärung im Sinn eines Verfolgungsverzichts nach § 259 Z 2 StPO.«
  Gerechnet in `ruecktrittDurchVerhalten` (Verzicht auf den Schlussvortrag und bloßes Schweigen sind kein Rücktritt von der Anklage; nötig ist eine ausdrückliche oder wenigstens sinngemäße, nach dem Erklärungsinhalt eindeutige Bekundung).
* **OGH RS0098426** (`ECLI:AT:OGH0002:1976:RS0098426`, 10Os55/76; 13Os163/76; 9Os43/81; 13Os59/83; 9Os44/82 (9Os45/82); 9Os182/84; 10Os124/85; 10Os39/86; 12Os118/86; 11Os149/86; 12Os138/86; 10Os40/87; 11Os11/87; 15Os43/88; 11Os156/88; 14Os32/90; 11Os41/93 (11Os42/93); 11Os123/93; 15Os49/94; 11Os127/95; 15Os157/96; 14Os9/04; 14Os51/05i; 11Os114/05g; 11Os106/06g; 13Os109/07i (13Os110/07m); 12Os73/08i; 14Os148/08h; 12Os152/08g; 12Os178/10h; 11Os106/12s; 12Os7/13s; 12Os16/13i (12Os17/13m; 12Os18/13h; 12Os19/13f; 12Os20/13b); 12Os113/16h; 13Os129/17w; 11Os137/17g; 13Os42/19d; 11Os141/19y; 12Os28/20i (12Os29/20m; 12Os57/20d); 14Os66/22w (14Os87/22h); 13Os56/23v; 12Os144/25f; 13Os84/26s; 2026-10-21; zu § 259): »Bei Vorliegen eines sich aus den Bestimmungen über das internationale Strafrecht oder aus den Prinzipien des Auslieferungsverkehrs ergebenden Verfolgungshindernisses ist insbesondere dann sofort mit Freispruch und nicht bloß mit Urteilsaufhebung vorzugehen, wenn ein Auslieferungsverfahren nicht - oder nicht mehr - anhängig ist.«
  Gerechnet in `sofortigerFreispruchBeiVerfolgungshindernis` (bei einem Verfolgungshindernis aus dem internationalen Strafrecht oder dem Auslieferungsverkehr ist insbesondere dann sofort freizusprechen, wenn kein Auslieferungsverfahren mehr anhängig ist).
* **OGH RS0115553** (`ECLI:AT:OGH0002:2001:RS0115553`, 13Os114/01; 15Os100/03; 13Os43/03; 12Os100/03; 13Os149/03; 15Os110/04; 13Os12/05x; 14Os49/05w; 14Os55/05b; 11Os114/01; 14Os96/05g; 15Os25/06z; 13Os90/08x; 14Os170/08v; 14Os54/09m; 13Os41/09t; 13Os140/09a; 15Os51/10d; 13Os18/11p; 12Os62/11a; 12Os74/11s; 14Os43/14a; 14Os108/14k; 11Os100/15p; 14Os129/15z; 11Os99/16t; 22Os2/16h; 17Os25/17f; 13Os21/18i; 11Os53/18f; 15Os30/19d; 26Ds17/18a; 14Os86/19g; 11Os9/20p; 15Os11/20m; 13Os55/20t; 13Os130/21y (13Os131/21w); 15Os150/21d; 13Os49/22p; 15Os59/22y; 12Os105/22s; 15Os112/22t (15Os113/22i); 15Os98/22h; 12Os142/22g; 24Ds16/22w; 14Os96/23h; 13Os86/23f; 12Os11/24w; 13Os115/23w (13Os116/23t); 14Os20/24h; 13Os106/23x (13Os107/23v); 12Os68/24b; 15Os129/24w; 15Os12/25s; 12Os22/25i; 13Os29/25a; 14Os38/25g; 12Os39/25i; 24Ds4/24h; 14Os82/26d; 2026-09-22; zu § 259): »Vom Vorwurf, eine ideell konkurrierende strafbare Handlung begründet zu haben, ist nicht freizusprechen (Unzulässigkeit eines sogenannten Qualifikationsfreispruchs).«
  Gerechnet in `freispruchMoeglich` (kein Qualifikationsfreispruch von einer ideell konkurrierenden strafbaren Handlung).
* **OGH RS0117261** (`ECLI:AT:OGH0002:2003:RS0117261`, 13Os157/02; 15Os176/03; 13Os123/06x; 13Os122/06z; 14Os37/07h; 11Os54/07m (11Os55/07h); 11Os23/06a; 13Os5/08x; 15Os51/10d; 13Os135/10t; 14Os10/12w; 12Os24/12i; 12Os181/11a; 11Os131/12t; 15Os37/13z (15Os38/13x); 14Os183/13p; 15Os88/14a (15Os89/14y); 11Os104/15a; 14Os61/16a; 11Os76/17m; 13Os99/17h; 11Os75/17i; 14Os121/17a; 26Ds17/18a; 27Ds3/19a; 14Os94/20k; 15Os48/21d; 12Os87/21t; 15Os8/22y; 14Os116/21x; 15Os98/22h; 24Ds16/22w; 12Os28/24w; 14Os21/24f; 15Os126/24d (15Os127/24a); 15Os3/25t; 14Os38/25g; 24Ds4/24h; 11Os143/25a; 15Os41/26g; 15Os39/26p; 14Os82/26d; 2026-09-22; zu § 259): »Ein Freispruch, der keine selbständige Tat betrifft, ist verfehlt (hier: korrekt wäre das (bloße) Unterbleiben der Nennung der Gegenstände, deren Diebstahl nicht angenommen wurde, im Urteilsspruch).«
  Gerechnet in `freispruchMoeglich` (ein Freispruch, der keine selbständige Tat betrifft, ist verfehlt).
* **OGH RS0120128** (`ECLI:AT:OGH0002:2005:RS0120128`, 14Os55/05b; 13Os93/05h; 11Os117/06z; 15Os56/06h; 13Os122/06z; 12Os154/07z; 14Os30/08f; 14Os54/09m; 13Os75/09t; 15Os51/10d; 15Os79/11y; 14Os14/13k; 12Os168/11i; 14Os43/14a; 11Os59/14g; 14Os108/14k; 20Os26/15x; 11Os99/16t; 15Os124/16y; 22Os2/16h; 13Os127/16z (13Os52/17x); 14Os121/17a; 11Os8/19i; 14Os86/19g; 15Os26/20t; 13Os55/20t; 14Os59/20p; 15Os112/22t (15Os113/22i); 15Os98/22h; 12Os126/23f; 15Os40/26k; 22Ds10/25b; 12Os44/26a; 2026-08-05; zu § 259): »Einer Tat für schuldig befunden oder von der Anklage freigesprochen zu werden, ist von der StPO als kontradiktorisches Gegensatzpaar angelegt; eine dritte Möglichkeit soll für Endurteile logisch ausscheiden. Schuld- und Freispruch beziehen sich demnach nicht auf die rechtliche Kategorie (strafbare Handlung), sondern auf die Tat, also das unter Anklage gestellte historische Geschehen. Das ist der Grund, warum nach stRsp ein Subsumtionsfreispruch (sog Qualifikationsfreispruch) nicht in Frage kommt. Umso mehr ist ein Freispruch wegen eines bloßen Strafzumessungsaspektes unangebracht.«
  Gerechnet in `freispruchMoeglich` (Schuld- und Freispruch beziehen sich auf die Tat, nicht auf die rechtliche Kategorie; erst recht kein Freispruch wegen eines Strafzumessungsaspekts).
* **OGH RS0128941** (`ECLI:AT:OGH0002:2013:RS0128941`, 15Os37/13z (15Os38/13x); 12Os103/13h; 15Os88/14a (15Os89/14y); 12Os138/14g (12Os139/14d); 12Os64/15a (12Os65/15y; 12Os66/15w); 15Os84/15i; 13Os119/15x; 14Ns25/17p; 12Os27/17p (12Os42/17v); 17Os19/17y; 13Os99/17h; 14Os59/20p; 11Ns51/21w; 15Os49/21a; 15Os81/24m; 11Os113/25i; 12Os44/26a; 2026-08-05; zu § 259): »Unmittelbar aufeinander folgende Zeiträume bilden ein und dieselbe Unterhaltsverletzung; ein Freispruch von einem zeitlichen Teil dieser Tat ist daher verfehlt.«
  Gerechnet in `freispruchMoeglich` (unmittelbar aufeinander folgende Zeiträume sind eine Tat; der Freispruch von einem zeitlichen Teil ist verfehlt).
* **OGH RS0091051** (`ECLI:AT:OGH0002:1967:RS0091051`, 12Os7/67; 13Os172/73; 9Os61/76; 11Os98/75; 9Os10/86; 10Os137/85; 10Os117/86; 14Os108/87; 11Os3/88; 12Os116/88; 15Os147/88; 13Os19/89; 13Os130/92 (13Os131/92); 13Os60/94; 11Os56/94; 11Os46/95; 11Os120/96 (11Os121/96); 15Os100/97; 13Os114/01; 15Os27/02 (15Os60/02); 14Os70/03; 12Os100/03; 12Os19/06w; 12Os152/09h; 12Os74/11s; 14Os43/14a; 11Os99/16t; 15Os30/19d; 14Os86/19g; 13Os55/20t; 13Os121/21z; 15Os112/22t (15Os113/22i); 22Ds10/25b; 2026-06-10; zu § 259): »Bei Verneinung des Vorliegens der Idealkonkurrenz zweier inkriminierter Tatbestände (hier §§ 132 III und 501 StG) ist ein Freispruch gemäß dem § 259 Z 3 von dem - nach Ansicht des Gerichtes nicht verwirklichten Delikt - nicht zu fällen, sondern lediglich die weitere Deliktseignung nicht in den Schuldspruch aufzunehmen (vgl Gebert-Pallin-Pfeiffer, Judikatur zu § 281 Z 9 a StPO E Nr 20 bis 22 und zu § 288 StPO E Nr 1 b und 1 c; vgl. WK-StGB - 2 Vorbem zu § 28 bis § 31 Rz 20).«
  Gerechnet in `freispruchMoeglich` (wird die Idealkonkurrenz verneint, ist kein Freispruch zu fällen, sondern die weitere Deliktseignung nicht in den Schuldspruch aufzunehmen; ältere Rechtssatzfassung zum Strafgesetz von 1945).
* **OGH RS0143782** (`ECLI:AT:OGH0002:2026:RS0143782`, 13Os40/26w; 2026-07-22; zu § 259): »Bei Verneinung der strafrechtlichen Verbandsverantwortlichkeit lautet das Urteil nicht auf Freispruch, sondern auf Abweisung des Antrags auf Verhängung einer Verbandsgeldbuße.«
  Gerechnet in `freispruchMoeglich` (bei Verneinung der Verbandsverantwortlichkeit lautet das Urteil auf Abweisung des Antrags auf Verhängung einer Verbandsgeldbuße, nicht auf Freispruch).
* **OGH RS0098353** (`ECLI:AT:OGH0002:1980:RS0098353`, 13Os87/80; 10Os153/80; 13Os137/87; 15Os100/92 (15Os103/92); 15Os6/94; 15Os33/94 (15Os34/95; 15Os35/95); 16Bkd8/11; 23Ds4/25b; 2026-03-10; zu § 259): »Ein bestimmter Inhalt ist nur für den Schuldspruch, nämlich im § 260 Abs 1 und 2 StPO, vorgeschrieben. Daraus folgt, daß eine dem kondemnierenden Urteilssatz entsprechende Fassung des freisprechenden Urteilssatzes vom Gesetz nicht verlangt wird (vgl 9 Os 19/76, Harbich in RZ 1977,143, Roeder, System S 275 Anmerkung 1, Roeder, Lehrbuch erste und zweite Auflage, S 213 Anmerkung 2) - hier: keine Anführung von Gesetzesstellen des materiellen Rechts in der Formulierung des Freispruchs.«
  Gerechnet im Modul `Schuldspruch` (Funktion `urteilssatzInhaltVorgeschrieben`: ein bestimmter Inhalt ist nur für den Schuldspruch vorgeschrieben).
* **OGH RS0098338** (`ECLI:AT:OGH0002:1995:RS0098338`, 11Os25/95; 14Os68/25v; 2025-07-24; zu § 259): »Gegen eine Freispruch ist von den Prozeßgesetzen eine Berufung nicht eingeräumt. Eine dennoch erhobene - mit der Nichtigkeitsbeschwerde verbundene - Berufung der Staatsanwaltschaft gegen ein freisprechendes Erkenntnis ist darum zurückzuweisen.«
  Gerechnet in `berufungGegenUrteil` (gegen einen Freispruch räumen die Prozessgesetze keine Berufung der Staatsanwaltschaft ein; Entscheidung von 1995, ältere Gesetzesfassung).
* **OGH RS0127315** (`ECLI:AT:OGH0002:2011:RS0127315`, 13Os147/11h; 17Os19/12s; 11Os75/13h; 14Os90/13m; 17Os11/13s; 14Os15/14h; 15Os179/13g; 15Os12/14z; 13Os72/13g; 13Os92/13y; 14Os126/14g; 13Os74/14b; 11Os7/15m; 12Os3/15f; 12Os157/14a; 14Os144/14d; 15Os70/15f; 11Os86/15d; 15Os125/15v; 13Os67/15z; 12Os125/15x; 13Os48/15f; 12Os88/15f; 15Os97/15a; 12Os29/16f; 15Os175/15x; 12Os40/16y; 12Os1/16p; 12Os47/16b; 13Os62/16s; 12Os21/16d; 14Os82/16i; 14Os79/16y; 14Os61/16a; 14Os7/17m; 12Os4/17f; 11Os25/17m (11Os26/17h); 15Os137/16k; 13Os117/16d; 14Os31/17s; 22Ds3/17m; 25Ds2/17m; 14Os36/17a; 11Os76/17m; 14Os78/17b; 26Ds2/17v; 15Os156/17f; 12Os6/18a; 15Os18/18p; 13Os11/18v; 11Os1/18h; 14Os42/18k; 12Os67/18x; 11Os63/18a; 14Os64/18w; 12Os148/17g; 14Os121/18b; 12Os49/19a (12Os50/19y); 14Os54/19a; 13Os97/19t; 14Os19/20f; 14Os141/19w; 30Ds5/19t; 15Os30/20f; 15Os118/20x; 28Ds10/19p; 28Ds6/20a; 13Os9/21d; 13Os10/21a; 14Os90/21y; 12Os111/21x; 11Os32/22y; 14Os59/22s; 11Os82/22a; 11Os131/22g; 12Os17/23a; 13Os122/22y (13Os123/22w); 15Os67/22z (15Os68/22x); 14Os70/23k; 14Os78/23m; 15Os139/23i; 15Os145/23x; 14Os20/24h; 13Os18/24g; 14Os40/24z; 13Os76/24m; 22Ds7/24k; 13Os38/25z; 22Ds1/25d; 12Os106/25t; 14Os84/25x; 14Os121/25p; 13Os21/26a; 13Os55/26a; 15Os74/26k; 14Os61/26s; 15Os10/26y; 2026-10-19; zu § 259): »Gründet das Gericht den Freispruch auf die Verneinung der Täterschaft des Angeklagten im Zweifel zu dessen Gunsten, ohne eine Aussage zu sämtlichen Tatbestandselementen zu treffen, reicht es für den Erfolg der Nichtigkeitsbeschwerde nicht hin, einen Begründungsmangel bloß in Ansehung der getroffenen Urteilsannahme (der Negativfeststellung zur Täterschaft) aufzuzeigen. Vielmehr ist hinsichtlich jener Tatbestandsmerkmale, zu denen das Urteil keine Konstatierungen enthält, unter Berufung auf derartige Feststellungen indizierende und in der Hauptverhandlung vorgekommene Verfahrensergebnisse ein Feststellungsmangel (Z 9 lit a) geltend zu machen; fehlen die dafür nötigen Indizien, bedarf es der Geltendmachung darauf bezogener Anträge aus Z 4, wurden die fehlenden Tatbestandsmerkmale verneint, ist insoweit ein Begründungsmangel geltend zu machen.«
  Gelesen und nicht übernommen, siehe unten.

Gelesen und nicht übernommen:
* RS0092437 und RS0092588 (OGH, zu § 258): Beide ordnen die Ernstlichkeit und den Sinn einer Äußerung der Tatfrage und damit der freien Beweiswürdigung zu; das ist die Zuordnung einer Frage zur Tatsachenfeststellung ohne eigene Voraussetzung und Rechtsfolge. Rechenregeln dazu stehen in `StGB.Begriffsbestimmungen`.
* RS0097283 (OGH, zu § 258): Es sagt, wann ein Sachverständigengutachten einzuholen ist; das ist eine Einzelfallwertung (§ 126 Abs 1, siehe `StPO.SachverstaendigeDolmetscherLeichenbeschau`), keine Rechenregel zur Beweiswürdigung.
* RS0127315 (OGH, zu § 259): Es sagt, wie eine Nichtigkeitsbeschwerde gegen einen im Zweifel auf Verneinung der Täterschaft gegründeten Freispruch einzurichten ist (Feststellungsmangel statt Begründungsmangel); das ist eine Rügeanforderung des Rechtsmittelverfahrens ohne Rechtsfolge im Ablauf der Hauptverhandlung.

## Spannungen

Keine Spannung zwischen Gesetz und Rechtsprechung gefunden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nur auf das Rücksicht zu nehmen‘ in § 258 Abs 1 Satz 1:** Das Modell nimmt den Satz als Anforderung an die Urteilsgrundlage; welche Rechtsfolge ein Verstoß hat, sagt § 258 nicht (siehe `nichtigkeitWegenNichtVorgekommenemBeweismittel` für die Rechtsprechung).
* **‚Aktenstücke können nur insoweit als Beweismittel dienen‘ in § 258 Abs 1 Satz 2:** Das Modell liest das als notwendige Bedingung: Ohne Verlesung oder Vortrag ist das Aktenstück als Beweismittel ausgeschlossen; mit Verlesung oder Vortrag sagt der Satz nicht, dass es verwertet werden darf (`nichtGeregelt`, andere Verbote bleiben).
* **‚Oder‘ in Z 3:** Das Modell liest die vier Fälle der Z 3 als eigene, einander gleichrangige Gründe, von denen jeder genügt; ob sie sich überschneiden, sagt der Text nicht.

## Befunde

* **Urteilsgrundlage (`grundlage_beispiele_258`):** Nur verlesene oder vorgetragene Aktenstücke dienen als Beweismittel; die bloße Kenntnis der Parteien genügt nicht; ein nicht vorgekommenes Beweismittel macht das Urteil nur dann nichtig, wenn sich die Überzeugung auch darauf stützt; ein vorgekommenes Beweismittel (verlesen oder vorgetragen, Zustimmung zum Vortrag) schließt die Nichtigkeit aus; die Pflicht zur sorgfältigen Prüfung besteht, wenn das Beweismittel vorgekommen ist (`pruefpflichtBeweismittel`).
* **Beweiswürdigung (`beweiswuerdigung_beispiele_258`):** Gesetzliche Beweisregeln sind ausgeschlossen; der Maßstab ist die aus der Prüfung gewonnene Überzeugung; das Stillschweigen über eine entscheidende Tatsache macht das Urteil nichtig; die Notorietät entbindet vom Beweisverfahren, nicht von der Feststellung.
* **Freispruch (`freispruch_beispiele_259`):** Jeder der Gründe Z 1, Z 2 und Z 3 genügt; ein Rücktritt durch bloßes Schweigen genügt nicht; ein Freispruch kommt nur von der Tat in Betracht, nicht von einer Qualifikation, einem Zeitraum oder einem Strafzumessungsaspekt.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Das Modell rechnet nicht, ob die Überzeugung des Gerichts im Einzelfall überzeugend begründet ist. Der Rechtssatz RS0098338 (keine Berufung gegen einen Freispruch) stammt aus einer Entscheidung von 1995, vor dem Strafprozessreformgesetz; ob er für den heutigen § 283 unverändert gilt, wurde nicht geprüft (siehe Bericht, Abschnitt Offenes).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 23 Mutanten, 16 gültig, 14 getötet, 2 überlebt, 7 ungültig. Alle Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (kommutativ, auch mit ‚offen‘); sie sind gleichwertig. Der Satz `grundlage_beispiele_258` hat keinen brechenden Mutanten des Werkzeugs (seine Definitionen haben für das Werkzeug keinen gültigen Mutanten: `beruecksichtigungMoeglich`, `aktenstueckAlsBeweismittel`, `nichtigkeitWegenNichtVorgekommenemBeweismittel`, `pruefpflichtBeweismittel`, Aufzählungen und `match`); nach dem ersten Lauf wurden die bis dahin ungeprüften Eingaben `nichtGeregelt` und `offen` als Beispiele ergänzt. Von Hand gegengeprüft (sechs Mutanten): Jeder Zweig von `nichtigkeitWegenNichtVorgekommenemBeweismittel` (drei Ergebniswechsel und der Wechsel der Eingabe `nichtGeregelt` auf `ausgeschlossen`) und der Wechsel von `vonWertungHinreichend` auf `vonWertungNotwendig` in `pruefpflichtBeweismittel` bricht `grundlage_beispiele_258` beziehungsweise `beweiswuerdigung_beispiele_258`. Weitere Definitionen ohne gültigen Mutanten: `ruecktrittDurchVerhalten`, `freispruchDurchUrteil`, `freispruchNachZ2`, `freispruchMoeglich`, `berufungGegenUrteil`.

## Nicht modelliert

Nichts: Alle Sätze sind gerechnet (§ 258 Abs 2 Satz 1 in `pruefpflichtBeweismittel`).

Nicht gerechnet: die Beweiswürdigung im Einzelfall und die Rügen der Nichtigkeitsbeschwerde gegen sie.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 258, 259 StPO, OGH RS0113209, RS0098495, RS0124169, RS0125740, RS0098426, RS0115553, RS0117261, RS0120128, RS0128941, RS0091051, RS0143782, RS0098338 | `grundlage_beispiele_258`, `beweiswuerdigung_beispiele_258`, `freispruch_beispiele_259`

namespace AustrianLawLean.StPO.BeweiswuerdigungFreispruch

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VerlesungProtokolle (Vorbringensart inDerHauptverhandlungVorgekommen)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 258 Abs 1: Urteilsgrundlage -/

/-- § 258 Abs 1 Satz 1: Das Gericht hat bei der Urteilsfällung nur auf das Rücksicht zu nehmen, was in der Hauptverhandlung vorgekommen ist. Eingabe ist, ob der Gegenstand in der Hauptverhandlung vorgekommen ist (`besteht`; `ausgeschlossen`, wenn nicht): Was nicht vorgekommen ist, darf nicht berücksichtigt werden (`ausgeschlossen`); was vorgekommen ist, darf berücksichtigt werden, ohne dass der Satz es gebietet oder alle anderen Verbote aufhebt (`nichtGeregelt`).
    * @key p258/abs1/satz1 -/
def beruecksichtigungMoeglich (vorgekommenInDerHauptverhandlung : Ausgang) : Ausgang :=
  match vorgekommenInDerHauptverhandlung with
  | .besteht | .nichtGeregelt => .nichtGeregelt
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen

/-- § 258 Abs 1 Satz 2: Aktenstücke können nur insoweit als Beweismittel dienen, als sie bei der Hauptverhandlung vorgelesen oder vom Vorsitzenden vorgetragen (§ 252 Abs 2a) worden sind. Brücke zu `VerlesungProtokolle.inDerHauptverhandlungVorgekommen`: Ein Aktenstück, das nicht verlesen, nicht vorgeführt und nicht (zulässig) vorgetragen wurde, ist als Beweismittel ausgeschlossen (`ausgeschlossen`, auch bei bloßer Kenntnis der Parteien und bloßer Verlesungsfiktion, RS0121833); die Verlesung oder der zulässige Vortrag reicht für sich allein nicht aus (notwendige Bedingung, ‚nur insoweit‘): dann `nichtGeregelt`. Ist die Zulässigkeit des Vortrags offen, bleibt es `offen`.
    * @key p258/abs1/satz2 -/
def aktenstueckAlsBeweismittel (a : Vorbringensart) (vortragZulaessig : Ausgang) : Ausgang :=
  beruecksichtigungMoeglich (inDerHauptverhandlungVorgekommen a vortragZulaessig)

/-- Rechtsprechung (RS0113209) zu § 258 Abs 1: Ein Urteil, das die Feststellung entscheidender Tatsachen auf Beweismittel gründet, die in der Hauptverhandlung nicht vorgekommen sind, ist nach § 281 Abs 1 Z 5 nichtig (`besteht`); die bloß illustrative Erwähnung nicht verlesener Aktenstücke in den Entscheidungsgründen genügt nicht, die Mangelhaftigkeit liegt nur dann vor, wenn sich die volle Überzeugung der Tatrichter vom Vorliegen einer entscheidenden Tatsache auch auf das nicht vorgekommene Beweismittel stützt (notwendige Bedingung: ohne diese Stützung `ausgeschlossen`). Dieser Nichtigkeitsgrund setzt ein nicht vorgekommenes Beweismittel voraus: Ist das Aktenstück vorgekommen, fehlt die Voraussetzung (`ausgeschlossen`). Die Kette läuft über die Brücke `aktenstueckAlsBeweismittel`: Ist das Aktenstück dort als Beweismittel ausgeschlossen (nicht verlesen, nicht vorgeführt, nicht zulässig vorgetragen), kommt es auf die Stützung der Überzeugung an; ist es dort `nichtGeregelt` (es ist vorgekommen), fehlt die Voraussetzung; ist es `offen`, bleibt es `offen`, es sei denn, die Stützung ist verneint (dann `ausgeschlossen`). Eingaben sind die Art des Vorbringens, der Ausgang des Vortrags nach § 252 Abs 2a und die Wertung der Stützung.
    * Rechtsprechung zu § 258 Abs 1. -/
def nichtigkeitWegenNichtVorgekommenemBeweismittel (a : Vorbringensart) (vortragZulaessig : Ausgang)
    (ueberzeugungStuetztSichAuchDarauf : Wertung) : Ausgang :=
  match aktenstueckAlsBeweismittel a vortragZulaessig, ueberzeugungStuetztSichAuchDarauf with
  | .nichtGeregelt, _ => .ausgeschlossen
  | _, .nein => .ausgeschlossen
  | .ausgeschlossen, .ja => .besteht
  | _, _ => .offen

/-! ## § 258 Abs 2 und 3: Beweiswürdigung -/

/-- § 258 Abs 2 Satz 1: Das Gericht hat die Beweismittel auf ihre Glaubwürdigkeit und Beweiskraft sowohl einzeln als auch in ihrem inneren Zusammenhange sorgfältig und gewissenhaft zu prüfen. Eingabe ist, ob das Beweismittel in der Hauptverhandlung vorgekommen ist (Wertung, bei einem Aktenstück das Ergebnis von `VerlesungProtokolle.inDerHauptverhandlungVorgekommen`: `besteht` ist ja, `ausgeschlossen` ist nein): Die Pflicht zur Prüfung besteht für die vorgekommenen Beweismittel (`besteht`, hinreichende Bedingung; das Wort ‚Beweismittel‘ knüpft an Abs 1 an, RS0098495: ‚alle vorgekommenen entscheidenden Beweismittel‘); für ein nicht vorgekommenes Beweismittel sagt der Satz nichts (`nichtGeregelt`). Die Rechtsfolge einer unterlassenen Prüfung rechnet `nichtigkeitWegenUnvollstaendigkeit`.
    * @key p258/abs2/satz1 -/
def pruefpflichtBeweismittel (beweismittelInDerHauptverhandlungVorgekommen : Wertung) : Ausgang :=
  vonWertungHinreichend beweismittelInDerHauptverhandlungVorgekommen

/-- § 258 Abs 2 Satz 2: Über die Frage, ob eine Tatsache als erwiesen anzunehmen sei, entscheiden die Richter nicht nach gesetzlichen Beweisregeln, sondern nur nach ihrer freien, aus der gewissenhaften Prüfung aller für und wider vorgebrachten Beweismittel gewonnenen Überzeugung. Maßgebend ist eine gesetzliche Beweisregel: `ausgeschlossen`. Sonst gilt allein die Überzeugung (‚nur‘): `ja` bedeutet, die Tatsache ist als erwiesen anzunehmen (`besteht`); `nein`, sie ist es nicht (`ausgeschlossen`); `offen` bleibt `offen`.
    * @key p258/abs2/satz2 -/
def tatsacheAlsErwiesenAnzunehmen (gesetzlicheBeweisregelMassgebend : Bool) (ueberzeugungAusPruefungAllerBeweismittel : Wertung) : Ausgang :=
  if gesetzlicheBeweisregelMassgebend then .ausgeschlossen else vonWertungAusloesend ueberzeugungAusPruefungAllerBeweismittel

/-- Rechtsprechung (RS0098495) zu § 258 Abs 2: Wenngleich das Gericht in der Beweiswürdigung freie Hand hat, ist es verpflichtet, im Urteil bei sonstiger Nichtigkeit zu zeigen, dass es alle vorgekommenen entscheidenden Beweismittel gewürdigt hat; ein Urteil ist wegen Unvollständigkeit des Ausspruchs über entscheidende Tatsachen nichtig, wenn das Gericht bei der Feststellung einer entscheidenden Tatsache in der Hauptverhandlung erörterte Tatsachen oder aufgenommene Beweise mit Stillschweigen übergeht oder ungewürdigt lässt (hinreichende Bedingung: `besteht`). Betrifft die Feststellung keine entscheidende Tatsache, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 258 Abs 2. -/
def nichtigkeitWegenUnvollstaendigkeit (entscheidendeTatsache : Bool) (erOerterteTatsachenOderBeweiseUebergangen : Wertung) : Ausgang :=
  if entscheidendeTatsache then vonWertungHinreichend erOerterteTatsachenOderBeweiseUebergangen else .nichtGeregelt

/-- Was die Notorietät einer Tatsache dem Gericht erspart. -/
inductive Anforderung where
  /-- Ein Beweisverfahren über die Tatsache. -/
  | beweisverfahren
  /-- Eine Begründung der Feststellung über die Feststellung selbst hinaus. -/
  | begruendung
  /-- Die Feststellung der Tatsache im Urteil. -/
  | feststellung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0124169) zu § 258: Die Notorietät einer Tatsache entbindet von einem darauf bezogenen Beweisverfahren und, außerhalb des geschworenengerichtlichen Verfahrens (wo ohnehin keine Begründungspflicht besteht: `nichtGeregelt`), von einer darüber hinausgehenden Begründung (jeweils `besteht`), nicht jedoch von deren Feststellung (`ausgeschlossen`, wenn die Tatsache notorisch ist). Ist die Tatsache nicht notorisch, sagt der Rechtssatz nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * Rechtsprechung zu § 258. -/
def notorietaetEntbindetVon (notorischeTatsache : Wertung) (geschworenengerichtlich : Bool) (a : Anforderung) : Ausgang :=
  match a, notorischeTatsache with
  | _, .offen => .offen
  | .feststellung, .ja => .ausgeschlossen
  | .begruendung, .ja => if geschworenengerichtlich then .nichtGeregelt else .besteht
  | .beweisverfahren, .ja => .besteht
  | _, .nein => .nichtGeregelt

/-- § 258 Abs 3: Bei der Beurteilung der Aussage eines Zeugen, dem nach § 162 gestattet worden ist, bestimmte Fragen nicht zu beantworten, ist insbesondere zu prüfen, ob dem Gericht und den Beteiligten ausreichend Gelegenheit geboten war, sich mit der Glaubwürdigkeit des Zeugen und der Beweiskraft seiner Aussage auseinanderzusetzen. Die Prüfpflicht besteht (`besteht`), wenn dem Zeugen die Gestattung erteilt wurde; sonst sagt der Absatz nichts (`nichtGeregelt`). Ob die Gelegenheit ausreichend war, ist das Ergebnis der Prüfung, nicht ihre Voraussetzung.
    * @key p258/abs3 -/
def gelegenheitZurAuseinandersetzungZuPruefen (gestattungNachParagraph162Erteilt : Bool) : Ausgang :=
  if gestattungNachParagraph162Erteilt then .besteht else .nichtGeregelt

/-- Beispiele zu § 258 Abs 1: Nur verlesene oder vorgetragene Aktenstücke dienen als Beweismittel; die bloße Kenntnis und die Verlesungsfiktion genügen nicht; ein nicht vorgekommenes Beweismittel macht das Urteil nur bei Stützung der Überzeugung nichtig. -/
theorem grundlage_beispiele_258 :
    beruecksichtigungMoeglich .besteht = .nichtGeregelt ∧ beruecksichtigungMoeglich .ausgeschlossen = .ausgeschlossen ∧
    beruecksichtigungMoeglich .offen = .offen ∧ beruecksichtigungMoeglich .nichtGeregelt = .nichtGeregelt ∧
    aktenstueckAlsBeweismittel .verlesungOderVorfuehrung .ausgeschlossen = .nichtGeregelt ∧
    aktenstueckAlsBeweismittel .nichtsDergleichen .besteht = .ausgeschlossen ∧
    aktenstueckAlsBeweismittel .verlesungsfiktion .besteht = .ausgeschlossen ∧
    aktenstueckAlsBeweismittel .vortragNachAbs2a (VerlesungProtokolle.vortragStattVorlesung .ja .ja) = .nichtGeregelt ∧
    aktenstueckAlsBeweismittel .vortragNachAbs2a (VerlesungProtokolle.vortragStattVorlesung .nein .ja) = .ausgeschlossen ∧
    aktenstueckAlsBeweismittel .vortragNachAbs2a (VerlesungProtokolle.vortragStattVorlesung .ja .offen) = .offen ∧
    nichtigkeitWegenNichtVorgekommenemBeweismittel .nichtsDergleichen .besteht .ja = .besteht ∧
    nichtigkeitWegenNichtVorgekommenemBeweismittel .nichtsDergleichen .besteht .nein = .ausgeschlossen ∧
    nichtigkeitWegenNichtVorgekommenemBeweismittel .nichtsDergleichen .besteht .offen = .offen ∧
    nichtigkeitWegenNichtVorgekommenemBeweismittel .verlesungsfiktion .besteht .ja = .besteht ∧
    nichtigkeitWegenNichtVorgekommenemBeweismittel .verlesungOderVorfuehrung .ausgeschlossen .ja = .ausgeschlossen ∧
    nichtigkeitWegenNichtVorgekommenemBeweismittel .verlesungOderVorfuehrung .ausgeschlossen .nein = .ausgeschlossen ∧
    nichtigkeitWegenNichtVorgekommenemBeweismittel .verlesungOderVorfuehrung .ausgeschlossen .offen = .ausgeschlossen ∧
    nichtigkeitWegenNichtVorgekommenemBeweismittel .vortragNachAbs2a (VerlesungProtokolle.vortragStattVorlesung .ja .ja) .ja = .ausgeschlossen ∧
    nichtigkeitWegenNichtVorgekommenemBeweismittel .vortragNachAbs2a (VerlesungProtokolle.vortragStattVorlesung .nein .ja) .ja = .besteht ∧
    nichtigkeitWegenNichtVorgekommenemBeweismittel .vortragNachAbs2a (VerlesungProtokolle.vortragStattVorlesung .nein .ja) .nein = .ausgeschlossen ∧
    nichtigkeitWegenNichtVorgekommenemBeweismittel .vortragNachAbs2a (VerlesungProtokolle.vortragStattVorlesung .ja .offen) .ja = .offen ∧
    nichtigkeitWegenNichtVorgekommenemBeweismittel .vortragNachAbs2a (VerlesungProtokolle.vortragStattVorlesung .ja .offen) .nein = .ausgeschlossen := by
  decide

/-- Beispiele zu § 258 Abs 2 und 3: Gesetzliche Beweisregeln sind ausgeschlossen; maßgebend ist die Überzeugung; Stillschweigen über eine entscheidende Tatsache macht nichtig; die Notorietät entbindet vom Beweisverfahren, nicht von der Feststellung; bei Gestattung nach § 162 ist die Gelegenheit zur Auseinandersetzung zu prüfen. -/
theorem beweiswuerdigung_beispiele_258 :
    tatsacheAlsErwiesenAnzunehmen true .ja = .ausgeschlossen ∧ tatsacheAlsErwiesenAnzunehmen false .ja = .besteht ∧
    tatsacheAlsErwiesenAnzunehmen false .nein = .ausgeschlossen ∧ tatsacheAlsErwiesenAnzunehmen false .offen = .offen ∧
    pruefpflichtBeweismittel .ja = .besteht ∧ pruefpflichtBeweismittel .nein = .nichtGeregelt ∧ pruefpflichtBeweismittel .offen = .offen ∧
    nichtigkeitWegenUnvollstaendigkeit true .ja = .besteht ∧ nichtigkeitWegenUnvollstaendigkeit true .nein = .nichtGeregelt ∧
    nichtigkeitWegenUnvollstaendigkeit true .offen = .offen ∧ nichtigkeitWegenUnvollstaendigkeit false .ja = .nichtGeregelt ∧
    notorietaetEntbindetVon .ja false .beweisverfahren = .besteht ∧ notorietaetEntbindetVon .ja false .begruendung = .besteht ∧
    notorietaetEntbindetVon .ja true .begruendung = .nichtGeregelt ∧ notorietaetEntbindetVon .ja false .feststellung = .ausgeschlossen ∧
    notorietaetEntbindetVon .nein false .beweisverfahren = .nichtGeregelt ∧ notorietaetEntbindetVon .offen false .feststellung = .offen ∧
    gelegenheitZurAuseinandersetzungZuPruefen true = .besteht ∧ gelegenheitZurAuseinandersetzungZuPruefen false = .nichtGeregelt := by
  decide

/-! ## § 259: Freispruch -/

/-- Der Zeitpunkt eines Rücktritts des Anklägers von der Anklage im Verhältnis zur Hauptverhandlung. -/
inductive Ruecktrittszeitpunkt where
  /-- Vor der Eröffnung der Hauptverhandlung. -/
  | vorEroeffnungDerHauptverhandlung
  /-- Nach der Eröffnung der Hauptverhandlung und ehe sich das Schöffengericht zur Schöpfung des Urteils zurückzieht. -/
  | nachEroeffnungVorRueckzugZurBeratung
  /-- Nachdem sich das Schöffengericht zur Schöpfung des Urteils zurückgezogen hat. -/
  | nachRueckzugZurBeratung
  deriving DecidableEq, Repr

/-- Wie sich der Ankläger zur Anklage verhält. -/
inductive Anklaegerverhalten where
  /-- Er erklärt den Rücktritt ausdrücklich. -/
  | ausdruecklicheErklaerung
  /-- Er erklärt ihn sinngemäß, aber nach dem Erklärungsinhalt eindeutig. -/
  | sinngemaesseEindeutigeErklaerung
  /-- Er äußert sich sinngemäß, aber nicht eindeutig. -/
  | sinngemaesseUneindeutigeAeusserung
  /-- Er schweigt. -/
  | schweigen
  /-- Er verzichtet auf den Schlussvortrag (das Plädoyer). -/
  | verzichtAufSchlussvortrag
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0125740) zu § 259 Z 2: Aus dem Verzicht auf einen Schlussvortrag kann nicht ohne Weiteres auf einen Rücktritt von der Anklage geschlossen werden; es bedürfte eines unmissverständlichen Akts, also einer ausdrücklichen oder wenigstens sinngemäßen, aber nach dem Erklärungsinhalt eindeutigen Bekundung; bloßes Schweigen oder der Verzicht auf ein Plädoyer beinhalten keine schlüssige Erklärung eines Verfolgungsverzichts. Die ausdrückliche und die sinngemäße eindeutige Erklärung sind ein Rücktritt (`besteht`); Schweigen, Verzicht auf den Schlussvortrag und eine nicht eindeutige Äußerung sind keiner (`ausgeschlossen`; die Eindeutigkeit ist notwendig, ‚bedürfte es‘).
    * Rechtsprechung zu § 259 Z 2. -/
def ruecktrittDurchVerhalten : Anklaegerverhalten → Ausgang
  | .ausdruecklicheErklaerung | .sinngemaesseEindeutigeErklaerung => .besteht
  | .sinngemaesseUneindeutigeAeusserung | .schweigen | .verzichtAufSchlussvortrag => .ausgeschlossen

/-- Verknüpfung der Gründe des Freispruchs nach Satz 1: Jeder der drei Gründe genügt (die Aufzählung nennt kein ‚nur‘); der Freispruch besteht, wenn einer besteht; ist keiner gegeben und einer offen, bleibt es `offen`; sonst sagt der Satz nichts (`nichtGeregelt`). Der Freispruch ist ein Urteil des Schöffengerichts.
    * @key p259/t1/satz1 -/
def freispruchDurchUrteil (z1 z2 z3 : Ausgang) : Ausgang :=
  match z1, z2, z3 with
  | .besteht, _, _ | _, .besteht, _ | _, _, .besteht => .besteht
  | .offen, _, _ | _, .offen, _ | _, _, .offen => .offen
  | _, _, _ => .nichtGeregelt

/-- § 259 Z 1: Der Angeklagte wird freigesprochen, wenn sich zeigt, dass das Strafverfahren ohne den Antrag eines gesetzlich berechtigten Anklägers eingeleitet oder gegen dessen Willen fortgesetzt worden sei (hinreichende Bedingung: einer der beiden Fälle genügt, `besteht`; sonst `nichtGeregelt`; offen bleibt `offen`).
    * @key p259/z1 -/
def freispruchNachZ1 (ohneAntragEingeleitet gegenDenWillenFortgesetzt : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder ohneAntragEingeleitet gegenDenWillenFortgesetzt)

/-- § 259 Z 2: Der Angeklagte wird freigesprochen, wenn der Ankläger nach Eröffnung der Hauptverhandlung und ehe das Schöffengericht sich zur Schöpfung des Urteils zurückzieht, von der Anklage zurücktritt. Eingabe ist der Zeitpunkt und der Ausgang von `ruecktrittDurchVerhalten`: Liegt ein Rücktritt im genannten Zeitfenster vor, besteht der Freispruch (`besteht`); sonst sagt die Ziffer nichts (`nichtGeregelt`; andere Gründe und der Rücktritt vor der Hauptverhandlung folgen anderen Vorschriften). Bleibt der Rücktritt offen, bleibt es `offen`.
    * @key p259/z2 -/
def freispruchNachZ2 (zeitpunkt : Ruecktrittszeitpunkt) (ruecktritt : Ausgang) : Ausgang :=
  match zeitpunkt, ruecktritt with
  | .nachEroeffnungVorRueckzugZurBeratung, .besteht => .besteht
  | .nachEroeffnungVorRueckzugZurBeratung, .offen => .offen
  | _, _ => .nichtGeregelt

/-- § 259 Z 3: Der Angeklagte wird freigesprochen, wenn das Schöffengericht erkennt, dass die der Anklage zugrunde liegende Tat vom Gesetz nicht mit Strafe bedroht, der Tatbestand nicht hergestellt, nicht erwiesen sei, dass der Angeklagte die Tat begangen habe, oder dass Umstände vorliegen, durch die die Strafbarkeit aufgehoben oder die Verfolgung aus anderen als den unter Z 1 und 2 angegebenen Gründen ausgeschlossen ist (hinreichende Bedingung: einer der vier Fälle genügt, `besteht`; sonst `nichtGeregelt`; offen bleibt `offen`).
    * @key p259/z3 -/
def freispruchNachZ3 (nichtMitStrafeBedroht tatbestandNichtHergestellt tatNichtErwiesen strafbarkeitAufgehobenOderVerfolgungAusgeschlossen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder nichtMitStrafeBedroht (Wertung.oder tatbestandNichtHergestellt
    (Wertung.oder tatNichtErwiesen strafbarkeitAufgehobenOderVerfolgungAusgeschlossen)))

/-- Rechtsprechung (RS0098426) zu § 259: Bei einem Verfolgungshindernis, das sich aus dem internationalen Strafrecht oder aus den Prinzipien des Auslieferungsverkehrs ergibt, ist insbesondere dann sofort mit Freispruch und nicht bloß mit Urteilsaufhebung vorzugehen, wenn ein Auslieferungsverfahren nicht oder nicht mehr anhängig ist (hinreichende Bedingung, ‚insbesondere‘: `besteht`). Ist ein Auslieferungsverfahren anhängig, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 259. -/
def sofortigerFreispruchBeiVerfolgungshindernis (hindernisAusInternationalemStrafrechtOderAuslieferungsverkehr : Wertung) (auslieferungsverfahrenAnhaengig : Bool) : Ausgang :=
  if auslieferungsverfahrenAnhaengig then .nichtGeregelt else vonWertungHinreichend hindernisAusInternationalemStrafrechtOderAuslieferungsverkehr

/-- Wovon ein Freispruch (oder eine Abweisung) in Frage kommt. -/
inductive Freispruchsgegenstand where
  /-- Eine selbständige Tat im Sinn der Anklage (das unter Anklage gestellte historische Geschehen). -/
  | selbstaendigeTat
  /-- Eine rechtliche Kategorie derselben Tat (Qualifikationsfreispruch, verneinte Idealkonkurrenz). -/
  | rechtlicheKategorieDerselbenTat
  /-- Ein unselbständiger Teil einer Tat (ein zeitlicher Teil derselben Unterhaltsverletzung, einzelne Gegenstände derselben Diebstahlstat). -/
  | unselbstaendigerTeilEinerTat
  /-- Ein bloßer Strafzumessungsaspekt. -/
  | strafzumessungsaspekt
  /-- Die Verneinung der strafrechtlichen Verbandsverantwortlichkeit. -/
  | verneinungDerVerbandsverantwortlichkeit
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0115553, RS0120128, RS0091051, RS0117261, RS0128941, RS0143782) zu § 259: Schuld- und Freispruch sind ein kontradiktorisches Gegensatzpaar und beziehen sich auf die Tat, nicht auf die rechtliche Kategorie. Ein Freispruch von einer rechtlichen Kategorie derselben Tat (Qualifikationsfreispruch, verneinte Idealkonkurrenz), von einem unselbständigen Teil einer Tat, wegen eines Strafzumessungsaspekts oder bei Verneinung der Verbandsverantwortlichkeit ist nicht zu fällen (`ausgeschlossen`; bei der Verbandsverantwortlichkeit lautet das Urteil auf Abweisung des Antrags auf Verhängung einer Verbandsgeldbuße). Für eine selbständige Tat folgt der Freispruch aus den Gründen der Z 1 bis 3, nicht aus diesen Rechtssätzen (`nichtGeregelt`).
    * Rechtsprechung zu § 259. -/
def freispruchMoeglich : Freispruchsgegenstand → Ausgang
  | .selbstaendigeTat => .nichtGeregelt
  | .rechtlicheKategorieDerselbenTat | .unselbstaendigerTeilEinerTat | .strafzumessungsaspekt
  | .verneinungDerVerbandsverantwortlichkeit => .ausgeschlossen

/-- Die Art des Urteils, das über die Anklage entscheidet. -/
inductive Urteilsart where
  /-- Der Schuldspruch (§ 260). -/
  | schuldspruch
  /-- Der Freispruch (§ 259). -/
  | freispruch
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098338) zu § 259: Gegen einen Freispruch ist von den Prozessgesetzen eine Berufung nicht eingeräumt; eine dennoch erhobene, mit der Nichtigkeitsbeschwerde verbundene Berufung der Staatsanwaltschaft gegen ein freisprechendes Erkenntnis ist zurückzuweisen (`ausgeschlossen`). Zum Schuldspruch sagt der Rechtssatz nichts (`nichtGeregelt`). Der Rechtssatz stammt aus einer Entscheidung von 1995, vor dem Strafprozessreformgesetz; ob der heutige § 283 gleich zu lesen ist, wurde nicht geprüft.
    * Rechtsprechung zu § 259. -/
def berufungGegenUrteil : Urteilsart → Ausgang
  | .freispruch => .ausgeschlossen
  | .schuldspruch => .nichtGeregelt

/-- Beispiele zu § 259: Jeder der Gründe genügt; ein Rücktritt in der Hauptverhandlung führt zum Freispruch, Schweigen und Verzicht auf den Schlussvortrag nicht; ein Freispruch kommt nur von der Tat in Betracht; bei einem Verfolgungshindernis ohne anhängiges Auslieferungsverfahren ist sofort freizusprechen; gegen den Freispruch gibt es keine Berufung. -/
theorem freispruch_beispiele_259 :
    freispruchDurchUrteil .besteht .nichtGeregelt .nichtGeregelt = .besteht ∧ freispruchDurchUrteil .nichtGeregelt .nichtGeregelt .besteht = .besteht ∧
    freispruchDurchUrteil .nichtGeregelt .nichtGeregelt .offen = .offen ∧ freispruchDurchUrteil .nichtGeregelt .nichtGeregelt .nichtGeregelt = .nichtGeregelt ∧
    freispruchNachZ1 .ja .nein = .besteht ∧ freispruchNachZ1 .nein .ja = .besteht ∧ freispruchNachZ1 .nein .nein = .nichtGeregelt ∧
    freispruchNachZ1 .nein .offen = .offen ∧
    freispruchNachZ2 .nachEroeffnungVorRueckzugZurBeratung (ruecktrittDurchVerhalten .ausdruecklicheErklaerung) = .besteht ∧
    freispruchNachZ2 .nachEroeffnungVorRueckzugZurBeratung (ruecktrittDurchVerhalten .sinngemaesseEindeutigeErklaerung) = .besteht ∧
    freispruchNachZ2 .nachEroeffnungVorRueckzugZurBeratung (ruecktrittDurchVerhalten .schweigen) = .nichtGeregelt ∧
    freispruchNachZ2 .nachEroeffnungVorRueckzugZurBeratung (ruecktrittDurchVerhalten .verzichtAufSchlussvortrag) = .nichtGeregelt ∧
    freispruchNachZ2 .nachEroeffnungVorRueckzugZurBeratung (ruecktrittDurchVerhalten .sinngemaesseUneindeutigeAeusserung) = .nichtGeregelt ∧
    freispruchNachZ2 .vorEroeffnungDerHauptverhandlung .besteht = .nichtGeregelt ∧
    freispruchNachZ2 .nachRueckzugZurBeratung .besteht = .nichtGeregelt ∧
    freispruchNachZ2 .nachEroeffnungVorRueckzugZurBeratung .offen = .offen ∧
    freispruchNachZ3 .ja .nein .nein .nein = .besteht ∧ freispruchNachZ3 .nein .ja .nein .nein = .besteht ∧
    freispruchNachZ3 .nein .nein .ja .nein = .besteht ∧ freispruchNachZ3 .nein .nein .nein .ja = .besteht ∧
    freispruchNachZ3 .nein .nein .nein .nein = .nichtGeregelt ∧ freispruchNachZ3 .nein .nein .offen .nein = .offen ∧
    sofortigerFreispruchBeiVerfolgungshindernis .ja false = .besteht ∧ sofortigerFreispruchBeiVerfolgungshindernis .ja true = .nichtGeregelt ∧
    sofortigerFreispruchBeiVerfolgungshindernis .nein false = .nichtGeregelt ∧ sofortigerFreispruchBeiVerfolgungshindernis .offen false = .offen ∧
    freispruchMoeglich .selbstaendigeTat = .nichtGeregelt ∧ freispruchMoeglich .rechtlicheKategorieDerselbenTat = .ausgeschlossen ∧
    freispruchMoeglich .unselbstaendigerTeilEinerTat = .ausgeschlossen ∧ freispruchMoeglich .strafzumessungsaspekt = .ausgeschlossen ∧
    freispruchMoeglich .verneinungDerVerbandsverantwortlichkeit = .ausgeschlossen ∧
    berufungGegenUrteil .freispruch = .ausgeschlossen ∧ berufungGegenUrteil .schuldspruch = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.BeweiswuerdigungFreispruch
