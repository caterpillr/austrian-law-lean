import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BSVG.PvZeiten

/-!
# Übersicht „Beträge“: BSVG, Paket 5

Zeile der Seite `site/beitraege/betraege/BSVG-5.md`. Der Aufruf ist `BSVG.PvZeiten.nachkaufBeitrag`.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Betraege.BSVG5

open AustrianLawLean.Betraege.Uebersicht (Jahr)

private def jahr : Jahr → Nat
  | .j2026 => 2026
  | .j2027 => 2027

/-- Beitrag je nachgekauftem Schul- oder Studienmonat vor dem 40. Geburtstag in Cent (§ 107 Abs 9 BSVG). -/
def nachkaufMonatBsvg (j : Jahr) : List Nat :=
  [((BSVG.PvZeiten.nachkaufBeitrag (jahr j) false none).map (·.floor.toNat)).getD 0]

unseal Rat.mul Rat.inv Nat.gcd in
theorem zeileNachkaufMonatBsvg : nachkaufMonatBsvg .j2026 = [158004] ∧ nachkaufMonatBsvg .j2027 = [168948] := by decide

end AustrianLawLean.Betraege.BSVG5
