import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GenVerschG.Austritt

/-!
# Genossenschaftsverschmelzung: Kündigung der Mitgliedschaft für die Fristen-Seite (§ 9 Abs 3 GenVG)

Eine Zeile der Fristen-Seite.

## Geltungsbeginn

§ 9 gilt in der gelesenen Fassung seit 1991; die Zeile gibt den Stand vom 30. Dezember 2026 wieder.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: nach der Verschmelzung einer Genossenschaft kündigen (§ 9 GenVG) | `genvg_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.GenVG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Kündigung der durch die Verschmelzung erworbenen Mitgliedschaft (§ 9 Abs 3). -/
  | kuendigungNachVerschmelzung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .kuendigungNachVerschmelzung => .monate 1

def beginn : Zeile → Beginn
  | .kuendigungNachVerschmelzung => .zustellung

def frei : Zeile → Frei
  | .kuendigungNachVerschmelzung => .offen

/-- Zugang am 15. März 2027 (Eintragung am 1. März): am 15. April rechtzeitig, am 16. April nicht mehr. -/
theorem genvg_fristen_uebersicht :
    dauer .kuendigungNachVerschmelzung = .monate 1 ∧
    AustrianLawLean.GenVerschG.Austritt.kuendigungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ = .ja ∧
    AustrianLawLean.GenVerschG.Austritt.kuendigungRechtzeitig ⟨2027, 3, 15⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 16⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.GenVG
