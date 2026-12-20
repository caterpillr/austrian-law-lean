import AustrianLawLean.StPO.Schuldspruch
import AustrianLawLean.StPO.Beendigung
import AustrianLawLean.StPO.Uebersetzungshilfe

/-!
# Verkündung und Ausfertigung des Urteils (§§ 268, 269, 270 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 268 (`NOR40093260`), § 269 (`NOR12030579`), § 270 (`NOR40106011`).

Das Modul rechnet, **wie das Urteil zu verkünden ist und was die Rechtsmittelbelehrung enthalten muss** (§ 268: öffentliche Sitzung, Vorsitzender, wesentliche Gründe, angewendete Gesetzesbestimmungen; Belehrung samt dreitägiger Anmeldefrist, Übersetzung bei Dolmetschrecht), **was bei Abwesenheit des Angeklagten zur Verkündung geschieht** (§ 269), **wann das Urteil schriftlich auszufertigen ist und was es enthält** (§ 270 Abs 1 und 2: vier Wochen, Bestandteile, Gründe), **wann und wie es berichtigt werden kann** (Abs 3: Schreib- und Rechenfehler, Beschwerde binnen vierzehn Tagen; nach der Verkündung nur noch im Rechtsmittelweg zu ändern) und **wann es gekürzt ausgefertigt werden darf** (Abs 4). Der Inhalt des Schuldspruchs steht in `Schuldspruch` (§ 260), der Freispruch in `BeweiswuerdigungFreispruch`.

Zitate:
* **§ 268 StPO:**
  * § 268 Satz 1: „Unmittelbar nach dem Beschlusse des Schöffengerichts ist der Angeklagte wieder vorzuführen oder vorzurufen und ist in öffentlicher Sitzung vom Vorsitzenden das Urteil samt dessen wesentlichen Gründen unter Verlesung der angewendeten Gesetzesbestimmungen zu verkünden.“
  * § 268 Satz 2: „Zugleich belehrt der Vorsitzende den Angeklagten über die ihm zustehenden Rechtsmittel.“
* **§ 269 StPO:**
  * § 269: „Hat sich der Angeklagte zur Urteilsverkündung nicht eingefunden, so kann der Vorsitzende ihn zu diesem Zwecke vorführen lassen oder anordnen, daß ihm das Urteil entweder durch einen hiezu abgeordneten Richter mündlich eröffnet oder in Abschrift zugestellt werde.“
* **§ 270 StPO:**
  * § 270 Abs 1: „Jedes Urteil muß binnen vier Wochen vom Tage der Verkündung schriftlich ausgefertigt und vom Vorsitzenden unterschrieben werden.“
  * § 270 Abs 2 Satz 1: „Die Urteilsausfertigung muß enthalten:“
  * § 270 Abs 2 Z 1: „die Bezeichnung des Gerichtes und die Namen der anwesenden Mitglieder des Schöffengerichts sowie der Beteiligten des Verfahrens;“
  * § 270 Abs 2 Z 2: „den Vor- und den Familiennamen sowie alle früher geführten Namen, Tag und Ort der Geburt, die Staatsangehörigkeit und den Beruf des Angeklagten sowie den Namen des Verteidigers;“
  * § 270 Abs 2 Z 3: „den Tag der Hauptverhandlung und des ergehenden Urteiles;“
  * § 270 Abs 2 Z 4: „den Ausspruch des Schöffengerichts über die Schuld des Angeklagten, und zwar im Fall einer Verurteilung mit allen in § 260 angeführten Punkten; schließlich“
  * § 270 Abs 2 Z 5 Satz 1: „die Entscheidungsgründe.“
  * § 270 Abs 2 Z 5 Satz 2: „In diesen muß in gedrängter Darstellung, aber mit voller Bestimmtheit angegeben sein, welche Tatsachen und aus welchen Gründen das Schöffengericht sie als erwiesen oder als nicht erwiesen angenommen hat, von welchen Erwägungen es bei der Entscheidung der Rechtsfragen und bei Beseitigung der vorgebrachten Einwendungen geleitet wurde und, im Fall einer Verurteilung, welche Erschwerungs- und Milderungsumstände es gefunden hat.“
  * § 270 Abs 2 Z 5 Satz 3: „Im Falle einer Verurteilung zu einer in Tagessätzen bemessenen Geldstrafe sind die für die Bemessung des Tagessatzes maßgebenden Umstände (§ 19 Abs. 2 StGB) anzugeben.“
  * § 270 Abs 2 Z 5 Satz 4: „Bei einem freisprechenden Urteile haben die Entscheidungsgründe insbesondere deutlich anzugeben, aus welchem der im § 259 angegebenen Gründe sich das Schöffengericht zur Freisprechung bestimmt gefunden hat.“
  * § 270 Abs 3 Satz 1: „Schreib- und Rechenfehler, ferner solche Formgebrechen und Auslassungen, die nicht die im § 260 Abs. 1 Z. 1 bis 3 und Abs. 2 erwähnten Punkte betreffen, hat der Vorsitzende jederzeit, allenfalls nach Anhörung der Beteiligten, zu berichtigen.“
  * § 270 Abs 3 Satz 2: „Die Zurückweisung eines auf eine solche Berichtigung abzielenden Antrages sowie die vorgenommene Berichtigung können von jedem zur Ergreifung der Nichtigkeitsbeschwerde Berechtigten oder sonst Beteiligten mit der binnen vierzehn Tagen einzubringenden Beschwerde an das Oberlandesgericht angefochten werden.“
  * § 270 Abs 3 Satz 3: „Ist außer über die Beschwerde noch über eine von wem immer ergriffene Nichtigkeitsbeschwerde zu entscheiden, so entscheidet der Oberste Gerichtshof auch über die Beschwerde.“
  * § 270 Abs 3 Satz 4: „Die beschlossene Verbesserung ist am Rande des Urteils beizusetzen und muß allen Ausfertigungen beigefügt werden.“
  * § 270 Abs 4 Satz 1: „Verzichten die Beteiligten des Verfahrens auf ein Rechtsmittel oder melden sie innerhalb der dafür offen stehenden Frist kein Rechtsmittel an, so kann das Urteil in gekürzter Form ausgefertigt werden, es sei denn, dass eine zwei Jahre übersteigende Freiheitsstrafe verhängt oder eine mit Freiheitsentziehung verbundene vorbeugende Maßnahme oder ein Tätigkeitsverbot (§ 220b StGB) angeordnet worden ist.“
  * § 270 Abs 4 Satz 2: „Die gekürzte Urteilsausfertigung hat zu enthalten:“
  * § 270 Abs 4 Z 1: „die im Abs. 2 enthaltenen Angaben mit Ausnahme der Entscheidungsgründe;“
  * § 270 Abs 4 Z 2: „im Fall einer Verurteilung die vom Gericht als erwiesen angenommenen Tatsachen in gedrängter Darstellung sowie die für die Strafbemessung und gegebenenfalls die für die Bemessung des Tagessatzes (§ 19 Abs. 2 StGB) maßgebenden Umstände in Schlagworten;“
  * § 270 Abs 4 Z 3: „im Fall eines Freispruchs eine gedrängte Darstellung der dafür maßgebenden Gründe.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 268: 32 Treffer, 10 gelesen; § 269: 3 Treffer, alle gelesen; § 270: 236 Treffer, 10 gelesen; ferner der Rechtssatz RS0098239 (zu § 257 gefunden). Nicht abgefragt: die übrigen 22 Treffer zu § 268, 226 zu § 270, VwGH und VfGH.

* **OGH RS0124108** (`ECLI:AT:OGH0002:2008:RS0124108`, 11Os151/08b (11Os152/08z); 13Os57/24t; 2024-09-11; zu § 268): »Die nach Urteilsverkündung einem Angeklagten zu erteilende Rechtsmittelbelehrung hat nicht nur die Aufklärung darüber zu umfassen, inwieweit die Möglichkeit besteht, das Urteil mit Rechtsmitteln zu bekämpfen, sondern unter anderem auch die Belehrung über die dreitägige Frist (einschließlich der Nennung des letzten Tages derselben), binnen der die Rechtsmittel bei sonstigem Ausschluss anzumelden sind.«
  Gerechnet in `belehrungGenuegt` (die Rechtsmittelbelehrung umfasst die Möglichkeiten der Bekämpfung und die dreitägige Frist samt Nennung des letzten Tages, binnen der die Rechtsmittel bei sonstigem Ausschluss anzumelden sind).
* **OGH RS0132695** (`ECLI:AT:OGH0002:2019:RS0132695`, 14Os50/19p (14Os51/19k); 14Os130/19b (14Os131/19z; 14Ns78/19k); 13Os57/24t; 2024-09-11; zu § 268): »Die Belehrung über die dem Angeklagten zustehenden Rechtsmittel gegen ein erstinstanzliches Urteil hat gemäß § 268 letzter Satz StPO grundsätzlich mündlich - im Fall des § 56 Abs 1 StPO samt Übersetzung - im Anschluss an die Urteilsverkündung zu erfolgen. Davon umfasst sind nicht nur die in Bezug auf die Anmeldung, sondern auch auf die Ausführung der in Frage kommenden Rechtsmittel zustehenden Rechte einschließlich der Belehrung über die Fristen, die Formerfordernisse für die Geltendmachung von Nichtigkeitsgründen und über die Beigebung eines Verteidigers nach § 61 Abs 2 StPO.«
  Gerechnet in `belehrungGenuegt` (mündlich im Anschluss an die Urteilsverkündung, im Fall des § 56 Abs 1 samt Übersetzung über die Brücke `Uebersetzungshilfe.belehrungUebersetzt`; umfasst Anmeldung und Ausführung, Fristen, Formerfordernisse der Nichtigkeitsgründe und die Beigebung eines Verteidigers nach § 61 Abs 2).
* **OGH RS0123342** (`ECLI:AT:OGH0002:2007:RS0123342`, 12Os138/07x; 17Os12/12m; 17Os7/13b (17Os10/13v); 14Os12/21b; 13Os11/22z; 23Ds1/22g; 13Os55/23x; 2023-09-20; zu § 268): »Der Umfang der gemäß § 268 StPO vorzunehmenden Verkündung der Gründe eines Urteiles (§ 270 Abs 2 Z 5 StPO) ist - anders als der in § 260 Abs 1 Z 1 bis Z 3 StPO genannten Aussprüche - im Nichtigkeits- und Berufungsverfahren irrelevant. Selbst die Unterlassung der Darlegung der Entscheidungsgründe ist nach der Strafprozessordnung sanktionslos (WK-StPO § 268 Rz 8, 21, § 271 Rz 20, 45).«
  Gerechnet in `nichtigkeitWegenMangelsDerVerkuendung` (der Umfang der Verkündung der Entscheidungsgründe ist im Nichtigkeits- und Berufungsverfahren irrelevant und sanktionslos, anders als die Aussprüche nach § 260 Abs 1 Z 1 bis 3).
* **OGH RS0130723** (`ECLI:AT:OGH0002:2016:RS0130723`, 15Os182/15a (15Os15/16v); 11Os101/22w; 2022-11-15; zu § 268): »Eine Abweichung des verkündeten Urteils von der Beschlussfassung des Schöffengerichts kann (nur) mit Nichtigkeitsbeschwerde zur Wahrung des Gesetzes bekämpft werden.«
  Gerechnet in `abweichungAnfechtbarMit` (eine Abweichung des verkündeten Urteils von der Beschlussfassung des Schöffengerichts kann nur mit Nichtigkeitsbeschwerde zur Wahrung des Gesetzes bekämpft werden).
* **OGH RS0132237** (`ECLI:AT:OGH0002:2018:RS0132237`, 17Os12/18w; 2018-09-11; zu § 268): »Eine Nachholung von Auslassungen während der Urteilsverkündung ist (auch im bezirksgerichtlichen Verfahren) zulässig.«
  Gerechnet in `nachholungWaehrendDerVerkuendung` (eine Nachholung von Auslassungen während der Urteilsverkündung ist zulässig, auch im bezirksgerichtlichen Verfahren).
* **OGH RS0125616** (`ECLI:AT:OGH0002:2010:RS0125616`, 13Os187/08m (13Os155/09g); 11Os75/10d (11Os109/10d); 12Os10/11d (12Os11/11a, 12Os12/11y); 15Os20/11x; 11Os139/12v (11Os140/12s, 11Os141/12p, 11Os142/12k); 14Os46/14t; 13Os34/16y (13Os35/16w); 14Os59/18k; 14Os117/20t; 15Os74/21b (15Os75/21z); 2021-09-15; zu § 268): »Die Anmeldung von Nichtigkeitsbeschwerde oder Berufung ist, selbst wenn sie unmittelbar nach der (noch zur Hauptverhandlung im weiteren Sinn zählenden - § 268 zweiter Satz StPO) Rechtsmittelbelehrung erfolgt, nicht mehr Gegenstand der mit dieser jedenfalls endenden Hauptverhandlung. Wird „im Zuge“ der Urteilsverkündung ein Rechtsmittel angemeldet, ist dieser Vorgang zwar zu protokollieren (§ 84 Abs 2 erster Satz StPO); dieser Protokollsinhalt gehört aber nicht zu dem „über die Hauptverhandlung“ aufzunehmenden Protokoll des § 271 StPO, hinsichtlich dessen die - solcherart als Ausnahme angelegte (mit BGBl I 2004/164 eingefügte) - Vorschrift des § 271 Abs 7 StPO beschlussförmige (§ 35 Abs 2 erster Fall StPO) und mit Beschwerde bekämpfbare Berichtigung kennt. Demnach sind innerhalb derselben Gerichtssitzung unmittelbar nach der Urteilsverkündung abgegebene Rechtsmittelerklärungen (auch der Staatsanwaltschaft nach §32 Abs 1 StAG) zwar - der Übersichtlichkeit halber im Anschluss an Urteilsspruch (§ 271 Abs 1 Z 7 StPO) und der „zugleich“ (§ 268 zweiter Satz StPO) erteilten Rechtsmittelbelehrung - zu protokollieren, jedoch nicht Gegenstand einer Beschlussfassung nach § 271 Abs 7 StPO. Ein gleichwohl unter Berufung auf diese Vorschrift ergangener Beschluss ist wirkungslos. Eine dagegen eingebrachte Beschwerde ist mangels des vom Gesetz geforderten Bezugspunkts dieses Rechtsmittels (nämlich eines Beschlusses nach § 35 Abs 2 erster Fall StPO) zurückzuweisen.«
  Gerechnet im Modul `ProtokollHauptverhandlungUrteil` (Funktion `rechtsmittelerklaerungImProtokoll`: unmittelbar nach der Urteilsverkündung abgegebene Rechtsmittelerklärungen gehören nicht zum Protokoll nach § 271).
* **OGH RS0120128** (`ECLI:AT:OGH0002:2005:RS0120128`, 14Os55/05b; 13Os93/05h; 11Os117/06z; 15Os56/06h; 13Os122/06z; 12Os154/07z; 14Os30/08f; 14Os54/09m; 13Os75/09t; 15Os51/10d; 15Os79/11y; 14Os14/13k; 12Os168/11i; 14Os43/14a; 11Os59/14g; 14Os108/14k; 20Os26/15x; 11Os99/16t; 15Os124/16y; 22Os2/16h; 13Os127/16z (13Os52/17x); 14Os121/17a; 11Os8/19i; 14Os86/19g; 15Os26/20t; 13Os55/20t; 14Os59/20p; 15Os112/22t (15Os113/22i); 15Os98/22h; 12Os126/23f; 15Os40/26k; 22Ds10/25b; 12Os44/26a; 2026-08-05; zu § 268): »Einer Tat für schuldig befunden oder von der Anklage freigesprochen zu werden, ist von der StPO als kontradiktorisches Gegensatzpaar angelegt; eine dritte Möglichkeit soll für Endurteile logisch ausscheiden. Schuld- und Freispruch beziehen sich demnach nicht auf die rechtliche Kategorie (strafbare Handlung), sondern auf die Tat, also das unter Anklage gestellte historische Geschehen. Das ist der Grund, warum nach stRsp ein Subsumtionsfreispruch (sog Qualifikationsfreispruch) nicht in Frage kommt. Umso mehr ist ein Freispruch wegen eines bloßen Strafzumessungsaspektes unangebracht.«
  Gerechnet in `BeweiswuerdigungFreispruch.freispruchMoeglich` (Schuld- und Freispruch beziehen sich auf die Tat).
* **OGH RS0098783** (`ECLI:AT:OGH0002:1985:RS0098783`, 13Os212/84 (13Os213/84); 11Os43/94; 11Os62/24p; 2024-06-18; zu § 268): »Bei der Überprüfung der Rechtsmittelerklärung ist grundsätzlich vom - ungerügten oder erfolglos gerügten - Hauptverhandlungsprotokoll auszugehen. Hat der Angeklagte zwar keinen - nach herrschender Lehre und Praxis zulässigen - Antrag auf Ergänzung oder Berichtigung des Hauptversammlungsprotokolls gestellt, wohl aber in einer auf § 285 Abs 2 StPO gestützten Beschwerde eine Rüge des - nur eine Anmeldung der Berufung enthaltenden - Hauptverhandlungsprotokolls vorgenommen, die er durch (mit der Eintragung im Tagebuch der Staatsanwaltschaft übereinstimmende Aufzeichnungen des Verteidigers über die Rechtsmittelerklärung bescheinigt, so ist auf dieses Vorbringen im Beschwerdeverfahren einzugehen.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0096224** (`ECLI:AT:OGH0002:1954:RS0096224`, 5Os794/54 (5Os795/54); 5Os40/51 (5Os41/51); 5Os551/56 (5Os552/56, 5Os553/56); 2Os451/46; 9Os20/70; 9Os164/71 (9Os165/71, 9Os166/71); 12Os84/72; 11Os20/77; 12Os18/88; 11Os133/06b; 13Os107/08x (13Os108/08v, 13Os109/08s, 13Os130/08d); 15Os93/22y (15Os97/22m); 2022-10-18; zu § 268): »Unrichtige Rechtsmittelbelehrung.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0130724** (`ECLI:AT:OGH0002:2016:RS0130724`, 15Os182/15a (15Os15/16v); 2016-03-14; zu § 268): »Der Oberste Gerichtshof ist bei seiner Entscheidung über eine von der Nichtigkeitsbeschwerde zur Wahrung des Gesetzes behauptete Abweichung des verkündeten Urteils von der Beschlussfassung des Schöffengerichts an den Inhalt des Beratungsprotokolls nicht gebunden.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098856** (`ECLI:AT:OGH0002:1963:RS0098856`, 11Os47/63; 12Os156/83; 1984-12-06; zu § 269): »Im Falle einer auf die §§ 269 und 341 StPO gestützten Urteilsverkündung in Abwesenheit des Angeklagten müssen die Voraussetzungen des § 427 StPO nicht erfüllt sein.«
  Gerechnet in `voraussetzungenDesParagraph427Noetig` (bei einer auf §§ 269 und 341 gestützten Urteilsverkündung in Abwesenheit des Angeklagten müssen die Voraussetzungen des § 427 nicht erfüllt sein; Entscheidungen von 1963 und 1984 zur früheren Fassung, nicht gegen §§ 341 und 427 von heute geprüft: Lesart als Eingabe).
* **OGH RS0123008** (`ECLI:AT:OGH0002:2007:RS0123008`, 13Os73/07w; 2007-06-20; zu § 269): »§ 284 Abs 1 zweiter Satz StPO stellt im auffallenden Unterschied zu § 466 Abs 2 StPO gezielt nur auf Abwesenheit des Angeklagten oder Betroffenen (§ 430 Abs 2 StPO) bei der Urteilsverkündung infolge seiner aus Gründen der Sitzungspolizei veranlassten Entfernung ab (WK-StPO § 284 Rz 3).«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0086856** (`ECLI:AT:OGH0002:1961:RS0086856`, 8Os174/61; 1961-09-20; zu § 269): »Bei einem in Anwesenheit des gehörig geladenen Angeklagten durchgeführten Finanzstrafverfahrens, bei dem sich der durch einen gewählten und ordnungsgemäß ausgewiesenen Verteidiger vertretene Angeklagte eigenmächtig vor der Urteilsverkündigung entfernt hat, kann das Urteil gegenüber dem Angeklagten durch Zustellung an den ausgewiesenen Verteidiger wirksam gemacht und damit der Lauf der Rechtsmittelfristen und überhaupt der daran sich anschließenden Fristen in Gang gesetzt werden.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098973** (`ECLI:AT:OGH0002:1979:RS0098973`, 13Os84/76; 10Os126/83 (10Os127/83); 12Os41/84 (12Os42/84); 10Os208/84; 10Os53/85 (10Os91/85); 13Os105/89; 13Os86/90; 12Os88/92; 13Os8/93; 13Os190/95; 15Os56/96 (15Os78/96); 15Os3/03 (15Os4/03); 3Bkd3/05; 13Os47/06w; 11Os77/07v; 11Os128/07v; 11Os34/07w; 13Os167/07v (13Os168/07s); 11Os143/08a (11Os144/08y); 11Os117/12h; 11Os166/13s; 15Os83/16v (15Os84/16s); 11Os131/17z; 26Ds4/17p; 13Os7/20h (13Os8/20f); 14Os69/20h; 15Os68/26b; 11Os112/26v (11Os114/26p); 2026-11-17; zu § 270): »Die "Angleichung" einer vom Inhalt der Verkündung sachlich abweichenden Ausfertigung an das mündlich verkündete Urteil kann und soll ungeachtet dessen, dass mit der Korrektur einer der im § 260 Z 1 bis 3 StPO (hier: des Strafausmaßausspruches) erwähnten Punkte berührt wurde, bis zur meritorischen Rechtsmittelentscheidung (auch wenn die Akten bereits dem Rechtsmittelgericht vorlagen) vorgenommen werden.«
  Gerechnet in `aenderungNachVerkuendung` (die Angleichung einer vom Inhalt der Verkündung abweichenden Ausfertigung an das mündlich verkündete Urteil kann und soll bis zur meritorischen Rechtsmittelentscheidung auch bei Punkten nach § 260 Abs 1 Z 1 bis 3 vorgenommen werden).
* **OGH RS0098239** (`ECLI:AT:OGH0002:1979:RS0098239`, 9Os123/78; 10Os45/80; 12Os70/82 (12Os71/82); 12Os143/82 (12Os147/82); 15Os70/07v (15Os78/07w); 2007-06-28; zu § 257 und § 270): »Das richtig und vollständig verkündete Urteil kann in den im § 270 Abs 3 StPO genannten Teilen nur mehr im Rechtsmittelweg geändert werden. Eine nach Verkündung erfolgte nachträgliche Ergänzung auf Grund ergänzender Beratung ist gemäß § 281 Abs 1 Z 9 lit b StPO nichtig.«
  Gerechnet in `aenderungNachVerkuendung` (das richtig und vollständig verkündete Urteil kann in den in § 270 Abs 3 genannten Teilen nur mehr im Rechtsmittelweg geändert werden; eine nachträgliche Ergänzung auf Grund ergänzender Beratung ist nach § 281 Abs 1 Z 9 lit b nichtig; Entscheidungen ab 1979, zuletzt 2007).
* **OGH RS0121892** (`ECLI:AT:OGH0002:2007:RS0121892`, 11Os8/07x (11Os9/07v); 14Os159/08a (14Os160/08y); 15Os14/18z (15Os15/18x; 15Os16/18v); 11Os112/26v (11Os114/26p); 2026-11-17; zu § 270): »Eine amtswegige Protokollberichtigung ist gesetzlich zwar nicht befristet, muss aber sinnvollerweise noch vor Vorlage des Rechtsmittels an das Rechtsmittelgericht vorgenommen werden. Aber auch eine spätere - amtswegige - Protokollberichtigung ist bis zur Entscheidung des Rechtsmittelgerichts zulässig, somit jedenfalls dann, wenn das erkennende Gericht vom Gericht zweiter Instanz zur Klarstellung aufklärungsbedürftiger Umstände aufgefordert wurde. Die in § 270 Abs 3 StPO normierte Einschränkung (§ 260 Abs 1 Z 1 bis 3, Abs 2) gilt nicht für Protokollberichtigungen.«
  Gerechnet im Modul `ProtokollHauptverhandlungUrteil` (Funktion `protokollberichtigungVonAmtsWegen`: die Einschränkung des § 270 Abs 3 gilt nicht für Protokollberichtigungen).
* **OGH RS0114639** (`ECLI:AT:OGH0002:2001:RS0114639`, 14Os6/01; 13Os39/02; 11Os132/02; 15Os74/03; 14Os74/03; 14Os22/03; 15Os82/03; 11Os94/03; 15Os134/03; 12Os105/03; 15Os154/03; 14Os26/04; 13Os83/04; 12Os80/04; 15Os145/04; 13Os86/05d; 11Os95/05p; 14Os26/06i; 12Os43/06z; 11Os95/06i; 14Os130/06h; 14Os73/07b; 14Os170/07t; 14Os22/08d; 12Os137/07z; 13Os71/08b; 15Os141/08m; 14Os169/08x; 13Os87/08f; 12Os69/09b; 14Os83/09a; 13Os29/09b; 13Os18/09k; 13Os110/09i; 12Os47/09t; 13Os134/10w; 13Os80/11f; 11Os157/11i; 12Os171/11f (12Os191/11x); 13Os125/11y; 13Os161/11t; 15Os155/11z; 13Os137/11p; 15Os41/12m; 17Os6/13f; 15Os55/13x; 12Os115/13y; 15Os174/13x; 15Os50/13m; 14Os15/14h; 17Os5/14k (17Os6/14g); 11Os83/14m; 14Os140/14s; 13Os128/14V; 12Os49/15w; 11Os109/15m; 14Os49/15k; 13Os76/15y; 12Os33/16v; 14Os83/16m; 13Os58/17d; 13Os32/17f; 12Os71/17h; 15Os103/17m; 14Os124/17t; 14Os24/18p; 14Os36/18b; 14Os36/19d; 14Os109/19i; 15Os146/19p; 13Os35/20a; 13Os127/20f; 14Os73/21y; 15Os108/21b; 26Ds17/21f; 13Os104/22a; 15Os107/22g; 15Os77/22w; 12Os23/23h; 12Os22/23m; 12Os124/22k; 14Os15/23x; 13Os68/23h; 14Os20/23g; 15Os4/24p; 13Os115/23w (13Os116/23t); 13Os120/23f; 13Os106/23x (13Os107/23v); 11Os122/24m; 12Os110/24d; 14Os61/23m; 14Os44/25i; 14Os61/23m; 12Os96/25x; 13Os51/25m; 13Os43/25k; 13Os47/25y; 12Os135/25g; 13Os130/25d; 13Os141/25x; 12Os51/26f; 15Os79/26w; 2026-10-19; zu § 270): »Die Erwähnung im Urteilsspruch (§ 260 Abs 1 Z 1 StPO) vermag die Feststellung entscheidender Tatsachen nur zu verdeutlichen, nicht zu ersetzen. Zirkulärer Gebrauch von verba legalia ("stehlen") genügt ebensowenig.«
  Gerechnet in `Schuldspruch.ersetztFehlendeKonstatierungen` (die Erwähnung im Urteilsspruch verdeutlicht die Feststellung entscheidender Tatsachen nur und ersetzt sie nicht; zirkulärer Gebrauch von verba legalia genügt nicht).
* **OGH RS0098936** (`ECLI:AT:OGH0002:1979:RS0098936`, 11Os108/79; 11Os163/79; 10Os21/81; 11Os58/81; 11Os54/81; 13Os28/82; 12Os9/82; 10Os46/82; 11Os88/82; 9Os177/82; 11Os196/82; 11Os110/83; 12Os82/83; 12Os16/83; 12Os92/83; 9Os92/84; 13Os195/84; 9Os44/85; 9Os71/85; 11Os101/85; 9Os73/85; 12Os157/85; 13Os188/85; 9Os11/86; 12Os10/86; 14Os61/87; 11Os37/87; 11Os106/87; 12Os66/87; 14Os88/88; 12Os21/89; 14Os33/8923; 12Os112/90; 15Os108/917; 14Os112/91 (14Os113/91); 11Os71/92; 14Os136/926; 14Os104/93; 13Os75/93; 12Os22/97 (12Os23/97); 11Os41/97 (11Os42/97); 11Os132/02; 15Os74/03; 15Os171/03; 12Os137/07z; 15Os38/08i; 13Os29/09b; 12Os47/09t; 13Os43/10p; 13Os105/09d; 13Os46/10d; 11Os99/11k; 15Os55/13x; 12Os79/13d; 12Os74/14w; 13Os143/14z; 14Os47/16t; 14Os25/17h; 14Os34/17g; 14Os128/16d (14Os129/16a); 14Os29/17x; 13Os69/17x; 14Os82/17s; 14Os85/17g; 11Os5/19y; 15Os11/20m; 15Os12/23p; 15Os13/23k; 12Os64/23p; 15Os101/23a; 15Os14/24h; 11Os95/25t; 13Os127/25p; 13Os88/26d; 2026-09-23; zu § 270): »Substanzloser Gebrauch der verba legalia ersetzt nicht die zur Rechtfertigung der Anwendung einer strafgesetzlichen Norm erforderlichen Tatsachenfeststellungen.«
  Gerechnet in `Schuldspruch.ersetztFehlendeKonstatierungen` (substanzloser Gebrauch der verba legalia).
* **OGH RS0117119** (`ECLI:AT:OGH0002:2002:RS0117119`, 11Os142/02; 15Os150/07h; 15Os41/12m; 13Os11/13m; 11Os83/14m; 15Os124/15x; 13Os78/17w; 11Os76/17m; 12Os139/25w; 11Os29/26p; 2026-08-25; zu § 270): »Die bloße Anführung der eine Qualifikation betreffenden Tatumstände im Urteilsspruch (§ 270 Abs 2 Z 4 in Verbindung mit § 260 Abs 1 Z 1 StPO) vermag die fehlenden Konstatierungen nicht zu ersetzen.«
  Gerechnet in `Schuldspruch.ersetztFehlendeKonstatierungen` (bloße Anführung der Qualifikationsumstände im Spruch).
* **OGH RS0098642** (`ECLI:AT:OGH0002:1977:RS0098642`, 10Os140/77; 12Os183/80; 9Os68/81; 9Os74/82; 10Os44/83; 12Os64/83; 134Os62/85; 9Os14/85; 9Os165/85; 15Os132/87; 16Os31/90; 12Os18/94; 12Os100/96 (12Os152/96); 13Os130/11h; 14Os93/12a; 17Os1/13w; 11Os65/13p; 17Os7/13b (17Os10/13v); 14Os165/13s; 17Os28/14t; 17Os40/14g (17Os41/14d); 14Os41/15h; 14Os85/15d; 14Os80/15v; 14Os63/15v (14Os64/15s); 14Os135/15g; 15Os20/16d; 12Os155/15h; 14Os44/16a; 12Os88/16g; 12Os46/16f; 14Os89/16v; 13Os89/16m; 12Os24/16w (12Os25/16t); 17Os14/16m; 14Os4/17w; 11Os13/17x; 14Os29/17x; 14Os36/17a; 12Os50/17w; 14Os62/17z; 14Os121/17a; 14Os40/18s; 14Os36/18b; 12Os43/18t; 11Os86/18h; 15Os75/18w; 13Os62/19w; 14Os129/19f; 13Os4/20t; 13Os84/19f; 11Os52/20m; 14Os40/20v; 15Os94/20t; 15Os118/20x; 14Os7/21t; 14Os62/21f; 13Os60/21d; 15Os15/21a; 15Os83/21a; 15Os108/21b; 12Os5/22k; 12Os77/22y; 11Os10/23i; 14Os35/23p; 11Os2/23p; 15Os56/23h; 15Os127/23z; 12Os154/23y; 14Os120/23p; 12Os141/23m; 12Os28/24w; 12Os17/24b; 15Os133/24h; 14Os5/25d; 13Os43/25k; 15Os104/25w; 15Os134/25g; 15Os103/25y; 14Os106/25g; 14Os64/26g; 2026-09-22; zu § 270): »Versagt das Gericht einem Zeugen die Glaubwürdigkeit, stellt es keine Unvollständigkeit dar, wenn nicht mehr auf die Aussage selbst eingegangen wird.«
  Gerechnet in `unvollstaendigkeitMitZeugenaussage` (versagt das Gericht einem Zeugen die Glaubwürdigkeit, ist es keine Unvollständigkeit, wenn nicht mehr auf die Aussage selbst eingegangen wird).
* **OGH RS0098717** (`ECLI:AT:OGH0002:1981:RS0098717`, 9Os19/81; 15Os164/87; 13Os26/00; 14Os12/06f; 15Os124/07k; 14Os151/07y; 12Os129/08z; 13Os159/08v; 15Os136/08a; 14Os67/09y; 13Os67/09s (13Os96/09f); 13Os37/10f; 15Os7/11k; 11Os76/11b; 13Os104/11k; 12Os63/15d; 13Os33/17b; 15Os122/18g; 13Os134/18g; 13Os9/19a; 15Os99/20b; 14Os137/20h; 12Os86/21w; 15Os94/21v; 15Os134/21a; 12Os8/26g; 2026-07-01; zu § 270): »Das Gericht muss nicht zu jedem Vorbringen des Angeklagten Stellung nehmen. Es genügt, wenn das Urteil in gedrängter Form, aber nicht oberflächlich, unter anderem auch begründet, wie es zur Überzeugung von der Richtigkeit seiner Annahme gelangte (SSt 27/63, 39/41 uva).«
  Gerechnet in `begruendungGenuegt` (das Gericht muss nicht zu jedem Vorbringen Stellung nehmen; es genügt eine gedrängte, nicht oberflächliche Begründung, wie es zur Überzeugung gelangte).
* **OGH RS0133834** (`ECLI:AT:OGH0002:2021:RS0133834`, 12Os125/21f; 12Os17/22z; 15Os5/23h; 15Os33/26f; 2026-07-15; zu § 270): »Bei zur Tatzeit Jugendlichen und jungen Erwachsenen (§ 19 Abs 2 JGG) ist laut der durch das JGG‑ÄndG 2015 in § 5 Z 6a JGG eingeführten „Härteklausel“ anhand einer umfassenden tat- und täterbezogenen Betrachtung zu prüfen, ob der Wertersatzverfall nach § 20 Abs 3 StGB aus Gründen der Billigkeit zu mindern ist. Da es sich dabei um eine vermögensrechtliche Anordnung betreffende Ermessensausübung handelt, ist diese gemäß § 270 Abs 2 Z 5 StPO im Urteil zu begründen.«
  Gerechnet in `haerteklauselBegruendungspflicht` (bei zur Tatzeit Jugendlichen und jungen Erwachsenen ist die Ermessensausübung zur Minderung des Wertersatzverfalls aus Billigkeit nach § 270 Abs 2 Z 5 im Urteil zu begründen).
* **OGH RS0008802** (`ECLI:AT:OGH0002:1970:RS0008802`, 12Os257/69; 1Ob256/97x; 3Ob4/13d; 3Ob156/13g; 3Ob138/15p; 3Ob164/15m; 5Ob181/17d; 4Ob180/17z; 1Ob159/18s; 2Ob59/19v; 1Ob65/20w; 5Ob81/21d; 8Ob51/24v; 5Ob2/25t; 6Ob161/25g; 2026-08-12; zu § 270): »1) Die Frage, welchen rechtlich erheblichen Inhalt eine gerichtliche Entscheidung hat, ist eine Rechtsfrage, die auf Grund des Wortlautes von Spruch und Gründen der Entscheidung in Verbindung mit dem dadurch angewendeten Gesetz gelöst werden muss und nicht durch Erforschung der vermeintlichen Willens der am Zustandekommen der Entscheidung beteiligten Organwalter. 2) Auch bei Erforschung des Inhaltes von Akten der Vollziehung (für die Auslegung einer gerichtlichen Entscheidung) gilt der allgemeine Grundsatz, dass Rechtsakte rechtskonform, gerichtliche Entscheidungen somit im Zweifel so auszulegen sind, dass ihnen nicht ohne Not eine Deutung gegeben wird, die sie als gesetzwidrig erscheinen ließe.«
  Gelesen und nicht übernommen, siehe unten.
* **OGH RS0098671** (`ECLI:AT:OGH0002:1981:RS0098671`, 10Os53/81; 9Os186/81; 10Os58/84; 9Os33/85; 10Os51/85; 11Os206/85; 11Os54/86; 10Os30/87; 13Os40/90; 14Os15/92; 13Os200/94; 11Os20/02; 14Os156/02; 12Os32/03; 14Os53/03; 15Os108/06f; 11Os99/06b; 15Os92/07d; 13Os142/07t; 15Os47/08p; 11Os98/08h; 11Os122/08p; 14Os144/08w; 14Os100/08z; 12Os44/09a; 15Os112/09y; 12Os78/09a; 13Os103/09k; 13Os85/09p; 15Os9/10b; 14Os13/10h; 13Os42/10s; 11Os64/10m; 15Os5/11s; 13Os11/11h; 15Os26/11d; 11Os58/11f; 15Os151/11m; 12Os4/12y; 15Os53/12a; 15Os139/11x; 13Os41/12x; 11Os82/12m; 15Os70/12a; 14Os124/12k; 15Os8/13k; 12Os9/13k; 13Os30/13f; 13Os46/13h; 13Os10/13i; 15Os81/13w; 15Os52/13f; 11Os118/13g; 13Os75/13y; 15Os149/13w; 15Os133/13t; 13Os13/14g; 17Os28/13s; 15Os73/14w; 15Os98/13w; 12Os122/14d; 15Os140/14y; 11Os139/14x; 11Os99/14i; 15Os20/15b; 12Os23/15x; 14Os57/15m; 12Os115/16b; 14Os85/17g; 15Os82/18z; 13Os102/19b; 13Os1/20a; 14Os26/20k; 13Os16/20g; 12Os73/21h; 13Os78/21a; 13Os130/22z; 11Os64/23f; 15Os127/23z; 13Os9/24h; 13Os3/24a; 12Os22/25i; 15Os97/25s; 15Os4/26s; 15Os54/26v; 2026-07-15; zu § 270): »Auch aus äußeren Umständen der Tat können durchaus Schlüsse auf die subjektive Tatseite gezogen werden.«
  Gelesen und nicht übernommen, siehe unten.

Gelesen und nicht übernommen:
* RS0098783 (OGH, zu § 268): Der Rechtssatz sagt, dass bei der Überprüfung der Rechtsmittelerklärung grundsätzlich vom Hauptverhandlungsprotokoll auszugehen ist und auf eine auf § 285 Abs 2 gestützte Rüge des Protokolls einzugehen ist; das ist ein Prüfungsmaßstab im Rechtsmittelverfahren ohne Voraussetzung im Ablauf der Hauptverhandlung.
* RS0096224 (OGH, zu § 268): Der Rechtssatz besteht im RIS nur aus dem Schlagwort ‚Unrichtige Rechtsmittelbelehrung‘, ohne Text, aus dem eine Voraussetzung oder Rechtsfolge zu entnehmen wäre.
* RS0130724 (OGH, zu § 268): Der Rechtssatz sagt, dass der Oberste Gerichtshof bei der Prüfung der Abweichung des verkündeten Urteils von der Beschlussfassung an das Beratungsprotokoll nicht gebunden ist; das ist ein Prüfungsmaßstab des Obersten Gerichtshofs ohne Eingabe, Zahl, Frist oder Ausnahme.
* RS0123008 (OGH, zu § 269): Der Rechtssatz betrifft die Anmeldefrist nach § 284 Abs 1 Satz 2 bei Abwesenheit des Angeklagten wegen sitzungspolizeilicher Entfernung und die Abgrenzung zu § 466 Abs 2; das Rechtsmittelrecht liegt außerhalb dieses Pakets (siehe `StPO.Beendigung.fristbeginn`).
* RS0086856 (OGH, zu § 269): Er betrifft ein Finanzstrafverfahren aus dem Jahr 1961, in dem sich der verteidigte Angeklagte eigenmächtig vor der Urteilsverkündung entfernt hat und das Urteil durch Zustellung an den Verteidiger wirksam wurde; die Entscheidung gehört zum Finanzstrafverfahren und zu einer älteren Rechtslage, ihre Übertragung auf die Strafprozessordnung von heute wurde nicht geprüft.
* RS0008802 (OGH, zu § 270): Der Rechtssatz sagt, dass der Inhalt einer gerichtlichen Entscheidung eine Rechtsfrage ist, aus Spruch und Gründen zu lösen und im Zweifel rechtskonform auszulegen; das ist ein Auslegungsgrundsatz ohne Eingabe, Zahl, Frist oder Ausnahme.
* RS0098671 (OGH, zu § 270): Der Rechtssatz sagt, dass auch aus äußeren Umständen der Tat Schlüsse auf die subjektive Tatseite gezogen werden können; das ist ein Grundsatz der Beweiswürdigung ohne Rechenregel.

## Spannungen

Keine Spannung zwischen Gesetz und Rechtsprechung gefunden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Die nicht die im § 260 Abs 1 Z 1 bis 3 und Abs 2 erwähnten Punkte betreffen‘ in § 270 Abs 3 Satz 1:** Der Text lässt offen, ob der Relativsatz auch die Schreib- und Rechenfehler erfasst oder nur die Formgebrechen und Auslassungen (‚ferner solche … die‘). Das Modell nimmt die Lesart als Eingabe (`Lesart`).
* **‚Allenfalls nach Anhörung der Beteiligten‘ in § 270 Abs 3 Satz 1:** Das Modell rechnet die Anhörung nicht; der Text macht sie nicht zur Voraussetzung der Berichtigung.
* **‚Verzichten die Beteiligten … oder melden sie … kein Rechtsmittel an‘ in § 270 Abs 4 Satz 1:** Das Modell nimmt das als eine Wertung der gesamten Beteiligten (`ja`, wenn alle verzichten oder keines anmelden).
* **‚Binnen vier Wochen vom Tage der Verkündung‘ in § 270 Abs 1:** Das Modell rechnet die Frist als 28 Tage nach `Fristberechnung84.wochenfristEnde`; der Tag der Verkündung zählt nicht mit. Es ist eine Frist für das Gericht (Ordnungsvorschrift, der Text nennt keine Rechtsfolge der Überschreitung); § 84 Abs 1 gilt nach seinem Wortlaut für alle Fristen der StPO, die Verschiebung auf den nächsten Werktag ist deshalb mitgerechnet (Lesart). Der Satz `ausfertigung_beispiele_270` zeigt das Ende mit Verschiebung (Neujahr), eine Rechtsfolge der Überschreitung wird nicht gerechnet.
* **Rechtssatz RS0098856 zu § 269 (Entscheidungen von 1963 und 1984):** Die Bezugsnormen §§ 341 und 427 haben heute einen anderen Inhalt (§ 341: Verkündung im Verfahren vor dem Geschworenengericht, § 427 Abs 1: Hauptverhandlung in Abwesenheit des Angeklagten bei Vergehen); die Übertragung des Rechtssatzes ist nicht geprüft. Das Modell führt ihn als Lesart-Eingabe (`voraussetzungenDesParagraph427Noetig`), nicht als hartes Ergebnis.

## Befunde

* **Verkündung und Belehrung (`verkuendung_beispiele_268`):** Die Verkündung ist nur dann vollständig, wenn alle Bestandteile vorliegen; die Belehrung genügt nur vollständig und, bei Dolmetschrecht, übersetzt; die Anmeldefrist beträgt drei Tage; die Abweichung vom Beschluss ist nur mit der Nichtigkeitsbeschwerde zur Wahrung des Gesetzes anzufechten.
* **Abwesenheit (`abwesenheit_beispiele_269`):** Der Vorsitzende hat drei Möglichkeiten, die der Fall allein nicht aufrechnet; die Voraussetzungen des § 427 entfallen.
* **Ausfertigung (`ausfertigung_beispiele_270`, `berichtigung_beispiele_270`, `gekuerzt_beispiele_270`):** Die Frist endet nach 28 Tagen mit Verschiebung auf einen Werktag; die Bestandteile hängen von der Urteilsart ab; nach der Verkündung nur im Rechtsmittelweg; die Beschwerde gegen die Berichtigung ist binnen vierzehn Tagen einzubringen; die gekürzte Ausfertigung scheidet bei langer Strafe und vorbeugender Maßnahme aus.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Die Rechtsprechung zur Beweiswürdigung im Urteil (Begründungsmängel) ist nur soweit gerechnet, als sie eine Voraussetzung und Rechtsfolge nennt.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 84 Mutanten, 76 gültig, 75 getötet, 1 überlebt, 8 ungültig. Der eine Überlebende vertauscht die Operanden von `Wertung.und` in `begruendungGenuegt`; er ist gleichwertig. Definitionen ohne gültigen Mutanten: `nichtigkeitWegenMangelsDerVerkuendung`, `abweichungAnfechtbarMit`.

## Nicht modelliert

* Die Rechtsmittel gegen das Urteil selbst (siehe `StPO.Beendigung`) und die Beweiswürdigung im Einzelfall.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 268, 269, 270 StPO, OGH RS0124108, RS0132695, RS0123342, RS0130723, RS0132237, RS0098856, RS0098973, RS0098239, RS0098642, RS0098717, RS0133834 | `verkuendung_beispiele_268`, `abwesenheit_beispiele_269`, `ausfertigung_beispiele_270`, `berichtigung_beispiele_270`, `gekuerzt_beispiele_270`

namespace AustrianLawLean.StPO.UrteilVerkuendungAusfertigung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.BeweiswuerdigungFreispruch (Urteilsart nichtigkeitWegenUnvollstaendigkeit)
open AustrianLawLean.StPO.Fristberechnung84 (wochenfristEnde)
open AustrianLawLean.StPO.Schuldspruch (Spruchbestandteil)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 268: Verkündung und Rechtsmittelbelehrung -/

/-- § 268 Satz 1: Unmittelbar nach dem Beschluss des Schöffengerichts ist der Angeklagte wieder vorzuführen oder vorzurufen und ist in öffentlicher Sitzung vom Vorsitzenden das Urteil samt dessen wesentlichen Gründen unter Verlesung der angewendeten Gesetzesbestimmungen zu verkünden. Die Verkündung ist vollständig (`ja`), wenn alle fünf Anforderungen erfüllt sind; sonst nicht (`nein`).
    * @key p268/t1/satz1 -/
def verkuendungVollstaendig (angeklagterVorgefuehrtOderVorgerufen inOeffentlicherSitzung durchDenVorsitzenden urteilMitWesentlichenGruenden angewendeteGesetzesbestimmungenVerlesen : Bool) : Wertung :=
  if angeklagterVorgefuehrtOderVorgerufen && inOeffentlicherSitzung && durchDenVorsitzenden && urteilMitWesentlichenGruenden
      && angewendeteGesetzesbestimmungenVerlesen then .ja else .nein

/-- Was die Rechtsmittelbelehrung enthalten hat. -/
structure Belehrung where
  /-- Mündlich im Anschluss an die Urteilsverkündung. -/
  muendlichImAnschlussAnDieVerkuendung : Bool
  /-- Die Möglichkeiten, das Urteil mit Rechtsmitteln zu bekämpfen. -/
  moeglichkeitenDerBekaempfung : Bool
  /-- Die dreitägige Frist zur Anmeldung samt Nennung des letzten Tages. -/
  dreitaegigeAnmeldefristMitLetztemTag : Bool
  /-- Die Rechte zur Ausführung, die Fristen und die Formerfordernisse für Nichtigkeitsgründe. -/
  ausfuehrungFristenUndFormerfordernisse : Bool
  /-- Die Beigebung eines Verteidigers nach § 61 Abs 2. -/
  beigebungEinesVerteidigersNachParagraph61Abs2 : Bool
  deriving DecidableEq, Repr

/-- Alle Bestandteile der Belehrung nach RS0124108 und RS0132695 liegen vor. -/
def Belehrung.alleBestandteile (b : Belehrung) : Bool :=
  b.muendlichImAnschlussAnDieVerkuendung && b.moeglichkeitenDerBekaempfung && b.dreitaegigeAnmeldefristMitLetztemTag
    && b.ausfuehrungFristenUndFormerfordernisse && b.beigebungEinesVerteidigersNachParagraph61Abs2

/-- § 268 Satz 2 mit RS0124108 und RS0132695: Zugleich belehrt der Vorsitzende den Angeklagten über die ihm zustehenden Rechtsmittel. Die Belehrung genügt (`ja`), wenn alle Bestandteile vorliegen und, soweit ein Dolmetschrecht besteht (Brücke `Uebersetzungshilfe.belehrungUebersetzt`), übersetzt wurde; fehlt ein Bestandteil oder die nötige Übersetzung, genügt sie nicht (`nein`); bleibt das Dolmetschrecht offen und wurde nicht übersetzt, bleibt es `offen`.
    * @key p268/t1/satz2 -/
def belehrungGenuegt (b : Belehrung) (dolmetschRechtBesteht : Ausgang) (uebersetzt : Bool) : Wertung :=
  if !b.alleBestandteile then .nein
  else match Uebersetzungshilfe.belehrungUebersetzt dolmetschRechtBesteht with
    | .besteht => if uebersetzt then .ja else .nein
    | .offen => if uebersetzt then .ja else .offen
    | _ => .ja

/-- Was an der Verkündung fehlen kann. -/
inductive Verkuendungsteil where
  /-- Die Verkündung der Entscheidungsgründe (§ 270 Abs 2 Z 5). -/
  | entscheidungsgruende
  /-- Die Aussprüche nach § 260 Abs 1 Z 1 bis 3. -/
  | aussprueche260Abs1Z1bis3
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0123342) zu § 268: Der Umfang der Verkündung der Gründe des Urteils ist im Nichtigkeits- und Berufungsverfahren irrelevant; selbst das Unterlassen der Darlegung der Entscheidungsgründe ist sanktionslos (`ausgeschlossen`), anders als bei den Aussprüchen nach § 260 Abs 1 Z 1 bis 3, bei deren Fehlen die Nichtigkeit besteht (`besteht`, hinreichende Bedingung, siehe `Schuldspruch.nichtigkeitWegenFehlendemAusspruch`).
    * Rechtsprechung zu § 268. -/
def nichtigkeitWegenMangelsDerVerkuendung (t : Verkuendungsteil) (fehlt : Wertung) : Ausgang :=
  match t with
  | .entscheidungsgruende => .ausgeschlossen
  | .aussprueche260Abs1Z1bis3 => vonWertungHinreichend fehlt

/-- Womit eine Abweichung des verkündeten Urteils von der Beschlussfassung angefochten wird. -/
inductive Anfechtung where
  | nichtigkeitsbeschwerdeZurWahrungDesGesetzes
  | nichtigkeitsbeschwerdeDerParteien
  | berufung
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0130723) zu § 268: Eine Abweichung des verkündeten Urteils von der Beschlussfassung des Schöffengerichts kann nur mit der Nichtigkeitsbeschwerde zur Wahrung des Gesetzes bekämpft werden (`besteht` bei vorliegender Abweichung und diesem Rechtsmittel; `ausgeschlossen` bei den anderen Rechtsmitteln, ‚nur‘); ohne Abweichung sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 268. -/
def abweichungAnfechtbarMit (abweichungVonDerBeschlussfassung : Wertung) (a : Anfechtung) : Ausgang :=
  match abweichungVonDerBeschlussfassung with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja => match a with
    | .nichtigkeitsbeschwerdeZurWahrungDesGesetzes => .besteht
    | _ => .ausgeschlossen

/-- Rechtsprechung (RS0132237) zu § 268: Eine Nachholung von Auslassungen während der Urteilsverkündung ist zulässig (`besteht`, auch im bezirksgerichtlichen Verfahren); nach der Verkündung sagt der Rechtssatz nichts (`nichtGeregelt`, siehe `aenderungNachVerkuendung`).
    * Rechtsprechung zu § 268. -/
def nachholungWaehrendDerVerkuendung (waehrendDerUrteilsverkuendung : Bool) : Ausgang :=
  if waehrendDerUrteilsverkuendung then .besteht else .nichtGeregelt

/-- Beispiele zu § 268: Die Verkündung ist nur vollständig, wenn alle Anforderungen erfüllt sind; die Belehrung braucht alle Bestandteile und bei Dolmetschrecht die Übersetzung (die Anmeldefrist beträgt drei Tage, Brücke zu `Beendigung.anmeldefristTage`); die Gründe sind ohne Sanktion, die Aussprüche nach § 260 nicht; die Abweichung vom Beschluss ist nur mit der Nichtigkeitsbeschwerde zur Wahrung des Gesetzes anzufechten. -/
theorem verkuendung_beispiele_268 :
    verkuendungVollstaendig true true true true true = .ja ∧ verkuendungVollstaendig false true true true true = .nein ∧
    verkuendungVollstaendig true false true true true = .nein ∧ verkuendungVollstaendig true true false true true = .nein ∧
    verkuendungVollstaendig true true true false true = .nein ∧ verkuendungVollstaendig true true true true false = .nein ∧
    belehrungGenuegt ⟨true, true, true, true, true⟩ .nichtGeregelt false = .ja ∧
    belehrungGenuegt ⟨true, true, true, true, true⟩ .besteht true = .ja ∧
    belehrungGenuegt ⟨true, true, true, true, true⟩ .besteht false = .nein ∧
    belehrungGenuegt ⟨true, true, true, true, true⟩ .offen false = .offen ∧
    belehrungGenuegt ⟨true, true, true, true, true⟩ .offen true = .ja ∧
    belehrungGenuegt ⟨false, true, true, true, true⟩ .nichtGeregelt true = .nein ∧
    belehrungGenuegt ⟨true, false, true, true, true⟩ .nichtGeregelt true = .nein ∧
    belehrungGenuegt ⟨true, true, false, true, true⟩ .nichtGeregelt true = .nein ∧
    belehrungGenuegt ⟨true, true, true, false, true⟩ .nichtGeregelt true = .nein ∧
    belehrungGenuegt ⟨true, true, true, true, false⟩ .nichtGeregelt true = .nein ∧
    Beendigung.anmeldefristTage .landesgerichtKollegial .nichtigkeitsbeschwerde = some 3 ∧
    nichtigkeitWegenMangelsDerVerkuendung .entscheidungsgruende .ja = .ausgeschlossen ∧
    nichtigkeitWegenMangelsDerVerkuendung .aussprueche260Abs1Z1bis3 .ja = .besteht ∧
    nichtigkeitWegenMangelsDerVerkuendung .aussprueche260Abs1Z1bis3 .nein = .nichtGeregelt ∧
    nichtigkeitWegenMangelsDerVerkuendung .aussprueche260Abs1Z1bis3 .offen = .offen ∧
    abweichungAnfechtbarMit .ja .nichtigkeitsbeschwerdeZurWahrungDesGesetzes = .besteht ∧
    abweichungAnfechtbarMit .ja .nichtigkeitsbeschwerdeDerParteien = .ausgeschlossen ∧ abweichungAnfechtbarMit .ja .berufung = .ausgeschlossen ∧
    abweichungAnfechtbarMit .nein .berufung = .nichtGeregelt ∧ abweichungAnfechtbarMit .offen .berufung = .offen ∧
    nachholungWaehrendDerVerkuendung true = .besteht ∧ nachholungWaehrendDerVerkuendung false = .nichtGeregelt := by
  decide

/-! ## § 269: Abwesenheit des Angeklagten bei der Verkündung -/

/-- Was der Vorsitzende bei Abwesenheit anordnen kann. -/
inductive Abwesenheitsmassnahme where
  /-- Der Angeklagte wird zur Verkündung vorgeführt. -/
  | vorfuehren
  /-- Das Urteil wird ihm durch einen abgeordneten Richter mündlich eröffnet. -/
  | muendlicheEroeffnungDurchAbgeordnetenRichter
  /-- Das Urteil wird ihm in Abschrift zugestellt. -/
  | zustellungInAbschrift
  /-- Eine andere Maßnahme. -/
  | andere
  deriving DecidableEq, Repr

/-- § 269: Hat sich der Angeklagte zur Urteilsverkündung nicht eingefunden, so kann der Vorsitzende ihn zu diesem Zweck vorführen lassen oder anordnen, dass ihm das Urteil entweder durch einen hierzu abgeordneten Richter mündlich eröffnet oder in Abschrift zugestellt werde: Jede der drei Maßnahmen ist zulässig (`besteht`), wenn der Angeklagte sich nicht eingefunden hat; für andere Maßnahmen und bei Anwesenheit sagt der Paragraph nichts (`nichtGeregelt`).
    * @key p269/t1 -/
def massnahmeBeiAbwesenheit (angeklagterHatSichNichtEingefunden : Bool) (m : Abwesenheitsmassnahme) : Ausgang :=
  if angeklagterHatSichNichtEingefunden then
    (match m with
      | .vorfuehren | .muendlicheEroeffnungDurchAbgeordnetenRichter | .zustellungInAbschrift => .besteht
      | .andere => .nichtGeregelt)
  else .nichtGeregelt

/-- Rechtsprechung (RS0098856, OGH, Entscheidungen von 1963 und 1984) zu § 269: Bei einer auf die §§ 269 und 341 gestützten Urteilsverkündung in Abwesenheit des Angeklagten müssen die Voraussetzungen des § 427 nicht erfüllt sein. Der Rechtssatz ist zur früheren Fassung ergangen: Die Bezugsnormen §§ 341 und 427 haben heute einen anderen Inhalt (§ 341 betrifft heute die Verkündung im Verfahren vor dem Geschworenengericht, § 427 Abs 1 die Hauptverhandlung in Abwesenheit des Angeklagten bei Vergehen), die Übertragung ist nicht geprüft. Sie ist daher Eingabe der Lesart (`ja`: der Rechtssatz gilt für die heutige Fassung, dann sind die Voraussetzungen des § 427 nicht nötig, `ausgeschlossen`; `nein`: er gilt nicht, `nichtGeregelt`; `offen`: offen). Ohne Verkündung in Abwesenheit sagt er nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 269. -/
def voraussetzungenDesParagraph427Noetig (verkuendungInAbwesenheitNach269 : Bool) (rechtssatzAufHeutigeFassungUebertragbar : Wertung) : Ausgang :=
  if verkuendungInAbwesenheitNach269 then
    (match rechtssatzAufHeutigeFassungUebertragbar with
      | .ja => .ausgeschlossen
      | .nein => .nichtGeregelt
      | .offen => .offen)
  else .nichtGeregelt

/-- Beispiele zu § 269: Jede der drei Maßnahmen steht offen, wenn der Angeklagte nicht erschien; ob die Voraussetzungen des § 427 entfallen, hängt von der Übertragung des Rechtssatzes auf die heutige Fassung ab (Eingabe, bei offener Lesart offen). -/
theorem abwesenheit_beispiele_269 :
    massnahmeBeiAbwesenheit true .vorfuehren = .besteht ∧ massnahmeBeiAbwesenheit true .muendlicheEroeffnungDurchAbgeordnetenRichter = .besteht ∧
    massnahmeBeiAbwesenheit true .zustellungInAbschrift = .besteht ∧ massnahmeBeiAbwesenheit true .andere = .nichtGeregelt ∧
    massnahmeBeiAbwesenheit false .vorfuehren = .nichtGeregelt ∧
    voraussetzungenDesParagraph427Noetig true .ja = .ausgeschlossen ∧ voraussetzungenDesParagraph427Noetig true .nein = .nichtGeregelt ∧
    voraussetzungenDesParagraph427Noetig true .offen = .offen ∧ voraussetzungenDesParagraph427Noetig false .ja = .nichtGeregelt := by
  decide

/-! ## § 270 Abs 1 und 2: Frist, Bestandteile und Gründe der Ausfertigung -/

/-- § 270 Abs 1: Jedes Urteil muss binnen vier Wochen vom Tag der Verkündung schriftlich ausgefertigt und vom Vorsitzenden unterschrieben werden: Das Ende der Frist ist vier Wochen (28 Tage) nach dem Tag der Verkündung (`Fristberechnung84.wochenfristEnde`), verschoben auf den nächsten Werktag. § 84 Abs 1 gilt für die Berechnung der Fristen der StPO, soweit nichts anderes bestimmt wird; die Frist des § 270 Abs 1 ist eine Frist für das Gericht, die Verschiebung nach § 84 Abs 1 Z 5 gilt für sie nach diesem Wortlaut mit (Lesart). Eine Rechtsfolge der Überschreitung nennt der Text nicht (Ordnungsvorschrift): Das Modell rechnet nur das Ende, keinen Ausgang für die Überschreitung.
    * @key p270/abs1 -/
def ausfertigungsfristEnde (k : Fristkalender) (verkuendung : Tag) : Tag := wochenfristEnde k verkuendung 4

/-- Die Bestandteile der Urteilsausfertigung. -/
inductive Ausfertigungsbestandteil where
  /-- Z 1: Gericht, anwesende Mitglieder und Beteiligte. -/
  | gerichtUndAnwesende
  /-- Z 2: Namen, Geburt, Staatsangehörigkeit, Beruf des Angeklagten und Name des Verteidigers. -/
  | personalangaben
  /-- Z 3: Tag der Hauptverhandlung und des Urteils. -/
  | tageDerHauptverhandlungUndDesUrteils
  /-- Z 4: Ausspruch über die Schuld, bei Verurteilung mit allen Punkten des § 260. -/
  | ausspruchUeberDieSchuld
  /-- Z 5 Satz 1: die Entscheidungsgründe. -/
  | entscheidungsgruende
  /-- Z 5 Satz 2: die erwiesenen und nicht erwiesenen Tatsachen samt Gründen und die Erwägungen zu den Rechtsfragen und Einwendungen. -/
  | tatsachenUndRechtserwaegungen
  /-- Z 5 Satz 2 (Schluss): im Fall einer Verurteilung die Erschwerungs- und Milderungsumstände. -/
  | erschwerungsUndMilderungsumstaende
  /-- Z 5 Satz 3: bei einer Geldstrafe in Tagessätzen die für die Bemessung des Tagessatzes maßgebenden Umstände. -/
  | tagessatzumstaende
  /-- Z 5 Satz 4: bei einem Freispruch der Grund nach § 259. -/
  | freispruchsgrund
  deriving DecidableEq, Repr

/-- § 270 Abs 2: Die Urteilsausfertigung muss die Bestandteile enthalten (Aufzählung): Z 1 bis 4 und die Entscheidungsgründe samt Tatsachen und Erwägungen bei jedem Urteil; bei einer Verurteilung zusätzlich die Erschwerungs- und Milderungsumstände und, wenn auf eine in Tagessätzen bemessene Geldstrafe erkannt wurde, die Tagessatzumstände; bei einem freisprechenden Urteil zusätzlich den Freispruchsgrund. Die Liste ist die Aufzählung des Textes (‚muss enthalten‘); der Ausspruch zu Z 4 rechnet für den Schuldspruch `Schuldspruch.urteilssatzInhaltVorgeschrieben`.
    * @key p270/abs2/satz1
    * @key p270/abs2/z1
    * @key p270/abs2/z2
    * @key p270/abs2/z3
    * @key p270/abs2/z4
    * @key p270/abs2/z5/satz1
    * @key p270/abs2/z5/satz2
    * @key p270/abs2/z5/satz3
    * @key p270/abs2/z5/satz4 -/
def ausfertigungsbestandteile (u : Urteilsart) (geldstrafeInTagessaetzen : Bool) : List Ausfertigungsbestandteil :=
  [.gerichtUndAnwesende, .personalangaben, .tageDerHauptverhandlungUndDesUrteils, .ausspruchUeberDieSchuld, .entscheidungsgruende, .tatsachenUndRechtserwaegungen]
  ++ (match u with
    | .schuldspruch => [.erschwerungsUndMilderungsumstaende] ++ (if geldstrafeInTagessaetzen then [.tagessatzumstaende] else [])
    | .freispruch => [.freispruchsgrund])

/-- § 270 Abs 2 (Auswertung der Aufzählung `ausfertigungsbestandteile`): Gehört der Bestandteil zur Aufzählung, muss die Ausfertigung ihn enthalten (`besteht`); sonst sagt der Text nichts (`nichtGeregelt`).
    * @key p270/abs2/satz1 -/
def ausfertigungMussEnthalten (u : Urteilsart) (b : Ausfertigungsbestandteil) (geldstrafeInTagessaetzen : Bool) : Ausgang :=
  if (ausfertigungsbestandteile u geldstrafeInTagessaetzen).contains b then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0098642) zu § 270: Versagt das Gericht einem Zeugen die Glaubwürdigkeit, stellt es keine Unvollständigkeit dar, wenn nicht mehr auf die Aussage selbst eingegangen wird (`ausgeschlossen`); sonst gilt die Regel zur Unvollständigkeit (`BeweiswuerdigungFreispruch.nichtigkeitWegenUnvollstaendigkeit`), die eine entscheidende Tatsache voraussetzt. Eingaben sind die Wertung, ob die Aussage übergangen wurde, und ob die Feststellung eine entscheidende Tatsache betrifft; bleibt die Glaubwürdigkeit offen, bleibt das Ergebnis offen.
    * Rechtsprechung zu § 270. -/
def unvollstaendigkeitMitZeugenaussage (glaubwuerdigkeitVersagt aussageUebergangen : Wertung) (entscheidendeTatsache : Bool) : Ausgang :=
  match glaubwuerdigkeitVersagt with
  | .ja => .ausgeschlossen
  | .nein => nichtigkeitWegenUnvollstaendigkeit entscheidendeTatsache aussageUebergangen
  | .offen => .offen

/-- Rechtsprechung (RS0098717) zu § 270 Abs 2 Z 5: Das Gericht muss nicht zu jedem Vorbringen Stellung nehmen; es genügt, wenn das Urteil in gedrängter Form, aber nicht oberflächlich begründet, wie es zur Überzeugung von der Richtigkeit seiner Annahme gelangte (hinreichende Bedingung: beide `ja`, dann `besteht`; sonst `nichtGeregelt`).
    * Rechtsprechung zu § 270 Abs 2. -/
def begruendungGenuegt (gedraengtAberNichtOberflaechlich begruendetWieUeberzeugungEntstand : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und gedraengtAberNichtOberflaechlich begruendetWieUeberzeugungEntstand)

/-- Rechtsprechung (RS0133834) zu § 270 Abs 2 Z 5: Bei zur Tatzeit Jugendlichen und jungen Erwachsenen ist anhand einer umfassenden tat- und täterbezogenen Betrachtung zu prüfen, ob der Wertersatzverfall nach § 20 Abs 3 StGB aus Gründen der Billigkeit zu mindern ist (§ 5 Z 6a JGG); diese Ermessensausübung ist im Urteil zu begründen (`besteht`, wenn beides gegeben ist; sonst `nichtGeregelt`).
    * Rechtsprechung zu § 270 Abs 2. -/
def haerteklauselBegruendungspflicht (jugendlicherOderJungerErwachsenerZurTatzeit wertersatzverfallNachParagraph20Abs3 : Bool) : Ausgang :=
  if jugendlicherOderJungerErwachsenerZurTatzeit && wertersatzverfallNachParagraph20Abs3 then .besteht else .nichtGeregelt

/-- Beispiele zu § 270 Abs 1 und 2: Die Frist ab 4. Dezember 2026 endet nach 28 Tagen am 1. Jänner 2027 (Neujahr), verschoben auf Montag, den 4. Jänner; ab 10. Dezember 2026 am 7. Jänner 2027; die Bestandteile hängen von der Urteilsart ab; zu Z 4 siehe `Schuldspruch.urteilssatzInhaltVorgeschrieben`. -/
theorem ausfertigung_beispiele_270 :
    ausfertigungsfristEnde (argKalender .offen) (tagNr 2026 12 4) = tagNr 2027 1 4 ∧
    ausfertigungsfristEnde (argKalender .offen) (tagNr 2026 12 10) = tagNr 2027 1 7 ∧
    ausfertigungMussEnthalten .schuldspruch .gerichtUndAnwesende false = .besteht ∧
    ausfertigungMussEnthalten .freispruch .personalangaben false = .besteht ∧
    ausfertigungMussEnthalten .schuldspruch .tageDerHauptverhandlungUndDesUrteils false = .besteht ∧
    ausfertigungMussEnthalten .freispruch .ausspruchUeberDieSchuld false = .besteht ∧
    ausfertigungMussEnthalten .schuldspruch .entscheidungsgruende false = .besteht ∧
    ausfertigungMussEnthalten .freispruch .tatsachenUndRechtserwaegungen false = .besteht ∧
    ausfertigungMussEnthalten .schuldspruch .erschwerungsUndMilderungsumstaende false = .besteht ∧
    ausfertigungMussEnthalten .freispruch .erschwerungsUndMilderungsumstaende false = .nichtGeregelt ∧
    ausfertigungMussEnthalten .schuldspruch .tagessatzumstaende true = .besteht ∧
    ausfertigungMussEnthalten .schuldspruch .tagessatzumstaende false = .nichtGeregelt ∧
    ausfertigungMussEnthalten .freispruch .tagessatzumstaende true = .nichtGeregelt ∧
    ausfertigungMussEnthalten .freispruch .freispruchsgrund false = .besteht ∧
    ausfertigungMussEnthalten .schuldspruch .freispruchsgrund false = .nichtGeregelt ∧
    Schuldspruch.urteilssatzInhaltVorgeschrieben .schuldspruch .strafe false = .besteht ∧
    unvollstaendigkeitMitZeugenaussage .ja .ja true = .ausgeschlossen ∧ unvollstaendigkeitMitZeugenaussage .nein .ja true = .besteht ∧
    unvollstaendigkeitMitZeugenaussage .nein .ja false = .nichtGeregelt ∧ unvollstaendigkeitMitZeugenaussage .nein .nein true = .nichtGeregelt ∧
    unvollstaendigkeitMitZeugenaussage .nein .offen true = .offen ∧ unvollstaendigkeitMitZeugenaussage .offen .ja true = .offen ∧
    unvollstaendigkeitMitZeugenaussage .offen .offen false = .offen ∧
    begruendungGenuegt .ja .ja = .besteht ∧ begruendungGenuegt .ja .nein = .nichtGeregelt ∧ begruendungGenuegt .nein .ja = .nichtGeregelt ∧
    begruendungGenuegt .ja .offen = .offen ∧
    haerteklauselBegruendungspflicht true true = .besteht ∧ haerteklauselBegruendungspflicht true false = .nichtGeregelt ∧
    haerteklauselBegruendungspflicht false true = .nichtGeregelt := by
  decide +kernel

/-! ## § 270 Abs 3: Berichtigung und Änderung nach der Verkündung -/

/-- Welche Art von Fehler berichtigt werden soll. -/
inductive Fehlerart where
  | schreibfehler
  | rechenfehler
  | formgebrechen
  | auslassung
  deriving DecidableEq, Repr

/-- Wie der Relativsatz ‚die nicht die im § 260 Abs 1 Z 1 bis 3 und Abs 2 erwähnten Punkte betreffen‘ gelesen wird. -/
inductive Lesart where
  /-- Er bezieht sich nur auf die Formgebrechen und Auslassungen (‚ferner solche … die‘). -/
  | nurFormgebrechenUndAuslassungen
  /-- Er bezieht sich auf alle genannten Fehler, auch auf Schreib- und Rechenfehler. -/
  | alleFehler
  deriving DecidableEq, Repr

/-- § 270 Abs 3 Satz 1: Schreib- und Rechenfehler, ferner solche Formgebrechen und Auslassungen, die nicht die im § 260 Abs 1 Z 1 bis 3 und Abs 2 erwähnten Punkte betreffen, hat der Vorsitzende jederzeit, allenfalls nach Anhörung der Beteiligten, zu berichtigen (`besteht`). Betrifft der Fehler diese Punkte, gilt die Pflicht für Formgebrechen und Auslassungen nicht (`nichtGeregelt`), für Schreib- und Rechenfehler nur nach der Lesart `nurFormgebrechenUndAuslassungen` (sonst, bei `alleFehler`, ebenfalls `nichtGeregelt`).
    * @key p270/abs3/satz1 -/
def berichtigungDurchDenVorsitzenden (art : Fehlerart) (betrifftPunkteNachParagraph260 : Bool) (l : Lesart) : Ausgang :=
  match art, l with
  | .schreibfehler, .nurFormgebrechenUndAuslassungen | .rechenfehler, .nurFormgebrechenUndAuslassungen => .besteht
  | _, _ => if betrifftPunkteNachParagraph260 then .nichtGeregelt else .besteht

/-- § 270 Abs 3 Satz 2: Die Zurückweisung eines auf eine solche Berichtigung abzielenden Antrags sowie die vorgenommene Berichtigung können von jedem zur Ergreifung der Nichtigkeitsbeschwerde Berechtigten oder sonst Beteiligten mit der binnen vierzehn Tagen einzubringenden Beschwerde an das Oberlandesgericht angefochten werden. Die Beschwerde steht dem Berechtigten oder sonst Beteiligten zu; sie ist rechtzeitig, wenn sie spätestens am Ende der Frist von vierzehn Tagen eingebracht wird (`besteht`); danach ist sie verspätet (`ausgeschlossen`, ‚binnen‘); gehört der Anfechtende zu keiner der beiden Gruppen, sagt der Satz nichts (`nichtGeregelt`). Das Fristende rechnet `Beschluesse.beschwerdefristEnde` (§ 88 Abs 1 Satz 2, § 84); den Beginn nennt § 270 nicht, Eingabe ist der Tag der Bekanntmachung.
    * @key p270/abs3/satz2 -/
def beschwerdeGegenBerichtigung (k : Fristkalender) (bekanntmachung eingebrachtAm : Tag) (zurNichtigkeitsbeschwerdeBerechtigt sonstBeteiligt : Bool) : Ausgang :=
  if !(zurNichtigkeitsbeschwerdeBerechtigt || sonstBeteiligt) then .nichtGeregelt
  else if eingebrachtAm ≤ Beschluesse.beschwerdefristEnde k bekanntmachung then .besteht else .ausgeschlossen

/-- § 270 Abs 3 Satz 3: Ist außer über die Beschwerde noch über eine von wem immer ergriffene Nichtigkeitsbeschwerde zu entscheiden, so entscheidet der Oberste Gerichtshof auch über die Beschwerde. Voraussetzung ist eine Beschwerde nach Satz 2; dann entscheidet der Oberste Gerichtshof auch über sie, wenn eine Nichtigkeitsbeschwerde zu entscheiden ist (`besteht`, das Ergebnis rechnet `Schuldspruch.oghEntscheidetAuchUeberBeschwerde`, der Satz lautet wie § 260 Abs 3 Satz 3); sonst bleibt es beim Oberlandesgericht (`nichtGeregelt`).
    * @key p270/abs3/satz3 -/
def oghEntscheidetUeberBerichtigungsbeschwerde (beschwerdeNachSatz2Erhoben nichtigkeitsbeschwerdeZuEntscheiden : Bool) : Ausgang :=
  if beschwerdeNachSatz2Erhoben then Schuldspruch.oghEntscheidetAuchUeberBeschwerde nichtigkeitsbeschwerdeZuEntscheiden else .nichtGeregelt

/-- § 270 Abs 3 Satz 4: Die beschlossene Verbesserung ist am Rand des Urteils beizusetzen und muss allen Ausfertigungen beigefügt werden (`besteht`, wenn eine Verbesserung beschlossen ist; sonst `nichtGeregelt`).
    * @key p270/abs3/satz4 -/
def verbesserungBeizusetzen (verbesserungBeschlossen : Bool) : Ausgang :=
  if verbesserungBeschlossen then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0098239, RS0098973) zu § 270 Abs 3: Das richtig und vollständig verkündete Urteil kann in den in Abs 3 genannten Teilen (den Punkten nach § 260 Abs 1 Z 1 bis 3 und Abs 2) nur mehr im Rechtsmittelweg geändert werden (`ausgeschlossen`, wenn es richtig und vollständig verkündet wurde und die Änderung diese Punkte betrifft; bei offener Wertung `offen`); eine nachträgliche Ergänzung auf Grund ergänzender Beratung ist nichtig. Die Angleichung einer vom Inhalt der Verkündung abweichenden Ausfertigung an das mündlich verkündete Urteil ist dagegen bis zur meritorischen Rechtsmittelentscheidung zulässig, auch bei diesen Punkten (`besteht`). Für andere Teile sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 270 Abs 3. -/
def aenderungNachVerkuendung (angleichungAnDasVerkuendeteUrteil betrifftPunkteNachParagraph260 : Bool) (richtigUndVollstaendigVerkuendet : Wertung) : Ausgang :=
  if angleichungAnDasVerkuendeteUrteil then .besteht
  else if !betrifftPunkteNachParagraph260 then .nichtGeregelt
  else match richtigUndVollstaendigVerkuendet with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Beispiele zu § 270 Abs 3: Schreib- und Rechenfehler sind nach der engeren Lesart immer zu berichtigen, Formgebrechen und Auslassungen nur außerhalb der Punkte des § 260; die Beschwerde steht Berechtigten und sonst Beteiligten zu und ist binnen vierzehn Tagen einzubringen (Brücke zu `Beschluesse.beschwerdefristEnde`; der 24. Dezember ist ein Werktag nach § 84 Abs 1 Z 5), bei einer Nichtigkeitsbeschwerde entscheidet der Oberste Gerichtshof auch über sie; nach der richtigen und vollständigen Verkündung ist die Änderung der Punkte ausgeschlossen, die Angleichung an das Verkündete aber zulässig. -/
theorem berichtigung_beispiele_270 :
    berichtigungDurchDenVorsitzenden .schreibfehler false .nurFormgebrechenUndAuslassungen = .besteht ∧
    berichtigungDurchDenVorsitzenden .schreibfehler true .nurFormgebrechenUndAuslassungen = .besteht ∧
    berichtigungDurchDenVorsitzenden .rechenfehler true .nurFormgebrechenUndAuslassungen = .besteht ∧
    berichtigungDurchDenVorsitzenden .schreibfehler true .alleFehler = .nichtGeregelt ∧
    berichtigungDurchDenVorsitzenden .rechenfehler false .alleFehler = .besteht ∧
    berichtigungDurchDenVorsitzenden .formgebrechen false .nurFormgebrechenUndAuslassungen = .besteht ∧
    berichtigungDurchDenVorsitzenden .formgebrechen true .nurFormgebrechenUndAuslassungen = .nichtGeregelt ∧
    berichtigungDurchDenVorsitzenden .auslassung true .alleFehler = .nichtGeregelt ∧
    berichtigungDurchDenVorsitzenden .auslassung false .alleFehler = .besteht ∧
    beschwerdeGegenBerichtigung (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 24) true false = .besteht ∧
    beschwerdeGegenBerichtigung (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 24) false true = .besteht ∧
    beschwerdeGegenBerichtigung (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 25) true false = .ausgeschlossen ∧
    beschwerdeGegenBerichtigung (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 24) false false = .nichtGeregelt ∧
    beschwerdeGegenBerichtigung (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 25) false false = .nichtGeregelt ∧
    oghEntscheidetUeberBerichtigungsbeschwerde true true = .besteht ∧ oghEntscheidetUeberBerichtigungsbeschwerde true false = .nichtGeregelt ∧
    oghEntscheidetUeberBerichtigungsbeschwerde false true = .nichtGeregelt ∧
    verbesserungBeizusetzen true = .besteht ∧ verbesserungBeizusetzen false = .nichtGeregelt ∧
    aenderungNachVerkuendung false true .ja = .ausgeschlossen ∧ aenderungNachVerkuendung false true .nein = .nichtGeregelt ∧
    aenderungNachVerkuendung false true .offen = .offen ∧ aenderungNachVerkuendung false false .ja = .nichtGeregelt ∧
    aenderungNachVerkuendung true true .ja = .besteht ∧ aenderungNachVerkuendung true false .nein = .besteht := by
  decide +kernel

/-! ## § 270 Abs 4: Gekürzte Ausfertigung -/

/-- § 270 Abs 4 Satz 1: Verzichten die Beteiligten des Verfahrens auf ein Rechtsmittel oder melden sie innerhalb der dafür offenstehenden Frist kein Rechtsmittel an, so kann das Urteil in gekürzter Form ausgefertigt werden, es sei denn, dass eine zwei Jahre übersteigende Freiheitsstrafe verhängt oder eine mit Freiheitsentziehung verbundene vorbeugende Maßnahme oder ein Tätigkeitsverbot (§ 220b StGB) angeordnet worden ist. Mit einer dieser Ausnahmen ist die gekürzte Ausfertigung ausgeschlossen (`ausgeschlossen`); sonst genügt der Verzicht oder die unterbliebene Anmeldung aller Beteiligten (`ja`: `besteht`; `nein`: `nichtGeregelt`; `offen` bleibt `offen`).
    * @key p270/abs4/satz1 -/
def gekuerzteAusfertigungMoeglich (alleBeteiligtenVerzichtenOderMeldenNichtAn : Wertung) (freiheitsstrafeUeberZweiJahre vorbeugendeMassnahmeMitFreiheitsentziehung taetigkeitsverbot : Bool) : Ausgang :=
  if freiheitsstrafeUeberZweiJahre || vorbeugendeMassnahmeMitFreiheitsentziehung || taetigkeitsverbot then .ausgeschlossen
  else vonWertungHinreichend alleBeteiligtenVerzichtenOderMeldenNichtAn

/-- Was in der gekürzten Ausfertigung steht. -/
inductive GekuerzterBestandteil where
  /-- Z 1: die Angaben des Abs 2 mit Ausnahme der Entscheidungsgründe. -/
  | angabenNachAbs2
  /-- Die Entscheidungsgründe des Abs 2 Z 5 (in der gekürzten Fassung nicht enthalten). -/
  | entscheidungsgruendeNachAbs2Z5
  /-- Z 2: bei einer Verurteilung die erwiesenen Tatsachen in gedrängter Darstellung und die Umstände der Strafbemessung in Schlagworten. -/
  | erwieseneTatsachenUndStrafbemessungsumstaende
  /-- Z 3: bei einem Freispruch eine gedrängte Darstellung der Gründe. -/
  | gedraengteFreispruchsgruende
  deriving DecidableEq, Repr

/-- § 270 Abs 4 Satz 2 und Z 1 bis 3: Die gekürzte Ausfertigung enthält die Angaben des Abs 2 mit Ausnahme der Entscheidungsgründe (`besteht`; die Gründe selbst `ausgeschlossen`), im Fall einer Verurteilung die erwiesenen Tatsachen und die Strafbemessungsumstände, im Fall eines Freispruchs die gedrängte Darstellung der Gründe (jeweils `besteht` bei der genannten Urteilsart, sonst `nichtGeregelt`).
    * @key p270/abs4/satz2
    * @key p270/abs4/z1
    * @key p270/abs4/z2
    * @key p270/abs4/z3 -/
def gekuerzteAusfertigungEnthaelt (u : Urteilsart) : GekuerzterBestandteil → Ausgang
  | .angabenNachAbs2 => .besteht
  | .entscheidungsgruendeNachAbs2Z5 => .ausgeschlossen
  | .erwieseneTatsachenUndStrafbemessungsumstaende => if u = .schuldspruch then .besteht else .nichtGeregelt
  | .gedraengteFreispruchsgruende => if u = .freispruch then .besteht else .nichtGeregelt

/-- Beispiele zu § 270 Abs 4: Mit Verzicht aller Beteiligten ist die gekürzte Ausfertigung möglich, nicht aber bei einer Freiheitsstrafe über zwei Jahren, einer vorbeugenden Maßnahme mit Freiheitsentziehung oder einem Tätigkeitsverbot; die Bestandteile hängen von der Urteilsart ab. -/
theorem gekuerzt_beispiele_270 :
    gekuerzteAusfertigungMoeglich .ja false false false = .besteht ∧ gekuerzteAusfertigungMoeglich .nein false false false = .nichtGeregelt ∧
    gekuerzteAusfertigungMoeglich .offen false false false = .offen ∧ gekuerzteAusfertigungMoeglich .ja true false false = .ausgeschlossen ∧
    gekuerzteAusfertigungMoeglich .ja false true false = .ausgeschlossen ∧ gekuerzteAusfertigungMoeglich .ja false false true = .ausgeschlossen ∧
    gekuerzteAusfertigungMoeglich .nein true false false = .ausgeschlossen ∧
    gekuerzteAusfertigungEnthaelt .schuldspruch .angabenNachAbs2 = .besteht ∧ gekuerzteAusfertigungEnthaelt .freispruch .angabenNachAbs2 = .besteht ∧
    gekuerzteAusfertigungEnthaelt .schuldspruch .entscheidungsgruendeNachAbs2Z5 = .ausgeschlossen ∧
    gekuerzteAusfertigungEnthaelt .schuldspruch .erwieseneTatsachenUndStrafbemessungsumstaende = .besteht ∧
    gekuerzteAusfertigungEnthaelt .freispruch .erwieseneTatsachenUndStrafbemessungsumstaende = .nichtGeregelt ∧
    gekuerzteAusfertigungEnthaelt .freispruch .gedraengteFreispruchsgruende = .besteht ∧
    gekuerzteAusfertigungEnthaelt .schuldspruch .gedraengteFreispruchsgruende = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.UrteilVerkuendungAusfertigung
