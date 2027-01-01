import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.UrhG.Folgerecht

/-!
# Folgerechtsvergütung für die Übersicht (§ 16b UrhG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Mindestverkaufspreis und Höchstbetrag der Folgerechtsvergütung (§ 16b UrhG) | `zeileFolgerechtMindestpreis`, `zeileFolgerechtHoechstbetrag`

namespace AustrianLawLean.Betraege.UrhG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 16b Abs 2: Mindestverkaufspreis in Cent. -/
def folgerechtMindestpreis : Jahr → List Nat
  | .j2026 => [AustrianLawLean.UrhG.Folgerecht.mindestpreisCent]
  | .j2027 => [AustrianLawLean.UrhG.Folgerecht.mindestpreisCent]

/-- § 16b Abs 1: Höchstbetrag in Cent. -/
def folgerechtHoechstbetrag : Jahr → List Nat
  | .j2026 => [AustrianLawLean.UrhG.Folgerecht.hoechstbetrag / 10000]
  | .j2027 => [AustrianLawLean.UrhG.Folgerecht.hoechstbetrag / 10000]

theorem zeileFolgerechtMindestpreis : folgerechtMindestpreis .j2026 = [250000] ∧ folgerechtMindestpreis .j2027 = [250000] := by decide

theorem zeileFolgerechtHoechstbetrag : folgerechtHoechstbetrag .j2026 = [1250000] ∧ folgerechtHoechstbetrag .j2027 = [1250000] := by decide

end AustrianLawLean.Betraege.UrhG
