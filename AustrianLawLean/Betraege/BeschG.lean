import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BeschG.Beschussgesetz

/-!
# Übersicht „Beträge“: Beschußgesetz

Zeile der Seite `site/beitraege/betraege/BeschG.md`, Stand 30. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Geldstrafe nach § 18 Abs 1 Beschußgesetz | `zeileBeschussStrafe`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.BeschG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Höchste Geldstrafe in Cent (§ 18 Abs 1 Beschußgesetz). -/
def beschussStrafe : Jahr → List Nat
  | _ => ((AustrianLawLean.BeschG.Beschussgesetz.geldstrafeMaxEuro ⟨2026, 1, 1⟩).map (· * 100)).toList

theorem zeileBeschussStrafe : beschussStrafe .j2026 = [21800] ∧ beschussStrafe .j2027 = [21800] := by decide

end AustrianLawLean.Betraege.BeschG
