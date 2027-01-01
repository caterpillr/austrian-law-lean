import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BDG.Optionen

/-!
# Fristen der Bundesbeamten für die Übersicht (§§ 254, 262, 269 BDG)

Die Zeile der Fristen-Seite: Widerruf der Optionserklärung bei abweichender Einstufung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Widerruf der Optionserklärung (§§ 254, 262, 269 BDG) | `bdg_frist_options_widerruf`

namespace AustrianLawLean.Alltagsfristen.BDG7

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.BDG

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Widerruf der Erklärung (§ 254 Abs 15, § 262 Abs 11, § 269 Abs 12). -/
  | beamtenOptionWiderruf
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beamtenOptionWiderruf => .monate 3

def beginn : Zeile → Beginn
  | .beamtenOptionWiderruf => .bekanntgabe

def frei : Zeile → Frei
  | .beamtenOptionWiderruf => .auchHeiligabend

/-- Drei Monate ab der Bekanntgabe, vom Wochenende verschoben. -/
theorem bdg_frist_options_widerruf :
    dauer .beamtenOptionWiderruf = .monate 3 ∧
    Optionen.ausserKraft true true ⟨2027, 2, 8⟩ ⟨2027, 5, 10⟩ = .ja ∧
    Optionen.ausserKraft true true ⟨2027, 2, 8⟩ ⟨2027, 5, 11⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.BDG7
