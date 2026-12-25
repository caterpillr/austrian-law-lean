import AustrianLawLean.ZPO.Wiederaufnahmsklage532
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Wiederaufnahmsverfahren: Richterausschluss, Vorprüfung, Strafverfahren und Verhandlung (§§ 537 bis 542 ZPO)

Das Modul erfasst den Ausschluss des Richters von der Entscheidung über die Klage (§ 537), die Vorprüfung vor der Anberaumung einer Tagsatzung (§ 538), die Veranlassung des Strafverfahrens bei strafbaren Handlungen als Wiederaufnahmsgrund (§ 539), die Verbindung oder Trennung der Verhandlung über Grund, Zulässigkeit und Hauptsache samt Rückverweisung (§§ 540 und 541) und die Anordnung der Verhandlung der Hauptsache vor Ausfertigung der Entscheidung (§ 542). Die Zuständigkeit, die Frist und der Inhalt der Klage stehen im Modul `Wiederaufnahmsklage532`, die Gründe im Modul `NichtigkeitWiederaufnahme529`. Bausteine: `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` (`Revisionszulaessigkeit502`), `tagesfristEnde` (`Bevollmaechtigte34`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 537 (`NOR12020683`), § 538 (`NOR12020684`), § 539 (`NOR12020685`), § 540 (`NOR40243678`), § 541 (`NOR12020687`), § 542 (`NOR12020688`).

Zitate:
* **§ 537 ZPO:**
  * § 537 Satz 1: „Der Richter, wegen dessen Betheiligung an der Entscheidung die Nichtigkeitsklage (§.“
  * § 537 Satz 2: „529, Z 1) oder wegen dessen Verhalten die Wiederaufnahmsklage nach §.“
  * § 537 Satz 3: „530, Z 4, angebracht wird, ist von der Leitung der Verhandlung sowie von der Entscheidung über die Nichtigkeits- oder Wiederaufnahmsklage ausgeschlossen.“
* **§ 538 ZPO:**
  * § 538 Abs 1 Satz 1: „Das Gericht hat vor Anberaumung einer Tagsatzung zur mündlichen Verhandlung, und zwar bei Gerichtshöfen in nicht öffentlicher Sitzung, zu prüfen, ob die Klage auf einen der gesetzlichen Anfechtungsgründe (§§.“
  * § 538 Abs 1 Satz 2: „529 bis 531) gestützt und in der gesetzlichen Frist erhoben sei.“
  * § 538 Abs 1 Satz 3: „Mangelt es an einem dieser Erfordernisse oder ist die Klage wegen eines der im §.“
  * § 538 Abs 1 Satz 4: „230, Absatz 2, angeführten Gründe unzulässig, so ist sie als zur Bestimmung einer Tagsatzung für die mündliche Verhandlung ungeeignet durch Beschluß zurückzuweisen.“
  * § 538 Abs 2: „Die Umstände, aus welchen sich die Einhaltung der gesetzlichen Frist ergibt, sind vom Kläger auf Verlangen des Gerichtes glaubhaft zu machen.“
* **§ 539 ZPO:**
  * § 539 Abs 1 Satz 1: „Wenn die Wiederaufnahme wegen einer der im §.“
  * § 539 Abs 1 Satz 2: „530 Z 1 bis 4 angeführten strafbaren Handlungen begehrt wird, ohne daß ihrer wegen bereits eine rechtskräftige Verurtheilung stattgefunden hätte, hat das Processgericht ohne vorgängige mündliche Verhandlung die Einleitung des strafgerichtlichen Verfahrens behufs Ermittlung und Feststellung der behaupteten strafbaren Handlung zu veranlassen.“
  * § 539 Abs 1 Satz 3: „Gegen diesen Beschluss ist ein Rechtsmittel nicht zulässig; vor der Beschlussfassung kann das Gericht die Parteien oder eine derselben vernehmen und die ihm sonst wichtig scheinenden Erhebungen einleiten.“
  * § 539 Abs 2 Satz 1: „Die Tagsatzung zur mündlichen Verhandlung über die Wiederaufnahmsklage ist erst nach rechtskräftigem Abschlusse des strafgerichtlichen Verfahrens, und zwar nur dann anzuberaumen, wenn dieses Verfahren entweder zu einer rechtskräftigen Verurtheilung wegen der zur Begründung der Wiederaufnahmsklage geltend gemachten strafbaren Handlung geführt hat, oder wenn das strafgerichtliche Verfahren aus anderen Gründen als wegen mangelnden Thatbestandes oder wegen Mangels an Beweisen zu einer Verurtheilung nicht geführt hat.“
  * § 539 Abs 2 Satz 2: „Andernfalls ist die Klage nach Bekanntgabe der Ergebnisse des strafgerichtlichen Verfahrens als unzulässig zurückzuweisen.“
  * § 539 Abs 2 Satz 3: „Diese Zurückweisung geschieht gleichfalls ohne vorgängige mündliche Verhandlung und bei Gerichtshöfen durch einen in nicht öffentlicher Sitzung gefassten Beschluß.“
  * § 539 Abs 2 Satz 4: „Das Strafgericht oder die staatsanwaltschaftliche Behörde hat bei Bekanntgabe der wegen Nichteinleitung oder Einstellung des Strafverfahrens gefassten Beschlüsse den Grund der unterlassenen Einleitung oder der Einstellung des Verfahrens stets ausdrücklich zu bezeichnen.“
* **§ 540 ZPO:**
  * § 540 Abs 1 Satz 1: „Ist in den Fällen des §.“
  * § 540 Abs 1 Satz 2: „530 der Wiederaufnahmsgrund durch der Klage beigelegte Urkunden dargethan oder wird die Wiederaufnahme im Sinne des §.“
  * § 540 Abs 1 Satz 3: „531 beantragt, so ist die Verhandlung und Entscheidung über den Grund und die Zulässigkeit der Wiederaufnahme, vorbehaltlich der dem Gerichte im §.“
  * § 540 Abs 1 Satz 4: „189 eingeräumten Befugnis, mit der Verhandlung der Hauptsache zu verbinden.“
  * § 540 Abs 2: „Die Hauptsache wird dabei soweit von neuem verhandelt, als sie vom Anfechtungsgrunde betroffen ist.“
  * § 540 Abs 3 Satz 1: „Ist jedoch das zur Entscheidung über die Bewilligung der Wiederaufnahme zuständige Gericht höherer Instanz nach den für das Verfahren vor demselben geltenden Bestimmungen nicht in der Lage, die Hauptsache spruchreif zu machen, so hat es sich auf die Entscheidung über die Zulässigkeit der Wiederaufnahme zu beschränken und nach Rechtskraft des die Wiederaufnahme bewilligenden Urtheiles den Rechtsstreit zur Verhandlung der Hauptsache an das Gericht zurückzuverweisen, welches in erster Instanz dazu berufen gewesen ist.“
  * § 540 Abs 3 Satz 2: „Von diesem ist sodann die Tagsatzung zur mündlichen Verhandlung der Hauptsache von amtswegen anzuberaumen und nach den für das Verfahren vor diesem Gerichte geltenden Vorschriften durchzuführen.“
* **§ 541 ZPO:**
  * § 541 Abs 1: „In allen übrigen Fällen ist nur über Grund und Zulässigkeit der Wiederaufnahme des Verfahrens oder über die Nichtigerklärung desselben zu verhandeln und durch Urtheil zu entscheiden.“
  * § 541 Abs 2: „Wird die Wiederaufnahme bewilligt, so ist das Verfahren in der Hauptsache, soweit es vom Anfechtungsgrunde betroffen wird, bei dem Gerichte, bei welchem die Wiederaufnahmsklage eingebracht wurde, oder wenn dieses nach den für das Verfahren geltenden Bestimmungen nicht in der Lage ist, die Hauptsache spruchreif zu machen, bei dem Gerichte abzuführen, welches zur Verhandlung der Hauptsache in erster Instanz berufen war.“
  * § 541 Abs 3 Satz 1: „In Bezug auf die Verweisung, die Anberaumung der Tagsatzung zur mündlichen Verhandlung und die Durchführung der Verhandlung gelten die Bestimmungen des §.“
  * § 541 Abs 3 Satz 2: „540 Absatz 3.“
* **§ 542 ZPO:**
  * § 542 Abs 1 Satz 1: „Ist die Verhandlung zur Hauptsache bei dem zur Entscheidung über die Zulässigkeit der Wiederaufnahme zuständigen Gerichte abzuführen, so kann das Gericht nach Verkündung der dem Wiederaufnahmebegehren stattgebenden Entscheidung durch Beschluss anordnen, dass vor Ausfertigung dieser Entscheidung in der Hauptsache verhandelt werde.“
  * § 542 Abs 1 Satz 2: „Gegen diesen Beschluss ist ein Rechtsmittel nicht zulässig.“
  * § 542 Abs 2: „Die Entscheidung über die Zulässigkeit der Wiederaufnahme ist in diesem Falle in die Entscheidung über die Hauptsache aufzunehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 537 (4 Treffer), § 538 (60 Treffer), § 539 (13 Treffer), § 540 (5 Treffer), § 541 (36 Treffer), § 542 (4 Treffer). Je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (die gelesenen sind nur ein Ausschnitt). Nicht abgefragt: VwGH und VfGH. Gelesen und gestrichen, weil ohne Bezug zur Vorschrift: RS0044563 (Muster einer vom OGH behandelten Nichtigkeitsklage, kein Rechtssatz zu § 540); RS0039990 (sachliche Behandlung einer nach § 261 Abs 6 überwiesenen Nichtigkeitsklage, kein Rechtssatz zu § 540); RS0044928 (Muster einer vom OGH behandelten Nichtigkeitsklage, kein Rechtssatz zu § 540); RS0132276 (analoge Anwendung des § 538 im Verfahren über die Aufhebung eines Schiedsspruchs). Sehr alte Rechtssätze (letzte Entscheidung vor 1990) sind in den Einordnungen mit dem Jahr genannt; wo ein Rechtssatz im Modell eine Wirkung hat, steht die Eingabe `rechtssatzGiltHeute` ohne Voreinstellung (§ 539 Abs 2: RS0044636; § 540: RS0044482; § 542: RS0042169 und RS0001117). Rechtssätze im Wortlaut:
* § 537, OGH **RS0044610** (`ECLI:AT:OGH0002:1985:RS0044610`, 3N514/84; 6Ob662/94; 1N515/00; 1N504/01; 8Nc47/05m; 7Nc15/13k; 2Nc9/18y; 2Nc71/24z; 2024-11-28): »Diese Bestimmung gilt auch für völlig sinnlose Klagen.« Einordnung: Der Richterausschluss gilt auch für völlig sinnlose Klagen; im Modell wirkungsloser Parameter in `mitwirkungDesRichters537` (Satz `sinnlose_klage537_unerheblich`).
* § 537, OGH **RS0044604** (`ECLI:AT:OGH0002:1984:RS0044604`, 4Ob305/84; 1Ob2038/96d; 7Ob302/04v; 4Ob14/11d; 8ObA43/11y; 6Ob121/16m; 4Ob240/16x; 10ObS32/18f; 10Nc11/20d; 10Ob28/22y; 2Ob115/23k; 2023-09-19): »Auch bei einer auf den Wiederaufnahmsgrund des § 530 Abs 1 Z 4 ZPO gestützten Klage muss der Sachverhalt, also das tatsächliche Geschehen, das den Anfechtungsgrund herstellt, vorgebracht werden. Hat dies der Wiederaufnahmskläger unterlassen, und damit die Klage nicht auf einen gesetzlichen Anfechtungsgrund gestützt hat, ist seine Klage gemäß § 538 Abs 1 ZPO zurückzuweisen, hat er auch die Richter, die vom Wiederaufnahmsgrund des § 530 Abs 1 Z 4 ZPO betroffen seien, nicht genannt, kommt die Bestimmung des § 537 ZPO nicht zur Anwendung.« Einordnung: Auch bei der auf § 530 Abs 1 Z 4 gestützten Klage muss der Sachverhalt vorgebracht werden, sonst Zurückweisung nach § 538; im Modell die Eingabe `richterInDerKlageGenanntUndBetroffen` in `mitwirkungDesRichters537`.
* § 537, OGH **RS0044611** (`ECLI:AT:OGH0002:1967:RS0044611`, 6Ob313/67; 5Ob379/87; 10ObS32/18f; 2018-04-17): »Der erkennende Richter im Hauptprozeß ist von der Verhandlung und Entscheidung über die Wiederaufnahmsklage nicht schlechthin, sondern nur in den Fällen des § 537 ZPO ausgeschlossen.« Einordnung: Der erkennende Richter des Hauptprozesses ist nicht schlechthin, sondern nur in den Fällen des § 537 ausgeschlossen; modelliert: `mitwirkungDesRichters537` ist für andere Fälle ‚nicht geregelt‘.
* § 537, OGH **RS0042204** (`ECLI:AT:OGH0002:1979:RS0042204`, 5Ob565/79; 6Ob662/94; 1N515/00; 1N504/01; 8Nc47/05m; 1Ob80/05d; 2006-09-12): »Der Ausschließungsgrund des § 20 Z 5 JN betrifft an sich nur Richter höherer Instanzen. Ein solcher Ausschließungsgrund ist allerdings auch im Rahmen des § 537 ZPO sowie im Zusammenhang mit einer Klage auf Aufhebung eines Schiedsspruches gemäß § 596 ZPO und bei einer Nichtigkeitsbeschwerde gegen ein Erkenntnis des Börsenschiedsgerichtes in Betracht zu ziehen. Die Grundlage für das Vorliegen dieses Ausschließungsgrundes ist in einem rechtswidrigen Verhalten des Richters zu suchen (§ 503 Z 4 ZPO; § 578 ZPO), dem daher die diesbezügliche Überprüfung nicht überlassen werden kann.« Einordnung: Der Ausschließungsgrund des § 20 Z 5 JN betrifft an sich Richter höherer Instanzen, ist aber auch im Rahmen des § 537 zu beachten; Ausschließungsgründe nach der JN, nicht modelliert.
* § 538, OGH **RS0044597** (`ECLI:AT:OGH0002:1983:RS0044597`, 5Ob595/83; 3Ob91/10v; 2Ob121/13b; 6Ob189/16m; 5Ob215/16b; 4Ob240/16x; 10Ob4/25y; 3Ob84/26p; 7Ob133/26y; 2026-09-17): »Gegen den Beschluss auf Zurückweisung einer beim Gericht zweiter Instanz eingebrachten Wiederaufnahmsklage ist der Rekurs an den OGH zulässig.« Einordnung: Gegen die Zurückweisung einer beim Gericht zweiter Instanz eingebrachten Klage ist der Rekurs an den Obersten Gerichtshof zulässig; modelliert in `rekursAnOghGegenZurueckweisung535` (Modul `Wiederaufnahmsklage532`).
* § 538, OGH **RS0122036** (`ECLI:AT:OGH0002:2007:RS0122036`, 7Ob71/07b; 10Ob108/08t; 4Ob134/17k; 8Ob90/21z; 10ObS82/22i; 6Ob243/22m; 10ObS56/23t; 7Ob133/26y; 2026-09-17): »Mangels Vorliegens eines Ausnahmefalles nach § 521a ZPO beträgt die Rechtsmittelfrist bei einem Beschluss nach § 538 Abs 1 ZPO auf Zurückweisung einer Wiederaufnahmsklage im Vorprüfungsverfahren 14 Tage (so schon 7 Ob 278/02m).« Einordnung: Die Rechtsmittelfrist gegen den Beschluss nach § 538 Abs 1 beträgt mangels eines Ausnahmefalls nach § 521a 14 Tage; modelliert in `rekursfristEnde538`.
* § 538, OGH **RS0044619** (`ECLI:AT:OGH0002:1975:RS0044619`, 1Ob185/75; 3Ob587/78; 4Ob598/81; 8Ob631/86; 2Ob674/87; 4Ob578/89; 8Ob509/94; 6Ob558/94; 1Ob375/97x; 4Ob206/98t; 1Ob270/98g; 8Ob334/99x; 8Ob272/00h; 7Ob104/01x; 5Ob131/01b; 10Ob127/00z; 6Ob253/02b; 6Ob15/03d; 9Ob8/04y; 5Ob7/04x; 10Ob106/08y; 6Ob84/09k; 6Ob230/09f; 9Ob19/10z; 9Ob66/11p; 3Ob231/14p; 10Ob37/15m; 9ObA102/17s; 4Ob139/17w; 7Ob98/18i; 9ObA57/18z; 7Ob55/19t; 1Ob178/19m; 5Ob120/24v; 1Ob103/26t; 2026-08-27): »Ein Verschulden liegt vor, wenn die Partei im Hauptprozess Zeugen zu führen unterlässt, von denen sie voraussetzen musste, dass die zu erweisenden Tatsachen bekannt sind, ebenso, wenn die Partei nichts unternommen hat, um während des Verfahrens den Aufenthalt eines Zeugens zu ermitteln (Fasching IV 518 f).« Einordnung: Verschulden der Partei im Hauptprozess bei unterlassener Zeugenführung oder Nachforschung (Fasching IV); Verschulden nach § 530 Abs 2, Modul `NichtigkeitWiederaufnahme529`, nicht modelliert.
* § 538, OGH **RS0044558** (`ECLI:AT:OGH0002:1973:RS0044558`, 5Ob140/73; 4Ob70/75; 4Ob505/76; 1Ob574/78; 8Ob558/82; 1Ob710/88 (1Ob711/88); 9ObA236/91; 1Ob512/92; 3Ob15/92; 6Ob593/92; 8Ob509/94; 6Ob558/94; 2Ob537/95 (2Ob538/95); 5Ob514/95; 7Ob589/94; 6Ob1662/95; 1Ob46/95; 6Ob2163/96y; 2Ob235/97s; 1Ob375/97x; 4Ob206/98t; 1Ob270/98g; 6Ob127/00w; 8Ob272/00h; 10Ob73/01k; 10Ob127/00z; 9ObA253/01y; 6Ob253/02b; 6Ob15/03d; 1Ob258/02a; 9Ob3/04p; 3Ob186/04f; 3Ob204/04b; 1Ob194/06w; 8Ob141/06b; 9Ob106/06p; 2Ob230/06x; 4Ob77/07p; 3Ob275/08z; 10Ob106/08y; 3Ob121/09d; 6Ob30/09v; 6Ob230/09f; 2Ob47/11t; 9Ob52/11d; 9Ob66/11p; 3Ob70/12h; 10Ob15/15a; 3Ob231/14p; 1Ob3/15w; 5Ob215/16b; 8ObA31/17t; 6Ob46/17h; 9ObA102/17s; 4Ob139/17w; 9Ob33/18w; 7Ob98/18i; 9ObA57/18z; 7Ob55/19t; 3Ob170/19z; 1Ob178/19m; 6Ob161/19y; 1Ob16/23v; 1Ob109/24x; 5Ob120/24v; 1Ob174/25g; 1Ob103/26t; 2026-08-27): »Eine Zurückweisung der Wiederaufnahmsklage wegen Verschuldens des Klägers im Sinne des § 530 Abs 2 ZPO ist nur dann möglich, wenn sich das Verschulden des Wiederaufnahmsklägers bereits aus den - als richtig angenommenen - Tatsachenbehauptungen der Klage ergibt oder wenn in der Klage jede Behauptung fehlt, dass die Geltendmachung des als Wiederaufnahmsgrund angeführten Beweismittels im Vorprozess ohne Verschulden unmöglich war.« Einordnung: Zurückweisung wegen Verschuldens im Vorprüfungsverfahren nur, wenn es sich schon aus den als richtig angenommenen Behauptungen ergibt oder jede Behauptung fehlt; Prüfung der Klage, hier nicht eigens modelliert.
* § 538, OGH **RS0111662** (`ECLI:AT:OGH0002:1999:RS0111662`, 1Ob4/99s; 9Ob3/04p; 3Ob298/03z; 3Ob186/04f; 3Ob72/08x; 17Ob31/08w; 9Ob19/10z; 2Ob88/13z; 10ObS117/15a; 1Ob121/16z; 1Ob232/21f; 10ObS82/22i; 6Ob59/24f; 6Ob169/25h; 6Ob136/25f; 2026-05-26): »Die Wiederaufnahmeklage ist im Vorprüfungsverfahren nicht erst bei erwiesener Verspätung, sondern schon mangels Glaubhaftmachung ihrer Rechtzeitigkeit zurückzuweisen, weil dem Gesetz die Vermutung der Rechtzeitigkeit einer Wiederaufnahmeklage fremd ist.« Einordnung: Zurückweisung schon mangels Glaubhaftmachung der Rechtzeitigkeit; modelliert in `zurueckweisungMangelsGlaubhaftmachung538`, siehe Spannungen.
* § 538, OGH **RS0041113** (`ECLI:AT:OGH0002:1977:RS0041113`, 7Ob575/77; 7Ob607/79; 10Ob1635/95; 10Ob67/07m; 6Ob194/22f; 16Ok8/22w; 6Ob136/25f; 2026-05-26): »In einer Wiederaufnahmsklage gegen ein Versäumungsurteil hat der Kläger zu behaupten, dass bei Anlegung eines objektiven Maßstabes ein verständiger Beklagter in der gleichen Situation eine Prozesseinlassung in den Vorprozess verweigert hätte.« Einordnung: Behauptungslast bei der Wiederaufnahmsklage gegen ein Versäumungsurteil (objektiver Maßstab eines verständigen Beklagten); Prüfung der Klage, nicht modelliert.
* § 538, OGH **RS0125126** (`ECLI:AT:OGH0002:2009:RS0125126`, 8Ob11/09i; 8Ob107/09g; 9ObA111/11f; 9Ob57/11i; 3Ob148/14g; 8Ob74/14m; 2Ob163/15g; 5Ob49/17t; 6Ob46/17h; 9Ob33/18w; 1Ob229/18k; 9ObA52/19s; 3Ob128/19y; 1Ob178/19m; 3Ob61/20x; 8Ob87/22k; 10ObS82/22i; 10ObS56/23t; 5Ob120/24v; 5Ob163/24t; 5Ob56/26k; 6Ob136/25f; 8Ob152/25y; 2026-05-26): »Wurde eine Wiederaufnahmsklage bereits vor Eintritt der Streitanhängigkeit zurückgewiesen, so ist das Rechtsmittelverfahren einseitig. Der angefochtene Beschluss ist, weil der Ausnahmefall des § 528 Abs 2 Z 2 zweiter Halbsatz ZPO vorliegt, nicht jedenfalls unanfechtbar.« Einordnung: Bei Zurückweisung der Klage vor Eintritt der Streitanhängigkeit ist das Rechtsmittelverfahren einseitig und der Beschluss nicht jedenfalls unanfechtbar; modelliert in `einseitigesRechtsmittelverfahren538`.
* § 538, OGH **RS0044631** (`ECLI:AT:OGH0002:1990:RS0044631`, 10ObS348/90; 10ObS27/92; 1Ob575/95; 1Ob2038/96d; 10Ob2152/96k; 2Ob249/98a; 4Ob1/99x; 9Ob157/99z; 9Ob273/01i; 5Ob234/01z; 9ObA253/01y; 1Ob69/02g; 9Ob125/02a; 1Ob26/02h; 8Ob45/02d; 8Ob67/04t; 7Ob302/04v; 8ObA6/06z; 2Ob8/06z; 7Ob65/09y; 8Ob11/09i; 3Ob96/09b; 6Ob230/09f; 8Ob107/09g; 8Ob1/10w; 4Ob14/11d; 9ObA41/11m; 8ObA43/11y; 1Ob97/13s; 3Ob192/13a; 8ObA19/14y; 10ObS34/14v; 10ObS139/15m; 10ObS33/17a; 3Ob227/17d; 3Ob26/18x; 1Ob87/18b; 3Ob121/18t; 3Ob140/18m; 8Ob169/18p; 9ObA52/19s; 2Ob105/22p; 10Ob28/22y; 6Ob35/23z; 8Ob79/23k; 2Ob115/23k; 2Ob31/24h; 5Ob120/24v; 1Ob174/25g; 8Ob152/25y; 2026-03-24): »Bei der nur in abstracto vorzunehmenden Prüfung der Zulässigkeitsvoraussetzungen im Vorprüfungsverfahren lässt sich nur beurteilen, ob sich aus dem Klagevorbringen selbst ergibt, dass die vorgebrachten Tatsachen oder die aus den neuen Beweismitteln abzuleitenden Tatsachen sogar dann, wenn man sie als richtig unterstellt, zu keiner Änderung der (früheren) Entscheidung führen können. Wäre dies zu bejahen, dann sind die allfälligen Neuerungen auch abstrakt als Wiederaufnahmsgrund untauglich und die Klage ist mit Beschluss zurückzuweisen. Bei dieser Prüfung der Wiederaufnahmsklage, bei der von der dem früheren Urteil zugrunde gelegten Rechtsansicht auszugehen ist (JBl 1954,98), handelt es sich letztlich um eine Schlüssigkeitsprüfung.« Einordnung: Im Vorprüfungsverfahren ist nur abstrakt zu prüfen, ob die vorgebrachten Tatsachen, als richtig unterstellt, zu keiner Änderung führen können; modelliert in `zurueckweisungWegenUnschluessigkeit538`.
* § 538, OGH **RS0044613** (`ECLI:AT:OGH0002:1982:RS0044613`, 7Ob766/82; 1Ob4/99s; 3Ob298/03z; 3Ob186/04f; 1Ob121/16z; 10ObS82/22i; 6Ob169/25h; 2025-10-16): »Ablehnung der in JBl 1957,596 vertretenen Rechtsansicht, dass die Wiederaufnahmsklage nur bei erwiesener Verspätung zurückgewiesen werden dürfe (ob der Kläger Rechtzeitigkeit beweisen oder nur glaubhaft machen muss, wurde offen gelassen).« Einordnung: Die Zurückweisung ist nicht auf erwiesene Verspätung beschränkt; ob der Kläger Rechtzeitigkeit beweisen oder nur glaubhaft machen muss, blieb offen (Entscheidung 1982); siehe Spannungen.
* § 539, OGH **RS0044567** (`ECLI:AT:OGH0002:1954:RS0044567`, 4Ob172/54; 3Ob478/55; 1Ob403/57; 1Ob50/58; 1Ob208/59; 9Ob359/97b; 4Ob206/25k; 2026-04-27): »Wiederaufnahme nach § 530 Abs 1 Z 2 ZPO nur bei objektiv unrichtiger Aussage. Keine Wiederaufnahme bei Freispruch wegen mangelnden Tatbestandes oder wegen Mangels an Beweisen.« Einordnung: Wiederaufnahme nach § 530 Abs 1 Z 2 nur bei objektiv unrichtiger Aussage, keine bei Freispruch mangels Tatbestands oder Beweises; betrifft die Gründe (Modul `NichtigkeitWiederaufnahme529`), nicht modelliert.
* § 539, OGH **RS0044634** (`ECLI:AT:OGH0002:1987:RS0044634`, 6Ob526/85; 9ObA38/90; 8Ob3/03d; 1Ob46/04b; 10Ob15/09t; 8Ob127/13d; 10ObS34/14v; 4Ob77/14y; 4Ob68/14z; 6Ob199/14d; 3Ob227/14z; 6Ob121/16m; 6Ob189/16m; 6Ob41/17y; 3Ob236/23m; 10Ob4/25y; 4Ob206/25k; 2026-04-27): »Wurde die Anzeige wegen mangelnden Tatbestandes gemäß § 90 Abs 1 StPO zurückgelegt, ist die Wiederaufnahmsklage gemäß § 539 Abs 2 Satz 2 ZPO ohne vorgängige mündliche Verhandlung als unzulässig zurückzuweisen.« Einordnung: Wurde die Anzeige mangels Tatbestands zurückgelegt, ist die Klage nach § 539 Abs 2 Satz 2 ohne mündliche Verhandlung als unzulässig zurückzuweisen; modelliert in `zurueckweisungAlsUnzulaessig539` (Ausgang `keineVerurteilungMangelsTatbestandOderBeweis`).
* § 539, OGH **RS0127681** (`ECLI:AT:OGH0002:2012:RS0127681`, 6Ob259/11y; 1Ob55/23d; 2023-09-20): »Wenn eine Wiederaufnahmsklage bereits aufgrund des Vorbringens unschlüssig und damit unzulässig ist, erübrigt sich ein Vorgehen nach § 539 Abs 1 ZPO.« Einordnung: Ist die Klage schon aufgrund des Vorbringens unschlüssig, erübrigt sich ein Vorgehen nach § 539 Abs 1; modelliert in `veranlassungDesStrafverfahrens539` (Eingabe `klageSchluessig`).
* § 539, OGH **RS0103696** (`ECLI:AT:OGH0002:1996:RS0103696`, 1Ob2038/96d; 7Ob302/04v; 8Ob11/06k; 4Ob14/11d; 8ObA43/11y; 10Ob28/22y; 2Ob115/23k; 2023-09-19): »Die Unterbrechung des Wiederaufnahmsverfahrens nach § 530 Abs 1 Z 4 ZPO, § 539 Abs 1 ZPO hat nur dann stattzufinden, wenn der Wiederaufnahmskläger seinen Vorwurf gegen den oder die Richter des Hauptverfahrens mit ausreichender Deutlichkeit konkretisiert hat, somit gerade kein Fall des § 538 ZPO vorliegt, sondern - wäre ein anderer Wiederaufnahmsgrund geltend gemacht worden - eine Tagsatzung zur mündlichen Verhandlung anzuberaumen wäre.« Einordnung: Die Unterbrechung nach § 539 Abs 1 hat nur stattzufinden, wenn der Vorwurf gegen den Richter ausreichend konkretisiert ist; modelliert in `veranlassungDesStrafverfahrens539` (Eingabe `vorwurfKonkretisiert`).
* § 539, OGH **RS0044638** (`ECLI:AT:OGH0002:1965:RS0044638`, 7Ob366/65; 10ObS34/14v; 6Ob189/16m; 6Ob41/17y; 2017-04-19): »Das Prozeßgericht hat nicht selbst darüber zu entscheiden, ob eine strafbare Handlung vorliegt.« Einordnung: Das Prozessgericht entscheidet nicht selbst, ob eine strafbare Handlung vorliegt; im Modell ist das Vorliegen nur Eingabe, nicht Ergebnis.
* § 539, OGH **RS0044625** (`ECLI:AT:OGH0002:1992:RS0044625`, 9ObA254/91; 8Ob3/03d; 8Ob127/13d; 6Ob121/16m; 6Ob189/16m; 6Ob41/17y; 2017-04-19): »Bei der Bestimmung des § 539 ZPO geht es nicht um die Bindung des Zivilrichters an den Inhalt des strafrechtlichen Erkenntnisses, wie dies Gegenstand des aufgehobenen § 268 ZPO war, sondern um die Qualifikation als Wiederaufnahmsgrund, für die das Vorliegen einer strafrechtlichen Verurteilung Voraussetzung ist. Es steht dem Gesetzgeber frei, besonders schwerwiegende Umstände - in diesem Fall eine strafrechtliche Verurteilung wegen bestimmter Delikte - als Wiederaufnahmsgründe zu statuieren, ohne dass darin ein Verstoß gegen die Grundsätze läge, die die Verfassungswidrigkeit des § 268 ZPO begründeten.« Einordnung: Es geht nicht um die Bindung des Zivilrichters an das strafrechtliche Erkenntnis, sondern um die Qualifikation als Wiederaufnahmsgrund, für die eine Verurteilung Voraussetzung ist; nicht modelliert (Einordnung).
* § 539, OGH **RS0044636** (`ECLI:AT:OGH0002:1953:RS0044636`, 2Ob693/53; 9ObA38/90; 1Ob46/04b; 3Ob227/14z; 2015-02-18): »Erst mit der abschlägigen Erledigung eines gestellten Subsidiarantrages durch die Ratskammer ist die Voraussetzung für eine Zurückweisung der Wiederaufnahmsklage nach § 539 Abs 2 ZPO erfüllt.« Einordnung: Erst mit der abschlägigen Erledigung eines gestellten Subsidiarantrags durch die Ratskammer ist die Voraussetzung für die Zurückweisung nach § 539 Abs 2 erfüllt (Entscheidungen 1953 bis 2015); modelliert über die Eingabe `rechtssatzGiltHeute` in `tagsatzungAnzuberaumen539`, siehe Spannungen.
* § 539, OGH **RS0044528** (`ECLI:AT:OGH0002:1959:RS0044528`, 5Ob469/58; 5Ob615/59; 8Ob3/03d; 1Ob46/04b; 4Ob68/14z; 6Ob199/14d; 2014-12-15): »Wurde ein Strafverfahren mangels eines Tatbestandes oder mangels an Beweisen eingestellt, dann kann der Wiederaufnahmsgrund des § 530 Z 2 ZPO zumindest solange nicht geltend gemacht werden, als nicht die Wiederaufnahme des Strafverfahrens erwirkt ist. Auch eine Wiederaufnahme nach § 530 Abs 1 Z 7 ZPO kommt in diesem Fall nicht in Frage.« Einordnung: Wurde ein Strafverfahren mangels Tatbestands oder Beweises eingestellt, kommt auch eine Wiederaufnahme nach § 530 Abs 1 Z 7 nicht in Frage (Entscheidungen 1959 bis 2014); Lesart `Lesart539.einstellungSperrt`, siehe Spannungen.
* § 539, OGH **RS0127996** (`ECLI:AT:OGH0002:2012:RS0127996`, 4Ob83/12b; 4Ob182/13p; 2014-01-20): »Da eine vom Europäischen Gerichtshof nach Rechtskraft der nationalen Entscheidung in einem anderen Parteien betreffenden Verfahren vertretene unterschiedliche Rechtsansicht nicht unter die Wiederaufnahmsgründe der §§ 530 f ZPO subsumiert werden kann, ist die darauf gegründete Wiederaufnahme des rechtskräftig abgeschlossenen Verfahrens von vornherein unzulässig.« Einordnung: Eine nach Rechtskraft vom Europäischen Gerichtshof in einem anderen Verfahren vertretene Rechtsansicht ist kein Wiederaufnahmsgrund nach §§ 530 f; betrifft die Gründe (Modul `NichtigkeitWiederaufnahme529`), nicht modelliert.
* § 539, OGH **RS0044632** (`ECLI:AT:OGH0002:1961:RS0044632`, 5Ob3/61; 1961-01-11): »Die Anwendung dieser Gesetzesstelle setzt voraus, daß in der Wiederaufnahmsklage ein Tatbestand behauptet wird, der eine strafbare Handlung darstellt und aus dem das Begehren auf Wiederaufnahme abgeleitet wird; es muß aber nicht ziffernmäßig einer der Wiederaufnahmsgründe des § 530 Abs 1 Z 1 bis 4 ZPO geltend gemacht werden.« Einordnung: Die Anwendung des § 539 setzt voraus, dass in der Klage ein strafbarer Tatbestand behauptet wird; die Ziffer des § 530 muss nicht genannt werden (Entscheidung 1961); im Modell die Eingabe `begehrtWegenStrafbarerHandlungZ1bis4`.
* § 540, OGH **RS0036532** (`ECLI:AT:OGH0002:1985:RS0036532`, 1Ob584/85; 1985-05-22): »Über eine Klage auf Wiederaufnahme eines Verfahrens, in dem der Senat entschieden hat, entscheidet der Einzelrichter, wenn keine der Parteien im Wiederaufnahmsverfahren zeitgerecht (§ 7 a Abs 2 JN) den Senat beantragt hat; dies gilt auch für wiederaufzunehmende Verfahren, in denen die Klage vor dem 01.05.1983, dem Inkrafttreten der ZVN 1983, bei Gericht eingelangt war.« Einordnung: Über eine Klage auf Wiederaufnahme eines Verfahrens, in dem der Senat entschieden hat, entscheidet der Einzelrichter, wenn niemand den Senat beantragt hat (Entscheidung 1985); Besetzung nach der JN, nicht modelliert.
* § 540, OGH **RS0044482** (`ECLI:AT:OGH0002:1957:RS0044482`, 2Ob222/57; 1957-05-15): »Das Urteil kann in dem erneuerten Eheverfahren für den Wiederaufnahmekläger ungünstiger ausfallen als im Vorprozeß, wenn die zulässigerweise geltend gemachten Angriffsmittel und Verteidigungsmittel eine dem Wiederaufnahmskläger nachteiligere Regelung der Verschuldensfrage erfordern. Eine Begrenzung des erneuerten Verfahrens in der Richtung, daß ein für den Wiederaufnahmskläger ungünstigerer Verschuldensausspruch als im Vorprozeß nicht ergehen kann, ist daher nicht möglich.« Einordnung: Eine Begrenzung des erneuerten Verfahrens auf ein für den Kläger nicht ungünstigeres Urteil ist nicht möglich (einzige Entscheidung 1957, Eheverfahren); modelliert in `begrenzungAufGuenstigeresUrteil540` mit der Eingabe `rechtssatzGiltHeute`.
* § 541, OGH **RS0044510** (`ECLI:AT:OGH0002:1975:RS0044510`, 3Ob22/75; 4Ob564/75; 6Ob729/77; 6Ob783/77 (6Ob784/77); 7Ob730/78; 1Ob538/81; 6Ob594/81; 8Ob181/81; 6Ob741/81; 8Ob545/81; 6Ob633/82; 6Ob860/82; 4Ob548/83; 1Ob659/84; 6Ob528/86; 8Ob664/86; 5Ob548/87; 8Ob69/86 (8Ob70/86); 7Ob644/87; 3Ob518/88; 6Ob522/90; 9ObA236/91; 7Ob506/92; 5Ob1562/92 (5Ob1563/92); 9ObA73/94; 6Ob506/94 (6Ob507/94 -6Ob519/94); 1Ob575/95; 10Ob2152/96k; 9Ob217/97w; 2Ob249/98a; 10ObS394/98h; 8ObA169/99g; 6Ob127/00w; 6Ob286/01d; 6Ob186/01y; 10ObS23/03k; 10ObS169/03f; 5Ob30/04d; 3Ob298/03z; 3Ob95/05z; 6Ob192/05m; 3Ob312/05m; 6Ob77/06a; 2Ob8/06z; 2Ob230/06x; 1Ob59/08w; 1Ob215/08m; 8Ob11/09i; 6Ob30/09v; 3Ob204/09k; 2Ob206/09x; 2Ob37/10w; 3Ob91/10v; 10ObS14/11y; 9ObA111/11f; 6Ob174/16f; 5Ob49/17t; 1Ob140/17w; 2Ob70/18k; 4Ob32/18m; 8Ob169/18p; 9ObA52/19s; 1Ob178/19m; 1Ob106/21a; 2Ob105/22p; 2022-09-06): »Die neuen Tatsachen und Beweismittel im Wiederaufnahmsverfahren sind nicht nur im Hinblick auf ihre abstrakte Eignung, eine Änderung der im Vorprozess erflossenen Entscheidung herbeizuführen, zu würdigen, es muss vielmehr auch eine Prüfung dahingehend erfolgen, ob die Nichtberücksichtigung dieser Tatsachen oder Beweismittel im Vorprozess geeignet war, die Beweiswürdigung im Vorprozess zu beeinflussen und etwa aus diesem Grund die Bewilligung der Wiederaufnahme des Verfahrens und damit die Aufhebung der Vorentscheidung gerechtfertigt erscheint (Fasching IV 517, derselbe in JBl 1956,245 ff; SZ 27/149, SZ 32/33 = EvBl 1959/166, SZ 38/215, EvBl 1972/89, EFSlg 18575, 20848). Dies gilt in allen Fällen, in denen im Vorprozess der Beweis der Beiwohnung nicht erbracht werden konnte.« Einordnung: Die neuen Tatsachen und Beweismittel sind nicht nur auf ihre abstrakte Eignung zu würdigen, es ist auch zu prüfen, ob ihre Nichtberücksichtigung im Vorprozess die Beweiswürdigung beeinflussen konnte (Entscheidungen 1975 bis 2022); Prüfungsumfang, in den Wortlautfragen der Spannungen genannt.
* § 541, OGH **RS0044481** (`ECLI:AT:OGH0002:1950:RS0044481`, 2Ob311/49; 2Ob236/52; 2Ob351/52; 1Ob708/51; 1Ob148/54; 1Ob384/58; 5Ob154/61; 1Ob41/68; 5Ob121/72; 1Ob2/73; 5Ob176/75; 4Ob654/75; 7Ob9/76; 1Ob574/78; 6Ob860/82; 3Ob90/85; 7Ob654/85; 8Ob69/86 (8Ob70/86); 9ObA236/91; 6Ob593/92; 6Ob127/00w; 6Ob192/05m; 7Ob65/09y; 7Ob3/10g; 3Ob91/10v; 2Ob88/13z; 2Ob162/20t; 2020-10-14): »Für die Zulässigkeit einer Wiederaufnahmsklage reicht es aus, dass die neuen Beweismittel, für sich allein betrachtet, eine andere Entscheidung herbeizuführen vermögen. Ob ihnen diese Eignung wirklich zukommt, kann aber nicht im Vorverfahren (judidium rescindens), sondern nur im Hauptverfahren (judicium rescissorium) beurteilt werden. Denn nur im Hauptverfahren kann der Beweiswert der neuen Zeugenbeweise, dh die Glaubwürdigkeit der Zeugen und auch die Frage geprüft werden, ob die neuen Beweismittel die Beweisergebnisse und die darauf aufgebauten Feststellungen des Erstgerichtes im Vorprozess wirklich erschüttert haben (vgl OGH, Entscheidung vom 11.11.1913, GlUNF 7210 und Entscheidung vom 19.06.1912, GlUNF 6716).« Einordnung: Zur Zulässigkeit genügt, dass die neuen Beweismittel für sich allein eine andere Entscheidung herbeiführen können; ihr Beweiswert wird erst im Hauptverfahren beurteilt; Lesart `Lesart541.abstrakteEignungGenuegt`.
* § 541, OGH **RS0044678** (`ECLI:AT:OGH0002:1954:RS0044678`, 1Ob148/54; 1Ob416/56; 1Ob528/56; 7Ob526/75 (7Ob527/57); 2Ob479/58; 1Ob357/59; 6Ob291/62; 6Ob34/64; 6Ob87/65; 5Ob348/66; 1Ob223/68; 5Ob42/70; 6Ob192/05m; 7Ob65/09y; 6Ob230/09f; 2Ob206/09x; 9Ob19/10z; 2Ob37/10w; 2Ob70/18k; 2018-04-25): »Die Untersuchung, ob die Behauptungen in der Wiederaufnahmsklage über das Vorliegen des geltend gemachten Wiederaufnahmsgrundes nach § 530 Abs 1 Z 7 ZPO richtig sind, muss im judicium rescindens vorgenommen werden, da nur einer gerechtfertigten Klage stattgegeben werden kann. Hiezu gehört notwendig auch die Prüfung, ob die klagende Partei von den neuen Tatsachen oder Beweismitteln innerhalb der Frist des § 534 ZPO. Kenntnis erlangt hatte und ob die Kenntnisnahme erst nach Schluss der Verhandlung erster Instanz im Hauptprozess nicht auf ein Verschulden der klagenden Partei zurückzuführen ist. Darüber müssen im Wiederaufnahmeverfahren Beweise aufgenommen und diese gewürdigt werden. Diese Würdigung der Beweise kann nicht abschließend sein, weil sie zumeist nur im Zusammenhang mit den früheren Beweisergebnissen im Hauptprozess möglich ist. Wohl aber muss eine Würdigung der neuen Beweise für sich allein betrachtet, und soweit es sich um das Vorliegen der Voraussetzungen für die Bewilligung der Wiederaufnahme handelt, schon im judicium rescindens vorgenommen werden.« Einordnung: Bei Z 7 ist im judicium rescindens zu prüfen, ob die Behauptungen der Klage richtig sind; Lesart `Lesart541.wahrheitSchonImVerfahrenUeberZulaessigkeit`.
* § 541, OGH **RS0035879** (`ECLI:AT:OGH0002:1938:RS0035879`, 2Ob441/38; 1Ob708/51; 2Ob461/38; 1Ob172/70; 7Ob228/70; 4Ob520/73; 7Ob9/76; 2Ob503/78; 3Ob587/78; 8Ob181/81; 6Ob572/82; 6Ob536/85; 4Ob578/89; 2Ob565/89; 8ObA169/99g; 8Ob50/16k; 2017-03-28): »Bei Bewilligung der Wiederaufnahme ist die Entscheidung über die Kosten des Wiederaufnahmeverfahrens der Entscheidung in der Hauptsache vorzubehalten.« Einordnung: Bei Bewilligung ist die Kostenentscheidung des Wiederaufnahmeverfahrens der Entscheidung in der Hauptsache vorzubehalten; modelliert in `kostenvorbehaltBeiBewilligung541`.
* § 541, OGH **RS0044668** (`ECLI:AT:OGH0002:1959:RS0044668`, 6Ob242/59; 2Ob207/15b; 2016-04-12): »Mit der Beseitigung des Urteiles in der Hauptsache durch Bewilligung der Wiederaufnahme ist vollkommen neu zu verhandeln, wobei auch neue Tatsachen, die dem Gerichte erst im wiederaufgenommenen Verfahren zur Kenntnis kommen, zu berücksichtigen sind, so dass es infolge der Notwendigkeit der Neudurchführung des Hauptverfahrens und der Zulässigkeit weiteren Parteienvorbringens dem Wiederaufnahmskläger freisteht, auch Tatsachenbehauptungen und Beweise im judicium rescissorium vorzubringen, welche dem in judicium rescindens nicht geprüften Wiederaufnahmsgrund zugrundelagen. Die Prüfung der gesetzlichen Voraussetzungen (Rechtzeitigkeit der Geltendmachung und gesetzliche Zulässigkeit des Anfechtungsgrundes) hinsichtlich eines von mehreren geltend gemachten Wiederaufnahmsgründen reicht für die Entscheidung über die Bewilligung der Wiederaufnahme aus.« Einordnung: Nach Bewilligung ist vollkommen neu zu verhandeln, auch mit neuen Tatsachen; die Prüfung der gesetzlichen Voraussetzungen eines von mehreren Gründen genügt; modelliert in `bewilligungBeiMehrerenGruenden541`.
* § 541, OGH **RS0041066** (`ECLI:AT:OGH0002:1937:RS0041066`, 2Ob1121/36; 3Ob1090/32; 5Ob27/13a; 2013-09-20): »Der Anspruch auf Wiederaufnahme eines durch Urteil geschlossenen Verfahrens ist öffentlich - rechtlicher Natur, daher der Parteidisposition entrückt. Die Wiederaufnahme kann dem nach weder mit Anerkenntnis noch mit infolge Säumnis des Beklagten gegen diesen ergehendes Versäumungsurteil bewilligt werden.« Einordnung: Die Wiederaufnahme kann weder mit Anerkenntnis noch mit Versäumungsurteil gegen den Beklagten bewilligt werden; modelliert in `bewilligungDurchUrteilsart541`.
* § 541, OGH **RS0044672** (`ECLI:AT:OGH0002:1959:RS0044672`, 6Ob250/59; 4Ob520/73; 5Ob27/13a; 2013-09-20): »Entscheidet der Erstrichter unzulässigerweise in einem Urteil über das Wiederaufnahmebegehren und das wiederaufgenommene Begehren, liegen zwei selbständige, gesondert nach dem Prozeßerfolg anfechtbare Entscheidungen vor. Unterläßt die im judicium rescindens unterlegene, im judicium rescissorium siegreiche Partei eine Berufung gegen das Urteil im judicium rescindens, erscheint die Wiederaufnahme rechtskräftig bewilligt; die Entscheidung der zweiten Instanz ist dann unanfechtbar auf das judicium rescissorium beschränkt.« Einordnung: Entscheidet der Erstrichter unzulässig in einem Urteil über Wiederaufnahme und Hauptsache, liegen zwei selbständig anfechtbare Entscheidungen vor; modelliert in `anfechtungsweise542` (`unzulaessigInEinemUrteil`).
* § 541, OGH **RS0044353** (`ECLI:AT:OGH0002:1994:RS0044353`, 1Ob552/94; 4Ob123/13m; 2013-08-27): »Der Vorprozess tritt durch die Aufhebung der dort gefällten Entscheidung in den Stand des erstinstanzlichen Verfahrens vor Schluss der Verhandlung zurück; es ist nun ergänzendes Vorbringen - und damit auch die Einrede der erst während des anhängigen Wiederaufnahmsverfahrens eingetretenen Verjährung des Klagsanspruchs - möglich. Nach Bewilligung der Wiederaufnahme sind alle auch schon davor erhobenen Einwendungen zu berücksichtigen.« Einordnung: Nach Aufhebung tritt der Vorprozess in den Stand vor Schluss der Verhandlung zurück; ergänzendes Vorbringen, auch die später eingetretene Verjährung, ist möglich; modelliert in `ergaenzendesVorbringenNachBewilligung541`.
* § 541, OGH **RS0044478** (`ECLI:AT:OGH0002:1952:RS0044478`, 1Ob525/52; 8Ob350/65; 5Ob42/70; 1Ob4/73; 6Ob783/77 (6Ob784/77); 7Ob575/83; 6Ob278/98w; 6Ob192/05m; 10ObS101/12v; 2012-09-10): »Im Falle des § 530 Z 7 ZPO reicht die abstrakte Eignung des Vorbringens zur Bewilligung der Wiederaufnahme nicht aus, sondern es muß auch feststehen, daß das Vorbringen der Wiederaufnahmsklage selbst wahr ist. Es müssen jedoch nicht sämtliche Zeugen die im judicium rescissorium notwendig sind, schon im judicium rescindens vernommen werden.« Einordnung: Im Fall des § 530 Z 7 reicht die abstrakte Eignung nicht aus, es muss feststehen, dass das Vorbringen wahr ist; Lesart `Lesart541.wahrheitSchonImVerfahrenUeberZulaessigkeit`.
* § 541, OGH **RS0044560** (`ECLI:AT:OGH0002:1955:RS0044560`, 7Ob221/55; 3Ob366/56; 2Ob376/56; 7Ob240/57; 5Ob196/64; 8Ob350/65; 8Ob301/71; 5Ob121/72; 1Ob4/73; 1Ob2/73; 9ObA236/91; 3Ob1588/91; 5Ob1562/92 (5Ob1563/92); 6Ob278/98w; 1Ob26/02h; 8Ob45/02d; 6Ob192/05m; 10ObS101/12v; 2012-09-10): »Ob einem Beweismittel die konkrete Eignung zukommt, allenfalls eine für den Wiederaufnahmswerber günstigere Entscheidung in der Hauptsache herbeizuführen, wird das Gericht in der Regel erst dann entscheiden können, wenn es den angebotenen Beweis im Zuge des über den Grund und die Zulässigkeit der Wiederaufnahme zulässigen Verfahrens aufgenommen hat. Die Ablehnung eines Wiederaufnahmsantrages mit der Begründung, daß dasselbe Beweisthema, über das das neue Beweismittel geführt wird, schon Gegenstand von Beweisaufnahmen gewesen sei, die das Gegenteil dessen ergeben hätten, was durch das neue Beweismittel erwiesen werden soll, ist grundsätzlich unzulässig. Nur dann kann von der Aufnahme des in der Wiederaufnahmsklage beantragten Beweises abgesehen werden, wenn selbst in dem Falle als durch das neue Beweismittel die in der Wiederaufnahmsklage aufgestellten Behauptungen erwiesen werden sollen, eine andere Entscheidung in der Hauptsache nicht erfolgen könnte.« Einordnung: Ob einem Beweismittel die konkrete Eignung zukommt, kann das Gericht in der Regel erst nach Aufnahme des Beweises im Verfahren über Grund und Zulässigkeit entscheiden; Prüfungsumfang, in den Wortlautfragen der Spannungen genannt.
* § 542, OGH **RS0042169** (`ECLI:AT:OGH0002:1973:RS0042169`, 4Ob520/73; 1973-04-10): »Über die Zulässigkeit der Wiederaufnahme ist durch Urteil zu entscheiden. Unterläßt das Gericht die Entscheidungsausfertigung, ohne einen Beschluß gemäß § 542 ZPO zu fassen, enthält der Urteilsspruch über die Hauptsache nichts über die Bewilligung der Wiederaufnahme und fehlt jede schriftliche Begründung dieser Entscheidung, so ist die gemäße § 541 ZPO getroffene Entscheidung nichtig.« Einordnung: Unterlässt das Gericht die Ausfertigung, ohne einen Beschluss nach § 542 zu fassen, ist die Entscheidung bei fehlendem Ausspruch und fehlender Begründung nichtig (einzige Entscheidung 1973); modelliert in `nichtigkeitDerEntscheidung542` mit der Eingabe `rechtssatzGiltHeute`.
* § 542, OGH **RS0001117** (`ECLI:AT:OGH0002:1956:RS0001117`, 3Ob356/56; 1956-08-08): »Keine rechtskräftige Beseitigung des Exekutionstitels und daher keine Einstellung des Exekutionsverfahrens, wenn im Verfahren über eine Wiederaufnahmsklage ein Beschluß nach § 542 Abs 1 ZPO gefaßt wurde.« Einordnung: Keine rechtskräftige Beseitigung des Exekutionstitels, wenn ein Beschluss nach § 542 Abs 1 gefasst wurde (einzige Entscheidung 1956); modelliert in `beseitigungDesExekutionstitels542` mit der Eingabe `rechtssatzGiltHeute`.
* § 542, OGH **RS0044691** (`ECLI:AT:OGH0002:1953:RS0044691`, 3Ob89/53; 1953-02-18): »1. Wird die Entscheidung über die Wiederaufnahmsklage in die Entscheidung über das wieder aufgenommene Verfahren aufgenommen, so können nur beide Urteile gemeinsam angefochten werden. In einem solchen Fall kann sich die Überprüfung des der Wiederaufnahme stattgebenden Urteiles nicht darauf beschränken, das angefochtene Urteil nur in der Richtung zu überprüfen, ob der im Zeitpunkt der Urteilsfällung vorliegende Tatbestand die Stattgebung der Wiederaufnahmsklage gerechtfertigt hat. 2. Ist im wiederaufgenommenen Verfahren ein neuer Tatbestand hervorgekommen, der die Stattgebung der Wiederaufnahmsklage rechtfertigt, so darf die Wiederaufnahmsklage nicht deshalb abgewiesen werden, weil das Parteivorbringen und die Beweislage im Zeitpunkt der Entscheidung über die Wiederaufnahmsklage die Bewilligung der Wiederaufnahme nicht gerechtfertigt hat (als Wiederaufnahmsgrund Unähnlichkeit - erbbiologische Untersuchung geltend gemacht, Vaterschaftsausschluß auf Grund der Blutgruppenunterschung).« Einordnung: Wird die Entscheidung über die Wiederaufnahme in die Entscheidung über das wiederaufgenommene Verfahren aufgenommen, können nur beide gemeinsam angefochten werden (Entscheidung 1953); modelliert in `anfechtungsweise542`.
* § 542, OGH **RS0044650** (`ECLI:AT:OGH0002:1951:RS0044650`, 1Ob530/51; 1951-08-08): »Hat das Gericht entgegen der Vorschrift des § 542 ZPO die Entscheidung über die Zulässigkeit der Wiederaufnahme gesondert ausgefertigt, obwohl es den Beschluß gefaßt hatte, vor Ausfertigung dieser Entscheidung in der Hauptsache zu verhandeln, so sind die Entscheidungen über die Zulässigkeit der Wiederaufnahme und über die Hauptsache getrennt mit Berufung anzufechten.« Einordnung: Wurde die Entscheidung über die Zulässigkeit entgegen § 542 gesondert ausgefertigt, sind beide Entscheidungen getrennt mit Berufung anzufechten (Entscheidung 1951); modelliert in `anfechtungsweise542`.

## Spannungen

### Im Vorprüfungsverfahren ist die Klage schon mangels Glaubhaftmachung der Rechtzeitigkeit zurückzuweisen
**Art:** Ergänzung

**Wortlaut:** § 538 Abs 2 ZPO: „Die Umstände, aus welchen sich die Einhaltung der gesetzlichen Frist ergibt, sind vom Kläger auf Verlangen des Gerichtes glaubhaft zu machen.“ (`NOR12020684`).

**Rechtsprechung:** OGH RS0111662, Entscheidungen von 1999 bis 2026: »Die Wiederaufnahmeklage ist im Vorprüfungsverfahren nicht erst bei erwiesener Verspätung, sondern schon mangels Glaubhaftmachung ihrer Rechtzeitigkeit zurückzuweisen, weil dem Gesetz die Vermutung der Rechtzeitigkeit einer Wiederaufnahmeklage fremd ist.«

**Modell:** Der Wortlaut nennt keine Folge der unterbliebenen Glaubhaftmachung (‚nicht geregelt‘); die Rechtsprechung weist die Klage mangels Glaubhaftmachung zurück. `zurueckweisungMangelsGlaubhaftmachung538` rechnet beide Lesarten (`Lesart538.wortlaut`, `Lesart538.rechtsprechung`); der Satz `glaubhaftmachung538_lesarten` zeigt den Unterschied. Ob der Kläger die Rechtzeitigkeit beweisen oder nur glaubhaft machen muss, ließ OGH RS0044613 offen.

### Nach Einstellung des Strafverfahrens mangels Tatbestands oder Beweises: Wiederaufnahme nach § 530 Abs 1 Z 7?
**Art:** Höchstgericht

**Wortlaut:** § 539 Abs 2 Satz 1 ZPO: „wenn das strafgerichtliche Verfahren aus anderen Gründen als wegen mangelnden Thatbestandes oder wegen Mangels an Beweisen zu einer Verurtheilung nicht geführt hat“ (`NOR12020685`); § 539 Abs 2 Satz 2: „Andernfalls ist die Klage nach Bekanntgabe der Ergebnisse des strafgerichtlichen Verfahrens als unzulässig zurückzuweisen.“

**Rechtsprechung:** OGH RS0044528, Entscheidungen von 1959 bis 2014: »Wurde ein Strafverfahren mangels eines Tatbestandes oder mangels an Beweisen eingestellt, dann kann der Wiederaufnahmsgrund des § 530 Z 2 ZPO zumindest solange nicht geltend gemacht werden, als nicht die Wiederaufnahme des Strafverfahrens erwirkt ist. Auch eine Wiederaufnahme nach § 530 Abs 1 Z 7 ZPO kommt in diesem Fall nicht in Frage.« Dagegen OGH RS0044572, Entscheidungen von 1990 bis 2026 (zu § 534 abgefragt): »Die strafbare Handlung kann, unabhängig von einer Verurteilung, binnen vier Wochen ab dem Zeitpunkt, an dem die Partei sichere Kenntnis von der Straftat (ihrer Beweisbarkeit) erlangt, unter dem Wiederaufnahmsgrund des § 530 Abs 1 Z 7 ZPO geltend gemacht werden. Der Fristenlauf nach § 534 ZPO Abs 2 Z 4 ZPO beginnt erst, wenn die Partei so weit Kenntnis von der strafbaren Handlung und den dafür vorliegenden Beweisen erlangt, dass sie die Wiederaufnahmsklage mit Aussicht auf Erfolg einbringen kann. Ein Verschulden im Sinn des § 530 Abs 2 ZPO ist nur soweit beachtlich, als es die Geltendmachung der Tatsache oder des Beweismittels im Vorprozess verhinderte. Danach ist - für den Beginn der Frist des § 534 Abs 2 Z 4 ZPO - nur die tatsächliche Kenntnis der Partei maßgeblich.«

**Modell:** Beide Rechtssätze stehen zueinander in Spannung: Der erste schließt die Wiederaufnahme nach Z 7 nach einer Einstellung mangels Tatbestands oder Beweises aus, der zweite lässt die strafbare Handlung unabhängig von einer Verurteilung unter Z 7 zu. Das Modell wählt nicht, sondern führt beide Lesarten (`Lesart539.einstellungSperrt`, `Lesart539.unabhaengigVonVerurteilung`) in `wiederaufnahmeZ7NebenStrafbarerHandlung539`; der Satz `z7_539_lesarten` zeigt den Unterschied.

### Der Subsidiarantrag vor der Zurückweisung nach § 539 Abs 2
**Art:** Ergänzung

**Wortlaut:** § 539 Abs 2 Satz 2 ZPO: „Andernfalls ist die Klage nach Bekanntgabe der Ergebnisse des strafgerichtlichen Verfahrens als unzulässig zurückzuweisen.“ (`NOR12020685`).

**Rechtsprechung:** OGH RS0044636, Entscheidungen von 1953 bis 2015: »Erst mit der abschlägigen Erledigung eines gestellten Subsidiarantrages durch die Ratskammer ist die Voraussetzung für eine Zurückweisung der Wiederaufnahmsklage nach § 539 Abs 2 ZPO erfüllt.«

**Modell:** Der Rechtssatz stammt aus 1953 und nennt die Ratskammer; ob er heute gilt, ist nicht geprüft. Das Modell führt die Geltung als Eingabe ‚gilt der Rechtssatz heute noch‘ ohne Voreinstellung (`tagsatzungAnzuberaumen539`, `zurueckweisungAlsUnzulaessig539`); der Satz `subsidiarantrag539_lesarten` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Prüfungsumfang im Verfahren über Grund und Zulässigkeit‘ (§ 541):** OGH RS0044481 (2020) genügt die abstrakte Eignung der neuen Beweismittel, ihr Beweiswert wird erst im Hauptverfahren beurteilt; RS0044560 (2012) lässt dies in der Regel erst nach Beweisaufnahme im Verfahren über Grund und Zulässigkeit entscheiden; RS0044478 (2012) und RS0044678 (2018) verlangen im Fall des § 530 Z 7, dass das Vorbringen als wahr feststeht; RS0044510 (2022) verlangt zusätzlich die Prüfung, ob die Nichtberücksichtigung im Vorprozess die Beweiswürdigung beeinflussen konnte. Der Text des § 541 sagt dazu nichts; ob die Wahrheitsprüfung nach Z 7 auch für die anderen Gründe gilt, sagt keiner der Rechtssätze. Das Modell führt `Lesart541` und die Eingaben.
* **‚Soweit sich der Anfechtungsgrund auswirkt‘ (§ 540 Abs 2, § 541 Abs 2):** Welcher Teil der Hauptsache vom Anfechtungsgrund ‚betroffen‘ ist, bestimmt das Gericht; das Modell nimmt es als Eingabe.
* **‚Ist nur über Grund und Zulässigkeit zu verhandeln‘ (§ 541 Abs 1):** Der Text sagt, dass in allen übrigen Fällen getrennt verhandelt wird, nicht, wie die Trennung nach § 189 behandelt wird; `verbindungMitDerHauptsache540` bildet beide Absätze zusammen ab.
* **‚Verhalten des Richters‘ (§ 537, § 530 Z 4):** Der Richter, wegen dessen Verhalten die Klage angebracht wird, ist ausgeschlossen; OGH RS0044604 verlangt, dass der Sachverhalt vorgebracht wird, sonst gilt § 538. Das Modell nimmt ‚Richter genannt und betroffen‘ als Eingabe.


## Befunde

Das Modul `Wiederaufnahmsverfahren537` bildet §§ 537 bis 542 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Richterausschluss (`richter537_beispiele`, `sinnlose_klage537_unerheblich`):** Der in der Klage genannte und betroffene Richter ist von der Entscheidung ausgeschlossen; jeder andere Fall ist ‚nicht geregelt‘; die Sinnlosigkeit der Klage ändert nichts.
* **Vorprüfung (`vorpruefung538_beispiele`, `glaubhaftmachung538_lesarten`, `schluessigkeit538_beispiele`, `rekursfrist538_beispiele`):** Jeder feststehende Mangel führt zur Zurückweisung; die Rekursfrist von 14 Tagen rechnet nach `Bevollmaechtigte34.tagesfristEnde` (Beispiel: Zustellung am 11. 12. 2026 mit Feiertag).
* **Strafverfahren (`strafverfahren539_abs1_beispiele`, `strafverfahren539_abs2_beispiele`, `subsidiarantrag539_lesarten`, `z7_539_lesarten`):** Die Veranlassung des Strafverfahrens ist `besteht` bei konkretisiertem Vorwurf und schlüssiger Klage; ‚erst nach‘ und ‚nur dann‘ des Abs 2 sind notwendige Bedingungen; die Lesarten zum Subsidiarantrag und zu Z 7 unterscheiden sich im Ergebnis.
* **Verhandlung und Hauptsache (`verbindung540_beispiele`, `neuverhandlung540_beispiele`, `gericht541_beispiele`, `bewilligung541_lesarten`, `bewilligung541_weitere`, `beschluss542_beispiele`, `nichtigkeit542_beispiele`):** Urkunden oder § 531 verbinden die Verhandlung (außer bei Trennung), sonst wird getrennt; die Hauptsache wird nur im betroffenen Teil neu verhandelt; die Rückverweisung setzt Rechtskraft der Bewilligung voraus.


**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). ‚Wenn‘ ist hinreichend formuliert; ‚erst nach‘, ‚nur dann‘ (§ 539 Abs 2) und ‚nach Rechtskraft‘ (§ 540 Abs 3) nennen notwendige Bedingungen: Fehlen sie, ist die Folge `ausgeschlossen`; sind sie erfüllt, folgt daraus allein nichts.
* Die Voraussetzungen sind Wertungen ohne Voreinstellung; ‚dargethan‘ (§ 540 Abs 1: durch beigelegte Urkunden) ist Eingabe, nicht vom Modell gerechnet.
* Die Rechtssätze RS0044482, RS0042169 und RS0001117 stützen sich je auf eine Entscheidung aus den Jahren 1956 bis 1973; ihre Geltung ist als Eingabe `rechtssatzGiltHeute` ohne Voreinstellung geführt.
* Die Frist des Beschlusses nach § 538 Abs 1 (RS0122036) ist die Rekursfrist von 14 Tagen nach `tagesfristEnde`.
* § 541 Abs 1 und § 540 Abs 1 werden gemeinsam in `verbindungMitDerHauptsache540` abgebildet, weil § 541 Abs 1 nur den Gegenfall („in allen übrigen Fällen“) regelt.


## Mutationstest

`tools/mutiere.py` (ohne Musterlagen und Beispiele, `-j 2`, mit `timeout`, Verzeichnis `~/scratch/mut/z15/`) und Handmutanten (je Definition ohne gültigen Werkzeug-Mutanten; `.ausgeschlossen`, `.nichtGeregelt`, `.besteht` zyklisch vertauscht, `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` gegeneinander getauscht, Zahlen und Vergleiche verschoben, Wahrheitswerte vertauscht): 87 Mutanten, 82 gültig, 77 getötet, 5 überlebt, 5 ungültig. Alle 5 Überlebenden sind gleichwertig: Operandentausch in der kommutativen `Wertung.und` und `Wertung.oder` (`zurueckweisungInDerVorpruefung538`, `veranlassungDesStrafverfahrens539`, `verbindungMitDerHauptsache540`, `bewilligungBegruendet541`) und in den Summanden von `tagesfristEnde` (`rekursfristEnde538`).

Sätze ohne brechenden Mutanten: `sinnlose_klage537_unerheblich` (`rfl`-Satz zur Unerheblichkeit einer Eingabe) und `subsidiarantrag539_lesarten` (prüft `tagsatzungAnzuberaumen539` und `zurueckweisungAlsUnzulaessig539`, die keinen gültigen Werkzeug-Mutanten haben). Definitionen ohne gültigen Mutanten (`zurueckweisungWegenUnschluessigkeit538`, `tagsatzungAnzuberaumen539`, `zurueckweisungAlsUnzulaessig539`, `beschraenkungAufZulaessigkeit540`, `bewilligungDurchUrteilsart541`, `begrenzungAufGuenstigeresUrteil540`): 16 Handmutanten, alle gültig und getötet.

## Nicht modelliert

Nicht abgebildet sind die Ausschließungsgründe der Jurisdiktionsnorm (RS0042204), die Besetzung des Gerichts (RS0036532), die Behauptungs- und Beweislast der Klage (RS0044619, RS0041113), die Gründe der Wiederaufnahme nach § 530 (RS0044567, RS0127996, RS0044625) und der genaue Prüfungsumfang im Verfahren über Grund und Zulässigkeit (RS0044510, RS0044560).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 537 bis 542 ZPO, OGH RS0044610, RS0044604, RS0044611, RS0122036, RS0111662, RS0125126, RS0044631, RS0044613, RS0127681, RS0103696, RS0044638, RS0044636, RS0044528, RS0044632, RS0044482, RS0044481, RS0044678, RS0035879, RS0044668, RS0041066, RS0044672, RS0044353, RS0044478, RS0044560, RS0042169, RS0001117, RS0044691, RS0044650 | `sinnlose_klage537_unerheblich`, `richter537_beispiele`, `vorpruefung538_beispiele`, `glaubhaftmachung538_lesarten`, `schluessigkeit538_beispiele`, `rekursfrist538_beispiele`, `strafverfahren539_abs1_beispiele`, `strafverfahren539_abs2_beispiele`, `subsidiarantrag539_lesarten`, `z7_539_lesarten`, `verbindung540_beispiele`, `neuverhandlung540_beispiele`, `gericht541_beispiele`, `bewilligung541_lesarten`, `bewilligung541_weitere`, `beschluss542_beispiele`, `nichtigkeit542_beispiele`

namespace AustrianLawLean.ZPO.Wiederaufnahmsverfahren537

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn notwendigeBedingung kombiniere folgeWenn)

/-! ## Ausschluss des Richters (§ 537) -/

/-- Die Klage, in der ein Richter genannt wird: die Nichtigkeitsklage wegen seiner Beteiligung an der Entscheidung (§ 529 Abs 1 Z 1), die Wiederaufnahmsklage wegen seines Verhaltens (§ 530 Abs 1 Z 4) oder eine andere Klage. -/
inductive Klage537 where
  | nichtigkeitsklageZ1
  | wiederaufnahmsklageZ4
  | andere
  deriving DecidableEq, Repr

/-- **§ 537 Satz 1 bis 3:** Der Richter, wegen dessen Beteiligung an der Entscheidung die Nichtigkeitsklage (§ 529 Z 1) oder wegen dessen Verhalten die Wiederaufnahmsklage nach § 530 Z 4 angebracht wird, ist von der Leitung der Verhandlung sowie von der Entscheidung über die Klage ausgeschlossen: Die Mitwirkung ist `ausgeschlossen` für den Richter, der in der Klage als betroffen genannt ist (OGH RS0044604: der Sachverhalt, der den Grund herstellt, und die Richter müssen genannt sein, sonst gilt § 537 nicht); für jede andere Klage und jeden nicht genannten Richter ‚nicht geregelt‘ (RS0044611: der erkennende Richter des Hauptprozesses ist nicht schlechthin ausgeschlossen). Dass die Klage völlig sinnlos ist, ändert nichts (RS0044610): Der Parameter `_klageSinnlos` hat keine Wirkung (Satz `sinnlose_klage537_unerheblich`).
    * @key p537/t1/satz1
    * @key p537/t1/satz2
    * @key p537/t1/satz3 -/
def mitwirkungDesRichters537 (klage : Klage537) (richterInDerKlageGenanntUndBetroffen : Bool) (_klageSinnlos : Bool) : Ausgang :=
  match klage with
  | .andere => .nichtGeregelt
  | .nichtigkeitsklageZ1 => if richterInDerKlageGenanntUndBetroffen then .ausgeschlossen else .nichtGeregelt
  | .wiederaufnahmsklageZ4 => if richterInDerKlageGenanntUndBetroffen then .ausgeschlossen else .nichtGeregelt

/-! ## Vorprüfung (§ 538) -/

/-- Die Voraussetzungen der Vorprüfung, je als Wertung ohne Voreinstellung: Die Klage ist auf einen der gesetzlichen Anfechtungsgründe (§§ 529 bis 531) gestützt (`ja`: gestützt), die Klage wurde in der gesetzlichen Frist erhoben (`ja`: in Frist), und die Klage ist wegen eines der in § 230 Abs 2 angeführten Gründe unzulässig (`ja`: unzulässig). -/
structure Vorpruefung538 where
  gestuetztAufGesetzlichenAnfechtungsgrund : Wertung
  inGesetzlicherFristErhoben : Wertung
  unzulaessigNachParagraph230Abs2 : Wertung

/-- **§ 538 Abs 1 Satz 1 bis 4:** Das Gericht hat vor der Anberaumung einer Tagsatzung (bei Gerichtshöfen in nicht öffentlicher Sitzung) zu prüfen, ob die Klage auf einen der gesetzlichen Anfechtungsgründe gestützt und in der gesetzlichen Frist erhoben ist; mangelt es an einem Erfordernis oder ist die Klage nach § 230 Abs 2 unzulässig, ist sie durch Beschluss zurückzuweisen: `besteht` (die Zurückweisung ist geboten), wenn ein Mangel feststeht (feststehend schlägt offen); ‚nicht geregelt‘, wenn keiner vorliegt (der Text sagt dann nichts über die weitere Behandlung); `offen`, wenn ein Mangel offen ist und keiner feststeht.
    * @key p538/abs1/satz1
    * @key p538/abs1/satz2
    * @key p538/abs1/satz3
    * @key p538/abs1/satz4 -/
def zurueckweisungInDerVorpruefung538 (v : Vorpruefung538) : Ausgang :=
  folgeWenn
    (Wertung.oder (Wertung.nicht v.gestuetztAufGesetzlichenAnfechtungsgrund)
      (Wertung.oder (Wertung.nicht v.inGesetzlicherFristErhoben) v.unzulaessigNachParagraph230Abs2))

/-- Die Lesart bei der Glaubhaftmachung der Rechtzeitigkeit (§ 538 Abs 2): der Wortlaut allein (eine Pflicht auf Verlangen des Gerichts, die Folge der Unterlassung nennt der Text nicht) oder der Wortlaut mit OGH RS0111662 (schon mangels Glaubhaftmachung der Rechtzeitigkeit ist die Klage zurückzuweisen). -/
inductive Lesart538 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 538 Abs 2:** Die Umstände, aus denen sich die Einhaltung der gesetzlichen Frist ergibt, sind vom Kläger auf Verlangen des Gerichts glaubhaft zu machen: Nach dem Wortlaut ist die Folge einer unterbliebenen Glaubhaftmachung nicht geregelt (‚nicht geregelt‘); nach der Rechtsprechung ist die Klage schon mangels Glaubhaftmachung der Rechtzeitigkeit zurückzuweisen, weil dem Gesetz die Vermutung der Rechtzeitigkeit fremd ist (`besteht`, wenn das Gericht die Glaubhaftmachung verlangt hat und sie fehlt; `offen` bei offener Glaubhaftmachung; ob Beweis oder Glaubhaftmachung nötig ist, ließ RS0044613 offen).
    * @key p538/abs2 -/
def zurueckweisungMangelsGlaubhaftmachung538 (l : Lesart538) (gerichtHatVerlangt : Bool) (glaubhaftGemacht : Wertung) : Ausgang :=
  match l with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => if gerichtHatVerlangt then folgeWenn (Wertung.nicht glaubhaftGemacht) else .nichtGeregelt

/-- Bei der nur abstrakten Prüfung im Vorprüfungsverfahren ist zu beurteilen, ob sich schon aus dem Klagevorbringen ergibt, dass die vorgebrachten Tatsachen, als richtig unterstellt, zu keiner Änderung der Entscheidung führen können (Schlüssigkeitsprüfung, OGH RS0044631): `besteht` (Zurückweisung), wenn die Änderung auch bei Wahrunterstellung nicht möglich ist (`nein`); sonst ‚nicht geregelt‘; `offen` bei offener Wertung.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 538 Abs 1. -/
def zurueckweisungWegenUnschluessigkeit538 (aenderungBeiWahrunterstellungMoeglich : Wertung) : Ausgang :=
  folgeWenn (Wertung.nicht aenderungBeiWahrunterstellungMoeglich)

/-- Gegen den Beschluss nach § 538 Abs 1 auf Zurückweisung im Vorprüfungsverfahren beträgt die Rechtsmittelfrist 14 Tage, mangels eines Ausnahmefalls nach § 521a (OGH RS0122036): das Ende der Frist ab Zustellung (`Bevollmaechtigte34.tagesfristEnde`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 538 Abs 1. War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1 -/
def rekursfristEnde538 (k : Fristkalender) (zustellung : Tag) : Tag :=
  letzterTag (fun a => tagesfristEnde k a 14) zustellung

/-- Wurde die Wiederaufnahmsklage vor dem Eintritt der Streitanhängigkeit zurückgewiesen, ist das Rechtsmittelverfahren einseitig; der Beschluss ist, weil der Ausnahmefall des § 528 Abs 2 Z 2 zweiter Halbsatz vorliegt, nicht jedenfalls unanfechtbar (OGH RS0125126): `besteht` (einseitiges Verfahren), wenn die Zurückweisung vor der Streitanhängigkeit erfolgte; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 538. -/
def einseitigesRechtsmittelverfahren538 (zurueckweisungVorStreitanhaengigkeit : Bool) : Ausgang :=
  if zurueckweisungVorStreitanhaengigkeit then .besteht else .nichtGeregelt

/-! ## Strafbare Handlungen als Wiederaufnahmsgrund (§ 539) -/

/-- **§ 539 Abs 1 Satz 1 und 2:** Wird die Wiederaufnahme wegen einer der in § 530 Abs 1 Z 1 bis 4 angeführten strafbaren Handlungen begehrt, ohne dass ihretwegen bereits eine rechtskräftige Verurteilung stattgefunden hätte, hat das Prozessgericht ohne vorgängige mündliche Verhandlung die Einleitung des strafgerichtlichen Verfahrens zu veranlassen: `besteht` bei Z 1 bis 4 ohne rechtskräftige Verurteilung, wenn der Vorwurf hinreichend konkretisiert und die Klage nicht schon unschlüssig ist (OGH RS0103696, RS0127681); ‚nicht geregelt‘ sonst; `offen` bei offener Wertung. Das Prozessgericht entscheidet nicht selbst, ob eine strafbare Handlung vorliegt (OGH RS0044638); die Klage muss einen strafbaren Tatbestand behaupten, ohne Ziffer nach § 530 (RS0044632).
    * @key p539/abs1/satz1
    * @key p539/abs1/satz2 -/
def veranlassungDesStrafverfahrens539 (begehrtWegenStrafbarerHandlungZ1bis4 : Bool) (rechtskraeftigVerurteilt : Bool)
    (vorwurfKonkretisiert klageSchluessig : Wertung) : Ausgang :=
  if begehrtWegenStrafbarerHandlungZ1bis4 && !rechtskraeftigVerurteilt then
    folgeWenn (Wertung.und vorwurfKonkretisiert klageSchluessig)
  else .nichtGeregelt

/-- **§ 539 Abs 1 Satz 3 erster Halbsatz:** Gegen den Beschluss, mit dem das Prozessgericht die Einleitung des Strafverfahrens veranlasst, ist ein Rechtsmittel nicht zulässig: `ausgeschlossen` für diesen Beschluss; ‚nicht geregelt‘ für jede andere Entscheidung.
    * @key p539/abs1/satz3 -/
def rechtsmittelGegenVeranlassung539 (beschlussNachAbs1 : Bool) : Ausgang :=
  if beschlussNachAbs1 then .ausgeschlossen else .nichtGeregelt

/-- **§ 539 Abs 1 Satz 3 zweiter Halbsatz:** Vor der Beschlussfassung kann das Gericht die Parteien oder eine derselben vernehmen und die ihm sonst wichtig scheinenden Erhebungen einleiten (`besteht`, die Befugnis, vor der Beschlussfassung; ‚nicht geregelt‘ für die Zeit danach).
    * @key p539/abs1/satz3 -/
def vernehmungVorDemBeschluss539 (vorDerBeschlussfassung : Bool) : Ausgang :=
  if vorDerBeschlussfassung then .besteht else .nichtGeregelt

/-- Der Ausgang des Strafverfahrens, soweit § 539 Abs 2 ihn unterscheidet: noch nicht rechtskräftig abgeschlossen, rechtskräftige Verurteilung wegen der geltend gemachten Handlung, keine Verurteilung aus anderen Gründen als mangelnden Tatbestandes oder Mangels an Beweisen, keine Verurteilung mangels Tatbestandes oder Beweises, oder eingestellt mit einem Subsidiarantrag, den das Gericht noch nicht abschlägig erledigt hat (OGH RS0044636). -/
inductive Strafverfahren539 where
  | nochNichtRechtskraeftigAbgeschlossen
  | rechtskraeftigeVerurteilung
  | keineVerurteilungAusAnderenGruenden
  | keineVerurteilungMangelsTatbestandOderBeweis
  | eingestelltSubsidiarantragNochNichtAbschlaegigErledigt
  deriving DecidableEq, Repr

/-- **§ 539 Abs 2 Satz 1:** Die Tagsatzung zur mündlichen Verhandlung über die Wiederaufnahmsklage ist erst nach rechtskräftigem Abschluss des strafgerichtlichen Verfahrens, und zwar nur dann anzuberaumen, wenn es zu einer rechtskräftigen Verurteilung wegen der geltend gemachten Handlung geführt hat oder aus anderen Gründen als mangelnden Tatbestandes oder Mangels an Beweisen zu einer Verurteilung nicht geführt hat: beide Wörter (‚erst nach‘, ‚nur dann‘) nennen notwendige Bedingungen; `ausgeschlossen`, solange das Verfahren nicht rechtskräftig abgeschlossen ist und bei Verurteilung nicht geführt mangels Tatbestandes oder Beweises; bei Verurteilung oder anderen Gründen ‚nicht geregelt‘ (daraus allein folgt die Anberaumung nicht); beim Subsidiarantrag der Rechtssatz RS0044636 (Entscheidungen von 1953 bis 2015, nennt die Ratskammer; Geltung heute nicht geprüft, Eingabe `rechtssatzGiltHeute` ohne Voreinstellung).
    * @key p539/abs2/satz1 -/
def tagsatzungAnzuberaumen539 (s : Strafverfahren539) (rechtssatzGiltHeute : Wertung) : Ausgang :=
  match s with
  | .nochNichtRechtskraeftigAbgeschlossen => .ausgeschlossen
  | .rechtskraeftigeVerurteilung => .nichtGeregelt
  | .keineVerurteilungAusAnderenGruenden => .nichtGeregelt
  | .keineVerurteilungMangelsTatbestandOderBeweis => .ausgeschlossen
  | .eingestelltSubsidiarantragNochNichtAbschlaegigErledigt => ausschlussWenn rechtssatzGiltHeute

/-- **§ 539 Abs 2 Satz 2:** Andernfalls (Verurteilung nicht geführt mangels Tatbestandes oder Beweises) ist die Klage nach der Bekanntgabe der Ergebnisse des Strafverfahrens als unzulässig zurückzuweisen: `besteht` für diesen Ausgang; ‚nicht geregelt‘ bei Verurteilung, anderen Gründen und noch nicht abgeschlossenem Verfahren; für den Subsidiarantrag die Eingabe `rechtssatzGiltHeute` (`nein`/`offen` wie dort).
    * @key p539/abs2/satz2 -/
def zurueckweisungAlsUnzulaessig539 (s : Strafverfahren539) (rechtssatzGiltHeute : Wertung) : Ausgang :=
  match s with
  | .keineVerurteilungMangelsTatbestandOderBeweis => .besteht
  | .eingestelltSubsidiarantragNochNichtAbschlaegigErledigt => ausschlussWenn rechtssatzGiltHeute
  | _ => .nichtGeregelt

/-- **§ 539 Abs 2 Satz 3:** Die Zurückweisung geschieht ohne vorgängige mündliche Verhandlung und bei Gerichtshöfen durch einen in nicht öffentlicher Sitzung gefassten Beschluss: `ausgeschlossen` ist die Verhandlung vor der Zurückweisung; ‚nicht geregelt‘ sonst.
    * @key p539/abs2/satz3 -/
def verhandlungVorZurueckweisung539 (zurueckweisungNachAbs2Satz2 : Bool) : Ausgang :=
  if zurueckweisungNachAbs2Satz2 then .ausgeschlossen else .nichtGeregelt

/-- **§ 539 Abs 2 Satz 4:** Das Strafgericht oder die staatsanwaltschaftliche Behörde hat bei der Bekanntgabe der wegen Nichteinleitung oder Einstellung gefassten Beschlüsse den Grund stets ausdrücklich zu bezeichnen: `besteht`, wenn der Grund bezeichnet ist; sonst ‚nicht geregelt‘ (der Text nennt die Folge der Unterlassung nicht).
    * @key p539/abs2/satz4 -/
def begruendungDerEinstellung539 (grundAusdruecklichBezeichnet : Bool) : Ausgang :=
  if grundAusdruecklichBezeichnet then .besteht else .nichtGeregelt

/-- Die Lesart bei einer strafbaren Handlung, wenn das Strafverfahren mangels Tatbestandes oder Beweises eingestellt wurde: die Einstellung sperrt auch die Wiederaufnahme nach § 530 Abs 1 Z 7 (OGH RS0044528, Entscheidungen von 1959 bis 2014), oder die strafbare Handlung kann unabhängig von einer Verurteilung binnen vier Wochen ab sicherer Kenntnis unter Z 7 geltend gemacht werden (RS0044572, Entscheidungen von 1990 bis 2026; siehe Spannungen). -/
inductive Lesart539 where
  | einstellungSperrt
  | unabhaengigVonVerurteilung
  deriving DecidableEq, Repr

/-- Die Wiederaufnahme wegen einer strafbaren Handlung nach § 530 Abs 1 Z 7: Nach RS0044528 ist sie `ausgeschlossen`, wenn das Strafverfahren mangels Tatbestandes oder Beweises eingestellt wurde (sonst ‚nicht geregelt‘); nach RS0044572 `besteht` sie unabhängig von einer Verurteilung.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 539 und § 530 Abs 1 Z 7. -/
def wiederaufnahmeZ7NebenStrafbarerHandlung539 (l : Lesart539) (eingestelltMangelsTatbestandOderBeweis : Bool) : Ausgang :=
  match l with
  | .einstellungSperrt => if eingestelltMangelsTatbestandOderBeweis then .ausgeschlossen else .nichtGeregelt
  | .unabhaengigVonVerurteilung => .besteht

/-! ## Verhandlung und Entscheidung (§§ 540 bis 542) -/

/-- Wie über Grund und Zulässigkeit der Wiederaufnahme und die Hauptsache verhandelt wird: gemeinsam (verbunden) oder getrennt. -/
inductive Verhandlung540 where
  | verbunden
  | getrennt
  deriving DecidableEq, Repr

/-- **§ 540 Abs 1 Satz 1 bis 4 und § 541 Abs 1:** Ist in den Fällen des § 530 der Wiederaufnahmsgrund durch der Klage beigelegte Urkunden dargetan oder wird die Wiederaufnahme im Sinne des § 531 beantragt, ist die Verhandlung und Entscheidung über Grund und Zulässigkeit der Wiederaufnahme, vorbehaltlich der Befugnis nach § 189, mit der Verhandlung der Hauptsache zu verbinden; in allen übrigen Fällen ist nur über Grund und Zulässigkeit zu verhandeln und durch Urteil zu entscheiden. Die Urkunden-Eingabe ist eine Wertung (‚dargetan‘ ist nicht vom Text gerechnet). Ist die Voraussetzung `ja` und hat das Gericht keine Trennung nach § 189 angeordnet, `verbunden`, sonst `getrennt`; sie ist `offen`, wenn die Voraussetzung `offen` ist.
    * @key p540/abs1/satz1
    * @key p540/abs1/satz2
    * @key p540/abs1/satz3
    * @key p540/abs1/satz4
    * @key p541/abs1 -/
def verbindungMitDerHauptsache540 (grundDurchUrkundenDargetan : Wertung) (wiederaufnahmeNach531 : Bool) (trennungNach189Angeordnet : Bool) :
    Option Verhandlung540 :=
  match Wertung.oder grundDurchUrkundenDargetan (Wertung.ofBool wiederaufnahmeNach531) with
  | .ja => if trennungNach189Angeordnet then some .getrennt else some .verbunden
  | .nein => some .getrennt
  | .offen => if trennungNach189Angeordnet then some .getrennt else none

/-- **§ 540 Abs 2:** Die Hauptsache wird dabei soweit von neuem verhandelt, als sie vom Anfechtungsgrund betroffen ist: `besteht` für den betroffenen Teil, `ausgeschlossen` für den nicht betroffenen Teil (‚soweit‘ begrenzt, OGH RS0120215: bei Teilanfechtung ist nur dieser Teil Streitgegenstand).
    * @key p540/abs2 -/
def neuverhandlungDerHauptsache540 (teilVomAnfechtungsgrundBetroffen : Bool) : Ausgang :=
  if teilVomAnfechtungsgrundBetroffen then .besteht else .ausgeschlossen

/-- **§ 540 Abs 3 Satz 1 erster Teil:** Ist das zuständige höhere Gericht nicht in der Lage, die Hauptsache spruchreif zu machen, hat es sich auf die Entscheidung über die Zulässigkeit der Wiederaufnahme zu beschränken: `besteht` bei `nein`, ‚nicht geregelt‘ bei `ja`, `offen` bei `offen`.
    * @key p540/abs3/satz1 -/
def beschraenkungAufZulaessigkeit540 (hoehereInstanzKannHauptsacheSpruchreifMachen : Wertung) : Ausgang :=
  folgeWenn (Wertung.nicht hoehereInstanzKannHauptsacheSpruchreifMachen)

/-- **§ 540 Abs 3 Satz 1 zweiter Teil und § 541 Abs 3 Satz 1 und 2:** Nach Rechtskraft des die Wiederaufnahme bewilligenden Urteils ist der Rechtsstreit zur Verhandlung der Hauptsache an das Gericht zurückzuverweisen, das in erster Instanz berufen war: `besteht`, wenn die höhere Instanz die Hauptsache nicht spruchreif machen kann und die Bewilligung rechtskräftig ist; `ausgeschlossen` vor der Rechtskraft (‚nach Rechtskraft‘ ist eine notwendige Bedingung); sonst ‚nicht geregelt‘; `offen` bei offener Wertung.
    * @key p540/abs3/satz1
    * @key p541/abs3/satz1
    * @key p541/abs3/satz2 -/
def rueckverweisung540 (hoehereInstanzKannHauptsacheSpruchreifMachen : Wertung) (bewilligungRechtskraeftig : Bool) : Ausgang :=
  if !bewilligungRechtskraeftig then .ausgeschlossen
  else folgeWenn (Wertung.nicht hoehereInstanzKannHauptsacheSpruchreifMachen)

/-- **§ 540 Abs 3 Satz 2:** Von dem erstinstanzlichen Gericht ist sodann die Tagsatzung zur mündlichen Verhandlung der Hauptsache von Amts wegen anzuberaumen und nach den für das Verfahren vor diesem Gericht geltenden Vorschriften durchzuführen: `besteht`, wenn zurückverwiesen wurde; sonst ‚nicht geregelt‘.
    * @key p540/abs3/satz2
    * @key p541/abs3/satz1
    * @key p541/abs3/satz2 -/
def tagsatzungVonAmtswegen540 (zurueckverwiesen : Bool) : Ausgang :=
  if zurueckverwiesen then .besteht else .nichtGeregelt

/-- Das Gericht, bei dem die Hauptsache nach Bewilligung der Wiederaufnahme abzuführen ist (§ 541 Abs 2): das Gericht der Wiederaufnahmsklage oder, wenn dieses die Hauptsache nicht spruchreif machen kann, das Gericht, das in erster Instanz berufen war; `keinAusspruch`, wenn der Text nichts sagt (nicht bewilligt oder Hauptsache nicht betroffen); `offen`, wenn es auf die offene Frage ankommt, ob das Klagegericht die Hauptsache spruchreif machen kann. -/
inductive Hauptsachegericht541 where
  | gerichtDerWiederaufnahmsklage
  | gerichtErsterInstanz
  | keinAusspruch
  | offen
  deriving DecidableEq, Repr

/-- **§ 541 Abs 2:** Wird die Wiederaufnahme bewilligt, ist das Verfahren in der Hauptsache, soweit es vom Anfechtungsgrund betroffen wird, bei dem Gericht, bei dem die Wiederaufnahmsklage eingebracht wurde, oder, wenn dieses nach den für das Verfahren geltenden Bestimmungen nicht in der Lage ist, die Hauptsache spruchreif zu machen, bei dem Gericht abzuführen, das in erster Instanz berufen war: das Gericht der Klage bei `ja`, das Gericht erster Instanz bei `nein`, `offen` bei `offen`; `keinAusspruch`, wenn die Wiederaufnahme nicht bewilligt ist oder die Hauptsache nicht betroffen ist.
    * @key p541/abs2 -/
def gerichtFuerDieHauptsache541 (wiederaufnahmeBewilligt hauptsacheVomAnfechtungsgrundBetroffen : Bool)
    (klagegerichtKannHauptsacheSpruchreifMachen : Wertung) : Hauptsachegericht541 :=
  if wiederaufnahmeBewilligt && hauptsacheVomAnfechtungsgrundBetroffen then
    (match klagegerichtKannHauptsacheSpruchreifMachen with
      | .ja => .gerichtDerWiederaufnahmsklage
      | .nein => .gerichtErsterInstanz
      | .offen => .offen)
  else .keinAusspruch

/-- Die Lesart bei der Prüfung der Wiederaufnahmsgründe im Verfahren über Grund und Zulässigkeit: Es genügt, dass die neuen Beweismittel für sich allein eine andere Entscheidung herbeiführen können; ihr Beweiswert wird erst im Hauptverfahren beurteilt (OGH RS0044481, RS0044560), oder es muss, wie die Rechtsprechung zum Wiederaufnahmsgrund des § 530 Abs 1 Z 7 verlangt, auch feststehen, dass das Vorbringen der Klage selbst wahr ist (RS0044478, RS0044678). Ob das auch für die anderen Gründe gilt, sagt keiner der Rechtssätze (siehe Spannungen). -/
inductive Lesart541 where
  | abstrakteEignungGenuegt
  | wahrheitSchonImVerfahrenUeberZulaessigkeit
  deriving DecidableEq, Repr

/-- Die Wiederaufnahme wird bewilligt (die Bewilligung ist begründet), wenn der Grund vorliegt: nach RS0044481 genügt die abstrakte Eignung der neuen Beweismittel (`besteht` bei `ja`); nach RS0044478 und RS0044678 muss das Vorbringen zusätzlich als wahr feststehen. Beide Eingaben sind Wertungen ohne Voreinstellung.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 541. -/
def bewilligungBegruendet541 (l : Lesart541) (eignungAbstrakt vorbringenWahrFeststeht : Wertung) : Ausgang :=
  match l with
  | .abstrakteEignungGenuegt => folgeWenn eignungAbstrakt
  | .wahrheitSchonImVerfahrenUeberZulaessigkeit => folgeWenn (Wertung.und eignungAbstrakt vorbringenWahrFeststeht)

/-- Sind mehrere Wiederaufnahmsgründe geltend gemacht, genügt für die Bewilligung die Prüfung der gesetzlichen Voraussetzungen (Rechtzeitigkeit, gesetzliche Zulässigkeit) eines von ihnen (OGH RS0044668): `besteht`, wenn ein Grund `ja` ist; ‚nicht geregelt‘, wenn alle `nein` sind; `offen` sonst.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 541. -/
def bewilligungBeiMehrerenGruenden541 (gruende : List Wertung) : Ausgang :=
  folgeWenn (gruende.foldl Wertung.oder .nein)

/-- Der Verfahrensausgang des Vorprozesses, gegen den die Wiederaufnahme begehrt wird, soweit § 541 ihn unterscheidet: ein streitiges Urteil, ein Anerkenntnisurteil oder ein Versäumungsurteil gegen den Beklagten im Wiederaufnahmsverfahren (OGH RS0041066: Die Wiederaufnahme kann weder mit Anerkenntnis noch mit Versäumungsurteil bewilligt werden). -/
inductive Urteilsart541 where
  | streitiges
  | anerkenntnisurteil
  | versaeumungsurteil
  deriving DecidableEq, Repr

/-- Ob die Wiederaufnahme mit dieser Urteilsart im Wiederaufnahmsverfahren bewilligt werden kann: `ausgeschlossen` mit Anerkenntnis oder Versäumungsurteil (der Anspruch ist öffentlich-rechtlicher Natur und der Parteidisposition entrückt), sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 541. -/
def bewilligungDurchUrteilsart541 : Urteilsart541 → Ausgang
  | .streitiges => .nichtGeregelt
  | .anerkenntnisurteil => .ausgeschlossen
  | .versaeumungsurteil => .ausgeschlossen

/-- Bei der Bewilligung der Wiederaufnahme ist die Entscheidung über die Kosten des Wiederaufnahmeverfahrens der Entscheidung in der Hauptsache vorzubehalten (OGH RS0035879): `besteht` (Vorbehalt), wenn die Wiederaufnahme bewilligt wird; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 541. -/
def kostenvorbehaltBeiBewilligung541 (wiederaufnahmeBewilligt : Bool) : Ausgang :=
  if wiederaufnahmeBewilligt then .besteht else .nichtGeregelt

/-- Nach der Bewilligung treten der Vorprozess in den Stand des erstinstanzlichen Verfahrens vor Schluss der Verhandlung zurück, und ergänzendes Vorbringen, auch die Einrede der erst während des Wiederaufnahmsverfahrens eingetretenen Verjährung, ist möglich (OGH RS0044353): `besteht`, wenn bewilligt wurde.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 541. -/
def ergaenzendesVorbringenNachBewilligung541 (wiederaufnahmeBewilligt : Bool) : Ausgang :=
  if wiederaufnahmeBewilligt then .besteht else .nichtGeregelt

/-- Eine Begrenzung des erneuerten Verfahrens in der Richtung, dass ein für den Kläger ungünstigerer Ausspruch als im Vorprozess nicht ergehen kann, ist nicht möglich (OGH RS0044482, nur eine Entscheidung von 1957 zu einem Eheverfahren; Geltung heute nicht geprüft, Eingabe `rechtssatzGiltHeute` ohne Voreinstellung): `ausgeschlossen` ist die Begrenzung auf Günstigeres.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 540. -/
def begrenzungAufGuenstigeresUrteil540 (rechtssatzGiltHeute : Wertung) : Ausgang :=
  ausschlussWenn rechtssatzGiltHeute

/-- **§ 542 Abs 1 Satz 1:** Ist die Verhandlung zur Hauptsache bei dem für die Zulässigkeit zuständigen Gericht abzuführen, kann das Gericht nach der Verkündung der der Wiederaufnahme stattgebenden Entscheidung durch Beschluss anordnen, dass vor der Ausfertigung dieser Entscheidung in der Hauptsache verhandelt werde: `besteht` (Befugnis), wenn die Hauptsache bei demselben Gericht abzuführen ist und die Entscheidung verkündet wurde; sonst ‚nicht geregelt‘.
    * @key p542/abs1/satz1 -/
def anordnungVorAusfertigung542 (hauptsacheBeimGleichenGericht stattgebendeEntscheidungVerkuendet : Bool) : Ausgang :=
  if hauptsacheBeimGleichenGericht && stattgebendeEntscheidungVerkuendet then .besteht else .nichtGeregelt

/-- **§ 542 Abs 1 Satz 2:** Gegen diesen Beschluss ist ein Rechtsmittel nicht zulässig: `ausgeschlossen` für den Beschluss nach Satz 1; sonst ‚nicht geregelt‘.
    * @key p542/abs1/satz2 -/
def rechtsmittelGegenAnordnung542 (beschlussNachSatz1 : Bool) : Ausgang :=
  if beschlussNachSatz1 then .ausgeschlossen else .nichtGeregelt

/-- **§ 542 Abs 2:** Die Entscheidung über die Zulässigkeit der Wiederaufnahme ist in diesem Fall in die Entscheidung über die Hauptsache aufzunehmen: `besteht`, wenn der Beschluss nach Abs 1 gefasst wurde; sonst ‚nicht geregelt‘.
    * @key p542/abs2 -/
def aufnahmeInDieHauptsacheentscheidung542 (beschlussNachAbs1Gefasst : Bool) : Ausgang :=
  if beschlussNachAbs1Gefasst then .besteht else .nichtGeregelt

/-- Wie die Entscheidungen angefochten werden: gemeinsam oder getrennt. -/
inductive Anfechtungsweise542 where
  | gemeinsam
  | getrennt
  deriving DecidableEq, Repr

/-- Die Formen der Entscheidung über die Wiederaufnahme: in die Hauptsacheentscheidung aufgenommen (§ 542 Abs 2: nur gemeinsam anfechtbar, OGH RS0044691), trotz des Beschlusses nach § 542 Abs 1 gesondert ausgefertigt (getrennt, RS0044650) oder unzulässig in einem Urteil über beide Begehren (zwei selbständig anfechtbare Entscheidungen, RS0044672). -/
inductive Entscheidungsform542 where
  | inHauptsacheentscheidungAufgenommen
  | gesondertAusgefertigtTrotzBeschluss
  | unzulaessigInEinemUrteil
  deriving DecidableEq, Repr

/-- Die Anfechtungsweise je Entscheidungsform nach der Rechtsprechung.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 542. -/
def anfechtungsweise542 : Entscheidungsform542 → Anfechtungsweise542
  | .inHauptsacheentscheidungAufgenommen => .gemeinsam
  | .gesondertAusgefertigtTrotzBeschluss => .getrennt
  | .unzulaessigInEinemUrteil => .getrennt

/-- Unterlässt das Gericht die Ausfertigung, ohne einen Beschluss nach § 542 zu fassen, enthält der Urteilsspruch über die Hauptsache nichts über die Bewilligung und fehlt jede schriftliche Begründung, so ist die Entscheidung nichtig (OGH RS0042169, eine Entscheidung von 1973; Geltung heute nicht geprüft, Eingabe `rechtssatzGiltHeute` ohne Voreinstellung): `besteht` (Nichtigkeit), wenn alle vier Umstände zutreffen und der Rechtssatz heute gilt.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 542. -/
def nichtigkeitDerEntscheidung542 (ausfertigungUnterlassen beschlussNach542Fehlt spruchOhneBewilligung begruendungFehlt : Bool)
    (rechtssatzGiltHeute : Wertung) : Ausgang :=
  folgeWenn
    (Wertung.und (Wertung.ofBool (ausfertigungUnterlassen && beschlussNach542Fehlt && spruchOhneBewilligung && begruendungFehlt))
      rechtssatzGiltHeute)

/-- Wurde im Verfahren über die Wiederaufnahmsklage ein Beschluss nach § 542 Abs 1 gefasst, gibt es keine rechtskräftige Beseitigung des Exekutionstitels und daher keine Einstellung des Exekutionsverfahrens (OGH RS0001117, eine Entscheidung von 1956; Geltung heute nicht geprüft, Eingabe `rechtssatzGiltHeute`): `ausgeschlossen` ist die Beseitigung.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 542. -/
def beseitigungDesExekutionstitels542 (beschlussNach542Abs1Gefasst : Bool) (rechtssatzGiltHeute : Wertung) : Ausgang :=
  if beschlussNach542Abs1Gefasst then ausschlussWenn rechtssatzGiltHeute else .nichtGeregelt

/-! ## Sätze -/

theorem sinnlose_klage537_unerheblich (k : Klage537) (r : Bool) :
    mitwirkungDesRichters537 k r true = mitwirkungDesRichters537 k r false := by cases k <;> rfl

theorem richter537_beispiele :
    mitwirkungDesRichters537 .nichtigkeitsklageZ1 true false = .ausgeschlossen ∧
    mitwirkungDesRichters537 .wiederaufnahmsklageZ4 true false = .ausgeschlossen ∧
    mitwirkungDesRichters537 .nichtigkeitsklageZ1 false false = .nichtGeregelt ∧
    mitwirkungDesRichters537 .wiederaufnahmsklageZ4 false false = .nichtGeregelt ∧
    mitwirkungDesRichters537 .andere true false = .nichtGeregelt := by decide

/-- § 538 Abs 1: Jeder einzelne feststehende Mangel führt zur Zurückweisung, auch wenn ein anderes Merkmal offen ist; sind alle Erfordernisse erfüllt, ist nichts geregelt. -/
theorem vorpruefung538_beispiele :
    zurueckweisungInDerVorpruefung538 ⟨.ja, .ja, .nein⟩ = .nichtGeregelt ∧
    zurueckweisungInDerVorpruefung538 ⟨.nein, .ja, .nein⟩ = .besteht ∧
    zurueckweisungInDerVorpruefung538 ⟨.ja, .nein, .nein⟩ = .besteht ∧
    zurueckweisungInDerVorpruefung538 ⟨.ja, .ja, .ja⟩ = .besteht ∧
    zurueckweisungInDerVorpruefung538 ⟨.offen, .nein, .nein⟩ = .besteht ∧
    zurueckweisungInDerVorpruefung538 ⟨.ja, .offen, .nein⟩ = .offen ∧
    zurueckweisungInDerVorpruefung538 ⟨.ja, .ja, .offen⟩ = .offen := by decide

/-- § 538 Abs 2: Der Wortlaut sagt zur Folge nichts; die Rechtsprechung weist mangels Glaubhaftmachung zurück, nur wenn das Gericht die Glaubhaftmachung verlangt hat. -/
theorem glaubhaftmachung538_lesarten :
    zurueckweisungMangelsGlaubhaftmachung538 .wortlaut true .nein = .nichtGeregelt ∧
    zurueckweisungMangelsGlaubhaftmachung538 .rechtsprechung true .nein = .besteht ∧
    zurueckweisungMangelsGlaubhaftmachung538 .rechtsprechung true .ja = .nichtGeregelt ∧
    zurueckweisungMangelsGlaubhaftmachung538 .rechtsprechung true .offen = .offen ∧
    zurueckweisungMangelsGlaubhaftmachung538 .rechtsprechung false .nein = .nichtGeregelt := by decide

theorem schluessigkeit538_beispiele :
    zurueckweisungWegenUnschluessigkeit538 .nein = .besteht ∧ zurueckweisungWegenUnschluessigkeit538 .ja = .nichtGeregelt ∧
    zurueckweisungWegenUnschluessigkeit538 .offen = .offen ∧
    einseitigesRechtsmittelverfahren538 true = .besteht ∧ einseitigesRechtsmittelverfahren538 false = .nichtGeregelt := by decide

/-- Rekursfrist 14 Tage: Zustellung am 27. 11. 2026, Ende am 11. 12. 2026; Zustellung am 11. 12. 2026: Ende am Freitag, 25. 12. 2026, ein Feiertag, also Montag, 28. 12. 2026. -/
theorem rekursfrist538_beispiele :
    rekursfristEnde538 kalender2026 (tagNr 2026 11 27) = tagNr 2026 12 11 ∧
    rekursfristEnde538 kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 := by decide

theorem strafverfahren539_abs1_beispiele :
    veranlassungDesStrafverfahrens539 true false .ja .ja = .besteht ∧
    veranlassungDesStrafverfahrens539 true true .ja .ja = .nichtGeregelt ∧
    veranlassungDesStrafverfahrens539 false false .ja .ja = .nichtGeregelt ∧
    veranlassungDesStrafverfahrens539 true false .nein .ja = .nichtGeregelt ∧
    veranlassungDesStrafverfahrens539 true false .ja .nein = .nichtGeregelt ∧
    veranlassungDesStrafverfahrens539 true false .ja .offen = .offen ∧
    rechtsmittelGegenVeranlassung539 true = .ausgeschlossen ∧ rechtsmittelGegenVeranlassung539 false = .nichtGeregelt ∧
    vernehmungVorDemBeschluss539 true = .besteht ∧ vernehmungVorDemBeschluss539 false = .nichtGeregelt := by decide

/-- § 539 Abs 2: ‚erst nach‘ und ‚nur dann‘ sind notwendige Bedingungen; eine Verurteilung oder andere Gründe lassen die Anberaumung offen (‚nicht geregelt‘), mangelnder Tatbestand oder Beweis oder ein noch nicht abgeschlossenes Verfahren schließen sie aus. -/
theorem strafverfahren539_abs2_beispiele :
    tagsatzungAnzuberaumen539 .nochNichtRechtskraeftigAbgeschlossen .ja = .ausgeschlossen ∧
    tagsatzungAnzuberaumen539 .rechtskraeftigeVerurteilung .ja = .nichtGeregelt ∧
    tagsatzungAnzuberaumen539 .keineVerurteilungAusAnderenGruenden .ja = .nichtGeregelt ∧
    tagsatzungAnzuberaumen539 .keineVerurteilungMangelsTatbestandOderBeweis .ja = .ausgeschlossen ∧
    zurueckweisungAlsUnzulaessig539 .keineVerurteilungMangelsTatbestandOderBeweis .nein = .besteht ∧
    zurueckweisungAlsUnzulaessig539 .rechtskraeftigeVerurteilung .ja = .nichtGeregelt ∧
    zurueckweisungAlsUnzulaessig539 .keineVerurteilungAusAnderenGruenden .ja = .nichtGeregelt ∧
    zurueckweisungAlsUnzulaessig539 .nochNichtRechtskraeftigAbgeschlossen .ja = .nichtGeregelt ∧
    verhandlungVorZurueckweisung539 true = .ausgeschlossen ∧ verhandlungVorZurueckweisung539 false = .nichtGeregelt ∧
    begruendungDerEinstellung539 true = .besteht ∧ begruendungDerEinstellung539 false = .nichtGeregelt := by decide

/-- § 539 Abs 2 und der Subsidiarantrag: Der Rechtssatz zu einem Verfahren mit Ratskammer ist eine Eingabe; die Lesarten unterscheiden sich im Ergebnis. -/
theorem subsidiarantrag539_lesarten :
    tagsatzungAnzuberaumen539 .eingestelltSubsidiarantragNochNichtAbschlaegigErledigt .ja = .ausgeschlossen ∧
    tagsatzungAnzuberaumen539 .eingestelltSubsidiarantragNochNichtAbschlaegigErledigt .nein = .nichtGeregelt ∧
    tagsatzungAnzuberaumen539 .eingestelltSubsidiarantragNochNichtAbschlaegigErledigt .offen = .offen ∧
    zurueckweisungAlsUnzulaessig539 .eingestelltSubsidiarantragNochNichtAbschlaegigErledigt .ja = .ausgeschlossen ∧
    zurueckweisungAlsUnzulaessig539 .eingestelltSubsidiarantragNochNichtAbschlaegigErledigt .nein = .nichtGeregelt := by decide

/-- Die beiden Lesarten bei Einstellung mangels Tatbestandes unterscheiden sich im Ergebnis. -/
theorem z7_539_lesarten :
    wiederaufnahmeZ7NebenStrafbarerHandlung539 .einstellungSperrt true = .ausgeschlossen ∧
    wiederaufnahmeZ7NebenStrafbarerHandlung539 .einstellungSperrt false = .nichtGeregelt ∧
    wiederaufnahmeZ7NebenStrafbarerHandlung539 .unabhaengigVonVerurteilung true = .besteht ∧
    wiederaufnahmeZ7NebenStrafbarerHandlung539 .unabhaengigVonVerurteilung false = .besteht := by decide

/-- § 540 Abs 1 und § 541 Abs 1: Urkunden oder § 531 verbinden die Verhandlung (außer bei Trennung nach § 189), in allen übrigen Fällen wird getrennt verhandelt; bei offenen Urkunden und ohne Trennung ist das offen (`none`). -/
theorem verbindung540_beispiele :
    verbindungMitDerHauptsache540 .ja false false = some .verbunden ∧
    verbindungMitDerHauptsache540 .nein true false = some .verbunden ∧
    verbindungMitDerHauptsache540 .ja false true = some .getrennt ∧
    verbindungMitDerHauptsache540 .nein false false = some .getrennt ∧
    verbindungMitDerHauptsache540 .nein false true = some .getrennt ∧
    verbindungMitDerHauptsache540 .offen false false = none ∧
    verbindungMitDerHauptsache540 .offen false true = some .getrennt ∧
    verbindungMitDerHauptsache540 .offen true false = some .verbunden := by decide

theorem neuverhandlung540_beispiele :
    neuverhandlungDerHauptsache540 true = .besteht ∧ neuverhandlungDerHauptsache540 false = .ausgeschlossen ∧
    beschraenkungAufZulaessigkeit540 .nein = .besteht ∧ beschraenkungAufZulaessigkeit540 .ja = .nichtGeregelt ∧
    beschraenkungAufZulaessigkeit540 .offen = .offen ∧
    rueckverweisung540 .nein true = .besteht ∧ rueckverweisung540 .nein false = .ausgeschlossen ∧
    rueckverweisung540 .ja true = .nichtGeregelt ∧ rueckverweisung540 .offen true = .offen ∧
    tagsatzungVonAmtswegen540 true = .besteht ∧ tagsatzungVonAmtswegen540 false = .nichtGeregelt ∧
    begrenzungAufGuenstigeresUrteil540 .ja = .ausgeschlossen ∧ begrenzungAufGuenstigeresUrteil540 .nein = .nichtGeregelt ∧
    begrenzungAufGuenstigeresUrteil540 .offen = .offen := by decide

theorem gericht541_beispiele :
    gerichtFuerDieHauptsache541 true true .ja = .gerichtDerWiederaufnahmsklage ∧
    gerichtFuerDieHauptsache541 true true .nein = .gerichtErsterInstanz ∧
    gerichtFuerDieHauptsache541 true true .offen = .offen ∧
    gerichtFuerDieHauptsache541 false true .ja = .keinAusspruch ∧
    gerichtFuerDieHauptsache541 true false .ja = .keinAusspruch := by decide

/-- Bewilligung der Wiederaufnahme: Die Lesarten unterscheiden sich, wenn die abstrakte Eignung besteht, aber das Vorbringen nicht als wahr feststeht. -/
theorem bewilligung541_lesarten :
    bewilligungBegruendet541 .abstrakteEignungGenuegt .ja .nein = .besteht ∧
    bewilligungBegruendet541 .wahrheitSchonImVerfahrenUeberZulaessigkeit .ja .nein = .nichtGeregelt ∧
    bewilligungBegruendet541 .wahrheitSchonImVerfahrenUeberZulaessigkeit .ja .ja = .besteht ∧
    bewilligungBegruendet541 .wahrheitSchonImVerfahrenUeberZulaessigkeit .ja .offen = .offen ∧
    bewilligungBegruendet541 .wahrheitSchonImVerfahrenUeberZulaessigkeit .nein .ja = .nichtGeregelt ∧
    bewilligungBegruendet541 .abstrakteEignungGenuegt .nein .ja = .nichtGeregelt ∧
    bewilligungBegruendet541 .abstrakteEignungGenuegt .offen .ja = .offen := by decide

theorem bewilligung541_weitere :
    bewilligungBeiMehrerenGruenden541 [.nein, .ja] = .besteht ∧
    bewilligungBeiMehrerenGruenden541 [.nein, .nein] = .nichtGeregelt ∧
    bewilligungBeiMehrerenGruenden541 [.nein, .offen] = .offen ∧
    bewilligungBeiMehrerenGruenden541 [.offen, .ja] = .besteht ∧
    bewilligungBeiMehrerenGruenden541 [] = .nichtGeregelt ∧
    bewilligungDurchUrteilsart541 .streitiges = .nichtGeregelt ∧
    bewilligungDurchUrteilsart541 .anerkenntnisurteil = .ausgeschlossen ∧
    bewilligungDurchUrteilsart541 .versaeumungsurteil = .ausgeschlossen ∧
    kostenvorbehaltBeiBewilligung541 true = .besteht ∧ kostenvorbehaltBeiBewilligung541 false = .nichtGeregelt ∧
    ergaenzendesVorbringenNachBewilligung541 true = .besteht ∧ ergaenzendesVorbringenNachBewilligung541 false = .nichtGeregelt := by decide

theorem beschluss542_beispiele :
    anordnungVorAusfertigung542 true true = .besteht ∧ anordnungVorAusfertigung542 true false = .nichtGeregelt ∧
    anordnungVorAusfertigung542 false true = .nichtGeregelt ∧
    rechtsmittelGegenAnordnung542 true = .ausgeschlossen ∧ rechtsmittelGegenAnordnung542 false = .nichtGeregelt ∧
    aufnahmeInDieHauptsacheentscheidung542 true = .besteht ∧ aufnahmeInDieHauptsacheentscheidung542 false = .nichtGeregelt ∧
    anfechtungsweise542 .inHauptsacheentscheidungAufgenommen = .gemeinsam ∧
    anfechtungsweise542 .gesondertAusgefertigtTrotzBeschluss = .getrennt ∧
    anfechtungsweise542 .unzulaessigInEinemUrteil = .getrennt := by decide

/-- Die Nichtigkeit nach RS0042169 verlangt alle vier Umstände; jeder einzelne fehlende Umstand genügt zum Ausschluss, die Eingabe zur Geltung schlägt durch. -/
theorem nichtigkeit542_beispiele :
    nichtigkeitDerEntscheidung542 true true true true .ja = .besteht ∧
    nichtigkeitDerEntscheidung542 false true true true .ja = .nichtGeregelt ∧
    nichtigkeitDerEntscheidung542 true false true true .ja = .nichtGeregelt ∧
    nichtigkeitDerEntscheidung542 true true false true .ja = .nichtGeregelt ∧
    nichtigkeitDerEntscheidung542 true true true false .ja = .nichtGeregelt ∧
    nichtigkeitDerEntscheidung542 true true true true .nein = .nichtGeregelt ∧
    nichtigkeitDerEntscheidung542 true true true true .offen = .offen ∧
    beseitigungDesExekutionstitels542 true .ja = .ausgeschlossen ∧ beseitigungDesExekutionstitels542 true .nein = .nichtGeregelt ∧
    beseitigungDesExekutionstitels542 true .offen = .offen ∧ beseitigungDesExekutionstitels542 false .ja = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Wiederaufnahmsverfahren537