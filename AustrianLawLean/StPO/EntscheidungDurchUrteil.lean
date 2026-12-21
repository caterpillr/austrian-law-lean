import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.UnterbringungVerfahren
import AustrianLawLean.StPO.RechtsmittelBerechtigte

/-!
# Entscheidung durch Urteil, Vertreter, Geschworene und Anfechtung (§§ 434a bis 434f StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 434a (`NOR40250173`), § 434b (`NOR40250174`), § 434c (`NOR40250175`), § 434d (`NOR40250176`), § 434e (`NOR40250177`), § 434f (`NOR40250178`).

Das Modul rechnet **die Form der Entscheidung** (§ 434a: öffentliche mündliche Hauptverhandlung und Urteil), **die Änderung des Verfahrensgegenstands** (§ 434b: Unterbringung ohne Antrag, Strafurteil aufgrund des Antrags auf Unterbringung mit der Brücke zu `StGB.VorbeugendeMassnahmen.unterbringung21`, Unzuständigkeit des Einzelrichters, Anhörung, Zulässigkeit des Ausspruchs nur bei durchgehend erfüllter Besetzung nach `UnterbringungVerfahren.entscheidungsgericht` und durchgehender Anwesenheit), **den gesetzlichen Vertreter** (§ 434c: Bekanntmachung, Ladung, Rechte auch gegen den Willen, Fristbeginn, Rechte des Verteidigers, Verständigung und Besuch), **die Hauptverhandlung** (§ 434d: Verteidiger und Sachverständiger bei sonstiger Nichtigkeit, Vertagung, Ausspruch der Anlasstaten), **das Geschworenengericht** (§ 434e: Zusatzfrage, gemeinsame Entscheidung) und **die Anfechtung** (§ 434f: Nichtigkeitsbeschwerde und Berufung, aufschiebende Wirkung; welche Rüge für welchen Gegenstand in Betracht kommt).

Zitate:
* **§ 434a StPO:**
  * § 434a Satz 1: „Das Gericht entscheidet über die Unterbringung nach öffentlicher mündlicher Hauptverhandlung, die in sinngemäßer Anwendung der Bestimmungen des 14. und 15.“
  * § 434a Satz 2: „Hauptstücks durchzuführen ist, durch Urteil.“
* **§ 434b StPO:**
  * § 434b Abs 1 Satz 1: „Das Gericht kann eine Unterbringung bei Vorliegen der Voraussetzungen auch dann anordnen, wenn die Tat (§ 21 Abs. 3 StGB) Gegenstand einer Anklage ist und die Unterbringung in der Anklageschrift nicht beantragt wurde.“
  * § 434b Abs 1 Satz 2: „In gleicher Weise kann das Gericht aufgrund eines Antrags auf Unterbringung auf eine Strafe oder eine Strafe und eine Unterbringung nach § 21 Abs. 2 StGB erkennen, wenn es zum Ergebnis kommt, dass der Betroffene wegen der Tat (§ 21 Abs. 3 StGB) bestraft werden kann oder die Voraussetzungen für eine Unterbringung nach § 21 Abs. 2 StGB vorliegen.“
  * § 434b Abs 2 Satz 1: „Ist das Landesgericht als Einzelrichter der Ansicht, dass die Voraussetzungen der Unterbringung vorliegen, so hat es, nachdem die Beteiligten des Verfahrens zu den geänderten Umständen gehört wurden, mit Urteil seine Unzuständigkeit auszusprechen.“
  * § 434b Abs 2 Satz 2: „§ 261 gilt sinngemäß.“
  * § 434b Abs 3 Satz 1: „Das Gericht hat den Angeklagten oder Betroffenen in den Fällen des Abs. 1 über den geänderten rechtlichen Gesichtspunkt zu hören und über einen allfälligen Vertagungsantrag zu entscheiden.“
  * § 434b Abs 3 Satz 2: „Für das Verfahren vor dem Landesgericht als Geschworenengericht gilt § 434e.“
  * § 434b Abs 4: „Eine Unterbringung darf nur dann ausgesprochen werden, wenn während der gesamten Hauptverhandlung die Voraussetzungen nach § 434 Abs. 2 zweiter Satz und § 434d Abs. 1 und 2 erfüllt waren, widrigenfalls die Hauptverhandlung zu vertagen (§ 276) und zu wiederholen (§ 276a zweiter Satz) ist.“
* **§ 434c StPO:**
  * § 434c Abs 1 Satz 1: „Hat der Betroffene einen gesetzlichen Vertreter, dessen Wirkungsbereich die Vertretung im Verfahren zur Unterbringung umfasst, so sind diesem die Anklage oder der Antrag auf Unterbringung sowie sämtliche gerichtlichen Entscheidungen auf dieselbe Weise bekanntzumachen wie dem Betroffenen.“
  * § 434c Abs 1 Satz 2: „Der gesetzliche Vertreter ist zur Hauptverhandlung zu laden.“
  * § 434c Abs 2 Satz 1: „Der gesetzliche Vertreter ist berechtigt, für den Betroffenen auch gegen dessen Willen Einspruch gegen die Anklageschrift oder den Antrag auf Unterbringung zu erheben (§§ 212 bis 215) und gegen das Urteil alle Rechtsmittel zu ergreifen, die dem Betroffenen zustehen.“
  * § 434c Abs 2 Satz 2: „Die Frist zur Erhebung von Rechtsmitteln läuft für den gesetzlichen Vertreter ab dem Tag, an dem ihm die Entscheidung bekannt gemacht wird.“
  * § 434c Abs 3 Satz 1: „Hat der Betroffene einen gesetzlichen Vertreter und ist dieser der Beteiligung an der mit Strafe bedrohten Handlung des Betroffenen verdächtig oder überwiesen, kann er dem Betroffenen aus anderen Gründen im Verfahren nicht beistehen oder ist er zur Hauptverhandlung nicht erschienen, so hat der Verteidiger auch die Rechte des gesetzlichen Vertreters.“
  * § 434c Abs 3 Satz 2: „Gleiches gilt, wenn der Betroffene in den Fällen des § 21 Abs. 1 StGB keinen gesetzlichen Vertreter hat.“
  * § 434c Abs 4 Satz 1: „Wird die vorläufige Unterbringung des Betroffenen angeordnet oder aufgehoben, so ist der gesetzliche Vertreter davon zu verständigen.“
  * § 434c Abs 4 Satz 2: „Das Recht auf Besuch durch den gesetzlichen Vertreter steht einem vorläufig Angehaltenen in gleichem Umfang zu wie das Recht auf Besuch von einem Rechtsbeistand.“
* **§ 434d StPO:**
  * § 434d Abs 1: „Während der gesamten Hauptverhandlung muss bei sonstiger Nichtigkeit ein Verteidiger des Betroffenen anwesend sein.“
  * § 434d Abs 2: „Der Hauptverhandlung ist bei sonstiger Nichtigkeit für die gesamte Dauer ein Sachverständiger (§ 430 Abs. 1 Z 2) beizuziehen.“
  * § 434d Abs 3: „Ist in der Hauptverhandlung, in der über die Unterbringung einer Person entschieden werden soll, entgegen Abs. 1 erster Satz kein Verteidiger anwesend oder ist dieser entgegen Abs. 2 kein Sachverständiger beigezogen, so ist sie zu vertagen (§ 276) und zu wiederholen (§ 276a zweiter Satz).“
  * § 434d Abs 4: „Wird über mehrere Taten gleichzeitig erkannt und eine Unterbringung angeordnet, so ist im Urteil auszusprechen, welche Taten Anlass für die Unterbringung waren; die Unterbringung darf nur einmal angeordnet werden.“
* **§ 434e StPO:**
  * § 434e Abs 1 Satz 1: „Im Verfahren zur Unterbringung nach § 21 Abs. 1 StGB vor dem Landesgericht als Geschworenengericht ist den Geschworenen eine Zusatzfrage zu stellen, ob der Betroffene zur Zeit der Tat zurechnungsunfähig war.“
  * § 434e Abs 1 Satz 2: „Für etwaige andere Zusatzfragen und das Verfahren über einen Antrag auf Unterbringung nach § 21 Abs. 2 StGB gilt § 313 sinngemäß.“
  * § 434e Abs 2: „Über die Anordnung der Unterbringung entscheidet der Schwurgerichtshof gemeinsam mit den Geschworenen (§ 303).“
* **§ 434f StPO:**
  * § 434f Abs 1 Satz 1: „Das Urteil kann hinsichtlich des Ausspruchs über die Unterbringung in sinngemäßer Anwendung der § 281 und § 283, im Falle eines Urteils des Landesgerichts als Geschworenengericht in sinngemäßer Anwendung der § 345 und § 346, zugunsten und zum Nachteil des Betroffenen mit Nichtigkeitsbeschwerde und Berufung angefochten werden.“
  * § 434f Abs 1 Satz 2: „Die Anmeldung der Nichtigkeitsbeschwerde oder der Berufung hat aufschiebende Wirkung.“
  * § 434f Abs 2: „Für die Wiederaufnahme und die Erneuerung des Unterbringungsverfahrens sowie für die Wiedereinsetzung in den vorigen Stand gelten die Bestimmungen des 16. Hauptstücks sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 434a: 0; § 434b: 0; § 434c: 0; § 434d: 2 (gelesen: 2); § 434e: 0; § 434f: 1 (gelesen: 1). Dass das RIS zu den anderen Paragraphen nichts unter dieser Norm verzeichnet, heißt nicht, dass es dazu keine Rechtsprechung gibt, die sie anders zitiert (nicht geprüft). Zusätzlich gelesen sind die Rechtssätze zu §§ 431, 432 und 433 in der früheren Zählung (vor dem Maßnahmenvollzugsanpassungsgesetz 2022), die heute zu diesen Paragraphen gehören; sie sind gekennzeichnet. Nicht abgefragt: VwGH und VfGH.
* § 434d, OGH **RS0134600** (`ECLI:AT:OGH0002:2023:RS0134600`, 12Os80/23s; 15Os114/23p; 12Os31/24m; 11Os110/24x; 12Os90/25i; 2025-09-17): »§ 434d Abs 2 StPO schreibt die Anwesenheit des Sachverständigen (§ 430 Abs 1 Z 2 StPO) nach Schluss der Verhandlung (§§ 257, 319 StPO) nicht vor. Der Begriff "Hauptverhandlung" umfasst hier also nicht auch die Urteilsverkündung und die Rechtsmittelbelehrung.« Gerechnet in `sachverstaendigerBeizuziehen` (nach Schluss der Verhandlung, bei der Urteilsverkündung und bei der Rechtsmittelbelehrung schreibt § 434d Abs 2 die Anwesenheit nicht vor: nicht geregelt, kein Umkehrschluss auf ein Verbot).
* § 434f, OGH **RS0135227** (`ECLI:AT:OGH0002:2024:RS0135227`, 13Os85/24k; 11Os26/25w; 15Os64/25p; 2025-09-10): »Im Verfahren zur Unterbringung nach § 21 Abs 1 StGB ist Bezugspunkt der Mängelrüge (§ 281 Abs 1 Z 5 StPO) die Gesamtheit der Feststellungen zu den für die Entscheidung über die Begehung und die Subsumtion der (Anlass-)Tat einschließlich der Zurechnungsunfähigkeit bedeutsamen Tatsachen.« Gerechnet in `ruegeZulaessig` (Bezugspunkt der Mängelrüge im Verfahren nach § 21 Abs 1 StGB: Begehung und Subsumtion der Anlasstat und Zurechnungsunfähigkeit).
* § 433, OGH **RS0113980** (`ECLI:AT:OGH0002:2000:RS0113980`, 14Os77/00; 15Os138/00; 13Os139/00; 13Os90/01; 11Os44/02; 11Os154/02; 11Os11/03; 15Os43/03; 11Os117/03; 15Os144/03; 13Os179/03; 15Os20/04; 13Os5/04; 11Os97/04; 13Os14/05s; 11Os9/06t; 13Os49/06i; 13Os73/06v; 13Os136/06h; 13Os62/07b; 13Os108/07t; 13Os130/07b; 13Os134/07s; 13Os129/07f; 15Os159/07g; 13Os5/08x; 13Os41/08s; 13Os77/08k; 12Os175/08i; 15Os22/09p; 13Os11/09f; 15Os124/09p; 13Os152/09s; 12Os47/10v; 1Os75/10d (11Os109/10d); 15Os159/10m; 13Os9/11i; 12Os54/11z; 15Os34/11f; 11Os47/11p; 12Os79/11a; 13Os165/11f; 15Os30/12v; 11Os33/12f; 11Os29/12t; 11Os48/12m; 15Os60/12f; 12Os6/12t; 15Os74/12i; 15Os159/12i; 15Os2/13b; 15Os103/13f; 12Os84/13i; 15Os55/14y; 14Os88/14v; 15Os161/14m; 12Os10/15k; 15Os12/15; 12Os134/14v; 12Os47/15a; 11Os111/15f; 11Os50/16m; 11Os67/16m; 14Os59/16g; 13Os107/16h; 14Os16/17k; 11Os14/17v; 15Os60/17p; 14Os29/17x; 13Os80/17i; 13Os105/17s; 13Os82/17h; 15Os31/18z; 13Os92/19g; 14Os9/20k; 13Os126/20h; 12Os50/22b; 13Os8/23k; 12Os144/23b; 12Os50/24f; 13Os116/24v; 15Os39/25m; 15Os64/25p; 11Os116/25f; 14Os139/25k; 14Os3/26m; 15Os156/25t; 13Os3/26d; 15Os56/26p; 2026-06-11): »Die tatsächliche Annahme von Kriterien für die Anordnung einer Maßnahme nach §§ 21 bis 23 StGB ist aus § 281 Abs 1 Z 11 erster Fall in Verbindung mit Z 5 StPO mit Nichtigkeitsbeschwerde anfechtbar. Werden die gesetzlichen Kriterien für die Gefährlichkeitsprognose verkannt, ist dies Gegenstand der Sanktionsrüge nach Z 11 zweiter Fall. Der Inhalt der Gefährlichkeitsprognose aber kann nur mit Berufung geltend gemacht werden.« Gerechnet in `ruegeZulaessig` (tatsächliche Annahme der Kriterien: Z 11 erster Fall in Verbindung mit Z 5; Verkennen der gesetzlichen Kriterien: Z 11 zweiter Fall; der Inhalt der Gefährlichkeitsprognose nur mit Berufung; zur früheren Zählung § 433, Anfechtung des Ausspruchs; die Aussage knüpft an § 21 StGB an, nicht an die Zählung der StPO).
* § 433, OGH **RS0116498** (`ECLI:AT:OGH0002:2002:RS0116498`, 12Os30/02; 15Os43/03; 11Os97/04; 11Os10/05p; 13Os78/05b; 12Os126/05d; 11Os134/06z; 15Os11/07t; 15Os9/22w; 15Os81/22h; 14Os8/23t; 15Os28/23s; 15Os33/23a; 12Os11/23v; 15Os67/23a; 2023-08-30): »Ermessensentscheidungen im Rahmen der Gefährlichkeitsprognose des § 21 StGB können nur mit Berufung bekämpft werden.« Gerechnet in `ruegeZulaessig` (Ermessensentscheidungen im Rahmen der Gefährlichkeitsprognose nur mit Berufung: wie RS0113980; ebenso RS0101709 für die tatsächlichen Einwände gegen die Annahme der Prognose und RS0090341).
* § 433, OGH **RS0113981** (`ECLI:AT:OGH0002:2000:RS0113981`, 14Os77/00; 13Os78/04; 11Os95/05p; 17Os23/13f; 15Os29/23p; 2023-04-19): »Die Begehung der Anlasstat ist Gegenstand der Rechtsrüge oder Subsumtionsrüge, nicht der Sanktionsrüge.« Gerechnet in `ruegeZulaessig` (die Begehung der Anlasstat ist Gegenstand der Rechtsrüge oder Subsumtionsrüge, nicht der Sanktionsrüge).
* § 433, OGH **RS0132762** (`ECLI:AT:OGH0002:2019:RS0132762`, 14Os69/19g; 12Os153/19w; 12Os22/20g; 15Os150/19a; 13Os88/20w; 12Os12/21p; 14Os55/21a; 11Os64/21b; 15Os91/21b; 11Os33/22w; 13Os87/22a; 13Os15/23i; 12Os21/24s; 13Os44/24f; 14Os78/24p; 11Os26/25w; 14Os139/25k; 2026-02-17): »Mit dem Einwand, die Tat des Betroffenen stelle bloß eine mit Strafe bedrohte Handlung, die als Anlasstat iSd § 21 Abs 1 und Abs 3 StGB nicht in Betracht kommt, dar, wird der Nichtigkeitsgrund der Z 9 lit a (und nicht jener der Z 10) geltend gemacht (so bereits 12 Os 26/08b, 12 Os 51/13m, 15 Os 141/14m, 12 Os 86/19t; gegenteilig 13 Os 135/11v, 14 Os 158/13m, 13 Os 26/17y), wenn Konsequenz dieses Vorbringens die Abweisung des Unterbringungsantrags wäre.« Gerechnet in `z9aStattZ10` (der Einwand, die Tat sei nur eine mit Strafe bedrohte Handlung, die nicht Anlasstat sein kann, macht Z 9 lit a geltend, wenn die Abweisung des Antrags die Konsequenz wäre; der Rechtssatz nennt selbst gegenteilige frühere Entscheidungen, die Z 10 annahmen: Lesart als Eingabe).
* § 433, OGH **RS0090390** (`ECLI:AT:OGH0002:1989:RS0090390`, 16Os9/89; 15Os144/89; 15Os62/90; 15Os54/95; 13Os78/04; 11Os95/05p; 13Os9/11i; 12Os111/13k; 15Os87/15f; 15Os80/17d; 15Os160/17v; 11Os25/18p; 14Os78/18d; 14Os113/18a; 11Os135/18i; 14Os94/20k; 13Os88/20w; 14Os132/20y; 11Os33/22w; 12Os4/24s; 15Os103/25y; 2026-02-25): »Liegen dem Betroffenen mehrere Taten zur Last, von denen nur eine den Voraussetzungen des § 21 Abs 1 StGB entspricht, während die anderen zufolge der für sie maßgebenden Strafdrohung nicht einweisungsrelevant sein können, so hat das Gericht den Einweisungsantrag, soweit er auch diese Taten betrifft, abzuweisen; stützt es jedoch (rechtsirrig) sein Einweisungserkenntnis spruchgemäß auch auf diese Taten, dann hat es insoweit seine Einweisungsbefugnis überschritten, womit das Erkenntnis in diesem Punkt nichtig im Sinn der Z 11 des § 281 Abs 1 StPO ist, uzw unbeschadet dessen, dass dem Betroffenen daneben auch eine einweisungsrelevante Anlasstat zur Last liegt.« Gerechnet in `einweisungUeberschreitet` (zur früheren Zählung § 433; die Aussage knüpft an § 21 Abs 1 StGB und § 281 Abs 1 Z 11 an).
* § 433, OGH **RS0120576** (`ECLI:AT:OGH0002:2006:RS0120576`, 11Os95/05p; 13Os137/06f; 12Os51/09f; 12Os200/10v; 14Os165/13s; 14Os140/14s; 15Os87/15f; 15Os80/17d; 14Os78/18d; 13Os111/18z; 11Os135/18i; 14Os55/20z; 14Os94/20k; 11Os28/21h (11Os36/21k); 13Os4/23x; 2023-02-22): »Wenn ein Teil des Ausspruchs über mehrere einer Einweisung nach § 21 Abs 1 StGB zugrunde liegende Anlasstaten aufgehoben wird, ist der Einweisungsausspruch zwingend zur Gänze aufzuheben (in diesem Sinn bereits 14 Os 78/02). Eines der Beurteilungskriterien für die Prognoseentscheidung nach § 21 Abs 1 StGB ist nämlich die „Art der Tat". Dabei stellt das Gesetz nicht auf eine bestimmte normative Kategorie mit Strafe bedrohter Handlungen, sondern auf das historische Ereignis ab, sodass ungeachtet der tatbildmäßigen Vertypung alle näheren Umstände des Geschehens in die Beurteilung einzubeziehen sind.« Gerechnet in `einweisungsausspruchAufzuheben` (zur früheren Zählung § 433).
* § 435, OGH **RS0089955** (`ECLI:AT:OGH0002:1975:RS0089955`, 12Os79/75; 11Os115/87; 14Os88/16x; 11Os78/22p; 2022-11-15): »Nach der Vorschrift des § 432 StPO hat im geschwornengerichtlichen Verfahren über die Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher gemäß dem § 21 Abs 1 StGB der Schwurgerichtshof gemeinsam mit den Geschworenen zu entscheiden, sodaß insoweit eine Fragestellung im Sinne der §§ 310 ff StPO nicht in Betracht kommt. Die vorbeugende Maßnahme gemäß dem Abs 2 des § 21 StGB bildet einen Teil des Ausspruchs über die Strafe und unterliegt daher gleichfalls der gemeinsamen - keine besondere Fragestellung an die Geschworenen voraussetzenden - Entscheidung des Schwurgerichtshofes und der Geschworenen.« Gerechnet in `entscheidetGemeinsam` und `fragestellungErforderlich` (zur früheren Zählung § 432, heute § 434e Abs 2: der Wortlaut ‚gemeinsam mit den Geschworenen‘ ist unverändert; der Wortlaut des früheren § 432 wurde nicht abgerufen: Lesart als Eingabe).
* § 431, OGH **RS0127577** (`ECLI:AT:OGH0002:2012:RS0127577`, 11Os8/12d; 14Os119/16f; 2017-01-24): »Der Sachwalter als gesetzlicher Vertreter des Betroffenen hat nicht das Recht, gegen den Willen des Betroffenen ein Rechtsmittel zurückzuziehen.« Gerechnet in `rechtsmittelzuruecknahmeDurchVertreter` (zur früheren Zählung § 431, heute § 434c; der Rechtssatz nennt den Sachwalter, heute Erwachsenenvertreter: Lesart als Eingabe).
* § 431, OGH **RS0101698** (`ECLI:AT:OGH0002:1977:RS0101698`, 9Os97/77; 1977-06-15): »Verstöße gegen die Bekanntmachungspflichten und Benachrichtigungspflichten des Abs 1 des § 431 StPO können durch Urteilszustellung an den gesetzlichen Vertreter samt entsprechender Belehrung saniert werden.« Gerechnet in `verstossSaniert` (zur früheren Zählung § 431 Abs 1, heute § 434c Abs 1; Lesart als Eingabe).
* § 431, OGH **RS0101695** (`ECLI:AT:OGH0002:1978:RS0101695`, 10Os15/78; 1978-03-01): »Der gemäß § 431 Abs 3 StPO mit den Rechten des gesetzlichen Vertreters ausgestattete Verteidiger kann gegen den Willen des Betroffenen das Rechtsmittel aufrecht erhalten.« Gerechnet in `verteidigerRechtsmittelGegenWillen` (zur früheren Zählung § 431 Abs 3, heute § 434c Abs 3; Lesart als Eingabe).
* § 431, OGH **RS0101701** (`ECLI:AT:OGH0002:1977:RS0101701`, 9Os97/77; 1977-06-15): »Das Nichterscheinen zur Hauptverhandlung schließt den gesetzlichen Vertreter nur von dieser Hauptverhandlung aus; im Gegensatz zu den übrigen Fällen des § 431 Abs 2 StPO, die einen gänzlichen Verfahrensausschluß bedeuten.« Gerechnet in `ausschlussNurDieseHauptverhandlung` (zur früheren Zählung § 431 Abs 2; Lesart als Eingabe).
* § 431, OGH **RS0101703** (`ECLI:AT:OGH0002:1976:RS0101703`, 11Os87/76; 1976-09-21): »Ist der gesetzliche Vertreter Opfer der Tat des Betroffenen, liegt ein Kollisionsfall des § 431 Abs 3 StPO vor.« Gerechnet in `kollisionsfall` (zur früheren Zählung § 431 Abs 3; Lesart als Eingabe).
* § 434, OGH **RS0098515** (`ECLI:AT:OGH0002:1989:RS0098515`, 15Os47/89; 12Os145/89; 15Os80/17d; 2017-08-23): »Im Urteilsspruch eines Einweisungserkenntnisses ist in sinngemäßer Anwendung des § 260 Abs 1 Z 1 bis 3 StPO festzustellen, welche Anlaßtat der Betroffene (unter dem Einfluß eines die Zurechnungsfähigkeit ausschließenden Zustandes) begangen hat (Z 1) und als welche strafbare Handlung ihm die Tat außerhalb dieses Zustandes zuzurechnen gewesen wäre (Z 2), woran sich der Einweisungsausspruch (Z 3) zu knüpfen hat.« Gerechnet in `anlasstatImSpruchPflicht` (die Anlasstat ist im Spruch festzustellen, ebenso RS0090391; zur früheren Zählung § 434 Abs 3, heute § 434d Abs 4 und § 260 sinngemäß).
* § 430, OGH **RS0131928** (`ECLI:AT:OGH0002:2018:RS0131928`, 15Os160/17v; 13Os88/20w; 11Os33/22w; 12Os82/23k; 14Os2/26i; 2026-05-19): »Das Einweisungserkenntnis gemäß § 21 Abs 1 StGB hat alle idealkonkurrierenden mit Strafe bedrohten Handlungen der die Unterbringung tragenden Anlasstat anzuführen, daher auch solche, die per se keine mehr als einjährige Strafdrohung aufweisen.« Gerechnet in `anzufuehren` (alle idealkonkurrierenden mit Strafe bedrohten Handlungen der Anlasstat sind im Einweisungserkenntnis anzuführen).

Gelesen und nicht übernommen:
* **§ 434d:** RS0134712 (Recht der betroffenen Person auf persönliche Teilnahme und Präsenz in der Hauptverhandlung: Grundsatz aus Art 6 EMRK ohne Tatbestandsstruktur; § 427 ist auf das Unterbringungsverfahren nicht übertragen).
* **§ 431 (alte Fassung):** RS0097313 (persönliche Zustellung des Unterbringungsantrags an den vorläufig Angehaltenen statt an den Verteidiger, Abweichung von § 79 Abs 2 in der früheren Fassung: die Zustellung ist heute nicht Gegenstand einer eigenen Regel dieses Pakets; nicht übernommen), RS0090358 (Zustellung von Entscheidungen nach § 25 Abs 3 StGB an den gesetzlichen Vertreter: Gegenstand außerhalb dieses Pakets).
* **§ 432 (alte Fassung):** RS0090145 (Feststellungen nach § 23 Abs 1 Z 1 und 2 StGB: kein Bezug zu einer Rechenregel).
* **§ 433 (alte Fassung):** RS0090341 (Anfechtung nur zu Grundvoraussetzungen: in `ruegeZulaessig` mitgerechnet), RS0126727 (siehe `RechtsmittelBerechtigte.betroffenerFuehrtZumNachteilAus`), RS0101709 (siehe RS0116498), RS0090372 (Einwand, das befürchtete Verhalten sei keine strafbedrohte Handlung mit schweren Folgen: Z 11 zweiter Fall, in `ruegeZulaessig` als Verkennen der gesetzlichen Kriterien mitgerechnet).

## Spannungen

**Rechtssätze zu früherer Fassung:** Die Rechtssätze zum gesetzlichen Vertreter (RS0127577, RS0101698, RS0101695, RS0101701, RS0101703), zur gemeinsamen Entscheidung (RS0089955) und zur Anfechtung (RS0090390, RS0120576, RS0113980, RS0116498, RS0113981) sind zu den Fassungen vor dem Maßnahmenvollzugsanpassungsgesetz 2022 ergangen. Ob der heutige Wortlaut dasselbe sagt, wurde nicht Wort für Wort verglichen. Das Modell nimmt sie deshalb mit Lesart (Wertung als Eingabe) auf; sagt die Lesart ‚ja‘, gilt der Rechtssatz, ‚nein‘ lässt den Wortlaut allein sprechen, ‚offen‘ lässt die Entscheidung offen.

**Divergierende Rechtsprechung:** RS0132762 nennt selbst gegenteilige Entscheidungen (13 Os 135/11v, 14 Os 158/13m, 13 Os 26/17y), die den Einwand der fehlenden Anlasstat als Z 10 einordneten; das Modell führt die Zuordnung als Lesart (offen bei Divergenz).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nach öffentlicher mündlicher Hauptverhandlung, die in sinngemäßer Anwendung … durchzuführen ist‘ (§ 434a Satz 1 und 2):** Der Satz ist im RIS mitten im Satz getrennt; das Modell rechnet beide Stellen gemeinsam.
* **‚kann … anordnen‘ (§ 434b Abs 1 Satz 1):** Ermächtigung (hinreichend); ob sie bei Anklage ohne Antrag auch ohne Anhörung wirkt, regelt Abs 3 Satz 1 (Anhörungspflicht).
* **‚bei sonstiger Nichtigkeit‘ (§ 434d Abs 1 und 2):** Das Modell rechnet die Nichtigkeit bei Fehlen der Anwesenheit; die Rüge selbst richtet sich nach § 281.
* **‚alle Rechtsmittel, die dem Betroffenen zustehen‘ (§ 434c Abs 2 Satz 1):** Das Modell rechnet nur die Befugnis, nicht den Umfang der einzelnen Rechtsmittel.

## Befunde

* **Form (`form_beispiele`):** Urteil nach öffentlicher mündlicher Hauptverhandlung.
* **Änderung (`aenderung_beispiele`, `strafurteil_beispiele`):** Unterbringung ohne Antrag nur bei Anklage und Voraussetzungen (hinreichend); Strafurteil aufgrund des Antrags je nach Ausgang von `unterbringung21`.
* **Zulässigkeit (`ausspruch_beispiele`, `ausspruch_nur_bei_durchgehender_besetzung`):** Der Ausspruch nur bei durchgehender Besetzung, Verteidigung und Sachverständigem; sonst vertagen und wiederholen.
* **Vertreter (`vertreter_beispiele`):** Bekanntmachung, Befugnisse, Fristbeginn unabhängig vom Betroffenen (`fristende_unabhaengig_vom_betroffenen`), Rechte des Verteidigers (hinreichend).
* **Anfechtung (`ruege_beispiele`, `prognose_nie_nichtigkeit`, `jeder_gegenstand_mit_berufung`):** Der Inhalt der Prognose nur mit Berufung.

**Annahmen:** Alle Wertungen sind Eingaben (Voreinstellung nur offen).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 123 Mutanten, 110 gültig, 107 getötet, 3 überlebt, 13 ungültig. Die 3 Überlebenden: `vertreterBefugt` und `verteidigerHatRechteDesVertreters` (Operanden von `und` und `oder` vertauscht, gleichwertig), `fristendeFuerVertreter` (Ereignis und Dauer vertauscht: `fristende` addiert beide, gleichwertig). Für `berufungZulaessig` (fester Ausgang je Gegenstand, gewollt, Satz `jeder_gegenstand_mit_berufung`) und `z9aStattZ10` hat das Werkzeug keinen gültigen Mutanten; ein gezielter Mutant wurde getötet. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-16.md`).

## Nicht modelliert

* @nicht-modelliert p434b/abs3/satz2: Verweis auf § 434e, der in diesem Modul gerechnet ist.
* @nicht-modelliert p434e/abs1/satz2: Verweis auf § 313 (Fragestellung bei anderen Zusatzfragen) und den Antrag nach § 21 Abs 2 StGB; im Paket nicht berührt.
* @nicht-modelliert p434f/abs2: Verweis auf das 16. Hauptstück (Wiederaufnahme, Erneuerung, Wiedereinsetzung).

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 434a bis 434f StPO, §§ 21 StGB, § 260 StPO, OGH RS0134600, RS0116498, RS0132762 | `form_beispiele`, `aenderung_beispiele`, `strafurteil_beispiele`, `ausspruch_beispiele`, `ausspruch_nur_bei_durchgehender_besetzung`, `vertreter_beispiele`, `fristende_unabhaengig_vom_betroffenen`, `ruege_beispiele`, `prognose_nie_nichtigkeit`, `jeder_gegenstand_mit_berufung`, `hauptverhandlung_beispiele`, `geschworene_beispiele`

namespace AustrianLawLean.StPO.EntscheidungDurchUrteil

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht Gerichtsbesetzung)
open AustrianLawLean.StGB.VorbeugendeMassnahmen (Lage21 Unterbringung21 unterbringung21 voraussetzungen21 muster21)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 434a: Form -/

/-- Die Form der Entscheidung. -/
inductive Form where
  | urteil
  | beschluss
  deriving DecidableEq, Repr

/-- § 434a Satz 1 und 2: Das Gericht entscheidet über die Unterbringung nach öffentlicher mündlicher Hauptverhandlung, die in sinngemäßer Anwendung der Bestimmungen des 14. und 15. Hauptstücks durchzuführen ist, durch Urteil: Ein Urteil nach öffentlicher mündlicher Hauptverhandlung entspricht dem Gesetz (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p434a/t1/satz1
    * @key p434a/t1/satz2 -/
def entscheidungsform (f : Form) (oeffentlichMuendlicheHauptverhandlung : Bool) : Ausgang :=
  if f = .urteil && oeffentlichMuendlicheHauptverhandlung then .besteht else .nichtGeregelt

/-- Beispiele zur Form (beidseitig). -/
theorem form_beispiele :
    entscheidungsform .urteil true = .besteht ∧ entscheidungsform .urteil false = .nichtGeregelt ∧ entscheidungsform .beschluss true = .nichtGeregelt := by
  decide

/-! ## § 434b: Änderung des Verfahrensgegenstands -/

/-- § 434b Abs 1 Satz 1: Das Gericht kann bei Vorliegen der Voraussetzungen eine Unterbringung auch anordnen, wenn die Tat Gegenstand einer Anklage ist und die Unterbringung in der Anklageschrift nicht beantragt wurde (Ermächtigung, hinreichend aus den Voraussetzungen des § 21 StGB nach `voraussetzungen21`); ohne Anklage oder mit Antrag sagt der Satz nichts.
    * @key p434b/abs1/satz1 -/
def unterbringungOhneAntrag (l : Lage21) (tatGegenstandEinerAnklage unterbringungInAnklageBeantragt : Bool) : Ausgang :=
  if tatGegenstandEinerAnklage && !unterbringungInAnklageBeantragt then vonWertungHinreichend (voraussetzungen21 l) else .nichtGeregelt

/-- Das Erkenntnis aufgrund des Antrags auf Unterbringung. -/
inductive Erkenntnis where
  | strafe
  | strafeUndUnterbringung
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 434b Abs 1 Satz 2: Aufgrund eines Antrags auf Unterbringung kann das Gericht auf eine Strafe oder auf eine Strafe und eine Unterbringung nach § 21 Abs 2 StGB erkennen, wenn es zum Ergebnis kommt, dass der Betroffene wegen der Tat bestraft werden kann oder die Voraussetzungen des § 21 Abs 2 StGB vorliegen (nach `unterbringung21`): Strafe und Unterbringung bei zugleich mit der Strafe, Strafe bei Bestrafbarkeit ohne Unterbringung, sonst nicht geregelt; offene Lage offen.
    * @key p434b/abs1/satz2 -/
def erkenntnisNachAntrag (antragAufUnterbringung : Bool) (bestraftWerdenKann : Wertung) (l : Lage21) : Erkenntnis :=
  if !antragAufUnterbringung then .nichtGeregelt
  else match unterbringung21 l with
    | .zugleichMitStrafe => .strafeUndUnterbringung
    | .offen => .offen
    | .ohneStrafe | .keine => (match bestraftWerdenKann with | .ja => .strafe | .nein => .nichtGeregelt | .offen => .offen)

/-- § 434b Abs 2: Ist das Landesgericht als Einzelrichter der Ansicht, dass die Voraussetzungen der Unterbringung vorliegen, hat es, nachdem die Beteiligten zu den geänderten Umständen gehört wurden, mit Urteil seine Unzuständigkeit auszusprechen (Satz 1; Satz 2: § 261 sinngemäß). ‚Nachdem‘ ist notwendig: ohne Anhörung ausgeschlossen; mit Anhörung folgt die Pflicht aus der Ansicht (ja: `besteht`, nein: nicht geregelt, offen: offen). Nur für den Einzelrichter.
    * @key p434b/abs2/satz1
    * @key p434b/abs2/satz2 -/
def unzustaendigkeitUrteil (g : Hauptverfahrensgericht) (ansichtVoraussetzungenVorliegen : Wertung) (beteiligteGehoert : Bool) : Ausgang :=
  if g ≠ .landesgerichtEinzelrichter then .nichtGeregelt
  else if !beteiligteGehoert then .ausgeschlossen
  else vonWertungHinreichend ansichtVoraussetzungenVorliegen

/-- § 434b Abs 3 Satz 1: Das Gericht hat den Angeklagten oder Betroffenen in den Fällen des Abs 1 über den geänderten rechtlichen Gesichtspunkt zu hören und über einen allfälligen Vertagungsantrag zu entscheiden (Pflichten, `besteht` in den Fällen des Abs 1; sonst nicht geregelt).
    * @key p434b/abs3/satz1 -/
def anhoerungBeiAenderung (fallDesAbs1 : Bool) : Ausgang := if fallDesAbs1 then .besteht else .nichtGeregelt

/-- § 434b Abs 4: Eine Unterbringung darf nur dann ausgesprochen werden, wenn während der gesamten Hauptverhandlung die Besetzung nach § 434 Abs 2 zweiter Satz und die Anwesenheit des Verteidigers und des Sachverständigen nach § 434d Abs 1 und 2 erfüllt waren (notwendig: sonst ausgeschlossen; sind alle erfüllt, folgt daraus allein nichts: nicht geregelt). Brücke zu `UnterbringungVerfahren.entscheidungsgericht`: Für den Einzelrichter ist das Schöffengericht mit zwei Richtern verlangt.
    * @key p434b/abs4 -/
def ausspruchZulaessig (ausgangsgericht : Hauptverfahrensgericht) (besetzung : Gerichtsbesetzung)
    (verteidigerWaehrendGanzer sachverstaendigerWaehrendGanzer : Bool) : Ausgang :=
  let besetzungErfuellt : Bool :=
    match AustrianLawLean.StPO.UnterbringungVerfahren.entscheidungsgericht ausgangsgericht with
    | .schoeffengerichtZweiRichter => decide (besetzung = .schoeffenZweiRichter)
    | _ => true
  vonWertungNotwendig (Wertung.ofBool (besetzungErfuellt && verteidigerWaehrendGanzer && sachverstaendigerWaehrendGanzer))

/-- Brücke (Allsatz): Ist der Ausspruch nicht ausgeschlossen, war der Verteidiger durchgehend anwesend und war der Sachverständige durchgehend beigezogen. -/
theorem ausspruch_nur_bei_durchgehender_besetzung (g : Hauptverfahrensgericht) (b : Gerichtsbesetzung) (v s : Bool)
    (h : ausspruchZulaessig g b v s ≠ .ausgeschlossen) : v = true ∧ s = true := by
  unfold ausspruchZulaessig at h
  cases v <;> cases s <;> simp [vonWertungNotwendig, Wertung.ofBool] at h ⊢

/-- Beispiele zu den Änderungen und zum Ausspruch (beidseitig). -/
theorem aenderung_beispiele :
    unterbringungOhneAntrag muster21 true false = .besteht ∧ unterbringungOhneAntrag muster21 true true = .nichtGeregelt ∧
    unterbringungOhneAntrag muster21 false false = .nichtGeregelt ∧
    unterbringungOhneAntrag { muster21 with sonstStrafbar := .nein } true false = .nichtGeregelt ∧
    unterbringungOhneAntrag { muster21 with sonstStrafbar := .offen } true false = .offen ∧
    unzustaendigkeitUrteil .landesgerichtEinzelrichter .ja true = .besteht ∧ unzustaendigkeitUrteil .landesgerichtEinzelrichter .ja false = .ausgeschlossen ∧
    unzustaendigkeitUrteil .landesgerichtEinzelrichter .nein true = .nichtGeregelt ∧ unzustaendigkeitUrteil .landesgerichtEinzelrichter .offen true = .offen ∧
    unzustaendigkeitUrteil .schoeffengericht .ja true = .nichtGeregelt ∧
    anhoerungBeiAenderung true = .besteht ∧ anhoerungBeiAenderung false = .nichtGeregelt := by
  decide

/-- Beispiele zum Strafurteil aufgrund des Antrags. -/
theorem strafurteil_beispiele :
    erkenntnisNachAntrag true .ja { muster21 with zurechnungsunfaehig := .nein } = .strafeUndUnterbringung ∧
    erkenntnisNachAntrag true .ja { muster21 with sonstStrafbar := .nein } = .strafe ∧
    erkenntnisNachAntrag true .nein { muster21 with sonstStrafbar := .nein } = .nichtGeregelt ∧
    erkenntnisNachAntrag true .offen { muster21 with sonstStrafbar := .nein } = .offen ∧
    erkenntnisNachAntrag true .ja { muster21 with zurechnungsunfaehig := .offen } = .offen ∧
    erkenntnisNachAntrag false .ja { muster21 with zurechnungsunfaehig := .nein } = .nichtGeregelt := by
  decide

/-- Beispiele zum Ausspruch: Einzelrichter nur mit zwei Richtern im Schöffengericht; Schöffengericht ohne Bindung an die Besetzung. -/
theorem ausspruch_beispiele :
    ausspruchZulaessig .landesgerichtEinzelrichter .schoeffenZweiRichter true true = .nichtGeregelt ∧
    ausspruchZulaessig .landesgerichtEinzelrichter .einzelrichter true true = .ausgeschlossen ∧
    ausspruchZulaessig .schoeffengericht .schoeffenEinRichter true true = .nichtGeregelt ∧
    ausspruchZulaessig .schoeffengericht .schoeffenEinRichter false true = .ausgeschlossen ∧
    ausspruchZulaessig .schoeffengericht .schoeffenEinRichter true false = .ausgeschlossen := by
  decide

/-! ## § 434c: gesetzlicher Vertreter -/

/-- § 434c Abs 1: Hat der Betroffene einen gesetzlichen Vertreter, dessen Wirkungsbereich die Vertretung im Unterbringungsverfahren umfasst, sind ihm Anklage oder Antrag und alle gerichtlichen Entscheidungen auf dieselbe Weise bekanntzumachen wie dem Betroffenen, und er ist zur Hauptverhandlung zu laden (Pflichten, `besteht`); sonst nicht geregelt.
    * @key p434c/abs1/satz1
    * @key p434c/abs1/satz2 -/
def bekanntmachungAnVertreter (hatGesetzlichenVertreter wirkungsbereichUmfasstVerfahren : Bool) : Ausgang :=
  if hatGesetzlichenVertreter && wirkungsbereichUmfasstVerfahren then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0101698) zu § 434c: Verstöße gegen die Bekanntmachungs- und Benachrichtigungspflichten können durch Urteilszustellung an den gesetzlichen Vertreter samt entsprechender Belehrung saniert werden (hinreichend: bei beidem und geltender Lesart `besteht`; sonst nicht geregelt; offen: offen).
    * Rechtsprechung zu § 434c. -/
def verstossSaniert (urteilZugestellt belehrt : Bool) (rs0101698Gilt : Wertung) : Ausgang :=
  if urteilZugestellt && belehrt then vonWertungHinreichend rs0101698Gilt else .nichtGeregelt

/-- § 434c Abs 2 Satz 1: Der gesetzliche Vertreter ist berechtigt, für den Betroffenen auch gegen dessen Willen Einspruch gegen die Anklageschrift oder den Antrag zu erheben und gegen das Urteil alle Rechtsmittel zu ergreifen (Befugnis, `besteht`, mit gesetzlichem Vertreter; sonst nicht geregelt).
    * @key p434c/abs2/satz1 -/
def vertreterBefugt (hatGesetzlichenVertreter wirkungsbereichUmfasstVerfahren : Bool) : Ausgang :=
  bekanntmachungAnVertreter hatGesetzlichenVertreter wirkungsbereichUmfasstVerfahren

/-- Rechtsprechung (RS0127577) zu § 434c: Der Sachwalter (heute Erwachsenenvertreter) als gesetzlicher Vertreter hat nicht das Recht, gegen den Willen des Betroffenen ein Rechtsmittel zurückzuziehen: ausgeschlossen bei geltender Lesart (nein: Wortlaut allein, nicht geregelt; offen: offen); ohne Widerspruch des Betroffenen sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 434c. -/
def rechtsmittelzuruecknahmeDurchVertreter (gegenWillenDesBetroffenen : Bool) (rs0127577Gilt : Wertung) : Ausgang :=
  if !gegenWillenDesBetroffenen then .nichtGeregelt
  else match rs0127577Gilt with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- § 434c Abs 2 Satz 2: Die Frist zur Erhebung von Rechtsmitteln läuft für den gesetzlichen Vertreter ab dem Tag, an dem ihm die Entscheidung bekanntgemacht wird: Das Ende der Frist hängt nur vom Tag der Bekanntmachung an den Vertreter ab (über `Fristberechnung84.fristende`); der Tag der Bekanntmachung an den Betroffenen ist ohne Einfluss (gewollt wirkungsloser Parameter, bewiesen in `fristende_unabhaengig_vom_betroffenen`).
    * @key p434c/abs2/satz2 -/
def fristendeFuerVertreter (k : Fristkalender) (_bekanntmachungAnBetroffenen bekanntmachungAnVertreter : Tag) (fristTage : Nat) : Tag :=
  fristende k bekanntmachungAnVertreter fristTage

/-- Der Tag der Bekanntmachung an den Betroffenen ändert das Ende der Frist für den Vertreter nicht (Allsatz). -/
theorem fristende_unabhaengig_vom_betroffenen (k : Fristkalender) (b1 b2 v : Tag) (n : Nat) :
    fristendeFuerVertreter k b1 v n = fristendeFuerVertreter k b2 v n := rfl

/-- Die Gründe, aus denen der Verteidiger die Rechte des gesetzlichen Vertreters hat, mit dem Ausschluss. -/
inductive Ausschlussgrund where
  | verdaechtigOderUeberwiesen
  | kannNichtBeistehen
  | nichtZurHauptverhandlungErschienen
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0101703) zu § 434c: Ist der gesetzliche Vertreter Opfer der Tat des Betroffenen, liegt ein Kollisionsfall vor (er kann dem Betroffenen aus anderen Gründen nicht beistehen); Lesart als Eingabe: ja zählt, nein zählt nicht, offen offen; ohne Opfereigenschaft ‚nein‘.
    * Rechtsprechung zu § 434c. -/
def kollisionsfall (vertreterIstOpfer : Bool) (rs0101703Gilt : Wertung) : Wertung :=
  if vertreterIstOpfer then rs0101703Gilt else .nein

/-- § 434c Abs 3: Der Verteidiger hat auch die Rechte des gesetzlichen Vertreters, wenn dieser der Beteiligung an der Tat verdächtig oder überwiesen ist, dem Betroffenen aus anderen Gründen nicht beistehen kann oder zur Hauptverhandlung nicht erschienen ist (Satz 1), und wenn der Betroffene in den Fällen des § 21 Abs 1 StGB keinen gesetzlichen Vertreter hat (Satz 2). Die Aufzählung ist hinreichend (kein ‚nur‘): Trifft einer der Gründe zu, `besteht` das Recht; sonst nicht geregelt; offen: offen.
    * @key p434c/abs3/satz1
    * @key p434c/abs3/satz2 -/
def verteidigerHatRechteDesVertreters (verdaechtigOderUeberwiesen kannNichtBeistehen nichtErschienen keinVertreterBeiAbs1 : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder verdaechtigOderUeberwiesen (Wertung.oder kannNichtBeistehen (Wertung.oder nichtErschienen keinVertreterBeiAbs1)))

/-- Rechtsprechung (RS0101695) zu § 434c: Der mit den Rechten des gesetzlichen Vertreters ausgestattete Verteidiger kann gegen den Willen des Betroffenen das Rechtsmittel aufrecht erhalten (hinreichend aus den Rechten des Verteidigers und der Lesart).
    * Rechtsprechung zu § 434c. -/
def verteidigerRechtsmittelGegenWillen (rechteDesVertreters : Ausgang) (rs0101695Gilt : Wertung) : Ausgang :=
  match rechteDesVertreters with
  | .besteht => vonWertungHinreichend rs0101695Gilt
  | .offen => if rs0101695Gilt = .nein then .nichtGeregelt else .offen
  | .ausgeschlossen | .nichtGeregelt => .nichtGeregelt

/-- Rechtsprechung (RS0101701) zu § 434c: Das Nichterscheinen zur Hauptverhandlung schließt den gesetzlichen Vertreter nur von dieser Hauptverhandlung aus, im Gegensatz zu den übrigen Fällen, die einen gänzlichen Verfahrensausschluss bedeuten: `besteht` bei Nichterscheinen und geltender Lesart; bei den anderen Gründen nicht geregelt; offen: offen.
    * Rechtsprechung zu § 434c. -/
def ausschlussNurDieseHauptverhandlung (g : Ausschlussgrund) (rs0101701Gilt : Wertung) : Ausgang :=
  match g with
  | .nichtZurHauptverhandlungErschienen => vonWertungHinreichend rs0101701Gilt
  | .verdaechtigOderUeberwiesen | .kannNichtBeistehen => .nichtGeregelt

/-- § 434c Abs 4 Satz 1: Wird die vorläufige Unterbringung angeordnet oder aufgehoben, ist der gesetzliche Vertreter davon zu verständigen (Pflicht bei einer Anordnung oder Aufhebung und vorhandenem Vertreter).
    * @key p434c/abs4/satz1 -/
def vertreterVerstaendigen (angeordnetOderAufgehoben hatGesetzlichenVertreter : Bool) : Ausgang :=
  if angeordnetOderAufgehoben && hatGesetzlichenVertreter then .besteht else .nichtGeregelt

/-- § 434c Abs 4 Satz 2: Das Recht auf Besuch durch den gesetzlichen Vertreter steht einem vorläufig Angehaltenen im gleichen Umfang zu wie das Recht auf Besuch von einem Rechtsbeistand (Gleichstellung: `besteht` bei vorläufig Angehaltenem mit Vertreter).
    * @key p434c/abs4/satz2 -/
def besuchsrechtDesVertreters (vorlaeufigAngehalten hatGesetzlichenVertreter : Bool) : Ausgang :=
  if vorlaeufigAngehalten && hatGesetzlichenVertreter then .besteht else .nichtGeregelt

/-- Beispiele zum gesetzlichen Vertreter (beidseitig). -/
theorem vertreter_beispiele :
    bekanntmachungAnVertreter true true = .besteht ∧ bekanntmachungAnVertreter true false = .nichtGeregelt ∧ bekanntmachungAnVertreter false true = .nichtGeregelt ∧
    vertreterBefugt true true = .besteht ∧ vertreterBefugt true false = .nichtGeregelt ∧ vertreterBefugt false true = .nichtGeregelt ∧
    verstossSaniert true true .ja = .besteht ∧ verstossSaniert true false .ja = .nichtGeregelt ∧ verstossSaniert true true .offen = .offen ∧
    rechtsmittelzuruecknahmeDurchVertreter true .ja = .ausgeschlossen ∧ rechtsmittelzuruecknahmeDurchVertreter true .nein = .nichtGeregelt ∧
    rechtsmittelzuruecknahmeDurchVertreter true .offen = .offen ∧ rechtsmittelzuruecknahmeDurchVertreter false .ja = .nichtGeregelt ∧
    kollisionsfall true .ja = .ja ∧ kollisionsfall false .ja = .nein ∧ kollisionsfall true .offen = .offen ∧
    verteidigerHatRechteDesVertreters .nein .nein .nein .nein = .nichtGeregelt ∧ verteidigerHatRechteDesVertreters .nein .nein .ja .nein = .besteht ∧
    verteidigerHatRechteDesVertreters .nein .nein .nein .ja = .besteht ∧ verteidigerHatRechteDesVertreters .offen .nein .nein .nein = .offen ∧
    verteidigerRechtsmittelGegenWillen .besteht .ja = .besteht ∧ verteidigerRechtsmittelGegenWillen .nichtGeregelt .ja = .nichtGeregelt ∧
    verteidigerRechtsmittelGegenWillen .offen .nein = .nichtGeregelt ∧
    ausschlussNurDieseHauptverhandlung .nichtZurHauptverhandlungErschienen .ja = .besteht ∧ ausschlussNurDieseHauptverhandlung .kannNichtBeistehen .ja = .nichtGeregelt ∧
    vertreterVerstaendigen true true = .besteht ∧ vertreterVerstaendigen true false = .nichtGeregelt ∧
    besuchsrechtDesVertreters true true = .besteht ∧ besuchsrechtDesVertreters false true = .nichtGeregelt ∧
    fristendeFuerVertreter (argKalender .offen) (tagNr 2026 12 1) (tagNr 2026 12 10) 14 = tagNr 2026 12 24 := by
  decide +kernel

/-! ## § 434d: Hauptverhandlung -/

/-- Die Abschnitte, um die es bei der Beiziehung des Sachverständigen geht. -/
inductive Abschnitt where
  | verhandlungBisSchluss
  | urteilsverkuendung
  | rechtsmittelbelehrung
  deriving DecidableEq, Repr

/-- § 434d Abs 2 und RS0134600: Der Hauptverhandlung ist bei sonstiger Nichtigkeit für die gesamte Dauer ein Sachverständiger beizuziehen; die Anwesenheit nach Schluss der Verhandlung, bei der Urteilsverkündung und bei der Rechtsmittelbelehrung schreibt die Bestimmung nicht vor (nicht geregelt, kein Umkehrschluss).
    * @key p434d/abs2 -/
def sachverstaendigerBeizuziehen (a : Abschnitt) : Ausgang :=
  match a with
  | .verhandlungBisSchluss => .besteht
  | .urteilsverkuendung | .rechtsmittelbelehrung => .nichtGeregelt

/-- § 434d Abs 1 und 2: Fehlt der Verteidiger oder der Sachverständige in der Hauptverhandlung, tritt Nichtigkeit ein (`besteht`; je ein Fehlen genügt); fehlt keiner, folgt nichts (`nichtGeregelt`).
    * @key p434d/abs1
    * @key p434d/abs2 -/
def nichtigkeitWegenFehlens (verteidigerWaehrendGanzer sachverstaendigerWaehrendGanzer : Bool) : Ausgang :=
  if !verteidigerWaehrendGanzer || !sachverstaendigerWaehrendGanzer then .besteht else .nichtGeregelt

/-- § 434d Abs 3: Ist in der Hauptverhandlung, in der über die Unterbringung entschieden werden soll, kein Verteidiger anwesend oder kein Sachverständiger beigezogen, ist sie zu vertagen und zu wiederholen (Pflicht, `besteht`, bei Fehlen eines von beiden; sonst nicht geregelt).
    * @key p434d/abs3 -/
def vertagenUndWiederholen (verteidigerAnwesend sachverstaendigerBeigezogen : Bool) : Ausgang :=
  if !verteidigerAnwesend || !sachverstaendigerBeigezogen then .besteht else .nichtGeregelt

/-- § 434d Abs 4 Satz 1 und RS0098515, RS0131928: Wird über mehrere Taten gleichzeitig erkannt und eine Unterbringung angeordnet, ist im Urteil auszusprechen, welche Taten Anlass waren (Pflicht, `besteht`, bei mehreren Taten und Unterbringung; sonst nicht geregelt). Alle idealkonkurrierenden strafbaren Handlungen der Anlasstat sind anzuführen.
    * @key p434d/abs4 -/
def anlasstatImSpruchPflicht (mehrereTaten unterbringungAngeordnet : Bool) : Ausgang :=
  if mehrereTaten && unterbringungAngeordnet then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0131928) zu § 434d: Das Einweisungserkenntnis hat alle idealkonkurrierenden mit Strafe bedrohten Handlungen der Anlasstat anzuführen, auch solche ohne mehr als einjährige Strafdrohung: Pflicht, soweit sie mit der Anlasstat idealkonkurrieren.
    * Rechtsprechung zu § 434d. -/
def anzufuehren (idealkonkurrierendMitAnlasstat : Bool) : Ausgang :=
  if idealkonkurrierendMitAnlasstat then .besteht else .nichtGeregelt

/-- § 434d Abs 4 Satz 2: Die Unterbringung darf nur einmal angeordnet werden (zwei oder mehr Anordnungen: `ausgeschlossen`; eine oder keine: nicht geregelt).
    * @key p434d/abs4 -/
def anordnungenZulaessig (anzahl : Nat) : Ausgang := if 2 ≤ anzahl then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0090390) zu § 434d: Stützt das Gericht sein Einweisungserkenntnis spruchgemäß auch auf Taten, die nach ihrer Strafdrohung nicht einweisungsrelevant sein können, hat es seine Einweisungsbefugnis überschritten: Nichtigkeit nach § 281 Abs 1 Z 11 (`besteht`), auch wenn daneben eine einweisungsrelevante Anlasstat zur Last liegt; sonst nicht geregelt.
    * Rechtsprechung zu § 434d. -/
def einweisungUeberschreitet (tatImSpruchEinweisungsrelevant imSpruchAlsAnlass : Bool) : Ausgang :=
  if imSpruchAlsAnlass && !tatImSpruchEinweisungsrelevant then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0120576) zu § 434d: Wird ein Teil des Ausspruchs über mehrere einer Einweisung nach § 21 Abs 1 StGB zugrunde liegende Anlasstaten aufgehoben, ist der Einweisungsausspruch zwingend zur Gänze aufzuheben (Lesart: ja `besteht`; nein: nicht geregelt; offen: offen; ohne Teilaufhebung nicht geregelt).
    * Rechtsprechung zu § 434d. -/
def einweisungsausspruchAufzuheben (teilAufgehoben : Bool) (rs0120576Gilt : Wertung) : Ausgang :=
  if teilAufgehoben then vonWertungHinreichend rs0120576Gilt else .nichtGeregelt

/-- Beispiele zur Hauptverhandlung (beidseitig). -/
theorem hauptverhandlung_beispiele :
    sachverstaendigerBeizuziehen .verhandlungBisSchluss = .besteht ∧ sachverstaendigerBeizuziehen .urteilsverkuendung = .nichtGeregelt ∧
    sachverstaendigerBeizuziehen .rechtsmittelbelehrung = .nichtGeregelt ∧
    nichtigkeitWegenFehlens true true = .nichtGeregelt ∧ nichtigkeitWegenFehlens false true = .besteht ∧ nichtigkeitWegenFehlens true false = .besteht ∧
    vertagenUndWiederholen true true = .nichtGeregelt ∧ vertagenUndWiederholen false true = .besteht ∧ vertagenUndWiederholen true false = .besteht ∧
    anlasstatImSpruchPflicht true true = .besteht ∧ anlasstatImSpruchPflicht true false = .nichtGeregelt ∧ anlasstatImSpruchPflicht false true = .nichtGeregelt ∧
    anzufuehren true = .besteht ∧ anzufuehren false = .nichtGeregelt ∧
    anordnungenZulaessig 2 = .ausgeschlossen ∧ anordnungenZulaessig 1 = .nichtGeregelt ∧ anordnungenZulaessig 0 = .nichtGeregelt ∧
    einweisungUeberschreitet false true = .besteht ∧ einweisungUeberschreitet true true = .nichtGeregelt ∧ einweisungUeberschreitet false false = .nichtGeregelt ∧
    einweisungsausspruchAufzuheben true .ja = .besteht ∧ einweisungsausspruchAufzuheben true .nein = .nichtGeregelt ∧
    einweisungsausspruchAufzuheben true .offen = .offen ∧ einweisungsausspruchAufzuheben false .ja = .nichtGeregelt := by
  decide

/-! ## § 434e: Geschworenengericht -/

/-- § 434e Abs 1 Satz 1: Im Verfahren zur Unterbringung nach § 21 Abs 1 StGB vor dem Geschworenengericht ist den Geschworenen eine Zusatzfrage zu stellen, ob der Betroffene zur Zeit der Tat zurechnungsunfähig war (Pflicht, `besteht`; sonst nicht geregelt).
    * @key p434e/abs1/satz1 -/
def zusatzfrageZurechnungsunfaehigkeit (g : Hauptverfahrensgericht) (verfahrenNach21Abs1 : Bool) : Ausgang :=
  if g = .geschworenengericht && verfahrenNach21Abs1 then .besteht else .nichtGeregelt

/-- § 434e Abs 2 und RS0089955: Über die Anordnung der Unterbringung entscheidet der Schwurgerichtshof gemeinsam mit den Geschworenen (§ 303): `besteht` vor dem Geschworenengericht; sonst nicht geregelt.
    * @key p434e/abs2 -/
def entscheidetGemeinsam (g : Hauptverfahrensgericht) : Ausgang :=
  if g = .geschworenengericht then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0089955) zu § 434e: Bei der gemeinsamen Entscheidung kommt eine Fragestellung nach §§ 310 ff nicht in Betracht (Lesart als Eingabe, zur früheren Zählung § 432): bei gemeinsamer Entscheidung und geltender Lesart `ausgeschlossen`; Lesart nein: nicht geregelt; offen: offen.
    * Rechtsprechung zu § 434e. -/
def fragestellungErforderlich (gemeinsam : Ausgang) (rs0089955Gilt : Wertung) : Ausgang :=
  match gemeinsam with
  | .besteht => (match rs0089955Gilt with | .ja => .ausgeschlossen | .nein => .nichtGeregelt | .offen => .offen)
  | _ => .nichtGeregelt

/-- Beispiele zum Geschworenengericht (beidseitig). -/
theorem geschworene_beispiele :
    zusatzfrageZurechnungsunfaehigkeit .geschworenengericht true = .besteht ∧ zusatzfrageZurechnungsunfaehigkeit .geschworenengericht false = .nichtGeregelt ∧
    zusatzfrageZurechnungsunfaehigkeit .schoeffengericht true = .nichtGeregelt ∧
    entscheidetGemeinsam .geschworenengericht = .besteht ∧ entscheidetGemeinsam .schoeffengericht = .nichtGeregelt ∧
    fragestellungErforderlich .besteht .ja = .ausgeschlossen ∧ fragestellungErforderlich .besteht .nein = .nichtGeregelt ∧
    fragestellungErforderlich .besteht .offen = .offen ∧ fragestellungErforderlich .nichtGeregelt .ja = .nichtGeregelt := by
  decide

/-! ## § 434f: Anfechtung -/

/-- Der Gegenstand, gegen den sich die Anfechtung des Ausspruchs über die Unterbringung richtet. -/
inductive Gegenstand where
  /-- Die Begehung und Subsumtion der Anlasstat einschließlich der Zurechnungsunfähigkeit (Tatsachenfeststellungen). -/
  | begehungOderSubsumtionAnlasstat
  | zurechnungsunfaehigkeit
  /-- Die tatsächliche Annahme der Kriterien der Unterbringung. -/
  | tatsaechlicheKriterien
  /-- Das Verkennen der gesetzlichen Kriterien der Gefährlichkeitsprognose. -/
  | gesetzlicheKriterienVerkannt
  /-- Der Inhalt der Gefährlichkeitsprognose (Ermessen). -/
  | prognoseInhalt
  deriving DecidableEq, Repr

/-- Die Arten der Nichtigkeitsrüge. -/
inductive Ruege where
  /-- Mängelrüge (Z 5). -/
  | mangel
  /-- Rechts- oder Subsumtionsrüge (Z 9 und 10). -/
  | rechtOderSubsumtion
  /-- Sanktionsrüge (Z 11). -/
  | sanktion
  deriving DecidableEq, Repr

/-- § 434f Abs 1 Satz 1 und die Rechtssätze RS0135227, RS0113980, RS0113981, RS0116498: Welche Rüge der Nichtigkeitsbeschwerde für den Gegenstand in Betracht kommt (`besteht`), ausgeschlossen ist oder der Text offen lässt (`nichtGeregelt`). Der Inhalt der Prognose ist nur mit Berufung zu bekämpfen (jede Rüge ausgeschlossen); die Begehung der Anlasstat ist Gegenstand der Mängel- und der Rechts- oder Subsumtionsrüge, nicht der Sanktionsrüge; die Zurechnungsunfähigkeit der Mängelrüge; die tatsächlichen Kriterien und das Verkennen der gesetzlichen der Sanktionsrüge.
    * @key p434f/abs1/satz1 -/
def ruegeZulaessig (g : Gegenstand) (r : Ruege) : Ausgang :=
  match g, r with
  | .begehungOderSubsumtionAnlasstat, .mangel => .besteht
  | .begehungOderSubsumtionAnlasstat, .rechtOderSubsumtion => .besteht
  | .begehungOderSubsumtionAnlasstat, .sanktion => .ausgeschlossen
  | .zurechnungsunfaehigkeit, .mangel => .besteht
  | .zurechnungsunfaehigkeit, _ => .nichtGeregelt
  | .tatsaechlicheKriterien, .sanktion => .besteht
  | .tatsaechlicheKriterien, _ => .nichtGeregelt
  | .gesetzlicheKriterienVerkannt, .sanktion => .besteht
  | .gesetzlicheKriterienVerkannt, _ => .nichtGeregelt
  | .prognoseInhalt, _ => .ausgeschlossen

/-- Die Berufung gegen den Ausspruch über die Unterbringung ist zugunsten und zum Nachteil des Betroffenen zulässig (§ 434f Abs 1 Satz 1): für jeden Gegenstand `besteht` sie.
    * @key p434f/abs1/satz1 -/
def berufungZulaessig (_g : Gegenstand) : Ausgang := .besteht

/-- Der Inhalt der Gefährlichkeitsprognose ist nie mit Nichtigkeitsbeschwerde angreifbar (Allsatz). -/
theorem prognose_nie_nichtigkeit (r : Ruege) : ruegeZulaessig .prognoseInhalt r = .ausgeschlossen := by
  cases r <;> rfl

/-- Für jeden Gegenstand steht die Berufung offen (Allsatz): Der Inhalt der Prognose ist damit nur mit Berufung zu bekämpfen. -/
theorem jeder_gegenstand_mit_berufung (g : Gegenstand) : berufungZulaessig g = .besteht := rfl

/-- Rechtsprechung (RS0132762) zu § 434f: Der Einwand, die Tat sei nur eine mit Strafe bedrohte Handlung, die als Anlasstat nicht in Betracht kommt, macht den Nichtigkeitsgrund der Z 9 lit a geltend, wenn die Abweisung des Antrags die Konsequenz wäre: hinreichend (ja: `besteht`; nein: nicht geregelt; offen: offen, auch wegen der gegenteiligen früheren Entscheidungen).
    * Rechtsprechung zu § 434f. -/
def z9aStattZ10 (konsequenzAbweisungDesAntrags : Wertung) : Ausgang := vonWertungHinreichend konsequenzAbweisungDesAntrags

/-- § 434f Abs 1 Satz 2: Die Anmeldung der Nichtigkeitsbeschwerde oder der Berufung hat aufschiebende Wirkung (`besteht`, wenn angemeldet; sonst nicht geregelt).
    * @key p434f/abs1/satz2 -/
def aufschiebendeWirkung (angemeldet : Bool) : Ausgang := if angemeldet then .besteht else .nichtGeregelt

/-- Beispiele zur Anfechtung (beidseitig, je Gegenstand und Rüge). -/
theorem ruege_beispiele :
    ruegeZulaessig .begehungOderSubsumtionAnlasstat .mangel = .besteht ∧ ruegeZulaessig .begehungOderSubsumtionAnlasstat .rechtOderSubsumtion = .besteht ∧
    ruegeZulaessig .begehungOderSubsumtionAnlasstat .sanktion = .ausgeschlossen ∧
    ruegeZulaessig .zurechnungsunfaehigkeit .mangel = .besteht ∧ ruegeZulaessig .zurechnungsunfaehigkeit .sanktion = .nichtGeregelt ∧
    ruegeZulaessig .tatsaechlicheKriterien .sanktion = .besteht ∧ ruegeZulaessig .tatsaechlicheKriterien .mangel = .nichtGeregelt ∧
    ruegeZulaessig .gesetzlicheKriterienVerkannt .sanktion = .besteht ∧ ruegeZulaessig .gesetzlicheKriterienVerkannt .rechtOderSubsumtion = .nichtGeregelt ∧
    ruegeZulaessig .prognoseInhalt .sanktion = .ausgeschlossen ∧ berufungZulaessig .prognoseInhalt = .besteht ∧
    z9aStattZ10 .ja = .besteht ∧ z9aStattZ10 .nein = .nichtGeregelt ∧ z9aStattZ10 .offen = .offen ∧
    aufschiebendeWirkung true = .besteht ∧ aufschiebendeWirkung false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.EntscheidungDurchUrteil
