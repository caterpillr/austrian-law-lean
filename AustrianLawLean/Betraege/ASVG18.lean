import AustrianLawLean.ASVG.Ecard31a
import AustrianLawLean.Betraege.Uebersicht

/-!
# Beträge aus dem ASVG für die Übersicht (§ 31a ASVG)

Höchststrafe für den Missbrauch der Notfallsdaten auf der e-card und dafür, einen Anspruch von bestimmten e-card-Daten abhängig
zu machen; der Wert kommt aus `ASVG.Ecard31a`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Höchststrafe nach § 31a Abs 6 ASVG | `zeileAsvgEcardStrafe`

namespace AustrianLawLean.Betraege.ASVG18

open AustrianLawLean.Betraege.Uebersicht (Jahr)
open AustrianLawLean.ASVG.Ecard31a (Straffolge notfalldatenFolge)

/-- Höchststrafe nach § 31a Abs 6, in Cent. -/
def asvgEcardStrafe : Jahr → List Nat
  | _ => match notfalldatenFolge false false false with
    | .verwaltungsstrafeBis c => [c]
    | _ => []

theorem zeileAsvgEcardStrafe : asvgEcardStrafe .j2026 = [1889000] ∧ asvgEcardStrafe .j2027 = [1889000] := by decide

end AustrianLawLean.Betraege.ASVG18
