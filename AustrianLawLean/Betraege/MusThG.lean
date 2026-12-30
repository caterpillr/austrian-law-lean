import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.MusThG.Pflichten

/-!
# Mindestversicherungssumme der Musiktherapie für die Übersicht (§ 34 Abs 2 Z 1 MusThG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Mindestversicherungssumme der Haftpflicht in der Musiktherapie (§ 34 Abs 2 MusThG) | `zeileMusiktherapieHaftpflicht`

namespace AustrianLawLean.Betraege.MusThG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 34 Abs 2 Z 1: Mindestversicherungssumme je Versicherungsfall in Cent. -/
def haftpflicht : Jahr → List Nat
  | .j2026 => [AustrianLawLean.MusThG.Pflichten.mindestsumme]
  | .j2027 => [AustrianLawLean.MusThG.Pflichten.mindestsumme]

theorem zeileMusiktherapieHaftpflicht : haftpflicht .j2026 = [40000000] ∧ haftpflicht .j2027 = [40000000] := by decide

end AustrianLawLean.Betraege.MusThG
