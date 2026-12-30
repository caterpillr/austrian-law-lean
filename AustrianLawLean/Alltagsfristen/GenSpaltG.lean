import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GenSpaltG.Spaltung

/-!
# Genossenschaftsspaltung: Fristen für die Fristen-Seite (§§ 9 Abs 3 und 18 Abs 2 GenSpaltG)

Zwei Zeilen der Fristen-Seite: Kündigung oder Wahlrecht eines Mitglieds und Meldung eines Gläubigers für eine Sicherheit, je sechs Monate.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2019; die Zeilen geben den Stand vom 30. Dezember 2026 wieder.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: nach der Spaltung einer Genossenschaft (§§ 9 und 18 GenSpaltG) | `genspaltg_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.GenSpaltG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Fristende (Regel)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Kündigung oder Wahlrecht eines Mitglieds (§ 9 Abs 3). -/
  | kuendigungNachSpaltung
  /-- Meldung eines Gläubigers für eine Sicherheit (§ 18 Abs 2). -/
  | sicherheitNachSpaltung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .kuendigungNachSpaltung => .monate 6
  | .sicherheitNachSpaltung => .monate 6

def beginn : Zeile → Beginn
  | .kuendigungNachSpaltung => .eintrittEreignis
  | .sicherheitNachSpaltung => .bekanntgabe

def frei : Zeile → Frei
  | .kuendigungNachSpaltung => .offen
  | .sicherheitNachSpaltung => .offen

/-- Eintragung oder Veröffentlichung am 15. März 2027: am 15. September rechtzeitig, am 16. September nicht mehr. -/
theorem genspaltg_fristen_uebersicht :
    dauer .kuendigungNachSpaltung = .monate 6 ∧ dauer .sicherheitNachSpaltung = .monate 6 ∧
    AustrianLawLean.GenSpaltG.Spaltung.kuendigungRechtzeitig Regel.zivilrecht ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = .ja ∧
    AustrianLawLean.GenSpaltG.Spaltung.kuendigungRechtzeitig Regel.zivilrecht ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = .nein ∧
    AustrianLawLean.GenSpaltG.Spaltung.glaeubigerMeldungRechtzeitig Regel.zivilrecht ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = .ja ∧
    AustrianLawLean.GenSpaltG.Spaltung.glaeubigerMeldungRechtzeitig Regel.zivilrecht ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.GenSpaltG
