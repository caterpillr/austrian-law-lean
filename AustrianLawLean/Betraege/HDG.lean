import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.HDG.Disziplinarstrafen

/-!
# Kostenbeitrag im Disziplinarverfahren beim Bundesheer für die Übersicht der Beträge (§ 38 Abs 1 HDG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Höchstbetrag des Kostenbeitrags im Disziplinarverfahren beim Bundesheer (§ 38 Abs 1 HDG) | `zeileKostenbeitrag`

namespace AustrianLawLean.Betraege.HDG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Kostenbeitrag bei einer Geldstrafe von 100 000 € im Senatsverfahren, also der Höchstbetrag, in Cent. -/
def kostenbeitragHoechstens : Jahr → List Nat
  | .j2026 => (AustrianLawLean.HDG.Disziplinarstrafen.kostenbeitrag ⟨2026, 1, 2⟩ ⟨2026, 3, 1⟩ .senat .geldstrafe 10000000).toList
  | .j2027 => (AustrianLawLean.HDG.Disziplinarstrafen.kostenbeitrag ⟨2027, 1, 2⟩ ⟨2027, 3, 1⟩ .senat .geldstrafe 10000000).toList

theorem zeileKostenbeitrag : kostenbeitragHoechstens .j2026 = [50000] ∧ kostenbeitragHoechstens .j2027 = [50000] := by decide

end AustrianLawLean.Betraege.HDG
