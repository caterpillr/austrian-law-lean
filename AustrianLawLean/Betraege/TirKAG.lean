import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.TirKAG.Kostenbeitrag

/-!
# Spitalsbeitrag in Tirol für die Übersicht der Beträge (§ 41a Tir KAG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Kostenbeitrag im Spital in Tirol (§ 41a Tir KAG) | `zeileSpitalTirol`

namespace AustrianLawLean.Betraege.TirKAG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.TirKAG.Kostenbeitrag

/-- § 41a Tir KAG: der kundgemachte Betrag je Tag in Cent. -/
def spitalTirol : Jahr → List Nat
  | .j2026 => (satzCent 2026).toList
  | .j2027 => (satzCent 2027).toList

theorem zeileSpitalTirol : spitalTirol .j2026 = [1342] ∧ spitalTirol .j2027 = [1390] := by decide

end AustrianLawLean.Betraege.TirKAG
