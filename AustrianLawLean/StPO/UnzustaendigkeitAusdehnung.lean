import AustrianLawLean.StPO.Schuldspruch
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.DiversionBestimmungen

/-!
# Unzuständigkeit, geänderter Gesichtspunkt, Ausdehnung und Vorbehalt (§§ 261, 262, 263, 264 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 261 (`NOR40093236`), § 262 (`NOR40093239`), § 263 (`NOR40093243`), § 264 (`NOR40093257`).

Das Modul rechnet, **wann das Schöffengericht seine Unzuständigkeit ausspricht und was die Staatsanwaltschaft danach binnen dreier Monate tun muss** (§ 261: Anschuldigungsbeweis, Frist, Verlust des Verfolgungsrechts), **wann die Beteiligten zu einem geänderten rechtlichen Gesichtspunkt zu hören sind** (§ 262, mit den Rechtssätzen zur Nichtigkeit), **wann die Anklage in der Hauptverhandlung auf eine andere Tat ausgedehnt werden kann und was bei Verweigerung der Zustimmung gilt** (§ 263: Antragsteller, Zustimmung des Angeklagten, Beschränkung des Urteils, Vorbehalt, Abbruch, Dreimonatsfrist) und **wie sich der Vorbehalt auf Vollstreckung und Rechtsmittel auswirkt** (§ 264). Die Bindung an die Anklage selbst (§ 267) steht in `Schuldspruch`.

Zitate:
* **§ 261 StPO:**
  * § 261 Abs 1: „Erachtet das Schöffengericht, daß die der Anklage zugrunde liegenden Tatsachen an sich oder in Verbindung mit den in der Hauptverhandlung hervorgetretenen Umständen eine zur Zuständigkeit des Geschworenengerichtes gehörige strafbare Handlung begründen, so spricht es seine Unzuständigkeit aus.“
  * § 261 Abs 2 Satz 1: „Sobald dieses Urteil rechtskräftig ist, hat die Staatsanwaltschaft binnen dreier Monate bei sonstigem Verlust des Verfolgungsrechts das Ermittlungsverfahren fortzuführen oder die Anordnung der Hauptverhandlung vor dem Geschworenengericht zu beantragen, wenn weitere Ermittlungen nicht erforderlich sind.“
  * § 261 Abs 2 Satz 2: „Im ersten Falle muß eine neue Anklageschrift eingebracht werden; außer diesem Fall aber ist bei der neuen Hauptverhandlung die ursprüngliche Anklageschrift und der nach diesem Paragraphen gefällte Ausspruch des Schöffengerichtes zu verlesen.“
* **§ 262 StPO:**
  * § 262 Satz 1: „Erachtet das Schöffengericht, daß die der Anklage zugrunde liegenden Tatsachen an sich oder in Verbindung mit den erst in der Hauptverhandlung hervorgetretenen Umständen eine andere als die in der Anklage bezeichnete, nicht einem Gerichte höherer Ordnung vorbehaltene strafbare Handlung begründen, so hat es die Beteiligten des Verfahrens über den geänderten rechtlichen Gesichtspunkt zu hören und über einen allfälligen Vertagungsantrag zu entscheiden.“
  * § 262 Satz 2: „Das Urteil schöpft es nach seiner rechtlichen Überzeugung, ohne an die in der Anklageschrift enthaltene Bezeichnung der Tat gebunden zu sein.“
* **§ 263 StPO:**
  * § 263 Abs 1 Satz 1: „Wird der Angeklagte bei der Hauptverhandlung noch einer anderen Tat beschuldigt, als wegen der er angeklagt ist, so kann das Schöffengericht, wenn sie von Amts wegen zu verfolgen ist, auf Antrag des Staatsanwaltes oder des Opfers, in anderen Fällen aber nur auf Begehren des zur Privatanklage Berechtigten die Verhandlung und das Urteil auch auf diese Tat ausdehnen.“
  * § 263 Abs 1 Satz 2: „Die Zustimmung des Angeklagten ist nur dann erforderlich, wenn er bei seiner Verurteilung wegen dieser Tat unter ein strengeres als das Strafgesetz fiele, das auf die in der Anklageschrift angeführte strafbare Handlung anzuwenden wäre.“
  * § 263 Abs 2: „Verweigert in einem solchen Falle der Angeklagte seine Zustimmung zur sofortigen Aburteilung oder kann nicht sofort geurteilt werden, weil eine sorgfältigere Vorbereitung nötig erscheint oder weil das Schöffengericht zur Aburteilung über die hinzugekommene Straftat nicht zuständig ist, so hat sich das Urteil auf den Gegenstand der Anklage zu beschränken und dem Ankläger – auf sein Verlangen – die selbständige Verfolgung wegen der hinzugekommenen Tat vorzubehalten, außer welchem Falle wegen dieser Tat eine Verfolgung nicht mehr zulässig ist.“
  * § 263 Abs 3: „Nach Umständen kann das Schöffengericht auch, wenn es über die hinzugekommene Tat nicht sofort aburteilt, die Hauptverhandlung abbrechen und die Entscheidung über alle dem Angeklagten zur Last fallenden Straftaten einer neuen Hauptverhandlung vorbehalten.“
  * § 263 Abs 4: „In beiden Fällen muss der Ankläger binnen dreier Monate bei sonstigem Verlust des Verfolgungsrechts von der Verfolgung zurücktreten (§ 209 Abs. 1), die Anklage einbringen oder das Ermittlungsverfahren fortführen.“
* **§ 264 StPO:**
  * § 264 Abs 1: „Wird gegen den Angeklagten ein Strafurteil gefällt, so steht dessen Vollstreckung der Umstand nicht entgegen, daß die Verfolgung wegen einer anderen Straftat noch vorbehalten ist.“
  * § 264 Abs 2 Satz 1: „Macht der Ankläger von dem im § 263 erwähnten Vorbehalte Gebrauch, so kann das Schöffengericht anordnen, daß die Vollstreckung des unter diesem Vorbehalt erlassenen Urteiles bis zur Entscheidung über die neue Anklage auf sich zu beruhen habe.“
  * § 264 Abs 2 Satz 2: „In diesem Falle sind beide Urteile hinsichtlich der Rechtsmittel so zu behandeln, als wären sie gleichzeitig gefällt worden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 261: 41 Treffer, 10 gelesen; § 262: 101 Treffer, 10 gelesen; § 263: 107 Treffer, 10 gelesen; § 264: 5 Treffer, alle gelesen. Nicht abgefragt: die übrigen 31 Treffer zu § 261, 91 zu § 262, 97 zu § 263, VwGH und VfGH.

* **OGH RS0098830** (`ECLI:AT:OGH0002:1985:RS0098830`, 11Os182/84; 14Os113/87; 13Os158/87; 13Os18/89; 12Os62/89; 14Os22/91; 15Os21/94; 14Os21/97; 14Os63/08h; 12Os4/09v; 11Os213/09x; 11Os32/10f; 11Os119/14f; 15Os125/16w; 12Os94/22y; 15Os21/23m; 15Os132/24m; 15Os151/25g (15Os152/25d); 15Os28/26w; 2026-05-06; zu § 261): »Bloße Zweifel an der Zuständigkeit des Schöffengerichtes reichen nicht hin. Die Verdachtslage muss sich zu einem sogenannten Anschuldigungsbeweis in Richtung eines in die Kompetenz der Geschwornengerichte fallenden Deliktes verdichtet haben. Davon (Anschuldigungsbeweis) kann erst gesprochen werden, wenn Verfahrensergebnisse bei Anlegung eines realitätsbezogenen Maßstabes die Annahme der Erfüllung aller Merkmale eines bestimmten Straftatbestandes als naheliegend erkennen lassen.«
  Gerechnet in `unzustaendigkeitAuszusprechen` (bloße Zweifel an der Zuständigkeit des Schöffengerichts reichen nicht hin; der Anschuldigungsbeweis ist die Voraussetzung).
* **OGH RS0124012** (`ECLI:AT:OGH0002:2008:RS0124012`, 14Os63/08h; 12Os4/09v; 11Os119/14f; 15Os125/16w; 14Os71/18z; 12Os94/22y; 15Os21/23m; 14Os36/23k (14Os37/23g); 12Os13/24i; 15Os132/24m; 15Os28/26w; 2026-05-06; zu § 261): »Für den Ausspruch der Unzuständigkeit genügt jedenfalls die Verdachtsdichte, die den Ankläger zur Erhebung der Anklage berechtigt („Anschuldigungsbeweis“). Ein dringender Verdacht, wie er für die Untersuchungshaft verlangt wird, ist nicht erforderlich. Es reicht, wenn sich aus dem Anklagevorbringen allenfalls in Verbindung mit einem in der Hauptverhandlung rechtmäßig vorgekommenen Beweismittel ein Verdacht ergibt, der inkriminierte Sachverhalt wäre im Fall eines Schuldspruchs als eine in die Zuständigkeit eines höheren Gerichts fallende strafbare Handlung zu beurteilen.«
  Gerechnet in `anschuldigungsbeweis` (es genügt die Verdachtsdichte, die den Ankläger zur Erhebung der Anklage berechtigt; ein dringender Verdacht ist nicht erforderlich).
* **OGH RS0124014** (`ECLI:AT:OGH0002:2008:RS0124014`, 14Os63/08h; 14Os36/23k (14Os37/23g); 2023-05-23; zu § 261): »Für die Beweisaufnahme in der Hauptverhandlung gelten für ein allenfalls heranstehendes Unzuständigkeitsurteil keine anderen Regeln als im sonstigen Strafprozess. Daher dürfen als Kriterien für die Verdachtsbeurteilung nur in der Hauptverhandlung rechtmäßig vorgekommene Beweismittel herangezogen werden. Ein Verdacht, welcher auf nichtigkeitsbegründenden (etwa dem Unmittelbarkeitsgrundsatz des § 252 Abs 1 und Abs 4 StPO widerstreitenden), somit für die vom Gericht höherer Ordnung zu klärende Schuldfrage recte nicht verwertbaren Beweismitteln beruht, ist im Sinn des § 212 Z 2 und 3 StPO jedenfalls unzureichend.«
  Gerechnet in `anschuldigungsbeweis` (als Kriterien der Verdachtsbeurteilung dürfen nur in der Hauptverhandlung rechtmäßig vorgekommene Beweismittel herangezogen werden).
* **OGH RS0098095** (`ECLI:AT:OGH0002:1962:RS0098095`, 12Os207/62; 12Os81/64; 11Os118/68; 9Os111/71; 13Os26/73; 9Os73/76; 13Os167/76; 13Os100/77; 11Os159/77; 10Os2/78; 10Os167/82; 12Os181/82; 10Os104/83; 9Os128/83; 9Os27/85; 14Os113/87; 13Os158/87; 12Os3/89; 13Os18/89; 12Os62/89; 12Os158/89; 14Os22/91; 15Os21/94; 12Os94/22y; 2022-09-29; zu § 261): »Ein Unzuständigkeitsurteil im Sinne des § 261 StPO setzt bezüglich des Vorliegens einer zur Zuständigkeit des Geschwornengerichtes gehörigen strafbaren Handlung keinen vollen Schuldbeweis, sondern nur einen Anschuldigungsbeweis voraus. Als Formalurteil kann es nicht aus einem materiellrechtlichen Nichtigkeitsgrund bekämpft werden.«
  Gerechnet in `anschuldigungsbeweis` (nur ein Anschuldigungsbeweis, kein voller Schuldbeweis, ist nötig).
* **OGH RS0124013** (`ECLI:AT:OGH0002:2008:RS0124013`, 14Os63/08h; 15Os125/16w; 12Os13/24i; 2024-02-29; zu § 261): »Da nur eine Verdachtslage festzustellen ist und bei entsprechendem Anschuldigungsbeweis die Abführung des für Schuld- oder Freispruch maßgeblichen Beweisverfahrens dem erkennenden Gericht höherer Ordnung obliegt, bedarf es vor einem anstehenden Unzuständigkeitsurteil weder einer vollständigen Beweisaufnahme zum angeklagten Sachverhalt noch der Durchführung von Kontrollbeweisen zur Stichhältigkeit des eine strenger qualifizierte strafbare Handlung indizierenden, sofern dieser - punktuelle, auf die Qualifikation bezogene - Verdacht anklagetauglich ist, also insoweit die Anfechtungskriterien des § 212 Z 2 und 3 StPO nicht greifen.«
  Gerechnet in `beweisaufnahmeVorUnzustaendigkeitNoetig` (vor einem Unzuständigkeitsurteil bedarf es weder einer vollständigen Beweisaufnahme zum angeklagten Sachverhalt noch Kontrollbeweisen, wenn der auf die Qualifikation bezogene Verdacht anklagetauglich ist).
* **OGH RS0107021** (`ECLI:AT:OGH0002:1997:RS0107021`, 14Os21/97; 11Os119/14f; 15Os125/16w; 15Os21/23m; 15Os28/26w; 2026-05-06; zu § 261): »Ob die angeklagte Tat nach § 87 Abs 1 und Abs 2 zweiter Fall StGB oder nach § 75 StGB zu beurteilen ist, hängt allein von der inneren Tatseite des Täters ab. Soweit die äußeren Begleitumstände ersichtlich auch den Tatentschluß in Richtung Mord zulassen, liegen im Regelfall die Voraussetzungen für ein Unzuständigkeitsurteil des Schöffengerichtes vor (Mayerhofer StPO4 § 261 E 11 = 12 Os 62/89).«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0143685** (`ECLI:AT:OGH0002:2026:RS0143685`, 15Os151/25g (15Os152/25d); 2026-02-25; zu § 261): »Das Fällen oder Unterlassen einer Unzuständigkeitsentscheidung ist eine Wahrscheinlichkeits- und Prognoseentscheidung in Bezug auf das (Fort-)Bestehen eines bestimmten Tatverdachts. Sie kann daher nur insofern rechtsfehlerhaft im Sinne des §§ 23, 292 StPO sein, als sie auf einer unrichtigen Rechtsansicht in Relation zu ihrer Sachverhaltsgrundlage beruht oder wenn die Sachverhaltsgrundlage aufgrund eines rechtlich mangelhaften Verfahrens zustande gekommen oder mit formalen Begründungsmängeln behaftet ist, also das Prognoseermessen in Bezug auf den für diese Entscheidung maßgebenden Tatverdacht willkürlich gebraucht wurde.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0125315** (`ECLI:AT:OGH0002:2009:RS0125315`, 11Os118/09a; 11Os85/13d; 12Os13/24i; 2024-02-29; zu § 261): »Da ein Unzuständigkeitsurteil keine endgültige Beendigung des Hauptverfahrens, sondern bloß eine formale Zwischenerledigung in einem noch laufenden Verfahren darstellt (Lendl, WK-StPO Vorbem zu §§ 259, 260 Rz 4), womit die Tatfrage selbst nicht geklärt, sondern lediglich ausgesprochen wird, dass nach Ansicht des angerufenen Gerichts die Entscheidung in eben dieser Frage einem Gericht höherer Ordnung obliegt, ist § 516 Abs 1 erster Satz StPO teleologisch dahingehend zu reduzieren, dass nur erstinstanzlichen Endurteilen - das sind demnach solche, die durch Entscheidung in der Sache selbst die Anklage erledigen - eine die früheren Verfahrensbestimmungen (vorerst) perpetuierende Wirkung zukommt.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0119355** (`ECLI:AT:OGH0002:2004:RS0119355`, 12Os91/04; 11Os85/13d; 15Os121/23t (15Os122/23i); 2023-11-08; zu § 261): »Der Bezugspunkt für die Prüfung von (sachlicher) Zuständigkeit oder Unzuständigkeit besteht nach § 261 StPO in den "der Anklage zugrundeliegenden Tatsachen an sich oder in Verbindung mit den in der Hauptverhandlung hervorgetretenen Umständen", also Modifikationen des Anklagesachverhaltes ohne Änderung des Prozessgegenstandes.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098835** (`ECLI:AT:OGH0002:1973:RS0098835`, 10Os72/73; 14Os52/08s (14Os53/08p); 12Os61/09a (12Os62/09y; 12Os63/09w; 12Os142/09p); 12Os142/13v; 12Os34/23a; 2023-04-26; zu § 261): »Gelangt das Bezirksgericht erst in der Hauptverhandlung zur Ansicht, dass die Tat ein Vergehen begründe, hat es ein Unzuständigkeitsurteil zu fällen (SSt 28/22).«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0113755** (`ECLI:AT:OGH0002:2000:RS0113755`, 14Os34/00; 13Os61/00; 12Os87/04; 14Os67/04; 11Os56/04; 14Os76/05s (14Os77/05p); 14Os108/05x; 14Os17/06s; 12Os73/06m; 15Os85/06y; 14Os84/06v; 13Os87/06b; 13Os139/06z; 11Os21/07h; 15Os46/07i; 11Os86/07t (11Os87/07i); 12Os5/07p; Ds5/07; 11Os108/07b; 12Os17/08d; 11Os32/08b; 11Os65/08f; 11Os106/09m (11Os108/09f); Bsw42780/98; 12Os133/09i; 14Os142/09b; 14Os161/09x; 13Os36/09g; 13Os54/10f; 15Os124/10i; 4Bkd1/10; 11Os56/10k (11Os93/10a; 11Os94/10y; 11Os95/10w); 11Os49/11g; 13Os153/11s; 11Os110/12d; 14Os103/12x; 15Os16/13m; 13Os121/13m; 11Os128/14d; 12Os43/15p; 14Os108/15m; 14Os120/15a; 11Os63/15x; 12Os67/15t; 14Os77/15b (14Os114/15v; 14Os136/15d); 15Os183/15y (15Os184/15w; 15Os185/15t; 15Os186/15i); 11Os20/16z; 13Os133/17h; 11Os117/17s; 12Os60/18t; 12Os116/19d; 11Os125/19w; 13Os32/20k; 14Os110/20p; 12Os18/21w; 11Os76/21t; 13Os89/22w; 15Os102/22x; 12Os127/22a; 11Os131/22g; 11Os54/23k (11Os55/23g; 11Os56/23d; 11Os57/23a); 15Os128/23x; 15Os37/24s; 15Os104/24v; 14Os72/24f; 14Os21/25g; 15Os133/25k; 15Os81/26i; 2026-09-03; zu § 262): »Beurteilt ein Gericht nicht nur die im Anklagetenor genannte Tat in rechtlicher Hinsicht abweichend von der Anklage, spricht es den Angeklagten vielmehr - wenngleich ohne Abgehen von dem der Anklage (als Gesamtheit) zugrunde liegenden Sachverhalt - statt der im Anklagetenor genannten Tat einer anderen Tat schuldig, muss mit Blick auf die Fairness des Verfahrens zugunsten des Angeklagten dem Schutzzweck des § 262 StPO zuvor entsprochen worden sein. Dabei steht die strikte Einhaltung der von § 262 StPO beschriebenen Form als solche nicht unter der Nichtigkeitssanktion des § 281 Abs 1 Z 8 StPO. So wird etwa eine abweichende Beurteilung durch den Ankläger in der Hauptverhandlung dem grundrechtlich geschützten Ziel, über ausreichende Zeit und Gelegenheit zur Vorbereitung der Verteidigung zu verfügen (Art 6 Abs 3 lit b MRK), durchaus gerecht, weil es dem Angeklagten solcherart offensteht, sich dazu zu äußern sowie Fragen und Anträge zu seiner Verteidigung zu stellen, deren Missachtung einen Verfahrensmangel (§ 281 Abs 1 Z 4 StPO) begründen kann. Die in einer - danach mehrfach wegen Zeitablaufes und Richterwechsels (§ 276a StPO) wiederholten - Hauptverhandlung gestellte Frage des Vorsitzenden (§ 245 Abs 1 erster Satz StPO): "Haben sie in Österreich Zigaretten erworben, bei denen die Eingangsabgaben nicht bezahlt waren?" für sich allein genügt aber nicht.«
  Gerechnet in `anhoerungVorAbweichungNoetig` und `schutzzweckDesParagraph262Erfuellt` (wird der Angeklagte, ohne vom Gesamtsachverhalt der Anklage abzugehen, statt der im Anklagetenor genannten Tat einer anderen Tat schuldig gesprochen, muss dem Schutzzweck des § 262 zuvor entsprochen worden sein; die Form als solche steht nicht unter der Nichtigkeitssanktion der Z 8; die abweichende Beurteilung durch den Ankläger in der Hauptverhandlung genügt, die bloße Frage des Vorsitzenden nach § 245 Abs 1 für sich allein nicht).
* **OGH RS0121419** (`ECLI:AT:OGH0002:2006:RS0121419`, 14Os84/06v; 13Os139/06z; 15Os46/07i; 12Os17/08d; 11Os23/06a; 11Os32/08b; 11Os65/08f; 14Os142/09b; 14Os161/09x; 13Os36/09g; 15Os124/10i; 11Os56/10k (11Os93/10a; 11Os94/10y; 11Os95/10w); 14Os144/10y; 12Os162/10f; 11Os74/11h; 11Os110/12d; 15Os81/13w; 11Os128/14d; 15Os52/14g (15Os53/14d); 12Os43/15p; 14Os120/15a; 11Os63/15x; 14Os77/15b (14Os114/15v; 14Os136/15d); 20Os10/16w; 14Os2/19d; 12Os116/19d; 13Os34/20d; 14Os110/20p; 12Os147/21s; 15Os102/22x; 12Os127/22a; 14Os143/22v; 15Os37/24s; 14Os72/24f; 14Os21/25g; 15Os133/25k; 12Os70/26z; 2026-09-09; zu § 262): »Nach der Rechtsprechung des EGMR liegt der Schutzzweck des Art 6 Abs 3 lit a und lit b MRK gerade darin, die Verteidigung des Angeklagten nicht zu behindern. Geleitet von dieser Zielsetzung können nunmehr auch Abweichungen in der rechtlichen Beurteilung des von der Anklage erfassten Sachverhalts als Nichtbeachtung des § 262 StPO aus Z 8 releviert werden. Stets dann, wenn - ungeachtet der Identität von Anklage- und Urteilsfaktum im prozessualen Sinn - der Angeklagte einer gegenüber dem inkriminierten Sachverhalt anderen Tat (auch bloß) im materiellen Sinn schuldig erkannt wird, liegt nach dieser grundrechtskonformen Auslegung der Z 8 des § 281 Abs 1 StPO der Nichtigkeitsgrund vor. Ist mit anderen Worten das Tatbild (die äußere Tatseite) der dem Schuldspruch zugrundeliegenden Tat (§ 260 Abs 1 Z 1 StPO) von jenem des Anklagetenors (§ 207 Abs 2 Z 2 StPO) derart verschieden, dass sich die jeweils angenommenen Tatbilder nicht überdecken, besteht ohne weiteres das Erfordernis einer dem § 262 StPO entsprechenden Belehrung, ohne welche dem Grundrechtsgebot des Art 6 Abs 3 lit a oder lit b MRK nicht entsprochen wird. Geht es aber um Abweichungen geringerer Relevanz, ist es Sache des Beschwerdeführers, im Rechtsmittel das Belehrungserfordernis (wenigstens einigermaßen) plausibel zu machen, um unnötige Rechtsgänge zu vermeiden. Diese ziehen nämlich in aller Regel eine Verschlechterung der zur Verfügung stehenden Beweismittel nach sich und können überdies ein Spannungsverhältnis mit dem gleichfalls beachtlichen Grundrechtsgebot auf Verfahrensbeendigung binnen angemessener Frist (Art 6 Abs 1 erster Satz MRK) bewirken.«
  Gerechnet in `nichtigkeitNachZ8` (Nichtigkeit nach Z 8, wenn der Angeklagte einer gegenüber dem inkriminierten Sachverhalt anderen Tat im materiellen Sinn schuldig erkannt wird; bei einander nicht überdeckenden Tatbildern ist die Belehrung ohne Weiteres erforderlich, bei Abweichungen geringerer Relevanz ist das Erfordernis im Rechtsmittel plausibel zu machen).
* **OGH RS0126786** (`ECLI:AT:OGH0002:2011:RS0126786`, 12Os162/10f; 12Os84/19y; 13Os32/20k; 14Os110/20p; 15Os100/21a; 15Os37/24s; 15Os104/24v; 14Os72/24f; 2025-05-13; zu § 262): »Zur Darstellung des Nichtigkeitsgrundes des § 281 Abs 1 Z 8 StPO bedarf es bei einer zu Gunsten des Beschwerdeführers erfolgten Abweichung zwischen den dem Schuldspruch und dem Anklagetenor zu Grunde liegenden, einander überdeckenden Tatbildern eines Vorbringens, das plausibel macht, dass der Beschwerdeführer mit Blick auf den veränderten rechtlichen Gesichtspunkt eine andere Verteidigungsstrategie gewählt hätte.«
  Gerechnet in `nichtigkeitNachZ8` (bei einer zugunsten des Beschwerdeführers erfolgten Abweichung zwischen einander überdeckenden Tatbildern bedarf die Darstellung der Z 8 eines Vorbringens, das plausibel macht, dass er eine andere Verteidigungsstrategie gewählt hätte).
* **OGH RS0123609** (`ECLI:AT:OGH0002:2008:RS0123609`, 11Os26/08w; 12Os18/21w; 15Os68/26b; 2026-09-03; zu § 262): »Wurde ein geänderter rechtlicher Gesichtspunkt im Rechtsmittelverfahren erörtert, wurde damit der Schutz- und Warnfunktion des § 262 StPO im Sinne einer Fairness des Verfahrens (Art 6 MRK) entsprochen, sodass es in einem auf Grund der Urteilsaufhebung neu durchzuführenden Verfahren keiner neuerlichen Erörterung derselben von der Anklage abweichenden Beurteilung bedarf.«
  Gerechnet in `schutzzweckDesParagraph262Erfuellt` (wurde der geänderte rechtliche Gesichtspunkt im Rechtsmittelverfahren erörtert, ist dem Schutzzweck entsprochen; im auf Grund der Urteilsaufhebung neu durchzuführenden Verfahren bedarf es keiner neuerlichen Erörterung).
* **OGH RS0120025** (`ECLI:AT:OGH0002:2005:RS0120025`, 12Os38/05p; 14Os76/05s (14Os77/05p); 12Os64/12x; 17Os7/13b (17Os10/13v); 17Os17/13y; 15Os57/14t; 12Os119/14p; 15Os52/14g (15Os53/14d); 17Os16/15d; 14Os69/15a; 17Os25/15b (17Os26/15z); 14Os86/16b; 14Os3/17y; 14Os55/18x; 14Os81/18w; 13Os110/18b; 14Os12/19z; 12Os114/19k; 13Os34/20d; 12Os132/20h; 13Os119/20d; 14Os137/20h; 15Os66/21a (15Os93/21x); 14Os82/21x; 14Os46/22d; 13Os56/23v; 12Os148/23s; 11Os104/24i; 12Os120/24z; 14Os72/24f; 14Os49/25z; 2025-06-12; zu § 262): »Wurde ein zugunsten des Angeklagten sprechender (in der Schuld- oder Subsumtionsfrage oder hinsichtlich der Strafbefugnisgrenze) erheblicher Tatumstand im gesamten Strafverfahren nie in Zweifel gezogen, dazu keine Frage gestellt und auch keinerlei Beweisverfahren abgewickelt, so hat das Gericht, wenn es diesen gleichwohl für nicht gegeben erachtet, den Angeklagten bei sonstiger Nichtigkeit nach § 281 Abs 1 Z 5a StPO (hier: § 345 Abs 1 Z 13 erster Fall iVm § 281 Abs 1 Z 5a StPO) darauf hinzuweisen. Denn nur solcherart ist dieser in der Lage, sachgerechte Anträge dazu zu stellen (hier: Altersangaben zur Frage der Anwendbarkeit des § 5 Z 4 JGG).«
  Gerechnet in `hinweispflichtBeiUnstrittigemTatumstand` (Hinweis bei sonstiger Nichtigkeit nach Z 5a, wenn das Gericht einen zugunsten des Angeklagten sprechenden, nie in Zweifel gezogenen Tatumstand ohne Beweisverfahren gleichwohl für nicht gegeben erachtet).
* **OGH RS0098367** (`ECLI:AT:OGH0002:1989:RS0098367`, 14Os128/89; 14Os114/89; 15Os42/92; 15Os48/05f; 13Os60/08k; 13Os54/10f; 14Os33/11a; 13Os142/11y; 11Os102/13d; 11Os109/17i; 14Os92/25y; 11Os86/26w; 2026-10-20; zu § 262): »Bei Ausdehnung der Anklage in der Hauptverhandlung gemäß § 263 StPO besteht ebensowenig ein Recht des Angeklagten auf Wahrung einer Vorbereitungsfrist wie bei einer bloßen Anklagemodifizierung, die die Tatidentität unberührt lässt. Wäre der Angeklagte aber in der Lage gewesen, zur Widerlegung der zusätzlichen Vorwürfe noch etwas vorzubringen oder hätte er sich zu diesem Behufe noch vorbereiten müssen, so wäre es ihm unbenommen gewesen, mit entsprechender Begründung auf Wiedereröffnung des Beweisverfahrens oder Vertagung der Hauptverhandlung anzutragen und ein allfällig abweisendes Zwischenerkenntnis unter den dafür erforderlichen sonstigen Voraussetzungen sodann zum Gegenstand einer Verfahrensrüge nach § 281 Abs 1 Z 4 StPO zu machen.«
  Gerechnet in `vorbereitungsfristAnspruch` (bei Ausdehnung der Anklage nach § 263 und bei bloßer Anklagemodifizierung ohne Änderung der Tatidentität besteht kein Recht auf eine Vorbereitungsfrist; dem Angeklagten steht der Antrag auf Wiedereröffnung des Beweisverfahrens oder Vertagung offen).
* **OGH RS0113142** (`ECLI:AT:OGH0002:2000:RS0113142`, 14Os3/00; 13Os7/01 (13Os8/01); 14Os96/03; 14Os79/03; 12Os109/04; 11Os83/05y; 12Os118/05b; 11Os121/05m; 11Os12/06h; 14Os17/06s; 13Os87/06b; 13Os70/07d; 15Os46/07i; 11Os65/07d; 13Os102/07k; 12Os141/07p; 16Bkd1/07; 14Os170/07t; 11Os108/07b; 12Os81/08s; 13Os60/08k; Ds4/08; 12Os91/08m; 13Os31/09x; 14Os88/09m; 13Os75/09t; 14Os112/09s; 12Os133/09i; 12Os152/09h; 11Os158/10k; 12Os147/10z; 15Os56/11s; 11Os74/11h; 13Os161/11t; 13Os94/12s; 12Os136/12k; 14Os45/13v; 14Os187/13a; 13Os8/15y; 13Os46/15m; 14Os59/15f; 12Os67/15t; 14Os70/15y; 15Os196/15k; 11Os20/16z; 13Os82/16g; 14Os132/16t; 11Os55/17y; 1Ob192/17t; 1Ob183/17v; 1Ob32/18i; 13Os22/18m; 12Os148/17g; 14Os23/20v; 14Os48/20w; 14Os94/20k; 12Os71/20p; 11Os72/21d; 15Os11/21p; 13Os95/21a; 15Os100/21a; 15Os76/22y; 11Os120/22i; 13Os14/23t; 13Os42/23k; 15Os99/23g; 14Os103/23p; 15Os147/24t (15Os148/24i); 14Os105/25k; 13Os140/25z; 12Os144/25f; 13Os41/26t; 12Os18/26b; 12Os44/26a; 15Os68/26b; 2026-09-03; zu § 262 und § 263): »Ob das Urteil die Anklage überschreitet, ist an Hand des prozessualen Tatbegriffes zu beurteilen. Meinen Anklage und Urteil denselben Sachverhalt, dieselbe Tat, liegt Anklageüberschreitung nicht vor.«
  Gerechnet in `Schuldspruch.schuldspruchWegenTatMoeglich` (prozessualer Tatbegriff, keine Anklageüberschreitung bei derselben Tat).
* **OGH RS0102147** (`ECLI:AT:OGH0002:1996:RS0102147`, 11Os5/96; 12Os78/02; 14Os93/04; 11Os12/06h; 13Os87/06b; 15Os56/06h; 11Os21/07h; 15Os46/07i; 11Os112/08t (11Os113/08i); 12Os152/09h; 15Os1/13f; 13Os46/15m; 14Os59/15f; 11Os106/15w (11Os107/15t; 11Os110/15h; 11Os121/15a); 28Os1/16f; 15Os13/17a; 15Os145/17p; 15Os37/18g; 13Os22/18m; 12Os85/18v; 12Os148/17g; 11Os8/19i; 14Os40/19t; 14Os48/20w; 15Os47/21g; 20Ds5/21x; 14Os82/21x; 13Os90/21s; 13Os14/23t; 15Os37/24s; 15Os126/24d (15Os127/24a); 15Os147/24t (15Os148/24i); 23DS5/24y; 12Os44/26a; 2026-08-05; zu § 262): »Gegenstand der Anklage, an den das erkennende Gericht gebunden ist, ist die konkret bestimmte Tat, also das gesamte Verhalten der Angeklagten, wie es sich aus der Anklagebegründung ergibt, nicht aber ihre vom Ankläger (oder vom Oberlandesgericht in seiner gemäß § 214 StPO ergangenen Einspruchsentscheidung) vorgenommene rechtliche Beurteilung.«
  Gerechnet in `Schuldspruch.gerichtGebundenAn` (Gegenstand der Anklage ist die konkret bestimmte Tat, nicht die rechtliche Beurteilung durch den Ankläger).
* **OGH RS0098514** (`ECLI:AT:OGH0002:1971:RS0098514`, 9Os182/70; 11Os17/73; 13Os163/73; 13Os176/76; 11Os77/77; 12Os54/78; 11Os56/84; 11Os158/85; 15Os95/87; 11Os51/87; 14Os126/87; 11Os102/88; 13Os6/89; 11Os75/89 (11Os76/89); 14Os64/94; 12Os36/94; 14Os47/99; 12Os44/26a; 2026-08-05; zu § 262): »Das den Gegenstand der Anklage bildende Ereignis ist nicht als etwas nach deren bloßen Wortlaut in sich Abgeschlossenes anzusehen. Das Strafgericht muß daher, um zu einer richtigen Beurteilung des Anklagevorwurfes zu gelangen, über den durch den Wortlaut der Anklage scheinbar gegebenen Tatsachenkreis und den darnach in Frage kommenden Tatbestand hinausgreifen.«
  Gelesen und nicht übernommen, siehe `Schuldspruch` (Auslegungsgrundsatz zum Gegenstand der Anklage).
* **OGH RS0113754** (`ECLI:AT:OGH0002:2000:RS0113754`, 14Os34/00; 14Os79/03; 14Os67/04; 12Os133/09i; 13Os129/10k; 13Os15/13z (13Os16/13x); 13Os42/15y; 12Os136/18v; 14Os61/23m; 13Os90/25x; 2025-08-13; zu § 262): »Der prozessuale Tatbegriff (nach welchem beurteilt wird, ob Anklage und Urteil denselben Lebenssachverhalt meinen) ist aus Gründen der Prozessökonomie und, um dem Angeklagten mehrfache Verfolgung zu ersparen, vom materiellen Tatbegriff derart zu unterscheiden, dass zwar bei Tateinheit stets auch nur eine Tat im Sinn des Prozessrechtes vorliegt, nicht aber umgekehrt.«
  Gelesen und nicht übernommen, siehe `Schuldspruch` (Abgrenzung des prozessualen vom materiellen Tatbegriff).
* **OGH RS0111828** (`ECLI:AT:OGH0002:1999:RS0111828`, 14Os20/99; 15Os103/00 (15Os104/00; 15Os105/00; 15Os106/00; 15Os107/00; 15Os108/00; 15Os109/00); 14Os90/04; 15Os41/07d; 12Os129/06x; 11Os24/08a (11Os25/08y); 12Os90/08i (12Os110/08f); 14Os130/14w (14Os131/14t; 14Os132/14i; 14Os133/14m; 14Os134/14h; 14Os135/14f); 12Os64/15a (12Os65/15y; 12Os66/15w); 12Os27/17p (12Os42/17v); 11Os78/19h (11Os86/19k); 15Os33/20x (15Os34/20v; 15Os35/20s); 11Os72/21d; 15Os131/23p (15Os132/23k; 15Os133/23g); 2023-12-14; zu § 263): »Unzulässigkeit im Abwesenheitsverfahren. Verletzung des rechtlichen Gehörs. Wurde im Verfahren wegen Verletzung der Unterhaltspflicht der Bestrafungsantrag erst in der in Abwesenheit des Beschuldigten vorgenommenen Hauptverhandlung auf einen weiteren Deliktszeitraum ausgedehnt, so ist die Ausdehnung auch der Verhandlung und des Urteils darauf unzulässig, weil die Sonderbestimmungen des § 263 StPO über die Anklageausdehnung in der Hauptverhandlung nur dann zum Tragen kommen, wenn die Verhandlung in Gegenwart des Beschuldigten stattfindet (so schon SSt 17/116). Kommt hingegen in einer in Abwesenheit des Beschuldigten vorgenommenen Hauptverhandlung vor dem Bezirksgericht eine neue Tat hervor, so hat der Ankläger, wenn er sie verfolgen will, gemäß der allgemeinen Vorschrift des § 451 Abs 1 StPO einen schriftlichen Bestrafungsantrag nachzutragen. War somit schon die Anklageausdehnung zu Protokoll formell verfehlt, so war erst recht die Ausdehnung auch der Verhandlung und des Urteils darauf unzulässig, weil der Beschuldigte solcherart im Verfahren niemals Gelegenheit hatte, zum erweiterten Anklagevorwurf Stellung zu nehmen. Durch das insoweit gepflogene Verfahren und das darüber erlassene Urteil wurde daher das Gesetz in dem in §§ 451 Abs 1 letzter Satzteil, 454 und 459 StPO zum Ausdruck kommenden Grundsatz des rechtlichen Gehörs nach Art 6 MRK (nicht bloß in der Bestimmung des § 459 StPO) verletzt.«
  Gerechnet in `ausdehnungMoeglich` (die Sonderbestimmungen des § 263 über die Anklageausdehnung in der Hauptverhandlung kommen nur bei Gegenwart des Beschuldigten zum Tragen; Entscheidung von 1999 zum Verfahren wegen Verletzung der Unterhaltspflicht, Fassung vor der Strafprozessreform nicht geprüft).
* **OGH RS0128975** (`ECLI:AT:OGH0002:2013:RS0128975`, 11Os85/13d; 11Os78/19h (11Os86/19k); 15Os131/23p (15Os132/23k; 15Os133/23g); 2023-12-14; zu § 263): »Wird der Angeklagte bei der Hauptverhandlung vor dem Bezirksgericht noch einer anderen, von der angeklagten verschiedenen, nicht in seine Zuständigkeit fallenden Tat beschuldigt, hat auch das Bezirksgericht gemäß § 263 Abs 2 StPO das Urteil auf den Gegenstand der Anklage zu beschränken und dem Ankläger ‑ auf sein Verlangen ‑ die selbständige Verfolgung wegen der hinzugekommenen Tat vorzubehalten.«
  Gerechnet in `urteilBeschraenktSich` (auch das Bezirksgericht hat bei einer nicht in seine Zuständigkeit fallenden hinzugekommenen Tat das Urteil auf den Anklagegegenstand zu beschränken und auf Verlangen die selbständige Verfolgung vorzubehalten).
* **OGH RS0132085** (`ECLI:AT:OGH0002:2018:RS0132085`, 15Os50/18v (15Os51/18s, 15Os52/18p, 15Os53/18k, 15Os54/18g, 15Os55/18d, 15Os56/18a); 13Os72/21v; 2021-09-29; zu § 263): »Die Abfassung eines Protokollvermerks setzt die rechtskräftige Erledigung der gesamten Anklage mit Urteil voraus.«
  Gerechnet im Modul `ProtokollHauptverhandlungUrteil` (Funktion `protokollvermerkMoeglich`: der Protokollvermerk setzt die rechtskräftige Erledigung der gesamten Anklage mit Urteil voraus).
* **OGH RS0132084** (`ECLI:AT:OGH0002:2018:RS0132084`, 15Os50/18v (15Os51/18s, 15Os52/18p, 15Os53/18k, 15Os54/18g, 15Os55/18d, 15Os56/18a); 2018-05-23; zu § 263): »Diversionelles Vorgehen durch das Gericht ist auch hinsichtlich einer Tat zulässig, die Gegenstand einer Ausdehnung der Anklage ist.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0133528** (`ECLI:AT:OGH0002:2021:RS0133528`, 11Os134/20w; 2021-03-10; zu § 263): »Das (bloße) Vorbehalten selbständiger Verfolgung gemäß § 263 Abs 2 StPO stellt den Ausschlussgrund nach § 43 Abs 2 5. Fall StPO (Mitwirkung an der Entscheidung über die Fortführung des Verfahrens) nicht her.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098279** (`ECLI:AT:OGH0002:1972:RS0098279`, 9Os86/72; 12Os179/72; 10Os56/77; 9Os129/80; 9Os65/82; 13Os69/83; 9Os161/85 (9Os162/85); 14Os114/89; 14Os32/95 (14Os33/95); 11Os117/25b; 2025-11-11; zu § 263): »Die einzige Anordnung des § 221 StPO, deren Verletzung eine Nichtigkeit im Sinne des § 281 Abs 1 Z 3 StPO verwirklicht, regelt (im ersten Satz des Abs 1 des § 221) die Bestimmung des Tages der Hauptverhandlung durch den Vorsitzenden. Sie stellt nicht auf den Zeitpunkt der Versetzung in den Anklagestand ab. Die Vorschrift des § 221 Abs 1 Satz 1 StPO wird durch eine Verurteilung des Angeklagten wegen weiterer Straftaten, auf welche die Anklage vom Staatsanwalt erst in der Hauptverhandlung gemäß § 263 Abs 1 StPO ausgedehnt wurde, nicht verletzt.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0090794** (`ECLI:AT:OGH0002:1985:RS0090794`, 10Os211/84; 12Os61/86; 12Os26/87; 15Os4/88; 12Os161/98; 14Os116/05y; 13Os1/07g; 12Os44/26a; 2026-08-05; zu § 263): »1) Auch in den Fällen eines fortgesetzten Delikts werden durch eine Verurteilung nur dann alle Einzelakte erfaßt und abgegolten, wenn die betreffende Taten-Gesamtheit auf Grund ihrer (taxativ oder) pauschalen Individualisierung Gegenstand der Entscheidung ist; denn die prozessuale Sperrwirkung eines Urteils erstreckt sich auch in diesen Fällen ausschließlich auf jene Einzelakte, die darin als historische Ereignisse individualisiert sind. 2) Bei nur teilweiser Aburteilung eines fortgesetzten Delikts sind dessen noch nicht erfaßten Teilakte weiterhin sowohl materiellrechtlich als auch prozessual vollauf erfaßbar, und zwar ebenfalls in ihrer Qualität als Einzelakte, diesfalls unter Beachtung allenfalls aktueller materiellrechtlicher Konsequenzen des Fortsetzungszusammenhangs, oder aber durch eine Entscheidung über das restliche fortgesetzte Delikt in seiner verbliebenen Gesamtheit (im Wege einer nunmehr pauschalierenden Teilakte): materiellrechtliche Doppelnatur des Teilaktes eines fortgesetzten Delikts. 3) Die Aburteilung eines fortgesetzten Delikts in seiner Gesamtheit trotz einer Beschränkung der Anklage auf Einzelfakten kann auch vom öffentlichen Ankläger nach § 281 Abs 1 Z 8 StPO angefochten werden; Ausscheidung (§ 57 StPO) und Verfolgungsvorbehalt (§ 263 Abs 2 StPO) sind trotz Fortsetzungszusammenhangs zulässig und wirksam.«
  Gelesen und nicht übernommen, siehe `Schuldspruch` (Sperrwirkung bei fortgesetzten Delikten, Ausscheidung und Verfolgungsvorbehalt).
* **OGH RS0096731** (`ECLI:AT:OGH0002:1976:RS0096731`, 9Os28/76 (9Os29/76); 12Os4/78; 10Os76/84; 10Os36/85 (10Os40/85); 14Os176/87; 14Os85/88 (14Os91/88); 14Os1/88; 15Os27/90 (15Os28/90 - 15Os320/90); 1990-04-24; zu § 264): »Scheidet in der Hauptverhandlung das Erstgericht Fakten aus und vertagt es diesbezüglich die Hauptverhandlung, während es über die restlichen Fakten ein Urteil fällt, und wird dann die Ausfertigung dieses Urteils gemeinsam mit jenem späteren Urteil, womit das Verfahren über die ausgeschiedenen Fakten beendet wurde, zugestellt, dann liegt eine dem § 263 Abs 2 StPO ähnliche prozessuale Lage vor. Die beiden Urteile sind daher in analoger Anwendung des letzten Satzes des § 264 Abs 2 StPO, der die Wiedervereinigung in höherer Instanz ermöglicht, so zu behandeln, als wäre sie zugleich in einer und derselben Hauptverhandlung verkündet worden.«
  Gerechnet in `urteileAlsGleichzeitigBehandelt` (Ausscheidung von Fakten, Vertagung und gemeinsame Zustellung der Ausfertigungen: die beiden Urteile sind in analoger Anwendung des letzten Satzes des § 264 Abs 2 zu behandeln, als wären sie zugleich ergangen; Entscheidung aus dem Jahr 1990).
* **OGH RS0086247** (`ECLI:AT:OGH0002:1985:RS0086247`, 10Os36/85; 1985-11-08; zu § 264): »Zusammenfassung von Freiheitsstrafen, Geldstrafen und Wertersatzstrafen, die in zwei gesonderten Urteilen über einen Angeklagten verhängt wurden, wenn die Rechtsmittelverfahren vereinigt wurden.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0086053** (`ECLI:AT:OGH0002:1969:RS0086053`, 12Os194/69; 12Os226/71; 12Os157/74; 9Os137/76; 1976-12-09; zu § 264): »Die Bestimmung des § 216 FinStrG ist eine Sonderbestimmung für das gerichtliche Verfahren wegen Finanzvergehen, die insoweit an die Stelle des § 265 StPO tritt und als lex specialis die Bestimmung des § 265 StPO verdrängt. Im Gegensatz zu der grundsätzlich auf jede Strafe anzuwendenden Bestimmung des § 265 StPO gilt § 216 FinStrG lediglich für Freiheitsstrafen. Wird demnach eine Geldstrafe verhängt, ist diese ohne Bezug auf das frühere Urteil auszusprechen; eine Geldstrafe ist unabhängig von der früheren Strafe zu verhängen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098571** (`ECLI:AT:OGH0002:1985:RS0098571`, 10Os36/85 (10Os40/85); 1985-09-24; zu § 264): »Stehen zwei erstinstanzliche Verfahren zueinander in einem subjektiv-objektiven Konnex, ist die Verbindung der Rechtsmittelverfahren hinsichtlich der in diesen Verfahren ergangenen Urteile möglich (vgl 9 Os 28, 29/76; 12 Os 4/78; 10 Os 76/84).«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0096765** (`ECLI:AT:OGH0002:1984:RS0096765`, 10Os76/84; 1984-10-09; zu § 264): »Verbindung zweier Rechtsmittelverfahren auch nach Erledigung der Nichtigkeitsbeschwerden möglich.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098777** (`ECLI:AT:OGH0002:1969:RS0098777`, 10Os25/67; 12Os37/83; 12Os1/08a (12Os2/08y); 13Os54/10f; 2010-08-19; zu § 263): »Bei der Beantwortung der Frage, ob es sich bei jener Tat, deren der Angeklagte in der Hauptverhandlung neu beschuldigt wird, um eine gegenüber der von der Anklageschrift erfassten strenger zu bestrafende Tat handelt, kommt es ausschließlich auf die abstrakte gesetzliche Strafdrohung an. Ob und inwieweit der für das frühere (den Gegenstand der schriftlichen Anklage bildende) Delikt vom Gesetz festgelegte Strafrahmen aus besonderen Gründen, etwa wegen der gebotenen Berücksichtigung einer in einem anderen Urteil ausgesprochenen Strafe gemäß dem § 265 StPO, im konkreten Fall nicht mehr voll ausgeschöpft werden kann, bleibt bei diesem Vergleich außer Betracht.«
  Gerechnet in `zustimmungDesAngeklagtenErforderlich` (für den Vergleich der Strafgesetze kommt es ausschließlich auf die abstrakte gesetzliche Strafdrohung an; Bedachtnahme auf andere Urteile nach § 31 StGB bleibt außer Betracht; Eingabe ist deshalb der Vergleich der abstrakten Strafdrohungen).

Gelesen und nicht übernommen:
* RS0107021 (OGH, zu § 261): Der Rechtssatz betrifft die Abgrenzung von Mord und absichtlicher schwerer Körperverletzung mit Todesfolge nach der inneren Tatseite; das ist eine materiellrechtliche Wertung, die in die Eingabe des Anschuldigungsbeweises einfließt, ohne eigene Rechenregel.
* RS0143685 (OGH, zu § 261): Es ordnet die Unzuständigkeitsentscheidung als Prognoseentscheidung ein und sagt, wann sie rechtsfehlerhaft ist (unrichtige Rechtsansicht, mangelhaftes Verfahren, willkürlicher Gebrauch des Prognoseermessens); das ist ein Maßstab der Nichtigkeitsbeschwerde ohne Rechenregel im Ablauf der Hauptverhandlung.
* RS0125315 (OGH, zu § 261): Es sagt, dass ein Unzuständigkeitsurteil kein Endurteil im Sinn des § 516 Abs 1 ist (teleologische Reduktion); das betrifft das Rechtsmittelrecht des Berufungsverfahrens und liegt außerhalb dieses Pakets.
* RS0119355 (OGH, zu § 261): Es bestimmt den Bezugspunkt der Zuständigkeitsprüfung (Tatsachen der Anklage, auch mit in der Hauptverhandlung hervorgetretenen Umständen, ohne Änderung des Prozessgegenstands); das ist ein Auslegungssatz zum Wortlaut des § 261 ohne eigene Voraussetzung.
* RS0098835 (OGH, zu § 261): Es betrifft das Bezirksgericht, das erst in der Hauptverhandlung zur Ansicht gelangt, die Tat begründe ein Vergehen; die Zuständigkeitsabgrenzung des Bezirksgerichts nach älterer Rechtslage (SSt 28/22) gehört nicht zum Schöffengericht des § 261.
* RS0132084 (OGH, zu § 263): Es sagt, dass diversionelles Vorgehen auch für eine durch Ausdehnung hinzugekommene Tat zulässig ist; die Voraussetzungen der Diversion rechnet `DiversionBestimmungen` (§§ 198 ff), der Rechtssatz fügt keine eigene Voraussetzung hinzu, die Ausdehnung als Eingabe bliebe ohne Wirkung.
* RS0133528 (OGH, zu § 263 Abs 2): Es sagt, dass das bloße Vorbehalten selbständiger Verfolgung keine Mitwirkung an der Entscheidung über die Fortführung des Verfahrens ist (§ 43 Abs 2 fünfter Fall, siehe `AusschliessungBefangenheit.ausschlussAbs2`); es verneint einen Fall der dortigen Eingabeliste ohne eigene Rechenregel.
* RS0098279 (OGH, zu § 263 Abs 1): Es sagt, dass § 221 Abs 1 Satz 1 durch eine Verurteilung wegen weiterer, erst in der Hauptverhandlung ausgedehnter Straftaten nicht verletzt wird; das ist eine Aussage zur Nichtigkeitsrüge ohne Voraussetzung im Ablauf.
* RS0086053 (OGH, zu § 264): Es betrifft § 265 in der Fassung von 1976 (Bedachtnahme auf frühere Strafen) und sagt, dass § 216 FinStrG für Freiheitsstrafen an dessen Stelle trat; der heutige § 265 regelt die bedingte Nachsicht des Strafrests, der Rechtssatz gehört zu einer älteren Fassung und ist nicht übernommen.
* RS0086247 (OGH, zu § 264): Es betrifft die Zusammenfassung von Strafen aus zwei gesonderten Urteilen bei vereinigten Rechtsmittelverfahren (materielle Strafenbildung, § 31 StGB), nicht den Ablauf nach § 264.
* RS0098571 und RS0096765 (OGH, zu § 264): Beide sagen, dass die Verbindung der Rechtsmittelverfahren bei subjektiv-objektivem Konnex der Verfahren und auch nach Erledigung der Nichtigkeitsbeschwerden möglich ist; eine Rechenregel hätte nur eine Eingabe (der Konnex), ihr Ergebnis wäre ein Alias von `vonWertungHinreichend`.

## Spannungen

Keine Spannung zwischen Gesetz und Rechtsprechung gefunden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beginn der Dreimonatsfrist in § 263 Abs 4:** Der Text sagt ‚in beiden Fällen‘ und nennt keinen Beginn (anders als § 261 Abs 2 Satz 1: ‚sobald dieses Urteil rechtskräftig ist‘). Das Modell nimmt den Tag, den der Aufrufer meldet, als Beginn.
* **‚Nur dann erforderlich‘ in § 263 Abs 1 Satz 2:** Das Modell liest den Satz als notwendige Bedingung: Ohne strengeres Strafgesetz ist die Zustimmung des Angeklagten nicht erforderlich (`ausgeschlossen`); bei strengerem Strafgesetz sagt der Satz für sich nichts (`nichtGeregelt`).
* **‚Auf sein Verlangen‘ in § 263 Abs 2:** Das Modell lässt den Vorbehalt vom Verlangen des Anklägers abhängen und nimmt ohne Vorbehalt den Schluss des Gesetzes selbst (‚außer welchem Falle … nicht mehr zulässig‘).
* **Monatsfristen und § 84:** Der Text nennt die Dreimonatsfristen ‚Fristen‘, ohne zu sagen, ob § 84 Abs 1 Z 5 sie auf den nächsten Werktag verschiebt; das Modell führt beide Enden (`endeMitOderOhneVerschiebung`), wie bei den übrigen Monatsfristen mit Verlust des Verfolgungsrechts (Muster `EinstellungFortfuehrung`).

## Befunde

* **Unzuständigkeit (`unzustaendigkeit_beispiele_261`):** Der Anschuldigungsbeweis verlangt Anklagedichte und rechtmäßig vorgekommene Beweismittel; die Staatsanwaltschaft hat drei Monate ab Rechtskraft; ohne genügende Handlung geht das Verfolgungsrecht mit dem Fristende verloren.
* **Geänderter Gesichtspunkt (`gesichtspunkt_beispiele_262`):** Wer wegen einer anderen Tat verurteilt werden soll, ist zuvor zu hören; die Frage des Vorsitzenden allein genügt nicht; die Nichtigkeit besteht bei verschiedenen Tatbildern ohne Belehrung.
* **Ausdehnung (`ausdehnung_beispiele_263`):** Die Ausdehnung ist bei Offizialdelikten auf Antrag des Staatsanwalts oder des Opfers möglich, sonst nur auf Begehren des zur Privatanklage Berechtigten; die Zustimmung des Angeklagten braucht es nur bei strengerem Strafgesetz; ohne Vorbehalt ist die Verfolgung wegen der hinzugekommenen Tat nicht mehr zulässig.
* **Vorbehalt und Rechtsmittel (`vorbehalt_beispiele_264`):** Der Vorbehalt hindert die Vollstreckung nicht; bei Aufschub sind beide Urteile für Rechtsmittel wie gleichzeitig gefällt zu behandeln.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Das Modell rechnet nicht, ob die Zuständigkeit des Geschworenengerichts im Einzelfall gegeben ist.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 73 Mutanten, 58 gültig, 52 getötet, 6 überlebt, 15 ungültig. Alle Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (kommutativ, auch mit ‚offen‘); sie sind gleichwertig. Definitionen ohne gültigen Mutanten: `beweisaufnahmeVorUnzustaendigkeitNoetig`, `handlungGenuegt`, `neueAnklageschriftNoetig`, `urspruenglicheAnklageschriftZuVerlesen`, `schutzzweckDesParagraph262Erfuellt`, `nichtigkeitNachZ8`, `vorbereitungsfristAnspruch`, `zustimmungDesAngeklagtenErforderlich`, `handlungNach263Abs4Genuegt`.

## Nicht modelliert

* Die Zuständigkeitsabgrenzung zum Geschworenengericht im Einzelnen (§§ 31 f) und die Rechtsmittel gegen Unzuständigkeitsurteile.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 261, 262, 263, 264 StPO, OGH RS0098830, RS0124012, RS0124014, RS0098095, RS0124013, RS0113755, RS0121419, RS0126786, RS0123609, RS0120025, RS0098367, RS0111828, RS0128975, RS0098777, RS0096731 | `unzustaendigkeit_beispiele_261`, `gesichtspunkt_beispiele_262`, `ausdehnung_beispiele_263`, `vorbehalt_beispiele_264`

namespace AustrianLawLean.StPO.UnzustaendigkeitAusdehnung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 261: Unzuständigkeit des Schöffengerichts -/

/-- Rechtsprechung (RS0124012, RS0124014, RS0098095) zu § 261: Für den Ausspruch der Unzuständigkeit genügt der Anschuldigungsbeweis, also die Verdachtsdichte, die den Ankläger zur Erhebung der Anklage berechtigt (ein dringender Verdacht ist nicht erforderlich, ein voller Schuldbeweis nicht nötig); als Kriterien dürfen nur in der Hauptverhandlung rechtmäßig vorgekommene Beweismittel herangezogen werden. Beide Voraussetzungen sind nötig (Wertung `ja`, wenn beide `ja` sind; `nein`, wenn eine `nein` ist).
    * Rechtsprechung zu § 261. -/
def anschuldigungsbeweis (verdachtsdichteWieBeiAnklageerhebung rechtmaessigVorgekommeneBeweismittel : Wertung) : Wertung :=
  Wertung.und verdachtsdichteWieBeiAnklageerhebung rechtmaessigVorgekommeneBeweismittel

/-- § 261 Abs 1 mit RS0098830: Erachtet das Schöffengericht, dass die der Anklage zugrunde liegenden Tatsachen an sich oder in Verbindung mit den in der Hauptverhandlung hervorgetretenen Umständen eine zur Zuständigkeit des Geschworenengerichts gehörige strafbare Handlung begründen, so spricht es seine Unzuständigkeit aus. Zwei Voraussetzungen sind Eingabe: die Tatsachen begründen eine zur Zuständigkeit des Geschworenengerichts gehörige strafbare Handlung (Wertung), und die Verdachtslage hat sich zum Anschuldigungsbeweis verdichtet (bloße Zweifel reichen nicht hin). Sind beide gegeben (`ja`), ist die Unzuständigkeit auszusprechen (`besteht`); fehlt eine (`nein`), nicht (`ausgeschlossen`).
    * @key p261/abs1 -/
def unzustaendigkeitAuszusprechen (tatsachenBegruendenGeschworenengerichtsdelikt anschuldigungsbeweisVorhanden : Wertung) : Ausgang :=
  vonWertungAusloesend (Wertung.und tatsachenBegruendenGeschworenengerichtsdelikt anschuldigungsbeweisVorhanden)

/-- Rechtsprechung (RS0124013) zu § 261: Vor einem Unzuständigkeitsurteil bedarf es weder einer vollständigen Beweisaufnahme zum angeklagten Sachverhalt noch der Durchführung von Kontrollbeweisen, wenn der auf die Qualifikation bezogene Verdacht anklagetauglich ist (`ja` ergibt `ausgeschlossen`: die Beweisaufnahme ist nicht nötig); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 261. -/
def beweisaufnahmeVorUnzustaendigkeitNoetig (verdachtAnklagetauglich : Wertung) : Ausgang :=
  match verdachtAnklagetauglich with
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- § 261 Abs 2 Satz 1 und § 263 Abs 4 (jeweils drei Monate): Das Ende der Dreimonatsfrist ab dem Beginn (Rechtskraft des Unzuständigkeitsurteils, bei § 263 der vom Aufrufer gemeldete Tag), `Datum.plusMonate`; die Verschiebung nach § 84 Abs 1 Z 5 ist offen, das Ergebnis führt beide Enden (`endeMitOderOhneVerschiebung`, wie bei den übrigen Monatsfristen mit Verlust des Verfolgungsrechts).
    * @key p261/abs2/satz1
    * @key p263/abs4 -/
def dreimonatsfristEnde (k : Fristkalender) (beginn : { d : Datum // d.gueltig = true }) : Ende :=
  endeMitOderOhneVerschiebung k (beginn.val.plusMonate 3).toTag

/-- Was die Staatsanwaltschaft nach dem rechtskräftigen Unzuständigkeitsurteil tut. -/
inductive Staatsanwaltshandlung where
  /-- Sie führt das Ermittlungsverfahren fort. -/
  | fortfuehrungDesErmittlungsverfahrens
  /-- Sie beantragt die Anordnung der Hauptverhandlung vor dem Geschworenengericht. -/
  | antragAufHauptverhandlungVorDemGeschworenengericht
  /-- Sie tut nichts. -/
  | nichts
  deriving DecidableEq, Repr

/-- § 261 Abs 2 Satz 1: Die Staatsanwaltschaft hat das Ermittlungsverfahren fortzuführen oder die Anordnung der Hauptverhandlung vor dem Geschworenengericht zu beantragen, wenn weitere Ermittlungen nicht erforderlich sind. Die Fortführung genügt (`besteht`); der Antrag genügt, wenn weitere Ermittlungen nicht erforderlich sind (`ja` für nicht erforderlich: `besteht`; sonst `nichtGeregelt`); ohne Handlung `nichtGeregelt`.
    * @key p261/abs2/satz1 -/
def handlungGenuegt (h : Staatsanwaltshandlung) (weitereErmittlungenErforderlich : Wertung) : Ausgang :=
  match h with
  | .fortfuehrungDesErmittlungsverfahrens => .besteht
  | .antragAufHauptverhandlungVorDemGeschworenengericht => vonWertungHinreichend (Wertung.nicht weitereErmittlungenErforderlich)
  | .nichts => .nichtGeregelt

/-- § 261 Abs 2 Satz 1: Binnen der Dreimonatsfrist hat die Handlung bei sonstigem Verlust des Verfolgungsrechts zu erfolgen: Fehlt eine genügende Handlung (`false`) und ist das Fristende überschritten (`rechtzeitig` ergibt `nein`), besteht der Verlust (`besteht`); bei offenem Fristende bleibt es `offen`; mit genügender Handlung ist er nicht geregelt (`nichtGeregelt`). Die Eingabe ist das Ende von `dreimonatsfristEnde`.
    * @key p261/abs2/satz1 -/
def verlustDesVerfolgungsrechts (e : Ende) (heute : Tag) (genuegendeHandlungInDerFrist : Bool) : Ausgang :=
  if genuegendeHandlungInDerFrist then .nichtGeregelt else vonWertungHinreichend (Wertung.nicht (e.rechtzeitig heute))

/-- § 261 Abs 2 Satz 2 (erster Teil): Im ersten Falle (Fortführung des Ermittlungsverfahrens) muss eine neue Anklageschrift eingebracht werden (`besteht`); sonst sagt der Satz dazu nichts (`nichtGeregelt`).
    * @key p261/abs2/satz2 -/
def neueAnklageschriftNoetig : Staatsanwaltshandlung → Ausgang
  | .fortfuehrungDesErmittlungsverfahrens => .besteht
  | _ => .nichtGeregelt

/-- § 261 Abs 2 Satz 2 (zweiter Teil): Außer diesem Fall ist bei der neuen Hauptverhandlung die ursprüngliche Anklageschrift und der Ausspruch des Schöffengerichts zu verlesen (`besteht` beim Antrag auf Anordnung der Hauptverhandlung; sonst `nichtGeregelt`).
    * @key p261/abs2/satz2 -/
def urspruenglicheAnklageschriftZuVerlesen : Staatsanwaltshandlung → Ausgang
  | .antragAufHauptverhandlungVorDemGeschworenengericht => .besteht
  | _ => .nichtGeregelt

/-- Beispiele zu § 261: Der Anschuldigungsbeweis braucht beide Voraussetzungen, die Unzuständigkeit zusätzlich die Tatsachen, die ein Geschworenengerichtsdelikt begründen; die Frist ab 10. Dezember 2026 endet am 10. März 2027 (Mittwoch), ab 13. Dezember 2026 liegt das rechnerische Ende auf Samstag, dem 13. März 2027, mit Verschiebung auf Montag, den 15. März; ohne genügende Handlung geht das Verfolgungsrecht nach dem Fristende verloren. -/
theorem unzustaendigkeit_beispiele_261 :
    anschuldigungsbeweis .ja .ja = .ja ∧ anschuldigungsbeweis .ja .nein = .nein ∧ anschuldigungsbeweis .nein .ja = .nein ∧
    anschuldigungsbeweis .ja .offen = .offen ∧
    unzustaendigkeitAuszusprechen .ja (anschuldigungsbeweis .ja .ja) = .besteht ∧ unzustaendigkeitAuszusprechen .ja (anschuldigungsbeweis .ja .nein) = .ausgeschlossen ∧
    unzustaendigkeitAuszusprechen .nein (anschuldigungsbeweis .ja .ja) = .ausgeschlossen ∧
    unzustaendigkeitAuszusprechen .ja .offen = .offen ∧ unzustaendigkeitAuszusprechen .offen .ja = .offen ∧ unzustaendigkeitAuszusprechen .nein .offen = .ausgeschlossen ∧
    beweisaufnahmeVorUnzustaendigkeitNoetig .ja = .ausgeschlossen ∧ beweisaufnahmeVorUnzustaendigkeitNoetig .nein = .nichtGeregelt ∧
    beweisaufnahmeVorUnzustaendigkeitNoetig .offen = .offen ∧
    dreimonatsfristEnde (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ = .am (tagNr 2027 3 10) ∧
    dreimonatsfristEnde (argKalender .offen) ⟨⟨2026, 12, 13⟩, by decide⟩ = .offen (tagNr 2027 3 13) (tagNr 2027 3 15) ∧
    handlungGenuegt .fortfuehrungDesErmittlungsverfahrens .ja = .besteht ∧
    handlungGenuegt .antragAufHauptverhandlungVorDemGeschworenengericht .nein = .besteht ∧
    handlungGenuegt .antragAufHauptverhandlungVorDemGeschworenengericht .ja = .nichtGeregelt ∧
    handlungGenuegt .antragAufHauptverhandlungVorDemGeschworenengericht .offen = .offen ∧
    handlungGenuegt .nichts .nein = .nichtGeregelt ∧
    verlustDesVerfolgungsrechts (.am (tagNr 2027 3 10)) (tagNr 2027 3 11) false = .besteht ∧
    verlustDesVerfolgungsrechts (.am (tagNr 2027 3 10)) (tagNr 2027 3 10) false = .nichtGeregelt ∧
    verlustDesVerfolgungsrechts (.am (tagNr 2027 3 10)) (tagNr 2027 3 11) true = .nichtGeregelt ∧
    verlustDesVerfolgungsrechts (.offen (tagNr 2027 3 13) (tagNr 2027 3 15)) (tagNr 2027 3 14) false = .offen ∧
    verlustDesVerfolgungsrechts (.offen (tagNr 2027 3 13) (tagNr 2027 3 15)) (tagNr 2027 3 16) false = .besteht ∧
    neueAnklageschriftNoetig .fortfuehrungDesErmittlungsverfahrens = .besteht ∧
    neueAnklageschriftNoetig .antragAufHauptverhandlungVorDemGeschworenengericht = .nichtGeregelt ∧
    urspruenglicheAnklageschriftZuVerlesen .antragAufHauptverhandlungVorDemGeschworenengericht = .besteht ∧
    urspruenglicheAnklageschriftZuVerlesen .fortfuehrungDesErmittlungsverfahrens = .nichtGeregelt := by
  decide +kernel

/-! ## § 262: Geänderter rechtlicher Gesichtspunkt -/

/-- § 262 Satz 1 (erster Teil): Erachtet das Schöffengericht, dass die der Anklage zugrunde liegenden Tatsachen eine andere als die in der Anklage bezeichnete, nicht einem Gericht höherer Ordnung vorbehaltene strafbare Handlung begründen, so hat es die Beteiligten des Verfahrens über den geänderten rechtlichen Gesichtspunkt zu hören (hinreichende Bedingung: beide Voraussetzungen, `besteht`; sonst `nichtGeregelt`).
    * @key p262/t1/satz1 -/
def anhoerungNoetig (begruendetAndereStrafbareHandlung einemGerichtHoehererOrdnungVorbehalten : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und begruendetAndereStrafbareHandlung (Wertung.nicht einemGerichtHoehererOrdnungVorbehalten))

/-- § 262 Satz 1 (zweiter Teil): Das Gericht hat über einen allfälligen Vertagungsantrag zu entscheiden: Ist die Anhörung nötig und wurde ein Antrag gestellt, besteht die Pflicht (`besteht`; bei offener Anhörung `offen`); sonst `nichtGeregelt`. Eingabe ist der Ausgang von `anhoerungNoetig`.
    * @key p262/t1/satz1 -/
def ueberVertagungsantragZuEntscheiden (anhoerung : Ausgang) (vertagungsantragGestellt : Bool) : Ausgang :=
  match anhoerung with
  | .besteht => if vertagungsantragGestellt then .besteht else .nichtGeregelt
  | .offen => if vertagungsantragGestellt then .offen else .nichtGeregelt
  | _ => .nichtGeregelt

/-- § 262 Satz 2: Das Urteil schöpft es nach seiner rechtlichen Überzeugung, ohne an die in der Anklageschrift enthaltene Bezeichnung der Tat gebunden zu sein. Hat das Gericht eine von der Bezeichnung der Tat in der Anklageschrift abweichende rechtliche Überzeugung (Wertung), ist die Bindung an die Bezeichnung ausgeschlossen (`ausgeschlossen`); Eingabe ist das Ergebnis von `Schuldspruch.gerichtGebundenAn` für die rechtliche Beurteilung durch den Ankläger (RS0097725). Hat es keine abweichende Überzeugung, sagt der Satz nichts (`nichtGeregelt`).
    * @key p262/t1/satz2 -/
def bindungAnBezeichnungDerTat (gerichtHatAbweichendeRechtlicheUeberzeugung : Wertung) (bindungAnRechtlicheBeurteilungNachParagraph267 : Ausgang) : Ausgang :=
  match gerichtHatAbweichendeRechtlicheUeberzeugung with
  | .ja => bindungAnRechtlicheBeurteilungNachParagraph267
  | .nein => .nichtGeregelt
  | .offen => if bindungAnRechtlicheBeurteilungNachParagraph267 = .nichtGeregelt then .nichtGeregelt else .offen

/-- Was getan wurde, um den Schutzzweck des § 262 zu erfüllen. -/
inductive Schutzzweckmassnahme where
  /-- Der Ankläger hat in der Hauptverhandlung abweichend beurteilt. -/
  | abweichendeBeurteilungDesAnklaegersInDerHauptverhandlung
  /-- Der geänderte Gesichtspunkt wurde im Rechtsmittelverfahren erörtert (neu durchzuführendes Verfahren nach Urteilsaufhebung). -/
  | erorterungImRechtsmittelverfahren
  /-- Nur die Frage des Vorsitzenden nach § 245 Abs 1 Satz 1 wurde gestellt. -/
  | frageDesVorsitzendenNachParagraph245Allein
  /-- Nichts davon. -/
  | keine
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0113755, RS0123609) zu § 262: Die abweichende Beurteilung durch den Ankläger in der Hauptverhandlung wird dem Schutzzweck gerecht, ebenso die Erörterung im Rechtsmittelverfahren, die im neu durchzuführenden Verfahren keiner neuerlichen Erörterung bedarf (`besteht`); die Frage des Vorsitzenden nach § 245 Abs 1 Satz 1 für sich allein genügt nicht (`ausgeschlossen`); ohne Maßnahme sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 262. -/
def schutzzweckDesParagraph262Erfuellt : Schutzzweckmassnahme → Ausgang
  | .abweichendeBeurteilungDesAnklaegersInDerHauptverhandlung | .erorterungImRechtsmittelverfahren => .besteht
  | .frageDesVorsitzendenNachParagraph245Allein => .ausgeschlossen
  | .keine => .nichtGeregelt

/-- Rechtsprechung (RS0113755) zu § 262: Wird der Angeklagte, ohne vom Gesamtsachverhalt der Anklage abzugehen, statt der im Anklagetenor genannten Tat einer anderen Tat schuldig gesprochen, muss dem Schutzzweck des § 262 zuvor entsprochen worden sein (hinreichende Bedingung: andere Tat `ja` und unveränderter Gesamtsachverhalt, dann `besteht`; sonst `nichtGeregelt`).
    * Rechtsprechung zu § 262. -/
def anhoerungVorAbweichungNoetig (andereTatSchuldiggesprochen : Wertung) (gesamtsachverhaltUnveraendert : Bool) : Ausgang :=
  if gesamtsachverhaltUnveraendert then vonWertungHinreichend andereTatSchuldiggesprochen else .nichtGeregelt

/-- Rechtsprechung (RS0121419, RS0126786) zu § 262: Wird der Angeklagte einer gegenüber dem inkriminierten Sachverhalt anderen Tat im materiellen Sinn schuldig erkannt und decken sich die Tatbilder nicht (`nein`), liegt der Nichtigkeitsgrund der Z 8 vor, wenn dem Schutzzweck nicht entsprochen wurde (`besteht`); war ihm entsprochen, sagt der Rechtssatz nichts (`nichtGeregelt`, kein Umkehrschluss). Decken sich die Tatbilder (`ja`), liegt es am Beschwerdeführer, plausibel zu machen, dass er eine andere Verteidigungsstrategie gewählt hätte: ohne dieses Vorbringen (`nein`) ist die Nichtigkeit nicht darzustellen (`ausgeschlossen`), mit ihm sagt der Rechtssatz nichts (`nichtGeregelt`). Eingabe schutzzweck ist der Ausgang von `schutzzweckDesParagraph262Erfuellt`.
    * Rechtsprechung zu § 262. -/
def nichtigkeitNachZ8 (tatbilderUeberdecken : Wertung) (schutzzweck : Ausgang) (vorbringenMachtPlausibel : Wertung) : Ausgang :=
  match tatbilderUeberdecken with
  | .nein => (match schutzzweck with | .besteht => .nichtGeregelt | .offen => .offen | _ => .besteht)
  | .ja => (match vorbringenMachtPlausibel with | .nein => .ausgeschlossen | .ja => .nichtGeregelt | .offen => .offen)
  | .offen => .offen

/-- Rechtsprechung (RS0120025) zu § 262: Wurde ein zugunsten des Angeklagten sprechender erheblicher Tatumstand im gesamten Strafverfahren nie in Zweifel gezogen, wurde dazu keine Frage gestellt und kein Beweisverfahren abgewickelt, und erachtet das Gericht ihn gleichwohl für nicht gegeben, hat es den Angeklagten bei sonstiger Nichtigkeit darauf hinzuweisen (hinreichende Bedingung: alle fünf Wertungen `ja`, dann `besteht`; sonst `nichtGeregelt`).
    * Rechtsprechung zu § 262. -/
def hinweispflichtBeiUnstrittigemTatumstand (zugunstenDesAngeklagtenErheblich nieInZweifelGezogen keineFrageGestellt keinBeweisverfahren gerichtErachtetNichtGegeben : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und zugunstenDesAngeklagtenErheblich
    (Wertung.und nieInZweifelGezogen (Wertung.und keineFrageGestellt (Wertung.und keinBeweisverfahren gerichtErachtetNichtGegeben))))

/-- Welche Änderung der Anklage vorlag. -/
inductive Anklageaenderung where
  /-- Ausdehnung der Anklage in der Hauptverhandlung nach § 263. -/
  | ausdehnungNachParagraph263
  /-- Bloße Anklagemodifizierung, die die Tatidentität unberührt lässt. -/
  | modifizierungOhneAenderungDerTatidentitaet
  /-- Eine andere Änderung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098367) zu § 262: Bei der Ausdehnung der Anklage nach § 263 besteht ebenso wenig ein Recht des Angeklagten auf Wahrung einer Vorbereitungsfrist wie bei einer bloßen Anklagemodifizierung, die die Tatidentität unberührt lässt (`ausgeschlossen`); dem Angeklagten bleibt der begründete Antrag auf Wiedereröffnung des Beweisverfahrens oder Vertagung (siehe `SchlussvortraegeBeratung.wiedereroeffnungMoeglich`). Für andere Änderungen sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 262. -/
def vorbereitungsfristAnspruch : Anklageaenderung → Ausgang
  | .ausdehnungNachParagraph263 | .modifizierungOhneAenderungDerTatidentitaet => .ausgeschlossen
  | .sonstige => .nichtGeregelt

/-- Beispiele zu § 262: Die Anhörung ist bei einer anderen, nicht höher vorbehaltenen strafbaren Handlung nötig; über einen Vertagungsantrag ist zu entscheiden; die Bezeichnung der Tat in der Anklageschrift bindet nicht; die Frage des Vorsitzenden allein genügt nicht; die Nichtigkeit nach Z 8 besteht bei verschiedenen Tatbildern ohne Erfüllung des Schutzzwecks (war er erfüllt, sagt der Rechtssatz nichts); ohne Vorbringen bei überdeckenden Tatbildern ist sie nicht darzustellen; kein Recht auf eine Vorbereitungsfrist bei Ausdehnung. -/
theorem gesichtspunkt_beispiele_262 :
    anhoerungNoetig .ja .nein = .besteht ∧ anhoerungNoetig .ja .ja = .nichtGeregelt ∧ anhoerungNoetig .nein .nein = .nichtGeregelt ∧
    anhoerungNoetig .ja .offen = .offen ∧
    ueberVertagungsantragZuEntscheiden (anhoerungNoetig .ja .nein) true = .besteht ∧
    ueberVertagungsantragZuEntscheiden (anhoerungNoetig .ja .nein) false = .nichtGeregelt ∧
    ueberVertagungsantragZuEntscheiden (anhoerungNoetig .ja .offen) true = .offen ∧
    ueberVertagungsantragZuEntscheiden (anhoerungNoetig .ja .offen) false = .nichtGeregelt ∧
    ueberVertagungsantragZuEntscheiden (anhoerungNoetig .nein .nein) true = .nichtGeregelt ∧
    bindungAnBezeichnungDerTat .ja (Schuldspruch.gerichtGebundenAn .rechtlicheBeurteilungDurchDenAnklaeger) = .ausgeschlossen ∧
    bindungAnBezeichnungDerTat .nein (Schuldspruch.gerichtGebundenAn .rechtlicheBeurteilungDurchDenAnklaeger) = .nichtGeregelt ∧
    bindungAnBezeichnungDerTat .offen (Schuldspruch.gerichtGebundenAn .rechtlicheBeurteilungDurchDenAnklaeger) = .offen ∧
    bindungAnBezeichnungDerTat .ja (Schuldspruch.gerichtGebundenAn .individualisierterSachverhalt) = .besteht ∧
    schutzzweckDesParagraph262Erfuellt .abweichendeBeurteilungDesAnklaegersInDerHauptverhandlung = .besteht ∧
    schutzzweckDesParagraph262Erfuellt .erorterungImRechtsmittelverfahren = .besteht ∧
    schutzzweckDesParagraph262Erfuellt .frageDesVorsitzendenNachParagraph245Allein = .ausgeschlossen ∧
    schutzzweckDesParagraph262Erfuellt .keine = .nichtGeregelt ∧
    anhoerungVorAbweichungNoetig .ja true = .besteht ∧ anhoerungVorAbweichungNoetig .ja false = .nichtGeregelt ∧
    anhoerungVorAbweichungNoetig .nein true = .nichtGeregelt ∧ anhoerungVorAbweichungNoetig .offen true = .offen ∧
    nichtigkeitNachZ8 .nein (schutzzweckDesParagraph262Erfuellt .frageDesVorsitzendenNachParagraph245Allein) .nein = .besteht ∧
    nichtigkeitNachZ8 .nein (schutzzweckDesParagraph262Erfuellt .keine) .nein = .besteht ∧
    nichtigkeitNachZ8 .nein (schutzzweckDesParagraph262Erfuellt .erorterungImRechtsmittelverfahren) .ja = .nichtGeregelt ∧
    nichtigkeitNachZ8 .nein .offen .ja = .offen ∧
    nichtigkeitNachZ8 .ja .besteht .nein = .ausgeschlossen ∧ nichtigkeitNachZ8 .ja .besteht .ja = .nichtGeregelt ∧
    nichtigkeitNachZ8 .ja .besteht .offen = .offen ∧ nichtigkeitNachZ8 .offen .besteht .ja = .offen ∧
    hinweispflichtBeiUnstrittigemTatumstand .ja .ja .ja .ja .ja = .besteht ∧
    hinweispflichtBeiUnstrittigemTatumstand .ja .ja .ja .ja .nein = .nichtGeregelt ∧
    hinweispflichtBeiUnstrittigemTatumstand .nein .ja .ja .ja .ja = .nichtGeregelt ∧
    hinweispflichtBeiUnstrittigemTatumstand .ja .nein .ja .ja .ja = .nichtGeregelt ∧
    hinweispflichtBeiUnstrittigemTatumstand .ja .ja .nein .ja .ja = .nichtGeregelt ∧
    hinweispflichtBeiUnstrittigemTatumstand .ja .ja .ja .nein .ja = .nichtGeregelt ∧
    hinweispflichtBeiUnstrittigemTatumstand .ja .ja .ja .ja .offen = .offen ∧
    vorbereitungsfristAnspruch .ausdehnungNachParagraph263 = .ausgeschlossen ∧
    vorbereitungsfristAnspruch .modifizierungOhneAenderungDerTatidentitaet = .ausgeschlossen ∧
    vorbereitungsfristAnspruch .sonstige = .nichtGeregelt := by
  decide

/-! ## § 263: Ausdehnung der Anklage in der Hauptverhandlung -/

/-- Wer die Ausdehnung beantragt. -/
inductive Antragsteller where
  | staatsanwalt
  | opfer
  | zurPrivatanklageBerechtigter
  /-- Eine andere Person als Staatsanwalt, Opfer und zur Privatanklage Berechtigter. -/
  | andere
  deriving DecidableEq, Repr

/-- § 263 Abs 1 Satz 1 mit RS0111828: Wird der Angeklagte bei der Hauptverhandlung noch einer anderen Tat beschuldigt, kann das Schöffengericht, wenn sie von Amts wegen zu verfolgen ist, auf Antrag des Staatsanwalts oder des Opfers (`besteht`), in anderen Fällen aber nur auf Begehren des zur Privatanklage Berechtigten die Verhandlung und das Urteil auf diese Tat ausdehnen: In anderen Fällen ist die Ausdehnung auf Antrag eines anderen ausgeschlossen (`ausgeschlossen`, ‚nur‘). Bei einer von Amts wegen zu verfolgenden Tat sagt der Satz zu anderen Antragstellern nichts (`nichtGeregelt`). Nach RS0111828 kommen die Sonderbestimmungen des § 263 nur zum Tragen, wenn die Verhandlung in Gegenwart des Beschuldigten stattfindet (notwendige Bedingung: sonst `ausgeschlossen`).
    * @key p263/abs1/satz1 -/
def ausdehnungMoeglich (a : Antragsteller) (vonAmtsWegenZuVerfolgen angeklagterAnwesend : Bool) : Ausgang :=
  if !angeklagterAnwesend then .ausgeschlossen
  else if vonAmtsWegenZuVerfolgen then (match a with | .staatsanwalt | .opfer => .besteht | _ => .nichtGeregelt)
  else (match a with | .zurPrivatanklageBerechtigter => .besteht | _ => .ausgeschlossen)

/-- § 263 Abs 1 Satz 2: Die Zustimmung des Angeklagten ist nur dann erforderlich, wenn er bei seiner Verurteilung wegen dieser Tat unter ein strengeres als das Strafgesetz fiele, das auf die in der Anklageschrift angeführte strafbare Handlung anzuwenden wäre. Ohne strengeres Strafgesetz ist sie nicht erforderlich (`ausgeschlossen`, ‚nur dann‘); mit ihm sagt der Satz für sich nichts (`nichtGeregelt`). Nach RS0098777 kommt es für den Vergleich ausschließlich auf die abstrakte gesetzliche Strafdrohung an, nicht darauf, ob der Strafrahmen im Einzelfall wegen einer anderen Strafe (§ 31 StGB) nicht mehr ausgeschöpft werden kann; die Eingabe ist deshalb dieser Vergleich der abstrakten Strafdrohungen.
    * @key p263/abs1/satz2 -/
def zustimmungDesAngeklagtenErforderlich (strengereAbstrakteStrafdrohung : Wertung) : Ausgang :=
  vonWertungNotwendig strengereAbstrakteStrafdrohung

/-- § 263 Abs 2 (erster Teil): Verweigert in einem solchen Falle der Angeklagte seine Zustimmung zur sofortigen Aburteilung oder kann nicht sofort geurteilt werden, weil eine sorgfältigere Vorbereitung nötig erscheint oder weil das Schöffengericht zur Aburteilung nicht zuständig ist (RS0128975: auch das Bezirksgericht), so hat sich das Urteil auf den Gegenstand der Anklage zu beschränken. ‚In einem solchen Falle‘ meint den Fall des Abs 1 Satz 2, in dem die Zustimmung erforderlich ist: Die Verweigerung zählt nur, wenn die Zustimmung erforderlich war. Eingabe ist das Ergebnis von `zustimmungDesAngeklagtenErforderlich` (`ausgeschlossen`: nicht erforderlich, die Verweigerung bleibt ohne Wirkung; `offen`: offen). Hinreichende Bedingung: eine der drei Voraussetzungen, dann `besteht`; sonst `nichtGeregelt`.
    * @key p263/abs2 -/
def urteilBeschraenktSich (zustimmungErforderlich : Ausgang) (zustimmungVerweigert sorgfaeltigereVorbereitungNoetig gerichtNichtZustaendig : Wertung) : Ausgang :=
  let verweigerungMassgebend : Wertung :=
    Wertung.und (match zustimmungErforderlich with | .ausgeschlossen => .nein | .offen => .offen | _ => .ja) zustimmungVerweigert
  vonWertungHinreichend (Wertung.oder verweigerungMassgebend (Wertung.oder sorgfaeltigereVorbereitungNoetig gerichtNichtZustaendig))

/-- § 263 Abs 2 (zweiter Teil): Dem Ankläger ist auf sein Verlangen die selbständige Verfolgung wegen der hinzugekommenen Tat vorzubehalten: Ist das Urteil auf den Anklagegegenstand beschränkt und verlangt der Ankläger es, besteht die Pflicht (`besteht`; bei offener Beschränkung `offen`); sonst `nichtGeregelt`. Eingabe ist der Ausgang von `urteilBeschraenktSich`.
    * @key p263/abs2 -/
def vorbehaltGebuehrt (beschraenkt : Ausgang) (anklaegerVerlangtEs : Bool) : Ausgang :=
  match beschraenkt with
  | .besteht => if anklaegerVerlangtEs then .besteht else .nichtGeregelt
  | .offen => if anklaegerVerlangtEs then .offen else .nichtGeregelt
  | _ => .nichtGeregelt

/-- § 263 Abs 2 (letzter Teil): Ohne Vorbehalt ist wegen der hinzugekommenen Tat eine Verfolgung nicht mehr zulässig (`ausgeschlossen`, wenn das Urteil beschränkt ist und die Verfolgung nicht vorbehalten wurde); mit Vorbehalt sagt der Satz nichts (`nichtGeregelt`). Eingabe ist der Ausgang von `urteilBeschraenktSich`.
    * @key p263/abs2 -/
def verfolgungWegenHinzugekommenerTatZulaessig (beschraenkt : Ausgang) (verfolgungVorbehalten : Bool) : Ausgang :=
  match beschraenkt with
  | .besteht => if verfolgungVorbehalten then .nichtGeregelt else .ausgeschlossen
  | .offen => if verfolgungVorbehalten then .nichtGeregelt else .offen
  | _ => .nichtGeregelt

/-- § 263 Abs 3: Nach Umständen kann das Schöffengericht, wenn es über die hinzugekommene Tat nicht sofort aburteilt, die Hauptverhandlung abbrechen und die Entscheidung über alle dem Angeklagten zur Last fallenden Straftaten einer neuen Hauptverhandlung vorbehalten (hinreichende Bedingung bei Nichtaburteilung und Angemessenheit nach den Umständen: `besteht`; sonst `nichtGeregelt`).
    * @key p263/abs3 -/
def abbruchDerHauptverhandlung (hinzugekommeneTatNichtSofortAbgeurteilt : Bool) (nachUmstaendenAngezeigt : Wertung) : Ausgang :=
  if hinzugekommeneTatNichtSofortAbgeurteilt then vonWertungHinreichend nachUmstaendenAngezeigt else .nichtGeregelt

/-- Die Handlungen, mit denen der Ankläger nach § 263 Abs 4 binnen dreier Monate das Verfolgungsrecht wahrt. -/
inductive Handlung263Abs4 where
  /-- Der Rücktritt von der Verfolgung (§ 209 Abs 1). -/
  | ruecktrittVonDerVerfolgung
  /-- Die Einbringung der Anklage. -/
  | anklageEinbringen
  /-- Die Fortführung des Ermittlungsverfahrens. -/
  | ermittlungsverfahrenFortfuehren
  /-- Keine dieser Handlungen. -/
  | keine
  deriving DecidableEq, Repr

/-- § 263 Abs 4 (Handlungen): In beiden Fällen muss der Ankläger binnen dreier Monate bei sonstigem Verlust des Verfolgungsrechts von der Verfolgung zurücktreten (§ 209 Abs 1), die Anklage einbringen oder das Ermittlungsverfahren fortführen. Die Anklage und die Fortführung genügen (`besteht`); der Rücktritt genügt, soweit er nach § 209 Abs 1 möglich ist: Eingabe ist das Ergebnis von `DiversionBestimmungen.weg` für den Rücktritt (die Anklage ist für die hinzugekommene Tat noch nicht eingebracht; `besteht`, wenn die Staatsanwaltschaft nach dem 11. Hauptstück vorgeht). Ohne eine der Handlungen sagt der Satz nichts (`nichtGeregelt`).
    * @key p263/abs4 -/
def handlungNach263Abs4Genuegt (h : Handlung263Abs4) (ruecktrittNach209Abs1 : Ausgang) : Ausgang :=
  match h with
  | .ruecktrittVonDerVerfolgung => ruecktrittNach209Abs1
  | .anklageEinbringen | .ermittlungsverfahrenFortfuehren => .besteht
  | .keine => .nichtGeregelt

/-- § 263 Abs 4 (Verlust): Hat der Ankläger nicht binnen dreier Monate eine genügende Handlung gesetzt (`handlungNach263Abs4Genuegt` ist nicht `besteht`) und ist das Fristende überschritten, besteht der Verlust des Verfolgungsrechts (`besteht`); bei offenem Fristende oder offener Handlung bleibt es `offen`; mit genügender Handlung `nichtGeregelt`. Eingabe ist das Ende von `dreimonatsfristEnde` (Beginn: Eingabe, der Text nennt ihn nicht).
    * @key p263/abs4 -/
def verlustNach263Abs4 (e : Ende) (heute : Tag) (h : Handlung263Abs4) (ruecktrittNach209Abs1 : Ausgang) : Ausgang :=
  let handlungGenuegt : Wertung :=
    match handlungNach263Abs4Genuegt h ruecktrittNach209Abs1 with
    | .besteht => .ja
    | .offen => .offen
    | _ => .nein
  vonWertungHinreichend (Wertung.und (Wertung.nicht handlungGenuegt) (Wertung.nicht (e.rechtzeitig heute)))

/-- Beispiele zu § 263: Antragsteller bei Offizial- und Privatanklagedelikten; Zustimmung nur bei strengerem Strafgesetz (die Verweigerung zählt nur dann); Beschränkung des Urteils und Vorbehalt; ohne Vorbehalt keine Verfolgung mehr; Abbruch nach den Umständen; die Dreimonatsfrist (Beginn 3. November 2026, Ende 3. Februar 2027, ein Mittwoch) mit den drei Handlungen des Abs 4 (der Rücktritt über `DiversionBestimmungen.weg`) und dem Verlust des Verfolgungsrechts. -/
theorem ausdehnung_beispiele_263 :
    ausdehnungMoeglich .staatsanwalt true true = .besteht ∧ ausdehnungMoeglich .opfer true true = .besteht ∧
    ausdehnungMoeglich .zurPrivatanklageBerechtigter true true = .nichtGeregelt ∧
    ausdehnungMoeglich .zurPrivatanklageBerechtigter false true = .besteht ∧ ausdehnungMoeglich .staatsanwalt false true = .ausgeschlossen ∧
    ausdehnungMoeglich .opfer false true = .ausgeschlossen ∧ ausdehnungMoeglich .andere false true = .ausgeschlossen ∧
    ausdehnungMoeglich .staatsanwalt true false = .ausgeschlossen ∧
    zustimmungDesAngeklagtenErforderlich .nein = .ausgeschlossen ∧ zustimmungDesAngeklagtenErforderlich .ja = .nichtGeregelt ∧
    zustimmungDesAngeklagtenErforderlich .offen = .offen ∧
    urteilBeschraenktSich (zustimmungDesAngeklagtenErforderlich .ja) .ja .nein .nein = .besteht ∧
    urteilBeschraenktSich (zustimmungDesAngeklagtenErforderlich .nein) .ja .nein .nein = .nichtGeregelt ∧
    urteilBeschraenktSich (zustimmungDesAngeklagtenErforderlich .offen) .ja .nein .nein = .offen ∧
    urteilBeschraenktSich (zustimmungDesAngeklagtenErforderlich .ja) .nein .ja .nein = .besteht ∧
    urteilBeschraenktSich (zustimmungDesAngeklagtenErforderlich .nein) .ja .ja .nein = .besteht ∧
    urteilBeschraenktSich (zustimmungDesAngeklagtenErforderlich .nein) .ja .nein .ja = .besteht ∧
    urteilBeschraenktSich (zustimmungDesAngeklagtenErforderlich .ja) .nein .nein .ja = .besteht ∧
    urteilBeschraenktSich (zustimmungDesAngeklagtenErforderlich .ja) .nein .nein .nein = .nichtGeregelt ∧
    urteilBeschraenktSich (zustimmungDesAngeklagtenErforderlich .ja) .nein .nein .offen = .offen ∧
    vorbehaltGebuehrt .besteht true = .besteht ∧ vorbehaltGebuehrt .besteht false = .nichtGeregelt ∧
    vorbehaltGebuehrt .offen true = .offen ∧ vorbehaltGebuehrt .nichtGeregelt true = .nichtGeregelt ∧
    verfolgungWegenHinzugekommenerTatZulaessig .besteht false = .ausgeschlossen ∧
    verfolgungWegenHinzugekommenerTatZulaessig .besteht true = .nichtGeregelt ∧
    verfolgungWegenHinzugekommenerTatZulaessig .offen false = .offen ∧
    verfolgungWegenHinzugekommenerTatZulaessig .nichtGeregelt false = .nichtGeregelt ∧
    abbruchDerHauptverhandlung true .ja = .besteht ∧ abbruchDerHauptverhandlung true .nein = .nichtGeregelt ∧
    abbruchDerHauptverhandlung false .ja = .nichtGeregelt ∧ abbruchDerHauptverhandlung true .offen = .offen ∧
    dreimonatsfristEnde (argKalender .offen) ⟨⟨2026, 11, 3⟩, by decide⟩ = .am (tagNr 2027 2 3) ∧
    handlungNach263Abs4Genuegt .ruecktrittVonDerVerfolgung (DiversionBestimmungen.weg .ruecktritt false .ja) = .besteht ∧
    handlungNach263Abs4Genuegt .ruecktrittVonDerVerfolgung (DiversionBestimmungen.weg .ruecktritt false .nein) = .nichtGeregelt ∧
    handlungNach263Abs4Genuegt .ruecktrittVonDerVerfolgung (DiversionBestimmungen.weg .ruecktritt true .ja) = .nichtGeregelt ∧
    handlungNach263Abs4Genuegt .anklageEinbringen .nichtGeregelt = .besteht ∧ handlungNach263Abs4Genuegt .ermittlungsverfahrenFortfuehren .nichtGeregelt = .besteht ∧
    handlungNach263Abs4Genuegt .keine .besteht = .nichtGeregelt ∧
    verlustNach263Abs4 (.am (tagNr 2027 2 3)) (tagNr 2027 2 4) .keine .nichtGeregelt = .besteht ∧
    verlustNach263Abs4 (.am (tagNr 2027 2 3)) (tagNr 2027 2 3) .keine .nichtGeregelt = .nichtGeregelt ∧
    verlustNach263Abs4 (.am (tagNr 2027 2 3)) (tagNr 2027 2 4) .anklageEinbringen .nichtGeregelt = .nichtGeregelt ∧
    verlustNach263Abs4 (.am (tagNr 2027 2 3)) (tagNr 2027 2 4) .ruecktrittVonDerVerfolgung (DiversionBestimmungen.weg .ruecktritt false .ja) = .nichtGeregelt ∧
    verlustNach263Abs4 (.am (tagNr 2027 2 3)) (tagNr 2027 2 4) .ruecktrittVonDerVerfolgung (DiversionBestimmungen.weg .ruecktritt false .nein) = .besteht ∧
    verlustNach263Abs4 (.am (tagNr 2027 2 3)) (tagNr 2027 2 4) .ruecktrittVonDerVerfolgung (DiversionBestimmungen.weg .ruecktritt false .offen) = .offen ∧
    verlustNach263Abs4 (.offen (tagNr 2027 2 6) (tagNr 2027 2 8)) (tagNr 2027 2 7) .keine .nichtGeregelt = .offen := by
  decide +kernel

/-! ## § 264: Wirkung des Vorbehalts -/

/-- § 264 Abs 1: Wird gegen den Angeklagten ein Strafurteil gefällt, so steht dessen Vollstreckung der Umstand nicht entgegen, dass die Verfolgung wegen einer anderen Straftat noch vorbehalten ist (`ausgeschlossen`, die Vollstreckung wird durch den Vorbehalt nicht gehindert); sonst `nichtGeregelt`.
    * @key p264/abs1 -/
def vorbehaltHindertVollstreckung (strafurteilGefaellt verfolgungVorbehalten : Bool) : Ausgang :=
  if strafurteilGefaellt && verfolgungVorbehalten then .ausgeschlossen else .nichtGeregelt

/-- § 264 Abs 2 Satz 1: Macht der Ankläger von dem im § 263 erwähnten Vorbehalt Gebrauch, kann das Schöffengericht anordnen, dass die Vollstreckung des unter diesem Vorbehalt erlassenen Urteils bis zur Entscheidung über die neue Anklage auf sich zu beruhen hat (die Befugnis besteht, `besteht`, wenn der Ankläger vom Vorbehalt Gebrauch macht; sonst `nichtGeregelt`).
    * @key p264/abs2/satz1 -/
def vollstreckungAufschiebbar (anklaegerMachtVomVorbehaltGebrauch : Bool) : Ausgang :=
  if anklaegerMachtVomVorbehaltGebrauch then .besteht else .nichtGeregelt

/-- § 264 Abs 2 Satz 2 mit RS0096731: In diesem Falle (Aufschub der Vollstreckung nach Satz 1) sind beide Urteile hinsichtlich der Rechtsmittel so zu behandeln, als wären sie gleichzeitig gefällt worden; ebenso nach RS0096731 (OGH, Entscheidung von 1990) in analoger Anwendung (Analogie der Rechtsprechung, nicht des Gesetzes), wenn die Hauptverhandlung nach Ausscheiden von Fakten vertagt wird, das erste Urteil ergeht und die Ausfertigungen gemeinsam zugestellt werden. Die Bezugsnormen des Rechtssatzes (§ 263 Abs 2 und der letzte Satz des § 264 Abs 2) sind mit der heutigen Fassung verglichen und stimmen überein (§ 264 Abs 2 Satz 2). Eines von beiden genügt (`besteht`); sonst `nichtGeregelt`.
    * @key p264/abs2/satz2 -/
def urteileAlsGleichzeitigBehandelt (aufschubAngeordnet ausscheidungVertagungUndGemeinsameZustellung : Bool) : Ausgang :=
  if aufschubAngeordnet || ausscheidungVertagungUndGemeinsameZustellung then .besteht else .nichtGeregelt

/-- Beispiele zu § 264: Der Vorbehalt hindert die Vollstreckung nicht; der Aufschub ist möglich, wenn der Ankläger den Vorbehalt nützt; bei Aufschub und in der analogen Lage gelten die Urteile als gleichzeitig gefällt. -/
theorem vorbehalt_beispiele_264 :
    vorbehaltHindertVollstreckung true true = .ausgeschlossen ∧ vorbehaltHindertVollstreckung true false = .nichtGeregelt ∧
    vorbehaltHindertVollstreckung false true = .nichtGeregelt ∧
    vollstreckungAufschiebbar true = .besteht ∧ vollstreckungAufschiebbar false = .nichtGeregelt ∧
    urteileAlsGleichzeitigBehandelt true false = .besteht ∧ urteileAlsGleichzeitigBehandelt false true = .besteht ∧
    urteileAlsGleichzeitigBehandelt false false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.UnzustaendigkeitAusdehnung
