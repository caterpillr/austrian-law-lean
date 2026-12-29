import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.KtnWBHG.Beihilfe

/-!
# Wohnbeihilfe in Kärnten für die Übersicht der Beträge (§ 6 K-WBHG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Wohnbeihilfe Kärnten, Höchstbetrag und Mietzinsgrenze (§ 6 K-WBHG) | `zeileWohnbeihilfeKtnHoechst`, `zeileWohnbeihilfeKtnMietzins`

namespace AustrianLawLean.Betraege.KtnWBHG

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.KtnWBHG.Beihilfe

/-- § 6 Abs 8: Höchstbetrag je Monat in Cent. -/
def wohnbeihilfeKtnHoechst : Jahr → List Nat
  | .j2026 => [werte2026.hoechstbetrag.num.toNat * 100]
  | .j2027 => [werte2027.hoechstbetrag.num.toNat * 100]

/-- § 6 Abs 4: Grenze des Hauptmietzinses je m² in Cent. -/
def wohnbeihilfeKtnMietzins : Jahr → List Nat
  | .j2026 => [mietzinsGrenzeCent]
  | .j2027 => [mietzinsGrenzeCent]

theorem zeileWohnbeihilfeKtnHoechst : wohnbeihilfeKtnHoechst .j2026 = [50000] ∧ wohnbeihilfeKtnHoechst .j2027 = [54000] := by decide

theorem zeileWohnbeihilfeKtnMietzins : wohnbeihilfeKtnMietzins .j2026 = [1166] ∧ wohnbeihilfeKtnMietzins .j2027 = [1166] := by decide

end AustrianLawLean.Betraege.KtnWBHG
