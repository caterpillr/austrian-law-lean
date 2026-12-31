import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.StKAG.Kostenbeitrag

/-!
# Spitalsbeitrag in der Steiermark für die Übersicht der Beträge (§ 74 StKAG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Kostenbeitrag im Spital in der Steiermark (§ 74 StKAG) | `zeileSpitalStmk`

namespace AustrianLawLean.Betraege.StKAG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.StKAG.Kostenbeitrag

/-- § 74 StKAG: der kundgemachte Betrag je Tag in Cent. -/
def spitalStmk : Jahr → List Nat
  | .j2026 => (satzCent 2026).toList
  | .j2027 => (satzCent 2027).toList

theorem zeileSpitalStmk : spitalStmk .j2026 = [1030] ∧ spitalStmk .j2027 = [1070] := by decide

end AustrianLawLean.Betraege.StKAG
