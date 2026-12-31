import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.WrKAG.Kostenbeitrag

/-!
# Spitalsbeitrag in Wien für die Übersicht der Beträge (§ 46a Wr. KAG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Kostenbeitrag im Spital in Wien (§ 46a Wr. KAG) | `zeileSpitalWien`, `zeileSpitalWienErmaessigt`

namespace AustrianLawLean.Betraege.WrKAG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.WrKAG.Kostenbeitrag

/-- § 46a Wr. KAG: der festgesetzte Betrag je Tag in Cent. -/
def spitalWien : Jahr → List Nat
  | .j2026 => (satzCent 2026).toList
  | .j2027 => (satzCent 2027).toList

/-- § 46a Abs 2a: der ermäßigte Betrag je Tag in Cent. -/
def spitalWienErmaessigt : Jahr → List Nat
  | .j2026 => (satzErmaessigtCent 2026).toList
  | .j2027 => (satzErmaessigtCent 2027).toList

theorem zeileSpitalWien : spitalWien .j2026 = [1341] ∧ spitalWien .j2027 = [1389] := by decide

theorem zeileSpitalWienErmaessigt : spitalWienErmaessigt .j2026 = [990] ∧ spitalWienErmaessigt .j2027 = [1025] := by decide

end AustrianLawLean.Betraege.WrKAG
