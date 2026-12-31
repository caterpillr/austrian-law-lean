import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.UG.Nostrifizierung

/-!
# Übersicht „Beträge“: Nostrifizierungstaxe (§ 90 Abs 6 UG)

Zeile der Seite `site/beitraege/betraege/UG.md`, Stand 31. Dezember 2026. Der Betrag steht im Gesetz selbst.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Nostrifizierungstaxe nach § 90 Abs 6 UG | `zeileNostrifizierung`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.UG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Taxe für die Nostrifizierung, in Cent. -/
def nostrifizierung : Jahr → List Nat
  | _ => [AustrianLawLean.UG.Nostrifizierung.taxeCent]

theorem zeileNostrifizierung : nostrifizierung .j2026 = [15000] ∧ nostrifizierung .j2027 = [15000] := by decide

end AustrianLawLean.Betraege.UG
