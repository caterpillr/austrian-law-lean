import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgObjG.Auswahlrecht

/-!
# Fristen des Salzburger Objektivierungsgesetzes 2017 für die Übersicht (§§ 7 und 13 Abs 1)

## Geltungsbeginn

Die gebundene Funktion antwortet für Verständigungen vom 1. Jänner bis 30. Juni 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Auskunft nach dem Auswahlverfahren (§§ 7, 13 Abs 1 Salzburger Objektivierungsgesetz) | `sbgobjg_auskunft_uebersicht`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.SbgObjG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Auskunft über Ergebnis und Beurteilung nach einem Auswahlverfahren. -/
  | auskunft
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .auskunft => .wochen 6

def beginn : Zeile → Beginn
  | .auskunft => .zustellung

def frei : Zeile → Frei
  | .auskunft => .offen

/-- Verständigung am 1. März 2027: am 12. April ist das Verlangen rechtzeitig, am 13. April nicht. -/
theorem sbgobjg_auskunft_uebersicht :
    dauer .auskunft = .wochen 6 ∧
    AustrianLawLean.SbgObjG.Auswahlrecht.auskunftRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = some .ja ∧
    AustrianLawLean.SbgObjG.Auswahlrecht.auskunftRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.SbgObjG
