import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Klagebeantwortung239
import AustrianLawLean.ZPO.VersaeumungWiedereinsetzung
import AustrianLawLean.ZPO.Klagsruecknahme237
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Versäumungsurteil, Widerspruch und Säumnisfolgen (§§ 396, 397, 397a, 398, 399, 400 ZPO)

Das Modul erfasst das Versäumungsurteil: die Voraussetzungen des Versäumungsurteils wegen nicht rechtzeitig erstatteter Klagebeantwortung und wegen Ausbleibens in einer späteren Tagsatzung (§ 396), die Zuständigkeit und die Achttagesfrist zur Entscheidung (§ 397), den Widerspruch mit Frist, Inhalt, Aufhebung, Kosten und Rücknahme (§ 397a), den Fall, dass der Gegner des Säumigen keinen Antrag stellt (§ 398), das Fernbleiben nach Einlassung (§ 399) und die Entfernung aus dem Gerichtssaal (§ 400). Das Versäumungsurteil ist als Prüfung mit ehrlichen Ausgängen gebaut: die Schlüssigkeit der Klage, die Säumnis und die Widerlegung durch die Beweise sind Wertungen, die ohne Angabe auf ‚offen‘ stehen (`Lage396`, `erledigung396`); eine unerledigte Prozesseinrede und der fehlende Antrag schließen das Urteil vor jeder Wertung aus. Die Fristen laufen über die Bausteine der Fristberechnung (§ 125, § 126 Abs 2 ZPO).

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 396 (`NOR40243667`), § 397 (`NOR40030255`), § 397a (`NOR40030256`), § 398 (`NOR40057885`), § 399 (`NOR40030258`), § 400 (`NOR12020537`).

Zitate:
* **§ 396 ZPO:**
  * § 396 Abs 1 Satz 1: „Erstattet der Beklagte die Klagebeantwortung nicht rechtzeitig, so ist auf Antrag des Klägers ein Versäumungsurteil zu fällen.“
  * § 396 Abs 1 Satz 2: „Sein auf den Gegenstand des Rechtsstreites bezügliches tatsächliches Vorbringen ist für wahr zu halten, soweit es nicht durch die vorliegenden Beweise widerlegt wird, und auf dieser Grundlage über das Klagebegehren zu erkennen.“
  * § 396 Abs 2: „Bleibt eine der Parteien nach rechtzeitig erstatteter Klagebeantwortung oder nach rechtzeitigem Einspruch von einer Tagsatzung aus, bevor sie sich durch mündliches Vorbringen zur Hauptsache in den Streit eingelassen hat, so ist auf Antrag der erschienenen Partei ein Versäumungsurteil nach Abs. 1 zu fällen.“
  * § 396 Abs 2a: „Mit dem Antrag auf Erlassung eines Versäumungsurteils ist ein zur Herstellung einer Ausfertigung in gekürzter Form geeigneter Schriftsatz (Rubrik) vorzulegen.“
  * § 396 Abs 3: „Hat aber der Beklagte eine noch wahrzunehmende Prozesseinrede erhoben, so kann ein Versäumungsurteil nicht vor ihrer Verwerfung gefällt werden.“
  * § 396 Abs 4 Satz 1: „Die Folgen der Versäumung (§ 144) treten von selbst ein.“
  * § 396 Abs 4 Satz 2: „§ 145 ist nicht anzuwenden.“
* **§ 397 ZPO:**
  * § 397 Satz 1: „Über einen Antrag auf Erlassung eines Versäumungs-, Verzichts- oder Anerkenntnisurteils entscheidet der Vorsitzende des Senats.“
  * § 397 Satz 2: „Im Fall des § 396 Abs. 1 ist über den Antrag auf Erlassung eines Versäumungsurteils durch den Vorsitzenden als Einzelrichter binnen acht Tagen ohne Anberaumung einer Verhandlung zu erkennen.“
* **§ 397a ZPO:**
  * § 397a Abs 1 Satz 1: „Gegen ein Versäumungsurteil wegen nicht rechtzeitig erstatteter Klagebeantwortung steht dem Säumigen der mit vorbereitendem Schriftsatz zu erhebende Widerspruch zu; das Recht auf Wiedereinsetzung in den vorigen Stand (§§ 146 ff) bleibt unberührt.“
  * § 397a Abs 1 Satz 2: „Der vom Beklagten erhobene Widerspruch hat zu enthalten, was als Inhalt der Klagebeantwortung vorgeschrieben ist; er kann auch weiteres Anbringen enthalten.“
  * § 397a Abs 2: „Die Widerspruchsfrist beträgt vierzehn Tage; sie kann nicht verlängert werden; sie beginnt mit dem Tag nach der Zustellung der schriftlichen Ausfertigung des Versäumungsurteils an den Säumigen.“
  * § 397a Abs 3 Satz 1: „Ist der Widerspruch verspätet eingebracht, so ist er vom Prozessgericht mit Beschluss zurückzuweisen.“
  * § 397a Abs 3 Satz 2: „Sonst hat das Prozessgericht eine vorbereitende Tagsatzung anzuberaumen; der Widerspruch des Beklagten ist hierbei als rechtzeitig überreichte Klagebeantwortung zu behandeln.“
  * § 397a Abs 3 Satz 3: „Zu Beginn der Streitverhandlung ist das Versäumungsurteil mit Beschluss aufzuheben, auch wenn die dafür anberaumte Tagsatzung nach § 170 nicht durchgeführt wird; der Zustellung einer schriftlichen Ausfertigung dieses Beschlusses bedarf es nicht, ein Rechtsmittel ist gegen ihn nicht zulässig.“
  * § 397a Abs 4: „Derjenigen Partei, die den Widerspruch erhoben hat, ist der Ersatz aller Kosten aufzuerlegen, die durch ihre Versäumung und die Verhandlung über den Widerspruch verursacht worden sind.“
  * § 397a Abs 5: „Der Widerspruch kann längstens bis zum Ergehen eines der im Abs. 3 genannten Beschlüsse zurückgenommen werden; auf seine Zurücknahme sind die Vorschriften über die Zurücknahme der Klage sinngemäß anzuwenden.“
* **§ 398 ZPO:**
  * § 398 Abs 1 Satz 1: „Stellt der Gegner des Säumigen keinen Antrag auf Erlassung eines Versäumungsurteils, weil trotz Säumnis einer Partei auf neues tatsächliches Vorbringen Bedacht genommen werden soll, so ist dieses der säumigen Partei zur Kenntnis zu bringen.“
  * § 398 Abs 1 Satz 2: „Durch die Übermittlung tritt der Rechtsstreit in die Lage zurück, in welcher er sich vor dem Eintritt der Säumnis befunden hat.“
  * § 398 Abs 1 Satz 3: „Eine weitere Säumnis des Gegners steht sodann der Berücksichtigung des neuen Vorbringens bei der Fällung des Versäumungsurteils nicht mehr entgegen.“
  * § 398 Abs 2: „Stellt der Gegner des Säumigen keinen Antrag auf Erlassung eines Versäumungsurteils, erstattet er aber auch kein neues tatsächliches Vorbringen, so sind die Bestimmungen über das Ruhen des Verfahrens (§§ 168 bis 170) sinngemäß anzuwenden.“
* **§ 399 ZPO:**
  * § 399: „Das Fernbleiben einer Partei, welche sich bereits durch mündliches Vorbringen zur Hauptsache in den Streit eingelassen hat, von einer Tagsatzung hindert weder den Fortgang des Verfahrens noch berechtigt es die andere Partei dazu, die Fällung eines Versäumungsurteils zu beantragen.“
* **§ 400 ZPO:**
  * § 400 Satz 1: „Die Bestimmungen der §§.“
  * § 400 Satz 2: „396 bis 399 sind auch dann anzuwenden, wenn eine der Parteien wegen unangemessenen Betragens aus dem Gerichtssaale entfernt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 396 (117 Treffer), § 397 (2 Treffer), § 397a (43 Treffer), § 398 (29 Treffer), § 399 (20 Treffer), § 400 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 396, OGH **RS0017844** (`ECLI:AT:OGH0002:1991:RS0017844`, 3Ob583/91; 1Ob16/93; 9ObA84/99i; 9Ob280/99p; 10Ob63/00p; 10Ob29/01i; 3Ob113/01s; 8ObA90/02x; 9ObA46/03k; 9Ob101/04z; 6Ob234/04m; 6Ob291/05w; 9Ob88/06s; 9ObA122/06s; 2Ob237/06a; 5Ob275/06m; 9ObA20/08v; 7Ob148/08b; 2Ob63/08s; 7Ob268/08z; 5Ob21/09p; 8Ob31/11h; 1Ob112/14y; 7Ob206/14s; 5Ob46/19d; 5Ob193/22a; 6Ob122/22t; 7Ob150/23v; 2023-09-27): »Eine Urkunde kann auf die Schlüssigkeit des Parteienvorbringens nur dann von Einfluss sein, wenn ihr Inhalt damit in unlösbarem Widerspruch steht, was auf Urkunden über rechtsgeschäftliche Erklärungen im Hinblick auf deren Auslegungsbedürftigkeit unter Berücksichtigung der Parteienabsicht im Allgemeinen nicht zutrifft.« Einordnung: Eine Urkunde beeinflusst die Schlüssigkeit nur bei unlösbarem Widerspruch; die Schlüssigkeit ist Wertung der Eingabe (Feld `klageSchluessig`), der Rechtssatz fügt keine Regel hinzu; nicht modelliert.
* § 396, OGH **RS0036501** (`ECLI:AT:OGH0002:1972:RS0036501`, 1Ob196/72; 4Ob524/77; 5Ob621/79; 5Ob576/79; 4Ob30/83; 2Ob534/83; Okt39/90; 5Ob164/06p; 1Ob254/09y; 7Ob55/14k (7Ob56/14g); 10Ob9/25h; 8Ob90/25f; 2025-08-12): »Bei Kumulierung eines Wiedereinsetzungsantrages mit einer Berufung (Revision) ist zunächst die Berufung (Revision) vorzulegen und erst nach deren Scheitern über den Wiedereinsetzungsantrag zu entscheiden.« Einordnung: Bei Kumulierung von Wiedereinsetzungsantrag und Rechtsmittel ist zuerst das Rechtsmittel vorzulegen; Wiedereinsetzung ist nur als „bleibt unberührt“ erwähnt (`wiedereinsetzungNebenWiderspruch`); nicht modelliert.
* § 396, OGH **RS0037677** (`ECLI:AT:OGH0002:1973:RS0037677`, 1Ob206/73 (1Ob207/73); 4Ob524/77; 1Ob611/90; 4Ob302/98k; 9ObA39/16z; 8Ob3/19b; 6Ob122/22t; 2023-03-24): »Gemäß § 396 ZPO sind bei Nichterscheinen einer Partei die vom erschienenen Antragsteller behaupteten, beweisdürftigen Tatsachen für wahr zu halten, soweit sie nicht durch vorliegende Beweise widerlegt werden. Hiebei sind nur Tatsachen, die kraft zwingenden Rechtes berücksichtigt werden müssen, oder solche Tatsachen, deren Existenz zwingend die Klagsbehauptungen widerlegen, zu beachten. Die aus den vorliegenden Beweisen ableitbare bloße Möglichkeit der Einwendung eines Tatbestandes dispositiven Rechtes gibt dem Richter noch nicht die Handhabe, darauf ein gegen den erschienenen Antragsteller ergehendes Versäumnisurteil zu gründen (Fasching III 621 Anm 6).« Einordnung: Bei Nichterscheinen sind nur beweisbedürftige Tatsachen für wahr zu halten, nicht Tatsachen, die kraft zwingenden Rechts zu berücksichtigen sind oder dem Vorbringen zwingend widersprechen; die Wahrheitsvermutung ist Wertung (Feld `vorbringenWiderlegt`); nicht modelliert.
* § 396, OGH **RS0037755** (`ECLI:AT:OGH0002:1974:RS0037755`, 1Ob37/74; 3Ob165/93; 4Ob40/95; 2Ob109/16t; 8ObA64/21a; 10ObS24/23m; 2023-07-24): »Die Schlüssigkeit einer Klage, bei deren Fehlen das Klagebegehren abzuweisen ist, ist erst zu prüfen, wenn zuvor feststeht, dass überhaupt unter Beachtung prozessualer Gesichtspunkte ein VU gefällt werden darf.« Einordnung: Die Schlüssigkeit ist erst zu prüfen, wenn feststeht, dass überhaupt ein Versäumungsurteil gefällt werden darf; modelliert in `erledigung396`.
* § 396, OGH **RS0037860** (`ECLI:AT:OGH0002:1984:RS0037860`, 4Ob503/84; 2Ob609/88; 2Ob531/91; 1Ob606/95; 2Ob524/95; 2Ob2390/96a; 1Ob266/97t; 8Ob205/99a; 4Ob181/00x; 6Ob182/00h; 7Ob3/02w; 1Ob73/03x; 3Ob58/12v; 2Ob154/12d; 1Ob204/17g; 2017-11-15): »Die rechtserzeugenden Tatsachen des § 13 KSchG hat der Unternehmer gemäß § 226 Abs 1 ZPO schon in der Klage anzuführen. Fehlt es an entsprechenden Behauptungen, dann kann der Klageanspruch aus den vorgebrachten Tatsachen nicht abgeleitet werden; das Klagebegehren ist in diesem Fall gemäß § 396 ZPO mangels Schlüssigkeit mit (negativem) Versäumungsurteil abzuweisen.« Einordnung: Fehlt die Schlüssigkeit, ist das Klagebegehren mit (negativem) Versäumungsurteil abzuweisen; modelliert in `Lage396`, `erledigung396`.
* § 396, OGH **RS0040778** (`ECLI:AT:OGH0002:1967:RS0040778`, 2Ob127/67; 6Ob323/68; 6Ob67/71; 4Ob185/16h; 6Ob122/22t; 2023-03-24): »Die Erklärung des Beklagten, den Klagsanspruch zu bestreiten, kann als abgekürzte Protokollierung dafür gelten, daß auch die Klagsangaben als unwahr bestritten werden (so schon ZBl 1929/346).« Einordnung: Die Erklärung, den Klagsanspruch zu bestreiten, gilt als abgekürzte Protokollierung des Bestreitens auch der Klagsangaben; Protokollierung, nicht modelliert; nicht modelliert.
* § 396, OGH **RS0120239** (`ECLI:AT:OGH0002:2005:RS0120239`, 4Ob163/05g; 2Ob161/06z; 5Ob75/09d; 8ObA62/11t; 8ObA42/17k; 8ObA6/18t; 2018-02-23): »Ein Urteil, das auf einer Parteiendisposition über den geltend gemachten Anspruch beruht und dem daher keine Sachverhaltsermittlung durch das Gericht zugrundeliegt, ist in gleicher Weise der materiellen Rechtskraft teilhaft wie ein Urteil, das nach einem kontradiktorischen Verfahren gefällt wurde; es kommt ihm daher die gleiche Bindungswirkung zu.« Einordnung: Ein Urteil auf Grund Parteiendisposition hat dieselbe Bindungswirkung wie ein kontradiktorisches Urteil; modelliert bei § 394 im Modul zu den Teilurteilen, hier nur der Hinweis; nicht modelliert.
* § 397, OGH **RS0036666** (`ECLI:AT:OGH0002:1981:RS0036666`, 1Ob574/81; 6Ob764/83; 1Ob680/86; 5Ob516/87; 8ObA193/02v; 2003-03-20): »Der Widerspruch gegen das Versäumungsurteil (§ 397 a ZPO) steht nicht nur der Partei zu, die zu der für die Tagsatzung anberaumten Zeit nicht erscheint, sondern auch jener, die zwar erschienen ist, aber ungeachtet richterlicher Aufforderung nicht verhandelt oder nach dem Aufruf der Sache sich wieder entfernt.« Einordnung: Der Widerspruch steht auch der Partei zu, die erschienen ist, aber ungeachtet richterlicher Aufforderung nicht verhandelt oder sich nach dem Aufruf entfernt; modelliert in `gleichgestelltDemAusbleiben`.
* § 397, OGH **RS0039689** (`ECLI:AT:OGH0002:1953:RS0039689`, 1Ob658/53; 1953-08-31): »Bei einer Klagseinschränkung vor der ersten Tagsatzung (bzw im bezirksgerichtlichen Verfahren vor der ersten mündlichen Streitverhandlung) ist kein Verzichtsurteil zu fällen.« Einordnung: Bei einer Klagseinschränkung vor der ersten Tagsatzung ist kein Verzichtsurteil zu fällen; das betrifft § 394 und ist im Modul zu §§ 391 bis 395 modelliert, § 397 nennt das Verzichtsurteil nur für die Zuständigkeit; nicht modelliert.
* § 397a, OGH **RS0040867** (`ECLI:AT:OGH0002:1984:RS0040867`, 4Ob353/84; 8Ob17/12a; 2012-02-28): »Das Rechtschutzinteresse der beklagten Partei an der sachlichen Erledigung ihrer gleichzeitig erhobenen Berufung (und der im weiteren Rechtszug erhobenen Revision) ist durch den erhobenen Widerspruch nicht weggefallen.« Einordnung: Das Rechtsschutzinteresse an der gleichzeitig erhobenen Berufung entfällt durch den Widerspruch nicht; Rechtsmittelrecht, nicht modelliert; nicht modelliert.
* § 397a, OGH **RS0040927** (`ECLI:AT:OGH0002:1991:RS0040927`, 1Ob576/91; 7Ob291/00w; 6Ob208/09w; 2009-11-12): »Der Beschluss, mit dem ein Versäumungsurteil infolge eines nach den §§ 397a bzw 398 ZPO unzulässigen Widerspruchs aufgehoben wurde, ist anfechtbar. Der in § 397a Abs 3 letzter Satz ZPO angeordnete Rechtsmittelausschluss erstreckt sich nur auf solche Beschlüsse, denen ein danach zulässiger Widerspruch zugrunde liegt.« Einordnung: Der Beschluss, mit dem ein Versäumungsurteil wegen eines unzulässigen Widerspruchs aufgehoben wurde, ist anfechtbar; der Rechtsmittelausschluss gilt nur bei zulässigem Widerspruch; modelliert in `aufhebungsbeschlussAnfechtbar`.
* § 397a, OGH **RS0040948** (`ECLI:AT:OGH0002:1980:RS0040948`, 1Ob653/80; 3Ob628/83; 1Ob630/84 (1Ob631/84); 8Ob644/84; 3Ob610/89; 2Ob274/98b; 1Ob19/99x; 9ObA203/00v; 8ObA193/02v; 4Ob63/08f; 2Ob69/08y; 6Ob208/09w; 2009-11-12): »Der Rechtsmittelausschluss des letzten Satzes bezieht sich nach dem Wortlaut dieser Gesetzesstelle nur auf die Bekämpfung des Beschlusses, mit dem das Versäumungsurteil aufgehoben wird.« Einordnung: Der Rechtsmittelausschluss bezieht sich nur auf die Bekämpfung des Beschlusses, mit dem das Versäumungsurteil aufgehoben wird; modelliert in `aufhebungsbeschlussAnfechtbar`.
* § 397a, OGH **RS0112476** (`ECLI:AT:OGH0002:1999:RS0112476`, 1Ob230/99a; 6Ob208/09w; 1Ob107/10g; 2010-07-06): »Der Rechtsmittelausschluss des § 153 ZPO gilt auch für die Beurteilung der Rechtzeitigkeit des Wiedereinsetzungsantrags.« Einordnung: Der Rechtsmittelausschluss des § 153 gilt auch für die Beurteilung der Rechtzeitigkeit des Wiedereinsetzungsantrags; Wiedereinsetzung ist nicht Gegenstand des Moduls; nicht modelliert.
* § 397a, OGH **RS0123260** (`ECLI:AT:OGH0002:2008:RS0123260`, 4Ob63/08f; 2Ob69/08y; 4Ob147/08h; 2Ob179/08z; 1Ob105/11i; 1Ob9/16d; 2016-03-31): »Der Zweck von § 397a Abs 4 ZPO erfordert es nicht, dem Beklagten auch die Kosten eines - vom Gesetzgeber offenkundig nicht bedachten - Streits über die Zulässigkeit des Widerspruchs selbst dann aufzuerlegen, wenn er darin obsiegen sollte.« Einordnung: Dem Beklagten sind die Kosten eines Streits über die Zulässigkeit des Widerspruchs nicht aufzuerlegen, wenn er darin obsiegt; modelliert in `kostenDesZulaessigkeitsstreits`.
* § 397a, OGH **RS0125462** (`ECLI:AT:OGH0002:2009:RS0125462`, 6Ob208/09w; 2009-11-12): »Nach § 397a Abs 4 ZPO ist derjenigen Partei, die den Widerspruch erhoben hat, der Ersatz aller Kosten aufzuerlegen, die durch ihre Versäumung und die Verhandlung über den Widerspruch verursacht worden sind. Darunter sind etwa die Kosten des frustrierten Besuchs der vorbereitenden Tagsatzung oder für den schriftlichen Antrag auf Fällung des Versäumungsurteils zu verstehen. Die den Widerspruch erhebende Partei ist allerdings nur zum Ersatz etwaiger Mehrkosten verpflichtet. Hingegen kann die unzulässige Bekämpfung der Aufhebung des Versäumungsurteils aufgrund eines Widerspruchs den angeführten Fällen wertungsmäßig nicht gleichgehalten werden; insoweit sind daher die ausschließlich durch den unzulässigen Rekurs der klagenden Partei verursachten Kosten des Rekurs- und Revisionsrekursverfahrens der klagenden Partei aufzuerlegen.« Einordnung: Unter die Kosten, die der Widerspruchsführer zu ersetzen hat, fallen etwa der frustrierte Besuch der vorbereitenden Tagsatzung und der schriftliche Antrag auf das Versäumungsurteil; modelliert in `widerspruchskosten`.
* § 397a, OGH **RS0129405** (`ECLI:AT:OGH0002:2014:RS0129405`, 7Ob55/14k (7Ob56/14g); 10Ob9/25h; 8Ob90/25f; 2025-08-12): »Nimmt eine Partei keine ausdrückliche Reihung ihrer Anträge vor, ist nach der Rechtsprechung grundsätzlich zunächst über das den weitergehenden Schutz gewährende (aufsteigende) Rechtsmittel zu entscheiden.« Einordnung: Ohne ausdrückliche Reihung ist zuerst über das Rechtsmittel mit weitergehendem Schutz zu entscheiden; Rechtsmittelreihung, nicht modelliert; nicht modelliert.
* § 397a, OGH **RS0130319** (`ECLI:AT:OGH0002:2015:RS0130319`, 1Ob115/15s; 2015-08-27): »Der Widerspruch des Beklagten gegen ein wegen Versäumung der vorbereitenden Tagsatzung erlassenes klagestattgebendes Versäumungsurteil ist auch dann gemäß § 442a Abs 1 Satz 2 ZPO ausgeschlossen, wenn zuvor Einspruch gegen einen Europäischen Zahlungsbefehl nach der EuMahnVO erhoben wurde.« Einordnung: Gegen ein wegen Versäumung der vorbereitenden Tagsatzung erlassenes klagestattgebendes Versäumungsurteil ist ein Widerspruch ausgeschlossen; modelliert in `widerspruchZulaessig`.
* § 398, OGH **RI0000109** (`ECLI:AT:OLG0819:2001:RI0000109`, 5R69/01p; 2001-10-23): »Ein Widerspruch gegen ein Versäumungsurteil steht dem Beklagten nicht mehr zu, wenn der Auftrag zur schriftlichen Klagebeantwortung bereits dem ausgewiesenen Vertreter (Rechtsanwalt) des Beklagten zugestellt wurde. Dies gilt auch für den Fall, dass für den Beklagten gemäß § 116 ZPO ein Rechtsanwalt zum Kurator bestellt wurde.« Einordnung: Der Widerspruch steht nicht mehr zu, wenn der Auftrag zur schriftlichen Klagebeantwortung schon dem ausgewiesenen Vertreter zugestellt wurde; Fall des zulässigen Widerspruchs im Einzelfall, nicht modelliert (Zustellungsrecht); nicht modelliert.
* § 398, OGH **RS0039810** (`ECLI:AT:OGH0002:1955:RS0039810`, 2Ob272/55 (2Ob273/55); 6Ob59/97p; 7Ob221/07m; 2008-01-23): »Wenn das Berufungsgericht aus Anlass der Berufung das erstgerichtliche Urteil und das vorangegangene Verfahren einschließlich der mündlichen Streitverhandlung als nichtig aufhebt und die Klagebeantwortung als verspätet zurückweist, ist dieser Beschluss unanfechtbar, denn es wird noch über das Klagebegehren zu entscheiden haben.« Einordnung: Hebt das Berufungsgericht das Urteil und das Verfahren als nichtig auf und weist es die Klagebeantwortung als verspätet zurück, ist der Beschluss unanfechtbar; Rechtsmittelrecht, nicht modelliert; nicht modelliert.
* § 398, OGH **RS0040874** (`ECLI:AT:OGH0002:1991:RS0040874`, 1Ob576/91; 7Ob291/00w; 2001-02-14): »Ein nach (rechtzeitiger) Erstattung der Klagebeantwortung ergangenes Versäumungsurteil kann nicht mit Widerspruch bekämpft werden. Ein solcher Widerspruch kann auch nicht als Berufung umgedeutet werden.« Einordnung: Ein nach rechtzeitiger Klagebeantwortung ergangenes Versäumungsurteil kann nicht mit Widerspruch bekämpft werden; modelliert in `widerspruchZulaessig`.
* § 398, OGH **RS0040885** (`ECLI:AT:OGH0002:1980:RS0040885`, 1Ob653/80; 1Ob576/91; 9ObA203/00v; 7Ob291/00w; 8ObA193/02v; 2003-03-20): »Der Beschluß des Prozeßgerichtes, mit dem der vor der Tagsatzung zur mündlichen Streitverhandlung gestellte Antrag des Klägers, den Widerspruch des Beklagten gegen ein wegen nicht rechtzeitiger Überreichung der Klagebeantwortung gefälltes Versäumungsurteil (§ 398 ZPO) als unzulässig zurückzuweisen, abgewiesen wird, ist mit Rekurs anfechtbar; die Rechtsmittelbeschränkung de § 397 a Abs 3 letzter Satz ZPO steht dem nicht entgegen.« Einordnung: Der Beschluss, mit dem der Antrag auf Zurückweisung des Widerspruchs abgewiesen wird, ist mit Rekurs anfechtbar; Rechtsmittelrecht, nicht modelliert; nicht modelliert.
* § 398, OGH **RS0040957** (`ECLI:AT:OGH0002:1991:RS0040957`, 1Ob611/91; 2Ob50/95; 2Ob117/04a; 1Ob13/15s; 2015-03-03): »Die unterlassene Antragstellung zur Fällung eines Versäumungsurteiles nach § 398 ZPO - führt nicht zum Ruhen des Verfahrens, sondern zu einem dem Ruhen ähnlichen faktischen Stillstand des Verfahrens.« Einordnung: Die unterlassene Antragstellung führt nicht zum Ruhen, sondern zu einem dem Ruhen ähnlichen faktischen Stillstand; modelliert in `ruhenBeiUnterlassenemAntrag`.
* § 398, OGH **RS0041028** (`ECLI:AT:OGH0002:1954:RS0041028`, 1Ob592/54; 1Ob631/54; 7Ob102/55; 1Ob269/56; 1Ob79/56; 7Ob180/57; 2Ob264/62; 7Ob44/64; 7Ob228/64; 2Ob84/65; 1Ob22/67; 5Ob167/67 (5Ob181/67); 6Ob284/71; 1Ob197/74; 4Ob514/75; 4Ob77/77; 3Ob626/77; 9ObA1005/89; 1Ob144/16g; 2016-10-18): »Wenn das Berufungsgericht - wenn auch entgegen den gesetzlichen Bestimmungen nach mündlicher Verhandlung in Urteilsform - über die Berufung gegen ein Versäumungsurteil (und zwar über das Vorliegen der Säumnis) entscheidet, ist dagegen ein weiteres Rechtsmittel ausgeschlossen (vgl aber 2 Ob 503/54).« Einordnung: Entscheidet das Berufungsgericht über das Vorliegen der Säumnis, ist ein weiteres Rechtsmittel ausgeschlossen; Rechtsmittelrecht, nicht modelliert; nicht modelliert.
* § 398, OGH **RS0120663** (`ECLI:AT:OGH0002:2006:RS0120663`, 1Ob73/06a; 2006-04-04): »Im Anwendungsbereich der EuGVVO kann die Einrede der (internationalen) Unzuständigkeit auch noch in einem Widerspruch gegen ein wegen Nichterstatten der Klagebeantwortung erlassenes Versäumungsurteil erhoben werden.« Einordnung: Im Anwendungsbereich der EuGVVO kann die Einrede der internationalen Unzuständigkeit noch im Widerspruch erhoben werden; Inhalt des Widerspruchs im Einzelfall (der Inhalt folgt der Klagebeantwortung, `widerspruchInhalt`); nicht modelliert.
* § 398, OGH **RS0123295** (`ECLI:AT:OGH0002:2008:RS0123295`, 8Ob29/08k; 2Ob138/10y; 2011-03-03): »Die Verlagerung der Regelung des § 442 Abs 2 ZPO idF vor ZVN 2004 in den § 398 Abs 1 idF ZVN 2004 sollte zu keiner Änderung bei deren Anwendung im bezirksgerichtlichen Verfahren führen. Hinsichtlich des - von neuem Vorbringen - nicht betroffenen Teils (zB hinsichtlich des ursprünglichen Klagsbetrags bei mündlicher Klagsausdehnung) ist somit die sofortige Fällung eines (Teil-)Versäumungsurteils möglich.« Einordnung: Die Verlagerung der früheren Regelung des § 442 Abs 2 in § 398 Abs 1 sollte im bezirksgerichtlichen Verfahren nichts ändern; Fassungsgeschichte, nicht modelliert (die Fassung vor der Änderung 2004 ist nicht geprüft); nicht modelliert.
* § 398, OGH **RS0126664** (`ECLI:AT:OGH0002:2011:RS0126664`, 2Ob138/10y; 2011-03-03): »Ein Anwendungsfall des § 398 Abs 1 ZPO liegt nicht vor, wenn die Klägerin in der Tagsatzung nur deshalb kein Versäumungsurteil beantragt, weil die Säumnis der beklagten Parteien für sie zu diesem Zeitpunkt noch nicht erkennbar war und wenn den beklagten Parteien der Schriftsatz mit ergänzenden Vorbringen der Klägerin bereits vor der betreffenden Tagsatzung übermittelt wurde.« Einordnung: Kein Anwendungsfall des Abs 1, wenn die Säumnis noch nicht erkennbar war und der Schriftsatz schon vor der Tagsatzung übermittelt wurde; modelliert in `neuesVorbringenZuUebermitteln`.
* § 399, OGH **RS0037131** (`ECLI:AT:OGH0002:1981:RS0037131`, 6Ob761/80; 8Ob179/82; 5Ob538/88; 1Ob166/05a; 2005-12-13): »Die Säumnisfolgen nach § 399 ZPO zielen auf eine Verfahrenskonzentration ab. Dem Zweck dieser läuft es aber nicht zuwider, auch "neue" Parteienerklärungen und tatsächliche Angaben zu beachten. Die materielle Prozeßleitung nach § 182 ZPO wird durch die Säumnisfolgen nach § 399 ZPO keinesfalls aufgehoben, aber im eben erwähnten Sinn inhaltlich beschränkt.« Einordnung: Die Säumnisfolgen nach § 399 zielen auf Verfahrenskonzentration; beruht auf der früheren Fassung, nicht übertragen; nicht modelliert.
* § 399, OGH **RS0037408** (`ECLI:AT:OGH0002:1979:RS0037408`, 7Ob774/79; 8Ob179/82; 5Ob538/88; 1988-04-26): »Der Säumige bleibt von allem Vorbringen, auch zur Ergänzung bereits aufgestellter Behauptungen, ausgeschlossen (abweichend von 3 Ob 243/59, 3 Ob 244/59). Auf (nicht schon angenommene) unzulässige Schriftsätze ist nicht Bedacht zu nehmen. Eine Verletzung der Anleitungspflicht kommt hinsichtlich des Säumigen nicht in Betracht.« Einordnung: Der Säumige bleibt von allem Vorbringen ausgeschlossen; beruht auf der früheren Fassung des § 399, nicht übertragen; nicht modelliert.
* § 399, OGH **RS0039330** (`ECLI:AT:OGH0002:1960:RS0039330`, 6Ob118/60; 1Ob33/83 (1Ob34/83); 1983-11-09): »Eine Klagsänderung (Ausdehnung des Klagebegehrens) bei Abwesenheit des Beklagten von der Tagsatzung ist auch dann unzulässig, wenn diese Ausdehnung dem Beklagten vorher mit Schriftsatz bekanntgegeben wurde.« Einordnung: Eine Klagsänderung bei Abwesenheit des Beklagten ist auch bei vorheriger Bekanntgabe unzulässig; Klagsänderung, nicht modelliert; nicht modelliert.
* § 399, OGH **RS0040081** (`ECLI:AT:OGH0002:1991:RS0040081`, 1Ob611/91; 1991-10-09): »Die prozessuale Säumnis einer Partei bewirkt keine materiellrechtliche Geständnisfiktion im Sinne der §§ 266 f ZPO.« Einordnung: Die prozessuale Säumnis bewirkt keine materiellrechtliche Geständnisfiktion; modelliert in `versaeumungsurteilNachEinlassung`.
* § 399, OGH **RS0041024** (`ECLI:AT:OGH0002:1954:RS0041024`, 3Ob411/54; 2Ob64/55; 2Ob609/57; 2Ob382/65; 7Ob774/79; 6Ob757/79; 7Ob609/82; 8Ob179/82; 5Ob538/88; 1Ob166/05a; 2005-12-13): »Wenn der Antrag auf Fällung eines Urteils nach § 399 ZPO gestellt wurde, ist der Prozessgegner von jedem weiteren Vorbringen ausgeschlossen. Auch wenn der Gegner auf neues Vorbringen der im weiteren Verfahren erschienenen Gegenpartei eingeht, von dem diese gemäß § 399 ZPO ausgeschlossen ist, gilt dies nicht als Zurückziehung des Antrages auf Fällung eines Urteils nach § 399 ZPO. Eine solche Zurückziehung ist möglich. Sie muss jedoch ausdrücklich erklärt werden.« Einordnung: Nach einem Antrag nach § 399 ist der Prozessgegner von weiterem Vorbringen ausgeschlossen; beruht auf der Fassung des § 399 vor der Änderung 2002, die nicht geprüft ist; nicht übertragen; nicht modelliert.
* § 399, OGH **RS0041060** (`ECLI:AT:OGH0002:1994:RS0041060`, 4Ob48/94 (4Ob49/94); 1994-06-28): »Infolge des Säumnisantrages des Klägers gemäß § 399 ZPO ist nicht nur die Gegenseite, sondern auch er selbst von neuen tatsächlichen Vorbringen ausgeschlossen. Erst später eingetretene Umstände können nur insoweit Beachtung finden, als sie zu jenen gehören, die nach § 401 Abs 1 ZPO von Amts wegen zu berücksichtigen sind.« Einordnung: Nach dem Säumnisantrag nach § 399 ist auch der Antragsteller von neuem Vorbringen ausgeschlossen; beruht auf der früheren Fassung, nicht übertragen; nicht modelliert.
* § 399, OGH **RS0111095** (`ECLI:AT:OGH0002:1998:RS0111095`, 2Ob274/98b; 1998-10-29): »§ 399 ZPO ist für die erste Tagsatzung zur mündlichen Streitverhandlung, die nach schriftlich aufgetragener Klagebeantwortung anberaumt wird, auf die Fälle der Beklagtensäumnis zu reduzieren. Bei Säumnis des Klägers in dieser Tagsatzung ist ein echtes Versäumungsurteil gegen ihn zu fällen,gegen das Widerspruch erhoben werden kann.« Einordnung: Beschreibt § 399 für die erste Tagsatzung nach Klagebeantwortung als auf Beklagtensäumnis reduziert und lässt Widerspruch gegen das echte Versäumungsurteil gegen den Kläger zu; beruht auf der Fassung vor 2002 und steht mit RS0040874 in Spannung (siehe dort); nicht modelliert.
* § 399, OGH **RS0114762** (`ECLI:AT:OGH0002:2001:RS0114762`, 7Ob291/00w; 2001-02-14): »Ein unechtes, kontradiktorisches Versäumungsurteil ist nach Durchführung eines Beweisverfahrens auszufertigen. Die Erlassung eines unechten Versäumungsurteiles (hier: negatives Versäumungsurteil) in Form eines Urteilsvermerkes ist nicht zulässig.« Einordnung: Ein unechtes, kontradiktorisches Versäumungsurteil ist nach Durchführung eines Beweisverfahrens auszufertigen; Ausfertigung, nicht modelliert; nicht modelliert.
* § 399, OLG Wien (zweite Instanz, Rechtssatz RW0000656; nicht OGH) **RW0000656** (`ECLI:AT:OLG0009:2005:RW0000656`, 16R77/05v; 2005-04-25): »Erlässt das Erstgericht entgegen §§ 396 Abs.2, 399 ZPO idF der ZVN 2002 trotz Vorbringens der beklagten Partei zur Hauptsache infolge Fernbleibens der beklagten Partei in einer späteren Tagsatzung ein Versäumungsurteil, so ist dieses gemäß §477 Abs.1 Z 4 ZPO nichtig.« Einordnung: Ein Versäumungsurteil entgegen §§ 396 Abs 2, 399 trotz Vorbringens zur Hauptsache ist nichtig; Landesgerichts-Rechtssatz, nicht modelliert (Nichtigkeit als Rechtsmittelgrund); nicht modelliert.

Gelesen und als nicht einschlägig gestrichen: Rechtssätze zur Wiederaufnahme (RS0040999, RS0041113); Rechtssätze zur Sicherstellungsexekution nach der Exekutionsordnung (RS0117815, RW0000507); Rechtssatz zum Einheitssatz im Kostenrecht (RW0000986).

## Spannungen

### Unterlassener Antrag auf Versäumungsurteil: Ruhen oder bloßer Stillstand?
**Art:** Höchstgericht

**Wortlaut:** § 398 Abs 2 ZPO (`NOR40057885`): „Stellt der Gegner des Säumigen keinen Antrag auf Erlassung eines Versäumungsurteils, erstattet er aber auch kein neues tatsächliches Vorbringen, so sind die Bestimmungen über das Ruhen des Verfahrens (§§ 168 bis 170) sinngemäß anzuwenden.“

**Rechtsprechung:** OGH RS0040957: »Die unterlassene Antragstellung zur Fällung eines Versäumungsurteiles nach § 398 ZPO - führt nicht zum Ruhen des Verfahrens, sondern zu einem dem Ruhen ähnlichen faktischen Stillstand des Verfahrens.« OGH RS0036760: »Unterläßt der Kläger den Antrag auf Versäumungsurteil gemäß § 442 in Verbindung mit § 396 ZPO, so tritt Ruhen des Verfahrens ein, sofern ein derartiger Antrag nicht zufolge § 402 ZPO zurückzuweisen wäre.«

**Modell:** `ruhenBeiUnterlassenemAntrag` nimmt die Lesart als Pflichtparameter (`Lesart398`): nach dem Wortlaut gilt das Ruhen, nach RS0040957 nicht; `lesarten_398_verschieden` zeigt den Unterschied. RS0036760 (Ruhen bei unterlassenem Antrag nach § 442 mit § 396) und RS0040957 widersprechen einander; ob RS0040957 auf den Text vor der Änderung 2004 zurückgeht, ist nicht geprüft.

### Widerspruch gegen das Versäumungsurteil bei Säumnis des Klägers in der ersten Tagsatzung?
**Art:** Höchstgericht

**Wortlaut:** § 397a Abs 1 Satz 1 ZPO (`NOR40030256`): „Gegen ein Versäumungsurteil wegen nicht rechtzeitig erstatteter Klagebeantwortung steht dem Säumigen der mit vorbereitendem Schriftsatz zu erhebende Widerspruch zu; das Recht auf Wiedereinsetzung in den vorigen Stand (§§ 146 ff) bleibt unberührt.“

**Rechtsprechung:** OGH RS0111095: »§ 399 ZPO ist für die erste Tagsatzung zur mündlichen Streitverhandlung, die nach schriftlich aufgetragener Klagebeantwortung anberaumt wird, auf die Fälle der Beklagtensäumnis zu reduzieren. Bei Säumnis des Klägers in dieser Tagsatzung ist ein echtes Versäumungsurteil gegen ihn zu fällen,gegen das Widerspruch erhoben werden kann.« OGH RS0040874: »Ein nach (rechtzeitiger) Erstattung der Klagebeantwortung ergangenes Versäumungsurteil kann nicht mit Widerspruch bekämpft werden. Ein solcher Widerspruch kann auch nicht als Berufung umgedeutet werden.«

**Modell:** `widerspruchZulaessig` nimmt die Lesart als Pflichtparameter (`Lesart397a`, kein Standardwert): Nach dem Wortlaut steht der Widerspruch gegen das Versäumungsurteil wegen nicht rechtzeitiger Klagebeantwortung zu und die anderen Arten sind nicht geregelt; nach RS0040874 (mit RS0130319 für das klagestattgebende Urteil wegen Versäumung der vorbereitenden Tagsatzung, ein Rechtssatz zu § 442a) ist der Widerspruch dort ausgeschlossen; nach RS0111095 steht er gegen das Versäumungsurteil gegen den Kläger in der ersten Tagsatzung zu. `lesarten_397a_verschieden` zeigt den Unterschied. RS0111095 (1998) beschreibt § 399 in einer älteren Fassung; ob er für die geltende Fassung noch gilt, ist nicht geprüft.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beginn der Entscheidungsfrist (§ 397 Satz 2):** Der Text nennt acht Tage, aber keinen Beginn; das Modell nimmt das Einlangen des Antrags an (`entscheidungsfristEnde`).
* **Folge der Fristüberschreitung (§ 397 Satz 2):** Der Text sagt nichts; das Modell wertet nur, ob die Entscheidung noch innerhalb der Frist ergeht (`innerhalbDerFrist`).
* **Rubrik (§ 396 Abs 2a):** Der Text schreibt die Vorlage vor, sagt aber nichts über die Folge des Fehlens; das Modell kennt nur ‚vorgelegt‘ und ‚nicht geregelt‘ (`rubrikVorgelegt`).
* **Zurücknahme des Widerspruchs (§ 397a Abs 5):** Der Text lässt „die Vorschriften über die Zurücknahme der Klage sinngemäß“ anwenden. Welche Regeln der §§ 237 ff das sind (Zustimmung, Kosten), sagt der Text nicht; das Modell übernimmt nur die Form (`widerspruchsruecknahmeForm`).
* **Säumnis und Feiertagsverschiebung:** Die Klagebeantwortungsfrist ist eine richterliche Frist; § 126 Abs 1 nennt richterliche Fristen, und Abs 2 spricht vom Ende ‚einer Frist‘ ohne Einschränkung, nach dem Wortlaut gilt die Verschiebung für sie. Das Ende ist Eingabe des Moduls (`beantwortungVersaeumt` mit `Ende`); wie es zustande kommt (verschoben oder nicht), ist daher nicht im Modul entschieden.

## Befunde

Das Modul `Versaeumungsurteil396` bildet § 396, § 397, § 397a, § 398, § 399, § 400 in 40 Definitionen und Typen ab; alle 26 Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Prüfung des Antrags (`erledigung_beispiele`, `voreinstellung_offen`, `ohne_antrag_nichtGeregelt`, `prozesseinrede_schliesst_aus`, `keine_saeumnis_nichtGeregelt`, `erledigung_monoton_saeumnis`, `erledigung_monoton_schluessigkeit`, `erledigung_monoton_widerlegung`):** Ohne Antrag oder Säumnis regelt § 396 nichts, eine unerledigte Prozesseinrede schließt das Urteil aus, erst dann zählen Schlüssigkeit und Widerlegung; ohne Angabe sind sie offen.
* **Säumnis (`saeumnis_beispiele`, `eintritt_unabhaengig_vom_antragserfordernis`):** Die Säumnis folgt aus dem Ende der gerichtlich gesetzten Frist; die Folgen treten von selbst ein, auch wo § 145 einen Antrag verlangte.
* **Zuständigkeit und Frist (`zustaendigkeit_beispiele`, `entscheidungsfrist_beispiele`):** Der Einzelrichter entscheidet ohne Verhandlung binnen acht Tagen; Weihnachten 2026 zeigt den Grenzfall der Verschiebung.
* **Widerspruch (`widerspruchsfrist_beispiele`, `widerspruch_gegen_klagebeantwortung`, `lesarten_397a_verschieden`, `widerspruch_inhalt_und_form_beispiele`, `aufhebung_beispiele`, `widerspruchskosten_summe`, `ruecknahme_beispiele`):** Vierzehn Tage Frist, nicht verlängerbar, Inhalt und Zurücknahme, Aufhebung, Rechtsmittelausschluss nur bei zulässigem Widerspruch, Kosten und Rücknahme.
* **Kein Antrag, Einlassung, Entfernung (`neues_vorbringen_beispiele`, `lesarten_398_verschieden`, `nach_einlassung_kein_versaeumungsurteil`, `einlassung_schliesst_abs2_aus`, `gleichstellung_beispiele`):** Übermittlung neuen Vorbringens, Rückfall in die Lage vor der Säumnis, kein Versäumungsurteil nach Einlassung, Gleichstellung des Entfernten mit dem Ausgebliebenen.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, Voraussetzung feststehend verfehlt oder Verbot = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`; feststehende Umstände schlagen offene.
* Die Schlüssigkeit der Klage, die Säumnis (aus dem Fristende) und die Widerlegung des Vorbringens sind Wertungen der Eingabe; die Voreinstellung ist `offen`.
* Die Frist zur Klagebeantwortung ist Eingabe (`Ende`); die achttägige Entscheidungsfrist des § 397 ist eine gerichtliche Frist (Ordnungsfrist): § 126 Abs 1 nennt gesetzliche und richterliche Fristen, Abs 2 das Ende ‚einer Frist‘ ohne Einschränkung; offen ist nur, ob an das Gericht gerichtete Ordnungsfristen darunter fallen.
* Die Widerspruchsfrist von vierzehn Tagen ist eine Parteifrist (§ 126 Abs 2 ZPO).
* Die Prozesseinrede nach § 396 Abs 3 („noch wahrzunehmende“) geht als festgestellte Lage ein (Bool); ob eine Einrede noch wahrzunehmen ist, ist ein Rechtsbegriff, den das Modell nicht prüft. Wer das nicht sagen kann, hat die Prüfung noch nicht abgeschlossen (nicht als „nein“ einzugeben).
* Der Widerspruch gegen andere Arten des Versäumungsurteils als das wegen nicht rechtzeitiger Klagebeantwortung hängt von der Lesart ab (`Lesart397a`, Pflichtparameter).

## Nicht modelliert

Nicht abgebildet sind die Wiederaufnahme gegen ein Versäumungsurteil (OGH RS0040999, RS0041113 sind gestrichen), die Rechtsmittelfragen (Reihung von Berufung und Widerspruch RS0129405, Rechtsschutzinteresse RS0040867, Rekurs gegen die Abweisung des Zurückweisungsantrags RS0040885), die Kosten der Rechtsmittel und der Einheitssatz, die Wahrheitsvermutung im Einzelnen (RS0037677) und die Rechtssätze, die auf der Fassung der §§ 399 und 442 vor der Änderung der Zivilverfahrens-Novelle 2002 beruhen (RS0041024, RS0037131, RS0041060, RS0037408, RS0111095). Die Wiedereinsetzung ist nur als ‚bleibt unberührt‘ erwähnt (`wiedereinsetzungNebenWiderspruch`).

## Mutationstest

Prüfung mit `tools/mutiere.py` (18. Dezember 2026, `-j 2`; nach dem Review neu gelaufen am 18. Dezember 2026): 101 Mutanten, 96 gültig, 94 getötet, 2 überlebt, 5 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (7 von 26):** `widerspruch_gegen_klagebeantwortung`, `erledigung_monoton_saeumnis`, `erledigung_monoton_schluessigkeit`, `erledigung_monoton_widerlegung`, `saeumnis_beispiele`, `eintritt_unabhaengig_vom_antragserfordernis`, `aufhebung_unabhaengig_von_tagsatzung`. Jeder ist durch mindestens einen Handmutanten gebrochen (Handmutanten der Definitionen ohne gültigen Mutanten oder gezielte Mutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (7):** `beantwortungVersaeumt`, `eintrittDerFolgen396`, `innerhalbDerFrist`, `wiedereinsetzungNebenWiderspruch`, `weiteresAnbringenImWiderspruch`, `widerspruchsfristVerlaengerbar`, `aufhebungsbeschlussZustellungNoetig`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen, Bool-Literale tauschen; `befugnis` und `Ausgang.ausWertung`, `Wertung.und` und `Wertung.oder` gegeneinander tauschen, `Wertung.nicht` und `!` weglassen): 7 gebildet, 7 gültig, 7 getötet, 0 überlebt (`widerspruchZulaessig` hat seit der Lesart gültige Mutanten des Werkzeugs).
* **Überlebende (2), alle gleichwertig:** 2 Vertauschungen von Ereignistag und Tagesanzahl in `tagesfristEnde` oder `tagesfristEndeOffen` (in `entscheidungsfristEnde`, `widerspruchsfristEnde`; beide gehen nur als Summe ein, die Addition ist kommutativ).
* **Gezielte Handmutanten (16, alle getötet):**
  * `widerspruchZulaessig`: Widerspruch gegen das Urteil wegen Klagebeantwortung ‚nicht geregelt‘: bricht `widerspruch_gegen_klagebeantwortung`.
  * `widerspruchZulaessig`: Lesart RS0111095 verneint den Widerspruch gegen das Urteil gegen den Kläger: bricht `lesarten_397a_verschieden`.
  * `widerspruchZulaessig`: Lesart ‚nur Wortlaut‘ entscheidet (ausgeschlossen statt nicht geregelt): bricht `lesarten_397a_verschieden`.
  * `erledigung396`: Säumnis offen entschieden: bricht `erledigung_beispiele`, `erledigung_monoton_saeumnis`, `voreinstellung_offen`.
  * `erledigung396`: Schlüssigkeit offen entschieden: bricht `erledigung_beispiele`, `erledigung_monoton_schluessigkeit`.
  * `erledigung396`: Widerlegung offen entschieden: bricht `erledigung_beispiele`, `erledigung_monoton_widerlegung`.
  * `eintrittDerFolgen396`: Antragserfordernis wirksam: bricht `eintritt_unabhaengig_vom_antragserfordernis`.
  * `aufhebungDesVersaeumungsurteils`: Tagsatzung wirksam: bricht `aufhebung_unabhaengig_von_tagsatzung`.
  * `innerhalbDerFrist`: Entscheidungstag um einen Tag später: bricht `entscheidungsfrist_beispiele`.
  * `widerspruchInhalt`: Begehren negiert: bricht `widerspruch_inhalt_und_form_beispiele`.
  * `widerspruchInhalt`: Bestreiten negiert: bricht `widerspruch_inhalt_und_form_beispiele`.
  * `widerspruchsruecknahmeForm`: Schriftsatz negiert: bricht `widerspruch_inhalt_und_form_beispiele`.
  * `widerspruchsruecknahmeForm`: Zustellung negiert: bricht `widerspruch_inhalt_und_form_beispiele`.
  * `widerspruchsruecknahmeForm`: Erklärung negiert: bricht `widerspruch_inhalt_und_form_beispiele`.
  * wiedereinsetzungNebenWiderspruch verneint: bricht `widerspruch_inhalt_und_form_beispiele`.
  * weiteresAnbringenImWiderspruch verneint: bricht `widerspruch_inhalt_und_form_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 396, 397, 397a, 398, 399, 400 ZPO, OGH RS0037755, RS0037860, RS0036666, RS0040927, RS0040948, RS0123260, RS0125462, RS0130319, RS0040874, RS0040957, RS0126664, RS0040081 | `ohne_antrag_nichtGeregelt`, `prozesseinrede_schliesst_aus`, `keine_saeumnis_nichtGeregelt`, `erledigung_monoton_saeumnis`, `erledigung_monoton_schluessigkeit`, `erledigung_monoton_widerlegung`, `erledigung_beispiele`, `voreinstellung_offen`, `saeumnis_beispiele`, `eintritt_unabhaengig_vom_antragserfordernis`, `zustaendigkeit_beispiele`, `entscheidungsfrist_beispiele`, `widerspruchsfrist_beispiele`, `widerspruch_gegen_klagebeantwortung`, `aufhebung_beispiele`, `widerspruch_inhalt_und_form_beispiele`, `widerspruchskosten_summe`, `ruecknahme_beispiele`, `neues_vorbringen_beispiele`, `lesarten_398_verschieden`, `nach_einlassung_kein_versaeumungsurteil`, `einlassung_schliesst_abs2_aus`, `gleichstellung_beispiele`

namespace AustrianLawLean.ZPO.Versaeumungsurteil396

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde tagesfristEndeOffen)
open AustrianLawLean.ZPO.VersaeumungWiedereinsetzung (Eintritt)

/-! ## Versäumung der Klagebeantwortung (§ 396 Abs 1) -/

/-- Wie die Säumnis mit der Klagebeantwortung aus der vom Gericht gesetzten Frist folgt: die Beantwortung ist versäumt (`ja`), wenn sie nach dem Ende der Frist
    eingelangt ist oder bis heute nicht eingelangt ist und das Ende vorüber ist; sie ist es nicht (`nein`), wenn sie spätestens am Ende eingelangt ist oder das Ende noch
    nicht abgelaufen ist; hängt das Ende von der offenen Frage der Feiertagsverschiebung ab, ist es `offen`. Die Länge der Frist setzt das Gericht (§ 239), sie ist Eingabe.
    * Keine eigene Stelle des Gesetzes; Folgerung aus „nicht rechtzeitig“ in § 396 Abs 1 Satz 1. -/
def beantwortungVersaeumt (frist : Ende) (eingelangtAm : Option Tag) (heute : Tag) : Wertung :=
  Wertung.nicht (frist.rechtzeitig (eingelangtAm.getD heute))

/-- Der Ausgang eines Antrags auf Versäumungsurteil. -/
inductive Erledigung396 where
  /-- Das Versäumungsurteil ist zu fällen, die Klage ist stattzugeben (das Vorbringen gilt als wahr). -/
  | versaeumungsurteilStattgebend
  /-- Das Klagebegehren ist mangels Schlüssigkeit mit (negativem) Versäumungsurteil abzuweisen (OGH RS0037860). -/
  | klageAbweisenMangelsSchluessigkeit
  /-- Ein Versäumungsurteil darf (noch) nicht gefällt werden (feststehend). -/
  | keinVersaeumungsurteil
  /-- Die Vorschrift regelt den Fall nicht (kein Antrag, keine Säumnis, Ausgang vom Gericht erst aus dem Beweisergebnis zu bestimmen). -/
  | nichtGeregelt
  /-- Abhängig von einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Erledigung396 := Verfeinerbar.flach Erledigung396.offen

/-- Die Lage bei einem Antrag auf Versäumungsurteil nach § 396 Abs 1. Die Tatsachen sind Pflichtfelder; die Wertungen (Säumnis, Schlüssigkeit der Klage, Widerlegung
    durch die vorliegenden Beweise) stehen ohne Angabe auf `offen`. -/
structure Lage396 where
  /-- Der Kläger hat den Antrag auf Erlassung des Versäumungsurteils gestellt (Satz 1: „auf Antrag“). -/
  antragDesKlaegers : Bool
  /-- Es steht fest, dass eine noch wahrzunehmende Prozesseinrede des Beklagten unerledigt ist (Abs 3). ‚Noch wahrzunehmend‘ ist ein Rechtsbegriff; das Feld ist ein Bool und gibt nur die festgestellte Lage wieder (Annahme, siehe Annahmen), keine offene Wertung. -/
  prozesseinredeUnerledigt : Bool
  /-- Die Klagebeantwortung ist nicht rechtzeitig erstattet worden (siehe `beantwortungVersaeumt`). -/
  saeumnis : Wertung := .offen
  /-- Das tatsächliche Vorbringen des Klägers trägt das Klagebegehren (rechtliche Schlüssigkeit; Wertung des Gerichts). -/
  klageSchluessig : Wertung := .offen
  /-- Das Vorbringen ist durch die vorliegenden Beweise widerlegt (Satz 2 zweiter Halbsatz). -/
  vorbringenWiderlegt : Wertung := .offen

/-- **§ 396 Abs 1:** Wurde die Klagebeantwortung nicht rechtzeitig erstattet, ist auf Antrag des Klägers ein Versäumungsurteil zu fällen (Satz 1); das tatsächliche Vorbringen
    ist für wahr zu halten, soweit es nicht durch vorliegende Beweise widerlegt wird, und auf dieser Grundlage über das Klagebegehren zu erkennen (Satz 2).
    Reihenfolge der Prüfung (OGH RS0037755: die Schlüssigkeit ist erst zu prüfen, wenn feststeht, dass überhaupt ein Versäumungsurteil gefällt werden darf):
    ohne Antrag oder ohne Säumnis regelt die Vorschrift nichts; eine unerledigte Prozesseinrede (Abs 3) schließt das Urteil aus, ehe die Schlüssigkeit zählt (feststehend schlägt offen);
    erst dann zählen die offenen Wertungen. Ist die Klage nicht schlüssig, ist sie abzuweisen (RS0037860); ist das Vorbringen widerlegt, bestimmt die Vorschrift den
    Ausgang nicht (die Entscheidung folgt dann den nicht widerlegten Tatsachen).
    * @key p396/abs1/satz1
    * @key p396/abs1/satz2
    * @key p396/abs3 -/
def erledigung396 (l : Lage396) : Erledigung396 :=
  if !l.antragDesKlaegers then .nichtGeregelt
  else if l.prozesseinredeUnerledigt then .keinVersaeumungsurteil
  else match l.saeumnis with
    | .nein => .nichtGeregelt
    | .offen => .offen
    | .ja =>
      match l.klageSchluessig with
      | .nein => .klageAbweisenMangelsSchluessigkeit
      | .offen => .offen
      | .ja =>
        match l.vorbringenWiderlegt with
        | .nein => .versaeumungsurteilStattgebend
        | .ja => .nichtGeregelt
        | .offen => .offen

/-- **§ 396 Abs 2:** Bleibt eine Partei nach rechtzeitig erstatteter Klagebeantwortung oder nach rechtzeitigem Einspruch von einer Tagsatzung aus, bevor sie sich durch mündliches
    Vorbringen zur Hauptsache eingelassen hat, ist auf Antrag der erschienenen Partei ein Versäumungsurteil nach Abs 1 zu fällen: `besteht`, wenn alle Voraussetzungen erfüllt sind;
    sonst regelt der Absatz nichts (die Folgen nach Einlassung regelt § 399).
    * @key p396/abs2 -/
def versaeumungsurteilBeiAusbleiben (beantwortungOderEinspruchRechtzeitig ausgeblieben eingelassen antragDerErschienenen : Bool) : Ausgang :=
  if beantwortungOderEinspruchRechtzeitig && ausgeblieben && !eingelassen && antragDerErschienenen then .besteht else .nichtGeregelt

/-- **§ 396 Abs 2a:** Mit dem Antrag ist ein zur Herstellung einer Ausfertigung in gekürzter Form geeigneter Schriftsatz (Rubrik) vorzulegen: `besteht`, wenn vorgelegt; sonst regelt das Gesetz
    die Folge des Fehlens nicht (`nichtGeregelt`; kein Umkehrschluss auf Unzulässigkeit des Antrags).
    * @key p396/abs2a -/
def rubrikVorgelegt (vorgelegt : Bool) : Ausgang := if vorgelegt then .besteht else .nichtGeregelt

/-- **§ 396 Abs 4 Satz 1 und 2:** Die Folgen der Versäumung (§ 144) treten von selbst ein (Satz 1); § 145 ist nicht anzuwenden (Satz 2), also gilt auch dort, wo für die Verwirklichung der
    Rechtsnachteile sonst ein Antrag vorgeschrieben ist, kein Antragserfordernis. Der Parameter gibt an, ob nach § 145 ein Antrag vorgeschrieben wäre; er ändert das Ergebnis nicht
    (Satz `eintritt_unabhaengig_vom_antragserfordernis`), anders als bei `VersaeumungWiedereinsetzung.eintrittDerFolgen`.
    * @key p396/abs4/satz1
    * @key p396/abs4/satz2 -/
def eintrittDerFolgen396 (_antragNach145Vorgeschrieben : Bool) : Eintritt := .vonSelbst

/-! ## Zuständigkeit und Frist der Entscheidung (§ 397) -/

/-- Die Art des Antrags, über den der Vorsitzende entscheidet. -/
inductive Antrag397 where
  | versaeumungsurteil
  | verzichtsurteil
  | anerkenntnisurteil
  deriving DecidableEq, Repr

/-- Das entscheidende Organ. -/
inductive Organ397 where
  /-- Der Vorsitzende des Senats. -/
  | senatsvorsitzender
  /-- Der Vorsitzende als Einzelrichter. -/
  | vorsitzenderAlsEinzelrichter
  deriving DecidableEq, Repr

/-- **§ 397 Satz 1 und 2:** Über einen Antrag auf Erlassung eines Versäumungs-, Verzichts- oder Anerkenntnisurteils entscheidet der Vorsitzende des Senats (Satz 1); im Fall des § 396 Abs 1
    (Versäumungsurteil wegen nicht rechtzeitiger Klagebeantwortung) entscheidet der Vorsitzende als Einzelrichter (Satz 2).
    * @key p397/t1/satz1
    * @key p397/t1/satz2 -/
def zustaendigesOrgan (a : Antrag397) (imFallDes396Abs1 : Bool) : Organ397 :=
  if a = .versaeumungsurteil && imFallDes396Abs1 then .vorsitzenderAlsEinzelrichter else .senatsvorsitzender

/-- **§ 397 Satz 2:** Im Fall des § 396 Abs 1 ist ohne Anberaumung einer Verhandlung zu entscheiden: eine Verhandlung ist ausgeschlossen; sonst regelt der Satz nichts.
    * @key p397/t1/satz2 -/
def verhandlungAnzuberaumen (a : Antrag397) (imFallDes396Abs1 : Bool) : Ausgang :=
  if a = .versaeumungsurteil && imFallDes396Abs1 then .ausgeschlossen else .nichtGeregelt

/-- **§ 397 Satz 2:** Ende der Entscheidungsfrist von acht Tagen ab dem Einlangen des Antrags (der Beginn ist dem Wortlaut nicht ausdrücklich zu entnehmen; Annahme: Einlangen des Antrags,
    der Eingangstag zählt nicht mit, § 125 Abs 1). Es ist eine Frist des Gerichts (Ordnungsfrist). § 126 Abs 1 nennt gesetzliche und richterliche Fristen, Abs 2 das Ende ‚einer Frist‘ ohne Einschränkung; offen ist nur, ob an das Gericht gerichtete Ordnungsfristen darunter fallen: `Ende.offen`
    zwischen rechnerischem und verschobenem Ende, wo sie sich unterscheiden.
    * @key p397/t1/satz2 -/
def entscheidungsfristEnde (k : Fristkalender) (antragEingelangt : Tag) : Ende := tagesfristEndeOffen k antragEingelangt 8

/-- Ist die Entscheidung am Tag der Entscheidung (Eingabe entschiedenAm) noch innerhalb der Achttagesfrist ergangen (Wertung)? Die Folge einer Überschreitung ist nicht ausdrücklich geregelt.
    * Keine eigene Stelle des Gesetzes; Auswertung der Frist aus § 397 Satz 2. -/
def innerhalbDerFrist (k : Fristkalender) (antragEingelangt entschiedenAm : Tag) : Wertung :=
  (entscheidungsfristEnde k antragEingelangt).rechtzeitig entschiedenAm

/-! ## Widerspruch (§ 397a) -/

/-- Die Art des Versäumungsurteils, gegen das ein Widerspruch erhoben wird. -/
inductive Versaeumungsurteilsart where
  /-- Wegen nicht rechtzeitig erstatteter Klagebeantwortung (§ 396 Abs 1). -/
  | wegenKlagebeantwortung
  /-- Nach rechtzeitiger Klagebeantwortung wegen Ausbleibens des Beklagten in einer Tagsatzung (§ 396 Abs 2). -/
  | nachRechtzeitigerKlagebeantwortung
  /-- Nach rechtzeitiger Klagebeantwortung wegen Säumnis des Klägers in der ersten Tagsatzung, ein „echtes“ Versäumungsurteil gegen den Kläger (OGH RS0111095). -/
  | gegenKlaegerInErsterTagsatzung
  /-- Wegen Versäumung der vorbereitenden Tagsatzung, klagestattgebend (OGH RS0130319, ein Rechtssatz zu § 442a). -/
  | klagestattgebendWegenVorbereitenderTagsatzung
  deriving DecidableEq, Repr

/-- Lesart zu der Frage, gegen welche Versäumungsurteile außer dem wegen nicht rechtzeitiger Klagebeantwortung ein Widerspruch zusteht. Der Wortlaut von § 397a Abs 1 Satz 1 nennt nur dieses; die
    Rechtsprechung geht auseinander (RS0040874 gegen RS0111095). Die Lesart ist ein Pflichtparameter ohne Standardwert, das Modell entscheidet sie nicht (Satz `lesarten_397a_verschieden`).
    * Wortlautfrage und Spannung, keine Stelle des Gesetzes. -/
inductive Lesart397a where
  /-- Nur der Wortlaut: Zu den anderen Arten sagt Abs 1 Satz 1 nichts. -/
  | nurWortlaut
  /-- OGH RS0040874: Ein nach rechtzeitiger Klagebeantwortung ergangenes Versäumungsurteil kann nicht mit Widerspruch bekämpft werden (auch das gegen den Kläger); dazu RS0130319 für das klagestattgebende
      Urteil wegen Versäumung der vorbereitenden Tagsatzung. -/
  | rs0040874
  /-- OGH RS0111095 (Fassung vor der ZVN 2002, Geltung nicht geprüft): Gegen das Versäumungsurteil gegen den Kläger in der ersten Tagsatzung kann Widerspruch erhoben werden; sonst wie RS0040874. -/
  | rs0111095
  deriving DecidableEq, Repr

/-- **§ 397a Abs 1 Satz 1:** Gegen ein Versäumungsurteil wegen nicht rechtzeitig erstatteter Klagebeantwortung steht dem Säumigen der Widerspruch zu (`besteht`, in jeder Lesart). Zu den anderen Arten
    sagt der Wortlaut nichts (`nichtGeregelt`); nach RS0040874 ist der Widerspruch gegen ein nach rechtzeitiger Klagebeantwortung ergangenes Versäumungsurteil ausgeschlossen, ebenso nach RS0130319 gegen das
    klagestattgebende Urteil wegen Versäumung der vorbereitenden Tagsatzung (`ausgeschlossen`); nach RS0111095 besteht er gegen das Versäumungsurteil gegen den Kläger in der ersten Tagsatzung.
    * @key p397a/abs1/satz1 -/
def widerspruchZulaessig (l : Lesart397a) : Versaeumungsurteilsart → Ausgang
  | .wegenKlagebeantwortung => .besteht
  | .nachRechtzeitigerKlagebeantwortung =>
    match l with
    | .nurWortlaut => .nichtGeregelt
    | _ => .ausgeschlossen
  | .gegenKlaegerInErsterTagsatzung =>
    match l with
    | .nurWortlaut => .nichtGeregelt
    | .rs0040874 => .ausgeschlossen
    | .rs0111095 => .besteht
  | .klagestattgebendWegenVorbereitenderTagsatzung =>
    match l with
    | .nurWortlaut => .nichtGeregelt
    | _ => .ausgeschlossen

/-- **§ 397a Abs 1 Satz 1:** Der Widerspruch ist mit vorbereitendem Schriftsatz zu erheben (`besteht`, sonst `ausgeschlossen`).
    * @key p397a/abs1/satz1 -/
def widerspruchFormgerecht (mitVorbereitendemSchriftsatz : Bool) : Ausgang :=
  if mitVorbereitendemSchriftsatz then .besteht else .ausgeschlossen

/-- **§ 397a Abs 1 Satz 1:** Das Recht auf Wiedereinsetzung in den vorigen Stand (§§ 146 ff) bleibt unberührt: neben dem Widerspruch bleibt der Antrag möglich (`besteht`).
    * @key p397a/abs1/satz1 -/
def wiedereinsetzungNebenWiderspruch : Ausgang := .besteht

/-- **§ 397a Abs 1 Satz 2:** Der Widerspruch hat zu enthalten, was als Inhalt der Klagebeantwortung vorgeschrieben ist (`Klagebeantwortung239.beantwortungInhalt`).
    * @key p397a/abs1/satz2 -/
def widerspruchInhalt (bestimmtesBegehren bestreitetOderBeantragt : Bool) (tatsachenKurzUndVollstaendig beweismittelGenau : Wertung) : Ausgang :=
  AustrianLawLean.ZPO.Klagebeantwortung239.beantwortungInhalt bestimmtesBegehren bestreitetOderBeantragt tatsachenKurzUndVollstaendig beweismittelGenau

/-- **§ 397a Abs 1 Satz 2:** Der Widerspruch kann auch weiteres Anbringen enthalten (zulässig, `besteht`).
    * @key p397a/abs1/satz2 -/
def weiteresAnbringenImWiderspruch : Ausgang := .besteht

/-- **§ 397a Abs 2:** Die Widerspruchsfrist beträgt vierzehn Tage ab dem Tag nach der Zustellung der schriftlichen Ausfertigung (der Zustellungstag zählt nicht mit, § 125 Abs 1); fällt das Ende auf
    einen Samstag, Sonntag, Feiertag oder Karfreitag, ist der nächste andere Tag der letzte (§ 126 Abs 2; Parteifrist, bis zu deren Ende etwas vorzunehmen ist: `tagesfristEnde`).
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    * @key p397a/abs2 -/
def widerspruchsfristEnde (k : Fristkalender) (zustellung : Tag) : Tag := letzterTag (fun a => tagesfristEnde k a 14) zustellung

/-- **§ 397a Abs 2:** Die Widerspruchsfrist kann nicht verlängert werden (`ausgeschlossen`).
    * @key p397a/abs2 -/
def widerspruchsfristVerlaengerbar : Ausgang := .ausgeschlossen

/-- Wie das Prozessgericht über den Widerspruch entscheidet. -/
inductive Behandlung397a where
  /-- Mit Beschluss zurückzuweisen (verspätet). -/
  | zurueckweisen
  /-- Eine vorbereitende Tagsatzung anzuberaumen; der Widerspruch gilt als rechtzeitig überreichte Klagebeantwortung. -/
  | vorbereitendeTagsatzungAnberaumen
  deriving DecidableEq, Repr

/-- **§ 397a Abs 3 Satz 1 und 2:** Ist der Widerspruch verspätet eingebracht, ist er mit Beschluss zurückzuweisen; sonst ist eine vorbereitende Tagsatzung anzuberaumen.
    * @key p397a/abs3/satz1
    * @key p397a/abs3/satz2 -/
def behandlungDesWiderspruchs (k : Fristkalender) (zustellung eingebrachtAm : Tag) : Behandlung397a :=
  if eingebrachtAm ≤ widerspruchsfristEnde k zustellung then .vorbereitendeTagsatzungAnberaumen else .zurueckweisen

/-- **§ 397a Abs 3 Satz 3:** Zu Beginn der Streitverhandlung ist das Versäumungsurteil mit Beschluss aufzuheben (`besteht`), auch wenn die dafür anberaumte Tagsatzung nach § 170 nicht
    durchgeführt wird (der Parameter ändert das Ergebnis nicht, Satz `aufhebung_unabhaengig_von_tagsatzung`); ohne rechtzeitigen Widerspruch regelt der Satz nichts.
    * @key p397a/abs3/satz3 -/
def aufhebungDesVersaeumungsurteils (widerspruchRechtzeitig : Bool) (_tagsatzungDurchgefuehrt : Bool) : Ausgang :=
  if widerspruchRechtzeitig then .besteht else .nichtGeregelt

/-- **§ 397a Abs 3 Satz 3:** Einer Zustellung einer schriftlichen Ausfertigung des Aufhebungsbeschlusses bedarf es nicht (`ausgeschlossen`).
    * @key p397a/abs3/satz3 -/
def aufhebungsbeschlussZustellungNoetig : Ausgang := .ausgeschlossen

/-- **§ 397a Abs 3 Satz 3:** Ein Rechtsmittel gegen den Aufhebungsbeschluss ist nicht zulässig (`ausgeschlossen`), aber nur, wenn ihm ein zulässiger Widerspruch zugrunde liegt; war der
    Widerspruch unzulässig, ist der Beschluss anfechtbar (OGH RS0040927, RS0040948: der Ausschluss bezieht sich nur auf den Aufhebungsbeschluss).
    * @key p397a/abs3/satz3 -/
def aufhebungsbeschlussAnfechtbar (widerspruchWarZulaessig : Bool) : Ausgang :=
  if widerspruchWarZulaessig then .ausgeschlossen else .besteht

/-- **§ 397a Abs 4:** Der Partei, die den Widerspruch erhoben hat, ist der Ersatz aller Kosten aufzuerlegen, die durch ihre Versäumung und die Verhandlung über den Widerspruch verursacht wurden
    (Beträge in Cent; z. B. frustrierter Tagsatzungsbesuch, Antrag auf das Versäumungsurteil: OGH RS0125462).
    * @key p397a/abs4 -/
def widerspruchskosten (kostenDerVersaeumung kostenDerVerhandlungUeberWiderspruch : Nat) : Nat :=
  kostenDerVersaeumung + kostenDerVerhandlungUeberWiderspruch

/-- Kosten eines Streits über die Zulässigkeit des Widerspruchs selbst: sie sind dem Widerspruchsführer nicht nach Abs 4 aufzuerlegen, wenn er darin obsiegt (OGH RS0123260: der Zweck des
    Absatzes erfordert es nicht; `ausgeschlossen`); sonst regelt der Rechtssatz nichts (`nichtGeregelt`; allgemeine Kostenregeln).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 397a Abs 4. -/
def kostenDesZulaessigkeitsstreits (widerspruchsfuehrerObsiegt : Bool) : Ausgang :=
  if widerspruchsfuehrerObsiegt then .ausgeschlossen else .nichtGeregelt

/-- **§ 397a Abs 5 Satz 1:** Der Widerspruch kann längstens bis zum Ergehen eines der im Abs 3 genannten Beschlüsse (Zurückweisung, Aufhebung) zurückgenommen werden: bis dahin `besteht`,
    danach `ausgeschlossen`.
    * @key p397a/abs5 -/
def widerspruchRuecknehmbar (beschlussNachAbs3Ergangen : Bool) : Ausgang :=
  if beschlussNachAbs3Ergangen then .ausgeschlossen else .besteht

/-- **§ 397a Abs 5 Satz 2:** Auf die Zurücknahme sind die Vorschriften über die Zurücknahme der Klage sinngemäß anzuwenden. Modelliert ist die Form (§ 237 Abs 2: Schriftsatz, der zuzustellen ist,
    oder Erklärung in der mündlichen Verhandlung; `Klagsruecknahme237.zuruecknahmeForm`); die übrigen Regeln (Zustimmung, Kostenersatz) sind nicht übertragen, weil unklar ist, was bei
    sinngemäßer Anwendung gelten soll (Wortlautfrage).
    * @key p397a/abs5 -/
def widerspruchsruecknahmeForm (schriftsatz schriftsatzZugestellt erklaerungInMuendlicherVerhandlung : Bool) : Ausgang :=
  AustrianLawLean.ZPO.Klagsruecknahme237.zuruecknahmeForm schriftsatz schriftsatzZugestellt erklaerungInMuendlicherVerhandlung

/-! ## Kein Antrag, neues Vorbringen (§ 398) -/

/-- **§ 398 Abs 1 Satz 1:** Stellt der Gegner des Säumigen keinen Antrag auf Versäumungsurteil, weil trotz Säumnis auf neues tatsächliches Vorbringen Bedacht genommen werden soll, ist dieses der säumigen
    Partei zur Kenntnis zu bringen (`besteht`). Kein Anwendungsfall liegt vor, wenn der Gegner nur deshalb keinen Antrag stellt, weil ihm die Säumnis noch nicht erkennbar war, und der Schriftsatz der
    säumigen Partei schon vor der Tagsatzung übermittelt wurde (OGH RS0126664: `nichtGeregelt`).
    * @key p398/abs1/satz1 -/
def neuesVorbringenZuUebermitteln (keinAntrag neuesVorbringenBeruecksichtigen saeumnisBeiAntragErkennbar schriftsatzSchonVorTagsatzungUebermittelt : Bool) : Ausgang :=
  if !keinAntrag || !neuesVorbringenBeruecksichtigen then .nichtGeregelt
  else if !saeumnisBeiAntragErkennbar && schriftsatzSchonVorTagsatzungUebermittelt then .nichtGeregelt
  else .besteht

/-- **§ 398 Abs 1 Satz 2:** Durch die Übermittlung tritt der Rechtsstreit in die Lage zurück, in der er sich vor dem Eintritt der Säumnis befunden hat (`besteht`); ohne Übermittlung regelt der Satz nichts.
    * @key p398/abs1/satz2 -/
def zurueckInLageVorSaeumnis (uebermittelt : Bool) : Ausgang := if uebermittelt then .besteht else .nichtGeregelt

/-- **§ 398 Abs 1 Satz 3:** Eine weitere Säumnis des Gegners steht nach der Übermittlung der Berücksichtigung des neuen Vorbringens bei der Fällung des Versäumungsurteils nicht mehr entgegen
    (`besteht`, die Berücksichtigung ist möglich); ohne Übermittlung oder ohne weitere Säumnis regelt der Satz nichts.
    * @key p398/abs1/satz3 -/
def weitereSaeumnisHindertNicht (uebermittelt weitereSaeumnisDesGegners : Bool) : Ausgang :=
  if uebermittelt && weitereSaeumnisDesGegners then .besteht else .nichtGeregelt

/-- Zwei Lesarten, was ein unterlassener Antrag ohne neues Vorbringen bewirkt. -/
inductive Lesart398 where
  /-- Wortlaut des Abs 2: Die Bestimmungen über das Ruhen (§§ 168 bis 170) sind sinngemäß anzuwenden. -/
  | wortlaut
  /-- Rechtssatz RS0040957: Es tritt kein Ruhen, sondern ein dem Ruhen ähnlicher faktischer Stillstand ein. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 398 Abs 2:** Stellt der Gegner des Säumigen keinen Antrag auf Versäumungsurteil und erstattet er auch kein neues tatsächliches Vorbringen, sind die Bestimmungen über das Ruhen (§§ 168 bis 170)
    sinngemäß anzuwenden. Nach dem Wortlaut gilt das Ruhen (`besteht`); der Rechtssatz RS0040957 nimmt dagegen keinen Ruhenseintritt an (`ausgeschlossen`). Die Lesart ist Pflichtparameter,
    es gibt keine Voreinstellung (Spannung im Kopf).
    * @key p398/abs2 -/
def ruhenBeiUnterlassenemAntrag (l : Lesart398) (keinAntrag keinNeuesVorbringen : Bool) : Ausgang :=
  if keinAntrag && keinNeuesVorbringen then
    (match l with
     | .wortlaut => .besteht
     | .rechtsprechung => .ausgeschlossen)
  else .nichtGeregelt

/-! ## Fernbleiben nach Einlassung und Entfernung aus dem Gerichtssaal (§§ 399, 400) -/

/-- **§ 399:** Das Fernbleiben einer Partei, die sich bereits durch mündliches Vorbringen zur Hauptsache eingelassen hat, hindert nicht den Fortgang des Verfahrens (`besteht`); sonst regelt die Vorschrift nichts.
    * @key p399/t1 -/
def fortgangNachEinlassung (eingelassen ausgeblieben : Bool) : Ausgang :=
  if eingelassen && ausgeblieben then .besteht else .nichtGeregelt

/-- **§ 399:** Das Fernbleiben berechtigt die andere Partei nicht, die Fällung eines Versäumungsurteils zu beantragen (`ausgeschlossen`); sonst regelt die Vorschrift nichts. Auch die prozessuale Säumnis
    bewirkt keine materiellrechtliche Geständnisfiktion (OGH RS0040081).
    * @key p399/t1 -/
def versaeumungsurteilNachEinlassung (eingelassen ausgeblieben : Bool) : Ausgang :=
  if eingelassen && ausgeblieben then .ausgeschlossen else .nichtGeregelt

/-- Wie sich eine Partei in einer Tagsatzung verhält. -/
inductive Verhalten where
  /-- Nicht erschienen (ausgeblieben). -/
  | nichtErschienen
  /-- Erschienen, aber ungeachtet richterlicher Aufforderung nicht verhandelt. -/
  | erschienenAberNichtVerhandelt
  /-- Erschienen, nach dem Aufruf der Sache aber wieder entfernt. -/
  | nachAufrufEntfernt
  /-- Wegen unangemessenen Betragens aus dem Gerichtssaal entfernt. -/
  | wegenBetragensEntfernt
  /-- Erschienen und verhandelt. -/
  | verhandelt
  deriving DecidableEq, Repr

/-- **§ 400:** Die Bestimmungen der §§ 396 bis 399 sind auch dann anzuwenden, wenn eine Partei wegen unangemessenen Betragens aus dem Gerichtssaal entfernt wird: die Entfernung steht dem
    Ausbleiben gleich. Ebenso steht dem Ausbleiben gleich, wer zwar erschienen ist, aber ungeachtet richterlicher Aufforderung nicht verhandelt oder sich nach dem Aufruf wieder entfernt (OGH RS0036666,
    Widerspruch auch dann).
    * @key p400/t1/satz1
    * @key p400/t1/satz2 -/
def gleichgestelltDemAusbleiben : Verhalten → Bool
  | .nichtErschienen => true
  | .erschienenAberNichtVerhandelt => true
  | .nachAufrufEntfernt => true
  | .wegenBetragensEntfernt => true
  | .verhandelt => false

/-! ## Sätze und Beispiele -/

/-- Ohne Antrag des Klägers regelt § 396 Abs 1 nichts, was immer sonst gilt. -/
theorem ohne_antrag_nichtGeregelt (l : Lage396) (h : l.antragDesKlaegers = false) :
    erledigung396 l = .nichtGeregelt := by
  simp [erledigung396, h]

/-- Eine unerledigte Prozesseinrede (Abs 3) schließt das Versäumungsurteil aus, auch bei feststehend nicht schlüssiger Klage und was immer die Säumnis ist
    (RS0037755: die Schlüssigkeit wird erst danach geprüft). -/
theorem prozesseinrede_schliesst_aus (l : Lage396) (ha : l.antragDesKlaegers = true) (hp : l.prozesseinredeUnerledigt = true) :
    erledigung396 l = .keinVersaeumungsurteil := by
  simp [erledigung396, ha, hp]

/-- Ohne feststehende Säumnis ergeht kein Versäumungsurteil: bei verneinter Säumnis regelt § 396 nichts. -/
theorem keine_saeumnis_nichtGeregelt (l : Lage396) (ha : l.antragDesKlaegers = true) (hp : l.prozesseinredeUnerledigt = false)
    (hs : l.saeumnis = .nein) : erledigung396 l = .nichtGeregelt := by
  simp [erledigung396, ha, hp, hs]

/-- Die Erledigung ist monoton in der Säumnis. -/
theorem erledigung_monoton_saeumnis (a p : Bool) (s v : Wertung) :
    Monoton (fun w : Wertung => erledigung396 ⟨a, p, w, s, v⟩) := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases a <;> cases p <;> cases s <;> cases v <;> cases z <;> cases z' <;> revert h <;> decide

/-- Die Erledigung ist monoton in der Schlüssigkeit. -/
theorem erledigung_monoton_schluessigkeit (a p : Bool) (s v : Wertung) :
    Monoton (fun w : Wertung => erledigung396 ⟨a, p, s, w, v⟩) := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases a <;> cases p <;> cases s <;> cases v <;> cases z <;> cases z' <;> revert h <;> decide

/-- Die Erledigung ist monoton in der Widerlegung durch die Beweise. -/
theorem erledigung_monoton_widerlegung (a p : Bool) (s v : Wertung) :
    Monoton (fun w : Wertung => erledigung396 ⟨a, p, s, v, w⟩) := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases a <;> cases p <;> cases s <;> cases v <;> cases z <;> cases z' <;> revert h <;> decide

/-- Jede der drei Ausgangslagen mit Antrag, ohne Einrede, Säumnis: stattgebend, abweisend, offen. -/
theorem erledigung_beispiele :
    erledigung396 ⟨true, false, .ja, .ja, .nein⟩ = .versaeumungsurteilStattgebend ∧
    erledigung396 ⟨true, false, .ja, .nein, .nein⟩ = .klageAbweisenMangelsSchluessigkeit ∧
    erledigung396 ⟨true, false, .ja, .offen, .nein⟩ = .offen ∧
    erledigung396 ⟨true, false, .ja, .ja, .offen⟩ = .offen ∧
    erledigung396 ⟨true, false, .ja, .ja, .ja⟩ = .nichtGeregelt ∧
    erledigung396 ⟨true, false, .nein, .nein, .nein⟩ = .nichtGeregelt ∧
    erledigung396 ⟨true, false, .offen, .ja, .nein⟩ = .offen ∧
    erledigung396 ⟨true, true, .ja, .nein, .nein⟩ = .keinVersaeumungsurteil ∧
    erledigung396 ⟨false, false, .ja, .ja, .nein⟩ = .nichtGeregelt := by decide

/-- Voreinstellung der Wertungen ist `offen`: ein nur mit den Tatsachen gebildeter Fall ist offen, wenn der Antrag da und keine Einrede erhoben ist. -/
theorem voreinstellung_offen : erledigung396 ⟨true, false, .offen, .offen, .offen⟩ = .offen := by decide

/-- Ein Kläger-Antrag nach Ablauf der Frist: Säumnis nach der Frist 25./28. 12. 2026 (Beispiel: Frist, Weihnachten 2026). -/
theorem saeumnis_beispiele :
    beantwortungVersaeumt (.am (tagNr 2026 12 10)) none (tagNr 2026 12 11) = .ja ∧
    beantwortungVersaeumt (.am (tagNr 2026 12 10)) none (tagNr 2026 12 10) = .nein ∧
    beantwortungVersaeumt (.am (tagNr 2026 12 10)) (some (tagNr 2026 12 9)) (tagNr 2026 12 20) = .nein ∧
    beantwortungVersaeumt (.am (tagNr 2026 12 10)) (some (tagNr 2026 12 11)) (tagNr 2026 12 20) = .ja ∧
    beantwortungVersaeumt (.offen (tagNr 2026 12 25) (tagNr 2026 12 28)) none (tagNr 2026 12 26) = .offen := by decide

/-- Wirkungslosigkeit des Parameters: ob § 145 einen Antrag vorschreibt, ändert die Folgen nach § 396 Abs 4 nicht; anders als bei § 145 selbst. -/
theorem eintritt_unabhaengig_vom_antragserfordernis :
    eintrittDerFolgen396 true = eintrittDerFolgen396 false ∧ eintrittDerFolgen396 true = .vonSelbst ∧
    eintrittDerFolgen396 true ≠ AustrianLawLean.ZPO.VersaeumungWiedereinsetzung.eintrittDerFolgen true := by decide

/-- Zuständigkeit: im Fall des § 396 Abs 1 der Einzelrichter und keine Verhandlung; Verzichts- und Anerkenntnisurteil und Fälle außerhalb von Abs 1 beim Senatsvorsitzenden. -/
theorem zustaendigkeit_beispiele :
    zustaendigesOrgan .versaeumungsurteil true = .vorsitzenderAlsEinzelrichter ∧
    zustaendigesOrgan .versaeumungsurteil false = .senatsvorsitzender ∧
    zustaendigesOrgan .verzichtsurteil true = .senatsvorsitzender ∧
    zustaendigesOrgan .anerkenntnisurteil true = .senatsvorsitzender ∧
    verhandlungAnzuberaumen .versaeumungsurteil true = .ausgeschlossen ∧
    verhandlungAnzuberaumen .versaeumungsurteil false = .nichtGeregelt ∧
    verhandlungAnzuberaumen .anerkenntnisurteil true = .nichtGeregelt := by decide

/-- Entscheidungsfrist: Antrag am 17. 12. 2026 eingelangt, acht Tage später ist das rechnerische Ende der Weihnachtsfeiertag (25. 12., Freitag); mit Verschiebung ist es der 28. 12. (Montag):
    das Ende ist offen. Antrag am 1. 12. 2026: das Ende steht fest (9. 12.). Offen ist nur, ob noch rechtzeitig, bis Ende 25. 12. ja, 26.–28. 12. offen, danach nein. -/
theorem entscheidungsfrist_beispiele :
    entscheidungsfristEnde kalender2026 (tagNr 2026 12 17) = .offen (tagNr 2026 12 25) (tagNr 2026 12 28) ∧
    entscheidungsfristEnde kalender2026 (tagNr 2026 12 1) = .am (tagNr 2026 12 9) ∧
    innerhalbDerFrist kalender2026 (tagNr 2026 12 17) (tagNr 2026 12 25) = .ja ∧
    innerhalbDerFrist kalender2026 (tagNr 2026 12 17) (tagNr 2026 12 28) = .offen ∧
    innerhalbDerFrist kalender2026 (tagNr 2026 12 17) (tagNr 2026 12 29) = .nein := by decide

/-- Widerspruchsfrist: Zustellung am 10. 12. 2026 → Ende 24. 12.; Zustellung am 11. 12. → rechnerisch der 25. 12. (Feiertag), verschoben auf Montag 28. 12. (§ 126 Abs 2). Ein am 28. 12. eingebrachter
    Widerspruch ist rechtzeitig, am 29. 12. verspätet. -/
theorem widerspruchsfrist_beispiele :
    widerspruchsfristEnde kalender2026 (tagNr 2026 12 10) = tagNr 2026 12 24 ∧
    widerspruchsfristEnde kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 ∧
    behandlungDesWiderspruchs kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 28) = .vorbereitendeTagsatzungAnberaumen ∧
    behandlungDesWiderspruchs kalender2026 (tagNr 2026 12 11) (tagNr 2026 12 29) = .zurueckweisen ∧
    widerspruchsfristVerlaengerbar = .ausgeschlossen := by decide

/-- Der Widerspruch steht gegen das Versäumungsurteil wegen nicht rechtzeitiger Klagebeantwortung in jeder Lesart zu. -/
theorem widerspruch_gegen_klagebeantwortung (l : Lesart397a) :
    widerspruchZulaessig l .wegenKlagebeantwortung = .besteht := by
  cases l <;> rfl

/-- Zu den anderen Arten des Versäumungsurteils unterscheiden sich die Lesarten: Nach dem Wortlaut nicht geregelt, nach RS0040874 ausgeschlossen, nach RS0111095 beim Urteil gegen den Kläger in der
    ersten Tagsatzung zulässig. -/
theorem lesarten_397a_verschieden :
    widerspruchZulaessig .nurWortlaut .nachRechtzeitigerKlagebeantwortung = .nichtGeregelt ∧
    widerspruchZulaessig .rs0040874 .nachRechtzeitigerKlagebeantwortung = .ausgeschlossen ∧
    widerspruchZulaessig .rs0111095 .nachRechtzeitigerKlagebeantwortung = .ausgeschlossen ∧
    widerspruchZulaessig .nurWortlaut .gegenKlaegerInErsterTagsatzung = .nichtGeregelt ∧
    widerspruchZulaessig .rs0040874 .gegenKlaegerInErsterTagsatzung = .ausgeschlossen ∧
    widerspruchZulaessig .rs0111095 .gegenKlaegerInErsterTagsatzung = .besteht ∧
    widerspruchZulaessig .nurWortlaut .klagestattgebendWegenVorbereitenderTagsatzung = .nichtGeregelt ∧
    widerspruchZulaessig .rs0040874 .klagestattgebendWegenVorbereitenderTagsatzung = .ausgeschlossen ∧
    widerspruchZulaessig .rs0111095 .klagestattgebendWegenVorbereitenderTagsatzung = .ausgeschlossen := by decide

/-- Formgerechter Widerspruch. -/
theorem widerspruch_form_beispiele :
    widerspruchFormgerecht true = .besteht ∧ widerspruchFormgerecht false = .ausgeschlossen := by decide

/-- Der Aufhebungsbeschluss wird nicht zugestellt und ist nur bei zulässigem Widerspruch unanfechtbar; bei unzulässigem Widerspruch anfechtbar (RS0040927). Die Tagsatzung nach § 170 ist unerheblich. -/
theorem aufhebung_beispiele :
    aufhebungsbeschlussAnfechtbar true = .ausgeschlossen ∧ aufhebungsbeschlussAnfechtbar false = .besteht ∧
    aufhebungsbeschlussZustellungNoetig = .ausgeschlossen ∧
    aufhebungDesVersaeumungsurteils true true = .besteht ∧ aufhebungDesVersaeumungsurteils false true = .nichtGeregelt := by decide

/-- Inhalt des Widerspruchs (Abs 2), Form der Zurücknahme (Abs 5) und die beiden Nebenbestimmungen (Abs 1 und Abs 2 Satz 3): Der Inhalt wie bei der Klagebeantwortung (ohne bestimmtes Begehren ausgeschlossen, sonst feststehend oder offen),
    die Zurücknahme nur durch zugestellten Schriftsatz oder Erklärung in der mündlichen Verhandlung. -/
theorem widerspruch_inhalt_und_form_beispiele :
    widerspruchInhalt false true .ja .ja = .ausgeschlossen ∧ widerspruchInhalt true false .offen .offen = .besteht ∧
    widerspruchInhalt true true .ja .ja = .besteht ∧ widerspruchInhalt true true .nein .ja = .ausgeschlossen ∧
    widerspruchInhalt true true .ja .offen = .offen ∧
    widerspruchsruecknahmeForm true true false = .besteht ∧ widerspruchsruecknahmeForm true false false = .ausgeschlossen ∧
    widerspruchsruecknahmeForm false true false = .ausgeschlossen ∧ widerspruchsruecknahmeForm false false true = .besteht ∧
    widerspruchsruecknahmeForm false false false = .ausgeschlossen ∧
    wiedereinsetzungNebenWiderspruch = .besteht ∧ weiteresAnbringenImWiderspruch = .besteht := by decide

/-- Der Parameter „Tagsatzung durchgeführt“ ändert die Aufhebung nicht (§ 397a Abs 3 Satz 3: auch wenn die Tagsatzung nach § 170 nicht durchgeführt wird). Definition ausgesprochen, Beweis `rfl`. -/
theorem aufhebung_unabhaengig_von_tagsatzung (w : Bool) :
    aufhebungDesVersaeumungsurteils w true = aufhebungDesVersaeumungsurteils w false := by
  cases w <;> rfl

/-- Die Kosten des Widerspruchs sind die Summe der durch die Versäumung und der durch die Verhandlung über den Widerspruch verursachten Kosten (Cent). -/
theorem widerspruchskosten_summe :
    widerspruchskosten 1200 3400 = 4600 ∧ widerspruchskosten 0 3400 = 3400 ∧ widerspruchskosten 1200 0 = 1200 := by decide

/-- Der Widerspruch ist nur bis zum Beschluss nach Abs 3 rücknehmbar. -/
theorem ruecknahme_beispiele :
    widerspruchRuecknehmbar false = .besteht ∧ widerspruchRuecknehmbar true = .ausgeschlossen ∧
    kostenDesZulaessigkeitsstreits true = .ausgeschlossen ∧ kostenDesZulaessigkeitsstreits false = .nichtGeregelt := by decide

/-- Neues Vorbringen: ohne Antrag und mit Berücksichtigungswunsch ist es zu übermitteln; ist die Säumnis nicht erkennbar und der Schriftsatz vorher übermittelt, liegt kein Anwendungsfall vor (RS0126664). -/
theorem neues_vorbringen_beispiele :
    neuesVorbringenZuUebermitteln true true true false = .besteht ∧
    neuesVorbringenZuUebermitteln true true false true = .nichtGeregelt ∧
    neuesVorbringenZuUebermitteln true true false false = .besteht ∧
    neuesVorbringenZuUebermitteln false true true false = .nichtGeregelt ∧
    neuesVorbringenZuUebermitteln true false true false = .nichtGeregelt ∧
    zurueckInLageVorSaeumnis true = .besteht ∧ zurueckInLageVorSaeumnis false = .nichtGeregelt ∧
    weitereSaeumnisHindertNicht true true = .besteht ∧ weitereSaeumnisHindertNicht false true = .nichtGeregelt ∧
    weitereSaeumnisHindertNicht true false = .nichtGeregelt := by decide

/-- Die beiden Lesarten zu Abs 2 führen zu verschiedenen Ergebnissen (Spannung zwischen Wortlaut und RS0040957); ohne Voraussetzungen regelt der Absatz nichts. -/
theorem lesarten_398_verschieden :
    ruhenBeiUnterlassenemAntrag .wortlaut true true ≠ ruhenBeiUnterlassenemAntrag .rechtsprechung true true ∧
    ruhenBeiUnterlassenemAntrag .wortlaut true true = .besteht ∧ ruhenBeiUnterlassenemAntrag .rechtsprechung true true = .ausgeschlossen ∧
    ruhenBeiUnterlassenemAntrag .wortlaut false true = .nichtGeregelt ∧ ruhenBeiUnterlassenemAntrag .rechtsprechung true false = .nichtGeregelt := by decide

/-- Nach Einlassung führt das Fernbleiben nicht zum Versäumungsurteil, sondern das Verfahren geht weiter; vor Einlassung ist § 396 Abs 2 anzuwenden. -/
theorem nach_einlassung_kein_versaeumungsurteil :
    fortgangNachEinlassung true true = .besteht ∧ versaeumungsurteilNachEinlassung true true = .ausgeschlossen ∧
    versaeumungsurteilNachEinlassung false true = .nichtGeregelt ∧ fortgangNachEinlassung true false = .nichtGeregelt ∧
    versaeumungsurteilBeiAusbleiben true true false true = .besteht ∧ versaeumungsurteilBeiAusbleiben true true true true = .nichtGeregelt ∧
    versaeumungsurteilBeiAusbleiben false true false true = .nichtGeregelt ∧ versaeumungsurteilBeiAusbleiben true false false true = .nichtGeregelt ∧
    versaeumungsurteilBeiAusbleiben true true false false = .nichtGeregelt ∧
    rubrikVorgelegt true = .besteht ∧ rubrikVorgelegt false = .nichtGeregelt := by decide

/-- Einlassung schließt § 396 Abs 2 aus: wer sich eingelassen hat und ausbleibt, hat nie ein Versäumungsurteil nach Abs 2 gegen sich. Bewiesen ist nur diese Richtung; dass § 399 nur nach Einlassung gilt, steht in der Definition `versaeumungsurteilBeiAusbleiben` und in `nach_einlassung_kein_versaeumungsurteil`, nicht in diesem Satz. -/
theorem einlassung_schliesst_abs2_aus (b a e : Bool) (h : e = true) :
    versaeumungsurteilBeiAusbleiben b a e true = .nichtGeregelt := by
  simp [versaeumungsurteilBeiAusbleiben, h]

/-- Gleichstellung mit dem Ausbleiben nach § 400 und RS0036666: nur wer verhandelt, bleibt außerhalb. -/
theorem gleichstellung_beispiele :
    gleichgestelltDemAusbleiben .wegenBetragensEntfernt = true ∧ gleichgestelltDemAusbleiben .nachAufrufEntfernt = true ∧
    gleichgestelltDemAusbleiben .erschienenAberNichtVerhandelt = true ∧ gleichgestelltDemAusbleiben .nichtErschienen = true ∧
    gleichgestelltDemAusbleiben .verhandelt = false := by decide

end AustrianLawLean.ZPO.Versaeumungsurteil396
