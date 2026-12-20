import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.Beweisantraege
import AustrianLawLean.StPO.OeffentlichkeitHauptverhandlung
import AustrianLawLean.StPO.VerhandlungsleitungOrdnung

/-!
# Beweisverfahren in der Hauptverhandlung: Anträge, Reihenfolge, Vorlage, Beweisanordnung (§§ 238, 246, 253, 254 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 238 (`NOR40092967`), § 246 (`NOR12030553`), § 253 (`NOR12030560`), § 254 (`NOR40093221`).

Das Modul rechnet, **wer über Anträge in der Hauptverhandlung entscheidet und wie** (§ 238: Beschluss des Schöffengerichts bei Beweisanträgen, gegensätzlichen oder unbestrittenen, aber nicht gewährten Anträgen; Verkündung samt Gründen; kein selbständiges Rechtsmittel), **in welcher Reihenfolge die Beweise aufgenommen und wann Beweismittel fallen gelassen werden** (§ 246), **die Vorlage der Gegenstände an Angeklagte, Zeugen und Sachverständige** (§ 253) und **was der Vorsitzende von Amts wegen anordnen kann** (§ 254: Ladung von Zeugen und Sachverständigen, neue Sachverständige, Augenschein, Bericht an das Schöffengericht). Brücken führen zu `StPO.Beweisantraege` (Formerfordernisse und Grundlage der Verfahrensrüge, amtswegige Aufklärung), `StPO.VerhandlungsleitungOrdnung` (Entbehrlichkeit der Beweisaufnahme nach § 232 Abs 2) und `StPO.OeffentlichkeitHauptverhandlung` (Ausschluss der Öffentlichkeit für die Vorführung nach § 253).

Zitate:
* **§ 238 StPO:**
  * § 238 Abs 1: „Über Beweisanträge (§ 55 Abs. 1 und 2), die in der Hauptverhandlung gestellt werden, entscheidet das Schöffengericht mit Beschluss (§ 40 Abs. 2 und § 116 Abs. 4 Geo), soweit ihnen der Vorsitzende (§ 254) nicht Folge zu geben gedenkt.“
  * § 238 Abs 2: „Nach Abs. 1 ist auch vorzugehen, wenn von den Beteiligten des Verfahrens in der Hauptverhandlung sonst gegensätzliche Anträge gestellt werden oder der Vorsitzende einem unbestrittenen Antrag eines Beteiligten nicht Folge zu geben gedenkt.“
  * § 238 Abs 3 Satz 1: „Der Beschluss ist samt seinen Entscheidungsgründen sofort, jedenfalls jedoch vor Schluss der Verhandlung mündlich zu verkünden.“
  * § 238 Abs 3 Satz 2: „Den Beteiligten steht ein selbständiges, die weitere Verhandlung hemmendes Rechtsmittel gegen ihn nicht zu (§ 86 Abs. 3).“
* **§ 246 StPO:**
  * § 246 Abs 1: „Nach der Vernehmung des Angeklagten sind die Beweise in der vom Vorsitzenden bestimmten Ordnung vorzuführen und in der Regel die vom Ankläger vorgebrachten Beweise zuerst aufzunehmen.“
  * § 246 Abs 2: „Der Ankläger und der Angeklagte können im Laufe der Hauptverhandlung Beweismittel fallen lassen, jedoch nur, wenn der Gegner zustimmt.“
* **§ 253 StPO:**
  * § 253: „Im Laufe oder am Schlusse des Beweisverfahrens läßt der Vorsitzende dem Angeklagten und, soweit es nötig ist, den Zeugen und Sachverständigen die Gegenstände, die zur Aufklärung des Sachverhaltes dienen können, vorlegen und fordert sie auf, sich zu erklären, ob sie diese anerkennen.“
* **§ 254 StPO:**
  * § 254 Abs 1: „Der Vorsitzende ist ermächtigt, ohne Antrag der Beteiligten des Verfahrens Zeugen und Sachverständige, von denen nach dem Gange der Verhandlung Aufklärung über erhebliche Tatsachen zu erwarten ist, im Laufe des Verfahrens vorladen und nötigenfalls vorführen zu lassen und zu vernehmen.“
  * § 254 Abs 2 Satz 1: „Der Vorsitzende kann auch neue Sachverständige bestellen oder die Aufnahme anderer Beweise anordnen, insbesondere einen Augenschein in Anwesenheit der Beteiligten des Verfahrens durchführen oder durch den beisitzenden Richter vornehmen lassen.“
  * § 254 Abs 2 Satz 2: „Soweit besondere Umstände eine Durchführung der Beweisaufnahme vor dem Schöffengericht nicht zulassen, ist über die Ergebnisse in der Hauptverhandlung zu berichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 238: 67 Treffer, 10 gelesen; § 246: 18 Treffer, 10 gelesen; § 253: 1 Treffer, gelesen; § 254: 23 Treffer, 10 gelesen. Nicht abgefragt: die übrigen Treffer zu §§ 238, 246 und 254, VwGH und VfGH.

* **OGH RS0130796** (`ECLI:AT:OGH0002:2016:RS0130796`, 15Os31/16x; 15Os83/16v (15Os84/16s); 15Os54/17f; 14Os112/18d; 13Os104/20y; 13Os91/21p; 13Os72/22w; 14Os106/22b; 15Os88/22p; 15Os13/23k; 13Os19/23b; 15Os101/23a; 14Os35/24i; 15Os89/24p; 14Os61/23m; 11Os41/25a; 12Os10/26a; 11Os88/26i; 2026-11-17; zu § 238): »Auch andere (als Beweis-)Anträge müssen Begründungserfordernissen entsprechen, um ihre Beurteilung zu ermöglichen.«
  Gerechnet in `sonstigerAntragUeberpruefbar` (die Begründungserfordernisse sind eine notwendige Bedingung, um die Beurteilung zu ermöglichen).
* **OGH RS0133887** (`ECLI:AT:OGH0002:2022:RS0133887`, 11Os92/21w; 14Os63/22d; 11Os86/26w; 2026-10-20; zu § 238): »Nur auf eine die Leitung des Verfahrens betreffende Verfügung gerichtete Anträge sind Gegenstand einer Überprüfung iSd Z 4.«
  Gerechnet in `sonstigerAntragUeberpruefbar` (notwendige Bedingung: ‚nur‘ auf die Leitung des Verfahrens gerichtete Anträge).
* **OGH RS0121628** (`ECLI:AT:OGH0002:2006:RS0121628`, 13Os104/06b; 11Os104/04; 14Os162/10w; 13Os123/10b; 14Os85/11y; 15Os106/11v; 15Os170/11f (15Os171/11b); 13Os47/13f; 14Os2/14x; 14Os91/14k; 15Os136/14k; 15Os147/14b; 15Os94/15k; 12Os146/15k; 15Os175/15x; 13Os61/16v; 14Os75/16k; 14Os144/15f; 13Os97/16p; 15Os83/16v (15Os84/16s); 12Os56/17b; 13Os51/17z; 2Ds6/17f; 15Os47/18b; 13Os19/18w; 13Os30/18p; 12Os89/19h; 15Os24/19x; 14Os121/19d; 14Os30/20y; 15Os16/20x; 13Os20/20w; 13Os66/21m; 15Os15/21a; 13Os73/21s; 13Os91/21p; 13Os68/22g; 13Os46/22x; 14Os110/22s; 13Os25/23k; 11Os34/23v; 11Os33/23x; 13Os68/23h; 15Os101/23a; 13Os47/24x; 13Os17/24k; 15Os133/24h; 14Os14/25b (14Os18/25s); 13Os25/25p; 13Os78/25g; 12Os84/25g; 15Os111/25z; 11Os81/25h; 13Os109/25s; 12Os118/25g; 13Os118/25i (13Os119/25m); 13Os120/25h; 15Os134/25g; 13Os20/26d; 15Os139/25t; 2Ds1/26h; 13Os67/26s; 2026-09-23; zu § 238): »Wenn das Gericht eine der Vorschriften des § 238 StPO über die Vorgangsweise bei der Entscheidung über Anträge missachtet, kann zwar deren Einhaltung dahin begehrt werden, dass über den Antrag sofort entschieden und die aus Sicht des erkennenden Gerichts maßgeblichen Gründe gleichzeitig verkündet und im Protokoll ersichtlich gemacht werden, und es kann die Missachtung eines derartigen Begehrens mit Verfahrensrüge (Z 4) bekämpft werden. Die Richtigkeit der Begründung für eine abweisliche Entscheidung steht jedoch nicht unter Nichtigkeitssanktion, wenn nur dem Antrag auch nach der - auf den Zeitpunkt der Antragstellung bezogenen - Ansicht des Obersten Gerichtshofes (im Ergebnis) keine Berechtigung zukam. § 281 Abs 1 Z 4 StPO stellt nämlich auf das Zwischenerkenntnis selbst oder dessen Unterlassung, nicht aber auf die Gründe für das Zwischenerkenntnis oder deren Unterlassung ab. So wird einerseits in verfahrensbeschleunigender Weise (vgl Art 6 Abs 1 MRK) verhindert, dass beantragte Beweisaufnahmen wegen der Möglichkeit eines Begründungsfehlers - obwohl unerheblich - zeitaufwändig veranstaltet werden, andererseits sichergestellt, dass Antragsteller auf Mängel ihrer Anträge (aus der Sicht des Erstgerichtes; § 3 StPO) aufmerksam gemacht werden und ein ergänzendes Vorbringen erstatten können (WK-StPO § 281 Rz 315 f, 318).«
  Gerechnet in `ruegeWegenMissachtungDesBegehrens` (das Begehren auf sofortige Entscheidung samt Gründen und seine Missachtung; Ermächtigung, hinreichende Bedingung).
* **OGH RS0099099** (`ECLI:AT:OGH0002:1991:RS0099099`, 15Os5/91; 14Os88/00; 15Os30/03; 15Os6/03; 11Os40/03; 13Os60/03; 14Os69/03; 15Os100/04; 13Os110/04; 15Os52/05v; 14Os67/05t; 14Os52/06p; 12Os34/06a; 11Os123/07h; 13Os122/07a; 15Os131/08s; 14Os171/08s; 13Os87/08f; 14Os15/09a; 13Os150/09x; 11Os49/10f; 14Os147/10i; 15Os34/11f; 12Os31/12v; 14Os71/12s; 12Os140/12y; 11Os83/13k (11Os84/13g; 11Os99/13p); 14Os8/14d; 15Os10/14f; 14Os142/14k; 11Os10/15b; 13Os71/15p; 13Os109/15a; 12Os146/15k; 12Os119/15i; 11Os26/16g; 14Os27/16a (14Os124/16s); 13Os143/17d; 14Os55/18x; 14Os11/18a (14Os99/18t); 13Os13/20s; 15Os16/20x; 11Os132/20a; 15Os74/21b (15Os75/21z); 15Os111/21v; 15Os108/21b; 15Os138/21i; 14Os16/22t; 12Os128/21x; 13Os18/22d; 15Os6/23f; 13Os15/23i; 13Os29/23y; 15Os64/23k; 13Os119/22g; 13Os21/23x; 13Os83/24s; 13Os37/25b; 12Os56/26s (12Os57/26p); 13Os67/26s; 2026-09-23; zu § 238): »Nur Beweisanträge, die während der Hauptverhandlung gestellt wurden, können Grundlage einer Verfahrensrüge sein. Anträge, die in Schriftsätzen außerhalb der Hauptverhandlung eingebracht wurden, erfüllen diese Voraussetzungen nur, wenn sie vom Antragsteller in der Hauptverhandlung wiederholt wurden. Eine bloße Verlesung (durch das Gericht) ersetzt die Antragstellung in der Hauptverhandlung nicht. Das gilt auch, wenn sich das Gericht - demnach überflüssig - in einem Zwischenerkenntnis mit dem in den Schriftsätzen enthaltenen Beweisanträgen auseinandersetzte.«
  Gerechnet in `beweisantragRuegbar` (Brücke zu `StPO.Beweisantraege.grundlageVerfahrensruege`, dort ist der Rechtssatz gerechnet).
* **OGH RS0118444** (`ECLI:AT:OGH0002:2004:RS0118444`, 11Os152/03; 14Os175/03; 15Os15/04; 14Os170/03; 12Os20/04; 14Os92/03; 15Os22/04; 14Os40/04; 11Os28/04; 14Os57/04; 14Os93/04; 11Os82/04; 11Os76/04; 14Os107/04; 13Os135/03; 15Os89/04; 14Os117/04; 13Os110/04; 14Os100/04; 15Os150/04; 15Os37/05p; 13Os16/05k; 15Os25/05y; 14Os47/05a; 14Os60/05p; 13Os15/05p; 11Os109/05x; 12Os124/05k; 12Os90/05k; 11Os12/06h; 13Os10/06d; 11Os34/06v; 12Os53/06w; 14Os33/06v; 15Os48/06g; 13Os61/07f; 14Os111/07s; 13Os91/07t; 13Os101/07p; 12Os11/08x; 15Os63/07i; 13Os68/08m; 13Os84/08i; 14Os104/08p; 15Os168/08g; 15Os44/09y; 13Os31/09x; 13Os35/09k; 1Bkd2/09; 14Os55/08g; 13Os180/08g; 12Os71/09x; 13Os84/09s; 15Os24/10h; 13Os40/10x; 14Os10/10t (14Os11/10i); 15Os136/10d; 15Os142/10m; 11Os130/10t; 15Os28/10x; 13Os12/11f; 12Os4/11x; 11Os46/11s; 15Os55/11v; 15Os65/11i; 11Os6/12k; 12Os188/11f; 12Os17/12k; 12Os7/12i; 15Os99/12s; 14Os95/12w; 11Os39/13i; 15Os20/13z; 15Os1/13f; 15Os28/13a; 13Os47/13f; 13Os44/13i; 13Os46/13h; 12Os98/13y; 14Os148/13s; 15Os7/14i; 11Os27/14a; 15Os59/14m; 25Os8/14k; 17Os7/14d; 14Os117/14h; 14Os22/15i; 12Os42/16t; 12Os62/16h; 15Os83/16v (15Os84/16s); 14Os62/17z; 14Os102/17g; 15Os125/17x; 13Os82/18k; 13Os109/18f; 11Os149/19z; 13Os13/20s; 13Os35/20a; 11Os126/20v; 14Os110/20p; 24Ds1/21p; 11Os16/22w; 15Os8/23z; 15Os38/22k; 21Ds3/23p; 14Os100/24y; 14Os8/25w; 15Os7/26g; 2026-02-25; zu § 238): »Einem Beweisantrag muss neben Beweismittel und Beweisthema stets zu entnehmen sein, warum die beantragte Beweisaufnahme das vom Antragsteller behauptete Ergebnis erwarten lasse (WK-StPO § 281 Rz 330) und inwieweit dieses für die Schuldfrage und Subsumtionsfrage von Bedeutung ist.«
  Gerechnet in `beweisantragRuegbar` (Brücke zu `StPO.Beweisantraege.antragFormgerecht`, dort ist der Rechtssatz gerechnet).
* **OGH RS0116749** (`ECLI:AT:OGH0002:2002:RS0116749`, 14Os127/01; 14Os31/03; 12Os15/03; 13Os65/03; 13Os149/03; 13Os170/03; 12Os95/02 (12Os98/02; 12Os106/03); 15Os16/04; 13Os118/04; 15Os146/04; 13Os113/05z; 15Os143/05a; 14Os20/06g; 13Os104/06b; 15Os48/06g; 12Os102/07b; 13Os84/07p; 12Os147/07w; 14Os16/08x; 12Os154/07z; 13Os85/08m; 13Os100/08t; 15Os107/08m; 12Os97/08v; 13Os59/09i; 13Os39/09y; 14Os79/09p; 13Os131/09b; 13Os131/12g; 11Os101/13g (11Os139/13wq); 17Os19/13t; 17Os7/14d; 11Os151/14m; 12Os9/15p; 13Os67/14y; 12Os42/15s; 15Os147/14b; 15Os94/15k; 13Os143/14z; 11Os21/16x; 13Os82/15f; 13Os98/15h; 13Os134/15b (13Os135/15z; 13Os136/15x); 13Os18/16w; 11Os64/16w; 14Os144/15f; 17Os14/16m; 13Os10/17w; 13Os33/17b; 15Os97/17d; 12Os54/17h; 2Ds6/17f; 12Os113/17k; 12Os77/17s; 15Os147/17g; 13Os19/18w; 13Os61/18x; 13Os22/18m; 11Os77/19m; 14Os135/19p (14Os4/20z); 15Os16/20x; 12Os67/20z (12Os68/20x); 13Os20/20w; 15Os81/20f; 15Os17/21w; 13Os66/21m; 13Os73/21s; 15Os74/21b (15Os75/21z); 13Os91/21p; 14Os31/22y; 15Os30/22h; 26Ds5/20i; 13Os68/22g; 13Os46/22x; 15Os38/22k; 15Os13/23k; 11Os21/23g; 11Os34/23v; 11Os33/23x; 13Os29/23y; 12Os75/23f; 13Os65/23t; 13Os54/23z; 13Os82/23t; 13Os95/23d; 15Os101/23a; 15Os59/23z; 13Os100/23i; 12Os20/24v; 13Os127/23k; 13Os16/24p; 13Os45/24b (13Os46/24z); 13Os48/24v; 14Os130/23h; 13Os91/24t; 13Os90/24w; 12Os120/24z; 15Os130/24t; 14Os14/25b (14Os18/25s); 13Os23/25v; 14Os61/23m; 13Os33/25i; 23Ds2/24g; 15Os7/26g; 2026-02-25; zu § 238): »Die die Abweisung eines Beweisantrages nach Ansicht des Erstgerichtes rechtfertigenden Entscheidungsgründe stehen als solche nicht unter Nichtigkeitssanktion, wenn nur dem Antrag auch nach der - auf den Zeitpunkt der Antragstellung bezogenen - Ansicht des Obersten Gerichtshofes keine Berechtigung zukam.«
  Gerechnet in `nichtigkeitWegenBegruendungsmangel` (die Begründung der Abweisung steht nicht unter Nichtigkeitssanktion, wenn dem Antrag keine Berechtigung zukam).
* **OGH RS0098117** (`ECLI:AT:OGH0002:1992:RS0098117`, 15Os42/92; 14Os87/04; 15Os111/04; 11Os129/04; 11Os24/06y; 14Os96/05g; 11Os122/06k; 11Os104/04; 15Os103/07x; 14Os2/08p; 14Os82/14m; 15Os52/14g (15Os53/14d); 11Os53/15a (11Os141/15t); 13Os37/16i; 20Ds3/18y; 14Os85/18h; 13Os115/18p; 12Os143/19z; 12Os21/20k; 12Os63/21p; 12Os91/22g; 15Os38/22k; 14Os48/25b; 14Os120/25s; 15Os7/26g; 2026-02-25; zu § 238): »Es ist nicht ausgeschlossen, die neuerliche Vernehmung eines bereits in der Hauptverhandlung vernommenen Zeugen zu begehren; dies allerdings nur dann, wenn im weiteren Verfahren Umstände hervorkommen, die eine neuerliche Vernehmung geboten erscheinen lassen. Dies setzt voraus, dass in dem darauf abzielenden Beweisantrag dargetan wird, aus welchen Gründen sich eine solche Notwendigkeit einer abermaligen Vernehmung eines Zeugen erst nachträglich ergeben hat (9 Os 25/84; 11 Os 45, 46/92).«
  Gerechnet in `neuerlicheVernehmungBeantragbar` (notwendige Bedingung: ‚dies allerdings nur dann‘, wenn neue Umstände hervorkommen und der Antrag das darlegt).
* **OGH RS0098062** (`ECLI:AT:OGH0002:1993:RS0098062`, 11Os38/93; 13Os103/02; 13Os49/11x; 13Os56/11a; 15Os157/24p; 11Os33/25z; 2025-05-06; zu § 238): »Ein besonderes begleitendes Vorbringen zu einem Beweisantrag ist jedenfalls dann geboten, wenn allein schon die Verantwortung des Angeklagten dem Beweisthema zuwiderläuft oder die Unerreichbarkeit des Beweiszweckes indiziert oder wenn vom Angeklagten erst in einem relativ späten Verfahrensstadium neue Behauptungen aufgestellt werden, ohne daß für den Zeitpunkt des Vorbringens ein anderer Grund ersichtlich ist als der einer Anpassung der Verantwortung an die bisherigen Beweisergebnisse. Dabei geht es keineswegs um eine unzulässige Vorwegnahme der Einschätzung der Beweiskraft eines Beweismittels, sondern vielmehr um die Prüfung der Frage, ob von der begehrten Beweisaufnahme überhaupt ein aktuelles Ergebnis "zur Sache" (vgl § 254 Abs 2 StPO) erwartet werden kann. Eine derartige Prüfung des Beweisanbots auf seine Tauglichkeit ist dem erkennenden Gericht schon aus Gründen der Verfahrenskonzentration abverlangt, wobei es nach Maßgabe der konkreten Verfahrenslage durchaus befugt und verhalten ist, ein Beweisbegehren wegen indizierter Aussichtslosigkeit abzulehnen.«
  Gerechnet in `begleitendesVorbringenGeboten` (hinreichende Bedingung: ‚jedenfalls dann geboten‘).
* **OGH RS0098221** (`ECLI:AT:OGH0002:1988:RS0098221`, 15Os2/88; 15Os99/88; 15Os128/88; 14Os4/97; 13Os178/98; 14Os129/05k; 13Os104/06b; 12Os147/07w; 14Os14/24a; 2024-11-05; zu § 238): »Die Beachtung der Vorschrift des § 238 Abs 2 StPO, wonach das Schöffengericht über Beweisanträge in der Hauptverhandlung nicht nur zu entscheiden, sondern auch die Gründe hiefür zu verkünden (und im Protokoll ersichtlich zu machen) hat, ist durch das Wesen eines die Strafverfolgung gleichwie die Verteidigung sichernden Verfahrens geboten, weil sie dem Antragsteller im Interesse der Wahrheitsfindung die Möglichkeit sichern soll, die für die Ablehnung seines Begehrens maßgebend gewesenen Erwägungen allenfalls auf geeignete Weise auszuräumen.«
  Gerechnet in `verkuendungRechtmaessig` (Verkündung samt Gründen; der Rechtssatz zählt die Verkündung nach dem früheren Absatz 2, heute Absatz 3 Satz 1, und nennt auch die Protokollierung, die der geltende Text nicht enthält, siehe ‚Wortlautfragen‘).
* **OGH RS0131378** (`ECLI:AT:OGH0002:2017:RS0131378`, 15Os18/17m (15Os19/17h); 2017-04-05; zu § 246): »Aus einem Wechsel der Person des Verteidigers ist per se kein Recht auf Wiederholung einer Beweisaufnahme ableitbar.«
  Gerechnet in `wiederholungDerBeweisaufnahmeVerlangbar` (der Wechsel der Person des Verteidigers allein begründet kein Recht auf Wiederholung; notwendige Bedingung ist ein weiterer Grund).
* **OGH RS0120548** (`ECLI:AT:OGH0002:2006:RS0120548`, 15Os143/05a; 2006-02-16; zu § 246): »Ein dem Angeklagten nachteiliger Einfluss einer Formverletzung (der Unterlassung der Begründung) ist nicht erkennbar, wenn sich die Beweisanträge - soweit aus den dazu angeführten Beweisthemen und aus dem Umfang der Rüge erkennbar ist - auf Fakten bezogen haben, von denen freigesprochen wurde (WK-StPO § 246 Rz 40).«
  Gerechnet in `nachteiligerEinflussNichtErkennbar` (hinreichende Bedingung: Beweisanträge zu Fakten, von denen freigesprochen wurde).
* **OGH RS0098116** (`ECLI:AT:OGH0002:1971:RS0098116`, 9Os183/71; 13Os44/01; 2001-05-09; zu § 246): »Das Gericht kann ungeachtet des Grundsatzes der Gemeinsamkeit der Beweismittel von der Durchführung von Beweisen ohne Zustimmung der Parteien absehen, wenn es die Beweismittel für unerheblich hält.«
  Gerechnet in `absehenOhneZustimmung` (Ermächtigung bei Unerheblichkeit, Brücke zu `unerheblich` und zu `StPO.VerhandlungsleitungOrdnung.beweisaufnahmeEntbehrlich`; siehe Spannungen).
* **OGH RS0097675** (`ECLI:AT:OGH0002:1983:RS0097675`, 11Os181/83 (11Os196/83); 15Os145/07y (15Os146/07w; 15Os147/07t); 14Os123/17w; 13Os52/23f; 13Os75/25s; 2025-09-24; zu § 246): »Eine zeugenschaftliche Vernehmung einer Person in einer auch gegen sie als Angeklagten (Beschuldigten) durchgeführten Hauptverhandlung ist unzulässig, mag auch die Vernehmung zu einer Tat vorgenommen werden, deretwegen sie nicht unter Anklage steht.«
  Gerechnet in `StPO.ZeugenAussagepflichtBefreiung.istZeuge` (§ 154: der Beschuldigte des Verfahrens ist nicht Zeuge, auch nicht für eine Tat, deretwegen er nicht angeklagt ist); hier nicht doppelt gerechnet.
* **OGH RS0098083** (`ECLI:AT:OGH0002:1923:RS0098083`, 4Os529/23; 11Os181/83 (11Os196/83); 14Os123/17w; 13Os52/23f; 13Os75/25s; 2025-09-24; zu § 246): »Es ist unzulässig, in einem Strafverfahren einen Angeklagten über die für die Schuld eines anderen Angeklagten maßgebenden Tatsachen als Zeugen zu vernehmen.«
  Gerechnet in `StPO.ZeugenAussagepflichtBefreiung.istZeuge` (ein Mitangeklagter ist als Beschuldigter dieses Verfahrens nicht Zeuge); hier nicht doppelt gerechnet.
* **OGH RS0130052** (`ECLI:AT:OGH0002:2015:RS0130052`, 11Os48/15s; 11Os106/15w (11Os107/15t; 11Os110/15h; 11Os121/15a); 11Os129/24s; 11Os147/24p; 2025-01-07; zu § 246): »Nach österreichischem Recht besteht keine Fernwirkung von Beweisverwertungsverboten in der Hinsicht, dass Beweismittel, die auf Grund unverwertbaren Beweismaterials aufgefunden wurden, ihrerseits aus diesem Grund jedenfalls unverwertbar wären.«
  Gerechnet in `StPO.VernehmungBeschuldigter.fernwirkungDesBeweisverbots` (keine Fernwirkung von Beweisverwertungsverboten); hier nicht doppelt gerechnet.
* **OGH RS0122829** (`ECLI:AT:OGH0002:2007:RS0122829`, 15Os57/07g; 2007-08-08; zu § 246): »Aus einem Erhebungsverbot folgt zwar keineswegs zwingend ein Verwertungsverbot. Die Frage, ob mit einem Erhebungsverbot ein Verwertungsverbot einhergeht, ist vielmehr für jedes einzelne Erhebungsverbot eigens zu beantworten. Mit dem Beweiserhebungsverbot des §252 Abs1 StPO geht ein Beweisverwertungsverbot einher.«
  Gerechnet in `StPO.VerlesungProtokolle.verwertbarNachAbs1` (§ 252 Abs 1: mit dem Beweiserhebungsverbot geht ein Verwertungsverbot einher).
* **OGH RS0122830** (`ECLI:AT:OGH0002:2007:RS0122830`, 15Os57/07g; 2007-08-08; zu § 246): »Beweisverwertungsverbote untersagen die Verwertung eines Beweismittels oder eines bestimmten Sachverhalts (wie Inanspruchnahme eines Aussageverweigerungsrechts) bei der Beweiswürdigung. Bei der Urteilsfindung hat das Gericht so vorzugehen, als wäre das betreffende Beweismaterial nicht vorhanden. Dies gilt auch dann, wenn das Beweismittel in der Hauptverhandlung vorgekommen ist.«
  Gerechnet in `StPO.VerlesungProtokolle.verwertbarNachAbs1` (das Verwertungsverbot gilt auch dann, wenn das Beweismittel in der Hauptverhandlung vorgekommen ist).
* **OGH RS0129795** (`ECLI:AT:OGH0002:2014:RS0129795`, 11Os80/14w; 2014-11-25; zu § 253): »Der vorübergehende Ausschluss der Öffentlichkeit ist nach § 229 Abs 1 Z 1 erster Fall StPO – mit Blick auf den gegen jedwede Propagierung nationalsozialistischen Gedankenguts gerichteten Schutzzweck des VerbotsG – gerechtfertigt, um ein ungestörtes Vorführen (§ 253 StPO) gewaltverherrlichender oder menschenverachtender (Lied-)Texte zu ermöglichen.«
  Gerechnet in `ausschlussBeiVorfuehrung` (Brücke zu `StPO.OeffentlichkeitHauptverhandlung.ausschlussZulaessig`: für das ungestörte Vorführen gewaltverherrlichender oder menschenverachtender Texte ist der vorübergehende Ausschluss nach § 229 Abs 1 Z 1 gerechtfertigt).
* **OGH RS0118421** (`ECLI:AT:OGH0002:2004:RS0118421`, 13Os170/03; 13Os135/03; 11Os106/04; 11Os104/04; 15Os69/06w; 13Os16/07p; 13Os35/10m; 11Os96/11v; 12Os103/11f; 14Os134/11d; 11Os101/13g (11Os139/13wq); 11Os51/13d; 17Os25/14a; 11Os26/14d; 11Os86/14b; 15Os101/14p; 11Os103/14b (11Os104/14z); 11Os52/15d; 11Os26/16g; 11Os10/16d; 15Os64/17a; 11Os76/17m; 11Os77/17h; 12Os135/18x; 12Os150/18b (12Os151/18z); 11Os44/20k; 12Os39/18d; 15Os90/20d; 13Os104/20y; 15Os10/21s; 12Os23/22g (12Os24/22d); 11Os92/22x; 13Os94/22f; 14Os102/25v; 12Os93/26g; 14Os108/26b; 2026-10-20; zu § 254): »Die Beiziehung eines Privatgutachters ist dem Gesetz fremd. Die Auswahl der Sachverständigen kommt ausschließlich dem Gericht zu. Wird ein Privatgutachten zum Akt genommen, kann auch nur dessen Befund zu erheblichen Bedenken iS der Z 5a Anlass geben. Da nämlich das Ziehen von Schlüssen gerichtlich beigezogenen Gutachtern vorbehalten ist, das Verfahrensrecht solcherart nur diese als Sachverständige begreift, sind abgehörte Privatgutachter nichts anderes als Zeugen.«
  Gerechnet in `beweisanordnungMoeglich` (die Auswahl der Sachverständigen kommt ausschließlich dem Gericht zu) und in `rolleVorGericht` (ein vernommener Privatgutachter ist Zeuge).
* **OGH RS0121297** (`ECLI:AT:OGH0002:2006:RS0121297`, 13Os83/06i; 11Os122/06k; 13Os8/09i; 14Os73/09f; 11Os94/11z; 25Os10/14d; 12Os8/17v; 11Os97/26p; 2026-09-22; zu § 254): »SV sind nur beizuziehen, wenn - nach der auf den Einzelfall bezogenen Wertung des OGH - nicht jedes Mitglied des in der Schuldfrage (im Fall der Z 11 erster Fall iVm Z 4: in der Sanktionsfrage) erkennenden Spruchkörpers die erforderlichen Fachkenntnisse für die Beurteilung einer Tatfrage besitzt (WK-StPO § 281 Rz 346).«
  Gerechnet in `sachverstaendigeBeizuziehen` (notwendige Bedingung: ‚nur beizuziehen, wenn‘; die Einzelfallwertung ist Eingabe).
* **OGH RS0099769** (`ECLI:AT:OGH0002:1995:RS0099769`, 15Os41/95 (15Os42/95); 13Os117/02; 11Os117/04; 11Os35/05i; 15Os121/06t; 11Os113/06m; 11Os73/25g; 2025-09-09; zu § 254): »Der unter Beweis gestellte Umstand ist unerheblich, also ungeeignet, die dem Gericht durch die Gesamtheit der ihm bereits vorliegenden Verfahrensergebnisse vermittelte Sachlage und Rechtslage (maßgebend) zu verändern, und weder für die Entscheidung über die Schuld (einer Mittäterschaft oder einer (gleichwertigen) Beitragstäterschaft) noch für den anzuwendenden Strafsatz von Bedeutung.«
  Gerechnet in `unerheblich` (Definition der Unerheblichkeit).
* **OLG Linz RL0000172** (`ECLI:AT:OLG0459:2016:RL0000172`, 8Bs25/16g; 2016-06-14; zu § 254): »1. Eine vom Vorsitzenden des Schöffensenates in Ausübung seiner diskretionären Gewalt erfolgte Bestellung eines Sachverständigen ist kein anfechtbarer Beschluss, sondern eine (bloße) prozessleitende Verfügung. 2. Eine (unrichtige) Rechtsmittelbelehrung vermag eine im Gesetz nicht vorgesehene Beschwerdemöglichkeit nicht zu begründen. 3. § 126 Abs 5 StPO ist ausdrücklich auf das Ermittlungsverfahren eingeschränkt. Dementsprechend findet auch Abs 3 letzter Satz leg. cit. im Hauptverfahren keine Anwendung.«
  Gerechnet in `bestellungDesSachverstaendigenAnfechtbar` (die Bestellung durch den Vorsitzenden in Ausübung der diskretionären Gewalt ist eine prozessleitende Verfügung und nicht anfechtbar).
* **OLG Linz RL0000119** (`ECLI:AT:OLG0459:2012:RL0000119`, 9Bs16/12k; 2012-02-01; zu § 254): »Der Beschluss der Vorsitzenden eines Schöffengerichts auf Bestellung eines Sachverständigen zwischen zwei Hauptverhandlungsterminen (unter Ablehnung vorgebrachter Einwendungen) ist unanfechtbar.«
  Gerechnet in `bestellungDesSachverstaendigenAnfechtbar` (der Bestellungsbeschluss des Vorsitzenden zwischen zwei Hauptverhandlungsterminen ist unanfechtbar).
* **OGH RS0125728** (`ECLI:AT:OGH0002:2010:RS0125728`, 11Os22/10k; 14Os48/12h; 12Os111/14m; 2014-12-18; zu § 254): »Aufgrund der amtswegigen Aufklärungspflicht nach § 2 Abs 2 StPO ist das Gericht durch die ihm gemäß §§ 232 Abs 2, 254 StPO eingeräumte diskretionäre Gewalt ermächtigt, (gerade) auch ohne Antrag der Beteiligten des Verfahrens nicht nur Zeugen und Sachverständige zu laden, sondern ganz allgemein (und auch schon vor der Hauptverhandlung) die Aufnahme von Beweisen anzuordnen, auch wenn dies mit Grundrechtseingriffen verbunden ist. Dabei ist es nicht an die für die Antragstellung der Beteiligten geltenden Regeln des § 55 Abs 1 StPO gebunden. Vielmehr ist maßgebend, dass die Beweisaufnahme Aufklärung über erhebliche Tatsachen erwarten lässt, wobei das Gericht nicht willkürlich von einer solchen Erwartung ausgehen darf.«
  Gerechnet in `StPO.VerhandlungsleitungOrdnung.amtswegigeBeweisaufnahmeWieParagraph55` und in `ladungVonAmtsWegen` (Brücke zu `StPO.Beweisantraege.gerichtNimmtVonAmtsWegenAuf`).
* **OGH RS0074897** (`ECLI:AT:OGH0002:1987:RS0074897`, 11Os24/87 (11Os25/87); 13Os85/10i; 2010-08-19; zu § 254): »Beweisaufnahmen auf breitester Grundlage (und damit die Nutzung angebotener Erkenntnisquellen, aus denen sich zur Frage des Beweiswertes eines für den Angeklagten nachteiligen Verfahrensergebnisses Sachdienliches gewinnen lässt) sind angesichts des Prinzips der Erforschung der materiellen Wahrheit bei einer die Erfordernisse eines fairen Verfahrens beachtenden Auslegung der Prozessgesetze zur Gewährleistung einer umfassenden und effektiven Verteidigung namentlich stets dann notwendig und unverzichtbar, wenn es dem Angeklagten aus zwingenden Gründen verwehrt bleibt, einen Beweis vor dem erkennenden Gericht unmittelbar zu führen.«
  Gerechnet in `StPO.VerhandlungsleitungOrdnung.breiteBeweisaufnahmeNotwendig`.

Gelesen und nicht übernommen:
* RS0097733 (OGH, zu § 238): Es sagt, dass die Beweiswürdigung ausschließlich dem Gerichtshof zukommt (§ 258); das ist eine Zuständigkeitszuweisung ohne Voraussetzung und gehört nicht zu § 238.
* RS0113618 (OGH, zu § 246): Es betrifft die Rüge des Vorkommens eines Beweismittels im Verfahren vor dem Schwurgerichtshof nach § 345 Abs 1 Z 5 (Geschworenenverfahren); das ist Rechtsmittelrecht außerhalb dieses Pakets.
* RS0097206 (OGH, zu § 246): ‚Die StPO enthält keine taxative Aufzählung der Beweismittel‘; das ist eine Feststellung ohne Voraussetzung und Rechtsfolge.
* RS0096422 (OGH, zu § 254): Es nennt den Grundsatz der materiellen Wahrheit und verneint eine Beweislast im formellen Sinn; das ist ein Grundsatz ohne Voraussetzung und Rechtsfolge, in `StPO.VerhandlungsleitungOrdnung` behandelt.
* RS0115825 (OGH, zu § 254): Es betrifft die Zuständigkeit der Ratskammer nach § 149b alt (Überwachung des Fernmeldeverkehrs, heute §§ 134 ff); die Ratskammer gibt es nicht mehr.
* RS0131616 (OGH, zu § 254): Es betrifft die Parteiöffentlichkeit der Durchsuchung (§ 121 Abs 2) im Ermittlungsverfahren, nicht die Hauptverhandlung.

## Spannungen

### Fallenlassen von Beweismitteln (§ 246 Abs 2) gegen das Absehen des Gerichts (RS0098116)
**Art:** Einschränkung

**Wortlaut:** Der Ankläger und der Angeklagte können Beweismittel fallen lassen, ‚jedoch nur, wenn der Gegner zustimmt‘.

**Rechtsprechung:** OGH RS0098116 (`ECLI:AT:OGH0002:1971:RS0098116`), zuletzt 2001: »Das Gericht kann ungeachtet des Grundsatzes der Gemeinsamkeit der Beweismittel von der Durchführung von Beweisen ohne Zustimmung der Parteien absehen, wenn es die Beweismittel für unerheblich hält.«

**Modell:** Beide Regeln stehen nebeneinander: `beweismittelFallenLassen` rechnet nur das Fallenlassen durch Ankläger und Angeklagten (ohne Zustimmung des Gegners ‚ausgeschlossen‘), `absehenOhneZustimmung` das Absehen des Gerichts bei Unerheblichkeit (Ermächtigung, hinreichende Bedingung). Beide Regeln betreffen verschiedene Handelnde; ob das Gericht auch bei beiderseitiger Zustimmung der Parteien an die Unerheblichkeit gebunden ist, sagt keine der beiden Stellen. Die Unerheblichkeit ist eine Wertung der Eingabe (`unerheblich` rechnet sie nach RS0099769).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Soweit ihnen der Vorsitzende nicht Folge zu geben gedenkt‘ in § 238 Abs 1:** Das Modell liest das als notwendige Bedingung für den Beschluss nach Abs 1: Gibt der Vorsitzende dem Beweisantrag Folge und stellt niemand einen gegensätzlichen Antrag, ist ein Beschluss des Schöffengerichts nach Abs 1 ‚ausgeschlossen‘; bei den Anträgen des Abs 2 ist die Aufzählung nur hinreichend (‚auch‘), sonst ‚nicht geregelt‘.
* **RS0098221 und die Protokollierung der Gründe:** Der Rechtssatz stammt aus der Zeit, in der die Verkündung der Gründe in Abs 2 stand, und verlangt auch, die Gründe im Protokoll ersichtlich zu machen. Der geltende § 238 Abs 3 Satz 1 nennt nur die mündliche Verkündung samt Entscheidungsgründen; das Modell rechnet nur diese (`verkuendungRechtmaessig`) und führt die Protokollierung nicht.
* **‚Sofort, jedenfalls jedoch vor Schluss der Verhandlung‘ in § 238 Abs 3 Satz 1:** Das Modell rechnet nur die äußere Grenze (Verkündung vor Schluss der Verhandlung); ‚sofort‘ ist keine Eingabe von `verkuendungRechtmaessig`, weil der Text keine Rechtsfolge an ein verspätetes, aber noch rechtzeitiges Verkünden knüpft und ein Rechtssatz fehlt; ob ‚sofort‘ eine Ordnungsvorschrift ist, sagt der Text nicht. Dass die Verkündung bei Fehlen eines der drei Merkmale (mündlich, samt Gründen, vor Schluss) der Pflicht nicht entspricht, ist eine Lesart (kein ‚nur‘ im Text; RS0098221 nennt die Beachtung geboten).
* **‚Soweit es nötig ist‘ in § 253:** Das Modell bezieht den Zusatz auf Zeugen und Sachverständige (die Vorlage an den Angeklagten ist nach dem Wortlaut nicht von der Notwendigkeit abhängig) und gibt die Notwendigkeit als Wertung der Eingabe.
* **‚Neue Sachverständige bestellen‘ in § 254 Abs 2 Satz 1:** Der Text ermächtigt den Vorsitzenden ohne Voraussetzung; RS0118421 sagt, die Auswahl komme ausschließlich dem Gericht zu. Das Modell rechnet die Bestellung durch den Vorsitzenden und das Schöffengericht als ‚besteht‘ und die Bestellung durch einen Beteiligten als ‚ausgeschlossen‘.

## Befunde

* **Anträge und Beschluss (`antrag_beispiele_238`, `verkuendung_beispiele_238`, `rechtsmittel_beispiele_238`):** Das Schöffengericht entscheidet über Beweisanträge, soweit der Vorsitzende nicht Folge gibt, und über gegensätzliche oder unbestrittene, aber nicht gewährte Anträge; der Beschluss ist samt Gründen mündlich zu verkünden, spätestens vor Schluss der Verhandlung; die Beteiligten haben kein selbständiges Rechtsmittel.
* **Prüfung in der Verfahrensrüge (`antrag_ruegbar_beispiele_238`, `ruege_beispiele_238`):** Beweisanträge sind nur rügbar, wenn sie formgerecht und in der Hauptverhandlung gestellt sind; sonstige Anträge nur, wenn sie die Leitung des Verfahrens betreffen und begründet sind; ein Begründungsmangel bleibt ohne Nichtigkeit, wenn dem Antrag keine Berechtigung zukam.
* **Reihenfolge und Fallenlassen (`beweisverfahren_beispiele_246`, `bruecke_entbehrlich_246`):** Die Beweise des Anklägers werden in der Regel zuerst aufgenommen; Ankläger und Angeklagter lassen Beweismittel nur mit Zustimmung des Gegners fallen; das Gericht kann bei Unerheblichkeit absehen.
* **Vorlage und Öffentlichkeit (`vorlage_beispiele_253`, `bruecke_oeffentlichkeit_253`):** Die Vorlage der Gegenstände ist an den Angeklagten, soweit nötig an Zeugen und Sachverständige gerichtet; für die Vorführung NS-verherrlichender Texte ist der vorübergehende Ausschluss der Öffentlichkeit gerechtfertigt.
* **Beweisanordnung von Amts wegen (`ladung_beispiele_254`, `anordnung_beispiele_254`, `sachverstaendige_beispiele_254`):** Zeugen und Sachverständige lädt das Gericht ohne Antrag, wenn Aufklärung über erhebliche Tatsachen zu erwarten ist; die Sachverständigen bestellt nur das Gericht; die Bestellung ist nicht anfechtbar.

**Annahmen:** Alle Wertungen sind Eingaben; die Voreinstellung ist ‚offen‘. Die Einzelfallwertungen des Obersten Gerichtshofs (Beiziehung von Sachverständigen, Unerheblichkeit, Berechtigung eines Antrags) rechnet das Modell nicht nach.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 50 Mutanten, 49 gültig, 40 getötet, 9 überlebt, 1 ungültig. Die 9 Überlebenden vertauschen nur die Operanden von `Wertung.und` und `Wertung.oder` oder die gleichwertigen (symmetrischen) Bool-Argumente von `grundlageVerfahrensruege`; sie sind gleichwertig. Die Sätze `ladung_beispiele_254` und `anordnung_beispiele_254` prüfen nur Definitionen, für die das Werkzeug keinen gültigen Mutanten bildet (`if … then .besteht else .nichtGeregelt` über `Ausgang`, Aufzählungen); die Rechenregel dort ist ein einziger Zweig und durch die Beispielsätze mit beiden Ausprägungen gedeckt (nicht von Hand mutiert).

## Nicht modelliert

Nicht gerechnet: die Beweiswürdigung (§ 258), die Vorführung selbst und das Erklären der Befragten (§ 253 beschreibt das Verfahren ohne Rechtsfolge), die Einzelfallbeurteilung der Rügen nach § 281 Abs 1 Z 4 und die Rechtsmittelfristen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 238, 246, 253, 254 StPO, OGH RS0130796, RS0133887, RS0121628, RS0099099, RS0118444, RS0116749, RS0098117, RS0098062, RS0098221, RS0131378, RS0120548, RS0098116, RS0129795, RS0118421, RS0121297, RS0099769, RS0125728, OLG Linz RL0000172, RL0000119 | `antrag_beispiele_238`, `verkuendung_beispiele_238`, `rechtsmittel_beispiele_238`, `antrag_ruegbar_beispiele_238`, `ruege_beispiele_238`, `beweisverfahren_beispiele_246`, `bruecke_entbehrlich_246`, `vorlage_beispiele_253`, `bruecke_oeffentlichkeit_253`, `ladung_beispiele_254`, `anordnung_beispiele_254`, `sachverstaendige_beispiele_254`

namespace AustrianLawLean.StPO.BeweisverfahrenHauptverhandlung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Rolle beteiligterDesHauptverfahrens)
open AustrianLawLean.StPO.Beweisantraege (Beweisantrag antragFormgerecht grundlageVerfahrensruege gerichtNimmtVonAmtsWegenAuf)
open AustrianLawLean.StPO.OeffentlichkeitHauptverhandlung (Veranlassung ausschlussZulaessig)
open AustrianLawLean.StPO.VerhandlungsleitungOrdnung (beweisaufnahmeEntbehrlich)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 238: Anträge in der Hauptverhandlung -/

/-- § 238 Abs 1 und 2: Über Beweisanträge, die in der Hauptverhandlung gestellt werden, entscheidet das Schöffengericht mit Beschluss, soweit ihnen der Vorsitzende nicht Folge zu geben gedenkt (Abs 1); ebenso ist vorzugehen, wenn die Beteiligten sonst gegensätzliche Anträge stellen oder der Vorsitzende einem unbestrittenen Antrag eines Beteiligten nicht Folge zu geben gedenkt (Abs 2).
    Der Beschluss besteht (`besteht`), wenn einer der Fälle vorliegt (Beweisantrag, dem der Vorsitzende nicht Folge gibt; gegensätzliche Anträge; unbestrittener Antrag, dem er nicht Folge gibt). Bei einem Beweisantrag, dem der Vorsitzende Folge gibt, ist der Beschluss nach Abs 1 ausgeschlossen (‚soweit … nicht‘: `ausgeschlossen`, wenn auch Abs 2 nicht zutrifft); sonst sagt der Text nichts (`nichtGeregelt`, die Aufzählung des Abs 2 sagt nur ‚auch‘).
    * @key p238/abs1
    * @key p238/abs2 -/
def beschlussDesSchoeffengerichts (beweisantrag : Bool) (gegensaetzlicheAntraege unbestrittenerAntrag vorsitzenderGibtFolge : Wertung) : Ausgang :=
  match Wertung.oder (Wertung.und (Wertung.ofBool beweisantrag) (Wertung.nicht vorsitzenderGibtFolge))
      (Wertung.oder gegensaetzlicheAntraege (Wertung.und unbestrittenerAntrag (Wertung.nicht vorsitzenderGibtFolge))) with
  | .ja => .besteht
  | .offen => .offen
  | .nein => if beweisantrag && vorsitzenderGibtFolge = .ja then .ausgeschlossen else .nichtGeregelt

/-- § 238 Abs 3 Satz 1 mit RS0098221: Der Beschluss ist samt seinen Entscheidungsgründen sofort, jedenfalls jedoch vor Schluss der Verhandlung mündlich zu verkünden. Die Pflicht nennt drei Merkmale: mündlich, samt den Entscheidungsgründen und vor Schluss der Verhandlung. Fehlt eines, entspricht die Verkündung der Pflicht nicht (`ausgeschlossen`; Lesart: der Satz hat kein ‚nur‘, RS0098221 sagt die Beachtung für geboten); liegen alle drei vor, sagt der Satz allein nichts weiter (`nichtGeregelt`). ‚Sofort‘ ist nicht Eingabe (siehe Wortlautfragen).
    * @key p238/abs3/satz1 -/
def verkuendungRechtmaessig (mitEntscheidungsgruenden vorSchlussDerVerhandlung muendlich : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (mitEntscheidungsgruenden && vorSchlussDerVerhandlung && muendlich))

/-- § 238 Abs 3 Satz 2: Den Beteiligten steht ein selbständiges, die weitere Verhandlung hemmendes Rechtsmittel gegen den Beschluss nicht zu (§ 86 Abs 3): Für die Beteiligten des Hauptverfahrens (Brücke zu `StPO.VorbereitungHauptverhandlung.beteiligterDesHauptverfahrens`) ist es `ausgeschlossen`, für andere Personen sagt der Satz nichts (`nichtGeregelt`).
    * @key p238/abs3/satz2 -/
def selbstaendigesRechtsmittelGegenBeschluss (r : Rolle) : Ausgang :=
  if beteiligterDesHauptverfahrens r = .besteht then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0130796, RS0133887) zu § 238: Auch andere (als Beweis-)Anträge müssen Begründungserfordernissen entsprechen, um ihre Beurteilung zu ermöglichen, und nur auf eine die Leitung des Verfahrens betreffende Verfügung gerichtete Anträge sind Gegenstand einer Überprüfung im Sinn der Z 4: Die Überprüfung ist nur möglich (notwendige Bedingung), wenn der Antrag auf eine Leitungsverfügung gerichtet ist und die Begründungserfordernisse erfüllt (`nichtGeregelt`, wenn beides zutrifft; sonst `ausgeschlossen`).
    * Rechtsprechung zu § 238. -/
def sonstigerAntragUeberpruefbar (aufLeitungsverfuegungGerichtet begruendungserfordernisseErfuellt : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (aufLeitungsverfuegungGerichtet && begruendungserfordernisseErfuellt))

/-- Rechtsprechung (RS0099099, RS0118444) zu § 238 (Brücke zu `StPO.Beweisantraege.antragFormgerecht` und `grundlageVerfahrensruege`): Ein Beweisantrag kann nur dann Grundlage einer Verfahrensrüge sein, wenn er formgerecht ist und in der Hauptverhandlung gestellt oder dort wiederholt wurde; fehlt eines von beiden, ist es `ausgeschlossen`, sonst `nichtGeregelt`.
    * Rechtsprechung zu § 238. -/
def beweisantragRuegbar (a : Beweisantrag) (inHauptverhandlungGestellt vomAntragstellerWiederholt : Bool) : Ausgang :=
  match antragFormgerecht a, grundlageVerfahrensruege inHauptverhandlungGestellt vomAntragstellerWiederholt with
  | .ausgeschlossen, _ => .ausgeschlossen
  | _, .ausgeschlossen => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- Rechtsprechung (RS0121628) zu § 238: Missachtet das Gericht die Vorschriften des § 238 über die Vorgangsweise bei der Entscheidung über Anträge, kann begehrt werden, dass sofort entschieden und die maßgeblichen Gründe gleichzeitig verkündet werden, und die Missachtung eines solchen Begehrens mit Verfahrensrüge (Z 4) bekämpft werden: Die Rüge ist möglich (`besteht`), wenn das Begehren gestellt und missachtet wurde, sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 238. -/
def ruegeWegenMissachtungDesBegehrens (begehrtSofortEntscheidungUndGruende missachtet : Bool) : Ausgang :=
  vonWertungHinreichend (Wertung.ofBool (begehrtSofortEntscheidungUndGruende && missachtet))

/-- Rechtsprechung (RS0116749) zu § 238: Die die Abweisung eines Beweisantrags nach Ansicht des Erstgerichts rechtfertigenden Entscheidungsgründe stehen als solche nicht unter Nichtigkeitssanktion, wenn dem Antrag auch nach Ansicht des Obersten Gerichtshofs, bezogen auf den Zeitpunkt der Antragstellung, keine Berechtigung zukam: Kam dem Antrag keine Berechtigung zu (`nein`), ist die Nichtigkeit wegen des Begründungsmangels `ausgeschlossen`; kam sie ihm zu (`ja`), sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 238. -/
def nichtigkeitWegenBegruendungsmangel (demAntragKamBerechtigungZu : Wertung) : Ausgang :=
  vonWertungNotwendig demAntragKamBerechtigungZu

/-- Rechtsprechung (RS0098117) zu § 238: Die neuerliche Vernehmung eines bereits in der Hauptverhandlung vernommenen Zeugen kann begehrt werden, aber nur dann, wenn im weiteren Verfahren Umstände hervorkommen, die sie geboten erscheinen lassen, und der Beweisantrag darlegt, aus welchen Gründen sich die Notwendigkeit erst nachträglich ergeben hat (notwendige Bedingung: `nichtGeregelt`, wenn beides zutrifft; `ausgeschlossen`, wenn eines fehlt).
    * Rechtsprechung zu § 238. -/
def neuerlicheVernehmungBeantragbar (neueUmstaendeHervorgekommen imAntragDargetan : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und neueUmstaendeHervorgekommen imAntragDargetan)

/-- Rechtsprechung (RS0098062) zu § 238: Ein besonderes begleitendes Vorbringen zu einem Beweisantrag ist jedenfalls dann geboten, wenn allein schon die Verantwortung des Angeklagten dem Beweisthema zuwiderläuft, oder die Unerreichbarkeit des Beweiszwecks indiziert, oder wenn der Angeklagte erst in einem relativ späten Verfahrensstadium neue Behauptungen aufstellt, ohne dass ein anderer Grund als die Anpassung der Verantwortung ersichtlich ist: Das Vorbringen ist geboten (`besteht`), wenn eine der Voraussetzungen vorliegt (hinreichende Bedingung), sonst `nichtGeregelt`.
    * Rechtsprechung zu § 238. -/
def begleitendesVorbringenGeboten (verantwortungLaeuftBeweisthemaZuwider unerreichbarkeitIndiziert neueBehauptungenInSpaetemStadium keinAndererGrundAlsAnpassung : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder (Wertung.oder verantwortungLaeuftBeweisthemaZuwider unerreichbarkeitIndiziert)
    (Wertung.und neueBehauptungenInSpaetemStadium keinAndererGrundAlsAnpassung))

/-- Beispiele zu § 238. -/
theorem antrag_beispiele_238 :
    beschlussDesSchoeffengerichts true .nein .nein .nein = .besteht ∧ beschlussDesSchoeffengerichts true .nein .nein .ja = .ausgeschlossen ∧
    beschlussDesSchoeffengerichts true .nein .nein .offen = .offen ∧ beschlussDesSchoeffengerichts true .nein .ja .ja = .ausgeschlossen ∧
    beschlussDesSchoeffengerichts false .ja .nein .ja = .besteht ∧ beschlussDesSchoeffengerichts false .nein .ja .nein = .besteht ∧
    beschlussDesSchoeffengerichts false .nein .ja .ja = .nichtGeregelt ∧ beschlussDesSchoeffengerichts false .nein .nein .nein = .nichtGeregelt ∧
    (∀ b u f, beschlussDesSchoeffengerichts b .ja u f = .besteht) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, ?_⟩
  intro b u f
  cases b <;> cases u <;> cases f <;> decide

/-- Beispiele zu § 238 Abs 3 Satz 1: Nur die mündliche Verkündung samt Gründen vor Schluss der Verhandlung ist rechtmäßig. -/
theorem verkuendung_beispiele_238 :
    verkuendungRechtmaessig true true true = .nichtGeregelt ∧
    (∀ a b c : Bool, (a = false ∨ b = false ∨ c = false) → verkuendungRechtmaessig a b c = .ausgeschlossen) := by
  refine ⟨by decide, ?_⟩
  decide

/-- Beispiele zu § 238 Abs 3 Satz 2: Die Beteiligten haben kein selbständiges Rechtsmittel, für andere sagt der Satz nichts. -/
theorem rechtsmittel_beispiele_238 :
    selbstaendigesRechtsmittelGegenBeschluss .staatsanwaltschaft = .ausgeschlossen ∧ selbstaendigesRechtsmittelGegenBeschluss .angeklagter = .ausgeschlossen ∧
    selbstaendigesRechtsmittelGegenBeschluss .privatbeteiligter = .ausgeschlossen ∧
    selbstaendigesRechtsmittelGegenBeschluss .zeuge = .nichtGeregelt ∧ selbstaendigesRechtsmittelGegenBeschluss .verteidiger = .nichtGeregelt := by
  decide

/-- Beispiele zur Rüge eines Beweisantrags und eines sonstigen Antrags (RS0099099, RS0118444, RS0130796, RS0133887). -/
theorem antrag_ruegbar_beispiele_238 :
    beweisantragRuegbar ⟨true, true, true, true, false⟩ true false = .nichtGeregelt ∧
    beweisantragRuegbar ⟨true, true, true, true, false⟩ false true = .nichtGeregelt ∧
    beweisantragRuegbar ⟨true, true, true, true, false⟩ false false = .ausgeschlossen ∧
    beweisantragRuegbar ⟨true, true, true, false, false⟩ true false = .ausgeschlossen ∧
    beweisantragRuegbar ⟨false, true, true, true, true⟩ true true = .ausgeschlossen ∧
    sonstigerAntragUeberpruefbar true true = .nichtGeregelt ∧ sonstigerAntragUeberpruefbar true false = .ausgeschlossen ∧
    sonstigerAntragUeberpruefbar false true = .ausgeschlossen := by
  decide

/-- Beispiele zu den Rechtssätzen zu § 238 (RS0121628, RS0116749, RS0098117, RS0098062). -/
theorem ruege_beispiele_238 :
    ruegeWegenMissachtungDesBegehrens true true = .besteht ∧ ruegeWegenMissachtungDesBegehrens true false = .nichtGeregelt ∧
    ruegeWegenMissachtungDesBegehrens false true = .nichtGeregelt ∧
    nichtigkeitWegenBegruendungsmangel .nein = .ausgeschlossen ∧ nichtigkeitWegenBegruendungsmangel .ja = .nichtGeregelt ∧
    nichtigkeitWegenBegruendungsmangel .offen = .offen ∧
    neuerlicheVernehmungBeantragbar .ja .ja = .nichtGeregelt ∧ neuerlicheVernehmungBeantragbar .nein .ja = .ausgeschlossen ∧
    neuerlicheVernehmungBeantragbar .ja .nein = .ausgeschlossen ∧ neuerlicheVernehmungBeantragbar .ja .offen = .offen ∧
    begleitendesVorbringenGeboten .ja .nein .nein .nein = .besteht ∧ begleitendesVorbringenGeboten .nein .ja .nein .nein = .besteht ∧
    begleitendesVorbringenGeboten .nein .nein .ja .ja = .besteht ∧ begleitendesVorbringenGeboten .nein .nein .ja .nein = .nichtGeregelt ∧
    begleitendesVorbringenGeboten .nein .nein .nein .nein = .nichtGeregelt ∧ begleitendesVorbringenGeboten .nein .nein .ja .offen = .offen := by
  decide

/-! ## § 246: Reihenfolge der Beweisaufnahme, Fallenlassen von Beweismitteln -/

/-- § 246 Abs 1: Nach der Vernehmung des Angeklagten sind die Beweise in der vom Vorsitzenden bestimmten Ordnung vorzuführen und in der Regel die vom Ankläger vorgebrachten Beweise zuerst aufzunehmen: Der Regelfall gilt (`besteht`), wenn kein Ausnahmefall vorliegt; im Ausnahmefall sagt der Text nichts (`nichtGeregelt`).
    * @key p246/abs1 -/
def ankloegerBeweiseZuerst (ausnahmeVomRegelfall : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht ausnahmeVomRegelfall)

/-- § 246 Abs 2: Der Ankläger und der Angeklagte können im Laufe der Hauptverhandlung Beweismittel fallen lassen, jedoch nur, wenn der Gegner zustimmt: Stimmt der Gegner zu, ist es möglich (`besteht`), sonst `ausgeschlossen`; für andere Rollen sagt der Absatz nichts (`nichtGeregelt`).
    * @key p246/abs2 -/
def beweismittelFallenLassen (r : Rolle) (gegnerStimmtZu : Wertung) : Ausgang :=
  match r with
  | .staatsanwaltschaft | .privatanklaeger | .subsidiaranklaeger | .angeklagter => vonWertungAusloesend gegnerStimmtZu
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0099769) zu § 254: Der unter Beweis gestellte Umstand ist unerheblich, also ungeeignet, die dem Gericht durch die Gesamtheit der Verfahrensergebnisse vermittelte Sach- und Rechtslage zu verändern, und weder für die Entscheidung über die Schuld noch für den anzuwendenden Strafsatz von Bedeutung: Der Umstand ist unerheblich (`ja`), wenn keines der drei Merkmale vorliegt.
    * Rechtsprechung zu § 254. -/
def unerheblich (veraendertSachUndRechtslage bedeutetFuerSchuld bedeutetFuerStrafsatz : Wertung) : Wertung :=
  Wertung.nicht (Wertung.oder (Wertung.oder veraendertSachUndRechtslage bedeutetFuerSchuld) bedeutetFuerStrafsatz)

/-- Rechtsprechung (RS0098116) zu § 246: Das Gericht kann ungeachtet des Grundsatzes der Gemeinsamkeit der Beweismittel von der Durchführung von Beweisen ohne Zustimmung der Parteien absehen, wenn es die Beweismittel für unerheblich hält: Die Ermächtigung besteht (`besteht`), wenn die Beweismittel unerheblich sind (hinreichende Bedingung), sonst `nichtGeregelt`.
    * Rechtsprechung zu § 246. -/
def absehenOhneZustimmung (beweismittelUnerheblich : Wertung) : Ausgang :=
  vonWertungHinreichend beweismittelUnerheblich

/-- Rechtsprechung (RS0131378) zu § 246: Aus einem Wechsel der Person des Verteidigers ist per se kein Recht auf Wiederholung einer Beweisaufnahme ableitbar: Nach einem Verteidigerwechsel ist das Recht nur gegeben (notwendige Bedingung), wenn ein weiterer Grund besteht (`ausgeschlossen`, wenn keiner besteht; sonst `nichtGeregelt`); ohne Verteidigerwechsel sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 246. -/
def wiederholungDerBeweisaufnahmeVerlangbar (verteidigerwechsel : Bool) (weitererGrund : Wertung) : Ausgang :=
  if verteidigerwechsel then vonWertungNotwendig weitererGrund else .nichtGeregelt

/-- Rechtsprechung (RS0120548) zu § 246: Ein dem Angeklagten nachteiliger Einfluss einer Formverletzung (Unterlassung der Begründung) ist nicht erkennbar, wenn sich die Beweisanträge auf Fakten bezogen haben, von denen freigesprochen wurde: Der nachteilige Einfluss ist nicht erkennbar (`besteht`), wenn das zutrifft (hinreichende Bedingung), sonst `nichtGeregelt`.
    * Rechtsprechung zu § 246. -/
def nachteiligerEinflussNichtErkennbar (beweisantraegeBeziehenSichAufFreigesprocheneFakten : Wertung) : Ausgang :=
  vonWertungHinreichend beweisantraegeBeziehenSichAufFreigesprocheneFakten

/-- Beispiele zu § 246. -/
theorem beweisverfahren_beispiele_246 :
    ankloegerBeweiseZuerst .nein = .besteht ∧ ankloegerBeweiseZuerst .ja = .nichtGeregelt ∧ ankloegerBeweiseZuerst .offen = .offen ∧
    beweismittelFallenLassen .staatsanwaltschaft .ja = .besteht ∧ beweismittelFallenLassen .staatsanwaltschaft .nein = .ausgeschlossen ∧
    beweismittelFallenLassen .angeklagter .ja = .besteht ∧ beweismittelFallenLassen .angeklagter .nein = .ausgeschlossen ∧
    beweismittelFallenLassen .privatanklaeger .offen = .offen ∧ beweismittelFallenLassen .subsidiaranklaeger .ja = .besteht ∧
    beweismittelFallenLassen .zeuge .ja = .nichtGeregelt ∧ beweismittelFallenLassen .verteidiger .nein = .nichtGeregelt ∧
    wiederholungDerBeweisaufnahmeVerlangbar true .nein = .ausgeschlossen ∧ wiederholungDerBeweisaufnahmeVerlangbar true .ja = .nichtGeregelt ∧
    wiederholungDerBeweisaufnahmeVerlangbar false .nein = .nichtGeregelt ∧
    nachteiligerEinflussNichtErkennbar .ja = .besteht ∧ nachteiligerEinflussNichtErkennbar .nein = .nichtGeregelt := by
  decide

/-- Brücke zu `StPO.VerhandlungsleitungOrdnung.beweisaufnahmeEntbehrlich` (§ 232 Abs 2): Ist der Umstand unerheblich im Sinn von RS0099769, darf das Gericht ohne Zustimmung absehen und die Beweisaufnahme ist entbehrlich. -/
theorem bruecke_entbehrlich_246 :
    unerheblich .nein .nein .nein = .ja ∧ unerheblich .ja .nein .nein = .nein ∧ unerheblich .nein .ja .nein = .nein ∧
    unerheblich .nein .nein .ja = .nein ∧ unerheblich .offen .nein .nein = .offen ∧
    absehenOhneZustimmung (unerheblich .nein .nein .nein) = .besteht ∧ absehenOhneZustimmung (unerheblich .ja .nein .nein) = .nichtGeregelt ∧
    beweisaufnahmeEntbehrlich (unerheblich .nein .nein .nein) .nein .ja = .besteht ∧
    beweisaufnahmeEntbehrlich (unerheblich .nein .ja .nein) .nein .ja = .nichtGeregelt := by
  decide

/-! ## § 253: Vorlage der Gegenstände -/

/-- § 253: Im Laufe oder am Schlusse des Beweisverfahrens lässt der Vorsitzende dem Angeklagten und, soweit es nötig ist, den Zeugen und Sachverständigen die Gegenstände, die zur Aufklärung des Sachverhaltes dienen können, vorlegen und fordert sie auf, sich zu erklären, ob sie diese anerkennen: Die Vorlage ist geboten (`besteht`) beim Angeklagten, wenn die Gegenstände zur Aufklärung dienen können, bei Zeugen und Sachverständigen zusätzlich, wenn es nötig ist (hinreichende Bedingung); sonst und für andere Rollen `nichtGeregelt`.
    * @key p253/t1 -/
def vorlageVonGegenstaenden (r : Rolle) (dienenZurAufklaerung vorlageNoetig : Wertung) : Ausgang :=
  match r with
  | .angeklagter => vonWertungHinreichend dienenZurAufklaerung
  | .zeuge | .sachverstaendiger => vonWertungHinreichend (Wertung.und dienenZurAufklaerung vorlageNoetig)
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0129795) zu § 253 (Brücke zu `StPO.OeffentlichkeitHauptverhandlung.ausschlussZulaessig`): Der vorübergehende Ausschluss der Öffentlichkeit ist nach § 229 Abs 1 Z 1 erster Fall gerechtfertigt, um ein ungestörtes Vorführen gewaltverherrlichender oder menschenverachtender Texte zu ermöglichen: Bei einem vorübergehenden Ausschluss gilt der Grund der Z 1 als gegeben, wenn solche Texte vorgeführt werden; sonst und bei einem nicht nur vorübergehenden Ausschluss gelten die Wertungen der Eingabe.
    * Rechtsprechung zu § 253. -/
def ausschlussBeiVorfuehrung (v : Veranlassung) (nurVorUebergehend : Bool) (gewaltverherrlichendeOderMenschenverachtendeTexte z1Sonst z2 z3 : Wertung) : Ausgang :=
  ausschlussZulaessig v (if nurVorUebergehend then Wertung.oder gewaltverherrlichendeOderMenschenverachtendeTexte z1Sonst else z1Sonst) z2 z3

/-- Beispiele zu § 253. -/
theorem vorlage_beispiele_253 :
    vorlageVonGegenstaenden .angeklagter .ja .nein = .besteht ∧ vorlageVonGegenstaenden .angeklagter .nein .ja = .nichtGeregelt ∧
    vorlageVonGegenstaenden .zeuge .ja .ja = .besteht ∧ vorlageVonGegenstaenden .zeuge .ja .nein = .nichtGeregelt ∧
    vorlageVonGegenstaenden .sachverstaendiger .ja .ja = .besteht ∧ vorlageVonGegenstaenden .sachverstaendiger .ja .offen = .offen ∧
    vorlageVonGegenstaenden .verteidiger .ja .ja = .nichtGeregelt := by
  decide

/-- Brücke zu § 229 (RS0129795). -/
theorem bruecke_oeffentlichkeit_253 :
    ausschlussBeiVorfuehrung .vonAmtsWegen true .ja .nein .nein .nein = .besteht ∧
    ausschlussBeiVorfuehrung .vonAmtsWegen true .nein .nein .nein .nein = .ausgeschlossen ∧
    ausschlussBeiVorfuehrung .vonAmtsWegen false .ja .nein .nein .nein = .ausgeschlossen ∧
    ausschlussBeiVorfuehrung (.aufAntrag .privatanklaeger) true .ja .nein .nein .nein = .besteht ∧
    ausschlussBeiVorfuehrung (.aufAntrag .zeuge) true .ja .nein .nein .nein = .nichtGeregelt := by
  decide

/-! ## § 254: Beweisanordnung von Amts wegen -/

/-- § 254 Abs 1: Der Vorsitzende ist ermächtigt, ohne Antrag der Beteiligten des Verfahrens Zeugen und Sachverständige, von denen nach dem Gang der Verhandlung Aufklärung über erhebliche Tatsachen zu erwarten ist, im Laufe des Verfahrens vorladen und nötigenfalls vorführen zu lassen und zu vernehmen (Brücke zu `StPO.Beweisantraege.gerichtNimmtVonAmtsWegenAuf`, RS0125728): Für Zeugen und Sachverständige besteht die Ermächtigung, wenn Aufklärung über erhebliche Tatsachen zu erwarten ist; für andere Rollen sagt der Absatz nichts (`nichtGeregelt`).
    * @key p254/abs1 -/
def ladungVonAmtsWegen (r : Rolle) (aufklaerungUeberErheblicheTatsachenZuErwarten : Wertung) : Ausgang :=
  match r with
  | .zeuge | .sachverstaendiger => gerichtNimmtVonAmtsWegenAuf aufklaerungUeberErheblicheTatsachenZuErwarten
  | _ => .nichtGeregelt

/-- Wer eine Beweisanordnung trifft. -/
inductive Anordnender where
  | vorsitzender
  | schoeffengericht
  /-- Ein Beteiligter des Verfahrens oder eine andere Person ohne Befugnis des Gerichts. -/
  | beteiligter
  deriving DecidableEq, Repr

/-- Welche Anordnung nach § 254 Abs 2 Satz 1. -/
inductive Beweisanordnung where
  | neuerSachverstaendiger
  | augenschein
  | sonstigerBeweis
  deriving DecidableEq, Repr

/-- § 254 Abs 2 Satz 1 mit RS0118421: Der Vorsitzende kann auch neue Sachverständige bestellen oder die Aufnahme anderer Beweise anordnen, insbesondere einen Augenschein in Anwesenheit der Beteiligten durchführen oder durch den beisitzenden Richter vornehmen lassen: Die Befugnis des Vorsitzenden besteht ohne weitere Voraussetzung (`besteht`). Die Auswahl der Sachverständigen kommt ausschließlich dem Gericht zu: Das Schöffengericht kann neue Sachverständige bestellen (`besteht`), ein Beteiligter nicht (`ausgeschlossen`); die anderen Anordnungen sagen für das Schöffengericht und für Beteiligte nichts (`nichtGeregelt`).
    * @key p254/abs2/satz1 -/
def beweisanordnungMoeglich (wer : Anordnender) (b : Beweisanordnung) : Ausgang :=
  match wer, b with
  | .vorsitzender, _ => .besteht
  | .schoeffengericht, .neuerSachverstaendiger => .besteht
  | .beteiligter, .neuerSachverstaendiger => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- § 254 Abs 2 Satz 2: Soweit besondere Umstände eine Durchführung der Beweisaufnahme vor dem Schöffengericht nicht zulassen, ist über die Ergebnisse in der Hauptverhandlung zu berichten: Der Bericht ist zu erstatten (`besteht`), wenn solche Umstände vorliegen (hinreichende Bedingung), sonst `nichtGeregelt`.
    * @key p254/abs2/satz2 -/
def berichtInDerHauptverhandlung (besondereUmstaendeLassenDurchfuehrungNichtZu : Wertung) : Ausgang :=
  vonWertungHinreichend besondereUmstaendeLassenDurchfuehrungNichtZu

/-- Rechtsprechung (RS0121297) zu § 254: Sachverständige sind nur beizuziehen, wenn nicht jedes Mitglied des erkennenden Spruchkörpers die erforderlichen Fachkenntnisse für die Beurteilung einer Tatfrage besitzt (Einzelfallwertung): Besitzt jedes Mitglied die Fachkenntnisse (`ja`), ist die Beiziehung `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 254. -/
def sachverstaendigeBeizuziehen (jedesMitgliedHatFachkenntnisse : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.nicht jedesMitgliedHatFachkenntnisse)

/-- Rechtsprechung (RS0118421) zu § 254: Die Beiziehung eines Privatgutachters ist dem Gesetz fremd; abgehörte Privatgutachter sind nichts anderes als Zeugen: Wer vom Gericht beigezogen ist, ist Sachverständiger, sonst bei seiner Vernehmung Zeuge.
    * Rechtsprechung zu § 254. -/
def rolleVorGericht (vomGerichtBeigezogen : Bool) : Rolle :=
  if vomGerichtBeigezogen then .sachverstaendiger else .zeuge

/-- Rechtsprechung (RL0000172, RL0000119, OLG Linz) zu § 254: Die vom Vorsitzenden des Schöffensenats in Ausübung seiner diskretionären Gewalt erfolgte Bestellung eines Sachverständigen ist eine bloße prozessleitende Verfügung und kein anfechtbarer Beschluss; auch der Bestellungsbeschluss zwischen zwei Hauptverhandlungsterminen ist unanfechtbar: Im Hauptverfahren ist die Bestellung durch den Vorsitzenden nicht anfechtbar (`ausgeschlossen`), sonst sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 254. -/
def bestellungDesSachverstaendigenAnfechtbar (durchDenVorsitzendenDesSchoeffengerichts imHauptverfahren : Bool) : Ausgang :=
  if durchDenVorsitzendenDesSchoeffengerichts && imHauptverfahren then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 254 Abs 1. -/
theorem ladung_beispiele_254 :
    ladungVonAmtsWegen .zeuge .ja = .besteht ∧ ladungVonAmtsWegen .sachverstaendiger .ja = .besteht ∧
    ladungVonAmtsWegen .zeuge .nein = .nichtGeregelt ∧ ladungVonAmtsWegen .zeuge .offen = .offen ∧
    ladungVonAmtsWegen .angeklagter .ja = .nichtGeregelt ∧
    (∀ w, ladungVonAmtsWegen .zeuge w = gerichtNimmtVonAmtsWegenAuf w) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, ?_⟩
  intro w
  cases w <;> decide

/-- Beispiele zu § 254 Abs 2. -/
theorem anordnung_beispiele_254 :
    beweisanordnungMoeglich .vorsitzender .neuerSachverstaendiger = .besteht ∧ beweisanordnungMoeglich .vorsitzender .augenschein = .besteht ∧
    beweisanordnungMoeglich .vorsitzender .sonstigerBeweis = .besteht ∧
    beweisanordnungMoeglich .schoeffengericht .neuerSachverstaendiger = .besteht ∧ beweisanordnungMoeglich .schoeffengericht .augenschein = .nichtGeregelt ∧
    beweisanordnungMoeglich .beteiligter .neuerSachverstaendiger = .ausgeschlossen ∧ beweisanordnungMoeglich .beteiligter .sonstigerBeweis = .nichtGeregelt ∧
    berichtInDerHauptverhandlung .ja = .besteht ∧ berichtInDerHauptverhandlung .nein = .nichtGeregelt ∧ berichtInDerHauptverhandlung .offen = .offen := by
  decide

/-- Beispiele zu den Rechtssätzen zu § 254 (RS0121297, RS0118421, RL0000172, RL0000119). -/
theorem sachverstaendige_beispiele_254 :
    sachverstaendigeBeizuziehen .ja = .ausgeschlossen ∧ sachverstaendigeBeizuziehen .nein = .nichtGeregelt ∧ sachverstaendigeBeizuziehen .offen = .offen ∧
    rolleVorGericht true = .sachverstaendiger ∧ rolleVorGericht false = .zeuge ∧
    bestellungDesSachverstaendigenAnfechtbar true true = .ausgeschlossen ∧ bestellungDesSachverstaendigenAnfechtbar true false = .nichtGeregelt ∧
    bestellungDesSachverstaendigenAnfechtbar false true = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.BeweisverfahrenHauptverhandlung
