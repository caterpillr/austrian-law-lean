import AustrianLawLean.StPO.VerfahrenBeimVerfall
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.RechtsmittelBerechtigte
import AustrianLawLean.StPO.AbbrechungErmittlungsverfahren

/-!
# Haftungsbeteiligte und selbständiges Verfahren bei Verfall, erweitertem Verfall, Einziehung und Konfiskation (§§ 444 bis 446 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 444 (`NOR40267204`), § 445 (`NOR40181058`), § 445a (`NOR40106020`), § 446 (`NOR40093551`).

Das Modul rechnet, **wann in Abwesenheit des Haftungsbeteiligten verhandelt werden kann und welche Folgen die Verletzung hat** (§ 444 Abs 1), **den Anspruch des Haftungsbeteiligten gegen den Bund binnen dreißig Jahren** (§ 444 Abs 2), **die Pflicht des Anklägers zum selbständigen Antrag, das zuständige Gericht und Organ, die Konfiskation, den Ort bei der Einziehung und die Berufung** (§ 445), **die Entscheidung durch Beschluss und die Anordnung durch die Staatsanwaltschaft** (§ 445a) und **die Entscheidung im Urteil** (§ 446). Brücken: Die Ladung rechnet über `VorbereitungHauptverhandlung.vorbereitungsfristGewahrt` (§ 221 Abs 2, `ordnungsgemaessGeladen`); der Beschluss bei Verfall und Konfiskation ist wie in § 443 ausgeschlossen (`urteil_nicht_beschluss`, `VerfahrenBeimVerfall.beschlussZulaessig`); das Organ beim Schöffengericht stimmt mit RS0117920 überein (`vorsitzender_wie_rs0117920`, `VerfahrenBeimVerfall.neuesVerfahrenFuehrt`); die Berufung rechnet über `RechtsmittelBerechtigte.personBerechtigtZumVorteil` und `RechtsmittelBerechtigte.personBerechtigtZumNachteil` (§ 282, `berufungGegenDasUrteil`); die dreißigjährige Höchstfrist über `Fristende.Regel.ende` und `Fristende.Ende.rechtzeitig`.

Zitate:
* **§ 444 StPO:**
  * § 444 Abs 1: „Die Hauptverhandlung und die Urteilsverkündung können in Abwesenheit des Haftungsbeteiligten (§ 64) vorgenommen werden, wenn dieser ordnungsgemäß zur Hauptverhandlung geladen wurde (§ 221 Abs. 2).“
  * § 444 Abs 2: „Hat ein Haftungsbeteiligter sein Recht nicht vor Rechtskraft der Entscheidung über den Verfall, den erweiterten Verfall oder die Einziehung geltend gemacht, so kann er seine Ansprüche auf den Gegenstand oder Vermögenswert oder dessen Verkaufs- oder Verwertungserlös (§ 408) binnen dreißig Jahren nach der Entscheidung gegen den Bund im Zivilrechtsweg geltend machen.“
* **§ 445 StPO:**
  * § 445 Abs 1: „Liegen hinreichende Gründe für die Annahme vor, daß die Voraussetzungen des Verfalls (§ 20 StGB), des erweiterten Verfalls (§ 20b StGB) oder der Einziehung (§ 26 StGB) gegeben seien, ohne daß darüber in einem Strafverfahren oder in einem auf Unterbringung in einer der in den §§ 21 bis 23 StGB genannten Anstalten gerichteten Verfahren entschieden werden kann, so hat der Ankläger einen selbständigen Antrag auf Erlassung einer solchen vermögensrechtlichen Anordnung zu stellen.“
  * § 445 Abs 2 Satz 1: „Über einen Antrag auf Verfall oder auf erweiterten Verfall hat das Gericht, welches für die Verhandlung und Urteilsfällung wegen jener Tat, die die Anordnung begründen soll, zuständig war oder wäre, mangels einer solchen Zuständigkeit aber das Landesgericht, in dessen Sprengel sich der Vermögenswert oder Gegenstand befindet, in einem selbständigen Verfahren nach öffentlicher mündlicher Verhandlung durch Urteil zu entscheiden.“
  * § 445 Abs 2 Satz 2: „Das Landesgericht entscheidet durch Einzelrichter.“
  * § 445 Abs 2 Satz 3: „Hat ein Schöffen- oder Geschworenengericht über die Tat geurteilt, die die Anordnung begründen soll, oder die Entscheidung vorbehalten (§ 443 Abs. 2), so ist dessen Vorsitzender als Einzelrichter zuständig.“
  * § 445 Abs 2a: „Die vorstehenden Absätze gelten sinngemäß auch für eine Anordnung der Konfiskation (§ 19a StGB), wenn das Verfahren wegen Straftaten, die mit dem Vorsatz der unrechtmäßigen Bereicherung oder der Erlangung eines Vorteils begangen wurden, wegen Krankheit oder Flucht nach § 197 abgebrochen wurde, jedoch auf Grund ausreichend geklärten Sachverhalts nahe liegt, dass im Fall einer Verurteilung eine Konfiskation (§ 19a StGB) ausgesprochen würde und der Angeklagte gemäß §§ 164 oder 165 zum Anklagevorwurf und zu den Voraussetzungen der Anordnung der Konfiskation vernommen wurde.“
  * § 445 Abs 3 Satz 1: „Über einen Antrag auf Einziehung hat das Bezirksgericht des Tatortes, ist dieser aber nicht bekannt oder im Ausland gelegen, das Bezirksgericht, in dessen Sprengel sich der Gegenstand befindet, in einem selbständigen Verfahren nach öffentlicher mündlicher Verhandlung in der Regel (§ 445a) durch Urteil zu entscheiden.“
  * § 445 Abs 3 Satz 2: „Die Bestimmungen über die Hauptverhandlung im Verfahren vor den Bezirksgerichten sowie § 444 sind dem Sinne nach anzuwenden.“
  * § 445 Abs 4: „Das Urteil kann in sinngemäßer Anwendung der §§ 463 bis 468 (§ 489) zugunsten und zum Nachteil des Betroffenen mit Berufung angefochten werden; § 444 Abs. 1 letzter Satz gilt entsprechend.“
* **§ 445a StPO:**
  * § 445a Abs 1 Satz 1: „Über einen Antrag auf Einziehung in einem selbständigen Verfahren kann das Bezirksgericht nach Anhörung des Anklägers und der Haftungsbeteiligten (§ 444) durch Beschluß entscheiden, wenn der Wert des von der Einziehung bedrohten Gegenstandes 1 000 Euro nicht übersteigt oder es sich um einen Gegenstand handelt, dessen Besitz allgemein verboten ist.“
  * § 445a Abs 1 Satz 2: „Sofern der Aufenthaltsort des Haftungsbeteiligten im Ausland liegt oder ohne besonderen Verfahrensaufwand nicht feststellbar ist, kann von dessen Anhörung abgesehen werden.“
  * § 445a Abs 2 Satz 1: „In den Fällen, in denen das Verfahren durch die Staatsanwaltschaft nach den Bestimmungen des 10. oder 11.“
  * § 445a Abs 2 Satz 2: „Hauptstücks, anderen auf sie verweisenden Vorschriften oder gemäß § 35 SMG beendet wird, hat die Staatsanwaltschaft nach Durchführung des in Abs. 1 vorgesehenen Verfahrens die Einziehung anzuordnen und das in § 408 Abs. 2 vorgesehene Verfahren durchzuführen, soweit nicht ein Haftungsbeteiligter die Entscheidung des Gerichts verlangt.“
  * § 445a Abs 2 Satz 3: „§ 444 Abs. 2 gilt sinngemäß.“
* **§ 446 StPO:**
  * § 446: „Ergeben sich die Voraussetzungen für das selbständige Verfahren erst in der Hauptverhandlung, so kann die Entscheidung auch in einem Urteil ergehen, in dem der Angeklagte freigesprochen oder der Antrag auf Anstaltsunterbringung abgewiesen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 444: 29 (gelesen: 10), § 445: 8, § 445a: 1, § 446: 1. **Die weiteren Treffer sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* § 444, OGH **RS0049890** (`ECLI:AT:OGH0002:1986:RS0049890`, 1Ob3/86; 12Os85/24b (12Os135/24f); 2024-11-19): »Wenn das Strafgericht auch nur im Rechtsmittelverfahren gegen ein Einziehungserkenntnis die Beteiligung des Eigentümers am Einziehungsverfahren gemäß § 444 Abs 1 StPO ablehnte, kommt § 444 Abs 2 StPO zum Tragen. Der auf Herausgabe der eingezogenen Gegenstände klagende Eigentümer macht damit einen von der StPO ausdrücklich eingeräumten Eigentumsanspruch geltend, für dessen Verfolgung ein Amtshaftungsverfahren nicht vorgesehen ist.« Gerechnet in `anspruchGegenDenBund` (Abs 2 kommt auch zum Tragen, wenn die Beteiligung auch nur im Rechtsmittelverfahren abgelehnt wurde).
* § 444, OGH **RS0072206** (`ECLI:AT:OGH0002:1979:RS0072206`, 11Os97/79; 14Os62/89 (14Os63/89); 12Os85/24b (12Os135/24f); 2024-11-19): »Verfallsbeteiligter zur Stellung eines Wiedereinsetzungsantrages legitimiert. Wiedereinsetzungsbegehren kann jedoch nicht auf bloße Nichtbeteiligung am Verfahren gestützt werden.« Gerechnet in `wiedereinsetzungDesHaftungsbeteiligten` (der Verfallsbeteiligte ist zum Wiedereinsetzungsantrag legitimiert, das Begehren kann nicht auf bloße Nichtbeteiligung gestützt werden).
* § 444, OGH **RS0088115** (`ECLI:AT:OGH0002:1992:RS0088115`, 14Os63/92; 13Os204/94; 11Os36/00 (11Os37/00); 15Os128/02; 15Os155/02; 12Os7/07g; 12Os41/08h; 14Os32/10b; 15Os76/12h (15Os77/12f); 12Os46/13a; 12Os55/17f; 13Os58/17d; 11Os132/18y; 12Os32/19a; 13Os23/20m; 12Os93/20y; 12Os3/21i; 15Os61/21s; 13Os139/21x; 14Os14/22y; 14Os28/22g; 12Os17/22z; 15Os142/21b; 14Os31/23z; 15Os146/23v; 13Os86/24g; 11Os105/24m; 13Os112/24f; 14Os72/24f; 11Os130/25i; 15Os103/26z; 2026-10-19): »Ein Suchtgift betreffendes Einziehungserkenntnis bleibt von der Aufhebung des ihm zugrunde liegenden Schuldspruchs unberührt, weil Suchtgift jedenfalls (siehe §§ 13 Abs 1, 16 Abs 3 SGG) einzuziehen ist.« Gerechnet in `einziehungBleibtUnberuehrt` (ein Suchtgift betreffendes Einziehungserkenntnis bleibt von der Aufhebung des Schuldspruchs unberührt).
* § 444, OGH **RS0088216** (`ECLI:AT:OGH0002:1987:RS0088216`, 12Os174/86; 13Os40/94; 15Os115/17a; 2017-10-24): »Der Angeklagte ist zur Bekämpfung eines Verfallsausspruchs nach § 13 Abs 3 SGG mit dem Vorbringen, das Fahrzeug stehe nicht in einem Eigentum, sondern gehöre einem (unbeteiligten) Dritten, nicht legitimiert, sondern ausschließlich der Verfallsbeteiligte (§ 444 Abs 1 und 2 StPO).« Gerechnet in `bekaempfungWegenFremdeigentums` (zur Bekämpfung des Verfalls wegen Fremdeigentums ist ausschließlich der Verfallsbeteiligte legitimiert).
* § 444, OGH **RS0131304** (`ECLI:AT:OGH0002:2017:RS0131304`, 11Os149/16w; 12Os85/24b (12Os135/24f); 2024-11-19): »§ 427 StPO gilt nicht für Haftungsbeteiligte.« Gerechnet in `paragraph427Gilt` (§ 427 gilt nicht für Haftungsbeteiligte, ausgeschlossen).
* § 444, OGH **RS0131305** (`ECLI:AT:OGH0002:2017:RS0131305`, 11Os149/16w; 14Os111/20k; 2021-02-18): »Nicht die Missachtung der Vorschrift des § 444 Abs 1 StPO, sondern der Verstoß gegen § 221 Abs 2 StPO steht unter Nichtigkeitssanktion.« Gerechnet in `unterNichtigkeitssanktion` (unter Nichtigkeitssanktion steht der Verstoß gegen § 221 Abs 2, nicht die Missachtung des § 444 Abs 1).
* § 444, OGH **RS0135262** (`ECLI:AT:OGH0002:2024:RS0135262`, 12Os85/24b (12Os135/24f); 2024-11-19): »Wird die Hauptverhandlung und die Urteilsverkündung in Abwesenheit des nicht ordnungsgemäß geladenen Haftungsbeteiligten vorgenommen, wird infolge der dadurch bewirkten Verletzung des § 444 Abs 1 iVm § 221 Abs 2 StPO der Nichtigkeitsgrund nach § 281 Abs 1 Z 3 (iVm Z 11) StPO verwirklicht.« Gerechnet in `nichtigkeitWegenAbwesenheit` (die Verhandlung in Abwesenheit des nicht ordnungsgemäß geladenen Haftungsbeteiligten verwirklicht den Nichtigkeitsgrund nach Z 3, mit Z 11).
* § 444, OGH **RS0135333** (`ECLI:AT:OGH0002:2025:RS0135333`, 3Ob222/24d; 5Ob157/25m; 2026-06-16): »Auch ein bereicherungsrechtlicher Rückforderungsanspruch des Opfers einer Straftat gegen den Inhaber eines Kontos, dessen Guthaben für verfallen erklärt wurde, ist ein "Anspruch auf den Gegenstand".« Gerechnet in `istAnspruchAufDenGegenstand` (auch der bereicherungsrechtliche Rückforderungsanspruch des Opfers gegen den Kontoinhaber ist ein Anspruch auf den Gegenstand).
* § 445, OGH **RS0085897** (`ECLI:AT:OGH0002:1978:RS0085897`, 10Os6/78; 11Os134/78; 12Os16/81; 13Os159/81; 1982-12-16): »Das selbständige Einziehungserkenntnis kann außer vom Ankläger auch vom Betroffenen (und den nach § 282 StPO ihm nahestehenden Personen) angefochten werden, nicht aber von einem Beschuldigten gegen den das Verfahren (gemäß § 412 StPO) eingestellt wurde und der nicht Betroffener ist.« Gerechnet in `berufungGegenDasUrteil` (das selbständige Einziehungserkenntnis kann vom Ankläger, vom Betroffenen und den nach § 282 nahestehenden Personen angefochten werden, nicht von einem eingestellten Nichtbetroffenen).
* § 445, OGH **RS0090501** (`ECLI:AT:OGH0002:1976:RS0090501`, 13Os65/76; 13Os171/76; 11Os107/79; 11Os134/80; 10Os6/81; 13Os108/82; 15Os166/93; 17Os23/13f; 15Os155/18k; 15Os159/18y; 11Os60/23t; 12Os92/24g; 2024-11-19): »Auch bei der gemäß § 26 Abs 3 StGB im selbständigen (objektiven) Verfahren durchzuführenden Einziehung müssen die Voraussetzungen des § 26 Abs 1 StGB, somit eine konkrete mit Strafe bedrohte, - nicht allerdings auch eine in concreto strafbare Handlung - vorliegen.« Gerechnet in `antragspflicht` (bei der selbständigen Einziehung muss eine konkrete mit Strafe bedrohte Handlung vorliegen, notwendige Bedingung, nicht auch eine in concreto strafbare).
* § 445, OGH **RS0117920** (`ECLI:AT:OGH0002:2003:RS0117920`, 15Os72/03; 15Os55/15z; 15Os155/15f; 15Os146/17k; 14Os54/18z; 13Os96/18v; 14Os117/18i; 11Os22/19y; 11Os65/19x; 12Os142/20d; 14Os1/21k; 12Os103/21w; 15Os117/22b; 15Os5/23h; 12Os39/24p; 13Os7/25s; 15Os102/25a; 15Os105/25t; 13Os118/25i (13Os119/25m); 11Os11/26s; 15Os31/26m; 11Os52/26w; 15Os33/26f; 14Os69/26t; 13Os46/26b; 2026-09-23): »Wird das Urteil im Ausspruch über das Unterbleiben der Abschöpfung der Bereicherung aufgehoben und die Sache lediglich insoweit zu neuer Verhandlung und Entscheidung an das Erstgericht verwiesen, so ist dieses Verfahren in sinngemäßer Anwendung der §§ 443 Abs 2, 445 Abs 2 StPO unter Beachtung des § 68 Abs 2 StPO von dem als Einzelrichter zuständigen Vorsitzenden des Schöffengerichtes zu führen.« Gerechnet in `entscheidendesOrgan` (das Verfahren nach Aufhebung im Ausspruch über die Abschöpfung führt der Vorsitzende des Schöffengerichts als Einzelrichter, Brücke `vorsitzender_wie_rs0117920`).
* § 445, OGH **RS0126294** (`ECLI:AT:OGH0002:2010:RS0126294`, 11Os99/10h; 2010-10-19): »Die Ergreifung von Zwangsmaßnahmen durch Privatankläger ist nach § 71 Abs 1 zweiter Satz StPO auf bekannte Angeklagte oder Betroffene beschränkt. Eine teleologische Reduktion des § 71 StPO in Richtung der Ermöglichung eines selbständigen Antrags des Privatanklägers auf Erlassung vermögensrechtlicher Anordnungen nach § 445 StPO auch bei vorerst unbekannten Betroffenen scheidet mangels erkennbar planwidrig überschießenden Regelungsgehalts aus.« Gerechnet in `selbstaendigerAntragDesPrivatanklaegers` (der Privatankläger kann bei unbekannten Betroffenen keinen selbständigen Antrag stellen).
* § 445, OGH **RS0131448** (`ECLI:AT:OGH0002:2017:RS0131448`, 15Os43/17p; 13Os134/21m; 15Os9/26a (15Os12/26t); 2026-03-25): »Über Konfiskation und Verfall ist im Urteil (§ 260 Abs 1 Z 3 StPO), nicht aber in Beschlussform zu entscheiden.« Gerechnet in `entscheidungDurchUrteil` und `urteil_nicht_beschluss` (über Konfiskation und Verfall ist im Urteil, nicht im Beschluss zu entscheiden, Brücke zu `VerfahrenBeimVerfall.beschlussZulaessig`).
* § 445a, OGH **RS0143806** (`ECLI:AT:OGH0002:2026:RS0143806`, 12Os58/26k (12Os59/26g); 2026-07-01): »Die gerichtliche Befugnis zum Ausspruch der Einziehung eines bestimmten Gegenstands nach § 3n VerbotsG im Verfahren gemäß § 445a Abs 1 StPO setzt in formeller Hinsicht einen in diese Richtung zielenden Antrag des Anklägers voraus. Dieser hat insbesondere den Prozessgegenstand zu determinieren, maW jene Gegenstände zu bezeichnen, die von der Maßnahme nach § 3n Abs 1 VerbotsG betroffen sein sollen.« Gerechnet in `beschlussStattUrteil` (die Einziehung nach § 3n VerbotsG im Verfahren nach § 445a setzt einen Antrag des Anklägers voraus, der die Gegenstände bezeichnet).
* § 446, OGH **RS0066627** (`ECLI:AT:OGH0002:1977:RS0066627`, 9Os74/77 (9Os75/77); 9Os11/81; 12Os93/86; 13Os18/87; 14Os91/87; 14Os84/88; 1988-06-08): »Das gemäß § 446 StPO im freisprechenden Urteil ergangene selbständige Einziehungserkenntnis hat (in sinngemäßer Anwendung des § 260 Abs 1 Z 5 StPO) eine Entscheidung über die Kosten des Einziehungsverfahrens zu enthalten, die analog zu der im § 389 StPO für Kosten des Strafverfahrens aufgestellten Regeln dem Einziehungsbetroffenen aufzuerlegen sind; dies gilt auch für die Einziehung gemäß § 46 WeinG.« Gerechnet in `kostenentscheidungImEinziehungserkenntnis` und `kostenDemEinziehungsbetroffenenAuferlegen` (das Einziehungserkenntnis im freisprechenden Urteil enthält eine Kostenentscheidung zu Lasten des Einziehungsbetroffenen).

Gelesen und nicht übernommen:
* **§ 444:** RS0128305 (zum Eigentumserwerb des Bundes mit der Rechtskraft des Verfallserkenntnisses: gerechnet in `VollstreckungVermoegensanordnung.eigentumserwerbDesBundes`); RS0130964 (zum Verfallsersatz gegen Haftungsbeteiligte: gerechnet in `HaftungsbeteiligteVertreter.verfallsersatzBedroht`).
* **§ 445:** RS0107056 (zur Zuständigkeit nach § 41 Abs 2 MedG: nicht Gegenstand); RS0097476 (zur Bestellung eines Verteidigers im selbständigen Verfallsverfahren nach § 41 Abs 2 in früherer Fassung: Rechtssatz zu früherer Fassung); RS0101619 (zur rechtskräftigen Strafverfügung ohne Einziehungsausspruch: die Strafverfügung in der heutigen Fassung ist nicht geprüft).

## Spannungen

**§ 445 Abs 4 („§ 444 Abs 1 letzter Satz“):** § 444 Abs 1 hat nur einen Satz; der Verweis meint nach dem Sinn die Verhandlung in Abwesenheit des Haftungsbeteiligten bei ordnungsgemäßer Ladung. Das Modell rechnet ihn für die Berufungsverhandlung wie für die Hauptverhandlung (`abwesenheitsverhandlung`, ohne eigenen Parameter für die Art der Verhandlung).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nach der Entscheidung‘ (§ 444 Abs 2):** Die Frist von dreißig Jahren beginnt mit dem Tag der Entscheidung (Lesart); das Ende ist eine Höchstfrist: ob es an einem freien Tag auf den nächsten Werktag rückt, hängt von der Regel ab, die der Aufrufer wählt (Eingabe, `anspruchGegenDenBund`): der Text nennt keine, und der Zivilrechtsweg folgt nicht dem AVG.
* **‚ordnungsgemäß geladen (§ 221 Abs 2)‘:** Das Modell rechnet die Zustellung der Ladung und die Vorbereitungsfrist (Lesart).
* **‚das Landesgericht entscheidet durch Einzelrichter‘ (§ 445 Abs 2 Satz 2):** gemeint ist das Landesgericht, das nach Satz 1 mangels Zuständigkeit des Tatgerichts zuständig ist (Lesart); Satz 3 bestimmt den Vorsitzenden des Schöffen- oder Geschworenengerichts als Einzelrichter, wenn dieses über die Tat geurteilt oder die Entscheidung vorbehalten hat.
* **‚in der Regel (§ 445a)‘ (Abs 3 Satz 1):** Die Regel ist das Urteil; der Beschluss ist die Ausnahme nach § 445a Abs 1.
* **Wert von 1 000 Euro (§ 445a Abs 1):** 100 000 Cent; ‚nicht übersteigt‘ heißt bis einschließlich dieser Grenze.
* **‚soweit nicht ein Haftungsbeteiligter die Entscheidung des Gerichts verlangt‘ (§ 445a Abs 2):** Wertung; verlangt er sie, ordnet die Staatsanwaltschaft nicht an.

## Befunde

* **Abwesenheit des Haftungsbeteiligten (`haftungsbeteiligter_444_beispiele`):** Verhandlung in Abwesenheit bei ordnungsgemäßer Ladung; Nichtigkeit bei nicht ordnungsgemäßer Ladung; § 427 gilt nicht für Haftungsbeteiligte.
* **Anspruch gegen den Bund (`haftungsbeteiligter_444_beispiele`:** binnen dreißig Jahren, die Regel der Verschiebung ist Eingabe (Beispiele mit Ende auf einem Samstag); bei Anordnung durch die Staatsanwaltschaft gilt dasselbe sinngemäß (ohne eigenen Parameter).
* **Selbständiges Verfahren (`selbstaendiges_445_beispiele`, `vorsitzender_wie_rs0117920`, `urteil_nicht_beschluss`):** Antragspflicht; Gericht der Tat oder Landesgericht des Gegenstands; Einzelrichter oder Vorsitzender; Konfiskation bei Abbruch wegen Krankheit oder Flucht; Berufung des Betroffenen.
* **Beschluss und Anordnung (`beschluss_445a_beispiele`):** Beschluss nur nach Anhörung und bis 1 000 Euro oder bei allgemein verbotenem Besitz; Anordnung der Staatsanwaltschaft nach Durchführung des Verfahrens.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur offen). Beträge sind in Cent (`wertgrenzeInCent`).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 113 Mutanten, 108 gültig, 104 getötet, 4 überlebt, 5 ungültig. Alle vier Überlebenden sind gleichwertig: die Operanden von `Wertung.und` vertauscht in `ordnungsgemaessGeladen`, `nichtigkeitWegenAbwesenheit` und `antragspflicht`, und die beiden Eingaben von `vonAnhoerungAbsehen` in `beschlussStattUrteil` vertauscht (die Funktion ist in beiden symmetrisch). Ein Satz ohne brechenden Mutanten: `urteil_nicht_beschluss` (Brücke auf `VerfahrenBeimVerfall.beschlussZulaessig`; die Definition steht im anderen Modul, ein Mutant in diesem Modul ist nicht möglich; dort nicht von Hand gebrochen). Für vier Definitionen hat das Werkzeug keinen gültigen Mutanten (`abwesenheitsverhandlung`, `paragraph427Gilt`, `istAnspruchAufDenGegenstand`, `bekaempfungWegenFremdeigentums`); je ein Mutant von Hand wurde getötet. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-17.md`).

Nach dem Fix der Review-Befunde (21. Dezember 2026, gezielter Lauf von `anspruchGegenDenBund`, `entscheidungDurchUrteil`, `kostenentscheidungImEinziehungserkenntnis` und `kostenDemEinziehungsbetroffenenAuferlegen`, `-j 2`): 11 Mutanten, 11 gültig, 11 getötet, 0 überlebt. Für `entscheidungDurchUrteil` bildet das Werkzeug keinen gültigen Mutanten; zwei Mutanten von Hand (Konfiskation nicht geregelt, die Einziehung mit Ergebnis) wurden getötet.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: der Inhalt der Anordnungen selbst (siehe `StGB.VerfallEinziehung`), das Verfahren nach § 408 Abs 2 (Modul `VollstreckungVermoegensanordnung`) und die Bestimmungen über die Hauptverhandlung vor dem Bezirksgericht, auf die § 445 Abs 3 Satz 2 verweist (Modul `HauptverfahrenBezirksgericht`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 444 StPO, § 445 StPO, § 445a StPO, § 446 StPO, § 443 StPO, § 221 Abs 2 StPO, § 282 StPO, OGH RS0135262, RS0131305, RS0117920, RS0131448, RS0085897, RS0143806 | `haftungsbeteiligter_444_beispiele`, `selbstaendiges_445_beispiele`, `vorsitzender_wie_rs0117920`, `urteil_nicht_beschluss`, `beschluss_445a_beispiele`

namespace AustrianLawLean.StPO.SelbstaendigesVermoegensverfahren

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AbbrechungErmittlungsverfahren (Grund)
open AustrianLawLean.StPO.RechtsmittelBerechtigte (Rechtsmittelwerber personBerechtigtZumVorteil personBerechtigtZumNachteil)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VerfahrenBeimVerfall (Anordnung)
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Zaehlung vorbereitungsfristGewahrt)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 444: Der Haftungsbeteiligte -/

/-- § 444 Abs 1: Die Hauptverhandlung und die Urteilsverkündung können in Abwesenheit des Haftungsbeteiligten vorgenommen werden, wenn dieser ordnungsgemäß zur Hauptverhandlung geladen wurde (§ 221 Abs 2). „Können“ ist eine Ermächtigung mit einer hinreichenden Bedingung: Ist er ordnungsgemäß geladen, ist die Verhandlung in seiner Abwesenheit zulässig (`besteht`); sonst sagt § 444 Abs 1 nichts (RS0131305: der Verstoß ist nach § 221 Abs 2 zu beurteilen, `nichtGeregelt`). Nach § 445 Abs 4 gilt das entsprechend für die Berufungsverhandlung; die Rechnung ist dieselbe, ein eigener Parameter für die Art der Verhandlung entfällt.
    * @key p444/abs1
    * @key p445/abs4 -/
def abwesenheitsverhandlung (ordnungsgemaessGeladen : Wertung) : Ausgang :=
  vonWertungHinreichend ordnungsgemaessGeladen

/-- Ob der Haftungsbeteiligte ordnungsgemäß geladen wurde (§ 221 Abs 2): Die Ladung ist zugestellt, und die Vorbereitungsfrist von acht Tagen (im Fall des § 221 Abs 4 von 14 Tagen) bleibt (`VorbereitungHauptverhandlung.vorbereitungsfristGewahrt`). Beides sind Voraussetzungen; ein Nein bei einer von ihnen schlägt ein Ja bei der anderen. Das ist eine Lesart: § 444 Abs 1 verweist auf § 221 Abs 2 im Ganzen, das Modell rechnet daraus die Frist und die Zustellung. -/
def ordnungsgemaessGeladen (k : Fristkalender) (z : Zaehlung) (fallDesAbs4 ladungZugestellt : Bool) (zustellung verhandlung : Tag) : Wertung :=
  Wertung.und (Wertung.ofBool ladungZugestellt) (vorbereitungsfristGewahrt k z fallDesAbs4 zustellung verhandlung)

/-- Beispiele zur ordnungsgemäßen Ladung (Zustellung Montag, 7. Dezember 2026; acht Tage enden Dienstag, 15. Dezember, im Fall des Abs 4 vierzehn Tage Montag, 21. Dezember): Zustellung und Frist zusammen genügen, eines allein nicht; die Frist ist vom Fall des § 221 Abs 4 abhängig; fällt das Ende auf einen Sonntag (Zustellung 19. Dezember, Ende 27. Dezember, verschoben auf Montag, 28. Dezember), bleibt es für den 28. Dezember offen. -/
theorem ladung_444_beispiele :
    ordnungsgemaessGeladen (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende false true
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 17) = .ja ∧
    ordnungsgemaessGeladen (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende false false
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 17) = .nein ∧
    ordnungsgemaessGeladen (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende false true
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 15) = .nein ∧
    ordnungsgemaessGeladen (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende true true
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 17) = .nein ∧
    ordnungsgemaessGeladen (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende true true
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 7) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 22) = .ja ∧
    ordnungsgemaessGeladen (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .verhandlungNachFristende false true
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 19) (AustrianLawLean.AVG.Fristen.tagNr 2026 12 28) = .offen := by
  decide +kernel

/-- Rechtsprechung (RS0135262, RS0131305) zu § 444 Abs 1: Wird die Hauptverhandlung und die Urteilsverkündung in Abwesenheit des nicht ordnungsgemäß geladenen Haftungsbeteiligten vorgenommen, wird der Nichtigkeitsgrund nach § 281 Abs 1 Z 3 (in Verbindung mit Z 11) verwirklicht (`besteht`). Die Sanktion der Nichtigkeit knüpft an den Verstoß gegen § 221 Abs 2, nicht an die Missachtung des § 444 Abs 1 an (RS0131305: dieser ist ausgeschlossen, jener `besteht`).
    * Rechtsprechung zu § 444. -/
def nichtigkeitWegenAbwesenheit (inAbwesenheitVerhandelt : Bool) (ordnungsgemaessGeladen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool inAbwesenheitVerhandelt) (Wertung.nicht ordnungsgemaessGeladen))

/-- Rechtsprechung (RS0131305) zu § 444 Abs 1: Nicht die Missachtung der Vorschrift des § 444 Abs 1, sondern der Verstoß gegen § 221 Abs 2 steht unter Nichtigkeitssanktion: § 444 Abs 1 ist ausgeschlossen, § 221 Abs 2 `besteht`, andere Vorschriften sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 444. -/
def unterNichtigkeitssanktion (paragraph absatz : Nat) : Ausgang :=
  if paragraph = 444 && absatz = 1 then .ausgeschlossen
  else if paragraph = 221 && absatz = 2 then .besteht
  else .nichtGeregelt

/-- Rechtsprechung (RS0131304) zu § 444: § 427 (das Verfahren gegen Abwesende) gilt nicht für Haftungsbeteiligte (ausgeschlossen); für andere Beteiligte sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 444. -/
def paragraph427Gilt (r : AustrianLawLean.StPO.VorbereitungHauptverhandlung.Rolle) : Ausgang :=
  match r with
  | .haftungsbeteiligter => .ausgeschlossen
  | _ => .nichtGeregelt

/-- Die Art des Anspruchs, den der Haftungsbeteiligte nach § 444 Abs 2 geltend macht. -/
inductive Anspruchsart where
  /-- Ein Eigentums- oder anderer Anspruch auf den Gegenstand oder Vermögenswert. -/
  | anspruchAufDenGegenstand
  /-- Der bereicherungsrechtliche Rückforderungsanspruch des Opfers gegen den Inhaber eines Kontos, dessen Guthaben für verfallen erklärt wurde. -/
  | rueckforderungDesOpfersGegenKontoinhaber
  /-- Ein anderer Anspruch. -/
  | anderer
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0135333) zu § 444 Abs 2: Auch ein bereicherungsrechtlicher Rückforderungsanspruch des Opfers einer Straftat gegen den Inhaber eines Kontos, dessen Guthaben für verfallen erklärt wurde, ist ein „Anspruch auf den Gegenstand“ (`besteht`); für andere Ansprüche sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 444. -/
def istAnspruchAufDenGegenstand (a : Anspruchsart) : Ausgang :=
  match a with
  | .anspruchAufDenGegenstand | .rueckforderungDesOpfersGegenKontoinhaber => .besteht
  | .anderer => .nichtGeregelt

/-- § 444 Abs 2 und § 445a Abs 2 Satz 3: Hat ein Haftungsbeteiligter sein Recht nicht vor Rechtskraft der Entscheidung über den Verfall, den erweiterten Verfall oder die Einziehung geltend gemacht, kann er seine Ansprüche auf den Gegenstand oder Vermögenswert oder dessen Verkaufs- oder Verwertungserlös (§ 408) binnen dreißig Jahren nach der Entscheidung gegen den Bund im Zivilrechtsweg geltend machen. Mit RS0049890 kommt Abs 2 auch zum Tragen, wenn das Strafgericht die Beteiligung des Eigentümers am Einziehungsverfahren auch nur im Rechtsmittelverfahren abgelehnt hat. Der Anspruch besteht (`besteht`), wenn das Recht nicht (oder nicht rechtzeitig) geltend gemacht wurde oder die Beteiligung abgelehnt wurde, und die Klage innerhalb der dreißig Jahre eingebracht wird. Die Frist beginnt mit dem Tag der Entscheidung (Lesart). Der Rahmen der Verschiebung des Endes ist Eingabe: Der Text nennt für diese Höchstfrist keine Regel, und der Zivilrechtsweg folgt nicht dem Verwaltungsverfahren; der Aufrufer wählt die Regel (etwa die zivilrechtliche Regel oder keine Verschiebung). Das Ende rechnet `Fristende.Regel.ende` im Fristkalender (ein Ende, das von der Notifikation des Karfreitags abhängt, ist offen). Auf der Staatsanwaltschaft beruhende Anordnungen (§ 445a Abs 2 Satz 3) gelten sinngemäß gleich.
    * @key p444/abs2
    * @key p445a/abs2/satz3 -/
def anspruchGegenDenBund (r : Regel) (k : Fristkalender) (rechtNichtVorRechtskraftGeltendGemacht beteiligungAbgelehnt : Bool) (entscheidung klagstag : Datum) : Ausgang :=
  let voraussetzung := rechtNichtVorRechtskraftGeltendGemacht || beteiligungAbgelehnt
  let rechtzeitig := (r.ende k (entscheidung.plusJahre 30).toTag).rechtzeitig klagstag.toTag
  if !voraussetzung then .nichtGeregelt else vonWertungHinreichend rechtzeitig

/-- Rechtsprechung (RS0088216) zu § 444: Der Angeklagte ist zur Bekämpfung eines Verfallsausspruchs mit dem Vorbringen, das Fahrzeug stehe nicht in seinem Eigentum, sondern gehöre einem unbeteiligten Dritten, nicht legitimiert, sondern ausschließlich der Verfallsbeteiligte (§ 444 Abs 1 und 2): Der Verfallsbeteiligte ist legitimiert (`besteht`), der Angeklagte nicht (ausgeschlossen).
    * Rechtsprechung zu § 444. -/
def bekaempfungWegenFremdeigentums (b : AustrianLawLean.StPO.VerfahrenBeimVerfall.Berechtigter) : Ausgang :=
  match b with
  | .haftungsbeteiligter => .besteht
  | .verurteilter => .ausgeschlossen
  | .staatsanwaltschaft | .andere => .nichtGeregelt

/-- Rechtsprechung (RS0072206) zu § 444: Der Verfallsbeteiligte ist zur Stellung eines Wiedereinsetzungsantrags legitimiert (`besteht`), das Begehren kann aber nicht auf bloße Nichtbeteiligung am Verfahren gestützt werden (ausgeschlossen).
    * Rechtsprechung zu § 444. -/
def wiedereinsetzungDesHaftungsbeteiligten (haftungsbeteiligter gestuetztAufBlosseNichtbeteiligung : Bool) : Ausgang :=
  if gestuetztAufBlosseNichtbeteiligung then .ausgeschlossen else if haftungsbeteiligter then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0088115) zu § 444: Ein Suchtgift betreffendes Einziehungserkenntnis bleibt von der Aufhebung des ihm zugrunde liegenden Schuldspruchs unberührt (`besteht`), weil Suchtgift jedenfalls einzuziehen ist; bei anderen Gegenständen sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 444. -/
def einziehungBleibtUnberuehrt (betrifftSuchtgift schuldspruchAufgehoben : Bool) : Ausgang :=
  if betrifftSuchtgift && schuldspruchAufgehoben then .besteht else .nichtGeregelt

/-- Beispiele zu § 444: Die Abwesenheitsverhandlung, die Nichtigkeit, die Sanktion, § 427, die Ansprüche, die Rechtssätze; der Anspruch gegen den Bund binnen 30 Jahren (Entscheidung am 1. Juni 2026: bei Klage am 1. Juni 2056, dem rechnerischen Ende, besteht der Anspruch; zwei Tage später nicht mehr); fällt das Ende auf Samstag, den 3. Juni 2056 (Entscheidung am 3. Juni 2026), hängt die Verschiebung von der gewählten Regel ab: Nach der zivilrechtlichen Regel (Samstag frei) ist der Montag, 5. Juni noch rechtzeitig, ohne Verschiebung schon der 4. Juni nicht mehr. -/
theorem haftungsbeteiligter_444_beispiele :
    abwesenheitsverhandlung .ja = .besteht ∧ abwesenheitsverhandlung .nein = .nichtGeregelt ∧ abwesenheitsverhandlung .offen = .offen ∧
    nichtigkeitWegenAbwesenheit true .nein = .besteht ∧ nichtigkeitWegenAbwesenheit true .ja = .nichtGeregelt ∧
    nichtigkeitWegenAbwesenheit false .nein = .nichtGeregelt ∧ nichtigkeitWegenAbwesenheit true .offen = .offen ∧
    unterNichtigkeitssanktion 444 1 = .ausgeschlossen ∧ unterNichtigkeitssanktion 221 2 = .besteht ∧ unterNichtigkeitssanktion 221 1 = .nichtGeregelt ∧
    paragraph427Gilt .haftungsbeteiligter = .ausgeschlossen ∧ paragraph427Gilt .angeklagter = .nichtGeregelt ∧
    istAnspruchAufDenGegenstand .anspruchAufDenGegenstand = .besteht ∧ istAnspruchAufDenGegenstand .rueckforderungDesOpfersGegenKontoinhaber = .besteht ∧
    istAnspruchAufDenGegenstand .anderer = .nichtGeregelt ∧
    anspruchGegenDenBund .art5 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) true false ⟨2026, 6, 1⟩ ⟨2056, 6, 1⟩ = .besteht ∧
    anspruchGegenDenBund .art5 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) false true ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ = .besteht ∧
    anspruchGegenDenBund .art5 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) true false ⟨2026, 6, 1⟩ ⟨2056, 6, 3⟩ = .nichtGeregelt ∧
    anspruchGegenDenBund .art5 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) false false ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ = .nichtGeregelt ∧
    anspruchGegenDenBund .art5 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) true false ⟨2026, 6, 3⟩ ⟨2056, 6, 5⟩ = .besteht ∧
    anspruchGegenDenBund .art5 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) true false ⟨2026, 6, 3⟩ ⟨2056, 6, 6⟩ = .nichtGeregelt ∧
    anspruchGegenDenBund .keine (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) true false ⟨2026, 6, 3⟩ ⟨2056, 6, 3⟩ = .besteht ∧
    anspruchGegenDenBund .keine (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) true false ⟨2026, 6, 3⟩ ⟨2056, 6, 4⟩ = .nichtGeregelt ∧
    bekaempfungWegenFremdeigentums .haftungsbeteiligter = .besteht ∧ bekaempfungWegenFremdeigentums .verurteilter = .ausgeschlossen ∧
    bekaempfungWegenFremdeigentums .andere = .nichtGeregelt ∧
    wiedereinsetzungDesHaftungsbeteiligten true false = .besteht ∧ wiedereinsetzungDesHaftungsbeteiligten true true = .ausgeschlossen ∧
    wiedereinsetzungDesHaftungsbeteiligten false false = .nichtGeregelt ∧
    einziehungBleibtUnberuehrt true true = .besteht ∧ einziehungBleibtUnberuehrt false true = .nichtGeregelt := by decide

/-! ## § 445: Das selbständige Verfahren -/

/-- § 445 Abs 1: Liegen hinreichende Gründe für die Annahme vor, dass die Voraussetzungen des Verfalls, des erweiterten Verfalls oder der Einziehung gegeben seien, ohne dass darüber in einem Strafverfahren oder in einem auf Unterbringung gerichteten Verfahren entschieden werden kann, hat der Ankläger einen selbständigen Antrag zu stellen (`besteht`). Beides sind Wertungen (Eingaben). Mit RS0090501 müssen bei der Einziehung die Voraussetzungen des § 26 Abs 1 StGB vorliegen, also eine konkrete mit Strafe bedrohte Handlung (nicht auch eine in concreto strafbare): Fehlt sie, ist der Antrag ausgeschlossen (`nein`).
    * @key p445/abs1 -/
def antragspflicht (hinreichendeGruende entscheidungImStrafverfahrenMoeglich konkreteMitStrafeBedrohteHandlung : Wertung) : Ausgang :=
  let pflicht := vonWertungHinreichend (Wertung.und hinreichendeGruende (Wertung.nicht entscheidungImStrafverfahrenMoeglich))
  match vonWertungNotwendig konkreteMitStrafeBedrohteHandlung with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen
  | _ => pflicht

/-- Rechtsprechung (RS0126294) zu § 445 Abs 1: Die Ergreifung von Zwangsmaßnahmen durch den Privatankläger ist auf bekannte Angeklagte oder Betroffene beschränkt; ein selbständiger Antrag des Privatanklägers auf Erlassung vermögensrechtlicher Anordnungen auch bei vorerst unbekannten Betroffenen scheidet aus (ausgeschlossen). Bei bekannten Betroffenen und für andere Ankläger sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 445. -/
def selbstaendigerAntragDesPrivatanklaegers (istPrivatanklaeger betroffenerBekannt : Bool) : Ausgang :=
  if istPrivatanklaeger && !betroffenerBekannt then .ausgeschlossen else .nichtGeregelt

/-- Wer im selbständigen Verfahren nach § 445 Abs 2 über den Antrag auf Verfall oder erweiterten Verfall entscheidet. -/
inductive Entscheidendes where
  /-- Das Gericht, das für die Verhandlung und Urteilsfällung wegen der Tat zuständig war oder wäre (Satz 1). -/
  | tatgericht
  /-- Das Landesgericht, in dessen Sprengel sich der Vermögenswert oder Gegenstand befindet (Satz 1, mangels einer solchen Zuständigkeit). -/
  | landesgerichtDesGegenstands
  deriving DecidableEq, Repr

/-- Das Organ, das beim Landesgericht entscheidet. -/
inductive Organ where
  /-- Der Einzelrichter (Satz 2). -/
  | einzelrichter
  /-- Der Vorsitzende des Schöffen- oder Geschworenengerichts als Einzelrichter (Satz 3). -/
  | vorsitzenderAlsEinzelrichter
  deriving DecidableEq, Repr

/-- § 445 Abs 2 Satz 1: Über einen Antrag auf Verfall oder auf erweiterten Verfall hat das Gericht, das für die Verhandlung und Urteilsfällung wegen jener Tat zuständig war oder wäre, mangels einer solchen Zuständigkeit aber das Landesgericht, in dessen Sprengel sich der Vermögenswert oder Gegenstand befindet, in einem selbständigen Verfahren nach öffentlicher mündlicher Verhandlung durch Urteil zu entscheiden. Das Gericht der Tat entscheidet, wenn seine Zuständigkeit besteht; sonst das Landesgericht des Gegenstands. Die Entscheidung ergeht durch Urteil, nicht durch Beschluss (Brücke zu `VerfahrenBeimVerfall.beschlussZulaessig`, RS0131448: bei Verfall und Konfiskation ist der Beschluss ausgeschlossen, solange nichts anderes bestimmt ist).
    * @key p445/abs2/satz1 -/
def zustaendigesGericht (tatgerichtZustaendigkeitBesteht : Bool) : Entscheidendes :=
  if tatgerichtZustaendigkeitBesteht then .tatgericht else .landesgerichtDesGegenstands

/-- § 445 Abs 2 Satz 2 und 3: Das Landesgericht entscheidet durch Einzelrichter; hat ein Schöffen- oder Geschworenengericht über die Tat geurteilt, die die Anordnung begründen soll, oder die Entscheidung vorbehalten (§ 443 Abs 2), ist dessen Vorsitzender als Einzelrichter zuständig.
    * @key p445/abs2/satz2
    * @key p445/abs2/satz3 -/
def entscheidendesOrgan (gerichtDerTat : Hauptverfahrensgericht) (hatUeberDieTatGeurteiltOderEntscheidungVorbehalten : Bool) : Organ :=
  match gerichtDerTat with
  | .schoeffengericht | .geschworenengericht =>
    if hatUeberDieTatGeurteiltOderEntscheidungVorbehalten then .vorsitzenderAlsEinzelrichter else .einzelrichter
  | _ => .einzelrichter

/-- Brücke zu RS0117920 (`VerfahrenBeimVerfall.neuesVerfahrenFuehrt`): Führt der Vorsitzende des Schöffengerichts das neue Verfahren als Einzelrichter nach Aufhebung nur im Ausspruch über das Unterbleiben der Abschöpfung, stimmt das mit § 445 Abs 2 Satz 3 überein. -/
theorem vorsitzender_wie_rs0117920 :
    entscheidendesOrgan .schoeffengericht true = .vorsitzenderAlsEinzelrichter ∧
    AustrianLawLean.StPO.VerfahrenBeimVerfall.neuesVerfahrenFuehrt true .schoeffengericht = .besteht := by decide

/-- § 445 Abs 2a: Die Absätze 1 und 2 gelten sinngemäß auch für eine Anordnung der Konfiskation (§ 19a StGB), wenn das Verfahren wegen Straftaten, die mit dem Vorsatz der unrechtmäßigen Bereicherung oder der Erlangung eines Vorteils begangen wurden, wegen Krankheit oder Flucht nach § 197 abgebrochen wurde, auf Grund ausreichend geklärten Sachverhalts nahe liegt, dass im Fall einer Verurteilung eine Konfiskation ausgesprochen würde, und der Angeklagte nach §§ 164 oder 165 vernommen wurde. Sind alle Voraussetzungen erfüllt, gelten die Absätze sinngemäß (`besteht`); sonst sagt Abs 2a nichts (`nichtGeregelt`). Die Gründe der Abbrechung sind die schwere Erkrankung und die Flucht oder der unbekannte Aufenthalt (`AbbrechungErmittlungsverfahren.Grund`).
    * @key p445/abs2a -/
def konfiskationImSelbstaendigenVerfahren (bereicherungsvorsatz verfahrenAbgebrochen sachverhaltAusreichendGeklaert naheLiegtKonfiskation vernommenNach164Oder165 : Bool) (g : Grund) : Ausgang :=
  let grundPasst := g == .schwereErkrankung || g == .beschuldigterFluechtigOderAufenthaltUnbekannt
  if bereicherungsvorsatz && verfahrenAbgebrochen && grundPasst && sachverhaltAusreichendGeklaert && naheLiegtKonfiskation && vernommenNach164Oder165 then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0131448) mit § 443 Abs 1 und § 445 Abs 2 Satz 1, Abs 2a: Über Verfall, erweiterten Verfall und Konfiskation ist im selbständigen Verfahren im Urteil zu entscheiden (`besteht`; der erweiterte Verfall nach dem Text des Abs 2 Satz 1, der Verfall und die Konfiskation nach dem Rechtssatz). Für die Einziehung sagt Abs 3 Satz 1 „in der Regel (§ 445a)“ durch Urteil: Ob eine Ausnahme vorliegt, rechnet `beschlussStattUrteil`, hier ist sie nicht geregelt, ebenso für andere Anordnungen.
    * @key p445/abs2/satz1 -/
def entscheidungDurchUrteil (a : Anordnung) : Ausgang :=
  match a with
  | .verfall | .erweiterterVerfall | .konfiskation => .besteht
  | .einziehung | .haftungFuerGeldstrafe | .wertersatz => .nichtGeregelt

/-- Brücke zu `VerfahrenBeimVerfall.beschlussZulaessig` (RS0131448): Wo dieses Modul die Entscheidung im Urteil vorschreibt (Verfall und Konfiskation), ist der Beschluss ausgeschlossen, solange nichts anderes bestimmt ist. -/
theorem urteil_nicht_beschluss (a : Anordnung) (h : a = .verfall ∨ a = .konfiskation) :
    entscheidungDurchUrteil a = .besteht ∧ AustrianLawLean.StPO.VerfahrenBeimVerfall.beschlussZulaessig a .nein = .ausgeschlossen := by
  rcases h with h | h <;> subst h <;> decide

/-- Der Ort des Bezirksgerichts im selbständigen Einziehungsverfahren (§ 445 Abs 3 Satz 1). -/
inductive Ort where
  /-- Der Tatort. -/
  | tatort
  /-- Der Sprengel, in dem sich der Gegenstand befindet. -/
  | sprengelDesGegenstands
  deriving DecidableEq, Repr

/-- § 445 Abs 3 Satz 1: Über einen Antrag auf Einziehung hat das Bezirksgericht des Tatortes, ist dieser aber nicht bekannt oder im Ausland gelegen, das Bezirksgericht, in dessen Sprengel sich der Gegenstand befindet, in einem selbständigen Verfahren nach öffentlicher mündlicher Verhandlung in der Regel (§ 445a) durch Urteil zu entscheiden. Ist der Tatort bekannt und im Inland, ist es das Bezirksgericht des Tatortes, sonst das des Gegenstands.
    * @key p445/abs3/satz1 -/
def bezirksgerichtFuerEinziehung (tatortBekannt tatortImInland : Bool) : Ort :=
  if tatortBekannt && tatortImInland then .tatort else .sprengelDesGegenstands

/-- § 445 Abs 3 Satz 2: Die Bestimmungen über die Hauptverhandlung im Verfahren vor den Bezirksgerichten sowie § 444 sind dem Sinne nach anzuwenden. Anzuwenden sind (`besteht`) die Vorschriften der Hauptverhandlung vor dem Bezirksgericht (das Ergebnis der Verweisung ist `HauptverfahrenBezirksgericht.schoeffengerichtVorschriftGilt` und die dort folgenden Paragraphen) und § 444; für andere Vorschriften sagt der Satz nichts.
    * @key p445/abs3/satz2 -/
def demSinneNachAnzuwenden (vorschriftDerBezirksgerichtlichenHauptverhandlung ist444 : Bool) : Ausgang :=
  if vorschriftDerBezirksgerichtlichenHauptverhandlung || ist444 then .besteht else .nichtGeregelt

/-- Wer das Urteil im selbständigen Verfahren anfechten will (§ 445 Abs 4). -/
inductive Anfechtender where
  /-- Die Staatsanwaltschaft. -/
  | staatsanwaltschaft
  /-- Der Privatankläger. -/
  | privatanklaeger
  /-- Der Betroffene. -/
  | betroffener
  /-- Eine dem Betroffenen nahestehende Person nach § 282. -/
  | nahestehenderNach282
  /-- Ein Beschuldigter, gegen den das Verfahren (nach § 412) eingestellt wurde und der nicht Betroffener ist. -/
  | eingestellterNichtBetroffener
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Rechtsmittelwerber, dem § 282 die Berechtigung zuordnet, soweit es einen gibt. -/
def alsRechtsmittelwerber : Anfechtender → Option Rechtsmittelwerber
  | .staatsanwaltschaft => some .staatsanwaltschaft
  | .privatanklaeger => some .privatanklaeger
  | .betroffener => some .angeklagter
  | .nahestehenderNach282 => some .gesetzlicherVertreterDesAngeklagten
  | _ => none

/-- § 445 Abs 4 mit RS0085897: Das Urteil kann in sinngemäßer Anwendung der §§ 463 bis 468 zugunsten und zum Nachteil des Betroffenen mit Berufung angefochten werden. Das selbständige Einziehungserkenntnis kann außer vom Ankläger auch vom Betroffenen und den nach § 282 ihm nahestehenden Personen angefochten werden (`besteht`, soweit § 282 die Berechtigung zum Vorteil oder zum Nachteil gibt: `RechtsmittelBerechtigte.personBerechtigtZumVorteil` oder `personBerechtigtZumNachteil`), nicht aber von einem Beschuldigten, gegen den das Verfahren eingestellt wurde und der nicht Betroffener ist (ausgeschlossen); für andere sagt der Absatz nichts.
    * @key p445/abs4 -/
def berufungGegenDasUrteil (a : Anfechtender) : Ausgang :=
  match a with
  | .eingestellterNichtBetroffener => .ausgeschlossen
  | .andere => .nichtGeregelt
  | _ =>
    match alsRechtsmittelwerber a with
    | some b => if personBerechtigtZumVorteil b || personBerechtigtZumNachteil b then .besteht else .nichtGeregelt
    | none => .nichtGeregelt

/-- Beispiele zu § 445: Der Antrag, der Privatankläger, die Zuständigkeit (Gericht der Tat oder Landesgericht des Gegenstands), das Organ (Brücke zu RS0117920), die Konfiskation, der Ort und die Berufung (Brücke zu § 282). -/
theorem selbstaendiges_445_beispiele :
    alsRechtsmittelwerber .staatsanwaltschaft = some .staatsanwaltschaft ∧ alsRechtsmittelwerber .privatanklaeger = some .privatanklaeger ∧
    alsRechtsmittelwerber .betroffener = some .angeklagter ∧ alsRechtsmittelwerber .nahestehenderNach282 = some .gesetzlicherVertreterDesAngeklagten ∧
    alsRechtsmittelwerber .andere = none ∧
    antragspflicht .ja .nein .ja = .besteht ∧ antragspflicht .ja .ja .ja = .nichtGeregelt ∧ antragspflicht .nein .nein .ja = .nichtGeregelt ∧
    antragspflicht .ja .nein .nein = .ausgeschlossen ∧ antragspflicht .ja .nein .offen = .offen ∧ antragspflicht .nein .nein .offen = .offen ∧
    selbstaendigerAntragDesPrivatanklaegers true false = .ausgeschlossen ∧ selbstaendigerAntragDesPrivatanklaegers true true = .nichtGeregelt ∧
    selbstaendigerAntragDesPrivatanklaegers false false = .nichtGeregelt ∧
    zustaendigesGericht true = .tatgericht ∧ zustaendigesGericht false = .landesgerichtDesGegenstands ∧
    entscheidungDurchUrteil .verfall = .besteht ∧ entscheidungDurchUrteil .erweiterterVerfall = .besteht ∧ entscheidungDurchUrteil .konfiskation = .besteht ∧
    entscheidungDurchUrteil .einziehung = .nichtGeregelt ∧ entscheidungDurchUrteil .wertersatz = .nichtGeregelt ∧ entscheidungDurchUrteil .haftungFuerGeldstrafe = .nichtGeregelt ∧
    entscheidendesOrgan .schoeffengericht true = .vorsitzenderAlsEinzelrichter ∧ entscheidendesOrgan .geschworenengericht true = .vorsitzenderAlsEinzelrichter ∧
    entscheidendesOrgan .schoeffengericht false = .einzelrichter ∧ entscheidendesOrgan .landesgerichtEinzelrichter true = .einzelrichter ∧
    entscheidendesOrgan .bezirksgericht true = .einzelrichter ∧
    konfiskationImSelbstaendigenVerfahren true true true true true .schwereErkrankung = .besteht ∧
    konfiskationImSelbstaendigenVerfahren true true true true true .beschuldigterFluechtigOderAufenthaltUnbekannt = .besteht ∧
    konfiskationImSelbstaendigenVerfahren true true true true true .taeterUnbekannt = .nichtGeregelt ∧
    konfiskationImSelbstaendigenVerfahren true true true true false .schwereErkrankung = .nichtGeregelt ∧
    bezirksgerichtFuerEinziehung true true = .tatort ∧ bezirksgerichtFuerEinziehung false true = .sprengelDesGegenstands ∧
    bezirksgerichtFuerEinziehung true false = .sprengelDesGegenstands ∧
    demSinneNachAnzuwenden true false = .besteht ∧ demSinneNachAnzuwenden false true = .besteht ∧ demSinneNachAnzuwenden false false = .nichtGeregelt ∧
    berufungGegenDasUrteil .staatsanwaltschaft = .besteht ∧ berufungGegenDasUrteil .privatanklaeger = .besteht ∧ berufungGegenDasUrteil .betroffener = .besteht ∧
    berufungGegenDasUrteil .nahestehenderNach282 = .besteht ∧ berufungGegenDasUrteil .eingestellterNichtBetroffener = .ausgeschlossen ∧
    berufungGegenDasUrteil .andere = .nichtGeregelt := by decide

/-! ## § 445a: Entscheidung durch Beschluss und durch die Staatsanwaltschaft -/

/-- § 445a Abs 1 Satz 2: Liegt der Aufenthaltsort des Haftungsbeteiligten im Ausland oder ist er ohne besonderen Verfahrensaufwand nicht feststellbar, kann von dessen Anhörung abgesehen werden (`besteht`); sonst sagt der Satz nichts.
    * @key p445a/abs1/satz2 -/
def vonAnhoerungAbsehen (aufenthaltImAusland aufenthaltOhneBesondereAufwandNichtFeststellbar : Bool) : Ausgang :=
  if aufenthaltImAusland || aufenthaltOhneBesondereAufwandNichtFeststellbar then .besteht else .nichtGeregelt

/-- Die Wertgrenze des § 445a Abs 1 Satz 1 in Cent: 1 000 Euro. -/
def wertgrenzeInCent : Nat := 100000

/-- § 445a Abs 1 Satz 1 mit RS0143806: Über einen Antrag auf Einziehung in einem selbständigen Verfahren kann das Bezirksgericht nach Anhörung des Anklägers und der Haftungsbeteiligten durch Beschluss entscheiden, wenn der Wert des von der Einziehung bedrohten Gegenstandes 1 000 Euro nicht übersteigt oder es sich um einen Gegenstand handelt, dessen Besitz allgemein verboten ist. Die Anhörung ist Voraussetzung („nach“): Ohne Anhörung des Anklägers oder, wenn nicht abgesehen werden kann (Satz 2), der Haftungsbeteiligten ist der Beschluss ausgeschlossen. Sonst besteht die Befugnis (`besteht`), wenn eine der beiden Voraussetzungen vorliegt. Mit RS0143806 setzt die Einziehung eines bestimmten Gegenstands in diesem Verfahren einen Antrag des Anklägers voraus, der die Gegenstände bezeichnet (ohne ihn ausgeschlossen).
    * @key p445a/abs1/satz1 -/
def beschlussStattUrteil (wertInCent : Nat) (besitzAllgemeinVerboten anklaegerAngehoert haftungsbeteiligteAngehoert aufenthaltImAusland aufenthaltOhneBesondereAufwandNichtFeststellbar antragBezeichnetDieGegenstaende : Bool) : Ausgang :=
  let anhoerung := anklaegerAngehoert && (haftungsbeteiligteAngehoert || vonAnhoerungAbsehen aufenthaltImAusland aufenthaltOhneBesondereAufwandNichtFeststellbar = .besteht)
  if !anhoerung || !antragBezeichnetDieGegenstaende then .ausgeschlossen
  else if wertInCent ≤ wertgrenzeInCent || besitzAllgemeinVerboten then .besteht
  else .nichtGeregelt

/-- § 445a Abs 2 Satz 1 und 2: In den Fällen, in denen das Verfahren durch die Staatsanwaltschaft nach den Bestimmungen des 10. oder 11. Hauptstücks, anderen auf sie verweisenden Vorschriften oder gemäß § 35 SMG beendet wird, hat die Staatsanwaltschaft nach Durchführung des in Abs 1 vorgesehenen Verfahrens die Einziehung anzuordnen und das in § 408 Abs 2 vorgesehene Verfahren durchzuführen, soweit nicht ein Haftungsbeteiligter die Entscheidung des Gerichts verlangt. Die Pflicht besteht (`besteht`), wenn das Verfahren so beendet wurde, das Verfahren des Abs 1 durchgeführt ist und kein Haftungsbeteiligter die Entscheidung des Gerichts verlangt; verlangt er sie, ordnet die Staatsanwaltschaft nicht an (ausgeschlossen); ob er es verlangt, ist eine Wertung.
    * @key p445a/abs2/satz1
    * @key p445a/abs2/satz2 -/
def staatsanwaltschaftOrdnetEinziehungAn (verfahrenDurchStaatsanwaltschaftBeendet verfahrenNachAbs1Durchgefuehrt : Bool) (haftungsbeteiligterVerlangtGerichtsentscheidung : Wertung) : Ausgang :=
  if !verfahrenDurchStaatsanwaltschaftBeendet || !verfahrenNachAbs1Durchgefuehrt then .nichtGeregelt
  else
    match haftungsbeteiligterVerlangtGerichtsentscheidung with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen

/-! ## § 446: Entscheidung im Urteil -/

/-- § 446: Ergeben sich die Voraussetzungen für das selbständige Verfahren erst in der Hauptverhandlung, kann die Entscheidung auch in einem Urteil ergehen, in dem der Angeklagte freigesprochen oder der Antrag auf Anstaltsunterbringung abgewiesen wird. Die Ermächtigung (`besteht`) setzt voraus, dass die Voraussetzungen erst in der Hauptverhandlung zutage treten und das Urteil ein Freispruch oder die Abweisung des Unterbringungsantrags ist; sonst sagt § 446 nichts.
    * @key p446/t1 -/
def entscheidungImUrteil (voraussetzungenErstInDerHauptverhandlung freispruch unterbringungsantragAbgewiesen : Bool) : Ausgang :=
  if voraussetzungenErstInDerHauptverhandlung && (freispruch || unterbringungsantragAbgewiesen) then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0066627) zu § 446, erste Frage: Das im freisprechenden Urteil ergangene selbständige Einziehungserkenntnis hat in sinngemäßer Anwendung des § 260 Abs 1 Z 5 eine Entscheidung über die Kosten des Einziehungsverfahrens zu enthalten (`besteht`); sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 446. -/
def kostenentscheidungImEinziehungserkenntnis (einziehungserkenntnisImFreisprechendenUrteil : Bool) : Ausgang :=
  if einziehungserkenntnisImFreisprechendenUrteil then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0066627) zu § 446, zweite Frage: Die Kosten des Einziehungsverfahrens sind analog § 389 dem Einziehungsbetroffenen aufzuerlegen (`besteht`), wenn das Einziehungserkenntnis im freisprechenden Urteil ergangen ist (Analogie, vom Rechtssatz so gesagt); sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 446. -/
def kostenDemEinziehungsbetroffenenAuferlegen (einziehungserkenntnisImFreisprechendenUrteil : Bool) : Ausgang :=
  if einziehungserkenntnisImFreisprechendenUrteil then .besteht else .nichtGeregelt

/-- Beispiele zu §§ 445a und 446: Die Anhörung und der Beschluss (Wertgrenze 1 000 Euro, genau 100 000 Cent, einen Cent darüber nicht mehr), die Anordnung der Staatsanwaltschaft und die Entscheidung im Urteil. -/
theorem beschluss_445a_beispiele :
    vonAnhoerungAbsehen true false = .besteht ∧ vonAnhoerungAbsehen false true = .besteht ∧ vonAnhoerungAbsehen false false = .nichtGeregelt ∧
    beschlussStattUrteil 100000 false true true false false true = .besteht ∧
    beschlussStattUrteil 100001 false true true false false true = .nichtGeregelt ∧
    beschlussStattUrteil 500000 true true true false false true = .besteht ∧
    beschlussStattUrteil 100000 false false true false false true = .ausgeschlossen ∧
    beschlussStattUrteil 100000 false true false true false true = .besteht ∧
    beschlussStattUrteil 100000 false true false true true true = .besteht ∧
    beschlussStattUrteil 100000 false true false false false true = .ausgeschlossen ∧
    beschlussStattUrteil 100000 false true true false false false = .ausgeschlossen ∧
    staatsanwaltschaftOrdnetEinziehungAn true true .nein = .besteht ∧ staatsanwaltschaftOrdnetEinziehungAn true true .ja = .ausgeschlossen ∧
    staatsanwaltschaftOrdnetEinziehungAn true true .offen = .offen ∧ staatsanwaltschaftOrdnetEinziehungAn false true .nein = .nichtGeregelt ∧
    staatsanwaltschaftOrdnetEinziehungAn true false .nein = .nichtGeregelt ∧
    entscheidungImUrteil true true false = .besteht ∧ entscheidungImUrteil true false true = .besteht ∧ entscheidungImUrteil true false false = .nichtGeregelt ∧
    entscheidungImUrteil false true false = .nichtGeregelt ∧
    kostenentscheidungImEinziehungserkenntnis true = .besteht ∧ kostenentscheidungImEinziehungserkenntnis false = .nichtGeregelt ∧
    kostenDemEinziehungsbetroffenenAuferlegen true = .besteht ∧ kostenDemEinziehungsbetroffenenAuferlegen false = .nichtGeregelt := by decide

end AustrianLawLean.StPO.SelbstaendigesVermoegensverfahren
