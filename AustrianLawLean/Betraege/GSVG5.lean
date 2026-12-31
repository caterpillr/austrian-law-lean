import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.GSVG.PvZeiten

/-!
# Übersicht „Beträge“: GSVG, Paket 5

Zeile der Seite `site/beitraege/betraege/GSVG-5.md`. Der Aufruf ist `GSVG.PvZeiten.nachkaufBeitrag`.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.GSVG5

open AustrianLawLean.Betraege.Uebersicht (Jahr)

private def jahr : Jahr → Nat
  | .j2026 => 2026
  | .j2027 => 2027

/-- Beitrag je nachgekauftem Schul- oder Studienmonat vor dem 40. Geburtstag in Cent (§ 116 Abs 9 GSVG). -/
def nachkaufMonatGsvg (j : Jahr) : List Nat :=
  [((GSVG.PvZeiten.nachkaufBeitrag (jahr j) false none).map (·.floor.toNat)).getD 0]

unseal Rat.mul Rat.inv Nat.gcd in
theorem zeileNachkaufMonatGsvg : nachkaufMonatGsvg .j2026 = [158004] ∧ nachkaufMonatGsvg .j2027 = [168948] := by decide

end AustrianLawLean.Betraege.GSVG5
