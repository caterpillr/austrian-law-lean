import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldLDLG.Dienstleistung
import AustrianLawLean.SbgLDLG.Dienstleistung
import AustrianLawLean.TirDLG.Dienstleistung

/-!
# Fristen der Landesdienstleistungsgesetze für die Übersicht (Bgld § 8 Abs 4, Slbg § 10 Abs 4, Tir § 10 Abs 4)

## Geltungsbeginn

Die Bestimmungen gelten seit 2011; die gebundenen Funktionen geben erst für Ereignisse ab dem 1. Jänner 2021 ein Ergebnis. Im
Burgenland und in Salzburg gilt die Frist, wenn die Verwaltungsvorschriften nichts anderes bestimmen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Bescheid über die Genehmigung durch Fristablauf begehren (Bgld § 8 Abs 4, Slbg § 10 Abs 4, Tir § 10 Abs 4) | `landesdlg_begehren_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.LandesDLG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieser Gesetze. -/
inductive Zeile where
  /-- Bescheid über die Genehmigung kraft Gesetzes begehren. -/
  | begehren
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .begehren => .wochen 4

def beginn : Zeile → Beginn
  | .begehren => .zustellung

def frei : Zeile → Frei
  | .begehren => .auchHeiligabend

/-- Zustellung am 2. Jänner 2027: Die vier Wochen enden an einem Samstag und laufen bis Montag, 1. Februar. -/
theorem landesdlg_begehren_frist :
    dauer .begehren = .wochen 4 ∧
    AustrianLawLean.BgldLDLG.begehrenRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    AustrianLawLean.BgldLDLG.begehrenRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 2, 2⟩ = some .nein ∧
    AustrianLawLean.SbgLDLG.begehrenRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    AustrianLawLean.SbgLDLG.begehrenRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 2, 2⟩ = some .nein ∧
    AustrianLawLean.TirDLG.begehrenRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 2, 1⟩ = some .ja ∧
    AustrianLawLean.TirDLG.begehrenRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 2, 2⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.LandesDLG
