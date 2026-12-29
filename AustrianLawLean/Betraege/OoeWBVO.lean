import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.OoeWBVO.Beihilfe

/-!
# Wohnbeihilfe in Oberösterreich für die Übersicht der Beträge (§ 2 Oö. Wohnbeihilfen-Verordnung 2012)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Wohnbeihilfe Oberösterreich, Mindestbetrag der Auszahlung (§ 2 Abs 2) | `zeileWohnbeihilfeOoeMindest`

namespace AustrianLawLean.Betraege.OoeWBVO

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 2 Abs 2: Mindestbetrag der Auszahlung je Monat in Cent (beide Jahre derselbe Satz der Verordnung). -/
def wohnbeihilfeOoeMindest : Jahr → List Nat
  | .j2026 => [AustrianLawLean.OoeWBVO.Beihilfe.mindestCent]
  | .j2027 => [AustrianLawLean.OoeWBVO.Beihilfe.mindestCent]

theorem zeileWohnbeihilfeOoeMindest : wohnbeihilfeOoeMindest .j2026 = [700] ∧ wohnbeihilfeOoeMindest .j2027 = [700] := by decide

end AustrianLawLean.Betraege.OoeWBVO
