import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.SbgLVBG.Aufnahme

/-!
# Altersgrenzen für die Übersicht: Aufnahme in den Salzburger Landesdienst (§ 8 L-VBG)

## Geltungsbeginn

Die Zeile beschreibt die Fassung seit 1. August 2020, bis 30. Juni 2027 (§ 87 Abs 34).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Aufnahme in den Salzburger Landesdienst ab 18 (§ 8 L-VBG) | `sbg_aufnahme_ab_achtzehn`

namespace AustrianLawLean.Altersgrenzen.SbgLVBG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)
open AustrianLawLean.SbgLVBG.Aufnahme (aufnahme muster)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  | aufnahmeLandesdienst
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .aufnahmeLandesdienst => 18

def beginn : Zeile → Beginn
  | .aufnahmeLandesdienst => .geburtstag

def thema : Zeile → Thema
  | .aufnahmeLandesdienst => .arbeit

/-- § 8: vor dem 18. Geburtstag nur bei Ausnahme, ab dann steht das Alter nicht entgegen. -/
theorem sbg_aufnahme_ab_achtzehn :
    alter .aufnahmeLandesdienst = 18 ∧ aufnahme ⟨2027, 3, 14⟩ muster = some .nurBeiAusnahme ∧
    aufnahme ⟨2027, 3, 15⟩ muster = some .stehtNichtEntgegen := by
  decide +kernel

end AustrianLawLean.Altersgrenzen.SbgLVBG
