import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.OoeKAG.Kostenbeitrag

/-!
# Spitalsbeitrag in Oberösterreich für die Übersicht der Beträge (§ 52 Oö. KAG 1997)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Kostenbeitrag im Spital in Oberösterreich (§ 52 Oö. KAG 1997) | `zeileSpitalOoe`

namespace AustrianLawLean.Betraege.OoeKAG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.OoeKAG.Kostenbeitrag

/-- § 52 Oö. KAG 1997: der kundgemachte Betrag je Tag in Cent. -/
def spitalOoe : Jahr → List Nat
  | .j2026 => (satzCent 2026).toList
  | .j2027 => (satzCent 2027).toList

theorem zeileSpitalOoe : spitalOoe .j2026 = [1342] ∧ spitalOoe .j2027 = [1389] := by decide

end AustrianLawLean.Betraege.OoeKAG
