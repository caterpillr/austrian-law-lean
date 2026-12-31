import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BgldKAG.Kostenbeitrag

/-!
# Spitalsbeitrag im Burgenland für die Übersicht der Beträge (§ 57 Bgld. KAG 2000)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Kostenbeitrag im Spital im Burgenland (§ 57 Bgld. KAG 2000) | `zeileSpitalBgld`

namespace AustrianLawLean.Betraege.BgldKAG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.BgldKAG.Kostenbeitrag

/-- § 57 Bgld. KAG 2000: der kundgemachte Betrag je Tag in Cent. -/
def spitalBgld : Jahr → List Nat
  | .j2026 => (satzCent 2026).toList
  | .j2027 => (satzCent 2027).toList

theorem zeileSpitalBgld : spitalBgld .j2026 = [1060] ∧ spitalBgld .j2027 = [1100] := by decide

end AustrianLawLean.Betraege.BgldKAG
