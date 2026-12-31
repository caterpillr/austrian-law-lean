import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.SKAG.Kostenbeitrag

/-!
# Spitalsbeitrag in Salzburg für die Übersicht der Beträge (§ 62 SKAG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Kostenbeitrag im Spital in Salzburg (§ 62 SKAG) | `zeileSpitalSbg`, `zeileSpitalSbgVerringert`

namespace AustrianLawLean.Betraege.SKAG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.SKAG.Kostenbeitrag

/-- § 62 SKAG: der kundgemachte Betrag je Tag in Cent. -/
def spitalSbg : Jahr → List Nat
  | .j2026 => (satzVoll 2026).toList
  | .j2027 => (satzVoll 2027).toList

/-- § 62 Abs 1: der verringerte Betrag je Tag in Cent. -/
def spitalSbgVerringert : Jahr → List Nat
  | .j2026 => (satzVerringert 2026).toList
  | .j2027 => (satzVerringert 2027).toList

theorem zeileSpitalSbg : spitalSbg .j2026 = [1350] ∧ spitalSbg .j2027 = [1400] := by decide

theorem zeileSpitalSbgVerringert : spitalSbgVerringert .j2026 = [1000] ∧ spitalSbgVerringert .j2027 = [1040] := by decide

end AustrianLawLean.Betraege.SKAG
