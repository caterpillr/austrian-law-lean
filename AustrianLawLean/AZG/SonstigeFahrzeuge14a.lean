import AustrianLawLean.AZG.LenkerArbeitszeit13b
import AustrianLawLean.AZG.Ruhezeiten
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Lenken sonstiger Fahrzeuge (§§ 14a bis 15d AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 14a (`NOR40080995`),
§ 15 (`NOR40177199`), § 15a (`NOR40114803`), § 15b (`NOR40080998`), § 15c (`NOR40243240`), § 15d (`NOR40243241`).

In Kraft: § 14a und § 15b ab 11. April 2007, § 15 ab 1. Jänner 2016, § 15a ab 31. Dezember 2009, §§ 15c und 15d ab 1. Juni 2022.

Die §§ 14a bis 15d gelten nur für das Lenken sonstiger Fahrzeuge (§ 13a Abs 3, `AZG.Fahrzeuge13`) durch Arbeitnehmer ab 18 Jahren.
Für VO-Fahrzeuge gilt die Verordnung (EG) Nr. 561/2006 (`AZG.UnionsLenkzeiten13a`), die auch die Rechenregel für Pausen teilt.
Gerechnet wird die geltende Fassung. Die Funktionen haben kein Datum und rechnen auch für frühere Tage die geltende Fassung; ob sie am
Tag des Sachverhalts galt, muss der Aufrufer prüfen.

Zitate:
* **§ 14a AZG:**
  * § 14a Abs 1 Satz 1: „Innerhalb der zulässigen Arbeitszeit darf die gesamte tägliche Lenkzeit zwischen zwei Ruhezeiten acht Stunden nicht überschreiten.“
  * § 14a Abs 1 Satz 2: „Der Kollektivvertrag, für Betriebe, für die kein Kollektivvertrag wirksam ist, die Betriebsvereinbarung, kann zulassen, dass die Lenkzeit bis auf neun Stunden, zweimal wöchentlich jedoch bis auf zehn Stunden ausgedehnt wird.“
  * § 14a Abs 2 Satz 1: „Innerhalb einer Woche darf die gesamte Lenkzeit 48 Stunden nicht überschreiten.“
  * § 14a Abs 2 Satz 2: „Der Kollektivvertrag, für Betriebe, für die kein Kollektivvertrag wirksam ist, die Betriebsvereinbarung, kann eine Verlängerung der wöchentlichen Lenkzeit bis auf 56 Stunden zulassen.“
  * § 14a Abs 2 Satz 3: „Innerhalb eines Zeitraumes von zwei aufeinander folgenden Wochen darf die Lenkzeit 90 Stunden nicht überschreiten.“
  * § 14a Abs 3: „Bei Unterbrechung der täglichen Ruhezeit bei kombinierter Beförderung beginnt eine neue tägliche Lenkzeit nach Ablauf der gesamten Ruhezeit.“
* **§ 15 AZG:**
  * § 15 Abs 1: „Nach einer Lenkzeit von höchstens vier Stunden ist eine Lenkpause von mindestens 30 Minuten einzulegen.“
  * § 15 Abs 1a: „Der Kollektivvertrag kann zulassen, dass anstelle der Lenkpause nach Abs. 1 eine Lenkpause nach Art. 7 der Verordnung (EG) Nr. 561/2006 einzulegen ist.“
  * § 15 Abs 2 Satz 1: „Zeiten, die der Lenker im fahrenden Fahrzeug verbringt, ohne es zu lenken, können auf Lenkpausen angerechnet werden.“
  * § 15 Abs 2 Satz 2: „Andere Arbeiten dürfen nicht ausgeübt werden.“
  * § 15 Abs 3: „Lenkpausen dürfen nicht auf die tägliche Ruhezeit angerechnet werden.“
* **§ 15a AZG:**
  * § 15a Abs 1: „Für Lenker im regionalen Kraftfahrlinienverkehr gelten die Abweichungen gemäß Abs. 2 bis 5.“
  * § 15a Abs 2 Satz 1: „Abweichend von § 12 Abs. 1 kann durch Kollektivvertrag zugelassen werden, dass an Tagen, an denen eine tägliche Ruhezeit von mindestens zwölf Stunden eingehalten wird, diese Ruhezeit in zwei oder drei Abschnitten genommen werden kann, wobei ein Teil mindestens acht zusammenhängende Stunden, die übrigen Teile jeweils mindestens eine Stunde betragen müssen.“
  * § 15a Abs 2 Satz 2: „In diesen Fällen beginnt abweichend von § 13b Abs. 1 zweiter Satz eine neue Tagesarbeitszeit nach Ablauf des mindestens achtstündigen Teiles der Ruhezeit.“
  * § 15a Abs 3 Satz 1: „Durch Kollektivvertrag kann abweichend von § 12 Abs. 2 zugelassen werden, dass die tägliche Ruhezeit dreimal wöchentlich auf mindestens neun zusammenhängende Stunden verkürzt wird.“
  * § 15a Abs 3 Satz 2: „Wird die tägliche Ruhezeit verkürzt, ist dem Lenker bis zum Ende der folgenden Woche eine zusätzliche Ruhezeit im Ausmaß der Verkürzung zu gewähren.“
  * § 15a Abs 3 Satz 3: „Diese als Ausgleich zustehende Ruhezeit ist zusammen mit einer anderen mindestens achtstündigen Ruhezeit zu gewähren.“
  * § 15a Abs 4 Satz 1: „Abweichend von § 15 Abs. 1 ist nach einer Lenkzeit von höchstens viereinhalb Stunden eine Lenkpause von mindestens 45 Minuten einzulegen.“
  * § 15a Abs 4 Satz 2: „Durch Kollektivvertrag kann zugelassen werden, dass diese Lenkpause ersetzt wird durch“
  * § 15a Abs 4 Z 1: „mehrere Lenkpausen von mindestens 15 Minuten, die in die Lenkzeit oder unmittelbar nach dieser so einzufügen sind, dass bei Beginn des letzten Teiles der Lenkpause die Lenkzeit von viereinhalb Stunden noch nicht überschritten sein darf, oder“
  * § 15a Abs 4 Z 2: „eine Lenkpause von mindestens 15 Minuten und eine Lenkpause von mindestens 30 Minuten, wobei bei Beginn der zweiten Lenkpause die Lenkzeit von viereinhalb Stunden noch nicht überschritten sein darf, oder“
  * § 15a Abs 4 Z 3: „mehrere Lenkpausen von mindestens je zehn Minuten, wenn die Gesamtdauer der Lenkpausen mindestens ein Sechstel der fahrplanmäßigen Lenkzeit beträgt, oder“
  * § 15a Abs 4 Z 4: „eine Lenkpause von mindestens 30 Minuten nach einer ununterbrochenen Lenkzeit von höchstens viereinhalb Stunden.“
  * § 15a Abs 5: „Für Betriebe, für die kein Kollektivvertrag wirksam ist, kann die Betriebsvereinbarung Abweichungen nach Abs. 2 bis 4 zulassen.“
* **§ 15b AZG:**
  * § 15b Abs 1 Satz 1: „Durch Kollektivvertrag kann zugelassen werden, dass Zeiten, in denen ein Lenker ein Fahrzeug begleitet, das auf einem Fährschiff oder der Eisenbahn befördert wird, als Ruhepausen oder als Ruhezeiten gelten.“
  * § 15b Abs 1 Satz 2: „Eine Ruhezeit ist dann gegeben, wenn“
  * § 15b Abs 1 Z 1: „diese Zeit mindestens drei Stunden beträgt und“
  * § 15b Abs 1 Z 2: „dem Lenker ein Bett oder eine Schlafkabine zur Verfügung steht.“
  * § 15b Abs 2 Satz 1: „Durch Kollektivvertrag kann eine zweimalige Unterbrechung der täglichen Ruhezeit zugelassen werden, wenn“
  * § 15b Abs 2 Z 1: „Zeiten unter den Bedingungen des Abs. 1 zum Teil an Land, zum Teil auf dem Fährschiff oder der Eisenbahn verbracht werden,“
  * § 15b Abs 2 Z 2: „die Unterbrechung eine Stunde nicht übersteigt, und“
  * § 15b Abs 2 Z 3: „dem Lenker während der gesamten täglichen Ruhezeit ein Bett oder eine Schlafkabine zur Verfügung steht.“
* **§ 15c AZG:**
  * § 15c: „Lenkerinnen und Lenker dürfen nicht nach Maßgabe der zurückgelegten Strecke, der Schnelligkeit der Auslieferung oder der Menge der beförderten Güter entlohnt werden, auch nicht in Form von Prämien oder Zuschlägen für diese Fahrtstrecken oder Gütermengen, es sei denn, dass diese Entgelte nicht geeignet sind, die Sicherheit im Straßenverkehr zu beeinträchtigen oder Verstöße gegen dieses Bundesgesetz zu begünstigen.“
* **§ 15d AZG:**
  * § 15d Abs 1 Satz 1: „Wenn es mit der Sicherheit im Straßenverkehr vereinbar ist, kann der Lenker, um einen geeigneten Halteplatz zu erreichen, von den §§ 14a, 15, 15a und 15b sowie einer Verordnung gemäß § 15e abweichen, soweit dies erforderlich ist, um die Sicherheit der Fahrgäste, des Fahrzeugs oder seiner Ladung zu gewährleisten.“
  * § 15d Abs 1 Satz 2: „Art und Grund der Abweichung sind zu vermerken“
  * § 15d Abs 1 Z 1: „auf dem Schaublatt, wenn das Fahrzeug mit einem analogen Kontrollgerät ausgerüstet ist,“
  * § 15d Abs 1 Z 2: „auf dem Ausdruck des Kontrollgeräts, wenn das Fahrzeug mit einem digitalen Kontrollgerät ausgerüstet ist,“
  * § 15d Abs 1 Z 3: „im Arbeitszeitplan in den Fällen des Art. 16 Abs. 1 der Verordnung (EG) Nr. 561/2006,“
  * § 15d Abs 1 Z 4: „in den Arbeitszeitaufzeichnungen in den übrigen Fällen.“
  * § 15d Abs 2: „Für Lenkerinnen und Lenker, die als gemäß § 97 Abs. 2 der Straßenverkehrsordnung 1960, BGBl. Nr. 159/1960, beeidete Straßenaufsichtsorgane mit der Begleitung von Sondertransporten beauftragt werden, sind Abweichungen nach Abs. 1 auch zulässig, wenn dies für die Sicherheit der Ladung des Sondertransportes erforderlich ist.“
  * § 15d Abs 3 Satz 1: „Sofern die Sicherheit im Straßenverkehr nicht gefährdet wird, kann die Lenkerin oder der Lenker unter außergewöhnlichen Umständen von § 14a Abs. 1 und 2 abweichen, um die Betriebsstätte der Arbeitgeberin oder des Arbeitgebers oder den eigenen Wohnsitz zu erreichen, um eine regelmäßige wöchentliche Ruhezeit, im Fall der Z 1 auch eine verkürzte wöchentliche Ruhezeit, einzulegen.“
  * § 15d Abs 3 Satz 2: „In diesen Fällen kann die tägliche oder die wöchentliche Lenkzeit“
  * § 15d Abs 3 Z 1: „entweder um bis zu einer Stunde überschritten werden, oder“
  * § 15d Abs 3 Z 2: „um bis zu zwei Stunden überschritten werden, sofern unmittelbar vor dieser Überschreitung eine ununterbrochene Lenk- oder Ruhepause von mindestens 30 Minuten eingelegt wurde.“
  * § 15d Abs 3 Schlussteil Satz 1: „Eine Verlängerung der wöchentlichen Höchstarbeitszeit gemäß § 13b ist unzulässig.“
  * § 15d Abs 3 Schlussteil Satz 2: „Jede Lenkzeitverlängerung ist durch eine Ruhezeit von gleicher Dauer auszugleichen, die in Verbindung mit einer ununterbrochenen täglichen oder wöchentlichen Ruhezeit bis zum Ende der dritten Woche nach der betreffenden Woche genommen werden muss. Abs. 1 letzter Satz ist anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, Justiz: ‚AZG §14a‘ 0, ‚§15‘ 4 (gelesen), ‚§§15a bis 15f‘ je 0; VwGH ‚§14a‘ 0, ‚§15‘ 35 Treffer (10
gezeigt, gelesen nur 94/11/0108 zur alten Gliederung und 91/19/0073); VwGH zu §§ 15a bis 15d nicht abgefragt. Justiz, Suche in den
Rechtssätzen am 27. Dezember 2026: ‚geteilter Dienst Lenker‘ 0, ‚Kilometergeld Lenker Arbeitszeitgesetz‘ 0, ‚Gütermenge Entlohnung
Lenker‘ 0, ‚Wendezeiten‘ 2 Treffer; Justiz, Suche in den Entscheidungstexten ‚§ 15a Arbeitszeitgesetz Wendezeiten‘ 1 Treffer
(8ObA35/20k).

* **OGH RS0051961** (`ECLI:AT:OGH0002:1995:RS0051961`): »Eine Lenkpause liegt nur vor, wenn der Dienst am Steuer des Kraftfahrzeuges unterbrochen wird und dabei die Erholung des Lenkers gewährleistet wird. Das ist zB dann nicht der Fall, wenn der Lenker andere Arbeitsleistung zu erbringen hat.«
* **OGH RS0051945** (`ECLI:AT:OGH0002:1995:RS0051945`): »Kürzere als die gesetzlich angeordneten oder kollektivvertraglich zugelassenen Unterbrechungen der Lenkzeit sind keine Lenkpausen.«
* **OGH RS0051968** (`ECLI:AT:OGH0002:1995:RS0051968`): »Im Hinblick auf die Bestimmungen des AZG ist eine "individuelle " Lenkpausenregelung (durch den Lenker) nicht vorgesehen und daher gesetzwidrig.«
* **OGH 8ObA35/20k** (27. Mai 2020, `ECLI:AT:OGH0002:2020:008OBA00035.20K.0527.000`, außerordentliche Revision zurückgewiesen): Zu
  § 15a Abs 2: Der Kollektivvertrag für private Autobusbetriebe lässt die Teilung der Ruhezeit zu. Eine Zeit, über die der Lenker frei
  verfügen kann, ist keine Arbeitszeit, »gleichgültig ob man sie als Ruhepause, als Lenkpause oder als Freizeit qualifiziert«. Bei
  vereinbarter geteilter Ruhezeit wird sie nicht nach den Stehzeiten des Kollektivvertrags bezahlt.
* **VwGH 91/19/0073** (25. Februar 1993, alte Gliederung): Die Übertretung der Lenk- und Einsatzzeit ist ein Ungehorsamsdelikt
  (`ECLI:AT:VWGH:1993:1991190073.X01`); der Arbeitgeber muss ein Kontrollsystem einrichten und »die Arbeitsbedingungen und
  Entlohnungsmethoden so zu gestalten, daß sie keinen Anreiz zur Verletzung der Arbeitszeitvorschriften darstellen«
  (`ECLI:AT:VWGH:1993:1991190073.X00`, Erkenntnis). Nicht gerechnet (Strafrecht, § 28).
* Gestrichen: RS0051949 (Wettbewerbsrecht); VwGH 94/11/0108 (alte Fassung des § 15).

## Spannungen

### Lenkpause in Teilen: § 15a Abs 4 Z 1
**Art:** Ergänzung
Z 1 verlangt ‚mehrere Lenkpausen von mindestens 15 Minuten‘, nennt aber keine Gesamtdauer. Die 45 Minuten des ersten Satzes sind die
Pause, die ersetzt wird. Liest man sie mit, braucht es 45 Minuten; liest man nur den Wortlaut, genügen zwei Teile. Bei weniger als
45 Minuten ist das Ergebnis deshalb offen (`AZG.SonstigeFahrzeuge14a.azg_linie_z1_ohne_summe`).

**Wortlautfragen.**
* Bei Z 2 wird eine Pause von 45 Minuten am Stück mitgezählt (sie enthält beide Teile). Wer die Pause nach Satz 1 einhält, hält auch
  Z 3 ein.
* § 15a Abs 4 Z 3 nennt keine Höchstlenkzeit am Stück. Ob die viereinhalb Stunden des Satzes 1 daneben gelten, ist offen; reichen die
  Pausen nach Z 3, aber es wird länger am Stück gelenkt, ist das Ergebnis offen.
* § 15b Abs 2 Z 2 ‚die Unterbrechung eine Stunde nicht übersteigt‘: ob jede der zwei Unterbrechungen oder beide zusammen, sagt der
  Satz nicht; wo die Lesarten auseinandergehen, ist offen (`AZG.SonstigeFahrzeuge14a.azg_faehre_unterbrechung_offen`).
* § 14a Abs 1 spricht von der Lenkzeit ‚zwischen zwei Ruhezeiten‘ und lässt die zehn Stunden ‚zweimal wöchentlich‘ zu; die neun
  Stunden sind nicht gezählt.

## Befunde

* **Befund:** Mit einem sonstigen Fahrzeug sind ohne Kollektivvertrag höchstens acht Stunden Lenkzeit am Tag erlaubt, obwohl die
  Arbeitszeit bis zu zwölf Stunden gehen kann (`azg_lenkzeit_tag`).
* **Befund:** Nach höchstens vier Stunden Lenkzeit ist eine Lenkpause von 30 Minuten einzulegen, im regionalen Linienverkehr nach
  viereinhalb Stunden eine von 45 (`azg_lenkpause_grundfall`, `azg_linie_pause`).
* **Befund:** Eine Pause zählt nur, wenn keine andere Arbeit geleistet wird; im fahrenden Fahrzeug darf sie verbracht werden
  (`azg_pause_andere_arbeit`).
* **Befund:** Wer im Linienverkehr gar keine Pause braucht oder die lange Pause nimmt, verstößt auch nach den Sonderregeln des
  Kollektivvertrags nicht (`azg_linie_z3_ohne_faellige_pause`).

**Annahmen:** Zeiten in Minuten. Die Abschnitte eines Tages stehen in zeitlicher Folge. Ob eine Sache ‚die Sicherheit im Straßenverkehr‘
beeinträchtigt oder gefährdet, ist eine Wertung der Person, die den Sachverhalt beurteilt, und wird als `Wertung` eingegeben.

## Nicht modelliert

* @nicht-modelliert p15a/abs1: Anwendungsbereich; steht in jeder Funktion des § 15a als Eingabe.
* Verordnungen nach § 15e, die Strafen (§ 28) und die Lohnfolgen einer verbotenen Entgeltabrede.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14a, 15, 15a, 15b, 15c, 15d AZG, OGH RS0051961, RS0051945, RS0051968, 8ObA35/20k | `azg_lenkzeit_tag`, `azg_lenkpause_grundfall`, `azg_linie_pause`, `azg_pause_andere_arbeit`, `azg_linie_z1_ohne_summe`, `azg_halteplatz_verlaengerung`

set_option autoImplicit false

namespace AustrianLawLean.AZG.SonstigeFahrzeuge14a

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ## Lenkzeit (§ 14a) -/

/-- § 14a Abs 1: tägliche Lenkzeit zwischen zwei Ruhezeiten: acht Stunden; mit Zulassung bis neun, zweimal wöchentlich bis zehn.
    `zehnerTage`: wie oft in dieser Woche davor schon mehr als neun Stunden gelenkt wurde.
    @key p14a/abs1/satz1
    @key p14a/abs1/satz2 -/
def tagLenkzeit (minuten zehnerTage : Nat) (zugelassen : Wertung) : Wertung :=
  if minuten ≤ 480 then .ja
  else if minuten ≤ 540 then zugelassen
  else if minuten ≤ 600 && decide (zehnerTage < 2) then zugelassen
  else .nein

/-- § 14a Abs 2 Satz 1 und 2: Lenkzeit einer Woche: 48 Stunden, mit Zulassung 56.
    @key p14a/abs2/satz1
    @key p14a/abs2/satz2 -/
def wochenLenkzeit (minuten : Nat) (zugelassen : Wertung) : Wertung :=
  if minuten ≤ 2880 then .ja else if minuten ≤ 3360 then zugelassen else .nein

/-- § 14a Abs 2 Satz 3: Zwei aufeinanderfolgende Wochen: höchstens 90 Stunden; keine Zulassung ändert das. Jede Woche zusätzlich
    nach Satz 1 und 2.
    @key p14a/abs2/satz3 -/
def zweiWochenLenkzeit (erste zweite : Nat) (zugelassen : Wertung) : Wertung :=
  .und (.ofBool (decide (erste + zweite ≤ 5400))) (.und (wochenLenkzeit erste zugelassen) (wochenLenkzeit zweite zugelassen))

/-! ## Lenkpausen: ein Rechenkern (§ 15, § 15a Abs 4 AZG, Art 7 VO) -/

/-- Ein Abschnitt der Fahrt in zeitlicher Folge (Minuten). -/
inductive Abschnitt where
  | lenken (minuten : Nat)
  | pause (minuten : Nat)
  /-- Im fahrenden Fahrzeug, ohne zu lenken. -/
  | mitfahren (minuten : Nat)
  | andereArbeit (minuten : Nat)
  deriving DecidableEq, Repr

/-- § 15 Abs 2: Pause und Mitfahrt zählen als Lenkpause und werden zusammengelegt; andere Arbeit unterbricht.
    @key p15/abs2/satz1
    @key p15/abs2/satz2 -/
def zusammenlegen : List Abschnitt → List Abschnitt
  | [] => []
  | a :: rest =>
    match a, zusammenlegen rest with
    | .pause n, .pause m :: r => .pause (n + m) :: r
    | .mitfahren n, .pause m :: r => .pause (n + m) :: r
    | .mitfahren n, r => .pause n :: r
    | x, r => x :: r

/-- Der Kern: Nach höchstens `maxLenk` Minuten Lenkzeit seit der letzten vollständigen Pause muss `genuegt` für die seither
    eingelegten Pausenteile (jeder mindestens `mindestTeil`) erfüllt sein. Kürzere Unterbrechungen zählen nicht (RS0051945). -/
def pausenKern (maxLenk mindestTeil : Nat) (genuegt : List Nat → Bool) : List Abschnitt → Nat → List Nat → Bool
  | [], _, _ => true
  | .lenken n :: r, gelenkt, teile =>
    decide (gelenkt + n ≤ maxLenk) && pausenKern maxLenk mindestTeil genuegt r (gelenkt + n) teile
  | .pause n :: r, gelenkt, teile =>
    if mindestTeil ≤ n then
      (if genuegt (teile ++ [n]) then pausenKern maxLenk mindestTeil genuegt r 0 []
       else pausenKern maxLenk mindestTeil genuegt r gelenkt (teile ++ [n]))
    else pausenKern maxLenk mindestTeil genuegt r gelenkt teile
  | .mitfahren _ :: r, gelenkt, teile => pausenKern maxLenk mindestTeil genuegt r gelenkt teile
  | .andereArbeit _ :: r, gelenkt, teile => pausenKern maxLenk mindestTeil genuegt r gelenkt teile

def pausenOk (maxLenk mindestTeil : Nat) (genuegt : List Nat → Bool) (fahrt : List Abschnitt) : Bool :=
  pausenKern maxLenk mindestTeil genuegt (zusammenlegen fahrt) 0 []

/-- Ein Teil von mindestens `n`. -/
def einTeil (n : Nat) (teile : List Nat) : Bool := teile.any (fun t => decide (n ≤ t))

/-- Weitere Lesart neben der Summe: eine volle Pause von 45 Minuten oder wenigstens zwei Teile. -/
def vollOderZwei (teile : List Nat) : Bool := einTeil 45 teile || decide (2 ≤ teile.length)

/-- Art 7 VO: ein Teil von 45 oder zuerst mindestens 15, danach mindestens 30 Minuten. -/
def teil15Dann30 : List Nat → Bool
  | [] => false
  | a :: r => (decide (15 ≤ a) && einTeil 30 r) || teil15Dann30 r

def genuegtArt7 (teile : List Nat) : Bool := einTeil 45 teile || teil15Dann30 teile

/-- Welche Lenkpausenregel gilt. -/
inductive Modell where
  /-- § 15 Abs 1: nach höchstens vier Stunden 30 Minuten. -/
  | grundfall
  /-- § 15 Abs 1a: Pause nach Art 7 der VO, nur durch Kollektivvertrag. -/
  | art7
  /-- § 15a Abs 4 Satz 1: regionaler Linienverkehr, nach viereinhalb Stunden 45 Minuten. -/
  | linie
  | linieZ1
  | linieZ2
  | linieZ3 (fahrplanLenkzeit : Nat)
  | linieZ4
  deriving DecidableEq, Repr

/-- Sind die Pausen der Fahrt genug? Ob das Modell zugelassen ist, prüft `modellZulaessig`. Bei Z 1 ist es offen, ob zwei Teile ohne
    45 Minuten genügen. Z 3 ersetzt die Pause des ersten Satzes: Wer diese einhält (oder keine braucht), ist immer richtig; sonst braucht
    es mindestens zwei Pausen ab zehn Minuten, zusammen ein Sechstel der fahrplanmäßigen Lenkzeit, und bei mehr als viereinhalb Stunden
    am Stück ist das Ergebnis offen.
    @key p15/abs1
    @key p15/abs1a
    @key p15a/abs4/satz1
    @key p15a/abs4/z1
    @key p15a/abs4/z2
    @key p15a/abs4/z3
    @key p15a/abs4/z4 -/
def lenkpausen (m : Modell) (fahrt : List Abschnitt) : Wertung :=
  match m with
  | .grundfall => .ofBool (pausenOk 240 30 (einTeil 30) fahrt)
  | .art7 => .ofBool (pausenOk 270 15 genuegtArt7 fahrt)
  | .linie => .ofBool (pausenOk 270 45 (einTeil 45) fahrt)
  | .linieZ1 =>
    if pausenOk 270 15 (fun t => decide (45 ≤ t.foldl (· + ·) 0)) fahrt then .ja
    else if pausenOk 270 15 vollOderZwei fahrt then .offen
    else .nein
  | .linieZ2 => .ofBool (pausenOk 270 15 (fun t => einTeil 45 t || (einTeil 30 t && decide (2 ≤ t.length))) fahrt)
  | .linieZ3 plan =>
    let teile := LenkerArbeitszeit13b.tragendeTeile 10
      ((zusammenlegen fahrt).filterMap (fun a => match a with | .pause n => some n | _ => none))
    if pausenOk 270 45 (einTeil 45) fahrt then .ja
    else if decide (2 ≤ teile.length) && decide (plan ≤ 6 * teile.foldl (· + ·) 0) then
      (if pausenOk 270 10 (fun _ => true) fahrt then .ja else .offen)
    else .nein
  | .linieZ4 => .ofBool (pausenOk 270 30 (einTeil 30) fahrt)

/-- Darf das Modell verwendet werden? `zulassung`: Kollektivvertrag (§ 15 Abs 1a nur er; § 15a Abs 4 und 5 auch die
    Betriebsvereinbarung ohne wirksamen Kollektivvertrag).
    @key p15a/abs4/satz2
    @key p15a/abs5 -/
def modellZulaessig (m : Modell) (regionaleLinie : Bool) (zulassung : Wertung) : Wertung :=
  match m with
  | .grundfall => .ofBool (!regionaleLinie)
  | .art7 => .und (.ofBool (!regionaleLinie)) zulassung
  | .linie => .ofBool regionaleLinie
  | _ => .und (.ofBool regionaleLinie) zulassung

/-- § 15 Abs 3: Lenkpausen zählen nicht zur täglichen Ruhezeit.
    @key p15/abs3 -/
def ruheErfuellt (freieZeit davonLenkpause mindestRuhe : Nat) : Bool := decide (mindestRuhe ≤ freieZeit - davonLenkpause)

/-! ## Regionaler Linienverkehr: geteilte und verkürzte Ruhezeit (§ 15a Abs 2 und 3) -/

/-- § 15a Abs 2 Satz 1: Ruhezeit von mindestens zwölf Stunden in zwei oder drei Abschnitten: einer mindestens acht Stunden
    zusammenhängend, die übrigen je mindestens eine; nur im regionalen Linienverkehr und durch Kollektivvertrag (Abs 5: ohne
    wirksamen auch durch Betriebsvereinbarung).
    @key p15a/abs2/satz1 -/
def geteilteRuhe (teile : List Nat) (regionaleLinie : Bool) (zulassung : Wertung) : Wertung :=
  .und zulassung (.ofBool (regionaleLinie && decide (2 ≤ teile.length) && decide (teile.length ≤ 3) &&
    decide (720 ≤ teile.foldl (· + ·) 0) && einTeil 480 teile && teile.all (fun t => decide (60 ≤ t))))

/-- § 15a Abs 3 Satz 1: Verkürzung auf mindestens neun zusammenhängende Stunden, dreimal wöchentlich. `bisher`: Verkürzungen davor in
    dieser Woche; `ruhe` die Ruhezeit in Minuten (ab elf Stunden ist nichts verkürzt). Außerhalb des regionalen Linienverkehrs gilt
    § 12 Abs 2 (`AZG.Ruhezeiten.taeglicheRuhezeit`, mit dessen Voraussetzungen): Ist die Ruhe auch dort mit allen Zusatzmaßnahmen
    unzulässig, ist es `nein`, sonst hier `offen`.
    @key p15a/abs3/satz1 -/
def verkuerzteRuhe (ruhe bisher : Nat) (regionaleLinie : Bool) (zulassung : Wertung) : Wertung :=
  if 660 ≤ ruhe then .ja
  else if !regionaleLinie then
    (if Ruhezeiten.taeglicheRuhezeit (ruhe / 60) true true = .unzulaessig then .nein else .offen)
  else .und zulassung (.ofBool (decide (540 ≤ ruhe) && decide (bisher < 3)))

/-- Der Sonntag der Woche, in der `d` liegt. -/
def wochenEnde (d : Datum) : Datum := d.plusTage (6 - d.wochentag)

/-- § 15a Abs 3 Satz 2 und 3: Die zusätzliche Ruhezeit im Ausmaß der Verkürzung bis zum Ende der folgenden Woche, zusammen mit einer
    anderen mindestens achtstündigen Ruhezeit.
    @key p15a/abs3/satz2
    @key p15a/abs3/satz3 -/
def ausgleichVerkuerzung (tag ausgleichTag : Datum) (verkuerzung ausgleich anhaengendeRuhe : Nat) : Bool :=
  Datum.le tag ausgleichTag && Datum.le ausgleichTag (wochenEnde ((wochenEnde tag).plusTage 1)) &&
    decide (verkuerzung ≤ ausgleich) && decide (480 ≤ anhaengendeRuhe)

/-! ## Fähre und Eisenbahn (§ 15b) -/

/-- § 15b Abs 1: Zeiten beim Begleiten des Fahrzeugs auf Fähre oder Bahn gelten mit Kollektivvertrag als Ruhepause oder Ruhezeit; als
    Ruhezeit nur ab drei Stunden mit Bett oder Schlafkabine.
    @key p15b/abs1/satz2
    @key p15b/abs1/z1
    @key p15b/abs1/z2 -/
def faehreRuhezeit (dauer : Nat) (bettOderKabine : Bool) (kv : Wertung) : Wertung :=
  .und kv (.ofBool (decide (180 ≤ dauer) && bettOderKabine))

/-- Als was die Zeit auf der Fähre oder Bahn gelten soll. -/
inductive FaehreAls where
  | ruhepause
  | ruhezeit
  deriving DecidableEq, Repr

/-- § 15b Abs 1 Satz 1: Gilt die Zeit, in der der Lenker das Fahrzeug auf Fähre oder Bahn begleitet, als Ruhepause oder Ruhezeit? Mit
    Zulassung durch Kollektivvertrag; als Ruhezeit nur unter Z 1 und 2. Ohne Begleitung regelt der Satz nichts (`offen`).
    @key p15b/abs1/satz1 -/
def faehreGilt (als : FaehreAls) (begleitet : Bool) (dauer : Nat) (bettOderKabine : Bool) (kv : Wertung) : Wertung :=
  if !begleitet then .offen
  else match als with
    | .ruhepause => kv
    | .ruhezeit => faehreRuhezeit dauer bettOderKabine kv

/-- § 15b Abs 2: zweimalige Unterbrechung der täglichen Ruhezeit (Dauern in Minuten), wenn die Zeiten nach Abs 1 zum Teil an Land, zum
    Teil auf Fähre oder Bahn verbracht werden, die Unterbrechung eine Stunde nicht übersteigt und während der ganzen Ruhezeit ein Bett
    da ist.
    @key p15b/abs2/satz1
    @key p15b/abs2/z1
    @key p15b/abs2/z2
    @key p15b/abs2/z3 -/
def faehreUnterbrechung (dauern : List Nat) (landUndFaehre bettGanzeRuhe : Bool) (kv : Wertung) : Wertung :=
  let grund := .und kv (.ofBool (decide (dauern.length ≤ 2) && landUndFaehre && bettGanzeRuhe))
  let jede := dauern.all (fun d => decide (d ≤ 60))
  let zusammen := decide (dauern.foldl (· + ·) 0 ≤ 60)
  if jede && zusammen then grund else if !jede then .nein else .und grund .offen

/-! ## Entgelt (§ 15c) -/

inductive Massstab where
  | strecke
  | schnelligkeit
  | menge
  | anderes
  deriving DecidableEq, Repr

/-- § 15c: Verbietet § 15c die Entlohnung (auch als Prämie oder Zuschlag)? Nach Strecke, Schnelligkeit der Auslieferung oder Gütermenge
    ja, außer sie ist nicht geeignet, die Verkehrssicherheit zu beeinträchtigen oder Verstöße zu begünstigen. `geeignet`: diese
    Eignung.
    @key p15c/t1 -/
def verboten15c (m : Massstab) (geeignet : Wertung) : Wertung :=
  match m with
  | .anderes => .nein
  | _ => geeignet

/-! ## Abweichungen (§ 15d) -/

inductive Anlass where
  | sicherheitFahrgaesteFahrzeugLadung
  /-- Sicherheit der Ladung eines Sondertransports (Abs 2). -/
  | sondertransport
  | anderes
  deriving DecidableEq, Repr

/-- § 15d Abs 1 Satz 1 und Abs 2: Abweichen von §§ 14a, 15, 15a, 15b und einer Verordnung nach § 15e, um einen Halteplatz zu erreichen:
    mit der Verkehrssicherheit vereinbar, erforderlich für Fahrgäste, Fahrzeug oder Ladung (bei Sondertransporten auch für deren
    Ladung, für beeidete Straßenaufsichtsorgane).
    @key p15d/abs1/satz1
    @key p15d/abs2 -/
def abweichungHalteplatz (anlass : Anlass) (sondertransportOrgan : Bool) (sicherheitVereinbar halteplatz erforderlich : Wertung) :
    Wertung :=
  let zweck : Bool := match anlass with
    | .sicherheitFahrgaesteFahrzeugLadung => true
    | .sondertransport => sondertransportOrgan
    | .anderes => false
  .und (.ofBool zweck) (.und sicherheitVereinbar (.und halteplatz erforderlich))

inductive Geraet where
  | analog
  | digital
  | keines
  deriving DecidableEq, Repr

inductive Vermerkort where
  | schaublatt
  | ausdruck
  | arbeitszeitplan
  | aufzeichnungen
  deriving DecidableEq, Repr

/-- § 15d Abs 1 Satz 2: wo Art und Grund zu vermerken sind.
    @key p15d/abs1/satz2
    @key p15d/abs1/z1
    @key p15d/abs1/z2
    @key p15d/abs1/z3
    @key p15d/abs1/z4 -/
def vermerkOrt (g : Geraet) (art16Abs1Fall : Bool) : Vermerkort :=
  match g with
  | .analog => .schaublatt
  | .digital => .ausdruck
  | .keines => if art16Abs1Fall then .arbeitszeitplan else .aufzeichnungen

inductive Wochenruhe where
  | regelmaessig
  | verkuerzt
  | keine
  deriving DecidableEq, Repr

/-- § 15d Abs 3 Satz 1 und 2 und Art 12 der VO: Höchste Überschreitung der Lenkzeit in Minuten, um Betriebsstätte oder Wohnsitz für die
    wöchentliche Ruhezeit zu erreichen. `bedingung`: außergewöhnliche Umstände und keine Gefährdung der Verkehrssicherheit. Zwei
    Stunden nur vor der regelmäßigen wöchentlichen Ruhezeit nach 30 Minuten ununterbrochener Pause unmittelbar davor; sonst eine.
    @key p15d/abs3/satz1
    @key p15d/abs3/satz2
    @key p15d/abs3/z1
    @key p15d/abs3/z2 -/
def zusatzMinuten (bedingung : Wertung) (ziel : Wochenruhe) (pause30Davor : Bool) : Option Nat :=
  match ziel with
  | .keine => some 0
  | _ =>
    match bedingung with
    | .ja => some (if ziel == .regelmaessig && pause30Davor then 120 else 60)
    | .nein => some 0
    | .offen => none

/-- § 15d Abs 3 Schlussteil Satz 2: Ausgleich durch Ruhezeit gleicher Dauer mit einer ununterbrochenen täglichen oder wöchentlichen
    Ruhezeit bis zum Ende der dritten Woche nach der betreffenden Woche.
    @key p15d/abs3/s1/satz2 -/
def ausgleichRechtzeitig (tag ausgleichTag : Datum) (ueberschreitung ruhe : Nat) (mitRuhezeitVerbunden : Bool) : Bool :=
  Datum.le tag ausgleichTag && Datum.le ausgleichTag ((wochenEnde tag).plusTage 21) &&
    decide (ueberschreitung ≤ ruhe) && mitRuhezeitVerbunden

/-! ## Weitere Regeln zu Lenkzeit und Woche -/

/-- § 14a Abs 3: Bei Unterbrechung der täglichen Ruhezeit bei kombinierter Beförderung beginnt eine neue tägliche Lenkzeit nach der
    gesamten Ruhezeit; ohne Unterbrechung sagt der Satz nichts.
    @key p14a/abs3 -/
def neueLenkzeit (unterbrochenKombinierteBefoerderung : Bool) : LenkerArbeitszeit13b.Tagesbeginn :=
  if unterbrochenKombinierteBefoerderung then .nachGesamterRuhezeit else .nichtGeregelt

/-- § 15d Abs 3 Schlussteil Satz 1: Die Überschreitung der Lenkzeit verlängert die wöchentliche Höchstarbeitszeit nicht; die
    zusätzlichen Minuten zählen in der Woche voll. Ergebnis: Hält die Woche § 13b Abs 2?
    @key p15d/abs3/s1/satz1 -/
def wocheMitUeberschreitung (arbeitsMinuten zusatzMinutenDazu : Nat) (z gruende : Wertung) : Wertung :=
  LenkerArbeitszeit13b.abs2Ok [arbeitsMinuten + zusatzMinutenDazu] z gruende

/-! ## Sätze -/

/-- Befund (§ 14a Abs 1): acht Stunden am Tag ohne Zulassung, neun mit, zehn zweimal wöchentlich. -/
theorem azg_lenkzeit_tag :
    tagLenkzeit 480 9 .nein = .ja ∧ tagLenkzeit 481 0 .nein = .nein ∧ tagLenkzeit 540 2 .ja = .ja ∧ tagLenkzeit 541 0 .ja = .ja ∧
    tagLenkzeit 600 1 .ja = .ja ∧ tagLenkzeit 600 2 .ja = .nein ∧ tagLenkzeit 601 0 .ja = .nein ∧
    tagLenkzeit 500 0 .offen = .offen := by
  decide

/-- § 14a Abs 2: 48 Stunden, mit Zulassung 56, zwei Wochen nie mehr als 90. -/
theorem azg_lenkzeit_wochen :
    wochenLenkzeit 2880 .nein = .ja ∧ wochenLenkzeit 2881 .nein = .nein ∧ wochenLenkzeit 3360 .ja = .ja ∧
    wochenLenkzeit 3361 .ja = .nein ∧ zweiWochenLenkzeit 2700 2700 .nein = .ja ∧ zweiWochenLenkzeit 2701 2700 .nein = .nein ∧
    zweiWochenLenkzeit 3360 2040 .ja = .ja ∧ zweiWochenLenkzeit 3360 2041 .ja = .nein ∧
    zweiWochenLenkzeit 3360 1000 .nein = .nein := by
  decide

/-- Befund (§ 15 Abs 1): nach höchstens vier Stunden 30 Minuten am Stück. -/
theorem azg_lenkpause_grundfall :
    lenkpausen .grundfall [.lenken 240, .pause 30, .lenken 240] = .ja ∧
    lenkpausen .grundfall [.lenken 241] = .nein ∧ lenkpausen .grundfall [.lenken 240, .pause 29, .lenken 1] = .nein ∧
    lenkpausen .grundfall [.lenken 120, .pause 15, .lenken 120, .pause 15, .lenken 1] = .nein ∧
    lenkpausen .art7 [.lenken 120, .pause 15, .lenken 150, .pause 30, .lenken 270] = .ja ∧
    lenkpausen .art7 [.lenken 120, .pause 30, .lenken 150, .pause 15, .lenken 1] = .nein ∧
    lenkpausen .art7 [.lenken 270, .pause 45, .lenken 270] = .ja ∧ lenkpausen .art7 [.lenken 271] = .nein := by
  decide

/-- Befund (§ 15 Abs 2): Mitfahren zählt, andere Arbeit nicht; Lenkpausen zählen nicht zur Ruhezeit (Abs 3). -/
theorem azg_pause_andere_arbeit :
    lenkpausen .grundfall [.lenken 240, .mitfahren 30, .lenken 100] = .ja ∧
    lenkpausen .grundfall [.lenken 240, .pause 15, .mitfahren 15, .lenken 100] = .ja ∧
    lenkpausen .grundfall [.lenken 240, .andereArbeit 30, .lenken 1] = .nein ∧
    lenkpausen .grundfall [.lenken 240, .pause 15, .andereArbeit 5, .pause 15, .lenken 1] = .nein ∧
    ruheErfuellt 660 0 660 = true ∧ ruheErfuellt 660 30 660 = false := by
  decide

/-- Befund (§ 15a Abs 4): im regionalen Linienverkehr 45 Minuten nach viereinhalb Stunden, mit Zulassung andere Modelle. -/
theorem azg_linie_pause :
    lenkpausen .linie [.lenken 270, .pause 45, .lenken 270] = .ja ∧ lenkpausen .linie [.lenken 270, .pause 44, .lenken 1] = .nein ∧
    lenkpausen .linieZ2 [.lenken 135, .pause 30, .lenken 135, .pause 15, .lenken 270] = .ja ∧
    lenkpausen .linieZ2 [.lenken 100, .pause 30, .lenken 100, .pause 15, .lenken 270] = .ja ∧
    lenkpausen .linieZ2 [.lenken 270, .pause 45, .lenken 270] = .ja ∧
    lenkpausen .linieZ2 [.lenken 270, .pause 44, .lenken 1] = .nein ∧
    lenkpausen (.linieZ3 360) [.lenken 180, .pause 30, .lenken 180, .pause 30] = .ja ∧
    lenkpausen (.linieZ3 360) [.lenken 180, .pause 40, .lenken 180, .pause 9] = .nein := by
  decide

/-- § 15a Abs 4 und 5, § 15 Abs 1 und 1a: welches Modell darf verwendet werden. -/
theorem azg_modell_zulaessig :
    modellZulaessig .grundfall false .nein = .ja ∧ modellZulaessig .grundfall true .ja = .nein ∧
    modellZulaessig .art7 false .nein = .nein ∧ modellZulaessig .art7 false .ja = .ja ∧ modellZulaessig .art7 true .ja = .nein ∧
    modellZulaessig .linie true .nein = .ja ∧ modellZulaessig .linieZ4 true .nein = .nein ∧
    modellZulaessig .linieZ1 true .ja = .ja ∧ modellZulaessig (.linieZ3 0) false .ja = .nein := by
  decide

/-- § 15a Abs 4 Z 1: bei weniger als 45 Minuten ist es offen. -/
theorem azg_linie_z1_ohne_summe :
    lenkpausen .linieZ1 [.lenken 90, .pause 15, .lenken 90, .pause 15, .lenken 90, .pause 15, .lenken 90] = .ja ∧
    lenkpausen .linieZ1 [.lenken 135, .pause 15, .lenken 135, .pause 15, .lenken 1] = .offen ∧
    lenkpausen .linieZ1 [.lenken 271] = .nein ∧ lenkpausen .linieZ4 [.lenken 270, .pause 30, .lenken 270] = .ja ∧
    lenkpausen .linieZ4 [.lenken 271, .pause 30] = .nein := by
  decide

/-- § 15a Abs 2 und 3: geteilte und verkürzte Ruhezeit samt Ausgleich (6. Jänner 2025 ist ein Montag). -/
theorem azg_linie_ruhe :
    geteilteRuhe [480, 180, 60] true .ja = .ja ∧ geteilteRuhe [480, 240] true .ja = .ja ∧ geteilteRuhe [479, 241] true .ja = .nein ∧
    geteilteRuhe [480, 180, 59] true .ja = .nein ∧ geteilteRuhe [480, 120, 60] true .ja = .nein ∧
    geteilteRuhe [480, 120, 60, 60] true .ja = .nein ∧ geteilteRuhe [720] true .ja = .nein ∧
    geteilteRuhe [480, 240] false .ja = .nein ∧ geteilteRuhe [480, 240] true .nein = .nein ∧
    verkuerzteRuhe 660 9 false .nein = .ja ∧ verkuerzteRuhe 540 0 false .ja = .offen ∧ verkuerzteRuhe 480 0 false .nein = .offen ∧
    verkuerzteRuhe 479 0 false .ja = .nein ∧ verkuerzteRuhe 540 2 true .ja = .ja ∧ verkuerzteRuhe 539 0 true .ja = .nein ∧
    verkuerzteRuhe 540 3 true .ja = .nein ∧ verkuerzteRuhe 540 0 true .nein = .nein ∧
    ausgleichVerkuerzung ⟨2025, 1, 6⟩ ⟨2025, 1, 19⟩ 120 120 480 = true ∧
    ausgleichVerkuerzung ⟨2025, 1, 6⟩ ⟨2025, 1, 20⟩ 120 120 480 = false ∧
    ausgleichVerkuerzung ⟨2025, 1, 12⟩ ⟨2025, 1, 19⟩ 120 120 480 = true ∧
    ausgleichVerkuerzung ⟨2025, 1, 6⟩ ⟨2025, 1, 8⟩ 120 119 480 = false ∧
    ausgleichVerkuerzung ⟨2025, 1, 6⟩ ⟨2025, 1, 8⟩ 120 120 479 = false := by
  decide +kernel

/-- § 15b Abs 1: drei Stunden und Bett. -/
theorem azg_faehre :
    faehreGilt .ruhepause true 10 false .ja = .ja ∧ faehreGilt .ruhepause true 600 true .nein = .nein ∧
    faehreGilt .ruhezeit true 179 true .ja = .nein ∧ faehreGilt .ruhezeit true 180 true .ja = .ja ∧
    faehreGilt .ruhepause false 600 true .ja = .offen ∧ faehreRuhezeit 180 true .ja = .ja ∧ faehreRuhezeit 179 true .ja = .nein ∧ faehreRuhezeit 600 false .ja = .nein ∧
    faehreRuhezeit 600 true .nein = .nein ∧ faehreUnterbrechung [30, 30] true true .ja = .ja ∧
    faehreUnterbrechung [61] true true .ja = .nein ∧ faehreUnterbrechung [10, 10, 10] true true .ja = .nein ∧
    faehreUnterbrechung [10] false true .ja = .nein ∧ faehreUnterbrechung [10] true false .ja = .nein := by
  decide

/-- § 15b Abs 2 Z 2: je Unterbrechung oder zusammen ist offen. -/
theorem azg_faehre_unterbrechung_offen : faehreUnterbrechung [45, 45] true true .ja = .offen := by decide

/-- § 15c: Die Entlohnung nach Strecke, Schnelligkeit oder Menge ist verboten, wenn sie die Sicherheit beeinträchtigen oder Verstöße
    begünstigen kann. -/
theorem azg_entgelt_verbot :
    verboten15c .strecke .ja = .ja ∧ verboten15c .menge .nein = .nein ∧ verboten15c .schnelligkeit .offen = .offen ∧
    verboten15c .anderes .ja = .nein := by
  decide

/-- § 15d Abs 1 und 2: alle Voraussetzungen, Sondertransport nur für das Aufsichtsorgan. -/
theorem azg_abweichung_halteplatz :
    abweichungHalteplatz .sicherheitFahrgaesteFahrzeugLadung false .ja .ja .ja = .ja ∧
    abweichungHalteplatz .sicherheitFahrgaesteFahrzeugLadung false .ja .ja .nein = .nein ∧
    abweichungHalteplatz .sondertransport false .ja .ja .ja = .nein ∧ abweichungHalteplatz .sondertransport true .ja .ja .ja = .ja ∧
    abweichungHalteplatz .anderes true .ja .ja .ja = .nein ∧ abweichungHalteplatz .sondertransport true .offen .ja .ja = .offen ∧
    vermerkOrt .analog true = .schaublatt ∧ vermerkOrt .digital true = .ausdruck ∧ vermerkOrt .keines true = .arbeitszeitplan ∧
    vermerkOrt .keines false = .aufzeichnungen := by
  decide

/-- § 15d Abs 3: eine oder zwei Stunden, Ausgleich bis Ende der dritten Woche (6. Jänner 2025 Montag; dritte Woche endet 2. Februar). -/
theorem azg_halteplatz_verlaengerung :
    zusatzMinuten .ja .regelmaessig true = some 120 ∧ zusatzMinuten .ja .regelmaessig false = some 60 ∧
    zusatzMinuten .ja .verkuerzt true = some 60 ∧ zusatzMinuten .ja .keine true = some 0 ∧
    zusatzMinuten .nein .regelmaessig true = some 0 ∧ zusatzMinuten .offen .regelmaessig true = none ∧
    ausgleichRechtzeitig ⟨2025, 1, 6⟩ ⟨2025, 2, 2⟩ 60 60 true = true ∧
    ausgleichRechtzeitig ⟨2025, 1, 6⟩ ⟨2025, 2, 3⟩ 60 60 true = false ∧
    ausgleichRechtzeitig ⟨2025, 1, 6⟩ ⟨2025, 1, 8⟩ 60 59 true = false ∧
    ausgleichRechtzeitig ⟨2025, 1, 6⟩ ⟨2025, 1, 8⟩ 60 60 false = false := by
  decide +kernel

/-- § 14a Abs 3: Bei Unterbrechung bei kombinierter Beförderung beginnt die neue tägliche Lenkzeit nach der gesamten Ruhezeit (wie die
    neue Tagesarbeitszeit). -/
theorem azg_neue_lenkzeit :
    neueLenkzeit true = .nachGesamterRuhezeit ∧ neueLenkzeit false = .nichtGeregelt ∧
    LenkerArbeitszeit13b.neuerTag false false true = neueLenkzeit true := by
  decide

/-- § 15d Abs 3 Schlussteil Satz 1: Eine Woche, die mit der Überschreitung über 60 Stunden geht, bleibt unzulässig. -/
theorem azg_keine_laengere_arbeitswoche (arbeit zusatz : Nat) (z gruende : Wertung) (h : 3600 < arbeit + zusatz) :
    wocheMitUeberschreitung arbeit zusatz z gruende = .nein := by
  have h' : ¬ arbeit + zusatz ≤ 3600 := by omega
  simp [wocheMitUeberschreitung, LenkerArbeitszeit13b.abs2Ok, LenkerArbeitszeit13b.zeitraumZulaessig,
    LenkerArbeitszeit13b.einzelwochenOk, h', Wertung.und, Wertung.ofBool]

/-- Nicht-Leerheit: Die Grenze im Schnitt (48 Stunden) zählt die zusätzlichen Minuten mit. -/
theorem azg_arbeitswoche_beispiel :
    wocheMitUeberschreitung 3600 0 .nein .nein = .nein ∧ wocheMitUeberschreitung 3600 1 .nein .nein = .nein ∧
    wocheMitUeberschreitung 2800 80 .nein .nein = .ja ∧ wocheMitUeberschreitung 2800 81 .nein .nein = .nein := by
  decide

/-- § 15a Abs 4 Z 3: ohne fällige Pause und mit der Pause des ersten Satzes ist nichts verletzt; reichen die kurzen Pausen, wird aber
    länger als viereinhalb Stunden am Stück gelenkt, ist es offen. -/
theorem azg_linie_z3_ohne_faellige_pause :
    lenkpausen (.linieZ3 360) [.lenken 120] = .ja ∧ lenkpausen (.linieZ3 360) [.lenken 270, .pause 45, .lenken 90] = .ja ∧
    lenkpausen (.linieZ3 240) [.lenken 200, .pause 20, .lenken 200, .pause 20] = .ja ∧
    lenkpausen (.linieZ3 241) [.lenken 200, .pause 20, .lenken 200, .pause 20] = .nein ∧
    lenkpausen (.linieZ3 240) [.lenken 300, .pause 20, .lenken 10, .pause 20] = .offen ∧
    lenkpausen (.linieZ3 120) [.lenken 200, .pause 9, .lenken 200, .pause 31] = .nein ∧
    lenkpausen (.linieZ3 0) [.lenken 271] = .nein := by
  decide

/-- Befund: Eine zusätzliche kurze Unterbrechung ändert keine Pausenregel. -/
theorem azg_kurze_pause_schadet_nicht :
    lenkpausen .grundfall [.lenken 240, .pause 30, .pause 0, .lenken 100, .pause 5, .lenken 100] = .ja ∧
    lenkpausen .art7 [.lenken 120, .pause 15, .lenken 100, .pause 5, .lenken 50, .pause 30, .lenken 270] = .ja ∧
    lenkpausen .linie [.lenken 100, .pause 10, .lenken 170, .pause 45, .lenken 270] = .ja ∧
    lenkpausen .linieZ1 [.lenken 270, .pause 45, .lenken 100, .pause 5, .lenken 35, .pause 15, .lenken 135, .pause 15, .lenken 1] =
      .offen ∧
    lenkpausen .linieZ1 [.lenken 270, .pause 45, .lenken 135, .pause 15, .lenken 135, .pause 15, .lenken 1] = .offen ∧
    lenkpausen .linieZ1 [.lenken 90, .pause 15, .lenken 90, .pause 5, .pause 15, .lenken 90, .pause 15, .lenken 90] = .ja ∧
    lenkpausen .linieZ2 [.lenken 135, .pause 30, .lenken 100, .pause 5, .lenken 35, .pause 15, .lenken 270] = .ja ∧
    lenkpausen (.linieZ3 240) [.lenken 200, .pause 20, .pause 5, .lenken 200, .pause 20] = .ja ∧
    lenkpausen .linieZ4 [.lenken 100, .pause 5, .lenken 170, .pause 30, .lenken 270] = .ja := by
  decide

/-- Randwerte der Pausenmodelle. -/
theorem azg_pausen_raender :
    tagLenkzeit 541 2 .ja = .nein ∧ lenkpausen .grundfall [.lenken 240, .mitfahren 15, .pause 15, .lenken 1] = .ja ∧
    lenkpausen .art7 [.lenken 135, .pause 15, .lenken 135, .pause 29, .lenken 1] = .nein ∧
    lenkpausen .art7 [.lenken 270, .pause 44, .lenken 1] = .nein ∧
    lenkpausen .linieZ1 [.lenken 135, .pause 14, .lenken 135, .pause 31, .lenken 1] = .nein ∧
    lenkpausen .linieZ1 [.lenken 135, .pause 15, .lenken 135, .pause 29, .lenken 1] = .offen ∧
    lenkpausen .linieZ1 [.lenken 135, .pause 14, .lenken 135, .pause 14, .lenken 1] = .nein ∧
    lenkpausen .linieZ1 [.lenken 135, .pause 15, .lenken 135, .lenken 1] = .nein ∧
    lenkpausen .linieZ2 [.lenken 135, .pause 14, .lenken 135, .pause 30, .lenken 1] = .nein ∧
    lenkpausen .linieZ2 [.lenken 135, .pause 29, .lenken 135, .pause 15, .lenken 1] = .nein ∧
    lenkpausen (.linieZ3 120) [.lenken 200, .pause 10, .lenken 200, .pause 10] = .ja ∧
    lenkpausen (.linieZ3 121) [.lenken 200, .pause 10, .lenken 200, .pause 10] = .nein ∧
    lenkpausen (.linieZ3 120) [.lenken 200, .pause 9, .lenken 200, .pause 11] = .nein ∧
    lenkpausen (.linieZ3 60) [.lenken 271, .pause 10] = .nein ∧
    lenkpausen .linieZ1 [.lenken 270, .pause 44, .lenken 1] = .nein ∧
    lenkpausen (.linieZ3 240) [.lenken 270, .pause 20, .lenken 10, .pause 20] = .ja ∧
    lenkpausen (.linieZ3 240) [.lenken 271, .pause 20, .lenken 10, .pause 20] = .offen ∧
    lenkpausen (.linieZ3 60) [.lenken 200, .pause 9, .lenken 200, .pause 10, .lenken 1, .pause 10] = .offen := by
  decide

/-- Randwerte der Ruhezeit, des Ausgleichs und der Fähre. -/
theorem azg_ruhe_raender :
    verkuerzteRuhe 659 3 true .ja = .nein ∧ geteilteRuhe [480, 179, 60] true .ja = .nein ∧
    geteilteRuhe [480, 181, 59] true .ja = .nein ∧ ausgleichVerkuerzung ⟨2025, 1, 8⟩ ⟨2025, 1, 20⟩ 120 120 480 = false ∧
    ausgleichVerkuerzung ⟨2025, 1, 6⟩ ⟨2025, 1, 6⟩ 120 120 480 = true ∧
    ausgleichRechtzeitig ⟨2025, 1, 6⟩ ⟨2025, 1, 6⟩ 60 60 true = true ∧ faehreUnterbrechung [60] true true .ja = .ja ∧
    faehreUnterbrechung [31, 30] true true .ja = .offen := by
  decide +kernel

end AustrianLawLean.AZG.SonstigeFahrzeuge14a
