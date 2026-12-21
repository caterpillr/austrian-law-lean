import AustrianLawLean.StPO.BeratungGeschworene
import AustrianLawLean.StPO.RechtsmittelGeschworenengericht
import AustrianLawLean.StPO.FragenFestsetzung
import AustrianLawLean.StPO.UnzustaendigkeitAusdehnung
import AustrianLawLean.StPO.Schuldspruch
import AustrianLawLean.StPO.EntscheidungOgh
import AustrianLawLean.StPO.BeweiswuerdigungFreispruch
import AustrianLawLean.StPO.SchwurgerichtshofBesetzung
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft

/-!
# Aussetzung der Entscheidung, Urteil des Schwurgerichtshofs und gemeinsame Beratung (§§ 334 bis 339 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 334 (`NOR12036970`), § 335 (`NOR12036971`), § 336 (`NOR12036972`), § 337 (`NOR12036973`), § 338 (`NOR12036974`), § 339 (`NOR12030661`).

Das Modul rechnet, **was nach dem Wahrspruch geschieht: Aussetzung, Verweisung, Urteil und gemeinsame Entscheidung über die Strafe** (§ 334: die Aussetzung der Entscheidung bei einstimmiger Ansicht des Schwurgerichtshofs, dass sich die Geschworenen geirrt haben, ihre Beschränkung auf einen Angeklagten oder Anklagepunkt, die sinngemäße Geltung des § 264, die Verweisung durch den Obersten Gerichtshof, die wiederholte Verhandlung ohne die früheren Teilnehmer und der Zugrundelegung des übereinstimmenden zweiten Wahrspruchs; § 335: der Wahrspruch als Grundlage des Urteils und die Bindung an die festgestellten Tatsachen; § 336: sofortiger Freispruch bei verneinten Schuldfragen oder bejahten Zusatzfragen; § 337: Freispruch trotz Schuldspruchs der Geschworenen bei ausgeschlossener Verfolgung oder fehlender Strafbarkeit; § 338: die gemeinsame Entscheidung mit den Geschworenen über Strafe, Maßnahmen, privatrechtliche Ansprüche und Kosten; § 339 ist aufgehoben). Die Brücken führen zu `UnzustaendigkeitAusdehnung` (§ 264), `FragenFestsetzung.freispruchGrundOhneFragen` (§ 311 und § 259), `BeratungGeschworene.beratungDerGeschworenenAllein` (§ 325), `SchwurgerichtshofBesetzung.entscheidungGemeinsam` (§ 303) und `EntscheidungOgh.mitaufzuheben` (§ 289). Alle Wertungen und Tatsachen sind Eingaben; die Zahl der Richter und der Geschworenen folgt aus der Besetzung des Schwurgerichts.

Zitate:
* **§ 334 StPO:**
  * § 334 Abs 1 Satz 1: „Ist der Schwurgerichtshof einstimmig der Ansicht, daß sich die Geschworenen bei ihrem Ausspruch in der Hauptsache geirrt haben, so beschließt er – ohne einen darauf abzielenden Antrag zuzulassen –, daß die Entscheidung ausgesetzt und die Sache dem Obersten Gerichtshofe vorgelegt werde.“
  * § 334 Abs 1 Satz 2: „Betrifft der Irrtum der Geschworenen nur den Ausspruch über einen von mehreren Angeklagten oder den Ausspruch über einzelne von mehreren Anklagepunkten und bestehen gegen die gesonderte Verhandlung und Entscheidung keine Bedenken, so hat sich die Aussetzung der Entscheidung auf diesen Angeklagten oder diesen Anklagepunkt zu beschränken und bleibt ohne Einfluß auf die übrigen.“
  * § 334 Abs 1 Satz 3: „Ist die Entscheidung über einen oder mehrere denselben Angeklagten betreffende Anklagepunkte ausgesetzt worden, so sind die Bestimmungen des § 264 dem Sinne nach anzuwenden.“
  * § 334 Abs 2: „Der Oberste Gerichtshof verweist die Sache vor ein anderes Geschworenengericht desselben oder eines anderen Sprengels, wenn aber nur noch über eine strafbare Handlung zu entscheiden ist, die für sich allein nicht vor das Geschworenengericht gehört, an das von ihm zu bezeichnende sachlich zuständige Gericht.“
  * § 334 Abs 3: „Bei der wiederholten Verhandlung darf keiner der Richter den Vorsitz führen und keiner der Geschworenen zugelassen werden, die an der ersten Verhandlung teilgenommen haben.“
  * § 334 Abs 4: „Stimmt der Wahrspruch des zweiten Geschworenengerichtes mit dem des ersten überein, so ist er dem Urteile zugrunde zu legen.“
* **§ 335 StPO:**
  * § 335: „Wird die Entscheidung nicht ausgesetzt, so ist der Wahrspruch der Geschworenen dem Urteile zugrunde zu legen.“
* **§ 336 StPO:**
  * § 336: „Haben die Geschworenen die Schuldfragen verneint oder Zusatzfragen (§ 313) bejaht, so fällt der Schwurgerichtshof sofort ein freisprechendes Urteil.“
* **§ 337 StPO:**
  * § 337: „Ebenso wird der Angeklagte durch Urteil des Schwurgerichtshofes freigesprochen, wenn ihn die Geschworenen zwar schuldig gesprochen haben, der Schwurgerichtshof jedoch der Meinung ist, daß bei Zugrundelegung der Tatsachen, die im Wahrspruche der Geschworenen festgestellt sind, und der rechtlichen Beurteilung, die die Geschworenen der Tat haben angedeihen lassen, die Verfolgung aus Gründen des Prozeßrechtes ausgeschlossen sei (§ 311), oder daß die Tat, die der Angeklagte nach dem Ausspruche der Geschworenen begangen hat, vom Gesetze nicht mit gerichtlicher Strafe bedroht sei.“
* **§ 338 StPO:**
  * § 338: „Ist der Angeklagte schuldig befunden worden und ist er nicht nach § 336 oder § 337 freizusprechen, so entscheidet der Schwurgerichtshof gemeinsam mit den Geschworenen (§ 303) über die zu verhängende Strafe und die etwa anzuwendenden Maßnahmen der Besserung und Sicherung sowie über die privatrechtlichen Ansprüche und die Kosten des Strafverfahrens.“
* **§ 339 StPO:**
  * § 339: „(Aufgehoben; BGBl. Nr. 423/1974, Art. I Z. 98)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 334: 17 Treffer, davon die ersten 10 gespeichert und gelesen (die übrigen 7 nicht gelesen); § 335: 3 Treffer, alle gelesen; § 336: 3 Treffer, alle gelesen; § 337: 7 Treffer, alle gelesen; § 338: 8 Treffer, alle gelesen; § 339: 5 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0097056** (`ECLI:AT:OGH0002:1967:RS0097056`, 12Os171/67; 12Os198/67; 15Ns69/06z; 2006-10-05; zu § 334): »Auch die Zuweisung auf Grund des § 334 Abs 2 StPO an ein Geschwornengericht eines anderen Gerichtshofes erster Instanz bedarf als Delegierung von Gesetzes wegen ebenso wie die Zuweisung nach den §§ 62 und 63 StPO einer Begründung (ergibt sich nur aus der Tatsache, daß der OGH seine Entscheidung begründet hat).« Gerechnet in `verweisungBegruendet`.
* **OGH RS0112718** (`ECLI:AT:OGH0002:1999:RS0112718`, 14Os77/99; 1999-11-09; zu § 334): »Die temporäre Ausscheidung des Verfahrens gegen einen Angeklagten zwecks Vornahme nur in Ansehung eines anderen Angeklagten zulässiger Verlesung von Zeugenprotokollen ist unbedenklich, wenn die Geschworenen ausdrücklich dahin belehrt werden, daß sie die vorgenommenen Verlesungen ausschließlich bei der Urteilsfällung gegen den anderen Angeklagten berücksichtigen dürfen. Die Beachtung dieser Einschränkung durch die Laienrichter ist durch das Instrument der Aussetzung des Wahrspruchs gemäß § 334 Abs 1 StPO oder im Rahmen einer Nichtigkeitsbeschwerde aus § 345 Abs 1 Z 10a StPO überprüfbar.« Gerechnet in `ausscheidungUnbedenklich`.
* **OGH RS0125691** (`ECLI:AT:OGH0002:2010:RS0125691`, 15Os162/09a; 13Os54/10f; 13Os22/18m; 2018-09-12; zu § 334): »Bezugspunkt des Adjektivs „gehörig“ ist grundsätzlich der von der Anklage angerufene Gerichtskörper, im Fall einer vorangegangenen Aussetzung der Entscheidung nach § 334 Abs 1 StPO jener, an den die Sache vom Obersten Gerichtshof gemäß § 334 Abs 2 StPO verwiesen wird. Fragen der örtlichen oder sachlichen Zuständigkeit zu Verhandlung oder Entscheidung gehören nicht hierher (WK-StPO § 281 Rz 111), ebenso wenig aber auch Fragen, die die Rechtmäßigkeit von in einem früheren Rechtsgang gefällten Entscheidungen betreffen.« Gerechnet in `Bezugsgericht` und `bezugsgerichtFuerGehoerigkeit`.
* **OGH RS0125692** (`ECLI:AT:OGH0002:2010:RS0125692`, 15Os162/09a; 2010-02-17; zu § 334): »Der Schwurgerichtshof ist nach dem klaren Wortlaut des § 334 Abs 1 StPO in jedem Fall, in dem er einstimmig der Ansicht ist, dass sich die Geschworenen bei ihrem Ausspruch in der Hauptsache geirrt haben, also auch dann, wenn er aufgrund anderer Würdigung der in der Hauptverhandlung vorgeführten Beweise und der Aussage des Angeklagten zu diesem Ergebnis kommt, nicht nur berechtigt, sondern auch verpflichtet, die Entscheidung - zugunsten oder zum Nachteil des Angeklagten - auszusetzen.« Gerechnet in `aussetzungGeboten`.
* **OGH RS0132217** (`ECLI:AT:OGH0002:2018:RS0132217`, 13Os22/18m; 2018-09-12; zu § 334): »Die Teilaussetzung der Entscheidung hinsichtlich einzelner realkonkurrierender Taten ist nicht in das Urteil aufzunehmen, das über nicht von der Aussetzung betroffene Anklagepunkte ergeht. Sie stellt socherart auch keine Nichterledigung dar.« Gerechnet in `teilaussetzungImUrteil`.
* **OGH RS0101253** (`ECLI:AT:OGH0002:1993:RS0101253`, 14Os187/93; 1993-12-21; zu § 335): »Die "der Entscheidung zugrundeliegende Tat", in Ansehung deren mit Bezug auf den Nichtigkeitsgrund des § 345 Abs 1 Z 12 StPO die Richtigkeit der Gesetzesauslegung zu überprüfen ist, wird durch den Wahrspruch der Geschworenen bestimmt (§ 335 StPO). An die darin getroffenen Tatsachenfeststellungen ist das Rechtsmittelgericht ebenso gebunden wie der Schwurgerichtshof.« Gerechnet in `Gericht335` und `bindungAnTatsachenfeststellungen`.
* **OGH RS0101273** (`ECLI:AT:OGH0002:1995:RS0101273`, 11Os46/95; 13Os121/21z; 2022-04-20; zu § 336): »Auch im Verfahren vor den Geschworenengerichten ist ein Freispruch bei Verneinung eines weiteren, idealkonkurrierenden Delikts nicht zu fällen.« Gerechnet in `freispruchNachParagraph336`.
* **OGH RS0101275** (`ECLI:AT:OGH0002:1992:RS0101275`, 13Os101/91; 1992-02-19; zu § 336): »Die bloße Unterlassung eines (Teilfreispruchs) Freispruchs nach teilweiser Verneinung der Schuldfrage (und ohne daß der verneinte Teil in den Schuldspruch einbezogen wurde) verstößt zwar gegen den § 336 StPO, bedeutet jedoch keinen Mangel des Wahrspruches und bewirkt für sich allein keinen der im Gesetz taxativ aufgezählten Nichtigkeitsgründe.« Gerechnet in `nichtigkeitWegenUnterbliebenemTeilfreispruch`.
* **OGH RS0100552** (`ECLI:AT:OGH0002:1972:RS0100552`, 12Os111/72; 9Os132/85; 1986-06-25; zu § 337): »Der Gerichtshof kann seine von der Anklage abweichende Rechtsansicht regelmäßig nicht schon bei der Stellung der Hauptfrage zur Geltung bringen, sondern ihr nur in Form der Eventualfrage, in der Rechtsbelehrung oder nach dem § 337 StPO im Urteil Ausdruck geben.« Gerechnet in `Ausdruck` und `abweichendeRechtsansichtAusdruecken`.
* **OGH RS0101289** (`ECLI:AT:OGH0002:1972:RS0101289`, 13Os65/72; 11Os78/86; 15Os200/96 (15Os201/96); 14Os116/99; 13Os112/14s; 2014-12-18; zu § 337): »Der Wahrspruch, mit dem die Geschwornen sowohl ihre Überzeugung hinsichtlich des Sinngehaltes der inkriminierten Äußerung des Angeklagten als Drohung mit einer Körperverletzung (Tatfrage!) als auch deren Eignung, der Bedrohten mit Rücksicht auf die Verhältnisse, ihre persönliche Beschaffenheit und die Wichtigkeit des angedrohten Übels gegründete Besorgnisse einzuflößen (Rechtsfrage!), zum Ausdruck gebracht haben, ist in seinem tatsächlichen Gehalt, jedoch ohne Bindung an die rechtliche Wertung durch die Geschwornen (zweiter Fall des § 337 StPO) der - subsumierenden - Entscheidung des Schwurgerichtshofes zugrunde zu legen. Voraussetzung für die (erfolgreiche) Geltendmachung des materiellrechtlichen Nichtigkeitsgrundes der Z 11 lit a des § 345 Abs 1 StPO wäre es in einem solchen Fall, daß ein Vergleich dieser im Wahrspruch festgestellten Tat mit deren im Urteilsspruch erfolgter Unterstellung unter das Strafgesetz einen Rechtsirrtum des Schwurgerichtshofes in materiellrechtlicher Hinsicht ergäbe; denn dann könnte gesagt werden, daß die als erwiesen angenommene Verhaltensweise des Angeklagten vom Schwurgerichtshof rechtsirrig als eine in die Zuständigkeit der Gerichte gehörige strafbare Handlung angesehen wurde (EvBl 1969/298).« Gerechnet in `Lesart337`, `Wahrspruchsteil` und `bindungAnDenWahrspruch`.
* **OGH RS0100932** (`ECLI:AT:OGH0002:1995:RS0100932`, 14Os114/95; 13Os154/95; 1995-11-22; zu § 338): »Über die Möglichkeit einer außerordentlichen Strafmilderung (§ 41 StGB) sind die Laienrichter erst im Rahmen der gemeinsamen Beratung mit dem Schwurgerichtshof über die Strafe zu belehren.« Gerechnet in `belehrungUeberAusserordentlicheMilderung`.
* **OGH RS0101266** (`ECLI:AT:OGH0002:1982:RS0101266`, 10Os187/82; 1982-11-23; zu § 338): »Zur Urteilsfällung auf Grund des Verdikts ist in Ansehung der Schuldfrage (einschließlich der Subsumtion) der Schwurgerichtshof berufen.« Gerechnet in `urteilUeberDieSchuldfrageDurch`.
* **OGH RS0115054** (`ECLI:AT:OGH0002:2001:RS0115054`, 14Os23/01; 13Os20/06z; 14Os61/07p; 11Os111/09x; 15Os163/09y; 12Os68/11h; 12Os32/12s; 13Os67/13x; 12Os130/15g; 14Os59/16g; 15Os10/18m; 12Os45/19p; 12Os122/20p; 14Os143/20s; 14Os112/21h; 11Os40/22z; 12Os80/23s; 15Os103/23w; 12Os124/23m; 12Os8/24d; 12Os144/23b; 14Os90/25d; 14Os10/26s; 12Os17/26f; 13Os31/26x; 13Os44/26h; 2026-05-27; zu § 338): »Trifft das für die Entscheidung über die Einweisung in eine Anstalt für geistig abnorme Rechtsbrecher zuständige Geschworenengericht (§ 338 StPO) keine Feststellungen über die einweisungsrelevanten Tatsachen, erfordert dieser Mangel (§ 345 Abs 1 Z 13 erster und zweiter Fall StPO - vgl WK-StGB - 2 Vorbem zu § 21 RZ 8 f) die amtswegige Kassation des die in Rede stehende Maßnahme betreffenden Ausspruchs und - wegen des untrennbaren Zusammenhangs (§ 289 StPO) - auch die Aufhebung des Strafausspruchs.« Gerechnet in `einweisungsausspruchAmtswegigAufzuheben`.
* **OGH RS0120024** (`ECLI:AT:OGH0002:2005:RS0120024`, 12Os38/05p; 2005-06-02; zu § 338): »Der für die Änderung des anzuwendenden Strafsatzes relevante Umstand, ob der Angeklagte die Tat als Jugendlicher (vgl § 5 JGG) oder vor Vollendung des 21. Lebensjahres (§ 36 StGB) begangen hat, ist kein Gegenstand der Fragestellung an die Geschworenen. Ob die Voraussetzungen für die Änderung des anzuwendenden Strafsatzes durch § 5 Z 2 bis 5 JGG oder § 36 StGB wegen Tatbegehung als Jugendlicher (§ 1 Z2 JGG) oder als junger Erwachsener (§ 46a JGG) vorliegen, ist vielmehr vom Schwurgerichtshof gemeinsam mit den Geschworenen zu entscheiden (§ 338 StPO). Das Ergebnis dieser (von der Fragestellung nicht umfassten) Entscheidung ist daher im Urteil auch zu begründen. Diese begründungspflichtige gemeinsame Entscheidung über die tatsächliche Grundlage der Sanktionsbefugnis des Geschworenengerichtes kann sodann aus der Z 13 ersterFall des § 345 Abs 1 StPO iVm § 281 Abs 1 Z 5 und 5a StPO angefochten werden.« Gerechnet in `Gegenstand338` und `gemeinsameEntscheidung`.
* **OGH RS0098359** (`ECLI:AT:OGH0002:1994:RS0098359`, 13Os3/94; 1994-03-02; zu § 341): »Auch ein geschworenengerichtliches Strafurteil muß gemäß § 260 Z 1 und 2 StPO im Urteilsspruch die Beurteilung der Tat und deren Unterstellung unter das Gesetz wiedergeben.« Gerechnet in `urteilsspruchEnthaeltTatUndUnterstellung`.
* **OGH RS0101247** (`ECLI:AT:OGH0002:1985:RS0101247`, 9Os94/85; 13Os22/18m; 2018-09-12; zu § 341): »Ein vom Schwurgerichtshof gefaßter Beschluß auf Aussetzung der Entscheidung ist unanfechtbar. Die Aussetzung hat sich - sofern es sich nicht um mehrere ideal konkurrierende Delikte oder um eine bestimmte Qualifikation einer Tat handelt - grundsätzlich auf jene (Taten) Tat zu beschränken, bei deren Beurteilung die Geschwornen geirrt haben. Ob Bedenken gegen die durch eine Teilaussetzung bedingte gesonderte Verhandlung und Entscheidung der unrichtig entschiedenen (Taten) Tat bestehen, ist ausschließlich vom Schwurgerichtshof zu prüfen. Dem Obersten Gerichtshof obliegt es gemäß § 334 Abs 2 StPO lediglich, die Sache an ein anderes Gericht zu verweisen, vor dem sie neu zu verhandeln und zu entscheiden ist. Er ist nicht dazu berufen, den Aussetzungsbeschluß auf seine Richtigkeit hin zu überprüfen und müßte auch dann nach § 334 Abs 2 StPO vorgehen, wenn er zur Auffassung gelangte, die Aussetzung sei zu Unrecht erfolgt.« Gerechnet in `aussetzungBeschraenkt` und `aussetzungsbeschlussAnfechtbar`.

Gelesen und nicht übernommen:
* RS0089955 (OGH, zu § 334): In `StPO.FragenFestsetzung` (zu § 310) gerechnet.
* RS0100880 (OGH, zu § 334): Der Rechtssatz gibt nur den Zweck der Niederschrift nach § 331 Abs 3 an (Bewusstmachung der Bindung an das Gesetz, Feststellung der Voraussetzungen für das Moniturverfahren und die Aussetzung); keine Voraussetzung oder Rechtsfolge.
* RS0101245 (OGH, zu § 334): Der Rechtssatz lautet nur „Nichtanwendung begründet keine Nichtigkeit“ und nennt weder die Vorschrift noch den Gegenstand; ohne Bezug auf eine Bestimmung nicht rechenbar.
* RS0101251 (OGH, zu § 334): In `RechtsmittelGeschworenengericht.z7Nichtigkeit345` gerechnet (Z 7 nur bei Frage auf andere Tat als die angeklagte); hier nur als Verweis geführt.
* RS0128877 (OGH, zu § 334): Die Zurückziehung der Anklage nach Aussetzung ist in `StPO.VorbereitungHauptverhandlung.austauschMoeglich` gerechnet (Paket 6); hier nicht doppelt.
* RS0101258 (OGH, zu § 335): Der Rechtssatz sagt nur, eine Abweichung des Schuldspruchs vom Wahrspruch „kann“ materiellrechtliche Nichtigkeit nach Z 11 bis 13 begründen; ohne Voraussetzung nicht rechenbar.
* RS0100442 (OGH, zu § 337): In `StPO.FragenFestsetzung.zustaendigFuerVerfolgungshindernis` gerechnet (zu § 311); hier nur als Verweis geführt.
* RS0100459 (OGH, zu § 337): In `StPO.FragenFestsetzung.zustaendigFuerVerfolgungshindernis` gerechnet (zu § 311); hier nur als Verweis geführt.
* RS0101278 (OGH, zu § 337): Einzelfall (Freispruch nach § 337 bei bloßer Vorbereitungshandlung als festgestelltem Sachverhalt); die Regel selbst rechnet `freispruchNachParagraph337`.
* RS0101282 (OGH, zu § 337): Der Rechtssatz sagt nur, dass Tatsachenfeststellung und rechtliche Beurteilung den Geschworenen obliegen; ohne eigene Rechtsfolge und im Wortlaut des § 337 schon enthalten.
* RS0053749 (OGH, zu § 338): Der Rechtssatz betrifft die Vereinbarkeit der §§ 324 ff mit Art 91 Abs 2 B-VG (Verfassungsrecht, Kompetenzmindestprogramm); eine Voraussetzung oder Rechtsfolge des Verfahrensrechts enthält er nicht.
* RS0059425 (OGH, zu § 338): Der Rechtssatz zum Beratungsprotokoll mit namentlicher Anführung von nur sechs Geschworenen ist in `StPO.ProtokollHauptverhandlungUrteil` als nicht abgebildet geführt (Paket 8).
* RS0091166 (OGH, zu § 339): Rechtsprechung zur früheren Fassung des § 339 (außerordentliche Milderung); § 339 ist aufgehoben (BGBl. Nr. 423/1974, Art. I Z. 98) und der Rechtssatz zu § 265a und den Bestimmungen des Strafgesetzes der früheren Fassung.
* RS0091357 (OGH, zu § 339): Rechtsprechung zur früheren Fassung (§§ 54, 266 StG, §§ 265a und 339 StPO); § 339 ist aufgehoben, der Maßstab der außerordentlichen Milderung steht heute in § 41 StGB.
* RS0098589 (OGH, zu § 339): Rechtsprechung zur früheren Fassung (außerordentliches Milderungsrecht, Hangtäter); § 339 ist aufgehoben, die Strafbemessung ist Wertung des Gerichts und keine Rechnung dieses Moduls.
* RS0098601 (OGH, zu § 339): Rechtsprechung zur früheren Fassung (Raub im Familienverhältnis als Milderungsgrund); § 339 ist aufgehoben, die Gewichtung der Milderungsgründe ist Wertung des Gerichts.
* RS0098609 (OGH, zu § 339): Rechtsprechung zur früheren Fassung (Strafveränderungsrecht des § 55 StG, §§ 265a und 339 StPO); § 339 ist aufgehoben.

## Spannungen

### § 337: rechtliche Beurteilung der Geschworenen nach dem Wortlaut gegen RS0101289
**Art:** Einschränkung

**Wortlaut:** § 337: „und der rechtlichen Beurteilung, die die Geschworenen der Tat haben angedeihen lassen“ (NOR12036973)

**Rechtsprechung:** OGH RS0101289 (`ECLI:AT:OGH0002:1972:RS0101289`), zuletzt 2014-12-18: »ist in seinem tatsächlichen Gehalt, jedoch ohne Bindung an die rechtliche Wertung durch die Geschwornen (zweiter Fall des § 337 StPO) der - subsumierenden - Entscheidung des Schwurgerichtshofes zugrunde zu legen.«

**Modell:** Der Wortlaut bindet den Schwurgerichtshof an die Tatsachen und an die rechtliche Beurteilung der Geschworenen; der Rechtssatz bindet nur an den tatsächlichen Gehalt. Das Modell nimmt die Lesart als Eingabe (`Lesart337`): `bindungAnDenWahrspruch` rechnet die Tatsachen als gebunden in beiden Lesarten, die rechtliche Beurteilung nach dem Wortlaut als gebunden, nach der Rechtsprechung als nicht gebunden (ausgeschlossen).

### § 334 Abs 1: Aussetzung als Pflicht zugunsten und zum Nachteil des Angeklagten (RS0125692)
**Art:** Ergänzung

**Wortlaut:** § 334 Abs 1 Satz 1: „so beschließt er – ohne einen darauf abzielenden Antrag zuzulassen –, daß die Entscheidung ausgesetzt und die Sache dem Obersten Gerichtshofe vorgelegt werde“ (NOR12036970)

**Rechtsprechung:** OGH RS0125692 (`ECLI:AT:OGH0002:2010:RS0125692`), 2010-02-17: »nicht nur berechtigt, sondern auch verpflichtet, die Entscheidung - zugunsten oder zum Nachteil des Angeklagten - auszusetzen«

**Modell:** Der Wortlaut sagt „beschließt er“; der Rechtssatz stellt klar, dass das eine Pflicht ist und die Richtung (zugunsten oder zum Nachteil) keine Rolle spielt. Das Modell rechnet `aussetzungGeboten` mit der Zahl der Richter, die der Ansicht sind (alle drei: besteht); dass die Richtung keine Rolle spielt, ist als Satz über alle Eingaben bewiesen (`aussetzung_gebot_richtungsunabhaengig`).

### § 334 Abs 1 Satz 2: Beschränkung der Aussetzung und Bedenken gegen die gesonderte Verhandlung (RS0101247)
**Art:** Einschränkung

**Wortlaut:** § 334 Abs 1 Satz 2: „und bestehen gegen die gesonderte Verhandlung und Entscheidung keine Bedenken, so hat sich die Aussetzung der Entscheidung auf diesen Angeklagten oder diesen Anklagepunkt zu beschränken“ (NOR12036970)

**Rechtsprechung:** OGH RS0101247 (`ECLI:AT:OGH0002:1985:RS0101247`), zuletzt 2018-09-12: »Ob Bedenken gegen die durch eine Teilaussetzung bedingte gesonderte Verhandlung und Entscheidung der unrichtig entschiedenen (Taten) Tat bestehen, ist ausschließlich vom Schwurgerichtshof zu prüfen.«

**Modell:** Der Wortlaut nennt die Bedenken ohne zu sagen, wer sie prüft, und die Beschränkung auf einen Anklagepunkt ohne Ausnahme; der Rechtssatz nimmt Idealkonkurrenz und Qualifikation aus und weist die Prüfung dem Schwurgerichtshof zu. Das Modell rechnet `aussetzungBeschraenkt` mit der Wertung der Bedenken als Eingabe; die beiden Ausnahmen nehmen den Fall aus der Pflicht zur Beschränkung (nichtGeregelt), sie verbieten die Beschränkung nicht; den Aussetzungsbeschluss selbst rechnet `aussetzungsbeschlussAnfechtbar` als nicht anfechtbar.

### § 336: kein Freispruch bei bloßer Verneinung eines weiteren, idealkonkurrierenden Delikts (RS0101273)
**Art:** Einschränkung

**Wortlaut:** § 336: „Haben die Geschworenen die Schuldfragen verneint oder Zusatzfragen (§ 313) bejaht, so fällt der Schwurgerichtshof sofort ein freisprechendes Urteil“ (NOR12036972)

**Rechtsprechung:** OGH RS0101273 (`ECLI:AT:OGH0002:1995:RS0101273`), zuletzt 2022-04-20: »Auch im Verfahren vor den Geschworenengerichten ist ein Freispruch bei Verneinung eines weiteren, idealkonkurrierenden Delikts nicht zu fällen.«

**Modell:** Der Wortlaut nennt „die Schuldfragen“ ohne Einschränkung; nach dem Rechtssatz ist bei bejahtem Hauptdelikt und verneintem weiterem, ideal konkurrierendem Delikt kein Freispruch zu fällen. Das Modell nimmt die Wertung, ob die Schuldfragen verneint sind, als Eingabe (`freispruchNachParagraph336`); im Fall der Idealkonkurrenz ist sie mit nein einzugeben. Das Unterbleiben eines Teilfreispruchs ist für sich allein kein Nichtigkeitsgrund (RS0101275, `nichtigkeitWegenUnterbliebenemTeilfreispruch`).

### § 338: auch die Änderung des Strafsatzes wegen Alters gemeinsam entschieden (RS0120024)
**Art:** Ergänzung

**Wortlaut:** § 338: „so entscheidet der Schwurgerichtshof gemeinsam mit den Geschworenen (§ 303) über die zu verhängende Strafe und die etwa anzuwendenden Maßnahmen der Besserung und Sicherung sowie über die privatrechtlichen Ansprüche und die Kosten des Strafverfahrens“ (NOR12036974)

**Rechtsprechung:** OGH RS0120024 (`ECLI:AT:OGH0002:2005:RS0120024`), 2005-06-02: »Ob die Voraussetzungen für die Änderung des anzuwendenden Strafsatzes durch § 5 Z 2 bis 5 JGG oder § 36 StGB wegen Tatbegehung als Jugendlicher (§ 1 Z2 JGG) oder als junger Erwachsener (§ 46a JGG) vorliegen, ist vielmehr vom Schwurgerichtshof gemeinsam mit den Geschworenen zu entscheiden (§ 338 StPO).«

**Modell:** Der Wortlaut zählt vier Gegenstände auf; der Rechtssatz fügt die Änderung des Strafsatzes wegen Tatbegehung als Jugendlicher oder junger Erwachsener hinzu. Das Modell zählt über den Aufzählungstyp `Gegenstand338` auch diesen fünften Gegenstand auf; `gemeinsameEntscheidung` rechnet für alle fünf dasselbe (gemeinsam entschieden, ohne Eingabe für den Gegenstand); für keinen der fünf ist die Beratung der Geschworenen allein zulässig (Brücke `gemeinsame_entscheidung_nicht_geschworenenallein_bruecke`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **„Keiner der Richter“ in § 334 Abs 3:** Wörtlich dürfte keiner der Richter den Vorsitz führen; das ist unmöglich, weil dann niemand den Vorsitz führen könnte. Das Modell rechnet das Verbot nur für die Richter, die an der ersten Verhandlung teilgenommen haben (`vorsitzInWiederholterVerhandlung`); das folgt aus dem Zweck der Vorschrift (neue Verhandlung durch andere Personen) und nicht aus einem Rechtssatz.
* **Aussetzung und § 335:** § 335 gilt nach seinem Wortlaut, wenn die Entscheidung nicht ausgesetzt wird; für den späteren Wahrspruch im neuen Rechtsgang gilt § 334 Abs 4 (`zweiterWahrspruchZugrundeZulegen`, `wahrspruchZugrundeZulegen`). Die Bindung des Rechtsmittelgerichts an die Tatsachenfeststellungen des Wahrspruchs (RS0101253) rechnet `bindungAnTatsachenfeststellungen`.
* **§ 334 Abs 2 und „für sich allein“:** Ob die einzige noch zu entscheidende strafbare Handlung „für sich allein nicht vor das Geschworenengericht gehört“, ist eine Tatsache der Eingabe (`verweisungAn`).
* **Bezugspunkt von „gehörig“ nach Aussetzung (RS0125691):** Der Rechtssatz bezieht ‚gehörig‘ (§ 281 Abs 1 Z 1) auf das Gericht, an das der Oberste Gerichtshof nach § 334 Abs 2 verwiesen hat (`bezugsgerichtFuerGehoerigkeit`).

## Befunde

* **Aussetzung (`aussetzung_334_beispiele`):** Pflicht bei einstimmiger Ansicht aller drei Richter, Beschränkung auf einen Anklagepunkt, nicht bei Idealkonkurrenz und Qualifikation; der Aussetzungsbeschluss ist unanfechtbar; die Teilaussetzung steht nicht im Urteil; Vollstreckung und Rechtsmittel nach § 264.
* **Verweisung und wiederholte Verhandlung (`verweisung_334_335_beispiele`):** Verweisung an ein anderes Geschworenengericht oder, wenn nur noch eine nicht geschworenengerichtliche Handlung zu entscheiden ist, an das sachlich zuständige Gericht; Begründung der Zuweisung; kein früherer Teilnehmer als Vorsitzender oder Geschworener; der übereinstimmende zweite Wahrspruch; die Bindung an den Wahrspruch.
* **Freispruch und gemeinsame Entscheidung (`freispruch_urteil_336_338_beispiele`, `freispruch_337_beispiele`, `gemeinsame_beratung_338_beispiele`):** Freispruch bei verneinten Schuldfragen oder bejahten Zusatzfragen, nicht bei bloßer Verneinung eines idealkonkurrierenden Delikts; Freispruch nach § 337 bei ausgeschlossener Verfolgung oder fehlender Strafbarkeit; die fünf Gegenstände der gemeinsamen Entscheidung mit elf Stimmen (sechs gegen fünf); Belehrung über die außerordentliche Milderung erst in der gemeinsamen Beratung; der Einweisungsmangel führt über § 289 auch zur Aufhebung des Strafausspruchs (`einweisungsmangel_bruecke`).

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Die Zahlen folgen aus der Besetzung des Schwurgerichts (drei Richter, acht Geschworene, elf Stimmen bei der gemeinsamen Entscheidung nach § 303). Die Rechtsprechung zu der aufgehobenen Fassung des § 339 ist nicht übernommen; für die außerordentliche Strafmilderung gilt § 41 StGB.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix des Reviews): 47 Mutanten, 45 gültig, 43 getötet, 2 überlebt, 2 ungültig. Beide Überlebenden sind gleichwertig: einer vertauscht in `freispruchNachParagraph336` Operanden von `Wertung.oder`; einer ändert in `urteilsspruchEnthaeltTatUndUnterstellung` die Eingabe ‚Ansprüche geltend gemacht‘, die nur für die Entscheidung über geltend gemachte Ansprüche zählt und bei Tat und strafbarer Handlung nie ausgewertet wird. Sätze ohne brechenden Mutanten: `aussetzung_gebot_richtungsunabhaengig` (∀-Satz über die absichtlich nicht gelesene Eingabe der Richtung; es gibt keinen Mutanten, der sie liest) und `gemeinsame_entscheidung_nicht_geschworenenallein_bruecke` (Satz über eine Funktion eines anderen Moduls und die Zuordnung `alsBeratungsgegenstand`, die keinen gültigen Mutanten hat). Definitionen ohne Killer: `urteilsspruchEnthaeltTatUndUnterstellung` (der einzige gültige Mutant ist gleichwertig; die Verdrahtung ist durch `gemeinsame_beratung_338_beispiele` belegt). Definitionen ohne gültigen Mutanten: `bindungAnTatsachenfeststellungen`, `urteilUeberDieSchuldfrageDurch`, `bindungAnDenWahrspruch`, `abweichendeRechtsansichtAusdruecken`, `alsBeratungsgegenstand`.

## Nicht modelliert

* @nicht-modelliert p339/t1: Anmerkung der Redaktion (§ 339 aufgehoben durch BGBl. Nr. 423/1974, Art. I Z. 98), keine Rechtsnorm.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 334, 335, 336, 337, 338, 339 StPO, OGH RS0097056, RS0112718, RS0125691, RS0125692, RS0132217, RS0101253, RS0101273, RS0101275, RS0100552, RS0101289, RS0100932, RS0101266, RS0115054, RS0120024, RS0098359, RS0101247 | `gemeinsame_entscheidung_nicht_geschworenenallein_bruecke`, `einweisungsmangel_bruecke`, `aussetzung_gebot_richtungsunabhaengig`, `aussetzung_334_beispiele`, `verweisung_334_335_beispiele`, `freispruch_urteil_336_338_beispiele`, `freispruch_337_beispiele`, `gemeinsame_beratung_338_beispiele`

namespace AustrianLawLean.StPO.AussetzungUrteilSchwurgerichtshof

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.BeratungGeschworene (Beratungsgegenstand beratungDerGeschworenenAllein)
open AustrianLawLean.StPO.BeweiswuerdigungFreispruch (freispruchDurchUrteil Ruecktrittszeitpunkt)
open AustrianLawLean.StPO.EntscheidungOgh (Aufhebung mitaufzuheben Mitaufhebung)
open AustrianLawLean.StPO.FragenFestsetzung (FragenOrgan freispruchGrundOhneFragen)
open AustrianLawLean.StPO.Nichtigkeitsgruende (Richtung)
open AustrianLawLean.StPO.RechtsmittelGeschworenengericht (Nichtigkeitsgrund345)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Gerichtsbesetzung)
open AustrianLawLean.StPO.SchwurgerichtshofBesetzung (entscheidungGemeinsam)
open AustrianLawLean.StPO.Schuldspruch (Spruchbestandteil urteilssatzInhaltVorgeschrieben)
open AustrianLawLean.StPO.UnzustaendigkeitAusdehnung (vorbehaltHindertVollstreckung urteileAlsGleichzeitigBehandelt)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 334 Abs 1: Aussetzung der Entscheidung -/

/-- § 334 Abs 1 Satz 1 mit RS0125692: Ist der Schwurgerichtshof einstimmig der Ansicht, dass sich die Geschworenen bei ihrem Ausspruch in der Hauptsache geirrt haben, so beschließt er – ohne einen darauf abzielenden
    Antrag zuzulassen –, dass die Entscheidung ausgesetzt und die Sache dem Obersten Gerichtshof vorgelegt werde. Einstimmig sind alle Richter des Schwurgerichtshofs (so viele, wie die Besetzung hat). Der Schwurgerichtshof ist
    dann in jedem Fall nicht nur berechtigt, sondern verpflichtet, die Entscheidung auszusetzen, zugunsten oder zum Nachteil des Angeklagten (RS0125692): Die Richtung ist unerheblich; die Eingabe ist deshalb nur der Beleg dafür, `aussetzung_gebot_richtungsunabhaengig` zeigt es für alle Eingaben. Sind alle Richter dieser
    Ansicht, besteht die Pflicht (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`; mehr Richter, als die Besetzung hat, sind unmöglich und ebenfalls `nichtGeregelt`).
    * @key p334/abs1/satz1
    * Rechtsprechung zu § 334. -/
def aussetzungGeboten (_richtung : Richtung) (richterDerAnsicht : Nat) : Ausgang :=
  if richterDerAnsicht = Gerichtsbesetzung.schwurgericht.richter then .besteht else .nichtGeregelt

/-- RS0125692: Die Pflicht zur Aussetzung hängt nicht davon ab, ob die Entscheidung zugunsten oder zum Nachteil des Angeklagten auszusetzen ist: Für alle Richtungen und jede Zahl der Richter ist das Ergebnis dasselbe. -/
theorem aussetzung_gebot_richtungsunabhaengig (r s : Richtung) (n : Nat) :
    aussetzungGeboten r n = aussetzungGeboten s n := rfl

/-- § 334 Abs 1 Satz 2 mit RS0101247: Betrifft der Irrtum der Geschworenen nur den Ausspruch über einen von mehreren Angeklagten oder den Ausspruch über einzelne von mehreren Anklagepunkten und bestehen gegen die
    gesonderte Verhandlung und Entscheidung keine Bedenken, so hat sich die Aussetzung auf diesen Angeklagten oder diesen Anklagepunkt zu beschränken und bleibt ohne Einfluss auf die übrigen. Ob Bedenken bestehen, prüft
    ausschließlich der Schwurgerichtshof (RS0101247, daher als Wertung eingegeben). Handelt es sich um mehrere ideal konkurrierende Delikte oder um eine bestimmte Qualifikation einer Tat, gilt die Pflicht zur Beschränkung nicht
    (RS0101247: Ausnahme von der Pflicht, nicht ein Verbot; der Satz sagt dann nichts, `nichtGeregelt`). Betrifft der Irrtum nur einen Teil und bestehen keine Bedenken, ist die Beschränkung geboten (`besteht`); bestehen
    Bedenken, sagt der Satz nichts (`nichtGeregelt`); offene Bedenken bleiben `offen`.
    * @key p334/abs1/satz2
    * Rechtsprechung zu § 334. -/
def aussetzungBeschraenkt (irrtumBetrifftNurEinenTeil idealkonkurrenzOderQualifikation : Bool) (bedenkenGegenGesonderteVerhandlung : Wertung) : Ausgang :=
  if !irrtumBetrifftNurEinenTeil || idealkonkurrenzOderQualifikation then .nichtGeregelt
  else vonWertungHinreichend (Wertung.nicht bedenkenGegenGesonderteVerhandlung)

/-- § 334 Abs 1 Satz 3, zweiter Teil (Brücke zu § 264 Abs 2 Satz 2, `UnzustaendigkeitAusdehnung.urteileAlsGleichzeitigBehandelt`): Ordnet das Gericht den Aufschub der Vollstreckung an, sind beide Urteile hinsichtlich
    der Rechtsmittel so zu behandeln, als wären sie gleichzeitig gefällt worden (dem Sinne nach, bei Aussetzung bei demselben Angeklagten).
    Der erste Teil des Satzes 3 (die Aussetzung hindert die Vollstreckung des Urteils über die übrigen Anklagepunkte nicht, sofern der Angeklagte derselbe ist) ist § 264 Abs 1 dem Sinne nach und wird unmittelbar von
    `UnzustaendigkeitAusdehnung.vorbehaltHindertVollstreckung` gerechnet; das Modul hat dafür keine eigene Rechnung (Beispiele in `aussetzung_334_beispiele`).
    * @key p334/abs1/satz3 -/
def urteileBeiTeilaussetzungAlsGleichzeitig (teilausgesetztBeiDemselbenAngeklagten aufschubAngeordnet : Bool) : Ausgang :=
  if teilausgesetztBeiDemselbenAngeklagten then urteileAlsGleichzeitigBehandelt aufschubAngeordnet false else .nichtGeregelt

/-- Rechtsprechung (RS0101247) zu § 334: Ein vom Schwurgerichtshof gefasster Beschluss auf Aussetzung der Entscheidung ist unanfechtbar; der Oberste Gerichtshof ist nicht berufen, den Aussetzungsbeschluss auf seine
    Richtigkeit zu überprüfen, und müsste auch dann nach Abs 2 vorgehen (die Sache an ein anderes Gericht verweisen), wenn er die Aussetzung für zu Unrecht erfolgt hielte: Gegen einen Aussetzungsbeschluss ist die
    Anfechtung und seine Überprüfung `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 334. -/
def aussetzungsbeschlussAnfechtbar (beschlussNachParagraph334Abs1 : Bool) : Ausgang :=
  if beschlussNachParagraph334Abs1 then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0132217) zu § 334: Die Teilaussetzung der Entscheidung hinsichtlich einzelner realkonkurrierender Taten ist nicht in das Urteil aufzunehmen, das über nicht von der Aussetzung betroffene
    Anklagepunkte ergeht, und stellt auch keine Nichterledigung dar: Die Aufnahme in das Urteil ist `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 334. -/
def teilaussetzungImUrteil (teilaussetzungRealkonkurrierenderTaten : Bool) : Ausgang :=
  if teilaussetzungRealkonkurrierenderTaten then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0112718) zu § 334: Die temporäre Ausscheidung des Verfahrens gegen einen Angeklagten zwecks Vornahme nur in Ansehung eines anderen Angeklagten zulässiger Verlesung von Zeugenprotokollen ist
    unbedenklich, wenn die Geschworenen ausdrücklich dahin belehrt werden, dass sie die vorgenommenen Verlesungen ausschließlich bei der Urteilsfällung gegen den anderen Angeklagten berücksichtigen dürfen (hinreichende
    Bedingung: `besteht`, sonst `nichtGeregelt`).
    * Rechtsprechung zu § 334. -/
def ausscheidungUnbedenklich (geschworeneAusdruecklichDahinBelehrt : Bool) : Ausgang :=
  hinreichend geschworeneAusdruecklichDahinBelehrt

/-! ## § 334 Abs 2 bis 4: Verweisung und wiederholte Verhandlung -/

/-- Das Gericht, an das der Oberste Gerichtshof nach § 334 Abs 2 verweist. -/
inductive Verweisungsziel where
  /-- Ein anderes Geschworenengericht desselben oder eines anderen Sprengels. -/
  | anderesGeschworenengericht
  /-- Das vom Obersten Gerichtshof zu bezeichnende sachlich zuständige Gericht. -/
  | sachlichZustaendigesGericht
  deriving DecidableEq, Repr

/-- § 334 Abs 2: Der Oberste Gerichtshof verweist die Sache vor ein anderes Geschworenengericht desselben oder eines anderen Sprengels, wenn aber nur noch über eine strafbare Handlung zu entscheiden ist, die für sich
    allein nicht vor das Geschworenengericht gehört, an das von ihm zu bezeichnende sachlich zuständige Gericht. Ob die Verweisung an dieses Gericht geht, hängt an beiden Voraussetzungen (nur noch eine strafbare Handlung
    ist zu entscheiden und sie gehört für sich allein nicht vor das Geschworenengericht); sonst an ein anderes Geschworenengericht.
    * @key p334/abs2 -/
def verweisungAn (nurNochEineStrafbareHandlungZuEntscheiden handlungGehoertFuerSichAlleinVorDasGeschworenengericht : Bool) : Verweisungsziel :=
  if nurNochEineStrafbareHandlungZuEntscheiden && !handlungGehoertFuerSichAlleinVorDasGeschworenengericht then .sachlichZustaendigesGericht else .anderesGeschworenengericht

/-- Rechtsprechung (RS0097056) zu § 334 Abs 2: Die Zuweisung nach Abs 2 an ein Geschworenengericht eines anderen Gerichtshofs erster Instanz bedarf als Delegierung von Gesetzes wegen ebenso wie die Zuweisung
    nach §§ 62 und 63 einer Begründung (RS0097056): Ist die Verweisung begründet, ist die Vorschrift erfüllt (`besteht`), sonst nicht (`ausgeschlossen`).
    * Rechtsprechung zu § 334. -/
def verweisungBegruendet (begruendet : Bool) : Ausgang :=
  if begruendet then .besteht else .ausgeschlossen

/-- Der Gerichtskörper, auf den sich ‚gehörig‘ (§ 281 Abs 1 Z 1) bezieht (RS0125691). -/
inductive Bezugsgericht where
  /-- Der von der Anklage angerufene Gerichtskörper. -/
  | angerufenesGericht
  /-- Das Gericht, an das der Oberste Gerichtshof nach Abs 2 verwiesen hat. -/
  | verwiesenesGericht
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0125691) zu § 334: Bezugspunkt des Adjektivs ‚gehörig‘ ist grundsätzlich der von der Anklage angerufene Gerichtskörper, im Fall einer vorangegangenen Aussetzung der Entscheidung jener, an den die
    Sache vom Obersten Gerichtshof nach Abs 2 verwiesen wird.
    * Rechtsprechung zu § 334. -/
def bezugsgerichtFuerGehoerigkeit (nachAussetzungUndVerweisung : Bool) : Bezugsgericht :=
  if nachAussetzungUndVerweisung then .verwiesenesGericht else .angerufenesGericht

/-- § 334 Abs 3: Bei der wiederholten Verhandlung darf keiner der Richter den Vorsitz führen und keiner der Geschworenen zugelassen werden, die an der ersten Verhandlung teilgenommen haben. Wer an der ersten
    Verhandlung teilgenommen hat, darf nicht den Vorsitz führen (`ausgeschlossen`); für die anderen sagt der Satz nichts (`nichtGeregelt`). Dass das Verbot nur die Richter trifft, die an der ersten Verhandlung teilgenommen
    haben, folgt aus dem Zweck (sonst könnte niemand den Vorsitz führen; siehe Spannungen).
    * @key p334/abs3 -/
def vorsitzInWiederholterVerhandlung (richterNahmAnErsterVerhandlungTeil : Bool) : Ausgang :=
  if richterNahmAnErsterVerhandlungTeil then .ausgeschlossen else .nichtGeregelt

/-- § 334 Abs 3, zweiter Teil: Bei der wiederholten Verhandlung darf keiner der Geschworenen zugelassen werden, die an der ersten Verhandlung teilgenommen haben: Wer teilgenommen hat, ist `ausgeschlossen`; sonst
    sagt der Satz nichts (`nichtGeregelt`).
    * @key p334/abs3 -/
def geschworenerInWiederholterVerhandlung (geschworenerNahmAnErsterVerhandlungTeil : Bool) : Ausgang :=
  if geschworenerNahmAnErsterVerhandlungTeil then .ausgeschlossen else .nichtGeregelt

/-- § 334 Abs 4: Stimmt der Wahrspruch des zweiten Geschworenengerichts mit dem des ersten überein, so ist er dem Urteil zugrunde zu legen: Bei Übereinstimmung besteht die Pflicht (`besteht`); sonst sagt der Satz
    nichts (`nichtGeregelt`).
    * @key p334/abs4 -/
def zweiterWahrspruchZugrundeZulegen (stimmtMitDemErstenUeberein : Bool) : Ausgang :=
  hinreichend stimmtMitDemErstenUeberein

/-! ## §§ 335 bis 337: Der Wahrspruch als Grundlage des Urteils -/

/-- § 335: Wird die Entscheidung nicht ausgesetzt, so ist der Wahrspruch der Geschworenen dem Urteil zugrunde zu legen: Ohne Aussetzung besteht die Pflicht (`besteht`); bei Aussetzung sagt § 335 nichts
    (`nichtGeregelt`; dort gelten §§ 334 Abs 4 und 335 für den späteren Wahrspruch).
    * @key p335/t1 -/
def wahrspruchZugrundeZulegen (entscheidungAusgesetzt : Bool) : Ausgang :=
  if entscheidungAusgesetzt then .nichtGeregelt else .besteht

/-- Wer an die im Wahrspruch festgestellten Tatsachen gebunden ist (RS0101253). -/
inductive Gericht335 where
  /-- Der Schwurgerichtshof. -/
  | schwurgerichtshof
  /-- Das Rechtsmittelgericht. -/
  | rechtsmittelgericht
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0101253) zu § 335: Die der Entscheidung zugrunde liegende Tat wird durch den Wahrspruch der Geschworenen bestimmt (§ 335); an die darin getroffenen Tatsachenfeststellungen ist das
    Rechtsmittelgericht ebenso gebunden wie der Schwurgerichtshof: Beide sind gebunden (`besteht`).
    * Rechtsprechung zu § 335. -/
def bindungAnTatsachenfeststellungen : Gericht335 → Ausgang
  | .schwurgerichtshof | .rechtsmittelgericht => .besteht

/-- Rechtsprechung (RS0101266) zu §§ 335 bis 337: Zur Urteilsfällung auf Grund des Verdikts ist in Ansehung der Schuldfrage (einschließlich der Subsumtion) der Schwurgerichtshof berufen: Der Schwurgerichtshof ist
    berufen (`besteht`); die Geschworenenbank ist es nicht (`ausgeschlossen`); der Vorsitzende allein bleibt ungeregelt (`nichtGeregelt`).
    * Rechtsprechung zu § 335. -/
def urteilUeberDieSchuldfrageDurch (o : FragenOrgan) : Ausgang :=
  match o with
  | .schwurgerichtshof => .besteht
  | .geschworenenbank => .ausgeschlossen
  | .vorsitzender => .nichtGeregelt

/-- § 336: Haben die Geschworenen die Schuldfragen verneint oder Zusatzfragen (§ 313) bejaht, so fällt der Schwurgerichtshof sofort ein freisprechendes Urteil. Jeder der beiden Anlässe genügt (`besteht`, offen bleibt
    `offen`, sonst `nichtGeregelt`). Mit RS0101273 ist bei bloßer Verneinung eines weiteren, ideal konkurrierenden Delikts bei bejahtem Hauptdelikt kein Freispruch zu fällen: Die Schuldfragen sind dann nicht
    verneint (die Wertung der Eingabe ist dann `nein`; der Fall ist mit dem Wert der Eingabe zu fassen).
    * @key p336/t1
    * Rechtsprechung zu § 336. -/
def freispruchNachParagraph336 (schuldfragenVerneint zusatzfragenBejaht : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder schuldfragenVerneint zusatzfragenBejaht)

/-- Rechtsprechung (RS0101275) zu § 336: Die bloße Unterlassung eines (Teil-)Freispruchs nach teilweiser Verneinung der Schuldfrage (und ohne dass der verneinte Teil in den Schuldspruch einbezogen wurde) verstößt zwar
    gegen § 336, bedeutet jedoch keinen Mangel des Wahrspruchs und bewirkt für sich allein keinen der taxativ aufgezählten Nichtigkeitsgründe: Beim Unterbleiben des Teilfreispruchs ist die Nichtigkeit aus diesem Grund
    allein `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 336. -/
def nichtigkeitWegenUnterbliebenemTeilfreispruch (teilfreispruchUnterblieben : Bool) : Ausgang :=
  if teilfreispruchUnterblieben then .ausgeschlossen else .nichtGeregelt

/-- Wie weit die Geschworenen an die rechtliche Beurteilung im Wahrspruch den Schwurgerichtshof binden (§ 337 zweiter Fall): nach dem Wortlaut („der rechtlichen Beurteilung, die die Geschworenen der Tat haben
    angedeihen lassen“) oder nach der Rechtsprechung (RS0101289). -/
inductive Lesart337 where
  /-- Der Wortlaut des Gesetzes. -/
  | wortlaut
  /-- RS0101289: Zugrunde zu legen ist der tatsächliche Gehalt ohne Bindung an die rechtliche Wertung. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Teile des Wahrspruchs, für die sich die Bindung des Schwurgerichtshofs fragt. -/
inductive Wahrspruchsteil where
  /-- Die festgestellten Tatsachen. -/
  | tatsachen
  /-- Die rechtliche Beurteilung der Geschworenen. -/
  | rechtlicheBeurteilung
  deriving DecidableEq, Repr

/-- § 337 Satz 1 und RS0101289: Bei Zugrundelegung der im Wahrspruch festgestellten Tatsachen und der rechtlichen Beurteilung, die die Geschworenen der Tat haben angedeihen lassen, prüft der Schwurgerichtshof, ob die
    Verfolgung ausgeschlossen ist oder die Tat nicht mit Strafe bedroht ist. Die Tatsachen binden in beiden Lesarten (`besteht`); die rechtliche Beurteilung nach dem Wortlaut (`besteht`), nach RS0101289 nicht
    (`ausgeschlossen`: der tatsächliche Gehalt ist ohne Bindung an die rechtliche Wertung zugrunde zu legen).
    * @key p337/t1
    * Rechtsprechung zu § 337. -/
def bindungAnDenWahrspruch (l : Lesart337) (t : Wahrspruchsteil) : Ausgang :=
  match l, t with
  | _, .tatsachen => .besteht
  | .wortlaut, .rechtlicheBeurteilung => .besteht
  | .rechtsprechung, .rechtlicheBeurteilung => .ausgeschlossen

/-- § 337 (Brücke zu § 311 und § 259, `FragenFestsetzung.freispruchGrundOhneFragen`): Ebenso wird der Angeklagte durch Urteil des Schwurgerichtshofs freigesprochen, wenn ihn die Geschworenen zwar schuldig gesprochen
    haben, der Schwurgerichtshof jedoch der Meinung ist, dass bei Zugrundelegung der Tatsachen und der rechtlichen Beurteilung die Verfolgung aus Gründen des Prozessrechts ausgeschlossen sei (§ 311) oder dass die Tat vom
    Gesetz nicht mit gerichtlicher Strafe bedroht sei. Die Gründe des Prozessrechts sind die des § 311 Abs 1 (Z 1 und Z 2 des § 259 und andere Gründe des Prozessrechts, Rechnung `freispruchGrundOhneFragen`); jeder der
    beiden Gründe genügt (`besteht`; offen bleibt `offen`). Ohne Schuldspruch der Geschworenen sagt § 337 nichts (`nichtGeregelt`).
    * @key p337/t1 -/
def freispruchNachParagraph337 (schuldgesprochen : Bool) (ohneAntragEingeleitet gegenDenWillenFortgesetzt : Wertung) (zeitpunkt : Ruecktrittszeitpunkt) (ruecktritt : Ausgang)
    (verfolgungAusAnderenProzessrechtsgruendenAusgeschlossen tatNichtMitStrafeBedroht : Wertung) : Ausgang :=
  if !schuldgesprochen then .nichtGeregelt
  else
    freispruchDurchUrteil
      (freispruchGrundOhneFragen ohneAntragEingeleitet gegenDenWillenFortgesetzt zeitpunkt ruecktritt verfolgungAusAnderenProzessrechtsgruendenAusgeschlossen)
      (vonWertungHinreichend tatNichtMitStrafeBedroht) .nichtGeregelt

/-- Die Stelle, an der der Schwurgerichtshof eine von der Anklage abweichende Rechtsansicht zum Ausdruck bringen kann (RS0100552). -/
inductive Ausdruck where
  /-- Bei der Stellung der Hauptfrage. -/
  | hauptfrage
  /-- In Form einer Eventualfrage. -/
  | eventualfrage
  /-- In der Rechtsbelehrung. -/
  | rechtsbelehrung
  /-- Im Urteil nach § 337. -/
  | urteilNach337
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0100552) zu § 337: Der Gerichtshof kann seine von der Anklage abweichende Rechtsansicht regelmäßig nicht schon bei der Stellung der Hauptfrage zur Geltung bringen, sondern ihr nur in Form der
    Eventualfrage, in der Rechtsbelehrung oder nach § 337 im Urteil Ausdruck geben: Die drei genannten Stellen sind möglich (`besteht`); bei der Hauptfrage sagt der Rechtssatz nur ‚regelmäßig nicht‘ und nennt keine
    Ausnahme (`nichtGeregelt`).
    * Rechtsprechung zu § 337. -/
def abweichendeRechtsansichtAusdruecken : Ausdruck → Ausgang
  | .eventualfrage | .rechtsbelehrung | .urteilNach337 => .besteht
  | .hauptfrage => .nichtGeregelt

/-! ## § 338: Gemeinsame Beratung über die Strafe -/

/-- Die Gegenstände der gemeinsamen Entscheidung des Schwurgerichtshofs mit den Geschworenen (§ 338 und RS0120024). -/
inductive Gegenstand338 where
  /-- Die zu verhängende Strafe. -/
  | strafe
  /-- Die etwa anzuwendenden Maßnahmen der Besserung und Sicherung. -/
  | massnahmenDerBesserungUndSicherung
  /-- Die privatrechtlichen Ansprüche. -/
  | privatrechtlicheAnsprueche
  /-- Die Kosten des Strafverfahrens. -/
  | kosten
  /-- Die Änderung des Strafsatzes wegen Tatbegehung als Jugendlicher oder junger Erwachsener (RS0120024). -/
  | strafsatzaenderungWegenAlter
  deriving DecidableEq, Repr

/-- § 338 mit RS0120024: Ist der Angeklagte schuldig befunden worden und ist er nicht nach § 336 oder § 337 freizusprechen, so entscheidet der Schwurgerichtshof gemeinsam mit den Geschworenen (§ 303) über die zu
    verhängende Strafe und die etwa anzuwendenden Maßnahmen der Besserung und Sicherung sowie über die privatrechtlichen Ansprüche und die Kosten; nach RS0120024 auch über die Änderung des Strafsatzes wegen
    Tatbegehung als Jugendlicher oder junger Erwachsener. Bei Schuldspruch ohne Freispruch nach § 336 oder § 337 entscheiden alle gemeinsam über die Gegenstände (`besteht`); sonst sagt § 338 nichts (`nichtGeregelt`). Die Rechnung ist für alle fünf Gegenstände (`Gegenstand338`) dieselbe, auch für die nach RS0120024 hinzugefügte Änderung des Strafsatzes; deshalb hat sie keine Eingabe für den Gegenstand (die Brücke `gemeinsame_entscheidung_nicht_geschworenenallein_bruecke` rechnet über alle fünf).
    * @key p338/t1
    * Rechtsprechung zu § 338. -/
def gemeinsameEntscheidung (schuldigBefunden freispruchNach336Oder337 : Bool) : Ausgang :=
  if schuldigBefunden && !freispruchNach336Oder337 then .besteht else .nichtGeregelt

/-- Die Entsprechung der Gegenstände des § 338 zu den Gegenständen der Beratung der Geschworenen allein (Brücke zu § 325, `BeratungGeschworene.beratungDerGeschworenenAllein`). -/
def alsBeratungsgegenstand : Gegenstand338 → Beratungsgegenstand
  | .strafe | .massnahmenDerBesserungUndSicherung | .strafsatzaenderungWegenAlter => .strafeUndMassnahmen
  | .privatrechtlicheAnsprueche | .kosten => .privatrechtlicheAnsprueche

/-- Brücke zu § 325 (`BeratungGeschworene.beratungDerGeschworenenAllein`): Was nach § 338 gemeinsam mit dem Schwurgerichtshof entschieden wird, gehört nicht zur Beratung der Geschworenen allein (§ 325 Abs 1 Satz 4
    und 5): für jeden Gegenstand des § 338 ist die Beratung der Geschworenen allein `ausgeschlossen`. -/
theorem gemeinsame_entscheidung_nicht_geschworenenallein_bruecke :
    ∀ g : Gegenstand338, beratungDerGeschworenenAllein (alsBeratungsgegenstand g) = .ausgeschlossen := by
  intro g
  cases g <;> decide

/-- Rechtsprechung (RS0100932) zu § 338: Über die Möglichkeit einer außerordentlichen Strafmilderung (§ 41 StGB) sind die Laienrichter erst im Rahmen der gemeinsamen Beratung mit dem Schwurgerichtshof über die Strafe zu
    belehren: In der gemeinsamen Beratung ist die Belehrung zu erteilen (`besteht`), vorher in der Beratung der Geschworenen allein nicht (`ausgeschlossen`).
    * Rechtsprechung zu § 338. -/
def belehrungUeberAusserordentlicheMilderung (inDerGemeinsamenBeratung : Bool) : Ausgang :=
  if inDerGemeinsamenBeratung then .besteht else .ausgeschlossen

/-- Rechtsprechung (RS0115054) zu § 338 (Brücke zu § 289, `EntscheidungOgh.mitaufzuheben`): Trifft das für die Entscheidung über die Einweisung in eine Anstalt für geistig abnorme Rechtsbrecher zuständige
    Geschworenengericht keine Feststellungen über die einweisungsrelevanten Tatsachen, erfordert dieser Mangel die amtswegige Kassation des Ausspruchs über die Maßnahme (`besteht`; Z 13) und wegen des untrennbaren
    Zusammenhangs (§ 289) auch die Aufhebung des Strafausspruchs (siehe den Satz `einweisungsmangel_bruecke`); fehlt der Mangel, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 338. -/
def einweisungsausspruchAmtswegigAufzuheben (feststellungenZuEinweisungsrelevantenTatsachenFehlen : Bool) : Ausgang :=
  hinreichend feststellungenZuEinweisungsrelevantenTatsachenFehlen

/-- Brücke zu § 289 (`EntscheidungOgh.mitaufzuheben`): Wird die Anstaltsunterbringung aufgehoben (RS0115054), ist der übrige Strafausspruch mitaufzuheben. -/
theorem einweisungsmangel_bruecke :
    mitaufzuheben ⟨false, false, true, false⟩ .uebrigerStrafausspruch = .besteht ∧ einweisungsausspruchAmtswegigAufzuheben true = .besteht ∧
    einweisungsausspruchAmtswegigAufzuheben false = .nichtGeregelt := by
  decide

/-- Rechtsprechung (RS0098359) zu § 338 (Brücke zu § 260 Abs 1 Z 1 und 2, `Schuldspruch.urteilssatzInhaltVorgeschrieben`): Auch ein geschworenengerichtliches Strafurteil muss nach § 260 Z 1 und 2 im Urteilsspruch
    die Beurteilung der Tat und deren Unterstellung unter das Gesetz wiedergeben: Der Urteilsspruch muss die Tat (Z 1) und die strafbare Handlung (Z 2) enthalten (`besteht`); das Strafurteil nach einem Schuldspruch der
    Geschworenen ist ein Strafurteil im Sinn des § 260.
    * Rechtsprechung zu § 338. -/
def urteilsspruchEnthaeltTatUndUnterstellung (b : Spruchbestandteil) : Ausgang :=
  match b with
  | .tat | .strafbareHandlung => urteilssatzInhaltVorgeschrieben .schuldspruch b false
  | _ => .nichtGeregelt

/-! ## § 339: aufgehoben -/

/-- Beispiele zu §§ 334 bis 338. -/
theorem aussetzung_334_beispiele :
    aussetzungGeboten .zumVorteil 3 = .besteht ∧ aussetzungGeboten .zumNachteil 3 = .besteht ∧ aussetzungGeboten .zumVorteil 2 = .nichtGeregelt ∧
    aussetzungGeboten .zumNachteil 4 = .nichtGeregelt ∧
    aussetzungBeschraenkt true false .nein = .besteht ∧ aussetzungBeschraenkt true false .ja = .nichtGeregelt ∧ aussetzungBeschraenkt true true .nein = .nichtGeregelt ∧
    aussetzungBeschraenkt false false .nein = .nichtGeregelt ∧ aussetzungBeschraenkt true false .offen = .offen ∧
    vorbehaltHindertVollstreckung true true = .ausgeschlossen ∧
    vorbehaltHindertVollstreckung true false = .nichtGeregelt ∧
    urteileBeiTeilaussetzungAlsGleichzeitig true true = .besteht ∧ urteileBeiTeilaussetzungAlsGleichzeitig true false = .nichtGeregelt ∧
    urteileBeiTeilaussetzungAlsGleichzeitig false true = .nichtGeregelt ∧
    aussetzungsbeschlussAnfechtbar true = .ausgeschlossen ∧ aussetzungsbeschlussAnfechtbar false = .nichtGeregelt ∧
    teilaussetzungImUrteil true = .ausgeschlossen ∧ teilaussetzungImUrteil false = .nichtGeregelt ∧
    ausscheidungUnbedenklich true = .besteht ∧ ausscheidungUnbedenklich false = .nichtGeregelt ∧
    verweisungAn true false = .sachlichZustaendigesGericht ∧ verweisungAn true true = .anderesGeschworenengericht ∧
    verweisungAn false false = .anderesGeschworenengericht := by
  decide

/-- Beispiele zu §§ 334 Abs 2 bis 4 und 335. -/
theorem verweisung_334_335_beispiele :
    verweisungBegruendet true = .besteht ∧ verweisungBegruendet false = .ausgeschlossen ∧
    bezugsgerichtFuerGehoerigkeit true = .verwiesenesGericht ∧ bezugsgerichtFuerGehoerigkeit false = .angerufenesGericht ∧
    vorsitzInWiederholterVerhandlung true = .ausgeschlossen ∧ vorsitzInWiederholterVerhandlung false = .nichtGeregelt ∧
    geschworenerInWiederholterVerhandlung true = .ausgeschlossen ∧ geschworenerInWiederholterVerhandlung false = .nichtGeregelt ∧
    zweiterWahrspruchZugrundeZulegen true = .besteht ∧ zweiterWahrspruchZugrundeZulegen false = .nichtGeregelt ∧
    wahrspruchZugrundeZulegen false = .besteht ∧ wahrspruchZugrundeZulegen true = .nichtGeregelt ∧
    bindungAnTatsachenfeststellungen .schwurgerichtshof = .besteht ∧ bindungAnTatsachenfeststellungen .rechtsmittelgericht = .besteht ∧
    urteilUeberDieSchuldfrageDurch .schwurgerichtshof = .besteht ∧ urteilUeberDieSchuldfrageDurch .geschworenenbank = .ausgeschlossen ∧
    urteilUeberDieSchuldfrageDurch .vorsitzender = .nichtGeregelt := by
  decide

/-- Beispiele zu §§ 336 bis 338. -/
theorem freispruch_urteil_336_338_beispiele :
    freispruchNachParagraph336 .ja .nein = .besteht ∧ freispruchNachParagraph336 .nein .ja = .besteht ∧ freispruchNachParagraph336 .nein .nein = .nichtGeregelt ∧
    freispruchNachParagraph336 .offen .nein = .offen ∧
    nichtigkeitWegenUnterbliebenemTeilfreispruch true = .ausgeschlossen ∧ nichtigkeitWegenUnterbliebenemTeilfreispruch false = .nichtGeregelt ∧
    bindungAnDenWahrspruch .wortlaut .tatsachen = .besteht ∧ bindungAnDenWahrspruch .rechtsprechung .tatsachen = .besteht ∧
    bindungAnDenWahrspruch .wortlaut .rechtlicheBeurteilung = .besteht ∧ bindungAnDenWahrspruch .rechtsprechung .rechtlicheBeurteilung = .ausgeschlossen ∧
    abweichendeRechtsansichtAusdruecken .eventualfrage = .besteht ∧ abweichendeRechtsansichtAusdruecken .rechtsbelehrung = .besteht ∧
    abweichendeRechtsansichtAusdruecken .urteilNach337 = .besteht ∧ abweichendeRechtsansichtAusdruecken .hauptfrage = .nichtGeregelt ∧
    gemeinsameEntscheidung true false = .besteht ∧ gemeinsameEntscheidung true true = .nichtGeregelt ∧
    gemeinsameEntscheidung false false = .nichtGeregelt ∧
    urteilsspruchEnthaeltTatUndUnterstellung .tat = .besteht ∧ urteilsspruchEnthaeltTatUndUnterstellung .strafbareHandlung = .besteht ∧
    urteilsspruchEnthaeltTatUndUnterstellung .strafe = .nichtGeregelt := by
  decide

/-- Beispiele zu § 337 (Brücke zu § 311): Schuldspruch der Geschworenen, aber Verfolgung ausgeschlossen (etwa kein Antrag des Anklägers) oder Tat nicht mit Strafe bedroht: Freispruch; ohne Schuldspruch gilt § 336. -/
theorem freispruch_337_beispiele :
    freispruchNachParagraph337 true .ja .nein .vorEroeffnungDerHauptverhandlung .nichtGeregelt .nein .nein = .besteht ∧
    freispruchNachParagraph337 true .nein .nein .vorEroeffnungDerHauptverhandlung .nichtGeregelt .nein .ja = .besteht ∧
    freispruchNachParagraph337 true .nein .nein .vorEroeffnungDerHauptverhandlung .nichtGeregelt .nein .nein = .nichtGeregelt ∧
    freispruchNachParagraph337 false .ja .nein .vorEroeffnungDerHauptverhandlung .nichtGeregelt .nein .ja = .nichtGeregelt ∧
    freispruchNachParagraph337 true .nein .nein .vorEroeffnungDerHauptverhandlung .nichtGeregelt .nein .offen = .offen := by
  decide

/-- Brücke zu § 303 (`SchwurgerichtshofBesetzung.entscheidungGemeinsam`): Bei der gemeinsamen Entscheidung über die Strafe stimmen alle drei Richter und alle acht Geschworenen ab (elf Stimmen); bei Stimmengleichheit
    (hier nicht möglich) entschiede die günstigere Meinung. Beispiele: sechs gegen fünf (die höhere Strafe gilt, wenn sie sechs Stimmen hat), bei zehn oder zwölf Stimmen keine Entscheidung; die gemeinsame Entscheidung über die Gegenstände des § 338 nur bei Schuldspruch ohne Freispruch nach § 336 oder § 337; Urteilsspruch mit Tat und Unterstellung (RS0098359). -/
theorem gemeinsame_beratung_338_beispiele :
    entscheidungGemeinsam true .schwurgericht [2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1] = some 2 ∧
    entscheidungGemeinsam true .schwurgericht [2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1] = some 1 ∧
    entscheidungGemeinsam true .schwurgericht [2, 2, 2, 2, 2, 1, 1, 1, 1, 1] = none ∧
    entscheidungGemeinsam true .schwurgericht [2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1] = none ∧
    entscheidungGemeinsam false .schwurgericht [2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1] = none ∧
    gemeinsameEntscheidung true false = .besteht ∧ gemeinsameEntscheidung true false = .besteht ∧
    gemeinsameEntscheidung true false = .besteht ∧
    gemeinsameEntscheidung true true = .nichtGeregelt ∧ gemeinsameEntscheidung false false = .nichtGeregelt ∧
    belehrungUeberAusserordentlicheMilderung true = .besteht ∧ belehrungUeberAusserordentlicheMilderung false = .ausgeschlossen ∧
    urteilsspruchEnthaeltTatUndUnterstellung .tat = .besteht ∧ urteilsspruchEnthaeltTatUndUnterstellung .strafbareHandlung = .besteht ∧
    urteilsspruchEnthaeltTatUndUnterstellung .strafe = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.AussetzungUrteilSchwurgerichtshof
