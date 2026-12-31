import AustrianLawLean.Lehrplaene.Schema

/-!
# Lehrpläne der Mittelschulen: Geltung und Anlaufen (Art. 1 §§ 1 und 2, Art. 2)

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (CC BY 4.0). Lehrpläne der Mittelschulen (Verordnung, Gesetzesnummer `20007850`):
Art. 1 § 1 (`NOR40263953`), Art. 1 § 2 (`NOR40271470`), Art. 2 (`NOR40140153`).

Zitate:
* **Art. 1 § 1:** „Für die einzelnen Formen der Mittelschulen werden folgende Lehrpläne (mit Ausnahme der Lehrpläne für den
  Religionsunterricht) erlassen“
* **Art. 1 § 2 Abs 9:** „Art. 1 § 1 Z 2 bis 7 sowie die Anlagen 1, 2, 3, 4, 5, 6 und 7 in der Fassung der Verordnung BGBl. II Nr. 1/2023
  treten hinsichtlich der 1. Klasse mit 1. September 2023, hinsichtlich der 2. Klasse mit 1. September 2024 und hinsichtlich der weiteren
  Klassen jeweils mit 1. September der Folgejahre klassenweise aufsteigend in Kraft.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

Keine bekannt.

## Befunde

* Die 2023 erlassene Fassung läuft seit 2026/27 in allen vier Klassen (`mittelschule_2026_alle`); 2025/26 noch nicht in der 4.

## Annahmen

* Klasse 1 ist die 5. Schulstufe; das Schuljahr beginnt am 1. September.

## Nicht modelliert

* Die Anlagen (Lehrstoff, Stundentafel), die Religionslehrpläne und spätere Änderungen einzelner Teile.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 Art. 1 Lehrpläne der Mittelschulen | `mittelschule_2026_alle`, `mittelschule_formen`

namespace AustrianLawLean.Lehrplaene.Mittelschule

open AustrianLawLean.Lehrplaene

/-- Die Formen der Mittelschule, für die Art. 1 § 1 einen Lehrplan erlässt.
    @key 20007850/art1p1 -/
inductive Form where
  | allgemein | musik | sport | ski | slowenisch | slowenischMusik | slowenischSport | kroatisch | kroatischMusik | ungarisch
  | englisch
  deriving DecidableEq, Repr

/-- Die Anlage zur Form (Ziffern wie im Text, `5a` als 5 mit Zusatz). -/
def anlage : Form → String
  | .allgemein => "1" | .musik => "2" | .sport => "3" | .ski => "4" | .slowenisch => "5" | .slowenischMusik => "5a"
  | .slowenischSport => "5b" | .kroatisch => "6" | .kroatischMusik => "6a" | .ungarisch => "7" | .englisch => "8"

/-- Die Fassung BGBl. II Nr. 1/2023 (Anlagen 1 bis 7): 1. Klasse ab 2023, 2. ab 2024, dann aufsteigend.
    @key 20007850/art1p2/abs9 -/
def fassung2023 : Anlaufen := fun k => if 1 ≤ k ∧ k ≤ 4 then some (2022 + k) else none

/-- § 2 Abs 1: Die Verordnung gilt seit 1. September 2012 (Hauptschulklassen, die als Mittelschule geführt werden, aufsteigend).
    @key 20007850/art1p2/abs1 -/
def gilt2012 (schuljahr : Nat) : Bool := 2012 ≤ schuljahr

/-- @nicht-modelliert 20007850/art1p2/abs2-8, 20007850/art1p2/abs10-13: Inkrafttreten früherer und späterer Novellen einzelner Teile der
    Anlagen (Lehrstoff) und der 2026 außer Kraft getretene § 3.
    @nicht-modelliert 20007850/art2: Bekanntmachung der Religionslehrpläne; keine eigene Regel. -/
theorem mittelschule_2026_alle :
    (∀ k < 5, 1 ≤ k → fassung fassung2023 k 2026 = .neu) ∧ fassung fassung2023 4 2025 = .bisher ∧
    fassung fassung2023 1 2023 = .neu ∧ fassung fassung2023 1 2022 = .bisher ∧ fassung fassung2023 5 2030 = .nichtErfasst := by
  decide

example : fassung fassung2023 0 2030 = .nichtErfasst := by decide

/-- Elf Formen mit eigener Anlage, und die Geltung seit 2012. -/
theorem mittelschule_formen :
    anlage .allgemein = "1" ∧ anlage .musik = "2" ∧ anlage .sport = "3" ∧ anlage .ski = "4" ∧ anlage .slowenisch = "5" ∧
    anlage .slowenischMusik = "5a" ∧ anlage .slowenischSport = "5b" ∧ anlage .kroatisch = "6" ∧ anlage .kroatischMusik = "6a" ∧
    anlage .ungarisch = "7" ∧ anlage .englisch = "8" ∧ gilt2012 2012 = true ∧ gilt2012 2011 = false := by decide

end AustrianLawLean.Lehrplaene.Mittelschule
