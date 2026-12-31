import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.VlbgSpitalG.Kostenbeitrag

/-!
# Spitalsbeitrag in Vorarlberg für die Übersicht der Beträge (§ 85 Spitalgesetz)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Kostenbeitrag im Spital in Vorarlberg, voll und verringert (§ 85 Spitalgesetz) | `zeileSpitalVlbg`, `zeileSpitalVlbgVerringert`

namespace AustrianLawLean.Betraege.VlbgSpitalG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.VlbgSpitalG.Kostenbeitrag

/-- § 85 Abs 1 und 7: der verordnete Kostenbeitrag je Pflegetag in Cent. -/
def spitalVlbg : Jahr → List Nat
  | .j2026 => (satzVollVerordnet 2026).toList
  | .j2027 => (satzVollVerordnet 2027).toList

/-- § 9 Abs 2 der Jahresverordnung: der verringerte Beitrag je Pflegetag in Cent. -/
def spitalVlbgVerringert : Jahr → List Nat
  | .j2026 => (satzVerringertVerordnet 2026).toList
  | .j2027 => (satzVerringertVerordnet 2027).toList

theorem zeileSpitalVlbg : spitalVlbg .j2026 = [1340] ∧ spitalVlbg .j2027 = [1383] := by decide

theorem zeileSpitalVlbgVerringert : spitalVlbgVerringert .j2026 = [928] ∧ spitalVlbgVerringert .j2027 = [958] := by decide

end AustrianLawLean.Betraege.VlbgSpitalG
