import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.TourismusAbg.Tourismusbeitrag

/-!
# Mindestbeitrag zum Tourismus in Oberösterreich für die Übersicht (§ 43 Abs 3 und 4 Oö. Tourismusgesetz)

Spanne über Ortsklassen und Beitragsgruppen ohne die Gruppen ohne Beitrag. 2027 die Werte der Kundmachung LGBl. Nr. 100/2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Oberösterreich, Mindestbeitrag zum Tourismus (§ 43 Oö. Tourismusgesetz) | `zeileOoeMindestbeitrag`

namespace AustrianLawLean.Betraege.OoeTourismus

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.TourismusAbg.Tourismusbeitrag

/-- Kleinster und größter Mindestbeitrag in Cent (Ortsklasse B, Gruppe 2 und Ortsklasse A, Gruppe 1). -/
def ooeMindestSpanne : Jahr → List Nat
  | .j2026 => [ooeMindest .b 2, ooeMindest .a 1]
  | .j2027 => [ooeMindest2027 .b 2, ooeMindest2027 .a 1]

theorem zeileOoeMindestbeitrag : ooeMindestSpanne .j2026 = [3450, 6900] ∧ ooeMindestSpanne .j2027 = [3750, 7550] := by decide

/-- **Satz (Spanne):** Kein Mindestbeitrag liegt außerhalb der Spanne, außer null (Gruppen ohne Beitrag), in beiden Jahren. -/
theorem ooe_mindest_in_der_spanne :
    ∀ ok ∈ [OoeOrtsklasse.a, .b, .c, .st], ∀ g ∈ [1, 2, 3, 4, 5, 6, 7],
      (ooeMindest ok g = 0 ∨ (3450 ≤ ooeMindest ok g ∧ ooeMindest ok g ≤ 6900)) ∧
      (ooeMindest2027 ok g = 0 ∨ (3750 ≤ ooeMindest2027 ok g ∧ ooeMindest2027 ok g ≤ 7550)) := by decide

end AustrianLawLean.Betraege.OoeTourismus
