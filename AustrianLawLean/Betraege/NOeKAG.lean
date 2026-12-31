import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.NOeKAG.Kostenbeitrag

/-!
# Spitalsbeitrag in Niederösterreich für die Übersicht der Beträge (§ 45a NÖ KAG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Kostenbeitrag im Spital in Niederösterreich (§ 45a NÖ KAG) | `zeileSpitalNoe`

namespace AustrianLawLean.Betraege.NOeKAG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 45a NÖ KAG: Eine Kundmachung mit dem Betrag 2026 oder 2027 wurde nicht gefunden, daher steht keiner da. -/
def spitalNoe : Jahr → List Nat
  | .j2026 => []
  | .j2027 => []

theorem zeileSpitalNoe : spitalNoe .j2026 = [] ∧ spitalNoe .j2027 = [] := by decide

end AustrianLawLean.Betraege.NOeKAG
