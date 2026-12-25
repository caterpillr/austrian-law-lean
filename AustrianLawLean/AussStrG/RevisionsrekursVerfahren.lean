import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.AussStrG.Rekurs
import AustrianLawLean.AussStrG.RekursAusspruch
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Beantwortung, Vorlage, Entscheidung und Verfahren beim Revisionsrekurs (§§ 68 bis 71 AußStrG)

**Ab wann:** nur, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2004 liegt (§ 203 Abs 7).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 68 (`NOR40046696`), § 69 (`NOR40046697`), § 70 (`NOR40046698`), § 71 (`NOR40046699`).

Zitate:
* **§ 68 AußStrG:**
  * § 68 Abs 1 Satz 1: „Wird ein Revisionsrekurs oder eine Zulassungsvorstellung, mit der ein ordentlicher Revisionsrekurs verbunden ist, gegen einen Beschluss erhoben, mit dem über die Sache entschieden worden ist, und findet das Gericht erster Instanz keinen Grund zur Zurückweisung, so ist jeder anderen aktenkundigen Partei eine Gleichschrift zuzustellen.“
  * § 68 Abs 1 Satz 2: „Diese Parteien können binnen vierzehn Tagen eine Beantwortung des Revisionsrekurses mittels Schriftsatzes überreichen; § 65 Abs. 1 zweiter Satz, Abs. 2 zweiter Halbsatz, Abs. 3 Z 3 bis 6 und § 66 Abs. 2 sind sinngemäß anzuwenden.“
  * § 68 Abs 2: „Einwendungen gegen die Rechtzeitigkeit oder Zulässigkeit des Revisionsrekurses oder der Zulassungsvorstellung können nicht durch Rekurs, sondern nur in der Revisionsrekursbeantwortung geltend gemacht werden.“
  * § 68 Abs 3 Satz 1: „Die Frist für die Beantwortung des Revisionsrekurses beginnt bei“
  * § 68 Abs 3 Z 1: „einem Revisionsrekurs, dessen Zulässigkeit das Rekursgericht ausgesprochen hat (ordentlicher Revisionsrekurs), mit der Zustellung der Gleichschrift des Revisionsrekurses durch das Gericht erster Instanz;“
  * § 68 Abs 3 Z 2: „einer Zulassungsvorstellung, mit dem ein ordentlicher Revisionsrekurs verbunden ist, mit der Zustellung der Mitteilung des Rekursgerichts, dass den anderen aktenkundigen Parteien die Beantwortung des Revisionsrekurses freigestellt werde;“
  * § 68 Abs 3 Z 3: „einem außerordentlichen Revisionsrekurs mit der Zustellung der Mitteilung des Obersten Gerichtshofs, dass den anderen aktenkundigen Parteien die Beantwortung des Revisionsrekurses freigestellt werde.“
  * § 68 Abs 4 Satz 1: „Die Revisionsrekursbeantwortung ist einzubringen:“
  * § 68 Abs 4 Z 1: „beim Rekursgericht, wenn dieses den anderen aktenkundigen Parteien nach § 63 Abs. 5 freigestellt hat, eine Revisionsrekursbeantwortung einzubringen;“
  * § 68 Abs 4 Z 2: „beim Obersten Gerichtshof, wenn dieser den anderen aktenkundigen Parteien nach § 71 Abs. 2 freigestellt hat, eine Revisionsrekursbeantwortung einzubringen;“
  * § 68 Abs 4 Z 3: „sonst beim Gericht erster Instanz.“
  * § 68 Abs 5: „Von der Einbringung einer Revisionsrekursbeantwortung sind die anderen Parteien durch Zustellung einer Gleichschrift zu verständigen.“
* **§ 69 AußStrG:**
  * § 69 Abs 1: „Ist ein Revisionsrekurs oder eine Zulassungsvorstellung, mit der ein ordentlicher Revisionsrekurs verbunden ist, nicht schon vom Gericht erster Instanz zurückzuweisen, so hat es die Akten vorzulegen.“
  * § 69 Abs 2: „Einen ordentlichen Revisionsrekurs hat das Gericht erster Instanz, soweit vorgesehen nach dem Einlangen der Beantwortung oder dem fruchtlosen Verstreichen der dafür offenstehenden Frist mit allen die Sache betreffenden Akten dem Gericht zweiter Instanz vorzulegen; dieses hat die Akten nach Anschluss der betreffenden rekursgerichtlichen Akten an den Obersten Gerichtshof weiterzubefördern.“
  * § 69 Abs 3: „Eine Zulassungsvorstellung, mit der ein ordentlicher Revisionsrekurs verbunden ist, hat das Gericht erster Instanz mit allen die Sache betreffenden Akten sofort dem Gericht zweiter Instanz vorzulegen.“
  * § 69 Abs 4: „Einen außerordentlichen Revisionsrekurs hat das Gericht erster Instanz mit allen die Sache betreffenden Akten sofort und unmittelbar dem Obersten Gerichtshof vorzulegen.“
* **§ 70 AußStrG:**
  * § 70 Abs 1 Satz 1: „Der Oberste Gerichtshof darf über den angefochtenen Beschluss nur im Rahmen des Revisionsrekursbegehrens entscheiden.“
  * § 70 Abs 1 Satz 2: „In Verfahren, die von Amts wegen eingeleitet werden können, ist der Oberste Gerichtshof an das Begehren jedoch nicht gebunden; er kann den angefochtenen Beschluss auch zu Ungunsten der anfechtenden Partei abändern.“
  * § 70 Abs 2: „Über einen Revisionsrekurs nach § 64 kann der Oberste Gerichtshof in der Sache selbst entscheiden, wenn die Sache zur Entscheidung reif ist.“
  * § 70 Abs 3 Satz 1: „Ist der Beschluss des Rekursgerichts aufzuheben, so hat es die Sache an das Rekursgericht zurückzuverweisen, wenn nur das Verfahren zweiter Instanz einer Ergänzung bedarf.“
  * § 70 Abs 3 Satz 2: „Bedarf hingegen das Verfahren erster Instanz einer Ergänzung oder leidet dieses an einem von Amts wegen wahrzunehmenden Mangel, so ist auch der Beschluss der ersten Instanz aufzuheben und die Sache an diese zurückzuverweisen.“
  * § 70 Abs 3 Satz 3: „Der Oberste Gerichtshof kann einen Beschluss des Rekursgerichts überdies dann aufheben und die Sache zur neuerlichen Entscheidung an dieses zurückverweisen, wenn sich bei einem Revisionsrekurs aus der Lösung einer erheblichen Rechtsfrage (§ 62 Abs. 1) zur abschließenden Entscheidung über den Anspruch die Notwendigkeit einer näheren Prüfung einzelner Anspruchsgrundlagen oder eingehender Berechnungen ergibt.“
* **§ 71 AußStrG:**
  * § 71 Abs 1: „Bei der Prüfung der Zulässigkeit des Revisionsrekurses ist der Oberste Gerichtshof an einen Ausspruch des Rekursgerichts nach § 59 Abs. 1 Z 2 nicht gebunden.“
  * § 71 Abs 2 Satz 1: „Findet der Oberste Gerichtshof nicht schon bei der ersten Prüfung, dass ein außerordentlicher Revisionsrekurs mangels der Voraussetzungen nach § 62 Abs. 1 zurückzuweisen ist, so hat er dem Revisionsrekursgegner mitzuteilen, dass ihm die Beantwortung des Revisionsrekurses freistehe.“
  * § 71 Abs 2 Satz 2: „Von dieser Mitteilung sind das Gericht erster und zweiter Instanz sowie der Revisionsrekurswerber zu verständigen.“
  * § 71 Abs 2 Satz 3: „Das Rekursgericht hat nach dem Einlangen dieser Verständigung dem Obersten Gerichtshof seine Akten über dieses Verfahren vorzulegen.“
  * § 71 Abs 3 Satz 1: „In der Ausfertigung seiner Entscheidung kann der Oberste Gerichtshof die Wiedergabe des Parteivorbringens und der tatsächlichen Entscheidungsgrundlagen auf das beschränken, was zum Verständnis seiner Rechtsausführungen erforderlich ist.“
  * § 71 Abs 3 Satz 2: „Bestätigt der Oberste Gerichtshof die Entscheidung des Rekursgerichts und erachtet er dessen Begründung für zutreffend, so reicht es aus, wenn er auf deren Richtigkeit hinweist.“
  * § 71 Abs 3 Satz 3: „Die Beurteilung, dass eine geltend gemachte Mangelhaftigkeit oder Aktenwidrigkeit nicht vorliegen, sowie die Zurückweisung eines außerordentlichen Revisionsrekurses bedürfen keiner Begründung.“
  * § 71 Abs 3 Satz 4: „Die Zurückweisung eines ordentlichen Revisionsrekurses wegen Fehlens einer erheblichen Rechtsfrage kann sich auf die Ausführung der Zurückweisungsgründe beschränken.“
  * § 71 Abs 4: „Soweit nichts Abweichendes angeordnet ist, sind die Bestimmungen über den Rekurs mit Ausnahme des § 50 Abs. 1 Z 4 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, bis zu 50 Treffer je Paragraf (§ 68: 19, § 69: 4, § 70: 4, § 71: 22 Treffer). VfGH zu § 68 abgefragt: G329/2018 (12. März 2019) hat gegen die vierzehntägige Frist im Erbrechtsverfahren keine Bedenken. Die Rechtssätze sind nur im Wortlaut gelesen.
* § 68, OGH **RS0123268** (`ECLI:AT:OGH0002:2008:RS0123268`, 2Ob127/07a; 5Ob103/09x; 2Ob11/12z; 2025-11-20): »Die Beantwortung eines jedenfalls unzulässigen Rechtsmittels ist dem Verfahrensgesetz fremd (so schon 6 Ob 24/05f, 1 Ob 362/97k).« Einordnung: nicht modelliert: keine Beantwortung eines jedenfalls unzulässigen Rechtsmittels (im Modell Eingabe ‚kein Grund zur Zurückweisung‘).
* § 68, OGH **RS0132250** (`ECLI:AT:OGH0002:2018:RS0132250`, 6Ob138/18i; 5Ob252/18x; 1Ob126/19i; 2026-07-30): »Der Revisionsrekurs gegen den Beschluss des Rekursgerichts, mit dem ein Rekurs wegen Verspätung zurückgewiesen wurde, ist einseitig.« Einordnung: im Modell berücksichtigt: beim Zurückweisungsbeschluss wegen Verspätung einseitig (`AustrianLawLean.AussStrG.Rekurs.zweiseitig48`).
* § 70, OGH **RS0125725** (`ECLI:AT:OGH0002:2010:RS0125725`, 2Ob8/10f; 2010-02-17): »Der Oberste Gerichtshof kann ohne Bindung an die Anträge der Revisionsrekurswerber auch zu deren Ungunsten selbständig und umfassend über die Vollstreckung entscheiden.« Einordnung: der OGH entscheidet ohne Bindung an die Anträge auch zu Ungunsten (Vollstreckung); im Modell als amtswegiges Verfahren in `AustrianLawLean.AussStrG.RevisionsrekursVerfahren.ogh70Gebunden` abbildbar.
* § 70, OGH **RS0123359** (`ECLI:AT:OGH0002:2008:RS0123359`, 2Ob1/08y; 2Ob39/08m; 5Ob67/09b; 2026-06-23): »Bei einer Entscheidung des OGH gemäß § 70 Abs 2 AußStrG gilt das Verbot der reformatio in peius nicht.« Einordnung: kein Verschlechterungsverbot bei § 70 Abs 2; nicht eigens modelliert.
* § 70, OGH **RS0007037** (`ECLI:AT:OGH0002:1970:RS0007037`, 7Ob203/70; 5Ob672/76; 7Ob70/76; 2026-02-23): »Hat das Rekursgericht einen Rekurs als unzulässig zurückgewiesen, ist es dem OGH verwehrt, anlässlich der Entscheidung über diesen - seiner Ansicht nach verfehlten - Zurückweisungsbeschlusses gleich in der Sache selbst zu erkennen, wenn dadurch der Instanzenzug verschoben würde. Der Oberste Gerichtshof darf nicht sachlich über eine Frage entscheiden, über die er im Hinblick auf § 528 ZPO unter Umständen gar nicht zu entscheiden hätte.« Einordnung: nach Zurückweisung darf der OGH nicht gleich in der Sache erkennen; nicht modelliert.
* § 71, OGH **RS0124792** (`ECLI:AT:OGH0002:2009:RS0124792`, 2Ob81/09i; 1Ob77/11x; 1Ob247/11x; 2025-12-18): »Für eine vor Freistellung durch den OGH eingebrachte Revisionsrekursbeantwortung steht gemäß der analog anzuwendenden Bestimmung des § 508a Abs 2 letzter Satz ZPO kein Kostenersatzanspruch zu.« Einordnung: nicht modelliert: kein Kostenersatz für vor Freistellung eingebrachte Beantwortung (`AussStrG.Kostenersatz`).

Gelesen und ohne Beitrag: Postlauf und unrichtige Adresse (RS0060177, RS0041584, RS0041653), Beantwortung in anderen Verfahren (RS0120614, RS0120860, RS0043897, RS0134738), Vorlage nach AußStrG 1854 und ZPO (RS0109505, RS0109623, RS0110049, RS0109516), Unterhalt (RS0114942), Verfahren (RS0110466, RS0121264, RS0122081, RS0042411, RS0123128, RS0123649, RS0044508, RS0104882, RS0041679).

## Befunde

* **Die Beantwortungsfrist beginnt je nach Art an drei verschiedenen Ereignissen (`ausstr_beginn68`).**
* **Die Beantwortung geht an drei verschiedene Stellen (`ausstr_einbringung68`).**
* **§ 71 Abs 4 nimmt § 50 Abs 1 Z 4 aus (`ausstr_sinngemaess71`).**

## Annahmen

* Die Art des Revisionsrekurses, die Tage der Zustellung oder Mitteilung und die Entscheidungsreife sind Eingaben.

## Nicht modelliert

* **§ 68 Abs 5** (Verständigung), **§ 69 Abs 2 Halbsatz 2** (Weiterbeförderung), **§ 71 Abs 2 Satz 2 und 3** (Verständigungen und Aktenvorlage), **§ 71 Abs 3** (Befugnisse zur Begründung).

@nicht-modelliert p68/abs5: Verständigung der anderen Parteien ohne prüfbare Voraussetzung.
@nicht-modelliert p71/abs2/satz2: Verständigung der Gerichte und des Revisionsrekurswerbers.
@nicht-modelliert p71/abs2/satz3: Aktenvorlage nach Verständigung.
@nicht-modelliert p71/abs3/satz1: Befugnis zur Kürzung der Ausfertigung.
@nicht-modelliert p71/abs3/satz2: Befugnis zum Verweis auf die Begründung.
@nicht-modelliert p71/abs3/satz4: Befugnis zur beschränkten Ausführung der Zurückweisungsgründe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68 bis 71 AußStrG, OGH RS0132250 (Beantwortung, Vorlage, Entscheidung, Verfahren vor dem OGH) | `ausstr_beginn68`, `ausstr_einbringung68`, `ausstr_sinngemaess71`

namespace AustrianLawLean.AussStrG.RevisionsrekursVerfahren

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Fristen (tagesfrist23)

/-- Die Art des zu beantwortenden Rechtsmittels (§ 68 Abs 3). -/
inductive Beantwortungsart68 where
  /-- Ordentlicher Revisionsrekurs. -/
  | ordentlich
  /-- Zulassungsvorstellung mit ordentlichem Revisionsrekurs. -/
  | zulassungsvorstellung
  /-- Außerordentlicher Revisionsrekurs. -/
  | ausserordentlich
  deriving DecidableEq, Repr

/-- **§ 68 Abs 1 Satz 1:** Ist jeder anderen aktenkundigen Partei eine Gleichschrift zuzustellen? Wenn über die Sache entschieden wurde und das Erstgericht keinen Grund zur Zurückweisung findet.
    * @key 20003047/p68/abs1/satz1 -/
def gleichschriftZuzustellen68 (ueberDieSache zurueckweisungsgrund : Bool) : Ausgang :=
  if ueberDieSache && !zurueckweisungsgrund then .besteht else .nichtGeregelt

/-- Die Ereignisse, an die die Frist anknüpft. -/
structure Ereignisse68 where
  /-- Zustellung der Gleichschrift durch das Erstgericht. -/
  gleichschriftZugestellt : Option Tag
  /-- Zustellung der Mitteilung des Rekursgerichts über die Freistellung. -/
  mitteilungRekursgericht : Option Tag
  /-- Zustellung der Mitteilung des Obersten Gerichtshofs über die Freistellung. -/
  mitteilungOGH : Option Tag

/-- **§ 68 Abs 3:** Der Beginn der Beantwortungsfrist.
    * @key 20003047/p68/abs3/satz1
    * @key 20003047/p68/abs3/z1
    * @key 20003047/p68/abs3/z2
    * @key 20003047/p68/abs3/z3 -/
def fristbeginn68 (a : Beantwortungsart68) (e : Ereignisse68) : Option Tag :=
  match a with
  | .ordentlich => e.gleichschriftZugestellt
  | .zulassungsvorstellung => e.mitteilungRekursgericht
  | .ausserordentlich => e.mitteilungOGH

/-- **§ 68 Abs 1 Satz 2:** Letzter Tag der Beantwortungsfrist: vierzehn Tage ab Beginn (‚none‘: noch nicht begonnen).
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    * @key 20003047/p68/abs1/satz2 -/
def beantwortungsfristEnde68 (k : Fristkalender) (a : Beantwortungsart68) (e : Ereignisse68) : Option Tag :=
  (fristbeginn68 a e).map (fun b => letzterTag (fun a => tagesfrist23 k a 14) b)

/-- Wo die Beantwortung einzubringen ist. -/
inductive Einbringungsstelle68 where
  | rekursgericht
  | obersterGerichtshof
  | erstgericht
  deriving DecidableEq, Repr

/-- **§ 68 Abs 4:** Die Einbringungsstelle nach der Freistellung.
    * @key 20003047/p68/abs4/satz1
    * @key 20003047/p68/abs4/z1
    * @key 20003047/p68/abs4/z2
    * @key 20003047/p68/abs4/z3 -/
def einbringungsstelle68 (freigestelltVomRekursgericht freigestelltVomOGH : Bool) : Einbringungsstelle68 :=
  if freigestelltVomRekursgericht then .rekursgericht else if freigestelltVomOGH then .obersterGerichtshof else .erstgericht

/-- **§ 68 Abs 2:** Auf welchem Weg können Einwendungen gegen Rechtzeitigkeit oder Zulässigkeit erhoben werden? Nur in der Beantwortung, nicht durch Rekurs.
    * @key 20003047/p68/abs2 -/
def einwendungGegenZulaessigkeit68 (inDerBeantwortung : Bool) : Ausgang := if inDerBeantwortung then .nichtGeregelt else .ausgeschlossen

/-- Wohin das Erstgericht die Akten sendet. -/
inductive Vorlageweg69 where
  /-- Keine Vorlage (Zurückweisung durch das Erstgericht). -/
  | keineVorlage
  /-- Nach Beantwortung oder Fristablauf an das Gericht zweiter Instanz (dieses befördert an den OGH). -/
  | ueberRekursgerichtNachBeantwortung
  /-- Sofort an das Gericht zweiter Instanz. -/
  | sofortAnRekursgericht
  /-- Sofort und unmittelbar an den OGH. -/
  | sofortAnOGH
  deriving DecidableEq, Repr

/-- **§ 69:** Die Vorlage der Akten.
    * @key 20003047/p69/abs1
    * @key 20003047/p69/abs2
    * @key 20003047/p69/abs3
    * @key 20003047/p69/abs4 -/
def vorlage69 (vomErstgerichtZurueckzuweisen : Bool) (a : Beantwortungsart68) : Vorlageweg69 :=
  if vomErstgerichtZurueckzuweisen then .keineVorlage
  else match a with
    | .ordentlich => .ueberRekursgerichtNachBeantwortung
    | .zulassungsvorstellung => .sofortAnRekursgericht
    | .ausserordentlich => .sofortAnOGH

/-- **§ 70 Abs 1:** Ist der OGH an das Begehren gebunden? Außer in Verfahren, die von Amts wegen eingeleitet werden können.
    * @key 20003047/p70/abs1/satz1
    * @key 20003047/p70/abs1/satz2 -/
def ogh70Gebunden (vonAmtsWegenEinleitbar : Bool) : Bool := !vonAmtsWegenEinleitbar

/-- **§ 70 Abs 2:** Darf der OGH bei einem Revisionsrekurs gegen einen Aufhebungsbeschluss (§ 64) in der Sache entscheiden? Wenn sie reif ist.
    * @key 20003047/p70/abs2 -/
def sachentscheidungNachPar64 (entscheidungsreif : Wertung) : Ausgang := Ausgang.ausWertung entscheidungsreif

/-- Welche Instanz die Sache zurückbekommt. -/
inductive Zurueckverweisung70 where
  | rekursgericht
  | beideInstanzen
  deriving DecidableEq, Repr

/-- **§ 70 Abs 3 Satz 1 und 2:** Wohin wird bei Aufhebung des Rekursbeschlusses zurückverwiesen? Bei bloßem Ergänzungsbedarf des zweiten Verfahrens an das Rekursgericht; bei Ergänzungsbedarf oder von Amts wegen
    wahrzunehmendem Mangel des ersten wird auch der erste Beschluss aufgehoben und dorthin verwiesen.
    * @key 20003047/p70/abs3/satz1
    * @key 20003047/p70/abs3/satz2 -/
def zurueckverweisung70 (ergaenzungErsteInstanz amtswegigerMangelErsterInstanz : Bool) : Zurueckverweisung70 :=
  if ergaenzungErsteInstanz || amtswegigerMangelErsterInstanz then .beideInstanzen else .rekursgericht

/-- **§ 70 Abs 3 Satz 3:** Darf der OGH auch wegen nötiger näherer Prüfungen oder Berechnungen an das Rekursgericht zurückverweisen? Wenn sie sich aus der Lösung der erheblichen Rechtsfrage ergeben.
    * @key 20003047/p70/abs3/satz3 -/
def zurueckverweisungWegenBerechnungen70 (ausLoesungDerErheblichenFrage naeherePruefungNoetig : Bool) : Ausgang :=
  if ausLoesungDerErheblichenFrage && naeherePruefungNoetig then .besteht else .nichtGeregelt

/-- **§ 71 Abs 1:** Ist der Oberste Gerichtshof bei der Prüfung der Zulässigkeit an diesen Ausspruch gebunden? An den nach § 59 Abs 1 Z 2 nicht, er kann also trotz Zulassung zurückweisen; zu den anderen Aussprüchen sagt Abs 1 nichts.
    * @key 20003047/p71/abs1 -/
def ohgGebunden71 : AustrianLawLean.AussStrG.RekursAusspruch.Ausspruch59Ziel → Ausgang
  | .zulassung => .ausgeschlossen
  | _ => .nichtGeregelt

/-- **§ 71 Abs 2 Satz 1:** Ist dem Gegner die Beantwortung freizustellen? Wenn der außerordentliche Revisionsrekurs nicht schon bei der ersten Prüfung mangels § 62 Abs 1 zurückzuweisen ist.
    * @key 20003047/p71/abs2/satz1 -/
def freistellung71 (beiErsterPruefungZurueckzuweisen : Bool) : Ausgang := if beiErsterPruefungZurueckzuweisen then .nichtGeregelt else .besteht

/-- **§ 71 Abs 3 Satz 3:** Besteht für diese Entscheidung eine Begründungspflicht? Für die Verneinung von Mangelhaftigkeit oder Aktenwidrigkeit und die Zurückweisung eines außerordentlichen Revisionsrekurses nicht (ausgeschlossen); sonst sagt Satz 3 nichts.
    * @key 20003047/p71/abs3/satz3 -/
def begruendungsPflicht71 (verneinungEinerRuege zurueckweisungAusserordentlich : Bool) : Ausgang :=
  if verneinungEinerRuege || zurueckweisungAusserordentlich then .ausgeschlossen else .nichtGeregelt

/-- **§ 71 Abs 4:** Gelten die Bestimmungen über den Rekurs sinngemäß? Ja, soweit nichts Abweichendes angeordnet ist, **nicht** § 50 Abs 1 Z 4.
    * @key 20003047/p71/abs4 -/
def sinngemaess71 (abweichendAngeordnet vorschriftIstPar50Abs1Z4 : Bool) : Ausgang :=
  if vorschriftIstPar50Abs1Z4 || abweichendAngeordnet then .ausgeschlossen else .besteht

theorem ausstr_gleichschrift68 :
    gleichschriftZuzustellen68 true false = .besteht ∧ gleichschriftZuzustellen68 true true = .nichtGeregelt ∧ gleichschriftZuzustellen68 false false = .nichtGeregelt := by decide

theorem ausstr_beginn68 :
    fristbeginn68 .ordentlich ⟨some 1, some 2, some 3⟩ = some 1 ∧ fristbeginn68 .zulassungsvorstellung ⟨some 1, some 2, some 3⟩ = some 2 ∧
    fristbeginn68 .ausserordentlich ⟨some 1, some 2, some 3⟩ = some 3 ∧ beantwortungsfristEnde68 kalender2026 .ausserordentlich ⟨some 1, none, none⟩ = none ∧
    beantwortungsfristEnde68 kalender2026 .ordentlich ⟨some (tagNr 2026 12 10), none, none⟩ = some (tagNr 2026 12 24) := by decide

theorem ausstr_einbringung68 :
    einbringungsstelle68 true false = .rekursgericht ∧ einbringungsstelle68 false true = .obersterGerichtshof ∧ einbringungsstelle68 false false = .erstgericht ∧
    einwendungGegenZulaessigkeit68 false = .ausgeschlossen ∧ einwendungGegenZulaessigkeit68 true = .nichtGeregelt := by decide

theorem ausstr_vorlage69 :
    vorlage69 true .ordentlich = .keineVorlage ∧ vorlage69 false .ordentlich = .ueberRekursgerichtNachBeantwortung ∧
    vorlage69 false .zulassungsvorstellung = .sofortAnRekursgericht ∧ vorlage69 false .ausserordentlich = .sofortAnOGH := by decide

theorem ausstr_entscheidung70 :
    ogh70Gebunden false = true ∧ ogh70Gebunden true = false ∧ sachentscheidungNachPar64 .ja = .besteht ∧ sachentscheidungNachPar64 .offen = .offen ∧
    zurueckverweisung70 false false = .rekursgericht ∧ zurueckverweisung70 true false = .beideInstanzen ∧ zurueckverweisung70 false true = .beideInstanzen ∧
    zurueckverweisungWegenBerechnungen70 true true = .besteht ∧ zurueckverweisungWegenBerechnungen70 true false = .nichtGeregelt ∧
    zurueckverweisungWegenBerechnungen70 false true = .nichtGeregelt := by decide

theorem ausstr_verfahren71 :
    freistellung71 false = .besteht ∧ freistellung71 true = .nichtGeregelt ∧
    begruendungsPflicht71 true false = .ausgeschlossen ∧ begruendungsPflicht71 false true = .ausgeschlossen ∧ begruendungsPflicht71 false false = .nichtGeregelt := by decide

theorem ausstr_bindung_ohg71 :
    ohgGebunden71 .zulassung = .ausgeschlossen ∧ ohgGebunden71 .jedenfallsUnzulaessig = .nichtGeregelt ∧ ohgGebunden71 .bewertung = .nichtGeregelt := by decide

theorem ausstr_sinngemaess71 :
    sinngemaess71 false false = .besteht ∧ sinngemaess71 false true = .ausgeschlossen ∧ sinngemaess71 true false = .ausgeschlossen := by decide

end AustrianLawLean.AussStrG.RevisionsrekursVerfahren
