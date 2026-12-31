import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkBJPG.Verordnung

/-!
# Gesuch um Zulassung zur Berufsjägerprüfung in der Steiermark (§ 1 Berufsjägerprüfungs-Verordnung)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Gesuch um Zulassung zur steirischen Berufsjägerprüfung bis 1. Juni (§ 1 Abs 1) | `stmk_bjpv_gesuch_bis_juni`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StmkBJPV

/-- Die Zeilen dieses Gesetzes: keine, der Termin steht als Listenpunkt. -/
inductive Zeile where
  deriving DecidableEq, Repr

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

def dauer : Zeile → Dauer := fun z => nomatch z

def beginn : Zeile → Beginn := fun z => nomatch z

def frei : Zeile → Frei := fun z => nomatch z

/-- 2027: ein Gesuch vom 1. Juni ist rechtzeitig, eines vom 2. Juni nicht. -/
theorem stmk_bjpv_gesuch_bis_juni :
    AustrianLawLean.StmkBJPG.Verordnung.gesuchRechtzeitig 2027 ⟨2027, 6, 1⟩ = .ja ∧
    AustrianLawLean.StmkBJPG.Verordnung.gesuchRechtzeitig 2027 ⟨2027, 6, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.StmkBJPV
