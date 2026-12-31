import AustrianLawLean.GebAG.TarifUntersuchung

/-!
# Tarife der Sachverständigen für das Kraftfahrwesen (§ 48 GebAG)

Fassung: RIS, Gebührenanspruchsgesetz (Gesetzesnummer `10002337`), geltende Fassung am 31. Dezember 2026, § 48 (`NOR40021687`), seit 1. 1.
2002). Beträge ab 1. 1. 2024: Verordnung BGBl. II Nr. 430/2023 (`NOR40259332`, `NOR40259333`), als Anmerkungen des RIS beim Gesetzestext.

Zitate:
* **§ 48 Z 2 GebAG:** „über das Ausmaß und die Höhe eines Schadens an einem unter der Z 1 genannten Fahrzeug, Bestandteil oder Zubehör die
  dort genannte Gebühr mit einem Zuschlag von 8,20 Euro“ (ab 2024 13,90 Euro)
* **§ 48 lit d GebAG:** „bei besonders schwieriger Darstellung der technischen Ursachen oder des Unfallhergangs oder bei besonders eingehender,
  sich mit widersprüchlichen Ergebnissen von Befundaufnahmen ausführlich auseinandersetzender oder besonders ausführlicher und
  außergewöhnliche Kenntnisse auf dem Fachgebiet des Sachverständigen voraussetzender Begründung des Gutachtens, so bei einer besonderen
  Berechnung der Geschwindigkeit aus der Art und Stärke des Schadens, das Doppelte der in den Buchstaben a bis c festgesetzten Gebühren“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

`stichtag` ist in diesem Modul der Tag, an dem die Tätigkeit begonnen wurde.

Gelesen: §§ 69 und 69a GebAG, § 2 der Verordnung BGBl. II Nr. 430/2023. Beträge nur für Tätigkeiten ab dem 1. 1. 2024 (`none` davor).
Die Wertstufen (bis 730 Euro usw.) sind nicht Gegenstand des Zuschlags: Die Anmerkungen des RIS nennen nur die Gebührenbeträge (**Lesart**).

## Rechtsprechung

Abgefragt am 31. 12. 2026 (`ris.py judikatur "GebAG §48"`: Justiz kein Rechtssatz, VwGH einer, 92/15/0098 vom 23. 6. 1993,
`ECLI:AT:VWGH:1993:1992150098.X06`, zur Einordnung der Tätigkeit nach dem EStG; er legt Z 5 lit d nicht aus).

## Befunde

* Die Wertstufen der Z 3 sind Sprünge: Ein Cent mehr Wert kann rund 40 bis 80 Euro mehr Gebühr bedeuten (`wert_sprung`).

## Nicht modelliert

* Die Wahl der Position und die nächstähnliche Leistung (`AustrianLawLean.GebAG.TarifUntersuchung.nichtAngefuehrt`); Gebühren vor 2024.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 48 GebAG: Kfz-Sachverständige: Zustand, Schaden, Wert, Unfallhergang | `wert_sprung`, `unfall_doppelt`

namespace AustrianLawLean.GebAG.TarifKfz

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GebAG.Sachverstaendige (inkraftBetraege)
open AustrianLawLean.GebAG.TarifUntersuchung (ab2024 mitZuschlag Gebuehr flach_monoton)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton)

/-! ## Z 1 und 2: Zustand und Schaden -/

/-- Die Gegenstände der Z 1 (lit a bis g). -/
inductive Fahrzeug where
  | kraftrad | pkw | lkw | omnibus | anhaenger | besondererArt | bestandteil
  deriving DecidableEq, Repr

namespace Fahrzeug

/-- Der Betrag nach der Verordnung von 2007 in Cent. -/
def grund : Fahrzeug → Nat
  | kraftrad => 2820 | pkw => 4680 | lkw => 7490 | omnibus => 10310 | anhaenger => 4680 | besondererArt => 11230 | bestandteil => 1900

/-- Gebühr ab 1. 1. 2024 über den Zustand oder die Sicherheit in Cent (Z 1). -/
def cent : Fahrzeug → Nat
  | kraftrad => 4090 | pkw => 6790 | lkw => 10860 | omnibus => 14950 | anhaenger => 6790 | besondererArt => 16280 | bestandteil => 2760

theorem gebag_tarifkfz_cent_eq (p : Fahrzeug) : p.cent = mitZuschlag p.grund := by cases p <;> decide

end Fahrzeug

/-- **§ 48 Z 1:** Allgemeinzustand, Betriebs- oder Verkehrssicherheit.

@key 10002337/p48/t1/satz1
@key 10002337/p48/z1 -/
def zustand (stichtag : Tag) (f : Fahrzeug) : Option Nat := ab2024 stichtag f.cent

/-- **§ 48 Z 2:** Ausmaß und Höhe eines Schadens: die Gebühr der Z 1 und 13,90 Euro Zuschlag.

@key 10002337/p48/z1 -/
def schaden (stichtag : Tag) (f : Fahrzeug) : Option Nat := ab2024 stichtag (f.cent + 1390)

example : zustand (tagNr 2026 3 1) .pkw = some 6790 ∧ schaden (tagNr 2026 3 1) .pkw = some 8180 ∧ schaden (tagNr 2023 12 31) .pkw = none := by decide

/-! ## Z 3 und 4: Wert und Wertminderung -/

/-- **§ 48 Z 3:** Gebühr nach dem Wert (in Cent), Wertstufen wie im Gesetz („bis“ einschließlich).

@key 10002337/p48/z3 -/
def wertCent (wert : Nat) : Nat :=
  if wert ≤ 73000 then 8150
  else if wert ≤ 363000 then 12190
  else if wert ≤ 727000 then 16280
  else if wert ≤ 2180000 then 20340
  else if wert ≤ 3634000 then 24420
  else if wert ≤ 7267000 then 32540
  else 40660

/-- **§ 48 Z 3:** Wert eines Fahrzeugs, Bestandteils oder Zubehörs, Kosten oder Beschaffenheit einer Instandsetzung. -/
def wertGutachten (stichtag : Tag) (wert : Nat) : Option Nat := ab2024 stichtag (wertCent wert)

/-- **§ 48 Z 4:** Wertminderung: 67,90 Euro. -/
def wertminderung (stichtag : Tag) : Option Nat := ab2024 stichtag 6790

/-- **Mehr Wert, nie weniger Gebühr.** -/
theorem wert_monoton (a b : Nat) (h : a ≤ b) : wertCent a ≤ wertCent b := by
  unfold wertCent
  repeat' split
  all_goals omega

/-- **Ein Cent mehr Wert:** an der ersten Grenze 40,40 Euro, an der vorletzten 81,20 Euro mehr. -/
theorem wert_sprung : wertCent 73001 = wertCent 73000 + 4040 ∧ wertCent 3634001 = wertCent 3634000 + 8120 := by decide

example : wertCent 500000 ≤ wertCent 4000000 := wert_monoton _ _ (by decide)

example : wertCent 73000 = 8150 ∧ wertCent 73001 = 12190 ∧ wertCent 363000 = 12190 ∧ wertCent 363001 = 16280 ∧ wertCent 727000 = 16280 ∧
    wertCent 727001 = 20340 ∧ wertCent 2180000 = 20340 ∧ wertCent 2180001 = 24420 ∧ wertCent 3634000 = 24420 ∧ wertCent 3634001 = 32540 ∧
    wertCent 7267000 = 32540 ∧ wertCent 7267001 = 40660 ∧ wertminderung (tagNr 2026 3 1) = some 6790 := by decide

/-! ## Z 5: Unfall -/

/-- **§ 48 Z 5:** Ursachen und Hergang eines Verkehrsunfalls nach der Zahl der Beteiligten (1, 2, drei oder mehr), bei besonderer Schwierigkeit
das Doppelte. `keinPosten` ohne Beteiligten.

@key 10002337/p48/z5
@key 10002337/p48/litd -/
def unfall (stichtag : Tag) (beteiligte : Nat) (besondersSchwierig : Wertung) : Gebuehr :=
  if stichtag < inkraftBetraege then .nichtErfasst
  else if beteiligte = 0 then .keinPosten
  else
    let g := if beteiligte = 1 then 6790 else if beteiligte = 2 then 13560 else 16280
    match besondersSchwierig with
    | .ja => .betrag (2 * g)
    | .nein => .betrag g
    | .offen => .offen

theorem unfall_monoton (t : Tag) (n : Nat) : Monoton (unfall t n) := by
  apply flach_monoton
  by_cases h : t < inkraftBetraege
  · exact Or.inr (by simp [unfall, h])
  by_cases h2 : n = 0
  · exact Or.inr (by simp [unfall, h, h2])
  · exact Or.inl (by simp [unfall, h, h2])

/-- **Besonders schwierig:** genau das Doppelte. -/
theorem unfall_doppelt (t : Tag) (n : Nat) : unfall t n .ja = (unfall t n .nein).map (2 * ·) := by
  by_cases h : n = 0 <;> by_cases h2 : t < inkraftBetraege <;> simp [unfall, Gebuehr.map, h, h2]

example : unfall (tagNr 2026 3 1) 1 .nein = .betrag 6790 ∧ unfall (tagNr 2026 3 1) 2 .nein = .betrag 13560 ∧
    unfall (tagNr 2026 3 1) 3 .nein = .betrag 16280 ∧ unfall (tagNr 2026 3 1) 7 .nein = .betrag 16280 ∧
    unfall (tagNr 2026 3 1) 2 .ja = .betrag 27120 ∧ unfall (tagNr 2026 3 1) 2 .offen = .offen ∧
    unfall (tagNr 2026 3 1) 0 .offen = .keinPosten ∧ unfall (tagNr 2023 12 31) 2 .nein = .nichtErfasst := by decide

end AustrianLawLean.GebAG.TarifKfz
