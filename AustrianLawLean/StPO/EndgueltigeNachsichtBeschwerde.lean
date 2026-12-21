import AustrianLawLean.StPO.VerfahrenBedingterStrafnachsicht
import AustrianLawLean.StPO.Fristberechnung84

/-!
# IV. Endgültige Nachsicht und V. Gemeinsame Bestimmungen (§§ 497, 498 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 497 (`NOR40250163`), § 498 (`NOR40105164`).

Das Modul rechnet, **wer ausspricht, dass die bedingte Nachsicht endgültig geworden ist, und wen er vorher hört** (§ 497: Beschluss des Vorsitzenden, Anhörung des Anklägers und Strafregisterauskunft, mit der Bindung an den Beschluss und seiner Rechtskraft nach der Rechtsprechung) und **die gemeinsamen Bestimmungen über die Beschwerde gegen diese Beschlüsse und die Beschlüsse nach §§ 494 und 494a** (§ 498: wer Beschwerde erheben kann, Anmeldung und Ausfertigung bei mündlicher Verkündung mit der Dreitagesfrist, Beginn der Frist zur Erstattung, aufschiebende Wirkung, Verbindung mit Nichtigkeitsbeschwerde oder Berufung, Zuständigkeit). Der Absatz 1 des § 498 ist aufgehoben. Brücken: Die Berechtigten rechnen über `RechtsmittelBerechtigte.personBerechtigtZumVorteil` und `VerfahrenBedingterStrafnachsicht.Richtung`; die Dreitagesfrist über `Fristberechnung84.fristende`. Nicht gerechnet: die Frist zur Erstattung des Rechtsmittels (der Text nennt nur den Beginn) und die Ausfertigung nach § 86 im Einzelnen.

Zitate:
* **§ 497 StPO:**
  * § 497 Abs 1: „Der Ausspruch, daß die bedingte Nachsicht einer Strafe, der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher oder einer Rechtsfolge endgültig geworden ist, hat durch Beschluß des Vorsitzenden zu erfolgen.“
  * § 497 Abs 2: „Vor der Entscheidung ist der Ankläger zu hören und eine Strafregisterauskunft einzuholen.“
* **§ 498 StPO:**
  * § 498 Abs 2 Satz 1: „Die Beschwerde steht zugunsten des Verurteilten diesem und allen anderen Personen zu, die zugunsten eines Angeklagten Nichtigkeitsbeschwerde erheben können, zum Nachteil des Verurteilten aber nur dem Ankläger.“
  * § 498 Abs 2 Satz 2: „Im Fall der mündlichen Verkündung gilt § 86 Abs. 2 und 3 mit der Maßgabe, dass die Ausfertigung und Zustellung des Beschlusses auch unterbleiben können, wenn der Rechtsmittelwerber binnen drei Tagen nach mündlicher Verkündung des Beschlusses keine Beschwerde anmeldet.“
  * § 498 Abs 2 Satz 3: „Bei mündlicher Verkündung und Anmeldung einer Beschwerde läuft die Frist zur Erstattung des Rechtsmittels ab Zustellung der schriftlichen Ausfertigung.“
  * § 498 Abs 2 Satz 4: „Eine rechtzeitig erhobene Beschwerde hat aufschiebende Wirkung, es sei denn, dass sie gegen einen Beschluss gemäß § 496 gerichtet ist.“
  * § 498 Abs 3 Satz 1: „Die Beschwerde kann auch mit einer Nichtigkeitsbeschwerde oder Berufung gegen das Urteil verbunden werden, das zugleich mit dem angefochtenen Beschluß ergangen ist (§§ 494 und 494a).“
  * § 498 Abs 3 Satz 2: „In diesem Fall ist die Beschwerde rechtzeitig eingebracht, wenn das Rechtsmittel, mit dessen Ausführung sie verbunden ist, rechtzeitig eingebracht wurde.“
  * § 498 Abs 3 Satz 3: „Im übrigen ist eine zugunsten des Angeklagten ergriffene Berufung wegen des Ausspruchs über die Strafe auch als Beschwerde gegen den Beschluß zu betrachten.“
  * § 498 Abs 3 Satz 4: „Wird die Beschwerde mit einem anderen Rechtsmittel verbunden oder wird sonst gegen das zugleich mit dem angefochtenen Beschluß ergangene Urteil Nichtigkeitsbeschwerde oder Berufung erhoben, so entscheidet das für deren Erledigung zuständige Gericht auch über die Beschwerde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph, RIS-Pause 1 s). Treffer: § 497: 5 (gelesen: 5), § 498: 26 (gelesen: 10). **Die weiteren Treffer zu § 498 (16) sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* § 497, OGH **RS0091907** (`ECLI:AT:OGH0002:1985:RS0091907`, 12Os25/85 (12Os26/85); 14Os162/88 (14Os163/88); 14Os181/88 (14Os182/88); 16Os7/89; 12Os60/89; 12Os91/89 (12Os92/89); 15Os110/90; 13Os84/91; 15Os120/91; 12Os40/92; 14Os128/92; 12Os99/93; 13Os105/93; 15Os117/93; 11Os68/94; 13Os186/94 (13Os187/94; 13Os188/94); 11Os67/96; 11Os82/96 (11Os83/96); 11Os103/96; 11Os102/96; 11Os193/96 (11Os194/96; 11Os195/96); 12Os34/97 (12Os35/97); 14Os51/97; 11Os136/99; 14Os115/02; 14Os66/03 (14Os67/03); 15Os16/05z (15Os17/05x); 11Os68/05t; 15Os16/06a; 11Os171/12z; 1Nc118/13p; 13Os128/23g; 12Os150/24m (12Os151/24h; 12Os152/24f; 12Os153/24b; 12Os154/24z; 12Os155/24x); 13Os10/25g; 14Os135/25x (14Os137/25s); 13Os131/25a; 13Os10/26h; 2026-07-22): »Das Gericht ist an seine Entscheidung gebunden, sobald diese der Gerichtskanzlei zur Ausfertigung übergeben wurde. Ein wenngleich irrtümlich ergangener und nicht dem Gesetz entsprechender, weil nach Bekanntwerden eines Widerrufsgrundes nach § 53 Abs 1 StGB gefällter Beschluß, mit dem die bedingte Strafnachsicht für endgültig erklärt worden war, kann nach diesem Zeitpunkt zum Nachteil des Verurteilten weder formlos aufgehoben noch stillschweigend beseitigt, sondern allenfalls nur noch im Beschwerdeweg abgeändert werden.« Gerechnet in `abaenderungZumNachteil` (das Gericht ist an seinen Beschluss gebunden, sobald er der Gerichtskanzlei zur Ausfertigung übergeben wurde; zum Nachteil des Verurteilten nur im Beschwerdeweg abänderbar).
* § 497, OGH **RS0088379** (`ECLI:AT:OGH0002:1981:RS0088379`, 10Os52/81; 14Os162/88 (14Os163/88); 16Os7/89; 11Os46/89; 16Os3/90 (16Os4/90); 15Os76/91; 14Os95/91; 15Os120/91; 15Os20/92; 14Os97/97 (14Os98/97, 14Os99/97); 1997-08-05): »Auch objektiv unrichtige deklarative Beschlüsse erwachsen mangels Anfechtung in formelle und materielle Rechtskraft (so schon SSt 4/37 und 31/55).« Gerechnet in `rechtskraftDesBeschlusses` (auch objektiv unrichtige deklarative Beschlüsse erwachsen mangels Anfechtung in Rechtskraft).
* § 497, OGH **RS0101958** (`ECLI:AT:OGH0002:1993:RS0101958`, 11Os63/93 (11Os64/93, 11Os65/93, 11Os66/93, 11Os67/93, 11Os68/93, 11Os69/93, 11Os70/93, 11Os71/93); 15Os53/99; 1999-05-06): »An einem Verfahren nach § 494 a StPO ist neben dem im früheren Strafverfahren nicht anklageberechtigt gewesenen (Privatankläger) Ankläger des neuen Strafverfahrens zusätzlich der (Privatankläger) Ankläger des früheren Verfahrens zu beteiligen (Anhörungsrecht und Beschwerderecht).« Gerechnet in `vorEntscheidungZuTun` und `beschwerdeBefugt` (neben dem Ankläger des früheren Verfahrens ist der Ankläger des neuen Verfahrens zu beteiligen: Anhörungsrecht und Beschwerderecht; Lesart gegen RS0112015, Spannung unten).
* §§ 497 und 498, OGH **RS0112015** (`ECLI:AT:OGH0002:1999:RS0112015`, 15Os53/99; 1999-05-06): »Unter dem gemäß § 494a Abs 3 und § 495 Abs 3 StPO zu hörenden Ankläger ist jener Ankläger zu verstehen, dem im früheren Verfahren die Parteistellung zukam. Handelte es sich dabei um ein Privatanklageverfahren, so hat nur dieser Privatankläger das Recht auf Anhörung und demnach auch nur dieser ein Beschwerderecht gemäß § 498 Abs 2 StPO.« Gerechnet in `vorEntscheidungZuTun` und `beschwerdeBefugt` (Ankläger ist, wem im früheren Verfahren die Parteistellung zukam; im Privatanklageverfahren hat nur dieser Privatankläger das Recht auf Anhörung und die Beschwerde).
* § 498, OGH **RS0096027** (`ECLI:AT:OGH0002:1977:RS0096027`, 9Os14/77; 10Os51/83 (10Os52/83); 15Os53/99; 1999-05-06): »Als Ankläger im Sinne der §§ 495 Abs 3 und 498 Abs 2 StPO ist jene Person anzusehen, die gemäß § 2 StPO zur Angeklageerhebung berechtigt ist, im Privatanklageverfahren demnach der Privatankläger.« Gerechnet in `beschwerdeBefugt` (Ankläger im Sinne der §§ 495 Abs 3 und 498 Abs 2 ist, wer nach § 2 zur Anklageerhebung berechtigt ist, im Privatanklageverfahren der Privatankläger).
* § 498, OGH **RS0097148** (`ECLI:AT:OGH0002:1977:RS0097148`, 9Os14/77; 15Os122/97 (15Os123/97); 1997-09-25): »Wird nach dem Gesetz eine Rechtsmittelfrist durch Verkündung des Beschlusses in Gang gesetzt, ist eine nachträgliche Zustellung des Beschlusses bedeutungslos.« Gerechnet in `anmeldefristEnde` (die Frist beginnt mit der Verkündung des Beschlusses; eine nachträgliche Zustellung ist bedeutungslos).
* §§ 494, 494a und 498, OGH **RS0127459** (`ECLI:AT:OGH0002:2011:RS0127459`, 13Os136/11s; 12Os4/26v; 2026-02-18): »§ 498 Abs 3 StPO regelt den gegenüber bloßer Beschwerde gegen einen nach § 494 StPO oder § 494a StPO ergangenen Beschluss speziellen Fall ergriffener Nichtigkeitsbeschwerde oder Berufung, womit in solchen Fällen für die von § 498 Abs 2 zweiter Satz StPO angesprochene Ausnahme kein Raum bleibt.« Gerechnet in `ausfertigungKannUnterbleiben` (bei ergriffener Nichtigkeitsbeschwerde oder Berufung ist für die Ausnahme des Abs 2 Satz 2 kein Raum).
* § 498, OGH **RS0108552** (`ECLI:AT:OGH0002:1997:RS0108552`, 15Os122/97 (15Os123/97); 11Os176/10g; 13Os136/11s; 2011-12-15): »Eine mit einem Rechtsmittel verbundene Beschwerde ist rechtzeitig eingebracht, wenn das Rechtsmittel, mit dessen Ausführung sie verbunden ist, rechtzeitig eingebracht wurde. Eine solche Beschwerde muss daher nicht (gesondert) angemeldet werden.« Gerechnet in `beschwerdeRechtzeitig` (die mit einem Rechtsmittel verbundene Beschwerde ist rechtzeitig, wenn das Rechtsmittel rechtzeitig ist, und muss nicht gesondert angemeldet werden).
* § 498, OGH **RS0101863** (`ECLI:AT:OGH0002:1994:RS0101863`, 14Os56/94 (14Os58/94); 15Os132/00 (15Os133/00); 14Os106/01 (14Os110/01); 11Os26/03; 12Os4/04; 11Os111/18k; 14Os21/23d; 11Os86/25v; 11Os6/26f; 2026-03-17): »Eine zugunsten des Angeklagten ergriffene Berufung wegen des Ausspruches über die Strafe kann nur dann auch als Beschwerde gegen zugleich mit dem Urteil ergangene Beschlüsse (§§ 494 und 494 a StPO) betrachtet werden (§ 498 Abs 3 StPO), wenn die Anfechtungserklärung den inhaltlichen Erfordernissen einer Bekämpfung des Strafausspruches gemäß § 294 Abs 2 StPO genügt und sie auch sonst einer sachlichen Erledigung als Berufung wegen des Ausspruches über die Strafe zugänglich ist. Ist dies nicht der Fall, dann tritt die in § 498 Abs 3 StPO vorgesehene Beschwerdeimplikation nicht ein und es entsteht insoweit keine Entscheidungskompetenz.« Gerechnet in `berufungGiltAlsBeschwerde` (die Berufung gilt nur dann als Beschwerde, wenn die Anfechtungserklärung den Erfordernissen des § 294 Abs 2 genügt).
* § 498, OGH **RS0115624** (`ECLI:AT:OGH0002:2001:RS0115624`, 14Os106/01 (14Os110/01); 2001-08-28): »Eine Berufung, die keine im Sinn des § 294 Abs 2 vierter Satz StPO gegen (zumindest) eine Strafe gerichtete Anfechtungserklärung enthält, impliziert auch keine Beschwerde nach § 498 Abs 3 dritter Satz StPO.« Gerechnet in `berufungGiltAlsBeschwerde` (eine Berufung ohne gegen eine Strafe gerichtete Anfechtungserklärung impliziert keine Beschwerde).

Gelesen und nicht übernommen:
* **§ 497:** RFE0000057 (LG Bl 115/99: eine gesetzwidrige Probezeitverlängerung nach endgültiger Nachsicht kann nicht durch Wiederaufnahme saniert werden: Einzelfall eines Landesgerichts), RW0000075 (OLG Wien: die Bestimmungen über die Wiederaufnahme zum Nachteil des Beschuldigten sind auf Beschlüsse analog anwendbar, die einem Strafurteil ähnlich sind: Analogie eines Oberlandesgerichts, keine Rechenregel).
* **§ 498:** RS0086112 (gerechnet im Modul `VerfahrenBedingterStrafnachsicht`, `behandlung494`).

## Spannungen

**RS0101958 und RS0112015 (wer als Ankläger zu hören ist):** RS0101958 sagt, an einem Verfahren nach § 494a sei neben dem im früheren Verfahren nicht anklageberechtigten Ankläger des neuen Verfahrens zusätzlich der Ankläger (Privatankläger) des früheren Verfahrens zu beteiligen. RS0112015 sagt, unter dem zu hörenden Ankläger sei jener zu verstehen, dem im früheren Verfahren die Parteistellung zukam, und im Privatanklageverfahren habe nur dieser Privatankläger das Recht auf Anhörung. Ob der Ankläger des neuen Verfahrens auch zu hören ist und Beschwerde erheben kann, wenn er im früheren Verfahren nicht Partei war, ist deshalb offen; das Modell führt es als Lesart (Eingabe, Voreinstellung offen) für die Anhörung (`vorEntscheidungZuTun`) und ebenso für das Beschwerderecht zum Nachteil (`beschwerdeBefugt`, gleiche Eingabe, weil RS0101958 beide nennt und RS0112015 beide auf den Ankläger des früheren Verfahrens beschränkt). Beide Rechtssätze beziehen sich auf §§ 494a und 495; sie gelten hier für den Ankläger des § 497 Abs 2 und des § 498 Abs 2 nur, soweit der Wortlaut „der Ankläger“ derselbe ist.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Vorsitzender‘ (§ 497 Abs 1):** Der Satz nennt den Vorsitzenden; andere Entscheider nennt er nicht; das Modell gibt für sie nicht geregelt.
* **‚binnen drei Tagen nach mündlicher Verkündung‘ (§ 498 Abs 2 Satz 2):** Der Tag der Verkündung zählt nicht mit; die Frist verschiebt sich nach § 84 Abs 1 Z 5 (`Fristberechnung84.fristende`).
* **‚Frist zur Erstattung des Rechtsmittels‘ (§ 498 Abs 2 Satz 3):** Die Dauer nennt der Satz nicht; das Modell rechnet nur, ob der Beginn bei der Zustellung liegt.
* **‚im übrigen‘ (§ 498 Abs 3 Satz 3):** Die Berufung gilt nur als Beschwerde, wenn sie zugunsten des Angeklagten und wegen des Ausspruchs über die Strafe ergriffen wurde.

## Befunde

* **Beschluss und Anhörung (`endgueltigkeit_beispiele`):** Den Ausspruch trifft der Vorsitzende; vorher sind der Ankläger zu hören und eine Strafregisterauskunft einzuholen; nach Übergabe an die Kanzlei ist der Beschluss zum Nachteil nur im Beschwerdeweg abänderbar; ein nicht angefochtener Beschluss wird mit dem Ablauf der Rechtsmittelfrist rechtskräftig.
* **Beschwerde (`beschwerde_498_beispiele`):** Zugunsten können der Verurteilte und alle zugunsten eines Angeklagten Berechtigten Beschwerde erheben, zum Nachteil nur der Ankläger, und zwar der Staatsanwaltschaft und dem Privatankläger nur, wenn ihnen im früheren Verfahren die Parteistellung zukam; sonst entscheidet die Lesart zum Ankläger des neuen Verfahrens; die Ausfertigung kann nach der Dreitagesfrist unterbleiben, wenn keine Beschwerde angemeldet wurde.
* **Wirkung und Verbindung (`verbindung_beispiele`):** Die rechtzeitige Beschwerde hat aufschiebende Wirkung, außer gegen Beschlüsse nach § 496; sie ist mit Nichtigkeitsbeschwerde oder Berufung verbindbar und rechtzeitig, wenn das Rechtsmittel es ist; die Berufung gilt nur bei genügender Anfechtungserklärung als Beschwerde.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur offen). Tage sind Nat-Tage des Fristkalenders (`Fristende.Fristkalender`); die Frist des Abs 2 Satz 2 beginnt mit dem Tag der Verkündung.

## Mutationstest
Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix der Review-Befunde): 39 Mutanten, 38 gültig, 37 getötet, 1 überlebt, 1 ungültig. Der Überlebende ist gleichwertig: in `anmeldefristEnde` Ereignis und Tage vertauscht (`Fristberechnung84.fristende` bildet zuerst die Summe). Keine Sätze ohne brechenden Mutanten (0 von 4). Für `trifftDenAusspruch` hat das Werkzeug keinen gültigen Mutanten. Handmutanten des ersten Laufs sind nach dem Fix nicht wiederholt; das Werkzeug deckt die neu gerechneten Zweige ab. Nicht gezielt geprüft: die Beispielsätze selbst und gleichzeitig verdeckte Fehler.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`) oder unten genannt. Nicht gerechnet: die Dauer der Frist zur Erstattung des Rechtsmittels (Abs 2 Satz 3), die Ausfertigung und Zustellung nach § 86 im Einzelnen.

* @nicht-modelliert p498/t1/satz1: Anmerkung des RIS ohne Rechtsinhalt (Abs. 1 aufgehoben durch BGBl. I Nr. 93/2007).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 497, 498 StPO, OGH RS0091907, RS0088379, RS0112015, RS0096027, RS0097148, RS0127459, RS0108552, RS0101863 | `endgueltigkeit_beispiele`, `beschwerde_498_beispiele`, `verbindung_beispiele`, `beschwerdeBefugt_aus_282`

namespace AustrianLawLean.StPO.EndgueltigeNachsichtBeschwerde

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.RechtsmittelBerechtigte (Rechtsmittelwerber personBerechtigtZumVorteil)
open AustrianLawLean.StPO.VerfahrenBedingterStrafnachsicht (Richtung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 497: Endgültige Nachsicht -/

/-- Wer den Ausspruch trifft (§ 497 Abs 1). -/
inductive Entscheider where
  | vorsitzender
  | erkennendesGerichtAlsSenat
  deriving DecidableEq, Repr

/-- § 497 Abs 1: Der Ausspruch, dass die bedingte Nachsicht einer Strafe, der Unterbringung in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher oder einer Rechtsfolge endgültig geworden ist, hat durch Beschluss des Vorsitzenden zu erfolgen (besteht für den Vorsitzenden; für andere Entscheider sagt der Absatz nichts).
    @key p497/abs1 -/
def trifftDenAusspruch (e : Entscheider) : Ausgang :=
  match e with
  | .vorsitzender => .besteht
  | .erkennendesGerichtAlsSenat => .nichtGeregelt

/-- Was vor der Entscheidung zu tun ist (§ 497 Abs 2). -/
inductive Vorpflicht where
  /-- Den Ankläger des früheren Verfahrens hören, dem die Parteistellung zukam (RS0112015). -/
  | anklaegerDesFrueherenVerfahrens
  /-- Den Ankläger des neuen Verfahrens hören. -/
  | anklaegerDesNeuenVerfahrens
  /-- Eine Strafregisterauskunft einholen. -/
  | strafregisterauskunft
  deriving DecidableEq, Repr

/-- § 497 Abs 2: Vor der Entscheidung ist der Ankläger zu hören und eine Strafregisterauskunft einzuholen (besteht). Ankläger ist, wem im früheren Verfahren die Parteistellung zukam (RS0112015); ob zusätzlich der Ankläger des neuen Verfahrens zu hören ist, wenn er es nicht ist, sagen RS0101958 (ja) und RS0112015 (nur dieser) verschieden: Lesart (Eingabe: ja besteht, nein ausgeschlossen, offen offen).
    @key p497/abs2 -/
def vorEntscheidungZuTun (p : Vorpflicht) (derselbeAnklaeger : Bool) (auchDerNeueAnklaeger : Wertung) : Ausgang :=
  match p with
  | .anklaegerDesFrueherenVerfahrens | .strafregisterauskunft => .besteht
  | .anklaegerDesNeuenVerfahrens => if derselbeAnklaeger then .besteht else vonWertungAusloesend auchDerNeueAnklaeger

/-- Rechtsprechung (RS0091907) zu § 497: Das Gericht ist an seinen Beschluss gebunden, sobald er der Gerichtskanzlei zur Ausfertigung übergeben wurde; zum Nachteil des Verurteilten kann er weder formlos aufgehoben noch stillschweigend beseitigt, sondern nur im Beschwerdeweg abgeändert werden (ausgeschlossen, wenn übergeben und nicht im Beschwerdeweg).
    * Rechtsprechung zu § 497. -/
def abaenderungZumNachteil (uebergebenAnDieKanzlei imBeschwerdeweg : Bool) : Ausgang :=
  if uebergebenAnDieKanzlei && !imBeschwerdeweg then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0088379) zu § 497: Auch objektiv unrichtige deklarative Beschlüsse erwachsen mangels Anfechtung in formelle und materielle Rechtskraft (besteht, wenn nicht angefochten und die Rechtsmittelfrist abgelaufen ist; solange sie läuft oder bei Anfechtung sagt der Rechtssatz nichts: nicht geregelt). Die Länge der Frist nennt der Rechtssatz nicht; ob sie abgelaufen ist, gibt der Aufrufer ein (Anmeldefrist der Beschwerde: `anmeldefristEnde`).
    * Rechtsprechung zu § 497. -/
def rechtskraftDesBeschlusses (angefochten rechtsmittelfristAbgelaufen : Bool) : Ausgang :=
  if !angefochten && rechtsmittelfristAbgelaufen then .besteht else .nichtGeregelt

/-- Beispiele zu § 497: Entscheider, Vorpflichten mit der Lesart zum Ankläger, Bindung, Rechtskraft. -/
theorem endgueltigkeit_beispiele :
    trifftDenAusspruch .vorsitzender = .besteht ∧ trifftDenAusspruch .erkennendesGerichtAlsSenat = .nichtGeregelt ∧
    vorEntscheidungZuTun .strafregisterauskunft false .nein = .besteht ∧
    vorEntscheidungZuTun .anklaegerDesFrueherenVerfahrens false .nein = .besteht ∧
    vorEntscheidungZuTun .anklaegerDesNeuenVerfahrens true .nein = .besteht ∧
    vorEntscheidungZuTun .anklaegerDesNeuenVerfahrens false .ja = .besteht ∧
    vorEntscheidungZuTun .anklaegerDesNeuenVerfahrens false .nein = .ausgeschlossen ∧
    vorEntscheidungZuTun .anklaegerDesNeuenVerfahrens false .offen = .offen ∧
    abaenderungZumNachteil true false = .ausgeschlossen ∧ abaenderungZumNachteil true true = .nichtGeregelt ∧
    abaenderungZumNachteil false false = .nichtGeregelt ∧
    rechtskraftDesBeschlusses false true = .besteht ∧ rechtskraftDesBeschlusses true true = .nichtGeregelt ∧
    rechtskraftDesBeschlusses false false = .nichtGeregelt ∧ rechtskraftDesBeschlusses true false = .nichtGeregelt := by
  decide

/-! ## § 498: Beschwerde -/

/-- § 498 Abs 2 Satz 1: Die Beschwerde steht zugunsten des Verurteilten diesem und allen anderen Personen zu, die zugunsten eines Angeklagten Nichtigkeitsbeschwerde erheben können, zum Nachteil des Verurteilten aber nur dem Ankläger („nur“: notwendige Bedingung). Zugunsten besteht die Beschwerde für den Verurteilten und die nach § 282 Berechtigten (Brücke `RechtsmittelBerechtigte.personBerechtigtZumVorteil`), für andere sagt der Satz nichts. Zum Nachteil ist sie für jeden, der nicht Ankläger ist, ausgeschlossen. Ankläger ist, wem im früheren Verfahren die Parteistellung zukam (RS0112015, RS0096027): Die Staatsanwaltschaft und der Privatankläger haben das Beschwerderecht in jedem Fall nur mit dieser Parteistellung (war das frühere Verfahren ein Privatanklageverfahren, hat „nur dieser Privatankläger“ das Recht). Fehlt die Parteistellung im früheren Verfahren, sagen RS0101958 (der Ankläger des neuen Verfahrens ist zusätzlich zu beteiligen, Anhörungs- und Beschwerderecht) und RS0112015 (nur dieser Ankläger) Verschiedenes: Lesart (Eingabe: ja besteht, nein ausgeschlossen, offen offen).
    @key p498/abs2/satz1 -/
def beschwerdeBefugt (b : Rechtsmittelwerber) (r : Richtung) (parteistellungImFruherenVerfahren : Bool) (auchAnklaegerDesNeuenVerfahrens : Wertung) : Ausgang :=
  match r with
  | .zugunsten => if personBerechtigtZumVorteil b then .besteht else .nichtGeregelt
  | .zumNachteil =>
    match b with
    | .staatsanwaltschaft | .privatanklaeger =>
      if parteistellungImFruherenVerfahren then .besteht else vonWertungAusloesend auchAnklaegerDesNeuenVerfahrens
    | _ => .ausgeschlossen

/-- Brücke zu § 282: Wer zugunsten Beschwerde erheben kann, ist zugunsten des Angeklagten zur Nichtigkeitsbeschwerde berechtigt. -/
theorem beschwerdeBefugt_aus_282 (b : Rechtsmittelwerber) (p : Bool) (w : Wertung) (h : beschwerdeBefugt b .zugunsten p w = .besteht) :
    personBerechtigtZumVorteil b = true := by
  unfold beschwerdeBefugt at h
  cases hb : personBerechtigtZumVorteil b <;> simp_all

/-- § 498 Abs 2 Satz 2 (mit RS0097148): Das Ende der Frist von drei Tagen für die Anmeldung der Beschwerde: Sie beginnt mit der Verkündung, eine nachträgliche Zustellung ist bedeutungslos; die Rechnung nach § 84 Abs 1 Z 3 und 5 über `Fristberechnung84.fristende`.
    @key p498/abs2/satz2 -/
def anmeldefristEnde (k : Fristkalender) (verkuendung : Tag) : Tag := fristende k verkuendung 3

/-- § 498 Abs 2 Satz 2: Im Fall der mündlichen Verkündung gilt § 86 Abs 2 und 3 mit der Maßgabe, dass die Ausfertigung und Zustellung des Beschlusses auch unterbleiben können, wenn der Rechtsmittelwerber binnen drei Tagen nach der Verkündung keine Beschwerde anmeldet (besteht nach Ablauf der Frist ohne Anmeldung); bei ergriffener Nichtigkeitsbeschwerde oder Berufung ist dafür kein Raum (RS0127459, ausgeschlossen).
    @key p498/abs2/satz2 -/
def ausfertigungKannUnterbleiben (k : Fristkalender) (verkuendung heute : Tag) (angemeldet nichtigkeitsbeschwerdeOderBerufungErgriffen : Bool) : Ausgang :=
  if nichtigkeitsbeschwerdeOderBerufungErgriffen then .ausgeschlossen
  else if !angemeldet && anmeldefristEnde k verkuendung < heute then .besteht
  else .nichtGeregelt

/-- § 498 Abs 2 Satz 3: Bei mündlicher Verkündung und Anmeldung einer Beschwerde läuft die Frist zur Erstattung des Rechtsmittels ab Zustellung der schriftlichen Ausfertigung (besteht); sonst sagt der Satz nichts. Die Dauer der Frist nennt er nicht.
    @key p498/abs2/satz3 -/
def fristLaeuftAbZustellung (muendlichVerkuendet angemeldet : Bool) : Ausgang :=
  if muendlichVerkuendet && angemeldet then .besteht else .nichtGeregelt

/-- § 498 Abs 2 Satz 4: Eine rechtzeitig erhobene Beschwerde hat aufschiebende Wirkung, es sei denn, dass sie gegen einen Beschluss gemäß § 496 gerichtet ist (besteht; bei § 496 ausgeschlossen; bei verspäteter Beschwerde sagt der Satz nichts).
    @key p498/abs2/satz4 -/
def aufschiebendeWirkung (rechtzeitig gegenBeschlussNach496 : Bool) : Ausgang :=
  if rechtzeitig then (if gegenBeschlussNach496 then .ausgeschlossen else .besteht) else .nichtGeregelt

/-- Beispiele zu § 498 Abs 2: Berechtigte (zum Nachteil nur Ankläger mit Parteistellung im früheren Verfahren, sonst nach der Lesart), Dreitagesfrist mit Verschiebung (Verkündung am Mittwoch, 23. Dezember 2026: rechnerisches Ende am Samstag, 26. Dezember, verschoben auf Montag, 28. Dezember), Ausfertigung, Frist, aufschiebende Wirkung. -/
theorem beschwerde_498_beispiele :
    beschwerdeBefugt .angeklagter .zugunsten false .nein = .besteht ∧ beschwerdeBefugt .staatsanwaltschaft .zugunsten false .nein = .besteht ∧
    beschwerdeBefugt .gesetzlicherVertreterDesAngeklagten .zugunsten false .nein = .besteht ∧
    beschwerdeBefugt .privatbeteiligter .zugunsten false .ja = .nichtGeregelt ∧
    beschwerdeBefugt .staatsanwaltschaft .zumNachteil true .nein = .besteht ∧ beschwerdeBefugt .privatanklaeger .zumNachteil true .nein = .besteht ∧
    beschwerdeBefugt .staatsanwaltschaft .zumNachteil false .nein = .ausgeschlossen ∧ beschwerdeBefugt .privatanklaeger .zumNachteil false .nein = .ausgeschlossen ∧
    beschwerdeBefugt .staatsanwaltschaft .zumNachteil false .ja = .besteht ∧ beschwerdeBefugt .privatanklaeger .zumNachteil false .ja = .besteht ∧
    beschwerdeBefugt .staatsanwaltschaft .zumNachteil false .offen = .offen ∧ beschwerdeBefugt .privatanklaeger .zumNachteil false .offen = .offen ∧
    beschwerdeBefugt .angeklagter .zumNachteil true .ja = .ausgeschlossen ∧
    beschwerdeBefugt .privatbeteiligter .zumNachteil true .ja = .ausgeschlossen ∧
    anmeldefristEnde (argKalender .offen) (tagNr 2026 12 23) = tagNr 2026 12 28 ∧
    anmeldefristEnde (argKalender .offen) (tagNr 2026 12 21) = tagNr 2026 12 24 ∧
    ausfertigungKannUnterbleiben (argKalender .offen) (tagNr 2026 12 23) (tagNr 2026 12 29) false false = .besteht ∧
    ausfertigungKannUnterbleiben (argKalender .offen) (tagNr 2026 12 23) (tagNr 2026 12 28) false false = .nichtGeregelt ∧
    ausfertigungKannUnterbleiben (argKalender .offen) (tagNr 2026 12 23) (tagNr 2026 12 29) true false = .nichtGeregelt ∧
    ausfertigungKannUnterbleiben (argKalender .offen) (tagNr 2026 12 23) (tagNr 2026 12 29) false true = .ausgeschlossen ∧
    fristLaeuftAbZustellung true true = .besteht ∧ fristLaeuftAbZustellung true false = .nichtGeregelt ∧
    fristLaeuftAbZustellung false true = .nichtGeregelt ∧
    aufschiebendeWirkung true false = .besteht ∧ aufschiebendeWirkung true true = .ausgeschlossen ∧
    aufschiebendeWirkung false false = .nichtGeregelt := by
  decide +kernel

/-- Die Rechtsmittel, mit denen die Beschwerde verbunden werden kann (§ 498 Abs 3). -/
inductive Rechtsmittelart where
  | nichtigkeitsbeschwerde
  | berufung
  | sonstiges
  deriving DecidableEq, Repr

/-- § 498 Abs 3 Satz 1: Die Beschwerde kann auch mit einer Nichtigkeitsbeschwerde oder Berufung gegen das Urteil verbunden werden, das zugleich mit dem angefochtenen Beschluss ergangen ist (besteht; mit einem anderen Rechtsmittel sagt der Satz nichts).
    @key p498/abs3/satz1 -/
def beschwerdeVerbindbar (m : Rechtsmittelart) (urteilZugleichMitDemBeschluss : Bool) : Ausgang :=
  match m with
  | .nichtigkeitsbeschwerde | .berufung => if urteilZugleichMitDemBeschluss then .besteht else .nichtGeregelt
  | .sonstiges => .nichtGeregelt

/-- § 498 Abs 3 Satz 2 (mit RS0108552): Die verbundene Beschwerde ist rechtzeitig eingebracht, wenn das Rechtsmittel rechtzeitig eingebracht wurde (besteht); sie muss nicht gesondert angemeldet werden; ist das Rechtsmittel verspätet oder die Beschwerde nicht verbunden, sagt der Satz nichts.
    @key p498/abs3/satz2 -/
def beschwerdeRechtzeitig (verbunden rechtsmittelRechtzeitig : Bool) : Ausgang :=
  if verbunden && rechtsmittelRechtzeitig then .besteht else .nichtGeregelt

/-- § 498 Abs 3 Satz 3 (mit RS0101863, RS0115624): Im Übrigen ist eine zugunsten des Angeklagten ergriffene Berufung wegen des Ausspruchs über die Strafe auch als Beschwerde gegen den Beschluss zu betrachten, wenn die Anfechtungserklärung den Erfordernissen einer Bekämpfung des Strafausspruchs nach § 294 Abs 2 genügt (Wertung: ja besteht, nein ausgeschlossen, offen offen); ohne die Voraussetzungen der Berufung sagt der Satz nichts.
    @key p498/abs3/satz3 -/
def berufungGiltAlsBeschwerde (zugunstenDesAngeklagten wegenStrafausspruch : Bool) (anfechtungserklaerungGenuegt : Wertung) : Ausgang :=
  if zugunstenDesAngeklagten && wegenStrafausspruch then vonWertungAusloesend anfechtungserklaerungGenuegt else .nichtGeregelt

/-- Wer über die Beschwerde entscheidet (§ 498 Abs 3 Satz 4). -/
inductive Entscheidungsgericht where
  /-- Das für die Erledigung der Nichtigkeitsbeschwerde oder Berufung gegen das Urteil zuständige Gericht. -/
  | gerichtFuerDasUrteil
  /-- Das Gericht, das sonst über die Beschwerde entschiede. -/
  | beschwerdegericht
  deriving DecidableEq, Repr

/-- § 498 Abs 3 Satz 4: Wird die Beschwerde mit einem anderen Rechtsmittel verbunden oder wird sonst gegen das zugleich mit dem Beschluss ergangene Urteil Nichtigkeitsbeschwerde oder Berufung erhoben, so entscheidet das für deren Erledigung zuständige Gericht auch über die Beschwerde (besteht für dieses Gericht, wenn das Urteil angefochten ist; sonst sagt der Satz nichts).
    @key p498/abs3/satz4 -/
def entscheidetUeberDieBeschwerde (g : Entscheidungsgericht) (urteilAngefochten : Bool) : Ausgang :=
  match g with
  | .gerichtFuerDasUrteil => if urteilAngefochten then .besteht else .nichtGeregelt
  | .beschwerdegericht => .nichtGeregelt

/-- Beispiele zu § 498 Abs 3: Verbindung, Rechtzeitigkeit, Berufung als Beschwerde, Zuständigkeit. -/
theorem verbindung_beispiele :
    beschwerdeVerbindbar .nichtigkeitsbeschwerde true = .besteht ∧ beschwerdeVerbindbar .berufung true = .besteht ∧
    beschwerdeVerbindbar .berufung false = .nichtGeregelt ∧ beschwerdeVerbindbar .sonstiges true = .nichtGeregelt ∧
    beschwerdeRechtzeitig true true = .besteht ∧ beschwerdeRechtzeitig true false = .nichtGeregelt ∧
    beschwerdeRechtzeitig false true = .nichtGeregelt ∧
    berufungGiltAlsBeschwerde true true .ja = .besteht ∧ berufungGiltAlsBeschwerde true true .nein = .ausgeschlossen ∧
    berufungGiltAlsBeschwerde true true .offen = .offen ∧ berufungGiltAlsBeschwerde false true .ja = .nichtGeregelt ∧
    berufungGiltAlsBeschwerde true false .ja = .nichtGeregelt ∧
    entscheidetUeberDieBeschwerde .gerichtFuerDasUrteil true = .besteht ∧
    entscheidetUeberDieBeschwerde .gerichtFuerDasUrteil false = .nichtGeregelt ∧
    entscheidetUeberDieBeschwerde .beschwerdegericht true = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.EndgueltigeNachsichtBeschwerde
