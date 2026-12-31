import AustrianLawLean.GebAG.TarifUntersuchung

/-!
# Tarif für die Schätzung von Häusern und Baugründen (§ 51 GebAG)

Fassung: RIS, Gebührenanspruchsgesetz (Gesetzesnummer `10002337`), geltende Fassung am 31. Dezember 2026, § 51 (`NOR40053610`), seit 1. 7.
2004. Beträge ab 1. 1. 2024: Verordnung BGBl. II Nr. 430/2023 (`NOR40259332`, `NOR40259333`), als Anmerkungen des RIS beim Gesetzestext.

Zitate:
* **§ 51 Abs 2 GebAG:** „Für die Schätzung von Hausanteilen oder Baugrundanteilen, die im Verhältnis zum Ganzen bestimmt sind (§ 10 GBG 1955),
  ist die Gebühr nach deren Schätzwert mit einem Zuschlag von 50 vH zu bemessen. Werden mehrere Anteile eines Hauses oder Baugrundes geschätzt,
  so darf die Gebühr für Mühewaltung nicht höher sein, als sie es bei der Schätzung der gesamten Liegenschaft wäre.“
* **§ 51 Abs 3 GebAG:** „Für die Schätzung einer im Wohnungseigentum stehenden Wohnung oder eines solchen Geschäftsraums ist die Gebühr nach
  deren oder dessen Schätzwert mit einem Zuschlag von 50 v. H. zu bemessen. Werden mehrere im Wohnungseigentum stehende Wohnungen oder
  Geschäftsräume einer Liegenschaft geschätzt, so darf die Gebühr für Mühewaltung nicht höher sein, als sie es bei der Schätzung der gesamten
  Liegenschaft wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

`stichtag` ist in diesem Modul der Tag, an dem die Tätigkeit begonnen wurde.

Gelesen: §§ 69 und 69a GebAG, § 2 der Verordnung BGBl. II Nr. 430/2023. Beträge nur für Tätigkeiten ab dem 1. 1. 2024 (`none` davor). Die
Wertstufen (36 340 Euro usw.) sind nicht Gegenstand des Zuschlags: Die Anmerkungen des RIS nennen nur die Gebührenbeträge (**Lesart**).

## Rechtsprechung

Abgefragt am 31. 12. 2026 (`ris.py judikatur "GebAG §51"`: Justiz sechs Rechtssätze, VwGH zwei zur Wiener Stadterneuerung).

* RS0059203 (OGH 1Ob20/92, 20. 5. 1992, `ECLI:AT:OGH0002:1992:RS0059203`): Im Enteignungsentschädigungsverfahren fällt nur die Schätzung des Werts unter
  den Tarif (dass das auch sonst gilt, ist eine **Analogie**); bei Restwertminderungen oder Folgeschäden ist die Mühewaltung »nach § 34 Abs 2 GebAG« zu entlohnen.
* RI0000013 (OLG Innsbruck 1R316/94): Wert mit und ohne Bestandrecht bringt keine zweite Gebühr.
* RS0059458 (OGH 1Ob20/92): Als Mischgebiet gewidmete Bauflächen sind Baugründe, wenn es sich nicht um Zonen mit Gebäuden und Anlagen
  für land- oder forstwirtschaftliche Flächen handelt (zum Vorarlberger Raumplanungsgesetz).

## Befunde

* Die Kappung auf die Gebühr für die ganze Liegenschaft gilt nur für mehrere Anteile. Ein einzelner Anteil kann mehr kosten als die ganze
  Liegenschaft (`ein_anteil_teurer_als_ganzes`); ob die Gerichte das so lesen, ist nicht belegt.

## Nicht modelliert

* Die Ermittlung des Werts, die Wahl des Tarifs bei gemischten Gutachten (RS0059203, Eingabe `nurSchaetzung`), § 141 EO und die Gebühren vor
  2024.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 51 GebAG: Schätzung von Häusern und Baugründen, Anteile und Wohnungen | `haus_monoton`, `baugrund_monoton`, `mehrere_anteile_gedeckelt`, `ein_anteil_teurer_als_ganzes`

namespace AustrianLawLean.GebAG.TarifSchaetzung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.GebAG.Sachverstaendige (inkraftBetraege)
open AustrianLawLean.GebAG.TarifUntersuchung (ab2024 mitZuschlag)

/-- Anzahl der angefangenen Stufen von `je` über `ab`. -/
def angefangene (wert ab je : Nat) : Nat := (wert - ab + je - 1) / je

/-- **§ 51 Abs 1 Z 1:** Hausschätzung nach dem Wert samt Grund (in Cent): bis 36 340 Euro 602,30, bis 72 670 Euro 1 056,90, darüber je
angefangene weitere 36 340 Euro um 176,50 mehr.

@key 10002337/p51/abs1/z1 -/
def hausCent (wert : Nat) : Nat :=
  if wert ≤ 3634000 then 60230
  else if wert ≤ 7267000 then 105690
  else 105690 + angefangene wert 7267000 3634000 * 17650

/-- **§ 51 Abs 1 Z 2:** Baugrundschätzung: bis 5 090 Euro 162,30, bis 7 270 Euro 211,80, darüber je angefangene weitere 3 630 Euro um 32,90
mehr.

@key 10002337/p51/abs1/z2 -/
def baugrundCent (wert : Nat) : Nat :=
  if wert ≤ 509000 then 16230
  else if wert ≤ 727000 then 21180
  else 21180 + angefangene wert 727000 363000 * 3290

theorem angefangene_monoton (a b ab je : Nat) (h : a ≤ b) : angefangene a ab je ≤ angefangene b ab je :=
  Nat.div_le_div_right (by omega)

/-- **Höherer Wert, nie niedrigere Gebühr** (Haus). -/
theorem haus_monoton (a b : Nat) (h : a ≤ b) : hausCent a ≤ hausCent b := by
  have := angefangene_monoton a b 7267000 3634000 h
  unfold hausCent
  repeat' split
  all_goals omega

/-- **Höherer Wert, nie niedrigere Gebühr** (Baugrund). -/
theorem baugrund_monoton (a b : Nat) (h : a ≤ b) : baugrundCent a ≤ baugrundCent b := by
  have := angefangene_monoton a b 727000 363000 h
  unfold baugrundCent
  repeat' split
  all_goals omega

example : hausCent 3634000 ≤ hausCent 20000000 := haus_monoton _ _ (by decide)
example : baugrundCent 509000 ≤ baugrundCent 1000000 := baugrund_monoton _ _ (by decide)

example : hausCent 3634000 = 60230 ∧ hausCent 3634001 = 105690 ∧ hausCent 7267000 = 105690 ∧ hausCent 7267001 = 123340 ∧
    hausCent 10901000 = 123340 ∧ hausCent 10901001 = 140990 := by decide

example : baugrundCent 509000 = 16230 ∧ baugrundCent 509001 = 21180 ∧ baugrundCent 727000 = 21180 ∧ baugrundCent 727001 = 24470 ∧
    baugrundCent 1090000 = 24470 ∧ baugrundCent 1090001 = 27760 := by decide

/-- **Die Beträge sind die Werte von 2007 mit 45 vH Zuschlag.** -/
theorem verordnung : mitZuschlag 41540 = 60230 ∧ mitZuschlag 72890 = 105690 ∧ mitZuschlag 12170 = 17650 ∧ mitZuschlag 11190 = 16230 ∧
    mitZuschlag 14610 = 21180 ∧ mitZuschlag 2270 = 3290 := by decide

/-! ## Die Gebühr mit Anteilen -/

/-- Was geschätzt wird. -/
inductive Art where
  | haus | baugrund
  deriving DecidableEq, Repr

def tabelle : Art → Nat → Nat
  | .haus => hausCent
  | .baugrund => baugrundCent

/-- **§ 51 Abs 1:** Ganze Liegenschaft. `nurSchaetzung`: Nur dann gilt der Tarif (RS0059203); sonst `none`.

@key 10002337/p51/abs1/satz1 -/
def ganz (stichtag : Tag) (art : Art) (nurSchaetzung : Bool) (wert : Nat) : Option Nat :=
  if !nurSchaetzung then none else ab2024 stichtag (tabelle art wert)

/-- Zuschlag von 50 vH auf die Gebühr nach dem Anteilswert. -/
def anteilCent (art : Art) (wert : Nat) : Nat := tabelle art wert * 3 / 2

/-- **§ 51 Abs 2 und 3:** Anteile (bei Wohnungseigentum die Wohnungen, **Lesart:** nach der Haustabelle) mit ihren Schätzwerten: je Anteil die
Gebühr nach dessen Wert und 50 vH; bei mehreren nie mehr als die Gebühr für die ganze Liegenschaft. `none` ohne Anteil.

@key 10002337/p51/abs2
@key 10002337/p51/abs3 -/
def anteile (stichtag : Tag) (art : Art) (nurSchaetzung : Bool) (werte : List Nat) (ganzerWert : Nat) : Option Nat :=
  if !nurSchaetzung then none
  else match werte with
    | [] => none
    | [w] => ab2024 stichtag (anteilCent art w)
    | w :: x :: r => ab2024 stichtag (min (((w :: x :: r).map (anteilCent art)).sum) (tabelle art ganzerWert))

/-- **Mehrere Anteile** kosten nie mehr als die ganze Liegenschaft. -/
theorem mehrere_anteile_gedeckelt (t : Tag) (art : Art) (w x : Nat) (r : List Nat) (v g : Nat)
    (h : anteile t art true (w :: x :: r) v = some g) : g ≤ tabelle art v := by
  simp only [anteile, ab2024] at h
  simp at h
  obtain ⟨-, rfl⟩ := h
  exact Nat.min_le_right _ _

example : (105690 : Nat) ≤ tabelle .haus 5000000 :=
  mehrere_anteile_gedeckelt (tagNr 2026 3 1) .haus 4000000 4000000 [] 5000000 105690 (by decide)

/-- **Ein einzelner Anteil** ist nicht gedeckelt: Bei einem Haus von 72 000 Euro kostet die Schätzung eines Anteils im Wert von 60 000 Euro
mehr als die des ganzen Hauses. -/
theorem ein_anteil_teurer_als_ganzes :
    anteile (tagNr 2026 3 1) .haus true [6000000] 7200000 = some 158535 ∧ ganz (tagNr 2026 3 1) .haus true 7200000 = some 105690 := by decide

example : anteile (tagNr 2026 3 1) .haus true [] 100 = none ∧ anteile (tagNr 2026 3 1) .haus false [100] 100 = none ∧
    ganz (tagNr 2026 3 1) .haus false 100 = none ∧ anteile (tagNr 2023 12 31) .haus true [100] 100 = none ∧
    anteile (tagNr 2026 3 1) .baugrund true [400000, 400000] 800000 = some 24470 := by decide

end AustrianLawLean.GebAG.TarifSchaetzung
