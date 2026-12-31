import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.IngG.Ingenieurgesetz2017

/-!
# Strafrahmen für die unberechtigte Titelführung für die Übersicht (§ 12 Ingenieurgesetz 2017)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Strafrahmen für das Führen der Bezeichnung Ingenieur ohne Berechtigung (§ 12 IngG 2017) | `zeileIngTitel`

namespace AustrianLawLean.Betraege.IngG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 12: Mindest- und Höchstbetrag der Geldstrafe in Cent. -/
def ingTitel : Jahr → List Nat
  | .j2026 => [AustrianLawLean.IngG.Ingenieurgesetz2017.strafrahmenCent.1, AustrianLawLean.IngG.Ingenieurgesetz2017.strafrahmenCent.2]
  | .j2027 => [AustrianLawLean.IngG.Ingenieurgesetz2017.strafrahmenCent.1, AustrianLawLean.IngG.Ingenieurgesetz2017.strafrahmenCent.2]

theorem zeileIngTitel : ingTitel .j2026 = [20000, 1500000] ∧ ingTitel .j2027 = [20000, 1500000] := by decide

end AustrianLawLean.Betraege.IngG
