import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.PHG.Haftung

/-!
# Übersicht „Beträge“: Selbstbehalt der Produkthaftung (§ 2 PHG)

Zeile der Seite `site/beitraege/betraege/PHG.md`, Stand 30. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Selbstbehalt bei Sachschäden nach § 2 PHG | `zeileSelbstbehalt`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.PHG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Selbstbehalt in Cent. -/
def selbstbehalt : Jahr → List Nat
  | _ => [AustrianLawLean.PHG.Haftung.selbstbehaltCent]

theorem zeileSelbstbehalt : selbstbehalt .j2026 = [50000] ∧ selbstbehalt .j2027 = [50000] := by decide

end AustrianLawLean.Betraege.PHG
