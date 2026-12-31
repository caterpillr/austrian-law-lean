import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgFLG.Agrargemeinschaft

/-!
# Beschwerde gegen Beschlüsse einer Salzburger Agrargemeinschaft (§ 40 Abs 6 SFLG 1973)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Salzburger Agrargemeinschaft, Beschwerde und Begehren auf Bescheid (§ 40 Abs 6 SFLG 1973) | `sbg_flg_beschwerdefristen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.SbgFLG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Beschwerde nach Bekanntwerden (§ 40 Abs 6 Satz 2). -/
  | beschwerde
  /-- Begehren auf Entscheidung mit Bescheid (§ 40 Abs 6 Satz 7). -/
  | bescheid
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beschwerde => .wochen 2
  | .bescheid => .wochen 2

def beginn : Zeile → Beginn
  | .beschwerde => .bekanntwerden
  | .bescheid => .zustellungMitteilung

def frei : Zeile → Frei
  | .beschwerde => .auchHeiligabend
  | .bescheid => .auchHeiligabend

/-- Beschwerde: Bekanntwerden am 5. Jänner 2027, letzter Tag 19. Jänner; Begehren: Mitteilung am 1. Februar, letzter Tag 15. Februar. -/
theorem sbg_flg_beschwerdefristen :
    dauer .beschwerde = .wochen 2 ∧ dauer .bescheid = .wochen 2 ∧
    AustrianLawLean.SbgFLG.Agrargemeinschaft.beschwerdeRechtzeitig .sonst ⟨2027, 1, 5⟩ ⟨2027, 1, 19⟩ = .ja ∧
    AustrianLawLean.SbgFLG.Agrargemeinschaft.beschwerdeRechtzeitig .sonst ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ = .nein ∧
    AustrianLawLean.SbgFLG.Agrargemeinschaft.bescheidBegehrenRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 15⟩ true = .ja ∧
    AustrianLawLean.SbgFLG.Agrargemeinschaft.bescheidBegehrenRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 16⟩ true = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.SbgFLG
