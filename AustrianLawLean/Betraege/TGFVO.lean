import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.TGFVO.TGFVO

/-!
# Beitrag je Rind zum Vorarlberger Tiergesundheitsfonds für die Übersicht (§ 3 TGF-VO)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Vorarlberg, Beitrag je Rind zum Tiergesundheitsfonds (§ 3 TGF-VO) | `zeileTierbeitragRind`

namespace AustrianLawLean.Betraege.TGFVO

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 3 lit a: Beitrag je Rind und Jahr in Cent. -/
def vlbgRinderbeitrag : Jahr → List Nat
  | .j2026 => [AustrianLawLean.TGFVO.beitragCent .rind]
  | .j2027 => [AustrianLawLean.TGFVO.beitragCent .rind]

theorem zeileTierbeitragRind : vlbgRinderbeitrag .j2026 = [180] ∧ vlbgRinderbeitrag .j2027 = [180] := by decide

end AustrianLawLean.Betraege.TGFVO
