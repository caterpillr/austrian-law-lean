import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.Rechtsmittelgerichte
import AustrianLawLean.StPO.Haftverhandlung
import AustrianLawLean.StPO.AnklageErhebung
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Einspruch gegen die Anklageschrift und Verfahren vor dem Oberlandesgericht (§§ 212, 213, 214, 215 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 212 (`NOR40189471`), § 213 (`NOR40050672`), § 214 (`NOR40050673`), § 215 (`NOR40189472`).

Das Modul rechnet, **aus welchen Gründen der Angeklagte Einspruch erheben kann** (§ 212 Z 1 bis 8, mit den Rechtssätzen zu Z 1, Z 2 und Z 4), **wem der Einspruch zusteht** (auch dem belangten Verband), **wie die Anklageschrift zuzustellen und die Frist von 14 Tagen zu rechnen ist** (§ 213 Abs 1 bis 3), **wann das Gericht die Rechtswirksamkeit feststellt, wann es dem Oberlandesgericht vorlegt** (Abs 4 bis 6, mit den Folgen für die örtliche Unzuständigkeit) und **wie das Oberlandesgericht entscheidet** (§ 214: Anhörung der Oberstaatsanwaltschaft, nicht öffentliche Sitzung, kein Rechtsmittel, Haftentscheidung; § 215: Zurückweisung, Einstellung, Zuweisung, Vorlage an den Obersten Gerichtshof, Abweisung). Brücken führen zu `StPO.SachlicheZustaendigkeit` (sachliche Zuständigkeit, Z 5), `StPO.Rechtsmittelgerichte` (Oberlandesgericht, Senat von drei Richtern), `StPO.Haftverhandlung` (Haftbeschluss, § 174 Abs 3) und `StPO.AnklageErhebung` (Anklageschrift, § 211).

Zitate:
* **§ 212 StPO:**
  * § 212 Satz 1: „Gegen die Anklageschrift steht dem Angeklagten Einspruch zu, wenn“
  * § 212 Z 1: „die zur Last gelegte Tat nicht mit gerichtlicher Strafe bedroht ist oder sonst ein Grund vorliegt, der die Verurteilung des Angeklagten aus rechtlichen Gründen ausschließt,“
  * § 212 Z 2: „Dringlichkeit und Gewicht des Tatverdachts trotz hinreichend geklärten Sachverhalts nicht ausreichen, um eine Verurteilung des Angeklagten auch nur für möglich zu halten und von weiteren Ermittlungen eine Intensivierung des Verdachts nicht zu erwarten ist,“
  * § 212 Z 3: „der Sachverhalt nicht soweit geklärt ist, dass eine Verurteilung des Angeklagten nahe liegt,“
  * § 212 Z 4: „die Anklageschrift sonst an wesentlichen formellen Mängeln leidet (§ 211)“
  * § 212 Z 5: „die Anklageschrift ein für die angeklagte Straftat sachlich nicht zuständiges Gericht anruft,“
  * § 212 Z 6: „die Anklageschrift ein örtlich nicht zuständiges Gericht anruft,“
  * § 212 Z 7: „der nach dem Gesetz erforderliche Antrag eines hiezu Berechtigten fehlt oder“
  * § 212 Z 8: „die Staatsanwaltschaft das Verfahren zu Unrecht nachträglich gemäß § 205 Abs. 2 oder nach § 38 Abs. 1 oder 1a SMG fortgesetzt hat.“
* **§ 213 StPO:**
  * § 213 Abs 1: „Das Gericht hat die Anklageschrift dem Angeklagten zuzustellen.“
  * § 213 Abs 2 Satz 1: „Der Angeklagte hat das Recht, gegen die Anklageschrift binnen 14 Tagen Einspruch bei Gericht zu erheben.“
  * § 213 Abs 2 Satz 2: „Darüber ist er ebenso zu informieren wie über die seine Verteidigung betreffenden Vorschriften.“
  * § 213 Abs 3: „Befindet sich der Angeklagte zum Zeitpunkt des Einbringens der Anklage in Haft oder wird er zugleich verhaftet, so ist die Anklageschrift, gegebenenfalls mit der Anordnung der Festnahme (§ 171 Abs. 1 und 2), sogleich ihm auszufolgen und seinem Verteidiger zuzustellen; die Frist zur Erhebung des Einspruchs richtet sich in diesem Fall nach der zuletzt bewirkten Zustellung.“
  * § 213 Abs 4 Satz 1: „Verzichtet der Angeklagte auf einen Einspruch oder erhebt er einen solchen nicht fristgerecht, so hat das Gericht, sofern es keine Bedenken gegen seine Zuständigkeit hat, mit Beschluss festzustellen, dass die Anklageschrift rechtswirksam sei, und ohne Verzug die Hauptverhandlung anzuordnen.“
  * § 213 Abs 4 Satz 2: „§ 199 bleibt unberührt.“
  * § 213 Abs 5: „Sobald die Anklageschrift rechtswirksam geworden ist, kann die örtliche Unzuständigkeit des Gerichts des Hauptverfahrens nicht mehr geltend gemacht werden.“
  * § 213 Abs 6 Satz 1: „Ein Einspruch ist dem Oberlandesgericht vorzulegen.“
  * § 213 Abs 6 Satz 2: „Hat das Gericht Bedenken gegen seine Zuständigkeit, so hat es diese dem Oberlandesgericht unter Angabe der Gründe mitzuteilen, und zwar auch dann, wenn ein Einspruch nicht erhoben wurde.“
  * § 213 Abs 6 Satz 3: „Für ein solches Begehren gelten die Vorschriften über den Einspruch sinngemäß.“
* **§ 214 StPO:**
  * § 214 Abs 1 Satz 1: „Das Oberlandesgericht hat der Oberstaatsanwaltschaft Gelegenheit zu geben, sich zum Einspruch zu äußern; § 89 Abs. 5 letzter Satz gilt.“
  * § 214 Abs 1 Satz 2: „Sodann hat es über den Einspruch in nicht öffentlicher Sitzung zu entscheiden; gegen seine Entscheidung steht ein Rechtsmittel nicht zu.“
  * § 214 Abs 2: „Treffen dieselben Gründe auch auf eine Person zu, die keinen Einspruch erhoben hat, so hat das Oberlandesgericht so vorzugehen, als ob ein solcher Einspruch vorläge.“
  * § 214 Abs 3 Satz 1: „Wird der Einspruch von einem Angeklagten erhoben, der sich in Untersuchungshaft befindet, so hat das Oberlandesgericht von Amts wegen über die Haft zu entscheiden.“
  * § 214 Abs 3 Satz 2: „Beschließt das Oberlandesgericht die Fortsetzung der Haft, so gilt § 174 Abs. 3 Z 1 bis 5 sinngemäß.“
* **§ 215 StPO:**
  * § 215 Abs 1: „Verspätete Einsprüche und solche, die von einer hiezu nicht berechtigten Person eingebracht wurden, hat das Oberlandesgericht als unzulässig zurückzuweisen.“
  * § 215 Abs 2: „In den Fällen des § 212 Z 1, 2 und 7 hat das Oberlandesgericht dem Einspruch Folge zu geben und das Verfahren einzustellen.“
  * § 215 Abs 3: „In den Fällen des § 212 Z 3, 4 und 8 hat das Oberlandesgericht die Anklageschrift zurückzuweisen; dadurch wird das Hauptverfahren beendet und das Ermittlungsverfahren wieder eröffnet.“
  * § 215 Abs 4 Satz 1: „In den Fällen des § 212 Z 5 und 6 hat das Oberlandesgericht die Sache dem zuständigen Gericht zuzuweisen.“
  * § 215 Abs 4 Satz 2: „Hält es jedoch für möglich, dass ein im Sprengel eines anderen Oberlandesgerichts liegendes Gericht zuständig sei, so legt es den Einspruch dem Obersten Gerichtshof vor, der zunächst die Frage der Zuständigkeit zu klären hat, bevor er die Sache dem zuständigen Oberlandesgericht zur Entscheidung über den Einspruch übermittelt.“
  * § 215 Abs 5 Satz 1: „Das Oberlandesgericht kann auch einzelne Anklagepunkte teils auf die eine, teils auf die andere Art erledigen.“
  * § 215 Abs 5 Satz 2: „Mit seiner Begründung darf es der Entscheidung des erkennenden Gerichts in der Hauptsache nicht vorgreifen.“
  * § 215 Abs 6: „Liegt keiner der Fälle der Abs. 2 bis 4 vor, so hat das Oberlandesgericht den Einspruch abzuweisen und die Rechtswirksamkeit der Anklageschrift festzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 212: 14 Treffer, 10 gelesen; § 213: 18 Treffer, 10 gelesen; § 214: 5 Treffer, alle gelesen; § 215: 8 Treffer, alle gelesen. Nicht abgefragt: die übrigen Treffer zu § 212 und § 213 sowie VwGH und VfGH.

* **OGH RS0142708** (`ECLI:AT:OGH0002:2025:RS0142708`, 13Os91/25v; 2025-11-19; zu § 212 Z 2): »Die Rechtsansicht, wonach der Einspruchsgrund des § 212 Z 2 StPO schon dann verwirklicht sei, wenn die Verurteilungswahrscheinlichkeit unterhalb von 50 Prozent liege, entfernt sich vom Wortlaut der in Rede stehenden Norm (arg “auch nur für möglich“ zu halten).«
  Gerechnet in `z2Verdacht`: Z 2 liegt nur vor, wenn die Verurteilung nicht einmal für möglich zu halten ist; eine Aussicht unter fünfzig Prozent genügt nicht.
* **OGH RS0132893** (`ECLI:AT:OGH0002:2019:RS0132893`, 11Os124/19y; 2019-11-05; zu § 212 Z 4): »Unter wesentlichen Mängeln sind nur gravierende Formgebrechen zu verstehen, die den Zweck der Anklageschrift hindern, etwa weil die Individualisierung des Prozessgegenstands (mangels Bezeichnung des Beschuldigten oder der ihm angelasteten Tat) verabsäumt wird, Angaben zum angerufenen Gericht fehlen oder wenn die Anklagebegründung überhaupt fehlt, inhaltsleer bleibt oder anhand des Akteninhalts nicht überprüfbar ist.«
  Gerechnet in `wesentlicherFormmangel`: nur gravierende Formgebrechen; die genannten Beispiele (Individualisierung, Angabe des Gerichts, Begründung) gelten als gravierend.
* **OLG Linz RL0000121** (`ECLI:AT:OLG0459:2012:RL0000121`, 9Bs14/12s; 2012-02-08; zu § 212 Z 1): »Der Strafaufhebungsgrund der tätigen Reue nach § 167 StGB ist als Einspruchsgrund nach § 212 Z 1 StPO gegen eine Anklageschrift nur dann maßgeblich, wenn der vom Angeklagten durch die vorgeworfenen Taten, die nach dem Tatverdacht von einem einheitlichen Willensentschluss des Täters getragen waren, verursachte Schaden freiwillig, rechtzeitig und vollständig gutgemacht wurde. Eine freiwillige und rechtzeitige vertraglich vereinbarte Schadensgutmachung nur über einen Teil des verursachten Schadens ist keine Grundlage für eine teilweise Einstellung des Strafverfahrens.«
  Gerechnet in `taetigeReueMassgeblichFuerZ1` und `teilweiseEinstellungDurchTeilgutmachung` (OLG Linz).
* **OLG Linz RL0000179** (`ECLI:AT:OLG0459:2017:RL0000179`, 9Bs98/17a; 2017-04-04; zu § 212 Z 3): »Unter dem Gesichtspunkt der ausreichenden Sachverhaltsklärung als Voraussetzung für die Anklageerhebung beziehungsweise Einbringung eines Strafantrages bezieht sich die den Gegenstand des Strafverfahrens bildende Aufklärung von Strafsachen zufolge der Teilhaberechte des Beschuldigten an diesem (gesamten) Verfahren auch auf die Erforschung der Verantwortung des Beschuldigten. Der Einzelrichter hat auch dann, wenn der Sachverhalt nur in Ansehung eines von mehreren Anklagefakten nicht so weit geklärt ist, dass eine Verurteilung naheliegt, den gesamten Strafantrag zurückzuweisen, weil eine bloß teilweise Zurückweisung des Strafverfahrens aus dem Grund des § 212 Z 3 StPO mangels einer in § 212 Abs 5 StPO entsprechenden Regelung unzulässig ist.«
  Gerechnet in `teilweiseErledigungMoeglich` (OLG Linz, Strafantrag beim Einzelrichter); der Rechtssatz nennt einen ‚§ 212 Abs 5‘, den es in der geltenden Fassung nicht gibt, siehe Spannungen.
* **OGH RS0133393** (`ECLI:AT:OGH0002:2020:RS0133393`, 13Ns94/20g; 2023-11-29; zu § 212 und § 213 Abs 2): »In gemäß § 15 Abs 1 erster Satz VbVG gemeinsam geführten Verfahren kommt das Recht, Einspruch gegen die Anklageschrift zu erheben, nach §§ 15 Abs 1 zweiter Satz, 14 Abs 1 VbVG iVm §§ 212, 213 Abs 2 erster Satz StPO auch dem belangten Verband zu.«
  Gerechnet in `einspruchsberechtigt`.
* **OGH RS0133395** (`ECLI:AT:OGH0002:2020:RS0133395`, 13Ns94/20g; 2026-07-22; zu § 212 und § 213): »Das – grundsätzliche (vgl § 15 Abs 2 erster Satz VbVG) – Gebot, „die Hauptverfahren“ „gemeinsam zu führen“ (§ 15 Abs 1 erster Satz VbVG), besteht dann, wenn der Antrag auf Verhängung einer Verbandsgeldbuße gemäß § 21 Abs 2 VbVG mit der Anklage einer natürlichen Person wegen jener Straftat verbunden ist, für die der Verband verantwortlich (§ 3 VbVG) sein soll. In diesem Fall kommen dem belangten Verband (§ 13 Abs 1 zweiter Satz VbVG) auch im (betreffenden) Verfahren gegen die natürliche Person die Rechte des Beschuldigten zu (§ 15 Abs 1 zweiter Satz VbVG).«
  Gerechnet in `verbandImGemeinsamenVerfahren`.
* **OGH RS0130635** (`ECLI:AT:OGH0002:2016:RS0130635`, 15Ns100/15x; 2016-03-14; zu § 213 Abs 1): »Die kommentarlose Zustellung einer kompletten Aktenkopie an den gemäß § 61 Abs 2 StPO bestellten Verteidiger bewirkt keine Zustellung der Anklageschrift iSd § 213 Abs 1 StPO.«
  Gerechnet in `zustellungAnklageschriftBewirkt`.
* **OGH RS0128066** (`ECLI:AT:OGH0002:2012:RS0128066`, 12Os81/12x; 2012-08-09; zu § 213 Abs 1): »Die Anordnung der Zustellung der Anklageschrift ist eine vom Gesetz zwingend vorgesehene Verfügung rein formeller Art und keine ermittlungs‑ oder erkennungsrichterliche Tätigkeit. Sie vermag daher bei der hier maßgeblichen inhaltlichen Betrachtungsweise eine Ausgeschlossenheit des Richters nach § 43 Abs 4 StPO nicht zu begründen.«
  Gerechnet in `begruendetAusgeschlossenheit`.
* **OLG Linz RL0000171** (`ECLI:AT:OLG0459:2016:RL0000171`, 9Bs50/16s; 2016-06-06; zu § 213): »Ein nach der Aktenlage bevollmächtigter Verteidiger ist solange als bestellter Vertreter einer Partei anzusehen, als dem Gericht die Kündigung oder der Widerruf dieser Vollmacht nicht bekannt gegeben wird. Daran ändert auch der Umstand nichts, dass die vom Staatsanwalt auf Basis eines Verfolgungsvorbehalts nach § 263 Abs 2 StPO eingebrachte Anklageschrift in einem neuen Verfahren geführt wird. Eine rechtswirksame Zustellung der in § 83 Abs 4 StPO genannten Aktenstücke ist nur an den dem Gericht ausgewiesenen Vertreter möglich. Im kollegialgerichtlichen Verfahren kann der Vorsitzende nach § 213 Abs 6 StPO nur Bedenken gegen die Zuständigkeit dem Oberlandesgericht vorlegen. Ausschließlich nach § 212 Z 1 StPO geäußerte Bedenken sind nicht zulässig. Für eine rechtsfortbildende analoge Prüfung der Anklageschrift nach § 485 Abs 1 StPO bleibt mangels erkennbarer Gesetzeslücke kein Raum.«
  Gerechnet in `alsBestellterVertreterAnzusehen` und `bedenkenVorlegbar` (OLG Linz); die Aussage zur Prüfung nach § 485 Abs 1 betrifft den Strafantrag und ist nicht gerechnet.
* **OGH RS0125453** (`ECLI:AT:OGH0002:2009:RS0125453`, 13Ns61/09p; 2024-11-27; zu § 213 Abs 4 bis 6 und § 215 Abs 6): »Eine nach § 213 Abs 4 StPO getroffene, nicht mit Beschwerde anfechtbare Entscheidung, „dass die Anklageschrift rechtswirksam sei“, bewirkt zwar, anders als die nach § 215 Abs 6 StPO getroffene (nach § 281a StPO anfechtbare) Entscheidung des Oberlandesgerichts, „den Einspruch abzuweisen und die Rechtswirksamkeit der Anklageschrift festzustellen“, nicht die Rechtswirksamkeit der Anklageschrift, sodass - nicht anders als wenn das nach § 213 StPO vorgeschriebene Verfahren gänzlich unterlassen wurde - Urteilsanfechtung aus dem Grund der §§ 281 Abs 1 Z 3, 345 Abs 1 Z 4 StPO nach Maßgabe rechtsfehlerhafter Missachtung der Vorbereitungsfrist des § 221 Abs 2 StPO unter den Voraussetzungen der §§ 281 Abs 3, 345 Abs 3 StPO Erfolg verspricht. Aufgrund ihrer Rechtsnatur als Beschluss (§ 35 Abs 2 erster Fall StPO) hindert sie das Gericht jedoch an einem Vorgehen nach § 213 Abs 6 zweiter Satz StPO. Da umgekehrt, solange ein solcher Beschluss noch nicht getroffen wurde, das Gericht bei Zuständigkeitsbedenken in diesem Sinn vorzugehen hat und § 213 Abs 6 StPO dem § 38 StPO nach dessen ausdrücklicher Anordnung vorgeht, setzt eine Entscheidung nach § 38 StPO über den Kompetenzkonflikt von Landesgerichten als Schöffen- oder Geschworenengericht Feststellung der Rechtswirksamkeit der Anklageschrift nach § 213 Abs 4 StPO oder § 215 Abs 6 StPO voraus.«
  Gerechnet in `rechtswirksamkeitBewirkt`, `sperreOertlicheUnzustaendigkeit`, `bedenkenMitteilbar` und `kompetenzkonfliktNach38Moeglich`; Spannung zum Wortlaut, siehe Spannungen.
* **OGH RS0124618** (`ECLI:AT:OGH0002:2008:RS0124618`, 12Os119/08d; 2026-09-07; zu § 214 Abs 1): »Ein vom Beschwerde- oder Berufungsgericht gefasster Beschluss über die Wiedereinsetzung in den vorigen Stand - mit dem im Fall der Abweisung des Antrags nach § 364 Abs 1 StPO das zugleich eingebrachte Rechtsmittel gegenstandslos wird - ist nicht weiter anfechtbar. Nichts anderes gilt für die Rechtsbehelfe eines Antrags auf Fortführung des Verfahrens nach § 195 Abs 1 StPO und für den Anklageeinspruch nach § 212 StPO, weil in beiden genannten Fällen das Oberlandesgericht in der Sache selbst zwar in erster Instanz, allerdings wiederum mit nicht weiter bekämpfbarem Beschluss entscheidet. Auch hier ergibt sich aus der Entscheidungskonzentration von meritorisch befindendem und über die Fristversäumung absprechendem Gericht einerseits und der Kompetenz desselben Gerichts zur Entscheidung über den Wiedereinsetzungsantrag (§ 364 Abs 2 Z 2 StPO) andererseits, dass der Rechtsmittelausschluss der §§ 196 Abs 1,214 Abs 1 StPO auch für den nach § 364 Abs 1 StPO gefassten Beschluss gilt.«
  Gerechnet in `rechtsmittelGegenBeschluss`.
* **OLG Linz RL0000077** (`ECLI:AT:OLG0459:2008:RL0000077`, 8Ns3/08i; 2008-01-25; zu § 214 Abs 3): »Auch dann ist von Amts wegen über die Haft zu entscheiden, wenn kein Anklageeinspruch erhoben wurde, aber das Oberlandesgericht wegen erstgerichtlicher Bedenken die Zuständigkeit zu prüfen hat.«
  Gerechnet in `haftentscheidungVonAmtswegen` (OLG Linz).
* **OGH RS0124585** (`ECLI:AT:OGH0002:2009:RS0124585`, 13Ns1/09i; 2026-06-01; zu § 215 Abs 4): »Das dem angerufenen Gericht übergeordnete Oberlandesgericht hat nach der von § 215 StPO vorgegebenen Systematik vor einem Ausspruch nach § 215 Abs 4 erster Satz StPO oder Vorlage nach § 215 Abs 4 zweiter Satz StPO stets zu prüfen, ob nicht einer der in § 212 Z 1 bis 4 StPO genannten Mängel der Anklageschrift vorliegt. Erst wenn diese Prüfung mit negativem Ergebnis abgeschlossen ist, kommt demnach eine Entscheidung des Obersten Gerichtshofs in Betracht. Übermittelt dieser die Sache einem anderen Oberlandesgericht „zur Entscheidung über den Einspruch“, ist dieses an das (in einem solchen Fall bloß vorläufige) negative Ergebnis der Prüfung durch das dem angerufenen Gericht übergeordnete Oberlandesgericht und an die für den Nichtigkeitsgrund des § 281a StPO entscheidenden Verdachtsannahmen nicht gebunden.«
  Gerechnet in `entscheidungOghMoeglich` und `bindungAnVorlaeufigesErgebnis`.
* **OGH RS0125228** (`ECLI:AT:OGH0002:2009:RS0125228`, 13Ns46/09g; 2026-06-01; zu § 215 Abs 4): »Bei Übermittlung der Sache an ein anderes Oberlandesgericht bestehen keine Bedenken gegen eine pauschale Verweisung durch das dann (erstmals) befasste Oberlandesgericht auf die Begründung des bloß zur vorläufigen (nicht bindenden) Prüfung aufgerufenen Oberlandesgerichts, soweit es dessen Beurteilung teilt.«
  Gerechnet in `pauschaleVerweisungZulaessig`.
* **OGH RS0132320** (`ECLI:AT:OGH0002:2017:RS0132320`, 11Ns63/17d; 2017-09-13; zu § 215 Abs 4 Satz 2): »Beschränkt das Oberlandesgericht die Vorlage (§ 215 Abs 4 zweiter Satz StPO) auf einen Teil des Verfahrens (hier: auf das Verfahren gegen einzelne von mehreren gemeinsam Angeklagten), hat der Oberste Gerichtshof die Frage der Zuständigkeit - ausschließlich - für diesen Verfahrensteil zu klären. Er hat dabei zu prüfen, ob (1.) die Vorgangsweise des Oberlandesgerichts § 37 Abs 1 StPO widersprach, und bei Verneinung dieser Frage, ob (2.) für den betreffenden Verfahrensteil ein nicht im Sprengel des vorlegenden Oberlandesgerichts gelegenes Gericht zuständig ist. Nicht zu prüfen ist hingegen, ob Letzteres auch auf die übrigen Verfahrensteile zutrifft.«
  Gerechnet in `oghPrueft`.

Gelesen und nicht übernommen:
* RS0116267 (OGH, zu § 212 und § 213): Es betrifft Rechtsgutachten und die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes, nicht den Einspruch gegen die Anklageschrift.
* RI0100006 (OLG Innsbruck, 2013, zu § 212): Das Gutachten sei möglichst bereits im Ermittlungsverfahren einzuholen; es ist eine Empfehlung (Sollvorschrift ohne Rechtsfolge) und wird nicht gerechnet.
* RL0000086 (OLG Linz, 2008, zu § 212 und § 215): Es betrifft den Antrag auf Fortführung (Beweiswürdigung durch das Oberlandesgericht, naheliegende Verurteilung), nicht den Anklageeinspruch; der Antrag steht in `StPO.AntragFortfuehrung`.
* RS0132221 (OGH, zu § 213): Es betrifft die Zustellung von Auslieferungsunterlagen (ARHG), nicht die Anklageschrift.
* RS0125312, RS0125313 (OGH, zu § 213): Sie betreffen die Anfechtung kollegialgerichtlicher und einzelrichterlicher Urteile bei unterlassener Abtretung und Kompetenzkonflikt (§§ 37, 38, § 281a); die Rechtsmittelfragen sind nicht Gegenstand dieses Moduls.
* RS0125777 (OGH, zu § 215): Es betrifft die Verständigungspflicht ausländischer Rechtsanwälte (EIRAG) und hat standesrechtlichen Hintergrund, keinen Bezug zu den Absätzen des § 215.
* RS0097879, RS0097847 (OGH, 1993 und 1970, zu § 214 und § 215): Einspruchsentscheidungen des Gerichtshofs zweiter Instanz nach den §§ 211 bis 214 alt (Begründungspflicht); Rechtssätze zu älteren Fassungen (Gerichtshof zweiter Instanz statt Oberlandesgericht), nicht gerechnet.
* RS0097881 (OGH, 1967, zu § 214): Eine Erweiterung oder sonstige Umgestaltung des Anklagevorwurfs durch das Einspruchserkenntnis des Gerichtshofs zweiter Instanz sei unzulässig; Rechtssatz zu einer älteren Fassung, nicht gerechnet.
* RS0097869 (OGH, 1980, zu § 214): Kein weiterer Rechtszug gegen Entscheidungen des Gerichtshofs zweiter Instanz nach den §§ 210 bis 214 und 218 (§ 219 alt); ältere Fassung; die geltende Regel (§ 214 Abs 1 Satz 2, RS0124618) ist gerechnet.

## Spannungen

### Wortlaut: „festzustellen, dass die Anklageschrift rechtswirksam sei“ (§ 213 Abs 4 Satz 1); Rechtssatz: bewirkt die Rechtswirksamkeit nicht
**Art:** Einschränkung

**Wortlaut:** § 213 Abs 4 Satz 1 „… hat das Gericht, sofern es keine Bedenken gegen seine Zuständigkeit hat, mit Beschluss festzustellen, dass die Anklageschrift rechtswirksam sei, und ohne Verzug die Hauptverhandlung anzuordnen.“ (NOR40050672); Abs 5 „Sobald die Anklageschrift rechtswirksam geworden ist, kann die örtliche Unzuständigkeit des Gerichts des Hauptverfahrens nicht mehr geltend gemacht werden.“

**Rechtsprechung:** OGH RS0125453 (`ECLI:AT:OGH0002:2009:RS0125453`), 2024: »Eine nach § 213 Abs 4 StPO getroffene, nicht mit Beschwerde anfechtbare Entscheidung, „dass die Anklageschrift rechtswirksam sei“, bewirkt zwar, anders als die nach § 215 Abs 6 StPO getroffene (nach § 281a StPO anfechtbare) Entscheidung des Oberlandesgerichts, „den Einspruch abzuweisen und die Rechtswirksamkeit der Anklageschrift festzustellen“, nicht die Rechtswirksamkeit der Anklageschrift, sodass - nicht anders als wenn das nach § 213 StPO vorgeschriebene Verfahren gänzlich unterlassen wurde - Urteilsanfechtung aus dem Grund der §§ 281 Abs 1 Z 3, 345 Abs 1 Z 4 StPO nach Maßgabe rechtsfehlerhafter Missachtung der Vorbereitungsfrist des § 221 Abs 2 StPO unter den Voraussetzungen der §§ 281 Abs 3, 345 Abs 3 StPO Erfolg verspricht. Aufgrund ihrer Rechtsnatur als Beschluss (§ 35 Abs 2 erster Fall StPO) hindert sie das Gericht jedoch an einem Vorgehen nach § 213 Abs 6 zweiter Satz StPO. Da umgekehrt, solange ein solcher Beschluss noch nicht getroffen wurde, das Gericht bei Zuständigkeitsbedenken in diesem Sinn vorzugehen hat und § 213 Abs 6 StPO dem § 38 StPO nach dessen ausdrücklicher Anordnung vorgeht, setzt eine Entscheidung nach § 38 StPO über den Kompetenzkonflikt von Landesgerichten als Schöffen- oder Geschworenengericht Feststellung der Rechtswirksamkeit der Anklageschrift nach § 213 Abs 4 StPO oder § 215 Abs 6 StPO voraus.«

**Modell:** Beide Lesarten stehen nebeneinander: `sperreOertlicheUnzustaendigkeit` hat die Eingabe lesart (Wortlaut: auch die Feststellung nach Abs 4 lässt die Anklageschrift rechtswirksam werden; Rechtssatz: nur die Entscheidung des Oberlandesgerichts nach § 215 Abs 6).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Binnen 14 Tagen‘ (§ 213 Abs 2 Satz 1):** Der Text nennt keinen Beginn; das Modell beginnt mit der Zustellung der Anklageschrift an den Angeklagten (Abs 1), in Haft nach Abs 3 mit der zuletzt bewirkten Zustellung; solange eine der beiden Zustellungen aussteht, ist das Ende offen. Das Ende rechnet nach `StPO.Fristberechnung84.fristende` (Tagesfrist, § 84 Abs 1 Z 3 und 5) mit einem Ende: Die Einspruchsfrist läuft vorwärts, und Z 5 ordnet die Verschiebung eines auf einen Samstag, Sonntag oder Feiertag fallenden Fristendes auf den nächsten Werktag ohne Vorbehalt an; zwei Enden führt das Modell nur dort, wo der Text die Rechnung offen lässt (die rückwärts laufende Vorbereitungsfrist des § 221 Abs 2 in `StPO.VorbereitungHauptverhandlung`, Fristen nach Monaten).
* **‚Zu Unrecht nachträglich fortgesetzt‘ (§ 212 Z 8) und ‚erforderlicher Antrag fehlt‘ (Z 7):** Die Wertungen sind Eingaben.
* **‚Abs 1‘ und ‚Abs 6‘ des § 215:** Ein verspäteter oder von einem Nichtberechtigten eingebrachter Einspruch ist nach Abs 1 zurückzuweisen; liegt zugleich kein Fall der Abs 2 bis 4 vor, nennt auch Abs 6 den Einspruch als abzuweisen. Das Modell rechnet den Vorrang des Abs 1 als Lesart (ein unzulässiger Einspruch wird nicht in der Sache erledigt: `erledigungPflicht`, Satz `erledigung_unzulaessig_hat_vorrang`); zwischen den Gruppen der Abs 2 bis 4 ergänzt es keine Rangfolge (Abs 5: Erledigung je Anklagepunkt).
* **‚§ 212 Abs 5‘ in RL0000179:** Der Rechtssatz stützt die Unzulässigkeit der Teilzurückweisung bei Z 3 darauf, dass eine ‚§ 212 Abs 5 StPO entsprechende Regelung‘ fehle; der geltende § 212 hat keinen Absatz 5. Das Modell rechnet nur das Ergebnis des Rechtssatzes (keine Teilzurückweisung beim Einzelrichter) und stellt es der ausdrücklichen Regel des § 215 Abs 5 Satz 1 für das Oberlandesgericht gegenüber; welche Regelung der Rechtssatz meint, wurde nicht geprüft.
* **‚Gesetzliche Grundlage der Verbandsrechte‘:** RS0133393 und RS0133395 stützen das Einspruchsrecht des Verbandes auf § 15 Abs 1 Satz 2 und § 14 Abs 1 VbVG; das Modell rechnet die Rechtssätze und nicht die VbVG-Vorschriften (siehe `VbVG`).

## Befunde

* **Einspruchsgründe (`einspruchsgruende_beispiele`):** Der Einspruch steht zu, wenn mindestens einer der acht Gründe vorliegt; Z 2 nur, wenn die Verurteilung nicht einmal für möglich zu halten ist; Z 4 nur bei gravierenden Formgebrechen; der belangte Verband hat das Recht im gemeinsam geführten Verfahren.
* **Zustellung und Frist (`einspruch_frist_beispiele_stpo213`, `einspruch_zustellung_beispiele`):** vierzehn Tage ab Zustellung, in Haft ab der zuletzt bewirkten Zustellung; Ausfolgung an den Angeklagten, Zustellung an den Verteidiger.
* **Gericht und Oberlandesgericht (`einspruch_gericht_beispiele`, `einspruch_olg_beispiele`):** Rechtswirksamkeit, Vorlage, Anhörung, Haft, Rechtsmittel.
* **Erledigung (`einspruch_erledigung_beispiele`, `erledigung_unzulaessig_hat_vorrang`, `einspruch_z5_bruecke`, `einspruch_rechtsprechung_beispiele`):** Eine Erledigungsart je Gruppe von Gründen; die Rechtssätze zu Vorlage, Verweisung und Teilerledigung.

**Annahmen:** Alle Wertungen sind Eingaben.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 128 Mutanten, 117 gültig, 103 getötet, 14 überlebt, 11 ungültig. Die 14 Überlebenden vertauschen nur die Operanden von `Wertung.und` und `Wertung.oder` oder die Argumente von `fristende`; dazu `a < v` statt `a ≤ v` in `einspruchFristEnde` (bei gleichen Zustellungstagen ist das Ergebnis dasselbe); sie sind gleichwertig. Acht Definitionen haben keinen gültigen Mutanten (Aufzählungen und `if … then .besteht else .nichtGeregelt`). Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-08.md`).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: die Beurteilung der Zuständigkeitsbedenken im Einzelnen (Eingabe), die örtliche Zuständigkeit (Z 6; siehe `StPO.OertlicheZustaendigkeit`), die Bestimmung des zuständigen Gerichts nach § 38 und die Verweisung auf § 89 Abs 5 letzter Satz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 212, 213, 214, 215 StPO, OGH RS0142708, RS0132893, RS0133393, RS0133395, RS0130635, RS0128066, RS0125453, RS0124618, RS0124585, RS0125228, RS0132320, OLG Linz RL0000121, RL0000179, RL0000171, RL0000077 | `einspruchsgruende_beispiele`, `einspruch_frist_beispiele_stpo213`, `einspruch_zustellung_beispiele`, `einspruch_gericht_beispiele`, `einspruch_olg_beispiele`, `einspruch_erledigung_beispiele`, `erledigung_unzulaessig_hat_vorrang`, `einspruch_z5_bruecke`, `einspruch_rechtsprechung_beispiele`

namespace AustrianLawLean.StPO.EinspruchAnklageschrift

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Anklagetat Hauptverfahrensgericht zustaendigkeit muster)
open AustrianLawLean.StPO.Rechtsmittelgerichte (Rechtsmittelsache)
open AustrianLawLean.StPO.Haftverhandlung (Beschlussinhalt)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 212: Einspruchsgründe -/

/-- Wie weit eine Verurteilung des Angeklagten nach dem Tatverdacht für möglich zu halten ist (zu Z 2, RS0142708): nicht einmal möglich, möglich bei einer Aussicht unter fünfzig Prozent, oder bei mindestens fünfzig Prozent. -/
inductive Verurteilungsaussicht where
  | nichtEinmalMoeglich
  | moeglichAberUnterFuenfzigProzent
  | mindestensFuenfzigProzent
  deriving DecidableEq, Repr

/-- Die Lage für die Prüfung der Einspruchsgründe (Wertungen sind Eingaben). -/
structure Einspruchslage where
  /-- Z 1: Die zur Last gelegte Tat ist nicht mit gerichtlicher Strafe bedroht oder es liegt sonst ein Grund vor, der die Verurteilung aus rechtlichen Gründen ausschließt. -/
  rechtlicherGrundGegenVerurteilung : Wertung
  /-- Z 2: Der Sachverhalt ist hinreichend geklärt. -/
  sachverhaltHinreichendGeklaert : Wertung
  /-- Z 2: Die Aussicht auf Verurteilung nach Dringlichkeit und Gewicht des Tatverdachts. -/
  verurteilungsaussicht : Verurteilungsaussicht
  /-- Z 2: Von weiteren Ermittlungen ist eine Intensivierung des Verdachts zu erwarten. -/
  intensivierungDesVerdachtsZuErwarten : Wertung
  /-- Z 3: Der Sachverhalt ist nicht so weit geklärt, dass eine Verurteilung nahe liegt. -/
  sachverhaltNichtSoWeitGeklaert : Wertung
  /-- Z 4: Die Anklageschrift leidet sonst an wesentlichen formellen Mängeln (§ 211). -/
  wesentlicherFormmangel : Wertung
  /-- Z 5: Die Anklageschrift ruft ein sachlich nicht zuständiges Gericht an. -/
  sachlichUnzustaendig : Wertung
  /-- Z 6: Die Anklageschrift ruft ein örtlich nicht zuständiges Gericht an. -/
  oertlichUnzustaendig : Wertung
  /-- Z 7: Der erforderliche Antrag eines Berechtigten fehlt. -/
  erforderlicherAntragFehlt : Wertung
  /-- Z 8: Die Staatsanwaltschaft hat das Verfahren zu Unrecht nachträglich nach § 205 Abs 2 oder nach § 38 Abs 1 oder 1a SMG fortgesetzt. -/
  zuUnrechtFortgesetzt : Wertung

/-- Eine neutrale Lage für Beispiele: keiner der Gründe liegt vor, der Sachverhalt ist hinreichend geklärt, die Aussicht ist hoch. -/
def keinGrund : Einspruchslage :=
  { rechtlicherGrundGegenVerurteilung := .nein, sachverhaltHinreichendGeklaert := .ja, verurteilungsaussicht := .mindestensFuenfzigProzent,
    intensivierungDesVerdachtsZuErwarten := .nein, sachverhaltNichtSoWeitGeklaert := .nein, wesentlicherFormmangel := .nein,
    sachlichUnzustaendig := .nein, oertlichUnzustaendig := .nein, erforderlicherAntragFehlt := .nein, zuUnrechtFortgesetzt := .nein }

/-- § 212 Z 2 mit RS0142708: Dringlichkeit und Gewicht des Tatverdachts reichen trotz hinreichend geklärten Sachverhalts nicht aus, um eine Verurteilung auch nur für möglich zu halten, und von weiteren Ermittlungen ist eine Intensivierung des Verdachts nicht zu erwarten. Eine Verurteilungsaussicht unter fünfzig Prozent genügt nicht, solange eine Verurteilung möglich ist (RS0142708).
    * @key p212/z2 -/
def z2Verdacht (l : Einspruchslage) : Wertung :=
  Wertung.und (Wertung.und l.sachverhaltHinreichendGeklaert (Wertung.ofBool (l.verurteilungsaussicht = .nichtEinmalMoeglich)))
    (Wertung.nicht l.intensivierungDesVerdachtsZuErwarten)

/-- Beispiele für Formmängel nach RS0132893: die Individualisierung des Prozessgegenstands fehlt (Beschuldigter oder Tat nicht bezeichnet), Angaben zum angerufenen Gericht fehlen, die Anklagebegründung fehlt, ist inhaltsleer oder anhand des Akteninhalts nicht überprüfbar; sonstige Formmängel. -/
inductive Formmangel where
  | individualisierungFehlt
  | angabenZumGerichtFehlen
  | begruendungFehltOderInhaltsleerOderNichtUeberpruefbar
  | sonstiger
  deriving DecidableEq, Repr

/-- § 212 Z 4 mit RS0132893: Unter wesentlichen Mängeln sind nur gravierende Formgebrechen zu verstehen, die den Zweck der Anklageschrift hindern; die im Rechtssatz genannten Mängel sind solche (`ja`), bei sonstigen Formmängeln ist ‚gravierend‘ Eingabe.
    * @key p212/z4 -/
def wesentlicherFormmangel (m : Formmangel) (gravierend : Wertung) : Wertung :=
  match m with
  | .individualisierungFehlt | .angabenZumGerichtFehlen | .begruendungFehltOderInhaltsleerOderNichtUeberpruefbar => .ja
  | .sonstiger => gravierend

/-- § 212 Z 1 mit RL0000121 (OLG Linz): Der Strafaufhebungsgrund der tätigen Reue nach § 167 StGB ist als Einspruchsgrund nach Z 1 nur dann maßgeblich, wenn der Schaden freiwillig, rechtzeitig und vollständig gutgemacht wurde (notwendige Bedingung; sonst `ausgeschlossen`, sonst nicht geregelt).
    * @key p212/z1 -/
def taetigeReueMassgeblichFuerZ1 (freiwillig rechtzeitig vollstaendig : Wertung) : Ausgang :=
  vonWertungNotwendig (Wertung.und (Wertung.und freiwillig rechtzeitig) vollstaendig)

/-- Rechtsprechung (RL0000121): Eine freiwillige und rechtzeitige vertraglich vereinbarte Schadensgutmachung nur über einen Teil des verursachten Schadens ist keine Grundlage für eine teilweise Einstellung des Strafverfahrens (`ausgeschlossen`, wenn nur ein Teil des Schadens gutgemacht ist; sonst nicht geregelt).
    * Rechtsprechung zu § 212. -/
def teilweiseEinstellungDurchTeilgutmachung (nurTeilDesSchadensGutgemacht : Bool) : Ausgang :=
  if nurTeilDesSchadensGutgemacht then .ausgeschlossen else .nichtGeregelt

/-- § 212 Z 5: Die Anklageschrift ruft ein für die angeklagte Straftat sachlich nicht zuständiges Gericht an (Brücke zu `StPO.SachlicheZustaendigkeit.zustaendigkeit`: ist der Spruchkörper ausgeschlossen, `ja`; ist er zuständig, `nein`; sonst offen).
    * @key p212/z5 -/
def z5Sachlich (g : Hauptverfahrensgericht) (t : Anklagetat) : Wertung :=
  match zustaendigkeit g t with
  | .ausgeschlossen => .ja
  | .besteht => .nein
  | _ => .offen

/-- § 212 Satz 1 mit Z 1 bis 8: Gegen die Anklageschrift steht dem Angeklagten Einspruch zu, wenn einer der Gründe vorliegt (hinreichend: `besteht`, sonst nicht geregelt). Z 5 gibt die Eingabe sachlichUnzustaendig der Lage wieder; sie kann aus `z5Sachlich` gerechnet werden (Brückensatz `einspruch_z5_bruecke`).
    * @key p212/t1/satz1
    * @key p212/z3
    * @key p212/z6
    * @key p212/z7
    * @key p212/z8 -/
def einspruchZu (l : Einspruchslage) : Ausgang :=
  vonWertungHinreichend
    (Wertung.oder (Wertung.oder (Wertung.oder l.rechtlicherGrundGegenVerurteilung (z2Verdacht l)) (Wertung.oder l.sachverhaltNichtSoWeitGeklaert l.wesentlicherFormmangel))
      (Wertung.oder (Wertung.oder l.sachlichUnzustaendig l.oertlichUnzustaendig) (Wertung.oder l.erforderlicherAntragFehlt l.zuUnrechtFortgesetzt)))

/-- Wer Einspruch erheben kann: der Angeklagte, der belangte Verband im gemeinsam geführten Verfahren (RS0133393), sonstige Personen. -/
inductive Einspruchsberechtigter where
  | angeklagter
  | belangterVerband
  | sonstiger
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0133393) zu § 212 und § 213 Abs 2 Satz 1: In nach § 15 Abs 1 Satz 1 VbVG gemeinsam geführten Verfahren kommt das Recht, Einspruch gegen die Anklageschrift zu erheben, auch dem belangten Verband zu; dem Angeklagten steht es nach § 212 zu; für sonstige Personen sagt der Text nichts.
    * Rechtsprechung zu § 212 und § 213. -/
def einspruchsberechtigt (b : Einspruchsberechtigter) (gemeinsamGefuehrtNachVbVG : Bool) : Ausgang :=
  match b with
  | .angeklagter => .besteht
  | .belangterVerband => if gemeinsamGefuehrtNachVbVG then .besteht else .nichtGeregelt
  | .sonstiger => .nichtGeregelt

/-- Die Rechte im gemeinsamen Verfahren nach RS0133395: das Gebot der gemeinsamen Führung und die Rechte des Beschuldigten für den belangten Verband. -/
inductive Verbandsrecht where
  | gemeinsameFuehrung
  | rechteDesBeschuldigten
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0133395): Das grundsätzliche Gebot, die Hauptverfahren gemeinsam zu führen (§ 15 Abs 1 Satz 1 VbVG), besteht, wenn der Antrag auf Verhängung einer Verbandsgeldbuße (§ 21 Abs 2 VbVG) mit der Anklage einer natürlichen Person wegen der Straftat verbunden ist, für die der Verband verantwortlich sein soll; in diesem Fall kommen dem belangten Verband auch im Verfahren gegen die natürliche Person die Rechte des Beschuldigten zu (`besteht`, sonst nicht geregelt).
    * Rechtsprechung zu § 212 und § 213. -/
def verbandImGemeinsamenVerfahren (antragVerbundenMitAnklageDerNatuerlichenPerson : Bool) (r : Verbandsrecht) : Ausgang :=
  match r with
  | .gemeinsameFuehrung | .rechteDesBeschuldigten => if antragVerbundenMitAnklageDerNatuerlichenPerson then .besteht else .nichtGeregelt

/-! ## § 213 Abs 1 bis 3: Zustellung und Frist -/

/-- Was dem Angeklagten oder Verteidiger zugegangen ist (zu RS0130635). -/
inductive Zustellgegenstand where
  | anklageschrift
  | aktenkopieOhneKommentar
  deriving DecidableEq, Repr

/-- § 213 Abs 1 mit RS0130635: Das Gericht hat die Anklageschrift dem Angeklagten zuzustellen; die kommentarlose Zustellung einer kompletten Aktenkopie an den nach § 61 Abs 2 bestellten Verteidiger bewirkt keine Zustellung der Anklageschrift (`ausgeschlossen`); die Zustellung der Anklageschrift selbst ist die Zustellung nach Abs 1 (`besteht`).
    * @key p213/abs1 -/
def zustellungAnklageschriftBewirkt : Zustellgegenstand → Ausgang
  | .anklageschrift => .besteht
  | .aktenkopieOhneKommentar => .ausgeschlossen

/-- Die Tätigkeit eines Richters, an die die Ausgeschlossenheit nach § 43 Abs 4 anknüpfen soll (zu RS0128066). -/
inductive Taetigkeit where
  | anordnungDerZustellungDerAnklageschrift
  | sonstige
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0128066): Die Anordnung der Zustellung der Anklageschrift ist eine zwingend vorgesehene Verfügung rein formeller Art und keine ermittlungs- oder erkennungsrichterliche Tätigkeit; sie begründet keine Ausgeschlossenheit des Richters nach § 43 Abs 4 (`ausgeschlossen`); für sonstige Tätigkeiten sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 213 Abs 1. -/
def begruendetAusgeschlossenheit : Taetigkeit → Ausgang
  | .anordnungDerZustellungDerAnklageschrift => .ausgeschlossen
  | .sonstige => .nichtGeregelt

/-- Rechtsprechung (RL0000171): Ein nach der Aktenlage bevollmächtigter Verteidiger ist so lange als bestellter Vertreter anzusehen, als dem Gericht die Kündigung oder der Widerruf der Vollmacht nicht bekannt gegeben wird (`besteht`, solange die Vollmacht bekannt und nicht gekündigt ist; sonst nicht geregelt).
    * Rechtsprechung zu § 213. -/
def alsBestellterVertreterAnzusehen (nachAktenlageBevollmaechtigt kuendigungOderWiderrufBekanntGegeben : Bool) : Ausgang :=
  if nachAktenlageBevollmaechtigt && !kuendigungOderWiderrufBekanntGegeben then .besteht else .nichtGeregelt

/-- § 213 Abs 2 Satz 1 und Abs 3, Frist: Der Einspruch ist binnen 14 Tagen zu erheben; die Frist beginnt mit der Zustellung der Anklageschrift an den Angeklagten, in Haft (oder bei gleichzeitiger Verhaftung) mit der zuletzt bewirkten Zustellung an Angeklagten und Verteidiger. `none`, solange eine der nötigen Zustellungen aussteht. Fristen über `StPO.Fristberechnung84.fristende`.
    * @key p213/abs2/satz1
    * @key p213/abs3 -/
def einspruchFristEnde (k : Fristkalender) (inHaftOderZugleichVerhaftet : Bool) (zustellungAnAngeklagten zustellungAnVerteidiger : Option Tag) : Option Ende :=
  if inHaftOderZugleichVerhaftet then
    match zustellungAnAngeklagten, zustellungAnVerteidiger with
    | some a, some v => some (.am (fristende k (if a ≤ v then v else a) 14))
    | _, _ => none
  else
    match zustellungAnAngeklagten with
    | some a => some (.am (fristende k a 14))
    | none => none

/-- Ob der Einspruch am gegebenen Tag rechtzeitig bei Gericht eingebracht ist: `ja` bis zum letzten Tag, `nein` danach, `offen`, solange eine nötige Zustellung aussteht.
    * @key p213/abs2/satz1 -/
def einspruchRechtzeitig (k : Fristkalender) (inHaftOderZugleichVerhaftet : Bool) (zustellungAnAngeklagten zustellungAnVerteidiger : Option Tag) (eingang : Tag) : Wertung :=
  match einspruchFristEnde k inHaftOderZugleichVerhaftet zustellungAnAngeklagten zustellungAnVerteidiger with
  | some e => e.rechtzeitig eingang
  | none => .offen

/-- Worüber der Angeklagte bei der Zustellung zu informieren ist (Abs 2 Satz 2). -/
inductive Information where
  | einspruchsrecht
  | verteidigungsvorschriften
  deriving DecidableEq, Repr

/-- § 213 Abs 2 Satz 2: Der Angeklagte ist über sein Einspruchsrecht ebenso zu informieren wie über die seine Verteidigung betreffenden Vorschriften (Pflicht bei der Zustellung der Anklageschrift; ohne Zustellung nicht geregelt: `none`).
    * @key p213/abs2/satz2 -/
def zuInformierenUeber (anklageschriftZugestellt : Bool) : Option (List Information) :=
  if anklageschriftZugestellt then some [.einspruchsrecht, .verteidigungsvorschriften] else none

/-- Die Zustellungsart nach Abs 3: Ausfolgung oder Zustellung. -/
inductive Zustellungsart where
  | ausfolgung
  | zustellung
  deriving DecidableEq, Repr

/-- Die Empfänger nach Abs 3: Angeklagter oder Verteidiger. -/
inductive Empfaenger where
  | angeklagter
  | verteidiger
  deriving DecidableEq, Repr

/-- § 213 Abs 3 erster Teil: Befindet sich der Angeklagte zum Zeitpunkt des Einbringens der Anklage in Haft oder wird er zugleich verhaftet, so ist die Anklageschrift, gegebenenfalls mit der Anordnung der Festnahme, sogleich ihm auszufolgen und seinem Verteidiger zuzustellen (Pflicht, `besteht`; Ausfolgung an den Angeklagten, Zustellung an den Verteidiger; andere Kombinationen nicht geregelt).
    * @key p213/abs3 -/
def sogleichAuszufolgen (inHaftOderZugleichVerhaftet : Bool) (e : Empfaenger) (a : Zustellungsart) : Ausgang :=
  if !inHaftOderZugleichVerhaftet then .nichtGeregelt
  else
    match e, a with
    | .angeklagter, .ausfolgung => .besteht
    | .verteidiger, .zustellung => .besteht
    | _, _ => .nichtGeregelt

/-! ## § 213 Abs 4 bis 6: Rechtswirksamkeit und Vorlage -/

/-- Welche Entscheidung die Rechtswirksamkeit der Anklageschrift feststellt: der Beschluss des Gerichts nach § 213 Abs 4 oder die Entscheidung des Oberlandesgerichts nach § 215 Abs 6. -/
inductive Feststellung where
  | nach213Abs4
  | nach215Abs6
  deriving DecidableEq, Repr

/-- § 213 Abs 4 Satz 1: Verzichtet der Angeklagte auf einen Einspruch oder erhebt er ihn nicht fristgerecht, so hat das Gericht, sofern es keine Bedenken gegen seine Zuständigkeit hat, mit Beschluss festzustellen, dass die Anklageschrift rechtswirksam sei, und ohne Verzug die Hauptverhandlung anzuordnen (Pflichten, hinreichende Bedingungen).
    * @key p213/abs4/satz1 -/
def feststellungUndAnordnung (verzichtOderNichtFristgerecht bedenkenGegenZustaendigkeit : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und verzichtOderNichtFristgerecht (Wertung.nicht bedenkenGegenZustaendigkeit))

/-- § 213 Abs 4 Satz 2: § 199 bleibt unberührt: Das Gericht kann das Verfahren auch nach der Feststellung der Rechtswirksamkeit nach § 199 einstellen; die Feststellung steht dem nicht entgegen (nicht geregelt, ob die Voraussetzungen vorliegen).
    * @key p213/abs4/satz2 -/
def einstellungNach199Moeglich (anklageschriftRechtswirksam : Bool) (voraussetzungenNach199 : Wertung) : Ausgang :=
  if anklageschriftRechtswirksam then vonWertungHinreichend voraussetzungenNach199 else .nichtGeregelt

/-- Die zwei Lesarten, was die Feststellung nach § 213 Abs 4 für die Rechtswirksamkeit bewirkt (siehe Spannungen). -/
inductive Lesart where
  | wortlaut
  | rechtssatz
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0125453) und § 213 Abs 4 Satz 1: Nach dem Rechtssatz bewirkt die nicht anfechtbare Entscheidung nach § 213 Abs 4 anders als die Entscheidung des Oberlandesgerichts nach § 215 Abs 6 nicht die Rechtswirksamkeit der Anklageschrift (`ausgeschlossen`); nach dem Wortlaut stellt der Beschluss die Rechtswirksamkeit fest (`besteht`). Die Entscheidung nach § 215 Abs 6 bewirkt sie in beiden Lesarten.
    * @key p213/abs4/satz1 -/
def rechtswirksamkeitBewirkt (l : Lesart) (f : Feststellung) : Ausgang :=
  match l, f with
  | _, .nach215Abs6 => .besteht
  | .wortlaut, .nach213Abs4 => .besteht
  | .rechtssatz, .nach213Abs4 => .ausgeschlossen

/-- § 213 Abs 5: Sobald die Anklageschrift rechtswirksam geworden ist, kann die örtliche Unzuständigkeit des Gerichts des Hauptverfahrens nicht mehr geltend gemacht werden (`ausgeschlossen` ab der Rechtswirksamkeit; davor nicht geregelt). Ob die Feststellung nach Abs 4 die Rechtswirksamkeit bewirkt, folgt aus der Lesart (`rechtswirksamkeitBewirkt`).
    * @key p213/abs5 -/
def sperreOertlicheUnzustaendigkeit (l : Lesart) (festgestellt : Feststellung) (feststellungErgangen : Bool) : Ausgang :=
  if feststellungErgangen && rechtswirksamkeitBewirkt l festgestellt = .besteht then .ausgeschlossen else .nichtGeregelt

/-- Was ein Begehren nach § 213 Abs 6 Satz 2 auslöst. -/
inductive Vorlageanlass where
  | einspruch
  | zustaendigkeitsbedenkenOhneEinspruch
  deriving DecidableEq, Repr

/-- § 213 Abs 6 Satz 3: Für ein solches Begehren (die Mitteilung der Bedenken gegen die Zuständigkeit) gelten die Vorschriften über den Einspruch sinngemäß (§§ 214 und 215: Anhörung der Oberstaatsanwaltschaft, Entscheidung in nicht öffentlicher Sitzung, Erledigung durch das Oberlandesgericht; `besteht`, wenn eine Vorlage erfolgt; sonst nicht geregelt).
    * @key p213/abs6/satz3 -/
def einspruchsvorschriftenGelten (a : Vorlageanlass) (vorgelegt : Bool) : Ausgang :=
  match a with
  | .einspruch | .zustaendigkeitsbedenkenOhneEinspruch => if vorgelegt then .besteht else .nichtGeregelt

/-- § 213 Abs 6 Satz 1 und Satz 2 mit RS0125453: Ein Einspruch ist dem Oberlandesgericht vorzulegen; hat das Gericht Bedenken gegen seine Zuständigkeit, so hat es diese dem Oberlandesgericht unter Angabe der Gründe mitzuteilen, auch ohne Einspruch. Hat das Gericht schon mit Beschluss nach Abs 4 die Rechtswirksamkeit festgestellt, hindert es das an der Mitteilung (RS0125453; `nichtGeregelt`).
    * @key p213/abs6/satz1
    * @key p213/abs6/satz2 -/
def vorlageAnOberlandesgericht (einspruchErhoben : Bool) (bedenkenGegenZustaendigkeit : Wertung) (beschlussNachAbs4Ergangen : Bool) : Ausgang :=
  if einspruchErhoben then .besteht
  else vonWertungHinreichend (Wertung.und bedenkenGegenZustaendigkeit (Wertung.ofBool !beschlussNachAbs4Ergangen))

/-- Was das Gericht in der Mitteilung nach Abs 6 Satz 2 vorbringen kann (RL0000171). -/
inductive Bedenken where
  | zustaendigkeit
  | nurNachZ1
  deriving DecidableEq, Repr

/-- Rechtsprechung (RL0000171): Im kollegialgerichtlichen Verfahren kann der Vorsitzende nach § 213 Abs 6 nur Bedenken gegen die Zuständigkeit dem Oberlandesgericht vorlegen; ausschließlich nach § 212 Z 1 geäußerte Bedenken sind nicht zulässig (`ausgeschlossen`).
    * Rechtsprechung zu § 213 Abs 6. -/
def bedenkenVorlegbar (imKollegialgerichtlichenVerfahren : Bool) (b : Bedenken) : Ausgang :=
  if !imKollegialgerichtlichenVerfahren then .nichtGeregelt
  else
    match b with
    | .zustaendigkeit => .besteht
    | .nurNachZ1 => .ausgeschlossen

/-- Rechtsprechung (RS0125453): Solange kein Beschluss nach § 213 Abs 4 getroffen wurde, hat das Gericht bei Zuständigkeitsbedenken nach § 213 Abs 6 vorzugehen, der dem § 38 vorgeht; eine Entscheidung nach § 38 über den Kompetenzkonflikt von Landesgerichten als Schöffen- oder Geschworenengericht setzt die Feststellung der Rechtswirksamkeit nach § 213 Abs 4 oder § 215 Abs 6 voraus (notwendige Bedingung: sonst `ausgeschlossen`, sonst nicht geregelt).
    * Rechtsprechung zu § 213 Abs 6. -/
def kompetenzkonfliktNach38Moeglich (rechtswirksamkeitFestgestellt : Wertung) : Ausgang :=
  vonWertungNotwendig rechtswirksamkeitFestgestellt

/-! ## § 214: Verfahren vor dem Oberlandesgericht -/

/-- § 214 Abs 1 Satz 1: Das Oberlandesgericht hat der Oberstaatsanwaltschaft Gelegenheit zu geben, sich zum Einspruch zu äußern (Pflicht, `besteht`; andere Stellen sind nicht genannt).
    * @key p214/abs1/satz1 -/
def gelegenheitZurAeusserung (s : Stelle) (einspruchVorgelegt : Bool) : Ausgang :=
  if s = .oberstaatsanwaltschaft && einspruchVorgelegt then .besteht else .nichtGeregelt

/-- § 214 Abs 1 Satz 2, erster Teil: Das Oberlandesgericht hat über den Einspruch in nicht öffentlicher Sitzung zu entscheiden (`besteht`, wenn über einen Einspruch entschieden wird; sonst nicht geregelt).
    * @key p214/abs1/satz2 -/
def nichtOeffentlicheSitzung (ueberEinspruchEntschieden : Bool) : Ausgang :=
  if ueberEinspruchEntschieden then .besteht else .nichtGeregelt

/-- Die Beschlüsse, gegen die nach § 214 Abs 1 Satz 2 und RS0124618 kein Rechtsmittel zusteht. -/
inductive Beschluss where
  | entscheidungUeberEinspruch
  | wiedereinsetzungDesBeschwerdeOderBerufungsgerichts
  | wiedereinsetzungImAnklageeinspruch
  | wiedereinsetzungImFortfuehrungsantrag
  | sonstiger
  deriving DecidableEq, Repr

/-- § 214 Abs 1 Satz 2, zweiter Teil, und RS0124618: Gegen die Entscheidung des Oberlandesgerichts steht ein Rechtsmittel nicht zu (`ausgeschlossen`); dasselbe gilt für den vom Beschwerde- oder Berufungsgericht gefassten Beschluss über die Wiedereinsetzung (§ 364 Abs 1) und für ihn bei Fortführungsantrag und Anklageeinspruch; für sonstige Beschlüsse sagt die Regel nichts.
    * @key p214/abs1/satz2 -/
def rechtsmittelGegenBeschluss : Beschluss → Ausgang
  | .entscheidungUeberEinspruch | .wiedereinsetzungDesBeschwerdeOderBerufungsgerichts
  | .wiedereinsetzungImAnklageeinspruch | .wiedereinsetzungImFortfuehrungsantrag => .ausgeschlossen
  | .sonstiger => .nichtGeregelt

/-- § 214 Abs 2: Treffen dieselben Gründe auch auf eine Person zu, die keinen Einspruch erhoben hat, so hat das Oberlandesgericht so vorzugehen, als ob ein solcher Einspruch vorläge (Pflicht, hinreichende Bedingung: Wertung der Gleichheit der Gründe).
    * @key p214/abs2 -/
def einspruchWirdUnterstellt (keinEinspruchErhoben : Bool) (selbeGruendeTreffenZu : Wertung) : Ausgang :=
  if keinEinspruchErhoben then vonWertungHinreichend selbeGruendeTreffenZu else .nichtGeregelt

/-- § 214 Abs 3 Satz 1 mit RL0000077 (OLG Linz): Wird der Einspruch von einem Angeklagten erhoben, der sich in Untersuchungshaft befindet, so hat das Oberlandesgericht von Amts wegen über die Haft zu entscheiden; auch dann, wenn kein Anklageeinspruch erhoben wurde, aber das Oberlandesgericht wegen erstgerichtlicher Bedenken die Zuständigkeit zu prüfen hat (`besteht`, sonst nicht geregelt).
    * @key p214/abs3/satz1 -/
def haftentscheidungVonAmtswegen (inUntersuchungshaft einspruchErhoben olgPruefungWegenBedenkenDesErstgerichts : Bool) : Ausgang :=
  if inUntersuchungshaft && (einspruchErhoben || olgPruefungWegenBedenkenDesErstgerichts) then .besteht else .nichtGeregelt

/-- § 214 Abs 3 Satz 2: Beschließt das Oberlandesgericht die Fortsetzung der Haft, so gilt § 174 Abs 3 Z 1 bis 5 sinngemäß: Der Beschluss enthält die Angaben der Z 1 bis 5 (`besteht`); die Z 6 bis 8 sind nicht genannt (nicht geregelt, kein ‚nur‘). Brücke zu `StPO.Haftverhandlung.Beschlussinhalt`.
    * @key p214/abs3/satz2 -/
def gilt174Abs3Z1bis5 : Beschlussinhalt → Ausgang
  | .namenUndPersonenangaben | .strafbareHandlung | .haftgrund | .bestimmteTatsachen | .wirksamkeitsmitteilung => .besteht
  | .verstaendigungsmoeglichkeit | .verteidigerpflichtMitteilung | .beschwerdeUndEnthaftungsantrag => .nichtGeregelt

/-! ## § 215: Entscheidung des Oberlandesgerichts -/

/-- Die Erledigungsarten des Oberlandesgerichts nach § 215. -/
inductive Erledigung where
  | unzulaessigZurueckweisen
  | verfahrenEinstellen
  | anklageschriftZurueckweisen
  | sacheZuweisen
  | einspruchAbweisen
  deriving DecidableEq, Repr

/-- Die Lage für die Erledigung: die Einspruchsgründe (Wertungen aus `Einspruchslage`) und die Zulässigkeit. -/
structure Erledigungslage where
  lage : Einspruchslage
  verspaetet : Wertung
  nichtBerechtigt : Wertung

/-- § 215 Abs 1, 2, 3, 4 Satz 1 und Abs 6: Das Oberlandesgericht weist verspätete Einsprüche und solche von nicht berechtigten Personen als unzulässig zurück (Abs 1); in den Fällen des § 212 Z 1, 2 und 7 gibt es dem Einspruch Folge und stellt das Verfahren ein (Abs 2); in den Fällen der Z 3, 4 und 8 weist es die Anklageschrift zurück (Abs 3); in den Fällen der Z 5 und 6 weist es die Sache dem zuständigen Gericht zu (Abs 4 Satz 1); liegt keiner der Fälle der Abs 2 bis 4 vor, weist es den Einspruch ab (Abs 6). Pflichten, hinreichende Bedingungen. Rangfolge (Lesart aus dem Aufbau des § 215: ein unzulässiger Einspruch wird nicht in der Sache erledigt): Ist der Einspruch verspätet oder von einem Nichtberechtigten eingebracht (`ja`), besteht nur die Zurückweisung als unzulässig, die Erledigungen in der Sache sind `ausgeschlossen`; ist das offen, bleiben sie `offen`, soweit sie sonst bestünden oder offen wären (Satz `erledigung_unzulaessig_hat_vorrang`). Treffen Gründe aus verschiedenen Gruppen der Abs 2 bis 4 zusammen, besteht jede der betroffenen Erledigungen für ihren Teil (Abs 5 lässt die Erledigung je Anklagepunkt zu).
    * @key p215/abs1
    * @key p215/abs2
    * @key p215/abs3
    * @key p215/abs4/satz1
    * @key p215/abs6 -/
def erledigungPflicht (l : Erledigungslage) (e : Erledigung) : Ausgang :=
  let z := l.lage
  let z127 := Wertung.oder (Wertung.oder z.rechtlicherGrundGegenVerurteilung (z2Verdacht z)) z.erforderlicherAntragFehlt
  let z348 := Wertung.oder (Wertung.oder z.sachverhaltNichtSoWeitGeklaert z.wesentlicherFormmangel) z.zuUnrechtFortgesetzt
  let z56 := Wertung.oder z.sachlichUnzustaendig z.oertlichUnzustaendig
  let abs1 := Wertung.oder l.verspaetet l.nichtBerechtigt
  let inDerSache : Ausgang :=
    match e with
    | .unzulaessigZurueckweisen => .nichtGeregelt
    | .verfahrenEinstellen => vonWertungHinreichend z127
    | .anklageschriftZurueckweisen => vonWertungHinreichend z348
    | .sacheZuweisen => vonWertungHinreichend z56
    | .einspruchAbweisen => vonWertungHinreichend (Wertung.nicht (Wertung.oder (Wertung.oder z127 z348) z56))
  match e with
  | .unzulaessigZurueckweisen => vonWertungHinreichend abs1
  | _ =>
    match abs1 with
    | .ja => .ausgeschlossen
    | .nein => inDerSache
    | .offen => if inDerSache = .nichtGeregelt then .nichtGeregelt else .offen

/-- § 215 Abs 3 Schlussteil: Durch die Zurückweisung der Anklageschrift wird das Hauptverfahren beendet und das Ermittlungsverfahren wieder eröffnet; für die anderen Erledigungen sagt § 215 nichts über den Abschnitt (`none`).
    * @key p215/abs3 -/
def abschnittNachErledigung : Erledigung → Option Verfahrensabschnitt
  | .anklageschriftZurueckweisen => some .ermittlungsverfahren
  | _ => none

/-- § 215 Abs 4 Satz 2: Hält das Oberlandesgericht es für möglich, dass ein im Sprengel eines anderen Oberlandesgerichts liegendes Gericht zuständig sei, so legt es den Einspruch dem Obersten Gerichtshof vor, der zunächst die Frage der Zuständigkeit zu klären hat (Pflicht, hinreichend bei Z 5 oder 6 und einem möglichen Gericht im Sprengel eines anderen Oberlandesgerichts; Wertung ist Eingabe).
    * @key p215/abs4/satz2 -/
def vorlageAnObersten (z5OderZ6 haeltAndereOlgSprengelFuerMoeglichZustaendig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und z5OderZ6 haeltAndereOlgSprengelFuerMoeglichZustaendig)

/-- Rechtsprechung (RS0124585): Das dem angerufenen Gericht übergeordnete Oberlandesgericht hat vor einem Ausspruch nach § 215 Abs 4 Satz 1 oder der Vorlage nach Satz 2 stets zu prüfen, ob nicht einer der in § 212 Z 1 bis 4 genannten Mängel vorliegt; erst wenn diese Prüfung mit negativem Ergebnis abgeschlossen ist, kommt eine Entscheidung des Obersten Gerichtshofs in Betracht (notwendige Bedingung: sonst `ausgeschlossen`, sonst nicht geregelt).
    * Rechtsprechung zu § 215 Abs 4. -/
def entscheidungOghMoeglich (pruefungZ1bis4MitNegativemErgebnisAbgeschlossen : Wertung) : Ausgang :=
  vonWertungNotwendig pruefungZ1bis4MitNegativemErgebnisAbgeschlossen

/-- Rechtsprechung (RS0124585): Das vom Obersten Gerichtshof angerufene andere Oberlandesgericht ist an das bloß vorläufige negative Ergebnis der Prüfung durch das dem angerufenen Gericht übergeordnete Oberlandesgericht und an die für den Nichtigkeitsgrund des § 281a entscheidenden Verdachtsannahmen nicht gebunden (`ausgeschlossen`).
    * Rechtsprechung zu § 215 Abs 4. -/
def bindungAnVorlaeufigesErgebnis (befasstAufVorlageDesOgh : Bool) : Ausgang :=
  if befasstAufVorlageDesOgh then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0125228): Bei Übermittlung der Sache an ein anderes Oberlandesgericht bestehen keine Bedenken gegen eine pauschale Verweisung auf die Begründung des zur vorläufigen Prüfung aufgerufenen Oberlandesgerichts, soweit das dann erstmals befasste Gericht dessen Beurteilung teilt (`besteht`, wenn es sie teilt; sonst nicht geregelt).
    * Rechtsprechung zu § 215 Abs 4. -/
def pauschaleVerweisungZulaessig (teiltDieBeurteilung : Wertung) : Ausgang :=
  vonWertungHinreichend teiltDieBeurteilung

/-- Die Fragen, die der Oberste Gerichtshof bei beschränkter Vorlage prüft (RS0132320). -/
inductive Pruefpunkt where
  | vorgangsweiseWiderspricht37Abs1
  | anderesOlgFuerVorgelegtenTeilZustaendig
  | uebrigeVerfahrensteile
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0132320): Beschränkt das Oberlandesgericht die Vorlage auf einen Teil des Verfahrens, hat der Oberste Gerichtshof die Zuständigkeit ausschließlich für diesen Teil zu klären: er prüft, ob (1) die Vorgangsweise des Oberlandesgerichts § 37 Abs 1 widersprach, und bei Verneinung dieser Frage, ob (2) für den Teil ein nicht im Sprengel des vorlegenden Oberlandesgerichts gelegenes Gericht zuständig ist; nicht zu prüfen ist, ob Letzteres auch auf die übrigen Teile zutrifft (`ausgeschlossen`). Ohne Beschränkung sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 215 Abs 4 Satz 2. -/
def oghPrueft (vorlageBeschraenkt : Bool) (frage1Verneint : Wertung) : Pruefpunkt → Ausgang
  | .vorgangsweiseWiderspricht37Abs1 => if vorlageBeschraenkt then .besteht else .nichtGeregelt
  | .anderesOlgFuerVorgelegtenTeilZustaendig => if vorlageBeschraenkt then vonWertungHinreichend frage1Verneint else .nichtGeregelt
  | .uebrigeVerfahrensteile => if vorlageBeschraenkt then .ausgeschlossen else .nichtGeregelt

/-- Das Verfahren, in dem über den Einspruch oder das Gegenstück beim Einzelrichter zu entscheiden ist (zu RL0000179). -/
inductive Verfahrensart where
  | anklageschriftVorOlg
  | strafantragBeimEinzelrichter
  deriving DecidableEq, Repr

/-- § 215 Abs 5 Satz 1 und RL0000179: Das Oberlandesgericht kann auch einzelne Anklagepunkte teils auf die eine, teils auf die andere Art erledigen (Ermächtigung, `besteht`, bei mehreren Anklagepunkten); beim Einzelrichter ist nach RL0000179 die teilweise Zurückweisung eines Strafantrags wegen Z 3 unzulässig, er hat den gesamten Strafantrag zurückzuweisen (`ausgeschlossen`, nur Z 3).
    * @key p215/abs5/satz1 -/
def teilweiseErledigungMoeglich (v : Verfahrensart) (mehrereAnklagepunkte nurZ3 : Bool) : Ausgang :=
  match v with
  | .anklageschriftVorOlg => if mehrereAnklagepunkte then .besteht else .nichtGeregelt
  | .strafantragBeimEinzelrichter => if mehrereAnklagepunkte && nurZ3 then .ausgeschlossen else .nichtGeregelt

/-- § 215 Abs 5 Satz 2: Mit seiner Begründung darf das Oberlandesgericht der Entscheidung des erkennenden Gerichts in der Hauptsache nicht vorgreifen (`ausgeschlossen`, wenn die Begründung vorgreift; sonst nicht geregelt).
    * @key p215/abs5/satz2 -/
def begruendungVorgreifend (greiftHauptsacheVor : Bool) : Ausgang :=
  if greiftHauptsacheVor then .ausgeschlossen else .nichtGeregelt

/-! ## Beispiele -/

/-- Beispiele zu § 212 und den Rechtssätzen zu den Einspruchsgründen. -/
theorem einspruchsgruende_beispiele :
    einspruchZu keinGrund = .nichtGeregelt ∧
    einspruchZu { keinGrund with rechtlicherGrundGegenVerurteilung := .ja } = .besteht ∧
    einspruchZu { keinGrund with sachverhaltNichtSoWeitGeklaert := .ja } = .besteht ∧
    einspruchZu { keinGrund with wesentlicherFormmangel := .ja } = .besteht ∧
    einspruchZu { keinGrund with sachlichUnzustaendig := .ja } = .besteht ∧
    einspruchZu { keinGrund with oertlichUnzustaendig := .ja } = .besteht ∧
    einspruchZu { keinGrund with erforderlicherAntragFehlt := .ja } = .besteht ∧
    einspruchZu { keinGrund with zuUnrechtFortgesetzt := .ja } = .besteht ∧
    einspruchZu { keinGrund with verurteilungsaussicht := .nichtEinmalMoeglich } = .besteht ∧
    einspruchZu { keinGrund with verurteilungsaussicht := .moeglichAberUnterFuenfzigProzent } = .nichtGeregelt ∧
    einspruchZu { keinGrund with oertlichUnzustaendig := .offen } = .offen ∧
    z2Verdacht { keinGrund with verurteilungsaussicht := .nichtEinmalMoeglich } = .ja ∧
    z2Verdacht { keinGrund with verurteilungsaussicht := .nichtEinmalMoeglich, intensivierungDesVerdachtsZuErwarten := .ja } = .nein ∧
    z2Verdacht { keinGrund with verurteilungsaussicht := .nichtEinmalMoeglich, sachverhaltHinreichendGeklaert := .nein } = .nein ∧
    z2Verdacht { keinGrund with verurteilungsaussicht := .moeglichAberUnterFuenfzigProzent } = .nein ∧
    wesentlicherFormmangel .individualisierungFehlt .nein = .ja ∧ wesentlicherFormmangel .angabenZumGerichtFehlen .nein = .ja ∧
    wesentlicherFormmangel .begruendungFehltOderInhaltsleerOderNichtUeberpruefbar .nein = .ja ∧
    wesentlicherFormmangel .sonstiger .nein = .nein ∧ wesentlicherFormmangel .sonstiger .offen = .offen ∧
    z5Sachlich .bezirksgericht { muster (.freiheitsstrafeMonate 0 9) with ausnuetzungAmtsstellung := .offen } = .offen ∧
    z5Sachlich .bezirksgericht (muster .lebenslang) = .ja ∧ z5Sachlich .geschworenengericht (muster .lebenslang) = .nein ∧
    taetigeReueMassgeblichFuerZ1 .ja .ja .ja = .nichtGeregelt ∧ taetigeReueMassgeblichFuerZ1 .ja .ja .nein = .ausgeschlossen ∧
    taetigeReueMassgeblichFuerZ1 .ja .nein .ja = .ausgeschlossen ∧ taetigeReueMassgeblichFuerZ1 .nein .ja .ja = .ausgeschlossen ∧
    taetigeReueMassgeblichFuerZ1 .ja .ja .offen = .offen ∧
    teilweiseEinstellungDurchTeilgutmachung true = .ausgeschlossen ∧ teilweiseEinstellungDurchTeilgutmachung false = .nichtGeregelt ∧
    einspruchsberechtigt .angeklagter false = .besteht ∧ einspruchsberechtigt .belangterVerband true = .besteht ∧
    einspruchsberechtigt .belangterVerband false = .nichtGeregelt ∧ einspruchsberechtigt .sonstiger true = .nichtGeregelt ∧
    verbandImGemeinsamenVerfahren true .gemeinsameFuehrung = .besteht ∧ verbandImGemeinsamenVerfahren true .rechteDesBeschuldigten = .besteht ∧
    verbandImGemeinsamenVerfahren false .gemeinsameFuehrung = .nichtGeregelt ∧ verbandImGemeinsamenVerfahren false .rechteDesBeschuldigten = .nichtGeregelt := by
  decide

/-- Beispiele zur Frist des Einspruchs (Kalender `argKalender .offen`): Zustellung am Donnerstag, 10. Dezember 2026, Ende Donnerstag, 24. Dezember 2026; in Haft mit Zustellung an den Verteidiger am 14. Dezember das Ende am Montag, 28. Dezember 2026; solange eine Zustellung aussteht, ist das Ende offen. -/
theorem einspruch_frist_beispiele_stpo213 :
    einspruchFristEnde (argKalender .offen) false (some (tagNr 2026 12 10)) none = some (.am (tagNr 2026 12 24)) ∧
    einspruchFristEnde (argKalender .offen) false none (some (tagNr 2026 12 10)) = none ∧
    einspruchFristEnde (argKalender .offen) true (some (tagNr 2026 12 10)) (some (tagNr 2026 12 14)) = some (.am (tagNr 2026 12 28)) ∧
    einspruchFristEnde (argKalender .offen) true (some (tagNr 2026 12 14)) (some (tagNr 2026 12 10)) = some (.am (tagNr 2026 12 28)) ∧
    einspruchFristEnde (argKalender .offen) true (some (tagNr 2026 12 10)) none = none ∧
    einspruchFristEnde (argKalender .offen) true (some (tagNr 2026 12 10)) (some (tagNr 2026 12 11)) = some (.am (tagNr 2026 12 28)) ∧
    einspruchRechtzeitig (argKalender .offen) false (some (tagNr 2026 12 10)) none (tagNr 2026 12 24) = .ja ∧
    einspruchRechtzeitig (argKalender .offen) false (some (tagNr 2026 12 10)) none (tagNr 2026 12 25) = .nein ∧
    einspruchRechtzeitig (argKalender .offen) true (some (tagNr 2026 12 10)) none (tagNr 2026 12 11) = .offen ∧
    einspruchRechtzeitig (argKalender .offen) true (some (tagNr 2026 12 10)) (some (tagNr 2026 12 14)) (tagNr 2026 12 28) = .ja ∧
    einspruchRechtzeitig (argKalender .offen) true (some (tagNr 2026 12 10)) (some (tagNr 2026 12 14)) (tagNr 2026 12 29) = .nein := by
  decide +kernel

/-- Beispiele zur Zustellung (Abs 1 bis 3) und den Rechtssätzen dazu. -/
theorem einspruch_zustellung_beispiele :
    zustellungAnklageschriftBewirkt .anklageschrift = .besteht ∧ zustellungAnklageschriftBewirkt .aktenkopieOhneKommentar = .ausgeschlossen ∧
    begruendetAusgeschlossenheit .anordnungDerZustellungDerAnklageschrift = .ausgeschlossen ∧ begruendetAusgeschlossenheit .sonstige = .nichtGeregelt ∧
    alsBestellterVertreterAnzusehen true false = .besteht ∧ alsBestellterVertreterAnzusehen true true = .nichtGeregelt ∧
    alsBestellterVertreterAnzusehen false false = .nichtGeregelt ∧
    zuInformierenUeber true = some [.einspruchsrecht, .verteidigungsvorschriften] ∧ zuInformierenUeber false = none ∧
    sogleichAuszufolgen true .angeklagter .ausfolgung = .besteht ∧ sogleichAuszufolgen true .verteidiger .zustellung = .besteht ∧
    sogleichAuszufolgen true .angeklagter .zustellung = .nichtGeregelt ∧ sogleichAuszufolgen true .verteidiger .ausfolgung = .nichtGeregelt ∧
    sogleichAuszufolgen false .angeklagter .ausfolgung = .nichtGeregelt := by
  decide

/-- Beispiele zu § 213 Abs 4 bis 6 (Rechtswirksamkeit, Sperre der örtlichen Unzuständigkeit, Vorlage) mit der Brücke zu den Rechtsmittelgerichten. -/
theorem einspruch_gericht_beispiele :
    feststellungUndAnordnung .ja .nein = .besteht ∧ feststellungUndAnordnung .ja .ja = .nichtGeregelt ∧
    feststellungUndAnordnung .nein .nein = .nichtGeregelt ∧ feststellungUndAnordnung .ja .offen = .offen ∧
    einstellungNach199Moeglich true .ja = .besteht ∧ einstellungNach199Moeglich true .nein = .nichtGeregelt ∧
    einstellungNach199Moeglich false .ja = .nichtGeregelt ∧
    rechtswirksamkeitBewirkt .wortlaut .nach213Abs4 = .besteht ∧ rechtswirksamkeitBewirkt .rechtssatz .nach213Abs4 = .ausgeschlossen ∧
    rechtswirksamkeitBewirkt .rechtssatz .nach215Abs6 = .besteht ∧ rechtswirksamkeitBewirkt .wortlaut .nach215Abs6 = .besteht ∧
    sperreOertlicheUnzustaendigkeit .wortlaut .nach213Abs4 true = .ausgeschlossen ∧
    sperreOertlicheUnzustaendigkeit .rechtssatz .nach213Abs4 true = .nichtGeregelt ∧
    sperreOertlicheUnzustaendigkeit .rechtssatz .nach215Abs6 true = .ausgeschlossen ∧
    sperreOertlicheUnzustaendigkeit .wortlaut .nach215Abs6 false = .nichtGeregelt ∧
    vorlageAnOberlandesgericht true .nein false = .besteht ∧ vorlageAnOberlandesgericht false .ja false = .besteht ∧
    vorlageAnOberlandesgericht false .ja true = .nichtGeregelt ∧ vorlageAnOberlandesgericht false .nein false = .nichtGeregelt ∧
    vorlageAnOberlandesgericht false .offen false = .offen ∧
    bedenkenVorlegbar true .zustaendigkeit = .besteht ∧ bedenkenVorlegbar true .nurNachZ1 = .ausgeschlossen ∧
    bedenkenVorlegbar false .nurNachZ1 = .nichtGeregelt ∧
    kompetenzkonfliktNach38Moeglich .ja = .nichtGeregelt ∧ kompetenzkonfliktNach38Moeglich .nein = .ausgeschlossen ∧
    kompetenzkonfliktNach38Moeglich .offen = .offen ∧
    einspruchsvorschriftenGelten .einspruch true = .besteht ∧ einspruchsvorschriftenGelten .zustaendigkeitsbedenkenOhneEinspruch true = .besteht ∧
    einspruchsvorschriftenGelten .zustaendigkeitsbedenkenOhneEinspruch false = .nichtGeregelt ∧
    Rechtsmittelsache.gericht .einspruchGegenAnklageschrift = .oberlandesgericht ∧
    Rechtsmittelsache.besetzung .einspruchGegenAnklageschrift = some .senatDreiRichter := by
  decide

/-- Beispiele zu § 214 (Anhörung, Sitzung, Rechtsmittel, Haftentscheidung) und die Brücke zu § 176 Abs 4 Satz 8. -/
theorem einspruch_olg_beispiele :
    gelegenheitZurAeusserung .oberstaatsanwaltschaft true = .besteht ∧ gelegenheitZurAeusserung .staatsanwaltschaft true = .nichtGeregelt ∧
    gelegenheitZurAeusserung .oberstaatsanwaltschaft false = .nichtGeregelt ∧
    nichtOeffentlicheSitzung true = .besteht ∧ nichtOeffentlicheSitzung false = .nichtGeregelt ∧
    rechtsmittelGegenBeschluss .entscheidungUeberEinspruch = .ausgeschlossen ∧
    rechtsmittelGegenBeschluss .wiedereinsetzungDesBeschwerdeOderBerufungsgerichts = .ausgeschlossen ∧
    rechtsmittelGegenBeschluss .wiedereinsetzungImAnklageeinspruch = .ausgeschlossen ∧
    rechtsmittelGegenBeschluss .wiedereinsetzungImFortfuehrungsantrag = .ausgeschlossen ∧
    rechtsmittelGegenBeschluss .sonstiger = .nichtGeregelt ∧
    einspruchWirdUnterstellt true .ja = .besteht ∧ einspruchWirdUnterstellt true .nein = .nichtGeregelt ∧
    einspruchWirdUnterstellt false .ja = .nichtGeregelt ∧ einspruchWirdUnterstellt true .offen = .offen ∧
    haftentscheidungVonAmtswegen true true false = .besteht ∧ haftentscheidungVonAmtswegen true false true = .besteht ∧
    haftentscheidungVonAmtswegen true false false = .nichtGeregelt ∧ haftentscheidungVonAmtswegen false true true = .nichtGeregelt ∧
    gilt174Abs3Z1bis5 .namenUndPersonenangaben = .besteht ∧ gilt174Abs3Z1bis5 .wirksamkeitsmitteilung = .besteht ∧
    gilt174Abs3Z1bis5 .verstaendigungsmoeglichkeit = .nichtGeregelt ∧ gilt174Abs3Z1bis5 .beschwerdeUndEnthaftungsantrag = .nichtGeregelt ∧
    Haftverhandlung.gilt174Abs3SinngemaessFuer .beschwerdeUndEnthaftungsantrag = .besteht := by
  decide

/-- Beispiele zu § 215 (Erledigungsarten). -/
theorem einspruch_erledigung_beispiele :
    let k : Erledigungslage := ⟨keinGrund, .nein, .nein⟩
    erledigungPflicht k .einspruchAbweisen = .besteht ∧ erledigungPflicht k .verfahrenEinstellen = .nichtGeregelt ∧
    erledigungPflicht k .anklageschriftZurueckweisen = .nichtGeregelt ∧ erledigungPflicht k .sacheZuweisen = .nichtGeregelt ∧
    erledigungPflicht k .unzulaessigZurueckweisen = .nichtGeregelt ∧
    erledigungPflicht { k with lage := { keinGrund with rechtlicherGrundGegenVerurteilung := .ja } } .verfahrenEinstellen = .besteht ∧
    erledigungPflicht { k with lage := { keinGrund with rechtlicherGrundGegenVerurteilung := .ja } } .einspruchAbweisen = .nichtGeregelt ∧
    erledigungPflicht { k with lage := { keinGrund with erforderlicherAntragFehlt := .ja } } .verfahrenEinstellen = .besteht ∧
    erledigungPflicht { k with lage := { keinGrund with verurteilungsaussicht := .nichtEinmalMoeglich } } .verfahrenEinstellen = .besteht ∧
    erledigungPflicht { k with lage := { keinGrund with sachverhaltNichtSoWeitGeklaert := .ja } } .anklageschriftZurueckweisen = .besteht ∧
    erledigungPflicht { k with lage := { keinGrund with wesentlicherFormmangel := .ja } } .anklageschriftZurueckweisen = .besteht ∧
    erledigungPflicht { k with lage := { keinGrund with zuUnrechtFortgesetzt := .ja } } .anklageschriftZurueckweisen = .besteht ∧
    erledigungPflicht { k with lage := { keinGrund with sachlichUnzustaendig := .ja } } .sacheZuweisen = .besteht ∧
    erledigungPflicht { k with lage := { keinGrund with oertlichUnzustaendig := .ja } } .sacheZuweisen = .besteht ∧
    erledigungPflicht { k with lage := { keinGrund with oertlichUnzustaendig := .ja } } .einspruchAbweisen = .nichtGeregelt ∧
    erledigungPflicht { k with verspaetet := .ja } .unzulaessigZurueckweisen = .besteht ∧
    erledigungPflicht { k with nichtBerechtigt := .ja } .unzulaessigZurueckweisen = .besteht ∧
    erledigungPflicht { k with nichtBerechtigt := .offen } .unzulaessigZurueckweisen = .offen ∧
    erledigungPflicht { k with verspaetet := .ja } .einspruchAbweisen = .ausgeschlossen ∧
    erledigungPflicht { k with verspaetet := .ja, lage := { keinGrund with rechtlicherGrundGegenVerurteilung := .ja } } .verfahrenEinstellen = .ausgeschlossen ∧
    erledigungPflicht { k with nichtBerechtigt := .ja, lage := { keinGrund with oertlichUnzustaendig := .ja } } .sacheZuweisen = .ausgeschlossen ∧
    erledigungPflicht { k with verspaetet := .offen } .einspruchAbweisen = .offen ∧
    erledigungPflicht { k with verspaetet := .offen } .verfahrenEinstellen = .nichtGeregelt ∧
    erledigungPflicht { k with verspaetet := .offen, lage := { keinGrund with rechtlicherGrundGegenVerurteilung := .ja } } .verfahrenEinstellen = .offen ∧
    erledigungPflicht { k with lage := { keinGrund with rechtlicherGrundGegenVerurteilung := .ja, sachlichUnzustaendig := .ja } } .verfahrenEinstellen = .besteht ∧
    erledigungPflicht { k with lage := { keinGrund with rechtlicherGrundGegenVerurteilung := .ja, sachlichUnzustaendig := .ja } } .sacheZuweisen = .besteht ∧
    erledigungPflicht { k with lage := { keinGrund with oertlichUnzustaendig := .offen } } .einspruchAbweisen = .offen ∧
    abschnittNachErledigung .anklageschriftZurueckweisen = some .ermittlungsverfahren ∧ abschnittNachErledigung .verfahrenEinstellen = none ∧
    abschnittNachErledigung .einspruchAbweisen = none := by
  decide

/-- **Vorrang des Abs 1:** Ist der Einspruch verspätet oder von einem Nichtberechtigten eingebracht (`ja`), besteht außer der Zurückweisung als unzulässig keine Erledigung (für jede Lage der Einspruchsgründe). -/
theorem erledigung_unzulaessig_hat_vorrang (l : Erledigungslage) (h : l.verspaetet = .ja ∨ l.nichtBerechtigt = .ja) (e : Erledigung)
    (he : e ≠ .unzulaessigZurueckweisen) : erledigungPflicht l e = .ausgeschlossen := by
  have h1 : Wertung.oder l.verspaetet l.nichtBerechtigt = .ja := by
    rcases h with h | h
    · simp [h, Wertung.oder]
    · rw [h]; cases l.verspaetet <;> rfl
  cases e <;> simp_all [erledigungPflicht]

/-- Brückensatz zu § 212 Z 5 (`StPO.SachlicheZustaendigkeit.zustaendigkeit`): Die Eingabe sachlichUnzustaendig aus `z5Sachlich` gerechnet: Ein Bezirksgericht, das für eine Tat mit lebenslanger Strafdrohung angerufen ist, ist sachlich nicht zuständig (Einspruch `besteht`); das Geschworenengericht ist es (ohne weiteren Grund `nichtGeregelt`); eine offene Zuständigkeit macht den Einspruch offen. -/
theorem einspruch_z5_bruecke :
    einspruchZu { keinGrund with sachlichUnzustaendig := z5Sachlich .bezirksgericht (muster .lebenslang) } = .besteht ∧
    einspruchZu { keinGrund with sachlichUnzustaendig := z5Sachlich .geschworenengericht (muster .lebenslang) } = .nichtGeregelt ∧
    einspruchZu { keinGrund with sachlichUnzustaendig := z5Sachlich .bezirksgericht { muster (.freiheitsstrafeMonate 0 9) with ausnuetzungAmtsstellung := .offen } } = .offen := by
  decide

/-- Beispiele zu den Rechtssätzen zu § 215 (Vorlage an den Obersten Gerichtshof, Teilerledigung, Begründung). -/
theorem einspruch_rechtsprechung_beispiele :
    vorlageAnObersten .ja .ja = .besteht ∧ vorlageAnObersten .ja .nein = .nichtGeregelt ∧ vorlageAnObersten .nein .ja = .nichtGeregelt ∧
    vorlageAnObersten .ja .offen = .offen ∧
    entscheidungOghMoeglich .ja = .nichtGeregelt ∧ entscheidungOghMoeglich .nein = .ausgeschlossen ∧ entscheidungOghMoeglich .offen = .offen ∧
    bindungAnVorlaeufigesErgebnis true = .ausgeschlossen ∧ bindungAnVorlaeufigesErgebnis false = .nichtGeregelt ∧
    pauschaleVerweisungZulaessig .ja = .besteht ∧ pauschaleVerweisungZulaessig .nein = .nichtGeregelt ∧
    oghPrueft true .nein .vorgangsweiseWiderspricht37Abs1 = .besteht ∧ oghPrueft true .ja .anderesOlgFuerVorgelegtenTeilZustaendig = .besteht ∧
    oghPrueft true .nein .anderesOlgFuerVorgelegtenTeilZustaendig = .nichtGeregelt ∧ oghPrueft true .ja .uebrigeVerfahrensteile = .ausgeschlossen ∧
    oghPrueft false .ja .uebrigeVerfahrensteile = .nichtGeregelt ∧ oghPrueft false .ja .vorgangsweiseWiderspricht37Abs1 = .nichtGeregelt ∧
    teilweiseErledigungMoeglich .anklageschriftVorOlg true false = .besteht ∧ teilweiseErledigungMoeglich .anklageschriftVorOlg false false = .nichtGeregelt ∧
    teilweiseErledigungMoeglich .strafantragBeimEinzelrichter true true = .ausgeschlossen ∧
    teilweiseErledigungMoeglich .strafantragBeimEinzelrichter true false = .nichtGeregelt ∧
    teilweiseErledigungMoeglich .strafantragBeimEinzelrichter false true = .nichtGeregelt ∧
    begruendungVorgreifend true = .ausgeschlossen ∧ begruendungVorgreifend false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.EinspruchAnklageschrift
