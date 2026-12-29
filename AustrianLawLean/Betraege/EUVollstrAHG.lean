import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.EUVollstrAHG.Ersuchen

/-!
# Betragsschwelle der Vollstreckungsamtshilfe für die Übersicht (§ 15 Abs 3 EU-VollstrAHG)

Die Zeile der Beträge-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Schwelle der Vollstreckungsamtshilfe in der EU (§ 15 Abs 3 EU-VollstrAHG) | `zeileAmtshilfeSchwelle`

namespace AustrianLawLean.Betraege.EUVollstrAHG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Schwelle in Cent: darunter wird keine Amtshilfe geleistet. -/
def amtshilfeSchwelle : Jahr → List Nat
  | .j2026 => [150000]
  | .j2027 => [150000]

theorem zeileAmtshilfeSchwelle : amtshilfeSchwelle .j2026 = [150000] ∧ amtshilfeSchwelle .j2027 = [150000] := by decide

/-- Die Zahl der Zeile ist die Grenze des Modells: 1 Cent darunter wird abgelehnt, genau bei der Schwelle nicht. -/
theorem schwelle_ist_grenze :
    AustrianLawLean.EUVollstrAHG.Ersuchen.betragAblehnung ⟨2026, 5, 1⟩ 149999 = .ja ∧
    AustrianLawLean.EUVollstrAHG.Ersuchen.betragAblehnung ⟨2026, 5, 1⟩ 150000 = .nein := by decide

end AustrianLawLean.Betraege.EUVollstrAHG
