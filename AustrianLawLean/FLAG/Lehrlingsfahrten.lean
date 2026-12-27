import AustrianLawLean.BAO.Fristen
import AustrianLawLean.FLAG.Kalender
import AustrianLawLean.FLAG.Schuelerfreifahrt

/-!
# Freifahrt und Fahrtenbeihilfe für Lehrlinge (§§ 30j bis 30q FLAG 1967)

Fassung: RIS, Familienlastenausgleichsgesetz 1967 (Gesetzesnummer `10008220`), geltende Fassung am 27. Dezember 2026. § 30j (`NOR40269651`), § 30k (`NOR40143525`), § 30l (`NOR12095407`), § 30m (`NOR40124762`), § 30n (`NOR40269652`), § 30o (`NOR40269653`), § 30p (`NOR40217817`), § 30q (`NOR12109686`), § 55 (`NOR40280955`). § 30n Abs 1 gilt ab 1. Jänner 2026 (§ 55 Abs 69 Z 2).

* **Freifahrt:** zwischen Wohnung und Lehrbetrieb, solange Familienbeihilfe zusteht, längstens bis zum Ende des Monats, in dem der Lehrling 24 wird. Eigenanteil: 29,60 Euro je Lehrjahr. Wer nicht aus Österreich, dem EWR oder der Schweiz kommt, braucht dazu eine Bestätigung des Finanzamts.
* **Fahrtenbeihilfe:** Geld, wenn weder eine Freifahrt noch ein Verbundausweis möglich ist. Ab 2 km Weg und mindestens drei Fahrten pro Woche 24 Euro im Monat, über 10 km 36 Euro, für höchstens neun Monate im Jahr.
* **Verbundausweis möglich?** Dann gibt es statt dieser Beträge höchstens seinen Preis ohne die 29,60 Euro, für höchstens elf Monate.
* **Zweitunterkunft beim Lehrbetrieb:** für die Heimfahrten 19 bis 58 Euro im Monat, je nach Entfernung.
* **Antrag:** beim Finanzamt, erst nach Ablauf des Kalenderjahres und bis zum Ende des nächsten.

## Rechtsprechung

Gesucht in der Judikatur des VwGH (Norm `FamLAG 1967 §30j`: 3 Treffer, `§30n`: 1, `§30m`, `§30o` und `§30p`: 0).

* **VwGH 95/14/0012, 25. 4. 1995** (`ECLI:AT:VWGH:1995:1995140012.X01`): Nach der Rechtslage 1993 gab es für Lehrlinge »ausschließlich Freifahrten«, kein Geld. Die Fahrtenbeihilfe der §§ 30m ff kam später dazu.
* **VwGH 2004/15/0008, 26. 1. 2006** (`ECLI:AT:VWGH:2006:2004150008.X02`): Das Erkenntnis 2003/15/0134 zur Schülerfreifahrt mit Zweitunterkunft gilt »sinngemäß für Lehrlingsfreifahrten«, für die Zeit vor 1. September 2002. Für heute sagt es nichts; das Modell gibt für diesen Fall `offen` (siehe `FLAG.Schuelerfreifahrt`).

## Zweifel

* **Eigenanteil im Kalenderjahr 2026 (§ 30o Abs 4):** Der Betrag von 29,60 Euro gilt seit 1. September 2026 und ist „ab dem Schuljahr 2026/27 anzuwenden“ (§ 55 Abs 69 Z 3). § 30o Abs 4 rechnet aber nach Kalenderjahren. Welcher Betrag für das ganze Jahr 2026 gilt, ist offen; die Funktionen geben dafür `none`.
* **Zwei Ausbildungsstätten, gleich viel Zeit (§ 30m Abs 4):** Das Gesetz stellt auf die überwiegende Ausbildung ab. Bei Gleichstand gibt das Modell `none`.
* **Rundung (§ 30o Abs 4 Satz 2):** Das Zwölftel ist nicht geregelt, wenn ein Rest bleibt. Dann gibt das Modell `none`.

* **Geburt am Monatsersten (§ 30k Abs 1 Satz 4):** Das Modell nimmt an, dass das 24. Lebensjahr am Geburtstag vollendet wird (VwGH 2601/77 zum FLAG). Rechnet man wie VwGH 95/08/0240 mit dem Vortag, endet die Freifahrt für am Ersten Geborene einen Monat früher. Beides steht in `FLAG.Kalender`; `lehrling_geburt_am_ersten` zeigt den Unterschied.
* **Kein Anspruch im strengen Sinn:** Wie bei der Schülerfreifahrt ermächtigt das Gesetz nur zu Verträgen. Ob für die Strecke einer besteht, ist die Eingabe `vertrag`.

## Nicht modelliert

* @nicht-modelliert 10008220/p30o/abs1: Nur eine Fahrtenbeihilfe je Lehrling. `hoehererBetrag` wählt nur zwischen zwei Pauschbeträgen, einen zweiten Antrag prüft es nicht.

* @nicht-modelliert 10008220/p30j/abs1/lita: Bindung der Lehrlingstarife an den Einzelfahrschein.
* @nicht-modelliert 10008220/p30j/abs1/s1: Berechnung des Fahrpreisersatzes zwischen Bund und Verkehrsunternehmen.
* @nicht-modelliert 10008220/p30j/abs3: Pauschale an die Verkehrsverbünde.
* @nicht-modelliert 10008220/p30k/abs1/satz1: Vordruck für die Freifahrt.
* @nicht-modelliert 10008220/p30k/abs1/satz2: Inhalt der Bestätigung des Arbeitgebers.
* @nicht-modelliert 10008220/p30k/abs1/satz3: Zahl der Bestätigungen.
* @nicht-modelliert 10008220/p30k/abs2: Kosten der Vordrucke.
* @nicht-modelliert 10008220/p30k/abs3: Verwaltungskosten des Fonds.
* @nicht-modelliert 10008220/p30l: Ersatz und Strafe wie bei der Schülerfreifahrt, siehe `FLAG.Schuelerfreifahrt`.
* @nicht-modelliert 10008220/p30n/abs2/satz2: Messung der Entfernung nach dem öffentlichen Verkehrsmittel; Eingabe in Metern.
* @nicht-modelliert 10008220/p30n/abs2/satz3: Messung nach der kürzesten Straßenverbindung; Eingabe in Metern.
* @nicht-modelliert 10008220/p30p/abs1/satz2: Antrag ab 16 ohne Eltern, siehe `Altersgrenzen/Uebersicht.lean`.
* @nicht-modelliert 10008220/p30p/abs3: Zuständigkeit und Bescheid.
* @nicht-modelliert 10008220/p30p/abs4/satz2: Ersatz und Strafe, siehe `FLAG.Schuelerfreifahrt`.
* @nicht-modelliert 10008220/p30q/abs1: Die Fahrtenbeihilfe ist nicht pfändbar; nur hier genannt.
* @nicht-modelliert 10008220/p30q/abs2: Befreiung von Stempelgebühren.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 30j bis 30q FLAG 1967: Freifahrt und Fahrtenbeihilfe für Lehrlinge, Beträge und Antragsfrist | `lehrling_teilstrecke`, `lehrling_betraege`, `lehrling_pauschalpreis`

namespace AustrianLawLean.FLAG.Lehrlingsfahrten

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Schuelerfreifahrt (Strecke)

/-! ### Freifahrt (§§ 30j, 30k) -/

/-- Angaben zur Freifahrt eines Lehrlings. -/
structure Freifahrt where
  anerkanntesLehrverhaeltnis : Bool
  /-- Der Lehrbetrieb liegt in Österreich oder im grenznahen Gebiet. -/
  betriebErfasst : Bool
  strecke : Strecke
  familienbeihilfe : Bool
  /-- Staatsbürgerschaft Österreichs, eines EWR-Staats oder der Schweiz. -/
  oesterreichEwrSchweiz : Bool
  /-- Das Finanzamt hat bestätigt, dass Familienbeihilfe bezogen wird. -/
  bestaetigungFinanzamt : Bool
  eigenanteilBezahlt : Bool
  geburt : Datum
  deriving DecidableEq, Repr

/-- § 30k Abs 1 Satz 4: Ist der 24. Geburtstag in diesem Monat noch nicht länger vorbei? Der Geburtstagsmonat zählt noch (**Lesart** `amGeburtstag`, siehe „Zweifel“).
    * @key 10008220/p30k/abs1/satz4 -/
def bis24 (geburt : Datum) (jahr monat : Nat) : Bool :=
  decide (12 * jahr + monat ≤ 12 * (geburt.jahr + 24) + geburt.monat)

/-- §§ 30j, 30k: Sind die Voraussetzungen der Lehrlingsfreifahrt in diesem Monat erfüllt? `vertrag`: Für diese Strecke gibt es einen Vertrag des Bundes.
    * @key 10008220/p30j/abs1/satz1
    * @key 10008220/p30j/abs1/litb
    * @key 10008220/p30j/abs2/satz1
    * @key 10008220/p30j/abs2/satz2 -/
def Freifahrt.voraussetzungen (f : Freifahrt) (vertrag : Wertung) (jahr monat : Nat) : Wertung :=
  und (ofBool (f.anerkanntesLehrverhaeltnis && f.betriebErfasst && f.familienbeihilfe && (f.oesterreichEwrSchweiz || f.bestaetigungFinanzamt) && f.eigenanteilBezahlt && bis24 f.geburt jahr monat))
    (und f.strecke.schulweg vertrag)

/-! ### Fahrtenbeihilfe: Anspruch (§ 30m) -/

/-- Ein Weg: von der Wohnung zum Lehrbetrieb oder zur Zweitunterkunft. -/
structure Weg where
  meter : Nat
  /-- Auf dem ganzen Weg oder einem Teil gibt es eine Gratisfahrt oder die Lehrlingsfreifahrt. -/
  teilweiseGratis : Bool
  /-- Auf der Strecke ist eine Beförderung im Linienverkehr zum Pauschalpreis möglich, etwa mit einem Verbund-Lehrlingsfahrausweis (§ 30o Abs 5). -/
  pauschalpreisMoeglich : Bool
  deriving DecidableEq, Repr

/-- Angaben zur Fahrtenbeihilfe. -/
structure Lage where
  /-- Familienbeihilfe wird gewährt oder fehlt nur wegen einer gleichartigen ausländischen Beihilfe. Das gilt auch für Vollwaisen. -/
  familienbeihilfeOderAuslandsbeihilfe : Bool
  anerkanntesLehrverhaeltnis : Bool
  betriebErfasst : Bool
  /-- Die Wohnung, von der aus gefahren wird, liegt in Österreich. -/
  wohnungInland : Bool
  nurFallweise : Bool
  /-- Behindert, und der Weg ist ohne Verkehrsmittel nicht zumutbar. -/
  behindertUnzumutbar : Bool
  deriving DecidableEq, Repr

/-- § 30m: Besteht für diesen Weg dem Grunde nach Anspruch auf Fahrtenbeihilfe? Wie viel es ist und ob ein möglicher Verbundausweis die Pauschbeträge ausschließt, sagt `monatlichCent`.
    * @key 10008220/p30m/abs1
    * @key 10008220/p30m/abs2
    * @key 10008220/p30m/abs3
    * @key 10008220/p30m/abs5/satz1
    * @key 10008220/p30m/abs5/satz2
    * @key 10008220/p30m/abs6 -/
def anspruch (l : Lage) (w : Weg) : Bool :=
  l.familienbeihilfeOderAuslandsbeihilfe && l.anerkanntesLehrverhaeltnis && l.betriebErfasst && l.wohnungInland && !l.nurFallweise && !w.teilweiseGratis &&
  (decide (2000 ≤ w.meter) || (l.behindertUnzumutbar && decide (0 < w.meter)))

/-- Eine Ausbildungsstätte aus dem Lehrvertrag: Weg in Metern und Tage der Ausbildung dort. -/
structure Staette where
  meter : Nat
  tage : Nat
  deriving DecidableEq, Repr

/-- § 30m Abs 4: Welcher Weg zählt bei mehreren Ausbildungsstätten im Lehrvertrag? Der zu der Stätte, an der überwiegend ausgebildet wurde.
    * @key 10008220/p30m/abs4/satz1
    * @key 10008220/p30m/abs4/satz2 -/
def massgeblicherWeg (a b : Staette) : Option Nat :=
  if b.tage < a.tage then some a.meter else if a.tage < b.tage then some b.meter else none

/-! ### Beträge (§ 30n) -/

/-- § 30n in dieser Fassung gilt ab 1. Jänner 2026. -/
def abFassung : Datum := ⟨2026, 1, 1⟩

/-- § 30n Abs 1: Monatsbetrag in Cent für den Weg zum Lehrbetrieb. `none`: vor 2026, frühere Beträge nicht gelesen.
    * @key 10008220/p30n/abs1 -/
def lehrbetriebCent (stichtag : Datum) (meter fahrtenProWoche : Nat) : Option Nat :=
  if Datum.lt stichtag abFassung then none
  else if fahrtenProWoche < 3 then some 0
  else some (if meter ≤ 10000 then 2400 else 3600)

/-- § 30n Abs 2: Monatsbetrag in Cent für Heimfahrten bei einer notwendigen Zweitunterkunft.
    * @key 10008220/p30n/abs2/satz1 -/
def heimfahrtCent (stichtag : Datum) (meter : Nat) : Option Nat :=
  if Datum.lt stichtag abFassung then none
  else some (if meter ≤ 50000 then 1900 else if meter ≤ 100000 then 3200 else if meter ≤ 300000 then 4200
    else if meter ≤ 600000 then 5000 else 5800)

/-- Wohin gefahren wird. -/
inductive Ziel where
  | lehrbetrieb (fahrtenProWoche : Nat)
  /-- Heimfahrt zwischen Hauptwohnort und notwendiger Zweitunterkunft. -/
  | zweitunterkunft
  deriving DecidableEq, Repr

/-- §§ 30m, 30n, 30o Abs 5 Satz 1: Pauschbetrag im Monat in Cent. Ohne Anspruch null. `none`: vor 2026, oder die Fahrt ist zum Pauschalpreis möglich. Dann gibt es den Pauschbetrag auf dieser Strecke nicht, sondern höchstens den Preis des Fahrausweises (`verbundJahrCent`).
    * @key 10008220/p30o/abs5/satz1 -/
def monatlichCent (stichtag : Datum) (l : Lage) (w : Weg) (ziel : Ziel) : Option Nat :=
  if Datum.lt stichtag abFassung then none
  else if !anspruch l w then some 0
  else if w.pauschalpreisMoeglich then none
  else match ziel with
    | .lehrbetrieb fahrten => lehrbetriebCent stichtag w.meter fahrten
    | .zweitunterkunft => heimfahrtCent stichtag w.meter

/-! ### Dauer und Zusammentreffen (§ 30o) -/

/-- § 30o Abs 2 Satz 1, Abs 4 Satz 1: Für wie viele Monate im Kalenderjahr gibt es höchstens Fahrtenbeihilfe? `verbundausweis`: Ersetzt wird der Preis eines Verbund-Lehrlingsfahrausweises.
    * @key 10008220/p30o/abs2/satz1 -/
def monateHoechstens (verbundausweis : Bool) : Nat := if verbundausweis then 11 else 9

/-- § 30o Abs 2 Satz 2 und 3, Abs 3: Kommen in einem Monat zwei verschieden hohe Beträge für dieselbe Art von Fahrt in Frage, gilt nur der höhere. Das gilt auch, wenn die Heimfahrt sowohl als Schüler als auch als Lehrling zustünde.
    * @key 10008220/p30o/abs2/satz2
    * @key 10008220/p30o/abs2/satz3
    * @key 10008220/p30o/abs3 -/
def hoehererBetrag (a b : Nat) : Nat := max a b

/-- § 30o Abs 4: Jahresbetrag in Cent für einen Verbund-Lehrlingsfahrausweis: Preis ohne Eigenanteil. Ist der Eigenanteil schon bezahlt, wird er nicht noch einmal abgezogen. `none`: vor dem Kalenderjahr 2027.
    * @key 10008220/p30o/abs4/satz1
    * @key 10008220/p30o/abs4/satz3 -/
def verbundJahrCent (kalenderjahr preisCent : Nat) (eigenanteilSchonBezahlt : Bool) : Option Nat :=
  if kalenderjahr < 2027 then none else some (if eigenanteilSchonBezahlt then preisCent else preisCent - 2960)

/-- § 30o Abs 4 Satz 2: Bei Anspruch nur für einen Teil des Jahres je Monat ein Zwölftel des Preises ohne Eigenanteil. Höchstens elf Monate.
    * @key 10008220/p30o/abs4/satz2 -/
def verbundTeilCent (kalenderjahr preisCent monate : Nat) : Option Nat :=
  let h := (preisCent - 2960) * min monate 11
  if kalenderjahr < 2027 || h % 12 ≠ 0 then none else some (h / 12)

/-- § 30o Abs 5 Satz 2: Aufstockung im Monat für den restlichen Weg zum Lehrbetrieb, den der Fahrausweis nicht abdeckt.
    * @key 10008220/p30o/abs5/satz2 -/
def restLehrbetriebCent (stichtag : Datum) (restMeter fahrtenProWoche : Nat) : Option Nat :=
  if restMeter ≤ 2000 then some 0 else lehrbetriebCent stichtag restMeter fahrtenProWoche

/-- § 30o Abs 5 Satz 3 und 4: Aufstockung im Monat für die restliche Strecke der Heimfahrt.
    * @key 10008220/p30o/abs5/satz3
    * @key 10008220/p30o/abs5/satz4 -/
def restHeimfahrtCent (stichtag : Datum) (restMeter : Nat) : Option Nat :=
  if restMeter ≤ 2000 then some 0 else if restMeter ≤ 10000 then some 500 else heimfahrtCent stichtag restMeter

/-! ### Antrag (§ 30p) -/

/-- § 30p Abs 1 Satz 3: Letzter Tag für den Antrag, mit Verschiebung nach § 108 Abs 3 BAO (**Lesart**).
    * @key 10008220/p30p/abs1/satz3 -/
def antragsfristEnde (k : Kalender) (kalenderjahr : Nat) : Tag :=
  AVG.Fristen.verschiebe k AVG.Fristen.maxVerschiebung (tagNr (kalenderjahr + 1) 12 31)

/-- § 30p Abs 1 Satz 1 und 3, Abs 2, Abs 4 Satz 1: Kann die Beihilfe für dieses Kalenderjahr gewährt werden? Nötig sind ein Antrag nach Ablauf des Jahres und die Bestätigung des Lehrberechtigten.
    * @key 10008220/p30p/abs1/satz1
    * @key 10008220/p30p/abs2
    * @key 10008220/p30p/abs4/satz1 -/
def antragOrdentlich (k : Kalender) (kalenderjahr : Nat) (antrag : Option Tag) (bestaetigung : Bool) : Bool :=
  match antrag with
  | none => false
  | some t => bestaetigung && decide (tagNr (kalenderjahr + 1) 1 1 ≤ t) && decide (t ≤ antragsfristEnde k kalenderjahr)

/-! ### Sätze -/

/-- Ein Lehrling mit Familienbeihilfe in einem anerkannten Lehrverhältnis. -/
def muster : Lage := ⟨true, true, true, true, false, false⟩

/-- Ein Lehrling aus Österreich, geboren am 20. Mai 2003, der seinen Eigenanteil gezahlt hat. -/
def musterFreifahrt : Freifahrt := ⟨true, true, .wohnungInland, true, true, false, true, ⟨2003, 5, 20⟩⟩

/-- Die Freifahrt gilt noch im Monat des 24. Geburtstags, dann nicht mehr. -/
theorem lehrling_freifahrt :
    let f := musterFreifahrt
    f.voraussetzungen ja 2027 5 = ja ∧ f.voraussetzungen ja 2027 6 = nein ∧ f.voraussetzungen ja 2026 12 = ja ∧ { f with familienbeihilfe := false }.voraussetzungen ja 2027 5 = nein ∧
    { f with anerkanntesLehrverhaeltnis := false }.voraussetzungen ja 2027 5 = nein ∧ { f with betriebErfasst := false }.voraussetzungen ja 2027 5 = nein ∧
    { f with eigenanteilBezahlt := false }.voraussetzungen ja 2027 5 = nein ∧ f.voraussetzungen nein 2027 5 = nein ∧ f.voraussetzungen offen 2027 5 = offen := by
  decide

/-- Die Freifahrt führt von der Wohnung im Inland weg. Vom Familienwohnsitz aus ist sie offen, wenn es beim Betrieb eine Zweitunterkunft gibt. -/
theorem lehrling_freifahrt_strecke :
    { musterFreifahrt with strecke := .wohnungAusland }.voraussetzungen ja 2027 5 = nein ∧ { musterFreifahrt with strecke := .familienwohnsitzTrotzZweitunterkunft }.voraussetzungen ja 2027 5 = offen := by
  decide

/-- Lehrlinge aus anderen Staaten brauchen die Bestätigung des Finanzamts über die Familienbeihilfe. -/
theorem lehrling_freifahrt_bestaetigung :
    { musterFreifahrt with oesterreichEwrSchweiz := false }.voraussetzungen ja 2027 5 = nein ∧ { musterFreifahrt with oesterreichEwrSchweiz := false, bestaetigungFinanzamt := true }.voraussetzungen ja 2027 5 = ja := by
  decide

/-- Wer am 1. Mai geboren ist, fährt nach der Lesart des Modells noch im Mai frei. Nach der anderen Lesart war schon der April der letzte Monat. -/
theorem lehrling_geburt_am_ersten :
    bis24 ⟨2003, 5, 1⟩ 2027 5 = true ∧ bis24 ⟨2003, 5, 1⟩ 2027 6 = false ∧ FLAG.Kalender.vollendungsmonat .amGeburtstag ⟨2003, 5, 1⟩ 24 = FLAG.Kalender.monatsnummer 2027 5 ∧
    FLAG.Kalender.vollendungsmonat .mitAblaufVortag ⟨2003, 5, 1⟩ 24 = FLAG.Kalender.monatsnummer 2027 4 := by
  decide

/-- Anspruch auf Geld besteht ab 2 km, bei Behinderung auch darunter. -/
theorem lehrling_anspruch :
    anspruch muster ⟨2000, false, false⟩ = true ∧ anspruch muster ⟨1999, false, false⟩ = false ∧ anspruch { muster with behindertUnzumutbar := true } ⟨1, false, false⟩ = true ∧
    anspruch { muster with behindertUnzumutbar := true } ⟨0, false, false⟩ = false ∧ anspruch { muster with wohnungInland := false } ⟨5000, false, false⟩ = false ∧
    anspruch { muster with nurFallweise := true } ⟨5000, false, false⟩ = false ∧ anspruch { muster with familienbeihilfeOderAuslandsbeihilfe := false } ⟨5000, false, false⟩ = false ∧
    anspruch { muster with anerkanntesLehrverhaeltnis := false } ⟨5000, false, false⟩ = false ∧ anspruch { muster with betriebErfasst := false } ⟨5000, false, false⟩ = false := by
  decide

/-- Ist die Fahrt zum Pauschalpreis möglich, gibt es die 24 oder 36 Euro nicht, auch nicht die Beträge für die Heimfahrt. -/
theorem lehrling_pauschalpreis :
    let m := monatlichCent ⟨2027, 1, 11⟩ muster
    m ⟨14000, false, false⟩ (.lehrbetrieb 5) = some 3600 ∧ m ⟨14000, false, true⟩ (.lehrbetrieb 5) = none ∧ m ⟨60000, false, false⟩ .zweitunterkunft = some 3200 ∧ m ⟨60000, false, true⟩ .zweitunterkunft = none ∧
    m ⟨1999, false, true⟩ (.lehrbetrieb 5) = some 0 ∧ m ⟨14000, true, false⟩ (.lehrbetrieb 5) = some 0 ∧ monatlichCent ⟨2025, 12, 31⟩ muster ⟨1999, false, false⟩ (.lehrbetrieb 5) = none ∧
    monatlichCent ⟨2026, 1, 1⟩ muster ⟨14000, false, false⟩ (.lehrbetrieb 5) = some 3600 := by
  decide

/-- Befund: Kann der Lehrling auch nur einen Teil des Weges gratis fahren, gibt es keine Fahrtenbeihilfe, egal wie lang der Rest ist. Schüler bekommen für den Rest noch etwas (§ 30b Abs 1). -/
theorem lehrling_teilstrecke (l : Lage) (meter : Nat) (p : Bool) : anspruch l ⟨meter, true, p⟩ = false := by
  simp [anspruch]

/-- Die Beträge seit 2026. Unter drei Fahrten pro Woche gibt es nichts, genau 10 km zählen zur niedrigen Stufe. -/
theorem lehrling_betraege :
    lehrbetriebCent ⟨2026, 1, 1⟩ 10000 3 = some 2400 ∧ lehrbetriebCent ⟨2026, 1, 1⟩ 10001 5 = some 3600 ∧ lehrbetriebCent ⟨2026, 1, 1⟩ 10001 2 = some 0 ∧
    lehrbetriebCent ⟨2025, 12, 31⟩ 10000 5 = none ∧ heimfahrtCent ⟨2025, 12, 31⟩ 10000 = none ∧ heimfahrtCent ⟨2026, 1, 1⟩ 10000 = some 1900 ∧
    [50000, 50001, 100000, 100001, 300000, 300001, 600000, 600001].map (heimfahrtCent ⟨2027, 1, 1⟩) =
      [some 1900, some 3200, some 3200, some 4200, some 4200, some 5000, some 5000, some 5800] := by
  decide

/-- Neun Monate im Jahr, beim Verbundausweis elf. Von zwei Beträgen gilt der höhere. -/
theorem lehrling_monate : monateHoechstens false = 9 ∧ monateHoechstens true = 11 ∧ hoehererBetrag 2400 3600 = 3600 ∧ hoehererBetrag 3600 2400 = 3600 := by
  decide

/-- Bei mehreren Ausbildungsstätten zählt die, an der der Lehrling länger war. -/
theorem lehrling_mehrere_staetten :
    massgeblicherWeg ⟨3000, 120⟩ ⟨15000, 80⟩ = some 3000 ∧ massgeblicherWeg ⟨3000, 80⟩ ⟨15000, 120⟩ = some 15000 ∧ massgeblicherWeg ⟨3000, 100⟩ ⟨15000, 100⟩ = none := by
  decide

/-- Der Verbundausweis wird bis auf 29,60 Euro ersetzt, ab dem Kalenderjahr 2027 gerechnet. -/
theorem lehrling_verbundausweis :
    verbundJahrCent 2027 9960 false = some 7000 ∧ verbundJahrCent 2027 9960 true = some 9960 ∧ verbundJahrCent 2026 9960 false = none ∧
    verbundTeilCent 2027 14960 5 = some 5000 ∧ verbundTeilCent 2027 14960 12 = some 11000 ∧ verbundTeilCent 2027 14961 5 = none ∧ verbundTeilCent 2026 14960 5 = none := by
  decide

/-- Befund: Für den Rest neben dem Verbundausweis muss der Weg über 2 km lang sein. Genau 2 km genügen hier nicht, beim Weg ohne Ausweis schon. -/
theorem lehrling_restweg :
    restLehrbetriebCent ⟨2027, 1, 1⟩ 2000 5 = some 0 ∧ restLehrbetriebCent ⟨2027, 1, 1⟩ 2001 5 = some 2400 ∧ restLehrbetriebCent ⟨2027, 1, 1⟩ 10001 5 = some 3600 ∧ anspruch muster ⟨2000, false, false⟩ = true ∧
    [2000, 2001, 10000, 10001].map (restHeimfahrtCent ⟨2027, 1, 1⟩) = [some 0, some 500, some 500, some 1900] := by
  decide

/-- Den Antrag für 2026 kann man von 1. Jänner bis 31. Dezember 2027 stellen. -/
theorem lehrling_antragsfrist :
    let k := AVG.Fristen.kalender2026
    antragsfristEnde k 2026 = tagNr 2027 12 31 ∧ antragOrdentlich k 2026 (some (tagNr 2027 1 1)) true = true ∧ antragOrdentlich k 2026 (some (tagNr 2026 12 31)) true = false ∧
    antragOrdentlich k 2026 (some (tagNr 2027 12 31)) true = true ∧ antragOrdentlich k 2026 (some (tagNr 2028 1 1)) true = false ∧
    antragOrdentlich k 2026 (some (tagNr 2027 5 1)) false = false ∧ antragOrdentlich k 2026 none true = false := by
  decide +kernel

/-- Für 2027 endet die Frist nicht am Sonntag, 31. Dezember 2028, und nicht zu Neujahr, sondern am Dienstag, 2. Jänner 2029. Der Kalender muss den Feiertag kennen; `kalender2026` kennt nur 2026 und 2027. -/
theorem lehrling_antragsfrist_wochenende : antragsfristEnde { freieTage := [tagNr 2029 1 1] } 2027 = tagNr 2029 1 2 := by decide +kernel

end AustrianLawLean.FLAG.Lehrlingsfahrten
