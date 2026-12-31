import AustrianLawLean.GebAG.TarifUntersuchung

/-!
# Tarife der Tierärzte (§ 46 GebAG)

Fassung: RIS, Gebührenanspruchsgesetz (Gesetzesnummer `10002337`), geltende Fassung am 31. Dezember 2026, § 46 (`NOR40021685`), seit 1. 1.
2002). Beträge ab 1. 1. 2024: Verordnung BGBl. II Nr. 430/2023 (`NOR40259332`, `NOR40259333`), als Anmerkungen des RIS beim Gesetzestext.

Zitate:
* **§ 46 Abs 1 Z 2 lit b GebAG:** „mehr als 1 000 Stück insgesamt die zuletzt genannte Gebühr mit einem Zuschlag von 79,90 Euro“ (ab 2024
  135,60 Euro) „für jedes weitere angefangene Tausend“
* **§ 46 Abs 1 Z 3 lit b GebAG:** „bei einer besonders eingehenden, sich mit widersprüchlichen Ergebnissen von Befundaufnahmen ausführlich
  auseinandersetzenden oder besonders ausführlichen und außergewöhnliche Kenntnisse auf dem Fachgebiet des Sachverständigen voraussetzenden
  Begründung des Gutachtens das Doppelte der dort festgesetzten Gebühren“
* **§ 46 Abs 2 GebAG:** „Soweit sich dies nicht bereits aus dem Abs. 1 ergibt, hat der Sachverständige für die Untersuchung mehrerer Tiere oder
  Gegenstände, ausgenommen für die Massentieruntersuchung in den Fällen der Z 2 Buchstaben b und c, Anspruch je auf die volle Gebühr.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

`stichtag` ist in diesem Modul der Tag, an dem die Tätigkeit begonnen wurde.

Gelesen: §§ 69 und 69a GebAG, § 2 der Verordnung BGBl. II Nr. 430/2023. Die Funktionen liefern nur Beträge für Tätigkeiten ab dem 1. 1. 2024
(`none` davor). Frühjahr 2020: Keine Funktion rechnet eine Frist.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (`ris.py judikatur "GebAG §46"`, Justiz: kein Rechtssatz).

## Befunde

* Ein Rind oder Pferd, das gerade ein Jahr alt ist, ist nach dem Wortlaut weder Großtier („je über ein Jahr“) noch mittleres Tier („je unter
  einem Jahr“); das Modell gibt dort keine Klasse (`rindKlasse_genau_ein_jahr`).
* Unter 50 Schweinen, Schafen oder Ziegen bzw. unter 100 Stück Geflügel nennt Z 2 keinen Pauschalbetrag (`none`).

## Nicht modelliert

* Die Wahl der Begründungsstufe und der erschwerenden Umstände (Eingaben) und die nächstähnliche Leistung
  (`AustrianLawLean.GebAG.TarifUntersuchung.nichtAngefuehrt`); Gebühren für Tätigkeiten vor 2024.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 46 GebAG: tierärztliche Tarife, Massentieruntersuchung, Leichenöffnung | `schweine_monoton`, `gefluegel_monoton`, `rindKlasse_genau_ein_jahr`

namespace AustrianLawLean.GebAG.TarifTier

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GebAG.Sachverstaendige (inkraftBetraege)
open AustrianLawLean.GebAG.TarifUntersuchung (ab2024 ab2024_seit mitZuschlag Gebuehr flach_monoton)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton)

/-! ## Z 1: körperliche Untersuchung -/

/-- Die Größenklasse eines Tieres. -/
inductive Klasse where
  | gross | mittel | klein
  deriving DecidableEq, Repr

/-- **§ 46 Abs 1 Z 1:** Klasse eines Rinds, Pferds, Maulesels oder Maultiers nach dem Alter im Vergleich zu einem Jahr. Genau ein Jahr ist nach
dem Wortlaut weder das eine noch das andere (`none`).

@key 10002337/p46/abs1/z1/satz1
@key 10002337/p46/abs1/z1/lita -/
def rindKlasse : Ordering → Option Klasse
  | .gt => some .gross
  | .lt => some .mittel
  | .eq => none

theorem rindKlasse_genau_ein_jahr : rindKlasse .eq = none := rfl

/-- Die Stufe der Begründung. -/
inductive Begruendung where
  | einfach | eingehend | besonders
  deriving DecidableEq, Repr

/-- **§ 46 Abs 1 Z 3:** Faktor in halben Gebühren: einfach 2, eingehend 3, besonders eingehend 4.

@key 10002337/p46/abs1/z3 -/
def faktorHalbe : Begruendung → Nat
  | .einfach => 2
  | .eingehend => 3
  | .besonders => 4

/-- **§ 46 Abs 1 Z 1 lit a aa bis cc** (Großtier): drei Beträge nach der Begründung, ab 2024 in Cent. -/
def grosstierCent : Begruendung → Nat
  | .einfach => 4390
  | .eingehend => 5760
  | .besonders => 8570

/-- Grundbetrag der einfachen Fälle in Cent (mittleres Tier 23,20, Kleintier 20,70). -/
def kleinCent : Klasse → Option Nat
  | .mittel => some 2320
  | .klein => some 2070
  | .gross => none

/-- **§ 46 Abs 1 Z 1 mit Abs 2 und Z 3:** `tiere` Untersuchungen samt Befund und Gutachten; Z 3 erhöht nur für mittlere und kleine Tiere.

@key 10002337/p46/abs1/z1/satz1
@key 10002337/p46/abs2/satz1 -/
def koerperlich (stichtag : Tag) (k : Klasse) (b : Begruendung) (tiere : Nat) : Option Nat :=
  let einzel := match kleinCent k with
    | none => grosstierCent b
    | some g => g * faktorHalbe b / 2
  ab2024 stichtag (tiere * einzel)

example : koerperlich (tagNr 2026 3 1) .gross .besonders 1 = some 8570 ∧ koerperlich (tagNr 2026 3 1) .mittel .eingehend 1 = some 3480 ∧
    koerperlich (tagNr 2026 3 1) .klein .besonders 3 = some 12420 ∧ koerperlich (tagNr 2023 12 31) .klein .einfach 1 = none := by decide

/-! ## Z 2: Massentieruntersuchung -/

/-- **§ 46 Abs 1 Z 2 lit a:** je Großtier oder mittlerem Tier (außer Schweinen, Schafen, Ziegen) 22 Euro in einfachen Fällen, mit Z 3.

@key 10002337/p46/abs1/z2/satz1
@key 10002337/p46/abs1/z3 -/
def massenJeTier (stichtag : Tag) (b : Begruendung) (tiere : Nat) : Option Nat := ab2024 stichtag (tiere * (2200 * faktorHalbe b / 2))

/-- **§ 46 Abs 1 Z 2 lit b:** Schweine, Schafe, Ziegen in einfachen Fällen: Pauschale nach dem Bestand (50 bis 100, 101 bis 250, 251 bis 1 000),
darüber für jedes weitere angefangene Tausend 135,60 Euro mehr. Unter 50 Stück `none`. -/
def schweinePauschale (stueck : Nat) : Option Nat :=
  if stueck < 50 then none
  else if stueck ≤ 100 then some 40660
  else if stueck ≤ 250 then some 70470
  else if stueck ≤ 1000 then some 119250
  else some (119250 + (stueck - 1) / 1000 * 13560)

/-- **§ 46 Abs 1 Z 2 lit c:** Geflügel: 100 bis 200 und 201 bis 1 000 Stück Pauschalen; 1 001 bis 10 000 die zuletzt genannte Gebühr plus 67,90
je weiteres angefangenes Tausend; darüber zusätzlich 49 Euro je darüberliegendes angefangenes Tausend (**Lesart:** die Zuschläge summieren sich,
`gefluegel_zuschlaege_summiert`).
Unter 100 Stück `none`. -/
def gefluegelPauschale (stueck : Nat) : Option Nat :=
  if stueck < 100 then none
  else if stueck ≤ 200 then some 13560
  else if stueck ≤ 1000 then some 18980
  else if stueck ≤ 10000 then some (18980 + (stueck - 1) / 1000 * 6790)
  else some (18980 + 9 * 6790 + (stueck - 9001) / 1000 * 4900)

/-- **Die Lesart zum Geflügel:** Bei 11 001 Stück gibt das Modell 898,90 Euro. Träte oberhalb von 10 000 Stück der Zuschlag von 49 Euro an die
Stelle der Zuschläge von 67,90 Euro, wären es nur 287,80 Euro. -/
theorem gefluegel_zuschlaege_summiert :
    gefluegelPauschale 11001 = some 89890 ∧ 18980 + 2 * 4900 = 28780 := by decide

/-- **§ 46 Abs 1 Z 2 lit b und c mit Z 3:** Die Pauschale mit dem Faktor der Begründung. -/
def massentier (stichtag : Tag) (gefluegel : Bool) (b : Begruendung) (stueck : Nat) : Option Nat :=
  match (if gefluegel then gefluegelPauschale stueck else schweinePauschale stueck) with
  | none => none
  | some g => ab2024 stichtag (g * faktorHalbe b / 2)

example : schweinePauschale 49 = none ∧ schweinePauschale 50 = some 40660 ∧ schweinePauschale 100 = some 40660 ∧ schweinePauschale 101 = some 70470 ∧
    schweinePauschale 250 = some 70470 ∧ schweinePauschale 251 = some 119250 ∧ schweinePauschale 1000 = some 119250 ∧
    schweinePauschale 1001 = some 132810 ∧ schweinePauschale 2000 = some 132810 ∧ schweinePauschale 2001 = some 146370 := by decide

example : gefluegelPauschale 99 = none ∧ gefluegelPauschale 200 = some 13560 ∧ gefluegelPauschale 201 = some 18980 ∧
    gefluegelPauschale 1000 = some 18980 ∧ gefluegelPauschale 1001 = some 25770 ∧ gefluegelPauschale 2000 = some 25770 ∧
    gefluegelPauschale 10000 = some 80090 ∧ gefluegelPauschale 10001 = some 84990 ∧ gefluegelPauschale 11000 = some 84990 ∧
    gefluegelPauschale 11001 = some 89890 := by decide

example : massentier (tagNr 2026 3 1) true .eingehend 100 = some 20340 ∧ massentier (tagNr 2026 3 1) false .einfach 10 = none ∧
    massentier (tagNr 2023 12 31) false .einfach 100 = none ∧ massenJeTier (tagNr 2026 3 1) .besonders 5 = some 22000 := by decide

/-- **Mehr Schweine, Schafe oder Ziegen nie billiger:** Die Pauschale sinkt mit wachsendem Bestand nie (ab 50 Stück).

@key 10002337/p46/abs1/z2/s1 -/
theorem schweine_monoton (a b x y : Nat) (h : a ≤ b) (ha : schweinePauschale a = some x) (hb : schweinePauschale b = some y) : x ≤ y := by
  unfold schweinePauschale at ha hb
  split at ha <;> (try split at ha) <;> (try split at ha) <;> (try split at ha) <;>
    split at hb <;> (try split at hb) <;> (try split at hb) <;> (try split at hb) <;>
    simp at ha hb <;> omega

example : (40660 : Nat) ≤ 132810 := schweine_monoton 60 1500 _ _ (by omega) (by decide) (by decide)

/-- **Mehr Geflügel nie billiger.**

@key 10002337/p46/abs1/z2/litc -/
theorem gefluegel_monoton (a b x y : Nat) (h : a ≤ b) (ha : gefluegelPauschale a = some x) (hb : gefluegelPauschale b = some y) : x ≤ y := by
  unfold gefluegelPauschale at ha hb
  split at ha <;> (try split at ha) <;> (try split at ha) <;> (try split at ha) <;>
    split at hb <;> (try split at hb) <;> (try split at hb) <;> (try split at hb) <;>
    simp at ha hb <;> omega

example : (13560 : Nat) ≤ 84990 := gefluegel_monoton 150 10500 _ _ (by omega) (by decide) (by decide)

/-! ## Z 4: Leichenöffnung -/

/-- Die Tiergruppen der Z 4. -/
inductive Kadaver where
  | gross | mittel | klein | gefluegel
  deriving DecidableEq, Repr

/-- **§ 46 Abs 1 Z 4** lit a bis d, aa bis cc: Beträge ab 2024 in Cent. -/
def oeffnungCent : Kadaver → Begruendung → Nat
  | .gross, .einfach => 13560 | .gross, .eingehend => 18980 | .gross, .besonders => 27120
  | .mittel, .einfach => 6790 | .mittel, .eingehend => 9500 | .mittel, .besonders => 13560
  | .klein, .einfach => 2760 | .klein, .eingehend => 6790 | .klein, .besonders => 10860
  | .gefluegel, .einfach => 2760 | .gefluegel, .eingehend => 4090 | .gefluegel, .besonders => 6790

/-- **Z 4 mit lit dd:** Bei erschwerenden äußeren Umständen das Eineinhalbfache.

@key 10002337/p46/abs1/z4 -/
def leichenoeffnung (stichtag : Tag) (k : Kadaver) (b : Begruendung) (erschwerend : Wertung) : Gebuehr :=
  if stichtag < inkraftBetraege then .nichtErfasst
  else match erschwerend with
    | .ja => .betrag (oeffnungCent k b * 3 / 2)
    | .nein => .betrag (oeffnungCent k b)
    | .offen => .offen

theorem gebag_tariftier_leichenoeffnung_monoton (t : Tag) (k : Kadaver) (b : Begruendung) : Monoton (leichenoeffnung t k b) := by
  apply flach_monoton
  by_cases h : t < inkraftBetraege
  · exact Or.inr (by simp [leichenoeffnung, h])
  · exact Or.inl (by simp [leichenoeffnung, h])

/-- Eine eingehendere Begründung bringt nie weniger. -/
theorem oeffnung_steigt (k : Kadaver) : oeffnungCent k .einfach < oeffnungCent k .eingehend ∧ oeffnungCent k .eingehend < oeffnungCent k .besonders := by
  cases k <;> decide

example : leichenoeffnung (tagNr 2026 3 1) .gross .einfach .nein = .betrag 13560 ∧
    leichenoeffnung (tagNr 2026 3 1) .gross .einfach .ja = .betrag 20340 ∧
    leichenoeffnung (tagNr 2026 3 1) .klein .besonders .offen = .offen ∧
    leichenoeffnung (tagNr 2023 12 31) .gefluegel .einfach .nein = .nichtErfasst := by decide

/-! ## Z 5 bis 13: übrige Posten -/

/-- Die übrigen Posten der Tierärzte. -/
inductive Posten where
  | besichtigung | harn | histologie | histochemie
  | blutfleckUhlenhut | blutfleckOuchterlony | blutfleckSonst | blutentnahme | blutgruppe | serumgruppe | enzym
  | bakterienKultur | serumagglutination | bakterienSonst | virologie | virologiePassagen
  | lebensmittelSensorisch | lebensmittelQualitativ | lebensmittelHistologisch | lebensmittelKeimzahl | lebensmittelKeimgruppe
  | lebensmittelEiweiss | lebensmittelSerologie | lebensmittelBiochemisch | lebensmittelHemmstoffe | lebensmittelHormone
  deriving DecidableEq, Repr

namespace Posten

/-- Der Betrag nach der Verordnung von 2007 in Cent. -/
def grund : Posten → Nat
  | besichtigung => 1430 | harn => 1670 | histologie => 2090 | histochemie => 4680
  | blutfleckUhlenhut => 2690 | blutfleckOuchterlony => 4130 | blutfleckSonst => 1450 | blutentnahme => 1450
  | blutgruppe => 1450 | serumgruppe => 2500 | enzym => 2500
  | bakterienKultur => 2500 | serumagglutination => 660 | bakterienSonst => 1260 | virologie => 5170 | virologiePassagen => 10310
  | lebensmittelSensorisch => 1430 | lebensmittelQualitativ => 660 | lebensmittelHistologisch => 8220 | lebensmittelKeimzahl => 960
  | lebensmittelKeimgruppe => 1430 | lebensmittelEiweiss => 1430 | lebensmittelSerologie => 1430 | lebensmittelBiochemisch => 1430
  | lebensmittelHemmstoffe => 960 | lebensmittelHormone => 4680

/-- Der Betrag ab 1. 1. 2024 in Cent. -/
def cent : Posten → Nat
  | besichtigung => 2070 | harn => 2420 | histologie => 3030 | histochemie => 6790
  | blutfleckUhlenhut => 3900 | blutfleckOuchterlony => 5990 | blutfleckSonst => 2100 | blutentnahme => 2100
  | blutgruppe => 2100 | serumgruppe => 3630 | enzym => 3630
  | bakterienKultur => 3630 | serumagglutination => 960 | bakterienSonst => 1830 | virologie => 7500 | virologiePassagen => 14950
  | lebensmittelSensorisch => 2070 | lebensmittelQualitativ => 960 | lebensmittelHistologisch => 11920 | lebensmittelKeimzahl => 1390
  | lebensmittelKeimgruppe => 2070 | lebensmittelEiweiss => 2070 | lebensmittelSerologie => 2070 | lebensmittelBiochemisch => 2070
  | lebensmittelHemmstoffe => 1390 | lebensmittelHormone => 6790

theorem gebag_tariftier_cent_eq (p : Posten) : p.cent = mitZuschlag p.grund := by cases p <;> decide

end Posten

/-- **§ 46 Abs 1 Z 5 bis 11 und 13 mit Abs 2:** je Untersuchung, Organ und Färbung oder Schnittpräparat.

@key 10002337/p46/abs1/z7
@key 10002337/p46/abs1/z9
@key 10002337/p46/abs1/z10
@key 10002337/p46/abs1/z13
@key 10002337/p46/abs2/satz1 -/
def posten (stichtag : Tag) (p : Posten) (anzahl : Nat) : Option Nat := ab2024 stichtag (anzahl * p.cent)

/-! ## Z 12: Röntgen -/

/-- **§ 46 Abs 1 Z 12:** je Aufnahme (Großtier 73,50, sonst 43,90), Durchleuchtung 27,60, mit Kontrastmittel das Eineinhalbfache.

@key 10002337/p46/abs1/z12 -/
def roentgen (stichtag : Tag) (grosstier : Bool) (aufnahmen durchleuchtungen : Nat) (kontrastmittel : Bool) : Option Nat :=
  let basis := aufnahmen * (if grosstier then 7350 else 4390) + durchleuchtungen * 2760
  ab2024 stichtag (if kontrastmittel then basis * 3 / 2 else basis)

example : posten (tagNr 2026 3 1) .blutentnahme 3 = some 6300 ∧ posten (tagNr 2023 12 31) .harn 1 = none ∧
    roentgen (tagNr 2026 3 1) true 2 0 false = some 14700 ∧ roentgen (tagNr 2026 3 1) false 1 1 true = some 10725 := by decide

/-- **Die Beträge der Massentieruntersuchung** sind wie die übrigen die Werte von 2007 mit 45 vH Zuschlag.

@key 10002337/p46/abs1/satz1 -/
theorem massentier_verordnung : mitZuschlag 28040 = 40660 ∧ mitZuschlag 48600 = 70470 ∧ mitZuschlag 82240 = 119250 ∧
    mitZuschlag 9350 = 13560 ∧ mitZuschlag 13090 = 18980 ∧ mitZuschlag 4680 = 6790 ∧ mitZuschlag 3380 = 4900 ∧ mitZuschlag 1520 = 2200 := by
  decide

end AustrianLawLean.GebAG.TarifTier
