import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Ausnahmen von Verkehrsregeln durch Bescheid (§ 45 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 45 (`NOR40245681`) in Kraft ab
1. Oktober 2022.

* **Einzelne Ausnahme:** Die Behörde kann jemandem erlauben, eine Verkehrsregel nicht einzuhalten, wenn er ein erhebliches persönliches oder wirtschaftliches Interesse daran hat oder seine Aufgaben sonst kaum erfüllen kann und weder der Verkehr noch die Umwelt wesentlich leidet.
* **Lkw in der Nacht:** Ausnahmen vom Nachtfahrverbot gibt es nur für wenige Güter oder bei erheblichem öffentlichem Interesse.
* **Parkpickerl:** Wer in der Zone wohnt und dort seinen Lebensmittelpunkt hat, kann eine Bewilligung für höchstens zwei Jahre bekommen. Das Auto muss auf ihn zugelassen sein, oder er nützt es dauernd allein und hat es für mindestens vier Monate gemietet oder geleast oder vom
  Arbeitgeber zur Privatnutzung überlassen bekommen. Es darf höchstens 3 500 kg Gesamtgewicht haben.
* **Betriebe und Beschäftigte** können sie bekommen, wenn die Verordnung ihre Gruppe nennt und sie ohne Bewilligung kaum arbeiten könnten oder die Nahversorgung es braucht.
* **Schwertransporte** brauchen ein besonderes Interesse der österreichischen Volkswirtschaft.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §45“ und nach § 45 Abs 2 und 4; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

* **VwGH Ra 2024/02/0221** (`ECLI:AT:VWGH:2026:RA2024020221.L01`): Zu Abs 2 ist ein strenger Maßstab anzulegen; nötig sind »gravierenden, den Antragsteller außergewöhnlich hart treffenden Gründen«. Wer ein wirtschaftliches Interesse behauptet, muss sein Einkommen darlegen (`ECLI:AT:VWGH:2026:RA2024020221.L03`); auch ein Taxi ist als Ausweg zu prüfen (`ECLI:AT:VWGH:2026:RA2024020221.L04`).
* **VwGH Ra 2022/16/0079** (`ECLI:AT:VWGH:2024:RA2022160079.L01`): Für das Parkpickerl genügt nicht das allgemeine Interesse aller Anwohner; es braucht Umstände in der Person des Antragstellers.
* **VwGH 99/03/0228** (Dokumentnummer `JWR_1999030228_20000223X01`), auf den sich Ra 2022/16/0079 stützt: »In der Betreuung drei minderjähriger Kinder und der dabei erforderlichen nahen Verfügbarkeit ihres Fahrzeuges« liegt ein solches Interesse.
* **VwGH Ra 2024/16/0080** (`ECLI:AT:VWGH:2025:RA2024160080.L01`): Wer über eine private Abstellmöglichkeit verfügt, hat nach den Gesetzesmaterialien kein persönliches Interesse.
* **VwGH 2010/02/0170** (Dokumentnummer `JWR_2010020170_20101217X02`): Über eine solche verfügt auch, wer »die tatsächliche Möglichkeit hat, in der Tiefgarage seiner Wohnhausanlage einen Abstellplatz zu mieten«. Ob das zumutbar ist, richtet sich danach, wie
  Einkommen und Vermögen zu den Mehrkosten gegenüber der Bewilligung stehen.
* **VwGH Ro 2025/02/0003** (`ECLI:AT:VWGH:2026:RO2025020003.J03`): Ausnahmen von der Parkdauer in Kurzparkzonen vollzieht die Gemeinde im eigenen Wirkungsbereich.
* **OGH 2 Ob 56/72** (Dokumentnummer `JJR_19730314_OGH0002_0020OB00056_7200000_005`): Ausnahmebewilligungen können auch für einen längeren, aber bestimmten Zeitraum erteilt werden.

## Befunde

* **Kein Pickerl für kurz gemietete Autos** (`pickerl_beispiele`): Miete oder Leasing zählt erst ab vier Monaten. Das Auto des Arbeitgebers zählt nur, wenn man es dauernd allein nützt und privat nützen darf.
* **Wer im Haus einen Garagenplatz mieten könnte, bekommt unter Umständen kein Pickerl** (`pickerl_garage_beispiele`).
* **Beschäftigte haben es leichter und schwerer** (`betriebe_beispiele`): Sie müssen dort nicht wohnen, brauchen aber eine Verordnung, die ihre Gruppe nennt.
* **Ausnahme vom Nachtfahrverbot höchstens sechs Monate** (`bewilligungsdauer_beispiele`), andere Dauerbewilligungen höchstens zwei Jahre.

## Auslegung

* **„und weder … noch …“ in Abs 2:** Das Modell verlangt für beide Fälle des Satzes, dass Verkehr und Umwelt nicht wesentlich leiden. Dem Satzbau nach könnte sich der letzte Teil auch nur auf den zweiten Fall beziehen; ein Rechtssatz dazu ist unter den gelesenen nicht.
* **„kann“:** Die Funktionen sagen, ob die Voraussetzungen erfüllt sind. Ob die Behörde dann bewilligen muss, sagt § 45 nicht ausdrücklich.
* **Auto des Arbeitgebers in Abs 4a:** Dort genügt die berufliche Benützung; Privatnutzung ist nicht verlangt. Abs 4a nennt aber nur das „arbeitgebereigene“ Auto, Abs 4 auch das vom Arbeitgeber geleaste. Ob ein geleastes hier zählt, ist `offen`; ebenso, ob der
  Antragsteller es dauernd allein nützen muss, weil der Satz beides zulässt.
* **Höchstdauer:** Gerechnet wird mit dem letzten Tag der Gültigkeit. Zwei Jahre ab 1. Dezember 2026 enden am 30. November 2028.

## Zeitlicher Bereich

* **Mietautos und Leasing ab vier Monaten** stehen seit 1. Oktober 2022 im Gesetz; vorher nannte Abs 4 Leasingnehmer ohne Mindestdauer. Das Modell rechnet nur die geltende Fassung; künftige enthält das RIS nicht.

## Nicht modelliert

* @nicht-modelliert p45/abs5: Automatisierte Erledigung ohne Unterschrift; Verfahrensform.
* Gebühren und Abgaben für die Bewilligung: Landes- und Gemeinderecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 45 StVO | `pickerl_beispiele`, `pickerl_garage_beispiele`, `betriebe_beispiele`, `bewilligungsdauer_beispiele`

namespace AustrianLawLean.StVO.Ausnahmebewilligung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Schwertransporte (§ 45 Abs 1) -/

/-- Ein Transport mit größeren als den zulässigen Maßen oder Gewichten. -/
structure Schwertransport where
  interesseVolkswirtschaft : Wertung
  andersNichtDurchfuehrbar : Wertung
  erheblicheErschwerungVerkehr : Wertung
  wesentlicheUeberlastungStrasse : Wertung
  /-- Antrag des Fahrzeugbesitzers oder der Person, für die befördert wird. -/
  antragBerechtigter : Bool
  deriving DecidableEq, Repr

/-- § 45 Abs 1 Satz 1 und 2: Sind die Voraussetzungen für die Bewilligung erfüllt?
    * @key p45/abs1/satz1
    * @key p45/abs1/satz2 -/
def schwertransportBewilligbar (t : Schwertransport) : Wertung :=
  und (ofBool t.antragBerechtigter) (und (und t.interesseVolkswirtschaft t.andersNichtDurchfuehrbar) (nicht (oder t.erheblicheErschwerungVerkehr t.wesentlicheUeberlastungStrasse)))

/-- § 45 Abs 1 Satz 3: Braucht der Transport eine Bewilligung nach Abs 1? Nur bei Übermaß und nur, wenn keine entsprechende kraftfahrrechtliche Bewilligung vorliegt.
    * @key p45/abs1/satz3 -/
def schwertransportBrauchtBewilligung (uebermass kraftfahrrechtlichBewilligt : Bool) : Bool := uebermass && !kraftfahrrechtlichBewilligt

/-- Befund: Ein Schwertransport ist nur zu bewilligen, wenn er der österreichischen Volkswirtschaft dient und anders nicht geht. Mit einer kraftfahrrechtlichen Bewilligung braucht er diese hier nicht. -/
theorem schwertransport_beispiele :
    schwertransportBewilligbar ⟨ja, ja, nein, nein, true⟩ = ja ∧ schwertransportBewilligbar ⟨nein, ja, nein, nein, true⟩ = nein ∧ schwertransportBewilligbar ⟨ja, nein, nein, nein, true⟩ = nein ∧
    schwertransportBewilligbar ⟨ja, ja, ja, nein, true⟩ = nein ∧ schwertransportBewilligbar ⟨ja, ja, nein, ja, true⟩ = nein ∧ schwertransportBewilligbar ⟨ja, ja, nein, nein, false⟩ = nein ∧
    schwertransportBewilligbar ⟨ja, ja, offen, nein, true⟩ = offen ∧
    schwertransportBrauchtBewilligung true false = true ∧ schwertransportBrauchtBewilligung true true = false ∧ schwertransportBrauchtBewilligung false false = false := by
  decide

/-! ## Andere Ausnahmen (§ 45 Abs 2, 2a, 2b, 2c, 3) -/

/-- § 45 Abs 2: Sind die Voraussetzungen einer Ausnahme von einem Gebot oder Verbot erfüllt? Ein erhebliches persönliches (etwa wegen einer schweren Körperbehinderung) oder wirtschaftliches Interesse erfordert sie, oder die
    Aufgaben des Antragstellers sind sonst nicht oder nur mit besonderen Erschwernissen zu erfüllen; und weder Verkehr noch Bevölkerung und Umwelt leiden wesentlich.
    * @key p45/abs2 -/
def ausnahmeBewilligbar (erheblichesInteresse aufgabenSonstKaumErfuellbar verkehrWesentlichBeeintraechtigt umweltWesentlichBelastet : Wertung) : Wertung :=
  und (oder erheblichesInteresse aufgabenSonstKaumErfuellbar) (nicht (oder verkehrWesentlichBeeintraechtigt umweltWesentlichBelastet))

/-- Zweck einer Fahrt, für die eine Ausnahme vom Nachtfahrverbot (§ 42 Abs 6) oder von einem Verbot nach § 43 Abs 2 lit a beantragt wird. -/
inductive Nachtfahrtzweck where
  /-- Ausschließlich Milch, Schlacht- und Stechvieh, frische Lebensmittel nach § 42 Abs 3a, periodische Druckwerke, unaufschiebbare Reparaturen an Kühlanlagen oder Straßenerhalter. -/
  | beguenstigt
  /-- Andere Fahrt; wie weit ein erhebliches öffentliches Interesse besteht. -/
  | andere (erheblichesOeffentlichesInteresse : Wertung)
  deriving DecidableEq, Repr

/-- § 45 Abs 2a: Ist die Ausnahme zu erteilen? In jedem Fall muss glaubhaft sein, dass die Fahrt weder durch organisatorische Maßnahmen noch mit einem anderen Verkehrsmittel zu vermeiden ist.
    * @key p45/abs2a/satz1
    * @key p45/abs2a/satz2
    * @key p45/abs2a/satz3 -/
def nachtfahrtBewilligbar (z : Nachtfahrtzweck) (nichtVermeidbarGlaubhaft : Wertung) : Wertung :=
  und (match z with | .beguenstigt => ja | .andere i => i) nichtVermeidbarGlaubhaft

/-- Arten der Bewilligung mit eigener Höchstdauer. -/
inductive Bewilligungsart where
  /-- Nach Abs 2, für alle annähernd gleichen Straßenbenützungen. -/
  | dauerAbs2
  /-- Nach Abs 2a, ebenso. -/
  | dauerAbs2a
  /-- Parken für Bewohner (Abs 4) oder für Betriebe und Beschäftigte (Abs 4a). -/
  | parken
  deriving DecidableEq, Repr

/-- § 45 Abs 2b, 4 und 4a: Höchstdauer in Monaten.
    * @key p45/abs2b -/
def Bewilligungsart.hoechstMonate : Bewilligungsart → Nat
  | .dauerAbs2 | .parken => 24
  | .dauerAbs2a => 6

/-- § 45 Abs 2b, 4, 4a: Ist die Dauer zulässig? `keineAenderung`: Es ist keine erhebliche Änderung der Verkehrsverhältnisse zu erwarten; das verlangt nur Abs 2b. `beginn` ist der erste, `letzterTag` der letzte Tag
    der Gültigkeit; dieser muss vor dem Tag liegen, der dem Beginn nach der Zahl entspricht. -/
def dauerZulaessig (a : Bewilligungsart) (beginn letzterTag : Datum) (keineAenderung : Wertung) : Wertung :=
  und (ofBool (letzterTag.lt (Datum.plusMonate beginn a.hoechstMonate))) (match a with | .parken => ja | _ => keineAenderung)

/-- Befund (Grenzen beidseitig): Eine Dauerbewilligung für Nachtfahrten gilt höchstens sechs Monate, das Parkpickerl höchstens zwei Jahre. -/
theorem bewilligungsdauer_beispiele :
    dauerZulaessig .parken ⟨2026, 12, 1⟩ ⟨2028, 11, 30⟩ nein = ja ∧ dauerZulaessig .parken ⟨2026, 12, 1⟩ ⟨2028, 12, 1⟩ nein = nein ∧
    dauerZulaessig .dauerAbs2 ⟨2026, 12, 1⟩ ⟨2028, 11, 30⟩ ja = ja ∧ dauerZulaessig .dauerAbs2 ⟨2026, 12, 1⟩ ⟨2028, 11, 30⟩ nein = nein ∧
    dauerZulaessig .dauerAbs2a ⟨2026, 12, 1⟩ ⟨2027, 5, 31⟩ ja = ja ∧ dauerZulaessig .dauerAbs2a ⟨2026, 12, 1⟩ ⟨2027, 6, 1⟩ ja = nein ∧ dauerZulaessig .dauerAbs2a ⟨2026, 12, 1⟩ ⟨2027, 5, 31⟩ offen = offen := by
  decide

/-- Welche Landesregierung zuständig ist. -/
inductive Zustaendig where
  /-- Die nach den allgemeinen Regeln zuständige Behörde (§ 94 ff StVO). -/
  | allgemeineBehoerde
  /-- Landesregierung des Landes, in dem die Fahrt beginnt. -/
  | landDesBeginns
  /-- Landesregierung des zuerst befahrenen Landes. -/
  | zuerstBefahrenesLand
  deriving DecidableEq, Repr

/-- § 45 Abs 2c: Zuständigkeit, wenn sich die Bewilligung nach Abs 1 bis 2a auf mehrere Bundesländer erstrecken soll. Mit den anderen Landesregierungen ist das Einvernehmen herzustellen.
    * @key p45/abs2c -/
def zustaendig (bundeslaender : Nat) (ausDemAusland : Bool) : Zustaendig :=
  if bundeslaender < 2 then .allgemeineBehoerde else if ausDemAusland then .zuerstBefahrenesLand else .landDesBeginns

/-- § 45 Abs 3 Satz 1: Muss die Behörde Bedingungen, eine Befristung, Auflagen oder eine bestimmte Strecke vorschreiben? Wenn Verkehr oder Schutz von Bevölkerung und Umwelt es erfordern.
    * @key p45/abs3/satz1 -/
def auflagenNoetig (verkehrErfordert umweltschutzErfordert : Wertung) : Wertung := oder verkehrErfordert umweltschutzErfordert

/-- § 45 Abs 3 Satz 2: Kosten des Straßenerhalters (Cent), die der Bewilligungswerber ersetzen muss. Nur bei Schwertransporten nach Abs 1.
    * @key p45/abs3/satz2 -/
def kostenersatzCent (schwertransport : Bool) (kostenCent : Nat) : Nat := if schwertransport then kostenCent else 0

/-- Befund: Für die Nachtfahrt mit frischer Milch genügt, dass sie sich nicht vermeiden lässt; für andere Ware braucht es ein erhebliches öffentliches Interesse. Ein bloßes Interesse reicht für eine Ausnahme nicht, wenn der
    Verkehr wesentlich leidet. -/
theorem ausnahmebewilligung_beispiele :
    ausnahmeBewilligbar ja nein nein nein = ja ∧ ausnahmeBewilligbar nein ja nein nein = ja ∧ ausnahmeBewilligbar nein nein nein nein = nein ∧ ausnahmeBewilligbar ja nein ja nein = nein ∧
    ausnahmeBewilligbar ja nein nein ja = nein ∧ ausnahmeBewilligbar offen nein nein nein = offen ∧
    nachtfahrtBewilligbar .beguenstigt ja = ja ∧ nachtfahrtBewilligbar .beguenstigt nein = nein ∧ nachtfahrtBewilligbar (.andere nein) ja = nein ∧ nachtfahrtBewilligbar (.andere ja) ja = ja ∧
    zustaendig 1 false = .allgemeineBehoerde ∧ zustaendig 2 false = .landDesBeginns ∧ zustaendig 3 true = .zuerstBefahrenesLand ∧ zustaendig 1 true = .allgemeineBehoerde ∧
    auflagenNoetig nein ja = ja ∧ auflagenNoetig ja nein = ja ∧ auflagenNoetig nein nein = nein ∧ kostenersatzCent true 500000 = 500000 ∧ kostenersatzCent false 500000 = 0 := by
  decide

/-! ## Parken in der Kurzparkzone (§ 45 Abs 4 und 4a) -/

/-- Wie der Antragsteller über das Kraftfahrzeug verfügt. -/
inductive Fahrzeugbezug where
  /-- Zulassungsbesitzer. -/
  | zulassungsbesitzer
  /-- Dauernd ausschließlicher Nutzer mit Leasing, Miete oder einem anderen Dauerschuldverhältnis; vereinbarte Dauer in Monaten. -/
  | dauernutzer (monate : Nat)
  /-- Fahrzeug des Arbeitgebers: ob er es selbst nur geleast hat, ob der Antragsteller es dauernd allein nützt, ob es ihm zur Privatnutzung überlassen ist und ob er es beruflich benützt. -/
  | vomArbeitgeber (geleast dauerndAusschliesslich privatnutzung beruflichBenuetzt : Bool)
  /-- Kein solcher Bezug, etwa Carsharing oder das geborgte Auto eines Freundes. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 45 Abs 4 Z 1 und 2: Genügt der Bezug zum Fahrzeug für die Bewohnerbewilligung? Das Auto des Arbeitgebers, ob eigen oder geleast, nur dem dauernd ausschließlichen Nutzer, dem es zur Privatnutzung überlassen ist.
    * @key p45/abs4/z1
    * @key p45/abs4/z2 -/
def bezugAbs4 : Fahrzeugbezug → Wertung
  | .zulassungsbesitzer => ja
  | .dauernutzer m => ofBool (decide (4 ≤ m))
  | .vomArbeitgeber _ ausschliesslich privat _ => ofBool (ausschliesslich && privat)
  | .keiner => nein

/-- § 45 Abs 4a Z 1: Genügt der Bezug zum Fahrzeug für die Bewilligung der Betriebe und Beschäftigten? Beim Auto des Arbeitgebers muss es beruflich benützt werden. Genannt ist nur das arbeitgebereigene; ein geleastes und eines, das der Antragsteller
    nicht dauernd allein nützt, bleiben `offen`.
    * @key p45/abs4a/z1 -/
def bezugAbs4a : Fahrzeugbezug → Wertung
  | .zulassungsbesitzer => ja
  | .dauernutzer m => ofBool (decide (4 ≤ m))
  | .vomArbeitgeber geleast ausschliesslich _ beruflich => if !beruflich then nein else if ausschliesslich && !geleast then ja else offen
  | .keiner => nein

/-- Ob der Antragsteller privat parken kann. -/
inductive Privatplatz where
  | keiner
  /-- Er hat einen eigenen oder gemieteten Platz. -/
  | vorhanden
  /-- Er könnte einen Platz in seiner Wohnhausanlage mieten; ob das zumutbar ist, wenn man Einkommen und Vermögen mit den Mehrkosten gegenüber der Bewilligung vergleicht. -/
  | anmietbar (zumutbar : Wertung)
  deriving DecidableEq, Repr

/-- § 45 Abs 4: Hat der Antragsteller ein persönliches Interesse daran, nahe der Wohnung zu parken? Es muss über das allgemeine Interesse aller Anwohner hinausgehen (VwGH Ra 2022/16/0079) und fehlt, wenn er über eine private
    Abstellmöglichkeit verfügt (VwGH Ra 2024/16/0080) oder einen Platz in der Tiefgarage seiner Wohnhausanlage zumutbar mieten kann (VwGH 2010/02/0170). -/
def persoenlichesInteresse (besondereUmstaende : Wertung) (p : Privatplatz) : Wertung :=
  und besondereUmstaende (match p with | .keiner => ja | .vorhanden => nein | .anmietbar z => nicht z)

/-- § 45 Abs 4: Sind die Voraussetzungen für die Bewilligung als Bewohner erfüllt? `inGebiet`: Er wohnt in dem Gebiet, das die Verordnung nach § 43 Abs 2a Z 1 umschreibt; diese Verordnung
    erfasst nur Kraftfahrzeuge bis 3 500 kg höchstes zulässiges Gesamtgewicht (`gewichtKg`).
    * @key p45/abs4/satz1 -/
def bewohnerBewilligung (inGebiet : Bool) (gewichtKg : Nat) (lebensmittelpunkt interesse : Wertung) (f : Fahrzeugbezug) : Wertung :=
  und (und (ofBool (inGebiet && decide (gewichtKg ≤ 3500))) (bezugAbs4 f)) (und lebensmittelpunkt interesse)

/-- Befund: Wer nur einen Nebenwohnsitz in der Zone hat oder ein Auto für drei Monate mietet, bekommt keine Bewilligung. Das Dienstauto, auch ein geleastes, genügt nur, wenn man es dauernd allein nützt und
    auch privat nützen darf. Über 3 500 kg gibt es keine Bewilligung. -/
theorem pickerl_beispiele :
    bewohnerBewilligung true 1500 ja ja .zulassungsbesitzer = ja ∧ bewohnerBewilligung true 1500 nein ja .zulassungsbesitzer = nein ∧ bewohnerBewilligung false 1500 ja ja .zulassungsbesitzer = nein ∧
    bewohnerBewilligung true 3500 ja ja .zulassungsbesitzer = ja ∧ bewohnerBewilligung true 3501 ja ja .zulassungsbesitzer = nein ∧
    bewohnerBewilligung true 1500 ja nein .zulassungsbesitzer = nein ∧ bewohnerBewilligung true 1500 ja ja (.dauernutzer 4) = ja ∧ bewohnerBewilligung true 1500 ja ja (.dauernutzer 3) = nein ∧
    bewohnerBewilligung true 1500 ja ja (.vomArbeitgeber false true true false) = ja ∧ bewohnerBewilligung true 1500 ja ja (.vomArbeitgeber true true true false) = ja ∧
    bewohnerBewilligung true 1500 ja ja (.vomArbeitgeber false true false true) = nein ∧ bewohnerBewilligung true 1500 ja ja (.vomArbeitgeber false false true true) = nein ∧
    bewohnerBewilligung true 1500 ja ja .keiner = nein ∧ bewohnerBewilligung true 1500 offen ja .zulassungsbesitzer = offen := by
  decide

/-- Befund: Wer einen Garagenplatz hat, hat kein persönliches Interesse am Pickerl; wer einen mieten könnte, nur dann, wenn ihm die Miete nicht zumutbar ist. -/
theorem pickerl_garage_beispiele :
    persoenlichesInteresse ja .keiner = ja ∧ persoenlichesInteresse ja .vorhanden = nein ∧ persoenlichesInteresse ja (.anmietbar ja) = nein ∧ persoenlichesInteresse ja (.anmietbar nein) = ja ∧
    persoenlichesInteresse ja (.anmietbar offen) = offen ∧ persoenlichesInteresse nein .keiner = nein ∧
    bewohnerBewilligung true 1500 ja (persoenlichesInteresse ja (.anmietbar ja)) .zulassungsbesitzer = nein := by
  decide

/-- § 45 Abs 4a: Sind die Voraussetzungen für Betriebe und Beschäftigte erfüllt? Die Verordnung nach § 43 Abs 2a Z 2 muss den Personenkreis nennen; ohne Bewilligung wäre die Tätigkeit erheblich erschwert oder unmöglich, oder die
    Bewilligung liegt im Interesse der Nahversorgung. Auch hier nur bis 3 500 kg (§ 43 Abs 2a Z 2).
    * @key p45/abs4a/satz1
    * @key p45/abs4a/z2 -/
def betriebsBewilligung (personenkreisVerordnet : Bool) (gewichtKg : Nat) (f : Fahrzeugbezug) (taetigkeitErschwert nahversorgung : Wertung) : Wertung :=
  und (und (ofBool (personenkreisVerordnet && decide (gewichtKg ≤ 3500))) (bezugAbs4a f)) (oder taetigkeitErschwert nahversorgung)

/-- Befund: Beschäftigte brauchen keinen Wohnsitz in der Zone, aber eine Verordnung, die ihre Gruppe nennt. Das eigene Fahrzeug des Arbeitgebers genügt hier bei beruflicher Benützung; für ein
    geleastes ist es offen. -/
theorem betriebe_beispiele :
    betriebsBewilligung true 3500 .zulassungsbesitzer ja nein = ja ∧ betriebsBewilligung true 3500 .zulassungsbesitzer nein ja = ja ∧ betriebsBewilligung true 3500 .zulassungsbesitzer nein nein = nein ∧
    betriebsBewilligung true 3501 .zulassungsbesitzer ja ja = nein ∧ betriebsBewilligung false 1500 .zulassungsbesitzer ja ja = nein ∧
    betriebsBewilligung true 1500 (.vomArbeitgeber false true false true) ja nein = ja ∧ betriebsBewilligung true 1500 (.vomArbeitgeber true true false true) ja nein = offen ∧
    betriebsBewilligung true 1500 (.vomArbeitgeber false false false true) ja nein = offen ∧ betriebsBewilligung true 1500 (.vomArbeitgeber false true true false) ja nein = nein ∧
    betriebsBewilligung true 1500 (.dauernutzer 3) ja nein = nein ∧ betriebsBewilligung true 1500 (.dauernutzer 4) ja nein = ja ∧ betriebsBewilligung true 1500 .keiner ja ja = nein := by
  decide

end AustrianLawLean.StVO.Ausnahmebewilligung
