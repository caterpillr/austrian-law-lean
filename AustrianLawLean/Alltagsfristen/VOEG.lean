import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VOEG.Anspruch

/-!
# Fristen aus dem VOEG für die Übersicht (§ 8 Abs 3 VOEG)

Die Zeile der Fristen-Seite zur Geltendmachung beim Fachverband nach einem Unfall im Ausland. Die vier Wochen und die drei Monate Antwortfrist
kommen aus `VOEG.Anspruch`. Das Fristende wird nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Auslandsunfall beim Fachverband binnen vier Wochen (§ 8 Abs 3 VOEG) | `voeg_vier_wochen`

namespace AustrianLawLean.Alltagsfristen.VOEG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Geltendmachung beim Fachverband nach § 8 Abs 3. -/
  | auslandsunfall
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .auslandsunfall => .wochen 4

def beginn : Zeile → Beginn
  | .auslandsunfall => .eintrittEreignis

def frei : Zeile → Frei
  | .auslandsunfall => .nichtErfasst

/-- Vier Wochen nach der Antwortfrist von drei Monaten, wie im Modell zu § 8. -/
theorem voeg_vier_wochen :
    dauer .auslandsunfall = .wochen AustrianLawLean.VOEG.Anspruch.paragraph8FristWochen ∧
    AustrianLawLean.VOEG.Anspruch.paragraph8AntwortMonate = 3 := by decide +kernel

end AustrianLawLean.Alltagsfristen.VOEG
