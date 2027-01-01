import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.AZHG.Bereitschaft

/-!
# Verjährung von Leistungsansprüchen nach dem Auslandszulagen- und -hilfeleistungsgesetz (§ 31a) für die Übersicht

## Geltungsbeginn

Für ab 30. Juni 2015 entstandene Ansprüche.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Leistungen nach dem Auslandszulagengesetz geltend machen (§ 31a AZHG) | `azhg_anspruch_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.AZHG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Leistungen geltend machen (§ 31a Abs 1). -/
  | anspruch
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .anspruch => .jahre 3

def beginn : Zeile → Beginn
  | .anspruch => .voraussetzungErfuellt

def frei : Zeile → Frei
  | .anspruch => .offen

/-- Entstanden am 2. März 2027: bis 2. März 2030 nicht verjährt. -/
theorem azhg_anspruch_frist :
    dauer .anspruch = .jahre 3 ∧
    AustrianLawLean.AZHG.Bereitschaft.anspruchVerjaehrt ⟨2027, 3, 4⟩ ⟨2030, 3, 4⟩ .nein = some .nein ∧
    AustrianLawLean.AZHG.Bereitschaft.anspruchVerjaehrt ⟨2027, 3, 4⟩ ⟨2030, 3, 5⟩ .nein = some .ja := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.AZHG
