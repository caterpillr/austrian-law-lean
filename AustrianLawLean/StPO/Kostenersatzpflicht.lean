import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.AntragFortfuehrung
import AustrianLawLean.AVG.Fristen

/-!
# Kostenersatzpflicht: wer die Kosten des Strafverfahrens trägt, wie mehrere haften, Kosten des Rechtsmittels und Eintreibung (§§ 389 bis 391 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 389 (`NOR40093488`), § 390 (`NOR40229383`), § 390a (`NOR12030715`), § 391 (`NOR12030716`).

§ 390 Abs 1a tritt mit 31. Dezember 2026 außer Kraft (§ 514 Abs 46); § 390 ab 1. Jänner 2027 (`NOR40229388`) hat ihn nicht mehr, die Abs 1 bis 4 sind sonst gleich (Wortvergleich der Gesamtfassungen vom 30. Dezember 2026).

Das Modul rechnet, **wer die Kosten des Strafverfahrens zu tragen hat** (§ 389 Abs 1: der Angeklagte bei Schuldspruch; § 390 Abs 1: sonst in der Regel der Bund, auf Begehren eines Privatanklägers
oder auf Antrag eines Privatbeteiligten dieser (soweit sie tragen, trägt der Bund nicht: ‚soweit‘ nennt keine Quote, der Bund ist dann ‚nicht geregelt‘), mit den Ausnahmen für Ehrdelikte im Wege der Telekommunikation und bei Diversion; Abs 3: nie die Staatsanwaltschaft; Abs 4: der Anzeiger bei wissentlich falscher Anzeige),
**in welchem Umfang** (§ 389 Abs 2: nur die Kosten des Schuldspruchs; Abs 3 Satz 1: nicht die Erben), **wie mehrere haften** (§ 389 Abs 3 Satz 2 und 3: Angeklagte; § 390 Abs 2: Privatankläger und
Privatbeteiligte), **wer die Kosten des Rechtsmittelverfahrens und des Wiederaufnahmeverfahrens trägt** (§ 390a) und **wann die Kosten einzutreiben oder für uneinbringlich zu erklären sind**
(§ 391). Die Brücken führen zu `StPO.AntragFortfuehrung` (derselbe Maßstab der Eintreibung und Haftung beim Fortführungsantrag, § 196 Abs 2; die Uneinbringlichkeit ruft dessen Erklärung auf). Was zu den Kosten zählt, steht in `StPO.KostenStrafverfahren` (§§ 380 bis 388), die Kosten der Vertretung in
`StPO.KostenVertretung` (§§ 393 bis 395).

Zitate:
* **§ 389 StPO:**
  * § 389 Abs 1: „Im Fall eines Schuldspruchs ist der Angeklagte auch zum Ersatz der Kosten des Strafverfahrens zu verpflichten (§ 260 Abs. 1 Z 5).“
  * § 389 Abs 2: „Wird das Strafverfahren gegen einen Angeklagten wegen mehrerer Straftaten teils mit Schuld-, teils mit Freispruch erledigt, so ist der Angeklagte nur zum Ersatz jener Kosten zu verpflichten, die sich auf den Schuldspruch beziehen.“
  * § 389 Abs 3 Satz 1: „Die Verpflichtung zum Ersatz der Kosten trifft jedoch den rechtskräftig Verurteilten nur für seine Person; sie geht nicht auf die Erben über.“
  * § 389 Abs 3 Satz 2: „Von mehreren Angeklagten ist jeder einzelne zur Tragung des Pauschalkostenbeitrages, der dem gegen ihn gefällten Erkenntnis entspricht, sowie der Kosten zu verurteilen, die durch seine Verteidigung oder durch besondere, nur bei ihm eingetretene Ereignisse oder durch sein besonderes Verschulden entstanden sind.“
  * § 389 Abs 3 Satz 3: „Zur Bezahlung aller anderen Kosten des Strafverfahrens sind sämtliche Angeklagten zur ungeteilten Hand zu verurteilen, sofern das Gericht nicht besondere Gründe findet, eine Beschränkung dieser Haftung eintreten zu lassen.“
* **§ 390 StPO:**
  * § 390 Abs 1 Satz 1: „Wird das Strafverfahren auf andere Weise als durch einen Schuldspruch beendigt, so sind die Kosten in der Regel vom Bunde zu tragen.“
  * § 390 Abs 1 Satz 2: „Soweit aber das Strafverfahren auf Begehren eines Privatanklägers oder gemäß § 72 lediglich auf Antrag des Privatbeteiligten stattgefunden hat, ist diesen der Ersatz aller infolge ihres Einschreitens aufgelaufenen Kosten in der das Verfahren für die Instanz erledigenden Entscheidung aufzutragen.“
  * § 390 Abs 1 Satz 3: „Den Privatbeteiligten trifft jedoch kein Kostenersatz, wenn das Strafverfahren nach dem 11. Hauptstück beendet wird.“
  * § 390 Abs 1a: „In Strafverfahren wegen übler Nachrede (§ 111 StGB), Vorwurf einer schon abgetanen gerichtlich strafbaren Handlung (§ 113 StGB), oder Beleidigung (§ 115 StGB), die im Wege einer Telekommunikation oder unter Verwendung eines Computersystems begangen wurden, ist der Privatankläger oder Antragsteller (§ 71 Abs. 1) nur zum Kostenersatz verpflichtet, wenn er den Vorwurf wissentlich falsch erhoben hat.“
  * § 390 Abs 2 Satz 1: „Haben mehrere Privatankläger oder Privatbeteiligte wegen derselben Handlung erfolglos Bestrafung derselben Personen begehrt, so haften sie für die Kosten des Strafverfahrens zur ungeteilten Hand.“
  * § 390 Abs 2 Satz 2: „Haben sie erfolglos die Bestrafung verschiedener Personen oder die Bestrafung derselben Personen wegen verschiedener Handlungen begehrt, so haftet jeder für die besonderen Kosten, die nur durch seinen Antrag entstanden sind, und für den Pauschalkostenbeitrag, der zu entrichten gewesen wäre, wenn seine Anklage den einzigen Gegenstand des Verfahrens gebildet hätte; die Anteile der einzelnen Ankläger an den gemeinsamen Kosten hat das Gericht nach dem Maß ihrer Beteiligung am Verfahren zu bestimmen.“
  * § 390 Abs 3: „Die Staatsanwaltschaft kann nie zum Ersatze der Kosten verurteilt werden.“
  * § 390 Abs 4: „Wurde endlich das Strafverfahren durch eine wissentlich falsche Anzeige veranlaßt, so hat die Kosten der Anzeiger zu ersetzen.“
* **§ 390a StPO:**
  * § 390a Abs 1 Satz 1: „Den nach den §§ 389 und 390 zum Kostenersatze Verpflichteten fallen auch die Kosten des Rechtsmittelverfahrens zur Last, sofern sie nicht durch ein ganz erfolglos gebliebenes Rechtsmittel des Gegners verursacht worden sind.“
  * § 390a Abs 1 Satz 2: „Ist ein solches Rechtsmittel vom Privatankläger oder vom Privatbeteiligten ergriffen worden, so ist ihm der Ersatz der dadurch verursachten Kosten unabhängig vom Ausgange des Verfahrens aufzuerlegen.“
  * § 390a Abs 2: „Für die durch ein erfolgloses Begehren um Wiederaufnahme des Verfahrens verursachten Kosten haftet der Antragsteller.“
* **§ 391 StPO:**
  * § 391 Abs 1 Satz 1: „Die Kosten des Strafverfahrens sind jedoch vom Ersatzpflichtigen nur insoweit einzutreiben, als dadurch weder der zu einer einfachen Lebensführung notwendige Unterhalt des Ersatzpflichtigen und seiner Familie, für deren Unterhalt er zu sorgen hat, noch die Erfüllung der aus der strafbaren Handlung entspringenden Pflicht zur Schadensgutmachung gefährdet wird.“
  * § 391 Abs 1 Satz 2: „(BGBl. Nr. 423/1974, Art. I Z. 110)“
  * § 391 Abs 2 Satz 1: „Ist nach den im Verfahren hervorgekommenen Umständen mit Grund anzunehmen, daß die Kosten des Strafverfahrens wegen Mittellosigkeit des Zahlungspflichtigen auch nicht bloß zum Teile hereingebracht werden können, so hat das Gericht, soweit tunlich, gleich bei Schöpfung des Erkenntnisses die Kosten für uneinbringlich zu erklären; andernfalls entfällt eine Entscheidung über die Einbringlichkeit der Kosten.“
  * § 391 Abs 2 Satz 2: „Der Beschluß, womit die Kosten für uneinbringlich erklärt werden, kann jederzeit aufgehoben und, wenn später Umstände der bezeichneten Art hervorkommen, nachträglich gefaßt werden.“
  * § 391 Abs 3 Satz 1: „Gegen Entscheidungen der Gerichte, womit ein Antrag abgelehnt wird, die Kosten für uneinbringlich zu erklären, ist kein Rechtsmittel zulässig.“
  * § 391 Abs 3 Satz 2: „(BGBl. Nr. 145/1969, Art. II Z. 4)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 389: 63 (gelesen: 10); § 390: 68 (gelesen: 10); § 390a: 39 (gelesen: 10); § 391: 10 (alle gelesen).
**Bei § 389, § 390 und § 390a sind die weiteren Treffer (53, 58 und 29) nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* **OGH RS0101342** (`ECLI:AT:OGH0002:1971:RS0101342`, 12Os247/70; 10Os192/77; 9Os10/78; 9Os54/79; 12Os37/81; 9Os48/81; 9Os177/82; 12Os142/82; 9Os57/83; 9Os92/83; 9Os122/83; 9Os101/83; 9Os204/83; 9Os40/84; 9Os34/84; 9Os81/84; 12Os175/84; 12Os156/84; 9Os200/84; 9Os48/85; 9Os71/85; 9Os55/85; 10Os100/85; 13Os75/85; 12Os116/86; 12Os61/86; 12Os143/86; 14Os100/88; 16Os40/89; 16Os45/89; 14Os90/89; 16Os12/90; 15Os71/91 (15Os72/91); 15Os6/93; 13Os125/92; 14Os32/95 (14Os33/95); 14Os8/96 (14Os12/96); 13Os56/06y; 14Os94/08t; 13Os29/09b; 11Os11/19f; 11Os49/19v; 14Os37/20b; 24Ds6/22z; 11Os58/23y; 14Os31/23z; 14Os39/23a; 15Os120/23w; 12Os88/24v; 12Os127/24d; 24Ds4/25k; 2026-01-21; zu § 389): »Bleibt der erstgerichtliche Schuldspruch auch nur in Ansehung einer einzigen strafbaren Handlung des Angeklagten aufrecht, so sind diesem (unbeschadet der Bestimmungen des § 389 Abs 2 StPO) unter den Voraussetzungen des § 390 a StPO weiterhin die gesamten Kosten des Strafverfahrens aufzuerlegen, auch wenn es zu einer Teilaufhebung des angefochtenen Urteils mit Rückverweisung der Sache im Umfang der Aufhebung an das Erstgericht zu neuerlicher Verhandlung und Entscheidung kommt.« Gerechnet in `kostenersatzNachRechtsmittel` (bleibt ein Schuldspruch aufrecht, bleibt die Ersatzpflicht; § 389 Abs 2 unbeschadet).
* **OGH RS0133966** (`ECLI:AT:OGH0002:2022:RS0133966`, 12Os133/21g; 11Os126/23y; 11Os156/23k; 13Os44/25g; 2025-09-24; zu § 390a): »Eine Kostenersatzpflicht ist nicht aufzuerlegen, wenn die Schuldsprüche des angefochtenen Urteils zur Gänze aufgehoben werden. Daran vermögen auch rechtskräftige Schuldsprüche aus einem vorangegangenen Rechtsgang nichts ändern.« Gerechnet in `kostenersatzNachRechtsmittel` (alle Schuldsprüche des angefochtenen Urteils aufgehoben: keine Ersatzpflicht).
* **OGH RS0057035** (`ECLI:AT:OGH0002:1994:RS0057035`, 14Bkd5/94; 14Bkd1/99; 16Bkd19/00; 9Bkd5/03; 16Bkd6/04; 14Bkd18/07; 9Bkd7/11; 6Bkd1/10; 24Os4/14i; 20Os10/14t; 28Os1/14y; 24Os1/16a; 25Ds4/17f; 20Ds18/17b; 23Ds8/17d; 22Ds3/21t; 28Ds13/21g; 24Ds10/23i; 2023-11-22; zu § 389): »Unter Anwendung des § 389 Abs 2 StPO, der gemäß § 77 DSt 1990 im Disziplinarverfahren anzuwenden ist, hat der Gerichtshof in dem Fall, wenn sich das Verfahren auf mehrere strafbare Handlungen bezog, die Kosten hinsichtlich der Handlungen, deren der Angeklagte nicht für schuldig erkannt wird, soweit es tunlich ist, vom Ersatz auszuscheiden. Nach einhelliger Judikatur ist eine Beschränkung der Ersatzpflicht in diesem Sinne im Urteil nur dann auszusprechen, wenn von zahlreichen Fakten nur wenige zu einem Schuldspruch führten oder wenn besondere Kosten, zB Sachverständigengebühren, nur in Ansehung eines Faktums aufgelaufen sind, dessentwegen der Angeklagte nicht schuldig gesprochen wurde. Sonst ist auf Teilfreisprüche nur durch entsprechend geringere Bemessung des Pauschalkostenbeitrages Rücksicht zu nehmen.« Gerechnet in `beschraenkungAufSchuldspruch` (zum Disziplinarverfahren; die Auslegung von § 389 Abs 2 ist dieselbe).
* **OGH RS0114561** (`ECLI:AT:OGH0002:2001:RS0114561`, 16Bkd19/00; 9Bkd5/03; 16Bkd6/04; 16Bkd13/09; 9Bkd7/11; 28Ds13/21g; 2022-07-05; zu § 389): »Bei anteiliger Aufteilung der Pauschalkosten nach Maßgabe von Freisprüchen und Schuldsprüchen in mehreren Verfahren ist nicht wie in § 41 Abs 2 DSt normiert, auf Umfang und Ausgang des einzelnen Verfahrens Bedacht zu nehmen, sondern jeweils auf die Freisprüchen und Schuldsprüche insgesamt; eine weitere Anteilsrechnung findet nicht statt: § 41 Abs 4 DSt ist nur bei einem gänzlichen Freispruch anzuwenden. Eine Beschränkung der Ersatzpflicht im Sinne des § 389 Abs 2 StPO kommt nur in Betracht, wenn von zahlreichen Fakten nur wenige zu einem Schuldspruch führten, oder wenn besondere Kosten (SV-Gebühren oder ähnliches) nur in Ansehung eines Faktums aufgelaufen sind, dessentwegen der Angeklagte freigesprochen wurde. Bei anteiliger Verrechnung von Barauslagen sind zunächst diejenigen des Kammeranwalts und der Anwaltsricher auszuwerfen und dan den einzelnen Verfahren zuzuordnen.« Gerechnet in `beschraenkungAufSchuldspruch` (ebenfalls zum Disziplinarverfahren der Rechtsanwälte, Auslegung von § 389 Abs 2).
* **OGH RS0099057** (`ECLI:AT:OGH0002:1972:RS0099057`, 11Os96/72; 14Os33/97; 15Os58/16t (15Os67/16s); 2016-06-27; zu § 389): »Wurde ein Privatanklageverfahren teils mit Schuldspruch, teils mit Freispruch erledigt, trifft die Kostenersatzpflicht gemäß den §§ 389 Abs 2, 390 StPO jede der Parteien (nur) insoweit, als sie im Verfahren unterlegen ist. In einem solchen Fall muß das Urteil nach dem klaren Wortlaut der §§ 260 Z 5, 390 Abs 1 zweiter Satz, StPO zum Ausdruck bringen, daß der Privatankläger die auf den Freispruch, der Angeklagte die auf den Schuldspruch entfallenden Verfahrenskosten zu ersetzen hat.« Gerechnet in `kostentragungBeiTeilfreispruchPrivatanklage`.
* **OGH RS0101558** (`ECLI:AT:OGH0002:1994:RS0101558`, 13Os155/93; 15Os133/95; 14Os86/04; 11Os112/04; 13Os151/04; 13Os8/05h; 15Os150/04; 14Os28/05g; 13Os120/05d; 13Os11/06a; 13Os29/06y; 14Os104/06p; 13Os20/07a; 13Os123/07y; 13Os113/08d; 13Os83/08t; 13Os39/09y; 13Os160/09t; 14Os57/10d; 13Os117/10w; 14Os145/10w; 13Os24/11w; 11Os6/11h; 15Os150/11i; 13Os78/13i (13Os79/13m; 13Os81/13f); 13Os57/15d; 12Os130/15g; 24Os3/16w; 12Os144/16t; 11Os137/16f; 13Os58/17d; 13Os77/18z; 14Os32/19s; 14Os128/18g; 14Os109/19i; 14Os118/19p; 11Os9/20p; 15Os105/19h; 14Os8/20p; 14Os129/19f; 14Os37/20b; 12Os86/20v (12Os87/20s; 12Os88/20p); 14Os113/21f; 14Os112/21h; 15Os17/22x; 12Os105/22s; 15Os105/22p; 13Os83/22p; 11Os58/23y; 13Os21/23x; 14Os45/23h; 13Os68/23h; 12Os80/23s; 13Os79/23a; 22Ds19/22x; 13Os90/23v; 15Os128/23x; 13Os106/23x (13Os107/23v); 14Os67/24w; 13Os34/24k; 12Os101/24f; 12Os112/24y; 12Os132/24i; 12Os131/24t; 13Os112/24f; 13Os89/24y; 14Os38/25g; 12Os68/25d; 14Os61/23m; 12Os45/25x; 13Os14/25w; 12Os87/25y; 13Os51/25m; 13Os9/25k; 13Os47/25y; 13Os117/25t; 13Os46/26b; 2026-09-23; zu § 390a): »Dem Angeklagten fallen nur jene Verfahrenskosten zur Last, die in Erledigung der Rechtsmittel selbst aufgelaufen sind, nicht aber die Kosten einer amtswegigen Maßnahme (§ 290 Abs 1 StPO).« Gerechnet in `rechtsmittelkostenDesVerpflichteten` (keine Kosten einer amtswegigen Maßnahme).
* **OGH RS0108345** (`ECLI:AT:OGH0002:1997:RS0108345`, 14Os61/97; 15Os107/97 (15Os108/97); 14Os19/04; 15Os10/09y; 15Os54/11x; 15Os53/11z; 15Os52/10a (15Os187/10d; 15Os188/10a); 15Os152/11h; 15Os75/13p (15Os82/13t; 15Os21/14y; 15Os22/14w); 15Os70/13b (15Os71/13z; 15Os19/14d; 15Os20/14a); 15Os63/13y (15Os8/14m; 15Os9/14h); 15Os29/15a; 15Os154/14g (15Os81/15y; 15Os82/15w); 15Os115/14x; 14Os144/15f; 12Os119/16s; 13Os18/17x; 12Os65/17a (12Os66/17y); 13Os23/17g; 15Os48/20b; 12Os142/23h; 15Os153/24z (15Os154/24x; 15Os155/24v; 15Os156/24s); 21Ds8/25a; 22Ds2/26b; 2026-09-16; zu § 390a): »Der Verurteilte hat die Kosten des Rechtsmittelverfahrens über ein gänzlich erfolgloses Rechtsmittel seines Gegners, sei es der Staatsanwalt, der Privatankläger oder der Privatbeteiligte, niemals zu ersetzen (1.Satz). Wenn ein solches gänzlich erfolgloses Rechtsmittel vom Privatankläger oder vom Privatbeteiligten ergriffen worden ist, hat dieser - unbeschadet der den Verurteilten im übrigen treffenden Kostenersatzpflicht - die besonderen Kosten des Verfahrens über sein erfolgloses Rechtsmittel zu ersetzen (2.Satz); dies alles unabhängig davon, ob der Verurteilte selbst auch ein Rechtsmittel eingelegt hat, für welchen Verfahrensaufwand er nach dem 1.Halbsatz des § 390a StPO zu haften hat.« Gerechnet in `rechtsmittelkostenDesVerpflichteten` und `kostenDesGanzErfolglosenRechtsmittels`.
* **OGH RS0105881** (`ECLI:AT:OGH0002:1996:RS0105881`, 13Os94/96 (13Os95/96); 14Os70/04; 14Os72/04; 14Os86/04; 13Os123/04; 14Os124/04; 14Os147/04; 13Os13/06w; 13Os62/06a; 15Os70/07v; 13Os29/09b; 12Os99/16z; 14Os28/17z; 24Ds6/22z; 24Ds4/25k; 13Os31/26x; 2026-05-27; zu § 390a): »Für erfolgreiche Rechtsmittel enthält § 390a Abs 1 StPO keine Sonderbestimmung über den Kostenersatz; die Kosten (siehe auch § 381 Abs 1 StPO) eines solchen Rechtsmittels fallen daher den (nach §§ 389, 390 StPO grundsätzlich) zum Kostenersatz Verpflichteten auch dann zur Last, wenn sie erfolgreiche Rechtsmittelwerber sind.« Gerechnet in `rechtsmittelkostenDesVerpflichteten` (auch erfolgreiche Rechtsmittelwerber).
* **OGH RS0088683** (`ECLI:AT:OGH0002:1978:RS0088683`, 10Os195/77; 12Os80/82; 10Os119/85; 14Os38/88; 15Os16/90; 14Os48/92; 14Os13/97; 12Os49/24h; 2024-06-27; zu § 390a): »Dem gemäß § 389 StPO zum Kostenersatz verpflichteten Angeklagten fallen auch die Kosten des von seinem gesetzlichen Vertreter (§ 39 JGG) erfolglos ergriffenen Rechtsmittel zur Last.« Gerechnet in `rechtsmittelkostenDesVerpflichteten` (Rechtsmittel des gesetzlichen Vertreters).
* **OGH RS0110754** (`ECLI:AT:OGH0002:1998:RS0110754`, 14Os96/98 (14Os97/98); 12Os28/03 (12Os29/03); 15Os164/03 (15Os165/03); 14Os138/06k; 15Os52/10a (15Os187/10d; 15Os188/10a); 15Os75/13p (15Os82/13t; 15Os21/14y; 15Os22/14w); 15Os70/13b (15Os71/13z; 15Os19/14d; 15Os20/14a); 15Os63/13y (15Os8/14m; 15Os9/14h); 13Os115/20s (13Os116/20p); 11Os19/25s; 2025-04-01; zu § 390a): »Das Verfahren auf Grund einer zur Wahrung des Gesetzes ergriffenen Nichtigkeitsbeschwerde kennt keine Kostenersatzpflicht, weil es sich hiebei nicht um ein Rechtsmittelverfahren handelt.« Gerechnet in `kostenersatzNachErfolglosemAntrag` (Nichtigkeitsbeschwerde zur Wahrung des Gesetzes).
* **OLG Linz RL0000208** (`ECLI:AT:OLG0459:2020:RL0000208`, 9Bs337/19a; 2020-01-08; Norm StPO § 390a): »Ein Strafblock betreffend den Vollzug mehrerer Freiheitsstrafen wird durch die rechtskräftige Entscheidung des Vollzugsgerichts über die bedingte Entlassung jedenfalls abgeschlossen; ein nach dieser Entscheidung angeordneter Strafvollzug löst somit einen neuen Strafblock (also eine neue Strafzeitberechnung) aus. Kosten des Wiederaufnahmeverfahrens bilden weitere Kosten des Strafverfahrens; im Verfahren wegen bedingter Entlassung ist aber ein grundsätzlicher Kostenersatz nicht vorgesehen, sodass § 390a Abs 2 StPO im Wiederaufnahmeverfahren betreffend einen Beschluss nach § 46 Abs 1 StGB nicht anzuwenden ist.« Gerechnet in `kostenersatzNachErfolglosemAntrag` (Wiederaufnahme zu einem Beschluss über die bedingte Entlassung).
* **OGH RS0101332** (`ECLI:AT:OGH0002:1977:RS0101332`, 9Os74/77 (9Os75/77); 11Os19/80; 13Os54/81; 13Os90/81; 13Os72/82 (13Os96/82); 11Os135/84 (11Os136/84; 11Os137/84); 13Os178/84; 11Os150/85 (11Os151/85); 9Os33/87 (9Os34/87; 9Os35/87; 9Os36/87); 14Os57/89; 14Os78/90 (14Os79/90); 15Os116/96 (15Os117/96; 15Os118/96; 15Os119/96; 15Os120/96); 14Os32/99; 15Os33/09f (15Os34/09b; 15Os35/09z; 15Os36/09x); 15Os18/12d; 15Os123/13x (15Os124/13v); 12Os36/20s (12Os37/20p; 12Os38/20k; 12Os39/20g; 12Os40/20d; 12Os41/20a; 12Os42/20y; 12Os43/20w); 13Os47/21t; 14Os73/22z; 15Os124/23h; 14Os4/25g; 22Ds9/25f; 15Os112/25x (15Os113/25v); 2025-10-20; zu § 389): »Die Pflicht zum Ersatz der Kosten des Rechtsmittelverfahrens ist im § 390 a StPO in Abhängigkeit von der Kostenersatzpflicht nach den §§ 389 und 390 StPO geregelt; fehlt in der erstinstanzlichen Entscheidung ein Ausspruch über die Kostenersatzpflicht und wird dies nicht gerügt, darf das Rechtsmittelgericht diesen Anspruch weder ausdrücklich nachholen noch stillschweigend fingieren.« Gerechnet in `nachholungDesKostenausspruchs` (das Rechtsmittelgericht darf einen fehlenden Ausspruch nicht nachholen).
* **OGH RS0112226** (`ECLI:AT:OGH0002:1999:RS0112226`, 14Os78/99; 1999-06-08; zu § 391): »Der als Ausnahme zu § 392 Abs 1 StPO angelegte Beschwerdeausschluß gemäß § 391 Abs 3 StPO bezieht sich nach seinem eindeutigen Wortlaut nur auf die Ablehnung eines Antrages, die Kosten für uneinbringlich zu erklären, nicht aber auch auf die Aufhebung eines Beschlusses, womit die Kosten für uneinbringlich erklärt wurden.« Gerechnet in `beschwerdeGegenUneinbringlichkeitsentscheidung`.
* **OGH RS0130103** (`ECLI:AT:OGH0002:2015:RS0130103`, 15Os128/14h (15Os30/15y); 13Os113/19w; 2020-01-29; zu § 391): »Wenn das Gericht bei Fassung des einen Fortführungsantrag zurück- oder abweisenden Beschlusses (§ 196 StPO) die unter einem bestimmten Pauschalkosten (§ 196 Abs 2 zweiter Satz StPO) weder in diesem noch mit gesondertem Beschluss für uneinbringlich erklärt, trifft es gerade keine Entscheidung über deren Einbringlichkeit, sondern entfällt diese (§ 391 Abs 2 erster Satz letzter Satzteil StPO), weshalb die Unterlassung der Uneinbringlichkeitserklärung nicht mit Beschwerde geltend gemacht werden kann.« Gerechnet in `beschwerdeGegenUneinbringlichkeitsentscheidung` (Unterlassung der Erklärung, mit Brücke zu `StPO.AntragFortfuehrung`).
* **OLG Wien RW0000209** (`ECLI:AT:OLG0009:1997:RW0000209`, 19Bs373/97; 1997-10-15; Norm StPO § 391): »1. Mit der Bestimmung des Pauschalkostenbeitrags (§ 381 Abs 1 Z 1 StPO) bringt das Gericht nicht nur zum Ausdruck, daß es diesen Betrag als dem Verfahrensaufwand und der wirtschaftlichen Leistungsfähigkeit des Verurteilten angemessen, sondern auch für einbringlich erachtet, sodaß in jeder derartigen Entscheidung auch die Ablehnung einer Uneinbringlicherklärung der Kosten des Strafverfahrens gemäß § 391 Abs 2 StPO zu erblicken ist. 2. Gegen Entscheidungen der Gerichte, mit denen ein Antrag abgelehnt wird, die Kosten für uneinbringlich zu erklären, ist kein Rechtsmittel zulässig (§ 391 Abs 3 StPO). Wenn nun nicht einmal gegen die Ablehnung eines derartigen Antrages eine Beschwerde zulässig ist, dann muß dies umso mehr für den Fall gelten, in dem das Gericht eine Uneinbringlicherklärung der Kosten nach amtswegiger Prüfung ablehnt.« Gerechnet in `beschwerdeGegenUneinbringlichkeitsentscheidung` (Lesart des Oberlandesgerichts Wien; Spannung zu RI0000076).
* **OLG Innsbruck RI0000076** (`ECLI:AT:OLG0819:1998:RI0000076`, 6Bs358/98; 1998-10-06; Norm StPO § 391): »§ 391 StPO hindert nicht, daß sowohl gegen die amtswegige Uneinbringlicherklärung als auch gegen die tatsächliche Kostenbestimmung die Beschwerde auch dann zulässig ist, wenn in der Beschwerde nicht lediglich eine Herabsetzung, sondern die Uneinbringlichkeitserklärung der Pauschalkosten begehrt wird.« Gerechnet in `beschwerdeGegenUneinbringlichkeitsentscheidung` (Lesart des Oberlandesgerichts Innsbruck).

Gelesen und nicht übernommen:
* **§ 389:** RS0101475 (OGH; allgemeiner Ausspruch über die Kostenersatzpflicht im Urteil, die Höhe in gesondertem Beschluss: Verfahrensform, gerechnet in `StPO.KostenVertretung` bei § 395), RS0101497 (OGH; nur Schlagwort „Gesonderte Festsetzung der Kosten bei mehreren Beschuldigten“, ohne Rechtssatz zum Rechnen), RS0101464 (OGH; wann die Rechtsmittelinstanz einen neuen Kostenausspruch aufnimmt: Form des Urteils, die das Modell nicht abbildet), RS0131530 (OGH; Verteidigerkosten eines Mitangeklagten: gerechnet in `StPO.KostenVertretung`), RS0107487 (OGH; Entschädigungsverfahren nach dem Mediengesetz: anderes Gesetz).
* **§ 390:** RS0035919 (OGH; Kostenersatz bei gemeinsamer Vertretung durch einen Rechtsanwalt nach Kopfteilen: zivilrechtlicher Kostenersatz, anderes Verfahren), RS0101347 und RS0101521 (OGH; Ausspruch im Urteil und Voraussetzung für die Bestimmung der Verteidigungskosten nach § 395: gerechnet in `StPO.KostenVertretung`), RS0129436 und RS0097026 (OGH; der Ausspruch gehört in die das Verfahren erledigende Entscheidung, auch in einen Einstellungsbeschluss: Form der Entscheidung, nicht Rechtsfolge), RS0134255 (OGH, 2022; aus § 390 Abs 1a folgt kein Anspruch auf Rückerstattung der Gerichtsgebühren: der Text nennt keinen Anspruchsgrund, das Modell hat kein Feld dafür), RS0134254 (OGH, 2022; keine Pflicht des Gerichts, das Fehlen der Voraussetzungen der Ersatzpflicht ausdrücklich festzustellen: Form), RS0101604 (OGH; die Kostenentscheidung ist nur mit Kostenbeschwerde anfechtbar: Rechtsmittelweg, nicht Inhalt der §§ 389 bis 391), RS0101335 (OGH; die Entscheidung über die Kostenersatzpflicht ist obligatorisch: ohne eigene Rechenregel, im Modell ist die Kostentragung stets eine Ausgabe), RS0126968 (OGH; Erneuerungsverfahren im selbständigen Verfahren nach § 8a MedienG: anderes Gesetz).
* **§ 390a:** RS0101342 und RS0101332 sind in `kostenersatzNachRechtsmittel` und `nachholungDesKostenausspruchs` gerechnet (siehe oben). RS0101552 (OGH, 1984; zu § 390a): »Keine Kostenersatzpflicht nach erfolglosem Wiedereinsetzungsantrag (Ausführung im Akt).« Nur ein Stichwort ohne Rechtssatztext (der Verweis „Ausführung im Akt“ nennt keine Voraussetzung und keinen Umfang), daher keine Rechenregel; für den erfolglosen Wiedereinsetzungsantrag sagt das Modell nichts (nicht übernommen, Altersvermerk: 1984).
* **§ 391:** RG0000126 (OLG Graz, 2016; Verfassungsmäßigkeit des § 393a Abs 1: gerechnet in `StPO.BeitragKostenAngeklagter`), RS0059329 (OGH, 1985; Zurückbehaltungsrecht des Bundes nach dem Gerichtlichen Einbringungsgesetz: anderes Gesetz), RS0100605 (OGH, 1976; unzulässige Aufnahme eines Kostenbestimmungsbeschlusses in ein Urteil nach § 227 FinStrG: anderes Gesetz), RS0088586 (OGH, 1965; Nachlass der Kosten nach § 44 Abs 2 JGG 1961: das Jugendgerichtsgesetz in früherer Fassung, anderes Gesetz), RS0096264 (OGH, 1964; Besetzung beim Schöffengericht für den Beschluss über Uneinbringlichkeit: Altersvermerk, die Gerichtsorganisation hat sich seither geändert), RS0059350 (OGH, 1955; nur Schlagwort „Nachträgliche Feststellung der Einbringlichkeit der Pauschalkosten“, ohne Rechtssatz zum Rechnen; der Gesetzestext § 391 Abs 2 Satz 2 ist in `nachtraeglichErklaerbar` gerechnet).

## Spannungen

### § 391 Abs 3 Satz 1: Beschwerde nur gegen die Ablehnung eines Antrags (Wortlaut) gegen die amtswegige Ablehnung (Oberlandesgericht Wien) und die Beschwerde auch auf Uneinbringlichkeit (Oberlandesgericht Innsbruck)
**Art:** Ergänzung

**Wortlaut:** § 391 Abs 3 Satz 1: „Gegen Entscheidungen der Gerichte, womit ein Antrag abgelehnt wird, die Kosten für uneinbringlich zu erklären, ist kein Rechtsmittel zulässig.“

**Rechtsprechung:** OLG Wien RW0000209 (`ECLI:AT:OLG0009:1997:RW0000209`): Mit der Bestimmung des Pauschalkostenbeitrags bringt das Gericht zum Ausdruck, dass es den Betrag für einbringlich erachtet; darin liegt auch die Ablehnung der Uneinbringlicherklärung, und gegen diese Ablehnung ist erst recht keine Beschwerde zulässig, wenn sie nach amtswegiger Prüfung erfolgt. Dagegen OLG Innsbruck RI0000076 (`ECLI:AT:OLG0819:1998:RI0000076`): § 391 hindere nicht, dass sowohl gegen die amtswegige Uneinbringlicherklärung als auch gegen die tatsächliche Kostenbestimmung die Beschwerde auch dann zulässig ist, wenn nicht lediglich eine Herabsetzung, sondern die Uneinbringlichkeitserklärung der Pauschalkosten begehrt wird. OGH RS0112226: Der Ausschluss bezieht sich nur auf die Ablehnung eines Antrags, nicht auf die Aufhebung eines Beschlusses, mit dem die Kosten für uneinbringlich erklärt wurden.

**Modell:** Der Text sperrt die Beschwerde nur gegen die Ablehnung eines Antrags. Das Modell trägt die Lesart der beiden Oberlandesgerichte zur amtswegigen Ablehnung als Eingabe (`Kostenersatzpflicht.Lesart`) und rechnet je Lesart: Wien sperrt auch die amtswegige Ablehnung, Innsbruck sperrt sie nicht (der Text sagt dazu nichts); bei offener Lesart ist das Ergebnis dort offen, wo die Lesarten verschieden antworten (Satz `lesarten_gehen_nur_bei_amtswegiger_ablehnung_auseinander`). Die Entscheidung des Obersten Gerichtshofs liegt nicht vor (nicht abgefragt: ob es weitere Rechtssätze gibt).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Verfahren, die schon vor 2027 begonnen haben (§ 514 Abs 46):** Für das Außerkrafttreten des § 390 Abs 1a steht keine Übergangsregel im Text; ob er für eine Kostenentscheidung nach dem 31. Dezember 2026 in einem früher begonnenen Verfahren noch gilt, ist offen (`Kostenersatzpflicht.ehrdeliktSonderregelGilt`).
* **‚Antragsteller (§ 71 Abs 1)‘ (§ 390 Abs 1a):** Der Text nennt neben dem Privatankläger den Antragsteller nach § 71 Abs 1; das Modell fasst beide in einer Person zusammen (Annahme), den Privatbeteiligten nennt Abs 1a nicht, er ist daher nicht in die Sperre einbezogen.
* **‚Begehren‘, ‚Antrag‘ und Anzeige (§ 390 Abs 1 Satz 1, Abs 4):** Trägt ein Privatankläger, ein Privatbeteiligter oder ein Anzeiger die Kosten (auf Begehren, auf Antrag oder bei wissentlich falscher Anzeige), trägt der Bund sie nicht (nicht geregelt); ist eine dieser drei Lagen offen, ist auch der Bund offen. Dieselbe Lage ergibt nie zugleich ‚Bund trägt‘ und eine andere Person (Satz `bund_nie_zugleich_mit_anderen`, für alle Eingaben).
* **‚In der Regel‘ (§ 390 Abs 1 Satz 1):** Wann der Bund die Kosten nicht trägt, nennt der Text nicht abschließend; das Modell führt die Ausnahme als Wertung (Voreinstellung offen).
* **‚Soweit‘ (§ 390 Abs 1 Satz 2):** Der Text verteilt die Kosten nach dem Anteil des Einschreitens; das Modell trägt nur, ob der Privatankläger oder der Privatbeteiligte überhaupt ersatzpflichtig ist, nicht die Höhe der Anteile.
* **‚Besondere Gründe‘ (§ 389 Abs 3 Satz 3):** Wann das Gericht die Haftung zur ungeteilten Hand beschränkt, ist Wertung, das Modell führt sie als Eingabe.
* **‚Soweit tunlich‘ (§ 391 Abs 2 Satz 1):** Ob die Erklärung gleich bei Schöpfung des Erkenntnisses möglich ist, trägt das Modell als Tatsache (Eingabe).

## Befunde

* **Kostentragung (`kostentragung_beispiele`):** Bei Schuldspruch besteht die Ersatzpflicht des Angeklagten; die Staatsanwaltschaft haftet nie; der Privatbeteiligte nie bei Diversion; der Privatankläger bei Ehrdelikten im Wege der Telekommunikation nur bei wissentlich falschem Vorwurf (‚nein‘ sperrt); der Bund nie zugleich mit Privatankläger, Privatbeteiligtem oder Anzeiger (Begehren, Antrag und Anzeige wirken im Bund-Zweig).
* **Umfang (`umfang_beispiele`):** Bei Teilfreispruch nur die auf den Schuldspruch entfallenden Kosten, nie mehr als die Gesamtkosten; Erben nie; die Beschränkung im Urteil nur bei besonderen Kosten oder wenigen Fakten (RS0057035).
* **Haftung (`haftung_beispiele`):** Eigener Pauschalbeitrag und eigene Verteidigungskosten einzeln, andere Kosten zur ungeteilten Hand; mehrere Privatankläger wegen derselben Handlung und derselben Personen zur ungeteilten Hand, sonst einzeln; ein einzelner Ankläger oder ein ganz erfolgloses Auftreten ohne Haftung (`haftungMehrererAnklaeger`).
* **Rechtsmittelkosten (`rechtsmittelkosten_beispiele`):** Kosten eines ganz erfolglosen Rechtsmittels des Gegners nie, die Kosten eines erfolgreichen Rechtsmittels des Verpflichteten auch; Wiedereinsetzung und Nichtigkeitsbeschwerde zur Wahrung des Gesetzes ohne Ersatzpflicht.
* **Eintreibung (`eintreibung_beispiele`):** Nur einzutreiben, soweit weder Unterhalt noch Schadensgutmachung gefährdet sind (‚insoweit‘ ist ein Teilbetrag: Kosten abzüglich des größeren der beiden Gefährdungsteile, `Kostenersatzpflicht.einzutreiben` rechnet den Betrag; obere Grenze, notwendige Bedingung); Beschwerde gegen die Ablehnung eines Antrags nie, bei der amtswegigen Ablehnung je nach Lesart.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Beträge sind Cent.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach den Änderungen aus dem Review): 65 Mutanten, 57 gültig, 57 getötet, 0 überlebt, 8 ungültig. Der Überlebende des ersten Laufs (`&&` zu `||` in `kostentragung` beim Privatbeteiligten) ist durch zwei neue Beispiele getötet (Schuldspruch mit Antrag; weder Schuldspruch noch Antrag). Sätze ohne brechenden Mutanten: `staatsanwaltschaft_nie_kostenpflichtig`, `einzelhaftung_der_eigenen_kosten` und `lesarten_gehen_nur_bei_amtswegiger_ablehnung_auseinander`; von Hand gebrochen durch je einen Mutanten (Staatsanwaltschaft ‚nicht geregelt‘ statt ausgeschlossen; die eigenen Kosten zur ungeteilten Hand; die Ablehnung auf Antrag hängt von der Lesart ab), der Bau scheitert jeweils am Satz und an einem Beispiel. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `angeklagterTraegt`, `anzeigerTraegt`, `haftungMehrererAngeklagter`, `nachtraeglichErklaerbar`, `beschwerdeGegenUneinbringlichkeitsentscheidung`.

## Nicht modelliert

* @nicht-modelliert p391/abs1/satz2: Fundstellenvermerk „(BGBl. Nr. 423/1974, Art. I Z. 110)“ ohne Rechtsinhalt.
* @nicht-modelliert p391/abs3/satz2: Fundstellenvermerk „(BGBl. Nr. 145/1969, Art. II Z. 4)“ ohne Rechtsinhalt.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 389 bis 391 StPO, OGH RS0101342, RS0133966, RS0057035, RS0114561, RS0099057, RS0101558, RS0108345, RS0105881, RS0088683, RS0110754, RS0101332, RS0112226, RS0130103, OLG RL0000208, RW0000209, RI0000076 | `kostentragung_beispiele`, `privatanklaeger_ehrdelikt_ab_2027`, `umfang_beispiele`, `haftung_beispiele`, `rechtsmittelkosten_beispiele`, `eintreibung_beispiele`, `staatsanwaltschaft_nie_kostenpflichtig`, `bund_nie_zugleich_mit_anderen`, `bruecke_einzutreiben_antragfortfuehrung`, `bruecke_haftung_antragfortfuehrung`

namespace AustrianLawLean.StPO.Kostenersatzpflicht

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.StPO.Nichtigkeitsgruende (geltendmachungMoeglich)
open AustrianLawLean.StPO.AntragFortfuehrung (Haftung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AVG.Fristen (Tag tagNr)

/-! ## § 389 Abs 1, § 390 Abs 1, 1a, 3 und 4: wer die Kosten trägt -/

/-- Wer als Träger der Kosten des Strafverfahrens in Betracht kommt. -/
inductive Person where
  /-- Der Angeklagte (§ 389). -/
  | angeklagter
  /-- Der Bund (§ 390 Abs 1 Satz 1). -/
  | bund
  /-- Der Privatankläger, auch der Antragsteller nach § 71 Abs 1 (§ 390 Abs 1 Satz 2 und Abs 1a). -/
  | privatanklaeger
  /-- Der Privatbeteiligte, der gemäß § 72 allein das Verfahren beantragt hat (§ 390 Abs 1 Satz 2 und 3). -/
  | privatbeteiligter
  /-- Die Staatsanwaltschaft (§ 390 Abs 3). -/
  | staatsanwaltschaft
  /-- Der Anzeiger (§ 390 Abs 4). -/
  | anzeiger
  deriving DecidableEq, Repr

/-- Die Lage, aus der die Kostentragung folgt. Die Wertungen haben die Voreinstellung offen. -/
structure Lage where
  /-- Das Verfahren endet mit einem Schuldspruch. -/
  schuldspruch : Bool
  /-- Das Verfahren hat auf Begehren eines Privatanklägers stattgefunden. -/
  aufBegehrenDesPrivatanklaegers : Bool
  /-- Das Verfahren hat gemäß § 72 lediglich auf Antrag des Privatbeteiligten stattgefunden. -/
  nurAufAntragDesPrivatbeteiligten : Bool
  /-- Das Verfahren wird nach dem 11. Hauptstück (Diversion) beendet. -/
  beendetNachDemElftenHauptstueck : Bool
  /-- Es geht um üble Nachrede, den Vorwurf einer schon abgetanen Handlung oder Beleidigung, im Wege einer Telekommunikation oder unter Verwendung eines Computersystems begangen. -/
  ehrdeliktImWegeDerTelekommunikation : Bool
  /-- Der Vorwurf wurde wissentlich falsch erhoben. -/
  vorwurfWissentlichFalsch : Wertung := .offen
  /-- Die Anzeige war wissentlich falsch und hat das Verfahren veranlasst. -/
  anzeigeWissentlichFalsch : Wertung := .offen
  /-- Es liegt eine Ausnahme von der Regel vor, dass bei Beendigung auf andere Weise der Bund die Kosten trägt. -/
  ausnahmeVonDerRegel : Wertung := .offen

/-- § 389 Abs 1: Im Fall eines Schuldspruchs ist der Angeklagte zum Ersatz der Kosten zu verpflichten (hinreichend; ohne Schuldspruch sagt § 389 Abs 1 nichts).
    * @key p389/abs1 -/
def angeklagterTraegt (l : Lage) : Ausgang := hinreichend l.schuldspruch

/-- § 390 Abs 1 Satz 2 und 3 und Abs 1a: Der Privatankläger trägt, wenn das Verfahren auf andere Weise als durch Schuldspruch endet und auf sein Begehren stattgefunden hat (hinreichend); bei einem Ehrdelikt im Wege der Telekommunikation nur, wenn er den Vorwurf wissentlich falsch erhoben hat („nur“: notwendige Bedingung, `nein` ist `ausgeschlossen`).
    * @key p390/abs1/satz2
    Vorfassung bis 31. Dezember 2026, im geltenden Text ohne Stelle. -/
def privatanklaegerTraegt (l : Lage) : Ausgang :=
  geltendmachungMoeglich
    (if l.ehrdeliktImWegeDerTelekommunikation then vonWertungNotwendig l.vorwurfWissentlichFalsch else .nichtGeregelt)
    (hinreichend (!l.schuldspruch && l.aufBegehrenDesPrivatanklaegers))

/-- § 390 Abs 1 Satz 2 und 3: Der Privatbeteiligte trägt, wenn das Verfahren auf andere Weise als durch Schuldspruch endet und gemäß § 72 lediglich auf seinen Antrag stattgefunden hat (hinreichend); wird das Strafverfahren nach dem 11. Hauptstück beendet, trifft ihn kein Kostenersatz (`ausgeschlossen`).
    * @key p390/abs1/satz2
    * @key p390/abs1/satz3 -/
def privatbeteiligterTraegt (l : Lage) : Ausgang :=
  geltendmachungMoeglich
    (if l.beendetNachDemElftenHauptstueck then .ausgeschlossen else .nichtGeregelt)
    (hinreichend (!l.schuldspruch && l.nurAufAntragDesPrivatbeteiligten))

/-- § 390 Abs 4: Wurde das Strafverfahren durch eine wissentlich falsche Anzeige veranlasst, hat der Anzeiger die Kosten zu ersetzen (hinreichend; die Wertung `nein` sagt nichts).
    * @key p390/abs4 -/
def anzeigerTraegt (l : Lage) : Ausgang := vonWertungHinreichend l.anzeigeWissentlichFalsch

/-- § 390 Abs 1 Satz 1 mit Satz 2 und Abs 4: Wird das Strafverfahren auf andere Weise als durch Schuldspruch beendigt, trägt die Kosten in der Regel der Bund. Soweit das Verfahren auf Begehren des Privatanklägers oder lediglich auf Antrag des Privatbeteiligten stattgefunden hat oder durch eine wissentlich falsche Anzeige veranlasst wurde, trifft der Ersatz diese Personen (Satz 2, Abs 4); „soweit“ nennt keine Quote, das Modell rechnet nur, ob die Ausnahme eingreift: Trägt einer von ihnen (`besteht`), ist der Bund `nichtGeregelt` (nie `besteht`; was bleibt, regelt der Text nicht), ist das bei einem von ihnen `offen` und bei keinem `besteht`, bleibt es `offen`. Sonst `besteht` die Pflicht des Bundes, wenn keine weitere Ausnahme von der Regel vorliegt (Wertung `ausnahmeVonDerRegel`, Voreinstellung offen). Bei Schuldspruch regelt die Bestimmung nichts.
    * @key p390/abs1/satz1 -/
def bundTraegt (l : Lage) : Ausgang :=
  if l.schuldspruch then .nichtGeregelt
  else match privatanklaegerTraegt l, privatbeteiligterTraegt l, anzeigerTraegt l with
    | .besteht, _, _ | _, .besteht, _ | _, _, .besteht => .nichtGeregelt
    | .offen, _, _ | _, .offen, _ | _, _, .offen => .offen
    | _, _, _ => vonWertungHinreichend (Wertung.nicht l.ausnahmeVonDerRegel)

/-- § 389 Abs 1, § 390 Abs 1 bis 4: Die Kostentragung je Person (die Teile stehen in `angeklagterTraegt`, `bundTraegt`, `privatanklaegerTraegt`, `privatbeteiligterTraegt` und `anzeigerTraegt`). Die Staatsanwaltschaft trägt nie (Abs 3, `ausgeschlossen`).
    * @key p389/abs1
    * @key p390/abs1/satz1
    * @key p390/abs1/satz2
    * @key p390/abs1/satz3
    * @key p390/abs3
    * @key p390/abs4 -/
def kostentragung (p : Person) (l : Lage) : Ausgang :=
  match p with
  | .angeklagter => angeklagterTraegt l
  | .bund => bundTraegt l
  | .privatanklaeger => privatanklaegerTraegt l
  | .privatbeteiligter => privatbeteiligterTraegt l
  | .staatsanwaltschaft => .ausgeschlossen
  | .anzeiger => anzeigerTraegt l

/-- Gilt für eine Kostenentscheidung am Tag `entscheidungstag` die Sonderregel für Ehrdelikte im Wege der Telekommunikation (§ 390 Abs 1a, § 393 Abs 4a)? Bis zum Ablauf des 31. Dezember 2026 `ja` (§ 514 Abs 46). Danach `nein`; für ein Verfahren, das schon vor 2027 begonnen hat, `offen`, weil der Text keine Übergangsregel nennt. -/
def ehrdeliktSonderregelGilt (entscheidungstag : Tag) (verfahrenVor2027Begonnen : Bool) : Wertung :=
  if entscheidungstag ≤ tagNr 2026 12 31 then .ja
  else if verfahrenVor2027Begonnen then .offen else .nein

/-- § 389, § 390 an einem bestimmten Entscheidungstag (§ 514 Abs 46): Mit der Sonderregel wie `kostentragung`, ohne sie so, als wäre das Ehrdelikt kein Fall des Abs 1a; ist offen, ob sie gilt, nur dann ein Ergebnis, wenn beide Wege dasselbe sagen.
    Vorfassung bis 31. Dezember 2026, im geltenden Text ohne Stelle. -/
def kostentragungAm (entscheidungstag : Tag) (verfahrenVor2027Begonnen : Bool) (p : Person) (l : Lage) : Ausgang :=
  let mit_ := kostentragung p l
  let ohne := kostentragung p { l with ehrdeliktImWegeDerTelekommunikation := false }
  match ehrdeliktSonderregelGilt entscheidungstag verfahrenVor2027Begonnen with
  | .ja => mit_
  | .nein => ohne
  | .offen => if mit_ = ohne then mit_ else .offen

/-- Rechtsprechung (RS0099057) zu § 389 Abs 2 und § 390: Wurde ein Privatanklageverfahren teils mit Schuldspruch, teils mit Freispruch erledigt, trifft die Kostenersatzpflicht jede der Parteien nur insoweit, als sie unterlegen ist: der Angeklagte für die auf den Schuldspruch, der Privatankläger für die auf den Freispruch entfallenden Kosten. Das Modell nennt je Teil den Träger (Eingabe: die Kosten entfallen auf den Schuldspruch, sonst auf den Freispruch).
    * Rechtsprechung zu § 389. -/
def kostentragungBeiTeilfreispruchPrivatanklage (entfaelltAufDenSchuldspruch : Bool) : Person :=
  if entfaelltAufDenSchuldspruch then .angeklagter else .privatanklaeger

/-! ## § 389 Abs 2 und 3 Satz 1: Umfang -/

/-- § 389 Abs 2: Wird das Strafverfahren gegen einen Angeklagten wegen mehrerer Straftaten teils mit Schuld-, teils mit Freispruch erledigt, ist der Angeklagte nur zum Ersatz jener Kosten (Cent) zu verpflichten, die sich auf den Schuldspruch beziehen. Ohne Teilfreispruch bleiben die Gesamtkosten.
    * @key p389/abs2 -/
def ersatzfaehigeKosten (gesamt aufDenSchuldspruch : Nat) (teilfreispruch : Bool) : Nat :=
  if teilfreispruch then min gesamt aufDenSchuldspruch else gesamt

/-- Rechtsprechung (RS0057035, RS0114561) zu § 389 Abs 2: Eine Beschränkung der Ersatzpflicht im Urteil ist nur dann auszusprechen, wenn von zahlreichen Fakten nur wenige zu einem Schuldspruch führten oder wenn besondere Kosten (zum Beispiel Sachverständigengebühren) nur in Ansehung eines Faktums aufgelaufen sind, dessentwegen der Angeklagte nicht schuldig gesprochen wurde (notwendige Bedingung: fehlen beide, `ausgeschlossen`). Sonst ist auf Teilfreisprüche nur durch geringere Bemessung des Pauschalkostenbeitrags Rücksicht zu nehmen. Altersvermerk: beide Rechtssätze betreffen das Disziplinarverfahren der Rechtsanwälte, in dem § 389 Abs 2 sinngemäß gilt.
    * Rechtsprechung zu § 389. -/
def beschraenkungAufSchuldspruch (besondereKostenNurFuerFreigesprochenenFakt : Bool) (nurWenigeVonZahlreichenFaktenGefuehrtZumSchuldspruch : Wertung) : Ausgang :=
  if besondereKostenNurFuerFreigesprochenenFakt then .nichtGeregelt else vonWertungNotwendig nurWenigeVonZahlreichenFaktenGefuehrtZumSchuldspruch

/-- § 389 Abs 3 Satz 1: Die Verpflichtung zum Ersatz der Kosten trifft den rechtskräftig Verurteilten nur für seine Person; sie geht nicht auf die Erben über (`ausgeschlossen`). Ist die Verurteilung nicht rechtskräftig, sagt der Satz dazu nichts.
    * @key p389/abs3/satz1 -/
def uebergangAufErben (rechtskraeftigVerurteilt : Bool) : Ausgang :=
  if rechtskraeftigVerurteilt then .ausgeschlossen else .nichtGeregelt

/-! ## § 389 Abs 3 Satz 2 und 3, § 390 Abs 2: Haftung mehrerer -/

/-- Die Kosten, für die mehrere Angeklagte haften (§ 389 Abs 3 Satz 2 und 3). -/
inductive Kostenposten where
  /-- Der Pauschalkostenbeitrag, der dem gegen den Angeklagten gefällten Erkenntnis entspricht. -/
  | eigenerPauschalbeitrag
  /-- Die Kosten, die durch die Verteidigung des Angeklagten entstanden sind. -/
  | eigeneVerteidigung
  /-- Die Kosten besonderer, nur bei ihm eingetretener Ereignisse. -/
  | besonderesEreignis
  /-- Die Kosten, die durch sein besonderes Verschulden entstanden sind. -/
  | besonderesVerschulden
  /-- Alle anderen Kosten des Strafverfahrens. -/
  | andere
  deriving DecidableEq, Repr

/-- § 389 Abs 3 Satz 2 und 3: Von mehreren Angeklagten ist jeder einzelne zur Tragung des Pauschalkostenbeitrags, der dem gegen ihn gefällten Erkenntnis entspricht, sowie der Kosten zu verurteilen, die durch seine Verteidigung oder durch besondere, nur bei ihm eingetretene Ereignisse oder durch sein besonderes Verschulden entstanden sind (einzeln); zur Bezahlung aller anderen Kosten sind sämtliche Angeklagten zur ungeteilten Hand zu verurteilen.
    * @key p389/abs3/satz2
    * @key p389/abs3/satz3 -/
def haftungMehrererAngeklagter : Kostenposten → Haftung
  | .andere => .ungeteilteHand
  | _ => .einzeln

/-- § 389 Abs 3 Satz 3 (zweiter Teil): Findet das Gericht besondere Gründe (Wertung), kann es die Haftung zur ungeteilten Hand beschränken: Für die anderen Kosten ist das eine Befugnis (hinreichend), für die Kosten, für die jeder einzeln haftet, stellt sich die Frage nicht.
    * @key p389/abs3/satz3 -/
def beschraenkungDerHaftung (k : Kostenposten) (besondereGruende : Wertung) : Ausgang :=
  if k = .andere then vonWertungHinreichend besondereGruende else .nichtGeregelt

/-- § 390 Abs 2 Satz 1 und 2: Haben mehrere Privatankläger oder Privatbeteiligte wegen derselben Handlung erfolglos Bestrafung derselben Personen begehrt, haften sie zur ungeteilten Hand; haben sie erfolglos die Bestrafung verschiedener Personen oder derselben Personen wegen verschiedener Handlungen begehrt, haftet jeder für die besonderen Kosten seines Antrags und für den Pauschalkostenbeitrag, der zu entrichten gewesen wäre, wenn seine Anklage den einzigen Gegenstand gebildet hätte (einzeln, dazu die Anteile an den gemeinsamen Kosten nach dem Maß der Beteiligung). Beide Sätze setzen voraus, dass sie erfolglos begehrt haben (`erfolglos`) und dass es mehrere sind (`anzahl` mindestens zwei); sonst regelt Abs 2 die Haftung nicht (`none`).
    * @key p390/abs2/satz1
    * @key p390/abs2/satz2 -/
def haftungMehrererAnklaeger (erfolglos dieselbeHandlungDieselbenPersonen : Bool) (anzahl : Nat) : Option Haftung :=
  if erfolglos && 2 ≤ anzahl then some (if dieselbeHandlungDieselbenPersonen then .ungeteilteHand else .einzeln) else none

/-! ## § 390a: Kosten des Rechtsmittelverfahrens und des Wiederaufnahmeverfahrens -/

/-- Wer ein Rechtsmittel ergreift (§ 390a Abs 1). -/
inductive Rechtsmittelwerber where
  /-- Der zum Kostenersatz Verpflichtete selbst. -/
  | verpflichteter
  /-- Der gesetzliche Vertreter des Verpflichteten (RS0088683). -/
  | gesetzlicherVertreter
  /-- Die Staatsanwaltschaft als Gegner. -/
  | staatsanwaltschaft
  /-- Der Privatankläger als Gegner. -/
  | privatanklaeger
  /-- Der Privatbeteiligte als Gegner. -/
  | privatbeteiligter
  deriving DecidableEq, Repr

/-- Ob der Rechtsmittelwerber der Gegner des Verpflichteten ist. -/
def Rechtsmittelwerber.istGegner : Rechtsmittelwerber → Bool
  | .staatsanwaltschaft | .privatanklaeger | .privatbeteiligter => true
  | .verpflichteter | .gesetzlicherVertreter => false

/-- § 390a Abs 1 Satz 1 mit RS0101558, RS0108345, RS0105881, RS0088683: Den nach den §§ 389 und 390 zum Kostenersatz Verpflichteten fallen auch die Kosten des Rechtsmittelverfahrens zur Last, sofern sie nicht durch ein ganz erfolglos gebliebenes Rechtsmittel des Gegners verursacht worden sind (`ausgeschlossen`, auch die Kosten einer amtswegigen Maßnahme nicht). Für erfolgreiche Rechtsmittel enthält die Bestimmung keine Sonderregel: Die Kosten fallen auch dann zur Last, wenn der Verpflichtete erfolgreicher Rechtsmittelwerber ist; ebenso die Kosten eines Rechtsmittels des gesetzlichen Vertreters. Ist der Grund der Ersatzpflicht nicht gegeben, sagt der Satz nichts; offen bleibt offen.
    * @key p390a/abs1/satz1 -/
def rechtsmittelkostenDesVerpflichteten (grund : Ausgang) (w : Rechtsmittelwerber) (ganzErfolglos kostenEinerAmtswegigenMassnahme : Bool) : Ausgang :=
  if (w.istGegner && ganzErfolglos) || kostenEinerAmtswegigenMassnahme then .ausgeschlossen
  else match grund with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt

/-- § 390a Abs 1 Satz 2 mit RS0108345: Ist ein solches (ganz erfolglos gebliebenes) Rechtsmittel vom Privatankläger oder vom Privatbeteiligten ergriffen worden, so ist ihm der Ersatz der dadurch verursachten Kosten unabhängig vom Ausgang des Verfahrens aufzuerlegen. Das Modell liest „ein solches“ wie der Oberste Gerichtshof als gänzlich erfolgloses Rechtsmittel; die Kosten sind die besonderen Kosten des Rechtsmittelverfahrens. Ein erfolgreiches oder teilweise erfolgreiches Rechtsmittel dieser Personen löst keine Pflicht aus (`nichtGeregelt`).
    * @key p390a/abs1/satz2 -/
def kostenDesGanzErfolglosenRechtsmittels (w : Rechtsmittelwerber) (ganzErfolglos : Bool) : Ausgang :=
  hinreichend ((w = .privatanklaeger || w = .privatbeteiligter) && ganzErfolglos)

/-- Rechtsprechung (RS0101342, RS0133966) zu § 389 und § 390a: Bleibt der Schuldspruch auch nur in Ansehung einer einzigen strafbaren Handlung aufrecht, sind dem Angeklagten (unbeschadet § 389 Abs 2) weiterhin die gesamten Kosten aufzuerlegen, auch bei Teilaufhebung mit Rückverweisung. Eine Kostenersatzpflicht ist nicht aufzuerlegen, wenn die Schuldsprüche des angefochtenen Urteils zur Gänze aufgehoben werden; rechtskräftige Schuldsprüche aus einem früheren Rechtsgang ändern daran nichts (sie zählen nicht zu den verbleibenden).
    * Rechtsprechung zu § 389. -/
def kostenersatzNachRechtsmittel (verbleibendeSchuldspruecheDesAngefochtenenUrteils : Nat) : Ausgang :=
  if verbleibendeSchuldspruecheDesAngefochtenenUrteils = 0 then .ausgeschlossen else .besteht

/-- Rechtsprechung (RS0101332) zu § 390a Abs 1: Die Pflicht zum Ersatz der Kosten des Rechtsmittelverfahrens hängt von der Kostenersatzpflicht nach den §§ 389 und 390 ab; fehlt in der erstinstanzlichen Entscheidung ein Ausspruch über die Kostenersatzpflicht und wird das nicht gerügt, darf das Rechtsmittelgericht den Anspruch weder ausdrücklich nachholen noch stillschweigend fingieren (`ausgeschlossen`).
    * Rechtsprechung zu § 390a. -/
def nachholungDesKostenausspruchs (ausspruchFehltImUrteilDerErstenInstanz rechtsmittelgericht : Bool) : Ausgang :=
  if ausspruchFehltImUrteilDerErstenInstanz && rechtsmittelgericht then .ausgeschlossen else .nichtGeregelt

/-- Ein Begehren, dessen Erfolglosigkeit Kosten verursacht (§ 390a Abs 2 mit der Rechtsprechung). -/
inductive Antragsart where
  /-- Das Begehren um Wiederaufnahme des Verfahrens (Abs 2). -/
  | wiederaufnahme
  /-- Die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes (RS0110754). -/
  | nichtigkeitsbeschwerdeZurWahrungDesGesetzes
  deriving DecidableEq, Repr

/-- § 390a Abs 2 mit RS0110754 und RL0000208: Für die durch ein erfolgloses Begehren um Wiederaufnahme des Verfahrens verursachten Kosten haftet der Antragsteller (hinreichend). Im Verfahren auf Grund einer Nichtigkeitsbeschwerde zur Wahrung des Gesetzes gibt es keine Kostenersatzpflicht (es ist kein Rechtsmittelverfahren; `ausgeschlossen`). Zum erfolglosen Wiedereinsetzungsantrag sagt das Modell nichts (RS0101552 ist nur ein Stichwort, siehe Kopf). Im Wiederaufnahmeverfahren zu einem Beschluss über die bedingte Entlassung (§ 46 Abs 1 StGB) ist Abs 2 nicht anzuwenden (`ausgeschlossen`), weil dort kein grundsätzlicher Kostenersatz vorgesehen ist.
    * @key p390a/abs2 -/
def kostenersatzNachErfolglosemAntrag (a : Antragsart) (erfolglos betrifftBeschlussUeberBedingteEntlassung : Bool) : Ausgang :=
  match a with
  | .wiederaufnahme => if betrifftBeschlussUeberBedingteEntlassung then .ausgeschlossen else hinreichend erfolglos
  | .nichtigkeitsbeschwerdeZurWahrungDesGesetzes => .ausgeschlossen

/-! ## § 391: Eintreibung und Uneinbringlichkeit -/

/-- Die Teilbeträge der Kosten (Cent), deren Eintreibung den notwendigen Unterhalt des Ersatzpflichtigen und seiner Familie (`unterhalt`) oder die Erfüllung der Pflicht zur Schadensgutmachung (`schadensgutmachung`) gefährden würde (§ 391 Abs 1 Satz 1). Das Gericht bemisst sie; sie sind Eingaben (kein Betrag: `0`, die Gefährdung betrifft den ganzen Betrag: die Kosten).
    Annahme: Die beiden Teile überschneiden sich (dasselbe Vermögen deckt beide Pflichten nur einmal), der nicht einzutreibende Teil ist der größere. -/
structure Gefaehrdung391 where
  /-- Der Teil, dessen Eintreibung den zu einer einfachen Lebensführung notwendigen Unterhalt gefährden würde. -/
  unterhalt : Nat
  /-- Der Teil, dessen Eintreibung die Erfüllung der Pflicht zur Schadensgutmachung gefährden würde. -/
  schadensgutmachung : Nat
  deriving DecidableEq, Repr

/-- § 391 Abs 1 Satz 1: Der Teil der Kosten, der wegen der Gefährdung nicht einzutreiben ist: der größere der beiden Teilbeträge (Annahme: sie überschneiden sich). -/
def nichtEinzutreibenderTeil (g : Gefaehrdung391) : Nat := max g.unterhalt g.schadensgutmachung

/-- § 391 Abs 1 Satz 1: Die Kosten sind vom Ersatzpflichtigen nur insoweit einzutreiben, als dadurch weder der zu einer einfachen Lebensführung notwendige Unterhalt des Ersatzpflichtigen und seiner Familie, für deren Unterhalt er zu sorgen hat, noch die Erfüllung der aus der strafbaren Handlung entspringenden Pflicht zur Schadensgutmachung gefährdet wird: Der Höchstbetrag, der eingetrieben werden darf (Cent), sind die Kosten abzüglich des nicht einzutreibenden Teils (nie unter null). „nur insoweit“ ist Obergrenze: Ob der Höchstbetrag auch einzutreiben ist, sagt die Bestimmung nicht.
    * @key p391/abs1/satz1 -/
def hoechstbetragEinzutreiben (kosten : Nat) (g : Gefaehrdung391) : Nat := kosten - nichtEinzutreibenderTeil g

/-- § 391 Abs 1 Satz 1: Soll ein Betrag (Cent) eingetrieben werden, der über dem Höchstbetrag liegt, ist die Eintreibung insoweit `ausgeschlossen` (für den ganzen Betrag, der Höchstbetrag ist das Maß der Zulässigkeit); bis zum Höchstbetrag sagt der Satz nicht, dass eingetrieben wird (`nichtGeregelt`, notwendige Bedingung, nicht hinreichende).
    * @key p391/abs1/satz1 -/
def einzutreiben (kosten betrag : Nat) (g : Gefaehrdung391) : Ausgang :=
  if hoechstbetragEinzutreiben kosten g < betrag then .ausgeschlossen else .nichtGeregelt

/-- § 391 Abs 2 Satz 1: Ist nach den im Verfahren hervorgekommenen Umständen mit Grund anzunehmen, dass die Kosten wegen Mittellosigkeit auch nicht zum Teil hereingebracht werden können, hat das Gericht, soweit tunlich, gleich bei Schöpfung des Erkenntnisses die Kosten für uneinbringlich zu erklären (hinreichend; ist die Erklärung nicht tunlich, entfällt die Entscheidung über die Einbringlichkeit, `nichtGeregelt`). Das Modul ruft dafür `StPO.AntragFortfuehrung.uneinbringlichZuErklaeren` auf, die Regel für den Pauschalkostenbeitrag beim Fortführungsantrag, der nach § 196 Abs 2 Satz 5 auf § 391 verweist; es führt sie nicht ein zweites Mal.
    * @key p391/abs2/satz1 -/
def kostenUneinbringlich (mittellosigkeitAnzunehmen : Wertung) (tunlichBeiSchoepfungDesErkenntnisses : Bool) : Ausgang :=
  AustrianLawLean.StPO.AntragFortfuehrung.uneinbringlichZuErklaeren mittellosigkeitAnzunehmen tunlichBeiSchoepfungDesErkenntnisses

/-- § 391 Abs 2 Satz 2: Der Beschluss, womit die Kosten für uneinbringlich erklärt werden, kann jederzeit aufgehoben werden (ist ein solcher Beschluss ergangen, `besteht` die Befugnis; sonst gibt es nichts aufzuheben).
    * @key p391/abs2/satz2 -/
def erklaerungAufhebbar (erklaerungErgangen : Bool) : Ausgang := hinreichend erklaerungErgangen

/-- § 391 Abs 2 Satz 2 (zweiter Teil): Kommen später Umstände der bezeichneten Art (Mittellosigkeit) hervor, kann der Beschluss nachträglich gefasst werden (hinreichend).
    * @key p391/abs2/satz2 -/
def nachtraeglichErklaerbar (spaeterMittellosigkeitHervorgekommen : Wertung) : Ausgang :=
  vonWertungHinreichend spaeterMittellosigkeitHervorgekommen

/-- Die Entscheidungen zur Uneinbringlichkeit, gegen die sich die Frage der Beschwerde stellt. -/
inductive Uneinbringlichkeitsentscheidung where
  /-- Ein Gericht lehnt einen Antrag ab, die Kosten für uneinbringlich zu erklären (Abs 3 Satz 1). -/
  | ablehnungAufAntrag
  /-- Ein Gericht lehnt nach amtswegiger Prüfung ab (RW0000209, RI0000076). -/
  | ablehnungAmtswegig
  /-- Ein Beschluss, womit die Kosten für uneinbringlich erklärt wurden, wird aufgehoben (RS0112226). -/
  | aufhebung
  /-- Das Gericht trifft keine Entscheidung über die Einbringlichkeit (RS0130103). -/
  | unterlassung
  deriving DecidableEq, Repr

/-- Die Lesart zur amtswegigen Ablehnung: die des Oberlandesgerichts Wien (RW0000209: ausgeschlossen), die des Oberlandesgerichts Innsbruck (RI0000076: § 391 hindert die Beschwerde nicht) oder noch nicht entschieden (`offen`: die beiden Lesarten gehen auseinander, der Oberste Gerichtshof ist nicht abgefragt). -/
inductive Lesart where
  | olgWien
  | olgInnsbruck
  | offen
  deriving DecidableEq, Repr

/-- § 391 Abs 3 Satz 1 mit RS0112226, RS0130103, RW0000209, RI0000076: Gegen die Ablehnung eines Antrags, die Kosten für uneinbringlich zu erklären, ist kein Rechtsmittel zulässig (`ausgeschlossen`). Der Ausschluss gilt nicht für die Aufhebung eines Beschlusses, womit die Kosten für uneinbringlich erklärt wurden (`nichtGeregelt`, die Zulässigkeit regelt § 392). Die Unterlassung einer Erklärung kann nicht mit Beschwerde geltend gemacht werden (`ausgeschlossen`), weil dann keine Entscheidung ergeht. Zur amtswegigen Ablehnung gehen die Oberlandesgerichte auseinander (Spannung): Je nach Lesart `ausgeschlossen` (Wien) oder `nichtGeregelt` (Innsbruck), bei offener Lesart `offen`; für alle anderen Entscheidungen hängt das Ergebnis nicht von der Lesart ab.
    * @key p391/abs3/satz1 -/
def beschwerdeGegenUneinbringlichkeitsentscheidung (e : Uneinbringlichkeitsentscheidung) (l : Lesart) : Ausgang :=
  match e with
  | .ablehnungAufAntrag | .unterlassung => .ausgeschlossen
  | .aufhebung => .nichtGeregelt
  | .ablehnungAmtswegig => match l with
    | .olgWien => .ausgeschlossen
    | .olgInnsbruck => .nichtGeregelt
    | .offen => .offen

/-! ## Sätze -/

/-- Die Sonderregel für Ehrdelikte im Wege der Telekommunikation gilt bis Ende 2026; ab 2027 verlangt die Kostenpflicht des Privatanklägers den wissentlich falschen Vorwurf auch hier nicht mehr (für neue Verfahren), und für vorher begonnene Verfahren ist das Ergebnis offen. -/
theorem privatanklaeger_ehrdelikt_ab_2027 :
    let l : Lage := { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false,
                      ehrdeliktImWegeDerTelekommunikation := true, vorwurfWissentlichFalsch := .nein }
    kostentragungAm (tagNr 2026 12 31) false .privatanklaeger l = .ausgeschlossen ∧ kostentragungAm (tagNr 2027 1 1) false .privatanklaeger l = .besteht ∧
    kostentragungAm (tagNr 2027 1 1) true .privatanklaeger l = .offen ∧ kostentragungAm (tagNr 2027 1 1) true .angeklagter l = .nichtGeregelt ∧
    kostentragungAm (tagNr 2026 12 31) true .privatanklaeger l = .ausgeschlossen := by
  decide +kernel

/-- Die Staatsanwaltschaft kann nie zum Ersatz der Kosten verurteilt werden: für jede Lage (§ 390 Abs 3). -/
theorem staatsanwaltschaft_nie_kostenpflichtig (l : Lage) : kostentragung .staatsanwaltschaft l = .ausgeschlossen := rfl

/-- Der Angeklagte ist bei Schuldspruch zu verpflichten, für jede Lage (§ 389 Abs 1). -/
theorem angeklagter_bei_schuldspruch (l : Lage) (h : l.schuldspruch = true) : kostentragung .angeklagter l = .besteht := by
  simp [kostentragung, angeklagterTraegt, hinreichend, h]

/-- Bei Schuldspruch regelt § 390 Abs 1 Satz 1 für den Bund nichts, für jede Lage. -/
theorem bund_bei_schuldspruch_nichtGeregelt (l : Lage) (h : l.schuldspruch = true) : kostentragung .bund l = .nichtGeregelt := by
  simp [kostentragung, bundTraegt, h]

/-- Bei einer Beendigung nach dem 11. Hauptstück trifft den Privatbeteiligten kein Kostenersatz, für jede Lage (§ 390 Abs 1 Satz 3). -/
theorem privatbeteiligter_nie_bei_diversion (l : Lage) (h : l.beendetNachDemElftenHauptstueck = true) : kostentragung .privatbeteiligter l = .ausgeschlossen := by
  simp [kostentragung, privatbeteiligterTraegt, h, geltendmachungMoeglich]

/-- Bei einem Ehrdelikt im Wege der Telekommunikation trifft den Privatankläger kein Kostenersatz, wenn er den Vorwurf nicht wissentlich falsch erhoben hat (§ 390 Abs 1a), für jede Lage. -/
theorem privatanklaeger_ehrdelikt_ohne_wissentlichkeit (l : Lage) (h1 : l.ehrdeliktImWegeDerTelekommunikation = true) (h2 : l.vorwurfWissentlichFalsch = .nein) :
    kostentragung .privatanklaeger l = .ausgeschlossen := by
  simp [kostentragung, privatanklaegerTraegt, h1, h2, vonWertungNotwendig, geltendmachungMoeglich]

/-- Die ersatzfähigen Kosten bei Teilfreispruch übersteigen weder die Gesamtkosten noch die auf den Schuldspruch entfallenden Kosten (§ 389 Abs 2), für alle Beträge. -/
theorem teilfreispruch_nie_ueber_beiden (g a : Nat) : ersatzfaehigeKosten g a true ≤ g ∧ ersatzfaehigeKosten g a true ≤ a := by
  unfold ersatzfaehigeKosten; simp; omega

/-- Ohne Teilfreispruch bleiben die Gesamtkosten ersatzfähig (§ 389 Abs 2 gilt nur bei Teilfreispruch). -/
theorem ohne_teilfreispruch_gesamtkosten (g a : Nat) : ersatzfaehigeKosten g a false = g := rfl

/-- Die ersatzfähigen Kosten übersteigen in keinem Fall die Gesamtkosten. -/
theorem ersatzfaehige_nie_ueber_gesamt (g a : Nat) (t : Bool) : ersatzfaehigeKosten g a t ≤ g := by
  unfold ersatzfaehigeKosten; cases t <;> simp <;> omega

/-- Die Erben haften nie, wenn der Verurteilte rechtskräftig verurteilt war (§ 389 Abs 3 Satz 1). -/
theorem erben_haften_nie (rk : Bool) (h : rk = true) : uebergangAufErben rk = .ausgeschlossen := by
  simp [uebergangAufErben, h]

/-- Die Haftung eines Angeklagten für den eigenen Pauschalbeitrag und die eigene Verteidigung ist stets die Einzelhaftung, für andere Kosten die ungeteilte Hand (§ 389 Abs 3 Satz 2 und 3). -/
theorem einzelhaftung_der_eigenen_kosten (k : Kostenposten) : haftungMehrererAngeklagter k = .ungeteilteHand ↔ k = .andere := by
  cases k <;> simp [haftungMehrererAngeklagter]

/-- Die Haftung zur ungeteilten Hand setzt Erfolglosigkeit, dieselbe Handlung, dieselben Personen und mindestens zwei Ankläger voraus (§ 390 Abs 2), für jede Anzahl. -/
theorem ungeteilte_hand_setzt_gleichen_gegenstand_voraus (e d : Bool) (n : Nat) (h : haftungMehrererAnklaeger e d n = some .ungeteilteHand) :
    e = true ∧ d = true ∧ 2 ≤ n := by
  unfold haftungMehrererAnklaeger at h
  split at h
  · rename_i hc
    simp at hc
    cases d <;> simp_all
  · cases h

/-- Kosten eines ganz erfolglos gebliebenen Rechtsmittels des Gegners trägt der Verpflichtete nie, für jeden Grund und jede Eingabe (§ 390a Abs 1 Satz 1, RS0108345). -/
theorem gegner_ganz_erfolglos_nie (grund : Ausgang) (w : Rechtsmittelwerber) (h : w.istGegner = true) (k : Bool) :
    rechtsmittelkostenDesVerpflichteten grund w true k = .ausgeschlossen := by
  simp [rechtsmittelkostenDesVerpflichteten, h]

/-- Die Kosten eines ganz erfolglosen Rechtsmittels des Privatanklägers oder Privatbeteiligten trägt dieser (§ 390a Abs 1 Satz 2). -/
theorem privatanklaeger_traegt_eigenes_erfolgloses_rechtsmittel :
    kostenDesGanzErfolglosenRechtsmittels .privatanklaeger true = .besteht ∧ kostenDesGanzErfolglosenRechtsmittels .privatbeteiligter true = .besteht := by
  decide

/-- Der Satz 1 und der Satz 2 des § 390a Abs 1 stimmen für das ganz erfolglose Rechtsmittel des Gegners überein: Was der Verpflichtete nicht trägt, trägt der Rechtsmittelwerber (Privatankläger, Privatbeteiligter) selbst. -/
theorem erfolgloses_rechtsmittel_des_gegners_traegt_der_werber (w : Rechtsmittelwerber) (h : w = .privatanklaeger ∨ w = .privatbeteiligter) :
    rechtsmittelkostenDesVerpflichteten .besteht w true false = .ausgeschlossen ∧ kostenDesGanzErfolglosenRechtsmittels w true = .besteht := by
  rcases h with rfl | rfl <;> decide

/-- Brücke zu `StPO.AntragFortfuehrung`: Für den Maßstab der Eintreibung des Pauschalkostenbeitrags beim Fortführungsantrag (§ 196 Abs 2 Satz 5 mit § 391 Abs 1) gilt derselbe Maßstab wie hier, wenn die Schadensgutmachung nicht gefährdet ist: für alle Kosten, Beträge und jeden gefährdeten Teil des Unterhalts (beide Seiten rechnen unabhängig: dort ein Teilbetrag, hier das Maximum zweier). -/
theorem bruecke_einzutreiben_antragfortfuehrung (k b u : Nat) :
    einzutreiben k b ⟨u, 0⟩ = AustrianLawLean.StPO.AntragFortfuehrung.einzutreiben k b u := by
  unfold einzutreiben hoechstbetragEinzutreiben nichtEinzutreibenderTeil AustrianLawLean.StPO.AntragFortfuehrung.einzutreiben
  simp

/-- Die Eintreibung eines Betrags über den Kosten ist stets ausgeschlossen (§ 391 Abs 1 Satz 1, auch ohne jede Gefährdung), für alle Kosten und jeden gefährdeten Teil. -/
theorem nie_mehr_einzutreiben_als_kosten (k b : Nat) (g : Gefaehrdung391) (h : k < b) : einzutreiben k b g = .ausgeschlossen := by
  unfold einzutreiben hoechstbetragEinzutreiben
  have : k - nichtEinzutreibenderTeil g ≤ k := Nat.sub_le _ _
  simp; omega

/-- Ist die Eintreibung des ganzen Betrags nicht ausgeschlossen, bleibt der nicht gefährdete Teil: Der Höchstbetrag zusammen mit dem nicht einzutreibenden Teil übersteigt die Kosten nie, und ein gefährdeter Teil ab der Höhe der Kosten lässt nichts mehr zu (Teilbetrag, nicht „alles oder nichts“: ein kleinerer gefährdeter Teil lässt den Rest zu). -/
theorem teilbetrag_nicht_alles_oder_nichts (k : Nat) (g : Gefaehrdung391) :
    hoechstbetragEinzutreiben k g + nichtEinzutreibenderTeil g ≥ k ∧ (k ≤ nichtEinzutreibenderTeil g → hoechstbetragEinzutreiben k g = 0) := by
  unfold hoechstbetragEinzutreiben
  omega

/-- Brücke zu `StPO.AntragFortfuehrung`: Die Uneinbringlichkeit nach § 391 Abs 2 Satz 1 ist nur dann `besteht`, wenn die Mittellosigkeit anzunehmen ist und die Erklärung tunlich ist (für alle Eingaben); sie ruft die Erklärung des Fortführungsantrags auf und führt sie nicht ein zweites Mal. -/
theorem uneinbringlich_nur_bei_mittellosigkeit_und_tunlichkeit (m : Wertung) (t : Bool) (h : kostenUneinbringlich m t = .besteht) :
    m = .ja ∧ t = true := by
  cases m <;> cases t <;> simp_all [kostenUneinbringlich, AustrianLawLean.StPO.AntragFortfuehrung.uneinbringlichZuErklaeren, vonWertungHinreichend, Wertung.und, Wertung.ofBool]

/-- Brücke zu `StPO.AntragFortfuehrung`: Die Haftung mehrerer Privatankläger bei erfolgloser Begehren wegen derselben Handlung und derselben Personen stimmt mit der Haftung mehrerer Opfer beim Fortführungsantrag (§ 196 Abs 2 Satz 3) überein, für jede Anzahl ab zwei. Haben sie Verschiedenes begehrt, haftet jeder einzeln, auch bei hoher Zahl. -/
theorem bruecke_haftung_antragfortfuehrung (n : Nat) (h : 2 ≤ n) :
    haftungMehrererAnklaeger true true n = some (AustrianLawLean.StPO.AntragFortfuehrung.haftungDerOpfer n) ∧ haftungMehrererAnklaeger true false n = some .einzeln := by
  unfold haftungMehrererAnklaeger AustrianLawLean.StPO.AntragFortfuehrung.haftungDerOpfer
  simp [h]

/-- Der Bund trägt die Kosten nie zugleich mit einer der anderen Personen, die als Träger nach den Sätzen 2 bis 4 des § 390 Abs 1 und Abs 4 in Betracht kommen (die Ausnahmen wirken im Zweig des Bundes): Wo für den Bund `besteht` gilt, gilt es für den Angeklagten, den Privatankläger, den Privatbeteiligten und den Anzeiger nicht, für jede Lage und jede Eingabe der Wertungen. -/
theorem bund_nie_zugleich_mit_anderen (l : Lage) (h : kostentragung .bund l = .besteht) :
    kostentragung .angeklagter l ≠ .besteht ∧ kostentragung .privatanklaeger l ≠ .besteht ∧
    kostentragung .privatbeteiligter l ≠ .besteht ∧ kostentragung .anzeiger l ≠ .besteht := by
  obtain ⟨a, b, c, d, e, f, g, w⟩ := l
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> cases w <;> revert h <;> decide

/-- Beispiel zum Begehren: Dieselbe Lage (Beendigung ohne Schuldspruch auf Begehren des Privatanklägers, keine Ausnahme sonst) gibt für den Privatankläger `besteht` und für den Bund `nichtGeregelt`, nicht zugleich `besteht`; ohne Begehren und Antrag gibt sie für den Bund `besteht`, für den Privatankläger `nichtGeregelt`. -/
theorem begehren_und_antrag_wirken_im_bund_zweig :
    kostentragung .privatanklaeger { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false, ausnahmeVonDerRegel := .nein, anzeigeWissentlichFalsch := .nein } = .besteht ∧
    kostentragung .bund { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false, ausnahmeVonDerRegel := .nein, anzeigeWissentlichFalsch := .nein } = .nichtGeregelt ∧
    kostentragung .bund { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := true, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false, ausnahmeVonDerRegel := .nein, anzeigeWissentlichFalsch := .nein } = .nichtGeregelt ∧
    kostentragung .bund { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false, ausnahmeVonDerRegel := .nein, anzeigeWissentlichFalsch := .ja } = .nichtGeregelt ∧
    kostentragung .bund { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := true, ausnahmeVonDerRegel := .nein, vorwurfWissentlichFalsch := .nein, anzeigeWissentlichFalsch := .nein } = .besteht ∧
    kostentragung .bund { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := true, beendetNachDemElftenHauptstueck := true, ehrdeliktImWegeDerTelekommunikation := false, ausnahmeVonDerRegel := .nein, anzeigeWissentlichFalsch := .nein } = .besteht ∧
    kostentragung .bund { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := true, anzeigeWissentlichFalsch := .nein } = .offen := by
  decide

/-! ## Beispiele -/

/-- Beispiele zur Kostentragung: Der Angeklagte bei Schuldspruch; der Bund bei Beendigung auf andere Weise ohne Ausnahme; der Privatankläger bei Begehren und Beendigung auf andere Weise; kein Privatankläger bei Ehrdelikt im Wege der Telekommunikation ohne Wissentlichkeit, aber bei wissentlich falschem Vorwurf; der Privatbeteiligte nicht bei Diversion; die Staatsanwaltschaft nie; der Anzeiger bei wissentlich falscher Anzeige. -/
theorem kostentragung_beispiele :
    kostentragung .angeklagter { schuldspruch := true, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .besteht ∧
    kostentragung .angeklagter { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .nichtGeregelt ∧
    kostentragung .bund { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false, ausnahmeVonDerRegel := .nein, anzeigeWissentlichFalsch := .nein } = .besteht ∧
    kostentragung .bund { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false, ausnahmeVonDerRegel := .ja, anzeigeWissentlichFalsch := .nein } = .nichtGeregelt ∧
    kostentragung .bund { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .offen ∧
    kostentragung .privatanklaeger { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .besteht ∧
    kostentragung .privatanklaeger { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := true, vorwurfWissentlichFalsch := .nein } = .ausgeschlossen ∧
    kostentragung .privatanklaeger { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := true, vorwurfWissentlichFalsch := .ja } = .besteht ∧
    kostentragung .privatanklaeger { schuldspruch := false, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := true } = .offen ∧
    kostentragung .privatanklaeger { schuldspruch := true, aufBegehrenDesPrivatanklaegers := true, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .nichtGeregelt ∧
    kostentragung .privatbeteiligter { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := true, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .besteht ∧
    kostentragung .privatbeteiligter { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := true, beendetNachDemElftenHauptstueck := true, ehrdeliktImWegeDerTelekommunikation := false } = .ausgeschlossen ∧
    kostentragung .privatbeteiligter { schuldspruch := true, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := true, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .nichtGeregelt ∧
    kostentragung .privatbeteiligter { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .nichtGeregelt ∧
    kostentragung .staatsanwaltschaft { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false } = .ausgeschlossen ∧
    kostentragung .anzeiger { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false, anzeigeWissentlichFalsch := .ja } = .besteht ∧
    kostentragung .anzeiger { schuldspruch := false, aufBegehrenDesPrivatanklaegers := false, nurAufAntragDesPrivatbeteiligten := false, beendetNachDemElftenHauptstueck := false, ehrdeliktImWegeDerTelekommunikation := false, anzeigeWissentlichFalsch := .nein } = .nichtGeregelt ∧
    kostentragungBeiTeilfreispruchPrivatanklage true = .angeklagter ∧ kostentragungBeiTeilfreispruchPrivatanklage false = .privatanklaeger := by
  decide

/-- Beispiele zum Umfang: Bei Teilfreispruch die auf den Schuldspruch entfallenden Kosten (Cent), nie mehr als die Gesamtkosten; ohne Teilfreispruch die Gesamtkosten; die Erben nicht bei rechtskräftiger Verurteilung; die Beschränkung im Urteil nach RS0057035: mit besonderen Kosten nur für den Freispruch oder mit wenigen Fakten möglich, ohne beides `ausgeschlossen`; nach Rechtsmittel mit verbleibendem Schuldspruch `besteht`, ohne `ausgeschlossen`; das Rechtsmittelgericht darf einen fehlenden Ausspruch nicht nachholen. -/
theorem umfang_beispiele :
    ersatzfaehigeKosten 100000 30000 true = 30000 ∧ ersatzfaehigeKosten 100000 150000 true = 100000 ∧ ersatzfaehigeKosten 100000 30000 false = 100000 ∧
    uebergangAufErben true = .ausgeschlossen ∧ uebergangAufErben false = .nichtGeregelt ∧
    beschraenkungAufSchuldspruch true .nein = .nichtGeregelt ∧ beschraenkungAufSchuldspruch false .ja = .nichtGeregelt ∧
    beschraenkungAufSchuldspruch false .nein = .ausgeschlossen ∧ beschraenkungAufSchuldspruch false .offen = .offen ∧
    kostenersatzNachRechtsmittel 1 = .besteht ∧ kostenersatzNachRechtsmittel 0 = .ausgeschlossen ∧
    nachholungDesKostenausspruchs true true = .ausgeschlossen ∧ nachholungDesKostenausspruchs true false = .nichtGeregelt ∧ nachholungDesKostenausspruchs false true = .nichtGeregelt := by
  decide

/-- Beispiele zur Haftung: Eigener Pauschalbeitrag, Verteidigung, besonderes Ereignis und Verschulden einzeln, andere Kosten zur ungeteilten Hand; die Beschränkung nur bei den anderen Kosten und nur bei besonderen Gründen; mehrere Ankläger, die erfolglos wegen derselben Handlung und derselben Personen begehrt haben, zur ungeteilten Hand, bei Verschiedenem einzeln; ein einzelner Ankläger oder ein Begehren, das nicht erfolglos war, regelt Abs 2 nicht. -/
theorem haftung_beispiele :
    haftungMehrererAngeklagter .eigenerPauschalbeitrag = .einzeln ∧ haftungMehrererAngeklagter .eigeneVerteidigung = .einzeln ∧
    haftungMehrererAngeklagter .besonderesEreignis = .einzeln ∧ haftungMehrererAngeklagter .besonderesVerschulden = .einzeln ∧ haftungMehrererAngeklagter .andere = .ungeteilteHand ∧
    beschraenkungDerHaftung .andere .ja = .besteht ∧ beschraenkungDerHaftung .andere .nein = .nichtGeregelt ∧ beschraenkungDerHaftung .andere .offen = .offen ∧
    beschraenkungDerHaftung .eigeneVerteidigung .ja = .nichtGeregelt ∧
    haftungMehrererAnklaeger true true 2 = some .ungeteilteHand ∧ haftungMehrererAnklaeger true true 1 = none ∧ haftungMehrererAnklaeger true false 2 = some .einzeln ∧
    haftungMehrererAnklaeger false true 2 = none ∧ haftungMehrererAnklaeger false false 3 = none := by
  decide

/-- Beispiele zu den Rechtsmittelkosten: Ein ganz erfolgloses Rechtsmittel der Staatsanwaltschaft, des Privatanklägers oder des Privatbeteiligten belastet den Verpflichteten nie; ein erfolgreiches Rechtsmittel des Verpflichteten, ein Rechtsmittel des gesetzlichen Vertreters, auch ein erfolgloses, und ein nur teilweise erfolgreiches Rechtsmittel des Gegners belasten ihn bei bestehendem Grund; die Kosten einer amtswegigen Maßnahme nie; ohne Grund sagt der Satz nichts; Wiederaufnahme: der Antragsteller haftet bei Erfolglosigkeit, nicht beim Beschluss über die bedingte Entlassung; die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes nie. -/
theorem rechtsmittelkosten_beispiele :
    rechtsmittelkostenDesVerpflichteten .besteht .staatsanwaltschaft true false = .ausgeschlossen ∧ rechtsmittelkostenDesVerpflichteten .besteht .privatanklaeger true false = .ausgeschlossen ∧
    rechtsmittelkostenDesVerpflichteten .besteht .privatbeteiligter true false = .ausgeschlossen ∧
    rechtsmittelkostenDesVerpflichteten .besteht .verpflichteter false false = .besteht ∧ rechtsmittelkostenDesVerpflichteten .besteht .verpflichteter true false = .besteht ∧
    rechtsmittelkostenDesVerpflichteten .besteht .gesetzlicherVertreter true false = .besteht ∧ rechtsmittelkostenDesVerpflichteten .besteht .staatsanwaltschaft false false = .besteht ∧
    rechtsmittelkostenDesVerpflichteten .besteht .verpflichteter false true = .ausgeschlossen ∧ rechtsmittelkostenDesVerpflichteten .nichtGeregelt .verpflichteter false false = .nichtGeregelt ∧
    rechtsmittelkostenDesVerpflichteten .offen .verpflichteter false false = .offen ∧
    kostenDesGanzErfolglosenRechtsmittels .privatanklaeger true = .besteht ∧ kostenDesGanzErfolglosenRechtsmittels .privatanklaeger false = .nichtGeregelt ∧
    kostenDesGanzErfolglosenRechtsmittels .staatsanwaltschaft true = .nichtGeregelt ∧ kostenDesGanzErfolglosenRechtsmittels .verpflichteter true = .nichtGeregelt ∧
    kostenersatzNachErfolglosemAntrag .wiederaufnahme true false = .besteht ∧ kostenersatzNachErfolglosemAntrag .wiederaufnahme false false = .nichtGeregelt ∧
    kostenersatzNachErfolglosemAntrag .wiederaufnahme true true = .ausgeschlossen ∧
    kostenersatzNachErfolglosemAntrag .nichtigkeitsbeschwerdeZurWahrungDesGesetzes true false = .ausgeschlossen := by
  decide

/-- Beispiele zur Eintreibung (Cent): Von Kosten von 100 000 Cent ist nur insoweit einzutreiben, als weder Unterhalt noch Schadensgutmachung gefährdet sind: Ist ein Teil gefährdet (der größere der beiden Teile zählt), sind höchstens die Kosten abzüglich dieses Teils einzutreiben, der übrige Betrag bleibt einzutreiben (nur der Mehrbetrag ist `ausgeschlossen`, beidseitig: der Höchstbetrag selbst nicht, ein Cent mehr schon); ohne Gefährdung bis zu den Kosten; ein gefährdeter Teil ab der Höhe der Kosten lässt nichts zu. Die Uneinbringlichkeit bei Mittellosigkeit und Tunlichkeit; die Aufhebung nur bei ergangenem Beschluss; die Beschwerde nie gegen die Ablehnung eines Antrags oder die Unterlassung, bei der amtswegigen Ablehnung je nach Lesart (offen bei offener Lesart). -/
theorem eintreibung_beispiele :
    hoechstbetragEinzutreiben 100000 ⟨30000, 0⟩ = 70000 ∧ hoechstbetragEinzutreiben 100000 ⟨30000, 50000⟩ = 50000 ∧ hoechstbetragEinzutreiben 100000 ⟨0, 0⟩ = 100000 ∧ hoechstbetragEinzutreiben 100000 ⟨100000, 0⟩ = 0 ∧
    hoechstbetragEinzutreiben 100000 ⟨150000, 0⟩ = 0 ∧
    einzutreiben 100000 70000 ⟨30000, 0⟩ = .nichtGeregelt ∧ einzutreiben 100000 70001 ⟨30000, 0⟩ = .ausgeschlossen ∧
    einzutreiben 100000 50000 ⟨30000, 50000⟩ = .nichtGeregelt ∧ einzutreiben 100000 50001 ⟨0, 50000⟩ = .ausgeschlossen ∧
    einzutreiben 100000 100000 ⟨0, 0⟩ = .nichtGeregelt ∧ einzutreiben 100000 100001 ⟨0, 0⟩ = .ausgeschlossen ∧ einzutreiben 100000 1 ⟨100000, 0⟩ = .ausgeschlossen ∧
    kostenUneinbringlich .ja true = .besteht ∧ kostenUneinbringlich .ja false = .nichtGeregelt ∧ kostenUneinbringlich .nein true = .nichtGeregelt ∧ kostenUneinbringlich .offen true = .offen ∧
    erklaerungAufhebbar true = .besteht ∧ erklaerungAufhebbar false = .nichtGeregelt ∧
    nachtraeglichErklaerbar .ja = .besteht ∧ nachtraeglichErklaerbar .nein = .nichtGeregelt ∧ nachtraeglichErklaerbar .offen = .offen ∧
    beschwerdeGegenUneinbringlichkeitsentscheidung .ablehnungAufAntrag .olgWien = .ausgeschlossen ∧ beschwerdeGegenUneinbringlichkeitsentscheidung .ablehnungAufAntrag .olgInnsbruck = .ausgeschlossen ∧
    beschwerdeGegenUneinbringlichkeitsentscheidung .ablehnungAufAntrag .offen = .ausgeschlossen ∧
    beschwerdeGegenUneinbringlichkeitsentscheidung .unterlassung .olgInnsbruck = .ausgeschlossen ∧ beschwerdeGegenUneinbringlichkeitsentscheidung .aufhebung .olgWien = .nichtGeregelt ∧
    beschwerdeGegenUneinbringlichkeitsentscheidung .aufhebung .offen = .nichtGeregelt ∧
    beschwerdeGegenUneinbringlichkeitsentscheidung .ablehnungAmtswegig .olgWien = .ausgeschlossen ∧ beschwerdeGegenUneinbringlichkeitsentscheidung .ablehnungAmtswegig .olgInnsbruck = .nichtGeregelt ∧
    beschwerdeGegenUneinbringlichkeitsentscheidung .ablehnungAmtswegig .offen = .offen := by
  decide

/-- Die Lesarten der Oberlandesgerichte gehen nur bei der amtswegigen Ablehnung auseinander (Wien `ausgeschlossen`, Innsbruck `nichtGeregelt`), bei offener Lesart ist das Ergebnis dort `offen`; bei jeder anderen Entscheidung hängt es nicht von der Lesart ab (für jede Entscheidung und jede Lesart). -/
theorem lesarten_gehen_nur_bei_amtswegiger_ablehnung_auseinander (e : Uneinbringlichkeitsentscheidung) (l1 l2 : Lesart) (h : e ≠ .ablehnungAmtswegig) :
    beschwerdeGegenUneinbringlichkeitsentscheidung e l1 = beschwerdeGegenUneinbringlichkeitsentscheidung e l2 := by
  cases e <;> simp_all [beschwerdeGegenUneinbringlichkeitsentscheidung]

end AustrianLawLean.StPO.Kostenersatzpflicht
