import AustrianLawLean.Lehrplaene.Schema

/-!
# Lehrplan der Polytechnischen Schule: Geltung und Inkrafttreten (Art. I §§ 1 bis 4)

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (CC BY 4.0). Lehrplan der Polytechnischen Schule und Lehrplan für das
Berufsvorbereitungsjahr (Verordnung, Gesetzesnummer `10010046`): Art. 1 (`NOR12126812`), Art. 1 § 1 (`NOR12126813`), Art. 1 § 2
(`NOR12126814`), Art. 1 § 3 (`NOR40271473`), Art. 1 § 4 (`NOR12126816`), Art. 2 (`NOR12126817`).

Zitate:
* **Art. 1 § 1:** „Für die Polytechnische Schule wird der in der Anlage enthaltene Lehrplan (mit Ausnahme der Lehrpläne für den
  Religionsunterricht) erlassen.“
* **Art. 1 § 3 Abs 1:** „Diese Verordnung sowie die Anlage zu dieser Verordnung treten mit 1. September 1997 in Kraft.“
* **Art. 1 § 3 Abs 8 Z 2:** „der Titel sowie die Anlage 2/BVJ treten mit 1. September 2025 in Kraft.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

Keine bekannt.

## Befunde

* Der Lehrplan gilt seit 1. September 1997; das Berufsvorbereitungsjahr hat seit 1. September 2025 eine eigene Anlage
  (`pts_stand`).

## Annahmen

* Schuljahr mit Beginnjahr, Beginn am 1. September.

## Nicht modelliert

* Die Anlagen (Lehrstoff, Stundentafel) und die Religionslehrpläne; spätere Novellen der Anlage 1/PTS sind nur als Daten gelistet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 4 Art. 1 Lehrplan der Polytechnischen Schule | `pts_stand`

namespace AustrianLawLean.Lehrplaene.PolytechnischeSchule

open AustrianLawLean.Lehrplaene

/-- Art. 1 § 1 und § 3 Abs 1: Der Lehrplan der Polytechnischen Schule gilt ab dem Schuljahr 1997/98.
    @key 10010046/art1p1
    @key 10010046/art1p3/abs1 -/
def gilt (schuljahr : Nat) : Bool := 1997 ≤ schuljahr

/-- § 3 Abs 8 Z 2 und Abs 9: Anlage 2 für das Berufsvorbereitungsjahr und die Anlage 1/PTS in der Fassung BGBl. II Nr. 178/2025 gelten ab
    1. September 2025.
    @key 10010046/art1p3/abs8
    @key 10010046/art1p3/abs9 -/
def fassung2025 : Anlaufen := fun s => if s = 9 then some 2025 else none

/-- § 4: Der Lehrplan des Polytechnischen Lehrganges (BGBl. Nr. 301/1981) trat mit Ablauf des 31. August 1997 außer Kraft.
    @key 10010046/art1p4 -/
def polytechnischerLehrgangGilt (schuljahr : Nat) : Bool := schuljahr ≤ 1996

/-- @nicht-modelliert 10010046/art1/t1: Verordnungsgrundlage (Ermächtigung aus dem SchOG), keine Regel für die Schule.
    @nicht-modelliert 10010046/art1p2: Sprachregel zu personenbezogenen Bezeichnungen.
    @nicht-modelliert 10010046/art1p3/abs2-7: Inkrafttreten früherer Fassungen der Anlage (2000 bis 2020).
    @nicht-modelliert 10010046/art2: Bekanntmachung der Religionslehrpläne; keine eigene Regel. -/
theorem pts_stand :
    gilt 1997 = true ∧ gilt 1996 = false ∧ fassung fassung2025 9 2025 = .neu ∧ fassung fassung2025 9 2024 = .bisher ∧
    fassung fassung2025 8 2030 = .nichtErfasst ∧ polytechnischerLehrgangGilt 1996 = true ∧ polytechnischerLehrgangGilt 1997 = false := by
  decide

end AustrianLawLean.Lehrplaene.PolytechnischeSchule
